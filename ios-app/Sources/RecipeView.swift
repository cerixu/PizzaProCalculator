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
                                .font(.system(size: 10, weight: .regular, design: .rounded))
                                .opacity(0.82)
                        }
                        Spacer()
                        Image(systemName: "arrow.right")
                            .font(.system(size: 16, weight: .medium))
                    }
                    .foregroundStyle(Palette.background)
                    .padding(.horizontal, 17)
                    .frame(minHeight: 62)
                    .background(Palette.tomatoPale, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, 1)

                HStack(spacing: 7) {
                    Image(systemName: "lock.fill").font(.system(size: 9))
                    Text("Zapis lokalny · bez konta · działa w trybie offline")
                        .font(.system(size: 10, weight: .medium, design: .rounded))
                }
                .foregroundStyle(Palette.muted)
                .frame(maxWidth: .infinity)
                .padding(.top, 2)
            }
        }
        .onChange(of: store.recipe) { _, _ in store.save() }
        .environment(\.locale, Locale(identifier: "pl_PL"))
    }

    private var stylePicker: some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack {
                Text("PUNKT STARTOWY").sectionEyebrow()
                Spacer()
                Text("zmienisz każdy parametr").font(.system(size: 9, design: .rounded)).foregroundStyle(Palette.muted)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 9) {
                    ForEach(PizzaStyle.allCases) { style in
                        let selected = store.recipe.style == style
                        Button {
                            store.recipe.style = style
                            store.recipe.hydration = style.hydration
                            store.recipe.salt = style.salt
                            store.recipe.oil = style.oil
                            store.recipe.sugar = 0
                            store.save()
                        } label: {
                            VStack(alignment: .leading, spacing: 5) {
                                Image(systemName: style.icon)
                                    .font(.system(size: 16, weight: .regular))
                                    .symbolRenderingMode(.hierarchical)
                                    .foregroundStyle(selected ? Palette.tomatoPale : Palette.secondary)
                                Text(style.title)
                                    .font(.system(size: 12, weight: .semibold, design: .serif))
                                    .foregroundStyle(Palette.text)
                                Text(style.subtitle)
                                    .font(.system(size: 8, weight: .medium, design: .rounded))
                                    .foregroundStyle(Palette.secondary)
                            }
                            .frame(width: 106, height: 74, alignment: .leading)
                            .padding(.horizontal, 11)
                            .background(selected ? Palette.tomato.opacity(0.16) : Palette.surface, in: RoundedRectangle(cornerRadius: 13, style: .continuous))
                            .overlay {
                                RoundedRectangle(cornerRadius: 13, style: .continuous)
                                    .stroke(selected ? Palette.tomatoPale.opacity(0.72) : Palette.line.opacity(0.62), lineWidth: selected ? 1.1 : 0.7)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var sizeCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            CardHeading(number: "01", title: "Ile kulek?", subtitle: "Ustaw wielkość partii")
            HStack(spacing: 12) {
                WholeNumberField(title: "LICZBA", value: recipe.count, unit: "szt.", range: 1...200)
                NumericField(title: "WAGA KULKI", value: recipe.ballWeight, unit: "g", range: 80...2000, step: 10)
            }
            HStack(alignment: .lastTextBaseline) {
                Text("CAŁY NASTAW").sectionEyebrow()
                Spacer()
                Text("\(store.recipe.totalWeight, format: .number.precision(.fractionLength(0)))")
                    .font(.system(size: 31, weight: .regular, design: .serif))
                    .foregroundStyle(Palette.dough)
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
                        .font(.system(size: 10, design: .rounded))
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
                    Text("Procent liczony od całej mąki w recepturze. Pełne ziarno wprowadzaj stopniowo.")
                        .font(.system(size: 10, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.top, 11)
            } label: {
                Text("Mieszanka mąk").font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundStyle(Palette.secondary)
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
                .font(.system(size: 10, design: .rounded))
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
                        .font(.system(size: 9, design: .rounded))
                        .foregroundStyle(Palette.muted)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.top, 12)
            } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Proporcje i dodatki").font(.system(size: 14, weight: .semibold, design: .rounded)).foregroundStyle(Palette.text)
                        Text("\(Int(store.recipe.hydration))% wody · \(store.recipe.salt, specifier: "%.1f")% soli")
                            .font(.system(size: 10, design: .rounded)).foregroundStyle(Palette.secondary)
                    }
                    Spacer()
                    Text("EDYTUJ").font(.system(size: 8, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(Palette.gold)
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
            CardHeading(number: "04", title: "Do odważenia", subtitle: "Masa na cały nastaw")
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
                .font(.system(size: 12, weight: .medium, design: .serif).italic())
                .foregroundStyle(Palette.gold)
                .frame(width: 27, height: 27)
                .overlay(Circle().stroke(Palette.gold.opacity(0.55), lineWidth: 0.8))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 17, weight: .regular, design: .serif))
                    .foregroundStyle(Palette.text)
                Text(subtitle)
                    .font(.system(size: 9, weight: .regular, design: .rounded))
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

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 8, weight: .bold, design: .rounded))
                .tracking(1)
                .foregroundStyle(Palette.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            HStack(spacing: 4) {
                TextField("0", value: $value, format: .number.precision(.fractionLength(0...precision)))
                    .font(.system(size: 22, weight: .regular, design: .serif))
                    .keyboardType(.decimalPad)
                    .foregroundStyle(Palette.text)
                    .accessibilityLabel(title)
                Text(unit)
                    .font(.system(size: 10, weight: .medium, design: .rounded))
                    .foregroundStyle(Palette.muted)
            }
            .padding(.horizontal, 11)
            .frame(height: 44)
            .background(Palette.raised.opacity(0.82), in: RoundedRectangle(cornerRadius: 11, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 11, style: .continuous).stroke(Palette.line.opacity(0.65), lineWidth: 0.7))
            .onChange(of: value) { _, newValue in
                guard let range else { return }
                let bounded = min(range.upperBound, max(range.lowerBound, newValue))
                if bounded != newValue { value = bounded }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct WholeNumberField: View {
    var title: String
    @Binding var value: Int
    var unit: String
    var range: ClosedRange<Int>

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.system(size: 8, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(Palette.secondary)
            HStack(spacing: 4) {
                TextField("1", value: $value, format: .number)
                    .font(.system(size: 22, weight: .regular, design: .serif))
                    .keyboardType(.numberPad)
                    .foregroundStyle(Palette.text)
                Text(unit).font(.system(size: 10, weight: .medium, design: .rounded)).foregroundStyle(Palette.muted)
            }
            .padding(.horizontal, 11)
            .frame(height: 44)
            .background(Palette.raised.opacity(0.82), in: RoundedRectangle(cornerRadius: 11, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 11, style: .continuous).stroke(Palette.line.opacity(0.65), lineWidth: 0.7))
            .onChange(of: value) { _, newValue in value = min(range.upperBound, max(range.lowerBound, newValue)) }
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
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundStyle(Palette.text)
                .lineLimit(1)
            if !note.isEmpty {
                Text(note).font(.system(size: 8, design: .rounded)).foregroundStyle(Palette.muted).lineLimit(1)
            }
            Spacer(minLength: 5)
            Text(grams, format: .number.precision(.fractionLength(precision)))
                .font(.system(size: 15, weight: .medium, design: .serif))
                .monospacedDigit()
                .foregroundStyle(Palette.text)
            Text("g").font(.system(size: 9, design: .rounded)).foregroundStyle(Palette.secondary)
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

