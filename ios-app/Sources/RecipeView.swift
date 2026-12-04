import SwiftUI

struct RecipeView: View {
    @EnvironmentObject private var store: DoughStore
    @Environment(\.openURL) private var openURL
    @State private var advancedOpen = false
    @State private var blendOpen = false

    private var recipe: Binding<DoughRecipe> { $store.recipe }

    var body: some View {
        ScreenShell(
            section: "Il tuo banco · 01",
            title: "Ciasto, po swojemu.",
            subtitle: "Ustaw nastaw. Gramatury przeliczają się od razu, a receptura zostaje u Ciebie.",
            art: true
        ) {
            VStack(alignment: .leading, spacing: 15) {
                stylePicker
                sizeCard
                flourCard
                leavenCard
                ratiosCard
                ingredientCard
                Button {
                    openURL(URL(string: "pizzalab://process")!)
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Przejdź do fermentacji")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                            Text(store.batchStarted ? "Wróć do aktywnego procesu" : "Otwórz dziennik i zacznij, gdy wyrobisz")
                                .font(.system(size: 11, weight: .regular, design: .rounded))
                                .opacity(0.82)
                        }
                        Spacer()
                        Image(systemName: "arrow.right")
                            .font(.system(size: 16, weight: .medium))
                    }
                    .foregroundStyle(Palette.background)
                    .padding(.horizontal, 17)
                    .frame(minHeight: 62)
                    .background {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(LinearGradient(colors: [Palette.berry, Palette.tomatoPale], startPoint: .topLeading, endPoint: .bottomTrailing))
                    }
                    .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(Palette.text.opacity(0.13), lineWidth: 0.8))
                    .shadow(color: Palette.berry.opacity(0.18), radius: 13, y: 5)
                }
                .buttonStyle(TactileButtonStyle())
                .padding(.top, 1)

