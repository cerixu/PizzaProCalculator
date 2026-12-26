import Foundation
import SwiftUI

enum LeavenKind: String, CaseIterable, Identifiable, Codable {
    case fresh, instant, starter, molino

    var id: String { rawValue }
    var title: String {
        switch self {
        case .fresh: "Drożdże świeże"
        case .instant: "Drożdże instant"
        case .starter: "Zakwas aktywny · 100% hydracji"
        case .molino: "Molino Grassi · Lievito Madre"
        }
    }
    var referenceDose: Double {
        switch self {
        case .fresh: 0.10
        case .instant: 0.033
        case .starter: 15
        case .molino: 0.65
        }
    }
    var rateAdjustment: Double {
        switch self {
        case .fresh: 1.0
        case .instant: 1.0
        case .starter: 0.74
        case .molino: 1.0
        }
    }
    var helper: String {
        switch self {
        case .fresh: "Rozpuść w części wody. Drobne dawki waż z dokładnością do 0,1 g."
        case .instant: "Dodaj bezpośrednio do mąki. Typowa dawka jest niższa niż świeżych drożdży."
        case .starter: "Zakwas 100% hydracji wnosi własną mąkę i wodę. Wybierz aktywny, dojrzały zakwas."
        case .molino: "Suszony produkt drożdżowo-zakwasowy. Wpisz własną dawkę; 0,65% to punkt startowy z Twojej praktyki."
        }
    }
}

enum PizzaStyle: String, CaseIterable, Identifiable, Codable {
    case napoletana, sfincione, romana, teglia, pala, siciliana
    var id: String { rawValue }
    var title: String {
        switch self {
        case .napoletana: "Napoletana"
        case .sfincione: "Sfincione"
        case .romana: "Romana"
        case .teglia: "Teglia"
        case .pala: "Alla pala"
        case .siciliana: "Scacciata"
        }
    }
    var subtitle: String {
        switch self {
        case .napoletana: "miękki brzeg"
        case .sfincione: "Palermo · blacha"
        case .romana: "cienka i chrupiąca"
        case .teglia: "puszysta, na blachę"
        case .pala: "lekka i podłużna"
        case .siciliana: "Sycylia · nadziewana"
        }
    }
    var flourID: String {
        switch self {
        case .napoletana, .romana: "caputo-pizzeria"
        case .sfincione, .teglia, .pala, .siciliana: "caputo-saccorosso"
        }
    }
    var hydration: Double {
        switch self {
        case .napoletana: 62
        case .sfincione: 70
        case .romana: 58
        case .teglia, .pala: 75
        case .siciliana: 66
        }
    }
    var salt: Double { self == .sfincione ? 2.6 : 2.8 }
    var oil: Double {
        switch self {
        case .napoletana: 0
        case .sfincione, .teglia: 3
        case .romana, .siciliana: 2
        case .pala: 1
        }
    }
    var defaultFermentation: (bulkMinutes: Double, roomHours: Double, fridgeHours: Double, finalHours: Double) {
        switch self {
        case .napoletana: (30, 3, 48, 2)
        case .sfincione: (60, 2, 18, 2)
        case .romana: (30, 2, 24, 1.5)
        case .teglia: (30, 0, 24, 3)
        case .pala: (30, 2, 24, 2)
        case .siciliana: (45, 3, 24, 2)
        }
    }
    var isPanStyle: Bool { self == .sfincione || self == .teglia }
    var icon: String {
        switch self {
        case .napoletana: "circle.dotted"
        case .sfincione: "rectangle.portrait"
        case .romana: "circle"
        case .teglia: "rectangle"
        case .pala: "oval"
        case .siciliana: "square.on.square"
        }
    }
}

struct Flour: Identifiable, Codable, Hashable {
    var id: String
    var name: String
    var mill: String
    var country: String
    var type: String
    var strength: ClosedRange<Int>?
    var use: String
    var color: String

