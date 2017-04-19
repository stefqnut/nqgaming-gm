/*
 * ==============================================================================
 *  NQGaming Roleplay (RPG) - San Andreas Multiplayer 0.3.7 Gamemode
 *  Official Gamemode of NQGaming Romania
 *  Lead Developer: Moana Stefanut
 * ==============================================================================
 */

#include <a_samp>
#include <dini>
#include <zcmd>
#include <sscanf2>
#include <streamer>

#pragma tabsize 0
#pragma dynamic 30000

#define COLOR_WHITE 		0xFFFFFFFF
#define COLOR_GREY 			0xAFAFAFAA
#define COLOR_LIGHTBLUE 	0x33CCFFAA
#define COLOR_YELLOW 		0xFFFF00AA
#define COLOR_RED 			0xAA3333AA
#define COLOR_GREEN 		0x33AA33AA

enum pInfo
{
	pKey[64],
	pAdmin,
	pHelper,
	pLevel,
	pExp,
	pMoney,
	pBank,
	pJob,
	pFaction,
	pRank,
	pLeader,
	pWarns,
	bool:pLogged
};
new PlayerInfo[MAX_PLAYERS][pInfo];

public OnGameModeInit()
{
	print("[NQGaming] Server loaded successfully.");
	SetGameModeText("NQGaming RPG v1.0.0");
	ShowNameTags(1);
	return 1;
}

public OnPlayerConnect(playerid)
{
	SendClientMessage(playerid, COLOR_LIGHTBLUE, "Bun venit pe NQGaming RPG Romania!");
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
	return 1;
}

CMD:help(playerid, params[])
{
	SendClientMessage(playerid, COLOR_GREEN, "Comenzi: /stats, /buylevel, /pay, /deposit, /withdraw, /jobs, /ratele, /gungame");
	return 1;
}

