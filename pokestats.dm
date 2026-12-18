#define	NORMAL		1
#define	FIGHTING	2
#define	FLYING		3
#define	POISON		4
#define	GROUND		5
#define	ROCK		6
#define	BUG			7
#define	GHOST		8
#define	STEEL		9
#define	FIRE		10
#define	WATER		11
#define	GRASS		12
#define	ELECTRIC	13
#define	PSYCHIC		14
#define	ICE			15
#define	DRAGON		16
#define	DARK		17
#define	UNKNOWN		18
/*SOUNDPROOF PREVENTS:
Frees Pokemon from Grasswhistle, Growl, Heal Bell, Hyper Voice, Metal Sound,
      Perish Song, Roar, Screech, Sing, Snore, Supersonic, and Uproar
*/

proc
	//Will return a pokemon from a specific generation
	//Gonna need some movesets for testing
	get_rb(_name,_level)
		var/mob/pokemon/P = new
		switch(_name)
			if("bulbasaur")
				P.stats = params2list("HP=45&attack=49&defense=49&speed=45&spec_att=65&spec_def=65&base_exp=64")
				P.name = "BULBASAUR"
				P.learned_moves = list("7"="/obj/attack/leech_seed","10"="/obj/attack/vine_whip","15"="/obj/attack/poisonpowder*/obj/attack/sleep_powder","20"="/obj/attack/razor_leaf","25"="/obj/attack/sweet_scent","32"="/obj/attack/growth","39"="/obj/attack/synthesis","46"="/obj/attack/solarbeam")
				P.egg_moves = list("/obj/attack/grasswhistle","/obj/attack/charm", "/obj/attack/curse","/obj/attack/safeguard", "/obj/attack/light_screen", "/obj/attack/skull_bash", "/obj/attack/magical_leaf", "/obj/attack/petal_dance")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/growl)
				P.type1 = GRASS
				P.type2 = POISON
				P.level = 5
				P.which_icon = 9
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 0
				P.evo = "ivysaur"
				P.evolevel = 16
				P.bicon = "iconsb/9.dmi"
				P.number = "001"
				P.growth = "Para"
				P.lowevo = "bulbasaur"
				//P.moves = newlist(/obj/attack/toxic,/obj/attack/sludge_bomb,/obj/attack/safeguard,/obj/attack/magical_leaf)
				P.ability = "Overgrow"

				//Calc stats at end
			if("ivysaur")
				P.stats = params2list("HP=60&attack=62&defense=63&speed=60&spec_att=80&spec_def=80&base_exp=141")
				P.name = "IVYSAUR"
				P.learned_moves = list("7"="/obj/attack/leech_seed","10"="/obj/attack/vine_whip","15"="/obj/attack/poisonpowder*/obj/attack/sleep_powder","22"="/obj/attack/razor_leaf","29"="/obj/attack/sweet_scent","38"="/obj/attack/growth","47"="/obj/attack/synthesis","56"="/obj/attack/solarbeam")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/growl,/obj/attack/leech_seed)
				P.type1 = GRASS
				P.type2 = POISON
				P.which_icon = 9
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 6
				P.evo = "venusaur"
				P.evolevel = 32
				P.bicon = "iconsb/9.dmi"
				P.boff = 7
				P.number = "002"
				P.growth = "Para"
				P.lowevo = "bulbasaur"
			//	P.moves = newlist(/obj/attack/leech_seed,/obj/attack/toxic,/obj/attack/body_slam,/obj/attack/petal_dance)
				P.ability = "Overgrow"


			if("venusaur")
				P.stats = params2list("HP=80&attack=82&defense=83&speed=80&spec_att=100&spec_def=100&base_exp=208")
				P.learned_moves = list("7"="/obj/attack/leech_seed","10"="/obj/attack/vine_whip","15"="/obj/attack/poisonpowder*/obj/attack/sleep_powder","22"="/obj/attack/razor_leaf","29"="/obj/attack/sweet_scent","41"="/obj/attack/growth","53"="/obj/attack/synthesis","65"="/obj/attack/solarbeam")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/leech_seed","/obj/attack/vine_whip")
				P.type1 = GRASS
				P.type2 = POISON
				P.which_icon = 9
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/9.dmi"
				P.boff = 14
				P.number = "003"
				P.growth = "Para"
				P.lowevo = "bulbasaur"
				P.moves = newlist(/obj/attack/leech_seed,/obj/attack/sunny_day,/obj/attack/substitute,/obj/attack/solarbeam)
				P.ability = "Overgrow"
				//01  23  45   67
				//0   4   8    12

			if("charmander")
				P.stats = params2list("HP=39&attack=52&defense=43&speed=65&spec_att=60&spec_def=50&base_exp=65")
				P.learned_moves = list("7"="/obj/attack/ember","9"="/obj/attack/metal_claw","18"="/obj/attack/smokescreen","27"="/obj/attack/scary_face","34"="/obj/attack/flamethrower","36"="/obj/attack/wing_attack","44"="/obj/attack/slash","54"="/obj/attack/dragon_rage","64"="/obj/attack/fire_spin")
				P.egg_moves = list("/obj/attack/dragon_dance","/obj/attack/rock_slide", "/obj/attack/bite", "/obj/attack/outrage", "/obj/attack/ancientpower", "/obj/attack/swords_dance", "/obj/attack/beat_up")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/growl)
				P.start_moves = list("/obj/attack/scratch","/obj/attack/growl")
				P.type1 = FIRE
				P.type2 = null
				P.level = 5
				P.which_icon = 8
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 0
				P.evo = "charmeleon"
				P.evolevel = 16
				P.bicon = "iconsb/8.dmi"
				P.number = "004"
				P.growth = "Para"
				P.lowevo = "charmander"
			//	P.moves = newlist(/obj/attack/iron_tail,/obj/attack/dragon_dance,/obj/attack/outrage,/obj/attack/fire_blast)
				P.ability = "Blaze"

			if("charmeleon")
				P.stats = params2list("HP=58&attack=64&defense=58&speed=80&spec_att=90&spec_def=65&base_exp=142")
				P.learned_moves = list("7"="/obj/attack/ember","13"="/obj/attack/metal_claw","20"="/obj/attack/smokescreen","27"="/obj/attack/scary_face","34"="/obj/attack/flamethrower","36"="/obj/attack/wing_attack","44"="/obj/attack/slash","54"="/obj/attack/dragon_rage","64"="/obj/attack/fire_spin")
				P.moves = newlist("/obj/attack/scratch","/obj/attack/growl","/obj/attack/ember")
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 8
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 6
				P.evo = "charizard"
				P.evolevel = 36
				P.bicon = "iconsb/8.dmi"
				P.boff = 7
				P.number = "005"
				P.growth = "Para"
				P.lowevo = "charmander"
			//	P.moves = newlist(/obj/attack/sunny_day,/obj/attack/ancientpower,/obj/attack/fire_punch,/obj/attack/dragon_claw)
				P.ability = "Blaze"

			if("charizard")
				P.stats = params2list("HP=78&attack=84&defense=78&speed=100&spec_att=109&spec_def=85&base_exp=209")
				P.learned_moves = list("7"="/obj/attack/ember","13"="/obj/attack/metal_claw","20"="/obj/attack/smokescreen","27"="/obj/attack/scary_face","34"="/obj/attack/flamethrower","36"="/obj/attack/wing_attack","44"="/obj/attack/slash","54"="/obj/attack/dragon_rage","64"="/obj/attack/fire_spin")
				P.moves = newlist("/obj/attack/scratch","/obj/attack/growl","/obj/attack/ember","/obj/attack/smokescreen")
				P.type1 = FIRE
				P.type2 = FLYING
				P.which_icon = 11
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/8.dmi"
				P.boff = 14
				P.number = "006"
				P.growth = "Para"
				P.lowevo = "charmander"
			//	P.moves = newlist(/obj/attack/belly_drum,/obj/attack/rock_slide,/obj/attack/flamethrower,/obj/attack/aerial_ace)
				P.ability = "Blaze"


			if("squirtle")
				P.stats = params2list("HP=44&attack=48&defense=65&speed=43&spec_att=43&spec_def=50&base_exp=66")
				P.learned_moves = list("7"="/obj/attack/bubble","10"="/obj/attack/withdraw","13"="/obj/attack/water_gun","18"="/obj/attack/bite","23"="/obj/attack/rapid_spin","28"="/obj/attack/protect","33"="/obj/attack/rain_dance","40"="/obj/attack/skull_bash","47"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/flail", "/obj/attack/mist", "/obj/attack/mud_sport", "/obj/attack/foresight", "/obj/attack/mirror_coat", "/obj/attack/refresh", "/obj/attack/yawn")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip)
				P.type1 = WATER
				P.type2 = null
				P.level = 5
				P.which_icon = 7
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 0
				P.evo = "wartortle"
				P.evolevel = 16
				P.bicon = "iconsb/7.dmi"
				P.number = "007"
				P.growth = "Para"
				P.lowevo = "squirtle"
			//	P.moves = newlist(/obj/attack/bite,/obj/attack/mud_sport,/obj/attack/mist,/obj/attack/waterfall)
				P.ability = "Torrent"

			if("wartortle")
				P.stats = params2list("HP=59&attack=63&defense=80&speed=58&spec_att=65&spec_def=80&base_exp=143")
				P.learned_moves = list("7"="/obj/attack/bubble","10"="/obj/attack/withdraw","13"="/obj/attack/water_gun","19"="/obj/attack/bite","25"="/obj/attack/rapid_spin","31"="/obj/attack/protect","37"="/obj/attack/rain_dance","45"="/obj/attack/skull_bash","53"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/tail_whip","/obj/attack/bubble")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 7
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 6
				P.evo = "blastoise"
				P.evolevel = 36
				P.bicon = "iconsb/7.dmi"
				P.boff = 7
				P.number = "008"
				P.growth = "Para"
				P.lowevo = "squirtle"
				P.moves = newlist(/obj/attack/blizzard,/obj/attack/mirror_coat,/obj/attack/refresh,/obj/attack/hydro_pump)
				P.ability = "Torrent"

			if("blastoise")
				P.stats = params2list("HP=79&attack=83&defense=100&speed=78&spec_att=85&spec_def=105&base_exp=210")
				P.learned_moves = list("7"="/obj/attack/bubble","10"="/obj/attack/withdraw","13"="/obj/attack/water_gun","19"="/obj/attack/bite","25"="/obj/attack/rapid_spin","31"="/obj/attack/protect","42"="/obj/attack/rain_dance","55"="/obj/attack/skull_bash","68"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/tail_whip","/obj/attack/bubble","/obj/attack/withdraw")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 7
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/7.dmi"
				P.boff = 14
				P.number = "009"
				P.growth = "Para"
				P.lowevo = "squirtle"
				P.moves = newlist(/obj/attack/skull_bash,/obj/attack/earthquake,/obj/attack/ice_beam,/obj/attack/surf)
				P.ability = "Torrent"

			if("caterpie")
				P.stats = params2list("HP=45&attack=30&defense=35&speed=45&spec_att=20&spec_def=20&base_exp=53")
				P.learned_moves = list()
				P.moves = newlist(/obj/attack/tackle,/obj/attack/string_shot)
				P.egg_moves = list()
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 0
				P.evo = "metapod"
				P.evolevel = 16
				P.bicon = "iconsb/6.dmi"
				P.number = "010"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "caterpie"
				P.ability = "Shield Dust"

			if("metapod")
				P.stats = params2list("HP=50&attack=20&defense=55&speed=20&spec_att=25&spec_def=25&base_exp=72")
				P.learned_moves = list()
				P.moves = list(/obj/attack/tackle,/obj/attack/harden)
				P.type1 = BUG
				P.type2 = null
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 6
				P.evo = "butterfree"
				P.evolevel = 7
				P.bicon = "iconsb/6.dmi"
				P.boff = 7
				P.number = "011"
				P.rareness = 120
				P.growth = "Med"
				P.lowevo = "caterpie"
				P.ability = "Shed Skin"

			if("butterfree")
				P.stats = params2list("HP=60&attack=45&defense=50&speed=70&spec_att=80&spec_def=80&base_exp=160")
				P.learned_moves = list("10"="/obj/attack/confusion","13"="/obj/attack/poisonpowder","14"="/obj/attack/stun_spore","15"="/obj/attack/sleep_powder","18"="/obj/attack/supersonic","23"="/obj/attack/whirlwind","28"="/obj/attack/gust","34"="/obj/attack/psybeam","40"="/obj/attack/safeguard","47"="/obj/attack/silver_wind")
				P.moves = newlist(/obj/attack/confusion)
				P.type1 = BUG
				P.type2 = FLYING
				P.which_icon = 5
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/6.dmi"
				P.boff = 14
				P.number = "012"
				P.growth = "Med"
				P.lowevo = "caterpie"
			//	P.moves = newlist(/obj/attack/safeguard,/obj/attack/silver_wind,/obj/attack/sleep_powder,/obj/attack/psychic)
				P.ability = "Compundeyes"

			if("weedle")
				P.stats = params2list("HP=45&attack=35&defense=30&speed=50&spec_att=20&spec_def=20&base_exp=52")
				P.learned_moves = list()
				P.egg_moves = list()
				P.start_moves = newlist(/obj/attack/poison_sting,/obj/attack/string_shot)
				P.type1 = BUG
				P.type2 = POISON
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 18
				P.evo = "kakuna"
				P.evolevel = 16
				P.bicon = "iconsb/14.dmi"
				P.boff = 91
				P.number = "013"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "weedle"
				P.moves = newlist(/obj/attack/poison_sting,/obj/attack/string_shot)
				P.ability = "Shield Dust"


			if("kakuna")
				P.stats = params2list("HP=45&attack=25&defense=50&speed=35&spec_att=25&spec_def=25&base_exp=71")
				P.learned_moves = list()
				P.moves = newlist(/obj/attack/tackle,/obj/attack/harden)
				P.type1 = BUG
				P.type2 = POISON
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 24
				P.evo = "beedrill"
				P.evolevel = 7
				P.bicon = "iconsb/14.dmi"
				P.boff = 98
				P.number = "014"
				P.rareness = 120
				P.growth = "Med"
				P.lowevo = "weedle"
				P.ability = "Shed Skin"

			if("beedrill")
				P.stats = params2list("HP=65&attack=80&defense=40&speed=75&spec_att=45&spec_def=80&base_exp=159")
				P.learned_moves = list("10"="/obj/attack/fury_attack","15"="/obj/attack/focus_energy","20"="/obj/attack/twineedle","25"="/obj/attack/rage","30"="/obj/attack/pursuit","35"="/obj/attack/pin_missile","40"="/obj/attack/agility","45"="/obj/attack/endeavor")
				P.moves = newlist(/obj/attack/fury_attack)
				P.type1 = BUG
				P.type2 = POISON
				P.which_icon = 18
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/14.dmi"
				P.boff = 105
				P.number = "015"
				P.growth = "Med"
				P.lowevo = "weedle"
			//	P.moves = newlist(/obj/attack/endeavor,/obj/attack/aerial_ace,/obj/attack/brick_break,/obj/attack/sludge_bomb)
				P.ability = "Swarm"

			if("pidgey")
				P.stats = params2list("HP=40&attack=45&defense=40&speed=56&spec_att=35&spec_def=35&base_exp=55")
				P.learned_moves = list("6"="/obj/attack/sand_attack","9"="/obj/attack/gust","13"="/obj/attack/quick_attack","19"="/obj/attack/whirlwind","25"="/obj/attack/wing_attack","31"="/obj/attack/featherdance","39"="/obj/attack/agility","47"="/obj/attack/mirror_move")
				P.egg_moves = list("/obj/attack/pursuit", "/obj/attack/faint_attack", "/obj/attack/foresight", "/obj/attack/steel_wing", "/obj/attack/air_cutter")
				P.moves = newlist(/obj/attack/tackle)
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 0
				P.evo = "pidgeotto"
				P.bicon = "iconsb/10.dmi"
				P.number = "016"
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "pidgey"
			//	P.moves = newlist(/obj/attack/whirlwind,/obj/attack/aerial_ace,/obj/attack/mirror_move,/obj/attack/wing_attack)
				P.ability = "Keen Eye"

			if("pidgeotto")
				P.stats = params2list("HP=63&attack=60&defense=55&speed=71&spec_att=50&spec_def=50&base_exp=113")
				P.learned_moves = list("5"="/obj/attack/sand_attack","9"="/obj/attack/gust","13"="/obj/attack/quick_attack","20"="/obj/attack/whirlwind","27"="/obj/attack/wing_attack","34"="/obj/attack/featherdance","43"="/obj/attack/agility","52"="/obj/attack/mirror_move")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/sand_attack,/obj/attack/gust)
				P.type1 = NORMAL
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 6
				P.evo = "pidgeot"
				P.evolevel = 18
				P.bicon = "iconsb/10.dmi"
				P.boff = 7
				P.number = "017"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "pidgey"
			//	P.moves = newlist(/obj/attack/protect,/obj/attack/toxic,/obj/attack/air_cutter,/obj/attack/sand_attack)
				P.ability = "Keen Eye"

			if("pidgeot")
				P.stats = params2list("HP=83&attack=80&defense=75&speed=91&spec_att=70&spec_def=70&base_exp=172")
				P.learned_moves = list("5"="/obj/attack/sand_attack","9"="/obj/attack/gust","13"="/obj/attack/quick_attack","20"="/obj/attack/whirlwind","27"="/obj/attack/wing_attack","34"="/obj/attack/featherdance","48"="/obj/attack/agility","62"="/obj/attack/mirror_move")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/sand_attack,/obj/attack/gust,/obj/attack/quick_attack)
				P.type1 = NORMAL
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 12
				P.evolevel = 36
				P.bicon = "iconsb/10.dmi"
				P.boff = 14
				P.number = "018"
				P.growth = "Para"
				P.lowevo = "pidgey"
			//	P.moves = newlist(/obj/attack/steel_wing,/obj/attack/wing_attack,/obj/attack/double_edge,/obj/attack/featherdance)
				P.ability = "Keen Eye"


			if("rattata")
				P.stats = params2list("HP=30&attack=56&defense=35&speed=72&spec_att=25&spec_def=35&base_exp=57")
				P.learned_moves = list("7"="/obj/attack/quick_attack","13"="/obj/attack/hyper_fang","20"="/obj/attack/focus_energy","27"="/obj/attack/pursuit","34"="/obj/attack/super_fang","41"="/obj/attack/endeavor")
				P.egg_moves = list("/obj/attack/swagger", "/obj/attack/uproar","/obj/attack/screech", "/obj/attack/counter", "/obj/attack/flame_wheel", "/obj/attack/bite", "/obj/attack/reversal", "/obj/attack/fury_swipes")
				P.start_moves = list(/obj/attack/tackle,/obj/attack/tail_whip)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 0
				P.evo = "raticate"
				P.evolevel = 20
				P.bicon = "iconsb/13.dmi"
				P.number = "019"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "rattata"
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip)
				P.ability = "Guts"

			if("raticate")
				P.stats = params2list("HP=55&attack=81&defense=60&speed=97&spec_att=50&spec_def=70&base_exp=116")
				P.learned_moves = list("7"="/obj/attack/quick_attack","13"="/obj/attack/hyper_fang","20"="/obj/attack/focus_energy","30"="/obj/attack/pursuit","40"="/obj/attack/super_fang","50"="/obj/attack/endeavor")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/quick_attack)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/13.dmi"
				P.boff = 7
				P.number = "020"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "rattata"
			//	P.moves = newlist(/obj/attack/tail_whip,/obj/attack/thunderbolt,/obj/attack/shadow_ball,/obj/attack/super_fang)
				P.ability = "Guts"
		//---
			if("spearow")
				P.stats = params2list("HP=40&attack=60&defense=30&speed=70&spec_att=31&spec_def=31&base_exp=58")
				P.learned_moves = list("7"="/obj/attack/leer","13"="/obj/attack/fury_attack","19"="/obj/attack/pursuit","31"="/obj/attack/mirror_move","37"="/obj/attack/drill_peck","43"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/scary_face", "/obj/attack/faint_attack", "/obj/attack/quick_attack", "/obj/attack/tri_attack", "/obj/attack/false_swipe", "/obj/attack/astonish", "/obj/attack/sky_attack")
				P.moves = newlist(/obj/attack/peck,/obj/attack/growl)
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 18
				P.evo = "fearow"
				P.evolevel = 20
				P.bicon = "iconsb/10.dmi"
				P.boff = 21
				P.number = "021"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "spearow"
				//P.moves = newlist(/obj/attack/mirror_move,/obj/attack/faint_attack,/obj/attack/toxic,/obj/attack/sky_attack)
				P.ability = "Keen Eye"

			if("fearow")
				P.stats = params2list("HP=65&attack=90&defense=65&speed=100&spec_att=61&spec_def=61&base_exp=162")
				P.learned_moves = list("7"="/obj/attack/leer","13"="/obj/attack/fury_attack","26"="/obj/attack/pursuit","32"="/obj/attack/mirror_move","40"="/obj/attack/drill_peck","47"="/obj/attack/agility")
				P.moves = newlist(/obj/attack/peck,/obj/attack/growl,/obj/attack/leer,/obj/attack/fury_attack)
				P.type1 = NORMAL
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/10.dmi"
				P.boff = 28
				P.number = "022"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "spearow"
			//	P.moves = newlist(/obj/attack/sand_attack,/obj/attack/astonish,/obj/attack/tri_attack,/obj/attack/drill_peck)
				P.ability = "Keen Eye"

			if("ekans")
				P.stats = params2list("HP=35&attack=60&defense=44&speed=55&spec_att=40&spec_def=54&base_exp=62")
				P.learned_moves = list("8"="/obj/attack/poison_sting","13"="/obj/attack/bite","20"="/obj/attack/glare","25"="/obj/attack/screech","32"="/obj/attack/acid","37"="/obj/attack/stockpile*/obj/attack/swallow*/obj/attack/spit_up","44"="/obj/attack/haze")
				P.egg_moves = list("/obj/attack/poison_fang","/obj/attack/spite", "/obj/attack/pursuit", "/obj/attack/slam", "/obj/attack/beat_up")
				P.moves = newlist(/obj/attack/wrap,/obj/attack/leer)
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 2
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 0
				P.evo = "arbok"
				P.evolevel = 22
				P.bicon = "iconsb/12.dmi"
				P.number = "023"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "ekans"
			//	P.moves = newlist(/obj/attack/screech,/obj/attack/glare,/obj/attack/earthquake,/obj/attack/poison_fang)
				P.ability = pick("Shed Skin","Intimidate")

			if("arbok")
				P.stats = params2list("HP=60&attack=85&defense=69&speed=80&spec_att=65&spec_def=79&base_exp=147")
				P.learned_moves = list("9"="/obj/attack/poison_sting","15"="/obj/attack/bite","25"="/obj/attack/glare","33"="/obj/attack/screech","38"="/obj/attack/acid","46"="/obj/attack/stockpile*/obj/attack/swallow*/obj/attack/spit_up","56"="/obj/attack/haze")
				P.moves = newlist(/obj/attack/wrap,/obj/attack/leer,/obj/attack/poison_sting,/obj/attack/bite)
				P.type1 = POISON
				P.type2 = null
				P.which_icon = 2
				P.pic_offset = 6
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/12.dmi"
				P.boff = 7
				P.number = "024"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "ekans"
			//	P.moves = newlist(/obj/attack/sand_attack,/obj/attack/bite,/obj/attack/earthquake,/obj/attack/sludge_bomb)
				P.ability = pick("Shed Skin","Intimidate")

			if("pikachu")
				P.stats = params2list("HP=35&attack=55&defense=30&speed=90&spec_att=50&spec_def=40&base_exp=82")
				P.learned_moves = list("6"="/obj/attack/tail_whip","8"="/obj/attack/thunder_wave","11"="/obj/attack/quick_attack","15"="/obj/attack/double_team","20"="/obj/attack/slam","26"="/obj/attack/thunderbolt","33"="/obj/attack/agility","41"="/obj/attack/thunder","50"="/obj/attack/light_screen")
				P.moves = newlist(/obj/attack/thundershock,/obj/attack/growl)
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 29
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 0
			//	P.stoneevo = TSTONE
				P.evolevel = 22
				P.evo = "raichu"
			//	P.evotype = "stone"
				P.bicon = "iconsb/16.dmi"
				P.number = "025"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "pichu"
			//	P.moves = newlist(/obj/attack/encore,/obj/attack/attract,/obj/attack/thunderbolt,/obj/attack/surf)
				P.ability = "Static"

			if("raichu")
				P.stats = params2list("HP=60&attack=90&defense=55&speed=100&spec_att=90&spec_def=80&base_exp=122")
				P.learned_moves = list("6"="/obj/attack/tail_whip","8"="/obj/attack/thunder_wave","11"="/obj/attack/quick_attack","15"="/obj/attack/double_team","20"="/obj/attack/slam","26"="/obj/attack/thunderbolt","33"="/obj/attack/agility","41"="/obj/attack/thunder","50"="/obj/attack/light_screen")
				P.moves = newlist(/obj/attack/thundershock,/obj/attack/tail_whip,/obj/attack/quick_attack,/obj/attack/thunderbolt)
				P.type1 = ELECTRIC
				P.type2 = null
				P.which_icon = 29
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/16.dmi"
				P.boff = 7
				P.number = "026"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "pichu"
			//	P.moves = newlist(/obj/attack/hidden_power,/obj/attack/rain_dance,/obj/attack/thunder,/obj/attack/thunder_wave)
				P.ability = "Static"

			if("pichu")
				P.stats = params2list("HP=20&attack=40&defense=15&speed=60&spec_att=35&spec_def=35&base_exp=42")
				P.learned_moves = list("6"="/obj/attack/tail_whip","8"="/obj/attack/thunder_wave","11"="/obj/attack/sweet_kiss")
				P.egg_moves = list("/obj/attack/charge","/obj/attack/encore", "/obj/attack/doubleslap", "/obj/attack/bide", "/obj/attack/reversal", "/obj/attack/present")
				P.moves = newlist(/obj/attack/thundershock,/obj/attack/charm)
				P.type1 = ELECTRIC
				P.type2 = null
				P.which_icon = 29
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 12
				P.evo = "pikachu"
				P.evotype = "happy"
				P.bicon = "iconsb/16.dmi"
				P.boff = 14
				P.number = "172"
				P.growth = "Med"
				P.rareness = 190
				P.ability = "Static"


			if("sandshrew")
				P.stats = params2list("HP=50&attack=75&defense=85&speed=40&spec_att=20&spec_def=30&base_exp=93")
				P.learned_moves = list("6"="/obj/attack/defense_curl","11"="/obj/attack/sand_attack","17"="/obj/attack/poison_sting","23"="/obj/attack/slash","30"="/obj/attack/swift","37"="/obj/attack/fury_swipes","45"="/obj/attack/sand_tomb","53"="/obj/attack/sandstorm")
				P.egg_moves = list("/obj/attack/rock_slide", "/obj/attack/swords_dance", "/obj/attack/crush_claw","/obj/attack/counter", "/obj/attack/rapid_spin", "/obj/attack/flail", "/obj/attack/safeguard")
				P.moves = newlist(/obj/attack/scratch)
				P.type1 = GROUND
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 0
				P.evo = "sandslash"
				P.evolevel = 22
				P.bicon = "iconsb/15.dmi"
				P.number = "027"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "sandshrew"
			//	P.moves = newlist(/obj/attack/focus_punch,/obj/attack/double_team,/obj/attack/crush_claw,/obj/attack/dig)
				P.ability = "Sand Veil"

			if("sandslash")
				P.stats = params2list("HP=75&attack=100&defense=110&speed=65&spec_att=45&spec_def=55&base_exp=163")
				P.learned_moves = list("6"="/obj/attack/defense_curl","11"="/obj/attack/sand_attack","17"="/obj/attack/poison_sting","24"="/obj/attack/slash","33"="/obj/attack/swift","42"="/obj/attack/fury_swipes","52"="/obj/attack/sand_tomb","62"="/obj/attack/sandstorm")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/defense_curl,/obj/attack/sand_attack)
				P.type1 = GROUND
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/15.dmi"
				P.boff = 7
				P.number = "028"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "sandshrew"
			//	P.moves = newlist(/obj/attack/slash,/obj/attack/sandstorm,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = "Sand Veil"

			if("nidoran^")
				P.stats = params2list("HP=55&attack=47&defense=52&speed=41&spec_att=40&spec_def=40&base_exp=59")
				P.learned_moves = list("8"="/obj/attack/tail_whip","12"="/obj/attack/double_kick","17"="/obj/attack/poison_sting","20"="/obj/attack/bite","23"="/obj/attack/helping_hand","30"="/obj/attack/fury_swipes","38"="/obj/attack/flatter","47"="/obj/attack/crunch")
				P.egg_moves = list("/obj/attack/charm", "/obj/attack/counter", "/obj/attack/disable", "/obj/attack/focus_energy", "/obj/attack/supersonic", "/obj/attack/beat_up","/obj/attack/take_down")
				P.moves = newlist(/obj/attack/growl,/obj/attack/scratch)
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 0
				P.evo = "nidorina"
				P.evolevel = 16
				P.bicon = "iconsb/1.dmi"
				P.boff = 21
				P.number = "029"
				P.rareness = 235
				P.growth = "Para"
				P.gender = FEMALE
				P.lowevo = "nidoran^"
				P.ability = "Poison Point"

			if("nidorina")
				P.stats = params2list("HP=70&attack=62&defense=67&speed=56&spec_att=55&spec_def=55&base_exp=117")
				P.learned_moves = list("8"="/obj/attack/tail_whip","12"="/obj/attack/double_kick","18"="/obj/attack/poison_sting","22"="/obj/attack/bite","26"="/obj/attack/helping_hand","34"="/obj/attack/fury_swipes","43"="/obj/attack/flatter","53"="/obj/attack/crunch")
				P.moves = newlist(/obj/attack/growl,/obj/attack/scratch,/obj/attack/double_kick,/obj/attack/tail_whip)
				P.type1 = POISON
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 6
			//	P.stoneevo = MSTONE
				P.evo = "nidoqueen"
				P.evolevel = 36
		//		P.evotype = "stone"
				P.bicon = "iconsb/1.dmi"
				P.boff = 28
				P.number = "030"
				P.rareness = 120
				P.growth = "Para"
				P.gender = FEMALE
				P.ability = "Poison Point"

			if("nidoqueen")
				P.stats = params2list("HP=90&attack=82&defense=87&speed=76&spec_att=75&spec_def=85&base_exp=194")
				P.learned_moves = list("22"="/obj/attack/body_slam","43"="/obj/attack/superpower")
				P.moves = newlist(/obj/attack/poison_sting,/obj/attack/scratch,/obj/attack/double_kick,/obj/attack/tail_whip)
				P.type1 = POISON
				P.type2 = GROUND
				P.which_icon = 30
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/1.dmi"
				P.boff = 35
				P.number = "031"
				P.growth = "Para"
				P.gender = FEMALE
			//	P.moves = newlist(/obj/attack/thunderbolt,/obj/attack/surf,/obj/attack/sludge_bomb,/obj/attack/earthquake)
				P.ability = "Poison Point"

			if("nidoran%")
				P.stats = params2list("HP=46&attack=57&defense=40&speed=50&spec_att=40&spec_def=40&base_exp=60")
				P.learned_moves = list("8"="/obj/attack/focus_energy","12"="/obj/attack/double_kick","17"="/obj/attack/poison_sting","20"="/obj/attack/horn_attack","23"="/obj/attack/helping_hand","30"="/obj/attack/fury_attack","38"="/obj/attack/flatter","47"="/obj/attack/horn_drill")
				P.egg_moves = list("/obj/attack/counter", "/obj/attack/disable", "/obj/attack/supersonic", "/obj/attack/charm", "/obj/attack/focus_energy", "/obj/attack/beat_up","/obj/attack/take_down")
				P.moves = newlist(/obj/attack/leer,/obj/attack/peck)
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 18
				P.evo = "nidorino"
				P.evolevel = 16
				P.bicon = "iconsb/1.dmi"
				P.number = "032"
				P.rareness = 235
				P.growth = "Para"
				P.gender = MALE
				P.lowevo = "nidoran%"
				P.ability = "Poison Point"

			if("nidorino")
				P.stats = params2list("HP=61&attack=72&defense=57&speed=65&spec_att=55&spec_def=55&base_exp=118")
				P.learned_moves = list("18"="/obj/attack/poison_sting","22"="/obj/attack/horn_attack","26"="/obj/attack/helping_hand","34"="/obj/attack/fury_attack","43"="/obj/attack/flatter","53"="/obj/attack/horn_drill")
				P.moves = newlist(/obj/attack/leer,/obj/attack/peck,/obj/attack/double_kick,/obj/attack/focus_energy)
				P.type1 = POISON
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 24
		//		P.stoneevo = MSTONE
				P.evo = "nidoking"
				P.evolevel = 36
		//		P.evotype = "stone"
				P.bicon = "iconsb/1.dmi"
				P.boff = 7
				P.number = "033"
				P.rareness = 120
				P.growth = "Para"
				P.gender = MALE
				P.lowevo = "nidoran%"
				P.ability = "Poison Point"

			if("nidoking")
				P.stats = params2list("HP=81&attack=92&defense=77&speed=85&spec_att=85&spec_def=75&base_exp=195")
				P.learned_moves = list("22"="/obj/attack/thrash","43"="/obj/attack/megahorn")
				P.start_moves = list(/obj/attack/peck,/obj/attack/focus_energy,/obj/attack/double_kick,/obj/attack/poison_sting)
				P.type1 = POISON
				P.type2 = GROUND
				P.which_icon = 30
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/1.dmi"
				P.boff = 14
				P.number = "034"
				P.growth = "Para"
				P.gender = MALE
				P.lowevo = "nidoran%"
			//	P.moves = newlist(/obj/attack/flamethrower,/obj/attack/shadow_ball,/obj/attack/sludge_bomb,/obj/attack/earthquake)
				P.ability = "Poison Point"

			if("clefairy")
				P.stats = params2list("HP=70&attack=45&defense=48&speed=35&spec_att=60&spec_def=65&base_exp=68")
				P.learned_moves = list("5"="/obj/attack/encore","9"="/obj/attack/sing","13"="/obj/attack/doubleslap","21"="/obj/attack/minimize","25"="/obj/attack/defense_curl","29"="/obj/attack/metronome","33"="/obj/attack/cosmic_power","37"="/obj/attack/moonlight","41"="/obj/attack/light_screen","45"="/obj/attack/meteor_mash")
				P.moves = newlist(/obj/attack/pound,/obj/attack/growl)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 0
		//		P.stoneevo = MSTONE
				P.evo = "clefable"
				P.evolevel = 36
		//		P.evotype = "stone"
				P.bicon = "iconsb/13.dmi"
				P.boff = 35
				P.number = "035"
				P.growth = "Fast"
				P.rareness = 150
				P.lowevo = "cleffa"
			//	P.moves = newlist(/obj/attack/thunderbolt,/obj/attack/fire_blast,/obj/attack/cosmic_power,/obj/attack/meteor_mash)
				P.ability = "Cute Charm"


			if("clefable")
				P.stats = params2list("HP=95&attack=70&defense=73&speed=60&spec_att=85&spec_def=90&base_exp=129")
				P.learned_moves = list(/* Check stadium */)
				P.moves = newlist(/obj/attack/sing,/obj/attack/doubleslap,/obj/attack/metronome,/obj/attack/minimize)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 10
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/13.dmi"
				P.boff = 42
				P.number = "036"
				P.rareness = 25
				P.growth = "Fast"
				P.lowevo = "cleffa"
		//		P.moves = newlist(/obj/attack/wish,/obj/attack/shadow_ball,/obj/attack/cosmic_power,/obj/attack/psychic)
				P.ability = "Cute Charm"

			if("cleffa")
				P.stats = params2list("HP=50&attack=25&defense=28&speed=15&spec_att=45&spec_def=55&base_exp=37")
				P.learned_moves = list("4"="/obj/attack/encore","8"="/obj/attack/sing","13"="/obj/attack/sweet_kiss","17"="/obj/attack/magical_leaf")
				P.egg_moves = list("/obj/attack/amnesia", "/obj/attack/splash", "/obj/attack/belly_drum", "/obj/attack/present", "/obj/attack/mimic", "/obj/attack/metronome", "/obj/attack/wish", "/obj/attack/substitute")
				P.moves = newlist(/obj/attack/pound,/obj/attack/charm)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 10
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 12
				P.evo = "clefairy"
				P.evotype = "happy"
				P.bicon = "iconsb/13.dmi"
				P.boff = 49
				P.number = "173"
				P.growth = "Fast"
				P.rareness = 150
				P.ability = "Cute Charm"

			if("vulpix")
				P.stats = params2list("HP=38&attack=41&defense=40&speed=65&spec_att=50&spec_def=65&base_exp=63")
				P.learned_moves = list("9"="/obj/attack/roar","13"="/obj/attack/quick_attack","17"="/obj/attack/will_o_wisp","21"="/obj/attack/confuse_ray","25"="/obj/attack/imprison","29"="/obj/attack/flamethrower","33"="/obj/attack/safeguard","41"="/obj/attack/fire_spin")
				P.egg_moves = list("/obj/attack/psych_up", "/obj/attack/heat_wave","/obj/attack/howl", "/obj/attack/disable", "/obj/attack/hypnosis", "/obj/attack/flail", "/obj/attack/faint_attack")
				P.moves = newlist(/obj/attack/ember,/obj/attack/tail_whip)
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 36
		//		P.stoneevo = FSTONE
				P.evo = "ninetales"
				P.evolevel = 27
		//		P.evotype = "stone"
				P.bicon = "iconsb/8.dmi"
				P.boff = 21
				P.number = "037"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "vulpix"
			//	P.moves = newlist(/obj/attack/roar,/obj/attack/will_o_wisp,/obj/attack/faint_attack,/obj/attack/heat_wave)
				P.ability = "Flash Fire"

			if("ninetales")
				P.stats = params2list("HP=73&attack=76&defense=75&speed=100&spec_att=81&spec_def=100&base_exp=178")
				P.learned_moves = list("45"="/obj/attack/fire_spin")
				P.moves = newlist(/obj/attack/ember,/obj/attack/quick_attack,/obj/attack/confuse_ray,/obj/attack/safeguard)
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/8.dmi"
				P.boff = 28
				P.number = "038"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "vulpix"
			//	P.moves = newlist(/obj/attack/safeguard,/obj/attack/will_o_wisp,/obj/attack/confuse_ray,/obj/attack/flamethrower)
				P.ability = "Flash Fire"

			if("jigglypuff")
				P.stats = params2list("HP=115&attack=45&defense=20&speed=20&spec_att=45&spec_def=25&base_exp=76")
				P.learned_moves = list("4"="/obj/attack/defense_curl","9"="/obj/attack/pound","14"="/obj/attack/disable","19"="/obj/attack/rollout","24"="/obj/attack/doubleslap","29"="/obj/attack/rest","34"="/obj/attack/body_slam","39"="/obj/attack/mimic","44"="/obj/attack/hyper_voice","49"="/obj/attack/double_edge")
				P.moves = newlist(/obj/attack/sing)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 33
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 18
		//		P.stoneevo = MSTONE
				P.evo = "wigglytuff"
				P.evolevel = 36
		//		P.evotype = "stone"
				P.bicon = "iconsb/13.dmi"
				P.boff = 14
				P.number = "039"
				P.growth = "Fast"
				P.rareness = 170
				P.lowevo = "igglybuff"
			//	P.moves = newlist(/obj/attack/sing,/obj/attack/flamethrower,/obj/attack/hyper_voice,/obj/attack/rollout)
				P.ability = "Cute Charm"

			if("wigglytuff")
				P.stats = params2list("HP=140&attack=70&defense=45&speed=45&spec_att=75&spec_def=50&base_exp=109")
				P.learned_moves = list("4"="/obj/attack/defense_curl","9"="/obj/attack/pound","14"="/obj/attack/disable","19"="/obj/attack/rollout","24"="/obj/attack/doubleslap","29"="/obj/attack/rest","34"="/obj/attack/body_slam","39"="/obj/attack/mimic","44"="/obj/attack/hyper_voice","49"="/obj/attack/double_edge")
				P.moves = newlist(/obj/attack/sing,/obj/attack/disable,/obj/attack/defense_curl,/obj/attack/doubleslap)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 33
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/13.dmi"
				P.boff = 21
				P.number = "040"
				P.rareness = 50
				P.growth = "Fast"
				P.lowevo = "igglybuff"
			//	P.moves = newlist(/obj/attack/safeguard,/obj/attack/body_slam,/obj/attack/thunderbolt,/obj/attack/shadow_ball)
				P.ability = "Cute Charm"

			if("igglybuff")
				P.stats = params2list("HP=90&attack=30&defense=15&speed=15&spec_att=40&spec_def=20&base_exp=39")
				P.learned_moves = list("4"="/obj/attack/charm","9"="/obj/attack/pound","14"="/obj/attack/sweet_kiss")
				P.egg_moves = list("/obj/attack/faint_attack", "/obj/attack/present", "/obj/attack/perish_song", "/obj/attack/fake_tears", "/obj/attack/wish")
				P.moves = newlist(/obj/attack/sing,/obj/attack/charm)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 33
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 30
				P.evo = "jigglypuff"
				P.evotype = "happy"
				P.bicon = "iconsb/13.dmi"
				P.boff = 28
				P.number = "174"
				P.growth = "Fast"
				P.rareness = 170
				P.ability = "Cute Charm"

			if("zubat")
				P.stats = params2list("HP=40&attack=45&defense=35&speed=55&spec_att=30&spec_def=40&base_exp=54")
				P.learned_moves = list("6"="/obj/attack/supersonic","11"="/obj/attack/atonish","16"="/obj/attack/bite","21"="/obj/attack/wing_attack","26"="/obj/attack/confuse_ray","31"="/obj/attack/air_cutter","36"="/obj/attack/mean_look","41"="/obj/attack/poison_fang","46"="/obj/attack/haze")
				P.egg_moves = list("/obj/attack/curse","/obj/attack/pursuit", "/obj/attack/gust", "/obj/attack/faint_attack", "/obj/attack/quick_attack", "/obj/attack/whirlwind")
				P.moves = newlist(/obj/attack/leech_life)
				P.type1 = POISON
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 22
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 0
				P.evo = "golbat"
				P.evolevel = 22
				P.bicon = "iconsb/14.dmi"
				P.number = "041"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "zubat"
				P.ability = "Inner Focus"

			if("golbat")
				P.stats = params2list("HP=75&attack=80&defense=70&speed=90&spec_att=65&spec_def=75&base_exp=171")
				P.learned_moves = list("6"="/obj/attack/supersonic","11"="/obj/attack/atonish","16"="/obj/attack/bite","21"="/obj/attack/wing_attack","28"="/obj/attack/confuse_ray","35"="/obj/attack/air_cutter","42"="/obj/attack/mean_look","49"="/obj/attack/poison_fang","56"="/obj/attack/haze")
				P.moves = newlist(/obj/attack/screech,/obj/attack/leech_life,/obj/attack/supersonic)
				P.type1 = POISON
				P.type2 = FLYING
				P.which_icon = 22
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 6
				P.evo = "crobat"
				P.evotype = "happy"
				P.bicon = "iconsb/14.dmi"
				P.boff = 7
				P.number = "042"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "zubat"
				P.ability = "Inner Focus"

			if("crobat")
				P.stats = params2list("HP=85&attack=90&defense=80&speed=130&spec_att=70&spec_def=80&base_exp=204")
				P.learned_moves = list("6"="/obj/attack/supersonic","11"="/obj/attack/atonish","16"="/obj/attack/bite","21"="/obj/attack/wing_attack","28"="/obj/attack/confuse_ray","35"="/obj/attack/air_cutter","42"="/obj/attack/mean_look","49"="/obj/attack/poison_fang","56"="/obj/attack/haze")
				P.moves = newlist(/obj/attack/screech,/obj/attack/leech_life,/obj/attack/supersonic)
				P.type1 = POISON
				P.type2 = FLYING
				P.which_icon = 22
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/14.dmi"
				P.boff = 14
				P.number = "169"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "zubat"
			//	P.moves = newlist(/obj/attack/haze,/obj/attack/double_team,/obj/attack/shadow_ball,/obj/attack/aerial_ace)
				P.ability = "Inner Focus"

			if("oddish")
				P.stats = params2list("HP=45&attack=50&defense=55&speed=30&spec_att=75&spec_def=65&base_exp=78")
				P.learned_moves = list("7"="/obj/attack/sweet_scent","14"="/obj/attack/poisonpowder","16"="/obj/attack/stun_spore","18"="/obj/attack/sleep_powder","23"="/obj/attack/acid","32"="/obj/attack/moonlight","39"="/obj/attack/petal_dance")
				P.egg_moves = list("/obj/attack/synthesis", "/obj/attack/flail", "/obj/attack/razor_leaf", "/obj/attack/charm", "/obj/attack/ingrain")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/absorb)
				P.type1 = GRASS
				P.type2 = POISON
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 0
				P.evo = "gloom"
				P.evolevel = 21
				P.bicon = "iconsb/9.dmi"
				P.boff = 21
				P.number = "043"
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "oddish"
			//	P.moves = newlist(/obj/attack/aromatherapy,/obj/attack/sunny_day,/obj/attack/solarbeam,/obj/attack/sludge_bomb)
				P.ability = "Chlorophyll"

			if("gloom")
				P.stats = params2list("HP=60&attack=65&defense=70&speed=40&spec_att=85&spec_def=75&base_exp=132")
				P.learned_moves = list("7"="/obj/attack/sweet_scent","14"="/obj/attack/poisonpowder","16"="/obj/attack/stun_spore","18"="/obj/attack/sleep_powder","24"="/obj/attack/acid","35"="/obj/attack/moonlight","44"="/obj/attack/petal_dance")
				P.moves = newlist(/obj/attack/absorb,/obj/attack/sweet_scent,/obj/attack/poisonpowder)
				P.type1 = GRASS
				P.type2 = POISON
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 6
				//Can be either vileplume or bellossom
				P.stoneevo |= LSTONE|SSTONE
				P.evotype = "stone"
				P.bicon = "iconsb/9.dmi"
				P.boff = 28
				P.number = "044"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "oddish"
			//	P.moves = newlist(/obj/attack/aromatherapy,/obj/attack/toxic,/obj/attack/petal_dance,/obj/attack/sludge_bomb)
				P.ability = "Chlorophyll"

			if("vileplume")
				P.stats = params2list("HP=75&attack=80&defense=85&speed=50&spec_att=100&spec_def=90&base_exp=184")
				P.learned_moves = list("44"="/obj/attack/petal_dance")
				P.start_moves = list(/obj/attack/absorb,/obj/attack/aromatherapy,/obj/attack/stun_spore,/obj/attack/mega_drain)
				P.type1 = GRASS
				P.type2 = POISON
				P.which_icon = 19
				P.pic_offset = 0
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/9.dmi"
				P.boff = 35
				P.number = "045"
				P.growth = "Para"
				P.lowevo = "oddish"
			//	P.moves = newlist(/obj/attack/aromatherapy,/obj/attack/toxic,/obj/attack/giga_drain,/obj/attack/sludge_bomb)
				P.ability = "Chlorophyll"

			if("bellossom")
				P.stats = params2list("HP=75&attack=80&defense=85&speed=50&spec_att=90&spec_def=100&base_exp=184")
				P.learned_moves = list("44"="/obj/attack/petal_dance","55"="/obj/attack/solarbeam")
				P.moves = newlist(/obj/attack/absorb,/obj/attack/sweet_scent,/obj/attack/stun_spore,/obj/attack/petal_dance)
				P.type1 = GRASS
				P.type2 = null
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/9.dmi"
				P.boff = 42
				P.number = "182"
				P.growth = "Para"
				P.lowevo = "oddish"
			//	P.moves = newlist(/obj/attack/toxic,/obj/attack/sludge_bomb,/obj/attack/stun_spore,/obj/attack/petal_dance)
				P.ability = "Chlorophyll"


			if("paras")
				P.stats = params2list("HP=35&attack=70&defense=55&speed=25&spec_att=45&spec_def=55&base_exp=70")
				P.learned_moves = list("7"="/obj/attack/stun_spore","13"="/obj/attack/poisonpowder","19"="/obj/attack/leech_life","25"="/obj/attack/spore","31"="/obj/attack/slash","37"="/obj/attack/growth","43"="/obj/attack/giga_drain","49"="/obj/attack/aromatherapy")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/counter", "/obj/attack/psybeam", "/obj/attack/flail", "/obj/attack/false_swipe", "/obj/attack/sweet_scent", "/obj/attack/light_screen", "/obj/attack/pursuit")
				P.moves = newlist(/obj/attack/scratch)
				P.type1 = BUG
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 0
				P.evo = "parasect"
				P.evolevel = 24
				P.bicon = "iconsb/6.dmi"
				P.boff = 21
				P.number = "046"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "paras"
			//	P.moves = newlist(/obj/attack/aerial_ace,/obj/attack/psybeam,/obj/attack/giga_drain,/obj/attack/spore)
				P.ability = "Effect Spore"

			if("parasect")
				P.stats = params2list("HP=60&attack=95&defense=80&speed=30&spec_att=60&spec_def=80&base_exp=128")
				P.learned_moves = list("7"="/obj/attack/stun_spore","13"="/obj/attack/poisonpowder","19"="/obj/attack/leech_life","27"="/obj/attack/spore","35"="/obj/attack/slash","43"="/obj/attack/growth","51"="/obj/attack/giga_drain","59"="/obj/attack/aromatherapy")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/stun_spore,/obj/attack/poisonpowder)
				P.type1 = BUG
				P.type2 = GRASS
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/6.dmi"
				P.boff = 28
				P.number = "047"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "paras"
			//	P.moves = newlist(/obj/attack/slash,/obj/attack/light_screen,/obj/attack/giga_drain,/obj/attack/spore)
				P.ability = "Effect Spore"

			if("venonat")
				P.stats = params2list("HP=60&attack=55&defense=50&speed=45&spec_att=40&spec_def=55&base_exp=75")
				P.learned_moves = list("9"="/obj/attack/supersonic","17"="/obj/attack/confusion","20"="/obj/attack/poisonpowder","25"="/obj/attack/leech_life","28"="/obj/attack/stun_spore","33"="/obj/attack/psybeam","36"="/obj/attack/sleep_powder","41"="/obj/attack/psychic")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/baton_pass", "/obj/attack/giga_drain")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/disable,/obj/attack/foresight,/obj/attack/signal_beam)
				P.type1 = BUG
				P.type2 = POISON
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 12
				P.evo = "venomoth"
				P.evolevel = 31
				P.bicon = "iconsb/6.dmi"
				P.boff = 35
				P.number = "048"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "venonat"
			//	P.moves = newlist(/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/psychic,/obj/attack/sludge_bomb)
				P.ability = "Compoundeyes"

			if("venomoth")
				P.stats = params2list("HP=70&attack=65&defense=60&speed=90&spec_att=90&spec_def=75&base_exp=138")
				P.learned_moves = list("9"="/obj/attack/supersonic","17"="/obj/attack/confusion","20"="/obj/attack/poisonpowder","25"="/obj/attack/leech_life","28"="/obj/attack/stun_spore","31"="/obj/attack/gust","36"="/obj/attack/psybeam","42"="/obj/attack/sleep_powder","52"="/obj/attack/psychic")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/disable,/obj/attack/foresight,/obj/attack/supersonic)
				P.type1 = BUG
				P.type2 = POISON
				P.which_icon = 5
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/6.dmi"
				P.boff = 42
				P.number = "049"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "venonat"
			//	P.moves = newlist(/obj/attack/aerial_ace,/obj/attack/light_screen,/obj/attack/psychic,/obj/attack/sludge_bomb)
				P.ability = "Shield Dust"

			if("diglett")
				P.stats = params2list("HP=10&attack=55&defense=25&speed=95&spec_att=35&spec_def=45&base_exp=81")
				P.learned_moves = list("5"="/obj/attack/growl","9"="/obj/attack/magnitude","17"="/obj/attack/dig","25"="/obj/attack/mud_slap","33"="/obj/attack/slash","41"="/obj/attack/earthquake","49"="/obj/attack/fissure")
				P.egg_moves = list("/obj/attack/rock_slide", "/obj/attack/uproar","/obj/attack/screech", "/obj/attack/pursuit", "/obj/attack/ancientpower", "/obj/attack/faint_attack", "/obj/attack/beat_up")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/sand_attack)
				P.type1 = GROUND
				P.type2 = null
				P.level = _level
				P.which_icon = 37
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 0
				P.evo = "dugtrio"
				P.evolevel = 26
				P.bicon = "iconsb/15.dmi"
				P.boff = 14
				P.number = "050"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "diglett"
			//	P.moves = newlist(/obj/attack/uproar,/obj/attack/screech,/obj/attack/ancientpower,/obj/attack/earthquake)
				P.ability = pick("Arena Trap","Sand Veil")

			if("dugtrio")
				P.stats = params2list("HP=35&attack=80&defense=55&speed=120&spec_att=50&spec_def=70&base_exp=153")
				P.learned_moves = list("5"="/obj/attack/growl","9"="/obj/attack/magnitude","17"="/obj/attack/dig","25"="/obj/attack/mud_slap","26"="/obj/attack/sand_tomb","38"="/obj/attack/slash","51"="/obj/attack/earthquake","64"="/obj/attack/fissure")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/sand_attack,/obj/attack/growl,/obj/attack/magnitude)
				P.type1 = GROUND
				P.type2 = null
				P.which_icon = 37
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/15.dmi"
				P.boff = 21
				P.number = "051"
				P.rareness = 50
				P.growth = "Med"
				P.lowevo = "diglett"
		//		P.moves = newlist(/obj/attack/sand_attack,/obj/attack/aerial_ace,/obj/attack/ancientpower,/obj/attack/earthquake)
				P.ability = pick("Arena Trap","Sand Veil")

			if("meowth")
				P.stats = params2list("HP=40&attack=45&defense=35&speed=90&spec_att=40&spec_def=40&base_exp=69")
				P.learned_moves = list("10"="/obj/attack/bite","18"="/obj/attack/pay_day","25"="/obj/attack/faint_attack","31"="/obj/attack/screech","36"="/obj/attack/fury_swipes","40"="/obj/attack/slash","43"="/obj/attack/fake_out","45"="/obj/attack/swagger")
				P.egg_moves = list("/obj/attack/charm", "/obj/attack/spite", "/obj/attack/hypnosis", "/obj/attack/amnesia", "/obj/attack/psych_up","/obj/attack/assist")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/growl)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 12
				P.evo = "persian"
				P.evolevel = 28
				P.bicon = "iconsb/11.dmi"
				P.boff = 14
				P.number = "052"
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "meowth"
			//	P.moves = newlist(/obj/attack/psych_up,/obj/attack/slash,/obj/attack/swagger,/obj/attack/fake_out)
				P.ability = "Limber"

			if("persian")
				P.stats = params2list("HP=65&attack=70&defense=60&speed=115&spec_att=65&spec_def=65&base_exp=148")
				P.learned_moves = list("10"="/obj/attack/bite","18"="/obj/attack/pay_day","25"="/obj/attack/faint_attack","34"="/obj/attack/screech","42"="/obj/attack/fury_swipes","49"="/obj/attack/slash","55"="/obj/attack/fake_out","61"="/obj/attack/swagger")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/growl,/obj/attack/bite)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/11.dmi"
				P.boff = 21
				P.number = "053"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "meowth"
			//	P.moves = newlist(/obj/attack/psych_up,/obj/attack/slash,/obj/attack/swagger,/obj/attack/bite)
				P.ability = "Limber"

			if("psyduck")
				P.stats = params2list("HP=50&attack=52&defense=48&speed=55&spec_att=65&spec_def=50&base_exp=80")
				P.learned_moves = list("5"="/obj/attack/tail_whip","10"="/obj/attack/disable","16"="/obj/attack/confusion","23"="/obj/attack/screech","31"="/obj/attack/psych_up","40"="/obj/attack/fury_swipes","50"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/psybeam", "/obj/attack/psychic", "/obj/attack/hypnosis", "/obj/attack/light_screen", "/obj/attack/foresight","/obj/attack/future_sight", "/obj/attack/refresh")
				P.moves = newlist(/obj/attack/scratch)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 0
				P.evo = "golduck"
				P.evolevel = 33
				P.bicon = "iconsb/7.dmi"
				P.boff = 21
				P.number = "054"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "psyduck"
			//	P.moves = newlist(/obj/attack/hypnosis,/obj/attack/psychic,/obj/attack/light_screen,/obj/attack/hydro_pump)
				P.ability = pick("Damp","Cloud Nine")

			if("golduck")
				P.stats = params2list("HP=80&attack=82&defense=78&speed=85&spec_att=95&spec_def=90&base_exp=174")
				P.learned_moves = list("5"="/obj/attack/tail_whip","10"="/obj/attack/disable","16"="/obj/attack/confusion","23"="/obj/attack/screech","31"="/obj/attack/psych_up","44"="/obj/attack/fury_swipes","58"="/obj/attack/hydro_pump")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/tail_whip,/obj/attack/disable,/obj/attack/confusion)
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/7.dmi"
				P.boff = 28
				P.number = "055"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "psyduck"
			//	P.moves = newlist(/obj/attack/refresh,/obj/attack/psychic,/obj/attack/ice_beam,/obj/attack/surf)
				P.ability = pick("Damp","Cloud Nine")

			if("mankey")
				P.stats = params2list("HP=40&attack=80&defense=35&speed=70&spec_att=35&spec_def=45&base_exp=74")
				P.learned_moves = list("6"="/obj/attack/low_kick","11"="/obj/attack/karate_chop","16"="/obj/attack/fury_swipes","21"="/obj/attack/focus_energy","26"="/obj/attack/seismic_toss","31"="/obj/attack/cross_chop","36"="/obj/attack/swagger","45"="/obj/attack/screech","51"="/obj/attack/thrash")
				P.egg_moves = list("/obj/attack/reversal", "/obj/attack/beat_up", "/obj/attack/foresight", "/obj/attack/meditate", "/obj/attack/rock_slide", "/obj/attack/counter", "/obj/attack/smellingsalt")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/leer)
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 12
				P.evo = "primeape"
				P.evolevel = 28
				P.bicon = "iconsb/2.dmi"
				P.boff = 21
				P.number = "056"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "mankey"
			//	P.moves = newlist(/obj/attack/counter,/obj/attack/earthquake,/obj/attack/bulk_up,/obj/attack/cross_chop)
				P.ability = "Vital Spirit"

			if("primeape")
				P.stats = params2list("HP=65&attack=105&defense=60&speed=95&spec_att=60&spec_def=70&base_exp=149")
				P.learned_moves = list("6"="/obj/attack/low_kick","11"="/obj/attack/karate_chop","16"="/obj/attack/fury_swipes","21"="/obj/attack/focus_energy","28"="/obj/attack/seismic_toss","35"="/obj/attack/cross_chop","44"="/obj/attack/swagger","53"="/obj/attack/screech","62"="/obj/attack/thrash")
				P.start_moves = list(/obj/attack/scratch,/obj/attack/leer,/obj/attack/low_kick,/obj/attack/rage)
				P.type1 = FIGHTING
				P.type2 = null
				P.which_icon = 15
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/2.dmi"
				P.boff = 28
				P.number = "057"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "mankey"
			//	P.moves = newlist(/obj/attack/screech,/obj/attack/rock_slide,/obj/attack/bulk_up,/obj/attack/cross_chop)
				P.ability = "Vital Spirit"

			if("growlithe")
				P.stats = params2list("HP=55&attack=70&defense=45&speed=60&spec_att=70&spec_def=50&base_exp=91")
				P.learned_moves = list("7"="/obj/attack/ember","13"="/obj/attack/leer","19"="/obj/attack/odor_sleuth","25"="/obj/attack/take_down","31"="/obj/attack/flame_wheel","37"="/obj/attack/helping_hand","43"="/obj/attack/agility","49"="/obj/attack/flamethrower")
				P.egg_moves = list("/obj/attack/thrash", "/obj/attack/crunch", "/obj/attack/safeguard", "/obj/attack/fire_spin", "/obj/attack/body_slam", "/obj/attack/howl", "/obj/attack/heat_wave")
				P.moves = newlist(/obj/attack/bite,/obj/attack/roar)
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 24
		//		P.stoneevo = FSTONE
				P.evo = "arcanine"
				P.evolevel = 32
		//		P.evotype = "stone"
				P.bicon = "iconsb/8.dmi"
				P.boff = 35
				P.number = "058"
				P.growth = "Slow"
				P.rareness = 190
				P.lowevo = "growlithe"
		//		P.moves = newlist(/obj/attack/crunch,/obj/attack/sunny_day,/obj/attack/flamethrower,/obj/attack/hidden_power)
				P.ability = pick("Flash Fire","Intimidate")

			if("arcanine")
				P.stats = params2list("HP=90&attack=110&defense=80&speed=95&spec_att=100&spec_def=80&base_exp=213")
				P.learned_moves = list("49"="/obj/attack/extremespeed") //Check with stadium
				P.moves = newlist(/obj/attack/roar,/obj/attack/bite,/obj/attack/ember,/obj/attack/odor_sleuth)
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/8.dmi"
				P.boff = 42
				P.number = "059"
				P.rareness = 75
				P.growth = "Slow"
				P.lowevo = "growlithe"
			//	P.moves = newlist(/obj/attack/bite,/obj/attack/howl,/obj/attack/heat_wave,/obj/attack/extremespeed)
				P.ability = pick("Flash Fire","Intimidate")

			if("poliwag")
				P.stats = params2list("HP=40&attack=50&defense=40&speed=90&spec_att=40&spec_def=40&base_exp=77")
				P.learned_moves = list("7"="/obj/attack/hypnosis","13"="/obj/attack/water_gun","19"="/obj/attack/doubleslap","25"="/obj/attack/rain_dance","31"="/obj/attack/body_slam","37"="/obj/attack/belly_drum","43"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/mind_reader", "/obj/attack/mist", "/obj/attack/splash", "/obj/attack/bubblebeam", "/obj/attack/ice_ball", "/obj/attack/water_sport")
				P.moves = newlist(/obj/attack/bubble)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 34
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 0
				P.evo = "poliwhirl"
				P.evolevel = 25
				P.bicon = "iconsb/3.dmi"
				P.number = "060"
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "poliwag"
			//	P.moves = newlist(/obj/attack/rain_dance,/obj/attack/body_slam,/obj/attack/hydro_pump,/obj/attack/ice_beam)
				P.ability = pick("Water Absorb","Damp")

			if("poliwhirl")
				P.stats = params2list("HP=65&attack=65&defense=65&speed=90&spec_att=50&spec_def=50&base_exp=131")
				P.learned_moves = list("7"="/obj/attack/hypnosis","13"="/obj/attack/water_gun","19"="/obj/attack/doubleslap","27"="/obj/attack/rain_dance","35"="/obj/attack/body_slam","43"="/obj/attack/belly_drum","51"="/obj/attack/hydro_pump")
				P.moves = newlist(/obj/attack/bubble,/obj/attack/hypnosis,/obj/attack/water_gun)
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 34
				P.number = "061"
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 6
				//Wrath by stone toed by trade w/king's rock
	//			P.stoneevo = WSTONE
				P.evo = "poliwrath"//*politoed"
				P.evolevel = 36
	//			P.evotype = "stone"//*trade"
				P.bicon = "iconsb/3.dmi"
				P.boff = 7
				P.number = "061"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "poliwag"
			//	P.moves = newlist(/obj/attack/hypnosis,/obj/attack/ice_ball,/obj/attack/surf,/obj/attack/water_sport)
				P.ability = pick("Water Absorb","Damp")

			if("poliwrath")
				P.stats = params2list("HP=90&attack=85&defense=95&speed=70&spec_att=70&spec_def=90&base_exp=185")
				P.learned_moves = list("35"="/obj/attack/submission","51"="/obj/attack/mind_reader")
				P.moves = newlist(/obj/attack/water_gun,/obj/attack/hypnosis,/obj/attack/doubleslap)
				P.type1 = WATER
				P.type2 = FIGHTING
				P.which_icon = 34
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/3.dmi"
				P.boff = 14
				P.number = "062"
				P.growth = "Para"
				P.lowevo = "poliwag"
			//	P.moves = newlist(/obj/attack/brick_break,/obj/attack/earthquake,/obj/attack/surf,/obj/attack/belly_drum)
				P.ability = pick("Water Absorb","Damp")

			if("politoed")
				P.stats = params2list("HP=90&attack=75&defense=75&speed=70&spec_att=90&spec_def=100&base_exp=185")
				P.learned_moves = list("35"="/obj/attack/perish_song","51"="/obj/attack/swagger")
				P.moves = list(/obj/attack/water_gun,/obj/attack/hypnosis,/obj/attack/doubleslap,/obj/attack/perish_song)
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 34
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/3.dmi"
				P.boff = 21
				P.number = "186"
				P.growth = "Para"
				P.lowevo = "poliwag"
			//	P.moves = newlist(/obj/attack/earthquake,/obj/attack/ice_beam,/obj/attack/psychic,/obj/attack/surf)
				P.ability = pick("Water Absorb","Damp")


			if("abra")
				P.stats = params2list("HP=25&attack=20&defense=15&speed=90&spec_att=105&spec_def=55&base_exp=73")
				P.learned_moves = list()
				P.egg_moves = list("/obj/attack/fire_punch","/obj/attack/thunderpunch","/obj/attack/ice_punch","/obj/attack/encore", "/obj/attack/knock_off")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/teleport)
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 0
				P.evo = "kadabra"
				P.evolevel = 16
				P.bicon = "iconsb/2.dmi"
				P.number = "063"
				P.growth = "Para"
				P.rareness = 200
				P.lowevo = "abra"
			//	P.moves = newlist(/obj/attack/calm_mind,/obj/attack/reflect,/obj/attack/thunderpunch,/obj/attack/psychic)
				P.ability = pick("Synchronize","Inner Focus")

			if("kadabra")
				P.stats = params2list("HP=40&attack=35&defense=30&speed=105&spec_att=120&spec_def=70&base_exp=145")
				P.learned_moves = list("16"="/obj/attack/confusion","18"="/obj/attack/disable","21"="/obj/attack/psybeam","23"="/obj/attack/reflect","26"="/obj/attack/recover","30"="/obj/attack/future_sight","33"="/obj/attack/role_play","36"="/obj/attack/psychic","43"="/obj/attack/trick")
				P.moves = newlist(/obj/attack/teleport,/obj/attack/kinesis,/obj/attack/confusion)
				P.type1 = PSYCHIC
				P.type2 = null
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 6
				P.evo = "alakazam"
				P.evotype = "trade"
				P.bicon = "iconsb/2.dmi"
				P.boff = 7
				P.number = "064"
				P.rareness = 100
				P.growth = "Para"
				P.lowevo = "abra"
			//	P.moves = newlist(/obj/attack/calm_mind,/obj/attack/reflect,/obj/attack/fire_punch,/obj/attack/psychic)
				P.ability = pick("Synchronize","Inner Focus")

			if("alakazam")
				P.stats = params2list("HP=55&attack=50&defense=45&speed=120&spec_att=135&spec_def=85&base_exp=186")
				P.learned_moves = list("16"="/obj/attack/confusion","18"="/obj/attack/disable","21"="/obj/attack/psybeam","23"="/obj/attack/reflect","26"="/obj/attack/recover","30"="/obj/attack/future_sight","36"="/obj/attack/psychic","43"="/obj/attack/trick")
				P.moves = newlist(/obj/attack/teleport,/obj/attack/kinesis,/obj/attack/confusion)
				P.type1 = PSYCHIC
				P.type2 = null
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/2.dmi"
				P.boff = 14
				P.number = "065"
				P.rareness = 50
				P.growth = "Para"
				P.lowevo = "abra"
			//	P.moves = newlist(/obj/attack/calm_mind,/obj/attack/reflect,/obj/attack/ice_punch,/obj/attack/psychic)
				P.ability = pick("Synchronize","Inner Focus")

			if("machop")
				P.stats = params2list("HP=70&attack=80&defense=50&speed=35&spec_att=35&spec_def=35&base_exp=88")
				P.learned_moves = list("7"="/obj/attack/focus_energy","13"="/obj/attack/karate_chop","19"="/obj/attack/seismic_toss","22"="/obj/attack/foresight","25"="/obj/attack/revenge","31"="/obj/attack/vital_throw","37"="/obj/attack/submission","40"="/obj/attack/cross_chop","43"="/obj/attack/scary_face","49"="/obj/attack/dynamicpunch")
				P.egg_moves = list("/obj/attack/encore", "/obj/attack/light_screen", "/obj/attack/rolling_kick", "/obj/attack/meditate", "/obj/attack/rock_slide", "/obj/attack/smellingsalt", "/obj/attack/counter")
				P.moves = newlist(/obj/attack/low_kick,/obj/attack/leer)
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 18
				P.evo = "machoke"
				P.evolevel = 28
				P.bicon = "iconsb/2.dmi"
				P.boff = 35
				P.number = "066"
				P.growth = "Para"
				P.rareness = 180
				P.lowevo = "machop"
			//	P.moves = newlist(/obj/attack/double_team,/obj/attack/rock_slide,/obj/attack/bulk_up,/obj/attack/cross_chop)
				P.ability = "Guts"

			if("machoke")
				P.stats = params2list("HP=80&attack=100&defense=70&speed=45&spec_att=50&spec_def=60&base_exp=146")
				P.learned_moves = list("7"="/obj/attack/focus_energy","13"="/obj/attack/karate_chop","19"="/obj/attack/seismic_toss","22"="/obj/attack/foresight","25"="/obj/attack/revenge","33"="/obj/attack/vital_throw","41"="/obj/attack/submission","46"="/obj/attack/cross_chop","51"="/obj/attack/scary_face","59"="/obj/attack/dynamicpunch")
				P.moves = newlist(/obj/attack/low_kick,/obj/attack/leer,/obj/attack/focus_energy)
				P.type1 = FIGHTING
				P.type2 = null
				P.which_icon = 15
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 24
				P.evo = "machamp"
				P.evotype = "trade"
				P.bicon = "iconsb/2.dmi"
				P.boff = 42
				P.number = "067"
				P.rareness = 90
				P.growth = "Para"
				P.lowevo = "machop"
			//	P.moves = newlist(/obj/attack/flamethrower,/obj/attack/rock_slide,/obj/attack/bulk_up,/obj/attack/cross_chop)
				P.ability = "Guts"

			if("machamp")
				P.stats = params2list("HP=90&attack=130&defense=80&speed=55&spec_att=65&spec_def=85&base_exp=193")
				P.learned_moves = list("7"="/obj/attack/focus_energy","13"="/obj/attack/karate_chop","19"="/obj/attack/seismic_toss","22"="/obj/attack/foresight","25"="/obj/attack/revenge","33"="/obj/attack/vital_throw","41"="/obj/attack/submission","46"="/obj/attack/cross_chop","51"="/obj/attack/scary_face","59"="/obj/attack/dynamicpunch")
				P.start_moves = list("/obj/attack/low_kick","/obj/attack/leer","/obj/attack/focus_energy")
				P.type1 = FIGHTING
				P.type2 = null
				P.which_icon = 15
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/2.dmi"
				P.boff = 49
				P.number = "068"
				P.growth = "Para"
				P.lowevo = "machop"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/rock_slide,/obj/attack/bulk_up,/obj/attack/vital_throw)
				P.ability = "Guts"

			if("bellsprout")
				P.stats = params2list("HP=50&attack=75&defense=35&speed=40&spec_att=70&spec_def=30&base_exp=84")
				P.learned_moves = list("6"="/obj/attack/growth","11"="/obj/attack/wrap","15"="/obj/attack/sleep_powder","17"="/obj/attack/poisonpowder","19"="/obj/attack/stun_spore","23"="/obj/attack/acid","30"="/obj/attack/sweet_scent","37"="/obj/attack/razor_leaf","45"="/obj/attack/slam")
				P.egg_moves = list("/obj/attack/encore", "/obj/attack/leech_life", "/obj/attack/synthesis", "/obj/attack/swords_dance", "/obj/attack/reflect", "/obj/attack/magical_leaf", "/obj/attack/ingrain")
				P.moves = newlist(/obj/attack/vine_whip)
				P.type1 = GRASS
				P.type2 = POISON
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 0
				P.evo = "weepinbell"
				P.evolevel = 21
				P.bicon = "iconsb/9.dmi"
				P.boff = 49
				P.number = "069"
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "bellsprout"
			//	P.moves = newlist(/obj/attack/stun_spore,/obj/attack/razor_leaf,/obj/attack/swords_dance,/obj/attack/sludge_bomb)
				P.ability = "Chlorophyll"

			if("weepinbell")
				P.stats = params2list("HP=65&attack=90&defense=50&speed=55&spec_att=85&spec_def=45&base_exp=151")
				P.learned_moves = list("6"="/obj/attack/growth","11"="/obj/attack/wrap","15"="/obj/attack/sleep_powder","17"="/obj/attack/poisonpowder","19"="/obj/attack/stun_spore","24"="/obj/attack/acid","33"="/obj/attack/sweet_scent","42"="/obj/attack/razor_leaf","54"="/obj/attack/slam")
				P.moves = newlist(/obj/attack/vine_whip,/obj/attack/growth,/obj/attack/wrap)
				P.type1 = GRASS
				P.type2 = POISON
				P.which_icon = 19
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 6
		//		P.stoneevo = LSTONE
				P.evo = "victreebel"
				P.evolevel = 36
		//		P.evotype = "stone"
				P.bicon = "iconsb/9.dmi"
				P.boff = 56
				P.number = "070"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "bellsprout"
		//		P.moves = newlist(/obj/attack/light_screen,/obj/attack/giga_drain,/obj/attack/growth,/obj/attack/sludge_bomb)
				P.ability = "Chlorophyll"

			if("victreebel")
				P.stats = params2list("HP=80&attack=105&defense=65&speed=70&spec_att=100&spec_def=60&base_exp=191")
				P.learned_moves = list() //Check stadium
				P.moves = newlist(/obj/attack/vine_whip,/obj/attack/sleep_powder,/obj/attack/sweet_scent,/obj/attack/razor_leaf)
				P.type1 = GRASS
				P.type2 = POISON
				P.which_icon = 19
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/9.dmi"
				P.boff = 63
				P.number = "071"
				P.growth = "Para"
				P.lowevo = "bellsprout"
			//	P.moves = newlist(/obj/attack/sunny_day,/obj/attack/solarbeam,/obj/attack/synthesis,/obj/attack/sludge_bomb)
				P.ability = "Chlorophyll"


			if("tentacool")
				P.stats = params2list("HP=40&attack=40&defense=35&speed=70&spec_att=50&spec_def=100&base_exp=105")
				P.learned_moves = list("6"="/obj/attack/supersonic","12"="/obj/attack/constrict","19"="/obj/attack/acid","25"="/obj/attack/bubblebeam","30"="/obj/attack/wrap","36"="/obj/attack/barrier","43"="/obj/attack/screech","49"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/aurora_beam", "/obj/attack/confuse_ray", "/obj/attack/rapid_spin", "/obj/attack/safeguard", "/obj/attack/mirror_coat")
				P.start_moves = list("/obj/attack/poison_sting")
				P.type1 = WATER
				P.type2 = POISON
				P.level = _level
				P.which_icon = 36
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 18
				P.evo = "tentacruel"
				P.evolevel = 30
				P.bicon = "iconsb/3.dmi"
				P.boff = 49
				P.number = "072"
				P.growth = "Slow"
				P.rareness = 190
				P.lowevo = "tentacool"
				P.moves = newlist(/obj/attack/confuse_ray,/obj/attack/barrier,/obj/attack/mirror_coat,/obj/attack/hydro_pump)
				P.ability = pick("Liquid Ooze","Clear Body")

			if("tentacruel")
				P.stats = params2list("HP=80&attack=70&defense=65&speed=100&spec_att=80&spec_def=120&base_exp=205")
				P.learned_moves = list("6"="/obj/attack/supersonic","12"="/obj/attack/constrict","19"="/obj/attack/acid","25"="/obj/attack/bubblebeam","30"="/obj/attack/wrap","38"="/obj/attack/barrier","47"="/obj/attack/screech","55"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/poison_sting","/obj/attack/supersonic","/obj/attack/constrict")
				P.type1 = WATER
				P.type2 = POISON
				P.which_icon = 36
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/3.dmi"
				P.boff = 56
				P.number = "073"
				P.rareness = 60
				P.growth = "Slow"
				P.lowevo = "tentacool"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/barrier,/obj/attack/mirror_coat,/obj/attack/surf)
				P.ability = pick("Liquid Ooze","Clear Body")

			if("geodude")
				P.stats = params2list("HP=40&attack=80&defense=100&speed=20&spec_att=30&spec_def=30&base_exp=86")
				P.learned_moves = list("6"="/obj/attack/mud_sport","11"="/obj/attack/rock_throw","16"="/obj/attack/magnitude","21"="/obj/attack/selfdestruct","26"="/obj/attack/rollout","31"="/obj/attack/rock_blast","36"="/obj/attack/earthquake","41"="/obj/attack/explosion","46"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/mega_punch", "/obj/attack/rock_slide", "/obj/attack/block")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/defense_curl")
				P.type1 = ROCK
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 35
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 0
				P.evo = "graveler"
				P.evolevel = 25
				P.bicon = "iconsb/15.dmi"
				P.boff = 28
				P.number = "074"
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "geodude"
				P.moves = newlist(/obj/attack/double_edge,/obj/attack/explosion,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = pick("Rock Head","Sturdy")

			if("graveler")
				P.stats = params2list("HP=55&attack=95&defense=115&speed=35&spec_att=45&spec_def=45&base_exp=134")
				P.learned_moves = list("6"="/obj/attack/mud_sport","11"="/obj/attack/rock_throw","16"="/obj/attack/magnitude","21"="/obj/attack/selfdestruct","29"="/obj/attack/rollout","37"="/obj/attack/rock_blast","45"="/obj/attack/earthquake","53"="/obj/attack/explosion","62"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/defense_curl","/obj/attack/rock_throw")
				P.type1 = ROCK
				P.type2 = GROUND
				P.which_icon = 35
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 6
				P.evo = "golem"
				P.evotype = "trade"
				P.bicon = "iconsb/15.dmi"
				P.boff = 35
				P.number = "075"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "geodude"
				P.moves = newlist(/obj/attack/fire_blast,/obj/attack/explosion,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = pick("Rock Head","Sturdy")

			if("golem")
				P.stats = params2list("HP=80&attack=110&defense=130&speed=45&spec_att=55&spec_def=65&base_exp=177")
				P.learned_moves = list("6"="/obj/attack/mud_sport","11"="/obj/attack/rock_throw","16"="/obj/attack/magnitude","21"="/obj/attack/selfdestruct","29"="/obj/attack/rollout","37"="/obj/attack/rock_blast","45"="/obj/attack/earthquake","53"="/obj/attack/explosion","62"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/defense_curl","/obj/attack/rock_throw","/obj/attack/magnitude")
				P.type1 = ROCK
				P.type2 = GROUND
				P.which_icon = 35
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/15.dmi"
				P.boff = 42
				P.number = "076"
				P.growth = "Para"
				P.lowevo = "geodude"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/explosion,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = pick("Rock Head","Sturdy")

			if("ponyta")
				P.stats = params2list("HP=50&attack=85&defense=55&speed=90&spec_att=65&spec_def=65&base_exp=152")
				P.learned_moves = list("5"="/obj/attack/growl","9"="/obj/attack/tail_whip","14"="/obj/attack/ember","19"="/obj/attack/stomp","25"="/obj/attack/fire_spin","31"="/obj/attack/take_down","38"="/obj/attack/agility","45"="/obj/attack/bounce","53"="/obj/attack/fire_blast")
				P.egg_moves = list("/obj/attack/thrash", "/obj/attack/charm", "/obj/attack/flame_wheel", "/obj/attack/hypnosis", "/obj/attack/double_edge", "/obj/attack/double_kick")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/quick_attack")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 18
				P.evo = "rapidash"
				P.evolevel = 40
				P.bicon = "iconsb/8.dmi"
				P.boff = 49
				P.number = "077"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "ponyta"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/iron_tail,/obj/attack/fire_blast)
				P.ability = "Flash Fire"

			if("rapidash")
				P.stats = params2list("HP=65&attack=100&defense=70&speed=105&spec_att=80&spec_def=80&base_exp=192")
				P.learned_moves = list("5"="/obj/attack/growl","9"="/obj/attack/tail_whip","14"="/obj/attack/ember","19"="/obj/attack/stomp","25"="/obj/attack/fire_spin","31"="/obj/attack/take_down","38"="/obj/attack/agility","50"="/obj/attack/bounce","63"="/obj/attack/fire_blast")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/quick_attack","/obj/attack/ember")
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 17
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/8.dmi"
				P.boff = 56
				P.number = "078"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "ponyta"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/iron_tail,/obj/attack/flamethrower)
				P.ability = "Flash Fire"

			if("slowpoke")
				P.stats = params2list("HP=90&attack=65&defense=65&speed=15&spec_att=40&spec_def=40&base_exp=99")
				P.learned_moves = list("6"="/obj/attack/growl","13"="/obj/attack/water_gun","17"="/obj/attack/confusion","24"="/obj/attack/disable","29"="/obj/attack/headbutt","36"="/obj/attack/amnesia","40"="/obj/attack/psychic","47"="/obj/attack/psych_up")
				P.egg_moves = list("/obj/attack/safeguard", "/obj/attack/belly_drum", "/obj/attack/stomp", "/obj/attack/future_sight", "/obj/attack/mud_sport", "/obj/attack/sleep_talk", "/obj/attack/snore")
				P.start_moves = list("/obj/attack/curse","/obj/attack/tackle","/obj/attack/yawn")
				P.type1 = WATER
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 32
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 0
				//Slowbro by level slowking by trade w/king's rock
				P.evo = "slowbro"
				P.evolevel = 37
				P.evotype = "level"
				P.bicon = "iconsb/3.dmi"
				P.boff = 28
				P.number = "079"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "slowpoke"
				P.moves = newlist(/obj/attack/ice_beam,/obj/attack/surf,/obj/attack/psychic,/obj/attack/calm_mind)
				P.ability = pick("Own Tempo","Oblivious")

			if("slowbro")
				P.stats = params2list("HP=95&attack=75&defense=110&speed=30&spec_att=100&spec_def=80&base_exp=164")
				P.learned_moves = list("6"="/obj/attack/growl","13"="/obj/attack/water_gun","17"="/obj/attack/confusion","24"="/obj/attack/disable","29"="/obj/attack/headbutt","37"="/obj/attack/withdraw","44"="/obj/attack/psychic","55"="/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/curse","/obj/attack/tackle","/obj/attack/growl","/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = PSYCHIC
				P.which_icon = 32
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/3.dmi"
				P.boff = 35
				P.number = "080"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "slowpoke"
				P.moves = newlist(/obj/attack/ice_beam,/obj/attack/surf,/obj/attack/psychic,/obj/attack/calm_mind)
				P.ability = pick("Own Tempo","Oblivious")

			if("slowking")
				P.stats = params2list("HP=95&attack=75&defense=80&speed=30&spec_att=100&spec_def=110&base_exp=164")
				P.learned_moves = list("6"="/obj/attack/growl","13"="/obj/attack/water_gun","17"="/obj/attack/confusion","24"="/obj/attack/disable","29"="/obj/attack/headbutt","36"="/obj/attack/amnesia","40"="/obj/attack/psychic","47"="/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/curse","/obj/attack/tackle")
				P.type1 = WATER
				P.type2 = PSYCHIC
				P.which_icon = 32
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/3.dmi"
				P.boff = 42
				P.number = "199"
				P.rareness = 70
				P.growth = "Med"
				P.lowevo = "slowpoke"
				P.moves = newlist(/obj/attack/flamethrower,/obj/attack/calm_mind,/obj/attack/psychic,/obj/attack/surf)
				P.ability = pick("Own Tempo","Oblivious")


			if("magnemite")
				P.stats = params2list("HP=25&attack=35&defense=70&speed=45&spec_att=95&spec_def=55&base_exp=89")
				P.learned_moves = list("6"="/obj/attack/thundershock","11"="/obj/attack/supersonic","16"="/obj/attack/sonic_boom","21"="/obj/attack/thunder_wave","26"="/obj/attack/spark","32"="/obj/attack/lock_on","38"="/obj/attack/swift","44"="/obj/attack/screech","50"="/obj/attack/zap_cannon")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/metal_sound")
				P.egg_moves = list()
				P.type1 = ELECTRIC
				P.type2 = STEEL
				P.level = _level
				P.which_icon = 14
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 18
				P.evo = "magneton"
				P.evolevel = 30
				P.bicon = "iconsb/16.dmi"
				P.boff = 21
				P.number = "081"
				P.growth = "Med"
				P.rareness = 190
				P.gender = NEUTER
				P.lowevo = "magnemite"
				P.moves = newlist(/obj/attack/rain_dance,/obj/attack/hidden_power,/obj/attack/thunder,/obj/attack/thunder_wave)
				P.ability = pick("Sturdy","Magnet Pull")

			if("magneton")
				P.stats = params2list("HP=50&attack=60&defense=95&speed=70&spec_att=120&spec_def=70&base_exp=161")
				P.learned_moves = list("6"="/obj/attack/thundershock","11"="/obj/attack/supersonic","16"="/obj/attack/sonic_boom","21"="/obj/attack/thunder_wave","26"="/obj/attack/spark","35"="/obj/attack/lock_on","44"="/obj/attack/swift","53"="/obj/attack/screech","62"="/obj/attack/zap_cannon")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/thundershock","/obj/attack/supersonic","/obj/attack/sonic_boom")
				P.type1 = ELECTRIC
				P.type2 = STEEL
				P.which_icon = 14
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/16.dmi"
				P.boff = 28
				P.number = "082"
				P.rareness = 60
				P.growth = "Med"
				P.gender = NEUTER
				P.lowevo = "magnemite"
				P.moves = newlist(/obj/attack/metal_sound,/obj/attack/hidden_power,/obj/attack/thunderbolt,/obj/attack/thunder_wave)
				P.ability = pick("Sturdy","Magnet Pull")

			if("farfetchd")
				P.stats = params2list("HP=52&attack=65&defense=55&speed=60&spec_att=58&spec_def=62&base_exp=94")
				P.learned_moves = list("6"="/obj/attack/sand_attack","11"="/obj/attack/leer","16"="/obj/attack/fury_attack","21"="/obj/attack/knock_off","26"="/obj/attack/fury_cutter","31"="/obj/attack/swords_dance","36"="/obj/attack/agility","41"="/obj/attack/slash","46"="/obj/attack/false_swipe")
				P.egg_moves = list("/obj/attack/mirror_move", "/obj/attack/gust", "/obj/attack/flail", "/obj/attack/quick_attack", "/obj/attack/foresight", "/obj/attack/steel_wing", "/obj/attack/featherdance", "/obj/attack/curse")
				P.start_moves = list("/obj/attack/peck")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/12.dmi"
				P.boff = 14
				P.number = "083"
				P.growth = "Med"
				P.lowevo = "farfetchd"
				P.moves = newlist(/obj/attack/protect,/obj/attack/toxic,/obj/attack/swords_dance,/obj/attack/aerial_ace)
				P.ability = pick("Inner Focus","Keen Eye")

			if("doduo")
				P.stats = params2list("HP=35&attack=85&defense=45&speed=75&spec_att=35&spec_def=35&base_exp=96")
				P.learned_moves = list("9"="/obj/attack/pursuit","13"="/obj/attack/fury_attack","21"="/obj/attack/tri_attack","25"="/obj/attack/rage","33"="/obj/attack/uproar","37"="/obj/attack/drill_peck","45"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/endeavor", "/obj/attack/supersonic", "/obj/attack/quick_attack")
				P.start_moves = list("/obj/attack/peck","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 0
				P.evo = "dodrio"
				P.evolevel = 31
				P.bicon = "iconsb/10.dmi"
				P.boff = 35
				P.number = "084"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "doduo"
				P.moves = newlist(/obj/attack/endeavor,/obj/attack/haze,/obj/attack/tri_attack,/obj/attack/drill_peck)
				P.ability = "Early Bird"

			if("dodrio")
				P.stats = params2list("HP=60&attack=110&defense=70&speed=100&spec_att=60&spec_def=60&base_exp=158")
				P.learned_moves = list("9"="/obj/attack/pursuit","13"="/obj/attack/fury_attack","21"="/obj/attack/tri_attack","25"="/obj/attack/rage","38"="/obj/attack/uproar","47"="/obj/attack/drill_peck","60"="/obj/attack/agility")
				P.start_moves = list("/obj/attack/peck","/obj/attack/growl","/obj/attack/pursuit","/obj/attack/fury_attack")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/10.dmi"
				P.boff = 42
				P.number = "085"
				P.growth = "Med"
				P.lowevo = "doduo"
				P.moves = newlist(/obj/attack/pursuit,/obj/attack/haze,/obj/attack/tri_attack,/obj/attack/drill_peck)
				P.ability = "Early Bird"

			if("seel")
				P.stats = params2list("HP=65&attack=45&defense=55&speed=45&spec_att=45&spec_def=70&base_exp=100")
				P.learned_moves = list("9"="/obj/attack/growl","17"="/obj/attack/icy_wind","21"="/obj/attack/aurora_beam","29"="/obj/attack/rest","37"="/obj/attack/take_down","41"="/obj/attack/ice_beam","49"="/obj/attack/safeguard")
				P.egg_moves = list("/obj/attack/encore", "/obj/attack/disable", "/obj/attack/lick", "/obj/attack/slam", "/obj/attack/horn_drill", "/obj/attack/perish_song", "/obj/attack/fake_out", "/obj/attack/icicle_spear")
				P.moves = newlist(/obj/attack/headbutt)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 26
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 12
				P.evo = "dewgong"
				P.evolevel = 34
				P.bicon = "iconsb/3.dmi"
				P.boff = 91
				P.number = "086"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "seel"
			//	P.moves = newlist(/obj/attack/safeguard,/obj/attack/perish_song,/obj/attack/ice_beam,/obj/attack/surf)
				P.ability = "Thick Fat"

			if("dewgong")
				P.stats = params2list("HP=90&attack=70&defense=80&speed=70&spec_att=70&spec_def=95&base_exp=176")
				P.learned_moves = list("9"="/obj/attack/growl","17"="/obj/attack/icy_wind","21"="/obj/attack/aurora_beam","29"="/obj/attack/rest","34"="/obj/attack/sheer_cold","42"="/obj/attack/take_down","51"="/obj/attack/ice_beam","64"="/obj/attack/safeguard")
				P.moves = newlist(/obj/attack/headbutt,/obj/attack/growl,/obj/attack/aurora_beam)
				P.type1 = WATER
				P.type2 = ICE
				P.which_icon = 26
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/3.dmi"
				P.boff = 98
				P.number = "087"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "seel"
			//	P.moves = newlist(/obj/attack/safeguard,/obj/attack/perish_song,/obj/attack/ice_beam,/obj/attack/surf)
				P.ability = "Thick Fat"

			if("grimer")
				P.stats = params2list("HP=80&attack=80&defense=50&speed=25&spec_att=40&spec_def=50&base_exp=90")
				P.learned_moves = list("4"="/obj/attack/harden","8"="/obj/attack/disable","13"="/obj/attack/sludge","19"="/obj/attack/minimize","26"="/obj/attack/screech","34"="/obj/attack/acid_armor","43"="/obj/attack/sludge_bomb","53"="/obj/attack/memento")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/mean_look", "/obj/attack/lick","/obj/attack/shadow_punch", "/obj/attack/curse", "/obj/attack/explosion", "/obj/attack/imprison")
				P.start_moves = list("/obj/attack/poison_gas","/obj/attack/pound")
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 31
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 24
				P.evo = "muk"
				P.evolevel = 38
				P.bicon = "iconsb/1.dmi"
				P.boff = 42
				P.number = "088"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "grimer"
				P.moves = newlist(/obj/attack/curse,/obj/attack/flamethrower,/obj/attack/brick_break,/obj/attack/sludge_bomb)
				P.ability = "Sticky Hold"

			if("muk")
				P.stats = params2list("HP=105&attack=105&defense=75&speed=50&spec_att=65&spec_def=100&base_exp=157")
				P.learned_moves = list("4"="/obj/attack/harden","8"="/obj/attack/disable","13"="/obj/attack/sludge","19"="/obj/attack/minimize","26"="/obj/attack/screech","34"="/obj/attack/acid_armor","47"="/obj/attack/sludge_bomb","61"="/obj/attack/memento")
				P.start_moves = list("/obj/attack/poison_gas","/obj/attack/pound","/obj/attack/harden")
				P.type1 = POISON
				P.type2 = null
				P.which_icon = 31
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/1.dmi"
				P.boff = 49
				P.number = "089"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "grimer"
				P.moves = newlist(/obj/attack/shadow_punch,/obj/attack/fire_blast,/obj/attack/brick_break,/obj/attack/sludge_bomb)
				P.ability = "Sticky Hold"

			if("shellder")
				P.stats = params2list("HP=30&attack=65&defense=100&speed=40&spec_att=45&spec_def=25&base_exp=97")
				P.learned_moves = list("8"="/obj/attack/icicle_spear","15"="/obj/attack/supersonic","22"="/obj/attack/aurora_beam","29"="/obj/attack/protect","36"="/obj/attack/leer","43"="/obj/attack/clamp","50"="/obj/attack/ice_beam")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/rapid_spin", "/obj/attack/barrier", "/obj/attack/bubblebeam", "/obj/attack/take_down", "/obj/attack/icicle_spear")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/withdraw")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 0
				P.stoneevo = WSTONE
				P.evo = "cloyster"
				P.evotype = "stone"
				P.bicon = "iconsb/3.dmi"
				P.boff = 77
				P.number = "090"
				P.growth = "Slow"
				P.rareness = 190
				P.lowevo = "shellder"
				P.moves = newlist(/obj/attack/surf,/obj/attack/toxic,/obj/attack/ice_beam,/obj/attack/spikes)
				P.ability = "Shell Armor"

			if("cloyster")
				P.stats = params2list("HP=50&attack=95&defense=180&speed=70&spec_att=85&spec_def=45&base_exp=203")
				P.learned_moves = list("33"="/obj/attack/spikes","50"="/obj/attack/spike_cannon")
				P.start_moves = list("/obj/attack/withdraw","/obj/attack/supersonic","/obj/attack/aurora_beam","/obj/attack/protect")
				P.type1 = WATER
				P.type2 = ICE
				P.which_icon = 25
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/3.dmi"
				P.boff = 84
				P.number = "091"
				P.rareness = 60
				P.growth = "Slow"
				P.lowevo = "shellder"
				P.moves = newlist(/obj/attack/surf,/obj/attack/toxic,/obj/attack/ice_beam,/obj/attack/spikes)
				P.ability = "Shell Armor"

			if("gastly")
				P.stats = params2list("HP=30&attack=35&defense=30&speed=80&spec_att=100&spec_def=35&base_exp=95")
				P.learned_moves = list("8"="/obj/attack/spite","13"="/obj/attack/curse","16"="/obj/attack/night_shade","21"="/obj/attack/confuse_ray","28"="/obj/attack/dream_eater","33"="/obj/attack/destiny_bond","36"="/obj/attack/shadow_ball","41"="/obj/attack/nightmare","48"="/obj/attack/mean_look")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/perish_song", "/obj/attack/psywave","/obj/attack/explosion", "/obj/attack/grudge", "/obj/attack/will_o_wisp", "/obj/attack/astonish")
				P.start_moves = list("/obj/attack/hypnosis","/obj/attack/lick")
				P.type1 = GHOST
				P.type2 = POISON
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 12
				P.evo = "haunter"
				P.evolevel = 25
				P.bicon = "iconsb/2.dmi"
				P.boff = 70
				P.number = "092"
				P.growth = "Para"
				P.rareness = 190
				P.lowevo = "gastly"
				P.moves = newlist(/obj/attack/curse,/obj/attack/will_o_wisp,/obj/attack/thunderbolt,/obj/attack/psychic)
				P.ability = "Levitate"

			if("haunter")
				P.stats = params2list("HP=45&attack=50&defense=45&speed=95&spec_att=115&spec_def=55&base_exp=126")
				P.learned_moves = list("8"="/obj/attack/spite","13"="/obj/attack/curse","16"="/obj/attack/night_shade","21"="/obj/attack/confuse_ray","25"="/obj/attack/shadow_punch","31"="/obj/attack/dream_eater","39"="/obj/attack/destiny_bond","45"="/obj/attack/shadow_ball","53"="/obj/attack/nightmare","64"="/obj/attack/mean_look")
				P.start_moves = list("/obj/attack/hypnosis","/obj/attack/lick","/obj/attack/spite")
				P.type1 = GHOST
				P.type2 = POISON
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 18
				P.evo = "gengar"
				P.evotype = "trade"
				P.bicon = "iconsb/2.dmi"
				P.boff = 77
				P.number = "093"
				P.rareness = 90
				P.growth = "Para"
				P.lowevo = "gastly"
				P.moves = newlist(/obj/attack/destiny_bond,/obj/attack/toxic,/obj/attack/shadow_ball,/obj/attack/psychic)
				P.ability = "Levitate"

			if("gengar")
				P.stats = params2list("HP=60&attack=65&defense=60&speed=110&spec_att=130&spec_def=75&base_exp=190")
				P.learned_moves = list("8"="/obj/attack/spite","13"="/obj/attack/curse","16"="/obj/attack/night_shade","21"="/obj/attack/confuse_ray","25"="/obj/attack/shadow_punch","31"="/obj/attack/dream_eater","39"="/obj/attack/destiny_bond","45"="/obj/attack/shadow_ball","53"="/obj/attack/nightmare","64"="/obj/attack/mean_look")
				P.start_moves = list("/obj/attack/hypnosis","/obj/attack/lick","/obj/attack/spite")
				P.type1 = GHOST
				P.type2 = POISON
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/2.dmi"
				P.boff = 84
				P.number = "094"
				P.growth = "Para"
				P.lowevo = "gastly"
				P.moves = newlist(/obj/attack/giga_drain,/obj/attack/toxic,/obj/attack/thunderbolt,/obj/attack/psychic)
				P.ability = "Levitate"

			if("onyx")
				P.stats = params2list("HP=35&attack=45&defense=160&speed=70&spec_att=30&spec_def=45&base_exp=108")
				P.learned_moves = list("8"="/obj/attack/bind","12"="/obj/attack/rock_throw","19"="/obj/attack/harden","23"="/obj/attack/rage","30"="/obj/attack/dragonbreath","34"="/obj/attack/sandstorm","41"="/obj/attack/slam","45"="/obj/attack/sand_tomb","52"="/obj/attack/crunch","56"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/flail", "/obj/attack/rock_slide","/obj/attack/explosion","/obj/attack/block")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/screech)
				P.type1 = ROCK
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 2
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 0
				P.evo = "steelix"
				P.evotype = "trade"
				P.bicon = "iconsb/15.dmi"
				P.boff = 49
				P.number = "095"
				P.growth = "Med"
				P.lowevo = "onyx"
				P.ability = pick("Rock Head","Sturdy")

			if("steelix")
				P.stats = params2list("HP=75&attack=85&defense=200&speed=30&spec_att=55&spec_def=65&base_exp=196")
				P.learned_moves = list("8"="/obj/attack/bind","12"="/obj/attack/rock_throw","19"="/obj/attack/harden","23"="/obj/attack/rage","30"="/obj/attack/dragonbreath","34"="/obj/attack/sandstorm","41"="/obj/attack/slam","45"="/obj/attack/sand_tomb","52"="/obj/attack/crunch","56"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/screech")
				P.type1 = GROUND
				P.type2 = STEEL
				P.which_icon = 2
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/15.dmi"
				P.boff = 56
				P.number = "208"
				P.rareness = 25
				P.growth = "Med"
				P.lowevo = "onyx"
				P.moves = newlist(/obj/attack/crunch,/obj/attack/rock_slide,/obj/attack/sandstorm,/obj/attack/earthquake)
				P.ability = pick("Rock Head","Sturdy")


			if("drowzee")
				P.stats = params2list("HP=60&attack=48&defense=45&speed=42&spec_att=43&spec_def=90&base_exp=102")
				P.learned_moves = list("7"="/obj/attack/disable","11"="/obj/attack/confusion","17"="/obj/attack/headbutt","21"="/obj/attack/poison_gas","27"="/obj/attack/meditate","31"="/obj/attack/psychic","37"="/obj/attack/psych_up","41"="/obj/attack/swagger","44"="/obj/attack/dream_eater","47"="/obj/attack/future_sight")
				P.egg_moves = list("/obj/attack/barrier", "/obj/attack/assist", "/obj/attack/fire_punch", "/obj/attack/thunderpunch", "/obj/attack/ice_punch")
				P.start_moves = list("/obj/attack/pound","/obj/attack/hypnosis")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 12
				P.evo = "hypno"
				P.evolevel = 26
				P.bicon = "iconsb/2.dmi"
				P.boff = 56
				P.number = "096"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "drowzee"
				P.moves = newlist(/obj/attack/thunderpunch,/obj/attack/ice_punch,/obj/attack/calm_mind,/obj/attack/psychic)
				P.ability = "Insomnia"

			if("hypno")
				P.stats = params2list("HP=85&attack=73&defense=70&speed=67&spec_att=73&spec_def=115&base_exp=165")
				P.learned_moves = list("7"="/obj/attack/disable","11"="/obj/attack/confusion","17"="/obj/attack/headbutt","21"="/obj/attack/poison_gas","29"="/obj/attack/meditate","35"="/obj/attack/psychic","43"="/obj/attack/psych_up","45"="/obj/attack/swagger","51"="/obj/attack/dream_eater","57"="/obj/attack/future_sight")
				P.start_moves = list("/obj/attack/pound","/obj/attack/hypnosis","/obj/attack/disable","/obj/attack/confusion")
				P.type1 = PSYCHIC
				P.type2 = null
				P.which_icon = 1
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/2.dmi"
				P.boff = 63
				P.number = "097"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "drowzee"
				P.moves = newlist(/obj/attack/attract,/obj/attack/ice_punch,/obj/attack/calm_mind,/obj/attack/psychic)
				P.ability = "Insomnia"

			if("krabby")
				P.stats = params2list("HP=30&attack=105&defense=90&speed=50&spec_att=25&spec_def=25&base_exp=115")
				P.learned_moves = list("5"="/obj/attack/leer","12"="/obj/attack/vicegrip","16"="/obj/attack/harden","23"="/obj/attack/mud_shot","29"="/obj/attack/stomp","34"="/obj/attack/guillotine","38"="/obj/attack/protect","45"="/obj/attack/crabhammer","49"="/obj/attack/flail")
				P.egg_moves = list("/obj/attack/dig", "/obj/attack/haze", "/obj/attack/flail"," /obj/attack/slam", "/obj/attack/amnesia"," /obj/attack/knock_off", "/obj/attack/swords_dance")
				P.moves = newlist(/obj/attack/bubble)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 24
				P.evo = "kingler"
				P.evolevel = 28
				P.bicon = "iconsb/3.dmi"
				P.boff = 63
				P.number = "098"
				P.growth = "Med"
				P.rareness = 215
				P.lowevo = "krabby"
			//	P.moves = newlist(/obj/attack/swords_dance,/obj/attack/dig,/obj/attack/amnesia,/obj/attack/surf)
				P.ability = "Shell Armor"

			if("kingler")
				P.stats = params2list("HP=55&attack=120&defense=115&speed=75&spec_att=50&spec_def=50&base_exp=206")
				P.learned_moves = list("5"="/obj/attack/leer","12"="/obj/attack/vicegrip","16"="/obj/attack/harden","23"="/obj/attack/mud_shot","29"="/obj/attack/stomp","38"="/obj/attack/guillotine","42"="/obj/attack/protect","57"="/obj/attack/crabhammer","65"="/obj/attack/flail")
				P.moves = newlist(/obj/attack/bubble,/obj/attack/leer,/obj/attack/vicegrip)
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 25
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/3.dmi"
				P.boff = 70
				P.number = "099"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "krabby"
			//	P.moves = newlist(/obj/attack/swords_dance,/obj/attack/stomp,/obj/attack/amnesia,/obj/attack/surf)
				P.ability = "Shell Armor"

			if("voltorb")
				P.stats = params2list("HP=40&attack=30&defense=50&speed=100&spec_att=55&spec_def=55&base_exp=103")
				P.learned_moves = list("8"="/obj/attack/screech","15"="/obj/attack/sonic_boom","21"="/obj/attack/spark","27"="/obj/attack/selfdestruct","32"="/obj/attack/rollout","37"="/obj/attack/light_screen","42"="/obj/attack/swift","46"="/obj/attack/explosion","49"="/obj/attack/mirror_coat")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/tackle","/obj/attack/charge")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level

				P.which_icon = 14
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 0
				P.evo = "electrode"
				P.evolevel = 30
				P.bicon = "iconsb/16.dmi"
				P.boff = 35
				P.number = "100"
				P.growth = "Med"
				P.rareness = 190
				P.gender = NEUTER
				P.lowevo = "voltorb"
				P.moves = newlist(/obj/attack/rollout,/obj/attack/thunder_wave,/obj/attack/thunderbolt,/obj/attack/selfdestruct)
				P.ability = pick("Static","Soundproof")

			if("electrode")
				P.stats = params2list("HP=60&attack=50&defense=70&speed=140&spec_att=80&spec_def=80&base_exp=150")
				P.learned_moves = list("8"="/obj/attack/screech","15"="/obj/attack/sonic_boom","21"="/obj/attack/spark","27"="/obj/attack/selfdestruct","34"="/obj/attack/rollout","41"="/obj/attack/light_screen","48"="/obj/attack/swift","54"="/obj/attack/explosion","59"="/obj/attack/mirror_coat")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/screech","/obj/attack/sonic_boom","/obj/attack/selfdestruct")
				P.type1 = ELECTRIC
				P.type2 = null
				P.which_icon = 14
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/16.dmi"
				P.boff = 42
				P.number = "101"
				P.rareness = 60
				P.growth = "Med"
				P.gender = NEUTER
				P.lowevo = "voltorb"
				P.moves = newlist(/obj/attack/rollout,/obj/attack/thunder_wave,/obj/attack/thunderbolt,/obj/attack/mirror_coat)
				P.ability = pick("Static","Soundproof")

			if("exeggcute")
				P.stats = params2list("HP=60&attack=40&defense=80&speed=40&spec_att=60&spec_def=45&base_exp=98")
				P.learned_moves = list("7"="/obj/attack/reflect","13"="/obj/attack/leech_seed","19"="/obj/attack/confusion","25"="/obj/attack/stun_spore","31"="/obj/attack/poisonpowder","37"="/obj/attack/sleep_powder","43"="/obj/attack/solarbeam")
				P.egg_moves = list("/obj/attack/ancientpower", "/obj/attack/synthesis", "/obj/attack/moonlight", "/obj/attack/reflect", "/obj/attack/curse", "/obj/attack/psych_up", "/obj/attack/ingrain")
				P.start_moves = list("/obj/attack/barrage","/obj/attack/hypnosis","/obj/attack/uproar")
				P.type1 = GRASS
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 12
				P.stoneevo = LSTONE
				P.evo = "exeggutor"
				P.evotype = "stone"
				P.bicon = "iconsb/9.dmi"
				P.boff = 70
				P.number = "102"
				P.growth = "Slow"
				P.rareness = 90
				P.lowevo = "exeggcute"
				P.moves = newlist(/obj/attack/leech_seed,/obj/attack/giga_drain,/obj/attack/sleep_powder,/obj/attack/psychic)
				P.ability = "Chlorophyll"

			if("exeggutor")
				P.stats = params2list("HP=95&attack=95&defense=85&speed=55&spec_att=125&spec_def=65&base_exp=212")
				P.learned_moves = list("19"="/obj/attack/stomp","31"="/obj/attack/egg_bomb")
				P.start_moves = list("/obj/attack/barrage","/obj/attack/hypnosis","/obj/attack/confusion")
				P.type1 = GRASS
				P.type2 = PSYCHIC
				P.which_icon = 19
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/9.dmi"
				P.boff = 77
				P.number = "103"
				P.growth = "Slow"
				P.lowevo = "exeggcute"
				P.moves = newlist(/obj/attack/ancientpower,/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/psychic)
				P.ability = "Chlorophyll"

			if("cubone")
				P.stats = params2list("HP=50&attack=50&defense=95&speed=35&spec_att=40&spec_def=50&base_exp=87")
				P.learned_moves = list("5"="/obj/attack/tail_whip","9"="/obj/attack/bone_club","13"="/obj/attack/headbutt","17"="/obj/attack/leer","21"="/obj/attack/focus_energy","25"="/obj/attack/bonemerang","29"="/obj/attack/rage","33"="/obj/attack/false_swipe","37"="/obj/attack/thrash","41"="/obj/attack/bone_rush","45"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/rock_slide", "/obj/attack/ancientpower", "/obj/attack/belly_drum", "/obj/attack/perish_song","/obj/attack/skull_bash","/obj/attack/swords_dance")
				P.start_moves = list("/obj/attack/growl")
				P.type1 = GROUND
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 24
				P.evo = "marowak"
				P.evolevel = 28
				P.bicon = "iconsb/15.dmi"
				P.boff = 63
				P.number = "104"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "cubone"
				P.moves = newlist(/obj/attack/swords_dance,/obj/attack/counter,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = "Rock Head"

			if("marowak")
				P.stats = params2list("HP=60&attack=80&defense=110&speed=45&spec_att=50&spec_def=80&base_exp=124")
				P.learned_moves = list("5"="/obj/attack/tail_whip","9"="/obj/attack/bone_club","13"="/obj/attack/headbutt","17"="/obj/attack/leer","21"="/obj/attack/focus_energy","25"="/obj/attack/bonemerang","32"="/obj/attack/rage","39"="/obj/attack/false_swipe","46"="/obj/attack/thrash","53"="/obj/attack/bone_rush","61"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/growl","/obj/attack/tail_whip","/obj/attack/bone_club","/obj/attack/headbutt")
				P.type1 = GROUND
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/15.dmi"
				P.boff = 70
				P.number = "105"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "cubone"
				P.moves = newlist(/obj/attack/brick_break,/obj/attack/aerial_ace,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = "Rock Head"

			if("hitmonlee")
				P.stats = params2list("HP=50&attack=120&defense=53&speed=87&spec_att=35&spec_def=110&base_exp=139")
				P.learned_moves = list("6"="/obj/attack/meditate","11"="/obj/attack/rolling_kick","16"="/obj/attack/jump_kick","20"="/obj/attack/brick_break","26"="/obj/attack/hi_jump_kick","31"="/obj/attack/mind_reader","36"="/obj/attack/foresight","41"="/obj/attack/endure","46"="/obj/attack/mega_kick","51"="/obj/attack/reversal")
				P.start_moves = list("/obj/attack/double_kick","/obj/attack/revenge")
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 0
				P.bicon = "iconsb/14.dmi"
				P.boff = 28
				P.number = "106"
				P.growth = "Med"
				P.gender = MALE
				P.lowevo = "tyrogue"
				P.moves = newlist(/obj/attack/reversal,/obj/attack/endure,/obj/attack/brick_break,/obj/attack/bulk_up)
				P.ability = "Limber"

			if("hitmonchan")
				P.stats = params2list("HP=50&attack=105&defense=79&speed=76&spec_att=35&spec_def=110&base_exp=140")
				P.learned_moves = list("7"="/obj/attack/agility","13"="/obj/attack/pursuit","20"="/obj/attack/mach_punch","26"="/obj/attack/thunderpunch*/obj/attack/fire_punch*/obj/attack/ice_punch","32"="/obj/attack/sky_uppercut","38"="/obj/attack/detect","44"="/obj/attack/mega_punch","50"="/obj/attack/counter")
				P.start_moves = list("/obj/attack/comet_punch","/obj/attack/revenge")
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/14.dmi"
				P.boff = 21
				P.number = "107"
				P.growth = "Med"
				P.gender = MALE
				P.lowevo = "tyrogue"
				P.moves = newlist(/obj/attack/counter,/obj/attack/mach_punch,/obj/attack/brick_break,/obj/attack/bulk_up)
				P.ability = "Keen Eye"

			if("tyrogue")
				P.stats = params2list("HP=35&attack=35&defense=35&speed=35&spec_att=35&spec_def=35&base_exp=91")
				P.learned_moves = list()
				P.egg_moves = list("/obj/attack/helping_hand", "/obj/attack/mind_reader", "/obj/attack/hi_jump_kick", "/obj/attack/mach_punch")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 36
				//Special evo
				P.evolevel = 20
				P.bicon = "iconsb/14.dmi"
				P.boff = 35
				P.number = "236"
				P.growth = "Med"
				P.rareness = 75
				P.gender = MALE
				P.ability = "Guts"

			if("hitmontop")
				P.stats = params2list("HP=50&attack=95&defense=95&speed=70&spec_att=35&spec_def=110&base_exp=138")
				P.learned_moves = list("7"="/obj/attack/focus_energy","13"="/obj/attack/pursuit","19"="/obj/attack/quick_attack","25"="/obj/attack/rapid_spin","37"="/obj/attack/agility","43"="/obj/attack/detect","49"="/obj/attack/endeavor")
				P.start_moves = list("/obj/attack/rolling_kick","/obj/attack/revenge")
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/14.dmi"
				P.boff = 42
				P.number = "237"
				P.growth = "Med"
				P.gender = MALE
				P.lowevo = "tyrogue"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/agility,/obj/attack/endeavor,/obj/attack/hi_jump_kick)
				P.ability = "Intimidate"


			if("lickitung")
				P.stats = params2list("HP=90&attack=55&defense=75&speed=30&spec_att=60&spec_def=75&base_exp=127")
				P.learned_moves = list("7"="/obj/attack/supersonic","12"="/obj/attack/defense_curl","18"="/obj/attack/knock_off","19"="/obj/attack/stomp","25"="/obj/attack/wrap","31"="/obj/attack/disable","37"="/obj/attack/slam","43"="/obj/attack/screech")
				P.egg_moves = list("/obj/attack/belly_drum", "/obj/attack/magnitude", "/obj/attack/body_slam")
				P.start_moves = list("/obj/attack/lick")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/11.dmi"
				P.boff = 28
				P.number = "108"
				P.growth = "Med"
				P.lowevo = "lickitung"
				P.moves = newlist(/obj/attack/body_slam,/obj/attack/curse,/obj/attack/shadow_ball,/obj/attack/earthquake)
				P.ability = pick("Own Tempo","Oblivious")

			if("koffing")
				P.stats = params2list("HP=40&attack=65&defense=95&speed=35&spec_att=60&spec_def=45&base_exp=114")
				P.learned_moves = list("9"="/obj/attack/smog","17"="/obj/attack/selfdestruct","21"="/obj/attack/sludge","25"="/obj/attack/smokescreen","33"="/obj/attack/haze","41"="/obj/attack/explosion","45"="/obj/attack/destiny_bond","49"="/obj/attack/memento")
				P.egg_moves = list("/obj/attack/pain_split", "/obj/attack/screech", "/obj/attack/psybeam", "/obj/attack/psywave", "/obj/attack/destiny_bond", "/obj/attack/will_o_wisp")
				P.start_moves = list("/obj/attack/poison_gas","/obj/attack/tackle")
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 31
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 18
				P.evo = "weezing"
				P.evolevel = 35
				P.bicon = "iconsb/1.dmi"
				P.boff = 56
				P.number = "109"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "koffing"
				P.moves = newlist(/obj/attack/haze,/obj/attack/explosion,/obj/attack/flamethrower,/obj/attack/sludge_bomb)
				P.ability = "Levitate"

			if("weezing")
				P.stats = params2list("HP=65&attack=90&defense=129&speed=60&spec_att=85&spec_def=70&base_exp=173")
				P.learned_moves = list("9"="/obj/attack/smog","17"="/obj/attack/selfdestruct","21"="/obj/attack/sludge","25"="/obj/attack/smokescreen","33"="/obj/attack/haze","44"="/obj/attack/explosion","51"="/obj/attack/destiny_bond","58"="/obj/attack/memento")
				P.start_moves = list("/obj/attack/poison_gas","/obj/attack/tackle","/obj/attack/smog","/obj/attack/selfdestruct")
				P.type1 = POISON
				P.type2 = null
				P.which_icon = 31
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/1.dmi"
				P.boff = 63
				P.number = "110"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "koffing"
				P.moves = newlist(/obj/attack/haze,/obj/attack/explosion,/obj/attack/will_o_wisp,/obj/attack/sludge_bomb)
				P.ability = "Levitate"

			if("rhyhorn")
				P.stats = params2list("HP=80&attack=85&defense=95&speed=25&spec_att=30&spec_def=30&base_exp=135")
				P.learned_moves = list("10"="/obj/attack/stomp","15"="/obj/attack/fury_attack","24"="/obj/attack/scary_face","29"="/obj/attack/rock_blast","38"="/obj/attack/horn_drill","43"="/obj/attack/take_down","52"="/obj/attack/earthquake","57"="/obj/attack/megahorn")
				P.egg_moves = list("/obj/attack/swords_dance", "/obj/attack/crush_claw", "/obj/attack/curse", "/obj/attack/crunch", "/obj/attack/reversal", "/obj/attack/magnitude","/obj/attack/rock_slide")
				P.start_moves = list("/obj/attack/horn_attack","/obj/attack/tail_whip")
				P.type1 = ROCK
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 0
				P.evo = "rhydon"
				P.evolevel = 42
				P.bicon = "iconsb/15.dmi"
				P.boff = 77
				P.number = "111"
				P.growth = "Slow"
				P.rareness = 120
				P.lowevo = "rhyhorn"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/megahorn,/obj/attack/rock_blast,/obj/attack/earthquake)
				P.ability = "Rock Head"

			if("rhydon")
				P.stats = params2list("HP=105&attack=130&defense=120&speed=40&spec_att=45&spec_def=45&base_exp=204")
				P.learned_moves = list("10"="/obj/attack/stomp","15"="/obj/attack/fury_attack","24"="/obj/attack/scary_face","29"="/obj/attack/rock_blast","38"="/obj/attack/horn_drill","46"="/obj/attack/take_down","58"="/obj/attack/earthquake","66"="/obj/attack/megahorn")
				P.start_moves = list("/obj/attack/horn_attack","/obj/attack/tail_whip","/obj/attack/stomp","/obj/attack/fury_attack")
				P.type1 = ROCK
				P.type2 = GROUND
				P.which_icon = 30
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/15.dmi"
				P.boff = 84
				P.number = "112"
				P.rareness = 60
				P.growth = "Slow"
				P.lowevo = "rhyhorn"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/megahorn,/obj/attack/rock_blast,/obj/attack/earthquake)
				P.ability = "Rock Head"

			if("chansey")
				P.stats = params2list("HP=250&attack=5&defense=5&speed=50&spec_att=35&spec_def=105&base_exp=255")
				P.learned_moves = list("5"="/obj/attack/tail_whip","9"="/obj/attack/softboiled","13"="/obj/attack/doubleslap","17"="/obj/attack/minimize","23"="/obj/attack/sing","29"="/obj/attack/egg_bomb","35"="/obj/attack/defense_curl","41"="/obj/attack/light_screen","57"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/heal_bell", "/obj/attack/present", "/obj/attack/metronome", "/obj/attack/aromatherapy", "/obj/attack/substitute")
				P.start_moves = list("/obj/attack/pound","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 12
				P.evo = "blissey"
				P.evotype = "happy"
				P.bicon = "iconsb/11.dmi"
				P.number = "113"
				P.growth = "Fast"
				P.rareness = 30
				P.gender = FEMALE
				P.lowevo = "chansey"
				P.ability = pick("Natural Cure","Serene Grace")

			if("blissey")
				P.stats = params2list("HP=255&attack=10&defense=10&speed=55&spec_att=75&spec_def=135&base_exp=255")
				P.learned_moves = list("4"="/obj/attack/tail_whip","7"="/obj/attack/refresh","10"="/obj/attack/softboiled","13"="/obj/attack/doubleslap","18"="/obj/attack/minimize","23"="/obj/attack/sing","28"="/obj/attack/egg_bomb","33"="/obj/attack/defense_curl","40"="/obj/attack/light_screen","47"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/pound","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 10
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/11.dmi"
				P.boff = 7
				P.number = "242"
				P.rareness = 30
				P.growth = "Fast"
				P.gender = FEMALE
				P.lowevo = "chansey"
				P.moves = newlist(/obj/attack/egg_bomb,/obj/attack/aromatherapy,/obj/attack/flamethrower,/obj/attack/softboiled)
				P.ability = pick("Natural Cure","Serene Grace")


			if("tangela")
				P.stats = params2list("HP=65&attack=55&defense=115&speed=60&spec_att=100&spec_def=40&base_exp=166")
				P.learned_moves = list("4"="/obj/attack/sleep_powder","10"="/obj/attack/absorb","13"="/obj/attack/growth","19"="/obj/attack/poisonpowder","22"="/obj/attack/vine_whip","28"="/obj/attack/bind","31"="/obj/attack/mega_drain","37"="/obj/attack/stun_spore","40"="/obj/attack/slam","46"="/obj/attack/tickle")
				P.egg_moves = list("/obj/attack/flail", "/obj/attack/amnesia", "/obj/attack/confusion", "/obj/attack/reflect", "/obj/attack/mega_drain", "/obj/attack/nature_power", "/obj/attack/leech_seed")
				P.start_moves = list("/obj/attack/constrict","/obj/attack/ingrain")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/9.dmi"
				P.boff = 84
				P.number = "114"
				P.growth = "Med"
				P.lowevo = "tangela"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/leech_seed,/obj/attack/toxic)
				P.ability = "Chlorophyll"

			if("kangaskhan")
				P.stats = params2list("HP=105&attack=95&defense=80&speed=90&spec_att=40&spec_def=80&base_exp=175")
				P.learned_moves = list("7"="/obj/attack/bite","13"="/obj/attack/tail_whip","19"="/obj/attack/fake_out","25"="/obj/attack/mega_punch","31"="/obj/attack/rage","37"="/obj/attack/endure","43"="/obj/attack/dizzy_punch","49"="/obj/attack/reversal")
				P.egg_moves = list("/obj/attack/disable", "/obj/attack/focus_energy", "/obj/attack/safeguard", "/obj/attack/stomp", "/obj/attack/foresight", "/obj/attack/crush_claw", "/obj/attack/substitute", "/obj/attack/counter")
				P.start_moves = list("/obj/attack/comet_punch","/obj/attack/leer")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/11.dmi"
				P.boff = 35
				P.number = "115"
				P.growth = "Med"
				P.gender = FEMALE
				P.lowevo = "kangaskhan"
				P.moves = newlist(/obj/attack/focus_punch,/obj/attack/substitute,/obj/attack/dizzy_punch,/obj/attack/earthquake)
				P.ability = "Early Bird"

			if("horsea")
				P.stats = params2list("HP=30&attack=40&defense=70&speed=60&spec_att=70&spec_def=25&base_exp=83")
				P.learned_moves = list("8"="/obj/attack/smokescreen","15"="/obj/attack/leer","22"="/obj/attack/water_gun","29"="/obj/attack/twister","36"="/obj/attack/agility","43"="/obj/attack/hydro_pump","50"="/obj/attack/dragon_dance")
				P.egg_moves = list("/obj/attack/aurora_beam", "/obj/attack/octazooka", "/obj/attack/disable", "/obj/attack/flail", "/obj/attack/splash", "/obj/attack/dragon_rage", "/obj/attack/dragonbreath")
				P.moves = newlist(/obj/attack/bubble)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 0
				P.evo = "seadra"
				P.evolevel = 32
				P.bicon = "iconsb/7.dmi"
				P.boff = 63
				P.number = "116"
				P.growth = "Med"
				P.rareness = 215
				P.lowevo = "horsea"
				P.ability = "Swift Swim"

			if("seadra")
				P.stats = params2list("HP=55&attack=65&defense=95&speed=85&spec_att=95&spec_def=45&base_exp=155")
				P.learned_moves = list("8"="/obj/attack/smokescreen","15"="/obj/attack/leer","22"="/obj/attack/water_gun","29"="/obj/attack/twister","40"="/obj/attack/agility","51"="/obj/attack/hydro_pump","62"="/obj/attack/dragon_dance")
				P.moves = newlist(/obj/attack/bubble,/obj/attack/smokescreen,/obj/attack/leer,/obj/attack/water_gun)
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 16
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 6
				P.evo = "kingdra"
				P.evotype = "trade"
				P.bicon = "iconsb/7.dmi"
				P.boff = 70
				P.number = "117"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "horsea"
				P.ability = "Poison Point"

			if("kingdra")
				P.stats = params2list("HP=75&attack=95&defense=95&speed=85&spec_att=95&spec_def=95&base_exp=207")
				P.learned_moves = list("8"="/obj/attack/smokescreen","15"="/obj/attack/leer","22"="/obj/attack/water_gun","29"="/obj/attack/twister","40"="/obj/attack/agility","51"="/obj/attack/hydro_pump","62"="/obj/attack/dragon_dance")
				P.start_moves = list("/obj/attack/bubble","/obj/attack/smokescreen","/obj/attack/leer","/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = DRAGON
				P.which_icon = 11
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/12.dmi"
				P.boff = 105
				P.number = "230"
				P.growth = "Med"
				P.lowevo = "horsea"
				P.moves = newlist(/obj/attack/smokescreen,/obj/attack/dragonbreath,/obj/attack/ice_beam,/obj/attack/surf)
				P.ability = "Swift Swim"

			if("goldeen")
				P.stats = params2list("HP=45&attack=67&defense=60&speed=63&spec_att=35&spec_def=50&base_exp=111")
				P.learned_moves = list("10"="/obj/attack/supersonic","15"="/obj/attack/horn_attack","24"="/obj/attack/flail","29"="/obj/attack/fury_attack","38"="/obj/attack/waterfall","43"="/obj/attack/horn_drill","52"="/obj/attack/agility","57"="/obj/attack/megahorn")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/psybeam", "/obj/attack/hydro_pump", "/obj/attack/mud_sport", "/obj/attack/sleep_talk")
				P.start_moves = list("/obj/attack/peck","/obj/attack/tail_whip","/obj/attack/water_sport")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 18
				P.evo = "seaking"
				P.evolevel = 33
				P.bicon = "iconsb/7.dmi"
				P.boff = 49
				P.number = "118"
				P.growth = "Med"
				P.rareness = 215
				P.lowevo = "goldeen"
				P.ability = pick("Swift Swim","Water Veil")

			if("seaking")
				P.stats = params2list("HP=80&attack=92&defense=65&speed=68&spec_att=65&spec_def=80&base_exp=170")
				P.learned_moves = list("10"="/obj/attack/supersonic","15"="/obj/attack/horn_attack","24"="/obj/attack/flail","29"="/obj/attack/fury_attack","41"="/obj/attack/waterfall","49"="/obj/attack/horn_drill","61"="/obj/attack/agility","69"="/obj/attack/megahorn")
				P.start_moves = list("/obj/attack/peck","/obj/attack/tail_whip","/obj/attack/water_sport")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 16
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/7.dmi"
				P.boff = 56
				P.number = "119"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "goldeen"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/megahorn,/obj/attack/hydro_pump,/obj/attack/rain_dance)
				P.ability = pick("Swift Swim","Water Veil")

			if("staryu")
				P.stats = params2list("HP=30&attack=45&defense=55&speed=85&spec_att=70&spec_def=55&base_exp=106")
				P.learned_moves = list("6"="/obj/attack/water_gun","10"="/obj/attack/rapid_spin","15"="/obj/attack/recover","19"="/obj/attack/camouflage","24"="/obj/attack/swift","28"="/obj/attack/bubblebeam","33"="/obj/attack/minimize","37"="/obj/attack/light_screen","42"="/obj/attack/cosmic_power","46"="/obj/attack/hydro_pump")
				P.egg_moves = list()
				P.moves = newlist(/obj/attack/tackle,/obj/attack/water_gun)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 28
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 0
			//	P.stoneevo = WSTONE
				P.evo = "starmie"
				P.evolevel = 36
			//	P.evotype = "stone"
				P.bicon = "iconsb/7.dmi"
				P.boff = 35
				P.number = "120"
				P.growth = "Slow"
				P.rareness = 215
				P.gender = NEUTER
				P.lowevo = "staryu"
			//	P.moves = newlist(/obj/attack/thunderbolt,/obj/attack/ice_beam,/obj/attack/confuse_ray,/obj/attack/surf)
				P.ability = "Natural Cure"

			if("starmie")
				P.stats = params2list("HP=60&attack=75&defense=85&speed=115&spec_att=100&spec_def=85&base_exp=207")
				P.learned_moves = list("33"="/obj/attack/confuse_ray")
				P.start_moves = list("/obj/attack/water_gun","/obj/attack/rapid_spin","/obj/attack/recover","/obj/attack/swift")
				P.type1 = WATER
				P.type2 = PSYCHIC
				P.which_icon = 28
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/7.dmi"
				P.boff = 42
				P.number = "121"
				P.rareness = 60
				P.growth = "Slow"
				P.gender = NEUTER
				P.lowevo = "staryu"
				P.moves = newlist(/obj/attack/thunderbolt,/obj/attack/ice_beam,/obj/attack/psychic,/obj/attack/surf)
				P.ability = "Natural Cure"

			if("mrmime")
				P.stats = params2list("HP=40&attack=45&defense=65&speed=90&spec_att=100&spec_def=120&base_exp=136")
				P.learned_moves = list("8"="/obj/attack/substitute","12"="/obj/attack/meditate","15"="/obj/attack/doubleslap","19"="/obj/attack/light_screen*/obj/attack/reflect","22"="/obj/attack/magical_leaf","26"="/obj/attack/encore","29"="/obj/attack/psybeam","36"="/obj/attack/trick","40"="/obj/attack/role_play","43"="/obj/attack/psychic","47"="/obj/attack/baton_pass","50"="/obj/attack/safeguard")
				P.egg_moves = list("/obj/attack/hypnosis", "/obj/attack/future_sight", "/obj/attack/mimic","/obj/attack/fake_out", "/obj/attack/psych_up", "/obj/attack/trick")
				P.start_moves = list("/obj/attack/barrier","/obj/attack/confusion")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/5.dmi"
				P.boff = 56
				P.number = "122"
				P.growth = "Med"
				P.lowevo = "mrmime"
				P.moves = newlist(/obj/attack/thunderbolt,/obj/attack/barrier,/obj/attack/psychic,/obj/attack/calm_mind)
				P.ability = "Soundproof"

			if("scyther")
				P.stats = params2list("HP=70&attack=110&defense=80&speed=105&spec_att=55&spec_def=80&base_exp=187")
				P.learned_moves = list("6"="/obj/attack/focus_energy","11"="/obj/attack/pursuit","16"="/obj/attack/false_swipe","21"="/obj/attack/agility","26"="/obj/attack/wing_attack","31"="/obj/attack/slash","36"="/obj/attack/swords_dance","41"="/obj/attack/double_team","46"="/obj/attack/fury_cutter")
				P.egg_moves = list("/obj/attack/counter", "/obj/attack/razor_wind", "/obj/attack/reversal", "/obj/attack/safeguard", "/obj/attack/baton_pass", "/obj/attack/light_screen", "/obj/attack/silver_wind", "/obj/attack/endure")
				P.start_moves = list("/obj/attack/quick_attack","/obj/attack/leer")
				P.type1 = BUG
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 0
				P.evo = "scizor"
				P.evolevel = 32
			//	P.evotype = "trade"
				P.bicon = "iconsb/5.dmi"
				P.boff = 42
				P.number = "123"
				P.growth = "Med"
				P.lowevo = "scyther"
				P.ability = "Swarm"

			if("scizor")
				P.stats = params2list("HP=70&attack=130&defense=100&speed=65&spec_att=55&spec_def=80&base_exp=200")
				P.learned_moves = list("6"="/obj/attack/focus_energy","11"="/obj/attack/pursuit","16"="/obj/attack/false_swipe","21"="/obj/attack/agility","26"="/obj/attack/wing_attack","31"="/obj/attack/slash","36"="/obj/attack/swords_dance","41"="/obj/attack/iron_defense","46"="/obj/attack/fury_cutter")
				P.start_moves = list("/obj/attack/quick_attack","/obj/attack/leer")
				P.type1 = BUG
				P.type2 = STEEL
				P.which_icon = 18
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/5.dmi"
				P.boff = 49
				P.number = "212"
				P.rareness = 25
				P.growth = "Med"
				P.lowevo = "scyther"
				P.moves = newlist(/obj/attack/swords_dance,/obj/attack/agility,/obj/attack/steel_wing,/obj/attack/fury_cutter)
				P.ability = "Swarm"


			if("jynx")
				P.stats = params2list("HP=65&attack=50&defense=35&speed=95&spec_att=115&spec_def=95&base_exp=137")
				P.learned_moves = list("9"="/obj/attack/lovely_kiss","13"="/obj/attack/powder_snow","21"="/obj/attack/double_slap","25"="/obj/attack/ice_punch","35"="/obj/attack/mean_look","41"="/obj/attack/fake_tears","51"="/obj/attack/body_slam","57"="/obj/attack/perish_song","67"="/obj/attack/blizzard")
				P.start_moves = list("/obj/attack/pound","/obj/attack/lick")
				P.type1 = ICE
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 1
				P.number = "124"
				P.growth = "Med"
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/5.dmi"
				P.number = "124"
				P.growth = "Med"
				P.gender = FEMALE
				P.lowevo = "smoochum"
				P.moves = newlist(/obj/attack/perish_song,/obj/attack/ice_beam,/obj/attack/mean_look,/obj/attack/psychic)
				P.ability = "Oblivious"

			if("smoochum")
				P.stats = params2list("HP=45&attack=30&defense=15&speed=65&spec_att=65&spec_def=85&base_exp=87")
				P.learned_moves = list("9"="/obj/attack/sweet_kiss","13"="/obj/attack/powder_snow","21"="/obj/attack/confusion","25"="/obj/attack/sing","33"="/obj/attack/mean_look","37"="/obj/attack/fake_tears","45"="/obj/attack/psychic","49"="/obj/attack/perish_song","57"="/obj/attack/blizzard")
				P.egg_moves = list("/obj/attack/meditate","/obj/attack/wish","/obj/attack/ice_punch","/obj/attack/fake_out","/obj/attack/psych_up")
				P.moves = newlist(/obj/attack/pound,/obj/attack/lick,/obj/attack/powder_snow,/obj/attack/sing)
				P.type1 = ICE
				P.type2 = PSYCHIC
				P.which_icon = 1
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 18
				P.evo = "jynx"
				P.evotype = "happy"
				P.bicon = "iconsb/5.dmi"
				P.boff = 7
				P.number = "238"
				P.growth = "Med"
				P.gender = FEMALE
				P.ability = "Oblivious"


			if("electabuzz")
				P.stats = params2list("HP=65&attack=83&defense=57&speed=105&spec_att=95&spec_def=85&base_exp=156")
				P.learned_moves = list("9"="/obj/attack/thunderpunch","17"="/obj/attack/light_screen","25"="/obj/attack/swift","36"="/obj/attack/screech","47"="/obj/attack/thunderbolt","58"="/obj/attack/thunder")
				P.start_moves = list("/obj/attack/quick_attack","/obj/attack/leer")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/5.dmi"
				P.boff = 14
				P.number = "125"
				P.growth = "Med"
				P.lowevo = "elekid"
				P.moves = newlist(/obj/attack/brick_break,/obj/attack/meditate,/obj/attack/psychic,/obj/attack/thunderbolt)
				P.ability = "Static"

			if("elekid")
				P.stats = params2list("HP=45&attack=63&defense=37&speed=95&spec_att=65&spec_def=55&base_exp=106")
				P.learned_moves = list("9"="/obj/attack/thunderpunch","17"="/obj/attack/light_screen","25"="/obj/attack/swift","33"="/obj/attack/screech","41"="/obj/attack/thunderbolt","49"="/obj/attack/thunder")
				P.egg_moves = list("/obj/attack/karate_chop", "/obj/attack/barrier", "/obj/attack/rolling_kick", "/obj/attack/meditate","/obj/attack/ice_punch","/obj/attack/fire_punch","/obj/attack/cross_chop")
				P.start_moves = list("/obj/attack/quick_attack","/obj/attack/leer")
				P.type1 = ELECTRIC
				P.type2 = null
				P.which_icon = 1
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 30
				P.evo = "electabuzz"
				P.evotype = "happy"
				P.bicon = "iconsb/5.dmi"
				P.boff = 21
				P.number = "239"
				P.growth = "Med"
				P.ability = "Static"

			if("magmar")
				P.stats = params2list("HP=65&attack=95&defense=57&speed=93&spec_att=100&spec_def=85&base_exp=167")
				P.learned_moves = list("7"="/obj/attack/smog","13"="/obj/attack/fire_punch","19"="/obj/attack/smokescreen","25"="/obj/attack/sunny_day","41"="/obj/attack/flamethrower","49"="/obj/attack/confuse_ray","57"="/obj/attack/fire_blast")
				P.start_moves = list("/obj/attack/ember","/obj/attack/leer")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 0
				P.bicon = "iconsb/5.dmi"
				P.boff = 28
				P.number = "126"
				P.growth = "Med"
				P.lowevo = "magby"
				P.moves = newlist(/obj/attack/confuse_ray,/obj/attack/cross_chop,/obj/attack/thunderpunch,/obj/attack/flamethrower)
				P.ability = "Flame Body"

			if("magby")
				P.stats = params2list("HP=45&attack=75&defense=37&speed=83&spec_att=70&spec_def=55&base_exp=117")
				P.learned_moves = list("7"="/obj/attack/leer","13"="/obj/attack/smog","19"="/obj/attack/fire_punch","25"="/obj/attack/smokescreen","31"="/obj/attack/sunny_day","37"="/obj/attack/flamethrower","43"="/obj/attack/confuse_ray","49"="/obj/attack/fire_blast")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/karate_chop", "/obj/attack/barrier", "/obj/attack/mega_punch","/obj/attack/cross_chop", "/obj/attack/rolling_kick", "/obj/attack/thunderpunch")
				P.start_moves = list("/obj/attack/ember")
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 1
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 6
				P.evo = "magmar"
				P.evotype = "happy"
				P.bicon = "iconsb/5.dmi"
				P.boff = 35
				P.number = "240"
				P.growth = "Med"
				P.ability = "Flame Body"

			if("pinsir")
				P.stats = params2list("HP=65&attack=125&defense=100&speed=85&spec_att=55&spec_def=70&base_exp=200")
				P.learned_moves = list("7"="/obj/attack/bind","13"="/obj/attack/seismic_toss","19"="/obj/attack/harden","25"="/obj/attack/revenge","31"="/obj/attack/brick_break","37"="/obj/attack/guillotine","43"="/obj/attack/submission","49"="/obj/attack/swords_dance")
				P.egg_moves = list("/obj/attack/flail", "/obj/attack/fury_attack","/obj/attack/faint_attack", "/obj/attack/false_swipe")
				P.start_moves = list("/obj/attack/vicegrip","/obj/attack/focus_energy")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/6.dmi"
				P.boff = 49
				P.number = "127"
				P.growth = "Slow"
				P.lowevo = "pinsir"
				P.moves = newlist(/obj/attack/hidden_power,/obj/attack/hyper_beam,/obj/attack/brick_break,/obj/attack/swords_dance)
				P.ability = "Hyper Cutter"

			if("tauros")
				P.stats = params2list("HP=75&attack=100&defense=95&speed=110&spec_att=40&spec_def=70&base_exp=211")
				P.learned_moves = list("4"="/obj/attack/rage","8"="/obj/attack/horn_attack","13"="/obj/attack/scary_face","19"="/obj/attack/pursuit","26"="/obj/attack/swagger","34"="/obj/attack/rest","43"="/obj/attack/thrash","53"="/obj/attack/take_down")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/tackle","/obj/attack/tail_whip")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/11.dmi"
				P.boff = 49
				P.number = "128"
				P.growth = "Slow"
				P.gender = MALE
				P.lowevo = "tauros"
				P.moves = newlist(/obj/attack/swagger,/obj/attack/hyper_beam,/obj/attack/toxic,/obj/attack/earthquake)
				P.ability = "Intimidate"

			if("magikarp")
				P.stats = params2list("HP=20&attack=10&defense=55&speed=80&spec_att=15&spec_def=20&base_exp=20")
				P.learned_moves = list("15"="/obj/attack/tackle","30"="/obj/attack/flail")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/splash")
				P.type1 = WATER
				P.type2 = null
				P.level = _level

				P.which_icon = 16
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 12
				P.evo = "gyarados"
				P.evolevel = 20
				P.bicon = "iconsb/7.dmi"
				P.boff = 77
				P.number = "129"
				P.growth = "Slow"
				P.rareness = 255
				P.lowevo = "magikarp"
				P.ability = "Swift Swim"

			if("gyarados")
				P.stats = params2list("HP=95&attack=125&defense=79&speed=81&spec_att=60&spec_def=100&base_exp=214")
				P.learned_moves = list("20"="/obj/attack/bite","25"="/obj/attack/dragon_rage","30"="/obj/attack/leer","35"="/obj/attack/twister","40"="/obj/attack/hydro_pump","45"="/obj/attack/rain_dance","50"="/obj/attack/dragon_dance","55"="/obj/attack/hyper_beam")
				P.start_moves = list("/obj/attack/thrash")
				P.type1 = WATER
				P.type2 = FLYING
				P.which_icon = 27
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/7.dmi"
				P.boff = 84
				P.number = "130"
				P.growth = "Slow"
				P.lowevo = "magikarp"
				P.moves = newlist(/obj/attack/surf,/obj/attack/taunt,/obj/attack/earthquake,/obj/attack/dragon_dance)
				P.ability = "Intimidate"

			if("lapras")
				P.stats = params2list("HP=130&attack=85&defense=80&speed=60&spec_att=85&spec_def=95&base_exp=219")
				P.learned_moves = list("7"="/obj/attack/mist","13"="/obj/attack/body_slam","19"="/obj/attack/confuse_ray","25"="/obj/attack/perish_song","31"="/obj/attack/ice_beam","37"="/obj/attack/rain_dance","43"="/obj/attack/safeguard","49"="/obj/attack/hydro_pump","55"="/obj/attack/sheer_cold")
				P.egg_moves = list("/obj/attack/refresh", "/obj/attack/foresight","/obj/attack/sleep_talk", "/obj/attack/curse","/obj/attack/horn_drill", "/obj/attack/dragon_dance","/obj/attack/tickle", "/obj/attack/substitute")
				P.start_moves = list("/obj/attack/water_gun","/obj/attack/growl","/obj/attack/sing")
				P.type1 = WATER
				P.type2 = ICE
				P.level = _level
				P.which_icon = 26
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/3.dmi"
				P.boff = 105
				P.number = "131"
				P.growth = "Slow"
				P.lowevo = "lapras"
				P.moves = newlist(/obj/attack/water_gun,/obj/attack/icy_wind,/obj/attack/dragon_dance,/obj/attack/surf)
				P.ability = pick("Water Absorb","Shell Armor")

			if("ditto")
				P.stats = params2list("HP=48&attack=48&defense=48&speed=48&spec_att=48&spec_def=48&base_exp=61")
				P.learned_moves = list()
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/transform")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 31
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/11.dmi"
				P.boff = 70
				P.number = "132"
				P.growth = "Med"
				P.rareness = 35
				P.gender = NEUTER
				P.moves = newlist(/obj/attack/transform)
				P.ability = "Limber"

			if("eevee")
				P.stats = params2list("HP=55&attack=55&defense=50&speed=55&spec_att=45&spec_def=65&base_exp=92")
				P.learned_moves = list("8"="/obj/attack/sand_attack","16"="/obj/attack/growl","23"="/obj/attack/quick_attack","30"="/obj/attack/bite","36"="/obj/attack/baton_pass","42"="/obj/attack/take_down")
				P.egg_moves = list("/obj/attack/charm", "/obj/attack/flail","/obj/attack/wish", "/obj/attack/tickle","/obj/attack/endure", "/obj/attack/curse")
				P.moves = list(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/helping_hand)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 0
				//Not sure about umbre and espe
				P.stoneevo |= (FSTONE|WSTONE|TSTONE|MSTONE|SSTONE)
				P.evotype = "stone"
				P.bicon = "iconsb/4.dmi"
				P.boff = 35
				P.number = "133"
				P.growth = "Med"
				P.lowevo = "eevee"
				P.ability = "Limber"

			if("vaporeon")
				P.stats = params2list("HP=130&attack=65&defense=60&speed=65&spec_att=110&spec_def=95&base_exp=196")
				P.learned_moves = list("8"="/obj/attack/sand_attack","16"="/obj/attack/water_gun","23"="/obj/attack/quick_attack","30"="/obj/attack/bite","36"="/obj/attack/aurora_beam","42"="/obj/attack/haze","47"="/obj/attack/acid_armor","52"="/obj/attack/hydro_pump")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/helping_hand)
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/4.dmi"
				P.boff = 56
				P.number = "134"
				P.growth = "Med"
				P.lowevo = "eevee"
			//	P.moves = newlist(/obj/attack/ice_beam,/obj/attack/acid_armor,/obj/attack/baton_pass,/obj/attack/surf)
				P.ability = "Water Absorb"

			if("jolteon")
				P.stats = params2list("HP=65&attack=65&defense=60&speed=130&spec_att=110&spec_def=95&base_exp=197")
				P.learned_moves = list("8"="/obj/attack/sand_attack","16"="/obj/attack/thundershock","23"="/obj/attack/quick_attack","30"="/obj/attack/double_kick","36"="/obj/attack/pin_missile","42"="/obj/attack/thunder_wave","47"="/obj/attack/agility","52"="/obj/attack/thunder")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/thundershock)
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/4.dmi"
				P.boff = 49
				P.number = "135"
				P.growth = "Med"
				P.lowevo = "eevee"
			//	P.moves = newlist(/obj/attack/double_kick,/obj/attack/wish,/obj/attack/thunder_wave,/obj/attack/thunderbolt)
				P.ability = "Volt Absorb"

			if("flareon")
				P.stats = params2list("HP=65&attack=130&defense=60&speed=65&spec_att=95&spec_def=110&base_exp=198")
				P.learned_moves = list("8"="/obj/attack/sand_attack","16"="/obj/attack/ember","23"="/obj/attack/quick_attack","30"="/obj/attack/bite","36"="/obj/attack/fire_spin","42"="/obj/attack/smog","47"="/obj/attack/leer","52"="/obj/attack/flamethrower")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/ember)
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/4.dmi"
				P.boff = 42
				P.number = "136"
				P.growth = "Med"
				P.lowevo = "eevee"
			//	P.moves = newlist(/obj/attack/bite,/obj/attack/flail,/obj/attack/overheat,/obj/attack/shadow_ball)
				P.ability = "Flash Fire"

			if("espeon")
				P.stats = params2list("HP=65&attack=65&defense=60&speed=110&spec_att=130&spec_def=95&base_exp=197")
				P.learned_moves = list("8"="/obj/attack/sand_attack","16"="/obj/attack/confusion","23"="/obj/attack/quick_attack","30"="/obj/attack/swift","36"="/obj/attack/psybeam","42"="/obj/attack/psych_up","47"="/obj/attack/psychic","52"="/obj/attack/morning_sun")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/quick_attack)
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/4.dmi"
				P.boff = 70
				P.number = "196"
				P.growth = "Med"
				P.lowevo = "eevee"
			//	P.moves = newlist(/obj/attack/baton_pass,/obj/attack/morning_sun,/obj/attack/calm_mind,/obj/attack/psychic)
				P.ability = "Synchronize"

			if("umbreon")
				P.stats = params2list("HP=95&attack=65&defense=110&speed=65&spec_att=60&spec_def=130&base_exp=197")
				P.learned_moves = list("8"="/obj/attack/sand_attack","16"="/obj/attack/pursuit","23"="/obj/attack/quick_attack","30"="/obj/attack/confuse_ray","36"="/obj/attack/faint_attack","42"="/obj/attack/mean_look","47"="/obj/attack/screech","52"="/obj/attack/moonlight")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/tail_whip,/obj/attack/quick_attack)
				P.type1 = DARK
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/4.dmi"
				P.boff = 63
				P.number = "197"
				P.growth = "Med"
				P.lowevo = "eevee"
			//	P.moves = newlist(/obj/attack/toxic,/obj/attack/mean_look,/obj/attack/faint_attack,/obj/attack/wish)
				P.ability = "Synchronize"


			if("porygon")
				P.stats = params2list("HP=65&attack=60&defense=70&speed=40&spec_att=85&spec_def=75&base_exp=130")
				P.learned_moves = list("9"="/obj/attack/agility","12"="/obj/attack/psybeam","20"="/obj/attack/recover","24"="/obj/attack/sharpen","32"="/obj/attack/lock_on","36"="/obj/attack/tri_attack","44"="/obj/attack/zap_cannon")
				P.egg_moves = list()
				P.moves = newlist(/obj/attack/conversion2,/obj/attack/tackle,/obj/attack/conversion)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 14
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 0
				P.evo = "porygon2"
				P.evotype = "trade"
				P.bicon = "iconsb/11.dmi"
				P.boff = 56
				P.number = "137"
				P.growth = "Med"
				P.gender = NEUTER
				P.lowevo = "porygon"
				P.ability = "Trace"

			if("porygon2")
				P.stats = params2list("HP=85&attack=80&defense=90&speed=60&spec_att=105&spec_def=95&base_exp=180")
				P.learned_moves = list("9"="/obj/attack/agility","12"="/obj/attack/psybeam","20"="/obj/attack/recover","24"="/obj/attack/defense_curl","32"="/obj/attack/lock_on","36"="/obj/attack/tri_attack","44"="/obj/attack/zap_cannon")
				P.moves = newlist(/obj/attack/conversion2,/obj/attack/tackle,/obj/attack/conversion)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 14
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/11.dmi"
				P.boff = 63
				P.number = "233"
				P.growth = "Med"
				P.gender = NEUTER
				P.lowevo = "porygon"
			//	P.moves = newlist(/obj/attack/lock_on,/obj/attack/zap_cannon,/obj/attack/tri_attack,/obj/attack/psychic)
				P.ability = "Trace"

			if("omanyte")
				P.stats = params2list("HP=35&attack=40&defense=100&speed=35&spec_att=90&spec_def=35&base_exp=120")
				P.learned_moves = list("13"="/obj/attack/bite","19"="/obj/attack/water_gun","25"="/obj/attack/mud_shot","31"="/obj/attack/leer","37"="/obj/attack/protect","43"="/obj/attack/tickle","49"="/obj/attack/ancientpower","55"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/aurora_beam", "/obj/attack/haze", "/obj/attack/slam", "/obj/attack/supersonic", "/obj/attack/bubblebeam", "/obj/attack/spikes", "/obj/attack/rock_slide")
				P.moves = newlist(/obj/attack/constrict,/obj/attack/withdraw)
				P.type1 = ROCK
				P.type2 = WATER
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 12
				P.evo = "omastar"
				P.evolevel = 40
				P.bicon = "iconsb/12.dmi"
				P.boff = 35
				P.number = "138"
				P.growth = "Med"
				P.lowevo = "omanyte"
			//	P.moves = newlist(/obj/attack/spikes,/obj/attack/ice_beam,/obj/attack/rain_dance,/obj/attack/surf)
				P.ability = pick("Swift Swim","Shell Armor")

			if("omastar")
				P.stats = params2list("HP=70&attack=60&defense=125&speed=55&spec_att=115&spec_def=70&base_exp=199")
				P.learned_moves = list("13"="/obj/attack/bite","19"="/obj/attack/water_gun","25"="/obj/attack/mud_shot","31"="/obj/attack/leer","37"="/obj/attack/protect","40"="/obj/attack/spike_cannon","46"="/obj/attack/tickle","55"="/obj/attack/ancientpower","65"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/constrict","/obj/attack/withdraw","/obj/attack/bite")
				P.type1 = ROCK
				P.type2 = WATER
				P.which_icon = 25
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/12.dmi"
				P.boff = 42
				P.number = "139"
				P.growth = "Med"
				P.lowevo = "omanyte"
				P.moves = newlist(/obj/attack/ancientpower,/obj/attack/ice_beam,/obj/attack/rain_dance,/obj/attack/surf)
				P.ability = pick("Swift Swim","Shell Armor")

			if("kabuto")
				P.stats = params2list("HP=30&attack=80&defense=90&speed=55&spec_att=55&spec_def=45&base_exp=119")
				P.learned_moves = list("13"="/obj/attack/absorb","19"="/obj/attack/leer","25"="/obj/attack/mud_shot","31"="/obj/attack/sand_attack","37"="/obj/attack/endure","43"="/obj/attack/metal_sound","49"="/obj/attack/mega_drain","55"="/obj/attack/ancientpower")
				P.egg_moves = list("/obj/attack/dig", "/obj/attack/aurora_beam", "/obj/attack/rapid_spin", "/obj/attack/flail", "/obj/attack/bubblebeam", "/obj/attack/knock_off", "/obj/attack/confuse_ray")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/harden)
				P.type1 = ROCK
				P.type2 = WATER
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 24
				P.evo = "kabutops"
				P.evolevel = 40
				P.bicon = "iconsb/12.dmi"
				P.boff = 21
				P.number = "140"
				P.growth = "Med"
				P.lowevo = "kabuto"
				P.ability = pick("Swift Swim","Battle Armor")

			if("kabutops")
				P.stats = params2list("HP=60&attack=115&defense=105&speed=80&spec_att=65&spec_def=70&base_exp=201")
				P.learned_moves = list("13"="/obj/attack/absorb","19"="/obj/attack/leer","25"="/obj/attack/mud_shot","31"="/obj/attack/sand_attack","37"="/obj/attack/endure","40"="/obj/attack/slash*/obj/attack/fury_cutter","46"="/obj/attack/metal_sound","55"="/obj/attack/mega_drain","65"="/obj/attack/ancientpower")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/harden","/obj/attack/absorb")
				P.type1 = ROCK
				P.type2 = WATER
				P.which_icon = 25
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/12.dmi"
				P.boff = 28
				P.number = "141"
				P.growth = "Med"
				P.lowevo = "kabuto"
				P.moves = newlist(/obj/attack/surf,/obj/attack/aerial_ace,/obj/attack/brick_break,/obj/attack/ancientpower)
				P.ability = pick("Swift Swim","Battle Armor")

			if("aerodactyl")
				P.stats = params2list("HP=80&attack=105&defense=95&speed=130&spec_att=60&spec_def=75&base_exp=202")
				P.learned_moves = list("8"="/obj/attack/agility","15"="/obj/attack/bite","22"="/obj/attack/supersonic","29"="/obj/attack/ancientpower","36"="/obj/attack/scary_face","43"="/obj/attack/take_down","50"="/obj/attack/hyper_beam")
				P.egg_moves = list("/obj/attack/pursuit", "/obj/attack/foresight", "/obj/attack/whirlwind", "/obj/attack/steel_wing", "/obj/attack/dragonbreath", "/obj/attack/curse")
				P.start_moves = list("/obj/attack/wing_attack")
				P.type1 = ROCK
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/12.dmi"
				P.boff = 49
				P.number = "142"
				P.growth = "Slow"
				P.lowevo = "aerodactyl"
				P.moves = newlist(/obj/attack/dragonbreath,/obj/attack/earthquake,/obj/attack/aerial_ace,/obj/attack/ancientpower)
				P.ability = pick("Pressure","Rock Head")

			if("snorlax")
				P.stats = params2list("HP=160&attack=110&defense=65&speed=30&spec_att=65&spec_def=110&base_exp=154")
				P.learned_moves = list("6"="/obj/attack/amnesia","10"="/obj/attack/defense_curl","15"="/obj/attack/belly_drum","19"="/obj/attack/headbutt","24"="/obj/attack/yawn","28"="/obj/attack/snore*/obj/attack/rest","33"="/obj/attack/body_slam","37"="/obj/attack/sleep_talk","41"="/obj/attack/block","45"="/obj/attack/covet","49"="/obj/attack/rollout","53"="/obj/attack/hyper_beam")
				P.egg_moves = list("/obj/attack/lick","/obj/attack/fissure","/obj/attack/substitute","/obj/attack/charm","/obj/attack/double_edge","/obj/attack/curse")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 24
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/11.dmi"
				P.boff = 42
				P.number = "143"
				P.growth = "Slow"
				P.rareness = 25
				P.lowevo = "snorlax"
				P.moves = newlist(/obj/attack/rest,/obj/attack/thunderpunch,/obj/attack/body_slam,/obj/attack/earthquake)
				P.ability = pick("Immunity","Thick Fat")

			if("articuno")
				P.stats = params2list("HP=90&attack=85&defense=100&speed=85&spec_att=95&spec_def=125&base_exp=215")
				P.learned_moves = list("13"="/obj/attack/mist","25"="/obj/attack/agility","37"="/obj/attack/mind_reader","49"="/obj/attack/ice_beam","61"="/obj/attack/reflect","73"="/obj/attack/blizzard","85"="/obj/attack/sheer_cold")
				P.start_moves = list("/obj/attack/gust","/obj/attack/powder_snow")
				P.type1 = ICE
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 0
				P.bicon = "iconsb/4.dmi"
				P.boff = 21
				P.number = "144"
				P.growth = "Slow"
				P.rareness = 3
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/powder_snow,/obj/attack/agility,/obj/attack/fly,/obj/attack/mind_reader)

			if("zapdos")
				P.stats = params2list("HP=90&attack=90&defense=85&speed=100&spec_att=125&spec_def=90&base_exp=216")
				P.learned_moves = list("13"="/obj/attack/thunder_wave","25"="/obj/attack/agility","37"="/obj/attack/detect","49"="/obj/attack/drill_peck","61"="/obj/attack/charge","73"="/obj/attack/light_screen","85"="/obj/attack/thunder")
				P.start_moves = list("/obj/attack/peck","/obj/attack/thundershock")
				P.type1 = ELECTRIC
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/4.dmi"
				P.boff = 14
				P.number = "145"
				P.growth = "Slow"
				P.rareness = 3
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/thundershock,/obj/attack/charge,/obj/attack/drill_peck,/obj/attack/detect)

			if("moltres")
				P.stats = params2list("HP=90&attack=100&defense=90&speed=90&spec_att=125&spec_def=85&base_exp=217")
				P.learned_moves = list("13"="/obj/attack/fire_spin","25"="/obj/attack/agility","37"="/obj/attack/endure","49"="/obj/attack/flamethrower","61"="/obj/attack/safeguard","73"="/obj/attack/heat_wave","85"="/obj/attack/sky_attack")
			//	P.moves = newlist(/obj/attack/wing_attack,/obj/attack/ember)
				P.type1 = FIRE
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/4.dmi"
				P.boff = 28
				P.number = "146"
				P.growth = "Slow"
				P.rareness = 3
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/ember,/obj/attack/sky_attack,/obj/attack/endure,/obj/attack/agility)

			if("dratini")
				P.stats = params2list("HP=41&attack=64&defense=45&speed=50&spec_att=50&spec_def=50&base_exp=67")
				P.learned_moves = list("8"="/obj/attack/thunder_wave","15"="/obj/attack/twister","22"="/obj/attack/dragon_rage","29"="/obj/attack/slam","36"="/obj/attack/agility","43"="/obj/attack/safeguard","50"="/obj/attack/outrage","57"="/obj/attack/hyper_beam")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/mist", "/obj/attack/supersonic", "/obj/attack/light_screen", "/obj/attack/dragon_dance", "/obj/attack/dragonbreath")
				P.moves = newlist(/obj/attack/wrap,/obj/attack/leer)
				P.type1 = DRAGON
				P.type2 = null
				P.level = _level
				P.which_icon = 2
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 0
				P.evo = "dragonair"
				P.evolevel = 30
				P.bicon = "iconsb/4.dmi"
				P.boff = 91
				P.number = "147"
				P.growth = "Slow"
				P.lowevo = "dratini"
				P.ability = "Shed Skin"

			if("dragonair")
				P.stats = params2list("HP=61&attack=84&defense=65&speed=70&spec_att=70&spec_def=70&base_exp=144")
				P.learned_moves = list("8"="/obj/attack/thunder_wave","15"="/obj/attack/twister","22"="/obj/attack/dragon_rage","29"="/obj/attack/slam","38"="/obj/attack/agility","47"="/obj/attack/safeguard","56"="/obj/attack/outrage","65"="/obj/attack/hyper_beam")
				P.moves = newlist(/obj/attack/wrap,/obj/attack/leer,/obj/attack/thunder_wave,/obj/attack/twister)
				P.type1 = DRAGON
				P.type2 = null
				P.which_icon = 2
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 6
				P.evolevel = 55
				P.bicon = "iconsb/4.dmi"
				P.boff = 98
				P.number = "148"
				P.growth = "Slow"
				P.lowevo = "dratini"
				P.ability = "Shed Skin"

			if("dragonite")
				P.stats = params2list("HP=91&attack=134&defense=95&speed=80&spec_att=100&spec_def=100&base_exp=218")
				P.learned_moves = list("8"="/obj/attack/thunder_wave","15"="/obj/attack/twister","22"="/obj/attack/dragon_rage","29"="/obj/attack/slam","38"="/obj/attack/agility","47"="/obj/attack/safeguard","55"="/obj/attack/wing_attack","61"="/obj/attack/outrage","75"="/obj/attack/hyper_beam")
				P.moves = newlist(/obj/attack/wrap,/obj/attack/leer,/obj/attack/thunder_wave,/obj/attack/twister)
				P.type1 = DRAGON
				P.type2 = FLYING
				P.which_icon = 11
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 12
				P.evo = "dragonite"
				P.bicon = "iconsb/4.dmi"
				P.boff = 105
				P.number = "149"
				P.growth = "Slow"
				P.lowevo = "dratini"
				P.ability = "Inner Focus"
			//	P.moves = newlist(/obj/attack/outrage,/obj/attack/wing_attack,/obj/attack/safeguard,/obj/attack/fire_blast)

			if("mewtwo")
				P.stats = params2list("HP=106&attack=110&defense=90&speed=130&spec_att=154&spec_def=90&base_exp=220")
				P.learned_moves = list("11"="/obj/attack/barrier","22"="/obj/attack/mist","33"="/obj/attack/swift","44"="/obj/attack/recover","55"="/obj/attack/safeguard","66"="/obj/attack/psychic","77"="/obj/attack/psych_up","88"="/obj/attack/future_sight","99"="/obj/attack/amnesia")
				P.moves = newlist(/obj/attack/confusion,/obj/attack/disable)
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 0
				P.bicon = "iconsb/4.dmi"
				P.boff = 84
				P.number = "150"
				P.growth = "Slow"
				P.rareness = 3
				P.gender = NEUTER
				P.ability = "Pressure"

			if("mew")
				P.stats = params2list("HP=100&attack=100&defense=100&speed=100&spec_att=100&spec_def=100&base_exp=64")
				P.learned_moves = list("10"="/obj/attack/transform","20"="/obj/attack/mega_punch","30"="/obj/attack/metronome","40"="/obj/attack/psychic","50"="/obj/attack/ancientpower")
				P.moves = newlist(/obj/attack/pound)
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 6
				P.bicon = "iconsb/4.dmi"
				P.boff = 77
				P.number = "151"
				P.growth = "Para"
				P.gender = NEUTER
				P.ability = "Synchronize"

			else
				return null

		return P

	get_gs(_name,_level)

		var/mob/pokemon/P = new
		switch(_name)
			if("chikorita")
				P.stats = params2list("HP=45&attack=49&defense=65&speed=45&spec_att=49&spec_def=65&base_exp=64")
				P.learned_moves = list("8"="/obj/attack/razor_leaf","12"="/obj/attack/reflect","15"="/obj/attack/poisonpowder","22"="/obj/attack/synthesis","29"="/obj/attack/body_slam","36"="/obj/attack/light_screen","43"="/obj/attack/safeguard","50"="/obj/attack/solarbeam")
				P.egg_moves = list("/obj/attack/counter", "/obj/attack/ancientpower", "/obj/attack/flail", "/obj/attack/vine_whip", "/obj/attack/leech_seed", "/obj/attack/nature_power", "/obj/attack/ingrain", "/obj/attack/grasswhistle")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 18
				P.evo = "bayleef"
				P.evolevel = 16
				P.bicon = "iconsb/9.dmi"
				P.boff = 91
				P.number = "152"
				P.growth = "Para"
				P.lowevo = "chikorita"
				P.ability = "Overgrow"

			if("bayleef")
				P.stats = params2list("HP=60&attack=62&defense=80&speed=60&spec_att=63&spec_def=80&base_exp=141")
				P.learned_moves = list("8"="/obj/attack/razor_leaf","12"="/obj/attack/reflect","15"="/obj/attack/poisonpowder","23"="/obj/attack/synthesis","31"="/obj/attack/body_slam","39"="/obj/attack/light_screen","47"="/obj/attack/safeguard","55"="/obj/attack/solarbeam")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/razor_leaf","/obj/attack/reflect")
				P.type1 = GRASS
				P.type2 = null
				P.which_icon = 19
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 24
				P.evo = "meganium"
				P.evolevel = 32
				P.bicon = "iconsb/9.dmi"
				P.boff = 98
				P.number = "153"
				P.growth = "Para"
				P.lowevo = "chikorita"
				P.ability = "Overgrow"


			if("meganium")
				P.stats = params2list("HP=80&attack=82&defense=100&speed=80&spec_att=83&spec_def=100&base_exp=208")
				P.learned_moves = list("8"="/obj/attack/razor_leaf","12"="/obj/attack/reflect","15"="/obj/attack/poisonpowder","23"="/obj/attack/synthesis","31"="/obj/attack/body_slam","41"="/obj/attack/light_screen","51"="/obj/attack/safeguard","61"="/obj/attack/solarbeam")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/razor_leaf","/obj/attack/reflect")
				P.type1 = GRASS
				P.type2 = null
				P.which_icon = 19
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/9.dmi"
				P.boff = 105
				P.number = "154"
				P.growth = "Para"
				P.lowevo = "chikorita"
				P.moves = newlist(/obj/attack/light_screen,/obj/attack/giga_drain,/obj/attack/leech_seed,/obj/attack/toxic)
				P.ability = "Overgrow"

			if("cyndaquil")
				P.stats = params2list("HP=39&attack=52&defense=43&speed=65&spec_att=60&spec_def=50&base_exp=65")
				P.learned_moves = list("6"="/obj/attack/smokescreen","12"="/obj/attack/ember","19"="/obj/attack/quick_attack","27"="/obj/attack/flame_wheel","36"="/obj/attack/swift","46"="/obj/attack/flamethrower")
				P.egg_moves = list("/obj/attack/thrash", "/obj/attack/reversal", "/obj/attack/fury_swipes", "/obj/attack/foresight", "/obj/attack/quick_attack", "/obj/attack/howl", "/obj/attack/crush_claw", "/obj/attack/covet")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/leer")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 18
				P.evo = "quilava"
				P.evolevel = 14
				P.bicon = "iconsb/8.dmi"
				P.boff = 63
				P.number = "155"
				P.growth = "Para"
				P.lowevo = "cyndaquil"
				P.ability = "Blaze"

			if("quilava")
				P.stats = params2list("HP=58&attack=64&defense=58&speed=80&spec_att=80&spec_def=65&base_exp=142")
				P.learned_moves = list("6"="/obj/attack/smokescreen","12"="/obj/attack/ember","21"="/obj/attack/quick_attack","31"="/obj/attack/flame_wheel","42"="/obj/attack/swift","54"="/obj/attack/flamethrower")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/leer","/obj/attack/smokescreen")
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 24
				P.evo = "typhlosion"
				P.evolevel = 36
				P.bicon = "iconsb/8.dmi"
				P.boff = 70
				P.number = "156"
				P.growth = "Para"
				P.lowevo = "cyndaquil"
				P.ability = "Blaze"

			if("typhlosion")
				P.stats = params2list("HP=78&attack=84&defense=78&speed=100&spec_att=109&spec_def=85&base_exp=209")
				P.learned_moves = list("6"="/obj/attack/smokescreen","12"="/obj/attack/ember","21"="/obj/attack/quick_attack","31"="/obj/attack/flame_wheel","45"="/obj/attack/swift","60"="/obj/attack/flamethrower")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/leer","/obj/attack/smokescreen","/obj/attack/ember")
				P.type1 = FIRE
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/8.dmi"
				P.boff = 77
				P.number = "157"
				P.growth = "Para"
				P.lowevo = "cyndaquil"
				P.moves = newlist(/obj/attack/double_team,/obj/attack/thunderpunch,/obj/attack/brick_break,/obj/attack/flamethrower)
				P.ability = "Blaze"

			if("totodile")
				P.stats = params2list("HP=50&attack=65&defense=64&speed=43&spec_att=44&spec_def=48&base_exp=66")
				P.learned_moves = list("7"="/obj/attack/rage","13"="/obj/attack/water_gun","20"="/obj/attack/bite","27"="/obj/attack/scary_face","35"="/obj/attack/slash","43"="/obj/attack/screech","52"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/thrash", "/obj/attack/rock_slide", "/obj/attack/dragon_claw", "/obj/attack/crunch", "/obj/attack/ancientpower", "/obj/attack/hydro_pump", "/obj/attack/mud_sport", "/obj/attack/water_sport")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 18
				P.evo = "croconaw"
				P.evolevel = 18
				P.bicon = "iconsb/7.dmi"
				P.boff = 91
				P.number = "158"
				P.growth = "Para"
				P.lowevo = "totodile"
				P.ability = "Torrent"

			if("croconaw")
				P.stats = params2list("HP=65&attack=80&defense=80&speed=58&spec_att=59&spec_def=63&base_exp=143")
				P.learned_moves = list("7"="/obj/attack/rage","13"="/obj/attack/water_gun","21"="/obj/attack/bite","28"="/obj/attack/scary_face","37"="/obj/attack/slash","45"="/obj/attack/screech","55"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer","/obj/attack/rage")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 24
				P.evo = "feraligatr"
				P.evolevel = 30
				P.bicon = "iconsb/7.dmi"
				P.boff = 98
				P.number = "159"
				P.growth = "Para"
				P.lowevo = "totodile"
				P.ability = "Torrent"

			if("feraligatr")
				P.stats = params2list("HP=85&attack=105&defense=100&speed=78&spec_att=79&spec_def=83&base_exp=210")
				P.learned_moves = list("7"="/obj/attack/rage","13"="/obj/attack/water_gun","21"="/obj/attack/bite","28"="/obj/attack/scary_face","38"="/obj/attack/slash","47"="/obj/attack/screech","58"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer","/obj/attack/rage","/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/7.dmi"
				P.boff = 105
				P.number = "160"
				P.growth = "Para"
				P.lowevo = "totodile"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/rock_slide,/obj/attack/brick_break,/obj/attack/surf)
				P.ability = "Torrent"

			if("sentret")
				P.stats = params2list("HP=35&attack=46&defense=34&speed=20&spec_att=35&spec_def=45&base_exp=57")
				P.learned_moves = list("4"="/obj/attack/defense_curl","7"="/obj/attack/quick_attack","12"="/obj/attack/fury_swipes","17"="/obj/attack/helping_hand","24"="/obj/attack/slam","31"="/obj/attack/follow_me","40"="/obj/attack/rest","49"="/obj/attack/amnesia")
				P.egg_moves = list("/obj/attack/pursuit", "/obj/attack/focus_energy", "/obj/attack/reversal", "/obj/attack/slash", "/obj/attack/double_edge", "/obj/attack/trick", "/obj/attack/substitute", "/obj/attack/assist")
				P.moves = newlist(/obj/attack/scratch,/obj/attack/quick_attack)
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 12
				P.evo = "furret"
				P.evolevel = 15
				P.bicon = "iconsb/11.dmi"
				P.boff = 77
				P.number = "161"
				P.rareness = 255
				P.growth = "Med"
				P.lowevo = "sentret"
				P.ability = "Keen Eye"

			if("furret")
				P.stats = params2list("HP=85&attack=76&defense=64&speed=90&spec_att=45&spec_def=55&base_exp=116")
				P.learned_moves = list("4"="/obj/attack/defense_curl","7"="/obj/attack/quick_attack","12"="/obj/attack/fury_swipes","19"="/obj/attack/helping_hand","28"="/obj/attack/slam","37"="/obj/attack/follow_me","48"="/obj/attack/rest","59"="/obj/attack/amnesia")
				P.moves = list(/obj/attack/tackle,/obj/attack/defense_curl,/obj/attack/quick_attack)
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 4
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/11.dmi"
				P.boff = 84
				P.number = "162"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "sentret"
			//	P.moves = newlist(/obj/attack/defense_curl,/obj/attack/amnesia,/obj/attack/slash,/obj/attack/toxic)
				P.ability = "Keen Eye"

			if("hoothoot")
				P.stats = params2list("HP=60&attack=30&defense=30&speed=50&spec_att=36&spec_def=56&base_exp=58")
				P.learned_moves = list("6"="/obj/attack/foresight","11"="/obj/attack/peck","16"="/obj/attack/hypnosis","22"="/obj/attack/reflect","28"="/obj/attack/take_down","34"="/obj/attack/confusion","48"="/obj/attack/dream_eater")
				P.egg_moves = list("/obj/attack/mirror_move", "/obj/attack/faint_attack", "/obj/attack/supersonic", "/obj/attack/wing_attack", "/obj/attack/whirlwind", "/obj/attack/sky_attack", "/obj/attack/featherdance")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/growl)
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 18
				P.evo = "noctowl"
				P.evolevel = 20
				P.bicon = "iconsb/10.dmi"
				P.boff = 49
				P.number = "163"
				P.rareness = 255
				P.growth = "Med"
				P.lowevo = "hoothoot"
				P.ability = pick("Keen Eye","Insomnia")

			if("noctowl")
				P.stats = params2list("HP=100&attack=50&defense=50&speed=70&spec_att=76&spec_def=96&base_exp=162")
				P.learned_moves = list("6"="/obj/attack/foresight","11"="/obj/attack/peck","16"="/obj/attack/hypnosis","25"="/obj/attack/reflect","33"="/obj/attack/take_down","41"="/obj/attack/confusion","57"="/obj/attack/dream_eater")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/foresight","/obj/attack/peck")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/10.dmi"
				P.boff = 56
				P.number = "164"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "hoothoot"
				P.moves = newlist(/obj/attack/whirlwind,/obj/attack/reflect,/obj/attack/toxic,/obj/attack/psychic)
				P.ability = pick("Keen Eye","Insomnia")

			if("ledyba")
				P.stats = params2list("HP=40&attack=20&defense=30&speed=55&spec_att=40&spec_def=80&base_exp=54")
				P.learned_moves = list("8"="/obj/attack/supersonic","15"="/obj/attack/comet_punch","22"="/obj/attack/light_screen*/obj/attack/reflect*/obj/attack/safeguard","29"="/obj/attack/baton_pass","36"="/obj/attack/swift","43"="/obj/attack/agility","50"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/bide", "/obj/attack/psybeam", "/obj/attack/silver_wind")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = BUG
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 36
				P.evo = "ledian"
				P.evolevel = 18
				P.bicon = "iconsb/6.dmi"
				P.boff = 56
				P.number = "165"
				P.rareness = 255
				P.growth = "Fast"
				P.lowevo = "ledyba"
				P.ability = pick("Early Bird","Swarm")

			if("ledian")
				P.stats = params2list("HP=55&attack=35&defense=50&speed=85&spec_att=55&spec_def=110&base_exp=134")
				P.learned_moves = list("24"="/obj/attack/light_screen*/obj/attack/reflect*/obj/attack/safeguard","33"="/obj/attack/baton_pass","42"="/obj/attack/swift","51"="/obj/attack/agility","60"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/supersonic","/obj/attack/comet_punch")
				P.type1 = BUG
				P.type2 = FLYING
				P.which_icon = 18
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/6.dmi"
				P.boff = 63
				P.number = "166"
				P.rareness = 90
				P.growth = "Fast"
				P.lowevo = "ledyba"
				P.moves = newlist(/obj/attack/silver_wind,/obj/attack/toxic,/obj/attack/light_screen,/obj/attack/reflect)
				P.ability = pick("Early Bird","Swarm")

			if("spinarak")
				P.stats = params2list("HP=40&attack=60&defense=40&speed=30&spec_att=40&spec_def=40&base_exp=54")
				P.learned_moves = list("6"="/obj/attack/scary_face","11"="/obj/attack/constrict","17"="/obj/attack/night_shade","23"="/obj/attack/leech_life","30"="/obj/attack/fury_swipes","37"="/obj/attack/spider_web","45"="/obj/attack/agility","53"="/obj/attack/psychic")
				P.egg_moves = list("/obj/attack/pursuit", "/obj/attack/disable", "/obj/attack/psybeam", "/obj/attack/sonic_boom", "/obj/attack/baton_pass", "/obj/attack/signal_beam")
				P.start_moves = list("/obj/attack/poison_sting","/obj/attack/string_shot")
				P.type1 = POISON
				P.type2 = BUG
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 48
				P.evo = "ariados"
				P.evolevel = 22
				P.number = "167"
				P.bicon = "iconsb/6.dmi"
				P.boff = 70
				P.number = "167"
				P.rareness = 255
				P.growth = "Fast"
				P.lowevo = "spinarak"
				P.ability = pick("Insomnia","Swarm")

			if("ariados")
				P.stats = params2list("HP=70&attack=90&defense=70&speed=40&spec_att=60&spec_def=60&base_exp=134")
				P.learned_moves = list("6"="/obj/attack/scary_face","11"="/obj/attack/constrict","17"="/obj/attack/night_shade","25"="/obj/attack/leech_life","34"="/obj/attack/fury_swipes","43"="/obj/attack/spider_web","53"="/obj/attack/agility","63"="/obj/attack/psychic")
				P.start_moves = list("/obj/attack/poison_sting","/obj/attack/sting_shot","/obj/attack/scray_face","/obj/attack/constrict")
				P.type1 = POISON
				P.type2 = BUG
				P.which_icon = 18
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/6.dmi"
				P.boff = 77
				P.number = "168"
				P.rareness = 90
				P.growth = "Fast"
				P.lowevo = "spinarak"
				P.moves = newlist(/obj/attack/psychic,/obj/attack/spiderweb,/obj/attack/agility,/obj/attack/sludge_bomb)
				P.ability = pick("Insomnia","Swarm")

			if("chinchou")
				P.stats = params2list("HP=75&attack=38&defense=38&speed=67&spec_att=56&spec_def=56&base_exp=90")
				P.learned_moves = list("5"="/obj/attack/supersonic","13"="/obj/attack/flail","17"="/obj/attack/water_gun","25"="/obj/attack/spark","29"="/obj/attack/confuse_ray","37"="/obj/attack/take_down","41"="/obj/attack/hydro_pump","49"="/obj/attack/charge")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/flail", "/obj/attack/amnesia")
				P.start_moves = list("/obj/attack/bubble","/obj/attack/thunder_wave")
				P.type1 = WATER
				P.type2 = ELECTRIC
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 12
				P.evo = "lanturn"
				P.evolevel = 27
				P.bicon = "iconsb/14.dmi"
				P.boff = 49
				P.number = "170"
				P.rareness = 190
				P.growth = "Slow"
				P.lowevo = "chinchou"
				P.ability = "Volt Absorb"

			if("lanturn")
				P.stats = params2list("HP=125&attack=58&defense=58&speed=67&spec_att=76&spec_def=76&base_exp=156")
				P.learned_moves = list("5"="/obj/attack/supersonic","13"="/obj/attack/flail","17"="/obj/attack/water_gun","25"="/obj/attack/spark","32"="/obj/attack/confuse_ray","43"="/obj/attack/take_down","50"="/obj/attack/hydro_pump","61"="/obj/attack/charge")
				P.start_moves = list("/obj/attack/bubble","/obj/attack/thunder_wave","/obj/attack/supersonic")
				P.type1 = WATER
				P.type2 = ELECTRIC
				P.which_icon = 16
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/14.dmi"
				P.boff = 56
				P.number = "171"
				P.rareness = 75
				P.growth = "Slow"
				P.lowevo = "chinchou"
				P.moves = newlist(/obj/attack/thunderbolt,/obj/attack/ice_beam,/obj/attack/thunder_wave,/obj/attack/surf)
				P.ability = "Volt Absorb"

			if("togepi")
				P.stats = params2list("HP=35&attack=20&defense=65&speed=20&spec_att=40&spec_def=65&base_exp=74")
				P.learned_moves = list("9"="/obj/attack/sweet_kiss","13"="/obj/attack/yawn","21"="/obj/attack/ancientpower","25"="/obj/attack/follow_me","29"="/obj/attack/wish","33"="/obj/attack/safeguard","37"="/obj/attack/double_edge","41"="/obj/attack/baton_pass")
				P.egg_moves = list("/obj/attack/mirror_move", "/obj/attack/peck", "/obj/attack/present", "/obj/attack/foresight", "/obj/attack/future_sight", "/obj/attack/psych_up", "/obj/attack/substitute")
				P.start_moves = list("/obj/attack/growl","/obj/attack/charm","/obj/attack/metronome")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 24
				P.evo = "togetic"
				P.evotype = "happy"
				P.bicon = "iconsb/13.dmi"
				P.boff = 70
				P.number = "175"
				P.rareness = 190
				P.growth = "Fast"
				P.lowevo = "togepi"
				P.ability = pick("Serene Grace","Hustle")

			if("togetic")
				P.stats = params2list("HP=55&attack=40&defense=85&speed=40&spec_att=80&spec_def=105&base_exp=148")
				P.learned_moves = list("9"="/obj/attack/sweet_kiss","13"="/obj/attack/yawn","21"="/obj/attack/ancientpower","25"="/obj/attack/follow_me","29"="/obj/attack/wish","33"="/obj/attack/safeguard","37"="/obj/attack/double_edge","41"="/obj/attack/baton_pass")
				P.start_moves = list("/obj/attack/growl","/obj/attack/charm","/obj/attack/metronome","/obj/attack/magical_leaf")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/13.dmi"
				P.boff = 77
				P.number = "176"
				P.rareness = 75
				P.growth = "Fast"
				P.lowevo = "togepi"
				P.moves = newlist(/obj/attack/yawn,/obj/attack/wish,/obj/attack/flamethrower,/obj/attack/psychic)
				P.ability = pick("Serene Grace","Hustle")

			if("natu")
				P.stats = params2list("HP=40&attack=50&defense=45&speed=70&spec_att=70&spec_def=45&base_exp=73")
				P.learned_moves = list("10"="/obj/attack/night_shade","20"="/obj/attack/teleport","30"="/obj/attack/future_sight*/obj/attack/wish","40"="/obj/attack/confuse_ray","50"="/obj/attack/psychic")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/faint_attack", "/obj/attack/quick_attack", "/obj/attack/drill_peck", "/obj/attack/steel_wing", "/obj/attack/featherdance", "/obj/attack/psych_up", "/obj/attack/refresh")
				P.start_moves = list("/obj/attack/peck","/obj/attack/leer")
				P.type1 = PSYCHIC
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 30
				P.evo = "xatu"
				P.evolevel = 25
				P.bicon = "iconsb/10.dmi"
				P.boff = 63
				P.number = "177"
				P.rareness = 190
				P.growth = "Med"
				P.lowevo = "natu"
				P.ability = pick("Synchronize","Early Bird")

			if("xatu")
				P.stats = params2list("HP=65&attack=75&defense=70&speed=95&spec_att=95&spec_def=70&base_exp=171")
				P.learned_moves = list("10"="/obj/attack/night_shade","20"="/obj/attack/teleport","35"="/obj/attack/future_sight*/obj/attack/wish","50"="/obj/attack/confuse_ray","65"="/obj/attack/psychic")
				P.start_moves = list("/obj/attack/peck","/obj/attack/leer","/obj/attack/night_shade")
				P.type1 = PSYCHIC
				P.type2 = FLYING
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/10.dmi"
				P.boff = 70
				P.number = "178"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "natu"
				P.moves = newlist(/obj/attack/calm_mind,/obj/attack/wish,/obj/attack/drill_peck,/obj/attack/psychic)
				P.ability = pick("Synchronize","Early Bird")

			if("mareep")
				P.stats = params2list("HP=55&attack=40&defense=40&speed=35&spec_att=65&spec_def=45&base_exp=59")
				P.learned_moves = list("9"="/obj/attack/thundershock","16"="/obj/attack/thunder_wave","23"="/obj/attack/cotton_spore","30"="/obj/attack/light_screen","37"="/obj/attack/thunder")
				P.egg_moves = list("/obj/attack/screech","/obj/attack/safeguard", "/obj/attack/take_down", "/obj/attack/body_slam", "/obj/attack/reflect", "/obj/attack/odor_sleuth", "/obj/attack/charge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 18
				P.evo = "flaaffy"
				P.evolevel = 15
				P.bicon = "iconsb/16.dmi"
				P.boff = 49
				P.number = "179"
				P.rareness = 235
				P.growth = "Para"
				P.lowevo = "mareep"
				P.ability = "Static"

			if("flaaffy")
				P.stats = params2list("HP=70&attack=55&defense=55&speed=45&spec_att=80&spec_def=60&base_exp=117")
				P.learned_moves = list("9"="/obj/attack/thundershock","18"="/obj/attack/thunder_wave","27"="/obj/attack/cotton_spore","36"="/obj/attack/light_screen","45"="/obj/attack/thunder")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/thundershock")
				P.type1 = ELECTRIC
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 24
				P.evo = "ampharos"
				P.evolevel = 30
				P.bicon = "iconsb/16.dmi"
				P.boff = 56
				P.number = "180"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "mareep"
				P.ability = "Static"

			if("ampharos")
				P.stats = params2list("HP=90&attack=75&defense=75&speed=55&spec_att=115&spec_def=90&base_exp=194")
				P.learned_moves = list("9"="/obj/attack/thundershock","18"="/obj/attack/thunder_wave","27"="/obj/attack/cotton_spore","30"="/obj/attack/thunderpunch","42"="/obj/attack/light_screen","57"="/obj/attack/thunder")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/thundershock","/obj/attack/thunder_wave")
				P.type1 = ELECTRIC
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/16.dmi"
				P.boff = 63
				P.number = "181"
				P.growth = "Para"
				P.lowevo = "mareep"
				P.moves = newlist(/obj/attack/thunder_wave,/obj/attack/reflect,/obj/attack/thunder,/obj/attack/rain_dance)
				P.ability = "Static"

			if("marill")
				P.stats = params2list("HP=70&attack=20&defense=50&speed=40&spec_att=20&spec_def=50&base_exp=58")
				P.learned_moves = list("6"="/obj/attack/tail_whip","10"="/obj/attack/water_gun","15"="/obj/attack/rollout","21"="/obj/attack/bubblebeam","28"="/obj/attack/double_edge","36"="/obj/attack/rain_dance","45"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/defense_curl")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 33
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 30
				P.evo = "azumarill"
				P.evolevel = 18
				P.bicon = "iconsb/13.dmi"
				P.boff = 56
				P.number = "183"
				P.rareness = 190
				P.growth = "Fast"
				P.lowevo = "azurill"
				P.ability = pick("Thick Fat","Huge Power")

			if("azumarill")
				P.stats = params2list("HP=100&attack=50&defense=80&speed=50&spec_att=50&spec_def=80&base_exp=153")
				P.learned_moves = list("3"="/obj/attack/defense_curl","6"="/obj/attack/tail_whip","10"="/obj/attack/water_gun","15"="/obj/attack/rollout","24"="/obj/attack/bubblebeam","34"="/obj/attack/double_edge","45"="/obj/attack/rain_dance","57"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/defense_curl","/obj/attack/tail_whip","/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 33
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/13.dmi"
				P.boff = 63
				P.number = "184"
				P.rareness = 75
				P.growth = "Fast"
				P.lowevo = "azurill"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/hydro_pump,/obj/attack/rain_dance,/obj/attack/rollout)
				P.ability = pick("Thick Fat","Huge Power")

			if("sudowoodo")
				P.stats = params2list("HP=70&attack=100&defense=115&speed=30&spec_att=30&spec_def=65&base_exp=135")
				P.learned_moves = list("9"="/obj/attack/flail","17"="/obj/attack/low_kick","25"="/obj/attack/rock_slide","33"="/obj/attack/block","41"="/obj/attack/faint_attack","49"="/obj/attack/slam","57"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/selfdestruct")
				P.start_moves = list("/obj/attack/rock_throw","/obj/attack/mimic")
				P.type1 = ROCK
				P.type2 = null
				P.level = _level
				P.which_icon = 23
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/15.dmi"
				P.boff = 91
				P.number = "185"
				P.rareness = 65
				P.growth = "Med"
				P.lowevo = "sudowoodo"
				P.moves = newlist(/obj/attack/mimic,/obj/attack/brick_break,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = pick("Rock Head","Sturdy")

			if("hoppip")
				P.stats = params2list("HP=35&attack=35&defense=40&speed=50&spec_att=35&spec_def=55&base_exp=74")
				P.learned_moves = list("5"="/obj/attack/tail_whip*/obj/attack/synthesis","10"="/obj/attack/tackle","13"="/obj/attack/poisonpowder","15"="/obj/attack/stun_spore","17"="/obj/attack/sleep_powder","20"="/obj/attack/leech_seed","25"="/obj/attack/cotton_spore","30"="/obj/attack/mega_drain")
				P.egg_moves = list("/obj/attack/encore", "/obj/attack/double_edge", "/obj/attack/amnesia", "/obj/attack/psych_up", "/obj/attack/helping_hand", "/obj/attack/confusion", "/obj/attack/reflect")
				P.start_moves = list("/obj/attack/splash")
				P.type1 = GRASS
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 24
				P.evo = "skiploom"
				P.evolevel = 18
				P.bicon = "iconsb/1.dmi"
				P.boff = 70
				P.number = "187"
				P.rareness = 255
				P.growth = "Med"
				P.lowevo = "hoppip"
				P.ability = "Chlorophyll"

			if("skiploom")
				P.stats = params2list("HP=55&attack=45&defense=50&speed=80&spec_att=45&spec_def=65&base_exp=136")
				P.learned_moves = list("5"="/obj/attack/tail_whip","10"="/obj/attack/tackle","13"="/obj/attack/poisonpowder","15"="/obj/attack/stun_spore","17"="/obj/attack/sleep_powder","22"="/obj/attack/leech_seed","29"="/obj/attack/cotton_spore","36"="/obj/attack/mega_drain")
				P.start_moves = list("/obj/attack/splash","/obj/attack/synthesis","/obj/attack/tail_whip","/obj/attack/tackle")
				P.type1 = GRASS
				P.type2 = FLYING
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 30
				P.evo = "jumpluff"
				P.evolevel = 27
				P.bicon = "iconsb/1.dmi"
				P.boff = 77
				P.number = "188"
				P.rareness = 120
				P.growth = "Med"
				P.lowevo = "hoppip"
				P.ability = "Chlorophyll"

			if("jumpluff")
				P.stats = params2list("HP=75&attack=55&defense=70&speed=110&spec_att=55&spec_def=85&base_exp=176")
				P.learned_moves = list("5"="/obj/attack/tail_whip","10"="/obj/attack/tackle","13"="/obj/attack/poisonpowder","15"="/obj/attack/stun_spore","17"="/obj/attack/sleep_powder","22"="/obj/attack/leech_seed","33"="/obj/attack/cotton_spore","44"="/obj/attack/mega_drain")
				P.start_moves = list("/obj/attack/splash","/obj/attack/synthesis","/obj/attack/tail_whip","/obj/attack/tackle")
				P.type1 = GRASS
				P.type2 = FLYING
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/1.dmi"
				P.boff = 84
				P.number = "189"
				P.growth = "Med"
				P.lowevo = "hoppip"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/toxic,/obj/attack/leech_seed,/obj/attack/sleep_powder)
				P.ability = "Chlorophyll"

			if("aipom")
				P.stats = params2list("HP=55&attack=70&defense=55&speed=85&spec_att=40&spec_def=55&base_exp=94")
				P.learned_moves = list("6"="/obj/attack/sand_attack","13"="/obj/attack/atonish","18"="/obj/attack/baton_pass","25"="/obj/attack/tickle","31"="/obj/attack/fury_swipes","38"="/obj/attack/swift","43"="/obj/attack/screech","50"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/spite", "/obj/attack/pursuit", "/obj/attack/doubleslap", "/obj/attack/counter", "/obj/attack/slam", "/obj/attack/beat_up", "/obj/attack/agility", "/obj/attack/screech")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/tail_whip")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/16.dmi"
				P.boff = 70
				P.number = "190"
				P.growth = "Fast"
				P.lowevo = "aipom"
				P.moves = newlist(/obj/attack/strength,/obj/attack/agility,/obj/attack/baton_pass,/obj/attack/toxic)
				P.ability = "Limber"

			if("sunkern")
				P.stats = params2list("HP=30&attack=30&defense=30&speed=30&spec_att=30&spec_def=30&base_exp=52")
				P.learned_moves = list("6"="/obj/attack/growth","13"="/obj/attack/mega_drain","18"="/obj/attack/ingrain","25"="/obj/attack/endeavor","30"="/obj/attack/sunny_day","37"="/obj/attack/synthesis","42"="/obj/attack/giga_drain")
				P.egg_moves = list("/obj/attack/encore","/obj/attack/helping_hand","/obj/attack/leech_seed","/obj/attack/grasswhistle","/obj/attack/nature_power","/obj/attack/curse")
				P.start_moves = list("/obj/attack/absorb")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 42
				P.stoneevo = SSTONE
				P.evo = "sunflora"
				P.evotype = "stone"
				P.bicon = "iconsb/1.dmi"
				P.boff = 98
				P.number = "191"
				P.rareness = 235
				P.growth = "Para"
				P.lowevo = "sunkern"
				P.ability = "Chlorophyll"

			if("sunflora")
				P.stats = params2list("HP=75&attack=75&defense=55&speed=30&spec_att=105&spec_def=85&base_exp=146")
				P.learned_moves = list("6"="/obj/attack/growth","13"="/obj/attack/razor_leaf","18"="/obj/attack/ingrain","25"="/obj/attack/bullet_seed","30"="/obj/attack/sunny_day","37"="/obj/attack/petal_dance","42"="/obj/attack/solarbeam")
				P.start_moves = list("/obj/attack/absorb","/obj/attack/pound")
				P.type1 = GRASS
				P.type2 = null
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/1.dmi"
				P.boff = 105
				P.number = "192"
				P.rareness = 120
				P.growth = "Para"
				P.lowevo = "sunkern"
				P.moves = newlist(/obj/attack/encore,/obj/attack/leech_seed,/obj/attack/solarbeam,/obj/attack/sunny_day)
				P.ability = "Chlorophyll"

			if("yanma")
				P.stats = params2list("HP=65&attack=65&defense=45&speed=95&spec_att=75&spec_def=45&base_exp=147")
				P.learned_moves = list("6"="/obj/attack/quick_attack","12"="/obj/attack/double_team","17"="/obj/attack/sonic_boom","23"="/obj/attack/hypnosis","28"="/obj/attack/detect","34"="/obj/attack/uproar","39"="/obj/attack/wing_attack","45"="/obj/attack/supersonic","50"="/obj/attack/screech")
				P.egg_moves = list("/obj/attack/reversal", "/obj/attack/leech_life", "/obj/attack/whirlwind", "/obj/attack/silver_wind", "/obj/attack/signal_beam")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/foresight")
				P.type1 = BUG
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/6.dmi"
				P.boff = 98
				P.number = "193"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "yanma"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/signal_beam,/obj/attack/aerial_ace)
				P.ability = pick("Speed Boost","Compoundeyes")

			if("wooper")
				P.stats = params2list("HP=55&attack=45&defense=45&speed=15&spec_att=25&spec_def=25&base_exp=52")
				P.learned_moves = list("11"="/obj/attack/slam","16"="/obj/attack/mud_shot","21"="/obj/attack/amnesia","31"="/obj/attack/yawn","36"="/obj/attack/earthquake","41"="/obj/attack/rain_dance","51"="/obj/attack/mist*/obj/attack/haze")
				P.egg_moves = list("/obj/attack/ancientpower", "/obj/attack/safeguard", "/obj/attack/body_slam","/obj/attack/spit_up", "/obj/attack/stockpile", "/obj/attack/curse", "/obj/attack/mud_sport", "/obj/attack/pound")
				P.start_moves = list("/obj/attack/water_gun","/obj/attack/tail_whip")
				P.type1 = WATER
				P.type2 = GROUND
				P.level = _level

				P.which_icon = 30
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 24
				P.evo = "quagsire"
				P.evolevel = 20
				P.bicon = "iconsb/15.dmi"
				P.boff = 98
				P.number = "194"
				P.rareness = 255
				P.growth = "Med"
				P.lowevo = "wooper"
				P.ability = pick("Water Absorb","Damp")

			if("quagsire")
				P.stats = params2list("HP=95&attack=85&defense=85&speed=35&spec_att=65&spec_def=65&base_exp=137")
				P.learned_moves = list("11"="/obj/attack/slam","16"="/obj/attack/mud_shot","21"="/obj/attack/amnesia","31"="/obj/attack/yawn","36"="/obj/attack/earthquake","41"="/obj/attack/rain_dance","51"="/obj/attack/mist","61"="/obj/attack/haze")
				P.start_moves = list("/obj/attack/water_gun","/obj/attack/tail_whip")
				P.type1 = WATER
				P.type2 = GROUND
				P.which_icon = 30
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/15.dmi"
				P.boff = 105
				P.number = "195"
				P.rareness = 90
				P.growth = "Med"
				P.lowevo = "wooper"
				P.moves = newlist(/obj/attack/curse,/obj/attack/surf,/obj/attack/amnesia,/obj/attack/earthquake)
				P.ability = pick("Water Absorb","Damp")

			if("murkrow")
				P.stats = params2list("HP=60&attack=85&defense=42&speed=91&spec_att=85&spec_def=42&base_exp=107")
				P.learned_moves = list("9"="/obj/attack/astonish","14"="/obj/attack/pursuit","22"="/obj/attack/haze","27"="/obj/attack/night_shade","35"="/obj/attack/faint_attack","40"="/obj/attack/taunt","48"="/obj/attack/mean_look")
				P.egg_moves = list("/obj/attack/mirror_move", "/obj/attack/wing_attack", "/obj/attack/sky_attack", "/obj/attack/drill_peck", "/obj/attack/whirlwind", "/obj/attack/featherdance", "/obj/attack/perish_song", "/obj/attack/confuse_ray")
				P.start_moves = list("/obj/attack/peck")
				P.type1 = DARK
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/10.dmi"
				P.boff = 77
				P.number = "198"
				P.rareness = 30
				P.growth = "Para"
				P.lowevo = "murkrow"
				P.moves = newlist(/obj/attack/confuse_ray,/obj/attack/drill_peck,/obj/attack/faint_attack,/obj/attack/shadow_ball)
				P.ability = "Insomnia"

			if("misdreavus")
				P.stats = params2list("HP=60&attack=60&defense=60&speed=85&spec_att=85&spec_def=85&base_exp=147")
				P.learned_moves = list("6"="/obj/attack/spite","11"="/obj/attack/astonish","17"="/obj/attack/confuse_ray","23"="/obj/attack/mean_look","30"="/obj/attack/psybeam","37"="/obj/attack/pain_split","45"="/obj/attack/perish_song","53"="/obj/attack/grudge")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/destiny_bond","/obj/attack/imprison", "/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/growl","/obj/attack/psywave")
				P.type1 = GHOST
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/11.dmi"
				P.boff = 105
				P.number = "200"
				P.growth = "Fast"
				P.lowevo = "misdreavus"
				P.moves = newlist(/obj/attack/destiny_bond,/obj/attack/perish_song,/obj/attack/shadow_ball,/obj/attack/psychic)
				P.ability = "Levitate"

			if("unown")
				P.stats = params2list("HP=48&attack=72&defense=48&speed=48&spec_att=72&spec_def=48&base_exp=61")
				P.learned_moves = list()
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/hidden_power")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 20
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/11.dmi"
				P.boff = 98
				P.number = "201"
				P.rareness = 215
				P.growth = "Med"
				P.moves = newlist(/obj/attack/hidden_power)
				P.ability = "Levitate"

			if("wobbuffet")
				P.stats = params2list("HP=190&attack=33&defense=58&speed=33&spec_att=33&spec_def=58&base_exp=177")
				P.learned_moves = list()
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/counter","/obj/attack/mirror_coat","/obj/attack/safeguard","/obj/attack/destiny_bond")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/11.dmi"
				P.boff = 91
				P.number = "202"
				P.growth = "Med"
				P.lowevo = "wynaut"
				P.moves = newlist("/obj/attack/counter","/obj/attack/mirror_coat","/obj/attack/encore","/obj/attack/destiny_bond")
				P.ability = "Shadow Tag"

			if("girafarig")
				P.stats = params2list("HP=70&attack=80&defense=65&speed=85&spec_att=90&spec_def=65&base_exp=149")
				P.learned_moves = list("7"="/obj/attack/astonish","13"="/obj/attack/confusion","19"="/obj/attack/stomp","25"="/obj/attack/odor_sleuth","31"="/obj/attack/agility","37"="/obj/attack/baton_pass","43"="/obj/attack/psybeam","49"="/obj/attack/crunch")
				P.egg_moves = list("/obj/attack/take_down", "/obj/attack/amnesia", "/obj/attack/beat_up", "/obj/attack/foresight", "/obj/attack/future_sight", "/obj/attack/wish", "/obj/attack/magic_coat", "/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/5.dmi"
				P.boff = 63
				P.number = "203"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "girafarig"
				P.moves = newlist(/obj/attack/stomp,/obj/attack/agility,/obj/attack/crunch,/obj/attack/psychic)
				P.ability = pick("Inner Focus","Early Bird")

			if("pineco")
				P.stats = params2list("HP=50&attack=65&defense=90&speed=15&spec_att=35&spec_def=35&base_exp=60")
				P.learned_moves = list("8"="/obj/attack/selfdestruct","15"="/obj/attack/take_down","22"="/obj/attack/rapid_spin","29"="/obj/attack/bide","36"="/obj/attack/explosion","43"="/obj/attack/spikes","50"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/flail", "/obj/attack/swift", "/obj/attack/pin_missile", "/obj/attack/reflect", "/obj/attack/sand_tomb", "/obj/attack/counter")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/protect")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 24
				P.evo = "forretress"
				P.evolevel = 31
				P.bicon = "iconsb/6.dmi"
				P.boff = 84
				P.number = "204"
				P.rareness = 190
				P.growth = "Med"
				P.lowevo = "pineco"
				P.ability = "Sturdy"

			if("forretress")
				P.stats = params2list("HP=75&attack=90&defense=140&speed=40&spec_att=60&spec_def=60&base_exp=118")
				P.learned_moves = list("8"="/obj/attack/selfdestruct","15"="/obj/attack/take_down","22"="/obj/attack/rapid_spin","29"="/obj/attack/bide","31"="/obj/attack/zap_cannon","39"="/obj/attack/explosion","49"="/obj/attack/spikes","59"="/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/protect","/obj/attack/selfdestruct")
				P.type1 = BUG
				P.type2 = STEEL
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/6.dmi"
				P.boff = 91
				P.number = "205"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "pineco"
				P.moves = newlist(/obj/attack/bide,/obj/attack/pin_missile,/obj/attack/explosion,/obj/attack/spikes)
				P.ability = "Sturdy"

			if("dunsparce")
				P.stats = params2list("HP=100&attack=70&defense=70&speed=45&spec_att=65&spec_def=65&base_exp=75")
				P.learned_moves = list("4"="/obj/attack/defense_curl","11"="/obj/attack/yawn","14"="/obj/attack/glare","21"="/obj/attack/rollout","24"="/obj/attack/spite","31"="/obj/attack/pursuit","34"="/obj/attack/screech","41"="/obj/attack/take_down","44"="/obj/attack/flail","51"="/obj/attack/endeavor")
				P.egg_moves = list("/obj/attack/rock_slide", "/obj/attack/bide", "/obj/attack/bite", "/obj/attack/ancientpower", "/obj/attack/curse", "/obj/attack/headbutt", "/obj/attack/astonish")
				P.start_moves = list("/obj/attack/rage")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 2
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/1.dmi"
				P.boff = 91
				P.number = "206"
				P.rareness = 190
				P.growth = "Med"
				P.lowevo = "dunsparce"
				P.moves = newlist(/obj/attack/protect,/obj/attack/glare,/obj/attack/toxic,/obj/attack/headbutt)
				P.ability = "Serene Grace"

			if("gligar")
				P.stats = params2list("HP=65&attack=75&defense=105&speed=85&spec_att=35&spec_def=65&base_exp=108")
				P.learned_moves = list("6"="/obj/attack/sand_attack","13"="/obj/attack/harden","20"="/obj/attack/quick_attack","28"="/obj/attack/faint_attack","36"="/obj/attack/slash","44"="/obj/attack/screech","52"="/obj/attack/guillotine")
				P.egg_moves = list("/obj/attack/counter", "/obj/attack/razor_wind", "/obj/attack/wing_attack", "/obj/attack/metal_claw", "/obj/attack/sand_tomb")
				P.start_moves = list("/obj/attack/poison_sting")
				P.type1 = GROUND
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/10.dmi"
				P.boff = 84
				P.number = "207"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "gligar"
				P.moves = newlist(/obj/attack/double_team,/obj/attack/sand_tomb,/obj/attack/aerial_ace,/obj/attack/earthquake)
				P.ability = pick("Sand Veil","Hyper Cutter")

			if("snubbull")
				P.stats = params2list("HP=60&attack=80&defense=50&speed=30&spec_att=40&spec_def=40&base_exp=63")
				P.learned_moves = list("4"="/obj/attack/tail_whip","8"="/obj/attack/charm","13"="/obj/attack/bite","19"="/obj/attack/lick","26"="/obj/attack/roar","34"="/obj/attack/rage","43"="/obj/attack/take_down","53"="/obj/attack/crunch")
				P.egg_moves = list("/obj/attack/heal_bell", "/obj/attack/crunch", "/obj/attack/faint_attack", "/obj/attack/smellingsalt", "/obj/attack/present", "/obj/attack/metronome", "/obj/attack/reflect", "/obj/attack/snore")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/scary_face")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 36
				P.evo = "granbull"
				P.evolevel = 23
				P.bicon = "iconsb/13.dmi"
				P.boff = 98
				P.number = "209"
				P.rareness = 190
				P.growth = "Fast"
				P.lowevo = "snubbull"
				P.ability = "Intimidate"

			if("granbull")
				P.stats = params2list("HP=90&attack=120&defense=75&speed=45&spec_att=60&spec_def=60&base_exp=178")
				P.learned_moves = list("4"="/obj/attack/tail_whip","8"="/obj/attack/charm","13"="/obj/attack/bite","19"="/obj/attack/lick","28"="/obj/attack/roar","38"="/obj/attack/rage","51"="/obj/attack/take_down","61"="/obj/attack/crunch")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/scary_face")
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/13.dmi"
				P.boff = 105
				P.number = "210"
				P.rareness = 75
				P.growth = "Fast"
				P.lowevo = "snubbull"
				P.moves = newlist(/obj/attack/scary_face,/obj/attack/headbutt,/obj/attack/brick_break,/obj/attack/shadow_ball)
				P.ability = "Intimidate"

			if("qwilfish")
				P.stats = params2list("HP=65&attack=95&defense=75&speed=85&spec_att=55&spec_def=55&base_exp=100")
				P.learned_moves = list("9"="/obj/attack/harden*/obj/attack/minimize","13"="/obj/attack/water_gun","21"="/obj/attack/pin_missile","25"="/obj/attack/revenge","33"="/obj/attack/take_down","37"="/obj/attack/hydro_pump","45"="/obj/attack/destiny_bond")
				P.egg_moves = list("/obj/attack/haze", "/obj/attack/flail", "/obj/attack/supersonic", "/obj/attack/bubblebeam", "/obj/attack/astonish")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/poison_sting,/obj/attack/spikes)
				P.type1 = WATER
				P.type2 = POISON
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/5.dmi"
				P.boff = 98
				P.number = "211"
				P.growth = "Med"
				P.lowevo = "qwilfish"
			//	P.moves = newlist(/obj/attack/toxic,/obj/attack/minimize,/obj/attack/surf,/obj/attack/sludge_bomb)
				P.ability = pick("Swift Swim","Poison Point")

			if("shuckle")
				P.stats = params2list("HP=20&attack=10&defense=230&speed=5&spec_att=10&spec_def=230&base_exp=80")
				P.learned_moves = list("9"="/obj/attack/wrap","14"="/obj/attack/encore","23"="/obj/attack/safeguard","28"="/obj/attack/bide","37"="/obj/attack/rest")
				P.egg_moves = list("/obj/attack/sweet_scent")
				P.start_moves = list("/obj/attack/constrict","/obj/attack/withdraw")
				P.type1 = BUG
				P.type2 = ROCK
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/5.dmi"
				P.boff = 91
				P.number = "213"
				P.rareness = 190
				P.growth = "Para"
				P.lowevo = "shuckle"
				P.moves = newlist(/obj/attack/encore,/obj/attack/sandstorm,/obj/attack/protect,/obj/attack/toxic)
				P.ability = "Sturdy"

			if("heracross")
				P.stats = params2list("HP=80&attack=125&defense=75&speed=85&spec_att=40&spec_def=95&base_exp=200")
				P.learned_moves = list("6"="/obj/attack/horn_attack","11"="/obj/attack/endure","17"="/obj/attack/fury_attack","23"="/obj/attack/brick_break","30"="/obj/attack/counter","37"="/obj/attack/take_down","45"="/obj/attack/reversal","53"="/obj/attack/megahorn")
				P.egg_moves = list("/obj/attack/harden", "/obj/attack/bide", "/obj/attack/flail", "/obj/attack/false_swipe")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/leer")
				P.type1 = BUG
				P.type2 = FIGHTING
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/6.dmi"
				P.boff = 105
				P.number = "214"
				P.growth = "Slow"
				P.lowevo = "heracross"
				P.moves = newlist(/obj/attack/bulk_up,/obj/attack/reversal,/obj/attack/endure,/obj/attack/megahorn)
				P.ability = pick("Swarm","Guts")

			if("sneasel")
				P.stats = params2list("HP=55&attack=95&defense=55&speed=115&spec_att=35&spec_def=75&base_exp=132")
				P.learned_moves = list("6"="/obj/attack/taunt","11"="/obj/attack/quick_attack","17"="/obj/attack/screech","23"="/obj/attack/faint_attack","30"="/obj/attack/fury_swipes","37"="/obj/attack/agility","45"="/obj/attack/icy_wind","53"="/obj/attack/slash","57"="/obj/attack/beat_up","64"="/obj/attack/metal_claw")
				P.egg_moves = list("/obj/attack/spite", "/obj/attack/counter", "/obj/attack/bite", "/obj/attack/fake_out", "/obj/attack/reflect", "/obj/attack/crush_claw")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer")
				P.type1 = ICE
				P.type2 = DARK
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 0
				P.bicon = "iconsb/12.dmi"
				P.boff = 84
				P.number = "215"
				P.rareness = 60
				P.growth = "Para"
				P.lowevo = "sneasel"
				P.moves = newlist(/obj/attack/reflect,/obj/attack/brick_break,/obj/attack/ice_beam,/obj/attack/shadow_ball)
				P.ability = pick("Inner Focus","Keen Eye")

			if("teddiursa")
				P.stats = params2list("HP=60&attack=80&defense=50&speed=40&spec_att=50&spec_def=50&base_exp=124")
				P.learned_moves = list("7"="/obj/attack/lick","13"="/obj/attack/fury_swipes","19"="/obj/attack/fake_tears","25"="/obj/attack/faint_attack","31"="/obj/attack/rest","37"="/obj/attack/slash","43"="/obj/attack/snore","49"="/obj/attack/thrash")
				P.egg_moves = list("/obj/attack/counter", "/obj/attack/crunch", "/obj/attack/yawn", "/obj/attack/seismic_toss", "/obj/attack/take_down", "/obj/attack/metal_claw", "/obj/attack/fake_tears", "/obj/attack/sleep_talk")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 6
				P.evo = "ursaring"
				P.evolevel = 30
				P.bicon = "iconsb/13.dmi"
				P.boff = 84
				P.number = "216"
				P.rareness = 120
				P.growth = "Med"
				P.lowevo = "teddiursa"
				P.ability = "Limber"

			if("ursaring")
				P.stats = params2list("HP=90&attack=130&defense=75&speed=55&spec_att=75&spec_def=75&base_exp=189")
				P.learned_moves = list("7"="/obj/attack/lick","13"="/obj/attack/fury_swipes","19"="/obj/attack/fake_tears","25"="/obj/attack/faint_attack","31"="/obj/attack/rest","37"="/obj/attack/slash","43"="/obj/attack/snore","49"="/obj/attack/thrash")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer","/obj/attack/lick","/obj/attack/fury_swipes")
				P.type1 = NORMAL
				P.type2 = null
				P.which_icon = 30
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/13.dmi"
				P.boff = 91
				P.number = "217"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "teddiursa"
				P.moves = newlist(/obj/attack/sleep_talk,/obj/attack/rest,/obj/attack/slash,/obj/attack/earthquake)
				P.ability = "Guts"

			if("slugma")
				P.stats = params2list("HP=40&attack=40&defense=40&speed=20&spec_att=70&spec_def=40&base_exp=78")
				P.learned_moves = list("8"="/obj/attack/ember","15"="/obj/attack/rock_throw","22"="/obj/attack/harden","29"="/obj/attack/amnesia","36"="/obj/attack/flamethrower","43"="/obj/attack/rock_slide","50"="/obj/attack/body_slam")
				P.egg_moves = list("/obj/attack/acid_armor","/obj/attack/heat_wave")
				P.start_moves = list("/obj/attack/smog","/obj/attack/yawn")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 31
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 18
				P.evo = "magcargo"
				P.evolevel = 38
				P.bicon = "iconsb/5.dmi"
				P.boff = 70
				P.number = "218"
				P.rareness = 190
				P.growth = "Slow"
				P.lowevo = "slugma"
				P.ability = pick("Magma Armor","Flame Body")

			if("magcargo")
				P.stats = params2list("HP=50&attack=50&defense=120&speed=30&spec_att=80&spec_def=80&base_exp=154")
				P.learned_moves = list("8"="/obj/attack/ember","15"="/obj/attack/rock_throw","22"="/obj/attack/harden","29"="/obj/attack/amnesia","36"="/obj/attack/flamethrower","48"="/obj/attack/rock_slide","60"="/obj/attack/body_slam")
				P.start_moves = list("/obj/attack/smog","/obj/attack/ember","/obj/attack/rock_throw")
				P.type1 = FIRE
				P.type2 = ROCK
				P.which_icon = 31
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/5.dmi"
				P.boff = 77
				P.number = "219"
				P.rareness = 75
				P.growth = "Slow"
				P.lowevo = "slugma"
				P.moves = newlist(/obj/attack/rock_slide,/obj/attack/light_screen,/obj/attack/amnesia,/obj/attack/flamethrower)
				P.ability = pick("Magma Armor","Flame Body")

			if("swinub")
				P.stats = params2list("HP=50&attack=50&defense=40&speed=50&spec_att=30&spec_def=30&base_exp=78")
				P.learned_moves = list("10"="/obj/attack/powder_snow","19"="/obj/attack/endure","28"="/obj/attack/take_down","37"="/obj/attack/mist","46"="/obj/attack/blizzard","55"="/obj/attack/amnesia")
				P.egg_moves = list("/obj/attack/rock_slide", "/obj/attack/bite", "/obj/attack/ancientpower", "/obj/attack/body_slam", "/obj/attack/take_down", "/obj/attack/double_edge", "/obj/attack/icicle_spear", "/obj/attack/mud_shot")
				P.moves = newlist(/obj/attack/tackle,/obj/attack/odor_sleuth,/obj/attack/powder_snow,/obj/attack/endure)
				P.type1 = ICE
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 30
				P.evo = "piloswine"
				P.evolevel = 33
				P.bicon = "iconsb/12.dmi"
				P.boff = 70
				P.number = "220"
				P.rareness = 215
				P.growth = "Slow"
				P.lowevo = "swinub"
				P.ability = "Oblivious"

			if("piloswine")
				P.stats = params2list("HP=100&attack=100&defense=80&speed=50&spec_att=60&spec_def=60&base_exp=178")
				P.learned_moves = list("10"="/obj/attack/powder_snow","19"="/obj/attack/endure","28"="/obj/attack/take_down","33"="/obj/attack/fury_attack","42"="/obj/attack/mist","56"="/obj/attack/blizzard","70"="/obj/attack/amnesia")
				P.start_moves = list("/obj/attack/horn_attack","/obj/attack/powder_snow","/obj/attack/endure")
				P.type1 = ICE
				P.type2 = GROUND
				P.which_icon = 17
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/12.dmi"
				P.boff = 77
				P.number = "221"
				P.rareness = 75
				P.growth = "Slow"
				P.lowevo = "swinub"
				P.moves = newlist(/obj/attack/mist,/obj/attack/amnesia,/obj/attack/blizzard,/obj/attack/earthquake)
				P.ability = "Oblivious"

			if("corsola")
				P.stats = params2list("HP=55&attack=55&defense=85&speed=35&spec_att=65&spec_def=65&base_exp=113")
				P.learned_moves = list("6"="/obj/attack/harden","12"="/obj/attack/bubble","17"="/obj/attack/recover*/obj/attack/refresh","23"="/obj/attack/bubblebeam","28"="/obj/attack/spike_cannon","34"="/obj/attack/rock_blast","39"="/obj/attack/mirror_coat","45"="/obj/attack/ancientpower")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/rock_slide", "/obj/attack/mist", "/obj/attack/ingrain", "/obj/attack/amnesia", "/obj/attack/icicle_spear", "/obj/attack/barrier", "/obj/attack/confuse_ray")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = WATER
				P.type2 = ROCK
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/5.dmi"
				P.boff = 84
				P.number = "222"
				P.rareness = 60
				P.growth = "Fast"
				P.lowevo = "corsola"
				P.moves = newlist(/obj/attack/mirror_coat,/obj/attack/ancientpower,/obj/attack/surf,/obj/attack/amnesia)
				P.ability = pick("Hustle","Natural Cure")

			if("remoraid")
				P.stats = params2list("HP=35&attack=65&defense=35&speed=65&spec_att=65&spec_def=35&base_exp=78")
				P.learned_moves = list("11"="/obj/attack/lock_on","22"="/obj/attack/psybeam*/obj/attack/aurora_beam*/obj/attack/bubblebeam","33"="/obj/attack/focus_energy","44"="/obj/attack/ice_beam","55"="/obj/attack/hyper_beam")
				P.egg_moves = list("/obj/attack/screech", "/obj/attack/octazooka", "/obj/attack/haze", "/obj/attack/supersonic", "/obj/attack/aurora_beam", "/obj/attack/rock_blast", "/obj/attack/thunder_wave")
				P.start_moves = list("/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 36
				P.evo = "octillery"
				P.evolevel = 25
				P.bicon = "iconsb/12.dmi"
				P.boff = 56
				P.number = "223"
				P.rareness = 190
				P.growth = "Med"
				P.lowevo = "remoraid"
				P.ability = "Hustle"

			if("octillery")
				P.stats = params2list("HP=75&attack=105&defense=75&speed=45&spec_att=105&spec_def=75&base_exp=164")
				P.learned_moves = list("11"="/obj/attack/lock_on","22"="/obj/attack/psybeam*/obj/attack/aurora_beam*/obj/attack/bubblebeam","25"="/obj/attack/octazooka","38"="/obj/attack/focus_energy","54"="/obj/attack/ice_beam","70"="/obj/attack/hyper_beam")
				P.start_moves = list("/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = null
				P.which_icon = 16
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/12.dmi"
				P.boff = 63
				P.number = "224"
				P.rareness = 75
				P.growth = "Med"
				P.lowevo = "remoraid"
				P.moves = newlist(/obj/attack/rock_blast,/obj/attack/thunder_wave,/obj/attack/ice_beam,/obj/attack/surf)
				P.ability = "Suction Cups"

			if("delibird")
				P.stats = params2list("HP=45&attack=55&defense=45&speed=75&spec_att=65&spec_def=45&base_exp=183")
				P.learned_moves = list()
				P.egg_moves = list("/obj/attack/aurora_beam", "/obj/attack/rapid_spin", "/obj/attack/quick_attack", "/obj/attack/splash", "/obj/attack/future_sight", "/obj/attack/ice_ball")
				P.start_moves = list("/obj/attack/present","/obj/attack/aurora_beam","/obj/attack/quick_attack")
				P.type1 = ICE
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/10.dmi"
				P.boff = 91
				P.number = "225"
				P.growth = "Fast"
				P.lowevo = "delibird"
				P.moves = newlist(/obj/attack/future_sight,/obj/attack/aurora_beam,/obj/attack/protect,/obj/attack/toxic)
				P.ability = pick("Hustle","Vital Spirit")

			if("mantine")
				P.stats = params2list("HP=65&attack=40&defense=70&speed=70&spec_att=80&spec_def=140&base_exp=168")
				P.learned_moves = list("8"="/obj/attack/supersonic","16"="/obj/attack/bubblebeam","22"="/obj/attack/take_down","29"="/obj/attack/agility","36"="/obj/attack/wing_attack","43"="/obj/attack/water_pulse","50"="/obj/attack/confuse_ray")
				P.egg_moves = list("/obj/attack/splash", "/obj/attack/future_sight", "/obj/attack/ice_ball", "/obj/attack/quick_attack", "/obj/attack/rapid_spin", "/obj/attack/aurora_beam")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/bubble")
				P.type1 = WATER
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/14.dmi"
				P.boff = 63
				P.number = "226"
				P.rareness = 25
				P.growth = "Slow"
				P.lowevo = "mantine"
				P.moves = newlist(/obj/attack/ice_ball,/obj/attack/confuse_ray,/obj/attack/wing_attack,/obj/attack/surf)
				P.ability = pick("Water Absorb","Swift Swim")

			if("skarmory")
				P.stats = params2list("HP=65&attack=80&defense=140&speed=70&spec_att=40&spec_def=70&base_exp=168")
				P.learned_moves = list("10"="/obj/attack/sand_attack","13"="/obj/attack/swift","16"="/obj/attack/agility","26"="/obj/attack/fury_attack","29"="/obj/attack/air_cutter","32"="/obj/attack/steel_wing","42"="/obj/attack/spikes","45"="/obj/attack/metal_sound")
				P.egg_moves = list("/obj/attack/pursuit", "/obj/attack/drill_peck", "/obj/attack/whirlwind", "/obj/attack/sky_attack", "/obj/attack/curse")
				P.start_moves = list("/obj/attack/leer","/obj/attack/peck")
				P.type1 = STEEL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/10.dmi"
				P.boff = 98
				P.number = "227"
				P.rareness = 25
				P.growth = "Slow"
				P.lowevo = "skarmory"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/curse,/obj/attack/steel_wing,/obj/attack/drill_peck)
				P.ability = pick("Keen Eye","Sturdy")

			if("houndour")
				P.stats = params2list("HP=45&attack=60&defense=30&speed=65&spec_att=80&spec_def=50&base_exp=114")
				P.learned_moves = list("7"="/obj/attack/howl","13"="/obj/attack/smog","19"="/obj/attack/roar","25"="/obj/attack/bite","31"="/obj/attack/odor_sleuth","37"="/obj/attack/faint_attack","43"="/obj/attack/flamethrower","49"="/obj/attack/crunch")
				P.egg_moves = list("/obj/attack/rage", "/obj/attack/spite", "/obj/attack/pursuit", "/obj/attack/counter", "/obj/attack/reversal", "/obj/attack/beat_up", "/obj/attack/fire_spin", "/obj/attack/will_o_wisp")
				P.start_moves = list("/obj/attack/leer","/obj/attack/ember")
				P.type1 = DARK
				P.type2 = FIRE
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 36
				P.evo = "houndoom"
				P.evolevel = 24
				P.bicon = "iconsb/8.dmi"
				P.boff = 84
				P.number = "228"
				P.rareness = 120
				P.growth = "Slow"
				P.lowevo = "houndour"
				P.ability = pick("Early Bird","Flash Fire")

			if("houndoom")
				P.stats = params2list("HP=75&attack=90&defense=50&speed=95&spec_att=110&spec_def=80&base_exp=204")
				P.learned_moves = list("7"="/obj/attack/howl","13"="/obj/attack/smog","19"="/obj/attack/roar","27"="/obj/attack/bite","35"="/obj/attack/odor_sleuth","43"="/obj/attack/faint_attack","51"="/obj/attack/flamethrower","59"="/obj/attack/crunch")
				P.start_moves = list("/obj/attack/leer","/obj/attack/ember")
				P.type1 = DARK
				P.type2 = FIRE
				P.which_icon = 4
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/8.dmi"
				P.boff = 91
				P.number = "229"
				P.growth = "Slow"
				P.lowevo = "houndour"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/crunch,/obj/attack/sunny_day,/obj/attack/flamethrower)
				P.ability = pick("Early Bird","Flash Fire")


			if("phanpy")
				P.stats = params2list("HP=90&attack=60&defense=60&speed=40&spec_att=40&spec_def=40&base_exp=124")
				P.learned_moves = list("9"="/obj/attack/defense_curl","17"="/obj/attack/flail","25"="/obj/attack/take_down","33"="/obj/attack/rollout","41"="/obj/attack/endure","49"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/focus_energy", "/obj/attack/ancientpower", "/obj/attack/body_slam","/obj/attack/fissure", "/obj/attack/counter", "/obj/attack/snore")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/odor_sleuth")
				P.type1 = GROUND
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 12
				P.evo = "donphan"
				P.evolevel = 25
				P.bicon = "iconsb/12.dmi"
				P.boff = 91
				P.number = "231"
				P.rareness = 120
				P.growth = "Med"
				P.lowevo = "phanpy"
				P.ability = "Sturdy"

			if("donphan")
				P.stats = params2list("HP=90&attack=120&defense=120&speed=50&spec_att=60&spec_def=60&base_exp=189")
				P.learned_moves = list("9"="/obj/attack/defense_curl","17"="/obj/attack/flail","25"="/obj/attack/fury_attack","33"="/obj/attack/rollout","41"="/obj/attack/rapid_spin","49"="/obj/attack/earthquake")
				P.start_moves = list("/obj/attack/horn_attack","/obj/attack/growl")
				P.type1 = GROUND
				P.type2 = null
				P.which_icon = 17
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/12.dmi"
				P.boff = 98
				P.number = "232"
				P.rareness = 60
				P.growth = "Med"
				P.lowevo = "phanpy"
				P.moves = newlist(/obj/attack/rollout,/obj/attack/focus_energy,/obj/attack/counter,/obj/attack/earthquake)
				P.ability = "Sturdy"

			if("stantler")
				P.stats = params2list("HP=73&attack=95&defense=62&speed=85&spec_att=85&spec_def=65&base_exp=165")
				P.learned_moves = list("7"="/obj/attack/leer","13"="/obj/attack/astonish","19"="/obj/attack/hypnosis","25"="/obj/attack/stomp","31"="/obj/attack/role_play","37"="/obj/attack/take_down","43"="/obj/attack/confuse_ray","49"="/obj/attack/calm_mind")
				P.egg_moves = list("/obj/attack/spite", "/obj/attack/disable", "/obj/attack/bite", "/obj/attack/swagger", "/obj/attack/extrasensory", "/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/8.dmi"
				P.boff = 105
				P.number = "234"
				P.growth = "Slow"
				P.lowevo = "stantler"
				P.moves = newlist(/obj/attack/stomp,/obj/attack/dream_eater,/obj/attack/hypnosis,/obj/attack/swagger)
				P.ability = "Intimidate"

			if("smeargle")
				P.stats = params2list("HP=55&attack=20&defense=35&speed=75&spec_att=20&spec_def=45&base_exp=106")
				P.learned_moves = list("11"="/obj/attack/sketch","21"="/obj/attack/sketch","31"="/obj/attack/sketch","41"="/obj/attack/sketch","51"="/obj/attack/sketch","61"="/obj/attack/sketch","71"="/obj/attack/sketch","81"="/obj/attack/sketch","91"="/obj/attack/sketch")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/sketch")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/8.dmi"
				P.boff = 98
				P.number = "235"
				P.growth = "Fast"
				P.lowevo = "smeargle"
				P.moves = newlist(/obj/attack/belly_drum,/obj/attack/baton_pass,/obj/attack/substitute,/obj/attack/spore)
				P.ability = "Own Tempo"

			if("miltank")
				P.stats = params2list("HP=95&attack=80&defense=105&speed=100&spec_att=40&spec_def=70&base_exp=200")
				P.learned_moves = list("8"="/obj/attack/defense_curl","13"="/obj/attack/stomp","19"="/obj/attack/milk_drink","26"="/obj/attack/bide","34"="/obj/attack/rollout","43"="/obj/attack/body_slam","53"="/obj/attack/heal_bell")
				P.egg_moves = list("/obj/attack/reversal", "/obj/attack/seismic_toss", "/obj/attack/present","/obj/attack/endure", "/obj/attack/helping_hand", "/obj/attack/curse", "/obj/attack/sleep_talk", "/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/5.dmi"
				P.boff = 105
				P.number = "241"
				P.growth = "Slow"
				P.gender = FEMALE
				P.lowevo = "miltank"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/present,/obj/attack/stomp,/obj/attack/heal_bell)
				P.ability = "Thick Fat"

			if("raikou")
				P.stats = params2list("HP=90&attack=85&defense=75&speed=115&spec_att=115&spec_def=100&base_exp=216")
				P.learned_moves = list("11"="/obj/attack/thundershock","21"="/obj/attack/roar","31"="/obj/attack/quick_attack","41"="/obj/attack/spark","51"="/obj/attack/reflect","61"="/obj/attack/crunch","71"="/obj/attack/thunder","81"="/obj/attack/calm_mind")
				P.start_moves = list("/obj/attack/bite","/obj/attack/leer")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/14.dmi"
				P.boff = 77
				P.number = "243"
				P.rareness = 3
				P.growth = "Slow"
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/crunch,/obj/attack/spark,/obj/attack/reflect,/obj/attack/roar)

			if("entei")
				P.stats = params2list("HP=115&attack=115&defense=85&speed=100&spec_att=90&spec_def=75&base_exp=217")
				P.learned_moves = list("11"="/obj/attack/ember","21"="/obj/attack/roar","31"="/obj/attack/fire_spin","41"="/obj/attack/stomp","51"="/obj/attack/flamethrower","61"="/obj/attack/swagger","71"="/obj/attack/fire_blast","81"="/obj/attack/calm_mind")
				P.start_moves = list("/obj/attack/bite","/obj/attack/leer")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/14.dmi"
				P.boff = 70
				P.number = "244"
				P.rareness = 3
				P.growth = "Slow"
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/crunch,/obj/attack/flame_wheel,/obj/attack/reflect,/obj/attack/stomp)

			if("suicune")
				P.stats = params2list("HP=100&attack=75&defense=115&speed=85&spec_att=90&spec_def=115&base_exp=215")
				P.learned_moves = list("11"="/obj/attack/bubblebeam","21"="/obj/attack/rain_dance","31"="/obj/attack/gust","41"="/obj/attack/aurora_beam","51"="/obj/attack/mist","61"="/obj/attack/mirror_coat","71"="/obj/attack/hydro_pump","81"="/obj/attack/calm_mind")
				P.start_moves = list("/obj/attack/bite","/obj/attack/leer")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/14.dmi"
				P.boff = 84
				P.number = "245"
				P.rareness = 3
				P.growth = "Slow"
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/gust,/obj/attack/bubblebeam,/obj/attack/mirror_coat,/obj/attack/rain_dance)

			if("larvitar")
				P.stats = params2list("HP=50&attack=64&defense=50&speed=41&spec_att=45&spec_def=50&base_exp=67")
				P.learned_moves = list("8"="/obj/attack/sandstorm","15"="/obj/attack/screech","22"="/obj/attack/rock_slide","29"="/obj/attack/thrash","36"="/obj/attack/scary_face","43"="/obj/attack/crunch","50"="/obj/attack/earthquake","57"="/obj/attack/hyper_beam")
				P.egg_moves = list("/obj/attack/pursuit", "/obj/attack/focus_energy", "/obj/attack/outrage", "/obj/attack/ancientpower", "/obj/attack/stomp", "/obj/attack/dragon_dance", "/obj/attack/curse")
				P.start_moves = list("/obj/attack/bite","/obj/attack/leer")
				P.type1 = ROCK
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 18
				P.evo = "pupitar"
				P.evolevel = 30
				P.bicon = "iconsb/2.dmi"
				P.boff = 91
				P.number = "246"
				P.growth = "Slow"
				P.lowevo = "larvitar"
				P.ability = "Guts"

			if("pupitar")
				P.stats = params2list("HP=70&attack=84&defense=70&speed=51&spec_att=65&spec_def=70&base_exp=144")
				P.learned_moves = list("8"="/obj/attack/sandstorm","15"="/obj/attack/screech","22"="/obj/attack/rock_slide","29"="/obj/attack/thrash","38"="/obj/attack/scary_face","47"="/obj/attack/crunch","56"="/obj/attack/earthquake","65"="/obj/attack/hyper_beam")
				P.start_moves = list("/obj/attack/bite","/obj/attack/leer","/obj/attack/sandstorm","/obj/attack/screech")
				P.type1 = ROCK
				P.type2 = GROUND
				P.which_icon = 30
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 24
				P.evo = "tyranitar"
				P.evolevel = 55
				P.bicon = "iconsb/2.dmi"
				P.boff = 98
				P.number = "247"
				P.growth = "Slow"
				P.lowevo = "larvitar"
				P.ability = "Shed Skin"

			if("tyranitar")
				P.stats = params2list("HP=100&attack=134&defense=110&speed=61&spec_att=100&spec_def=95&base_exp=218")
				P.learned_moves = list("8"="/obj/attack/sandstorm","15"="/obj/attack/screech","22"="/obj/attack/rock_slide","29"="/obj/attack/thrash","38"="/obj/attack/scary_face","47"="/obj/attack/crunch","61"="/obj/attack/earthquake","75"="/obj/attack/hyper_beam")
				P.start_moves = list("/obj/attack/bite","/obj/attack/leer","/obj/attack/sandstorm","/obj/attack/screech")
				P.type1 = ROCK
				P.type2 = DARK
				P.which_icon = 30
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/2.dmi"
				P.boff = 105
				P.number = "248"
				P.growth = "Slow"
				P.lowevo = "larvitar"
				P.ability = "Sand Stream"
				P.moves = newlist(/obj/attack/rock_slide,/obj/attack/crunch,/obj/attack/scary_face,/obj/attack/hyper_beam)

			if("lugia")
				P.stats = params2list("HP=106&attack=90&defense=130&speed=110&spec_att=90&spec_def=154&base_exp=220")
				P.learned_moves = list("11"="/obj/attack/safeguard","22"="/obj/attack/gust","33"="/obj/attack/recover","44"="/obj/attack/hydro_pump","55"="/obj/attack/rain_dance","66"="/obj/attack/swift","77"="/obj/attack/aeroblast","88"="/obj/attack/ancientpower","99"="/obj/attack/future_sight")
				P.start_moves = list("/obj/attack/whirlwind")
				P.type1 = PSYCHIC
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 12
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 12
				P.bicon = "iconsb/4.dmi"
				P.boff = 7
				P.number = "249"
				P.rareness = 3
				P.growth = "Slow"
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/aeroblast,/obj/attack/psychic,/obj/attack/rain_dance,/obj/attack/future_sight)

			if("ho-oh")
				P.stats = params2list("HP=106&attack=130&defense=90&speed=90&spec_att=110&spec_def=154&base_exp=220")
				P.learned_moves = list("11"="/obj/attack/safeguard","22"="/obj/attack/gust","33"="/obj/attack/recover","44"="/obj/attack/fire_blast","55"="/obj/attack/sunny_day","66"="/obj/attack/swift","77"="/obj/attack/sacred_fire","88"="/obj/attack/ancientpower","99"="/obj/attack/future_sight")
				P.start_moves = list("/obj/attack/whirlwind")
				P.type1 = FIRE
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 13
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 18
				P.bicon = "iconsb/4.dmi"
				P.number = "250"
				P.rareness = 3
				P.growth = "Slow"
				P.gender = NEUTER
				P.ability = "Pressure"
				P.moves = newlist(/obj/attack/sacred_fire,/obj/attack/fly,/obj/attack/sunny_day,/obj/attack/future_sight)

			if("celebi")
				P.stats = params2list("HP=100&attack=100&defense=100&speed=100&spec_att=100&spec_def=100&base_exp=64")
				P.learned_moves = list("10"="/obj/attack/safeguard","20"="/obj/attack/ancientpower","30"="/obj/attack/future_sight","40"="/obj/attack/baton_pass","50"="/obj/attack/perish_song")
				P.start_moves = list("/obj/attack/leech_seed","/obj/attack/confusion","/obj/attack/recover","/obj/attack/heal_bell")
				P.type1 = PSYCHIC
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/10.dmi"
				P.boff = 105
				P.number = "251"
				P.growth = "Para"
				P.gender = NEUTER
				P.ability = "Natural Cure"

			else
				del P

		return P

	get_rs(_name,_level)
		var/mob/pokemon/P = new
		switch(_name)
			if("treecko")
				P.stats = params2list("HP=40&attack=45&defense=35&speed=70&spec_att=65&spec_def=55&base_exp=64")
				P.learned_moves = list("6"="/obj/attack/absorb","11"="/obj/attack/quick_attack","16"="/obj/attack/pursuit","21"="/obj/attack/screech","26"="/obj/attack/mega_drain","31"="/obj/attack/agility","36"="/obj/attack/slam","41"="/obj/attack/detect","46"="/obj/attack/giga_drain")
				P.egg_moves = list("/obj/attack/endeavor","/obj/attack/mud_sport","/obj/attack/dragonbreath","/obj/attack/crush_claw","/obj/attack/leech_seed")
				P.start_moves = list("/obj/attack/pound","/obj/attack/leer")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/17.dmi"
				P.number = "252"
				P.evo = "grovyle"
				P.evolevel = 16
				P.growth = "Para"
				P.lowevo = "treecko"
				P.ability = "Overgrow"

			if("grovyle")
				P.stats = params2list("HP=50&attack=65&defense=45&speed=95&spec_att=85&spec_def=55&base_exp=141")
				P.learned_moves = list("16"="/obj/attack/fury_cutter","23"="/obj/attack/screech","29"="/obj/attack/leaf_blade","35"="/obj/attack/agility","41"="/obj/attack/slam","47"="/obj/attack/detect","53"="/obj/attack/false_swipe")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/17.dmi"
				P.boff = 7
				P.number = "253"
				P.evo = "sceptile"
				P.evolevel = 16
				P.growth = "Para"
				P.lowevo = "treecko"
				P.ability = "Overgrow"

			if("sceptile")
				P.stats = params2list("HP=70&attack=85&defense=55&speed=120&spec_att=105&spec_def=85&base_exp=208")
				P.learned_moves = list("43"="/obj/attack/slam","51"="/obj/attack/detect","59"="/obj/attack/false_swipe")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/2.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/17.dmi"
				P.boff = 14
				P.number = "254"
				P.growth = "Para"
				P.lowevo = "treecko"
				P.moves = newlist(/obj/attack/dragon_claw,/obj/attack/toxic,/obj/attack/leech_seed,/obj/attack/leaf_blade)
				P.ability = "Overgrow"

			if("torchic")
				P.stats = params2list("HP=45&attack=60&defense=40&speed=45&spec_att=70&spec_def=50&base_exp=65")
				P.learned_moves = list("7"="/obj/attack/focus_energy","11"="/obj/attack/ember","16"="/obj/attack/peck","19"="/obj/attack/sand_attack","25"="/obj/attack/fire_spin","28"="/obj/attack/quick_attack","34"="/obj/attack/slash","37"="/obj/attack/mirror_move","43"="/obj/attack/flamethrower")
				P.egg_moves = list("/obj/attack/endure","/obj/attack/swagger","/obj/attack/rock_slide","/obj/attack/smellingsalt","/obj/attack/counter","/obj/attack/reversal")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/growl")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/17.dmi"
				P.boff = 21
				P.number = "255"
				P.evo = "combusken"
				P.evolevel = 16
				P.growth = "Para"
				P.lowevo = "torchic"
				P.ability = "Blaze"

			if("combusken")
				P.stats = params2list("HP=60&attack=85&defense=50&speed=55&spec_att=85&spec_def=60&base_exp=142")
				P.learned_moves = list("16"="/obj/attack/double_kick","21"="/obj/attack/sand_attack","28"="/obj/attack/bulk_up","32"="/obj/attack/quick_attack","39"="/obj/attack/slash","43"="/obj/attack/mirror_move","50"="/obj/attack/sky_uppercut")
				P.type1 = FIRE
				P.type2 = FIGHTING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/17.dmi"
				P.boff = 28
				P.number = "256"
				P.evo = "blaziken"
				P.evolevel = 36
				P.growth = "Para"
				P.lowevo = "torchic"
				P.ability = "Blaze"

			if("blaziken")
				P.stats = params2list("HP=80&attack=120&defense=70&speed=80&spec_att=110&spec_def=70&base_exp=209")
				P.learned_moves = list("36"="/obj/attack/blaze_kick","42"="/obj/attack/slash","49"="/obj/attack/mirror_move","59"="/obj/attack/sky_uppercut")
				P.type1 = FIRE
				P.type2 = FIGHTING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/4.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/17.dmi"
				P.boff = 35
				P.number = "257"
				P.growth = "Para"
				P.lowevo = "torchic"
				P.moves = newlist(/obj/attack/slash,/obj/attack/swagger,/obj/attack/brick_break,/obj/attack/flamethrower)
				P.ability = "Blaze"

			if("mudkip")
				P.stats = params2list("HP=50&attack=70&defense=50&speed=40&spec_att=50&spec_def=50&base_exp=66")
				P.learned_moves = list("6"="/obj/attack/mud_slap","10"="/obj/attack/water_gun","15"="/obj/attack/bide","19"="/obj/attack/foresight","24"="/obj/attack/mud_sport","28"="/obj/attack/take_down","33"="/obj/attack/whirlpool","37"="/obj/attack/protect","42"="/obj/attack/hydro_pump","46"="/obj/attack/endeavor")
				P.egg_moves = list("/obj/attack/curse","/obj/attack/ice_ball","/obj/attack/mirror_coat","/obj/attack/stomp","/obj/attack/refresh","/obj/attack/uproar")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = WATER
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/17.dmi"
				P.boff = 42
				P.number = "258"
				P.evo = "marshtomp"
				P.evolevel = 16
				P.growth = "Para"
				P.lowevo = "mudkip"
				P.ability = "Torrent"

			if("marshtomp")
				P.stats = params2list("HP=70&attack=85&defense=70&speed=50&spec_att=60&spec_def=70&base_exp=143")
				P.learned_moves = list("16"="/obj/attack/mud_shot","20"="/obj/attack/foresight","25"="/obj/attack/mud_sport","31"="/obj/attack/take_down","37"="/obj/attack/muddy_water","42"="/obj/attack/protect","46"="/obj/attack/earthquake","53"="/obj/attack/endeavor")
				P.egg_moves = list()
				P.type1 = WATER
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/17.dmi"
				P.boff = 49
				P.number = "259"
				P.evo = "swampert"
				P.evolevel = 36
				P.growth = "Para"
				P.lowevo = "mudkip"
				P.ability = "Torrent"

			if("swampert")
				P.stats = params2list("HP=100&attack=110&defense=90&speed=60&spec_att=85&spec_def=90&base_exp=210")
				P.learned_moves = list("39"="/obj/attack/muddy_water","46"="/obj/attack/protect","52"="/obj/attack/earthquake","61"="/obj/attack/endeavor")
				P.egg_moves = list()
				P.type1 = WATER
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/32.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/17.dmi"
				P.boff = 56
				P.number = "260"
				P.growth = "Para"
				P.lowevo = "mudkip"
				P.moves = newlist(/obj/attack/refresh,/obj/attack/curse,/obj/attack/earthquake,/obj/attack/surf)
				P.ability = "Torrent"

			if("poochyena")
				P.stats = params2list("HP=35&attack=55&defense=35&speed=35&spec_att=30&spec_def=30&base_exp=57")
				P.learned_moves = list("5"="/obj/attack/howl","9"="/obj/attack/sand_attack","13"="/obj/attack/bite","17"="/obj/attack/odor_sleuth","21"="/obj/attack/roar","25"="/obj/attack/swagger","33"="/obj/attack/take_down","37"="/obj/attack/taunt","41"="/obj/attack/crunch","45"="/obj/attack/thief")
				P.egg_moves = list("/obj/attack/leer","/obj/attack/yawn","/obj/attack/astonish","/obj/attack/covet","/obj/attack/poison_fang")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = DARK
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/17.dmi"
				P.boff = 63
				P.number = "261"
				P.evo = "mightyena"
				P.evolevel = 18
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "poochyena"
				P.ability = "Vital Spirit"

			if("mightyena")
				P.stats = params2list("HP=70&attack=90&defense=70&speed=70&spec_att=60&spec_def=60&base_exp=116")
				P.learned_moves = list("5"="/obj/attack/howl","9"="/obj/attack/sand_attack","13"="/obj/attack/bite","17"="/obj/attack/odor_sleuth","22"="/obj/attack/roar","27"="/obj/attack/swagger","32"="/obj/attack/scray_face","37"="/obj/attack/take_down","42"="/obj/attack/taunt","47"="/obj/attack/crunch","52"="/obj/attack/thief")
				P.type1 = DARK
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/17.dmi"
				P.boff = 70
				P.number = "262"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "poochyena"
				P.moves = newlist(/obj/attack/take_down,/obj/attack/attract,/obj/attack/howl,/obj/attack/shadow_ball)
				P.ability = "Intimidate"

			if("zigzagoon")
				P.stats = params2list("HP=38&attack=30&defense=41&speed=60&spec_att=30&spec_def=41&base_exp=57")
				P.learned_moves = list("5"="/obj/attack/tail_whip","9"="/obj/attack/headbutt","13"="/obj/attack/sand_attack","17"="/obj/attack/odor_sleuth" ,"21"="/obj/attack/mud_sport","25"="/obj/attack/pin_missile","29"="/obj/attack/covet", "33"="/obj/attack/flail","37"="/obj/attack/rest","41"="/obj/attack/belly_drum")
				P.egg_moves = list("/obj/attack/substitute","/obj/attack/charm","/obj/attack/pursuit","/obj/attack/tickle","/obj/attack/trick")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/17.dmi"
				P.boff = 77
				P.number = "263"
				P.evo = "linoone"
				P.evolevel = 20
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "zigzagoon"
				P.ability = "Limber"

			if("linoone")
				P.stats = params2list("HP=78&attack=70&defense=61&speed=100&spec_att=50&spec_def=61&base_exp=116")
				P.learned_moves = list("5"="/obj/attack/tail_whip","9"="/obj/attack/headbutt","13"="/obj/attack/sand_attack","17"="/obj/attack/odor_sleuth" ,"23"="/obj/attack/mud_sport","29"="/obj/attack/fury_swipes","35"="/obj/attack/covet", "41"="/obj/attack/flail","47"="/obj/attack/rest","53"="/obj/attack/belly_drum")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/25.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/17.dmi"
				P.boff = 84
				P.number = "264"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "zigzagoon"
				P.moves = newlist(/obj/attack/charm,/obj/attack/rest,/obj/attack/headbutt,/obj/attack/belly_drum)
				P.ability = "Limber"

			if("wurmple")
				P.stats = params2list("HP=45&attack=45&defense=35&speed=20&spec_att=20&spec_def=30&base_exp=53")
				P.learned_moves = list("5"="/obj/attack/poison_sting")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/tackle","/obj/attack/string_shot")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/18.dmi"
				P.number = "265"
				P.evo = pick("cascoon","silcoon")
				P.evolevel = 7
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "wurmple"
				P.ability = "Shield Dust"

			if("silcoon")
				P.stats = params2list("HP=50&attack=35&defense=55&speed=15&spec_att=25&spec_def=25&base_exp=71")
				P.learned_moves = list("7"="/obj/attack/harden")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/string_shot")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 72
				P.bicon = "iconsb/18.dmi"
				P.boff = 7
				P.number = "266"
				P.evo = "beautifly"
				P.evolevel = 10
				P.growth = "Med"
				P.rareness = 120
				P.lowevo = "wurmple"
				P.ability = "Shed Skin"

			if("beautifly")
				P.stats = params2list("HP=60&attack=70&defense=50&speed=65&spec_att=90&spec_def=50&base_exp=160")
				P.learned_moves = list("10"="/obj/attack/absorb","13"="/obj/attack/gust","17"="/obj/attack/stun_spore","20"="/obj/attack/morning_sun","24"="/obj/attack/mega_drain","27"="/obj/attack/whirlwind","31"="/obj/attack/attract","34"="/obj/attack/silver_wind","38"="/obj/attack/giga_drain")
				P.type1 = BUG
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 5
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 78
				P.bicon = "iconsb/18.dmi"
				P.boff = 14
				P.number = "267"
				P.growth = "Med"
				P.lowevo = "wurmple"
				P.moves = newlist(/obj/attack/morning_sun,/obj/attack/silver_wind,/obj/attack/giga_drain,/obj/attack/psychic)
				P.ability = "Swarm"

			if("cascoon")
				P.stats = params2list("HP=50&attack=35&defense=55&speed=15&spec_att=25&spec_def=25&base_exp=72")
				P.learned_moves = list("7"="/obj/attack/harden")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/string_shot")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 84
				P.bicon = "iconsb/18.dmi"
				P.boff = 21
				P.number = "268"
				P.evo = "dustox"
				P.evolevel = 10
				P.growth = "Med"
				P.rareness = 120
				P.lowevo = "wurmple"
				P.ability = "Shed Skin"

			if("dustox")
				P.stats = params2list("HP=60&attack=50&defense=70&speed=65&spec_att=50&spec_def=90&base_exp=159")
				P.learned_moves = list("10"="/obj/attack/confusion","13"="/obj/attack/gust","17"="/obj/attack/protect","20"="/obj/attack/moonlight","24"="/obj/attack/psybeam","27"="/obj/attack/whirlwind","31"="/obj/attack/light_screen","34"="/obj/attack/silver_wind","38"="/obj/attack/toxic")
				P.type1 = BUG
				P.type2 = POISON
				P.level = _level
				P.which_icon = 5
				P.pic_icon = "icons/3.dmi"
				P.pic_offset = 90
				P.bicon = "iconsb/18.dmi"
				P.boff = 28
				P.number = "269"
				P.growth = "Med"
				P.lowevo = "wurmple"
				P.moves = newlist(/obj/attack/moonlight,/obj/attack/silver_wind,/obj/attack/light_screen,/obj/attack/toxic)
				P.ability = "Shield Dust"

			if("lotad")
				P.stats = params2list("HP=40&attack=30&defense=30&speed=30&spec_att=40&spec_def=50&base_exp=77")
				P.learned_moves = list("3"="/obj/attack/growl","7"="/obj/attack/absorb","13"="/obj/attack/nature_power","21"="/obj/attack/mist","31"="/obj/attack/rain_dance","43"="/obj/attack/mega_drain")
				P.egg_moves = list("/obj/attack/razor_leaf","/obj/attack/synthesis","/obj/attack/flail","/obj/attack/water_gun","/obj/attack/sweet_scent","/obj/attack/leech_seed")
				P.start_moves = list("/obj/attack/astonish")
				P.type1 = WATER
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/17.dmi"
				P.boff = 91
				P.number = "270"
				P.evo = "lombre"
				P.evolevel = 14
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "lotad"
				P.ability = pick("Swift Swim","Rain Dish")


			if("lombre")
				P.stats = params2list("HP=60&attack=50&defense=50&speed=50&spec_att=60&spec_def=70&base_exp=131")
				P.learned_moves = list("19"="/obj/attack/fake_out","25"="/obj/attack/fury_swipes","31"="/obj/attack/water_sport","43"="/obj/attack/uproar","49"="/obj/attack/hydro_pump")
				P.type1 = WATER
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/17.dmi"
				P.boff = 98
				P.number = "271"
				P.evo = "ludicolo"
				P.stoneevo = WSTONE
				P.evotype = "stone"
				P.growth = "Para"
				P.rareness = 120
				P.lowevo = "lotad"
				P.ability = pick("Swift Swim","Rain Dish")

			if("ludicolo")
				P.stats = params2list("HP=80&attack=70&defense=70&speed=70&spec_att=90&spec_def=100&base_exp=185")
				P.learned_moves = list()
				P.egg_moves = list()
				P.type1 = WATER
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/22.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/17.dmi"
				P.boff = 105
				P.number = "272"
				P.growth = "Para"
				P.lowevo = "lotad"
				P.moves = newlist(/obj/attack/ice_beam,/obj/attack/leech_seed,/obj/attack/surf,/obj/attack/rain_dance)
				P.ability = pick("Swift Swim","Rain Dish")

			if("seedot")
				P.stats = params2list("HP=40&attack=40&defense=50&speed=30&spec_att=30&spec_def=30&base_exp=84")
				P.learned_moves = list("3"="/obj/attack/harden","7"="/obj/attack/growth","13"="/obj/attack/nature_power","21"="/obj/attack/synthesis","31"="/obj/attack/sunny_day","43"="/obj/attack/explosion")
				P.egg_moves = list("/obj/attack/amnesia","/obj/attack/false_swipe","/obj/attack/quick_attack","/obj/attack/leech_seed","/obj/attack/take_down")
				P.start_moves = list("/obj/attack/bide")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/18.dmi"
				P.boff = 35
				P.number = "273"
				P.evo = "nuzleaf"
				P.evolevel = 14
				P.growth = "Para"
				P.rareness = 235
				P.lowevo = "seedot"
				P.ability = pick("Chlorophyll","Early Bird")

			if("nuzleaf")
				P.stats = params2list("HP=70&attack=70&defense=40&speed=60&spec_att=60&spec_def=40&base_exp=151")
				P.learned_moves = list("19"="/obj/attack/fake_out","25"="/obj/attack/night_shade","31"="/obj/attack/faint_attack","37"="/obj/attack/razor_wind","43"="/obj/attack/swagger","49"="/obj/attack/extrasensory")
				P.type1 = GRASS
				P.type2 = DARK
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/18.dmi"
				P.boff = 42
				P.number = "274"
				P.stoneevo = LSTONE
				P.evo = "shiftry"
				P.evotype = "stone"
				P.growth = "Para"
				P.rareness = 120
				P.lowevo = "seedot"
				P.ability = pick("Chlorophyll","Early Bird")


			if("shiftry")
				P.stats = params2list("HP=90&attack=100&defense=60&speed=80&spec_att=90&spec_def=60&base_exp=191")
				P.learned_moves = list()
				P.egg_moves = list()
				P.type1 = GRASS
				P.type2 = DARK
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/18.dmi"
				P.boff = 49
				P.number = "275"
				P.growth = "Para"
				P.lowevo = "seedot"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/faint_attack)
				P.ability = pick("Chlorophyll","Early Bird")

			if("taillow")
				P.stats = params2list("HP=40&attack=55&defense=30&speed=85&spec_att=30&spec_def=30&base_exp=58")
				P.learned_moves = list("4"="/obj/attack/focus_energy","8"="/obj/attack/quick_attack","13"="/obj/attack/wing_attack","19"="/obj/attack/double_team","26"="/obj/attack/endeavor","34"="/obj/attack/aerial_ace","43"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/rage","/obj/attack/sky_attack","/obj/attack/pursuit","/obj/attack/refresh","/obj/attack/mirror_move","/obj/attack/supersonic","/obj/attack/barrage")
				P.start_moves = list("/obj/attack/peck","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/18.dmi"
				P.boff = 56
				P.number = "276"
				P.evo = "swellow"
				P.evolevel = 22
				P.growth = "Para"
				P.rareness = 255
				P.lowevo = "taillow"
				P.ability = "Guts"

			if("swellow")
				P.stats = params2list("HP=60&attack=85&defense=60&speed=125&spec_att=50&spec_def=50&base_exp=162")
				P.learned_moves = list("28"="/obj/attack/endeavor","38"="/obj/attack/aerial_ace","49"="/obj/attack/agility")
				P.start_moves = list("/obj/attack/focus_energy","/obj/attack/quick_attack","/obj/attack/wing_attack","/obj/attack/double_team")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/18.dmi"
				P.boff = 63
				P.number = "277"
				P.growth = "Para"
				P.rareness = 90
				P.lowevo = "taillow"
				P.moves = newlist(/obj/attack/endeavor,/obj/attack/rage,/obj/attack/quick_attack,/obj/attack/sky_attack)
				P.ability = "Guts"

			if("wingull")
				P.stats = params2list("HP=40&attack=30&defense=30&speed=85&spec_att=55&spec_def=30&base_exp=58")
				P.learned_moves = list("7"="/obj/attack/supersonic","13"="/obj/attack/wing_attack","21"="/obj/attack/mist","31"="/obj/attack/quick_attack","43"="/obj/attack/pursuit","55"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/twister","/obj/attack/gust","/obj/attack/water_sport","/obj/attack/agility","/obj/attack/mist")
				P.start_moves = list("/obj/attack/growl","/obj/attack/water_gun")
				P.type1 = WATER
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/18.dmi"
				P.boff = 70
				P.number = "278"
				P.evo = "pelipper"
				P.evolevel = 25
				P.growth = "Med"
				P.rareness = 255
				P.lowevo = "wingull"
				P.ability = "Keen Eye"

			if("pelipper")
				P.stats = params2list("HP=60&attack=50&defense=100&speed=65&spec_att=85&spec_def=70&base_exp=162")
				P.learned_moves = list("25"="/obj/attack/protect","33"="/obj/attack/stockpile*/obj/attack/swallow","47"="/obj/attack/spit_up","61"="/obj/attack/hydro_pump")
				P.start_moves = list("/obj/attack/water_gun","/obj/attack/supersonic","/obj/attack/wing_attack","/obj/attack/mist")
				P.type1 = WATER
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/20.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/18.dmi"
				P.boff = 77
				P.number = "279"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "wingull"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/surf,/obj/attack/swallow,/obj/attack/stockpile)
				P.ability = "Keen Eye"

			if("ralts")
				P.stats = params2list("HP=28&attack=25&defense=25&speed=40&spec_att=45&spec_def=35&base_exp=73")
				P.learned_moves = list("6"="/obj/attack/confusion","11"="/obj/attack/double_team","16"="/obj/attack/teleport","21"="/obj/attack/calm_mind","26"="/obj/attack/psychic","31"="/obj/attack/imprison","36"="/obj/attack/future_sight","41"="/obj/attack/hypnosis","46"="/obj/attack/dream_eater")
				P.egg_moves = list("/obj/attack/disable","/obj/attack/mean_look","/obj/attack/will_o_wisp","/obj/attack/memento","/obj/attack/destiny_bond")
				P.start_moves = list("/obj/attack/growl")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/18.dmi"
				P.boff = 84
				P.number = "280"
				P.evo = "kirlia"
				P.evolevel = 20
				P.growth = "Slow"
				P.rareness = 200
				P.lowevo = "ralts"
				P.ability = pick("Synchronize","Trace")

			if("kirlia")
				P.stats = params2list("HP=38&attack=35&defense=35&speed=50&spec_att=65&spec_def=55&base_exp=145")
				P.learned_moves = list("21"="/obj/attack/calm_mind","26"="/obj/attack/psychic","33"="/obj/attack/imprison","40"="/obj/attack/future_sight","47"="/obj/attack/hypnosis","54"="/obj/attack/dream_eater")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/18.dmi"
				P.boff = 91
				P.number = "281"
				P.evo = "gardevoir"
				P.evolevel = 30
				P.growth = "Slow"
				P.rareness = 100
				P.lowevo = "ralts"
				P.ability = pick("Synchronize","Trace")

			if("gardevoir")
				P.stats = params2list("HP=68&attack=65&defense=65&speed=80&spec_att=125&spec_def=115&base_exp=186")
				P.learned_moves = list("33"="/obj/attack/imprison","42"="/obj/attack/future_sight","51"="/obj/attack/hypnosis","60"="/obj/attack/dream_eater")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/18.dmi"
				P.boff = 98
				P.number = "282"
				P.growth = "Slow"
				P.rareness = 50
				P.lowevo = "ralts"
				P.moves = newlist(/obj/attack/wish,/obj/attack/calm_mind,/obj/attack/psychic,/obj/attack/will_o_wisp)
				P.ability = pick("Synchronize","Trace")

			if("surskit")
				P.stats = params2list("HP=40&attack=30&defense=32&speed=65&spec_att=50&spec_def=52&base_exp=54")
				P.learned_moves = list("7"="/obj/attack/quick_attack","13"="/obj/attack/sweet_scent","19"="/obj/attack/water_sport", "25"="/obj/attack/bubblebeam","31"="/obj/attack/agility","37"="/obj/attack/mist*/obj/attack/haze")
				P.egg_moves = list("/obj/attack/foresight","/obj/attack/mind_reader","/obj/attack/hydro_pump","/obj/attack/psybeam","/obj/attack/mud_shot")
				P.start_moves = list("/obj/attack/bubble")
				P.type1 = WATER
				P.type2 = BUG
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/19.dmi"
				P.number = "283"
				P.evo = "masquerain"
				P.evolevel = 22
				P.growth = "Med"
				P.rareness = 235
				P.lowevo = "surskit"
				P.ability = "Swift Swim"

			if("masquerain")
				P.stats = params2list("HP=70&attack=60&defense=62&speed=60&spec_att=80&spec_def=82&base_exp=134")
				P.learned_moves = list("26"="/obj/attack/gust","33"="/obj/attack/scary_face","40"="/obj/attack/stun_spore","47"="/obj/attack/silver_wind","53"="/obj/attack/whirlwind")
				P.type1 = FLYING
				P.type2 = BUG
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/26.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/19.dmi"
				P.boff = 7
				P.number = "284"
				P.growth = "Med"
				P.rareness = 120
				P.lowevo = "surskit"
				P.moves = newlist(/obj/attack/rain_dance,/obj/attack/hydro_pump,/obj/attack/silver_wind,/obj/attack/stun_spore)
				P.ability = "Intimidate"

			if("shroomish")
				P.stats = params2list("HP=60&attack=40&defense=60&speed=35&spec_att=40&spec_def=60&base_exp=78")
				P.learned_moves = list("4"="/obj/attack/tackle","7"="/obj/attack/stun_spore","10"="/obj/attack/leech_seed","16"="/obj/attack/mega_drain","22"="/obj/attack/headbutt","28"="/obj/attack/poisonpowder","36"="/obj/attack/growth","45"="/obj/attack/giga_drain","54"="/obj/attack/spore")
				P.egg_moves = list("/obj/attack/charm","/obj/attack/fake_tears","/obj/attack/false_swipe","/obj/attack/helping_hand","/obj/attack/swagger")
				P.start_moves = list("/obj/attack/absorb")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/19.dmi"
				P.boff = 14
				P.number = "285"
				P.evo = "breloom"
				P.evolevel = 23
				P.growth = "Para"
				P.rareness = 235
				P.lowevo = "shroomish"
				P.ability = "Effect Spore"

			if("breloom")
				P.stats = params2list("HP=60&attack=130&defense=80&speed=70&spec_att=60&spec_def=60&base_exp=132")
				P.learned_moves = list("23"="/obj/attack/mach_punch","28"="/obj/attack/counter","36"="/obj/attack/sky_uppercut","45"="/obj/attack/mind_reader","54"="/obj/attack/dynamicpunch")
				P.type1 = GRASS
				P.type2 = FIGHTING
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/19.dmi"
				P.boff = 21
				P.number = "286"
				P.growth = "Para"
				P.rareness = 120
				P.lowevo = "shroomish"
				P.moves = newlist(/obj/attack/giga_drain,/obj/attack/swagger,/obj/attack/focus_punch,/obj/attack/spore)
				P.ability = "Effect Spore"

			if("slakoth")
				P.stats = params2list("HP=60&attack=60&defense=60&speed=30&spec_att=35&spec_def=35&base_exp=60")
				P.learned_moves = list("7"="/obj/attack/encore","13"="/obj/attack/slack_off","19"="/obj/attack/faint_attack","25"="/obj/attack/amnesia","31"="/obj/attack/covet","37"="/obj/attack/counter","43"="/obj/attack/flail")
				P.egg_moves = list("/obj/attack/curse","/obj/attack/crush_claw","/obj/attack/sleep_talk","/obj/attack/body_slam","/obj/attack/snore","/obj/attack/slash","/obj/attack/pursuit")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/yawn")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/19.dmi"
				P.boff = 28
				P.number = "287"
				P.evo = "vigoroth"
				P.evolevel = 18
				P.growth = "Slow"
				P.rareness = 200
				P.lowevo = "slakoth"
				P.ability = "Truant"

			if("vigoroth")
				P.stats = params2list("HP=80&attack=80&defense=80&speed=90&spec_att=55&spec_def=55&base_exp=118")
				P.learned_moves = list("19"="/obj/attack/fury_swipes","25"="/obj/attack/endure","31"="/obj/attack/slash","37"="/obj/attack/counter","43"="/obj/attack/focus_punch","49"="/obj/attack/reversal")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/19.dmi"
				P.boff = 35
				P.number = "288"
				P.evo = "slaking"
				P.evolevel = 36
				P.growth = "Slow"
				P.rareness = 100
				P.lowevo = "slakoth"
				P.moves = newlist(/obj/attack/flail,/obj/attack/endure,/obj/attack/brick_break,/obj/attack/shadow_ball)
				P.ability = "Vital Spirit"

			if("slaking")
				P.stats = params2list("HP=150&attack=160&defense=100&speed=100&spec_att=95&spec_def=65&base_exp=195")
				P.learned_moves = list("25"="/obj/attack/amnesia","31"="/obj/attack/covet","36"="/obj/attack/swagger","37"="/obj/attack/counter","43"="/obj/attack/flail")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/19.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/19.dmi"
				P.boff = 42
				P.number = "289"
				P.growth = "Slow"
				P.rareness = 50
				P.lowevo = "slakoth"
				P.moves = newlist(/obj/attack/brick_break,/obj/attack/shadow_ball,/obj/attack/earthquake,/obj/attack/hyper_beam)
				P.ability = "Truant"

			if("nincada")
				P.stats = params2list("HP=31&attack=45&defense=90&speed=40&spec_att=30&spec_def=30&base_exp=54")
				P.learned_moves = list("9"="/obj/attack/sand_attack","14"="/obj/attack/fury_swipes","19"="/obj/attack/mind_reader","25"="/obj/attack/false_swipe","31"="/obj/attack/mud_slap","38"="/obj/attack/metal_claw","45"="/obj/attack/dig")
				P.egg_moves = list("/obj/attack/gust","/obj/attack/endure","/obj/attack/faint_attack","/obj/attack/silver_wind")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/harden","/obj/attack/leech_life")
				P.type1 = BUG
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 6
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/19.dmi"
				P.boff = 49
				P.number = "290"
				P.evolevel = 20
				P.evo = "ninjask"
				P.growth = "Slow"
				P.rareness = 235
				P.lowevo = "nincada"
				P.ability = "Compundeyes"

			if("ninjask")
				P.stats = params2list("HP=61&attack=90&defense=45&speed=160&spec_att=50&spec_def=50&base_exp=134")
				P.learned_moves = list("20"="/obj/attack/double_team*/obj/attack/fury_cutter*/obj/attack/screech","25"="/obj/attack/swords_dance","31"="/obj/attack/slash","38"="/obj/attack/agility","45"="/obj/attack/baton_pass")
				P.type1 = BUG
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/19.dmi"
				P.boff = 56
				P.number = "291"
				P.growth = "Slow"
				P.rareness = 90
				P.lowevo = "nincada"
				P.moves = newlist(/obj/attack/silver_wind,/obj/attack/double_team,/obj/attack/baton_pass,/obj/attack/swords_dance)
				P.ability = "Speed Boost"

			//Only has one HP****
			if("shedinja")
				P.stats = params2list("HP=1&attack=90&defense=45&speed=40&spec_att=30&spec_def=30&base_exp=134")
				P.learned_moves = list("25"="/obj/attack/spite","31"="/obj/attack/confuse_ray","38"="/obj/attack/shadow_ball","45"="/obj/attack/grudge")
				P.type1 = BUG
				P.type2 = GHOST
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/35.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/19.dmi"
				P.boff = 63
				P.number = "292"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 90
				P.lowevo = "nincada"
				P.moves = newlist(/obj/attack/silver_wind,/obj/attack/shadow_ball,/obj/attack/protect,/obj/attack/toxic)
				P.ability = "Wonder Guard"

			if("whismur")
				P.stats = params2list("HP=64&attack=51&defense=23&speed=28&spec_att=51&spec_def=23&base_exp=88")
				P.learned_moves = list("11"="/obj/attack/astonish","15"="/obj/attack/howl","21"="/obj/attack/supersonic","25"="/obj/attack/stomp","31"="/obj/attack/screech","35"="/obj/attack/roar","41"="/obj/attack/rest*/obj/attack/sleep_talk","35"="/obj/attack/hyper_voice")
				P.egg_moves = list("/obj/attack/swagger","/obj/attack/smellingsalt","/obj/attack/extrasensory","/obj/attack/snore","/obj/attack/take_down")
				P.start_moves = list("/obj/attack/pound","/obj/attack/uproar")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/19.dmi"
				P.boff = 70
				P.number = "293"
				P.evolevel = 20
				P.evo = "loudred"
				P.growth = "Para"
				P.rareness = 200
				P.lowevo = "whimsur"
				P.ability = "Soundproof"

			if("loudred")
				P.stats = params2list("HP=84&attack=71&defense=43&speed=48&spec_att=71&spec_def=43&base_exp=146")
				P.learned_moves = list("11"="/obj/attack/astonish","15"="/obj/attack/howl","23"="/obj/attack/supersonic","29"="/obj/attack/stomp","37"="/obj/attack/screech","43"="/obj/attack/roar","51"="/obj/attack/rest*/obj/attack/sleep_talk","57"="/obj/attack/hyper_voice")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/19.dmi"
				P.boff = 77
				P.number = "294"
				P.evolevel = 40
				P.evo = "exploud"
				P.growth = "Para"
				P.rareness = 100
				P.lowevo = "whimsur"
				P.ability = "Soundproof"

			if("exploud")
				P.stats = params2list("HP=104&attack=91&defense=63&speed=68&spec_att=91&spec_def=63&base_exp=193")
				P.learned_moves = list("11"="/obj/attack/astonish","15"="/obj/attack/howl","23"="/obj/attack/supersonic","29"="/obj/attack/stomp","37"="/obj/attack/screech","40"="/obj/attack/hyper_beam","45"="/obj/attack/roar","55"="/obj/attack/rest*/obj/attack/sleep_talk","63"="/obj/attack/hyper_voice")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/19.dmi"
				P.boff = 84
				P.number = "295"
				P.growth = "Para"
				P.rareness = 50
				P.lowevo = "whimsur"
				P.moves = newlist(/obj/attack/extrasensory,/obj/attack/uproar,/obj/attack/flamethrower,/obj/attack/shadow_ball)
				P.ability = "Soundproof"

			if("makuhita")
				P.stats = params2list("HP=72&attack=60&defense=30&speed=25&spec_att=20&spec_def=30&base_exp=74")
				P.learned_moves = list("10"="/obj/attack/arm_thrust","13"="/obj/attack/vital_throw","19"="/obj/attack/fake_out","22"="/obj/attack/whirlwind","28"="/obj/attack/knock_off","31"="/obj/attack/smellingsalt","37"="/obj/attack/belly_drum","40"="/obj/attack/endure","46"="/obj/attack/seismic_toss","49"="/obj/attack/reversal")
				P.egg_moves = list("/obj/attack/cross_chop","/obj/attack/foresight","/obj/attack/detect","/obj/attack/dynamicpunch","/obj/attack/counter","/obj/attack/helping_hand","/obj/attack/faint_attack","/obj/attack/revenge")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/sand_attack","/obj/attack/focus_energy")
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/19.dmi"
				P.boff = 91
				P.number = "296"
				P.evo = "hariyama"
				P.evolevel = 24
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "makuhita"
				P.ability = pick("Thick Fat","Guts")

			if("hariyama")
				P.stats = params2list("HP=144&attack=120&defense=60&speed=50&spec_att=40&spec_def=60&base_exp=149")
				P.learned_moves = list("10"="/obj/attack/arm_thrust","13"="/obj/attack/vital_throw","19"="/obj/attack/fake_out","22"="/obj/attack/whirlwind","29"="/obj/attack/knock_off","33"="/obj/attack/smellingsalt","40"="/obj/attack/belly_drum","44"="/obj/attack/endure","51"="/obj/attack/seismic_toss","55"="/obj/attack/reversal")
				P.type1 = FIGHTING
				P.type2 = null
				P.level = _level
				P.which_icon = 15
				P.pic_icon = "icons/12.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/19.dmi"
				P.boff = 98
				P.number = "297"
				P.growth = "Med"
				P.rareness = 75
				P.lowevo = "makuhita"
				P.moves = newlist(/obj/attack/rock_slide,/obj/attack/earthquake,/obj/attack/counter,/obj/attack/revenge)
				P.ability = pick("Thick Fat","Guts")

			if("azurill")
				P.stats = params2list("HP=50&attack=20&defense=40&speed=20&spec_att=20&spec_def=40&base_exp=42")
				P.learned_moves = list("6"="/obj/attack/tail_whip","10"="/obj/attack/bubble","15"="/obj/attack/slam","21"="/obj/attack/water_gun")
				P.egg_moves = list("/obj/attack/refresh","/obj/attack/sing","/obj/attack/tickle","/obj/attack/encore","/obj/attack/body_slam","/obj/attack/substitute","/obj/attack/supersonic", "/obj/attack/amnesia", "/obj/attack/belly_drum", "/obj/attack/light_screen", "/obj/attack/present", "/obj/attack/perish_song", "/obj/attack/future_sight", "/obj/attack/foresight")
				P.start_moves = list("/obj/attack/splash","/obj/attack/charm")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 33
				P.pic_icon = "icons/14.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/19.dmi"
				P.boff = 105
				P.number = "298"
				P.evo = "marill"
				P.evotype = "happy"
				P.growth = "Fast"
				P.rareness = 190
				P.ability = pick("Thick Fat","Huge Power")

			if("nosepass")
				P.stats = params2list("HP=30&attack=40&defense=135&speed=30&spec_att=45&spec_def=90&base_exp=108")
				P.learned_moves = list("7"="/obj/attack/harden","13"="/obj/attack/rock_throw","16"="/obj/attack/block","22"="/obj/attack/thunder_wave","28"="/obj/attack/rock_slide","31"="/obj/attack/sandstorm","37"="/obj/attack/rest","43"="/obj/attack/zap_cannon","46"="/obj/attack/lock_on")
				P.egg_moves = list("/obj/attack/magnitude","/obj/attack/rollout","/obj/attack/explosion")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = ROCK
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/20.dmi"
				P.number = "299"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "nosepass"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/rock_slide,/obj/attack/thunder_wave,/obj/attack/explosion)
				P.ability = pick("Sturdy","Magnet Pull")

			if("skitty")
				P.stats = params2list("HP=50&attack=45&defense=45&speed=50&spec_att=35&spec_def=35&base_exp=69")
				P.learned_moves = list("7"="/obj/attack/attract","13"="/obj/attack/sing","15"="/obj/attack/double_slap","19"="/obj/attack/assist","25"="/obj/attack/charm","27"="/obj/attack/faint_attack","31"="/obj/attack/covet","37"="/obj/attack/heal_bell","39"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/psych_up","/obj/attack/fake_tears","/obj/attack/baton_pass","/obj/attack/helping_hand","/obj/attack/substitute","/obj/attack/tickle","/obj/attack/uproar","/obj/attack/wish")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl","/obj/attack/tail_whip")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/20.dmi"
				P.boff = 7
				P.number = "300"
				P.evo = "delcatty"
				P.stoneevo = MSTONE
				P.evotype = "stone"
				P.growth = "Fast"
				P.rareness = 255
				P.lowevo = "skitty"
				P.ability = "Cute Charm"

			if("delcatty")
				P.stats = params2list("HP=70&attack=65&defense=65&speed=70&spec_att=55&spec_def=55&base_exp=148")
				P.learned_moves = list()
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/5.dmi"
				P.pic_offset = 72
				P.bicon = "iconsb/20.dmi"
				P.boff = 14
				P.number = "301"
				P.growth = "Fast"
				P.rareness = 90
				P.lowevo = "skitty"
				P.moves = newlist(/obj/attack/sing,/obj/attack/charm,/obj/attack/fake_tears,/obj/attack/double_edge)
				P.ability = "Cute Charm"

			if("sableye")
				P.stats = params2list("HP=50&attack=75&defense=75&speed=50&spec_att=65&spec_def=65&base_exp=147")
				P.learned_moves = list("5"="/obj/attack/foresight","9"="/obj/attack/night_shade","13"="/obj/attack/astonish","17"="/obj/attack/fury_swipes","21"="/obj/attack/fake_out","25"="/obj/attack/detect","29"="/obj/attack/faint_attack","33"="/obj/attack/knock_off","37"="/obj/attack/confuse_ray","41"="/obj/attack/shadow_ball","45"="/obj/attack/mean_look")
				P.egg_moves = list("/obj/attack/recover","/obj/attack/moonlight","/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer")
				P.type1 = DARK
				P.type2 = GHOST
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/20.dmi"
				P.boff = 21
				P.number = "302"
				P.growth = "Para"
				P.rareness = 180
				P.lowevo = "sableye"
				P.moves = newlist(/obj/attack/faint_attack,/obj/attack/psych_up,/obj/attack/confuse_ray,/obj/attack/night_shade)
				P.ability = "Keen Eye"

			if("mawile")
				P.stats = params2list("HP=50&attack=85&defense=85&speed=50&spec_att=55&spec_def=55&base_exp=127")
				P.learned_moves = list("6"="/obj/attack/fake_tears","11"="/obj/attack/bite","16"="/obj/attack/sweet_scent","21"="/obj/attack/vicegrip","26"="/obj/attack/faint_attack","31"="/obj/attack/baton_pass","36"="/obj/attack/crunch","41"="/obj/attack/iron_defense","46"="/obj/attack/stockpile*/obj/attack/swallow*/obj/attack/spit_up")
				P.egg_moves = list("/obj/attack/swords_dance","/obj/attack/poison_fang","/obj/attack/false_swipe","/obj/attack/ancientpower","/obj/attack/tickle","/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/astonish")
				P.type1 = STEEL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/20.dmi"
				P.boff = 28
				P.number = "303"
				P.growth = "Fast"
				P.rareness = 180
				P.lowevo = "mawile"
				P.moves = newlist(/obj/attack/ancientpower,/obj/attack/poison_fang,/obj/attack/iron_defense,/obj/attack/swords_dance)
				P.ability = pick("Hyper Cutter","Intimidate")

			if("aron")
				P.stats = params2list("HP=50&attack=70&defense=100&speed=30&spec_att=40&spec_def=40&base_exp=86")
				P.learned_moves = list("7"="/obj/attack/mud_slap","10"="/obj/attack/headbutt","13"="/obj/attack/metal_claw","17"="/obj/attack/iron_defense","21"="/obj/attack/roar","25"="/obj/attack/take_down","29"="/obj/attack/iron_tail","34"="/obj/attack/protect","39"="/obj/attack/metal_sound","44"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/smellingsalt","/obj/attack/stomp","/obj/attack/endeavor","/obj/attack/body_slam")
				P.start_moves = list("/obj/attack/tackle","/obj/attach/harden")
				P.type1 = STEEL
				P.type2 = ROCK
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/20.dmi"
				P.boff = 35
				P.number = "304"
				P.evo = "lairon"
				P.evolevel = 32
				P.growth = "Slow"
				P.rareness = 255
				P.lowevo = "aron"
				P.ability = pick("Sturdy","Rock Head")

			if("lairon")
				P.stats = params2list("HP=60&attack=90&defense=140&speed=40&spec_att=50&spec_def=50&base_exp=134")
				P.learned_moves = list("7"="/obj/attack/mud_slap","10"="/obj/attack/headbutt","13"="/obj/attack/metal_claw","17"="/obj/attack/iron_defense","21"="/obj/attack/roar","25"="/obj/attack/take_down","29"="/obj/attack/iron_tail","37"="/obj/attack/protect","45"="/obj/attack/metal_sound","53"="/obj/attack/double_edge")
				P.type1 = STEEL
				P.type2 = ROCK
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/20.dmi"
				P.boff = 42
				P.number = "305"
				P.evo = "aggron"
				P.evolevel = 42
				P.growth = "Slow"
				P.rareness = 120
				P.lowevo = "aron"
				P.ability = pick("Sturdy","Rock Head")

			if("aggron")
				P.stats = params2list("HP=70&attack=110&defense=180&speed=50&spec_att=60&spec_def=60&base_exp=177")
				P.learned_moves = list("7"="/obj/attack/mud_slap","10"="/obj/attack/headbutt","13"="/obj/attack/metal_claw","17"="/obj/attack/iron_defense","21"="/obj/attack/roar","25"="/obj/attack/take_down","29"="/obj/attack/iron_tail","37"="/obj/attack/protect","50"="/obj/attack/metal_sound","63"="/obj/attack/double_edge")
				P.type1 = STEEL
				P.type2 = ROCK
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/24.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/20.dmi"
				P.boff = 49
				P.number = "306"
				P.growth = "Slow"
				P.lowevo = "aron"
				P.moves = newlist(/obj/attack/iron_tail,/obj/attack/rock_slide,/obj/attack/brick_break,/obj/attack/earthquake)
				P.ability = pick("Sturdy","Rock Head")

			if("meditite")
				P.stats = params2list("HP=30&attack=40&defense=55&speed=60&spec_att=40&spec_def=55&base_exp=102")
				P.learned_moves = list("9"="/obj/attack/confusion","12"="/obj/attack/detect","17"="/obj/attack/hidden_power","22"="/obj/attack/swagger","25"="/obj/attack/mind_reader","28"="/obj/attack/calm_mind","33"="/obj/attack/hi_jump_kick","36"="/obj/attack/psych_up","41"="/obj/attack/reversal","44"="/obj/attack/recover")
				P.egg_moves = list("/obj/attack/thunderpunch","/obj/attack/fire_punch","/obj/attack/ice_punch","/obj/attack/dynamicpunch","/obj/attack/fake_out","/obj/attack/foresight","/obj/attack/baton_pass")
				P.start_moves = list("/obj/attack/bide","/obj/attack/meditate")
				P.type1 = FIGHTING
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/20.dmi"
				P.boff = 56
				P.number = "307"
				P.evo = "medicham"
				P.evolevel = 37
				P.growth = "Med"
				P.rareness = 180
				P.lowevo = "meditite"
				P.ability = "Pure Power"

			if("medicham")
				P.stats = params2list("HP=60&attack=60&defense=75&speed=80&spec_att=60&spec_def=75&base_exp=165")
				P.learned_moves = list("9"="/obj/attack/confusion","12"="/obj/attack/detect","17"="/obj/attack/hidden_power","22"="/obj/attack/swagger","25"="/obj/attack/mind_reader","28"="/obj/attack/calm_mind","33"="/obj/attack/hi_jump_kick","36"="/obj/attack/psych_up","47"="/obj/attack/reversal","56"="/obj/attack/recover")
				P.type1 = FIGHTING
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/1.dmi"
				P.pic_offset = 72
				P.bicon = "iconsb/20.dmi"
				P.boff = 63
				P.number = "308"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "meditite"
				P.moves = newlist(/obj/attack/hi_jump_kick,/obj/attack/bulk_up,/obj/attack/psychic,/obj/attack/calm_mind)
				P.ability = "Pure Power"

			if("electrike")
				P.stats = params2list("HP=40&attack=45&defense=40&speed=65&spec_att=65&spec_def=40&base_exp=103")
				P.learned_moves = list("9"="/obj/attack/leer","12"="/obj/attack/howl","17"="/obj/attack/quick_attack","20"="/obj/attack/spark","25"="/obj/attack/odor_sleuth","28"="/obj/attack/roar","31"="/obj/attack/bite","36"="/obj/attack/thunder","41"="/obj/attack/charge")
				P.egg_moves = list("/obj/attack/uproar","/obj/attack/curse","/obj/attack/headbutt","/obj/attack/crunch","/obj/attack/swift")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/thunder_wave")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/20.dmi"
				P.boff = 70
				P.number = "309"
				P.evo = "manectric"
				P.evolevel = 26
				P.growth = "Slow"
				P.rareness = 190
				P.lowevo = "electrike"
				P.ability = "Static"

			if("manectric")
				P.stats = params2list("HP=70&attack=75&defense=60&speed=105&spec_att=105&spec_def=60&base_exp=150")
				P.learned_moves = list("9"="/obj/attack/leer","12"="/obj/attack/howl","17"="/obj/attack/quick_attack","20"="/obj/attack/spark","25"="/obj/attack/odor_sleuth","31"="/obj/attack/roar","39"="/obj/attack/bite","45"="/obj/attack/thunder","53"="/obj/attack/charge")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/20.dmi"
				P.boff = 77
				P.number = "310"
				P.growth = "Slow"
				P.rareness = 100
				P.lowevo = "electrike"
				P.moves = newlist(/obj/attack/charge,/obj/attack/crunch,/obj/attack/thunderbolt,/obj/attack/thunder_wave)
				P.ability = "Static"

			if("plusle")
				P.stats = params2list("HP=60&attack=50&defense=40&speed=95&spec_att=85&spec_def=75&base_exp=82")
				P.learned_moves = list("10"="/obj/attack/quick_attack","13"="/obj/attack/helping_hand","19"="/obj/attack/spark","22"="/obj/attack/encore","28"="/obj/attack/fake_tears","31"="/obj/attack/charge","37"="/obj/attack/thunder","40"="/obj/attack/baton_pass","47"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/substitute","/obj/attack/wish")
				P.start_moves = list("/obj/attack/growl","/obj/attack/thunder_wave")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 29
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/20.dmi"
				P.boff = 84
				P.number = "311"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "plusle"
				P.moves = newlist(/obj/attack/baton_pass,/obj/attack/agility,/obj/attack/thunder_wave,/obj/attack/thunderbolt)
				P.ability = "Plus"

			if("minun")
				P.stats = params2list("HP=60&attack=40&defense=50&speed=95&spec_att=75&spec_def=85&base_exp=82")
				P.learned_moves = list("10"="/obj/attack/quick_attack","13"="/obj/attack/helping_hand","19"="/obj/attack/spark","22"="/obj/attack/encore","28"="/obj/attack/charm","31"="/obj/attack/charge","37"="/obj/attack/thunder","40"="/obj/attack/baton_pass","47"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/substitute","/obj/attack/wish")
				P.start_moves = list("/obj/attack/growl","/obj/attack/thunder_wave")
				P.type1 = ELECTRIC
				P.type2 = null
				P.level = _level
				P.which_icon = 29
				P.pic_icon = "icons/21.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/20.dmi"
				P.boff = 91
				P.number = "312"
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "minun"
				P.moves = newlist(/obj/attack/baton_pass,/obj/attack/agility,/obj/attack/thunder_wave,/obj/attack/thunderbolt)
				P.ability = "Minus"

			if("volbeat")
				P.stats = params2list("HP=65&attack=73&defense=55&speed=85&spec_att=47&spec_def=75&base_exp=128")
				P.learned_moves = list("9"="/obj/attack/double_team","13"="/obj/attack/moonlight","17"="/obj/attack/quick_attack","21"="/obj/attack/tail_glow","25"="/obj/attack/signal_beam","29"="/obj/attack/protect","33"="/obj/attack/helping_hand","37"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/baton_pass","/obj/attack/silver_wind","/obj/attack/trick")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/confuse_ray")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/20.dmi"
				P.boff = 98
				P.number = "313"
				P.growth = "Para"
				P.gender = MALE
				P.rareness = 90
				P.lowevo = "volbeat"
				P.moves = newlist(/obj/attack/moonlight,/obj/attack/signal_beam,/obj/attack/baton_pass,/obj/attack/tail_glow)
				P.ability = "Swarm"

			if("illumise")
				P.stats = params2list("HP=65&attack=47&defense=55&speed=85&spec_att=73&spec_def=75&base_exp=128")
				P.learned_moves = list("9"="/obj/attack/charm","13"="/obj/attack/moonlight","17"="/obj/attack/quick_attack","21"="/obj/attack/wish","25"="/obj/attack/signal_beam","29"="/obj/attack/flatter","33"="/obj/attack/helping_hand","37"="/obj/attack/covet")
				P.egg_moves = list("/obj/attack/baton_pass","/obj/attack/silver_wind","/obj/attack/growth")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/sweet_scent")
				P.type1 = BUG
				P.type2 = null
				P.level = _level
				P.which_icon = 18
				P.pic_icon = "icons/13.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/20.dmi"
				P.boff = 105
				P.number = "314"
				P.growth = "Para"
				P.gender = FEMALE
				P.rareness = 90
				P.lowevo = "illumise"
				P.moves = newlist(/obj/attack/giga_drain,/obj/attack/light_screen,/obj/attack/toxic,/obj/attack/wish)
				P.ability = "Oblivious"

			if("roselia")
				P.stats = params2list("HP=50&attack=60&defense=45&speed=60&spec_att=100&spec_def=80&base_exp=166")
				P.learned_moves = list("9"="/obj/attack/poison_sting","13"="/obj/attack/stun_spore","17"="/obj/attack/mega_drain","21"="/obj/attack/leech_seed","25"="/obj/attack/magical_leaf","29"="/obj/attack/grasswhistle","33"="/obj/attack/giga_drain","37"="/obj/attack/sweet_scent","41"="/obj/attack/ingrain","45"="/obj/attack/toxic","49"="/obj/attack/petal_dance","53"="/obj/attack/armoatherapy","57"="/obj/attack/synthesis")
				P.egg_moves = list("/obj/attack/pin_missile","/obj/attack/spikes","/obj/attack/synthesis","/obj/attack/cotton_spore")
				P.start_moves = list("/obj/attack/absorb","/obj/attack/growth")
				P.type1 = GRASS
				P.type2 = POISON
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/18.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/18.dmi"
				P.boff = 105
				P.number = "315"
				P.growth = "Para"
				P.rareness = 90
				P.lowevo = "roselia"
				P.moves = newlist(/obj/attack/leech_seed,/obj/attack/stun_spore,/obj/attack/aromatherapy,/obj/attack/magical_leaf)
				P.ability = pick("Natural Cure","Poison Point")

			if("gulpin")
				P.stats = params2list("HP=70&attack=43&defense=53&speed=40&spec_att=43&spec_def=53&base_exp=90")
				P.learned_moves = list("6"="/obj/attack/yawn","9"="/obj/attack/poison_gas","14"="/obj/attack/sludge","17"="/obj/attack/amnesia","23"="/obj/attack/encore","28"="/obj/attack/toxic","34"="/obj/attack/stockpile*/obj/attack/spit_up*/obj/attack/swallow","39"="/obj/attack/sludge_bomb")
				P.egg_moves = list("/obj/attac/pain_spilt","/obj/attack/acid_armor","/obj/attack/dream_eater","/obj/attack/smog")
				P.start_moves = list("/obj/attack/pound")
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 31
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/21.dmi"
				P.number = "316"
				P.evo = "swalot"
				P.evolevel = 26
				P.growth = "Med"
				P.rareness = 190
				P.lowevo = "gulpin"
				P.ability = pick("Liquid Ooze","Sticky Hold")

			if("swalot")
				P.stats = params2list("HP=100&attack=73&defense=83&speed=55&spec_att=73&spec_def=83&base_exp=157")
				P.learned_moves = list("6"="/obj/attack/yawn","9"="/obj/attack/poison_gas","14"="/obj/attack/sludge","17"="/obj/attack/amnesia","23"="/obj/attack/encore","26"="/obj/attack/body_slam","31"="/obj/attack/toxic","40"="/obj/attack/stockpile*/obj/attack/spit_up*/obj/attack/swallow","48"="/obj/attack/sludge_bomb")
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 31
				P.pic_icon = "icons/17.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/21.dmi"
				P.boff = 7
				P.number = "317"
				P.growth = "Med"
				P.rareness = 100
				P.lowevo = "gulpin"
				P.moves = newlist(/obj/attack/yawn,/obj/attack/amnesia,/obj/attack/acid_armor,/obj/attack/sludge_bomb)
				P.ability = pick("Liquid Ooze","Sticky Hold")

			if("carvanha")
				P.stats = params2list("HP=45&attack=90&defense=20&speed=65&spec_att=65&spec_def=20&base_exp=106")
				P.learned_moves = list("7"="/obj/attack/rage","13"="/obj/attack/focus_energy","16"="/obj/attack/scary_face","22"="/obj/attack/crunch","28"="/obj/attack/screech","31"="/obj/attack/take_down","37"="/obj/attack/swagger","43"="/obj/attack/agility")
				P.egg_moves = list("/obj/attack/hydro_pump","/obj/attack/thrash","/obj/attack/double_edge")
				P.start_moves = list("/obj/attack/leer","/obj/attack/bite")
				P.type1 = WATER
				P.type2 = DARK
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/21.dmi"
				P.boff = 14
				P.number = "318"
				P.evo = "sharpedo"
				P.evolevel = 30
				P.growth = "Slow"
				P.rareness = 190
				P.lowevo = "carvanha"
				P.ability = "Rough Skin"

			if("sharpedo")
				P.stats = params2list("HP=70&attack=120&defense=40&speed=95&spec_att=95&spec_def=40&base_exp=207")
				P.learned_moves = list("7"="/obj/attack/rage","13"="/obj/attack/focus_energy","16"="/obj/attack/scary_face","22"="/obj/attack/crunch","28"="/obj/attack/screech","33"="/obj/attack/slash","38"="/obj/attack/taunt","43"="/obj/attack/swagger","48"="/obj/attack/skull_bash","53"="/obj/attack/agility")
				P.type1 = WATER
				P.type2 = DARK
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/34.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/21.dmi"
				P.boff = 21
				P.number = "319"
				P.growth = "Slow"
				P.lowevo = "carvanha"
				P.moves = newlist(/obj/attack/swagger,/obj/attack/crunch,/obj/attack/hydro_pump,/obj/attack/earthquake)
				P.ability = "Rough Skin"

			if("wailmer")
				P.stats = params2list("HP=130&attack=70&defense=35&speed=60&spec_att=70&spec_def=35&base_exp=111")
				P.learned_moves = list("10"="/obj/attack/water_gun","14"="/obj/attack/rollout","19"="/obj/attack/whirlpool","23"="/obj/attack/astonish","28"="/obj/attack/water_pulse","32"="/obj/attack/mist","37"="/obj/attack/rest","41"="/obj/attack/water_spout","46"="/obj/attack/amnesia","50"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/double_edge","/obj/attack/curse","/obj/attack/sleep_talk","/obj/attack/thrash","/obj/attack/tickle","/obj/attack/snore","/obj/attack/fissure","/obj/attack/swagger")
				P.start_moves = list("/obj/attack/splash","/obj/attack/growl")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/21.dmi"
				P.boff = 28
				P.number = "320"
				P.evo = "wailord"
				P.evolevel = 40
				P.growth = "Slow"
				P.rareness = 200
				P.lowevo = "wailmer"
				P.ability = pick("Water Veil","Oblivious")

			if("wailord")
				P.stats = params2list("HP=170&attack=90&defense=45&speed=60&spec_att=90&spec_def=55&base_exp=170")
				P.learned_moves = list("10"="/obj/attack/water_gun","14"="/obj/attack/rollout","19"="/obj/attack/whirlpool","23"="/obj/attack/astonish","28"="/obj/attack/water_pulse","32"="/obj/attack/mist","37"="/obj/attack/rest","44"="/obj/attack/water_spout","52"="/obj/attack/amnesia","59"="/obj/attack/hydro_pump")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/16.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/21.dmi"
				P.boff = 35
				P.number = "321"
				P.growth = "Slow"
				P.lowevo = "wailmer"
				P.moves = newlist(/obj/attack/snore,/obj/attack/rest,/obj/attack/earthquake,/obj/attack/water_spout)
				P.ability = pick("Water Veil","Oblivious")

			if("numel")
				P.stats = params2list("HP=60&attack=60&defense=40&speed=35&spec_att=65&spec_def=45&base_exp=93")
				P.learned_moves = list("11"="/obj/attack/ember","19"="/obj/attack/magnitude","25"="/obj/attack/focus_energy","29"="/obj/attack/take_down","31"="/obj/attack/amnesia","35"="/obj/attack/earthquake","41"="/obj/attack/flamethrower","44"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/howl","/obj/attack/rollout","/obj/attack/body_slam","/obj/attack/stomp","/obj/attack/scary_face","/obj/attack/defense_curl")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/growl")
				P.type1 = FIRE
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/21.dmi"
				P.boff = 42
				P.number = "322"
				P.evo = "camerupt"
				P.evolevel = 33
				P.growth = "Med"
				P.rareness = 215
				P.lowevo = "numel"
				P.ability = "Oblivious"

			if("camerupt")
				P.stats = params2list("HP=70&attack=100&defense=70&speed=40&spec_att=105&spec_def=75&base_exp=163")
				P.learned_moves = list("11"="/obj/attack/ember","19"="/obj/attack/magnitude","25"="/obj/attack/focus_energy","29"="/obj/attack/take_down","31"="/obj/attack/amnesia","33"="/obj/attack/rock_slide","37"="/obj/attack/earthquake","45"="/obj/attack/flamethrower","55"="/obj/attack/double_edge")
				P.type1 = FIRE
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/21.dmi"
				P.boff = 49
				P.number = "323"
				P.growth = "Med"
				P.rareness = 120
				P.lowevo = "numel"
				P.moves = newlist(/obj/attack/amnesia,/obj/attack/rollout,/obj/attack/earthquake,/obj/attack/overheat)
				P.ability = "Magma Armor"

			if("torkoal")
				P.stats = params2list("HP=70&attack=85&defense=140&speed=20&spec_att=85&spec_def=70&base_exp=198")
				P.learned_moves = list("7"="/obj/attack/curse","14"="/obj/attack/smokescreen","17"="/obj/attack/fire_spin","20"="/obj/attack/body_slam","27"="/obj/attack/protect","30"="/obj/attack/flamethrower","33"="/obj/attack/iron_defense","40"="/obj/attack/amnesia","43"="/obj/attack/flail","46"="/obj/attack/heat_wave")
				P.egg_moves = list("/obj/attack/eruption","/obj/attack/endure","/obj/attack/yawn","/obj/attack/sleep_talk")
				P.start_moves = list("/obj/attack/ember","/obj/attack/smog")
				P.type1 = FIRE
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/30.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/21.dmi"
				P.boff = 56
				P.number = "324"
				P.growth = "Med"
				P.rareness = 70
				P.lowevo = "torkoal"
				P.moves = newlist(/obj/attack/smog,/obj/attack/yawn,/obj/attack/amnesia,/obj/attack/heat_wave)
				P.ability = "White Smoke"

			if("spoink")
				P.stats = params2list("HP=60&attack=25&defense=35&speed=60&spec_att=70&spec_def=80&base_exp=87")
				P.learned_moves = list("7"="/obj/attack/psywave","10"="/obj/attack/odor_sleuth","16"="/obj/attack/psybeam","19"="/obj/attack/psych_up","25"="/obj/attack/confuse_ray","28"="/obj/attack/magic_coat","34"="/obj/attack/psychic","37"="/obj/attack/rest*/obj/attack/snore","43"="/obj/attack/bounce")
				P.egg_moves = list("/obj/attack/substitute","/obj/attack/trick","/obj/attack/extrasensory","/obj/attack/future_sight")
				P.start_moves= list("/obj/attack/splash")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/21.dmi"
				P.boff = 63
				P.number = "325"
				P.evo = "grumpig"
				P.evolevel = 32
				P.growth = "Fast"
				P.rareness = 200
				P.lowevo = "spoink"
				P.ability = pick("Thick Fat","Own Tempo")

			if("grumpig")
				P.stats = params2list("HP=80&attack=45&defense=65&speed=80&spec_att=90&spec_def=110&base_exp=137")
				P.learned_moves = list("7"="/obj/attack/psywave","10"="/obj/attack/odor_sleuth","16"="/obj/attack/psybeam","19"="/obj/attack/psych_up","25"="/obj/attack/confuse_ray","28"="/obj/attack/magic_coat","37"="/obj/attack/psychic","43"="/obj/attack/rest*/obj/attack/snore","55"="/obj/attack/bounce")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/21.dmi"
				P.boff = 70
				P.number = "326"
				P.growth = "Fast"
				P.rareness = 100
				P.lowevo = "spoink"
				P.moves = newlist(/obj/attack/magic_coat,/obj/attack/reflect,/obj/attack/calm_mind,/obj/attack/psychic)
				P.ability = pick("Thick Fat","Own Tempo")

			if("spinda")
				P.stats = params2list("HP=60&attack=60&defense=60&speed=60&spec_att=60&spec_def=60&base_exp=92")
				P.learned_moves = list("12"="/obj/attack/faint_attack","16"="/obj/attack/psybeam","23"="/obj/attack/hypnosis","27"="/obj/attack/dizzy_punch","34"="/obj/attack/teeter_dance","38"="/obj/attack/psych_up","45"="/obj/attack/double_edge","49"="/obj/attack/flail","56"="/obj/attack/thrash")
				P.egg_moves = list("/obj/attack/rock_slide","/obj/attack/assist","/obj/attack/encore","/obj/attack/trick","/obj/attack/smellingsalt","/obj/attack/wish","/obj/attack/disable","/obj/attack/baton_pass")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/uproar")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 24
				P.bicon = "iconsb/21.dmi"
				P.boff = 77
				P.number = "327"
				P.growth = "Fast"
				P.rareness = 200
				P.lowevo = "spinda"
				P.moves = newlist(/obj/attack/water_pulse,/obj/attack/uproar,/obj/attack/smellingsalt,/obj/attack/calm_mind)
				P.ability = "Own Tempo"

			if("trapinch")
				P.stats = params2list("HP=45&attack=100&defense=45&speed=10&spec_att=45&spec_def=45&base_exp=67")
				P.learned_moves = list("9"="/obj/attack/sand_attack","17"="/obj/attack/faint_attack","25"="/obj/attack/sand_tomb","33"="/obj/attack/crunch","41"="/obj/attack/dig","49"="/obj/attack/sandstorm","57"="/obj/attack/hyper_beam")
				P.egg_moves = list("/obj/attack/focus_energy","/obj/attack/quick_attack","/obj/attack/gust")
				P.start_moves = list("/obj/attack/bite")
				P.type1 = GROUND
				P.type2 = null
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/21.dmi"
				P.boff = 84
				P.number = "328"
				P.evo = "vibrava"
				P.evolevel = 35
				P.growth = "Para"
				P.rareness = 120
				P.lowevo = "trapinch"
				P.ability = pick("Arena Trap","Hyper Cutter")

			if("vibrava")
				P.stats = params2list("HP=50&attack=70&defense=50&speed=70&spec_att=50&spec_def=50&base_exp=144")
				P.learned_moves = list("9"="/obj/attack/sand_attack","17"="/obj/attack/faint_attack","25"="/obj/attack/sand_tomb","33"="/obj/attack/crunch","35"="/obj/attack/dragonbreath","41"="/obj/attack/screech","49"="/obj/attack/sandstorm","57"="/obj/attack/hyper_beam")
				P.type1 = GROUND
				P.type2 = DRAGON
				P.level = _level
				P.which_icon = 17
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/21.dmi"
				P.boff = 91
				P.number = "329"
				P.evo = "flygon"
				P.evolevel = 45
				P.growth = "Para"
				P.lowevo = "trapinch"
				P.ability = "Levitate"

			if("flygon")
				P.stats = params2list("HP=80&attack=100&defense=80&speed=100&spec_att=80&spec_def=80&base_exp=218")
				P.learned_moves = list("9"="/obj/attack/sand_attack","17"="/obj/attack/faint_attack","25"="/obj/attack/sand_tomb","33"="/obj/attack/crunch","35"="/obj/attack/dragonbreath","41"="/obj/attack/screech","53"="/obj/attack/sandstorm","65"="/obj/attack/hyper_beam")
				P.type1 = GROUND
				P.type2 = DRAGON
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/21.dmi"
				P.boff = 98
				P.number = "330"
				P.growth = "Para"
				P.lowevo = "trapinch"
				P.moves = newlist(/obj/attack/solarbeam,/obj/attack/dragon_claw,/obj/attack/sunny_day,/obj/attack/fire_blast)
				P.ability = "Levitate"

			if("cacnea")
				P.stats = params2list("HP=50&attack=85&defense=40&speed=35&spec_att=85&spec_def=40&base_exp=98")
				P.learned_moves = list("9"="/obj/attack/growth","13"="/obj/attack/leech_seed","17"="/obj/attack/sand_attack","21"="/obj/attack/pin_missile","25"="/obj/attack/ingrain","29"="/obj/attack/faint_attack","33"="/obj/attack/spikes","37"="/obj/attack/needle_arm","41"="/obj/attack/cotton_spore","45"="/obj/attack/sandstorm","49"="/obj/attack/destiny_bond")
				P.egg_moves = list("/obj/attack/grasswhistle","/obj/attack/acid","/obj/attack/teeter_dance","/obj/attack/dynamicpunch","/obj/attack/counter")
				P.start_moves = list("/obj/attack/poison_sting","/obj/attack/leer","/obj/attack/absorb")
				P.type1 = GRASS
				P.type2 = null
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/22.dmi"
				P.number = "331"
				P.evo = "cacturne"
				P.evolevel = 32
				P.growth = "Para"
				P.rareness = 100
				P.lowevo = "cacnea"
				P.ability = "Sand Veil"

			if("cacturne")
				P.stats = params2list("HP=70&attack=115&defense=60&speed=55&spec_att=115&spec_def=60&base_exp=150")
				P.learned_moves = list("9"="/obj/attack/growth","13"="/obj/attack/leech_seed","17"="/obj/attack/sand_attack","21"="/obj/attack/pin_missile","25"="/obj/attack/ingrain","29"="/obj/attack/faint_attack","35"="/obj/attack/spikes","41"="/obj/attack/needle_arm","47"="/obj/attack/cotton_spore","53"="/obj/attack/sandstorm","59"="/obj/attack/destiny_bond")
				P.type1 = GRASS
				P.type2 = DARK
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/22.dmi"
				P.boff = 7
				P.number = "332"
				P.growth = "Para"
				P.rareness = 100
				P.lowevo = "cacnea"
				P.moves = newlist(/obj/attack/grasswhistle,/obj/attack/leech_seed,/obj/attack/needle_arm,/obj/attack/faint_attack)
				P.ability = "Sand Veil"

			if("swablu")
				P.stats = params2list("HP=45&attack=40&defense=60&speed=50&spec_att=40&spec_def=75&base_exp=107")
				P.learned_moves = list("8"="/obj/attack/astonish","11"="/obj/attack/sing","18"="/obj/attack/fury_attack","21"="/obj/attack/safeguard","28"="/obj/attack/mist","31"="/obj/attack/take_down","38"="/obj/attack/mirror_move","41"="/obj/attack/refresh","48"="/obj/attack/perish_song")
				P.egg_moves = list("/obj/attack/agility","/obj/attack/haze","/obj/attack/rage","/obj/attack/pursuit","/obj/attack/barrage")
				P.start_moves = list("/obj/attack/peck","/obj/attack/growl")
				P.type1 = NORMAL
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/22.dmi"
				P.boff = 14
				P.number = "333"
				P.evo = "altaria"
				P.evolevel = 35
				P.growth = "Slow"
				P.rareness = 100
				P.lowevo = "swablu"
				P.ability = "Natural Cure"

			if("altaria")
				P.stats = params2list("HP=75&attack=70&defense=90&speed=80&spec_att=70&spec_def=105&base_exp=207")
				P.learned_moves = list("8"="/obj/attack/astonish","11"="/obj/attack/sing","18"="/obj/attack/fury_attack","21"="/obj/attack/safeguard","28"="/obj/attack/mist","35"="/obj/attack/dragonbreath","40"="/obj/attack/dragon_dance","45"="/obj/attack/refresh","54"="/obj/attack/perish_song","59"="/obj/attack/sky_attack")
				P.type1 = DRAGON
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 3
				P.pic_icon = "icons/37.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/22.dmi"
				P.boff = 21
				P.number = "334"
				P.growth = "Slow"
				P.rareness = 25
				P.lowevo = "swablu"
				P.moves = newlist(/obj/attack/fire_blast,/obj/attack/earthquake,/obj/attack/dragon_dance,/obj/attack/dragon_claw)
				P.ability = "Natural Cure"

			if("zangoose")
				P.stats = params2list("HP=73&attack=115&defense=60&speed=90&spec_att=60&spec_def=60&base_exp=175")
				P.learned_moves = list("7"="/obj/attack/quick_attack","10"="/obj/attack/swords_dance","13"="/obj/attack/fury_cutter","19"="/obj/attack/slash","25"="/obj/attack/pursuit","31"="/obj/attack/crush_claw","37"="/obj/attack/taunt","46"="/obj/attack/detect","55"="/obj/attack/false_swipe")
				P.egg_moves = list("/obj/attack/double_kick","/obj/attack/razor_wind","/obj/attacj/flail","/obj/attack/curse","/obj/attack/counter","/obj/attack/roar")
				P.start_moves = list("/obj/attack/scratch","/obj/attack/leer")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/6.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/21.dmi"
				P.boff = 105
				P.number = "335"
				P.growth ="Slow"
				P.rareness = 90
				P.lowevo = "zangoose"
				P.moves = newlist(/obj/attack/swords_dance,/obj/attack/brick_break,/obj/attack/shadow_ball,/obj/attack/crush_claw)
				P.ability = "Immunity"

			if("seviper")
				P.stats = params2list("HP=73&attack=100&defense=60&speed=65&spec_att=100&spec_def=60&base_exp=147")
				P.learned_moves = list("7"="/obj/attack/lick","10"="/obj/attack/bite","16"="/obj/attack/poison_tail","19"="/obj/attack/screech","25"="/obj/attack/glare","28"="/obj/attack/crunch","34"="/obj/attack/poison_fang","37"="/obj/attack/swagger","43"="/obj/attack/haze")
				P.egg_moves = list("/obj/attack/stockpile","/obj/attack/spit_up","/obj/attack/swallow","/obj/attack/body_slam")
				P.start_moves = list("/obj/attack/wrap")
				P.type1 = POISON
				P.type2 = null
				P.level = _level
				P.which_icon = 2
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/22.dmi"
				P.boff = 28
				P.number = "336"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "seviper"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/glare,/obj/attack/flamethrower,/obj/attack/poison_fang)
				P.ability = "Shed Skin"

			if("lunatone")
				P.stats = params2list("HP=70&attack=55&defense=65&speed=70&spec_att=95&spec_def=80&base_exp=153")
				P.learned_moves = list("7"="/obj/attack/confusion","13"="/obj/attack/rock_throw","19"="/obj/attack/hypnosis","25"="/obj/attack/psywave","31"="/obj/attack/cosmic_power","37"="/obj/attack/psychic","43"="/obj/attack/future_sight","49"="/obj/attack/explosion")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/tackle","/obj/attack/leer")
				P.type1 = ROCK
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/22.dmi"
				P.boff = 35
				P.number = "337"
				P.growth = "Fast"
				P.gender = NEUTER
				P.lowevo = "lunatone"
				P.moves = newlist(/obj/attack/ice_beam,/obj/attack/reflect,/obj/attack/psychic,/obj/attack/calm_mind)
				P.ability = "Levitate"

			if("solrock")
				P.stats = params2list("HP=70&attack=95&defense=85&speed=70&spec_att=55&spec_def=65&base_exp=153")
				P.learned_moves = list("7"="/obj/attack/confusion","13"="/obj/attack/rock_throw","19"="/obj/attack/fire_spin","25"="/obj/attack/psywave","31"="/obj/attack/cosmic_power","37"="/obj/attack/rock_slide","43"="/obj/attack/solarbeam","49"="/obj/attack/explosion")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/tackle","/obj/attack/leer")
				P.type1 = ROCK
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/22.dmi"
				P.boff = 42
				P.number = "338"
				P.growth = "Fast"
				P.gender = NEUTER
				P.lowevo = "solrock"
				P.moves = newlist(/obj/attack/light_screen,/obj/attack/cosmic_power,/obj/attack/rock_slide,/obj/attack/earthquake)
				P.ability = "Levitate"

			if("barboach")
				P.stats = params2list("HP=50&attack=48&defense=43&speed=60&spec_att=46&spec_def=41&base_exp=111")
				P.learned_moves = list("6"="/obj/attack/mud_sport*/obj/attack/water_sport","11"="/obj/attack/water_gun","16"="/obj/attack/magnitude","21"="/obj/attack/amnesia","26"="/obj/attack/rest*/obj/attack/snore","31"="/obj/attack/earthquake","36"="/obj/attack/future_sight","41"="/obj/attack/fissure")
				P.egg_moves = list("/obj/attack/thrash","/obj/attack/spark","/obj/attack/whirlpool")
				P.start_moves = list("/obj/attack/mud_slap")
				P.type1 = GROUND
				P.type2 = WATER
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/22.dmi"
				P.boff = 49
				P.number = "339"
				P.evo = "whiscash"
				P.evolevel = 30
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "barboach"
				P.ability = "Oblivious"

			if("whiscash")
				P.stats = params2list("HP=110&attack=78&defense=73&speed=60&spec_att=76&spec_def=71&base_exp=170")
				P.learned_moves = list("6"="/obj/attack/mud_sport*/obj/attack/water_sport","11"="/obj/attack/water_gun","16"="/obj/attack/magnitude","21"="/obj/attack/amnesia","26"="/obj/attack/rest*/obj/attack/snore","36"="/obj/attack/earthquake","46"="/obj/attack/future_sight","56"="/obj/attack/fissure")
				P.type1 = GROUND
				P.type2 = WATER
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/22.dmi"
				P.boff = 56
				P.number = "340"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "barboach"
				P.moves = newlist(/obj/attack/surf,/obj/attack/future_sight,/obj/attack/earthquake,/obj/attack/amnesia)
				P.ability = "Oblivious"

			if("corphish")
				P.stats = params2list("HP=43&attack=80&defense=65&speed=35&spec_att=50&spec_def=35&base_exp=97")
				P.learned_moves = list("7"="/obj/attack/harden","10"="/obj/attack/vicegrip","13"="/obj/attack/leer","19"="/obj/attack/bubblebeam","22"="/obj/attack/protect","25"="/obj/attack/knock_off","31"="/obj/attack/taunt","33"="/obj/attack/crabhammer","37"="/obj/attack/swords_dance","44"="/obj/attack/crunch","46"="/obj/attack/guillotine")
				P.egg_moves = list("/obj/attack/body_slam","/obj/attack/mud_sport","/obj/attack/ancientpower","/obj/attack/endeavor")
				P.start_moves = list("/obj/attack/bubble")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/22.dmi"
				P.boff = 63
				P.number = "341"
				P.evo = "crawdaunt"
				P.evolevel = 30
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "corphish"
				P.ability = pick("Hyper Cutter","Shell Armor")

			if("crawdaunt")
				P.stats = params2list("HP=63&attack=120&defense=85&speed=55&spec_att=90&spec_def=55&base_exp=203")
				P.learned_moves = list("7"="/obj/attack/harden","10"="/obj/attack/vicegrip","13"="/obj/attack/leer","19"="/obj/attack/bubblebeam","22"="/obj/attack/protect","25"="/obj/attack/knock_off","33"="/obj/attack/taunt","38"="/obj/attack/crabhammer","43"="/obj/attack/swords_dance","51"="/obj/attack/crunch","56"="/obj/attack/guillotine")
				P.type1 = WATER
				P.type2 = DARK
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/22.dmi"
				P.boff = 70
				P.number = "342"
				P.growth = "Med"
				P.rareness = 90
				P.lowevo = "corphish"
				P.moves = newlist(/obj/attack/body_slam,/obj/attack/swords_dance,/obj/attack/crabhammer,/obj/attack/brick_break)
				P.ability = pick("Hyper Cutter","Shell Armor")

			if("baltoy")
				P.stats = params2list("HP=40&attack=40&defense=55&speed=55&spec_att=40&spec_def=70&base_exp=114")
				P.learned_moves = list("7"="/obj/attack/mud_slap","11"="/obj/attack/psybeam","15"="/obj/attack/rock_tomb","19"="/obj/attack/selfdestruct","25"="/obj/attack/ancientpower","31"="/obj/attack/sandstorm","37"="/obj/attack/cosmic_power","45"="/obj/attack/explosion")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/confusion","/obj/attack/harden","/obj/attack/rapid_spin")
				P.type1 = PSYCHIC
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/22.dmi"
				P.boff = 77
				P.number = "343"
				P.evo = "claydol"
				P.evolevel = 36
				P.growth = "Med"
				P.gender = NEUTER
				P.rareness = 90
				P.lowevo = "baltoy"
				P.ability = "Levitate"

			if("claydol")
				P.stats = params2list("HP=60&attack=70&defense=105&speed=75&spec_att=70&spec_def=120&base_exp=173")
				P.learned_moves = list("7"="/obj/attack/mud_slap","11"="/obj/attack/psybeam","15"="/obj/attack/rock_tomb","19"="/obj/attack/selfdestruct","25"="/obj/attack/ancientpower","31"="/obj/attack/sandstorm","36"="/obj/attack/hyper_beam","42"="/obj/attack/cosmic_power","55"="/obj/attack/explosion")
				P.type1 = PSYCHIC
				P.type2 = GROUND
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/36.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/22.dmi"
				P.boff = 84
				P.number = "344"
				P.growth = "Med"
				P.gender = NEUTER
				P.rareness = 90
				P.lowevo = "baltoy"
				P.moves = newlist(/obj/attack/sandstorm,/obj/attack/earthquake,/obj/attack/calm_mind,/obj/attack/psychic)
				P.ability = "Levitate"

			if("lileep")
				P.stats = params2list("HP=66&attack=41&defense=77&speed=23&spec_att=61&spec_def=87&base_exp=120")
				P.learned_moves = list("8"="/obj/attack/constrict","15"="/obj/attack/acid","23"="/obj/attack/ingrain","29"="/obj/attack/confuse_ray","36"="/obj/attack/amnesia","43"="/obj/attack/ancientpower","50"="/obj/attack/stockpile*/obj/attack/spit_up*/obj/attack/swallow")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/astonish")
				P.type1 = ROCK
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/22.dmi"
				P.boff = 91
				P.number = "345"
				P.evo = "cradily"
				P.evolevel = 40
				P.growth = "Med"
				P.rareness = 75
				P.lowevo = "lileep"
				P.ability = "Suction Cups"

			if("cradily")
				P.stats = params2list("HP=86&attack=81&defense=97&speed=43&spec_att=81&spec_def=107&base_exp=199")
				P.learned_moves = list("8"="/obj/attack/constrict","15"="/obj/attack/acid","23"="/obj/attack/ingrain","29"="/obj/attack/confuse_ray","36"="/obj/attack/amnesia","48"="/obj/attack/ancientpower","60"="/obj/attack/stockpile*/obj/attack/spit_up*/obj/attack/swallow")
				P.type1 = ROCK
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 19
				P.pic_icon = "icons/29.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/22.dmi"
				P.boff = 98
				P.number = "346"
				P.growth = "Med"
				P.rareness = 75
				P.lowevo = "lileep"
				P.moves = newlist(/obj/attack/iron_defense,/obj/attack/giga_drain,/obj/attack/confuse_ray,/obj/attack/ancientpower)
				P.ability = "Suction Cups"

			if("anorith")
				P.stats = params2list("HP=45&attack=95&defense=50&speed=75&spec_att=40&spec_def=50&base_exp=119")
				P.learned_moves = list("7"="/obj/attack/harden","13"="/obj/attack/mud_sport","19"="/obj/attack/water_gun","25"="/obj/attack/metal_claw","31"="/obj/attack/protect","37"="/obj/attack/ancientpower","43"="/obj/attack/fury_cutter","49"="/obj/attack/slash","55"="/obj/attack/rock_blast")
				P.egg_moves = list("/obj/attack/swords_dance","/obj/attack/rock_slide","/obj/attack/rapid_spin","/obj/attack/knock_off")
				P.start_moves = list("/obj/attack/scratch")
				P.type1 = ROCK
				P.type2 = BUG
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/23.dmi"
				P.number = "347"
				P.evo = "armaldo"
				P.evolevel = 40
				P.growth = "Med"
				P.lowevo = "anorith"
				P.ability = "Battle Armor"

			if("armaldo")
				P.stats = params2list("HP=75&attack=125&defense=100&speed=45&spec_att=70&spec_def=80&base_exp=198")
				P.learned_moves = list("7"="/obj/attack/harden","13"="/obj/attack/mud_sport","19"="/obj/attack/water_gun","25"="/obj/attack/metal_claw","31"="/obj/attack/protect","37"="/obj/attack/ancientpower","46"="/obj/attack/fury_cutter","55"="/obj/attack/slash","64"="/obj/attack/rock_blast")
				P.type1 = ROCK
				P.type2 = BUG
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/23.dmi"
				P.boff = 7
				P.number = "348"
				P.growth = "Med"
				P.lowevo = "anorith"
				P.moves = newlist(/obj/attack/fury_cutter,/obj/attack/brick_break,/obj/attack/rock_slide,/obj/attack/swords_dance)
				P.ability = "Battle Armor"

			if("feebas")
				P.stats = params2list("HP=20&attack=15&defense=20&speed=80&spec_att=10&spec_def=55&base_exp=106")
				P.learned_moves = list("15"="/obj/attack/tackle","30"="/obj/attack/flail")
				P.egg_moves = list("/obj/attack/mirror_coat","/obj/attack/dragonbreath","/obj/attack/light_screen","/obj/attack/mud_sport",".obj/attack/hypnosis","/obj/attack/confuse_ray")
				P.start_moves = list("/obj/attack/splash")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/23.dmi"
				P.boff = 14
				P.number = "349"
				P.evo = "milotic"
				P.growth = "Slow"
				P.lowevo = "feebas"
				P.ability = "Swift Swim"

			if("milotic")
				P.stats = params2list("HP=95&attack=60&defense=75&speed=81&spec_att=100&spec_def=125&base_exp=207")
				P.learned_moves = list("5"="/obj/attack/wrap","10"="/obj/attack/water_sport","15"="/obj/attack/refresh","20"="/obj/attack/water_pulse","25"="/obj/attack/twister","30"="/obj/attack/recover","35"="/obj/attack/rain_dance","40"="/obj/attack/hydro_pump","45"="/obj/attack/attract","50"="/obj/attack/safeguard")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/23.dmi"
				P.boff = 21
				P.number = "350"
				P.growth = "Slow"
				P.gender = FEMALE
				P.lowevo = "feebas"
				P.moves = newlist(/obj/attack/confuse_ray,/obj/attack/attract,/obj/attack/mirror_coat,/obj/attack/surf)
				P.ability = "Marvel Scale"

			if("castform")
				P.stats = params2list("HP=70&attack=70&defense=70&speed=70&spec_att=70&spec_def=70&base_exp=130")
				P.learned_moves = list("10"="/obj/attack/water_gun*/obj/attack/ember*/obj/attack/powder_snow","20"="/obj/attack/rain_dance*/obj/attack/sunny_day*/obj/attack/hail","30"="/obj/attack/weather_ball")
				P.egg_moves = list("/obj/attack/future_sight","/obj/attack/psych_up")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 10
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/22.dmi"
				P.boff = 105
				P.number = "351"
				P.growth = "Med"
				P.rareness = 25
				P.lowevo = "castform"
				P.moves = newlist(/obj/attack/ice_beam,/obj/attack/thunder,/obj/attack/weather_ball,/obj/attack/rain_dance)
				P.ability = "Forecast"

			if("kecleon")
				P.stats = params2list("HP=60&attack=90&defense=70&speed=40&spec_att=60&spec_def=120&base_exp=180")
				P.learned_moves = list("4"="/obj/attack/bind","7"="/obj/attack/faint_attack","12"="/obj/attack/fury_swipes","17"="/obj/attack/psybeam","24"="/obj/attack/screech","31"="/obj/attack/slash","40"="/obj/attack/substitute","49"="/obj/attack/ancientpower")
				P.egg_moves = list("/obj/attack/disable","/obj/attack/magic_coat","/obj/attack/trick")
				P.start_moves = list("/obj/attack/tail_whip","/obj/attack/astonish","/obj/attack/lick","/obj/attack/scratch")
				P.type1 = NORMAL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/10.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/23.dmi"
				P.boff = 28
				P.number = "352"
				P.growth = "Para"
				P.rareness = 25
				P.lowevo = "kecleon"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/magic_coat,/obj/attack/body_slam,/obj/attack/shadow_ball)
				P.ability = "Color Change"

			if("shuppet")
				P.stats = params2list("HP=44&attack=75&defense=35&speed=45&spec_att=63&spec_def=35&base_exp=95")
				P.learned_moves = list("8"="/obj/attack/screech","13"="/obj/attack/night_shade","20"="/obj/attack/lick","25"="/obj/attack/curse*/obj/attack/spite","32"="/obj/attack/will_o_wisp","37"="/obj/attack/faint_attack","44"="/obj/attack/shadow_ball","49"="/obj/attack/snatch","56"="/obj/attack/grudge")
				P.egg_moves = list("/obj/attack/destiny_bond","/obj/attack/astonish","/obj/attack/imprison","/obj/attack/disable","/obj/attack/foresight")
				P.start_moves = list("/obj/attack/knock_off")
				P.type1 = GHOST
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/23.dmi"
				P.boff = 35
				P.number = "353"
				P.evo = "banette"
				P.evolevel = 37
				P.growth = "Fast"
				P.rareness = 190
				P.lowevo = "shuppet"
				P.ability = "Insomnia"

			if("banette")
				P.stats = params2list("HP=64&attack=115&defense=65&speed=65&spec_att=83&spec_def=65&base_exp=147")
				P.learned_moves = list("8"="/obj/attack/screech","13"="/obj/attack/night_shade","20"="/obj/attack/lick","25"="/obj/attack/curse*/obj/attack/spite","32"="/obj/attack/will_o_wisp","39"="/obj/attack/faint_attack","48"="/obj/attack/shadow_ball","55"="/obj/attack/snatch","64"="/obj/attack/grudge")
				P.type1 = GHOST
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/23.dmi"
				P.boff = 42
				P.number = "354"
				P.growth = "Fast"
				P.rareness = 90
				P.lowevo = "shuppet"
				P.moves = newlist(/obj/attack/destiny_bond,/obj/attack/psychic,/obj/attack/shadow_ball,/obj/attack/will_o_wisp)
				P.ability = "Insomnia"

			if("duskull")
				P.stats = params2list("HP=20&attack=40&defense=90&speed=25&spec_att=30&spec_def=90&base_exp=95")
				P.learned_moves = list("5"="/obj/attack/disable","12"="/obj/attack/foresight","16"="/obj/attack/astonish","23"="/obj/attack/confuse_ray","27"="/obj/attack/pursuit","34"="/obj/attack/curse","38"="/obj/attack/will_o_wisp","45"="/obj/attack/mean_look","49"="/obj/attack/future_sight")
				P.egg_moves = list("/obj/attack/destiny_bond","/obj/attack/imprison","/obj/attack/faint_attack","/obj/attack/grudge","/obj/attack/memento","/obj/attack/pain_split")
				P.start_moves = list("/obj/attack/leer","/obj/attack/night_shade")
				P.type1 = GHOST
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/23.dmi"
				P.boff = 72
				P.number = "355"
				P.evo = "dusclops"
				P.evolevel = 37
				P.growth = "Fast"
				P.rareness = 190
				P.lowevo = "duskull"
				P.ability = "Levitate"

			if("dusclops")
				P.stats = params2list("HP=40&attack=70&defense=130&speed=25&spec_att=60&spec_def=130&base_exp=147")
				P.learned_moves = list("5"="/obj/attack/disable","12"="/obj/attack/foresight","16"="/obj/attack/astonish","23"="/obj/attack/confuse_ray","27"="/obj/attack/pursuit","34"="/obj/attack/curse","37"="/obj/attack/shadow_punch","41"="/obj/attack/will_o_wisp","51"="/obj/attack/mean_look","58"="/obj/attack/future_sight")
				P.type1 = GHOST
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 78
				P.bicon = "iconsb/23.dmi"
				P.boff = 56
				P.number = "356"
				P.growth = "Fast"
				P.rareness = 90
				P.lowevo = "duskull"
				P.moves = newlist(/obj/attack/shadow_punch,/obj/attack/ice_beam,/obj/attack/will_o_wisp,/obj/attack/calm_mind)
				P.ability = "Pressure"

			if("tropius")
				P.stats = params2list("HP=99&attack=89&defense=83&speed=51&spec_att=72&spec_def=87&base_exp=166")
				P.learned_moves = list("7"="/obj/attack/growth","11"="/obj/attack/razor_leaf","17"="/obj/attack/stomp","21"="/obj/attack/sweet_scent","27"="/obj/attack/whirlwind","31"="/obj/attack/magical_leaf","37"="/obj/attack/body_slam","41"="/obj/attack/solarbeam","47"="/obj/attack/synthesis")
				P.egg_moves = list("/obj/attack/nature_power","/obj/attack/leech_seed","/obj/attack/slam","/obj/attack/headbutt","/obj/attack/razor_wind")
				P.start_moves = list("/obj/attack/leer","/obj/attack/gust")
				P.type1 = FLYING
				P.type2 = GRASS
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/23.dmi"
				P.boff = 63
				P.number = "357"
				P.growth = "Slow"
				P.rareness = 60
				P.lowevo = "tropius"
				P.moves = newlist(/obj/attack/toxic,/obj/attack/solarbeam,/obj/attack/sunny_day,/obj/attack/leech_seed)
				P.ability = "Chlorophyll"

			if("chimecho")
				P.stats = params2list("HP=65&attack=50&defense=70&speed=65&spec_att=95&spec_def=80&base_exp=149")
				P.learned_moves = list("6"="/obj/attack/growl","9"="/obj/attack/astonish","14"="/obj/attack/confusion","17"="/obj/attack/take_down","22"="/obj/attack/uproar","25"="/obj/attack/yawn","30"="/obj/attack/psywave","33"="/obj/attack/double_edge","38"="/obj/attack/heal_bell","41"="/obj/attack/safeguard","46"="/obj/attack/psychic")
				P.egg_moves = list("/obj/attack/curse","/obj/attack/hypnosis","/obj/attack/dream_eater","/obj/attack/disable")
				P.start_moves = list("/obj/attack/wrap")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/23.dmi"
				P.boff = 70
				P.number = "358"
				P.growth = "Fast"
				P.rareness = 60
				P.lowevo = "chimecho"
				P.moves = newlist(/obj/attack/yawn,/obj/attack/light_screen,/obj/attack/reflect,/obj/attack/psychic)
				P.ability = "Levitate"

			if("absol")
				P.stats = params2list("HP=65&attack=130&defense=60&speed=75&spec_att=75&spec_def=60&base_exp=132")
				P.learned_moves = list("5"="/obj/attack/leer","9"="/obj/attack/taunt","13"="/obj/attack/quick_attack","17"="/obj/attack/razor_wind","21"="/obj/attack/bite","26"="/obj/attack/swords_dance","31"="/obj/attack/double_team","36"="/obj/attack/slash","41"="/obj/attack/future_sight","46"="/obj/attack/perish_song")
				P.egg_moves = list("/obj/attack/double_edge","/obj/attack/substitute","/obj/attack/magic_coat","/obj/attack/baton_pass","/obj/attack/faint_attack","/obj/attack/curse")
				P.start_moves = list("/obj/attack/scratch")
				P.type1 = DARK
				P.type2 = null
				P.level = _level
				P.which_icon = 4
				P.pic_icon = "icons/27.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/23.dmi"
				P.boff = 77
				P.number = "359"
				P.growth = "Para"
				P.rareness = 60
				P.lowevo = "absol"
				P.moves = newlist(/obj/attack/faint_attack,/obj/attack/double_team,/obj/attack/swords_dance,/obj/attack/shadow_ball)
				P.ability = "Pressure"

			if("wynaut")
				P.stats = params2list("HP=190&attack=33&defense=58&speed=33&spec_att=33&spec_def=58&base_exp=100")
				P.learned_moves = list("15"="/obj/attack/counter*/obj/attack/mirror_coat*/obj/attack/safeguard*/obj/attack/destiny_bond")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/splash","/obj/attack/encore")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 21
				P.pic_icon = "icons/28.dmi"
				P.pic_offset = 84
				P.bicon = "iconsb/23.dmi"
				P.boff = 84
				P.number = "360"
				P.evo = "wobbuffet"
				P.evotype = "happy"
				P.growth = "Med"
				P.moves = newlist("/obj/attack/counter","/obj/attack/mirror_coat","/obj/attack/safeguard","/obj/attack/destiny_bond")
				P.ability = "Shadow Tag"

			if("snorunt")
				P.stats = params2list("HP=50&attack=50&defense=50&speed=50&spec_att=50&spec_def=50&base_exp=100")
				P.learned_moves = list("7"="/obj/attack/double_team","10"="/obj/attack/bite","16"="/obj/attack/icy_wind","19"="/obj/attack/headbutt","25"="/obj/attack/protect","28"="/obj/attack/crunch","34"="/obj/attack/ice_beam","37"="/obj/attack/hail","43"="/obj/attack/blizzard")
				P.egg_moves = list("/obj/attack/block","/obj/attack/spikes")
				P.start_moves = list("/obj/attack/powder_snow","/obj/attack/leer")
				P.type1 = ICE
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/24.dmi"
				P.number = "361"
				P.evo = "glalie"
				P.evolevel = 42
				P.growth = "Med"
				P.rareness = 60
				P.lowevo = "snorunt"
				P.ability = "Inner Focus"

			if("glalie")
				P.stats = params2list("HP=80&attack=80&defense=80&speed=80&spec_att=80&spec_def=80&base_exp=176")
				P.learned_moves = list("7"="/obj/attack/double_team","10"="/obj/attack/bite","16"="/obj/attack/icy_wind","19"="/obj/attack/headbutt","25"="/obj/attack/protect","28"="/obj/attack/crunch","34"="/obj/attack/ice_beam","42"="/obj/attack/hail","53"="/obj/attack/blizzard","61"="/obj/attack/sheer_cold")
				P.type1 = ICE
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/9.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/24.dmi"
				P.boff = 7
				P.number = "362"
				P.growth = "Med"
				P.rareness = 60
				P.lowevo = "snorunt"
				P.moves = newlist(/obj/attack/hail,/obj/attack/crunch,/obj/attack/taunt,/obj/attack/ice_beam)
				P.ability = "Inner Focus"

			if("spheal")
				P.stats = params2list("HP=70&attack=40&defense=50&speed=25&spec_att=55&spec_def=50&base_exp=83")
				P.learned_moves = list("7"="/obj/attack/encore","13"="/obj/attack/ice_ball","19"="/obj/attack/body_slam","25"="/obj/attack/aurora_beam","31"="/obj/attack/hail","37"="/obj/attack/rest*/obj/attack/snore","43"="/obj/attack/blizzard","49"="/obj/attack/sheer_cold")
				P.egg_moves = list("/obj/attack/water_sport","/obj/attack/spit_up","/obj/attack/yawn","/obj/attack/rock_slide","/obj/attack/stockpile","/obj/attack/swallow","/obj/attack/fissure","/obj/attack/curse","/obj/attack/pound")
				P.moves = newlist(/obj/attack/powder_snow,/obj/attack/growl,/obj/attack/body_slam,/obj/attack/ice_ball)
				P.type1 = ICE
				P.type2 = WATER
				P.level = _level
				P.which_icon = 26
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/23.dmi"
				P.boff = 91
				P.number = "363"
				P.evo = "sealeo"
				P.evolevel = 32
				P.growth = "Para"
				P.rareness = 190
				P.lowevo = "spheal"
				P.ability = "Thick Fat"

			if("sealeo")
				P.stats = params2list("HP=90&attack=60&defense=70&speed=45&spec_att=75&spec_def=70&base_exp=155")
				P.learned_moves = list("7"="/obj/attack/encore","13"="/obj/attack/ice_ball","19"="/obj/attack/body_slam","25"="/obj/attack/aurora_beam","31"="/obj/attack/hail","39"="/obj/attack/rest*/obj/attack/snore","47"="/obj/attack/blizzard","55"="/obj/attack/sheer_cold")
				P.type1 = ICE
				P.type2 = WATER
				P.level = _level
				P.which_icon = 26
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/23.dmi"
				P.boff = 98
				P.number = "364"
				P.evo = "walrein"
				P.evolevel = 44
				P.growth = "Para"
				P.rareness = 75
				P.lowevo = "spheal"
				P.ability = "Thick Fat"

			if("walrein")
				P.stats = params2list("HP=110&attack=80&defense=90&speed=65&spec_att=95&spec_def=90&base_exp=207")
				P.learned_moves = list("7"="/obj/attack/encore","13"="/obj/attack/ice_ball","19"="/obj/attack/body_slam","25"="/obj/attack/aurora_beam","31"="/obj/attack/hail","39"="/obj/attack/rest*/obj/attack/snore","50"="/obj/attack/blizzard","61"="/obj/attack/sheer_cold")
				P.type1 = ICE
				P.type2 = WATER
				P.level = _level
				P.which_icon = 26
				P.pic_icon = "icons/7.dmi"
				P.pic_offset = 72
				P.bicon = "iconsb/23.dmi"
				P.boff = 105
				P.number = "365"
				P.growth = "Para"
				P.lowevo = "spheal"
				P.moves = newlist(/obj/attack/encore,/obj/attack/sheer_cold,/obj/attack/surf,/obj/attack/ice_beam)
				P.ability = "Thick Fat"

			if("clamperl")
				P.stats = params2list("HP=35&attack=64&defense=85&speed=32&spec_att=74&spec_def=55&base_exp=99")
				P.learned_moves = list()
				P.egg_moves = list("/obj/attack/mud_sport","/obj/attack/body_slam","/obj/attack/barrier","/obj/attack/supersonic","/obj/attack/confuse_ray","/obj/attack/refresh")
				P.start_moves = list("/obj/attack/clamp","/obj/attack/whirlpool","/obj/attack/water_gun","/obj/attack/iron_defense")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/24.dmi"
				P.boff = 14
				P.number = "366"
				P.evotype = "trade"
				P.growth = "Slow"
				P.rareness = 75
				P.lowevo = "clamperl"
				P.ability = "Shell Armor"

			if("huntail")
				P.stats = params2list("HP=55&attack=104&defense=105&speed=52&spec_att=94&spec_def=75&base_exp=164")
				P.learned_moves = list("8"="/obj/attack/bite","15"="/obj/attack/screech","22"="/obj/attack/water_pulse","29"="/obj/attack/scary_face","36"="/obj/attack/crunch","43"="/obj/attack/baton_pass","50"="/obj/attack/hydro_pump")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/24.dmi"
				P.boff = 21
				P.number = "367"
				P.growth = "Slow"
				P.rareness = 75
				P.lowevo = "clamperl"
				P.moves = newlist(/obj/attack/crunch,/obj/attack/ice_beam,/obj/attack/surf,/obj/attack/rain_dance)
				P.ability = "Swift Swim"

			if("gorebyss")
				P.stats = params2list("HP=55&attack=84&defense=105&speed=52&spec_att=114&spec_def=75&base_exp=164")
				P.learned_moves = list("8"="/obj/attack/confusion","15"="/obj/attack/agility","22"="/obj/attack/water_pulse","29"="/obj/attack/amnesia","36"="/obj/attack/psychic","43"="/obj/attack/baton_pass","50"="/obj/attack/hydro_pump")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 25
				P.pic_icon = "icons/11.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/24.dmi"
				P.boff = 28
				P.number = "368"
				P.growth = "Slow"
				P.rareness = 75
				P.lowevo = "clamperl"
				P.moves = newlist(/obj/attack/barrier,/obj/attack/amnesia,/obj/attack/baton_pass,/obj/attack/surf)
				P.ability = "Swift Swim"

			if("relicanth")
				P.stats = params2list("HP=100&attack=90&defense=130&speed=55&spec_att=45&spec_def=65&base_exp=202")
				P.learned_moves = list("8"="/obj/attack/water_gun","15"="/obj/attack/rock_tomb","22"="/obj/attack/yawn","29"="/obj/attack/take_down","36"="/obj/attack/mud_sport","43"="/obj/attack/ancientpower","50"="/obj/attack/rest","57"="/obj/attack/double_edge","64"="/obj/attack/hydro_pump")
				P.egg_moves = list("/obj/attack/magnitude","/obj/attack/amnesia","/obj/attack/rock_slide","/obj/attack/water_sport","/obj/attack/skull_bash","/obj/attack/sleep_talk")
				P.start_moves = list("/obj/attack/tackle","/obj/attack/harden")
				P.type1 = WATER
				P.type2 = ROCK
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/23.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/24.dmi"
				P.boff = 35
				P.number = "369"
				P.growth = "Slow"
				P.lowevo = "relicanth"
				P.moves = newlist(/obj/attack/rain_dance,/obj/attack/hydro_pump,/obj/attack/earthquake,/obj/attack/ancientpower)
				P.ability = pick("Swift Swim","Rock Head")

			if("luvdisc")
				P.stats = params2list("HP=43&attack=30&defense=55&speed=97&spec_att=40&spec_def=65&base_exp=107")
				P.learned_moves = list("4"="/obj/attack/charm","12"="/obj/attack/water_gun","16"="/obj/attack/agility","24"="/obj/attack/take_down","28"="/obj/attack/attract","36"="/obj/attack/sweet_kiss","40"="/obj/attack/flail","48"="/obj/attack/safeguard")
				P.egg_moves = list("/obj/attack/mud_sport","/obj/attack/water_sport","/obj/attack/splash","/obj/attack/supersonic")
				P.start_moves = list("/obj/attack/tackle")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 16
				P.pic_icon = "icons/33.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/24.dmi"
				P.boff = 42
				P.number = "370"
				P.growth = "Fast"
				P.rareness = 190
				P.lowevo = "luvdisc"
				P.moves = newlist(/obj/attack/surf,/obj/attack/flail,/obj/attack/charm,/obj/attack/attract)
				P.ability = "Swift Swim"
/////Good on rareness
			if("bagon")
				P.stats = params2list("HP=45&attack=75&defense=60&speed=50&spec_att=40&spec_def=30&base_exp=67")
				P.learned_moves = list("5"="/obj/attack/bite","9"="/obj/attack/leer","17"="/obj/attack/headbutt","21"="/obj/attack/focus_energy","25"="/obj/attack/ember","33"="/obj/attack/dragonbreath","37"="/obj/attack/scary_face","41"="/obj/attack/crunch","49"="/obj/attack/dragon_claw","53"="/obj/attack/double_edge")
				P.egg_moves = list("/obj/attack/dragon_rage","/obj/attack/dragon_dance","/obj/attack/hydro_pump","/obj/attack/thrash","/obj/attack/twister","/obj/attack/belly_drum")
				P.start_moves = list("/obj/attack/rage")
				P.type1 = DRAGON
				P.type2 = null
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/24.dmi"
				P.boff = 49
				P.number = "371"
				P.evo = "shelgon"
				P.evolevel = 30
				P.growth = "Slow"
				P.lowevo = "bagon"
				P.ability = "Rock Head"

			if("shelgon")
				P.stats = params2list("HP=65&attack=95&defense=100&speed=50&spec_att=60&spec_def=50&base_exp=144")
				P.learned_moves = list("5"="/obj/attack/bite","9"="/obj/attack/leer","17"="/obj/attack/headbutt","21"="/obj/attack/focus_energy","25"="/obj/attack/ember","30"="/obj/attack/protect","38"="/obj/attack/dragonbreath","47"="/obj/attack/scary_face","56"="/obj/attack/crunch","69"="/obj/attack/dragon_claw","78"="/obj/attack/double_edge")
				P.type1 = DRAGON
				P.type2 = null
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/24.dmi"
				P.boff = 56
				P.number = "372"
				P.evo = "salamence"
				P.evolevel = 50
				P.growth = "Slow"
				P.lowevo = "bagon"
				P.ability = "Rock Head"

			if("salamence")
				P.stats = params2list("HP=95&attack=135&defense=80&speed=100&spec_att=110&spec_def=80&base_exp=218")
				P.learned_moves = list("5"="/obj/attack/bite","9"="/obj/attack/leer","17"="/obj/attack/headbutt","21"="/obj/attack/focus_energy","25"="/obj/attack/ember","30"="/obj/attack/protect","38"="/obj/attack/dragonbreath","47"="/obj/attack/scary_face","61"="/obj/attack/crunch","79"="/obj/attack/dragon_claw","93"="/obj/attack/double_edge")
				P.type1 = DRAGON
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/24.dmi"
				P.boff = 63
				P.number = "373"
				P.growth = "Slow"
				P.lowevo = "bagon"
				P.moves = newlist(/obj/attack/brick_break,/obj/attack/flamethrower,/obj/attack/earthquake,/obj/attack/dragon_claw)
				P.ability = "Intimidate"

			if("beldum")
				P.stats = params2list("HP=40&attack=55&defense=80&speed=30&spec_att=35&spec_def=60&base_exp=67")
				P.learned_moves = list()
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/take_down")
				P.type1 = STEEL
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/24.dmi"
				P.boff = 70
				P.number = "374"
				P.evo = "metang"
				P.evolevel = 20
				P.growth = "Slow"
				P.gender = NEUTER
				P.lowevo = "beldum"
				P.ability = "Clear Body"

			if("metang")
				P.stats = params2list("HP=60&attack=75&defense=100&speed=50&spec_att=55&spec_def=80&base_exp=144")
				P.learned_moves = list("20"="/obj/attack/confusion*/obj/attack/metal_claw","26"="/obj/attack/scary_face","32"="/obj/attack/pursuit","38"="/obj/attack/psychic","44"="/obj/attack/iron_defense","50"="/obj/attack/meteor_mash","56"="/obj/attack/agility","62"="/obj/attack/hyper_beam")
				P.type1 = STEEL
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/24.dmi"
				P.boff = 77
				P.number = "375"
				P.evo = "metagross"
				P.evolevel = 45
				P.growth = "Slow"
				P.gender = NEUTER
				P.lowevo = "beldum"
				P.ability = "Clear Body"

			if("metagross")
				P.stats = params2list("HP=80&attack=135&defense=130&speed=70&spec_att=95&spec_def=90&base_exp=218")
				P.learned_moves = list("20"="/obj/attack/confusion*/obj/attack/metal_claw","26"="/obj/attack/scary_face","32"="/obj/attack/pursuit","38"="/obj/attack/psychic","44"="/obj/attack/iron_defense","55"="/obj/attack/meteor_mash","66"="/obj/attack/agility","77"="/obj/attack/hyper_beam")
				P.type1 = STEEL
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/8.dmi"
				P.pic_offset = 66
				P.bicon = "iconsb/24.dmi"
				P.boff = 84
				P.number = "376"
				P.growth = "Slow"
				P.gender = NEUTER
				P.lowevo = "beldum"
				P.moves = newlist(/obj/attack/earthquake,/obj/attack/psychic,/obj/attack/agility,/obj/attack/meteor_mash)
				P.ability = "Clear Body"

			if("regirock")
				P.stats = params2list("HP=80&attack=100&defense=200&speed=50&spec_att=50&spec_def=100&base_exp=215")
				P.learned_moves = list("9"="/obj/attack/rock_throw","17"="/obj/attack/curse","25"="/obj/attack/superpower","33"="/obj/attack/ancientpower","41"="/obj/attack/iron_defense","49"="/obj/attack/zap_cannon","57"="/obj/attack/lock_on","65"="/obj/attack/hyper_beam")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/explosion")
				P.type1 = ROCK
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/24.dmi"
				P.boff = 91
				P.number = "377"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Clear Body"
				P.moves = newlist(/obj/attack/superpower,/obj/attack/lock_on,/obj/attack/zap_cannon,/obj/attack/rock_slide)

			if("regice")
				P.stats = params2list("HP=80&attack=50&defense=100&speed=50&spec_att=100&spec_def=200&base_exp=216")
				P.learned_moves = list("9"="/obj/attack/icy_wind","17"="/obj/attack/curse","25"="/obj/attack/superpower","33"="/obj/attack/ancientpower","41"="/obj/attack/amnesia","49"="/obj/attack/zap_cannon","57"="/obj/attack/lock_on","65"="/obj/attack/hyper_beam")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/explosion")
				P.type1 = ICE
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/24.dmi"
				P.boff = 98
				P.number = "378"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Clear Body"
				P.moves = newlist(/obj/attack/superpower,/obj/attack/lock_on,/obj/attack/zap_cannon,/obj/attack/ice_beam)

			if("registeel")
				P.stats = params2list("HP=80&attack=75&defense=150&speed=50&spec_att=75&spec_def=150&base_exp=217")
				P.learned_moves = list("9"="/obj/attack/metal_claw","17"="/obj/attack/curse","25"="/obj/attack/superpower","33"="/obj/attack/ancientpower","41"="/obj/attack/iron_defense","49"="/obj/attack/zap_cannon","57"="/obj/attack/lock_on","65"="/obj/attack/hyper_beam")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/explosion")
				P.type1 = STEEL
				P.type2 = null
				P.level = _level
				P.which_icon = 30
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/24.dmi"
				P.boff = 105
				P.number = "379"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Clear Body"
				P.moves = newlist(/obj/attack/superpower,/obj/attack/lock_on,/obj/attack/zap_cannon,/obj/attack/metal_claw)

			if("latias")
				P.stats = params2list("HP=80&attack=80&defense=90&speed=110&spec_att=110&spec_def=130&base_exp=220")
				P.learned_moves = list("5"="/obj/attack/wish","10"="/obj/attack/helping_hand","15"="/obj/attack/safeguard","20"="/obj/attack/dragonbreath","25"="/obj/attack/water_sport","30"="/obj/attack/refresh","35"="/obj/attack/mist_ball","40"="/obj/attack/psychic","45"="/obj/attack/recover","50"="/obj/attack/charm")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/psywave")
				P.type1 = PSYCHIC
				P.type2 = DRAGON
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/25.dmi"
				P.number = "380"
				P.growth = "Slow"
				P.gender = FEMALE
				P.rareness = 3
				P.ability = "Levitate"

			if("latios")
				P.stats = params2list("HP=80&attack=90&defense=80&speed=110&spec_att=130&spec_def=110&base_exp=220")
				P.learned_moves = list("5"="/obj/attack/memento","10"="/obj/attack/helping_hand","15"="/obj/attack/safeguard","20"="/obj/attack/dragonbreath","25"="/obj/attack/protect","30"="/obj/attack/refresh","35"="/obj/attack/luster_purge","40"="/obj/attack/psychic","45"="/obj/attack/recover","50"="/obj/attack/dragon_dance")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/psywave")
				P.type1 = PSYCHIC
				P.type2 = DRAGON
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/15.dmi"
				P.pic_offset = 60
				P.bicon = "iconsb/25.dmi"
				P.boff = 7
				P.number = "381"
				P.growth = "Slow"
				P.gender = MALE
				P.rareness = 3
				P.ability = "Levitate"


			if("kyogre")
				P.stats = params2list("HP=100&attack=100&defense=90&speed=90&spec_att=150&spec_def=140&base_exp=220")
				P.learned_moves = list("5"="/obj/attack/scary_face","15"="/obj/attack/ancientpower","20"="/obj/attack/body_slam","30"="/obj/attack/calm_mind","35"="/obj/attack/ice_beam","45"="/obj/attack/hydro_pump","50"="/obj/attack/rest","60"="/obj/attack/sheer_cold","65"="/obj/attack/double_edge","75"="/obj/attack/water_spout")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/water_pulse")
				P.type1 = WATER
				P.type2 = null
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 30
				P.bicon = "iconsb/25.dmi"
				P.boff = 14
				P.number = "382"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Drizzle"

			if("groudon")
				P.stats = params2list("HP=100&attack=150&defense=140&speed=90&spec_att=100&spec_def=90&base_exp=220")
				P.learned_moves = list("5"="/obj/attack/scary_face","15"="/obj/attack/ancientpower","20"="/obj/attack/slash","30"="/obj/attack/bulk_up","35"="/obj/attack/earthquake","45"="/obj/attack/fire_blast","50"="/obj/attack/rest","60"="/obj/attack/fissure","65"="/obj/attack/solarbeam","75"="/obj/attack/eruption")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/mud_shot")
				P.type1 = GROUND
				P.type2 = null
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 36
				P.bicon = "iconsb/25.dmi"
				P.boff = 21
				P.number = "383"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Drought"

			if("rayquaza")
				P.stats = params2list("HP=105&attack=150&defense=90&speed=95&spec_att=150&spec_def=90&base_exp=220")
				P.learned_moves = list("5"="/obj/attack/scary_face","15"="/obj/attack/ancientpower","20"="/obj/attack/dragon_claw","30"="/obj/attack/dragon_dance","35"="/obj/attack/crunch","45"="/obj/attack/fly","50"="/obj/attack/rest","60"="/obj/attack/extremespeed","65"="/obj/attack/outrage","75"="/obj/attack/hyper_beam")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/twister")
				P.type1 = DRAGON
				P.type2 = FLYING
				P.level = _level
				P.which_icon = 11
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 42
				P.bicon = "iconsb/25.dmi"
				P.boff = 28
				P.number = "384"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Air Lock"

			if("jirachi")
				P.stats = params2list("HP=100&attack=100&defense=100&speed=100&spec_att=100&spec_def=100&base_exp=64")
				P.learned_moves = list("5"="/obj/attack/rest","10"="/obj/attack/swift","15"="/obj/attack/helping_hand","20"="/obj/attack/psychic","25"="/obj/attack/refresh","30"="/obj/attack/rest","35"="/obj/attack/double_edge","40"="/obj/attack/future_sight","45"="/obj/attack/cosmic_power","50"="/obj/attack/doom_desire")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/wish","/obj/attack/confusion")
				P.type1 = STEEL
				P.type2 = PSYCHIC
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 48
				P.bicon = "iconsb/25.dmi"
				P.boff = 35
				P.number = "385"
				P.growth = "Para"
				P.gender = NEUTER
				P.ability = "Serene Grace"
				P.moves = newlist(/obj/attack/doom_desire,/obj/attack/psychic,/obj/attack/cosmic_power,/obj/attack/wish)

			if("deoxys")
				P.stats = params2list("HP=50&attack=150&defense=50&speed=150&spec_att=150&spec_def=50&base_exp=220")
				P.learned_moves = list("5"="/obj/attack/night_shade","10"="/obj/attack/teleport","15"="/obj/attack/knock_off","20"="/obj/attack/pursuit","25"="/obj/attack/psychic","30"="/obj/attack/snatch","35"="/obj/attack/cosmic_power","40"="/obj/attack/recover","45"="/obj/attack/psycho_boost","50"="/obj/attack/hyper_beam")
				P.egg_moves = list()
				P.start_moves = list("/obj/attack/leer","/obj/attack/wrap")
				P.type1 = PSYCHIC
				P.type2 = null
				P.level = _level
				P.which_icon = 1
				P.pic_icon = "icons/31.dmi"
				P.pic_offset = 54
				P.bicon = "iconsb/25.dmi"
				P.boff = 42
				P.number = "386"
				P.growth = "Slow"
				P.gender = NEUTER
				P.rareness = 3
				P.ability = "Pressure"

		return P

	set_pokemon(_name,_level)
		//Called when a new pokemon is added to your party or is being fought in the wild
		//Sets stats, moves etc.
		//Returns the newly created Pokemon


		var/mob/pokemon/P
		P = get_rb(_name,_level)
		if(!P)
			P = get_gs(_name,_level)
		if(!P)
			P = get_rs(_name,_level)




/*********************************************************************************************************************************/
		P.pname = uppertext(_name)
		if(P.pname == "MRMIME")P.pname = "MR. MIME"
		if(P.pname == "FARFETCHD")P.pname = "FARFETCH=D"
		P.name = P.pname

		if(P.gender == PLURAL)
			P.gender = pick(MALE,FEMALE)

		P.pgender = P.gender
		P.level = _level
		//For now, just don't bother with all of this
		/*
		for(var/L in P.learned_moves)
			var/lev = text2num(L)
			if(P.level >= lev)
				var/list/_moves = P.get_moves(lev)
				for(var/A in _moves)
					if(A in P.start_moves)continue
					P.start_moves += A
				_moves.Cut()
			else
				break

		if(P.start_moves.len > 4)
			P.start_moves.Cut(1,P.start_moves.len-3)

		for(var/M in P.start_moves)
			P.moves += new M*/

		P.HP_DV = rand(0,31)
		P.attack_DV = rand(0,31)
		P.defense_DV = rand(0,31)
		P.special_att_DV = rand(0,31)
		P.special_def_DV = rand(0,31)
		P.speed_DV = rand(0,31)
		var/num = text2num(P.number)
		//Just to save some typing
		global.base_HP[num] = text2num(P.stats["HP"])
		global.base_attack[num] = text2num(P.stats["attack"])
		global.base_defense[num] = text2num(P.stats["defense"])
		global.base_speed[num] = text2num(P.stats["speed"])
		global.base_spec_attack[num] = text2num(P.stats["spec_att"])
		global.base_spec_defense[num] = text2num(P.stats["spec_def"])
		global.base_exp[num] = text2num(P.stats["base_exp"])
		del P.stats

		P.compute_stats()

		P.itype1 = P.type1
		P.itype2 = P.type2
		P.exp = get_nextlev_exp(P.growth,P.level)

		P.shiny = P.shiny()
		P.personality = P.pers()
		P.boff *= 4/7
		P.pic_offset *= 2/3
		return P
