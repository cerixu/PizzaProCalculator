const flours = [
  {id:"caputo",name:"Caputo Pizzeria / Blue · 00",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Napoletana",strength:"W 260–280",strengthW:[260,280],protein:"12,5% białka",description:"Klasyczna niebieska mąka do pizzy neapolitańskiej. Producent podaje średnią fermentację 8–12 h.",hydration:"60–68%",hydrationRange:[60,68],proofHours:{min:8,max:12,label:"8–12 h"},sourceUrl:"https://www.mulinocaputo.it/en/prodotti/pizzeria-5kg/",proofSourceUrl:"https://www.mulinocaputo.it/en/product-category/pizza-flour/",color:"#688db2",categories:["Pizza"]},
  {id:"caputo-saccorosso",name:"Caputo Saccorosso · 00",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Długa fermentacja",strength:"W 300–320",strengthW:[300,320],protein:"13% białka",description:"Mocniejsza mąka do długiego wyrastania i dojrzewania w lodówce. Młyn nie podaje jednego uniwersalnego czasu — dopasuj go do temperatury i dawki drożdży.",hydration:"62–72%",hydrationRange:[62,72],sourceUrl:"https://www.mulinocaputo.it/en/prodotti/saccorosso/",color:"#bd5548",categories:["Pizza","Mocna"]},
  {id:"caputo-doppio-zero",name:"Caputo Doppio Zero · 00",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Uniwersalna",strength:"W 220–240",strengthW:[220,240],protein:"12% białka",description:"Uniwersalna mąka typu 00 do lekkich, miękkich ciast. Użyj krótszej fermentacji i zacznij od umiarkowanej hydracji.",hydration:"58–66%",hydrationRange:[58,66],sourceUrl:"https://www.mulinocaputo.it/en/prodotti/doppio-zero/",color:"#d6b578",categories:["Pizza"]},
  {id:"caputo-a-metro",name:"Caputo A Metro · 00",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Pala · blacha",strength:"W 310–330",strengthW:[310,330],protein:"13,5% białka",description:"Mąka do pizza a metro, alla pala i z blachy. Dobra baza do ciast o wyższej hydracji; wodę dodawaj stopniowo.",hydration:"68–78%",hydrationRange:[68,78],sourceUrl:"https://www.mulinocaputo.it/en/prodotti/a-metro/",color:"#cba56b",categories:["Pizza","Mocna"]},
  {id:"caputo-aria",name:"Caputo Aria · 0",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Z zakwasem",strength:"W 300–320",strengthW:[300,320],protein:"13% białka",description:"Mąka typu 0 z zakwasem pszennym, przeznaczona do lekkich ciast na blachę, pala i pinsę. Zakwas w mące nie zastępuje osobno wybranego zaczynu w kalkulatorze.",hydration:"68–78%",hydrationRange:[68,78],sourceUrl:"https://www.mulinocaputo.it/prodotti/aria/",color:"#c7a46d",categories:["Pizza","Mocna"]},
  {id:"caputo-nuvola-super",name:"Caputo Nuvola Super · 0",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Mocna · lekki brzeg",strength:"W 320–340",strengthW:[320,340],protein:"13,5% białka",description:"Mocna mąka do mocno napowietrzonych brzegów i ciast bezpośrednich lub z prefermentem. Wyższe W nie wyznacza samo czasu fermentacji.",hydration:"65–75%",hydrationRange:[65,75],sourceUrl:"https://www.mulinocaputo.it/en/products/nuvola-super-5kg/",color:"#bd8b62",categories:["Pizza","Mocna"]},
  {id:"nuvola",name:"Caputo Nuvola · 0",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Lekki brzeg",strength:"W 270–290",strengthW:[270,290],protein:"12,5% białka",description:"Do lekkich, mocno napowietrzonych brzegów i ciast o wysokiej hydracji.",hydration:"65–75%",hydrationRange:[65,75],proofHours:{min:24,max:null,label:"24 h+"},sourceUrl:"https://www.mulinocaputo.it/en/prodotti/nuvola-professional/",proofSourceUrl:"https://www.mulinocaputo.it/en/product-category/pizza-flour/",color:"#d38b57",categories:["Pizza"]},
  {id:"manitoba",name:"Manitoba W380",origin:"Włochy · Molino Grassi",flag:"🇮🇹",tag:"Mocna",strength:"W 380",strengthW:[380,380],protein:"mąka mocna",description:"Wersja Molino Grassi ma W380; producent opisuje ją do długiej fermentacji.",hydration:"65–78%",hydrationRange:[65,78],sourceUrl:"https://www.molinograssi.it/product/manitoba/",color:"#b7a56f",categories:["Pizza","Mocna"]},
  {id:"tipo0",name:"Tipo 0 · ogólna",origin:"Włochy",flag:"🇮🇹",tag:"Uniwersalna",strength:"W zależy od młyna",strengthW:null,protein:"sprawdź opakowanie",description:"Tipo 0 opisuje stopień przemiału, nie siłę. Sprawdź W lub zalecany czas fermentacji konkretnej mąki.",hydration:"58–68%",hydrationRange:[58,68],color:"#bc9768",categories:["Pizza"]},
  {id:"t65",name:"T65 bread flour",origin:"Francja",flag:"🇫🇷",tag:"Rustykalna",strength:"W niepodane",strengthW:null,protein:"białko wg młyna",description:"Klasa popiołowa nie określa siły. Zacznij zachowawczo; chłonność zależy od konkretnego młyna.",hydration:"60–68%",hydrationRange:[60,68],color:"#baa57a",categories:["Mocna"]},
  {id:"bread",name:"Bread flour",origin:"USA",flag:"🇺🇸",tag:"Mocna",strength:"W zależy od młyna",strengthW:null,protein:"zwykle 12–14%",description:"Mąka chlebowa o dobrym potencjale glutenowym. Białko pomaga porównać, ale nie zastępuje W.",hydration:"60–70%",hydrationRange:[60,70],color:"#b9a372",categories:["Pizza","Mocna"]},
  {id:"harina000",name:"Harina 000",origin:"Argentyna",flag:"🇦🇷",tag:"Pszenna",strength:"W zależy od młyna",strengthW:null,protein:"sprawdź opakowanie",description:"Lokalna klasyfikacja 000 nie jest odpowiednikiem włoskiego 00. Dobierz fermentację do parametrów młyna.",hydration:"58–66%",hydrationRange:[58,66],color:"#c29b6d",categories:["Pizza"]},
  {id:"australian",name:"Bakers flour",origin:"Australia",flag:"🇦🇺",tag:"Mocna",strength:"W zależy od młyna",strengthW:null,protein:"zwykle 11–13%",description:"Mąka chlebowa; partie różnią się siłą. Dodawaj wodę stopniowo i obserwuj rozwój glutenu.",hydration:"60–70%",hydrationRange:[60,70],color:"#b8a06a",categories:["Pizza","Mocna"]},
  {id:"japan",name:"Kyōrikiko · strong flour",origin:"Japonia",flag:"🇯🇵",tag:"Mocna",strength:"W zależy od młyna",strengthW:null,protein:"białko wg marki",description:"Japońska mąka mocna (強力粉). Różnice między markami są ważniejsze niż sama nazwa kategorii.",hydration:"60–70%",hydrationRange:[60,70],color:"#b4a07a",categories:["Pizza","Mocna"]},
  {id:"tipo1",name:"Caputo Tipo 1",origin:"Włochy · Mulino Caputo",flag:"🇮🇹",tag:"Do mieszanki",strength:"W 250–270",strengthW:[250,270],protein:"13–14% białka",description:"Mąka z częścią otrębów i zarodka. Producent podaje 65% hydracji i fermentację średnią 8–12 h.",hydration:"65% punkt startu",hydrationRange:[62,68],proofHours:{min:8,max:12,label:"8–12 h"},blendOnly:true,sourceUrl:"https://www.mulinocaputo.it/prodotti/tipo-1/",color:"#a88a5a",categories:["Pełnoziarnista","Mocna"]},
  {id:"whole",name:"Pełnoziarnista",origin:"Polska / Europa",flag:"🇵🇱",tag:"Do mieszanki",strength:"W zależy od młyna",strengthW:null,protein:"więcej błonnika",description:"Otręby chłoną wodę i osłabiają ciągłość glutenu. Dodaj niewielką część do mąki bazowej.",hydration:"65–75%",hydrationRange:[65,75],blendOnly:true,color:"#9f865c",categories:["Pełnoziarnista"]},
  {id:"atta",name:"Atta pełnoziarnista",origin:"Indie",flag:"🇮🇳",tag:"Do mieszanki",strength:"W zależy od młyna",strengthW:null,protein:"pszenica pełnoziarnista",description:"Drobno mielona mąka do roti. W pizzy zacznij od małego udziału i powoli koryguj wodę.",hydration:"65–75%",hydrationRange:[65,75],blendOnly:true,color:"#a88a5a",categories:["Pełnoziarnista"]},
  {id:"spelt",name:"Orkiszowa typ 630",origin:"Niemcy / Polska",flag:"🇩🇪",tag:"Orkisz",strength:"W zależy od młyna",strengthW:null,protein:"białko wg młyna",description:"Aromatyczna pszenica; gluten zachowuje się inaczej niż w zwykłej pszenicy. Zaczynaj od mieszanki.",hydration:"58–68%",hydrationRange:[58,68],color:"#bba46d",categories:["Mocna"]},
  {id:"fast-h6",name:"Molino Grassi · 00 Fast H6",origin:"Włochy · Molino Grassi",flag:"🇮🇹",tag:"Krótka fermentacja",strength:"W 220",strengthW:[220,220],protein:"P/L 0,50",description:"Młyn przeznacza ją do krótkiej fermentacji bezpośredniej; podaje 4–6 h.",hydration:"55–62%",hydrationRange:[55,62],proofHours:{min:4,max:6,label:"4–6 h"},sourceUrl:"https://www.molinograssi.it/product/00-fast-h6/",color:"#c49b67",categories:["Pizza"]},
  {id:"speedy-h10",name:"Molino Grassi · 00 Speedy H10",origin:"Włochy · Molino Grassi",flag:"🇮🇹",tag:"Średnia fermentacja",strength:"W 270",strengthW:[270,270],protein:"P/L 0,55",description:"Do klasycznej i rzymskiej pizzy; producent podaje 8–10 h.",hydration:"58–66%",hydrationRange:[58,66],proofHours:{min:8,max:10,label:"8–10 h"},sourceUrl:"https://www.molinograssi.it/product/00-speedy-h10/",color:"#c89054",categories:["Pizza"]},
  {id:"midi-h12",name:"Molino Grassi · 00 Midi H12",origin:"Włochy · Molino Grassi",flag:"🇮🇹",tag:"Napoletana",strength:"W 290",strengthW:[290,290],protein:"P/L 0,55",description:"Do klasycznej pizzy neapolitańskiej; producent podaje 12–14 h.",hydration:"60–68%",hydrationRange:[60,68],proofHours:{min:12,max:14,label:"12–14 h"},sourceUrl:"https://www.molinograssi.it/product/00-midi-h12/",color:"#d19b63",categories:["Pizza"]},
  {id:"extramidi-h16",name:"Molino Grassi · 00 ExtraMidi H16",origin:"Włochy · Molino Grassi",flag:"🇮🇹",tag:"Mocna",strength:"W 350",strengthW:[350,350],protein:"P/L 0,55",description:"Do średniej i długiej fermentacji; młyn podaje 16–18 h.",hydration:"65–75%",hydrationRange:[65,75],proofHours:{min:16,max:18,label:"16–18 h"},sourceUrl:"https://www.molinograssi.it/product/00-extramidi-h16/",color:"#b7a56f",categories:["Pizza","Mocna"]},
  {id:"slow-h24",name:"Molino Grassi · 00 Slow H24",origin:"Włochy · Molino Grassi",flag:"🇮🇹",tag:"Długa fermentacja",strength:"W 380",strengthW:[380,380],protein:"P/L 0,55",description:"Do pizzy klasycznej, alla pala i z blachy; młyn opisuje ją do długiej fermentacji.",hydration:"68–78%",hydrationRange:[68,78],proofHours:{min:18,max:24,label:"18–24 h"},sourceUrl:"https://www.molinograssi.it/product/00-slow-h24/",color:"#bdca8d",categories:["Pizza","Mocna"]},
  {id:"rice",name:"Mąka ryżowa",origin:"Azja / cały świat",flag:"🌾",tag:"Do podsypki",strength:"bez glutenu",strengthW:null,protein:"nie buduje glutenu",description:"Dobra do podsypania łopaty; sama nie tworzy elastycznego ciasta. Nie jest liczona jako mąka bazowa.",hydration:"do podsypki",baseDough:false,color:"#c5b98d",categories:["Bezglutenowa"]},
  {id:"sorghum",name:"Sorgo / mąka GF",origin:"Afryka / świat",flag:"🌍",tag:"Mieszanka GF",strength:"bez glutenu",strengthW:null,protein:"wymaga blendu GF",description:"Nie używaj samodzielnie jako bazy pszennej pizzy. Ciasto bezglutenowe wymaga osobnej receptury i spoiwa.",hydration:"wg blendu",baseDough:false,color:"#a89a70",categories:["Bezglutenowa"]}
];

const presets = [
  {id:"napoli",name:"Napoletana",subtitle:"miękki brzeg",icon:"🍕",values:{ballCount:4,ballWeight:250,hydration:62,salt:2.8,oil:0,sugar:0,flour:"caputo",blendFlour:"",blendPct:0,leaven:"fresh",leavenPct:.07,coldHours:0,roomHours:12,coldTemp:4,roomTemp:21},hint:"Caputo Pizzeria ma W260–280; ten nastaw mieści się w średnim, 8–12-godzinnym oknie podanym przez młyn. Hydracja 62% mieści się w zakresie AVPN dla pizzy neapolitańskiej. Prowadź ciasto w temperaturze pokojowej, bez obowiązkowego chłodzenia.",style:"neapolitańskiej"},
  {id:"romana",name:"Romana tonda",subtitle:"cienka i chrupka",icon:"◉",values:{ballCount:4,ballWeight:220,hydration:60,salt:2.7,oil:2,sugar:0,flour:"fast-h6",blendFlour:"",blendPct:0,leaven:"dry",leavenPct:.04,coldHours:0,roomHours:6,coldTemp:4,roomTemp:21},hint:"Mąka Fast H6 W220 jest przeznaczona do 4–6 godzin fermentacji. Niższa hydracja ułatwia rozciągnięcie cienkiej bazy, a oliwa pomaga uzyskać chrupki spód."},
  {id:"teglia",name:"Pizza in teglia",subtitle:"puszysta z blachy",icon:"▦",values:{ballCount:1,ballWeight:700,hydration:75,salt:2.6,oil:3,sugar:0,flour:"slow-h24",blendFlour:"",blendPct:0,leaven:"dry",leavenPct:.03,coldHours:18,roomHours:5,coldTemp:4,roomTemp:21},hint:"Mąka Slow H24 W380 jest przeznaczona do długiej fermentacji. Przy 75% hydracji odłóż 5–10% wody i dolej ją tylko wtedy, gdy ciasto wchłonie poprzednią porcję."},
  {id:"pala",name:"Pizza alla pala",subtitle:"lekka i podłużna",icon:"⌁",values:{ballCount:2,ballWeight:300,hydration:75,salt:2.7,oil:1,sugar:0,flour:"slow-h24",blendFlour:"",blendPct:0,leaven:"starter",leavenPct:8,coldHours:18,roomHours:5,coldTemp:4,roomTemp:21},hint:"Mąka W380 i wysoka hydracja pomagają utrzymać podłużne ciasto alla pala. Zakwas 100% hydracji wnosi własną wodę i mąkę — kalkulator odejmuje je od pozostałych składników."},
  {id:"siciliana",name:"Siciliana",subtitle:"złota i sycąca",icon:"▤",values:{ballCount:1,ballWeight:750,hydration:68,salt:2.5,oil:3,sugar:1,flour:"midi-h12",blendFlour:"",blendPct:0,leaven:"fresh",leavenPct:.07,coldHours:0,roomHours:12,coldTemp:4,roomTemp:21},hint:"Mąka Midi H12 W290 jest dobrana do 12–14 godzin fermentacji podanych przez młyn. Oliwa w cieście i na blasze wspiera złoty, miękki spód."}
];

const defaults={ballCount:4,ballWeight:250,hydration:62,salt:2.8,oil:0,sugar:0,flour:"caputo",blendFlour:"",blendPct:0,leaven:"fresh",leavenPct:.07,molinoLateMixing:true,mixAt:"",bulkStartedAt:"",bulkRestMinutes:120,roomBeforeFridgeHours:0,fridgeDurationHours:0,warmupHours:1.5,ballAt:"",fridgeAt:null,actualFridgeAt:"",manualBallAt:"",stageUndo:null,coldTemp:4,roomTemp:21,benchTemp:21,doughTempMix:0,doughTempBall:0};
const leavenChoices=[
  {id:"fresh",title:"Świeże",detail:"Rozpuść w wodzie"},
  {id:"dry",title:"Suszone",detail:"Instant · dawka ok. 1/3"},
  {id:"starter",title:"Zakwas aktywny",detail:"100% hydracji · żywy"},
  {id:"molino",title:"Molino Grassi",detail:"Lievito Madre · suszone"}
];
const leavenInfo={
  fresh:{label:"Drożdże świeże",caption:"delikatna fermentacja · klasyka",dose:"Drożdże świeże na mąkę",unit:"% mąki",note:"Świeże drożdże rozpuść w chłodnej wodzie. Przy długim chłodzie lepiej zacząć od małej dawki."},
  dry:{label:"Drożdże suszone",caption:"wygodnie i precyzyjnie",dose:"Drożdże suszone na mąkę",unit:"% mąki",note:"Drożdże instant można wymieszać z mąką. Suche aktywne mogą wymagać wcześniejszego rozpuszczenia — sprawdź opakowanie."},
  starter:{label:"Aktywny zakwas 100%",caption:"żywy, dokarmiony zakwas",dose:"Aktywny zakwas na mąkę",unit:"% mąki",note:"Zakwas 100% hydracji zawiera tyle samo mąki co wody. Użyj aktywnego zakwasu w szczycie wzrostu; jego tempo jest zmienne."},
  molino:{label:"Molino Grassi · Lievito Madre",caption:"suszone madre + drożdże",dose:"Lievito Madre na mąkę",unit:"% mąki",note:"Punkt startowy długiego chłodzenia: <strong>0,65% przy 48 h</strong> — według Twojej praktyki. Producent podaje 4%; wpisz własną dawkę i oceniaj wzrost. To suszony produkt, nie żywy zakwas."}
};

const methodTemplates=[
  {title:"Odważ i przygotuj wodę",text:"Wlej do miski ok. <strong>90% wody</strong> z receptury. Zostaw trochę wody na sól i późniejsze korekty. Świeże drożdże rozprowadź w wodzie; suchy zaczyn dodaj zgodnie z etykietą."},
  {title:"Połącz składniki spokojnie",text:"Wsyp większość mąki i mieszaj, aż nie będzie suchych miejsc. Dodaj sól, potem stopniowo resztę wody. <strong>Nie spiesz się</strong> — ciasto samo zacznie ją wchłaniać."},
  {title:"Wyrób, aż będzie sprężyste",text:"Wyrabiaj ręcznie 8–12 minut lub mikserem na niskiej prędkości. Gotowe ciasto jest gładkie i sprężyste. Celuj w temperaturę końcową około <strong>23–25°C</strong>."},
  {title:"Daj mu pierwszy odpoczynek",text:"Przykryj miskę i zostaw na <strong>20–30 minut</strong>. Ciasto się rozluźni, a gluten ułoży. Jeśli jest mocno klejące, zwilż dłonie zamiast dosypywać dużo mąki."},
  {title:"Podziel i zaokrąglij",text:"Podziel ciasto na równe porcje. Podwijaj brzegi pod spód, aż powierzchnia kulki stanie się napięta. Ułóż kulki w zamkniętej kuwecie lub pojemniku, zostawiając im miejsce na wzrost."},
  {title:"Fermentuj, obserwuj, piecz",text:"Wstaw pojemnik do lodówki na zadany czas. Wyjmij kulki przed pieczeniem i poczekaj, aż będą napowietrzone i podatne na rozciąganie. Otwieraj od środka, zostawiając <strong>powietrze w brzegu</strong>."}
];
const troubles=[
  {q:"Ciasto jest klejące i trudne do złapania",a:"<b>Nie dosypuj od razu mąki.</b> Zwilż dłonie, daj ciastu 15–20 minut odpoczynku i złóż je kilka razy. Następnym razem odłóż część wody; każda mąka chłonie ją inaczej."},
  {q:"Kulka prawie nie urosła",a:"Sprawdź, czy ciasto naprawdę się ogrzało i czy zakwas był aktywny. Daj mu więcej czasu w cieple. Zimne ciasto rośnie wolniej — nie oceniaj go zaraz po wyjęciu z lodówki."},
  {q:"Ciasto rozlewa się i traci napięcie",a:"Prawdopodobnie fermentowało za długo lub za ciepło. Delikatnie zaokrąglij kulkę, schłódź ją i upiecz wcześniej. Kolejny raz skróć czas albo zmniejsz ilość drożdży."},
  {q:"Ciasto kurczy się podczas rozciągania",a:"Gluten potrzebuje odpoczynku. Przykryj placek na 10–15 minut, po czym wróć do niego. Otwieraj od środka, a wałka używaj tylko wtedy, gdy chcesz cienką, zwartą bazę."},
  {q:"Spód blady, a ser już się rumieni",a:"Rozgrzej stal, kamień lub blachę dłużej i piecz niżej w piekarniku. W zwykłym domowym piecu pomaga maksymalna temperatura i dobrze nagrzany nośnik."}
];

const $=id=>document.getElementById(id);
const inputIds=["ballCount","ballWeight","hydration","salt","oil","sugar","blendPct","leavenPct","bulkRestMinutes","roomBeforeFridgeHours","fridgeDurationHours","warmupHours","coldTemp","roomTemp","benchTemp","doughTempMix","doughTempBall"];
const decimalInputIds=["hydration","salt","oil","sugar","blendPct","leavenPct","bulkRestMinutes","roomBeforeFridgeHours","fridgeDurationHours","warmupHours","coldTemp","roomTemp","benchTemp","doughTempMix","doughTempBall"];
const doughStorageKey="pizzalab-doughs";
let state={...defaults};let activePreset=null;let activeFilter="Wszystkie";let toastTimer;let loadedRecipe=null;let selectedFermentationDetail="";let doughBatches=[];let activeDoughId="";
try{
  const savedDoughStore=JSON.parse(localStorage.getItem(doughStorageKey)||"null");
  if(savedDoughStore&&Array.isArray(savedDoughStore.items)&&savedDoughStore.items.length){
    doughBatches=savedDoughStore.items.filter(item=>item&&item.id&&item.state&&typeof item.state==="object");
    activeDoughId=doughBatches.some(item=>item.id===savedDoughStore.activeId)?savedDoughStore.activeId:doughBatches[0]?.id||"";
    loadedRecipe=doughBatches.find(item=>item.id===activeDoughId)?.state||null;
    if(loadedRecipe)state={...state,...loadedRecipe};
  }
}catch{}
if(!loadedRecipe){try{loadedRecipe=JSON.parse(localStorage.getItem("pizzalab-recipe")||"null");if(loadedRecipe)state={...state,...loadedRecipe}}catch{}}
function findMatchingPreset(values=state){return presets.find(p=>Object.entries(p.values).filter(([key])=>key!=="coldHours"&&key!=="roomHours").every(([key,value])=>values[key]===value))?.id||null}
activePreset=findMatchingPreset();

const hourMs=60*60*1000;
function localDateTimeValue(date){return new Date(date.getTime()-date.getTimezoneOffset()*60000).toISOString().slice(0,16)}
function parseLocalDateTime(value){if(!value)return null;const date=new Date(value);return Number.isFinite(date.getTime())?date:null}
function addHours(date,hours){return new Date(date.getTime()+hours*hourMs)}
function formatMoment(date,options={}){return new Intl.DateTimeFormat("pl-PL",{day:"numeric",month:"short",hour:"2-digit",minute:"2-digit",...options}).format(date)}
function formatDuration(hours){const minutes=Math.max(0,Math.round(hours*60)),wholeHours=Math.floor(minutes/60),rest=minutes%60;return wholeHours?`${wholeHours} h${rest?` ${rest} min`:""}`:`${rest} min`}
function formatWindow(start,end){const time=date=>new Intl.DateTimeFormat("pl-PL",{hour:"2-digit",minute:"2-digit"}).format(date);const sameDay=start.getFullYear()===end.getFullYear()&&start.getMonth()===end.getMonth()&&start.getDate()===end.getDate();return sameDay?`${new Intl.DateTimeFormat("pl-PL",{day:"numeric",month:"short"}).format(start)} · ${time(start)}–${time(end)}`:`${formatMoment(start)} – ${formatMoment(end)}`}
function formatInputMoment(value){const date=parseLocalDateTime(value);return date?formatMoment(date):"—"}
function initializeSchedule(){
  const legacyRoom=Number(state.roomHours)||0,legacyCold=Number(state.coldHours)||0;
  const mix=parseLocalDateTime(state.mixAt);
  if(loadedRecipe&&!Object.prototype.hasOwnProperty.call(loadedRecipe,"bulkRestMinutes")){
    const oldBall=parseLocalDateTime(loadedRecipe.ballAt),oldFridge=parseLocalDateTime(loadedRecipe.fridgeAt);
    if(oldBall&&mix)state.bulkRestMinutes=Math.max(0,(oldBall-mix)/60000);
    if(oldFridge&&oldBall)state.roomBeforeFridgeHours=Math.max(0,(oldFridge-oldBall)/hourMs);
    if(legacyCold>0)state.fridgeDurationHours=legacyCold;else if(oldFridge)state.fridgeDurationHours=48;
  }
  delete state.roomHours;delete state.coldHours;
  loadedRecipe=null;updateScheduleMoments();
}
function safeNumber(key,min,max,fallback){let val=Number(state[key]);if(!Number.isFinite(val))val=fallback;return Math.min(max,Math.max(min,val))}
function getFlour(id){return flours.find(f=>f.id===id)||flours[0]}
function getLeaven(){return leavenInfo[state.leaven]||leavenInfo.fresh}
function parseLocalizedNumber(value){const normalized=String(value).trim().replace(/\s/g,"").replace(",",".");if(!normalized||normalized==="."||normalized==="-"||normalized==="-.")return NaN;return Number(normalized)}
function formatLocalizedNumber(value){return new Intl.NumberFormat("pl-PL",{useGrouping:false,maximumFractionDigits:2}).format(value)}
function readForm(){for(const id of inputIds)state[id]=parseLocalizedNumber($(id).value);state.mixAt=$("mixAt").value;state.bulkStartedAt=$("bulkStartedAt").value;state.manualBallAt=$("manualBallAt").value;state.actualFridgeAt=$("actualFridgeAt").value;state.flour=$("flourSelect").value;state.blendFlour=$("blendFlour").value;}
function renderLeavenChoices(){$("leaven-picker").innerHTML=leavenChoices.map(choice=>`<button class="leaven-choice ${state.leaven===choice.id?"selected":""}" type="button" data-leaven="${choice.id}" aria-pressed="${state.leaven===choice.id}"><span class="leaven-choice-check">${state.leaven===choice.id?"✓":""}</span><b>${choice.title}</b><small>${choice.id==="molino"?`${choice.detail} · start 0,65%`:choice.detail}</small></button>`).join("");document.querySelectorAll(".leaven-choice").forEach(button=>button.addEventListener("click",()=>{const type=button.dataset.leaven;if(state.leaven===type)return;state.leaven=type;const freshReference=1.5*(state.hydration/100)/10;state.leavenPct=type==="starter"?8:type==="molino"?0.65:type==="dry"?Math.round(freshReference/3*100)/100:Math.round(freshReference*100)/100;$("leavenPct").value=formatLocalizedNumber(state.leavenPct);activePreset=null;renderLeavenChoices();renderPresets();calculate()}))}
function setInputs(){$("flourSelect").value=state.flour;$("blendFlour").value=state.blendFlour;renderLeavenChoices();for(const id of inputIds)$(id).value=decimalInputIds.includes(id)?formatLocalizedNumber(state[id]):state[id];$("doughTempMix").value=state.doughTempMix?formatLocalizedNumber(state.doughTempMix):"";$("doughTempBall").value=state.doughTempBall?formatLocalizedNumber(state.doughTempBall):"";$("mixAt").value=state.mixAt||"";$("bulkStartedAt").value=state.bulkStartedAt||"";$("manualBallAt").value=state.manualBallAt||"";$("actualFridgeAt").value=state.actualFridgeAt||"";updateScheduleMoments()}
function fmt(n,d=0){return new Intl.NumberFormat("pl-PL",{minimumFractionDigits:d,maximumFractionDigits:d}).format(n)}
function grams(n){return n<1?fmt(n,2):fmt(Math.round(n))}
function updateScheduleMoments(){const mix=parseLocalDateTime(state.mixAt);if(!mix){state.ballAt="";state.fridgeAt="";return}const bulkStart=parseLocalDateTime(state.bulkStartedAt)||mix,actualFridge=parseLocalDateTime(state.actualFridgeAt),bulkMinutes=Math.max(0,Number(state.bulkRestMinutes)||0),roomHours=Math.max(0,Number(state.roomBeforeFridgeHours)||0),coldHours=Math.max(0,Number(state.fridgeDurationHours)||0);const ball=addHours(bulkStart,bulkMinutes/60);state.ballAt=state.manualBallAt||localDateTimeValue(ball);state.fridgeAt=actualFridge?localDateTimeValue(actualFridge):coldHours>0?localDateTimeValue(addHours(parseLocalDateTime(state.ballAt)||ball,roomHours)):""}
function normalizeState(){state.ballCount=Math.round(safeNumber("ballCount",1,500,4));state.ballWeight=Math.round(safeNumber("ballWeight",1,2000,250));state.hydration=safeNumber("hydration",45,90,62);state.salt=safeNumber("salt",1.5,4,2.8);state.oil=safeNumber("oil",0,10,0);state.sugar=safeNumber("sugar",0,8,0);state.blendPct=safeNumber("blendPct",0,60,0);state.leavenPct=safeNumber("leavenPct",.01,40,.07);state.bulkRestMinutes=safeNumber("bulkRestMinutes",0,4320,120);state.roomBeforeFridgeHours=safeNumber("roomBeforeFridgeHours",0,72,0);state.fridgeDurationHours=safeNumber("fridgeDurationHours",0,336,0);state.warmupHours=safeNumber("warmupHours",0,24,1.5);state.coldTemp=safeNumber("coldTemp",0,15,4);state.roomTemp=safeNumber("roomTemp",5,40,21);state.benchTemp=safeNumber("benchTemp",5,40,21);state.doughTempMix=safeNumber("doughTempMix",0,35,0);state.doughTempBall=safeNumber("doughTempBall",0,35,0);for(const id of decimalInputIds)state[id]=Number(state[id].toFixed(2));if(!flours.some(f=>f.id===state.flour&&f.baseDough!==false&&!f.blendOnly))state.flour="caputo";if(!flours.some(f=>f.id===state.blendFlour&&f.baseDough!==false)||state.blendFlour===state.flour)state.blendFlour="";if(!state.blendFlour)state.blendPct=0;updateScheduleMoments()}
function tempRate(temp){return Math.pow(2,(temp-21)/10)}
function yeastGramsPerLiter(data=calculateData()){
  if(state.leaven!=="fresh"&&state.leaven!=="dry")return null;
  const freshEquivalent=data.leaven*(state.leaven==="dry"?3:1);
  return data.water>0?freshEquivalent/(data.water/1000):Infinity;
}
function fermentationActivityRate(){
  let ratio;
  if(state.leaven==="starter")ratio=state.leavenPct/8;
  else if(state.leaven==="molino")ratio=state.leavenPct/4;
  else ratio=yeastGramsPerLiter()/1.55;
  return Math.max(.3,Math.min(1.65,Math.sqrt(Math.max(.05,ratio))));
}
function calculateFermentationPlan(){
  const mixAt=parseLocalDateTime(state.mixAt),ballAt=parseLocalDateTime(state.ballAt),fridgeAt=parseLocalDateTime(state.fridgeAt);
  if(!mixAt||!ballAt)return{valid:false,error:"Stuknij „Wyrobione” po zakończeniu mieszania, aby uruchomić oś czasu."};
  const bulkHours=(ballAt-mixAt)/hourMs;
  if(bulkHours<0)return{valid:false,error:"Kulkowanie musi być po wyrobieniu ciasta."};
  if(fridgeAt&&fridgeAt<ballAt)return{valid:false,error:"Włożenie do lodówki musi być po kulkowaniu."};
  const flour=getFlour(state.flour),flourW=flour.strengthW?(flour.strengthW[0]+flour.strengthW[1])/2:null;
  let strengthReference=null;
  if(flourW!==null){
    if(flourW<240)strengthReference={min:4,max:8,label:`4–8 h · szacunek z W${fmt(flourW)}`};
    else if(flourW<280)strengthReference={min:8,max:12,label:`8–12 h · szacunek z W${fmt(flourW)}`};
    else if(flourW<320)strengthReference={min:12,max:16,label:`12–16 h · szacunek z W${fmt(flourW)}`};
    else if(flourW<350)strengthReference={min:16,max:20,label:`16–20 h · szacunek z W${fmt(flourW)}`};
    else strengthReference={min:18,max:24,label:`18–24 h · szacunek z W${fmt(flourW)}`};
  }
  const reference=flour.proofHours||strengthReference||{min:12,max:24,label:"12–24 h · punkt odniesienia AVPN"};
  const openEnded=reference.max===null;
  const baseMin=reference.min,baseMax=reference.max??reference.min+3;
  let uncertainty=state.leaven==="starter"?0.3:state.leaven==="molino"?0.16:0.08;
  const hydrationRange=flour.hydrationRange||[58,65];
  if(state.hydration<hydrationRange[0]||state.hydration>hydrationRange[1])uncertainty+=.1;
  if(state.blendFlour)uncertainty+=.08;
  const saltEffect=Math.max(.9,Math.min(1.1,Math.sqrt(2.8/state.salt)));
  const hydrationMid=(hydrationRange[0]+hydrationRange[1])/2;
  const hydrationEffect=Math.max(.92,Math.min(1.08,1+(state.hydration-hydrationMid)*.008));
  const activity=fermentationActivityRate()*saltEffect*hydrationEffect;
  const targetMin=baseMin*(1-uncertainty),targetMax=baseMax*(1+uncertainty);
  // The overproof point is an explicitly approximate buffer beyond the latest ready estimate.
  // W is only a rough structure proxy; high hydration and blends shorten the buffer.
  const strengthTolerance=flourW===null?0:Math.max(-.07,Math.min(.07,(flourW-280)/850));
  const hydrationPenalty=Math.min(.08,Math.max(0,state.hydration-hydrationRange[1])*.01);
  const blendPenalty=state.blendFlour?Math.min(.06,state.blendPct/100*.15):0;
  const structureTolerance=Math.max(.1,Math.min(.3,.22+strengthTolerance-hydrationPenalty-blendPenalty));
  const overproofTargetMin=targetMax*(1+structureTolerance);
  const overproofTargetMax=overproofTargetMin*(1+Math.max(.12,uncertainty*.6));
  const doughMixTemp=state.doughTempMix||state.benchTemp,doughBallTemp=state.doughTempBall||state.roomTemp;const bulkRate=tempRate((doughMixTemp+state.benchTemp)/2)*activity,ballRate=tempRate((doughBallTemp+state.roomTemp)/2)*activity,roomRate=tempRate(state.roomTemp)*activity,coldRate=tempRate(state.coldTemp)*activity,warmupHours=state.warmupHours;
  const hoursFrom=(a,b)=>(b-a)/hourMs;
  let readyAtMin,readyAtMax,overproofAtMin,overproofAtMax,takeOutAtMin=null,takeOutAtMax=null,fridgeHoursMin=0,fridgeHoursMax=0,warmupHoursMin=0,warmupHoursMax=0,ballRoomHoursMin,ballRoomHoursMax;
  if(fridgeAt){
    const bulkEquivalent=bulkHours*bulkRate,preFridgeEquivalent=bulkEquivalent+Math.max(0,hoursFrom(ballAt,fridgeAt))*ballRate;
    const timeToThreshold=target=>{
      if(target<=bulkEquivalent)return addHours(mixAt,target/bulkRate);
      if(target<=preFridgeEquivalent)return addHours(ballAt,(target-bulkEquivalent)/ballRate);
      const afterWarmup=target-preFridgeEquivalent-warmupHours*roomRate;
      if(afterWarmup<=0)return addHours(fridgeAt,(target-preFridgeEquivalent)/roomRate);
      const coldHours=afterWarmup/coldRate;
      return addHours(fridgeAt,coldHours+warmupHours);
    };
    readyAtMin=timeToThreshold(targetMin);readyAtMax=timeToThreshold(targetMax);
    overproofAtMin=timeToThreshold(overproofTargetMin);overproofAtMax=timeToThreshold(overproofTargetMax);
    takeOutAtMin=new Date(Math.max(fridgeAt.getTime(),readyAtMin.getTime()-warmupHours*hourMs));takeOutAtMax=new Date(Math.max(fridgeAt.getTime(),readyAtMax.getTime()-warmupHours*hourMs));
    warmupHoursMin=Math.max(0,hoursFrom(takeOutAtMin,readyAtMin));warmupHoursMax=Math.max(0,hoursFrom(takeOutAtMax,readyAtMax));
    fridgeHoursMin=Math.max(0,hoursFrom(fridgeAt,takeOutAtMin));fridgeHoursMax=Math.max(0,hoursFrom(fridgeAt,takeOutAtMax));
    ballRoomHoursMin=Math.max(0,hoursFrom(ballAt,fridgeAt));ballRoomHoursMax=ballRoomHoursMin;
  }else{
    const bulkEquivalent=bulkHours*bulkRate;const timeFromMix=target=>target<=bulkEquivalent?addHours(mixAt,target/bulkRate):addHours(ballAt,(target-bulkEquivalent)/ballRate);
    readyAtMin=timeFromMix(targetMin);readyAtMax=timeFromMix(targetMax);
    overproofAtMin=timeFromMix(overproofTargetMin);overproofAtMax=timeFromMix(overproofTargetMax);
    ballRoomHoursMin=Math.max(0,hoursFrom(ballAt,readyAtMin));ballRoomHoursMax=Math.max(0,hoursFrom(ballAt,readyAtMax));
  }
  const plannedTakeOutAt=fridgeAt&&state.fridgeDurationHours>0?addHours(fridgeAt,state.fridgeDurationHours):null;
  const plannedFinishAt=plannedTakeOutAt?addHours(plannedTakeOutAt,warmupHours):null;
  const displayEnd=[readyAtMax,plannedFinishAt,overproofAtMax].filter(Boolean).reduce((latest,date)=>date>latest?date:latest);
  const outsideFridgeHoursMin=ballRoomHoursMin+warmupHoursMin,outsideFridgeHoursMax=ballRoomHoursMax+warmupHoursMax;
  const bulkProgress=bulkHours*bulkRate,coldBudget=state.fridgeDurationHours*coldRate+warmupHours*roomRate;const recommendedFridgeAtMin=state.fridgeDurationHours>0?addHours(ballAt,Math.max(0,(targetMin-bulkProgress-coldBudget)/ballRate)):null,recommendedFridgeAtMax=state.fridgeDurationHours>0?addHours(ballAt,Math.max(0,(targetMax-bulkProgress-coldBudget)/ballRate)):null;
  return{valid:true,mixAt,ballAt,fridgeAt,bulkHours,bulkRate,ballRate,doughMixTemp:state.doughTempMix,doughBallTemp:state.doughTempBall,recommendedFridgeAtMin,recommendedFridgeAtMax,bulkBenchHours:hoursFrom(parseLocalDateTime(state.bulkStartedAt)||mixAt,ballAt),ballRoomHoursMin,ballRoomHoursMax,outsideFridgeHoursMin,outsideFridgeHoursMax,fridgeHoursMin,fridgeHoursMax,warmupHoursMin,warmupHoursMax,takeOutAtMin,takeOutAtMax,plannedTakeOutAt,plannedFinishAt,plannedFridgeHours:state.fridgeDurationHours,plannedWarmupHours:warmupHours,readyAtMin,readyAtMax,overproofAtMin,overproofAtMax,displayEnd,openEnded,totalMinHours:hoursFrom(mixAt,readyAtMin),totalMaxHours:hoursFrom(mixAt,readyAtMax),reference,activity,uncertainty,flour,chillTooLate:Boolean(fridgeAt&&readyAtMin<fridgeAt),ballingTooLate:readyAtMin<ballAt};
}
function calculate(){
  normalizeState();
  const count=state.ballCount, ball=state.ballWeight, target=count*ball;
  const h=state.hydration/100,s=state.salt/100,o=state.oil/100,su=state.sugar/100,lev=state.leavenPct/100;
  const starter=state.leaven==="starter";
  // Zakwas 100% wnosi mąkę i wodę, które już są częścią docelowej hydracji.
  // Jego masa zastępuje więc równą ilość mąki bazowej i wody, nie jest dodatkiem do sumy.
  const flour=target/(1+h+s+o+su+(starter?0:lev));
  const starterFlour=starter?flour*lev/2:0;
  const blendFlour=state.blendFlour?flour*state.blendPct/100:0;
  const primaryFlour=flour-blendFlour-starterFlour;
  const baseFlour=flour-starterFlour;
  const water=flour*h-starterFlour;
  const salt=flour*s,oil=flour*o,sugar=flour*su,leaven=flour*lev;
  const flourData=getFlour(state.flour),blendData=getFlour(state.blendFlour),leavenData=getLeaven();
  const items=[{name:flourData.name,amount:primaryFlour,color:"#d9aa67",note:state.blendFlour?"mąka bazowa do dodania":starter?"mąka bazowa":""}];
  if(blendFlour>0)items.push({name:blendData.name,amount:blendFlour,color:"#af986c",note:`${fmt(state.blendPct)}% całej mąki`});
  items.push({name:"Woda",amount:water,color:"#81a5a0"},{name:"Sól morska",amount:salt,color:"#ded3ac"});
  if(oil>.3)items.push({name:"Oliwa",amount:oil,color:"#b7b36f"});
  if(sugar>.3)items.push({name:"Cukier",amount:sugar,color:"#c6a9c7"});
  const leavenName={fresh:"Drożdże świeże",dry:"Drożdże suszone",starter:"Aktywny zakwas 100%",molino:"Molino Grassi · Lievito Madre"}[state.leaven];
  items.push({name:leavenName,amount:leaven,color:"#d28a68",note:starter?"100% hydracji":""});
  $("result-count").textContent=fmt(count);$("result-ball-weight").textContent=fmt(ball);$("result-total").innerHTML=`${fmt(target)} <small>g</small>`;$("result-flour-label").textContent=state.blendFlour?`${fmt(100-state.blendPct)}% ${flourData.name} + ${fmt(state.blendPct)}% ${blendData.name}`:`Mąka ${flourData.name}`;
  $("ingredient-list").innerHTML=items.map((item,i)=>`<li class="ingredient-row"><span class="ingredient-name"><i class="ingredient-dot" style="background:${item.color}"></i>${item.name}${item.note?`<span class="secondary">${item.note}</span>`:""}</span><strong>${grams(item.amount)} <small>g</small></strong></li>`).join("");
  $("flourSelect").value=state.flour;$("blendFlour").value=state.blendFlour;$("blend-dose-card").hidden=!state.blendFlour;$("blend-fields").classList.toggle("has-blend",Boolean(state.blendFlour));
  $("flour-select-caption").textContent=`${flourData.origin} · ${flourData.strength}${flourData.proofHours?` · ${flourData.proofHours.label}`:""}`;
  $("blend-caption").textContent=state.blendFlour?`${blendData.origin} · ${fmt(state.blendPct)}% całej mąki.`:"Bez mieszanki dodatkowej.";
  $("leaven-dose-label").textContent=leavenData.dose;$("leaven-dose-unit").textContent=leavenData.unit;$("leaven-note").querySelector("span:last-child").innerHTML=leavenData.note;
  updateChart();updateInsight(flour,starter);updateDoughAdvice();renderMethod();renderStageUndoButton();
  persistDoughStore();
}
function updateInsight(flour,starter){
  const text=activePreset?presets.find(p=>p.id===activePreset)?.hint:null;
  let custom;
  if(state.leaven==="molino")custom=`Lievito Madre Molino Grassi to suszony produkt z kulturą zakwasową i drożdżami. Ustawiono ${fmt(state.leavenPct,2)}% mąki. Dla 48 h chłodzenia 0,65% to punkt startowy z Twojej praktyki; producent podaje 4% na karcie produktu. <a href="https://www.molinograssi.it/wp-content/uploads/2022/07/99010_Lievito-Madre-500g-4.pdf" target="_blank" rel="noreferrer">Zobacz kartę produktu ↗</a>`;
  else if(starter)custom=`Na ${fmt(flour)} g mąki użyj ${fmt(state.leavenPct,1)}% aktywnego zakwasu o hydracji 100%. Wodę i mąkę z zakwasu odjęliśmy od reszty składników.`;
  else custom=`Dawka drożdży to ${fmt(state.leavenPct,2)}% mąki. Więcej zaczynu skraca fermentację; obserwuj objętość ciasta i dostosuj czas do temperatury.`;
  $("recipe-insight").querySelector("p").innerHTML=text&&activePreset===presets.find(p=>p.id===activePreset)?.id&&state.leaven!=="molino"&&!starter?`${text} <span class="insight-extra">${custom}</span>`:custom;
}
function updateDoughAdvice(){
  const main=getFlour(state.flour),blend=state.blendFlour?getFlour(state.blendFlour):null,plan=calculateFermentationPlan();
  const hydrationRange=main.hydrationRange||[58,65],low=Math.round(hydrationRange[0]),high=Math.round(hydrationRange[1]);
  const rows=[],add=(tone,text)=>rows.push({tone,text});
  if(state.hydration>high)add("warn",`Hydracja ${fmt(state.hydration)}% jest powyżej roboczego zakresu ${low}–${high}% dla ${main.name}. Zostaw 5–10% wody i dolej ją stopniowo.`);
  else if(state.hydration<low)add("info",`Hydracja ${fmt(state.hydration)}% jest poniżej roboczego zakresu ${low}–${high}%. Ciasto będzie sztywniejsze; otwieraj je po odpoczynku.`);
  else add("ok",`Hydracja ${fmt(state.hydration)}% mieści się w przybliżonym zakresie startowym ${low}–${high}% dla mąki bazowej.${blend?" Mieszanka zmienia chłonność, więc zakres jest mniej pewny.":" Chłonność konkretnej partii może się różnić."}`);

  if(!plan.valid)add("warn",plan.error);
  else{
    const window=plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:formatWindow(plan.readyAtMin,plan.readyAtMax);
    const source=main.proofSourceUrl||main.sourceUrl;
    add("info",`Orientacyjne okno użycia: ${window}. Punktem odniesienia jest ${plan.reference.label}${source?` <a href="${source}" target="_blank" rel="noreferrer">Dane mąki ↗</a>`:""}.`);
    if(plan.ballingTooLate)add("warn","Przewidywane okno zaczyna się przed kulkowaniem. Skróć fermentację masy albo skulkuj wcześniej.");
    else if(plan.chillTooLate)add("warn","Przewidywane okno zaczyna się przed włożeniem kulek do lodówki. Schłodź je wcześniej albo skróć czas na blacie.");
  }

  if(state.roomTemp<18||state.roomTemp>25)add("warn",`Temperatura blatu ${fmt(state.roomTemp)}°C jest poza zakresem 18–25°C zalecanym przez AVPN; okno użycia będzie mniej pewne. <a href="https://www.pizzanapoletana.org/en/414-dough_proofing_temperature" target="_blank" rel="noreferrer">Zalecenia AVPN ↗</a>`);
  if(plan.valid&&plan.fridgeAt&&state.coldTemp>6)add("warn",`Lodówka ma ${fmt(state.coldTemp)}°C. Chłodzenie będzie słabsze; sprawdzaj kulki wcześniej.`);

  if(state.leaven==="fresh"||state.leaven==="dry"){
    const gPerLiter=yeastGramsPerLiter(),unit=state.leaven==="dry"?"g świeżych równoważnych / l wody":"g świeżych / l wody";
    const citation=` <a href="https://www.pizzanapoletana.org/public/pdf/Disciplinare-2024-ENG.pdf" target="_blank" rel="noreferrer">Zakres AVPN ↗</a>`;
    if(gPerLiter<.1)add("warn",`Dawka odpowiada ${fmt(gPerLiter,2)} ${unit}, poniżej szerokiego zakresu AVPN 0,1–3 g/l. Okno może wypaść później.${citation}`);
    else if(gPerLiter>3)add("warn",`Dawka odpowiada ${fmt(gPerLiter,2)} ${unit}, powyżej szerokiego zakresu AVPN 0,1–3 g/l. Okno może wypaść wcześniej.${citation}`);
    else add("ok",`Dawka odpowiada ${fmt(gPerLiter,2)} ${unit}; mieści się w szerokim zakresie AVPN 0,1–3 g/l. Suche drożdże liczymy orientacyjnie 1:3 do świeżych.${citation}`);
  }else if(state.leaven==="starter"){
    if(state.leavenPct>=10)add("warn",`Zakwas to ${fmt(state.leavenPct)}% mąki. Dla pizzy neapolitańskiej AVPN podaje mniej niż 10%; aktywność konkretnego zakwasu może przesunąć okno.`);
    else add("info",`Zakwas stanowi ${fmt(state.leavenPct)}% mąki. Liczenie zakłada aktywny zakwas 100% hydracji; jego siła zależy od dokarmiania i temperatury.`);
  }else{
    const dosageNote=state.leavenPct===.65?`Dawka 0,65% to punkt startowy z Twojej praktyki dla 48 h chłodzenia. Karta Molino Grassi podaje 4%; możesz ustawić własny procent.`:`Ustawiono ${fmt(state.leavenPct,2)}% Lievito Madre. Karta Molino Grassi podaje 4% jako dawkę producenta; dobierz własny procent do czasu i temperatury.`;
    add("info",dosageNote);
  }

  if(blend){
    if(blend.blendOnly&&state.blendPct>10)add("warn",`${blend.name} stanowi ${fmt(state.blendPct)}% mieszanki. Przy otrębach zacznij od 5–10%; mogą wiązać wodę i osłabiać ciągłość glutenu.`);
    else add("info",`Mieszanka to ${fmt(100-state.blendPct)}% ${main.name} i ${fmt(state.blendPct)}% ${blend.name}. W nie uśrednia się liniowo; szacowanie czasu opieramy na mące bazowej.`);
  }
  const icon={ok:"✓",warn:"!",info:"i"};
  $("dough-advice").innerHTML=`<h4>Dopasowanie receptury</h4>${rows.map(row=>`<div class="advice-row ${row.tone}"><span class="advice-icon">${icon[row.tone]}</span><p>${row.text}</p></div>`).join("")}<p class="advice-caveat">Okno jest szacunkiem z siły i hydracji mąki, temperatury oraz dawki zaczynu. Zakwas i mieszanki zwiększają niepewność. Gotowość potwierdź wyglądem i sprężystością kulek.</p>`;
}
function renderFermentationDetail(id=selectedFermentationDetail){
  const plan=calculateFermentationPlan();
  if(!id||!plan.valid){$("fermentation-detail").hidden=true;return}
  const flour=getFlour(state.flour),leaven=getLeaven(),timeRange=(start,end)=>start&&end?(Math.abs(end-start)<9e5?formatMoment(start):`${formatMoment(start)} – ${formatMoment(end)}`):"—";
  const durationRange=(min,max)=>Math.abs(max-min)<.15?formatDuration(min):`${formatDuration(min)}–${formatDuration(max)}`;
  const dose=`${formatLocalizedNumber(state.leavenPct)}% · ${leaven.label}`;
  const details={
    bulk:{title:"Odpoczynek masy",kind:"TWÓJ PLAN",copy:"Cała masa odpoczywa po wyrobieniu i przed podziałem. Przykryj ją. Czas na blacie liczę od chwili zapisanej niżej; całkowita fermentacja biegnie od wyrobienia.",stats:[["Wyrobione",formatMoment(plan.mixAt)],["Masa na blacie",formatMoment(parseLocalDateTime(state.bulkStartedAt)||plan.mixAt)],["Kulkowanie",formatMoment(plan.ballAt)],["Odpoczynek na blacie",formatDuration((plan.ballAt-(parseLocalDateTime(state.bulkStartedAt)||plan.mixAt))/hourMs)],["Temperatura",`${fmt(state.roomTemp)}°C`],["Zaczyn",dose]]},
    bench:{title:"Kulki w zamkniętych kuwetach",kind:"TWÓJ PLAN",copy:"Po podziale fermentują już pojedyncze kulki. Jeśli zaplanowano lodówkę, ten etap kończy się przy jej włożeniu; bez chłodzenia model szacuje dalszy czas do użycia.",stats:[["Początek",formatMoment(plan.ballAt)],["Do lodówki",plan.fridgeAt?formatMoment(plan.fridgeAt):"Bez chłodzenia"],["Czas",plan.fridgeAt?formatDuration(plan.ballRoomHoursMin):durationRange(plan.ballRoomHoursMin,plan.ballRoomHoursMax)],["Temperatura",`${fmt(state.roomTemp)}°C`]]},
    cold:{title:"Fermentacja w lodówce",kind:plan.fridgeAt?(state.fridgeDurationHours>0?"PLAN + MODEL":"FAKTYCZNY CZAS + MODEL"):"ETAP POMINIĘTY",copy:plan.fridgeAt?(state.fridgeDurationHours>0?"Porównuję Twój plan z modelowanym oknem. Jeśli nie wiesz, kiedy piec, nie ustawiaj końca chłodzenia z góry — obserwuj kulki i zapisuj faktyczne wyjęcie.":"Zapisałeś faktyczną godzinę włożenia. Nie musisz określać z góry, ile potrwa chłodzenie; model szacuje okno użycia na podstawie temperatury i receptury."):"Nie zapisano jeszcze włożenia do lodówki. Stuknij „Do lodówki”, kiedy naprawdę wstawisz kuwetę.",stats:plan.fridgeAt?[["Włożenie",formatMoment(plan.fridgeAt)],[state.fridgeDurationHours>0?"Twój plan":"Czas do szczytu · model",state.fridgeDurationHours>0?formatDuration(plan.plannedFridgeHours):durationRange(plan.fridgeHoursMin,plan.fridgeHoursMax)],["Okno użycia",plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:timeRange(plan.readyAtMin,plan.readyAtMax)],["Temperatura",`${fmt(state.coldTemp)}°C`]]:[["Stan","Jeszcze nie wstawiono"],["Temperatura lodówki",`${fmt(state.coldTemp)}°C`]]},
    warmup:{title:"Ogrzewanie kulek po lodówce",kind:plan.fridgeAt?"PLAN + MODEL":"ETAP POMINIĘTY",copy:plan.fridgeAt?"Po wyjęciu kulki dalej fermentują. Twój czas ogrzewania uwzględniam w przewidywanym oknie użycia.":"Bez etapu chłodzenia nie ma też ogrzewania po lodówce.",stats:plan.fridgeAt?[["Twój plan",formatDuration(plan.plannedWarmupHours)],["Model do szczytu",durationRange(plan.warmupHoursMin,plan.warmupHoursMax)],["Temperatura",`${fmt(state.roomTemp)}°C`]]:[["Stan","Nie dotyczy"]]},
    peak:{title:"Szczyt i okno użycia",kind:"SZACUNEK MODELU",copy:"To przewidywany przedział, w którym kulki powinny być napowietrzone, miękkie i nadal trzymać napięcie. Zaczynaj sprawdzać ciasto przed początkiem okna.",stats:[["Okno",plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:timeRange(plan.readyAtMin,plan.readyAtMax)],["Mąka",`${flour.name} · ${flour.strength}`],["Hydracja",`${fmt(state.hydration)}%`],["Zaczyn",dose],["Temperatura",plan.fridgeAt?`${fmt(state.roomTemp)}°C / ${fmt(state.coldTemp)}°C`:`${fmt(state.roomTemp)}°C`]]},
    overproof:{title:"Ryzyko przefermentowania",kind:"SZACUNEK MODELU",copy:"Po tym przedziale rośnie ryzyko, że kulki stracą napięcie i nie utrzymają kształtu pizzy. To orientacyjna granica, nie automatyczny moment wyrzucenia ciasta — sprawdź, czy kulka jest płaska, lejąca się, bardzo lepka albo się rwie.",stats:[["Ryzyko od",formatMoment(plan.overproofAtMin)],["Wysokie po",formatMoment(plan.overproofAtMax)],["Mąka",`${flour.name} · ${flour.strength}`],["Hydracja",`${fmt(state.hydration)}%`],["Zaczyn",dose]]}
  };
  const detail=details[id]||details.peak;
  $("fermentation-detail-kind").textContent=detail.kind;$("fermentation-detail-title").textContent=detail.title;$("fermentation-detail-copy").textContent=detail.copy;
  $("fermentation-detail-stats").innerHTML=detail.stats.map(([label,value])=>`<div class="fermentation-detail-stat"><span>${label}</span><b>${value}</b></div>`).join("");
  const editableFields={
    bulk:[["mixAt","Koniec wyrabiania","date"],["bulkStartedAt","Początek odpoczynku masy","date"],["manualBallAt","Godzina kulkowania","date"],["bulkRestMinutes","Czas odpoczynku masy","min"],["doughTempMix","Temperatura ciasta po wyrabianiu","temp"],["benchTemp","Temperatura blatu","temp"]],
    bench:[["manualBallAt","Godzina kulkowania","date"],["actualFridgeAt","Godzina włożenia do lodówki","date"],["roomBeforeFridgeHours","Czas kulek na blacie","h"],["doughTempBall","Temperatura ciasta po kulkowaniu","temp"],["roomTemp","Temperatura kuchni","temp"]],
    cold:[["actualFridgeAt","Godzina włożenia do lodówki","date"],["fridgeDurationHours","Czas w lodówce","h"],["coldTemp","Temperatura lodówki","temp"]],
    warmup:[["warmupHours","Czas ogrzewania po wyjęciu","h"],["roomTemp","Temperatura kuchni","temp"]],
    peak:[["doughTempMix","Temperatura ciasta po wyrabianiu","temp"],["doughTempBall","Temperatura ciasta po kulkowaniu","temp"],["benchTemp","Temperatura blatu","temp"],["roomTemp","Temperatura kuchni","temp"],["coldTemp","Temperatura lodówki","temp"]],
    overproof:[["doughTempMix","Temperatura ciasta po wyrabianiu","temp"],["doughTempBall","Temperatura ciasta po kulkowaniu","temp"],["benchTemp","Temperatura blatu","temp"],["roomTemp","Temperatura kuchni","temp"],["coldTemp","Temperatura lodówki","temp"]]
  }[id]||[];
  const editor=editableFields.map(([key,label,kind])=>{
    const value=state[key]??"";
    const type=kind==="date"?"datetime-local":"text";
    const shown=kind==="date"?String(value):formatLocalizedNumber(value);
    const unit=kind==="temp"?"°C":kind==="min"?"min":kind==="h"?"h":"";
    return `<label class="fermentation-edit-field"><span>${label}</span><span class="fermentation-edit-input"><input data-detail-edit="${key}" type="${type}" ${kind!=="date"?'inputmode="decimal" enterkeyhint="done"':''} value="${shown}" /><small>${unit}</small></span></label>`;
  }).join("");
  $("fermentation-detail-editor").innerHTML=editor?`<div class="fermentation-edit-heading">EDYTUJ TEN ETAP</div><div class="fermentation-edit-grid">${editor}</div><p class="fermentation-edit-note">Zmień wartość, zatwierdź — harmonogram i dalsze etapy przeliczą się automatycznie.</p>`:"";
  $("fermentation-detail").hidden=false;
  document.querySelectorAll("[data-detail]").forEach(element=>{const selected=element.dataset.detail===id;element.classList.toggle("is-selected",selected);element.setAttribute("aria-pressed",String(selected))});
}
function renderMolinoMixing(){
  const option=$("molino-process-option"),steps=$("molino-mixing-steps"),enabled=state.leaven==="molino";
  option.hidden=!enabled;
  $("molino-late-mixing").checked=state.molinoLateMixing!==false;
  steps.hidden=!enabled||!state.molinoLateMixing;
  if(!enabled||!state.molinoLateMixing){steps.innerHTML="";return}
  const data=calculateData(),initialWater=data.water*.9,finalWater=data.water-initialWater;
  const flourBreakdown=state.blendFlour
    ? `${getFlour(state.flour).name}: ${grams(data.primaryFlour)} g + ${getFlour(state.blendFlour).name}: ${grams(data.blendFlour)} g`
    : `${getFlour(state.flour).name}: ${grams(data.primaryFlour)} g`;
  const rows=[
    ["01","WSTĘPNE MIESZANIE",`Połącz łącznie ${grams(data.baseFlour)} g mąki (${flourBreakdown}) z ${grams(initialWater)} g wody. Mieszaj tylko do połączenia i zniknięcia suchej mąki.`],
    ["02","AUTOLIZA · 30 MIN",`Przykryj masę i zostaw na 30 minut. Bez Lievito Madre i bez soli — gluten odpoczywa i rozwija się.`],
    ["03","DODANIE ZACZYNU, SOLI I WODY",`Dodaj ${grams(data.leaven)} g Molino Grassi Lievito Madre, ${grams(data.salt)} g soli oraz stopniowo ${grams(finalWater)} g odłożonej wody. Dolewaj kolejne porcje po wchłonięciu poprzednich.`],
    ["04","KOŃCOWE WYRABIANIE",`Mieszaj do pełnego wchłonięcia wody i uzyskania gładkiego, elastycznego ciasta. Dalej prowadź fermentację według osi czasu.`]
  ];
  steps.innerHTML=rows.map(([n,title,copy])=>`<article class="molino-mixing-step"><span>${n}</span><div><b>${title}</b><p>${copy}</p></div></article>`).join("");
}
function updateChart(){
  renderMolinoMixing();
  const plan=calculateFermentationPlan();
  if(!plan.valid){
    $("peak-window").textContent="—";$("schedule-summary").textContent=plan.error;
    $("schedule-hint").textContent="Stuknij „Wyrobione” po zakończeniu mieszania. Kolejne etapy zapiszesz wtedy, gdy rzeczywiście je wykonasz.";
    selectedFermentationDetail="";$("fermentation-detail").hidden=true;$("fermentation-chart").innerHTML=`<div class="schedule-empty">Oś czasu uruchomi się po stuknięciu „Wyrobione”.</div>`;$("timeline-labels").innerHTML="";return;
  }
  const windowText=plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:formatWindow(plan.readyAtMin,plan.readyAtMax);
  const overproofText=`ryzyko przefermentowania od ${formatMoment(plan.overproofAtMin)}, wysokie po ${formatMoment(plan.overproofAtMax)}`;
  $("peak-window").textContent=windowText;
  const durationRange=(min,max)=>Math.abs(max-min)<.15?formatDuration(min):`${formatDuration(min)}–${formatDuration(max)}`;
  const clock=date=>new Intl.DateTimeFormat("pl-PL",{hour:"2-digit",minute:"2-digit"}).format(date);
  const fridgeHint=plan.fridgeAt?` · lodówka od ${formatMoment(plan.fridgeAt)} · ${plan.plannedTakeOutAt?`planowane wyjęcie ${formatMoment(plan.plannedTakeOutAt)}`:"czas wyjęcia nieustalony"}`:" · chłodzenie nie jest jeszcze zaplanowane";
  const fridgeRecommendation=!state.actualFridgeAt&&plan.recommendedFridgeAtMin?` · sugerowane włożenie do lodówki: ${formatWindow(plan.recommendedFridgeAtMin,plan.recommendedFridgeAtMax)}`:"";
  $("schedule-hint").textContent=`Wstępny szacunek: kulkowanie około ${formatMoment(plan.ballAt)}${fridgeHint}${fridgeRecommendation}. Zapisuj rzeczywiste etapy, aby aktualizować oś.`;
  if(plan.ballingTooLate){
    $("schedule-summary").textContent=`Szacowane okno użycia zaczyna się przed planowanym kulkowaniem. Skróć odpoczynek masy, a po podziale sprawdź sprężystość kulek. ${overproofText}.`;
  }else if(plan.chillTooLate){
    $("schedule-summary").textContent=`Według modelu szczyt mógł zacząć się przed włożeniem kulek do lodówki. Chłodzenie spowolni dalszą fermentację, ale jej nie cofnie — oceń kulki przed pieczeniem. ${overproofText}.`;
  }else if(plan.fridgeAt&&plan.plannedFridgeHours>0){
    const takeOut=plan.openEnded?`od ${formatMoment(plan.takeOutAtMin)}`:formatWindow(plan.takeOutAtMin,plan.takeOutAtMax);
    $("schedule-summary").textContent=`Twój plan: od wyrobienia do kulkowania mija ${formatDuration(plan.bulkHours)} (masa na blacie ${formatDuration(plan.bulkBenchHours)}); zamknięte kuwety stoją ${formatDuration(plan.ballRoomHoursMin)} na blacie, potem ${formatDuration(plan.plannedFridgeHours)} w lodówce i ${formatDuration(plan.plannedWarmupHours)} po wyjęciu. Model przewiduje szczyt ${windowText}; sugeruje wyjąć kulki ${takeOut}. ${overproofText}.`;
  }else if(plan.fridgeAt){
    const takeOut=plan.openEnded?`od ${formatMoment(plan.takeOutAtMin)}`:formatWindow(plan.takeOutAtMin,plan.takeOutAtMax);
    $("schedule-summary").textContent=`Zapisano włożenie kulek do lodówki: ${formatMoment(plan.fridgeAt)}. Nie musisz ustalać z góry, kiedy je wyjąć. Model przewiduje okno użycia ${windowText} i sugeruje zacząć sprawdzać kulki przed ${takeOut}. ${overproofText}.`;
  }else $("schedule-summary").textContent=`Wstępny wariant bez zaplanowanego chłodzenia: po odpoczynku i kulkowaniu zamknięte kuwety stoją na blacie. Model szacuje okno użycia ${windowText}; ${overproofText}. Oznacz etapy, żeby przeliczyć prognozę na podstawie rzeczywistych godzin.`;

  const timelineButton=(id,title,content,extra="")=>`<button class="timeline-item timeline-detail-button ${extra} ${selectedFermentationDetail===id?"is-selected":""}" type="button" data-detail="${id}" aria-pressed="${selectedFermentationDetail===id}"><b>${title}</b><span>${content}</span></button>`;
  const items=[
    timelineButton("bulk","MASA PRZED KULKOWANIEM",`${formatDuration(plan.bulkHours)} · ${clock(plan.mixAt)} → ${clock(plan.ballAt)}`),
    timelineButton("bench","KULKI · ZAMKNIĘTE KUWETY",`${plan.fridgeAt?formatDuration(plan.ballRoomHoursMin):durationRange(plan.ballRoomHoursMin,plan.ballRoomHoursMax)}${plan.fridgeAt?` · do ${clock(plan.fridgeAt)}`:" · do użycia"}`),
    timelineButton("cold","KULKI · LODÓWKA",`${plan.fridgeAt?`${plan.plannedFridgeHours>0?`plan ${formatDuration(plan.plannedFridgeHours)}`:`zapisano ${formatMoment(plan.fridgeAt)}`} · model do szczytu ${durationRange(plan.fridgeHoursMin,plan.fridgeHoursMax)} · ${fmt(state.coldTemp)}°C`:"jeszcze nie wstawiono"}`),
    timelineButton("warmup","PO WYJĘCIU · BLAT",`${plan.fridgeAt?`plan ${formatDuration(plan.plannedWarmupHours)} · szczyt ${durationRange(plan.warmupHoursMin,plan.warmupHoursMax)}`:"nie dotyczy"}`),
    timelineButton("peak","UŻYCIE · OKNO",windowText),
    timelineButton("overproof","PRZEFERMENTOWANIE",`ryzyko od ${formatMoment(plan.overproofAtMin)} · wysokie po ${formatMoment(plan.overproofAtMax)}`,"overproof-timeline")
  ];
  $("timeline-labels").innerHTML=items.join("");

  const left=8,right=512,top=9,rowHeight=18,barHeight=10,start=plan.mixAt,end=plan.displayEnd,span=Math.max(1,(end-start)/hourMs);
  const xFor=date=>left+Math.max(0,Math.min(1,(date-start)/(span*hourMs)))*(right-left);
  const bar=(a,b,row,color,detail)=>{if(!a||!b||b<=a)return"";const x1=xFor(a),x2=xFor(b);return`<rect class="timeline-bar ${color} chart-segment ${selectedFermentationDetail===detail?"is-selected":""}" data-detail="${detail}" role="button" tabindex="0" aria-pressed="${selectedFermentationDetail===detail}" aria-label="Pokaż szczegóły: ${detail}" x="${x1.toFixed(1)}" y="${(top+row*rowHeight).toFixed(1)}" width="${Math.max(1,x2-x1).toFixed(1)}" height="${barHeight}" rx="5"/>`};
  const middle=(a,b)=>a&&b?new Date((a.getTime()+b.getTime())/2):null;
  const takeOutMiddle=plan.plannedTakeOutAt||middle(plan.takeOutAtMin,plan.takeOutAtMax),readyMiddle=plan.plannedFinishAt||middle(plan.readyAtMin,plan.readyAtMax);
  const markerDates=[plan.ballAt,plan.fridgeAt,takeOutMiddle,plan.readyAtMin,plan.readyAtMax].filter(Boolean);
  const markerLines=markerDates.map(date=>`<line class="timeline-marker" x1="${xFor(date).toFixed(1)}" x2="${xFor(date).toFixed(1)}" y1="${top-2}" y2="${top+rowHeight*4-4}"/>`).join("");
  const overproofMarkers=[plan.overproofAtMin,plan.overproofAtMax].map((date,index)=>`<line class="timeline-overproof-marker ${index?"late":"early"}" x1="${xFor(date).toFixed(1)}" x2="${xFor(date).toFixed(1)}" y1="${top-2}" y2="${top+rowHeight*4-4}"/>`).join("");
  const rowDetails=["bulk","bench","cold","warmup"];
  const tracks=Array.from({length:4},(_,row)=>`<rect class="timeline-track" x="${left}" y="${top+row*rowHeight}" width="${right-left}" height="${barHeight}" rx="5"/><rect class="timeline-hit-area" data-detail="${rowDetails[row]}" role="button" tabindex="0" aria-pressed="${selectedFermentationDetail===rowDetails[row]}" aria-label="Pokaż szczegóły etapu ${rowDetails[row]}" x="${left}" y="${top+row*rowHeight-4}" width="${right-left}" height="${barHeight+8}" rx="7"/>`).join("");
  const bulk=bar(plan.mixAt,plan.ballAt,0,"room","bulk");
  const ballBench=bar(plan.ballAt,plan.fridgeAt||plan.readyAtMin,1,"room","bench");
  const cold=plan.fridgeAt?bar(plan.fridgeAt,takeOutMiddle,2,"cold","cold"):"";
  const warm=plan.fridgeAt?bar(takeOutMiddle,readyMiddle,3,"room","warmup"):"";
  const overproofBand=`<rect class="timeline-overproof-band ${selectedFermentationDetail==="overproof"?"is-selected":""}" data-detail="overproof" role="button" tabindex="0" aria-pressed="${selectedFermentationDetail==="overproof"}" aria-label="Pokaż szczegóły ryzyka przefermentowania" x="${xFor(plan.overproofAtMin).toFixed(1)}" y="${top-2}" width="${Math.max(1,xFor(plan.displayEnd)-xFor(plan.overproofAtMin)).toFixed(1)}" height="${rowHeight*4-4}" rx="3"/>`;
  const peakBand=`<rect class="timeline-peak-band ${selectedFermentationDetail==="peak"?"is-selected":""}" data-detail="peak" role="button" tabindex="0" aria-pressed="${selectedFermentationDetail==="peak"}" aria-label="Pokaż szczegóły szczytu i okna użycia" x="${xFor(plan.readyAtMin).toFixed(1)}" y="${top-2}" width="${Math.max(3,xFor(plan.readyAtMax)-xFor(plan.readyAtMin)).toFixed(1)}" height="${rowHeight*4-4}" rx="3"/>`;
  $("fermentation-chart").innerHTML=`<svg viewBox="0 0 520 88" preserveAspectRatio="none" role="group" aria-label="Klikalna oś czasu fermentacji od wyrobienia do ryzyka przefermentowania">${tracks}${overproofBand}${peakBand}${bulk}${ballBench}${cold}${warm}${markerLines}${overproofMarkers}</svg>`;
  renderFermentationDetail();
}
function renderPresets(){
  $("recipe-cards").innerHTML=presets.map(p=>`<button type="button" class="recipe-card ${activePreset===p.id?"selected":""}" data-preset="${p.id}" style="--card-accent:${p.id==="teglia"?"#bdca8d":p.id==="pala"?"#a69b70":"#e47e56"}"><span class="recipe-card-icon">${p.icon}</span><span><b>${p.name}</b><small>${p.subtitle}</small></span><svg class="card-arrow"><use href="#i-arrow" /></svg></button>`).join("");
  document.querySelectorAll(".recipe-card").forEach(button=>button.addEventListener("click",()=>applyPreset(button.dataset.preset)));
}
function applyPreset(id){const preset=presets.find(p=>p.id===id);if(!preset)return;activePreset=id;state={...state,...preset.values};state.mixAt="";state.bulkStartedAt="";state.manualBallAt="";state.actualFridgeAt="";state.stageUndo=null;state.bulkRestMinutes=preset.id==="romana"?60:120;state.fridgeDurationHours=Number(preset.values.coldHours)||0;state.roomBeforeFridgeHours=state.fridgeDurationHours?Math.max(0,(Number(preset.values.roomHours)||0)-state.bulkRestMinutes/60):0;delete state.coldHours;delete state.roomHours;updateScheduleMoments();setInputs();renderPresets();renderFlourCards();calculate();}
function renderFlourOptions(){
  const primary=flours.filter(f=>f.baseDough!==false&&!f.blendOnly);
  const secondary=flours.filter(f=>f.baseDough!==false&&f.id!==state.flour);
  $("flourSelect").innerHTML=primary.map(f=>`<option value="${f.id}">${f.flag}  ${f.name}</option>`).join("");
  $("blendFlour").innerHTML=`<option value="">Bez mąki dodatkowej</option>${secondary.map(f=>`<option value="${f.id}">${f.flag}  ${f.name}</option>`).join("")}`;
  $("flourSelect").value=state.flour;$("blendFlour").value=state.blendFlour;
}
function renderFlourCards(){
  const query=$("flour-search").value.trim().toLocaleLowerCase("pl");const visible=flours.filter(f=>{const matchFilter=activeFilter==="Wszystkie"||f.categories.includes(activeFilter);const hay=`${f.name} ${f.origin} ${f.description} ${f.tag}`.toLocaleLowerCase("pl");return matchFilter&&hay.includes(query)});
  $("flour-grid").innerHTML=visible.length?visible.map(f=>{
    const disabled=f.baseDough===false,blendOnly=Boolean(f.blendOnly),selected=blendOnly?state.blendFlour===f.id:state.flour===f.id;
    const content=`<span class="flour-card-top"><span class="flour-origin"><span class="origin-flag">${f.flag}</span>${f.origin}</span><span class="flour-tag">${f.tag}</span></span><h3>${f.name}</h3><p>${f.description}</p><span class="flour-metrics"><span><b>${f.strength}</b>siła mąki</span><span><b>${f.hydration}</b>zakres startowy</span>${f.proofHours?`<span><b>${f.proofHours.label}</b>czas młyna</span>`:""}</span>`;
    if(disabled)return `<article class="flour-card flour-reference">${content}<span class="flour-use-note">Nie używaj jako jedynej mąki do ciasta pszennego.</span></article>`;
    return `<button class="flour-card ${selected?"selected":""} ${blendOnly?"blend-option":""}" type="button" data-flour="${f.id}" aria-pressed="${selected}">${content}<span class="flour-use-note">${blendOnly?"Dodaj jako 10% mieszanki":"Ustaw jako mąkę bazową"}</span></button>`;
  }).join(""):`<div class="empty-state">Nie znaleźliśmy tej mąki. Spróbuj innego hasła.</div>`;
  document.querySelectorAll(".flour-card[data-flour]").forEach(button=>button.addEventListener("click",()=>{
    const flour=getFlour(button.dataset.flour);
    if(flour.blendOnly){if(state.blendFlour===flour.id){state.blendFlour="";state.blendPct=0}else{state.blendFlour=flour.id;state.blendPct=10}}
    else{state.flour=flour.id;if(state.blendFlour===state.flour){state.blendFlour="";state.blendPct=0}}
    activePreset=null;renderFlourOptions();renderPresets();renderFlourCards();calculate();
  }));
}
function renderMethod(){
  const items=methodTemplates.map((step,i)=>({title:step.title,text:step.text})),plan=calculateFermentationPlan();
  const leaven=state.leaven,dough=calculateData(),heldWater=state.hydration>=70?dough.water*.1:0;
  if(leaven==="molino"&&state.molinoLateMixing){
    const firstWater=dough.water*.9,finalWater=dough.water-firstWater;
    items.splice(0,4,
      {title:"Mąka + 90% wody",text:`Połącz całą mąkę (${grams(dough.baseFlour)} g) z ${grams(firstWater)} g wody. Mieszaj tylko do połączenia składników.`},
      {title:"Autoliza · 30 minut",text:"Przykryj masę i odstaw na 30 minut. Na tym etapie nie dodawaj jeszcze Lievito Madre ani soli."},
      {title:"Lievito Madre + sól + reszta wody",text:`Dodaj ${grams(dough.leaven)} g Molino Grassi Lievito Madre i ${grams(dough.salt)} g soli. Stopniowo dolej pozostałe ${grams(finalWater)} g wody, porcjami po wchłonięciu poprzedniej.`},
      {title:"Wyrabianie do końca",text:"Kontynuuj mieszanie, aż cała woda zostanie wchłonięta, a ciasto będzie gładkie, sprężyste i jednolite."}
    );
  }
  if(state.hydration>=70)items[0].text=`Odważ ${grams(dough.water)} g wody i odłóż ok. ${grams(heldWater)} g. Przy hydracji ${fmt(state.hydration)}% dodaj tę część dopiero po wstępnym wyrobieniu — tylko jeśli ciasto dobrze ją wchłania.`;
  if(leaven==="starter")items[0].text=`Użyj aktywnego zakwasu 100% hydracji, najlepiej w szczycie wzrostu. <strong>Odejmij wodę i mąkę z zakwasu</strong> od reszty — receptura robi to za Ciebie.`;
  if(leaven==="molino")items[0].text=`Lievito Madre Molino Grassi odmierz w dawce z receptury i wymieszaj z mąką lub wodą. <strong>To suszony produkt z zakwasem i drożdżami</strong>; postępuj zgodnie z opakowaniem.`;
  if(state.hydration>=70&&leaven==="fresh")items[0].text=`Odważ ${grams(dough.water)} g wody i odłóż ok. ${grams(heldWater)} g. Rozprowadź świeże drożdże w pozostałej wodzie. Przy hydracji ${fmt(state.hydration)}% dolej odłożoną porcję dopiero, gdy ciasto wchłonie wcześniejszą.`;
  if(state.hydration>=70&&leaven!=="fresh")items[0].text+=` Odłóż ok. ${grams(heldWater)} g wody dodawanej i dolej ją dopiero, gdy ciasto wchłonie wcześniejszą porcję.`;
  if(state.blendFlour){const blend=getFlour(state.blendFlour);items[1].text+=` W mieszance ${blend.name} chłonie wodę inaczej; dodawaj ją etapami i nie zakładaj, że siła W uśrednia się proporcjonalnie.`}
  if(state.oil>0)items[2].text+=` Oliwę dodaj na końcu, gdy ciasto będzie już połączone.`;
  items[3].text=plan.valid?`Przykryj masę i daj jej odpocząć na blacie przez ${formatDuration(plan.bulkBenchHours)} przed kulkowaniem. Całkowity czas fermentacji liczę od wyrobienia (${formatDuration(plan.bulkHours)} do podziału); po kulkowaniu fermentują już kulki.`:`Przykryj masę po wyrobieniu i pozwól jej odpocząć przed dzieleniem. Czas ustawisz w osi fermentacji.`;
  items[4].text=`Podziel ciasto na ${fmt(state.ballCount)} równe porcje po ${fmt(state.ballWeight)} g. Podwijaj brzegi pod spód, aż powierzchnia kulki stanie się napięta. Ułóż kulki w zamkniętych kuwetach lub pojemnikach, zostawiając miejsce na wzrost.`;
  items[5].text=!plan.valid
    ?`Ustaw czasy etapów w osi czasu. Po kulkowaniu kulki trzymaj w zamkniętych kuwetach. Przed pieczeniem sprawdź, czy są napowietrzone i podatne na rozciąganie. Otwieraj od środka, zostawiając <strong>powietrze w brzegu</strong>.`
    :plan.ballingTooLate
      ?`Przewidywane okno użycia zaczyna się przed planowanym kulkowaniem. Skróć odpoczynek całej masy przed podziałem. Po uformowaniu trzymaj kulki w zamkniętych kuwetach i sprawdź ich sprężystość przed pieczeniem.`
    :plan.chillTooLate
      ?`Przewidywane okno użycia zaczyna się przed planowanym chłodzeniem. Kulki trzymaj w zamkniętych kuwetach i wstaw do lodówki wcześniej; obserwuj ich wzrost.`
    :`Po odpoczynku masy skulkuj o ${formatMoment(plan.ballAt)}. Ułóż kulki w zamkniętych kuwetach. ${plan.fridgeAt?`Zostaw je na blacie przez ${formatDuration(plan.ballRoomHoursMin)}, potem wstaw do lodówki o ${formatMoment(plan.fridgeAt)} (${fmt(state.coldTemp)}°C). Wyjmij je ${plan.openEnded?`od ${formatMoment(plan.takeOutAtMin)}`:formatWindow(plan.takeOutAtMin,plan.takeOutAtMax)}, ogrzej około ${formatDuration(plan.warmupHoursMin)} i użyj ${plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:formatWindow(plan.readyAtMin,plan.readyAtMax)}.`:`Trzymaj kulki na blacie w ${fmt(state.roomTemp)}°C do przewidywanego okna użycia ${plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:formatWindow(plan.readyAtMin,plan.readyAtMax)}.`} Przed pieczeniem oceń napowietrzenie i sprężystość. Otwieraj od środka, zostawiając <strong>powietrze w brzegu</strong>.`;
  items[5].text+=` W domowym piekarniku dobrze nagrzej stal, kamień lub blachę i użyj najwyższej temperatury.`;
  $("method-steps").innerHTML=items.map((s,i)=>`<article class="step-card"><span class="step-number">${String(i+1).padStart(2,"0")}</span><div class="step-copy"><h3>${s.title}</h3><p>${s.text}</p></div></article>`).join("");
}
function renderTroubles(){
  $("trouble-list").innerHTML=troubles.map((t,i)=>`<div class="trouble-item ${i===0?"open":""}"><button type="button" aria-expanded="${i===0}"><span>${t.q}</span><span>＋</span></button><div class="trouble-answer">${t.a}</div></div>`).join("");
  document.querySelectorAll(".trouble-item button").forEach(button=>button.addEventListener("click",()=>{const item=button.closest(".trouble-item");item.classList.toggle("open");button.setAttribute("aria-expanded",String(item.classList.contains("open")))}));
}
function toast(message){const el=$("toast");el.textContent=message;el.classList.add("show");clearTimeout(toastTimer);toastTimer=setTimeout(()=>el.classList.remove("show"),2200)}
function renderStageUndoButton(){const button=$("undo-stage-action");if(!button)return;const record=state.stageUndo;button.hidden=!record;if(record)button.setAttribute("aria-label",`Cofnij ostatni etap: ${record.actionLabel}`)}
function makeDoughRecord(values,index){const now=new Date(),dateLabel=new Intl.DateTimeFormat("pl-PL",{day:"numeric",month:"short",hour:"2-digit",minute:"2-digit"}).format(now);return{id:`dough-${now.getTime()}-${Math.random().toString(36).slice(2,7)}`,name:`Ciasto ${index} · ${dateLabel}`,createdAt:now.toISOString(),updatedAt:now.toISOString(),state:{...values}}}
function renderDoughPicker(){const select=$("dough-select");if(!select)return;select.innerHTML=doughBatches.map(batch=>`<option value="${batch.id}">${batch.name}</option>`).join("");select.value=activeDoughId}
let persistenceQueue=Promise.resolve();
function persistDoughStore(){
  const active=doughBatches.find(batch=>batch.id===activeDoughId);
  if(active){active.state={...state};active.updatedAt=new Date().toISOString()}
  const snapshot={savedAt:Date.now(),activeId:activeDoughId,items:doughBatches};
  try{localStorage.setItem(doughStorageKey,JSON.stringify(snapshot));localStorage.setItem("pizzalab-recipe",JSON.stringify(state))}catch{}
  persistenceQueue=persistenceQueue.then(()=>new Promise(resolve=>{
    try{const request=indexedDB.open("PizzaProCalculatorDB",1);request.onupgradeneeded=()=>{if(!request.result.objectStoreNames.contains("snapshots"))request.result.createObjectStore("snapshots")};request.onsuccess=()=>{const db=request.result;const tx=db.transaction("snapshots","readwrite");tx.objectStore("snapshots").put(snapshot,"latest");tx.oncomplete=()=>{db.close();resolve()};tx.onerror=()=>{db.close();resolve()}};request.onerror=resolve}catch{resolve()}
  }));
}
function restoreIndexedSnapshot(){
  return new Promise(resolve=>{
    try{const request=indexedDB.open("PizzaProCalculatorDB",1);request.onupgradeneeded=()=>{if(!request.result.objectStoreNames.contains("snapshots"))request.result.createObjectStore("snapshots")};request.onsuccess=()=>{const db=request.result,tx=db.transaction("snapshots","readonly"),get=tx.objectStore("snapshots").get("latest");get.onsuccess=()=>{const saved=get.result;let local=null;try{local=JSON.parse(localStorage.getItem(doughStorageKey)||"null")}catch{}if(saved&&Array.isArray(saved.items)&&(!local||Number(saved.savedAt)>Number(local.savedAt||0))){doughBatches=saved.items.filter(item=>item&&item.id&&item.state&&typeof item.state==="object");activeDoughId=doughBatches.some(item=>item.id===saved.activeId)?saved.activeId:doughBatches[0]?.id||"";const active=doughBatches.find(item=>item.id===activeDoughId);if(active){loadedRecipe=active.state;state={...defaults,...active.state};try{localStorage.setItem(doughStorageKey,JSON.stringify(saved))}catch{}}}db.close();resolve()};get.onerror=()=>{db.close();resolve()}};request.onerror=resolve}catch{resolve()}
  });
}
async function boot(){await restoreIndexedSnapshot();init()}
window.addEventListener("pagehide",()=>{try{const active=doughBatches.find(batch=>batch.id===activeDoughId);if(active)active.state={...state};const snapshot={savedAt:Date.now(),activeId:activeDoughId,items:doughBatches};localStorage.setItem(doughStorageKey,JSON.stringify(snapshot));localStorage.setItem("pizzalab-recipe",JSON.stringify(state))}catch{}});
function switchDough(id){const batch=doughBatches.find(item=>item.id===id);if(!batch||id===activeDoughId)return;activeDoughId=id;loadedRecipe=batch.state;state={...defaults,...batch.state};activePreset=findMatchingPreset();selectedFermentationDetail="";initializeSchedule();normalizeState();setInputs();renderDoughPicker();renderPresets();renderFlourOptions();renderFlourCards();calculate();$("actual-stage-feedback").textContent=batch.state.bulkStartedAt?`Zapamiętano początek odpoczynku masy na blacie: ${formatMoment(parseLocalDateTime(batch.state.bulkStartedAt))}. Etap kulkowania wyliczam od tej chwili.`:"To osobne ciasto — jego receptura i fermentacja zapisują się niezależnie.";toast(`Otwarto ${batch.name}.`)}
function createNewDough(){const batch=makeDoughRecord(defaults,doughBatches.length+1);doughBatches.push(batch);activeDoughId=batch.id;loadedRecipe=null;state={...defaults};activePreset=findMatchingPreset();selectedFermentationDetail="";initializeSchedule();normalizeState();setInputs();renderDoughPicker();renderPresets();renderFlourOptions();renderFlourCards();calculate();$("actual-stage-feedback").textContent="Nowe ciasto jest oddzielne od poprzednich. Stuknij „Wyrobione” po zakończeniu miesienia.";toast(`Utworzono ${batch.name}.`)}
async function refreshApp(){const button=$("refresh-app"),label=button.querySelector("span");button.disabled=true;button.classList.add("refreshing");button.setAttribute("aria-label","Sprawdzam aktualizację aplikacji");if(label)label.textContent="Sprawdzam…";const update=async()=>{if(!("serviceWorker" in navigator))return;const registration=await navigator.serviceWorker.getRegistration();if(!registration)return;await registration.update();const worker=registration.installing;if(worker&&worker.state!=="activated")await new Promise(resolve=>{const timeout=setTimeout(resolve,2200);worker.addEventListener("statechange",()=>{if(worker.state==="activated"||worker.state==="redundant"){clearTimeout(timeout);resolve()}})})};await Promise.race([update().catch(()=>{}),new Promise(resolve=>setTimeout(resolve,3000))]);window.location.reload()}
function getRecipeText(){
  const flour=getFlour(state.flour),blend=getFlour(state.blendFlour),data=calculateData(),plan=calculateFermentationPlan();
  const lines=[`PIZZA LAB · ${activePreset?presets.find(p=>p.id===activePreset)?.name:"Własna receptura"}`,`${state.ballCount} × ${state.ballWeight} g · Hydratacja ${state.hydration}% · Sól ${state.salt}%`,`Mąka ${flour.name}: ${grams(data.primaryFlour)} g`];
  if(blend)lines.push(`Mąka dodatkowa ${blend.name} (${state.blendPct}%): ${grams(data.blendFlour)} g`);
  lines.push(`Woda: ${grams(data.water)} g`,`Sól morska: ${grams(data.salt)} g`);
  if(data.oil)lines.push(`Oliwa: ${grams(data.oil)} g`);
  if(data.sugar)lines.push(`Cukier: ${grams(data.sugar)} g`);
  lines.push(`${data.leavenName}: ${grams(data.leaven)} g`,`Wyrobione: ${formatInputMoment(state.mixAt)}`,`Skulkowane: ${formatInputMoment(state.ballAt)}`);
  if(plan.fridgeAt){lines.push(`Do lodówki: ${formatMoment(plan.fridgeAt)}`);if(plan.plannedFridgeHours>0)lines.push(`Planowany czas w lodówce: ${formatDuration(plan.plannedFridgeHours)}`);else lines.push("Czas w lodówce: nieustalony — model przewiduje okno użycia");lines.push(`Planowany blat po wyjęciu: ${formatDuration(plan.plannedWarmupHours)}`)}
  if(plan.valid){
    const durationRange=(min,max)=>Math.abs(max-min)<.15?formatDuration(min):`${formatDuration(min)}–${formatDuration(max)}`;
    lines.push(`Odpoczynek masy przed kulkowaniem: ${formatDuration(plan.bulkHours)}`);
    if(plan.fridgeAt)lines.push(`Kulki poza lodówką łącznie: ${durationRange(plan.outsideFridgeHoursMin,plan.outsideFridgeHoursMax)} (${formatDuration(plan.ballRoomHoursMin)} przed chłodzeniem + ${durationRange(plan.warmupHoursMin,plan.warmupHoursMax)} po wyjęciu)`,`Modelowany czas w lodówce do szczytu: ${durationRange(plan.fridgeHoursMin,plan.fridgeHoursMax)}`);
    else lines.push(`Kulki poza lodówką: ${durationRange(plan.ballRoomHoursMin,plan.ballRoomHoursMax)}`);
    lines.push(`Okno użycia: ${plan.openEnded?`od ${formatMoment(plan.readyAtMin)}`:formatWindow(plan.readyAtMin,plan.readyAtMax)}`,`Ryzyko przefermentowania: od ${formatMoment(plan.overproofAtMin)}; wysokie po ${formatMoment(plan.overproofAtMax)}`);
  }else lines.push(plan.error);
  return lines.join("\n");
}
function calculateData(){const h=state.hydration/100,s=state.salt/100,o=state.oil/100,su=state.sugar/100,lev=state.leavenPct/100,total=state.ballCount*state.ballWeight,starter=state.leaven==="starter",flour=total/(1+h+s+o+su+(starter?0:lev)),starterFlour=starter?flour*lev/2:0,blendFlour=state.blendFlour?flour*state.blendPct/100:0;return{primaryFlour:flour-blendFlour-starterFlour,blendFlour,baseFlour:flour-starterFlour,water:flour*h-starterFlour,salt:flour*s,oil:flour*o,sugar:flour*su,leaven:flour*lev,leavenName:{fresh:"Drożdże świeże",dry:"Drożdże suszone",starter:"Aktywny zakwas",molino:"Molino Grassi Lievito Madre"}[state.leaven]}}
function init(){
  initializeSchedule();normalizeState();renderFlourOptions();
  if(!doughBatches.length){const first=makeDoughRecord(state,1);doughBatches.push(first);activeDoughId=first.id}
  renderDoughPicker();
  setInputs();renderPresets();renderFlourCards();renderTroubles();calculate();
  if(state.bulkStartedAt)$("actual-stage-feedback").textContent=`Zapamiętano początek odpoczynku masy na blacie: ${formatMoment(parseLocalDateTime(state.bulkStartedAt))}. Etap kulkowania wyliczam od tej chwili.`;
  inputIds.forEach(id=>$(id).addEventListener("input",()=>{readForm();if(["bulkRestMinutes","roomBeforeFridgeHours","fridgeDurationHours"].includes(id)){state.stageUndo=null;if(id==="bulkRestMinutes"){state.manualBallAt="";$("manualBallAt").value=""}if(id==="roomBeforeFridgeHours"){state.actualFridgeAt="";$("actualFridgeAt").value=""}}activePreset=null;renderPresets();renderFlourCards();calculate()}));
  inputIds.forEach(id=>$(id).addEventListener("blur",()=>{readForm();normalizeState();$(id).value=(id==="doughTempMix"||id==="doughTempBall")&&!state[id]?"":decimalInputIds.includes(id)?formatLocalizedNumber(state[id]):state[id];calculate()}));
  ["mixAt","bulkStartedAt","manualBallAt","actualFridgeAt"].forEach(id=>$(id).addEventListener("change",()=>{
    state[id]=$(id).value;
    const mix=parseLocalDateTime(state.mixAt),bulk=parseLocalDateTime(state.bulkStartedAt)||mix,ball=parseLocalDateTime(state.manualBallAt),fridge=parseLocalDateTime(state.actualFridgeAt);
    if(id==="manualBallAt"&&ball&&bulk)state.bulkRestMinutes=Math.max(0,(ball-bulk)/60000);if(id==="bulkStartedAt"&&ball&&bulk)state.bulkRestMinutes=Math.max(0,(ball-bulk)/60000);
    if(id==="actualFridgeAt"&&ball&&fridge)state.roomBeforeFridgeHours=Math.max(0,(fridge-ball)/hourMs);
    state.stageUndo=null;activePreset=null;renderPresets();setInputs();calculate();
  }));
  document.querySelectorAll("[data-set-now]").forEach(button=>button.addEventListener("click",()=>{const id=button.dataset.setNow;state[id]=localDateTimeValue(new Date());if(id==="mixAt"){state.bulkStartedAt=state[id];$("bulkStartedAt").value=state[id];state.stageUndo=null}$(id).value=state[id];activePreset=null;renderPresets();calculate()}));
  document.querySelectorAll("[data-stage-action]").forEach(button=>button.addEventListener("click",()=>{
    const action=button.dataset.stageAction,now=new Date(),nowValue=localDateTimeValue(now),mix=parseLocalDateTime(state.mixAt);
    const undoRecord={mixAt:state.mixAt,bulkStartedAt:state.bulkStartedAt,manualBallAt:state.manualBallAt,actualFridgeAt:state.actualFridgeAt,bulkRestMinutes:state.bulkRestMinutes,roomBeforeFridgeHours:state.roomBeforeFridgeHours,fridgeDurationHours:state.fridgeDurationHours,actionLabel:{done:"Wyrobione",bench:"Masa na blacie",ball:"Skulkowane",fridge:"Do lodówki",takeout:"Wyjęte z lodówki"}[action]||"Etap"};
    let message="";
    if(action==="done"){
      state.mixAt=nowValue;state.bulkStartedAt="";state.manualBallAt="";state.actualFridgeAt="";
      $("mixAt").value=nowValue;$("bulkStartedAt").value="";$("manualBallAt").value="";$("actualFridgeAt").value="";
      message=`Zegar fermentacji startuje od ${formatMoment(now)}. Gdy wyciągniesz masę z dzieży na blat, stuknij „Masa na blacie”.`;
    }else if(!mix){toast("Najpierw stuknij „Wyrobione”, żeby uruchomić zegar.");return}
    else if(action==="bench"){
      state.bulkStartedAt=nowValue;$("bulkStartedAt").value=nowValue;
      message=`Zapisano: masa na blacie od ${formatMoment(now)}. Odpoczynek przed kulkowaniem liczę od tej chwili; fermentacja łącznie nadal biegnie od wyrobienia.`;
    }else if(action==="ball"){
      const start=parseLocalDateTime(state.bulkStartedAt)||mix;
      state.bulkRestMinutes=Math.max(0,(now-start)/60000);state.manualBallAt=nowValue;$("manualBallAt").value=nowValue;
      $("bulkRestMinutes").value=formatLocalizedNumber(state.bulkRestMinutes);
      message=`Zapisano: skulkowane ${formatMoment(now)}. Następny krok: zamknij kulki w kuwetach; plan dalszych etapów przeliczyłem od teraz.`;
    }else if(action==="fridge"){
      let ball=parseLocalDateTime(state.ballAt);
      if(!ball||ball>now){const start=parseLocalDateTime(state.bulkStartedAt)||mix;state.bulkRestMinutes=Math.max(0,(now-start)/60000);$("bulkRestMinutes").value=formatLocalizedNumber(state.bulkRestMinutes);ball=now}
      state.roomBeforeFridgeHours=Math.max(0,(now-ball)/hourMs);
      state.actualFridgeAt=nowValue;$("actualFridgeAt").value=nowValue;
      $("roomBeforeFridgeHours").value=formatLocalizedNumber(state.roomBeforeFridgeHours);
      $("fridgeDurationHours").value=formatLocalizedNumber(state.fridgeDurationHours);
      message=`Zapisano: kulki w lodówce od ${formatMoment(now)}. Nie musisz zgadywać czasu wyjęcia — wykres szacuje okno użycia od tej chwili. Zapisz wyjęcie, gdy je zrobisz.`;
    }else if(action==="takeout"){
      const fridge=parseLocalDateTime(state.actualFridgeAt)||parseLocalDateTime(state.fridgeAt);
      if(!fridge||fridge>now){toast("Zapisz najpierw włożenie kulek do lodówki.");return}
      state.fridgeDurationHours=Math.max(0,(now-fridge)/hourMs);
      $("fridgeDurationHours").value=formatLocalizedNumber(state.fridgeDurationHours);
      message=`Zapisano: kulki wyjęte ${formatMoment(now)} po ${formatDuration(state.fridgeDurationHours)} chłodzenia. Zostaw je przykryte i oceń sprężystość przed pieczeniem.`;
    }
    state.stageUndo=undoRecord;activePreset=null;renderPresets();calculate();$("actual-stage-feedback").textContent=message;
  }));
  $("undo-stage-action").addEventListener("click",()=>{
    const record=state.stageUndo;if(!record)return;
    const {actionLabel,...previous}=record;Object.assign(state,previous);state.stageUndo=null;
    setInputs();$("bulkRestMinutes").value=formatLocalizedNumber(state.bulkRestMinutes);$("roomBeforeFridgeHours").value=formatLocalizedNumber(state.roomBeforeFridgeHours);$("fridgeDurationHours").value=formatLocalizedNumber(state.fridgeDurationHours);
    activePreset=null;renderPresets();calculate();$("actual-stage-feedback").textContent=`Cofnięto zapis „${actionLabel}”. Przywróciłem poprzednie godziny i plan.`;
  });
  document.querySelectorAll("[data-clear-time]").forEach(button=>button.addEventListener("click",()=>{const id=button.dataset.clearTime;state[id]="";$(id).value="";activePreset=null;renderPresets();calculate()}));
  $("flourSelect").addEventListener("change",()=>{state.flour=$("flourSelect").value;if(state.blendFlour===state.flour){state.blendFlour="";state.blendPct=0}renderFlourOptions();activePreset=null;renderPresets();renderFlourCards();calculate()});
  $("blendFlour").addEventListener("change",()=>{state.blendFlour=$("blendFlour").value;state.blendPct=state.blendFlour?(state.blendPct||10):0;$("blendPct").value=formatLocalizedNumber(state.blendPct);activePreset=null;renderFlourCards();renderPresets();calculate()});
  $("flour-search").addEventListener("input",renderFlourCards);
  document.querySelectorAll(".filter-chip").forEach(button=>button.addEventListener("click",()=>{activeFilter=button.dataset.filter;document.querySelectorAll(".filter-chip").forEach(b=>b.classList.toggle("active",b===button));renderFlourCards()}));
  $("reset-button").addEventListener("click",()=>{loadedRecipe=null;state={...defaults};initializeSchedule();activePreset="napoli";setInputs();renderPresets();renderFlourCards();calculate();toast("Przywrócono klasyczną recepturę neapolitańską.")});
  $("dough-select").addEventListener("change",()=>switchDough($("dough-select").value));
  $("new-dough-button").addEventListener("click",createNewDough);
  $("copy-button").addEventListener("click",async()=>{try{await navigator.clipboard.writeText(getRecipeText());toast("Lista składników skopiowana.")}catch{toast("Kopiowanie niedostępne — zaznacz i skopiuj recepturę ręcznie.")}});
  $("print-button").addEventListener("click",()=>window.print());
  $("refresh-app").addEventListener("click",refreshApp);
  $("molino-late-mixing").addEventListener("change",event=>{state.molinoLateMixing=event.target.checked;calculate()});
  const activateFermentationDetail=event=>{
    const trigger=event.target.closest?.("[data-detail]");
    if(!trigger)return;
    if(event.type==="keydown"){
      if(event.key!=="Enter"&&event.key!==" ")return;
      event.preventDefault();
    }
    selectedFermentationDetail=trigger.dataset.detail;
    renderFermentationDetail();
  };
  ["fermentation-chart","timeline-labels"].forEach(id=>{
    $(id).addEventListener("click",activateFermentationDetail);
    $(id).addEventListener("keydown",activateFermentationDetail);
  });
  $("fermentation-detail-editor").addEventListener("change",event=>{
    const input=event.target.closest("[data-detail-edit]");
    if(!input)return;
    const key=input.dataset.detailEdit;
    state[key]=input.type==="datetime-local"?input.value:parseLocalizedNumber(input.value);
    if(key==="bulkRestMinutes")state.manualBallAt="";
    if(key==="manualBallAt"||key==="bulkStartedAt"){
      const start=parseLocalDateTime(state.bulkStartedAt)||parseLocalDateTime(state.mixAt),ball=parseLocalDateTime(state.manualBallAt);
      if(start&&ball)state.bulkRestMinutes=Math.max(0,(ball-start)/60000);
    }
    if(key==="actualFridgeAt"){
      const ball=parseLocalDateTime(state.manualBallAt)||parseLocalDateTime(state.ballAt),fridge=parseLocalDateTime(state.actualFridgeAt);
      if(ball&&fridge)state.roomBeforeFridgeHours=Math.max(0,(fridge-ball)/hourMs);
    }
    state.stageUndo=null;activePreset=null;
    renderPresets();setInputs();calculate();
    if(selectedFermentationDetail)renderFermentationDetail(selectedFermentationDetail);
    toast("Etap przeliczony i zapisany.");
  });
  $("fermentation-detail-close").addEventListener("click",()=>{
    selectedFermentationDetail="";
    $("fermentation-detail").hidden=true;
    document.querySelectorAll("[data-detail]").forEach(element=>{
      element.classList.remove("is-selected");
      element.setAttribute("aria-pressed","false");
    });
  });
  const menu=$("mobile-menu");menu.addEventListener("click",()=>{const nav=document.querySelector(".main-nav");const open=nav.classList.toggle("open");menu.setAttribute("aria-expanded",String(open))});
  document.querySelectorAll(".main-nav a").forEach(link=>link.addEventListener("click",()=>{document.querySelector(".main-nav").classList.remove("open");menu.setAttribute("aria-expanded","false")}));
  window.addEventListener("keydown",event=>{if((event.ctrlKey||event.metaKey)&&event.key.toLowerCase()==="k"){event.preventDefault();if(!document.documentElement.classList.contains("atlas-view")){location.href="./index.html?view=atlas#maki";return}$("flour-search").focus();$("maki").scrollIntoView({behavior:"smooth",block:"start"})}});
  const iosDevice=/iPhone|iPad|iPod/.test(navigator.userAgent)||(navigator.platform==="MacIntel"&&navigator.maxTouchPoints>1);
  const standalone=navigator.standalone===true||window.matchMedia("(display-mode: standalone)").matches;
  let installTipDismissed=false;try{installTipDismissed=localStorage.getItem("pizzalab-install-tip-dismissed")==="1"}catch{}
  if(iosDevice&&!standalone&&!installTipDismissed){$("ios-install-tip").hidden=false;document.body.classList.add("ios-install-visible")}
  $("dismiss-install-tip").addEventListener("click",()=>{$("ios-install-tip").hidden=true;document.body.classList.remove("ios-install-visible");try{localStorage.setItem("pizzalab-install-tip-dismissed","1")}catch{}});
  if("serviceWorker" in navigator&&location.protocol!=="file:")navigator.serviceWorker.register("./sw.js").catch(()=>{});
}
boot();
