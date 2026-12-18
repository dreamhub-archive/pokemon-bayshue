var/list/egg_groups = list("bug"=list(10,11,12,13,14,15,46,47,48,49,123,127,165,166,167,168,204,205,207,212,213,214,265,266,267,268,269,283,284,290,291,313,314,328,329,330),\
						"dragon"=list(4,5,6,23,24,116,117,129,130,147,148,149,230,252,253,254,333,334,336,349,350,371,372,373),\
						 "fairy"=list(25,26,35,36,39,40,113,176,183,184,187,188,189,209,210,242,285,286,300,301,303,311,312,315,351,361,362),\
						"flying"=list(16,17,18,21,22,41,42,83,84,85,142,163,164,169,176,177,178,198,227,276,277,278,279,333,334),\
						"ground"=list(19,20,23,24,25,26,27,28,29,32,33,34,37,38,50,51,52,53,54,55,56,57,58,59,77,78,83,86,87,111,112,128,133,134,135,136,155,156,157,161,162,179,180,181,190,194,195,196,197,203,206,209,210,215,216,217,220,221,225,228,229,231,232,235,241,255,256,257,261,262,263,264,273,274,275,287,288,289,293,294,295,300,301,303,309,310,320,321,322,323,324,325,326,327,335,336,352,359,363,364,365),\
				    "humanshape"=list(63,64,65,66,67,68,96,97,106,107,122,124,125,126,237,296,297,302,307,308,313,314,327,331,332),\
				   "inderminate"=list(88,89,92,93,94,109,110,200,202,318,219,280,281,282,316,317,351,353,354,355,356,358),\
				       "mineral"=list(74,75,76,95,185,208,299,361,362),\
				       "monster"=list(1,2,3,4,5,6,7,8,9,29,32,33,34,79,80,104,105,108,11,112,115,131,143,152,153,154,158,159,160,179,180,181,199,246,247,248,252,253,254,258,259,260,293,294,295,304,305,306,357),\
				         "plant"=list(1,2,3,43,44,45,46,47,69,70,71,102,103,114,152,153,154,182,187,188,189,191,192,270,271,272,273,274,275,285,286,315,331,332,357),\
				        "water1"=list(7,8,9,54,55,60,61,62,79,80,86,87,116,117,118,119,131,138,139,140,141,147,148,149,158,159,160,183,184,186,194,195,199,222,225,226,230,258,259,260,270,271,272,278,279,283,284,341,342,349,350,363,364,365,366,367,368),\
				        "water2"=list(118,119,129,130,170,171,211,223,224,318,319,320,321,339,340,369,370),\
				        "water3"=list(72,73,90,91,138,139,140,141,222,341,342,345,346,347,348))


//Not going to give eggs. Just give the baby
//Need to set egg groups
//Plus Ditto breeding

//CAN'T breed with Ditto or at all:
/*
Nidorina, Nidoqueen --
Articuno, Zapdos, Moltres --
Mew, Mewtwo --
Unown --
Suicune, Entei, Raikou --
Celebi --
All below Metagross
Regirock, Regice, Registeel
Latias, Latios, Kyogre, Groudon, Rayquaza, Jirachi, Deoxys
The "baby" pokemon can't breed either
Smoochum, Elekid, Pichu, Magby, Wynaut, Azurill, Cleffa, Igglybuff, Tyrogue
Ditto can't breed with Ditto either
*/

//Only breed with Ditto-->Shedinja
//Babys is lowest evo of mother otherwise father if + ditto
//Just accept two pokemon and determine if they will breed
proc/display(list/L)
	world << "Length = [L.len]"
	for(var/X in L)
		world << X

