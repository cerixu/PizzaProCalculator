# PizzaLab — natywna aplikacja iOS

To osobna aplikacja SwiftUI. Nie ładuje strony WWW, nie wymaga Pages ani połączenia z internetem. Receptura, aktywny proces, pomiary i archiwum są zapisywane atomowo w lokalnym pliku aplikacji.

## Budowanie IPA

IPA można zbudować lokalnie na Macu z Xcode 26 lub nowszym oraz XcodeGen:

1. Zainstaluj XcodeGen: brew install xcodegen
2. Przejdź do katalogu ios-app.
3. Uruchom zsh build-ipa.sh.

Wynikiem jest build/PizzaLab-unsigned.ipa. IPA jest niepodpisana i nie wymaga certyfikatu w procesie budowania. Podpiszesz ją później w Signulous przed instalacją na iPhonie.

Repo ma workflow GitHub Actions budujący aplikację na macOS 26 z Xcode. Push zmian do gałęzi testowej tworzy artefakt `PizzaLab-unsigned-IPA` i aktualizuje publiczne prerelease z tym samym linkiem do IPA. Możesz otworzyć wydanie w Safari na iPhonie, pobrać plik i zaimportować go do Signulous.

## Model fermentacji

Wykres liczy rzeczywisty czas pomiędzy zapisanymi etapami i całkuje tempo reakcji w odcinkach czasu, używając temperatury ciasta oraz temperatury miejsca, w którym ciasto leży. Model uwzględnia stopniowe stygnięcie i ogrzewanie, rodzaj i dawkę zaczynu, sól, hydrację i orientacyjną tolerancję mąki. Przyszłe wartości używają ustawionego planu i są oznaczone jako prognoza.

Szczyt nie jest jedną uniwersalną godziną: model pokazuje szacowane okno oraz ryzyko, a nie twardą granicę. Zapisany wygląd, objętość, zapach i napięcie ciasta pozostają kluczowe.

## Prywatność

Aplikacja nie ma backendu, konta ani telemetrii. Eksport i przywracanie kopii są dostępne w menu.

## Grafika

Akwarela pizzy: Adobe Stock, asset 551887295 (ilustracja oznaczona jako niewygenerowana AI; licencja pozyskana do tej aplikacji). Tekstura papieru: Adobe Stock, asset 464389663 (licencja pozyskana do tej aplikacji). W ustawieniach aplikacji widnieje dyskretny podpis „Designed by RekinLudojad”.
