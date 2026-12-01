# Pizza Lab

Przeglądarkowy kalkulator ciasta na pizzę w języku polskim. Aplikacja jest przygotowana jako PWA i działa offline po pierwszym załadowaniu.

## Publikacja przez GitHub Pages

W repozytorium otwórz **Settings → Pages**. W sekcji **Build and deployment** wybierz **Deploy from a branch**, wskaż gałąź **main** i katalog **/(root)**, a potem kliknij **Save**. Po zakończeniu publikacji GitHub pokaże adres strony w tej samej sekcji. Otwórz go w Safari, aby sprawdzić aplikację; HTTPS uruchomi manifest PWA i pamięć offline.

## Instalacja na iPhonie

Opublikuj repozytorium pod adresem HTTPS (na przykład przez GitHub Pages), otwórz stronę w Safari, stuknij **Udostępnij → Dodaj do ekranu początkowego**, włącz **Otwórz jako aplikację internetową** i potwierdź. Po dodaniu Pizza Lab uruchamia się jako aplikacja bez paska przeglądarki. Service worker i cache offline działają na HTTPS lub `localhost`; samo otwarcie pliku `index.html` nie aktywuje funkcji PWA.

## Co jest w środku

- Receptury startowe dla neapolitany, rzymskiej tondy, pizzy z blachy, alla pala i stylu sycylijskiego.
- Przelicznik gramatur dla liczby porcji, hydracji, soli, oliwy, cukru i zaczynu.
- Pola procentów i temperatur akceptują polski przecinek dziesiętny (np. `0,65`) oraz kropkę.
- Liczba kulek może wynosić do 500, a gramatura jednej kulki od 1 do 2000 g.
- Świeże i suszone drożdże, aktywny zakwas o hydracji 100% oraz Molino Grassi Lievito Madre.
- Widoczny wybór czterech rodzajów zaczynu; po wybraniu Molino Grassi ustawia się punkt startowy 0,65%, który można swobodnie zmienić.
- Przy wyborze Molino Grassi dawka startowa wynosi 0,65% dla długiego chłodzenia 48 h (punkt z praktyki użytkownika); procent można swobodnie zmienić. Karta produktu producenta podaje 4% jako własne zalecenie.
- Ocena hydracji i czasu z karty konkretnej mąki, temperatury blatu i lodówki oraz dawki zaczynu.
- Oś czasu i własny przebieg fermentacji: wpisz godzinę wyrobienia, minuty odpoczynku masy, godziny kulek na blacie przed lodówką, planowany chłód i dogrzewanie. Kalkulator wyliczy godziny kulkowania i chłodzenia oraz porówna plan z przewidywanym oknem szczytu.
- Podaje łączny czas kulek poza lodówką, rozbity na leżakowanie przed chłodzeniem i ogrzanie przed pieczeniem, oraz czas w lodówce.
- Dla zakwasu 100% kalkulator odlicza jego wodę i mąkę.
- Dawka świeżych drożdży jest porównana z szerokim zakresem AVPN w g/l wody; suche są przeliczane orientacyjnie 1:3 do świeżych.
- Wykres pokazuje etapy procesu na osi czasu i orientacyjne okno użycia wyliczone z rodzaju mąki, temperatury oraz dawki zaczynu.
- Wykres zaznacza też szacowane narastanie ryzyka przefermentowania po oknie użycia, z osobną strefą na osi czasu.
- Mieszanka mąk liczona osobno; mąki bezglutenowe nie są oferowane jako samodzielna baza do ciasta pszennego.
- Atlas mąk, filtry, instrukcja pracy z ciastem oraz podpowiedzi przy typowych problemach; wśród kart mąk są Caputo Pizzeria / Blue, Saccorosso, Doppio Zero, A Metro, Aria i Nuvola Super.
- Automatyczny zapis ustawień w pamięci lokalnej przeglądarki.
- Instalowalna PWA z ikoną i pamięcią offline oraz układem dostosowanym do iPhone'a.

Wartości W i okna czasu są przypisane do konkretnych produktów, gdy podaje je młyn. Przy znanym W bez czasu producenta kalkulator przyjmuje jawnie oznaczony punkt startowy; nie wyprowadza W z samego białka. Hydratacja i dawka zaczynu korygują tempo, a temperatura zmienia je wyraźniej. Okno użycia pozostaje szacunkiem — zwłaszcza przy zakwasie oraz mieszankach. Ostatecznie decydują specyfikacja z opakowania i obserwacja ciasta.