    static let all: [Flour] = [
        .init(id:"caputo-pizzeria",name:"Pizzeria · Blue",mill:"Mulino Caputo",country:"Włochy",type:"00",strength:260...280,use:"Pizza neapolitańska · średnie prowadzenie",color:"clay"),
        .init(id:"caputo-saccorosso",name:"Cuoco · Saccorosso",mill:"Mulino Caputo",country:"Włochy",type:"00",strength:300...320,use:"Dłuższe prowadzenie i chłodzenie",color:"tomato"),
        .init(id:"caputo-nuvola",name:"Nuvola",mill:"Mulino Caputo",country:"Włochy",type:"0",strength:270...290,use:"Puszysty, lekki rant",color:"olive"),
        .init(id:"caputo-nuvola-super",name:"Nuvola Super",mill:"Mulino Caputo",country:"Włochy",type:"0",strength:320...340,use:"Wysoka fermentacja · sprawdź kartę młyna",color:"gold"),
        .init(id:"caputo-aria",name:"Aria",mill:"Mulino Caputo",country:"Włochy",type:"0",strength:300...320,use:"Pala, pinsa · mąka z zakwasem w składzie",color:"clay"),
        .init(id:"caputo-manitoba",name:"Manitoba Oro",mill:"Mulino Caputo",country:"Włochy",type:"0",strength:360...380,use:"Bardzo mocna · częściej jako domieszka",color:"olive"),
        .init(id:"molino-slow",name:"00 Slow · H24",mill:"Molino Grassi",country:"Włochy",type:"00",strength:nil,use:"Wolne prowadzenie według zaleceń młyna",color:"gold"),
        .init(id:"molino-speedy",name:"00 Speedy · H10",mill:"Molino Grassi",country:"Włochy",type:"00",strength:nil,use:"Krótsze prowadzenie według młyna",color:"clay"),
        .init(id:"molino-midi",name:"00 Midi · H12",mill:"Molino Grassi",country:"Włochy",type:"00",strength:nil,use:"Średnie prowadzenie według młyna",color:"olive"),
        .init(id:"polselli-classica",name:"Classica",mill:"Polselli",country:"Włochy",type:"00",strength:260...280,use:"Pizza · średnie czasy",color:"tomato"),
        .init(id:"pivetti-00",name:"Gran Riserva",mill:"Pivetti",country:"Włochy",type:"00",strength:280...300,use:"Dłuższe ciasto · sprawdź oznaczenie partii",color:"gold"),
        .init(id:"semola",name:"Semola rimacinata",mill:"różne młyny",country:"Włochy",type:"pszenica durum",strength:nil,use:"Posypka lub niewielka domieszka · chłonie wodę inaczej",color:"clay"),
        .init(id:"t65",name:"Farine T65",mill:"różne młyny",country:"Francja",type:"T65",strength:nil,use:"Typ popiołowy nie określa sam siły mąki",color:"olive"),
        .init(id:"bread",name:"Bread flour",mill:"różne młyny",country:"USA / UK",type:"bread",strength:nil,use:"Mąka chlebowa · sprawdź białko i chłonność",color:"gold"),
        .init(id:"harina000",name:"Harina 000",mill:"różne młyny",country:"Argentyna",type:"000",strength:nil,use:"Inny system klasyfikacji niż włoskie 00",color:"tomato"),
        .init(id:"australia",name:"Bakers flour",mill:"różne młyny",country:"Australia",type:"strong",strength:nil,use:"Do pizzy i pieczywa · parametry zależą od marki",color:"clay"),
        .init(id:"kyorikiko",name:"Kyōrikiko",mill:"różne młyny",country:"Japonia",type:"strong",strength:nil,use:"Mąka wysokobiałkowa · sprawdź specyfikację",color:"olive"),
        .init(id:"polska650",name:"Typ 650 · chlebowa",mill:"różne młyny",country:"Polska",type:"650",strength:nil,use:"Użyj danych białka i obserwuj zachowanie konkretnej partii",color:"gold"),
        .init(id:"wholewheat",name:"Pełnoziarnista",mill:"różne młyny",country:"różne kraje",type:"pełne ziarno",strength:nil,use:"Zacznij od 5–10% mieszanki · zwiększ wodę stopniowo",color:"tomato"),
        .init(id:"spelt",name:"Farro · orkisz",mill:"różne młyny",country:"Włochy / Europa",type:"typ 0 / 1",strength:nil,use:"Delikatniejsza struktura · mieszaj z mąką pszenną",color:"clay")
    ]
}

enum DoughStage: String, CaseIterable, Identifiable, Codable {
    case autolyse, mix, bulkEnd, benchStart, benchEnd, ball, ballRest, fridge, takeout, bake, measurement
    var id: String { rawValue }
    var title: String {
        switch self {
        case .autolyse: "Mąka + woda · autoliza"
        case .mix: "Dodanie drożdży / zakwasu i soli"
        case .bulkEnd: "Koniec odpoczynku w dzieży"
        case .benchStart: "Przeniesienie ciasta na blat"
        case .benchEnd: "Koniec odpoczynku na blacie"
        case .ball: "Kulkowanie"
        case .ballRest: "Kulki w kuwecie poza lodówką"
        case .fridge: "Włożenie kulek do lodówki"
        case .takeout: "Wyjęcie kulek z lodówki"
        case .bake: "Wypiek"
        case .measurement: "Pomiar / obserwacja"
        }
    }
    var short: String {
        switch self {
        case .autolyse: "Autoliza · mąka + woda"
        case .mix: "Dodanie zaczynu i soli"
        case .bulkEnd: "Koniec odpoczynku w dzieży"
        case .benchStart: "Na blat"
        case .benchEnd: "Koniec odpoczynku na blacie"
        case .ball: "Kulkowanie"
        case .ballRest: "Kulki w kuwecie · poza lodówką"
        case .fridge: "Do lodówki"
        case .takeout: "Wyjęcie z lodówki"
        case .bake: "Wypiek"
        case .measurement: "Pomiar"
        }
    }
    func title(for style: PizzaStyle) -> String {
        switch (self, style.isPanStyle) {
        case (.ball, true): "Przełożenie ciasta do blachy"
        case (.ballRest, true): "Ciasto w kuwecie / blaszce poza lodówką"
        case (.fridge, true): "Włożenie ciasta do lodówki"
        case (.takeout, true): "Wyjęcie ciasta z lodówki"
        default: title
        }
    }
    func short(for style: PizzaStyle) -> String {
        switch (self, style.isPanStyle) {
        case (.ball, true): "Przełożenie do blachy"
        case (.ballRest, true): "Ciasto poza lodówką"
        case (.fridge, true): "Do lodówki"
        case (.takeout, true): "Wyjęcie z lodówki"
        default: short
        }
    }
}

enum DoughAppearance: String, CaseIterable, Identifiable, Codable {
    case unknown, elastic, growing, bubbly, soft, flat, tearing
    var id: String { rawValue }
    var title: String {
        switch self {
        case .unknown: "Nie wiem / pomiar"
        case .elastic: "Sprężyste"
        case .growing: "Wyraźnie rośnie"
        case .bubbly: "Napowietrzone"
        case .soft: "Miękkie, podatne"
        case .flat: "Płaskie, rozlewa się"
        case .tearing: "Rwie się"
        }
    }
}

