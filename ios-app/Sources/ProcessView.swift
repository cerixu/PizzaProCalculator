import SwiftUI
import Charts
import Combine

private enum FermentationChartRange: String, CaseIterable {
    case hours24
    case hours48
    case all

    var title: String {
        switch self {
        case .hours24: "24 h"
        case .hours48: "48 h"
        case .all: "Całość"
        }
    }

    var limit: Double? {
        switch self {
        case .hours24: 24
        case .hours48: 48
        case .all: nil
        }
    }
}

private struct ChartNowBadge: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var pulsing = false

    var body: some View {
        HStack(spacing: 5) {
            Circle()
                .fill(Palette.tomatoPale)
                .frame(width: 6, height: 6)
                .scaleEffect(reduceMotion ? 1 : (pulsing ? 1 : 0.72))
                .opacity(reduceMotion ? 1 : (pulsing ? 1 : 0.55))
            Text("TERAZ")
                .font(.system(size: 9, weight: .heavy, design: .rounded))
                .tracking(0.8)
        }
        .foregroundStyle(Palette.text)
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(Palette.surface, in: Capsule())
        .overlay(Capsule().stroke(Palette.tomatoPale.opacity(0.38), lineWidth: 0.7))
        .onAppear { pulsing = true }
        .onChange(of: reduceMotion) { _, value in pulsing = !value }
        .animation(reduceMotion ? nil : .easeInOut(duration: 1.05).repeatForever(autoreverses: true), value: pulsing)
        .accessibilityLabel("Aktualny czas")
    }
}

struct ProcessView: View {
    @EnvironmentObject private var store: DoughStore
    @State private var showingEvent = false
    @State private var eventStage: DoughStage = .mix
    @State private var editingEvent: DoughEvent?
    @State private var selectedHour: Double?
    @State private var showingNewBatchAlert = false
    @State private var showingDeleteConfirmation = false
    @State private var pendingDeleteID: UUID?
    @State private var advancedPlanOpen = false
    @State private var chartRange: FermentationChartRange = .all

    var body: some View {
        return ScreenShell(
            section: "Il tempo · 02",
            title: "Fermentacja\nna bieżąco.",
            subtitle: "Zapisuj prawdziwe etapy i temperatury. Godziny z planu są tylko prognozą.",
            art: false
        ) {
            VStack(alignment: .leading, spacing: 14) {
                batchSummary
                recommendationCard
                actionButtons
                batchActions
                TimelineView(.periodic(from: .now, by: 60)) { timeline in
                    fermentationChart(points: store.forecastPoints, refreshedAt: timeline.date)
                }
                timeline
                planEditor
                modelFootnote
            }
        }
        .sheet(isPresented: $showingEvent) {
            EventEntrySheet(initialStage: eventStage, existingEvent: editingEvent)
                .environmentObject(store)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .onDisappear { editingEvent = nil }
        }
        .confirmationDialog("Zacząć nową partię?", isPresented: $showingNewBatchAlert, titleVisibility: .visible) {
            Button("Zarchiwizuj i zacznij", role: .destructive) {
                store.archiveAndStartNewBatch()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { openEvent(.mix) }
            }
            Button("Anuluj", role: .cancel) {}
        } message: {
            Text("Bieżące receptury i pomiary zostaną zachowane w historii na tym iPhonie.")
        }
        .alert("Usunąć ten zapis?", isPresented: $showingDeleteConfirmation) {
            Button("Usuń zapis", role: .destructive) {
                if let pendingDeleteID { store.deleteEvent(id: pendingDeleteID) }
                pendingDeleteID = nil
            }
            Button("Anuluj", role: .cancel) { pendingDeleteID = nil }
        } message: {
            Text("Wpis zniknie z dziennika i z obliczeń wykresu.")
        }
    }

