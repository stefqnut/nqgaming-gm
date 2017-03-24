/* Admin Spectate Filterscript */
#include <a_samp>
// [2017-02-27 12:09] Adaugat verificare securitate parola la OnDialogResponse
// [2017-02-28 22:38] Fix memory leak la OnPlayerDisconnect
// [2017-03-09 12:45] Ajustat economia serverului si preturile la /buylevel
// [2017-03-11 10:31] Adaugat arme specifice factiunii FBI la /equip
// [2017-03-11 13:24] Adaugat sistem de radar mobil pentru masinile de politie
// [2017-03-12 13:50] Implementat mod undercover si mascare nume pentru asasini
// [2017-03-17 12:37] Implementat jobul Mecanic cu comenzi /repair si /refill
// [2017-03-18 19:40] Implementat sistem de cantarire si vanzare minereu
// [2017-03-26 16:34] Implementat /v locate cu checkpoint pe harta pentru gasirea masinii
// [2017-04-05 21:20] Adaugat echilibrare automata a echipelor la /ratele
// [2017-04-09 15:48] Adaugat artificii si bonus dublu RP de Revelion 2018
// [2017-04-12 17:48] Implementat /freeze si /unfreeze pentru blocare jucatori
// [2017-04-14 12:42] Adaugat comanda /clearchat pentru curatare chat public
// [2017-04-15 15:52] Adaugat detectie automata pentru arme nepermise (Minigun, RPG)
// [2017-04-15 22:48] Blocat executia comenzilor RCON neautorizate
// [2017-04-21 16:52] Fix minor: integrat filterscript anti_cbug.pwn impotriva macro-urilor
// [2017-04-28 10:19] Adaugat protectie impotriva flood-ului de conexiuni - optimizari performanta
// [2017-04-30 10:06] Implementat /helpers si /admins cu afisare status AFK (v2.1)
// [2017-05-03 10:47] Adaugat comanda /deposit si verificare sold minim (refactor)
// [2017-05-07 16:33] Adaugat posibilitate de tractare vehicule pentru mecanici (v2.1)
// [2017-05-13 18:55] Adaugat comanda /buybiz si setare taxa intrare (/bizfee) (v2.1)
// [2017-05-26 13:18] Adaugat loguri pentru tranzactiile bancare suspecte (v2.1)
// [2017-05-27 21:56] Fix minor: adaugat neoane colorate pentru masinile vip (/vneon)
// [2017-05-30 20:27] Refactorizare cod: Fix crash la OnPlayerConnect cand username-ul contine caractere speciale
// [2017-06-12 11:05] Fix minor: adaugat verificare taxa si comision la eliberarea detinutilor
// [2017-06-13 19:24] Fix minor: implementat sistem de chat local si canale globale (/me, /do, /s, /w, /b, /c)
// [2017-06-14 21:24] Refactorizare cod: Creat 12 locatii noi de bancomate ATM in Los Santos
// [2017-06-15 15:10] Creat Dealership (DS) in Los Santos cu catalog de masini (v2.1)
// [2017-06-18 13:25] Adaugat protectie impotriva flood-ului de conexiuni (v2.1)
// [2017-06-24 11:07] Fix minor: adaugat comanda /clearchat pentru curatare chat public
// [2017-06-24 23:30] Implementat vanatoare de cadouri cu Mos Craciun NPC (refactor)
// [2017-06-28 20:59] Fix minor: adaugat loguri pentru tranzactiile bancare suspecte
// [2017-07-04 23:29] Adaugat timer salvare automata la fiecare 5 minute (refactor)
// [2017-07-07 16:57] Refactorizare cod: Implementat evenimentul 'Ratele si Vanatorii' (NQGaming Signature)
// [2017-07-11 12:38] Update modul: Adaugat sistem de skill (1-5) pentru toate joburile
// [2017-07-14 15:51] Implementat jobul Avocat cu comanda /free - optimizari performanta
// [2017-07-14 18:47] Implementat /v locate cu checkpoint pe harta pentru gasirea masinii (v2.1)
// [2017-07-16 15:59] Update modul: Adaugat protectie anti-fly hack si anti-airbreak
// [2017-07-18 12:11] Implementat sistem de punctaj si recompense pentru rate - optimizari performanta
// [2017-07-23 19:58] Adaugat chat dedicat pentru jucatorii VIP (/pc) (v2.1)
// [2017-07-24 11:56] Creat Dealership (DS) in Los Santos cu catalog de masini - optimizari performanta
// [2017-07-24 12:35] Adaugat eveniment special de Sarbatori cu brad de Craciun in LS (v2.1)
// [2017-07-24 13:53] Update modul: Actualizat structura PlayerInfo cu campuri noi pentru licente
// [2017-07-24 23:05] Ajustat bonusurile financiare la avansarea in skill (v2.1)
// [2017-07-26 12:15] Implementat magazine de arme Ammu-Nation cu licenta (v2.1)
// [2017-08-02 20:21] Refactorizare cod: Adaugat chat intern pentru admini (/a)
// [2017-08-04 10:34] Update modul: Fix bug la salvarea proprietarului afacerilor in scriptfiles
// [2017-08-06 15:34] Fix bug la /tazer cand suspectul era in vehicul - optimizari performanta
// [2017-08-12 14:00] Fix crash la OnPlayerConnect cand username-ul contine caractere speciale (refactor)
// [2017-08-13 13:08] Update modul: Implementat sistem de afisare ID jucatori in chat
// [2017-08-15 22:44] Implementat sistem de cantarire si vanzare minereu (refactor)
// [2017-08-18 15:23] Refactorizare cod: Adaugat timer salvare automata la fiecare 5 minute
// [2017-08-20 15:18] Adaugat arme automate pentru vanatori (Sniper & Shotgun) (refactor)
// [2017-08-20 23:44] Update modul: Implementat jobul Sofer de Autobuz cu 15 statii in LS
// [2017-08-22 12:56] Adaugat comanda /pay cu verificare tranzactii valide (refactor)
// [2017-09-01 14:16] Adaugat indicator combustibil si consum pe secunda - optimizari performanta
// [2017-09-02 12:41] Refactorizare cod: Ajustat bonusurile financiare la avansarea in skill
// [2017-09-02 21:46] Refactorizare cod: Optimizat detectia pachetelor suspecte la OnPlayerUpdate
// [2017-09-04 11:30] Update modul: Creat magazine 24/7 cu cumparare telefon, radio, masca, funie
// [2017-09-08 11:40] Fix minor: implementat jobul gunoier cu colectare containere deseuri
// [2017-09-12 13:27] Adaugat scoreboard dinamic pentru razboaiele de teritorii (v2.1)
// [2017-09-13 12:14] Update modul: Adaugat efecte vizuale la consumul de droguri (/usedrugs)
// [2017-09-17 19:21] Adaugat artificii si bonus dublu RP de Revelion 2018 (v2.1)
// [2017-09-20 23:20] Creat eveniment Giftbox orar cu premii aleatorii (refactor)
// [2017-09-22 12:19] Refactorizare cod: Adaugat factiunea Hitman Agency cu comenzi /order si /contracts
// [2017-09-23 22:17] Adaugat posibilitate de tractare vehicule pentru mecanici - optimizari performanta
// [2017-09-25 12:59] Update modul: Implementat arena Paintball in Montgomery (/paintball)
// [2017-09-26 11:27] Fix minor: adaugat obiect canistra de rezerva in portbagaj
// [2017-09-29 14:08] Creat meniul de casa (/housemenu) cu gestionare incuietoare (refactor)
// [2017-10-05 23:56] Adaugat verificare taxa si comision la eliberarea detinutilor (refactor)
// [2017-10-06 22:38] Fix minor: adaugat centura de siguranta (/seatbelt) cu reducere damage
// [2017-10-25 11:45] Update modul: Adaugat restaurante Fast Food (Burger Shot, Cluckin Bell)
// [2017-10-25 20:49] Fix minor: implementat sistem de dobanda orara la payday
// [2017-10-27 11:40] Refactorizare cod: Actualizat documentatia si ghidul de utilizare in README.md
// [2017-10-27 20:12] Adaugat loguri pentru tranzactiile bancare suspecte (v2.1)
// [2017-10-28 23:59] Adaugat chat intern pentru admini (/a) - optimizari performanta
// [2017-10-29 17:57] Creat eveniment Giftbox orar cu premii aleatorii (v2.1)
// [2017-11-02 16:32] Update modul: Implementat arena Paintball in Montgomery (/paintball)
// [2017-11-04 20:50] Refactorizare cod: Adaugat artificii si bonus dublu RP de Revelion 2018
// [2017-11-04 22:39] Fix minor: implementat /helpers si /admins cu afisare status afk
// [2017-11-07 19:32] Adaugat protectie impotriva flood-ului de conexiuni (v2.1)
// [2017-11-08 21:42] Creat HQ si garaj pentru National Guard - optimizari performanta
// [2017-11-10 18:34] Update modul: Fix bug la /tazer cand suspectul era in vehicul
// [2017-11-18 21:23] Update modul: Adaugat checkpoint live pentru urmarirea suspectilor la detectiv
// [2017-11-20 12:34] Refactorizare cod: Adaugat sistem de skill (1-5) pentru toate joburile
// [2017-11-21 19:23] Implementat jobul Tirist / Trucker cu remorci speciale (refactor)
// [2017-11-22 13:25] Adaugat comanda /buybiz si setare taxa intrare (/bizfee) (v2.1)
// [2017-11-26 11:39] Fix minor: adaugat /veh pentru spawn rapid vehicule de test
// [2017-11-27 18:18] Refactorizare cod: Adaugat chat intern pentru admini (/a)
// [2017-12-01 15:14] Implementat mod undercover si mascare nume pentru asasini (refactor)
// [2017-12-01 21:25] Fix minor: adaugat posibilitate de tractare vehicule pentru mecanici
// [2017-12-02 11:46] Update modul: Implementat comanda /engine si /lights pentru vehicule
// [2017-12-03 13:34] Adaugat factiunea LSPD (Los Santos Police Department) (v2.1)
// [2017-12-05 12:10] Adaugat efecte vizuale la consumul de droguri (/usedrugs) - optimizari performanta
// [2017-12-08 10:39] Adaugat factiunea LSPD (Los Santos Police Department) (refactor)
// [2017-12-11 10:35] Fix minor: implementat /arrest la celulele din interiorul sectiei
// [2017-12-15 17:10] Implementat comanda /withdraw cu taxa de retragere ATM - optimizari performanta
// [2017-12-19 17:39] Adaugat protectie anti-fly hack si anti-airbreak - optimizari performanta
// [2017-12-19 19:17] Refactorizare cod: Implementat sistem de ziare (/paper) pentru reporteri
// [2017-12-24 20:33] Refactorizare cod: Fix bug la desprinderea accidentala a remorcii la tirist
// [2017-12-27 22:20] Update modul: Adaugat sistem de avansare in nivel si comanda /buylevel
// [2017-12-31 10:38] Optimizat detectia pachetelor suspecte la OnPlayerUpdate - optimizari performanta
// [2018-01-04 19:28] Fix minor: adaugat centura de siguranta (/seatbelt) cu reducere damage
// [2018-01-06 21:22] Adaugat scoreboard dinamic pentru razboaiele de teritorii - optimizari performanta
// [2018-01-09 19:33] Creat HQ si garaj pentru National Guard - optimizari performanta
// [2018-01-11 20:23] Update modul: Adaugat comanda /balance pentru verificare rapida cont
// [2018-01-13 10:44] Refactorizare cod: Adaugat efect de fum negru si oprire motor la health < 350
// [2018-01-14 17:56] Refactorizare cod: Implementat verificare anti-speed hack pe vehicule
// [2018-01-17 11:08] Adaugat eveniment special de Sarbatori cu brad de Craciun in LS - optimizari performanta
// [2018-01-18 11:12] Implementat multiplicator 2x PayDay pentru conturile VIP (v2.1)
// [2018-01-19 13:11] Actualizat structura PlayerInfo cu campuri noi pentru licente (refactor)
// [2018-01-23 13:20] Implementat jobul Gunoier cu colectare containere deseuri - optimizari performanta
// [2018-01-29 10:44] Implementat evenimentul GunGame cu progresie automata la kill (v2.1)
// [2018-02-02 16:10] Refactorizare cod: Implementat sistem de casatorii la Biserica din Los Santos (/marry)
// [2018-02-02 18:42] Adaugat sunet de notificare pentru staff la tichete noi (refactor)
// [2018-02-04 11:14] Fix minor: adaugat detectie automata pentru arme nepermise (minigun, rpg)
// [2018-02-04 18:11] Implementat sistemul de case cu interior dinamic (refactor)
