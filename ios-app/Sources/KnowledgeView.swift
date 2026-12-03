import SwiftUI

struct KnowledgeNote: Identifiable {
    var id: String
    var category: String
    var title: String
    var summary: String
    var detail: String
    var tip: String
    var sourceTitle: String?
    var sourceURL: URL?
}

private let knowledgeNotes: [KnowledgeNote] = [
    .init(id:"w",category:"FARINA · SIŁA",title:"W nie jest timerem.",summary:"Siła mąki opisuje jej potencjał do utrzymania wody i gazu.",detail:"Liczba W nie przewiduje samodzielnie czasu fermentacji. Znaczenie mają też temperatura ciasta, dawka i rodzaj zaczynu, sól, hydracja, sposób mieszania i konkretna partia mąki. Oznaczenie H24 na opakowaniu jest wskazówką młyna, nie gwarancją dla każdej kuchni.",tip:"Zapisuj nazwę i partię mąki. Przy zmianie młyna obserwuj, czy ciasto zachowuje napięcie.",sourceTitle:nil,sourceURL:nil),
    .init(id:"temp",category:"TEMPERATURA",title:"Mierz temperaturę ciasta.",summary:"Temperatura po wyrabianiu ustawia tempo pracy drożdży od początku.",detail:"Powietrze w pokoju i masa ciasta nie mają tej samej temperatury. Po wstawieniu do lodówki środek ciasta stygnie stopniowo; wykres uwzględnia bezwładność cieplną, a nie zakłada natychmiastowego schłodzenia.",tip:"Zapisz temperaturę po wyrobieniu i przy każdym kolejnym sprawdzeniu.",sourceTitle:"AVPN · temperatura ciasta",sourceURL:URL(string:"https://www.pizzanapoletana.org/it/414-la_temperatura_di_lievitazione")),
    .init(id:"avpn-time",category:"NAPOLI · AVPN",title:"Zasady neapolitańskie mają swój zakres.",summary:"AVPN opisuje konkretny styl i proces, nie każdy domowy przepis.",detail:"W dyscyplinie AVPN podano 12–24 h całkowitej fermentacji zależnie od mąki i warunków oraz temperaturę prowadzenia w okolicy 18–25°C. To standard określonej pizzy neapolitańskiej; chłodzenie 48 h czy wysoka hydracja to inne prowadzenie.",tip:"Najpierw wybierz styl, potem porównuj swoją recepturę z jego zasadami.",sourceTitle:"AVPN · Disciplinare 2024",sourceURL:URL(string:"https://www.pizzanapoletana.org/public/pdf/Disciplinare-2024-ENG.pdf")),
    .init(id:"hydration",category:"ACQUA · HYDRACJA",title:"Więcej wody nie znaczy lepiej.",summary:"Hydracja musi pasować do mąki, temperatury, wyrabiania i pieca.",detail:"Wyższa hydracja daje miękkie, wilgotne ciasto, ale może utrudnić przenoszenie i pieczenie w domowym piekarniku. W klasycznej neapolitańskiej formule AVPN zakres wynika z ilości mąki dodanej do litra wody; inne style mają inne cele.",tip:"Zmieniaj wodę o 1–2 punkty procentowe i notuj różnicę.",sourceTitle:"AVPN · hydracja",sourceURL:URL(string:"https://www.pizzanapoletana.org/it/363-dough_hydration")),
    .init(id:"yeast",category:"LIEVITO · DROŻDŻE",title:"Świeże i instant nie ważą tyle samo.",summary:"AVPN podaje orientacyjnie suchych drożdży około jednej trzeciej dawki świeżych.",detail:"Nie przenoś dawki między produktami bez przeliczenia. Suszony produkt typu Lievito Madre może łączyć inne kultury i nośniki; stosuj własną dawkę wprowadzoną do aplikacji i sprawdzaj zalecenia jego producenta.",tip:"Waż małe ilości z dokładnością do 0,1 g. Wybierz właściwy produkt w recepturze.",sourceTitle:"AVPN · lieviti in pizzeria",sourceURL:URL(string:"https://www.pizzanapoletana.org/en/371-i_lieviti_in_pizzeria")),
    .init(id:"molino",category:"LIEVITO MADRE",title:"Molino Grassi · osobny rodzaj zaczynu.",summary:"Aplikacja traktuje go inaczej niż świeże drożdże i aktywny zakwas.",detail:"To suszony produkt, który wybierasz jako osobny typ. Domyślne 0,65% to punkt startowy z Twojej praktyki, a nie uniwersalna dawka dla wszystkich. Możesz wpisać własny procent, także z przecinkiem.",tip:"Nie ustawiam domyślnie 4%. Dawka należy do Ciebie.",sourceTitle:nil,sourceURL:nil),
    .init(id:"starter",category:"LIEVITO MADRE",title:"Aktywny zakwas wnosi wodę i mąkę.",summary:"Zakwas 100% hydracji składa się w równych częściach z mąki i wody.",detail:"Przy innej hydracji udział wody i mąki trzeba przeliczyć osobno. Zakwas powinien być aktywny; jego dojrzałość, temperatura i kwasowość wpływają na tempo oraz smak.",tip:"W recepturze ustaw rzeczywistą hydrację swojego zakwasu.",sourceTitle:"AVPN · drożdże w pizzerii",sourceURL:URL(string:"https://www.pizzanapoletana.org/en/371-i_lieviti_in_pizzeria")),
    .init(id:"salt",category:"SALE · SÓL",title:"Sól daje smak i zmienia tempo.",summary:"Podawaj ją jako procent całkowitej mąki, a nie wagę gotowego ciasta.",detail:"Sól wpływa na smak, strukturę i aktywność fermentacji. Kalkulator uwzględnia ją przy obliczaniu receptury. Bardzo mała lub duża ilość może wymagać zmiany prowadzenia.",tip:"Najpierw dokładnie zważ sól; potem oceniaj potrzebę zmiany dawki drożdży.",sourceTitle:"AVPN · Disciplinare 2024",sourceURL:URL(string:"https://www.pizzanapoletana.org/public/pdf/Disciplinare-2024-ENG.pdf")),
    .init(id:"mixing",category:"IMPASTO · WYRABIANIE",title:"Rozwój glutenu możesz obserwować.",summary:"Gładkość i rozciągliwość mówią więcej niż sam minutnik miksera.",detail:"Mąka wchłania wodę z różną szybkością. Krótki odpoczynek może ułatwić wyrabianie. Nie każdy styl potrzebuje maksymalnie wyrobionego, bardzo napiętego ciasta.",tip:"Mierz temperaturę końcową. Zbyt długie wyrabianie może niepotrzebnie ogrzać ciasto.",sourceTitle:nil,sourceURL:nil),
    .init(id:"bench",category:"PUNTATA · ODPOCZYNEK",title:"Odpoczynek masy jest elastyczny.",summary:"Możesz kulkować później niż w planie i zapisać faktyczną godzinę.",detail:"Jeśli masa musi dłużej poczekać, trzymaj ją przykrytą. Proces nie cofa się, a wcześniejszy etap pozostaje o tej samej godzinie. Oceniaj sprężystość, temperaturę i wzrost.",tip:"Nie dosypuj drożdży ani mąki, żeby „nadrobić” opóźnienie.",sourceTitle:nil,sourceURL:nil),
    .init(id:"staglio",category:"STAGLIO · KULKOWANIE",title:"Kulkę napina się bez rozrywania.",summary:"Zbieraj brzegi pod spód i zamknij powierzchnię, nie wyciskając gazu.",detail:"Kulki układaj z odstępem w zamykanym pojemniku. Napięta powierzchnia pomaga im trzymać kształt, ale mocne odgazowanie lub porwanie skóry utrudnia późniejsze otwieranie.",tip:"Przy cofaniu się kulki daj jej odpocząć 10–15 minut.",sourceTitle:nil,sourceURL:nil),
    .init(id:"fridge",category:"FRIGO · CHŁODZENIE",title:"Lodówka spowalnia, ale nie zatrzymuje.",summary:"Ciasto stygnie stopniowo i wciąż fermentuje.",detail:"Temperatura półki, pojemność lodówki i miejsce pudełka zmieniają przebieg. Model szacuje efekt z temperatury otoczenia i pomiarów ciasta, ale lodówka domowa potrafi wahać się po otwarciu drzwi.",tip:"Zapisz temperaturę w miejscu, gdzie stoi kuweta.",sourceTitle:"AVPN · temperatura ciasta",sourceURL:URL(string:"https://www.pizzanapoletana.org/it/414-la_temperatura_di_lievitazione")),
    .init(id:"peak",category:"PICCO · SZCZYT",title:"Szczyt to okno, nie kreska.",summary:"Fermentacja jest procesem, a wykres modelem pomocniczym.",detail:"Jedna godzina nie jest uniwersalną granicą. Po szczycie kulki mogą tracić napięcie, rozlewać się i rwać. Oceniaj razem objętość, pęcherzyki, zapach, sprężystość i czas spędzony w cieple.",tip:"Jeśli wygląda na przefermentowane, nie wyrabiaj ponownie. Piecz delikatnie, jeśli struktura jeszcze trzyma.",sourceTitle:nil,sourceURL:nil),
    .init(id:"sfincione",category:"SICILIA · PALERMO",title:"Sfincione jest miękkie i gąbczaste.",summary:"Palermitańskie sfincione piecze się na blasze; nazwa nawiązuje do gąbczastego miękiszu.",detail:"Wersja z Palermo ma miękkie, wysokie ciasto z sosem pomidorowo-cebulowym, caciocavallo i często anchois. W Bagherii powstał także charakterystyczny wariant bianco. To regionalne różnice, nie jedna „sycylijska pizza”.",tip:"Nie próbuj robić z niego cienkiej pizzy neapolitańskiej. Inny kształt, inne ciasto i sposób pieczenia.",sourceTitle:"Visit Sicily · Sfinciuni",sourceURL:URL(string:"https://www.visitsicily.info/en/ricetta/sfinciuni/")),
    .init(id:"scacciata",category:"SICILIA · CATANIA",title:"Scacciata to zamknięty placek.",summary:"Nadziewany placek z wschodniej Sycylii, a nie tylko inna nazwa pizzy.",detail:"Regionalne wersje wypełnia się m.in. serem, warzywami, oliwkami lub anchois. Ciasto ma zamknąć farsz i utrzymać go podczas wypieku; nie potrzebuje typowego otwartego cornicione.",tip:"Przy większym farszu zwróć uwagę na wilgoć i dokładne zamknięcie brzegów.",sourceTitle:nil,sourceURL:nil),
    .init(id:"romana",category:"ROMA · STYLE",title:"Pizza tonda romana jest cienka.",summary:"Cienka, chrupiąca pizza rzymska ma inne prowadzenie niż miękka neapolitańska.",detail:"Styl rzymski obejmuje też pizzę al taglio z blachy. Nie ma jednej receptury wspólnej dla całego Rzymu, dlatego wybierz cel: cienki okrągły placek czy puszysty kawałek z blachy.",tip:"Parametry w kalkulatorze traktuj jako start; piec i technika zmieniają efekt.",sourceTitle:nil,sourceURL:nil),
    .init(id:"cornicione",category:"NAPOLI · FORMOWANIE",title:"Brzeg zostawiasz przy formowaniu.",summary:"Środek rozciągaj od środka na zewnątrz; nie wyciskaj gazu z rantu.",detail:"Dobrze napowietrzone kulki dają lekki brzeg, ale technika nie naprawi ciasta, które straciło strukturę. Użyj delikatnego podsypania i nie ciągnij za jeden punkt.",tip:"Jeśli ciasto się cofa, przerwij i daj mu odpocząć.",sourceTitle:"AVPN · receptura i technika",sourceURL:URL(string:"https://www.pizzanapoletana.org/en/ricetta_pizza_napoletana")),
    .init(id:"home-oven",category:"FORNO · DOMOWY PIEC",title:"Piec domowy potrzebuje czasu.",summary:"Kamień lub stal nagrzej dłużej niż wskazuje sama kontrolka piekarnika.",detail:"Masa kamienia musi zgromadzić ciepło. W domowym piecu pizza piecze się dłużej niż w piecu neapolitańskim 450–500°C, dlatego zbyt mokre ciasto może zostać wilgotne w środku.",tip:"Zmierz temperaturę powierzchni kamienia, jeśli masz termometr na podczerwień.",sourceTitle:nil,sourceURL:nil)
]