                HStack(spacing: 7) {
                    Image(systemName: "lock.fill").font(.system(size: 11))
                    Text("Zapis lokalny · bez konta · działa w trybie offline")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                }
                .foregroundStyle(Palette.muted)
                .frame(maxWidth: .infinity)
                .padding(.top, 2)
            }
        }
        .onChange(of: store.recipe) { _, _ in store.save() }
        .environment(\.locale, Locale(identifier: "pl_PL"))
        .animation(.snappy(duration: 0.24), value: store.recipe)
    }

    private var stylePicker: some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack {
                Text("PUNKT STARTOWY").sectionEyebrow()
                Spacer()
                Text("wartości możesz zmienić").font(.system(size: 11, design: .rounded)).foregroundStyle(Palette.muted)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 9) {
                    ForEach(PizzaStyle.allCases) { style in
                        let selected = store.recipe.style == style
                        Button {
                            withAnimation(.spring(response: 0.34, dampingFraction: 0.78)) { apply(style) }
                        } label: {
                            VStack(alignment: .leading, spacing: 5) {
                                Text(String((PizzaStyle.allCases.firstIndex(of: style) ?? 0) + 1))
                                    .font(.system(size: 14, weight: .regular, design: .serif).italic())
                                    .foregroundStyle(selected ? Palette.tomatoPale : Palette.muted)
                                Text(style.title)
                                    .font(.system(size: 14, weight: .semibold, design: .serif))
                                    .foregroundStyle(selected ? Palette.text : Palette.secondary)
                                Text(style.subtitle)
                                    .font(.system(size: 11, weight: .medium, design: .rounded))
                                    .foregroundStyle(Palette.secondary)
                            }
                            .frame(width: 106, height: 74, alignment: .leading)
                            .padding(.horizontal, 12)
                            .background(selected ? Palette.tomato.opacity(0.22) : Palette.surface.opacity(0.58), in: RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))
                            .overlay {
                                RoundedRectangle(cornerRadius: Palette.corner, style: .continuous)
                                    .stroke(selected ? Palette.tomatoPale.opacity(0.78) : Palette.line.opacity(0.24), lineWidth: selected ? 1.1 : 0.6)
                            }
                        }
                        .buttonStyle(TactileButtonStyle())
                    }
                }
            }
            Text("Szablon ustawia mąkę bazową, hydrację, sól, oliwę i przykładowe czasy. Liczba kulek albo blach zmienia się bez zmiany całej masy. Zaczyn, dawka i temperatury zostają Twoje.")
                .font(.system(size: 11, design: .rounded))
                .foregroundStyle(Palette.secondary)
                .lineSpacing(2)
        }
    }

    private func apply(_ style: PizzaStyle) {
        let previousPanStyle = store.recipe.style.isPanStyle
        let newPanStyle = style.isPanStyle
        let totalWeight = store.recipe.totalWeight
        store.recipe.style = style
        if !previousPanStyle && newPanStyle {
            store.recipe.count = 1
            store.recipe.ballWeight = totalWeight
        } else if previousPanStyle && !newPanStyle {
            store.recipe.count = 4
            store.recipe.ballWeight = totalWeight / 4
        }
        store.recipe.flourID = style.flourID
        store.recipe.blendFlourID = ""
        store.recipe.blendPercent = 0
        store.recipe.hydration = style.hydration
        store.recipe.salt = style.salt
        store.recipe.oil = style.oil
        store.recipe.sugar = 0

        let fermentation = style.defaultFermentation
        store.plan.bulkMinutes = fermentation.bulkMinutes
        store.plan.ballRoomHours = fermentation.roomHours
        store.plan.fridgeHours = fermentation.fridgeHours
        store.plan.finalHours = fermentation.finalHours
        store.save()
    }

    private var sizeCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            let panStyle = store.recipe.style.isPanStyle
            CardHeading(number: "01", title: panStyle ? "Ile blach?" : "Ile kulek?", subtitle: "Ustaw wielkość partii")
            VStack(alignment: .leading, spacing: 6) {
                Text("NAZWA PARTII").sectionEyebrow()
                TextField("np. Napoletana na sobotę", text: recipe.name)
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundStyle(Palette.text)
                    .textInputAutocapitalization(.sentences)
                    .submitLabel(.done)
                    .padding(.horizontal, 12)
                    .frame(height: 46)
                    .background(Palette.raised, in: RoundedRectangle(cornerRadius: 13, style: .continuous))
                    .accessibilityLabel("Nazwa partii ciasta")
            }
            HStack(spacing: 12) {
                WholeNumberField(title: panStyle ? "LICZBA BLACH" : "LICZBA KULEK", value: recipe.count, unit: panStyle ? "bl." : "szt.", range: 1...200)
                NumericField(title: panStyle ? "MASA NA BLACHĘ" : "WAGA KULKI", value: recipe.ballWeight, unit: "g", range: 80...5000, step: 10)
            }
            HStack(alignment: .lastTextBaseline) {
                Text("CAŁY NASTAW").sectionEyebrow()
                Spacer()
                Text("\(store.recipe.totalWeight, format: .number.precision(.fractionLength(0)))")
                    .font(.system(size: 31, weight: .regular, design: .serif))
                    .foregroundStyle(Palette.dough)
                    .contentTransition(.numericText())
                Text("g").font(.system(size: 12, weight: .medium, design: .rounded)).foregroundStyle(Palette.secondary)
            }
            .padding(.top, 5)
        }
        .labCard()
    }

    private var flourCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            CardHeading(number: "02", title: "Mąka", subtitle: "W i typ pomagają wybrać punkt startowy")
            Picker("Mąka bazowa", selection: recipe.flourID) {
                ForEach(Flour.all) { flour in
                    Text("\(flour.country) · \(flour.name)").tag(flour.id)
                }
            }
            .tint(Palette.dough)
            .pickerStyle(.menu)
            .padding(.horizontal, 12)
            .frame(minHeight: 47)
            .background(Palette.raised, in: RoundedRectangle(cornerRadius: 12))

            let flour = store.recipe.activeFlour
            HStack(alignment: .top, spacing: 9) {
                Image(systemName: "info.circle").foregroundStyle(Palette.gold)
                VStack(alignment: .leading, spacing: 3) {
                    Text(flour.strength.map { "W \($0.lowerBound)–\($0.upperBound) · \(flour.type)" } ?? "\(flour.country) · \(flour.type)")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundStyle(Palette.text)
                    Text(flour.use)
                        .font(.system(size: 11, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                }
            }
            .padding(.top, 2)

            DisclosureGroup(isExpanded: $blendOpen) {
                VStack(spacing: 11) {
                    Picker("Druga mąka", selection: recipe.blendFlourID) {
                        Text("Bez domieszki").tag("")
                        ForEach(Flour.all.filter { $0.id != store.recipe.flourID }) { flour in
                            Text("\(flour.country) · \(flour.name)").tag(flour.id)
                        }
                    }
                    .tint(Palette.dough)
                    NumericField(title: "UDZIAŁ DOMIESZKI", value: recipe.blendPercent, unit: "%", range: 0...100, step: 5)
                    HStack(alignment: .firstTextBaseline) {
                        Text("Łącznie mąki")
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundStyle(Palette.secondary)
                        Spacer()
                        Text("\(store.recipe.flourWeight.formatted(.number.precision(.fractionLength(0)))) g")
                            .font(.system(size: 15, weight: .semibold, design: .serif))
                            .foregroundStyle(Palette.dough)
                    }
                    .padding(.top, 3)
                    Text("Udział domieszki liczony jest od tej sumy. Pełne ziarno wprowadzaj stopniowo.")
                        .font(.system(size: 11, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.top, 11)
            } label: {
                HStack {
                    Text("Mieszanka mąk")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                    Spacer()
                    Text("\(store.recipe.flourWeight.formatted(.number.precision(.fractionLength(0)))) g razem")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(Palette.dough)
                }
            }
            .tint(Palette.gold)
        }
        .labCard()
    }

    private var leavenCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            CardHeading(number: "03", title: "Drożdże lub zakwas", subtitle: "Wybierz dokładnie ten produkt, którego używasz")
            Picker("Rodzaj zaczynu", selection: recipe.leaven) {
                ForEach(LeavenKind.allCases) { item in
                    Text(item.title).tag(item)
                }
            }
            .tint(Palette.tomatoPale)
            .pickerStyle(.menu)
            .padding(.horizontal, 12)
            .frame(minHeight: 47)
            .background(Palette.raised, in: RoundedRectangle(cornerRadius: 12))

            NumericField(
                title: store.recipe.leaven == .starter ? "AKTYWNY ZAKWAS · % MĄKI" : "DAWKA PRODUKTU · % MĄKI",
                value: recipe.leavenPercent,
                unit: "%",
                range: 0...40,
                step: store.recipe.leaven == .molino ? 0.05 : 0.01,
                precision: 2
            )
            if store.recipe.leaven == .starter {
                NumericField(title: "HYDRACJA ZAKWASU", value: recipe.starterHydration, unit: "%", range: 50...150, step: 5)
            }
            Text(store.recipe.leaven.helper)
                .font(.system(size: 11, design: .rounded))
                .foregroundStyle(Palette.secondary)
                .lineSpacing(2)
        }
        .labCard()
    }

    private var ratiosCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            DisclosureGroup(isExpanded: $advancedOpen) {
                VStack(spacing: 12) {
                    HStack(spacing: 10) {
                        NumericField(title: "HYDRACJA", value: recipe.hydration, unit: "%", range: 45...100, step: 1)
                        NumericField(title: "SÓL", value: recipe.salt, unit: "%", range: 0...5, step: 0.1, precision: 1)
                    }
                    HStack(spacing: 10) {
                        NumericField(title: "OLIWA", value: recipe.oil, unit: "%", range: 0...12, step: 0.1, precision: 1)
                        NumericField(title: "CUKIER", value: recipe.sugar, unit: "%", range: 0...12, step: 0.1, precision: 1)
                    }
                    Text("Procenty piekarskie liczone od całej mąki. Przecinek dziesiętny jest obsługiwany.")
                        .font(.system(size: 11, design: .rounded))
                        .foregroundStyle(Palette.muted)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.top, 12)
            } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Proporcje i dodatki").font(.system(size: 14, weight: .semibold, design: .rounded)).foregroundStyle(Palette.text)
                        Text("\(Int(store.recipe.hydration))% wody · \(store.recipe.salt, specifier: "%.1f")% soli")
                            .font(.system(size: 11, design: .rounded)).foregroundStyle(Palette.secondary)
                    }
                    Spacer()
                    Text("EDYTUJ").font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(Palette.gold)
                }
            }
            .tint(Palette.gold)
        }
        .labCard()
    }

    private var ingredientCard: some View {
        let r = store.recipe
        let blend = r.blendFlourID.isEmpty ? 0 : min(1, max(0, r.blendPercent / 100))
        let baseFlour = r.flourWeight * (1 - blend)
        let secondFlour = r.flourWeight * blend
        return VStack(alignment: .leading, spacing: 0) {
            CardHeading(number: "04", title: "Do odważenia", subtitle: "Masa na cały nastaw · \(r.flourWeight.formatted(.number.precision(.fractionLength(0)))) g mąki")
                .padding(.bottom, 8)
            IngredientRow(name: Flour.all.first(where: { $0.id == r.flourID })?.name ?? "Mąka bazowa", grams: baseFlour)
            if blend > 0, let second = Flour.all.first(where: { $0.id == r.blendFlourID }) {
                IngredientRow(name: second.name, grams: secondFlour)
            }
            IngredientRow(name: "Woda", grams: r.waterWeight, note: "\(r.hydration.formatted(.number.precision(.fractionLength(1))))% hydracji")
            IngredientRow(name: "Sól", grams: r.saltWeight)
            if r.oil > 0 { IngredientRow(name: "Oliwa", grams: r.oilWeight) }
            if r.sugar > 0 { IngredientRow(name: "Cukier", grams: r.sugarWeight) }
            IngredientRow(name: r.leaven.title, grams: r.yeastWeight, precision: r.yeastWeight < 10 ? 1 : 0, note: "\(r.leavenPercent.formatted(.number.precision(.fractionLength(2))))%")
        }
        .labCard()
    }
}