    private var batchSummary: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 0) {
                SummaryMetric(title: "NASTAW", value: store.recipe.style.isPanStyle ? "\(store.recipe.count) × \(Int(store.recipe.ballWeight)) g / blacha" : "\(store.recipe.count) × \(Int(store.recipe.ballWeight)) g")
                SummaryMetric(title: "WYROBIONO", value: store.mixEvent.map { $0.date.formatted(date: .omitted, time: .shortened) } ?? "czeka")
                SummaryMetric(title: "POSTĘP", value: store.batchStarted ? "\(Int(store.fermentationPercent))%" : "—")
            }
            Text(store.recipe.name.isEmpty ? "Moje ciasto" : store.recipe.name)
                .font(.system(size: 16, weight: .semibold, design: .serif))
                .foregroundStyle(Palette.dough)
                .lineLimit(1)
        }
        .padding(.vertical, 11)
        .padding(.horizontal, 12)
        .background(Palette.surface, in: RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))
    }

    private var recommendationCard: some View {
        let advice = store.recommendation
        return VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 7) {
                Circle().fill(color(for: advice.status)).frame(width: 7, height: 7)
                Text(label(for: advice.status))
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .tracking(1.15)
                    .foregroundStyle(color(for: advice.status))
                Spacer()
                Image(systemName: symbol(for: advice.status))
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(color(for: advice.status))
                    .frame(width: 34, height: 34)
                    .background(color(for: advice.status).opacity(0.13), in: Circle())
                Text(store.fermentationStatus)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(Palette.secondary)
                    .multilineTextAlignment(.trailing)
                    .contentTransition(.opacity)
            }
            Text(advice.title)
                .font(.system(size: 22, weight: .regular, design: .serif))
                .foregroundStyle(Palette.text)
                .contentTransition(.opacity)
            Text(advice.message)
                .font(.system(size: 12, weight: .regular, design: .rounded))
                .foregroundStyle(Palette.secondary)
                .lineSpacing(3)
            HStack(alignment: .top, spacing: 7) {
                Image(systemName: "pencil.tip.crop.circle").foregroundStyle(Palette.gold)
                Text(advice.detail)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(Palette.dough.opacity(0.9))
                    .lineSpacing(2)
            }
            .padding(.top, 3)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            ZStack(alignment: .trailing) {
                RoundedRectangle(cornerRadius: Palette.corner, style: .continuous)
                    .fill(LinearGradient(
                        colors: [color(for: advice.status).opacity(0.18), Palette.surface.opacity(0.96)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                Circle()
                    .fill(color(for: advice.status).opacity(0.09))
                    .frame(width: 118, height: 118)
                    .blur(radius: 20)
                    .offset(x: 24, y: -16)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 2).fill(color(for: advice.status)).frame(width: 3).padding(.vertical, 14)
        }
        .shadow(color: color(for: advice.status).opacity(0.10), radius: 16, y: 7)
        .animation(.easeInOut(duration: 0.28), value: advice.title)
    }

    private var actionButtons: some View {
        HStack(spacing: 9) {
            Button {
                if store.recommendation.nextStage == .mix, store.latestCoreEvent?.stage == .bake {
                    showingNewBatchAlert = true
                } else {
                    openEvent(store.recommendation.nextStage)
                }
            } label: {
                HStack(spacing: 10) {
                    Image(systemName: "checkmark.circle")
                        .font(.system(size: 17, weight: .medium))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(primaryActionTitle)
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                        Text("zapisz godzinę i temperaturę")
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .opacity(0.8)
                    }
                    Spacer(minLength: 0)
                }
                .foregroundStyle(Palette.background)
                .padding(.horizontal, 13)
                .frame(minHeight: 55)
                .background {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(LinearGradient(colors: [Palette.berry, Palette.tomatoPale], startPoint: .topLeading, endPoint: .bottomTrailing))
                }
                .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(Palette.text.opacity(0.13), lineWidth: 0.8))
                .shadow(color: Palette.berry.opacity(0.14), radius: 11, y: 4)
            }
            .buttonStyle(TactileButtonStyle())

            Button {
                openEvent(.measurement)
            } label: {
                VStack(spacing: 4) {
                    Image(systemName: "thermometer.medium")
                        .font(.system(size: 16, weight: .medium))
                    Text("Pomiar").font(.system(size: 11, weight: .bold, design: .rounded))
                }
                .foregroundStyle(Palette.dough)
                .frame(width: 69, height: 55)
                .background(Palette.raised, in: RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))
            }
            .buttonStyle(TactileButtonStyle())
        }
    }

    private var primaryActionTitle: String {
        let stage = store.recommendation.nextStage
        if stage == .measurement { return "Sprawdź i zapisz" }
        if stage == .mix, store.latestCoreEvent?.stage == .bake { return "Nowe ciasto" }
        return "Zrobione teraz · \(stage.short(for: store.recipe.style))"
    }

    private var batchActions: some View {
        HStack(spacing: 16) {
            if !store.events.isEmpty {
                Button { store.undoLastEvent() } label: {
                    Label("Cofnij ostatni zapis", systemImage: "arrow.uturn.backward")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(Palette.gold)
                }
                .buttonStyle(.plain)
            }
            Spacer(minLength: 0)
            if store.latestCoreEvent?.stage != .bake {
                Button {
                    if store.events.isEmpty { openEvent(.mix) }
                    else { showingNewBatchAlert = true }
                } label: {
                    Label("Nowe ciasto", systemImage: "plus")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(Palette.tomatoPale)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 3)
        .padding(.vertical, 4)
    }

    private func fermentationChart(points: [FermentationPoint], refreshedAt: Date) -> some View {
        let fullEnd = max(12, points.last?.hour ?? 24)
        let chartEnd = min(fullEnd, chartRange.limit ?? fullEnd)
        let visiblePoints = points.filter { $0.hour <= chartEnd }
        let peakPoint = visiblePoints.first(where: { $0.index >= store.peakLoad })
        let riskPoint = visiblePoints.first(where: { $0.index >= store.riskLoad })
        let visibleMaximum = visiblePoints.map(\.index).max() ?? 0
        let yMaximum = max(16, ceil(max(store.riskLoad, visibleMaximum) * 1.12 / 4) * 4)
        // Keep axis ticks regular and readable. Risk is shown by its own rule,
        // never as an irregular tick that can crowd the 100% peak label.
        let highestAxisPercent = Int(ceil(yMaximum / max(store.peakLoad, 0.001) * 100 / 50) * 50)
        let yAxisValues = stride(from: 0, through: highestAxisPercent, by: 50)
            .map { Double($0) / 100 * store.peakLoad }
            .filter { $0 <= yMaximum }

        return VStack(alignment: .leading, spacing: 11) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("DZIENNIK + WYKRES").sectionEyebrow()
                    Text("Fermentacja")
                        .font(.system(size: 19, weight: .regular, design: .serif))
                        .foregroundStyle(Palette.text)
                }
                Spacer()
                Image(systemName: "chart.xyaxis.line")
                    .foregroundStyle(Palette.gold)
                    .font(.system(size: 16))
            }

            HStack(spacing: 6) {
                ForEach(FermentationChartRange.allCases, id: \.rawValue) { range in
                    Button {
                        withAnimation(.snappy(duration: 0.28)) {
                            chartRange = range
                            selectedHour = nil
                        }
                    } label: {
                        Text(range.title)
                            .font(.system(size: 11, weight: chartRange == range ? .bold : .medium, design: .rounded))
                            .foregroundStyle(chartRange == range ? Palette.text : Palette.secondary)
                            .padding(.horizontal, 11)
                            .frame(minHeight: 32)
                            .background(chartRange == range ? Palette.tomato.opacity(0.28) : Palette.surface, in: Capsule())
                            .overlay(Capsule().stroke(chartRange == range ? Palette.tomatoPale.opacity(0.42) : Palette.line.opacity(0.55), lineWidth: 0.7))
                    }
                    .buttonStyle(TactileButtonStyle())
                    .accessibilityIdentifier("fermentation-chart-range-\(range.rawValue)")
                    .accessibilityAddTraits(chartRange == range ? .isSelected : [])
                }

                Spacer(minLength: 2)

                Button {
                    withAnimation(.spring(response: 0.34, dampingFraction: 0.78)) {
                        chartRange = .all
                        selectedHour = min(fullEnd, max(0, store.elapsedHours))
                    }
                } label: {
                    Label("Teraz", systemImage: "scope")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundStyle(Palette.tomatoPale)
                        .padding(.horizontal, 10)
                        .frame(minHeight: 32)
                        .background(Palette.tomato.opacity(0.13), in: Capsule())
                        .overlay(Capsule().stroke(Palette.tomatoPale.opacity(0.28), lineWidth: 0.7))
                }
                .buttonStyle(TactileButtonStyle())
                .disabled(!store.batchStarted)
                .opacity(store.batchStarted ? 1 : 0.42)
                .accessibilityIdentifier("fermentation-chart-now")
            }

            Chart {
                if store.batchStarted, let peakPoint, let riskPoint {
                    RectangleMark(
                        xStart: .value("Szczyt", peakPoint.hour),
                        xEnd: .value("Ryzyko", max(peakPoint.hour + 0.25, riskPoint.hour)),
                        yStart: .value("Dół", 0),
                        yEnd: .value("Górna granica", yMaximum)
                    )
                    .foregroundStyle(Palette.tomato.opacity(0.075))
                }

                ForEach(store.batchStarted ? visiblePoints : []) { point in
                    AreaMark(
                        x: .value("Godziny od wyrobienia", point.hour),
                        yStart: .value("Początek", 0),
                        yEnd: .value("Postęp fermentacji", min(yMaximum, point.index)),
                        series: .value("Odcinek", point.projected ? "Prognoza" : "Zapis")
                    )
                    .foregroundStyle(point.projected ? Palette.gold.opacity(0.12) : Palette.basil.opacity(0.16))
                    .interpolationMethod(.catmullRom)

                    LineMark(
                        x: .value("Godziny od wyrobienia", point.hour),
                        y: .value("Postęp fermentacji", min(yMaximum, point.index)),
                        series: .value("Rodzaj", point.projected ? "Prognoza" : "Rzeczywiste")
                    )
                    .lineStyle(StrokeStyle(lineWidth: point.projected ? 2.2 : 2.9, lineCap: .round, dash: point.projected ? [5, 4] : []))
                    .foregroundStyle(point.projected ? Palette.gold : Palette.basil)
                    .interpolationMethod(.catmullRom)
                }

                if let mix = store.mixEvent {
                    ForEach(store.events.filter { $0.date >= mix.date && $0.date <= .now }) { event in
                        let hour = max(0, event.date.timeIntervalSince(mix.date) / 3600)
                        if hour <= chartEnd {
                            PointMark(
                                x: .value("Etap zapisany", hour),
                                y: .value("Fermentacja przy etapie", min(yMaximum, store.currentLoadAt(hour: hour)))
                            )
                            .symbolSize(event.stage == .measurement ? 34 : 58)
                            .foregroundStyle(event.stage == .measurement ? Palette.gold : Palette.basil)
                        }
                    }
                }

                if store.batchStarted {
                    RuleMark(y: .value("Szczyt modelu", store.peakLoad))
                        .lineStyle(StrokeStyle(lineWidth: 0.9, dash: [3, 4]))
                        .foregroundStyle(Palette.dough.opacity(0.52))
                        .annotation(position: .top, alignment: .trailing) {
                            Text("100% · SZCZYT")
                                .font(.system(size: 9, weight: .bold, design: .rounded))
                                .tracking(0.5)
                                .foregroundStyle(Palette.dough)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 4)
                                .background(Palette.surface.opacity(0.94), in: Capsule())
                        }
                }

                if store.batchStarted, let peakPoint {
                    PointMark(
                        x: .value("Szczyt", peakPoint.hour),
                        y: .value("Szczyt", store.peakLoad)
                    )
                    .symbolSize(72)
                    .foregroundStyle(Palette.dough)
                }

                if store.batchStarted, let riskPoint {
                    RuleMark(y: .value("Ryzyko przefermentowania", store.riskLoad))
                        .lineStyle(StrokeStyle(lineWidth: 0.9, dash: [2, 4]))
                        .foregroundStyle(Palette.tomatoPale.opacity(0.78))
                        .annotation(position: .top, alignment: .leading) {
                            Text("RYZYKO")
                                .font(.system(size: 9, weight: .bold, design: .rounded))
                                .tracking(0.5)
                                .foregroundStyle(Palette.tomatoPale)
                        }
                    PointMark(
                        x: .value("Początek ryzyka", riskPoint.hour),
                        y: .value("Ryzyko", store.riskLoad)
                    )
                    .symbolSize(64)
                    .foregroundStyle(Palette.tomatoPale)
                }

                if store.batchStarted, store.elapsedHours <= chartEnd {
                    RuleMark(x: .value("Teraz", store.elapsedHours))
                        .lineStyle(StrokeStyle(lineWidth: 1.2, dash: [3, 3]))
                        .foregroundStyle(Palette.tomatoPale.opacity(0.9))
                    PointMark(
                        x: .value("Teraz", store.elapsedHours),
                        y: .value("Aktualny model", min(yMaximum, store.currentLoad))
                    )
                    .symbolSize(76)
                    .foregroundStyle(Palette.text)
                    .annotation(position: .top, spacing: 7) {
                        ChartNowBadge()
                    }
                }

                if let selectedHour, selectedHour <= chartEnd {
                    let selectedLoad = selectedHour <= store.elapsedHours
                        ? store.currentLoadAt(hour: selectedHour)
                        : store.projectedLoadAt(hour: selectedHour)
                    RuleMark(x: .value("Wybrany czas", selectedHour))
                        .lineStyle(StrokeStyle(lineWidth: 1.4))
                        .foregroundStyle(Palette.text.opacity(0.8))
                    PointMark(
                        x: .value("Wybrany czas", selectedHour),
                        y: .value("Wartość w wybranym czasie", min(yMaximum, selectedLoad))
                    )
                    .symbolSize(104)
                    .foregroundStyle(Palette.text)
                    .annotation(position: .top, spacing: 7) {
                        Text(durationLabel(selectedHour))
                            .font(.system(size: 10, weight: .bold, design: .rounded))
                            .foregroundStyle(Palette.background)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 5)
                            .background(Palette.text, in: Capsule())
                    }
                }
            }
            .chartXScale(domain: 0...chartEnd)
            .chartYScale(domain: 0...yMaximum)
            .chartXAxis {
                AxisMarks(values: .automatic(desiredCount: chartEnd <= 24 ? 5 : 6)) { value in
                    AxisGridLine().foregroundStyle(Palette.line.opacity(0.55))
                    AxisValueLabel {
                        if let hours = value.as(Double.self) {
                            Text("\(Int(hours)) h")
                                .font(.system(size: 10, weight: .medium, design: .rounded))
                                .foregroundStyle(Palette.muted)
                        }
                    }
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading, values: yAxisValues) { value in
                    AxisGridLine().foregroundStyle(Palette.line.opacity(0.42))
                    AxisValueLabel {
                        if let index = value.as(Double.self) {
                            Text(index == 0 ? "0" : "\(Int((index / store.peakLoad * 100).rounded()))%")
                                .font(.system(size: 10, weight: .medium, design: .rounded))
                                .foregroundStyle(Palette.muted)
                        }
                    }
                }
            }
            .chartPlotStyle { plot in
                plot
                    .background(Palette.surface.opacity(0.28))
                    .overlay {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .stroke(Palette.line.opacity(0.42), lineWidth: 0.7)
                    }
                    .overlay {
                        if !store.batchStarted {
                            Text("Zapisz wyrobienie, aby rozpocząć wykres")
                                .font(.system(size: 11, weight: .medium, design: .rounded))
                                .foregroundStyle(Palette.muted)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 14)
                        }
                    }
            }
            .chartOverlay { proxy in
                GeometryReader { geometry in
                    Rectangle()
                        .fill(.clear)
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged { value in
                                    guard let plotFrame = proxy.plotFrame else { return }
                                    let plotRect = geometry[plotFrame]
                                    guard plotRect.insetBy(dx: -8, dy: 0).contains(value.location) else { return }
                                    let x = min(plotRect.width, max(0, value.location.x - plotRect.minX))
                                    guard let hour: Double = proxy.value(atX: x) else { return }
                                    let snapped = min(chartEnd, max(0, (hour * 4).rounded() / 4))
                                    if selectedHour != snapped {
                                        withAnimation(.snappy(duration: 0.16)) {
                                            selectedHour = snapped
                                        }
                                    }
                                }
                        )
                }
            }
            .frame(height: 226)
            .accessibilityLabel("Wykres fermentacji. Dotknij lub przesuwaj palcem, aby wybrać czas.")
            .animation(.easeInOut(duration: 0.55), value: store.currentLoad)
            .animation(.snappy(duration: 0.35), value: store.events.count)

            HStack(spacing: 10) {
                LegendDot(color: Palette.basil, title: "zapis")
                LegendDot(color: Palette.gold, title: "prognoza")
                LegendDot(color: Palette.dough, title: "szczyt")
                LegendDot(color: Palette.tomatoPale, title: "ryzyko")
                LegendDot(color: Palette.text, title: "teraz")
            }
            .font(.system(size: 10, design: .rounded))

            Text("Przeliczono · \(refreshedAt.formatted(date: .omitted, time: .shortened)) · punkt co 15 min")
                .font(.system(size: 10, design: .rounded))
                .foregroundStyle(Palette.muted)

            if let selectedHour, selectedHour <= chartEnd {
                let load = selectedHour <= store.elapsedHours
                    ? store.currentLoadAt(hour: selectedHour)
                    : store.projectedLoadAt(hour: selectedHour)
                selectedPointCard(hour: selectedHour, load: load, maxHour: chartEnd)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            } else {
                Text(store.batchStarted ? "Przeciągnij palcem po wykresie, aby sprawdzić konkretny moment. Krok odczytu: 15 minut." : "Po zapisaniu wyrobienia wykres zacznie pokazywać czas i prognozę.")
                    .font(.system(size: 11, design: .rounded))
                    .foregroundStyle(Palette.secondary)
                    .padding(.top, 1)
            }
        }
        .labCard(padding: 15)
        .animation(.easeOut(duration: 0.2), value: selectedHour)
        .sensoryFeedback(.selection, trigger: chartRange)
    }

    private var timeline: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text("DIARIO · DZIENNIK").sectionEyebrow()
                    Text("Rzeczywiste etapy").font(.system(size: 18, weight: .regular, design: .serif)).foregroundStyle(Palette.text)
                }
                Spacer()
            }
            if store.sortedEvents.isEmpty {
                Text("Jeszcze nic nie zapisano. Kliknij „Zrobione teraz” po wykonaniu pierwszego etapu.")
                    .font(.system(size: 11, design: .rounded))
                    .foregroundStyle(Palette.secondary)
                    .padding(.vertical, 9)
            } else {
                Text("Dotknij wpisu, aby go poprawić. Przytrzymaj lub przesuń w lewo, aby go usunąć.")
                    .font(.system(size: 11, design: .rounded))
                    .foregroundStyle(Palette.muted)
                ForEach(store.sortedEvents.prefix(16)) { event in
                    Button {
                        editingEvent = event
                        eventStage = event.stage
                        showingEvent = true
                    } label: {
                        EventRow(event: event, style: store.recipe.style)
                    }
                    .buttonStyle(.plain)
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button("Usuń", systemImage: "trash", role: .destructive) {
                            pendingDeleteID = event.id
                            showingDeleteConfirmation = true
                        }
                    }
                    .contextMenu {
                        Button("Usuń zapis", systemImage: "trash", role: .destructive) {
                            pendingDeleteID = event.id
                            showingDeleteConfirmation = true
                        }
                    }
                }
            }
        }
        .labCard()
    }

    private var planEditor: some View {
        VStack(alignment: .leading, spacing: 10) {
            DisclosureGroup(isExpanded: $advancedPlanOpen) {
                VStack(alignment: .leading, spacing: 13) {
                    Text("To orientacyjne czasy, które model wykorzystuje do prognozy. Zapisane faktyczne godziny zawsze mają pierwszeństwo.")
                        .font(.system(size: 11, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                    HStack(spacing: 10) {
                        NumericField(title: "ODPOCZYNEK MASY", value: $store.plan.bulkMinutes, unit: "min", range: 0...600, step: 10, precision: 0)
                        NumericField(title: store.recipe.style.isPanStyle ? "CIASTO POZA LODÓWKĄ" : "KULKI POZA LODÓWKĄ", value: $store.plan.ballRoomHours, unit: "h", range: 0...36, step: 0.5)
                    }
                    HStack(spacing: 10) {
                        NumericField(title: "CHŁODZENIE", value: $store.plan.fridgeHours, unit: "h", range: 0...168, step: 1, precision: 0)
                        NumericField(title: "CZAS PO WYJĘCIU", value: $store.plan.finalHours, unit: "h", range: 0...12, step: 0.5)
                    }
                    HStack(spacing: 10) {
                        NumericField(title: "TEMP. KUCHNI", value: $store.plan.roomTemp, unit: "°C", range: 10...35, step: 0.5)
                        NumericField(title: "TEMP. LODÓWKI", value: $store.plan.fridgeTemp, unit: "°C", range: -2...12, step: 0.5)
                    }
                }
                .padding(.top, 11)
            } label: {
                HStack {
                    Image(systemName: "slider.horizontal.3").foregroundStyle(Palette.gold)
                    Text("Plan i temperatury").font(.system(size: 13, weight: .semibold, design: .rounded)).foregroundStyle(Palette.text)
                    Spacer()
                    Text("EDYTUJ").font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(Palette.secondary)
                }
            }
            .tint(Palette.gold)
        }
        .labCard()
        .onChange(of: store.plan) { _, _ in store.save() }
    }

    private var modelFootnote: some View {
        HStack(alignment: .top, spacing: 7) {
            Image(systemName: "info.circle").foregroundStyle(Palette.gold)
            Text("Model integruje temperaturę, czas, typ i dawkę zaczynu, hydrację, sól oraz cukier. Moc mąki i hydracja korygują szacowane okno odporności. To prognoza, nie pomiar wzrostu: oceniaj objętość, pęcherzyki, zapach i napięcie ciasta.")
                .font(.system(size: 11, design: .rounded))
                .foregroundStyle(Palette.muted)
                .lineSpacing(2)
        }
        .padding(.horizontal, 2)
        .padding(.bottom, 8)
    }

    private func openEvent(_ stage: DoughStage) {
        editingEvent = nil
        eventStage = stage
        showingEvent = true
    }

    private func color(for status: ProcessAdvice.Status) -> Color {
        switch status {
        case .waiting: Palette.chalkBlue
        case .ready: Palette.basil
        case .caution: Palette.gold
        case .risk: Palette.tomatoPale
        }
    }
    private func label(for status: ProcessAdvice.Status) -> String {
        switch status {
        case .waiting: "OBSERWUJ"
        case .ready: "NASTĘPNY RUCH"
        case .caution: "SPRAWDŹ"
        case .risk: "RYZYKO"
        }
    }
    private func statusFor(_ load: Double) -> String {
        if load > store.riskLoad { return "po szczycie" }
        if load > store.peakLoad * 0.78 { return "okno użycia" }
        return "fermentacja trwa"
    }

    private func durationLabel(_ hours: Double) -> String {
        let totalMinutes = max(0, Int((hours * 60).rounded()))
        let wholeHours = totalMinutes / 60
        let minutes = totalMinutes % 60
        if wholeHours == 0 { return "\(minutes) min" }
        if minutes == 0 { return "\(wholeHours) h" }
        return "\(wholeHours) h \(minutes) min"
    }

    private func selectedPointCard(hour: Double, load: Double, maxHour: Double) -> some View {
        let nearest = nearestEvent(to: hour)
        let pointColor = selectedColor(for: load)
        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: nearest == nil ? "chart.xyaxis.line" : "point.topleft.down.curvedto.point.bottomright.up")
                    .foregroundStyle(pointColor)
                Text("PUNKT NA WYKRESIE").sectionEyebrow()
                Spacer()
                Button {
                    withAnimation(.easeOut(duration: 0.18)) { selectedHour = nil }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 17))
                        .foregroundStyle(Palette.muted)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Zamknij szczegóły punktu")
            }

            HStack(alignment: .firstTextBaseline) {
                Text("Po \(durationLabel(hour))")
                    .font(.system(size: 20, weight: .regular, design: .serif))
                    .foregroundStyle(Palette.text)
                Spacer()
                Text("\(Int(load / store.peakLoad * 100))% SZCZYTU")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .tracking(0.6)
                    .foregroundStyle(pointColor)
            }

            ProgressView(value: min(1.5, max(0, load / store.peakLoad)), total: 1.5)
                .tint(pointColor)
                .accessibilityLabel("Modelowany postęp fermentacji")

            HStack(alignment: .center, spacing: 8) {
                Text(statusFor(load).capitalized)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundStyle(pointColor)
                Spacer(minLength: 4)
                if let nearest {
                    Button {
                        editingEvent = nearest
                        eventStage = nearest.stage
                        showingEvent = true
                    } label: {
                        Label("Edytuj zapis", systemImage: "pencil")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundStyle(Palette.dough)
                            .padding(.horizontal, 11)
                            .frame(minHeight: 36)
                            .background(Palette.surface, in: Capsule())
                    }
                    .buttonStyle(.plain)
                } else {
                    Text("Prognoza · brak zapisu w pobliżu")
                        .font(.system(size: 10, weight: .medium, design: .rounded))
                        .foregroundStyle(Palette.muted)
                        .lineLimit(1)
                }
            }

            HStack(spacing: 9) {
                Button {
                    withAnimation(.easeOut(duration: 0.16)) { selectedHour = max(0, hour - 0.25) }
                } label: {
                    Label("−15 min", systemImage: "minus")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .frame(maxWidth: .infinity, minHeight: 34)
                        .background(Palette.surface, in: Capsule())
                }
                .disabled(hour <= 0)
                .opacity(hour <= 0 ? 0.42 : 1)

                Button {
                    withAnimation(.easeOut(duration: 0.16)) { selectedHour = min(maxHour, hour + 0.25) }
                } label: {
                    Label("+15 min", systemImage: "plus")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .frame(maxWidth: .infinity, minHeight: 34)
                        .background(Palette.surface, in: Capsule())
                }
                .disabled(hour >= maxHour)
                .opacity(hour >= maxHour ? 0.42 : 1)
            }
            .foregroundStyle(Palette.secondary)
            .buttonStyle(TactileButtonStyle())

            if let nearest {
                HStack(spacing: 6) {
                    Text(nearest.stage.short(for: store.recipe.style))
                        .foregroundStyle(Palette.secondary)
                    Text("· \(nearest.date.formatted(date: .omitted, time: .shortened))")
                        .foregroundStyle(Palette.muted)
                    if let temperature = nearest.doughTemp {
                        Text("· ciasto \(temperature.formatted(.number.precision(.fractionLength(1))))°C")
                            .foregroundStyle(Palette.muted)
                    }
                }
                .font(.system(size: 10, weight: .medium, design: .rounded))
                .lineLimit(1)
            }
        }
        .padding(13)
        .background(Palette.raised.opacity(0.92), in: RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 2).fill(pointColor).frame(width: 3).padding(.vertical, 12)
        }
        .transition(.opacity.combined(with: .move(edge: .top)))
    }

    private func nearestEvent(to hour: Double) -> DoughEvent? {
        guard let mix = store.mixEvent else { return nil }
        let target = mix.date.addingTimeInterval(hour * 3600)
        guard let event = store.events
            .filter({ $0.date >= mix.date })
            .min(by: { abs($0.date.timeIntervalSince(target)) < abs($1.date.timeIntervalSince(target)) }),
              abs(event.date.timeIntervalSince(target)) <= 45 * 60 else { return nil }
        return event
    }

    private func selectedColor(for load: Double) -> Color {
        if load > store.riskLoad { return Palette.tomatoPale }
        if load > store.peakLoad * 0.78 { return Palette.gold }
        return Palette.basil
    }

    private func symbol(for status: ProcessAdvice.Status) -> String {
        switch status {
        case .waiting: "hourglass"
        case .ready: "arrow.right.circle.fill"
        case .caution: "eye.fill"
        case .risk: "exclamationmark.triangle.fill"
        }
    }
}