struct DoughRecipe: Codable, Equatable {
    var name: String = "Moje ciasto"
    var count: Int = 4
    var ballWeight: Double = 250
    var style: PizzaStyle = .napoletana
    var flourID: String = "caputo-pizzeria"
    var blendFlourID: String = ""
    var blendPercent: Double = 0
    var hydration: Double = 62
    var salt: Double = 2.8
    var oil: Double = 0
    var sugar: Double = 0
    var leaven: LeavenKind = .molino
    var leavenPercent: Double = 0.65
    var starterHydration: Double = 100

    var totalWeight: Double { Double(max(1, count)) * max(80, ballWeight) }
    var activeFlour: Flour { Flour.all.first(where: { $0.id == flourID }) ?? Flour.all[0] }
    var leavenFactor: Double {
        switch leaven {
        case .fresh: leavenPercent / 0.10
        case .instant: leavenPercent / 0.033
        case .starter: leavenPercent / 15
        case .molino: leavenPercent / 0.65
        }
    }
    var yeastActivityFactor: Double {
        guard leavenPercent.isFinite, leavenPercent > 0 else { return 0 }
        return pow(max(0, leavenFactor), 0.72) * leaven.rateAdjustment
    }
    var fermentationActivityFactor: Double {
        yeastActivityFactor * saltActivity * hydrationActivity * sugarActivity
    }
    var totalFlour: Double {
        let water = min(1.2, max(0, hydration / 100))
        let saltShare = max(0, salt / 100)
        let oilShare = max(0, oil / 100)
        let sugarShare = max(0, sugar / 100)
        return totalWeight / (1 + water + saltShare + oilShare + sugarShare + (leaven == .starter ? 0 : max(0, leavenPercent / 100)))
    }
    var starterMass: Double { leaven == .starter ? totalFlour * leavenPercent / 100 : 0 }
    var flourWeight: Double {
        let starterFlour = starterMass * 100 / (100 + max(0, starterHydration))
        return max(0, totalFlour - starterFlour)
    }
    var waterWeight: Double {
        let starterWater = starterMass - starterMass * 100 / (100 + max(0, starterHydration))
        return max(0, totalFlour * hydration / 100 - starterWater)
    }
    var yeastWeight: Double { leaven == .starter ? starterMass : totalFlour * leavenPercent / 100 }
    var saltWeight: Double { totalFlour * salt / 100 }
    var oilWeight: Double { totalFlour * oil / 100 }
    var sugarWeight: Double { totalFlour * sugar / 100 }
    var strengthTolerance: Double {
        let baseW = activeFlour.strength.map { Double($0.lowerBound + $0.upperBound) / 2 } ?? 280
        let blendW = Flour.all.first(where: { $0.id == blendFlourID })?.strength.map { Double($0.lowerBound + $0.upperBound) / 2 } ?? baseW
        let blend = blendFlourID.isEmpty ? 0 : min(1, max(0, blendPercent / 100))
        let w = baseW * (1 - blend) + blendW * blend
        return min(1.16, max(0.82, 1 + (w - 280) / 1000))
    }
    var hydrationTolerance: Double { min(1.12, max(0.86, 1 - (hydration - 62) * 0.006)) }
    var saltActivity: Double { min(1.16, max(0.82, 1 - (salt - 2.8) * 0.08)) }
    var hydrationActivity: Double { min(1.16, max(0.84, 1 + (hydration - 62) * 0.004)) }
    var sugarActivity: Double { min(1.10, max(0.94, 1 + sugar * 0.012)) }
    var overproofTolerance: Double { strengthTolerance * hydrationTolerance }

    mutating func sanitize() {
        func bounded(_ value: Double, _ range: ClosedRange<Double>, fallback: Double) -> Double {
            guard value.isFinite else { return fallback }
            return min(range.upperBound, max(range.lowerBound, value))
        }
        name = String(name.trimmingCharacters(in: .whitespacesAndNewlines).prefix(60))
        if name.isEmpty { name = "Nowe ciasto" }
        count = min(200, max(1, count))
        ballWeight = bounded(ballWeight, 80...5000, fallback: 250)
        blendPercent = bounded(blendPercent, 0...100, fallback: 0)
        hydration = bounded(hydration, 45...100, fallback: 62)
        salt = bounded(salt, 0...5, fallback: 2.8)
        oil = bounded(oil, 0...12, fallback: 0)
        sugar = bounded(sugar, 0...12, fallback: 0)
        leavenPercent = bounded(leavenPercent, 0...40, fallback: 0.65)
        starterHydration = bounded(starterHydration, 50...150, fallback: 100)
        if !Flour.all.contains(where: { $0.id == flourID }) { flourID = "caputo-pizzeria" }
        if blendFlourID == flourID || !Flour.all.contains(where: { $0.id == blendFlourID }) { blendFlourID = ""; blendPercent = 0 }
    }
}

// Keep local data written by earlier app versions readable after adding recipe fields.
extension DoughRecipe {
    private enum CodingKeys: String, CodingKey {
        case name, count, ballWeight, style, flourID, blendFlourID, blendPercent
        case hydration, salt, oil, sugar, leaven, leavenPercent, starterHydration
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        name = try values.decodeIfPresent(String.self, forKey: .name) ?? "Moje ciasto"
        count = try values.decodeIfPresent(Int.self, forKey: .count) ?? 4
        ballWeight = try values.decodeIfPresent(Double.self, forKey: .ballWeight) ?? 250
        style = try values.decodeIfPresent(PizzaStyle.self, forKey: .style) ?? .napoletana
        flourID = try values.decodeIfPresent(String.self, forKey: .flourID) ?? "caputo-pizzeria"
        blendFlourID = try values.decodeIfPresent(String.self, forKey: .blendFlourID) ?? ""
        blendPercent = try values.decodeIfPresent(Double.self, forKey: .blendPercent) ?? 0
        hydration = try values.decodeIfPresent(Double.self, forKey: .hydration) ?? 62
        salt = try values.decodeIfPresent(Double.self, forKey: .salt) ?? 2.8
        oil = try values.decodeIfPresent(Double.self, forKey: .oil) ?? 0
        sugar = try values.decodeIfPresent(Double.self, forKey: .sugar) ?? 0
        leaven = try values.decodeIfPresent(LeavenKind.self, forKey: .leaven) ?? .molino
        leavenPercent = try values.decodeIfPresent(Double.self, forKey: .leavenPercent) ?? 0.65
        starterHydration = try values.decodeIfPresent(Double.self, forKey: .starterHydration) ?? 100
    }
}