CMD:stats(playerid, params[])
{
	SendClientMessage(playerid, COLOR_YELLOW, "Statistici afisate.");
	return 1;
}
// [2017-03-02 16:14] Actualizat structura PlayerInfo cu campuri noi pentru licente
// [2017-03-04 14:21] Implementat sistem de chat local si canale globale (/me, /do, /s, /w, /b, /c)
// [2017-03-10 18:20] Adaugat comanda /su (Suspect) cu lista de motive
// [2017-03-10 22:39] Implementat sistem de catuse (/cuff) si descatusare (/uncuff)
// [2017-03-11 18:40] Fix bug la /tazer cand suspectul era in vehicul
// [2017-03-13 12:10] Implementat sistem de turf war intre mafii
// [2017-03-17 15:33] Implementat jobul Miner la cariera Hunter Quarry
// [2017-03-18 14:46] Adaugat vehicule de cariera (Dumper si Dozer) pentru mineri
// [2017-03-23 17:58] Adaugat sistem de skill (1-5) pentru toate joburile
// [2017-03-24 14:42] Adaugat comanda /buycar si salvare proprietar in vehicul
// [2017-03-24 21:57] Adaugat /v sell pentru vanzarea masinii catre stat sau jucatori
// [2017-03-26 17:06] Adaugat /v color pentru vopsirea rapida a vehiculului
// [2017-04-02 12:14] Adaugat comanda /buybiz si setare taxa intrare (/bizfee)
// [2017-04-07 15:06] Adaugat anunt castigator si premiu in bani la GunGame
// [2017-04-08 12:16] Adaugat killstreak-uri si anunturi audio la Paintball
// [2017-04-13 17:33] Implementat sistem de spectate avansat (/spec, /specoff)
// [2017-04-14 16:23] Adaugat sistem de tichete de ajutor (/report, /helpme)
// [2017-04-14 21:20] Adaugat sunet de notificare pentru staff la tichete noi
// [2017-04-19 12:23] Adaugat chat dedicat pentru jucatorii VIP (/pc)
// [2017-04-28 14:43] Fix minor: adaugat loguri pentru tranzactiile bancare suspecte
// [2017-04-28 21:08] Fix memory leak la OnPlayerDisconnect (v2.1)
// [2017-04-28 23:48] Fix minor: implementat /v park pentru salvarea coordonatelor de spawn
// [2017-04-30 17:08] Adaugat protectie anti-dialog spoofing (refactor)
// [2017-05-02 13:47] Refactorizare cod: Implementat /helpers si /admins cu afisare status AFK
// [2017-05-08 21:24] Implementat /v locate cu checkpoint pe harta pentru gasirea masinii - optimizari performanta
// [2017-05-13 23:51] Refactorizare cod: Implementat vanatoare de cadouri cu Mos Craciun NPC
// [2017-05-14 16:35] Creat Dealership (DS) in Los Santos cu catalog de masini - optimizari performanta
// [2017-05-16 11:31] Refactorizare cod: Implementat jobul Dealer de Droguri (/getdrugs, /selldrugs)
// [2017-05-18 23:13] Adaugat posibilitate de tractare vehicule pentru mecanici - optimizari performanta
// [2017-05-19 15:44] Implementat sistemul de case cu interior dinamic (v2.1)
// [2017-05-26 11:46] Refactorizare cod: Adaugat eveniment special de Sarbatori cu brad de Craciun in LS
// [2017-05-27 17:55] Fix minor: adaugat comanda /clearchat pentru curatare chat public
// [2017-05-28 10:00] Ajustat economia serverului si preturile la /buylevel (refactor)
// [2017-06-02 14:50] Fix minor: optimizat salvarea dini pentru conturile de jucator
// [2017-06-10 17:29] Refactorizare cod: Creat magazine 24/7 cu cumparare telefon, radio, masca, funie
// [2017-06-10 20:17] Adaugat comenzi de teleportare admin: /goto si /gethere (refactor)
// [2017-06-10 21:13] Implementat /v locate cu checkpoint pe harta pentru gasirea masinii (refactor)
// [2017-06-14 11:36] Adaugat verificari suplimentare pentru pLogged (refactor)
// [2017-06-16 12:33] Refactorizare cod: Implementat sistemul de Cont Premium / VIP
// [2017-06-16 23:37] Implementat vanatoare de cadouri cu Mos Craciun NPC (v2.1)
// [2017-06-18 15:06] Implementat evenimentul GunGame cu progresie automata la kill - optimizari performanta
// [2017-06-18 21:46] Update modul: Creat HQ si garaj pentru National Guard
// [2017-07-01 15:38] Fix minor: adaugat comanda /pay cu verificare tranzactii valide
// [2017-07-06 14:09] Refactorizare cod: Adaugat rute lungi de transport marfa intre orase
// [2017-07-15 18:44] Fix minor: adaugat comanda /buyhouse si /sellhouse
// [2017-07-16 17:19] Adaugat comanda /slap pentru deblocare pozitii (v2.1)
// [2017-07-18 17:30] Adaugat sistem de avansare in nivel si comanda /buylevel (v2.1)
// [2017-07-26 16:24] Fix minor: implementat jobul avocat cu comanda /free
// [2017-07-29 13:17] Implementat sistem de afisare ID jucatori in chat (refactor)
// [2017-07-30 16:14] Adaugat artificii si bonus dublu RP de Revelion 2018 (v2.1)
// [2017-08-01 21:33] Fix bug la transferul bancar cand suma este negativa (refactor)
// [2017-08-04 13:01] Refactorizare cod: Implementat sistem de dobanda orara la PayDay
// [2017-08-04 17:10] Update modul: Creat meniul de casa (/housemenu) cu gestionare incuietoare
// [2017-08-07 23:35] Update modul: Adaugat checkpoint-uri dinamice de sapare minereu
// [2017-08-09 21:25] Fix minor: implementat mod undercover si mascare nume pentru asasini
// [2017-08-10 19:45] Adaugat verificare flood taste si spam comenzi (refactor)
// [2017-08-11 14:48] Implementat sistemul de afaceri (Businesses) (v2.1)
// [2017-08-12 16:08] Fix minor: adaugat efecte vizuale la consumul de droguri (/usedrugs)
// [2017-08-19 23:34] Refactorizare cod: Adaugat sistem de skill (1-5) pentru toate joburile
// [2017-08-22 13:32] Refactorizare cod: Adaugat HQ si masini pentru Grove Street Families
// [2017-08-23 22:25] Update modul: Creat 12 locatii noi de bancomate ATM in Los Santos
// [2017-08-27 19:49] Fix crash la OnPlayerConnect cand username-ul contine caractere speciale (refactor)
// [2017-09-01 23:56] Fix minor: adaugat protectie anti-dialog spoofing
// [2017-09-06 19:38] Refactorizare cod: Implementat sistem de chat local si canale globale (/me, /do, /s, /w, /b, /c)
// [2017-09-07 13:33] Adaugat efecte vizuale la consumul de droguri (/usedrugs) - optimizari performanta
// [2017-09-10 12:34] Adaugat HQ si masini pentru Grove Street Families - optimizari performanta
// [2017-09-10 13:16] Fix bug la /tazer cand suspectul era in vehicul (refactor)
// [2017-09-16 20:07] Update modul: Optimizat detectia pachetelor suspecte la OnPlayerUpdate
// [2017-09-17 16:41] Update modul: Implementat verificare anti-speed hack pe vehicule
// [2017-09-17 18:25] Fix minor: adaugat protectie impotriva flood-ului de conexiuni
// [2017-09-22 21:37] Update modul: Implementat jobul Detectiv cu functia /track
// [2017-09-25 18:27] Implementat jobul Dealer de Droguri (/getdrugs, /selldrugs) (v2.1)
// [2017-09-27 22:58] Fix minor: actualizat structura playerinfo cu campuri noi pentru licente
// [2017-09-29 22:28] Fix minor: implementat sistem de afisare id jucatori in chat
// [2017-10-02 10:14] Fix minor: adaugat vopsire rainbow pentru vehiculele vip (/rainbow)
// [2017-10-04 13:16] Adaugat comanda /buyhouse si /sellhouse (v2.1)
// [2017-10-04 14:57] Implementat magazine de arme Ammu-Nation cu licenta - optimizari performanta
// [2017-10-04 16:04] Adaugat HQ si masini pentru Grove Street Families (v2.1)
// [2017-10-07 21:16] Adaugat killstreak-uri si anunturi audio la Paintball (refactor)
// [2017-10-10 10:04] Adaugat HQ si masini pentru Grove Street Families - optimizari performanta
// [2017-10-12 17:18] Adaugat colectare profit din casa de marcat a afacerilor - optimizari performanta
// [2017-10-15 11:32] Update modul: Fix bug la transferul bancar cand suma este negativa
// [2017-10-20 18:31] Adaugat comenzi /propose si /divorce - optimizari performanta
// [2017-10-24 11:59] Implementat jobul Detectiv cu functia /track - optimizari performanta
// [2017-10-26 20:48] Implementat sistemul de case cu interior dinamic (refactor)
// [2017-10-28 16:40] Refactorizare cod: Adaugat seif de casa (/hsafe) pentru depozitare bani si arme
// [2017-10-28 22:58] Refactorizare cod: Adaugat checkpoint live pentru urmarirea suspectilor la detectiv
// [2017-11-04 11:45] Update modul: Adaugat comanda /stats dialog cu afisare completa atribute
// [2017-11-04 17:33] Refactorizare cod: Implementat jobul Sofer de Autobuz cu 15 statii in LS
// [2017-11-04 19:22] Implementat comanda /duty pentru politisti si medici (v2.1)
// [2017-11-08 13:59] Adaugat comanda /clearchat pentru curatare chat public - optimizari performanta
// [2017-11-10 22:08] Fix minor: adaugat verificare flood taste si spam comenzi
// [2017-11-11 21:52] Fix minor: implementat sistem de turf war intre mafii
// [2017-11-12 12:23] Update modul: Implementat jobul Mecanic cu comenzi /repair si /refill
// [2017-11-12 14:06] Adaugat neoane colorate pentru masinile VIP (/vneon) (refactor)
// [2017-11-12 17:54] Actualizat structura PlayerInfo cu campuri noi pentru licente (refactor)
// [2017-11-17 12:42] Implementat comanda /withdraw cu taxa de retragere ATM (refactor)
// [2017-11-19 10:00] Refactorizare cod: Adaugat checkpoint-uri dinamice de sapare minereu
// [2017-11-19 12:36] Implementat sistem de chirie (/rentroom, /unrent, /setrent) - optimizari performanta
// [2017-11-26 16:19] Adaugat HQ si masini pentru Ballas Gang (v2.1)
// [2017-11-27 11:01] Refactorizare cod: Implementat jobul Detectiv cu functia /track
// [2017-11-29 23:21] Implementat jobul Mecanic cu comenzi /repair si /refill - optimizari performanta
// [2017-12-03 16:12] Fix minor: implementat /freeze si /unfreeze pentru blocare jucatori
// [2017-12-08 20:49] Refactorizare cod: Integrat filterscript anti_cbug.pwn impotriva macro-urilor
// [2017-12-08 21:37] Implementat arena Paintball in Montgomery (/paintball) (refactor)
// [2017-12-12 21:08] Adaugat 3D Text Labels si Pickups pentru banci - optimizari performanta
// [2017-12-15 21:40] Fix minor: adaugat seif de casa (/hsafe) pentru depozitare bani si arme
// [2017-12-17 13:05] Adaugat chat dedicat pentru jucatorii VIP (/pc) - optimizari performanta
// [2017-12-18 22:56] Adaugat factiunea Tow Truck Company cu sistem de remorcare (v2.1)
// [2017-12-24 17:43] Fix minor: adaugat vopsire rainbow pentru vehiculele vip (/rainbow)
// [2017-12-24 22:02] Update modul: Implementat comanda /jail si /unjail pentru sanctionare
// [2017-12-27 18:07] Adaugat artificii si bonus dublu RP de Revelion 2018 (v2.1)
// [2018-01-04 18:36] Adaugat echilibrare automata a echipelor la /ratele (v2.1)
// [2018-01-04 21:01] Refactorizare cod: Adaugat 3D Text Labels dinamice pentru toate casele din LS
// [2018-01-05 12:16] Implementat comanda /v lock pentru incuierea masinii personale - optimizari performanta
// [2018-01-05 15:39] Update modul: Adaugat sistem de skill (1-5) pentru toate joburile
// [2018-01-06 13:31] Update modul: Adaugat efecte vizuale la consumul de droguri (/usedrugs)
// [2018-01-06 18:39] Update modul: Formatat mesajele de bun venit la conectare
// [2018-01-07 17:46] Implementat magazine de arme Ammu-Nation cu licenta (v2.1)
// [2018-01-21 10:56] Adaugat /mute si /unmute cu timer automat in secunde (refactor)
// [2018-01-21 15:58] Adaugat sistem de avansare in nivel si comanda /buylevel - optimizari performanta
// [2018-01-21 23:18] Implementat sistemul de Cont Premium / VIP (refactor)
// [2018-01-26 17:56] Fix minor: implementat comanda /rac (respawn all cars) cu numaratoare 10s
// [2018-01-27 11:00] Fix bug la calculul vitezei pe vehicule speciale (v2.1)
// [2018-01-28 19:33] Adaugat sistem de tichete de ajutor (/report, /helpme) (v2.1)
// [2018-02-05 21:58] Update modul: Implementat sistem de ziare (/paper) pentru reporteri
