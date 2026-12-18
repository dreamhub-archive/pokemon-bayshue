var/const
	FSTONE = 1
	TSTONE = 2
	WSTONE = 4
	LSTONE = 8
	MSTONE = 16
	SSTONE = 32
var/const
	POIS   = 1
	PARA   = 2
	SLEEP  = 4
	BURN   = 8
	FROZE  = 16

var/const
	CONF   = 1
	CHARM  = 2
	LEECH  = 4
	TOXIC  = 8

obj/substitute
	var
		HP
		status
		def
		sdef
		defmod
		sdefmod
		type1
		type2
		damage_taken

mob/pokemon
	name = "Pokemon Name Here Please"
	New()
		..()
	gender = PLURAL
	var
		tmp/list/stats = list()
		mob/player/trainer
		pname 	//Actual pokemon name, not nickname
		HP = 1
		MAX_HP = 1
		atk
		def
		satk
		sdef
		speed
		level
		accuracy = 100
		evade = 0
		list/start_moves = list()
		obj/attack/list/moves = list()
		list/learned_moves = list() //Associated with name and level
		list/egg_moves = list()

		rareness = 45

		status = 0//Poison, burn, etc. Bit flags?
		//sstatus is conf, leech, charm
		sstatus = 0

		//Random between 0 and 15;spec def and spec att are same
		HP_DV
		attack_DV
		defense_DV
		special_att_DV
		special_def_DV
		speed_DV

		//max of 255 and 510 overall!
		//Base stats are added to these
		HP_exp = 0
		attack_exp = 0
		defense_exp = 0
		spec_def_exp = 0
		spec_atk_exp = 0
		speed_exp = 0
		hp_used = 0
		atk_used = 0
		def_used = 0
		spec_used = 0
		spd_used = 0



		exp = 0
		id = 0
		ot

		//Actual pokemon number
		number

		//Other gender isn't saved
		pgender

		type1
		type2

		obj/items/held = null

		//Just a number telling which menu icon to use
		which_icon

		//The icon of the big picture
		//Which offset in the file
		//bicon
		bicon
		boff = 0
		pic_icon
		pic_offset

		//Fast, med, slow, parabolic
		growth

		stoneevo = 0

		//evolution
		evo
		//0 if not a level evo
		//Stone, trade evos, happiness
		//Some evo to
		evolevel = 0
		//Affects evolving, return, frustration
		happiness = 70
		//evotype
		//Level;happiness battle/rare candy
		evotype = "level"
		//Battle stat mods
		tmp/focus = 0
		tmp/strmod = 0
		tmp/defmod = 0
		tmp/aglmod = 0
		tmp/sdefmod = 0
		tmp/satkmod = 0
		tmp/emod = 0
		tmp/amod = 0

		tmp/mist = 0

		tmp/obj/substitute/sub
		//Only set if we had a sub and it broke
		tmp/subbroken = 0
		//Cleared after turn

		//Toggle on means we've been foresighted
		tmp/foresight = 0

		//Damage multplier for various damages in battle
		//Increases with Toxic
		tmp/dmult = 1
		//Cumulative?
		tmp/cum = 0

		//
		tmp/digging = 0

		tmp/flying = 0
		//Counter for encore
		tmp/encore = 0

		//Next attack won't miss, unless detect or protect is on
		tmp/lockedon = 0

		//If detect or some such is used
		tmp/detected = 0

		//endure is active

		tmp/endure = 0

		//future sight
		//Counter
		tmp/perish = 0

		tmp/transformed = 0

		//destiny bond
		//
		tmp/mob/pokemon/bond

		tmp/istr
		tmp/idef
		tmp/ispd
		tmp/isatk
		tmp/isdef
		tmp/itype
		tmp/list/imoves = list()
		tmp/ioff
		tmp/iicon

		//Opponent toggles this...
		tmp/meanlook = 0
		tmp/imprison = 0

		tmp/wrapped = 0

		//For hyper beam
		tmp/recharge = 0

		tmp/biding = 0

		//
		tmp/cursed = 0

		tmp/obj/attack/movestore
		tmp/movepos = 0

		//lose 1/4 HP while sleeping
		tmp/nightmare = 0

		//sleeper
		tmp/slpcount = 0

		//Confusion counter
		tmp/concount = 0

		//For a metronome move that might be rollout, or some such that spans multiple turns
		//Deleted when done with
		//obj/attack/metr_move

		itype1
		itype2

		tmp/charged

		tmp/grudge = 0

		//Water sport and mud sport
		tmp/muddy = 0

		tmp/wet = 0

		tmp/ingrain = 0

		tmp/sleuth = 0

		tmp/taunting = 0

		tmp/istore

		tmp/yawn

		ability
		tmp/iability
		lowevo

		//For truant
		tmp/turn_in

		shiny = 0

		//Need a proc that returns the necessary info
		personality


	proc
		pers()return pick("Hardy","Lonely","Brave","Adamant","Naughty","Bold","Docile","Relaxed","Impish","Lax","Timid","Hasty","Serious","Jolly","Naive","Modest","Mild","Quiet","Bashful","Rash","Calm","Gentle","Sassy","Careful","Quirky")
		effort()return (HP_exp+attack_exp+defense_exp+speed_exp+spec_atk_exp+spec_def_exp)
		shiny()return prob(100/8192)
		learn_move(client/C,obj/attack/A,obj/items/I)
			if(moves.len < 4)
				moves += A
				C.pack.draw_give_text(C,"[name] learned*[A.name]!")
				C.screen.Add(C.pack.text_window,C.pack.text_window_text)
				if(I && istype(I,/obj/items/tms/tm))
					I.dec_item(C,I)
				sleep(50)
			else
				C.pack.draw_give_text(C,"Delete a move and*get [A.name]?")
				C.screen.Add(C.pack.text_window,C.pack.text_window_text)
				//Add yes/no
				var/list/states = icon_states('yesno.dmi')

				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))
					C.pkmn.yes_no += new/obj/yesnob(null,_x+11,_y+8,16,1,state)
				C.screen += C.pkmn.yes_no
				C.noscroll = 0
				C.noinput = 0
				C.pkmn.yncurs = new(null,12,5,16,12)
				C.pkmn.yncurs._move = A
				C.pkmn.yncurs.P = src
				C.screen += C.pkmn.yncurs
				//We'll have to see about new moves even after handling this
				//We're going to prompt for move deletion
				//Need to see if we've learned the move...
				while(C.pkmn.yncurs)
					//Just wait until we've handled everything
					sleep(2)
				if(I && C.pack.curs.learned_move && !istype(I,/obj/items/tms/hm))
					I.dec_item(C,I)
				sleep(30)


		compute_stats()
			var/oldp = HP/MAX_HP
			var/bonus

			bonus = round(HP_exp/4)
			if(pname != "SHEDINJA")
				MAX_HP = round((get_info(src.level,"baseHP") * 2 + HP_DV + bonus) * level/100 + 10 + level)
			else
				MAX_HP = 1
			//Bonus is EV
			bonus = round(attack_exp/4)
			atk = round(((get_info(level,"baseatt") * 2 + attack_DV + bonus) * level/100 + 5)*p_factor(personality,"attack"))

			bonus = round(speed_exp/4)
			speed = round(((get_info(level,"basespd") * 2 + speed_DV + bonus) * level/100 + 5)*p_factor(personality,"speed"))

			bonus = round(defense_exp/4)
			def = round(((get_info(level,"basedef") * 2 + defense_DV + bonus) * level/100 + 5)*p_factor(personality,"defense"))

			bonus = round(spec_atk_exp/4)
			satk = round(((get_info(level,"basesatt") * 2 + special_att_DV + bonus) * level/100 + 5)*p_factor(personality,"sattack"))

			bonus = round(spec_def_exp/4)
			sdef = round(((get_info(level,"basesdef") * 2 + special_def_DV + bonus) * level/100 + 5)*p_factor(personality,"sdefense"))

			HP = (oldp==1)?(MAX_HP):(HP)

		level_up(client/C,ppos)
			compute_stats()
			if(C.battle)
				C.battle.draw_hp(src)
				C.battle.draw_level(src)
				C.battle.draw_exp_bar()
			C.pack.text_window.Cut()
		//	var/list/states2 = icon_states('biggertext.dmi')
		//	for(var/state in states2)
		//		var/pos = findtext(state,",")
		//		var/_x = text2num(copytext(state,1,pos))
		//		var/_y = text2num(copytext(state,pos+1))

			//	C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
			C.pack.draw_give_text(C,"[name] grew to*level [level]!")
			C.screen.Add(C.pack.text_window,C.pack.text_window_text)
			var/list/states = icon_states('dummy.dmi')
			var/list/_stats = list()
			var/list/stats = list()
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				stats += new/obj/statl(null,_x+7,_y+5,21,30,state)

			var/_x = 13
			var/_y = 13
			var/px = 24
			var/py = -6
			for(var/statn in _stats)
				stats += draw_text_back(_x,_y,px,py,"[statn]",MOB_LAYER+8)
				_y--
				py -= 16
			C.screen += stats

			sleep(50)
			var/_evo
			switch(evotype)
				if("level")
					if(evolevel && level >= evolevel)
						if(number == "236")
							//Tyrogue
							if(atk > def)evo = "hitmonlee"
							else if(atk < def)evo = "hitmonchan"
							else if(atk == def)evo = "hitmontop"
						C.screen -= stats
						stats.Cut()
						C.can_stop_evo = 1
						_evo = evolve(C,ppos)

				if("happy")
					if(happiness > 200)
						C.screen -= stats
						stats.Cut()
						C.can_stop_evo = 1
						_evo = evolve(C,ppos)

			if(!_evo)
				var/list/_moves = list()
				_moves = check_new_move()
				if(_moves.len)
					for(var/obj/attack/A in _moves)
						//See if we already know it
						if(!(locate(A.type) in moves))
							C.noscroll = 0
							C.noinput = 0
							learn_move(C,A)
							C.noscroll = 1
							C.noinput = 1


			var/mob/pokemon/P
			if(C.battle)
				P = C.battle.owner.pokemon[ppos]
			else if(C.pkmn)
				P = C.pkmn.owner.pokemon[ppos]





			if(P.happiness <= 99)
				P.happiness = min(P.happiness+5,255)
			else if(P.happiness >= 100 && P.happiness <= 199)
				P.happiness = min(P.happiness+3,255)
			else
				P.happiness = min(P.happiness+2,255)


			C.screen.Remove(stats,C.pack.text_window)
			stats.Cut()
			C.pack.text_window.Cut()

		//Returns a list of paths to create
		get_moves(_level)
			//This will get the list of moves
			//That will be used to construct the move listing
			var/_move = learned_moves["[_level]"]
			var/list/_return = list()
			if(!_move)return list()
			var/pos1 = findtext(_move,"*")
			if(!pos1)
				_return += _move
			else
				var/pos2 = findtext(_move,"*",pos1+1)
				var/_move1 = copytext(_move,1,pos1)
				var/_move2 = copytext(_move,pos1+1,pos2)
				_return.Add(_move1,_move2)
				if(pos2)
					//Three new moves
					var/_move3 = copytext(_move,pos2+1)
					_return += _move3

			return _return

		//Returns a list with ACTUAL moves
		check_new_move()
			//This will return a list of moves
			//Some learn multiple moves at a level
			var/_move = learned_moves["[level]"]
			var/list/_return = list()
			if(!_move)return list()
			var/pos1 = findtext(_move,"*")
			if(!pos1)
				_return += new _move
			else
				var/pos2 = findtext(_move,"*",pos1+1)
				var/_move1 = copytext(_move,1,pos1)
				var/_move2 = copytext(_move,pos1+1,pos2)
				_return.Add(new _move1,new _move2)
				if(pos2)
					//Three new moves
					var/_move3 = copytext(_move,pos2+1)
					_return += new _move3

			return _return

		exchange_stats(mob/pokemon/old)
			//ability = old.ability
			personality = old.personality
			held = old.held
			HP_exp = old.HP_exp
			attack_exp = old.attack_exp
			defense_exp = old.defense_exp
			spec_atk_exp = old.spec_atk_exp
			spec_def_exp = old.spec_def_exp
			speed_exp = old.speed_exp
			hp_used = old.hp_used
			atk_used = old.atk_used
			def_used = old.def_used
			spec_used = old.spec_used
			spd_used = old.spd_used
			status = old.status
			HP_DV = old.HP_DV
			attack_DV = old.attack_DV
			defense_DV = old.defense_DV
			special_att_DV = old.special_att_DV
			special_def_DV = old.special_def_DV
			speed_DV = old.speed_DV
			happiness = old.happiness
			compute_stats()

			exp = old.exp
			id = old.id
			ot = old.ot

			if(!type1)
				type1 = old.type1
			if(!type2)
				type2 = old.type2
			if(!growth)
				growth = old.growth

		evolve(client/C,ppos)
			var/obj/list/backing = list()
			var/obj/list/P1 = list()
			var/obj/list/P2 = list()
			var/mob/pokemon/P = set_pokemon(evo,level)
			if(shiny)P.shiny = 1
			P.moves.Cut()
			C.pack.draw_give_text(C,"What? [name]*is evolving!")
			if(!C.pack.text_window.len)
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+10)
				C.screen.Add(C.pack.text_window)
			var/_icon1 = get_icon(pic_icon,shiny)
			var/_icon2 = get_icon(P.pic_icon,P.shiny)
			for(var/y=0;y<=5;y++)
				for(var/x=0;x<=5;x++)
					P1 += new/obj/pkmnpicture(null,x+5,y+8,16,8,"[x+pic_offset],[y]",_icon1)
					P2 += new/obj/pkmnpicture(null,x+5,y+8,16,8,"[x+P.pic_offset],[y]",_icon2)

			for(var/_y=0;_y<=13;_y++)
				for(var/_x=0;_x<=14;_x++)
					backing += new/obj/evoback(null,_x,_y,"")


			C.screen += backing

			for(var/i=1;i<=6;i++)
				C.screen += P1
				if(C.evostop)
					C.evostop = 0
					C.pack.draw_give_text(C,"Huh? [name]*stopped evolving!")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					sleep(20)
					var/list/_moves = check_new_move()
					if(moves.len)
						for(var/obj/attack/A in _moves)
							if(!(locate(A.type) in moves))
								learn_move(C,A)
					C.screen -= backing
					C.screen -= P1
					P1.Cut()
					P2.Cut()
					backing.Cut()
					del P
					C.screen -= C.pack.text_window
					return 16
				sleep(5)
				C.screen -= P1
				C.screen += P2
				sleep(5)
				C.screen -= P2
			C.screen += P2
			P.moves = moves.Copy()
			var/mob/player/Pl = C.mob
			var/mob/pokemon/Pok = Pl.pokemon[ppos]
			P.exchange_stats(Pok)
			Pl.pokemon += P
			Pl.pokemon.Swap(ppos,Pl.pokemon.len)
			Pl.pokemon.Cut(Pl.pokemon.len)
			C.pack.draw_give_text(C,"Congratulations!*Your [name]")
			C.screen.Add(C.pack.text_window,C.pack.text_window_text)

			sleep(20)
			C.pack.draw_give_text(C,"evolved into*[P.name]!")
			C.screen.Add(C.pack.text_window,C.pack.text_window_text)
			sleep(20)
			C.screen -= P2
			var/list/_moves = P.check_new_move()
			sleep(50)
			if(_moves.len)
				for(var/obj/attack/A in _moves)
					if(!(locate(A.type) in P.moves))
						P.learn_move(C,A)
			if(P.number == "291")
				//We have Ninjask, see if there's room for Shedinja
				if(C.battle)
					if(C.battle.owner.pokemon.len != 6)
						var/mob/pokemon/S = set_pokemon("shedinja",P.level)
						S.moves.Cut()
						for(var/obj/attack/A in moves)
							S.moves += new A.type
						S.exchange_stats(P)
						_moves = list()
						_moves = S.check_new_move()
						if(_moves.len)
							for(var/obj/attack/A in _moves)
								//See if we already know it
								if(!(locate(A.type) in moves))
									C.noscroll = 0
									C.noinput = 0
									S.learn_move(C,A)
									C.noscroll = 1
									C.noinput = 1

						C.battle.owner.pokemon += S
				else if(C.pkmn)
					if(C.pkmn.owner.pokemon.len != 6)
						var/mob/pokemon/S = set_pokemon("shedinja",P.level)
						S.moves.Cut()
						for(var/obj/attack/A in moves)
							S.moves += new A.type
						S.exchange_stats(P)
						_moves = list()
						_moves = S.check_new_move()
						if(_moves.len)
							for(var/obj/attack/A in _moves)
								//See if we already know it
								if(!(locate(A.type) in moves))
									C.noscroll = 0
									C.noinput = 0
									S.learn_move(C,A)
									C.noscroll = 1
									C.noinput = 1

						C.pkmn.owner.pokemon += S

			C.screen -= backing
			P1.Cut()
			P2.Cut()
			backing.Cut()
			C.screen -= C.pack.text_window
			if(C.battle)
				if(src == C.battle.P)
					C.battle.P = P
					C.battle.draw_player_pic()
					C.battle.draw_player_name()
					C.battle.draw_player_hp()
			src = null
			del Pok

			return 1





obj
	evoback
		icon = 'moveback.dmi'
		icon_state = "1,1"
		layer = MOB_LAYER+7
		New(loc,_x,_y,is,_layer)
			..()
			icon_state = is
			screen_loc = "[_x+1],[_y+1]"
			if(_layer)layer = _layer