struct KnowledgeView: View {
    @State private var search = ""
    @State private var selectedCategory = "Wszystko"
    private let categories = ["Wszystko", "Fermentacja", "Mąka", "Napoli", "Sicilia", "Technika"]

    private var filtered: [KnowledgeNote] {
        knowledgeNotes.filter { note in
            let matchesCategory: Bool
            switch selectedCategory {
            case "Fermentacja": matchesCategory = ["TEMPERATURA","LIEVITO · DROŻDŻE","LIEVITO MADRE","PUNTATA · ODPOCZYNEK","FRIGO · CHŁODZENIE","PICCO · SZCZYT"].contains(note.category)
            case "Mąka": matchesCategory = note.category.contains("FARINA") || note.category.contains("ACQUA") || note.category.contains("SÓL")
            case "Napoli": matchesCategory = note.category.contains("NAPOLI") || note.category.contains("AVPN")
            case "Sicilia": matchesCategory = note.category.contains("SICILIA")
            case "Technika": matchesCategory = ["IMPASTO · WYRABIANIE","STAGLIO · KULKOWANIE","FORNO · DOMOWY PIEC"].contains(note.category)
            default: matchesCategory = true
            }
            return matchesCategory && (search.isEmpty || note.title.localizedCaseInsensitiveContains(search) || note.detail.localizedCaseInsensitiveContains(search) || note.category.localizedCaseInsensitiveContains(search))
        }
    }