struct FermentationPlan: Codable, Equatable {
    var autolyseMinutes: Double = 30
    var bulkMinutes: Double = 30
    var benchMinutes: Double = 30
    var ballRoomHours: Double = 3
    var fridgeHours: Double = 48
    var finalHours: Double = 2
    var roomTemp: Double = 21
    var fridgeTemp: Double = 4
    var mixTemp: Double = 23

    private enum CodingKeys: String, CodingKey {
        case autolyseMinutes, bulkMinutes, benchMinutes, ballRoomHours, fridgeHours, finalHours, roomTemp, fridgeTemp, mixTemp
    }

    init() {}

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        autolyseMinutes = try values.decodeIfPresent(Double.self, forKey: .autolyseMinutes) ?? 30
        bulkMinutes = try values.decodeIfPresent(Double.self, forKey: .bulkMinutes) ?? 30
        benchMinutes = try values.decodeIfPresent(Double.self, forKey: .benchMinutes) ?? 30
        ballRoomHours = try values.decodeIfPresent(Double.self, forKey: .ballRoomHours) ?? 3
        fridgeHours = try values.decodeIfPresent(Double.self, forKey: .fridgeHours) ?? 48
        finalHours = try values.decodeIfPresent(Double.self, forKey: .finalHours) ?? 2
        roomTemp = try values.decodeIfPresent(Double.self, forKey: .roomTemp) ?? 21
        fridgeTemp = try values.decodeIfPresent(Double.self, forKey: .fridgeTemp) ?? 4
        mixTemp = try values.decodeIfPresent(Double.self, forKey: .mixTemp) ?? 23
    }

    mutating func sanitize() {
        func bounded(_ value: Double, _ range: ClosedRange<Double>, fallback: Double) -> Double {
            guard value.isFinite else { return fallback }
            return min(range.upperBound, max(range.lowerBound, value))
        }
        autolyseMinutes = bounded(autolyseMinutes, 0...240, fallback: 30)
        bulkMinutes = bounded(bulkMinutes, 0...600, fallback: 30)
        benchMinutes = bounded(benchMinutes, 0...240, fallback: 30)
        ballRoomHours = bounded(ballRoomHours, 0...36, fallback: 3)
        fridgeHours = bounded(fridgeHours, 0...168, fallback: 48)
        finalHours = bounded(finalHours, 0...12, fallback: 2)
        roomTemp = bounded(roomTemp, 10...35, fallback: 21)
        fridgeTemp = bounded(fridgeTemp, -5...12, fallback: 4)
        mixTemp = bounded(mixTemp, 10...40, fallback: 23)
    }
}

struct DoughEvent: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var stage: DoughStage
    var date: Date = .now
    var doughTemp: Double?
    var environmentTemp: Double?
    var appearance: DoughAppearance = .unknown
    var note: String = ""
}

struct DoughArchive: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var savedAt: Date = .now
    var recipe: DoughRecipe
    var events: [DoughEvent]
}

struct PersistedState: Codable {
    var recipe: DoughRecipe
    var plan: FermentationPlan
    var events: [DoughEvent]
    var archives: [DoughArchive]
}

struct FermentationPoint: Identifiable {
    var hour: Double
    var index: Double
    var projected: Bool
    var id: Int { Int(hour * 100) }
}

struct ProcessAdvice {
    var title: String
    var message: String
    var detail: String
    var nextStage: DoughStage
    var status: Status
    enum Status { case waiting, ready, caution, risk }
}

@MainActor
final class DoughStore: ObservableObject {
    @Published var recipe = DoughRecipe()
    @Published var plan = FermentationPlan()
    @Published var events: [DoughEvent] = []
    @Published var archives: [DoughArchive] = []
    private let fileURL: URL

    init() {
        let directory = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("PizzaLab", isDirectory: true)
        fileURL = directory.appendingPathComponent("local-data.json")
        load()
    }

    var latestCoreEvent: DoughEvent? {
        events.sorted(by: { $0.date < $1.date }).last(where: { $0.stage != .measurement })
    }
    var sortedEvents: [DoughEvent] { events.sorted(by: { $0.date > $1.date }) }
    var mixEvent: DoughEvent? { events.filter { $0.stage == .mix }.max(by: { $0.date < $1.date }) }
    var batchStarted: Bool { mixEvent != nil }
    var elapsedHours: Double {
        guard let mixEvent else { return 0 }
        return max(0, Date.now.timeIntervalSince(mixEvent.date) / 3600)
    }
    // 12 activity units is the reference threshold for a standard dough at 22°C,
    // not a time value. Yeast dose, hydration, salt, sugar and thermal history change
    // the rate; flour strength and hydration also move the structural peak threshold.
    var peakLoad: Double { 12.0 * recipe.overproofTolerance }
    var riskLoad: Double { peakLoad * 1.12 }
    var currentLoad: Double {
        guard let mix = mixEvent else { return 0 }
        return load(at: .now, from: mix.date)
    }
    var fermentationPercent: Double { min(150, currentLoad / peakLoad * 100) }
    var fermentationStatus: String {
        if !batchStarted { return "Proces nie został rozpoczęty" }
        if currentLoad < peakLoad * 0.78 { return "Fermentacja trwa · przed szczytem" }
        if currentLoad <= riskLoad { return "Okno użycia · sprawdź kulki" }
        return "Po modelowanym szczycie · oceń ciasto"
    }