struct SummaryMetric: View {
    var title: String
    var value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.system(size: 11, weight: .bold, design: .rounded)).tracking(0.9).foregroundStyle(Palette.muted)
            Text(value).font(.system(size: 12, weight: .medium, design: .serif)).foregroundStyle(Palette.text).lineLimit(1).minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.leading, 9)
        .overlay(alignment: .leading) {
            if title != "NASTAW" { Rectangle().fill(Palette.line).frame(width: 0.6).padding(.vertical, 1) }
        }
    }
}

struct LegendDot: View {
    var color: Color
    var title: String
    var body: some View {
        HStack(spacing: 5) {
            Circle().fill(color).frame(width: 5, height: 5)
            Text(title).foregroundStyle(Palette.secondary)
        }
    }
}

struct EventRow: View {
    var event: DoughEvent
    var style: PizzaStyle
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text(event.date.formatted(date: .omitted, time: .shortened))
                .font(.system(size: 12, weight: .medium, design: .serif))
                .foregroundStyle(Palette.gold)
                .frame(width: 43, alignment: .leading)
            VStack(alignment: .leading, spacing: 4) {
                Text(event.stage.short(for: style))
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(Palette.text)
                HStack(spacing: 6) {
                    if let temp = event.doughTemp { Text("ciasto \(temp, specifier: "%.1f")°C") }
                    if let temp = event.environmentTemp { Text("miejsce \(temp, specifier: "%.1f")°C") }
                    if event.appearance != .unknown { Text(event.appearance.title.lowercased()) }
                    if !event.note.isEmpty { Text(event.note) }
                }
                .font(.system(size: 11, design: .rounded))
                .foregroundStyle(Palette.secondary)
                .lineLimit(3)
            }
            Spacer(minLength: 2)
        }
        .padding(.vertical, 9)
        .overlay(alignment: .bottom) { Rectangle().fill(Palette.line.opacity(0.45)).frame(height: 0.6) }
    }
}