    var body: some View {
        ScreenShell(
            section: "Quaderno · 03",
            title: "Wiedza do\nugryzienia.",
            subtitle: "Włoskie style, fermentacja i kuchenne inside tips. Zapisane lokalnie do czytania offline.",
            art: false
        ) {
            VStack(alignment: .leading, spacing: 15) {
                featuredNote
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass").foregroundStyle(Palette.gold)
                    TextField("Szukaj w notatkach", text: $search)
                        .font(.system(size: 12, design: .rounded))
                        .autocorrectionDisabled()
                }
                .padding(.horizontal, 12)
                .frame(height: 44)
                .background(Palette.surface, in: RoundedRectangle(cornerRadius: 13))
                .overlay(RoundedRectangle(cornerRadius: 13).stroke(Palette.line.opacity(0.7), lineWidth: 0.7))

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 7) {
                        ForEach(categories, id: \.self) { category in
                            Button(category) { selectedCategory = category }
                                .font(.system(size: 11, weight: .semibold, design: .rounded))
                                .foregroundStyle(selectedCategory == category ? Palette.background : Palette.secondary)
                                .padding(.horizontal, 11)
                                .frame(height: 30)
                                .background(selectedCategory == category ? Palette.dough : Palette.surface, in: Capsule())
                                .overlay(Capsule().stroke(selectedCategory == category ? Palette.dough : Palette.line, lineWidth: 0.7))
                        }
                    }
                }