mob/proc/breed_test()
	//Can't breed if father def DV = mother def DV && father spec DV = mother spec DV
	//Or if abs(FspecDV - MspecDV) == 8
	//Baby start moves + moves they learn up to level 5
	//Moves common to both parents
	//If baby learns them from level up, add them
	//Check father's moves, if TM and HM and baby gets it, add that
	var/mob/pokemon/mother
	var/mob/pokemon/father
	var/mob/pokemon/baby
	var/list/new_moves
	var/mob/player/P = src

	var/mob/pokemon/one = P.pokemon[1]
	var/mob/pokemon/two = P.pokemon[2]
	//Need to check the egg groups if not ditto
	if(one.pname == "DITTO" || two.pname == "DITTO")
		//Ditto related stuff
		if(one.pname == "DITTO" && two.pname == "DITTO")
			src << "Two Dittos can't breed"
			return
		if(one.pname == "DITTO" && !two.lowevo)
			src << "[two] can't breed"
			return
		if(two.pname == "DITTO" && !one.lowevo)
			src << "[one] can't breed"
			return


		//Ditto can breed with this
		//Need to make sure we calc on the correct stuff
		if(one.pname == "DITTO" && two.gender == FEMALE)
			mother = two
			father = one
		else if(one.pname == "DITTO" && two.gender == MALE)
			mother = one
			father = two
		else if(one.pname == "DITTO" && two.gender == NEUTER)
			mother = one
			father = two

		if(two.pname == "DITTO" && one.gender == FEMALE)
			mother = one
			father = two
		else if(two.pname == "DITTO" && one.gender == MALE)
			mother = two
			father = one
		else if(two.pname == "DITTO" && one.gender == NEUTER)
			mother = two
			father = one
	else
		//Not two dittos
		if(!one.lowevo)
			src << "[one] can't breed."
			return
		if(!two.lowevo)
			src << "two can't breed"
			return

		if(one.gender == two.gender)
			src << "They must be off opposite gender"
			return
		if(one.gender == NEUTER && two.gender != NEUTER)
			src << "Need a male and female"
			return
		if(two.gender == NEUTER && one.gender != NEUTER)
			src << "Need a male and female"
			return

		//Check the egg groups
		var/can_breed = 0
		var/onenum = text2num(one.number)
		var/twonum = text2num(two.number)
		for(var/group in egg_groups)
			var/list/pokes = egg_groups[group]
			if((onenum in pokes) && (twonum in pokes))
				can_breed = 1
				break
		if(!can_breed)
			src << "[one] and [two] can't breed. Not the same egg group."
			return
		if(one.gender == FEMALE)
			mother = one
			father = two
		else
			mother = two
			father = one

	world << "Mother = [mother]"
	world << "Father = [father]"
	var/low
	if(mother.pname == "DITTO")
		low = father.lowevo
	else
		low = mother.lowevo

	baby = set_pokemon(low,5)
	new_moves = baby.start_moves


	//Common moves
	for(var/obj/attack/A in father.moves)
		if((locate(A.type) in mother.moves) && !("[A.type]" in new_moves))
			new_moves += "[A.type]"


	//Egg moves

	for(var/obj/attack/A in father.moves)
		if("[A.type]" in baby.egg_moves)
			new_moves += "[A.type]"

	//TM/HMs

	for(var/obj/attack/A in father.moves)
		if(!A.tmnumber && !A.hmnumber)continue
		if(A.tmnumber)
			if((baby.pname in global.TM[A.tmnumber]) && !("[A.type]" in new_moves))
				new_moves += "[A.type]"
		if(A.hmnumber)
			if((baby.pname in global.HM[A.hmnumber]) && !("[A.type]" in new_moves))
				new_moves += "[A.type]"
	if(new_moves.len > 4)
		new_moves.Cut(1,new_moves.len-3)
	//DVs
	//Stats
	//If baby is female, stats come from father
	//If male, stats from mother
	//If a parent is Ditto, stats from there

	//F5FB
	//I think this is correct
	var/X = rand(0,255)
	var/Y = rand(0,255)
	var/At = (X&240)>>4
	var/def
	if(father.pname == "DITTO")
		def = father.defense_DV
	else if(mother.pname == "DITTO")
		def = mother.defense_DV
	else
		def= (baby.gender == MALE)?(mother.defense_DV):(father.defense_DV)
	var/spe = (Y&240)>>4
	var/opt1
	var/opt2
	if(father.pname == "DITTO")
		opt1 = father.special_att_DV
		var/off = (father.special_att_DV < 8)?(8):(-8)
		opt2 = father.special_att_DV + off
	else if(mother.pname == "DITTO")
		opt1 = mother.special_att_DV
		var/off = (mother.special_att_DV < 8)?(8):(-8)
		opt2 = mother.special_att_DV + off
	else
		opt1 = (baby.gender == MALE)?(mother.special_att_DV):(father.special_att_DV)
		var/off = (opt1 < 8)?(8):(-8)
		opt2 = opt1 + off
	var/spec = pick(opt1,opt2)
	var/HP = 0
	HP = (spec&1)+((spe&1)<<1)+((def&1)<<2)+((At&1)<<3)
	world << "Attack [At]"
	world << "Defense [def]"
	world << "Speed [spe]"
	world << "Special [spec]"
	world << "HP [HP]"
	baby.attack_DV = At
	baby.defense_DV = def
	baby.speed_DV = spe
	baby.special_att_DV = spec
	baby.HP_DV = HP
	baby.compute_stats()
	baby.moves.Cut()
	world << "NEW FINAL LISTING"
	display(new_moves)
	for(var/move in new_moves)
		baby.moves += new move

	//Finalize and add to party
	//Set some info
	baby.id = P.id
	P.pokemon += baby