    func save() {
        writeState()
    }

    func saveImmediately() {
        writeState()
    }

    private func writeState() {
        do {
            try FileManager.default.createDirectory(at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
            let payload = PersistedState(recipe: recipe, plan: plan, events: events, archives: archives)
            let data = try JSONEncoder.pizzalab.encode(payload)
            try data.write(to: fileURL, options: [.atomic, .completeFileProtectionUnlessOpen])
        } catch {
            print("PizzaLab local save failed: \(error.localizedDescription)")
        }
    }

    private func load() {
        guard let data = try? Data(contentsOf: fileURL),
              let saved = try? JSONDecoder.pizzalab.decode(PersistedState.self, from: data) else { return }
        apply(saved)
    }

    func archiveAndStartNewBatch() {
        if !events.isEmpty {
            archives.insert(DoughArchive(recipe: recipe, events: events), at: 0)
        }
        events = []
        recipe.name = "Nowe ciasto"
        saveImmediately()
    }

    func addEvent(stage: DoughStage, date: Date = .now, doughTemp: Double?, environmentTemp: Double?, appearance: DoughAppearance, note: String) {
        let event = DoughEvent(stage: stage, date: date, doughTemp: doughTemp, environmentTemp: environmentTemp, appearance: appearance, note: note.trimmingCharacters(in: .whitespacesAndNewlines))
        events.append(event)
        saveImmediately()
    }

    func updateEvent(_ event: DoughEvent) {
        guard let index = events.firstIndex(where: { $0.id == event.id }) else { return }
        events[index] = event
        saveImmediately()
    }

    func deleteEvent(id: UUID) {
        events.removeAll { $0.id == id }
        saveImmediately()
    }

    func undoLastEvent() {
        guard !events.isEmpty else { return }
        events.removeLast()
        saveImmediately()
    }

    func currentLoadAt(hour: Double) -> Double {
        guard let mixEvent else { return 0 }
        let date = mixEvent.date.addingTimeInterval(max(0, hour) * 3600)
        return load(at: min(date, .now), from: mixEvent.date)
    }

    func projectedLoadAt(hour: Double) -> Double {
        guard let mixEvent else { return 0 }
        let date = mixEvent.date.addingTimeInterval(max(0, hour) * 3600)
        return date <= .now ? load(at: date, from: mixEvent.date) : projectedLoad(at: date, from: mixEvent.date)
    }

    var recommendation: ProcessAdvice {
        guard let last = latestCoreEvent else {
            return .init(title: "Zacznij autolizę", message: "Połącz wyłącznie mąkę z wodą. Nie dodawaj jeszcze drożdży, zakwasu ani soli.", detail: "To etap hydratacji i rozwoju glutenu. Fermentacja biologiczna jeszcze się nie rozpoczęła.", nextStage: .autolyse, status: .ready)
        }
        let elapsed = max(0, Date.now.timeIntervalSince(last.date) / 3600)
        let lastReading = events
            .filter { $0.date >= last.date && $0.date <= .now && ($0.doughTemp != nil || $0.appearance != .unknown) }
            .max(by: { $0.date < $1.date })
        let warmObservation = lastReading?.appearance == .growing || lastReading?.appearance == .soft || lastReading?.appearance == .bubbly

        switch last.stage {
        case .autolyse:
            let left = plan.autolyseMinutes - elapsed * 60
            if left > 0 {
                return .init(title: "Trwa autoliza", message: "Mąka i woda odpoczywają. Zostało około \(Int(ceil(left))) min. Nie dodawaj jeszcze środka fermentującego ani soli.", detail: "Czas autolizy nie jest wliczany do fermentacji. Zegar fermentacji uruchomi się dopiero po dodaniu drożdży lub zakwasu.", nextStage: .measurement, status: .waiting)
            }
            return .init(title: "Dodaj zaczyn i sól", message: "Dodaj drożdże lub zakwas oraz sól, następnie dokończ mieszanie ciasta.", detail: "Zapis tego momentu będzie zerem wykresu fermentacji. Autoliza pozostanie poza obliczeniami.", nextStage: .mix, status: .ready)
        case .mix:
            let left = plan.bulkMinutes - elapsed * 60
            if left > 0 {
                return .init(title: "Odpoczynek w dzieży", message: "Zostaw ciasto przykryte w dzieży. Zostało około \(Int(ceil(left))) min.", detail: "Fermentacja już trwa, ponieważ drożdże lub zakwas zostały dodane. Ten czas jest uwzględniany w modelu.", nextStage: .measurement, status: .waiting)
            }
            return .init(title: "Przenieś ciasto na blat", message: "Zakończ odpoczynek w dzieży i przełóż masę na blat.", detail: "Zapisz rzeczywistą godzinę przeniesienia. Rozpocznie się osobny 30-minutowy odpoczynek na blacie.", nextStage: .bulkEnd, status: .ready)
        case .bulkEnd:
            return .init(title: "Odpoczynek na blacie", message: "Przenieś ciasto na blat, przykryj i pozostaw na zaplanowany czas.", detail: "Po zapisaniu przeniesienia PizzaLab uruchomi osobny timer odpoczynku na blacie.", nextStage: .benchStart, status: .ready)
        case .benchStart:
            let left = plan.benchMinutes - elapsed * 60
            if left > 0 {
                return .init(title: "Masa odpoczywa na blacie", message: "Ciasto odpoczywa po przeniesieniu z dzieży. Zostało około \(Int(ceil(left))) min.", detail: "Fermentacja trwa. Po odpoczynku przejdź do dzielenia i kulkowania.", nextStage: .measurement, status: .waiting)
            }
            return .init(title: "Czas na kulkowanie", message: "Podziel ciasto na porcje i uformuj kulki. Dla stylu z blachy przełóż masę do przygotowanej kuwety lub blachy.", detail: "Zapisz faktyczny moment zakończenia odpoczynku i rozpoczęcia formowania.", nextStage: .benchEnd, status: .ready)
        case .benchEnd:
            let panStyle = recipe.style.isPanStyle
            return .init(title: panStyle ? "Przełóż ciasto do kuwety / blachy" : "Podziel i zaokrąglij", message: panStyle ? "Przełóż ciasto do naoliwionej kuwety lub blachy." : "Podziel masę i uformuj kulki.", detail: "Po uformowaniu zapisz etap kulkowania. Następnie zacznie się odpoczynek przed lodówką.", nextStage: .ball, status: .ready)
        case .ball:
            let panStyle = recipe.style.isPanStyle
            return .init(title: panStyle ? "Ciasto jest w kuwecie lub blaszce" : "Kulki są w zamkniętej kuwecie", message: "Trzymaj ciasto przykryte poza lodówką. Wróć, gdy będziesz mogła je sprawdzić; zapisz temperaturę i wygląd.", detail: "W \(Int(plan.roomTemp))°C plan orientacyjny to około \(Int(plan.ballRoomHours)) h. Rzeczywisty wzrost ma pierwszeństwo przed zegarem.", nextStage: .ballRest, status: .waiting)
        case .ballRest:
            let roomReading = events
                .filter { $0.date >= last.date && $0.date <= .now && $0.environmentTemp != nil }
                .max(by: { $0.date < $1.date })?.environmentTemp ?? plan.roomTemp
            let target = plan.ballRoomHours * pow(2, (roomReading - 21) / 10)
            if elapsed < target * 0.40, !warmObservation {
                return .init(title: "Sprawdź ponownie za chwilę", message: "Ciasto może nadal odpoczywać przykryte poza lodówką. Zapisz pomiar, gdy zobaczysz wyraźny wzrost albo zmianę sprężystości.", detail: "Jeśli plan się opóźnia, zanotuj faktyczną godzinę. Nie zmieniaj poprzednich etapów.", nextStage: .measurement, status: .waiting)
            }
            let grown = warmObservation
            return .init(title: grown ? "Wzrost jest widoczny" : "Oceń, czy już chłodzić", message: grown ? "Ciasto jest napowietrzone lub miękkie. Jeśli nadal trzyma kształt, wstaw zamkniętą kuwetę do lodówki." : "Obejrzyj i delikatnie dotknij ciasto. Jeśli szybko rośnie albo się rozlewa, schłodź je wcześniej.", detail: "Zamknij kuwetę przed wstawieniem do lodówki. Zapisz temperaturę chłodzenia, jeśli ją mierzysz.", nextStage: .fridge, status: grown ? .ready : .caution)
        case .fridge:
            let panStyle = recipe.style.isPanStyle
            let remaining = max(0, plan.fridgeHours - elapsed)
            let point = forecastPeakHour
            if currentLoad > riskLoad {
                return .init(title: "Ryzyko przefermentowania", message: "Model wskazuje, że ciasto mogło minąć swój szczyt. Jeśli jest płaskie, lejące lub rwie się, piecz możliwie szybko i obchodź się delikatnie.", detail: "Nie wyrabiaj ponownie i nie dosypuj drożdży. Chłód spowalnia fermentację, nie cofa jej.", nextStage: .takeout, status: .risk)
            }
            if currentLoad >= peakLoad * 0.78 || remaining == 0 {
                let subject = panStyle ? "ciasto" : "kulki"
                let peakDetail = point.map { "Modelowany próg szczytu za około \(Int(max(0, $0 - elapsed) * 60)) min." } ?? "Model nie osiąga progu szczytu w obecnym planie, więc nie podaje sztucznej godziny. Oceniaj wzrost, zapach i napięcie ciasta."
                return .init(title: "Oceń \(subject) przed wyjęciem", message: "Zbliża się przewidywane okno użycia. Jeśli ciasto jest napowietrzone i trzyma kształt, wyjmij je; jeśli się rozlewa, zaplanuj szybki wypiek.", detail: "\(peakDetail) Oceniaj też wzrost, zapach i napięcie.", nextStage: .takeout, status: .ready)
            }
            return .init(title: "Fermentacja trwa w chłodzie", message: "\(panStyle ? "Ciasto w pojemniku" : "Kulki w kuwecie") może jeszcze zostać w lodówce. Model przewiduje około \(Int(remaining)) h według Twojego planu.", detail: "Temperatura ciasta, nie tylko powietrza w lodówce, zmienia tempo. Zapisz pomiar przy otwarciu pojemnika.", nextStage: .measurement, status: .waiting)
        case .takeout:
            let subject = recipe.style.isPanStyle ? "Ciasto" : "Kulki"
            let remaining = max(0, plan.finalHours - elapsed)
            if currentLoad > riskLoad {
                return .init(title: "Piecz możliwie szybko", message: "Ciasto jest po modelowanym szczycie. Jeśli utrzymuje kształt, formuj delikatnie i wypiekaj.", detail: "Nie czekaj na idealną godzinę, jeśli ciasto traci napięcie.", nextStage: .bake, status: .risk)
            }
            return .init(title: remaining > 0.1 ? "\(subject) wraca do temperatury" : "Przygotuj piec", message: remaining > 0.1 ? "Plan mówi o jeszcze \(Int(ceil(remaining * 60))) min poza lodówką. Trzymaj ciasto przykryte i użyj wcześniej, jeśli szybko mięknie." : "Ciasto jest gotowe do formowania, gdy jest napowietrzone i rozciągliwe.", detail: "Nagrzej piekarnik z wyprzedzeniem. Przy formowaniu nie wyciskaj całego powietrza.", nextStage: remaining > 0.1 ? .measurement : .bake, status: .ready)
        case .bake:
            return .init(title: "Ben fatto", message: "Zapisany przebieg zostaje w dzienniku. Możesz zacząć nową partię bez utraty tych notatek.", detail: "Po nowym wyrobieniu model zacznie liczyć od rzeczywistej godziny.", nextStage: .mix, status: .ready)
        case .measurement:
            return .init(title: "Zapisz pomiar", message: "Wybierz ostatni rzeczywisty etap procesu i dodaj temperaturę oraz obserwację.", detail: "Pomiary poprawiają model, ale nie zastępują oceny ciasta.", nextStage: .measurement, status: .waiting)
        }
    }

    var forecastPeakHour: Double? {
        // Do not label the end of the schedule as the fermentation peak.
        // A peak is reported only when the activity model actually crosses its threshold.
        forecastPoints.first(where: { $0.index >= peakLoad })?.hour
    }

    var forecastRiskHour: Double {
        let result = forecastPoints.first(where: { $0.index >= riskLoad })
        return result?.hour ?? max((forecastPeakHour ?? projectedEndHour) + 0.5, projectedEndHour)
    }

    var projectedEndHour: Double {
        plan.bulkMinutes / 60 + plan.benchMinutes / 60 + plan.ballRoomHours + plan.fridgeHours + plan.finalHours
    }

    var forecastPoints: [FermentationPoint] {
        guard let mix = mixEvent else { return stride(from: 0.0, through: projectedEndHour * 1.5, by: 0.25).map { FermentationPoint(hour: $0, index: 0, projected: true) } }
        let total = max(24, max(projectedEndHour * 1.45, elapsedHours + 8))
        return stride(from: 0.0, through: total, by: 0.25).map { hour in
            let date = mix.date.addingTimeInterval(hour * 3600)
            let actual = date <= .now
            let value = actual ? load(at: date, from: mix.date) : projectedLoad(at: date, from: mix.date)
            return FermentationPoint(hour: hour, index: value, projected: !actual)
        }
    }

    private func projectedLoad(at date: Date, from mixDate: Date) -> Double {
        guard date > .now else { return load(at: date, from: mixDate) }
        guard let last = latestCoreEvent else { return 0 }
        let lastAge = max(0, Date.now.timeIntervalSince(last.date) / 3600)
        var target = Date.now
        var predicted = currentLoad
        let thermal = thermalState(at: .now)
        var doughTemp = thermal.doughTemp
        var environment = thermal.environmentTemp
        var activeStage = last.stage

        // Durations begin from the actual logged stage; forecast starts now.
        let futureStages: [(DoughStage, Double, Double)] = {
            switch last.stage {
            case .autolyse: return []
            case .mix: return [(.bulkEnd, max(0, plan.bulkMinutes / 60 - lastAge), plan.roomTemp), (.benchStart, 0, plan.roomTemp), (.benchEnd, plan.benchMinutes / 60, plan.roomTemp), (.ball, 0, plan.roomTemp), (.ballRest, plan.ballRoomHours, plan.roomTemp), (.fridge, plan.fridgeHours, plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .bulkEnd: return [(.benchStart, 0, plan.roomTemp), (.benchEnd, plan.benchMinutes / 60, plan.roomTemp), (.ball, 0, plan.roomTemp), (.ballRest, plan.ballRoomHours, plan.roomTemp), (.fridge, plan.fridgeHours, plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .benchStart: return [(.benchEnd, max(0, plan.benchMinutes / 60 - lastAge), plan.roomTemp), (.ball, 0, plan.roomTemp), (.ballRest, plan.ballRoomHours, plan.roomTemp), (.fridge, plan.fridgeHours, plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .benchEnd: return [(.ball, 0, plan.roomTemp), (.ballRest, plan.ballRoomHours, plan.roomTemp), (.fridge, plan.fridgeHours, plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .ball: return [(.ballRest, plan.ballRoomHours, plan.roomTemp), (.fridge, plan.fridgeHours, plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .ballRest: return [(.fridge, max(0, plan.ballRoomHours - lastAge), plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .fridge: return [(.fridge, max(0, plan.fridgeHours - lastAge), plan.fridgeTemp), (.takeout, plan.finalHours, plan.roomTemp)]
            case .takeout: return [(.bake, max(0, plan.finalHours - lastAge), plan.roomTemp)]
            case .bake, .measurement: return []
            }
        }()
        for (stage, duration, temperature) in futureStages {
            environment = temperature
            activeStage = stage
            let end = target.addingTimeInterval(max(0, duration) * 3600)
            let segmentEnd = min(date, end)
            if segmentEnd > target {
                predicted += integrate(from: target, to: segmentEnd, startTemp: doughTemp, environment: environment, stage: activeStage)
                    * recipe.fermentationActivityFactor
                doughTemp = tempAt(doughTemp, environment, segmentEnd.timeIntervalSince(target) / 3600, stage: activeStage)
                target = segmentEnd
            }
            if date <= end { return predicted }
            // Baking ends biological fermentation; never extrapolate a baked batch.
            if stage == .bake { return predicted }
            // Zero-duration transitions (e.g. balling) do not consume process time.
            target = end
        }
        if date > target, activeStage != .bake {
            environment = plan.roomTemp
            predicted += integrate(from: target, to: date, startTemp: doughTemp, environment: environment, stage: activeStage)
                * recipe.fermentationActivityFactor
        }
        return predicted
    }

    private func thermalState(at date: Date) -> (doughTemp: Double, environmentTemp: Double, stage: DoughStage) {
        guard let mix = mixEvent, date >= mix.date else { return (plan.mixTemp, plan.roomTemp, .mix) }
        let readings = events
            .filter { $0.date >= mix.date && $0.date <= date }
            .sorted { $0.date < $1.date }
        var cursor = mix.date
        var dough = mix.doughTemp ?? plan.mixTemp
        var environment = plan.roomTemp
        var stage = DoughStage.mix
        for event in readings where event.date >= cursor {
            let hours = max(0, event.date.timeIntervalSince(cursor) / 3600)
            dough = event.doughTemp ?? tempAt(dough, environment, hours, stage: stage)
            cursor = event.date
            if event.stage != .measurement { stage = event.stage }
            environment = event.environmentTemp ?? (stage == .fridge ? plan.fridgeTemp : plan.roomTemp)
        }
        let remainingHours = max(0, date.timeIntervalSince(cursor) / 3600)
        dough = tempAt(dough, environment, remainingHours, stage: stage)
        return (dough, environment, stage)
    }

    private func load(at date: Date, from mixDate: Date) -> Double {
        guard date > mixDate else { return 0 }
        let readings = events.filter { $0.date >= mixDate && $0.date <= date }.sorted { $0.date < $1.date }
        var cursor = mixDate
        var temp = mixEvent?.doughTemp ?? plan.mixTemp
        var environment = plan.roomTemp
        var activeStage: DoughStage = .mix
        var sum = 0.0
        for event in readings where event.date >= cursor {
            let segmentHours = event.date.timeIntervalSince(cursor) / 3600
            sum += integrate(from: cursor, to: event.date, startTemp: temp, environment: environment, stage: activeStage)
            cursor = event.date
            if let measured = event.doughTemp { temp = measured }
            else { temp = tempAt(temp, environment, segmentHours, stage: activeStage) }
            activeStage = event.stage == .measurement ? activeStage : event.stage
            environment = event.environmentTemp ?? ((activeStage == .fridge) ? plan.fridgeTemp : plan.roomTemp)
        }
        // Once the bake event is logged, biological fermentation is over.
        // Do not keep accumulating activity while a baked batch sits in the app.
        if activeStage != .bake {
            sum += integrate(from: cursor, to: date, startTemp: temp, environment: environment, stage: activeStage)
        }
        return sum * recipe.fermentationActivityFactor
    }

    private func integrate(from start: Date, to end: Date, startTemp: Double, environment: Double, stage: DoughStage) -> Double {
        guard end > start else { return 0 }
        let hours = end.timeIntervalSince(start) / 3600
        let steps = max(1, Int(ceil(hours * 4)))
        let step = hours / Double(steps)
        var value = 0.0
        for i in 0..<steps {
            let t1 = Double(i) * step
            let t2 = Double(i + 1) * step
            let tm = (t1 + t2) / 2
            value += (rate(tempAt(startTemp, environment, t1, stage: stage)) +
                      4 * rate(tempAt(startTemp, environment, tm, stage: stage)) +
                      rate(tempAt(startTemp, environment, t2, stage: stage))) / 6 * step
        }
        return value
    }

    private func tempAt(_ start: Double, _ environment: Double, _ hours: Double, stage: DoughStage) -> Double {
        let tau: Double = stage == .fridge ? 2.6 : 0.9
        return environment + (start - environment) * exp(-max(0, hours) / tau)
    }

    private func rate(_ celsius: Double) -> Double {
        let t = celsius + 273.15
        let ref = 22.0 + 273.15
        let gas = 8.314
        let activationEnergy = 62_000.0
        let thermal = exp(-activationEnergy / gas * (1 / t - 1 / ref))
        if celsius >= 10 { return min(3.2, max(0.08, thermal)) }
        let atTen = exp(-activationEnergy / gas * (1 / (283.15) - 1 / ref))
        let coldRamp = max(0.015, (celsius + 1) / 11)
        return atTen * coldRamp
    }

    func exportURL() throws -> URL {
        let state = PersistedState(recipe: recipe, plan: plan, events: events, archives: archives)
        let data = try JSONEncoder.pizzalab.encode(state)
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("PizzaLab-kopia.json")
        try data.write(to: url, options: .atomic)
        return url
    }

    func backupData() throws -> Data {
        let state = PersistedState(recipe: recipe, plan: plan, events: events, archives: archives)
        return try JSONEncoder.pizzalab.encode(state)
    }

    func importBackup(_ data: Data) throws {
        let saved = try JSONDecoder.pizzalab.decode(PersistedState.self, from: data)
        apply(saved)
        saveImmediately()
    }

    private func apply(_ saved: PersistedState) {
        recipe = saved.recipe
        recipe.sanitize()
        plan = saved.plan
        plan.sanitize()
        events = saved.events.map { event in
            var clean = event
            if let value = clean.doughTemp, !value.isFinite || !(0...45).contains(value) { clean.doughTemp = nil }
            if let value = clean.environmentTemp, !value.isFinite || !(-10...50).contains(value) { clean.environmentTemp = nil }
            clean.note = String(clean.note.prefix(2000))
            return clean
        }
        archives = saved.archives
    }

    func resetAllData() {
        recipe = DoughRecipe()
        plan = FermentationPlan()
        events = []
        archives = []
        saveImmediately()
    }
}

extension JSONEncoder {
    static var pizzalab: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return encoder
    }
}
extension JSONDecoder {
    static var pizzalab: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
}