                VStack(spacing: 0) {
                    ForEach(filtered) { note in
                        KnowledgeRow(note: note)
                    }
                }
                .padding(.horizontal, 14)
                .background(Palette.surface, in: RoundedRectangle(cornerRadius: 15))
                .overlay(RoundedRectangle(cornerRadius: 15).stroke(Palette.line.opacity(0.62), lineWidth: 0.7))
                .overlay(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 3).fill(Palette.tomato.opacity(0.8)).frame(width: 2).padding(.vertical, 16)
                }

                HStack {
                    Image(systemName: "pencil.tip.crop.circle").foregroundStyle(Palette.gold)
                    Text("Notes from the home oven")
                        .foregroundStyle(Palette.secondary)
                    Spacer()
                    Text("RekinLudojad")
                        .foregroundStyle(Palette.dough)
                }
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .padding(.horizontal, 3)
                .padding(.top, 3)
            }
        }
    }

    private var featuredNote: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("SICILIA · PALERMO").font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1.3).foregroundStyle(Palette.gold)
                Spacer()
                Image(systemName: "scribble.variable").font(.system(size: 17)).foregroundStyle(Palette.tomatoPale)
            }
            Text("Nie każda pizza\nmusi być okrągła.")
                .font(.system(size: 25, weight: .regular, design: .serif))
                .foregroundStyle(Palette.text)
            Text("Sfincione palermitano wyrasta wysoko na blasze. Miękki, gąbczasty miękisz i cebulowo-pomidorowy wierzch mają własną tradycję.")
                .font(.system(size: 11, design: .rounded))
                .foregroundStyle(Palette.secondary)
                .lineSpacing(2)
            HStack(spacing: 7) {
                Label("Palermo", systemImage: "mappin")
                Text("·")
                Text("Ciasto na blachę")
            }
            .font(.system(size: 11, weight: .semibold, design: .rounded))
            .foregroundStyle(Palette.dough)
            .padding(.top, 2)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            ZStack(alignment: .trailing) {
                LinearGradient(colors: [Palette.surface, Palette.raised], startPoint: .leading, endPoint: .trailing)
                SfincioneSketch().frame(width: 112, height: 75).opacity(0.85).padding(.trailing, 7)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Palette.gold.opacity(0.42), lineWidth: 0.8))
    }
}