struct CardHeading: View {
    var number: String
    var title: String
    var subtitle: String
    var body: some View {
        HStack(alignment: .top, spacing: 11) {
            Text(number)
                .font(.system(size: 13, weight: .regular, design: .serif).italic())
                .foregroundStyle(Palette.dough)
                .frame(width: 31, height: 31)
                .background(Palette.tomato.opacity(0.22), in: Circle())
                .overlay(Circle().stroke(Palette.gold.opacity(0.35), lineWidth: 0.7))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 19, weight: .regular, design: .serif))
                    .foregroundStyle(Palette.text)
                Text(subtitle)
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .foregroundStyle(Palette.secondary)
            }
            Spacer(minLength: 0)
        }
    }
}

struct NumericField: View {
    var title: String
    @Binding var value: Double
    var unit: String
    var range: ClosedRange<Double>? = nil
    var step: Double = 1
    var precision: Int = 1
    @State private var draft = ""
    @FocusState private var focused: Bool

    private func formatted(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "pl_PL")
        formatter.numberStyle = .decimal
        formatter.usesGroupingSeparator = false
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = precision
        return formatter.string(from: NSNumber(value: value)) ?? String(value)
    }

    private func commit() {
        let normalized = draft.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ",", with: ".")
        if let parsed = Double(normalized), parsed.isFinite {
            value = range.map { min($0.upperBound, max($0.lowerBound, parsed)) } ?? parsed
        }
        draft = formatted(value)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .tracking(0.65)
                .foregroundStyle(Palette.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            HStack(spacing: 4) {
                TextField("0", text: $draft)
                    .font(.system(size: 22, weight: .regular, design: .serif))
                    .keyboardType(.decimalPad)
                    .foregroundStyle(Palette.text)
                    .accessibilityLabel(title)
                    .focused($focused)
                    .onChange(of: focused) { _, isFocused in if !isFocused { commit() } }
                    .onChange(of: draft) { _, raw in
                        let normalized = raw.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: ",", with: ".")
                        if let parsed = Double(normalized), parsed.isFinite { value = parsed }
                    }
                    .onSubmit { commit(); focused = false }
                    .toolbar {
                        if focused {
                        ToolbarItemGroup(placement: .keyboard) {
                            Spacer()
                            Button("Gotowe") { commit(); focused = false }
                                .tint(Palette.berry)
                        }
                        }
                    }
                Text(unit)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(Palette.muted)
            }
            .padding(.horizontal, 11)
            .frame(height: 47)
            .background(Palette.raised, in: RoundedRectangle(cornerRadius: 13, style: .continuous))
            .onChange(of: value) { _, newValue in if !focused { draft = formatted(newValue) } }
            .onAppear { if !focused { draft = formatted(value) } }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct WholeNumberField: View {
    var title: String
    @Binding var value: Int
    var unit: String
    var range: ClosedRange<Int>
    @State private var draft = ""
    @FocusState private var focused: Bool

    private func commit() {
        let digits = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        if let parsed = Int(digits) { value = min(range.upperBound, max(range.lowerBound, parsed)) }
        draft = String(value)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(Palette.secondary)
            HStack(spacing: 4) {
                TextField("1", text: $draft)
                    .font(.system(size: 22, weight: .regular, design: .serif))
                    .keyboardType(.numberPad)
                    .foregroundStyle(Palette.text)
                    .focused($focused)
                    .onChange(of: focused) { _, isFocused in if !isFocused { commit() } }
                    .onChange(of: draft) { _, raw in if let parsed = Int(raw) { value = parsed } }
                    .onSubmit { commit(); focused = false }
                    .toolbar {
                        if focused {
                        ToolbarItemGroup(placement: .keyboard) {
                            Spacer()
                            Button("Gotowe") { commit(); focused = false }
                                .tint(Palette.berry)
                        }
                        }
                    }
                Text(unit).font(.system(size: 11, weight: .medium, design: .rounded)).foregroundStyle(Palette.muted)
            }
            .padding(.horizontal, 11)
            .frame(height: 47)
            .background(Palette.raised, in: RoundedRectangle(cornerRadius: 13, style: .continuous))
            .onChange(of: value) { _, newValue in if !focused { draft = String(newValue) } }
            .onAppear { if !focused { draft = String(value) } }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct IngredientRow: View {
    var name: String
    var grams: Double
    var precision: Int = 0
    var note: String = ""
    var body: some View {
        HStack(spacing: 9) {
            Circle().fill(colorFor(name)).frame(width: 6, height: 6)
            Text(name)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Palette.text)
                .lineLimit(1)
            if !note.isEmpty {
                Text(note).font(.system(size: 11, design: .rounded)).foregroundStyle(Palette.muted).lineLimit(1)
            }
            Spacer(minLength: 5)
            Text(grams, format: .number.precision(.fractionLength(precision)))
                .font(.system(size: 15, weight: .medium, design: .serif))
                .monospacedDigit()
                .foregroundStyle(Palette.text)
                .contentTransition(.numericText())
            Text("g").font(.system(size: 11, design: .rounded)).foregroundStyle(Palette.secondary)
        }
        .padding(.vertical, 9)
        .overlay(alignment: .bottom) { Rectangle().fill(Palette.line.opacity(0.45)).frame(height: 0.6) }
    }
    private func colorFor(_ name: String) -> Color {
        if name.localizedCaseInsensitiveContains("mąk") || name.localizedCaseInsensitiveContains("flour") { return Palette.dough }
        if name.localizedCaseInsensitiveContains("wod") { return Palette.chalkBlue }
        if name.localizedCaseInsensitiveContains("sol") { return Palette.gold }
        if name.localizedCaseInsensitiveContains("oliw") { return Palette.basil }
        return Palette.tomatoPale
    }
}