proc/random_team()
	var/list/poke = list()
	/*poke += set_pokemon("lugia",100)
	poke += set_pokemon(pick(bug),100)
	poke += set_pokemon("jirachi",100)
	poke += set_pokemon(pick(water),100)
	poke += set_pokemon(pick(ground),100)
	poke += set_pokemon(pick(fire),100)
	return poke*/
	switch(rand(1,20))
		if(1)//
			poke += set_pokemon(pick(electric),10)
			poke += set_pokemon(pick(bug),10)
			poke += set_pokemon(pick(psychic),10)
			poke += set_pokemon(pick(water),10)
			poke += set_pokemon(pick(ground),10)
			poke += set_pokemon(pick(fire),10)
		if(2)//
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(fire),100)
		if(3)//
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(fire),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(electric),100)
		if(4)//
			poke += set_pokemon(pick(bug),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(fire),100)
		if(5)//
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(fire),100)
		if(6)//
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(fire),100)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(grass),100)
		if(7)//
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(psychic),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(fire),100)
		if(8)//
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(fire),100)
		if(9)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(fire),100)
		if(10)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(bug),100)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(fire),100)
		if(11)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(fire),100)
		if(12)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(electric),100)
		if(13)
			poke += set_pokemon(pick(psychic),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(fire),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(ice),100)
		if(14)
			poke += set_pokemon(pick(bug),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(poison),100)
		if(15)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(bug),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ice),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(fire),100)
		if(16)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(fire),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(ghost+dark),100)
		if(17)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(ice),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(bug),100)
			poke += set_pokemon(pick(normal),100)
		if(18)
			poke += set_pokemon(pick(dark+ghost),100)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(water),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(fire),100)

		if(19)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(grass),100)
			poke += set_pokemon(pick(fire),100)
			poke += set_pokemon(pick(bug),100)
			poke += set_pokemon(pick(fighting),100)
			poke += set_pokemon(pick(water),100)

		if(20)
			poke += set_pokemon(pick(electric),100)
			poke += set_pokemon(pick(normal),100)
			poke += set_pokemon(pick(dark+ghost),100)
			poke += set_pokemon(pick(flying),100)
			poke += set_pokemon(pick(ground),100)
			poke += set_pokemon(pick(psychic),100)
	return poke
var/list/grass = list("venusaur","meganium","sceptile","vileplume","bellossom","victreebel","tangela","jumpluff","sunflora","shiftry","breloom","roselia","cacturne","cradily","tropius")
var/list/fire = list("charizard","typhlosion","blaziken","ninetales","arcanine","rapidash","magmar","flareon","magcargo","houndoom","torkoal","ho-oh","entei","moltres")
var/list/water = list("blastoise","feraligatr","swampert","golduck","politoed","poliwrath","tentacruel","slowbro","slowking","dewgong","cloyster","kingler","kingdra","seaking","starmie","gyarados","lapras","vaporeon","omastar","kabutops","lanturn","azumarill","quagsire","qwilfish","corsola","octillery","mantine","ludicolo","sharpedo","wailord","whiscash","crawdaunt","milotic","walrein","huntail","gorebyss","relicanth","luvdisc","suicune")
//Ground+rock
var/list/ground = list("sandslash","nidoqueen","nidoking","dugtrio","golem","steelix","marowak","rhydon","sudowoodo","gligar","shuckle","piloswine","donphan","nosepass","mawile","aggron","camerupt","flygon","lunatone","solrock","claydol","regirock","registeel","tyranitar")
var/list/psychic = list("alakazam","hypno","exeggutor","mrmime","jynx","espeon","wobbuffet","girafarig","gardevoir","medicham","grumpig","chimecho","metagross")
var/list/normal = list("raticate","clefable","wigglytuff","persian","lickitung","blissey","kangaskhan","tauros","ditto","porygon2","snorlax","furret","aipom","dunsparce","stantler","granbull","ursaring","miltank","linoone","slaking","exploud","delcatty","spinda","zangoose","castform","kecleon")
var/list/flying = list("pidgeot","fearow","crobat","farfetchd","dodrio","aerodactyl","noctowl","togetic","xatu","murkrow","delibird","skarmory","swellow","pelipper","altaria","salamence","dragonite","lugia","articuno")
var/list/bug = list("butterfree","beedrill","dustox","beautifly","parasect","venomoth","scizor","pinsir","ledian","ariados","yanma","forretress","heracross","masquerain","ninjask","shedinja","volbeat","illumise","armaldo")
var/list/poison = list("arbok","muk","weezing","swalot","seviper")
var/list/ice = list("glalie","regice")
var/list/dark = list("umbreon","sneasel","mightyena","sableye","absol")
var/list/ghost = list("gengar","misdreavus","banette","dusclops")
var/list/electric = list("raichu","magneton","electrode","electabuzz","jolteon","ampharos","manectric","plusle","minun","raikou","zapdos")
var/list/fighting = list("primeape","machamp","hitmonlee","hitmonchan","hitmontop","hariyama")