struct KnowledgeRow: View {
    var note: KnowledgeNote
    @State private var expanded = false
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.easeOut(duration: 0.18)) { expanded.toggle() }
            } label: {
                HStack(alignment: .top, spacing: 10) {
                    Text(String(note.id.prefix(2)).uppercased())
                        .font(.system(size: 11, weight: .medium, design: .serif))
                        .foregroundStyle(Palette.gold)
                        .frame(width: 24, height: 24)
                        .overlay(Circle().stroke(Palette.gold.opacity(0.38), lineWidth: 0.7))
                    VStack(alignment: .leading, spacing: 4) {
                        Text(note.category)
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .tracking(1.2)
                            .foregroundStyle(Palette.muted)
                        Text(note.title)
                            .font(.system(size: 15, weight: .regular, design: .serif))
                            .foregroundStyle(Palette.text)
                        Text(note.summary)
                            .font(.system(size: 11, design: .rounded))
                            .foregroundStyle(Palette.secondary)
                            .multilineTextAlignment(.leading)
                    }
                    Spacer(minLength: 3)
                    Image(systemName: expanded ? "minus" : "plus")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(Palette.gold)
                        .padding(.top, 8)
                }
                .contentShape(Rectangle())
                .padding(.vertical, 12)
            }
            .buttonStyle(.plain)

            if expanded {
                VStack(alignment: .leading, spacing: 9) {
                    Text(note.detail)
                        .font(.system(size: 11, design: .rounded))
                        .foregroundStyle(Palette.secondary)
                        .lineSpacing(2)
                    HStack(alignment: .top, spacing: 6) {
                        Image(systemName: "lightbulb").foregroundStyle(Palette.gold)
                        Text(note.tip).foregroundStyle(Palette.dough)
                    }
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    if let sourceTitle = note.sourceTitle, let sourceURL = note.sourceURL {
                        Link(destination: sourceURL) {
                            Label(sourceTitle, systemImage: "arrow.up.right")
                                .font(.system(size: 11, weight: .semibold, design: .rounded))
                                .foregroundStyle(Palette.chalkBlue)
                        }
                    }
                }
                .padding(.leading, 34)
                .padding(.bottom, 13)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
            Rectangle().fill(Palette.line.opacity(0.45)).frame(height: 0.6)
        }
    }
}

struct SfincioneSketch: View {
    var body: some View {
        Canvas { context, size in
            let rect = CGRect(x: 8, y: 22, width: size.width - 16, height: 43)
            let shadow = rect.offsetBy(dx: 2, dy: 5)
            context.fill(Path(roundedRect: shadow, cornerRadius: 7), with: .color(.black.opacity(0.22)))
            context.fill(Path(roundedRect: rect, cornerRadius: 7), with: .color(Palette.gold.opacity(0.8)))
            let inner = rect.insetBy(dx: 5, dy: 5)
            context.fill(Path(roundedRect: inner, cornerRadius: 4), with: .color(Palette.dough.opacity(0.88)))
            context.stroke(Path(roundedRect: rect, cornerRadius: 7), with: .color(Palette.text.opacity(0.55)), lineWidth: 1)
            for i in 0..<4 {
                var line = Path()
                let y = inner.minY + 9 + CGFloat(i) * 8
                line.move(to: CGPoint(x: inner.minX + 6, y: y))
                line.addQuadCurve(to: CGPoint(x: inner.maxX - 5, y: y + CGFloat(i.isMultiple(of: 2) ? 2 : -1)),
                                 control: CGPoint(x: size.width / 2, y: y - 4))
                context.stroke(line, with: .color(Palette.tomato.opacity(0.75)), style: StrokeStyle(lineWidth: 4, lineCap: .round))
            }
            for i in 0..<18 {
                let x = inner.minX + CGFloat(i) * inner.width / 18 + CGFloat(sin(Double(i) * 12) * 1.5)
                let y = inner.minY + CGFloat((i * 17) % 29) + 2
                let fleck = Path(ellipseIn: CGRect(x: x, y: y, width: 2 + CGFloat(i % 3), height: 1.3))
                context.fill(fleck, with: .color(i.isMultiple(of: 2) ? Palette.basil.opacity(0.76) : Palette.text.opacity(0.7)))
            }
        }
        .rotationEffect(.degrees(-5))
    }
}

struct FlourAtlasView: View {
    @State private var search = ""
    @State private var country = "Wszystkie"
    private let countries = ["Wszystkie","Włochy","Francja","USA / UK","Argentyna","Australia","Japonia","Polska","Europa"]
    private var filtered: [Flour] {
        Flour.all.filter { flour in
            let matchCountry = country == "Wszystkie" || flour.country.localizedCaseInsensitiveContains(country) || (country == "Europa" && flour.country.localizedCaseInsensitiveContains("Europa"))
            let matchSearch = search.isEmpty || [flour.name, flour.mill, flour.country, flour.type, flour.use].contains { $0.localizedCaseInsensitiveContains(search) }
            return matchCountry && matchSearch
        }
    }

