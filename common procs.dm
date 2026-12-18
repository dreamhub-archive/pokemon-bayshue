/*mob/verb/testing()
	var/target = 0
	var/factor = 5
	var/max = 8192*factor
	var/chance = 100/8192
	for(var/i=1;i<=max;i++)
		if(prob(chance))target++
	world << "Number of shiny [target/factor] in [max/factor] creations."*/
proc
	abil_desc(ability)
		switch(ability)
			if("Rock Head")return "Prevents recoil damage."
			if("Intimidate")return "Lowers the foe' ATTACK."
			if("Static")return "Paralyzes on contact."
			if("Cute Chram")return "Attacts on contact."
			if("Flame Body")return "Burns on contact."
			if("Poison Point")return "Poisons on contact."
			if("Rough Skin")return "Damages on contact."
			if("Overgrow")return "Ups GRASS moves in a pinch."
			if("Torrent")return "Ups WATER moves in a pinch."
			if("Swarm")return "Ups BUG moves in a pinch."
			if("Blaze")return "Ups FIRE moves in a pinch."
			if("Levitate")return "Not hit by GROUND attacks."
			if("Keen Eye")return "Prevents loss of accuracy."
			if("Inner Focus")return "Prevents flinching."
			if("Sand Veil")return "Ups evasion in a sandstorm."
			if("Run Away")return "Makes escaping easier."
			if("Vital Spirit","Insomnia")return "Prevents sleep."
			if("Swift Swim")return "Ups speed while raining."
			if("Chlorophyll")return "Ups speed while sunny."
			else return "Ability desc here."
	p_factor(personality,_stat)
		switch(_stat)
			if("attack")
				switch(personality)
					if("Lonely","Brave","Adamant","Naughty")
						return 1.1
					if("Bold","Timid","Modest","Calm")
						return 0.9

			if("defense")
				switch(personality)
					if("Bold","Relaxed","Impish","Lax")
						return 1.1
					if("Lonely","Hasty","Mild","Gentle")
						return 0.9

			if("speed")
				switch(personality)

					if("Timid","Hasty","Jolly","Naive")
						return 1.1
					if("Brave","Relaxed","Quiet","Sassy")
						return 0.9

			if("sattack")
				switch(personality)

					if("Modest","Mild","Quiet","Rash")
						return 1.1
					if("Adamant","Impish","Jolly","Careful")
						return 0.9

			if("sdefense")
				switch(personality)
					if("Calm","Gentle","Sassy","Careful")
						return 1.1
					if("Lax","Naive","Rash","Naughty")
						return 0.9


		return 1
	get_icon(_icon,shiny)
		switch(_icon)
			if("icons/1.dmi")return (shiny)?('shinyicons/1.dmi'):('icons/1.dmi')
			if("icons/2.dmi")return (shiny)?('shinyicons/2.dmi'):('icons/2.dmi')
			if("icons/3.dmi")return (shiny)?('shinyicons/3.dmi'):('icons/3.dmi')
			if("icons/4.dmi")return (shiny)?('shinyicons/4.dmi'):('icons/4.dmi')
			if("icons/5.dmi")return (shiny)?('shinyicons/5.dmi'):('icons/5.dmi')
			if("icons/6.dmi")return (shiny)?('shinyicons/6.dmi'):('icons/6.dmi')
			if("icons/7.dmi")return (shiny)?('shinyicons/7.dmi'):('icons/7.dmi')
			if("icons/8.dmi")return (shiny)?('shinyicons/8.dmi'):('icons/8.dmi')
			if("icons/9.dmi")return (shiny)?('shinyicons/9.dmi'):('icons/9.dmi')
			if("icons/10.dmi")return (shiny)?('shinyicons/10.dmi'):('icons/10.dmi')
			if("icons/11.dmi")return (shiny)?('shinyicons/11.dmi'):('icons/11.dmi')
			if("icons/12.dmi")return (shiny)?('shinyicons/12.dmi'):('icons/12.dmi')
			if("icons/13.dmi")return (shiny)?('shinyicons/13.dmi'):('icons/13.dmi')
			if("icons/14.dmi")return (shiny)?('shinyicons/14.dmi'):('icons/14.dmi')
			if("icons/15.dmi")return (shiny)?('shinyicons/15.dmi'):('icons/15.dmi')
			if("icons/16.dmi")return (shiny)?('shinyicons/16.dmi'):('icons/16.dmi')
			if("icons/17.dmi")return (shiny)?('shinyicons/17.dmi'):('icons/17.dmi')
			if("icons/18.dmi")return (shiny)?('shinyicons/18.dmi'):('icons/18.dmi')
			if("icons/19.dmi")return (shiny)?('shinyicons/19.dmi'):('icons/19.dmi')
			if("icons/20.dmi")return (shiny)?('shinyicons/20.dmi'):('icons/20.dmi')
			if("icons/21.dmi")return (shiny)?('shinyicons/21.dmi'):('icons/21.dmi')
			if("icons/22.dmi")return (shiny)?('shinyicons/22.dmi'):('icons/22.dmi')
			if("icons/23.dmi")return (shiny)?('shinyicons/23.dmi'):('icons/23.dmi')
			if("icons/24.dmi")return (shiny)?('shinyicons/24.dmi'):('icons/24.dmi')
			if("icons/25.dmi")return (shiny)?('shinyicons/25.dmi'):('icons/25.dmi')
			if("icons/26.dmi")return (shiny)?('shinyicons/26.dmi'):('icons/26.dmi')
			if("icons/27.dmi")return (shiny)?('shinyicons/27.dmi'):('icons/27.dmi')
			if("icons/28.dmi")return (shiny)?('shinyicons/28.dmi'):('icons/28.dmi')
			if("icons/29.dmi")return (shiny)?('shinyicons/29.dmi'):('icons/29.dmi')
			if("icons/30.dmi")return (shiny)?('shinyicons/30.dmi'):('icons/30.dmi')
			if("icons/31.dmi")return (shiny)?('shinyicons/31.dmi'):('icons/31.dmi')
			if("icons/32.dmi")return (shiny)?('shinyicons/32.dmi'):('icons/32.dmi')
			if("icons/33.dmi")return (shiny)?('shinyicons/33.dmi'):('icons/33.dmi')
			if("icons/34.dmi")return (shiny)?('shinyicons/34.dmi'):('icons/34.dmi')
			if("icons/35.dmi")return (shiny)?('shinyicons/35.dmi'):('icons/35.dmi')
			if("icons/36.dmi")return (shiny)?('shinyicons/36.dmi'):('icons/36.dmi')
			if("icons/37.dmi")return (shiny)?('shinyicons/37.dmi'):('icons/37.dmi')

	get_bicon(_bicon,shiny)
		switch(_bicon)
			if("iconsb/1.dmi")return (shiny)?('shinyiconsb/1.dmi'):('iconsb/1.dmi')
			if("iconsb/2.dmi")return (shiny)?('shinyiconsb/2.dmi'):('iconsb/2.dmi')
			if("iconsb/3.dmi")return (shiny)?('shinyiconsb/3.dmi'):('iconsb/3.dmi')
			if("iconsb/4.dmi")return (shiny)?('shinyiconsb/4.dmi'):('iconsb/4.dmi')
			if("iconsb/5.dmi")return (shiny)?('shinyiconsb/5.dmi'):('iconsb/5.dmi')
			if("iconsb/6.dmi")return (shiny)?('shinyiconsb/6.dmi'):('iconsb/6.dmi')
			if("iconsb/7.dmi")return (shiny)?('shinyiconsb/7.dmi'):('iconsb/7.dmi')
			if("iconsb/8.dmi")return (shiny)?('shinyiconsb/8.dmi'):('iconsb/8.dmi')
			if("iconsb/9.dmi")return (shiny)?('shinyiconsb/9.dmi'):('iconsb/9.dmi')
			if("iconsb/10.dmi")return (shiny)?('shinyiconsb/10.dmi'):('iconsb/10.dmi')
			if("iconsb/11.dmi")return (shiny)?('shinyiconsb/11.dmi'):('iconsb/11.dmi')
			if("iconsb/12.dmi")return (shiny)?('shinyiconsb/12.dmi'):('iconsb/12.dmi')
			if("iconsb/13.dmi")return (shiny)?('shinyiconsb/13.dmi'):('iconsb/13.dmi')
			if("iconsb/14.dmi")return (shiny)?('shinyiconsb/14.dmi'):('iconsb/14.dmi')
			if("iconsb/15.dmi")return (shiny)?('shinyiconsb/15.dmi'):('iconsb/15.dmi')
			if("iconsb/16.dmi")return (shiny)?('shinyiconsb/16.dmi'):('iconsb/16.dmi')
			if("iconsb/17.dmi")return (shiny)?('shinyiconsb/17.dmi'):('iconsb/17.dmi')
			if("iconsb/18.dmi")return (shiny)?('shinyiconsb/18.dmi'):('iconsb/18.dmi')
			if("iconsb/19.dmi")return (shiny)?('shinyiconsb/19.dmi'):('iconsb/19.dmi')
			if("iconsb/20.dmi")return (shiny)?('shinyiconsb/20.dmi'):('iconsb/20.dmi')
			if("iconsb/21.dmi")return (shiny)?('shinyiconsb/21.dmi'):('iconsb/21.dmi')
			if("iconsb/22.dmi")return (shiny)?('shinyiconsb/22.dmi'):('iconsb/22.dmi')
			if("iconsb/23.dmi")return (shiny)?('shinyiconsb/23.dmi'):('iconsb/23.dmi')
			if("iconsb/24.dmi")return (shiny)?('shinyiconsb/24.dmi'):('iconsb/24.dmi')
			if("iconsb/25.dmi")return (shiny)?('shinyiconsb/25.dmi'):('iconsb/25.dmi')

	get_picon(_bicon)
		switch(_bicon)
			if("iconsb/1.dmi")return 'picons/1.dmi'
			if("iconsb/2.dmi")return 'picons/2.dmi'
			if("iconsb/3.dmi")return 'picons/3.dmi'
			if("iconsb/4.dmi")return 'picons/4.dmi'
			if("iconsb/5.dmi")return 'picons/5.dmi'
			if("iconsb/6.dmi")return 'picons/6.dmi'
			if("iconsb/7.dmi")return 'picons/7.dmi'
			if("iconsb/8.dmi")return 'picons/8.dmi'
			if("iconsb/9.dmi")return 'picons/9.dmi'
			if("iconsb/10.dmi")return 'picons/10.dmi'
			if("iconsb/11.dmi")return 'picons/11.dmi'
			if("iconsb/12.dmi")return 'picons/12.dmi'
			if("iconsb/13.dmi")return 'picons/13.dmi'
			if("iconsb/14.dmi")return 'picons/14.dmi'
			if("iconsb/15.dmi")return 'picons/15.dmi'
			if("iconsb/16.dmi")return 'picons/16.dmi'
			if("iconsb/17.dmi")return 'picons/17.dmi'
			if("iconsb/18.dmi")return 'picons/18.dmi'
			if("iconsb/19.dmi")return 'picons/19.dmi'
			if("iconsb/20.dmi")return 'picons/20.dmi'
			if("iconsb/21.dmi")return 'picons/21.dmi'
			if("iconsb/22.dmi")return 'picons/22.dmi'
			if("iconsb/23.dmi")return 'picons/23.dmi'
			if("iconsb/24.dmi")return 'picons/24.dmi'
			if("iconsb/25.dmi")return 'picons/25.dmi'

	get_catch_rate(_type,mob/pokemon/E,mob/pokemon/P)
		switch(_type)
			if(/obj/ITEMS/pokeball)
				return E.rareness
			if(/obj/items/balls/greatball)
				return round(E.rareness*1.5)
			if(/obj/items/balls/ultraball)
				return E.rareness*2
			if(/obj/items/balls/masterball)
				return 512
			if(/obj/items/balls/heavyball)
				if(E.pname in list("SNORLAX","STEELIX"))
					return E.rareness + 30
				else if(E.pname in list("GOLEM", "ONIX", "GYARADOS", "LAPRAS", "DRAGONITE", "MANTINE", "LUGIA"))
					return E.rareness + 20
				else if(E.pname in list("ARCANINE","MACHAMP","GRAVELER","DEWGONG","CLOYSTER","EXEGGUTOR","RHYHORN","RHYDON","MEWTWO","FORRETRESS","SCIZOR","URSARING","KINGDRA","DONPHAN","RAIKOU","ENTEI","SUICUNE","PUPITAR","TYRANITAR","HO-OH"))
					return E.rareness
				else
					return E.rareness - 20

			if(/obj/items/balls/levelball)
				if(P.level > E.level)return E.rareness * 2
				if(P.level/2 > E.level)return E.rareness * 4
				if(P.level/4 > E.level)return E.rareness * 8

			if(/obj/items/balls/lureball)
				return E.rareness
			if(/obj/items/balls/friendball)
				return E.rareness
			if(/obj/items/balls/fastball)
				if(E.pname in list("MAGNEMITE","GRIMER","TANGELA","MR. MIME","EEVEE","PORYGON","DRATINI","DRAGONAIR","TOGETIC","UMBREON","UNOWN","SNUBBULL","HERACROSS"))
					return E.rareness * 4
				return E.rareness
			if(/obj/items/balls/moonball)
				if(E.stoneevo&MSTONE)return E.rareness * 4
				return E.rareness
			if(/obj/items/balls/loveball)
				if((P.gender == E.gender) || (E.gender == NEUTER || P.gender == NEUTER))
					return E.rareness
				else
					//Bah, this is complicated
					return E.rareness
			if(/obj/items/balls/parkball)
				return round(E.rareness*1.5)

	draw_text(x,y,px,py,_text,layer,width=10,font)
		var/iwidth = width
		var/list/tlist = list()
		for(var/i=1;i<=length(_text);i++)
			var/shift = 0
			var/let = copytext(_text,i,i+1)
			//Little
			if(width == 10)
				if(let == "T" || let == "Y" || let == "I")width = 8
				if(let == "i")width = 8
				if(let == "~")width = 16
			//Big
			if(width == 12)
				if(let == "i")width = 8
				if(let == "k" || let == "s" || let == "n" || let == "r" || let == "t" || let == "l" || let == "(" || let == ")")width = 10
			//Big
				if(let == "y" || let == "g" || let == "q" || let == "p")shift = -2
				if(let == "(" || let == ")")shift = -4

				if(let == "~")width = 20
			tlist += new/obj/letter(null,x,y,px,py+shift,let,layer,font)
			if(px + width >= 127)
				px = (px + width) - 127 - 1
				x += 4
			else
				px += width
			width = iwidth
		return tlist

	draw_text_back(x,y,px,py,_text,layer,width=10,font)
		var/list/tlist = list()
		var/iwidth = width
		for(var/i=length(_text);i>=1;i--)
			width = iwidth
			tlist += new/obj/letter(null,x,y,px,py,copytext(_text,i,i+1),layer,font)
			if(i-1)
				var/let = copytext(_text,i-1,i)
				if(let=="~")width = 16
				if(width == 12)
					if(let == "{")width = 20
			if(px - width <= -127)
				px = (px - width) + 127 + 1
				x -= 4
			else
				px -= width
		return tlist

	get_resist_type(_type)
		switch(_type)
			if(NORMAL,FIGHTING)
				return GHOST
			if(WATER)
				return pick(WATER,GRASS,DRAGON)
			if(FIRE)
				return pick(FIRE,WATER,ROCK,DRAGON)
			if(GRASS)
				return pick(FIRE,GRASS,POISON,FLYING,BUG,DRAGON,STEEL)
			if(ELECTRIC)
				return GROUND
			if(PSYCHIC)
				return DARK
			if(GHOST)
				return NORMAL
			if(BUG)
				return pick(FIRE,FIGHTING,POISON,FLYING,GHOST,STEEL)
			if(DARK)
				return pick(FIGHTING,DARK,STEEL)
			if(STEEL)
				return pick(FIRE,WATER,STEEL,ELECTRIC)
			if(DRAGON,POISON)
				return STEEL
			if(ROCK)
				return pick(FIGHTING,GROUND,STEEL,ROCK)
			if(GROUND)
				return FLYING
			if(ICE)
				return pick(FIRE,WATER,ICE,STEEL)
			if(FLYING)
				return pick(ELECTRIC,ROCK,STEEL)

	get_nextlev_exp(rate,lev)
		var/exp = 1
		var/cubelev = lev**3
		switch(rate)
			if("Fast")
				exp = 0.8*cubelev
			if("Med")
				exp = cubelev
			if("Slow")
				exp = 1.25*cubelev
			if("Para")
				exp = 1.2*cubelev - 15*(lev*lev) + 100*lev - 140

		return round(exp)

	get_type_text(_type)
		var/list/types = list("NORMAL","FIGHTING","FLYING","POISON","GROUND","ROCK","BUG","GHOST","STEEL",\
								"FIRE","WATER","GRASS","ELECTRIC","PSYCHIC","ICE","DRAGON","DARK","???")

		return types[_type]

	get_type_matchup(attack_type,defend_type)
		if(!defend_type)return 1
		return type_matchup[attack_type][defend_type]

	set_type_matchups()
		//Fill with a default of 1 for no type advantage/disadvantage
		for(var/i = 1;i <= 17;i++)
			for(var/j = 1;j <= 17;j++)
				type_matchup[i][j] = 1

		type_matchup[NORMAL][GHOST] = 0
		type_matchup[NORMAL][ROCK] = 0.5
		type_matchup[NORMAL][STEEL] = 0.5

		type_matchup[WATER][FIRE] = 2
		type_matchup[WATER][ROCK] = 2
		type_matchup[WATER][GROUND] = 2
		type_matchup[WATER][WATER] = 0.5
		type_matchup[WATER][GRASS] = 0.5
		type_matchup[WATER][DRAGON] = 0.5

		type_matchup[FIRE][BUG] = 2
		type_matchup[FIRE][GRASS] = 2
		type_matchup[FIRE][STEEL] = 2
		type_matchup[FIRE][ICE] = 2
		type_matchup[FIRE][FIRE] = 0.5
		type_matchup[FIRE][WATER] = 0.5
		type_matchup[FIRE][ROCK] = 0.5
		type_matchup[FIRE][DRAGON] = 0.5

		type_matchup[GRASS][WATER] = 2
		type_matchup[GRASS][ROCK] = 2
		type_matchup[GRASS][GROUND] = 2
		type_matchup[GRASS][FIRE] = 0.5
		type_matchup[GRASS][GRASS] = 0.5
		type_matchup[GRASS][POISON] = 0.5
		type_matchup[GRASS][FLYING] = 0.5
		type_matchup[GRASS][BUG] = 0.5
		type_matchup[GRASS][DRAGON] = 0.5
		type_matchup[GRASS][STEEL] = 0.5

		type_matchup[ELECTRIC][WATER] = 2
		type_matchup[ELECTRIC][FLYING] = 2
		type_matchup[ELECTRIC][GRASS] = 0.5
		type_matchup[ELECTRIC][ELECTRIC] = 0.5
		type_matchup[ELECTRIC][GROUND] = 0
		type_matchup[ELECTRIC][DRAGON] = 0.5

		type_matchup[PSYCHIC][FIGHTING] = 2
		type_matchup[PSYCHIC][POISON] = 2
		type_matchup[PSYCHIC][PSYCHIC] = 0.5
		type_matchup[PSYCHIC][DARK] = 0
		type_matchup[PSYCHIC][STEEL] = 0.5

		type_matchup[GHOST][PSYCHIC] = 2
		type_matchup[GHOST][GHOST] = 2
		type_matchup[GHOST][NORMAL] = 0
		type_matchup[GHOST][DARK] = 0.5
		type_matchup[GHOST][STEEL] = 0.5

		type_matchup[FIGHTING][NORMAL] = 2
		type_matchup[FIGHTING][DARK] = 2
		type_matchup[FIGHTING][STEEL] = 2
		type_matchup[FIGHTING][ROCK] = 2
		type_matchup[FIGHTING][ICE] = 2
		type_matchup[FIGHTING][POISON] = 0.5
		type_matchup[FIGHTING][FLYING] = 0.5
		type_matchup[FIGHTING][PSYCHIC] = 0.5
		type_matchup[FIGHTING][BUG] = 0.5
		type_matchup[FIGHTING][GHOST] = 0

		type_matchup[BUG][GRASS] = 2
		type_matchup[BUG][PSYCHIC] = 2
		type_matchup[BUG][DARK] = 2
		type_matchup[BUG][FIRE] = 0.5
		type_matchup[BUG][FIGHTING] = 0.5
		type_matchup[BUG][POISON] = 0.5
		type_matchup[BUG][FLYING] = 0.5
		type_matchup[BUG][GHOST] = 0.5
		type_matchup[BUG][STEEL] = 0.5

		type_matchup[DARK][PSYCHIC] = 2
		type_matchup[DARK][GHOST] = 2
		type_matchup[DARK][FIGHTING] = 0.5
		type_matchup[DARK][DARK] = 0.5
		type_matchup[DARK][STEEL] = 0.5

		type_matchup[STEEL][ROCK] = 2
		type_matchup[STEEL][ICE] = 2
		type_matchup[STEEL][FIRE] = 0.5
		type_matchup[STEEL][WATER] = 0.5
		type_matchup[STEEL][ELECTRIC] = 0.5
		type_matchup[STEEL][STEEL] = 0.5

		type_matchup[DRAGON][DRAGON] = 2
		type_matchup[DRAGON][STEEL] = 0.5

		type_matchup[POISON][GRASS] = 2
		type_matchup[POISON][POISON] = 0.5
		type_matchup[POISON][GROUND] = 0.5
		type_matchup[POISON][ROCK] = 0.5
		type_matchup[POISON][GHOST] = 0.5
		type_matchup[POISON][STEEL] = 0

		type_matchup[ROCK][FIRE] = 2
		type_matchup[ROCK][BUG] = 2
		type_matchup[ROCK][ICE] = 2
		type_matchup[ROCK][FLYING] = 2
		type_matchup[ROCK][FIGHTING] = 0.5
		type_matchup[ROCK][GROUND] = 0.5
		type_matchup[ROCK][STEEL] = 0.5

		type_matchup[GROUND][FIRE] = 2
		type_matchup[GROUND][ELECTRIC] = 2
		type_matchup[GROUND][STEEL] = 2
		type_matchup[GROUND][POISON] = 2
		type_matchup[GROUND][ROCK] = 2
		type_matchup[GROUND][GRASS] = 0.5
		type_matchup[GROUND][FLYING] = 0
		type_matchup[GROUND][BUG] = 0.5

		type_matchup[ICE][GRASS] = 2
		type_matchup[ICE][DRAGON] = 2
		type_matchup[ICE][GROUND] = 2
		type_matchup[ICE][FLYING] = 2
		type_matchup[ICE][FIRE] = 0.5
		type_matchup[ICE][WATER] = 0.5
		type_matchup[ICE][ICE] = 0.5
		type_matchup[ICE][STEEL] = 0.5

		type_matchup[FLYING][GRASS] = 2
		type_matchup[FLYING][BUG] = 2
		type_matchup[FLYING][FIGHTING] = 2
		type_matchup[FLYING][ELECTRIC] = 0.5
		type_matchup[FLYING][ROCK] = 0.5
		type_matchup[FLYING][STEEL] = 0.5