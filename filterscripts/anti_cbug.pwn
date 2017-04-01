/* Anti C-Bug Protection */
#include <a_samp>
// [2017-03-04 19:49] Implementat sistem de afisare ID jucatori in chat
// [2017-03-05 11:52] Implementat comanda /withdraw cu taxa de retragere ATM
// [2017-03-05 16:58] Adaugat transfer bancar intre jucatori (/transfer)
// [2017-03-07 13:27] Adaugat comanda /balance pentru verificare rapida cont
// [2017-03-22 16:56] Adaugat rute lungi de transport marfa intre orase
// [2017-03-31 11:00] Adaugat centura de siguranta (/seatbelt) cu reducere damage
// [2017-03-31 13:33] Implementat sistemul de case cu interior dinamic
// [2017-04-05 18:46] Creat arena speciala de joc pentru evenimentul Ratele
// [2017-04-15 11:23] Implementat /helpers si /admins cu afisare status AFK
// [2017-04-15 13:12] Integrat filterscript anti_cbug.pwn impotriva macro-urilor
// [2017-04-17 20:56] Adaugat verificare flood taste si spam comenzi
// [2017-04-20 14:43] Adaugat neoane colorate pentru masinile VIP (/vneon)
// [2017-04-25 15:55] Refactorizare cod: Creat Dealership (DS) in Los Santos cu catalog de masini
// [2017-04-29 15:46] Fix minor: adaugat factiunea news reporters cu comenzi /news si /live
// [2017-05-03 15:47] Refactorizare cod: Implementat verificare anti-speed hack pe vehicule
// [2017-05-04 19:56] Fix minor: adaugat scoreboard dinamic pentru razboaiele de teritorii
// [2017-05-05 19:25] Fix memory leak la OnPlayerDisconnect (refactor)
// [2017-05-05 22:40] Update modul: Fix bug la desprinderea accidentala a remorcii la tirist
// [2017-05-10 14:05] Refactorizare cod: Adaugat posibilitate de tractare vehicule pentru mecanici
// [2017-05-14 18:12] Fix minor: adaugat verificare securitate parola la ondialogresponse
// [2017-05-19 17:46] Refactorizare cod: Integrat filterscript anti_cbug.pwn impotriva macro-urilor
// [2017-05-22 14:55] Refactorizare cod: Adaugat protectie anti-fly hack si anti-airbreak
// [2017-05-22 16:13] Fix minor: adaugat verificari suplimentare pentru plogged
// [2017-05-26 16:45] Adaugat comanda /vip cu lista de avantaje si beneficii - optimizari performanta
// [2017-05-27 15:39] Fix minor: adaugat echilibrare automata a echipelor la /ratele
// [2017-05-30 15:09] Adaugat verificare securitate parola la OnDialogResponse - optimizari performanta
// [2017-05-31 12:50] Optimizat detectia pachetelor suspecte la OnPlayerUpdate - optimizari performanta
// [2017-06-03 12:29] Adaugat /v color pentru vopsirea rapida a vehiculului (v2.1)
// [2017-06-03 19:24] Fix bug la incarcarea punctelor de respect (Exp) (refactor)
// [2017-06-15 19:28] Update modul: Implementat evenimentul 'Ratele si Vanatorii' (NQGaming Signature)
// [2017-06-18 10:43] Refactorizare cod: Implementat comanda /rac (Respawn All Cars) cu numaratoare 10s
// [2017-06-18 19:05] Refactorizare cod: Formatat textele din dialoguri in limba romana
// [2017-06-19 22:26] Update modul: Adaugat seif de casa (/hsafe) pentru depozitare bani si arme
// [2017-06-23 16:42] Adaugat comanda /kick cu motiv si anunt pe server (refactor)
// [2017-06-24 14:17] Implementat comanda /warn cu auto-ban la 3 avertismente (refactor)
// [2017-06-24 15:00] Adaugat verificare securitate parola la OnDialogResponse (v2.1)
// [2017-06-25 10:54] Refactorizare cod: Creat meniul de casa (/housemenu) cu gestionare incuietoare
// [2017-06-25 15:08] Fix memory leak la OnPlayerDisconnect (v2.1)
// [2017-06-29 13:26] Update modul: Implementat evenimentul GunGame cu progresie automata la kill
// [2017-07-07 21:52] Adaugat vehicule de cariera (Dumper si Dozer) pentru mineri (refactor)
// [2017-07-08 18:32] Update modul: Ajustat bonusurile financiare la avansarea in skill
// [2017-07-09 17:24] Update modul: Adaugat sunet de notificare pentru staff la tichete noi
// [2017-07-12 18:44] Implementat /v park pentru salvarea coordonatelor de spawn - optimizari performanta
// [2017-07-14 10:09] Update modul: Implementat jobul Detectiv cu functia /track
// [2017-07-14 16:22] Formatat mesajele de bun venit la conectare (refactor)
// [2017-07-14 20:43] Update modul: Implementat sistem de dobanda orara la PayDay
// [2017-07-15 23:35] Refactorizare cod: Adaugat comanda /kick cu motiv si anunt pe server
// [2017-07-22 11:01] Refactorizare cod: Implementat jobul Gunoier cu colectare containere deseuri
// [2017-07-22 23:42] Update modul: Optimizat salvarea DINI pentru conturile de jucator
// [2017-07-23 15:27] Actualizat structura PlayerInfo cu campuri noi pentru licente (v2.1)
// [2017-07-26 13:57] Update modul: Adaugat comanda /pay cu verificare tranzactii valide
// [2017-07-28 17:16] Fix minor: adaugat 3d text labels si pickups pentru banci
// [2017-08-04 12:00] Adaugat detectie anti-money hack si verificare sincronizare bani (refactor)
// [2017-08-05 14:38] Adaugat neoane colorate pentru masinile VIP (/vneon) - optimizari performanta
// [2017-08-11 15:52] Fix minor: adaugat scoreboard dinamic pentru razboaiele de teritorii
// [2017-08-15 15:03] Fix minor: adaugat indicator combustibil si consum pe secunda
// [2017-08-23 19:50] Update modul: Formatat textele din dialoguri in limba romana
// [2017-08-23 23:27] Adaugat 10 nivele progresive de arme in GunGame (v2.1)
// [2017-08-25 17:08] Adaugat factiunea Hitman Agency cu comenzi /order si /contracts - optimizari performanta
// [2017-08-27 14:24] Update modul: Actualizat documentatia si ghidul de utilizare in README.md
// [2017-09-02 11:29] Refactorizare cod: Adaugat comanda /su (Suspect) cu lista de motive
// [2017-09-02 17:25] Implementat sistem de cantarire si vanzare minereu (v2.1)
// [2017-09-03 17:03] Update modul: Adaugat sistem de tichete de ajutor (/report, /helpme)
// [2017-09-10 19:07] Adaugat comanda /slap pentru deblocare pozitii (v2.1)
// [2017-09-13 11:44] Refactorizare cod: Adaugat comanda /ban si /unban cu inregistrare in logs
// [2017-09-15 20:27] Adaugat verificari suplimentare pentru pLogged (v2.1)
// [2017-09-17 10:08] Update modul: Implementat /v park pentru salvarea coordonatelor de spawn
// [2017-09-17 17:42] Implementat /freeze si /unfreeze pentru blocare jucatori (v2.1)
// [2017-09-25 22:38] Refactorizare cod: Optimizat detectia pachetelor suspecte la OnPlayerUpdate
// [2017-09-26 10:00] Refactorizare cod: Adaugat protectie anti-dialog spoofing
// [2017-09-27 13:33] Implementat sistem de spectate avansat (/spec, /specoff) (v2.1)
// [2017-10-01 21:44] Refactorizare cod: Creat arena speciala de joc pentru evenimentul Ratele
// [2017-10-06 13:28] Refactorizare cod: Implementat sistemul de case cu interior dinamic
// [2017-10-06 17:00] Adaugat factiunea LSPD (Los Santos Police Department) (refactor)
// [2017-10-19 22:11] Refactorizare cod: Implementat jobul Mecanic cu comenzi /repair si /refill
// [2017-10-20 14:44] Fix crash la OnPlayerConnect cand username-ul contine caractere speciale - optimizari performanta
// [2017-10-22 17:51] Update modul: Creat magazine 24/7 cu cumparare telefon, radio, masca, funie
// [2017-10-25 19:39] Update modul: Adaugat comanda /vip cu lista de avantaje si beneficii
// [2017-10-29 22:50] Formatat textele din dialoguri in limba romana (v2.1)
// [2017-10-31 14:19] Update modul: Adaugat factiunea Hitman Agency cu comenzi /order si /contracts
// [2017-10-31 20:33] Fix minor: implementat verificare anti-speed hack pe vehicule
// [2017-11-03 17:28] Fix minor: adaugat /veh pentru spawn rapid vehicule de test
// [2017-11-03 19:24] Adaugat colectare profit din casa de marcat a afacerilor (refactor)
// [2017-11-04 12:00] Adaugat scoreboard dinamic pentru razboaiele de teritorii - optimizari performanta
// [2017-11-04 21:00] Creat Speedometer TextDraw cu vitezometru in KM/H (refactor)
// [2017-11-10 12:49] Fix minor: implementat jobul avocat cu comanda /free
// [2017-11-10 14:15] Update modul: Adaugat seif de casa (/hsafe) pentru depozitare bani si arme
// [2017-11-12 11:38] Fix minor: adaugat verificari suplimentare pentru plogged
// [2017-11-18 11:39] Fix minor: implementat /freeze si /unfreeze pentru blocare jucatori
// [2017-11-19 18:21] Fix minor: creat arena gungame cu delimitare zona si anti-spawnkill
// [2017-11-25 18:01] Update modul: Implementat /v locate cu checkpoint pe harta pentru gasirea masinii
// [2017-11-25 19:16] Fix minor: adaugat factiunea tow truck company cu sistem de remorcare
// [2017-12-02 12:34] Implementat /v park pentru salvarea coordonatelor de spawn - optimizari performanta
// [2017-12-07 22:59] Optimizat salvarea DINI pentru conturile de jucator (v2.1)
// [2017-12-17 17:16] Implementat sistem de cantarire si vanzare minereu (v2.1)
// [2017-12-18 11:14] Refactorizare cod: Implementat sistem de dobanda orara la PayDay
// [2017-12-18 19:01] Update modul: Adaugat protectie anti-dialog spoofing
// [2017-12-19 15:01] Update modul: Adaugat 3D Text Labels si Pickups pentru banci
// [2017-12-24 12:49] Adaugat seif de casa (/hsafe) pentru depozitare bani si arme - optimizari performanta
// [2017-12-27 23:40] Fix minor: implementat /v park pentru salvarea coordonatelor de spawn
// [2017-12-28 18:36] Adaugat centura de siguranta (/seatbelt) cu reducere damage - optimizari performanta
// [2017-12-30 20:47] Implementat sistem de turf war intre mafii - optimizari performanta
// [2017-12-31 20:15] Adaugat arme specifice factiunii FBI la /equip - optimizari performanta
// [2018-01-07 12:10] Refactorizare cod: Implementat multiplicator 2x PayDay pentru conturile VIP
// [2018-01-07 14:50] Update modul: Adaugat /veh pentru spawn rapid vehicule de test
// [2018-01-07 15:51] Implementat verificare anti-speed hack pe vehicule - optimizari performanta
// [2018-01-11 15:24] Adaugat seif de casa (/hsafe) pentru depozitare bani si arme - optimizari performanta
// [2018-01-12 16:42] Fix bug la desprinderea accidentala a remorcii la tirist (v2.1)
// [2018-01-12 17:34] Adaugat HQ si masini pentru Los Santos Vagos (v2.1)
// [2018-01-12 20:19] Adaugat eveniment special de Sarbatori cu brad de Craciun in LS (refactor)
// [2018-01-13 11:38] Adaugat comanda /buycar si salvare proprietar in vehicul (v2.1)
// [2018-01-20 20:01] Fix minor: implementat comanda /rac (respawn all cars) cu numaratoare 10s
// [2018-01-21 20:42] Adaugat comanda /kick cu motiv si anunt pe server (v2.1)
// [2018-01-21 22:58] Update modul: Implementat comanda /duty pentru politisti si medici
// [2018-01-31 15:58] Fix minor: adaugat comanda /balance pentru verificare rapida cont
// [2018-02-08 15:37] Fix minor: adaugat factiunea news reporters cu comenzi /news si /live