    var body: some View {
        ScreenShell(
            section: "Atlante · 04",
            title: "Poznaj swoją\nmąkę.",
            subtitle: "Różne młyny, typy i zastosowania. W opisach W jest wskazówką — nie obietnicą czasu.",
            art: false
        ) {
            VStack(alignment: .leading, spacing: 13) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass").foregroundStyle(Palette.gold)
                    TextField("Młyn, typ, kraj…", text: $search)
                        .font(.system(size: 12, design: .rounded))
                        .autocorrectionDisabled()
                }
                .padding(.horizontal, 12)
                .frame(height: 44)
                .background(Palette.surface, in: RoundedRectangle(cornerRadius: 13))
                .overlay(RoundedRectangle(cornerRadius: 13).stroke(Palette.line.opacity(0.7), lineWidth: 0.7))

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(countries, id: \.self) { item in
                            Button(item) { country = item }
                                .font(.system(size: 11, weight: .semibold, design: .rounded))
                                .foregroundStyle(item == country ? Palette.background : Palette.secondary)
                                .padding(.horizontal, 10)
                                .frame(height: 29)
                                .background(item == country ? Palette.dough : Palette.surface, in: Capsule())
                        }
                    }
                }

                HStack {
                    Text("\(filtered.count) MĄK").sectionEyebrow()
                    Spacer()
                    Text("SIŁA · KRAJ · PRZEZNACZENIE")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .tracking(1)
                        .foregroundStyle(Palette.muted)
                }
                .padding(.horizontal, 3)

                VStack(spacing: 0) {
                    ForEach(filtered) { flour in FlourRow(flour: flour) }
                }
                .padding(.horizontal, 14)
                .background(Palette.surface, in: RoundedRectangle(cornerRadius: 15))
                .overlay(RoundedRectangle(cornerRadius: 15).stroke(Palette.line.opacity(0.62), lineWidth: 0.7))

                Text("Dane orientacyjne. Sprawdź aktualną kartę producenta i opakowanie konkretnej partii; siła mąki nie wyznacza samodzielnie fermentacji.")
                    .font(.system(size: 11, design: .rounded))
                    .foregroundStyle(Palette.muted)
                    .padding(.horizontal, 3)
            }
        }
    }
}

struct FlourRow: View {
    var flour: Flour
    @State private var expanded = false
    private var accent: Color {
        switch flour.color {
        case "tomato": Palette.tomatoPale
        case "olive": Palette.basil
        case "gold": Palette.gold
        default: Palette.dough
        }
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.easeOut(duration: 0.18)) { expanded.toggle() }
            } label: {
                HStack(spacing: 10) {
                    VStack(spacing: 3) {
                        Image(systemName: "leaf")
                            .font(.system(size: 13))
                            .foregroundStyle(accent)
                        Text(flour.type.uppercased())
                            .font(.system(size: 6, weight: .heavy, design: .rounded))
                            .tracking(0.5)
                            .foregroundStyle(Palette.secondary)
                    }
                    .frame(width: 38, height: 38)
                    .background(Palette.raised, in: RoundedRectangle(cornerRadius: 11))
                    VStack(alignment: .leading, spacing: 3) {
                        Text(flour.name).font(.system(size: 14, weight: .regular, design: .serif)).foregroundStyle(Palette.text)
                        Text("\(flour.mill) · \(flour.country)").font(.system(size: 11, weight: .medium, design: .rounded)).foregroundStyle(Palette.secondary)
                    }
                    Spacer(minLength: 2)
                    if let range = flour.strength {
                        Text("W \(range.lowerBound)–\(range.upperBound)")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundStyle(accent)
                            .multilineTextAlignment(.trailing)
                    }
                    Image(systemName: expanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Palette.muted)
                        .padding(.leading, 1)
                }
                .contentShape(Rectangle())
                .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            if expanded {
                Text(flour.use)
                    .font(.system(size: 11, design: .rounded))
                    .foregroundStyle(Palette.secondary)
                    .padding(.leading, 48)
                    .padding(.bottom, 12)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
            Rectangle().fill(Palette.line.opacity(0.45)).frame(height: 0.6)
        }
    }
}

