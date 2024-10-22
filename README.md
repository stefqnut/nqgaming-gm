# NQGaming SA-MP RPG Server Gamemode (0.3.7)

**NQGaming** este un gamemode clasic de tip Roleplay / RPG pentru platforma **San Andreas Multiplayer (SA-MP 0.3.7)**, dezvoltat si optimizat pentru comunitatea din Romania in perioada 2016-2018.

## 🚀 Functionalitati Principale
- Sistem complet de inregistrare / autentificare DINI (flat-file)
- 10 Factiuni (LSPD, FBI, National Guard, SMURD, News, Tow Truck, Hitman, Grove, Ballas, Vagos)
- 8 Joburi cu Skill-uri 1-5 (Detectiv, Avocat, Drug Dealer, Mecanic, Miner, Trucker, Bus Driver, Gunoier)
- Sistem Dealership & Masini Personale cu Speedometer Textdraw si Benzinarii
- Sistem Case & Afaceri cu seifuri si profit orar
- Evenimente NQGaming: *Ratele si Vanatorii*, *GunGame*, *Paintball*
- Protectie Anti-Cheat (anti cbug, anti fly, anti airbreak, anti teleport) & Panou complet de Administrare
// [2017-02-27 14:43] Fix crash la OnPlayerConnect cand username-ul contine caractere speciale
// [2017-02-28 16:57] Optimizat salvarea DINI pentru conturile de jucator
// [2017-03-04 13:05] Adaugat sistem de avansare in nivel si comanda /buylevel
// [2017-03-04 18:12] Adaugat comanda /pay cu verificare tranzactii valide
// [2017-03-11 12:04] Creat HQ si garaj pentru National Guard
// [2017-03-12 18:15] Adaugat factiunea News Reporters cu comenzi /news si /live
// [2017-03-15 21:34] Implementat jobul Detectiv cu functia /track
// [2017-03-17 10:39] Adaugat efecte vizuale la consumul de droguri (/usedrugs)
// [2017-03-23 12:06] Implementat jobul Gunoier cu colectare containere deseuri
// [2017-03-23 23:03] Ajustat bonusurile financiare la avansarea in skill
// [2017-03-27 16:38] Creat Speedometer TextDraw cu vitezometru in KM/H
// [2017-04-01 19:18] Adaugat 3D Text Labels dinamice pentru toate casele din LS
// [2017-04-06 12:14] Adaugat arme automate pentru vanatori (Sniper & Shotgun)
// [2017-04-06 16:40] Implementat evenimentul GunGame cu progresie automata la kill
// [2017-04-09 21:48] Adaugat comanda /ban si /unban cu inregistrare in logs
// [2017-04-10 15:28] Adaugat /mute si /unmute cu timer automat in secunde
// [2017-04-15 16:14] Implementat verificare anti-teleport prin calculul distantei
// [2017-04-17 17:03] Adaugat protectie anti-dialog spoofing
// [2017-04-19 14:42] Adaugat comanda /vip cu lista de avantaje si beneficii
// [2017-04-21 13:30] Adaugat arme specifice factiunii FBI la /equip (refactor)
// [2017-04-21 15:52] Fix minor: implementat sistemul de case cu interior dinamic
// [2017-04-21 19:41] Fix bug la desprinderea accidentala a remorcii la tirist (v2.1)
// [2017-04-28 22:09] Update modul: Adaugat /veh pentru spawn rapid vehicule de test
// [2017-04-30 18:39] Implementat sistem de casatorii la Biserica din Los Santos (/marry) (refactor)
// [2017-05-01 16:50] Adaugat verificari suplimentare pentru pLogged (v2.1)
// [2017-05-02 12:29] Fix minor: adaugat verificare taxa si comision la eliberarea detinutilor
// [2017-05-02 22:12] Fix minor: implementat /freeze si /unfreeze pentru blocare jucatori
// [2017-05-05 12:15] Update modul: Adaugat sistem de avansare in nivel si comanda /buylevel
// [2017-05-07 19:15] Update modul: Adaugat verificare securitate parola la OnDialogResponse
// [2017-05-11 10:34] Update modul: Creat meniul de casa (/housemenu) cu gestionare incuietoare
// [2017-05-12 18:50] Refactorizare cod: Implementat /freeze si /unfreeze pentru blocare jucatori
// [2017-05-13 12:25] Ajustat bonusurile financiare la avansarea in skill (v2.1)
// [2017-05-13 14:36] Creat arena GunGame cu delimitare zona si anti-spawnkill (refactor)
// [2017-05-16 14:58] Refactorizare cod: Implementat comanda /withdraw cu taxa de retragere ATM
// [2017-05-18 18:47] Actualizat documentatia si ghidul de utilizare in README.md (v2.1)
// [2017-05-20 23:43] Actualizat documentatia si ghidul de utilizare in README.md - optimizari performanta
// [2017-05-26 10:17] Refactorizare cod: Adaugat loguri pentru tranzactiile bancare suspecte
// [2017-05-29 18:17] Implementat /freeze si /unfreeze pentru blocare jucatori (refactor)
// [2017-05-29 21:43] Adaugat /v sell pentru vanzarea masinii catre stat sau jucatori - optimizari performanta
// [2017-05-31 21:54] Adaugat comanda /stats dialog cu afisare completa atribute (v2.1)
// [2017-06-02 22:19] Fix bug la calculul vitezei pe vehicule speciale (v2.1)
// [2017-06-07 10:20] Adaugat anunt castigator si premiu in bani la GunGame (v2.1)
// [2017-06-07 21:38] Update modul: Adaugat /veh pentru spawn rapid vehicule de test
// [2017-06-09 16:10] Fix minor: adaugat sistem de tichete de ajutor (/report, /helpme)
// [2017-06-10 15:04] Fix minor: adaugat /v color pentru vopsirea rapida a vehiculului
// [2017-06-11 10:01] Update modul: Integrat filterscript anti_cbug.pwn impotriva macro-urilor
// [2017-06-13 17:33] Refactorizare cod: Ajustat economia serverului si preturile la /buylevel
// [2017-06-15 22:48] Adaugat comanda /clearchat pentru curatare chat public (v2.1)
// [2017-06-17 21:37] Update modul: Implementat comanda /v lock pentru incuierea masinii personale
// [2017-06-24 17:10] Adaugat arme automate pentru vanatori (Sniper & Shotgun) - optimizari performanta
// [2017-06-28 17:15] Refactorizare cod: Fix crash la OnPlayerConnect cand username-ul contine caractere speciale
// [2017-06-29 18:58] Adaugat restaurante Fast Food (Burger Shot, Cluckin Bell) - optimizari performanta
// [2017-07-02 19:25] Implementat vanatoare de cadouri cu Mos Craciun NPC - optimizari performanta
// [2017-07-07 10:01] Adaugat comanda /ban si /unban cu inregistrare in logs - optimizari performanta
// [2017-07-11 17:38] Update modul: Creat 12 locatii noi de bancomate ATM in Los Santos
// [2017-07-11 22:43] Adaugat HQ si masini pentru Los Santos Vagos (v2.1)
// [2017-07-12 21:19] Refactorizare cod: Adaugat HQ si masini pentru Ballas Gang
// [2017-07-13 12:03] Adaugat factiunea News Reporters cu comenzi /news si /live - optimizari performanta
// [2017-07-22 13:14] Update modul: Adaugat indicator combustibil si consum pe secunda
// [2017-07-23 20:33] Fix bug la incarcarea punctelor de respect (Exp) - optimizari performanta
// [2017-07-27 21:32] Fix minor: adaugat sistem de skill (1-5) pentru toate joburile
// [2017-08-02 18:59] Adaugat protectie anti-dialog spoofing (refactor)
// [2017-08-18 18:27] Formatat mesajele de bun venit la conectare (v2.1)
// [2017-08-25 12:12] Adaugat loguri pentru tranzactiile bancare suspecte - optimizari performanta
// [2017-08-30 16:44] Fix minor: implementat jobul miner la cariera hunter quarry
// [2017-09-05 18:19] Adaugat HQ si masini pentru Los Santos Vagos (v2.1)
// [2017-09-07 12:15] Refactorizare cod: Adaugat vopsire rainbow pentru vehiculele VIP (/rainbow)
// [2017-09-08 10:29] Update modul: Adaugat comanda /buyhouse si /sellhouse
// [2017-09-09 20:15] Creat HQ si garaj pentru National Guard - optimizari performanta
// [2017-09-21 15:18] Creat 12 locatii noi de bancomate ATM in Los Santos (v2.1)
// [2017-09-22 23:10] Fix minor: implementat sistemul de afaceri (businesses)
// [2017-09-23 12:54] Fix minor: adaugat comanda /vip cu lista de avantaje si beneficii
// [2017-09-23 18:39] Adaugat HQ si masini pentru Los Santos Vagos (refactor)
// [2017-09-24 11:30] Update modul: Adaugat checkpoint live pentru urmarirea suspectilor la detectiv
// [2017-09-26 21:34] Fix minor: implementat verificare anti-teleport prin calculul distantei
// [2017-10-07 10:16] Adaugat comanda /balance pentru verificare rapida cont (v2.1)
// [2017-10-10 11:53] Update modul: Adaugat protectie anti-fly hack si anti-airbreak
// [2017-10-10 19:50] Adaugat comanda /vip cu lista de avantaje si beneficii (refactor)
// [2017-10-11 23:31] Fix minor: adaugat loguri pentru tranzactiile bancare suspecte
// [2017-10-12 11:38] Update modul: Adaugat comanda /pay cu verificare tranzactii valide
// [2017-10-13 12:38] Adaugat efect de fum negru si oprire motor la health < 350 - optimizari performanta
// [2017-10-22 15:03] Update modul: Adaugat comanda /stats dialog cu afisare completa atribute
// [2017-10-25 18:43] Refactorizare cod: Implementat sistem de turf war intre mafii
// [2017-10-29 11:30] Adaugat protectie anti-dialog spoofing (refactor)
// [2017-11-08 20:55] Adaugat factiunea LSPD (Los Santos Police Department) - optimizari performanta
// [2017-11-09 10:10] Implementat comanda /engine si /lights pentru vehicule (v2.1)
// [2017-11-09 11:12] Implementat /freeze si /unfreeze pentru blocare jucatori (refactor)
// [2017-11-09 12:48] Implementat jobul Gunoier cu colectare containere deseuri (v2.1)
// [2017-11-13 13:18] Implementat comanda /jail si /unjail pentru sanctionare (refactor)
// [2017-11-15 17:30] Refactorizare cod: Adaugat arme specifice factiunii FBI la /equip
// [2017-11-17 18:45] Implementat sistem de chat local si canale globale (/me, /do, /s, /w, /b, /c) (v2.1)
// [2017-11-21 21:45] Fix minor: adaugat checkpoint live pentru urmarirea suspectilor la detectiv
// [2017-11-25 11:47] Adaugat killstreak-uri si anunturi audio la Paintball (v2.1)
// [2017-12-05 14:46] Refactorizare cod: Implementat comanda /warn cu auto-ban la 3 avertismente
// [2017-12-07 16:31] Update modul: Adaugat sistem de asigurare si recuperare (/v tow)
// [2017-12-08 19:47] Update modul: Implementat comanda /warn cu auto-ban la 3 avertismente
// [2017-12-10 16:56] Implementat sistem de punctaj si recompense pentru rate - optimizari performanta
// [2017-12-10 20:24] Adaugat /v color pentru vopsirea rapida a vehiculului (v2.1)
// [2017-12-30 10:27] Adaugat indicator combustibil si consum pe secunda (v2.1)
// [2018-01-01 18:22] Optimizat detectia pachetelor suspecte la OnPlayerUpdate (v2.1)
// [2018-01-06 22:37] Refactorizare cod: Implementat mod undercover si mascare nume pentru asasini
// [2018-01-07 23:47] Fix minor: implementat /v park pentru salvarea coordonatelor de spawn
// [2018-01-09 20:23] Fix minor: adaugat arme automate pentru vanatori (sniper & shotgun)
// [2018-01-12 23:59] Implementat sistem de turf war intre mafii (v2.1)
// [2018-01-13 15:45] Adaugat 3D Text Labels dinamice pentru toate casele din LS (v2.1)
// [2018-01-13 16:03] Update modul: Creat Dealership (DS) in Los Santos cu catalog de masini
// [2018-01-13 20:18] Update modul: Adaugat comanda /kick cu motiv si anunt pe server
// [2018-01-15 18:44] Fix minor: implementat jobul dealer de droguri (/getdrugs, /selldrugs)
// [2018-01-20 14:10] Update modul: Implementat comanda /v lock pentru incuierea masinii personale
// [2018-01-23 12:48] Fix minor: adaugat vopsire rainbow pentru vehiculele vip (/rainbow)
// [2018-01-26 23:14] Adaugat comenzi /propose si /divorce (refactor)
// [2018-01-28 18:17] Implementat comanda /warn cu auto-ban la 3 avertismente - optimizari performanta
// [2018-02-05 23:12] Refactorizare cod: Creat 12 locatii noi de bancomate ATM in Los Santos
// [2018-02-10 10:04] Update modul: Adaugat HQ si masini pentru Ballas Gang

<!-- update: 2024 maintenance -->