struct EventEntrySheet: View {
    private enum TemperatureField: Hashable { case dough, environment }
    @EnvironmentObject private var store: DoughStore
    @Environment(\.dismiss) private var dismiss
    var initialStage: DoughStage
    var existingEvent: DoughEvent?
    @State private var stage: DoughStage
    @State private var doughTemp = ""
    @State private var environmentTemp = ""
    @State private var appearance: DoughAppearance
    @State private var note: String
    @State private var customTime: Bool
    @State private var eventDate: Date
    @State private var validationMessage: String?
    @FocusState private var temperatureFieldFocused: TemperatureField?

    init(initialStage: DoughStage, existingEvent: DoughEvent? = nil) {
        self.initialStage = initialStage
        self.existingEvent = existingEvent
        _stage = State(initialValue: existingEvent?.stage ?? initialStage)
        _doughTemp = State(initialValue: existingEvent?.doughTemp.map { String($0) } ?? "")
        _environmentTemp = State(initialValue: existingEvent?.environmentTemp.map { String($0) } ?? "")
        _appearance = State(initialValue: existingEvent?.appearance ?? .unknown)
        _note = State(initialValue: existingEvent?.note ?? "")
        _customTime = State(initialValue: existingEvent != nil)
        _eventDate = State(initialValue: existingEvent?.date ?? .now)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Etap", selection: $stage) {
                        ForEach(DoughStage.allCases.filter { $0 != .measurement && $0 != .bulkEnd }) { item in
                            Text(item.title(for: store.recipe.style)).tag(item)
                        }
                        Text(DoughStage.measurement.title).tag(DoughStage.measurement)
                    }
                    .tint(Palette.tomatoPale)
                    if customTime {
                        DatePicker("Godzina zdarzenia", selection: $eventDate, in: allowedEventDates, displayedComponents: [.date, .hourAndMinute])
                            .environment(\.locale, Locale(identifier: "pl_PL"))
                    } else {
                        HStack {
                            Label("Zapiszę aktualną godzinę", systemImage: "clock")
                            Spacer()
                            Text(Date.now.formatted(date: .omitted, time: .shortened))
                                .foregroundStyle(Palette.gold)
                        }
                    }
                    Toggle("Zmień godzinę", isOn: $customTime)
                        .tint(Palette.tomato)
                } header: {
                    Text("Co właśnie się stało?")
                } footer: {
                    Text("Jeśli etap się opóźni, wpisz prawdziwą godzinę. Nie przesuwaj wstecz wcześniejszych zapisów.")
                }

                Section {
                    TextField("np. 23,5", text: $doughTemp)
                        .keyboardType(.decimalPad)
                        .focused($temperatureFieldFocused, equals: .dough)
                    TextField(stage == .fridge ? "Temperatura lodówki · °C" : "Temperatura kuchni / miejsca · °C", text: $environmentTemp)
                        .keyboardType(.decimalPad)
                        .focused($temperatureFieldFocused, equals: .environment)
                } header: {
                    Text("Temperatury · opcjonalne, ale pomocne")
                } footer: {
                    Text("Przy powtarzanych pomiarach model lepiej uwzględnia zmianę temperatury ciasta, kuchni i lodówki.")
                }

                if let validationMessage {
                    Section {
                        Label(validationMessage, systemImage: "exclamationmark.triangle.fill")
                            .font(.footnote)
                            .foregroundStyle(Palette.tomatoPale)
                    }
                }

                Section("Co widzisz?") {
                    Picker("Wygląd ciasta", selection: $appearance) {
                        ForEach(DoughAppearance.allCases) { item in
                            Text(item.title).tag(item)
                        }
                    }
                    .tint(Palette.gold)
                    TextField("Notatka (opcjonalnie)", text: $note, axis: .vertical)
                        .lineLimit(2...4)
                }

                if stage == .mix {
                    Section {
                        Text("To będzie punkt startowy wykresu. Temperatura po wyrabianiu pomaga oszacować, jak szybko ciasto ruszy.")
                            .font(.footnote)
                            .foregroundStyle(Palette.secondary)
                    } header: {
                        Text("Początek procesu")
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Palette.background)
            .navigationTitle(stage == .measurement ? "Pomiar" : stage.short(for: store.recipe.style))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Wróć") { dismiss() }.foregroundStyle(Palette.secondary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Zapisz") { save() }.fontWeight(.semibold).foregroundStyle(Palette.tomatoPale)
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Gotowe") { temperatureFieldFocused = nil }
                        .tint(Palette.tomatoPale)
                }
            }
            .tint(Palette.tomatoPale)
        }
        .preferredColorScheme(.dark)
    }

    private func parse(_ value: String) -> Double? {
        let normalized = value.replacingOccurrences(of: ",", with: ".").replacingOccurrences(of: " ", with: "")
        guard let parsed = Double(normalized), parsed.isFinite else { return nil }
        return parsed
    }

    private func save() {
        let dough = parse(doughTemp)
        let environment = parse(environmentTemp)
        let hasDoughValue = !doughTemp.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let hasEnvironmentValue = !environmentTemp.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        guard !hasDoughValue || (dough.map { (0...45).contains($0) } ?? false) else {
            validationMessage = "Temperatura ciasta musi mieścić się w zakresie 0–45°C."
            return
        }
        guard !hasEnvironmentValue || (environment.map { (-10...50).contains($0) } ?? false) else {
            validationMessage = "Temperatura miejsca musi mieścić się w zakresie −10–50°C."
            return
        }
        validationMessage = nil
        let date = customTime ? eventDate : .now
        if var event = existingEvent {
            event.stage = stage
            event.date = date
            event.doughTemp = dough
            event.environmentTemp = environment
            event.appearance = appearance
            event.note = note.trimmingCharacters(in: .whitespacesAndNewlines)
            store.updateEvent(event)
        } else {
            store.addEvent(stage: stage, date: date, doughTemp: dough, environmentTemp: environment, appearance: appearance, note: note)
        }
        dismiss()
    }

    private var allowedEventDates: ClosedRange<Date> {
        let otherEvents = store.events.filter { $0.id != existingEvent?.id }
        let prior = otherEvents.filter { $0.date <= eventDate }.max(by: { $0.date < $1.date })?.date
        let next = otherEvents.filter { $0.date >= eventDate }.min(by: { $0.date < $1.date })?.date
        let lower = prior ?? otherEvents.map(\.date).min() ?? Date(timeIntervalSince1970: 0)
        let upper = min(next ?? .now, .now)
        return min(lower, upper)...max(lower, upper)
    }
}

