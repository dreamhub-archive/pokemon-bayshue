var/list/Audio=list(\
	"ROUTE_SONG_1"='Music/Route Song 1.mid',\
	"TOWN_SONG_1"='Music/luf2town.mid',\
	"TOWN_SONG_2"='Music/PkmGS-Park.mid',\
	"TOWN_SONG_3"='Music/GSC_Azalea_Town.mid',\

	"ENCOUNTER_MALE"='Music/Encounter 1 (Male).mid',\
	"ENCOUNTER_FEMALE"='Music/Encounter 2 (Female).mid',\
	"ENCOUNTER_FEMALE2"='Music/Will.mid',\
	"ENCOUNTER_EVIL"='Music/OrochiEvil.mid',\
	"ENCOUNTER_GRUNT"='Music/OrochiEvil.mid',\
	"ENCOUNTER_LEADER"='Music/KOF94Rugal.mid',\

	"RIVAL_BATTLE"='Music/Rival Battle.mid',\
	/*"RIVAL_BATTLE2"='Music/27 The Decisive Battle -arrange- [FFVI].wma',\
	"RIVAL_BATTLE3"='Music/143_-_last_battle_(vs_rival).wma',\
	"LAST_RIVAL_BATTLE"='Music/143_-_last_battle_(vs_rival).wma',\*/
	"TRAINER_BATTLE"='Music/Trainer Battle.mid',\
	"TRAINER_BATTLE2"='Music/FF10_Battle (demo battle).mid',\
	"TRAINER_BATTLE3"='Music/Final Fantasy IV - Battle Theme.mid',\
	"TRAINER_BATTLE4"='Music/tk3jin.mid',\
	"TRAINER_BATTLE5"='Music/Syphon_Filter_Freedom_Memorial_Girdeux_DW.mid',\
	"TRAINER_BATTLE6"='Music/FM-CoaxialTown-X.mid',\
	"TRAINER_BATTLE7"='Music/The_New_Age_Retro_Hippy.mid',\
	//"TRAINER_BATTLE8"='Music/24 - The Decisive Battle.wma',\*/
	/*"ROCKET_BATTLE"='Music/13_-_slasher_zero_(zero) arranged.wma',\
	"ROCKET_BATTLE2"='Music/20-0.wma',\
	"ROCKET_BATTLE3"='Music/Infections.wma',\
	"ROCKET_BATTLE4"='Music/Somethings Wrong.wma',\*/
	"ROCKET_LEADER_BATTLE"='Music/Trashhead.mid',\
	"ROCKET_LEADER_LAST_BATTLE"='Music/nakatsuru-hellfire.mid',\
	"SAD_TRAINER_BATTLE"='Music/ff10-2_Nightmare_of_a_Cave.mid',\
	/*"NERD_TRAINER_BATTLE"='Music/17 - Mechanical Bless (Mid Boss Stage).wma',\*/
	"GYM_BATTLE"='Music/Gym Battle.mid',\
	"GYM_BATTLE2"='Music/4-15 - Seymour_Battle.mid',\
	"GYM_BATTLE3"='Music/1-20 Still More Fighitng Xg.mid',\
	"GYM_BATTLE4"='Music/Tears.mid',\
	"GYM_BATTLE5"='Music/Control_Crisis.mid',\
	"GYM_BATTLE6"='Music/KOFKyoYuri.mid',\
	"GYM_BATTLE7"='Music/Tears.mid',\
	"GYM_BATTLE8"='Music/ffxiii_flash.mid',\
	"CHAMPION_BATTLE"='Music/Champion Battle.mid',\
	/*"CHAMPION2_BATTLE"='Music/80 - Challenge.wma',\
	"FINAL_BATTLE"='Music/fightwithseymour.wma',\*/
	"WILD_BATTLE"='Music/Wild Battle.mid',\
	"WEIRD_WILD_BATTLE"='Music/Gameboy_Pokemon_Traine_4584.mid',\

	"GYM"='Music/Desert_Requim.mid',\
	"GYM2"='Music/dungeon.mid',\
	"GYM3"='Music/ffactory1.mid',\
	"GYM4"='Music/Wreckage of the Mad Experiment.mid',\
	"GYM5"='Music/taamuruins.mid',\
	"GYM6"='Music/troupe.mid',\
	"GYM7"='Music/z64fount.mid',\
	"GYM8"='Music/Desert_Requim.mid',\
	"POKEMON_CENTER"='Music/Pokemon Center.mid',\
	"CAVE"='Music/GSC_Cave.mid',\
	"LAVA"='Music/DKC2_Lava.mid',\
	"ICE"='Music/dkc_ice_cave.mid',\

	"WILD_BATTLE_VICTORY"='Music/Wild Battle Victory.mid',\
	"TRAINER_BATTLE_VICTORY"='Music/Trainer Battle Victory.mid',\
	"GYM_BATTLE_VICTORY"='Music/Gym Battle Victory.mid',\

	"WILD_POKEMON_CAUGHT"='Music/Wild Pokemon Caught.mid',\
	"LEVEL_UP"='Music/Level Up.wav',\
	"TITLE_SCREEN"='Music/Title Screen.mid',\
	"BADGE"='Music/Recieving Badge.mid',\
	"BICYCLE"='Music/Bicycle.mid',\
	"FOLLOW_ME"='Music/Follow Me.mid',\
	"EVOLUTION"='Music/Evolution.mid',\
	"ACHIEVEMENT"='Music/Achievement.mid',\

	"TOWN_SONG_1_INTRO"='Music/Intros/Town 1 Intro.mid',\
	"ROUTE_SONG_1_INTRO"='Music/Intros/Route Song 1 Intro.mid',\
	"EVOLUTION_INTRO"='Music/Intros/Evolution Intro.mid')

mob/Player/proc/Check_Audio(File)
	src<<sound(Audio[File+"_INTRO"],channel=2)
	src<<sound(Audio[File],1,channel=2,wait=1)