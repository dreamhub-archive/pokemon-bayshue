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

//Not sure how it picks a random team;I guess it should have certain types of pokemon.

/*
mob/verb/count_poke()
	var/count
	for(var/mob/pokemon/P)
		count++
	world << "Number of poke = [count]"*/

/*mob/verb/add_new_party()
	var/mob/player/P = src
	P.pokemon.Cut()
	P.pokemon += set_pokemon("plusle",100)
	P.pokemon += set_pokemon("dodrio",100)
	P.pokemon += set_pokemon("gyarados",100)
	P.pokemon += set_pokemon("ninjask",100)
	P.pokemon += set_pokemon("sceptile",100)
	P.pokemon += set_pokemon("slaking",100)
	for(var/mob/pokemon/N in P.pokemon)
		N.trainer = P
		N.id = P.id*/
	/*var/mob/pokemon/M = P.pokemon[1]
	M.gender = FEMALE
	M.moves.Cut()
	M.moves += newlist(/obj/attack/solarbeam,/obj/attack/growth,/obj/attack/roar,/obj/attack/toxic)
	var/mob/pokemon/F = P.pokemon[2]
	F.gender = MALE
	F.moves.Cut()
	F.moves += newlist(/obj/attack/petal_dance,/obj/attack/hidden_power,/obj/attack/growth,/obj/attack/solarbeam)
	*/
//mob/player/verb/bstart()
//	set name = "Start a battle"
//	if(client.battle)return
//	if(client.pkmn.active)return
//	if(client.quests.mainc)return
	//Need random team here as well
//	var/list/L = random_team(1)
//	for(var/mob/pokemon/X in L)
//		X.id = "99999"
	/*pokemon.Cut()
	pokemon = random_team()
	for(var/mob/pokemon/N in pokemon)
		N.trainer = src
		N.id = id*/
//	client.battle = new(src)
//	client.battle.start(L)
//	client.battle.payout = 5000

//pvpbattlehandler
battlehandler
	var/mob/player/owner
	var/client/C
	var/obj/list
		yesno = list()
		screen_stuff = list()
		minfo = list()
		mbacking = list()
		boptions = list()
		backing = list()
		pstat = list()
		estat = list()
		ehp = list()
		php = list()
		pexp = list()
		phpbar = list()
		elev = list()
		plev = list()
		balls = list()
		ename = list()
		pname = list()
		epic = list()
		ppic = list()
		swoosh = list()
		oswitch = list()
		isub = list()
	var/obj/byesnocurs/yncurs
	//Those who fought in this battle

	//tpokemon are the oppoent trainer's pokemon
	//Use for PvP
	var/mob/pokemon/list/tpokemon = list()
	var/mob/pokemon/list/partic = list()
	var/obj/itemcurs/icurs
	var/obj/swcurs/scurs
	var/obj/optcurs/ocurs
	var/obj/movcurs/mcurs
	var/obj/textadv/tadv
	var/mob/pokemon/P
	var/mob/pokemon/E
	var/mob/pokemon/first
	var/obj/attack/pstrug = new/obj/attack/struggle
	var/obj/attack/estrug = new/obj/attack/struggle
	var/obj/attack/pmove
	var/obj/attack/emove
	var/obj/attack/lastemove
	var/obj/attack/lastpmove
	//Haze clears these;baton pass won't. Switching clears them
	//Stat mods
	//Turn number
	var/turn = 0
	//These will be counters
	var/sunny
	var/rainy
	var/sandstorm
	var/hail
	var/payout = 0



	var/ereflect
	var/preflect
	var/elscreen
	var/plscreen
	var/esafe = 0
	var/psafe = 0
	var/espikes
	var/pspikes
	var/ewish
	var/pwish
	var/efsight = 0
	var/mob/pokemon/efsightpow
	var/pfsight = 0
	var/mob/pokemon/pfsightpow = 0
	//For forced switch
	var/forced = 0
	var/yn = 0
	//PVP
	//This will definitely take some wrangling to work with the existing structure
	//Store who will do all the calcs, etc.
	//Just funnel output to the other player
	//And options as well
	//Otherwise, just don't do anything
	//Need a stripped down structure that only draws things

	//There's a TON of putput that needs to be funnelled to the other player
	//With the moves too...
	var/client/pvp

	//Move select stall
	//It'll be "attack","switch","item"
	var/PVP_option = null

	New(_own)
		..()
		owner = _own
		C = owner.client
		pmove = pstrug
		emove = estrug
	proc
		//check_status(mob/pokemon/A)
		get_yes_no()
			//Wild pokemon, we died
			if(yncurs.status == 1)
				if(yncurs.at_which == 1)
					//Switch
					C.screen -= C.pack.text_window_text
					C.screen -= yncurs
					C.pkmn.open()

					C.noscroll = 0
					C.noinput = 0
					if(yn)return
					yn = 1
					while(yn)sleep(2)
					//if(!canceled)
						//world << "zuh"
					process_turn()
					//turn_start()
				else
					C.screen -= yncurs
					C.screen -= yesno
					yesno.Cut()
					del yncurs
					if(prob(100))
						C.pack.draw_give_text(C,"Got away safely!")
						sleep(10)
						end_battle()
					else
						//canceled = 1
						C.pack.draw_give_text(C,"Can# escape!")
						sleep(10)
						C.screen -= C.pack.text_window_text
						forced = 1
						C.pkmn.open()

						C.noscroll = 0
						C.noinput = 0
						//if(forced)return
						while(forced)sleep(2)
						world <<"zuh2"
						turn_end()
						turn_start()
			else
				if(yncurs.at_which == 1)
					C.screen -= C.pack.text_window_text
					C.screen -= yncurs
					//C.screen -= yesno
					//del yncurs
					//yesno.Cut()
					//yn = 1
					C.pkmn.open()

					C.noscroll = 0
					C.noinput = 0

					//while(yn)sleep(2)

					//if(yncurs)
					//if(!canceled)
						//C.pack.draw_give_text(C,"Go! [E.name]!")
						//sleep(10)
						//world << "zuh3"
						//turn_start()
				else
					//canceled = 1
					//world << "hereddsd"
					PVP_option = null
					C.screen -= yncurs
					C.screen -= yesno
					yesno.Cut()
					del yncurs
					yn = 0
					sleep(10)
					C.screen -= C.pack.text_window_text
					//turn_start()


		reset_stats(mob/pokemon/A)
			if(A.transformed)
				A.atk = A.istr
				A.def = A.idef
				A.speed = A.ispd
				A.satk = A.isatk
				A.sdef = A.isdef
				A.type1 = A.itype
				A.type2 = null

				for(var/obj/attack/At in A.moves)
					del At
				A.moves.Cut()
				A.moves = A.imoves.Copy()
				A.imoves.Cut()

				A.boff = A.ioff
				A.bicon = A.iicon
			if(A.movestore && !A.transformed)
				A.moves.Cut(A.movepos,A.movepos+1)
				A.moves.Insert(A.movepos,A.movestore)
				A.movepos = 0
				A.movestore = null
			A.transformed = 0
			A.grudge = 0
			A.taunting = 0
			A.muddy = 0
			A.wet = 0
			A.ingrain = 0
			A.sleuth = 0
			A.strmod = 0
			A.defmod = 0
			A.aglmod = 0
			A.satkmod = 0
			A.sdefmod = 0
			A.emod = 0
			A.amod = 0
			A.yawn = 0
			A.dmult = 1
			A.cum = 0

			A.perish = 0
			A.endure = 0
			A.detected = 0
			A.lockedon = 0
			A.foresight = 0

			del A.sub
			A.subbroken = 0
			A.mist = 0
			A.meanlook = 0
			A.imprison = 0
			A.cursed = 0
			A.nightmare = 0
			A.concount = 0
			for(var/obj/attack/At in A.moves)
				At.reset()

			A.focus = 0

			A.sstatus = 0
			if(A.ability == "Natural Cure")A.status = 0
			A.type1 = A.itype1
			A.type2 = A.itype2

			A.charged = 0

			if(A.held)A.held.knockedoff = 0
			if(A.istore)
				del A.held
				A.held = new A.istore
				A.istore = null
			else
				A.held = null

			if(pmove)
				pmove.two_turn_timer = 0
				pmove.turn_counter = 0
				pmove.unbide = 0
			if(A in owner.pokemon)
				pmove = pstrug
				lastpmove = null
			else
				emove = estrug
				lastemove = null
			if(A.HP <= 0)
				A.status = 0
				A.slpcount = 0
			A.encore = 0
			A.flying = 0
			A.digging = 0
			A.recharge = 0
			A.ability = A.iability

		abil_check(obj/attack/A)
			switch(P.ability)
				if("Levitate")
					if(A._type == GROUND)return 0
				if("Water Absorb")
					if(A._type == WATER)return 0
				if("Flash Fire")
					if(A._type == FIRE)return 0
				if("Volt Absorb")
					if(A._type == ELECTRIC)return 0
			return 1
		enemy_move_check(obj/attack/A)
			switch(A.name)
				if("SNORE","SLEEP TALK")
					if(!(E.status&SLEEP))return 1
				if("DREAM EATER")
					if(!(P.status&SLEEP))return 1
			return 0

		select_move()
			var/obj/attack/list/possible_moves = list()
			var/obj/attack/list/usable_moves = list()
			for(var/obj/attack/A in E.moves)
				if(A.disabled)continue
				if(!A.PP || (A.PP < 2 && P.ability == "Pressure"))continue
				if(P.imprison && (locate(A.type) in P.moves))continue

				usable_moves += A
				possible_moves += A

			if(!possible_moves.len)
				//Need to use struggle
				return estrug
			else
				//Weed further
				for(var/obj/attack/A in possible_moves)
					if(P.taunting && !A.an_attack)
						possible_moves -= A
						continue
					if(enemy_move_check(A))
						possible_moves -= A
						continue
			//Add as a move we could do
			//Bad type matchup?
					if(A.power || A.an_attack)
						var/M = get_type_matchup(A._type,P.type1)*get_type_matchup(A._type,P.type2)
						if(!M || M < 1)
							possible_moves -= A
							continue
						if(M >= 2)
							if(!abil_check(A))
								possible_moves -= A
								continue

				if(!possible_moves.len)
					return pick(usable_moves)
				else
					for(var/obj/attack/A in possible_moves)
						if(!A.power)continue
						var/M = get_type_matchup(A._type,P.type1)*get_type_matchup(A._type,P.type2)
						if(M >= 2)
							return A

					return pick(usable_moves)



		get_enemy_move()
			//This will be dumb AI and wild pokemon
			//Need special AI for each gym leader, trainer, etc.
			//Need to check for taunt as well
			//Keep a list of moves they could use
			//Don't want to use anything that wouldn't do anything
			//When opponent is under a certain HP, just use an attack to finish them off
			//Filter by enough PP, imprison, disabled
			//Then choose from what is left
			if(E.recharge)return

			if(!emove)
				//Throw together actual moves that could be used
				emove = select_move()
				return
			//Solarbeam, skull bash, etc

			if(E.encore && emove.PP)return
			if(E.biding || emove.unbide)return
			if(emove.two_turn_timer)return
			//Rollout, etc.
			if(emove.turn_counter && (emove.name in list("UPROAR","ICE BALL","THRASH","OUTRAGE","PETAL DANCE","ROLLOUT")))
				return
			var/obj/attack/old_move = emove
			emove = null
			emove = select_move()

			if(old_move.name == "RAGE" && emove.name != "RAGE")
				E.strmod = max(E.strmod-pmove.usage,-6)
				old_move.usage = 0

			if(old_move.name == "FURY CUTTER" && emove.name != "FURY CUTTER")
				old_move.turn_counter = 0


		packoption()
			//Handles stuff
			//I think this handles the item used
			C.screen -= isub
			C.screen -= icurs
			isub.Cut()
			C.pack.curs.icon_state = "reditemcursor"

			//Just a cancel
			if(icurs.blim == 1 || icurs.at_which == 2)
				del icurs
				return
			del icurs
			var/obj/items/I = C.pack.displayed_items[C.pack.curs.at_which]
			if(istype(I,/obj/ITEMS) && E.id)
				del icurs
				C.pack.close_item_menu(C)

				C.screen += screen_stuff
				screen_stuff.Cut()
				C.screen.Remove(boptions,mbacking,minfo)
				minfo.Cut()
				del ocurs
				del mcurs
				C.noinput = 1
				C.noscroll = 1
				C.pack.draw_give_text(C,"The ball was*swatted away!")
				sleep(10)
				//first = P
				//get_enemy_move()
				//spawn()enemy_turn()
				return

			else if(istype(I,/obj/ITEMS) && !E.id)
				del icurs
				var/iname = I.name
				var/_type = I.type
				I.dec_item(C,I)
				C.pack.close_item_menu(C)

				C.screen += screen_stuff
				screen_stuff.Cut()
				C.screen.Remove(boptions,mbacking,minfo)
				minfo.Cut()
				del ocurs
				del mcurs
				C.noinput = 1
				C.noscroll = 1
				C.pack.draw_give_text(C,"[owner.name] used the*[iname]!")
				sleep(10)
				C.screen -= epic
				var/obj/ball/Ba = new
				C.screen += Ba
				sleep(10)
				var/A = E.HP
				if(A > 255)A = round(round(A/2)/2)
				var/B = E.MAX_HP
				if(B > 255)B = round(round(B/2)/2)
				var/C2 = get_catch_rate(_type,E,P)
				var/D = 0
				if((E.status&SLEEP) || (E.status&FROZE))D = 10
				else if((E.status&PARA) || (E.status&POIS) || (E.status&BURN))D = 5
				var/rnum = rand(0,255)
				var/N = (((1-A/B/2)*C2+D+1))///256 * 255
				var/caught = 0
				if(rnum <= N)caught = 1
				//world << A
				//world << B
				//world << C2
				//world << "Rand = [rnum]"
				//world << "Calc = [N]"
				sleep(10)
				if(caught)
					C.pack.draw_give_text(C,"Gotcha! [E.name] was caught!")
					sleep(10)
					add_to_party()
					C.screen -= Ba
					del Ba
					end_battle()
				else
					C.pack.draw_give_text(C,"Aww! It escaped!")
					C.screen -= Ba
					del Ba
					C.screen += epic
					sleep(10)
					//first = P
					//get_enemy_move()
					//spawn()enemy_turn()

				sleep(10)
				return

			C.pkmn.open()

		add_to_party()
			owner.dex[text2num(E.number)] = 1
			E.id = owner.id
			E.ot = owner.name
			E.exp = get_nextlev_exp(E.growth,E.level)
			owner.ownpoke += 1
			//If there's no room in the party, it'll go to the next box with space, if there's any space at all
			//Load from the save...
			if(owner.pokemon.len == 6)
				var/done = 0
				//This file will be created when they first make a player
				var/savefile/F = new("Save Files/[C.ckey]storage.sav")
				while(!done)
					var/boxnum = 1
					var/list/L = list()
					F["box[boxnum]"] >> L
					//Box is full
					if(L.len == 20)
						boxnum++
						//No full boxes
						if(boxnum == 21)
							C.pack.draw_give_text(C,"There were no full boxes left.*[E.name] was left behind.")

					else
						L += E
						C.pack.draw_give_text(C,"[E.name] was sent to Box[boxnum].")
						done = 1
						F["box[boxnum]"] << L
			else
				owner.pokemon.Add(E)

		packmenu()
			//Opens it
			var/obj/items/I = C.pack.displayed_items[C.pack.curs.at_which]
			if(istype(I,/obj/items/cancel))
				//Close the menu

				C.pack.close_item_menu(C)
				C.screen += screen_stuff
				screen_stuff.Cut()
				return

			var/list/states = icon_states(I.bmenu)

			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				isub += new/obj/imenu(null,_x+1,_y+6,0,-16,I.bmenu,state)

			C.screen += isub
			C.pack.curs.icon_state = C.pack.curs.icon_state + "outline"
			var/_y = (I.bmenu == 'quit.dmi')?(6):(7)
			var/py = 8
			if(_y == 7)py += 16
			icurs = new(null,1,_y,8,py)
			icurs.blim = (I.bmenu == 'quit.dmi')?(1):(2)

			C.screen += icurs

		swoption()
			//This is where a pokemon is switched
			//C.screen -= oswitch
			//C.screen -= scurs
			//oswitch.Cut()
			var/ppos = scurs.at_which
			//del scurs
			//C.pkmn.curs.icon_state = "blackitemcursor"
			switch(ppos)
				if(1)
					C.noscroll = 1
					C.noinput = 1
					var/mob/pokemon/togoto = owner.pokemon[C.pkmn.S.at_which]
					if(P == togoto)
						//C.screen += C.pack.text_window
						C.screen -= oswitch
						C.screen -= scurs
						screen_stuff += draw_text(1,1,16,20,"[P.name] is already out!",MOB_LAYER+4,12,'fonts/font3.dmi')
						C.screen += screen_stuff
						//C.pack.draw_give_text(C,"[P.name]*is already out!")
						sleep(10)
						C.screen -= screen_stuff
						screen_stuff.Cut()
						C.screen += oswitch
						C.screen += scurs
						C.noscroll = 0
						C.noinput = 0
					else if(!togoto.HP)
						C.screen -= oswitch
						C.screen -= scurs
						screen_stuff += draw_text(1,1,16,20,"There' no will to fight!",MOB_LAYER+4,12,'fonts/font3.dmi')
						C.screen += screen_stuff
						sleep(10)
						C.screen -= screen_stuff
						screen_stuff.Cut()
						C.screen += oswitch
						C.screen += scurs
						C.noscroll = 0
						C.noinput = 0
					else if(P.ingrain || (E.meanlook || P.wrapped))
						C.screen -= oswitch
						C.screen -= scurs
						screen_stuff += draw_text(1,1,16,20,"Can# escape!",MOB_LAYER+4,12,'fonts/font3.dmi')
						C.screen += screen_stuff
						sleep(10)
						C.screen -= screen_stuff
						screen_stuff.Cut()
						C.screen += oswitch
						C.screen += scurs
						C.noscroll = 0
						C.noinput = 0

					else if(E.ability == "Arena Trap" && (P.type1 != FLYING && P.type2 != FLYING && P.ability != "Levitate") && !forced && !yn)
						C.screen -= oswitch
						C.screen -= scurs
						screen_stuff += draw_text(1,1,16,20,"Arena Trap prevents escape!",MOB_LAYER+4,12,'fonts/font3.dmi')
						C.screen += screen_stuff
						sleep(10)
						C.screen -= screen_stuff
						screen_stuff.Cut()
						C.screen += oswitch
						C.screen += scurs
						C.noscroll = 0
						C.noinput = 0
					else if(E.ability == "Magnet Pull" && (P.type1 == STEEL || P.type2 == STEEL) && !forced && !yn)
						C.screen -= oswitch
						C.screen -= scurs
						screen_stuff += draw_text(1,1,16,20,"Magnet Pull prevents escape!",MOB_LAYER+4,12,'fonts/font3.dmi')
						C.screen += screen_stuff
						sleep(10)
						C.screen -= screen_stuff
						screen_stuff.Cut()
						C.screen += oswitch
						C.screen += scurs
						C.noscroll = 0
						C.noinput = 0
					else if(E.ability == "Shadow Tag" && !forced && !yn)
						C.screen -= oswitch
						C.screen -= scurs
						screen_stuff += draw_text(1,1,16,20,"Shadow Tag prevents escape!",MOB_LAYER+4,12,'fonts/font3.dmi')
						C.screen += screen_stuff
						sleep(10)
						C.screen -= screen_stuff
						screen_stuff.Cut()
						C.screen += oswitch
						C.screen += scurs
						C.noscroll = 0
						C.noinput = 0
					else
						/***********This is where the new pokemon is gotten********/
						//Need to get it when they maunally want a switch as their turn
						C.screen -= oswitch
						C.screen -= scurs
						oswitch.Cut()
						del scurs
						if(pvp)
							if(!forced)
								var/pos = C.pkmn.S.at_which
								C.pkmn.close()

								PVP_option = owner.pokemon[pos]
								C.screen.Remove(boptions,mbacking,minfo)
								minfo.Cut()
								//boptions.Cut()
								del ocurs
								del mcurs
								C.noinput = 1
								C.noscroll = 1
								//Need to remove the menu as well
								return
							/***********PVP SWITCH****************/
							var/pos = C.pkmn.S.at_which
							C.pkmn.close()

							C.screen.Remove(boptions,mbacking,minfo)
							minfo.Cut()
							del ocurs
							del mcurs
							C.noinput = 1
							C.noscroll = 1
							if(E.sstatus&CHARM)
								E.sstatus &= ~CHARM
							//If forced is 1 and P is alive, it's a baton pass switch
							if(forced && P.HP <= 0)
								reset_stats(P)

							C.screen -= yesno
							del yncurs
							yesno.Cut()
							C.pack.draw_give_text(C,"[P.name], that'*enough! Come back!")
							sleep(10)
							P = owner.pokemon[pos]
							if(!(P in partic))
								partic += P
							pvp.battle.E = P
							C.pack.draw_give_text(C,"Go! [P.name]!")
							P.turn_in = (!turn)?(pvp.battle.turn+1):(turn+1)
							sleep(10)
							draw_player_hp()
							draw_player_name()
							draw_exp_bar()
							draw_player_pic()
							draw_player_level()

							pvp.battle.draw_enemy_hp()
							pvp.battle.draw_enemy_name()
							pvp.battle.draw_enemy_pic()
							pvp.battle.draw_enemy_level()
							//Then it's the enemy's turn

							forced = 0
							//if(yn)
								//yn = 0
								//spawn()turn_start()
							yn = 0
							//world << "Done poke select"
							return
						else
							if(!forced && !yn)
								//world << "Not forced"
								var/pos = C.pkmn.S.at_which
								C.pkmn.close()

								PVP_option = owner.pokemon[pos]
								C.screen.Remove(boptions,mbacking,minfo)
								minfo.Cut()
								//boptions.Cut()
								del ocurs
								del mcurs
								C.noinput = 1
								C.noscroll = 1
								spawn()process_turn()
								return
							if(yn)
								//Yes/No option of switching
								//world << "Y/N switch!"
								var/pos = C.pkmn.S.at_which
								C.pkmn.close()

								PVP_option = owner.pokemon[pos]
								C.screen.Remove(boptions,mbacking,minfo)
								minfo.Cut()
								//boptions.Cut()
								del ocurs
								del mcurs
								C.screen -= yesno
								C.screen -= yncurs
								del yncurs
								C.noinput = 1
								C.noscroll = 1
								forced = 0
								yn = 0
								return
							if(forced)
								//world << "Forced switch"
								var/pos = C.pkmn.S.at_which
								C.pkmn.close()

								C.screen.Remove(boptions,mbacking,minfo)
								minfo.Cut()
								del ocurs
								del mcurs
								C.noinput = 1
								C.noscroll = 1

								if(E.sstatus&CHARM)
									E.sstatus &= ~CHARM
								if(forced && P.HP <= 0)
									reset_stats(P)

								C.screen -= yesno
								del yncurs
								yesno.Cut()
								C.pack.draw_give_text(C,"[P.name], that'*enough! Come back!")
								sleep(10)
								P = owner.pokemon[pos]
								if(!(P in partic))
									partic += P
								C.pack.draw_give_text(C,"Go! [P.name]!")
								sleep(10)
								draw_player_hp()
								draw_player_name()
								draw_exp_bar()
								draw_player_pic()
								draw_player_level()
								//Then it's the enemy's turn
								P.turn_in = turn+1


								forced = 0

								yn = 0





				if(2)
					C.statm.open()
				else
					C.screen -= oswitch
					oswitch.Cut()
					del scurs
			C.screen -= C.pack.text_window

		pkmnmenu()
			//Redo this one
			//Brings up menu with battle options
			/*if(C.pkmn.curs.at_which == owner.pokemon.len+1)
				if(!forced)
					C.pkmn.close()

					if(yn)
						C.screen += yncurs
						C.pack.draw_give_text(C,"Switch POK@MON?")
					return
			else*/
				//Bring up a new menu with switch, stats, cancel
				//Can't switch to one already out
				//Can't switch in a fainted one
				//Also reset a bunch of stuff when switching
			var/list/states = icon_states('battle/switch.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				oswitch += new/obj/switchb(null,_x+10,_y+1,2,2,state)

			C.screen += oswitch
			scurs = new(null,10,3,0,16)
			C.screen += scurs
			//C.pkmn.curs.icon_state = C.pkmn.curs.icon_state + "outline"
				/*var/pos = C.pkmn.curs.at_which
				C.pkmn.close()
				C.screen -= extra
				extra.Cut()
				P = owner.pokemon[pos]
				draw_player_hp()
				draw_player_name()
				draw_exp_bar()
				draw_player_pic()
				draw_player_level()*/

				//We need to see if the opponent will be using pursuit
				//If so we need to damage the switching PKMN
				//Also, if there are spikes, then we need to do that for the new one.
				//Spikes hit for 1/8 max HP, no effect on flying

				//C.statm.open()
		deathcheck(mob/pokemon/D)
			if(D == E)
				if(D.HP <= 0)
					C.screen.Remove(ehp,elev,ename,epic,estat)
					ehp.Cut()
					elev.Cut()
					ename.Cut()
					epic.Cut()
					estat.Cut()
					if(pvp)
						pvp.screen.Remove(pvp.battle.ppic,pvp.battle.php,pvp.battle.plev,pvp.battle.pname,pvp.battle.pexp,pvp.battle.pstat)
						pvp.battle.ppic.Cut()
						pvp.battle.php.Cut()
						pvp.battle.plev.Cut()
						pvp.battle.pname.Cut()
						pvp.battle.pexp.Cut()
						pvp.battle.pstat.Cut()
					P.meanlook = 0
					P.wrapped = 0
					E.wrapped = 0
					E.meanlook = 0
					if(E.sstatus&CHARM)
						E.sstatus &= ~CHARM
					if(P.sstatus&CHARM)
						P.sstatus &= ~CHARM
					C.pack.draw_give_text(C,"Enemy [D.name] fainted!")
					C.battle.PVP_draw_text("[D.name] fainted!")
					sleep(10)
					//Wild, so the battle is over
					if(E.bond)
						E.bond = null
						if(P.HP > 0)
							P.HP = 0
							C.pack.draw_give_text(C,"[P.name] dies*with [E.name]!")
							C.battle.PVP_draw_text("[P.name] dies*with [E.name]!")
							sleep(10)
							deathcheck(P)
					return 2

			else
				if(P.HP <= 0)
					P.meanlook = 0
					E.meanlook = 0
					P.wrapped = 0
					E.wrapped = 0
					if(E.sstatus&CHARM)
						E.sstatus &= ~CHARM
					if(P.sstatus&CHARM)
						P.sstatus &= ~CHARM
					C.pack.draw_give_text(C,"[P.name] fainted!")
					C.battle.PVP_draw_text("Enemy [P.name] fainted!")
					sleep(10)
					C.screen -= C.pack.text_window_text
					C.screen.Remove(ppic,php,plev,pname,pexp,pstat)
					ppic.Cut()
					php.Cut()
					plev.Cut()
					pname.Cut()
					pexp.Cut()
					pstat.Cut()
					if(pvp)
						pvp.screen.Remove(pvp.battle.ehp,pvp.battle.elev,pvp.battle.ename,pvp.battle.epic,pvp.battle.estat)
						pvp.battle.ehp.Cut()
						pvp.battle.elev.Cut()
						pvp.battle.ename.Cut()
						pvp.battle.epic.Cut()
						pvp.battle.estat.Cut()
					if(P.bond)
						P.bond = null
						if(E.HP > 0)
							E.HP = 0
							C.pack.draw_give_text(C,"[E.name] dies*with [P.name]!")
							C.battle.PVP_draw_text("[E.name] dies*with [P.name]!")
							sleep(10)
							deathcheck(E)
					return 1



		do_damage(mob/pokemon/A,mob/pokemon/D,damage,double,_stat,crit,M,modify)
			//_stat is 0 for physical and 1 for special
			//modify is whether or not damage is affected by something
			//Held items up damage as well
			//If we actually do damage...
			if(D == E)
				if(emove.name == "REVENGE" && first == A)
					emove.power *= 2

			else
				if(pmove.name == "REVENGE" && first == A)
					pmove.power *= 2
			//Rage attack upage
			A.foresight = 0
			damage *= double
			if(modify)
				if(_stat)
					if(D == E)
						if(elscreen)
							damage = round(damage*0.5)
					else
						if(plscreen)
							damage = round(damage*0.5)
				else
					if(D == E)
						if(ereflect)
							damage = round(damage*0.5)
					else
						if(preflect)
							damage = round(damage*0.5)
			//Thick fat check
			if(D.ability == "Thick Fat")
				var/obj/attack/move = (A==E)?(emove):(pmove)
				if(move._type == FIRE || move._type == ICE)damage = round(damage*0.5)
			//Check for the absorbs
			if(D.ability == "Volt Absorb")
				var/elec = 0
				if(D == E)
					elec = (pmove._type==ELECTRIC)
				else
					elec = (emove._type==ELECTRIC)
				if(elec)
					D.HP = min(D.HP+round(0.25*damage),D.MAX_HP)
					draw_hp(D)
					PVP_draw_hp(D)
					C.pack.draw_give_text(C,"[D.name] absorbed the attack!")
					C.battle.PVP_draw_text("[D.name] absorbed the attack!")
					sleep(10)
					return
			if(D.ability == "Water Absorb")
				var/water = 0
				if(D == E)
					water = (pmove._type==WATER)
				else
					water = (emove._type==WATER)
				if(water)
					D.HP = min(D.HP+round(0.25*damage),D.MAX_HP)
					draw_hp(D)
					PVP_draw_hp(D)
					C.pack.draw_give_text(C,"[D.name] absorbed the attack!")
					C.battle.PVP_draw_text("[D.name] absorbed the attack!")
					sleep(10)
					return
			if(D.ability == "Flash Fire")
				if((D == E && pmove._type == FIRE) || (D == P && emove._type == FIRE))
					D.charged = 2
					C.pack.draw_give_text(C,"[D.name] absorbed the attack*and powered up!")
					C.battle.PVP_draw_text("[D.name] absorbed the attack*and powered up")
					sleep(10)
					return
			//Store the damage
			if(D.biding)
				if(D == E)
					emove.damage_taken += damage
				else
					pmove.damage_taken += damage
			if(D == E)
				if(emove.name == "COUNTER")
					if(!(pmove._type in list(GRASS,FIRE,WATER,PSYCHIC,ELECTRIC,DRAGON,DARK,ICE)) && pmove.name != "BIDE")
						emove.damage_taken = damage

				else if(emove.name == "MIRROR COAT")
					if(pmove._type in list(GRASS,FIRE,WATER,PSYCHIC,ELECTRIC,DRAGON,DARK,ICE))
						emove.damage_taken = damage
			else
				if(pmove.name == "COUNTER")
					if(!(emove._type in list(GRASS,FIRE,WATER,PSYCHIC,ELECTRIC,DRAGON,DARK,ICE)) && emove.name != "BIDE")
						pmove.damage_taken = damage

				else if(pmove.name == "MIRROR COAT")
					if(emove._type in list(GRASS,FIRE,WATER,PSYCHIC,ELECTRIC,DRAGON,DARK,ICE))
						pmove.damage_taken = damage
			if(D.sub)

				C.pack.draw_give_text(C,"The SUBSTITUTE took the hit!")
				C.battle.PVP_draw_text("The SUBSTITUTE took the hit!")
				D.sub.HP -= damage
				if(D.sub.HP <= 0)D.subbroken = 1
				sleep(10)
			else
				if(D.endure)
					if(D.HP - damage <= 0)
						C.pack.draw_give_text(C,"[D.name] ENDURED the hit!")
						C.battle.PVP_draw_text("[D.name] ENDURED the hit!")
					D.HP = max(D.HP-damage,1)
					draw_hp(D)
					PVP_draw_hp(D)
					sleep(10)
				else
					D.HP = max(D.HP-damage,0)
					draw_hp(D)
					PVP_draw_hp(D)
					if(D == E)
						if(emove && emove.name == "FOCUS PUNCH")emove.flinch = 1
					else
						if(pmove && pmove.name == "FOCUS PUNCH")pmove.flinch = 1
			if(crit)
				C.pack.draw_give_text(C,"A critical hit!")
				C.battle.PVP_draw_text("A critical hit!")
				sleep(10)
			if(M >= 2)
				C.pack.draw_give_text(C,"It' super effective!")
				C.battle.PVP_draw_text("It' super effective!")
			else if(M < 1)
				C.pack.draw_give_text(C,"It' not very effective...")
				C.battle.PVP_draw_text("It' not very effective...")

			if(D.subbroken)
				sleep(10)
				if(D == E)
					C.pack.draw_give_text(C,"Enemy [D.name]' SUBSTITUTE broke!")
					C.battle.PVP_draw_text("[D.name]' SUBSTITUTE broke!")
				else
					C.pack.draw_give_text(C,"[D.name]' SUBSTITUTE broke!")
					C.battle.PVP_draw_text("Enemy [D.name]' SUBSTITUTE broke!")

				del D.sub

			if(D.HP > 0)
				if(D == E)
					if(lastemove && lastemove.name == "RAGE" && lastemove.usage != 3)
						lastemove.usage++
						D.strmod = min(A.strmod+1,6)
						sleep(10)
						C.pack.draw_give_text(C,"Enemy [D.name]' RAGE is building!")
						C.battle.PVP_draw_text("[D.name]' RAGE is building!")

				else
					if(lastpmove && lastpmove.name == "RAGE" && lastpmove.usage != 3)
						lastpmove.usage++
						D.strmod = min(A.strmod+1,6)
						sleep(10)
						C.pack.draw_give_text(C,"[D.name]' RAGE is building!")
						C.battle.PVP_draw_text("Enemy [D.name]' RAGE is building!")

				if(D.ability == "Color Change")
					var/_type = (A == E)?(emove._type):(pmove._type)
					if(D.type1 != _type)
						D.type1 = _type
						D.type2 = null
						sleep(10)
						C.pack.draw_give_text(C,"[D.name]' type*is now [get_type_text(_type)]!")
						C.battle.PVP_draw_text("[D.name]' type*is now [get_type_text(_type)]!")


		damage(obj/attack/A,mob/pokemon/At,mob/pokemon/D,M,STAB,crit,_stat)
			//Held items up damage too
			//Not sure by how much
			//Reflect/Light screen as well
			var/dmg
			var/att
			var/def
			//Adjust for a substitute
			if(D.sub)
				def = min(round(D.sub.def*stat_mod["[D.sub.defmod]"]),999)
				if(_stat)
					def = min(round(D.sub.sdef*stat_mod["[D.sub.sdefmod]"]),999)
			else
				def = min(round(D.def*stat_mod["[D.defmod]"]),999)
				if(_stat)
					def = min(round(D.sdef*stat_mod["[D.sdefmod]"]),999)

			if(!_stat && D.ability == "Marvel Scale" && D.HP <= 1/3*At.MAX_HP)
				def = min(round(def*1.5),999)
			att = min(round(At.atk*stat_mod["[At.strmod]"]),999)
			if(At.status&BURN)att = round(att / 2)
			if(_stat)
				att = min(round(At.satk*stat_mod["[At.satkmod]"]),999)
			if(_stat && (At.ability == "Plus" || At.ability == "Minus"))
				if((At.ability == "Plus" && D.ability == "Minus") || (At.ability == "Minus" && D.ability == "Plus"))
					att = min(round(att*1.5),999)
			if(!_stat && (At.ability == "Huge Power" || At.ability == "Pure Power"))
				//If it's been skill swapped, don't do this
				//Trace is okay, though
				if((At.ability == At.iability) || (At.ability != At.iability && At.iability == "Trace"))
					att = min(att*2,999)
			if(!_stat && At.ability == "Guts" && (At.status&31))
				att = min(round(att*1.5),999)
			var/lev = At.level
			if(crit)lev *= 2
			var/mpow = A.power
			/**************Damage by half?*****/
			//It's around the same number, it seems to be of little consequence
			//I'll have to see
			if(A._type == ELECTRIC && (At.muddy || D.muddy))
				mpow = round(mpow/2)
			if(A._type == FIRE && (At.wet || D.wet))
				mpow = round(mpow/2)
			if((sunny && A._type == FIRE) || (rainy && A._type == WATER))
				mpow = round(mpow * 1.5)
			else if((sunny && A._type == WATER) || (rainy && A._type == FIRE))
				mpow = round(mpow * 0.5)
			//Overgrow and the others

			dmg = ((((2*lev/5+2)*att*mpow/def)/50)+2)*STAB*M*rand(85,100)/100
			switch(At.ability)
				if("Overgrow")
					if(At.HP <= 1/3*At.MAX_HP && A._type == GRASS)
						dmg *= 1.5
				if("Torrent")
					if(At.HP <= 1/3*At.MAX_HP && A._type == WATER)
						dmg *= 1.5
				if("Blaze")
					if(At.HP <= 1/3*At.MAX_HP && A._type == FIRE)
						dmg *= 1.5
				if("Swarm")
					if(At.HP <= 1/3*At.MAX_HP && A._type == BUG)
						dmg *= 1.5
				if("Hustle")
					dmg *= 1.5

			return round(dmg)

		dmg_mod(obj/attack/A,mob/pokemon/At,mob/pokemon/D)
			var/list/mods = list()
			mods += (At.type1==A._type||At.type2==A._type)?(1.5):(1)
			var/n = 0
			//Chansey
			if(At.number == "113")
				if(istype(At.held,/obj/items/items/lucky_punch))
					n = 2
			//Farfetch'd
			else if(At.number == "083")
				if(istype(At.held,/obj/items/items/stick))
					n = 2
			else
				if(istype(At.held,/obj/items/items/scope_lens))
					n++
			if(At.focus)n++
			n += A.inc_crit

			var/list/fact = list("0"=17,"1"=32,"2"=64,"3"=85,"4"=128)
			var/crit = (rand(0,255) < fact["[n]"])
			if(D.ability == "Shell Armor" || D.ability == "Battle Armor")crit = 0
			mods += crit

			return mods

		type_matchup(obj/attack/A,mob/pokemon/D,mob/pokemon/At)
			//Returns the type matchup
			var/M = get_type_matchup(A._type,D.type1)*get_type_matchup(A._type,D.type2)
			//No effect?
			if((At.foresight||At.sleuth) && (A._type == NORMAL || A._type == FIGHTING) && D.type1 == GHOST)
				M = 1
				if(At == E)
					C.pack.draw_give_text(C,"FORESIGHT let Enemy [At.name]*hit [D.name]!")
					C.battle.PVP_draw_text("FORESIGHT let [At.name] hit*Enemy [D.name]!")
				else
					C.pack.draw_give_text(C,"FORESIGHT let [At.name] hit*Enemy [D.name]!")
					C.battle.PVP_draw_text("FORESIGHT let Enemy [At.name]*hit [D.name]!")

				sleep(10)
			if(M && D.ability == "Wonder Guard")
				if(M < 2)M = 0
			if(!M)
				At.lockedon = 0
				D.detected = 0
				if(D == E)
					C.pack.draw_give_text(C,"It doesn# affect Enemy [D.name]!")
					C.battle.PVP_draw_text("It doesn# affect [D.name]!")
				else
					C.pack.draw_give_text(C,"It doesn# affect [D.name]!")
					C.battle.PVP_draw_text("It doesn# affect Enemy [D.name]!")
				sleep(20)
				C.screen -= C.pack.text_window_text
				C.pack.text_window_text.Cut()
				return 0
			else
				if(A._type == GROUND && D.ability == "Levitate")
					C.pack.draw_give_text(C,"Levitate prevents GROUND attacks!")
					C.battle.PVP_draw_text("Levitate prevents GROUND attacks!")
					sleep(20)
					return 0
			return M
			//Need accuracy modifier and evade modifier

		accuracy_check(obj/attack/A,mob/pokemon/At,mob/pokemon/D)
			var/acc
			var/oacc = A.accuracy
			if(At.ability == "Compundeyes")
				//+30%accuracy
				A.accuracy = round(A.accuracy*1.3)
			if(At.ability == "Hustle")
				A.accuracy = round(A.accuracy*0.8)
			if(At.foresight)
				acc = ((A.accuracy/100) * (At.accuracy/100))*100
			else
				var/oemod = D.emod
				if(D.ability == "Sand Veil" && sandstorm)
					D.emod++
				acc = ((A.accuracy/100) * (At.accuracy*acc_mod["[At.amod]"]/100) * (evd_mod["[D.emod]"]))*100
				//world << "[A.name] accuracy = [acc]"
				D.emod = oemod
			A.accuracy = oacc
			if(D.detected)
				acc = 0
				if(D == E)
					C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
					C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")
				else
					C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
					C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
				sleep(5)

			if(At.lockedon && !D.detected)
				acc = 100

			if(D.flying || D.digging)
				acc = 0

			D.detected = 0
			At.lockedon = 0
			if(!prob(acc))
				if(At == E)
					C.pack.draw_give_text(C,"Enemy [At.name]' attack missed!")
					C.battle.PVP_draw_text("[At.name]' attack missed!")
				else
					C.pack.draw_give_text(C,"[At.name]' attack missed!")
					C.battle.PVP_draw_text("Enemy [At.name]' attack missed!")
				sleep(20)
				C.screen -= C.pack.text_window_text
				C.pack.text_window_text.Cut()
				return 0
			return 1

		baton_switch()
			//world << "baton switch"
			C.pkmn.open()

			C.noscroll = 0
			C.noinput = 0
			forced = 1

		forced_switch()
			//With wild, they have the chance of escaping first
			if(E.HP > 0 && !E.id)

				//Yes no chance of escaping
				//If yes, open the menu, otherwise run
				//If no run, force a switch
				var/alive = 0
				for(var/mob/pokemon/Pok in owner.pokemon)
					if(Pok.HP > 0)alive++
				if(alive)
					C.pack.draw_give_text(C,"Switch POK@MON?")
					var/list/states = icon_states('yesno.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))
						yesno += new/obj/byesno(null,_x+13,_y+4,0,0,state,'yesno.dmi')
					yncurs = new(null,2)
					C.screen += yesno
					C.screen += yncurs
					C.noscroll = 0
					C.noinput = 0
					return 3
				else
					end_battle()

			var/acnt = 0
			for(var/mob/pokemon/Pok in owner.pokemon)
				if(Pok.HP > 0)acnt++
			if(!acnt)
				//Good, need to relocate to last Pokemon center
				C.pack.draw_give_text(C,"Out of usable!")
				payout = 0
				sleep(10)
				end_battle()
			else
				if(!active_pokemon())end_battle()
				forced = 1
				C.pkmn.open()

				C.noscroll = 0
				C.noinput = 0
				C.screen -= yncurs
				del yncurs
				del scurs
				while(forced)sleep(20)


		turn_order()
			//Sets the first to go
			//Quick attack, extreme speed, counter, mirror coat, detect, protect, endure, vital throw
			//Mach punch
			var/eagl = round(min(E.speed*stat_mod["[E.aglmod]"],999) * ((E.status&PARA)?(0.25):(1)))
			var/pagl = round(min(P.speed*stat_mod["[P.aglmod]"],999) * ((P.status&PARA)?(0.25):(1)))
			var/list/firstM = list("QUICK ATTACK","EXTREMESPEED","MACH PUNCH","MAGIC COAT","SNATCH")
			var/list/lastM = list("VITAL THROW","FOCUS PUNCH","ROAR","WHIRLWIND")
			if(sunny)
				if(P.ability == "Chlorophyll")pagl *= 2
				if(E.ability == "Chlorophyll")eagl *= 2
			if(rainy)
				if(P.ability == "Swift Swim")pagl *= 2
				if(E.ability == "Swift Swim")eagl *= 2
			if((pmove.name == "DETECT" || pmove.name == "PROTECT" || pmove.name == "ENDURE") && (emove.name == "DETECT" || emove.name == "PROTECT" || emove.name == "ENDURE"))
				//Both using detect, protect or endure
				//Check agility
				first = (pagl >= eagl)?(P):(E)
				return

			if((pmove.name == "DETECT" || pmove.name == "PROTECT" || pmove.name == "ENDURE") && (emove.name != "DETECT" && emove.name != "PROTECT" && emove.name != "ENDURE"))
				first = P
				return

			if((pmove.name != "DETECT" && pmove.name != "PROTECT" && pmove.name != "ENDURE") && (emove.name == "DETECT" || emove.name == "PROTECT" || emove.name == "ENDURE"))
				first = E
				return

			if((pmove.name in firstM) && (emove.name in firstM))
				first = (pagl >= eagl)?(P):(E)
				return


			if(!(pmove.name in firstM) && (emove.name in firstM))
				first = E
				return

			if((pmove.name in firstM) && !(emove.name in firstM))
				first = P
				return

			if((pmove.name == "COUNTER" || pmove.name == "MIRROR COAT") && (emove.name == "COUNTER" || emove.name == "MIRROR COAT"))
				first = (pagl >= eagl)?(E):(P)
				return

			if((pmove.name == "COUNTER" || pmove.name == "MIRROR COAT") && (emove.name != "COUNTER" && emove.name != "MIRROR COAT"))
				first = E
				return

			if((pmove.name != "COUNTER" && pmove.name != "MIRROR COAT") && (emove.name == "COUNTER" || emove.name == "MIRROR COAT"))
				first = P
				return

			if((pmove.name in lastM) && (emove.name in lastM))
				first = (pagl >= eagl)?(P):(E)
				return

			if((pmove.name in lastM) && !(emove.name in lastM))
				first = E
				return

			if(!(pmove.name in lastM) && (emove.name in lastM))
				first = P
				return



			first = (pagl >= eagl)?(P):(E)





		active_pokemon()
			var/count = 0
			for(var/i=1;i <= tpokemon.len;i++)
				var/mob/pokemon/Pok = tpokemon[i]
				if(Pok.HP > 0)count++
			return count

		get_active_pokemon(roar)
			for(var/i=1;i <= tpokemon.len;i++)
				var/mob/pokemon/Pok = tpokemon[i]
				if(Pok != E && Pok.HP > 0)return Pok

			return null

		//Won't give them the option of switching?
		get_next_trainer_pokemon(roar)
			var/mob/pokemon/next = get_active_pokemon(roar)
			if(!next)return 0
			E = next
			lastemove = null
			emove = estrug
			//If Rollout or another such, no option
			//Also some two turn moves
			if(P.HP > 0 && !roar && !(pmove.name in list("UPROAR","ICE BALL","ROLLOUT","OUTRAGE","THRASH","PETAL DANCE")) && !pmove.two_turn_timer && !P.recharge)
				C.pack.draw_give_text(C,"[E.name]' next.*Switch POK@MON?")
				var/list/states = icon_states('yesno.dmi')
				for(var/state in states)
					var/pos2 = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos2))
					var/_y = text2num(copytext(state,pos2+1))
					yesno += new/obj/byesno(null,_x+12,_y+4,18,2,state,'yesno.dmi')
				yncurs = new(null,12,5,16,12)
				yncurs.status = 2
				C.screen += yesno
				C.screen += yncurs
				C.noscroll = 0
				C.noinput = 0
				yn = 1
				while(yn)sleep(2)


			E.turn_in = turn+1
			C.pack.draw_give_text(C,"Go! [E.name]!")
			draw_enemy_hp()
			draw_enemy_level()
			draw_enemy_name()
			draw_enemy_pic()
			sleep(10)
			if(istype(PVP_option,/mob/pokemon))
				reset_stats(P)
				P = PVP_option
				P.turn_in = turn+1
				C.pack.draw_give_text(C,"Go! [P.name]!")
				draw_player_hp()
				draw_player_level()
				draw_player_name()
				draw_player_pic()
				draw_exp_bar()
				spikes(P)
				sleep(10)
			spikes(E)
			C.screen -= C.pack.text_window_text
			//turn_start()
			return 1

		battle_deathcheck()
			//Check for spikes
			if(P.HP <= 0 && E.HP > 0)
				//world << "Player dead"
				deathcheck(P)
				forced_switch()
				//Spikes check
				spikes(P)
				if(PVP_ability(P))sleep(10)
			else if(E.HP <= 0 && P.HP > 0)

			//Enemy dead
			//ONly grudge if player killed
				//world << "Enemy dead"
				deathcheck(E)
				do_exp_gain()
				if(!E.id)
					end_battle()
					return
				else
					if(!get_next_trainer_pokemon())end_battle()
					partic.Cut()
					partic += P

					if(PVP_ability(E))sleep(10)
					//Not sure if there was a switch or not
					if(ismob(PVP_option))
						if(PVP_ability(P))sleep(10)
						PVP_option = null
			else if(E.HP <= 0 && P.HP <= 0)
			//Both dead
				deathcheck(P)
				deathcheck(E)
				E = get_active_pokemon()
				if(!E)
					end_battle()
					return
				C.screen -= C.pack.text_window_text
				forced_switch()
				//Both are gotten, now add stuff to the screen
				//Two new ones here
				E.turn_in = turn+1
				C.pack.draw_give_text(C,"Go! [E.name]!")
				draw_enemy_hp()
				draw_enemy_level()
				draw_enemy_name()
				draw_enemy_pic()
				spikes(E)
				spikes(P)

				sleep(10)
				if(PVP_ability(P))sleep(10)
				if(PVP_ability(E))sleep(10)

		turn_end()
			//Anything that could kill
			//Perish song
			//Future sight/doom desire
			//Sandstorm+hail
			if(E.perish)
				E.perish--
				C.pack.draw_give_text(C,"Enemy [E.name]'*perish count is [E.perish].")
				sleep(10)
				if(!E.perish)
					E.HP = 0
					//deathcheck(E)
				sleep(10)

			if(P.perish)
				P.perish--
				C.pack.draw_give_text(C,"[P.name]'*perish count is [P.perish].")
				sleep(10)
				if(!P.perish)
					P.HP = 0
					//deathcheck(P)
				sleep(10)
			//Death handling
			//Player dead
			//Only check grudge if the enemy killed us
			//Forced switch loops until a pokemon is picked
			battle_deathcheck()

			if(efsight)
				efsight--
				if(!efsight)
					C.pack.draw_give_text(C,"FUTURE SIGHT hit!")
					if(prob(90) && !P.digging && !P.flying)
						var/obj/attack/A = new
						A.power = 80
						var/smodhold = efsightpow.satkmod
						efsightpow.satkmod = 0
						var/dmg = damage(A,efsightpow,P,1,1,0,SATK)
						do_damage(E,P,dmg,SING,SATK,0,1)
						efsightpow.satkmod = smodhold
						del A
						draw_hp(P)
						efsightpow = null
						sleep(10)
					else
						C.pack.draw_give_text(C,"But it failed!")
						sleep(10)
				if(efsight == 7)
					//Doom desire
					efsight = 0
					C.pack.draw_give_text(C,"DOOM DESIRE hit!")
					PVP_draw_text("DOOM DESIRE hit!")
					if(prob(90) && !P.digging && !P.flying)
						var/obj/attack/A = new
						A.power = 150
						var/modhold = efsightpow.strmod
						efsightpow.strmod = 0
						var/dmg = damage(A,efsightpow,P,1,1,0,ATK)
						do_damage(E,P,dmg,SING,ATK,0,1)
						efsightpow.strmod = modhold
						del A
						draw_hp(P)
						efsightpow = null
						sleep(10)
					else
						C.pack.draw_give_text(C,"But it failed!")
						sleep(10)



			if(pfsight)
				pfsight--
				if(!pfsight)
					if(prob(90) && !E.digging && !E.flying)
						C.pack.draw_give_text(C,"FUTURE SIGHT hit!")
						var/obj/attack/A = new
						A.power = 80
						var/smodhold = pfsightpow.satkmod
						pfsightpow.satkmod = 0
						var/dmg = damage(A,pfsightpow,E,1,1,0,SATK)
						do_damage(P,E,dmg,SING,SATK,0,1)
						pfsightpow.satkmod = smodhold
						del A
						draw_hp(E)
						pfsightpow = null
						sleep(10)
					else
						C.pack.draw_give_text(C,"FUTURE SIGHT hit!*But it failed!")
						sleep(10)
				if(pfsight == 7)
					//Doom desire
					pfsight = 0
					if(prob(85) && !E.digging && !E.flying)
						C.pack.draw_give_text(C,"DOOM DESIRE hit!")
						var/obj/attack/A = new
						A.power = 150
						var/modhold = pfsightpow.strmod
						pfsightpow.strmod = 0
						var/dmg = damage(A,pfsightpow,E,1,1,0,ATK)
						do_damage(P,E,dmg,SING,ATK,0,1)
						pfsightpow.strmod = modhold
						del A
						draw_hp(E)
						pfsightpow = null
						sleep(10)
					else
						C.pack.draw_give_text(C,"DOOM DESIRE hit!*But it failed!")
						sleep(10)
			battle_deathcheck()

			if(sandstorm)
				sandstorm--
				if(!sandstorm)
					C.pack.draw_give_text(C,"The sandstorm subsided.")
					sleep(10)

				else
					C.pack.draw_give_text(C,"The sandstorm raged!")
					sleep(10)



					if(!E.digging)
						if(E.type1 != ROCK && E.type1 != GROUND && E.type1 != STEEL && E.type2 != ROCK && E.type2 != GROUND && E.type2 != STEEL && E.ability != "Cloud Nine" && E.ability != "Sand Veil" && E.ability != "Air Lock")
							var/dmg = max(round(1/16*E.MAX_HP),1)
							E.HP  = max(E.HP - dmg,0)
							draw_hp(E)

							C.pack.draw_give_text(C,"The SANDSTORM hit Enemy [E.name]!")

							sleep(10)
					if(!P.digging)
						if(P.type1 != ROCK && P.type1 != GROUND && P.type1 != STEEL && P.type2 != ROCK && P.type2 != GROUND && P.type2 != STEEL && P.ability != "Cloud Nine" && P.ability != "Sand Veil" && P.ability != "Air Lock")
							var/dmg = max(round(1/16*P.MAX_HP),1)
							P.HP  = max(P.HP - dmg,0)
							draw_hp(P)

							C.pack.draw_give_text(C,"The SANDSTORM hit [P.name]!")

							sleep(10)

			if(hail)
				hail--
				if(!hail)
					C.pack.draw_give_text(C,"The hail stopped failing.")

					if(E.pname == "CASTFORM")
						E.type1 = NORMAL
						draw_enemy_pic()

					if(P.pname == "CASTFORM")
						P.type1 = NORMAL
						draw_player_pic()


					sleep(10)
				else
					C.pack.draw_give_text(C,"Hail continues to fall!")

					if(E.pname == "CASTFORM" && E.type1 != ICE)
						E.type1 = ICE
						draw_enemy_pic()
						sleep(10)
						C.pack.draw_give_text(C,"Enemy [E.name]' type is now ICE!")


					if(P.pname == "CASTFORM" && E.type1 != ICE)
						P.type1 = ICE
						draw_player_pic()
						sleep(10)
						C.pack.draw_give_text(C,"[P.name]' type is now ICE!")

					sleep(10)

					if(!E.digging)
						if(E.type1 != ICE && E.type2 != ICE && E.ability != "Cloud Nine" && E.ability != "Air Lock")
							var/dmg = max(round(1/16*E.MAX_HP),1)
							E.HP  = max(E.HP - dmg,0)
							draw_hp(E)

							C.pack.draw_give_text(C,"Hail hits Enemy [E.name]!")

							sleep(10)
					if(!P.digging)
						if(P.type1 != ICE && P.type2 != ICE && E.ability != "Cloud Nine" && E.ability != "Air Lock")
							var/dmg = max(round(1/16*P.MAX_HP),1)
							P.HP  = max(P.HP - dmg,0)
							draw_hp(P)

							C.pack.draw_give_text(C,"Hail hits [P.name]!")

							sleep(10)
			battle_deathcheck()

			if(sunny)
				sunny--
				if(!sunny)
					C.pack.draw_give_text(C,"The sunlight faded.")
					if(E.pname == "CASTFORM")
						E.type1 = NORMAL
						draw_enemy_pic()

					if(P.pname == "CASTFORM")
						P.type1 = NORMAL
						draw_player_pic()
				else
					C.pack.draw_give_text(C,"The sunlight is strong.")
					PVP_draw_text("The sunlight is strong.")
					if(E.pname == "CASTFORM" && E.type1 != FIRE)
						E.type1 = FIRE
						draw_enemy_pic()
						sleep(10)
						C.pack.draw_give_text(C,"Enemy [E.name]' type is now FIRE!")

					if(P.pname == "CASTFORM" && P.type1 != FIRE)
						P.type1 = FIRE
						draw_player_pic()
						sleep(10)
						C.pack.draw_give_text(C,"[P.name]' type is now FIRE!")

					if(P.status&FROZE)
						if(prob(9.8))
							P.status = 0
							draw_level(P)
							PVP_draw_level(P)
							sleep(10)
							C.pack.draw_give_text(C,"The sun thawed [P.name]!")

					if(E.status&FROZE)
						if(prob(9.8))
							E.status = 0
							draw_level(E)
							PVP_draw_level(E)
							sleep(10)
							C.pack.draw_give_text(C,"The sun thawed Enemy [E.name]!")



				sleep(10)

			if(rainy)
				rainy--
				if(!rainy)
					C.pack.draw_give_text(C,"The rain stopped.")
					if(E.pname == "CASTFORM")
						E.type1 = NORMAL
						draw_enemy_pic()

					if(P.pname == "CASTFORM")
						P.type1 = NORMAL
						draw_player_pic()
				else
					C.pack.draw_give_text(C,"Rain continues to fall.")
					if(E.pname == "CASTFORM" && E.type1 != WATER)
						E.type1 = WATER
						draw_enemy_pic()
						sleep(10)
						C.pack.draw_give_text(C,"Enemy [E.name]' type is now WATER!")

					if(P.pname == "CASTFORM" && P.type1 != WATER)
						P.type1 = WATER
						draw_player_pic()
						sleep(10)
						C.pack.draw_give_text(C,"[P.name]' type is now WATER!")
						PVP_draw_text("Enemy [P.name]' type is now WATER!")
				sleep(10)

			if(P.ability == "Speed Boost" && P.aglmod != 6)
				P.aglmod++
				C.pack.draw_give_text(C,"[P.name]' SPEED rose!")
				sleep(10)
			if(E.ability == "Speed Boost" && E.aglmod != 6)
				E.aglmod++
				C.pack.draw_give_text(C,"Enemy [E.name]' SPEED rose!")
				sleep(10)
			if(P.ability == "Shed Skin" && P.status&31)
				if(prob(30))
					P.status = 0
					C.pack.draw_give_text("Shed Skin healed [P.name]!")
					draw_level(P)
					PVP_draw_level(P)
					sleep(10)
			if(E.ability == "Shed Skin" && E.status&31)
				if(prob(30))
					E.status = 0
					C.pack.draw_give_text("Shed Skin healed Enemy [E.name]!")
					draw_level(E)
					sleep(10)

		turn_start(/*TURN START*/)
			//Call this to give the player an option
			//Enemy needs to choose a move here
			//Do damage start first
			turn++
			E.endure = 0
			P.endure = 0
			P.detected = 0
			E.detected = 0
			if(emove)emove.flinch = 0
			if(pmove)pmove.flinch = 0

			//Need to do damaging things first
			//Disabled moves
			C.screen -= C.pack.text_window_text

			for(var/obj/attack/A in E.moves)
				if(A.disabled)
					A.disabled--
					if(!A.disabled)
						C.pack.draw_give_text(C,"Enemy [E.name]' [A.name]*is no longer disabled!")
						sleep(10)
					break

			for(var/obj/attack/A in P.moves)
				if(A.disabled)
					A.disabled--
					if(!A.disabled)
						C.pack.draw_give_text(C,"[P.name]' [A.name]*is no longer disabled!")
						sleep(10)
					break
			/************Reflect + Light Screen*************/
			if(ereflect)
				ereflect--
				if(!ereflect)
					C.pack.draw_give_text(C,"Enemy [E.name]' REFLECT faded.")
					sleep(10)
			if(preflect)
				preflect--
				if(!preflect)
					C.pack.draw_give_text(C,"[P.name]' REFLECT faded.")
					sleep(10)
			if(elscreen)
				elscreen--
				if(!elscreen)
					C.pack.draw_give_text(C,"Enemy [E.name]' LIGHT SCREEN*faded.")
					sleep(10)
			if(plscreen)
				plscreen--
				if(!plscreen)
					C.pack.draw_give_text(C,"[P.name]' LIGHT SCREEN*faded.")
					sleep(10)
			/*********************************************/
			if(psafe)
				psafe--
				if(!psafe)
					C.pack.draw_give_text(C,"[P.name]' SAFEGUARD faded.")
					sleep(10)

			if(esafe)
				esafe--
				if(!esafe)
					C.pack.draw_give_text(C,"Enemy [E.name]' SAFEGUARD faded.")
					sleep(10)
			if(P.taunting)
				P.taunting--
				if(P.taunting)
					C.pack.draw_give_text(C,"[P.name] is taunting!")
				else
					C.pack.draw_give_text(C,"[P.name] stopped taunting.")
				sleep(10)
			if(E.taunting)
				E.taunting--
				if(E.taunting)
					C.pack.draw_give_text(C,"Enemy [E.name] is taunting!")
				else
					C.pack.draw_give_text(C,"Enemy [E.name] stopped taunting.")
				sleep(10)

			if(P.encore)
				P.encore--
				if(!P.encore)
					C.pack.draw_give_text(C,"[P.name]' encore ended.")

					sleep(10)
			if(E.encore)
				E.encore--
				if(!E.encore)
					C.pack.draw_give_text(C,"Enemy [E.name]' encore ended.")
					sleep(10)

			if(P.ingrain)
				P.HP = min(P.HP+round(1/16*P.MAX_HP),P.MAX_HP)
				draw_hp(P)
				C.pack.draw_give_text(C,"Ingrain healed [P.name]!")
				sleep(10)
			if(E.ingrain)
				E.HP = min(E.HP+round(1/16*E.MAX_HP),E.MAX_HP)
				draw_hp(E)
				C.pack.draw_give_text(C,"Ingrain healed Enemy [E.name]!")
				sleep(10)
			if(rainy)
				if(P.ability == "Rain Dish")
					P.HP = min(P.HP+round(1/16*P.MAX_HP),P.MAX_HP)
					draw_hp(P)
					C.pack.draw_give_text(C,"Rain Dish healed [P.name]!")
					sleep(10)
				if(E.ability == "Rain Dish")
					E.HP = min(E.HP+round(1/16*E.MAX_HP),E.MAX_HP)
					draw_hp(E)
					C.pack.draw_give_text(C,"Rain Dish healed Enemy [E.name]!")
					sleep(10)
			//Wish stuff
			if(ewish)
				ewish--
				if(!ewish)
					C.pack.draw_give_text(C,"Enemy [E.name] got its wish!")
					E.HP = min(E.HP + round(0.5*E.MAX_HP),E.MAX_HP)
					draw_hp(E)
					sleep(10)
			if(pwish)
				pwish--
				if(!pwish)
					C.pack.draw_give_text(C,"[P.name] got its wish!")
					P.HP = min(P.HP + round(0.5*P.MAX_HP),P.MAX_HP)
					draw_hp(P)
					sleep(10)

			//Yawning
			if(P.yawn)
				P.yawn--
				if(!P.yawn)
					//Sleep
					if(!(E.status&31) && E.ability != "Insomnia" && E.ability != "Vital Spirit")
						E.status = SLEEP
						E.slpcount = rand(2,5)
						if(E.ability == "Early Bird")E.slpcount = round(E.slpcount/2)
						draw_level(E)
						C.pack.draw_give_text(C,"Enemy [E.name] fell asleep!")
						sleep(10)

			if(E.yawn)
				E.yawn--
				if(!E.yawn)
					if(!(P.status&31) && P.ability != "Insomnia" && P.ability != "Vital Spirit")
						P.status = SLEEP
						P.slpcount = rand(2,5)
						if(P.ability == "Early Bird")P.slpcount = round(P.slpcount/2)
						draw_level(P)
						C.pack.draw_give_text(C,"[P.name] fell asleep!")
						sleep(10)



			if(P.biding)
				P.biding--
				if(!P.biding)
					pmove.unbide = 1

			if(E.biding)
				E.biding--
				if(!E.biding)
					emove.unbide = 1


					sleep(10)


			C.screen -= C.pack.text_window_text
			P.detected = 0
			E.detected = 0

			//Need to check here to see if there's a move and if a new move need be selected...


				//return
			if(!pmove)
				C.noscroll = 0
				C.noinput = 0
				first = null

				C.screen -= C.pack.text_window
				C.pack.text_window.Cut()
				add_options()
				//C.screen += boptions
				ocurs = new(null,8,3,17,-17)
				C.screen += ocurs
			else
				PVP_option = pmove
				if(pmove.two_turn_timer)
					process_turn()

				else if(pmove.turn_counter && (pmove.name in list("UPROAR","ICE BALL","ROLLOUT","OUTRAGE","THRASH","PETAL DANCE")))
					process_turn()

				else if((P.biding || pmove.unbide))
					process_turn()


				else if(P.recharge)
					process_turn()
				else
					C.noscroll = 0
					C.noinput = 0
					first = null
					PVP_option = null
					//world << boptions.len

					//if(!boptions || !boptions.len)
					C.screen -= C.pack.text_window
					C.pack.text_window.Cut()
					add_options()
					//else
					//	C.screen += boptions
					ocurs = new(null,8,3,17,-17)
					C.screen += ocurs

		//Deathcheck here
		status_effects(mob/pokemon/A)
			//Baton pass messes stuff up
			if(A != E && A != P)return
			var/dmg
			if(A.wrapped)
				A.wrapped--
				if(!A.wrapped)
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name] was freed.")
						C.battle.PVP_draw_text("[A.name] was freed.")
					else
						C.pack.draw_give_text(C,"[A.name] was freed.")
						C.battle.PVP_draw_text("Enemy [A.name] was freed.")
				else
					C.pack.draw_give_text(C,"[A.name] took wrap damage.")
					C.battle.PVP_draw_text("[A.name] took wrap damage.")
					dmg = max(round(1/8*A.MAX_HP),1)
					A.HP = max(A.HP-dmg,0)
					draw_hp(A)
					PVP_draw_hp(A)
				sleep(10)
			if(A.HP <= 0)return
			if(A.status&POIS)
				if(A.sstatus&TOXIC)
					dmg = max(round(1/16*A.dmult*A.MAX_HP),1)
					A.HP = max(A.HP-dmg,0)
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name]' severly poisoned.")
						C.battle.PVP_draw_text("[A.name]' severly poisoned.")
					else
						C.pack.draw_give_text(C,"[A.name]' severly poisoned.")
						C.battle.PVP_draw_text("Enemy [A.name]' severly poisoned.")
				else
					dmg = max(round(1/8*A.dmult*A.MAX_HP),1)
					A.HP = max(A.HP-dmg,0)
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name]' hurt by poison.")
						C.battle.PVP_draw_text("[A.name]' hurt by poison.")
					else
						C.pack.draw_give_text(C,"[A.name]' hurt by poison.")
						C.battle.PVP_draw_text("Enemy [A.name]' hurt by poison.")

				draw_hp(A)
				PVP_draw_hp(A)
				sleep(10)
				if(A.cum)
					A.dmult++

			if(A.status&BURN)
				dmg = max(round(1/8*A.dmult*A.MAX_HP),1)
				A.HP = max(A.HP-dmg,0)
				draw_hp(A)
				PVP_draw_hp(A)
				if(A.cum)
					A.dmult++

				if(A == E)
					C.pack.draw_give_text(C,"Enemy [A.name]' hurt by a burn.")
					C.battle.PVP_draw_text("[A.name]' hurt by a burn.")
				else
					C.pack.draw_give_text(C,"[A.name]' hurt by a burn.")
					C.battle.PVP_draw_text("Enemy [A.name]' hurt by a burn.")
				sleep(10)
			if(A.HP <= 0)return
			if(A.sstatus&LEECH)
				var/sucked
				if(A.cum)
					sucked = max(round(1/16*A.dmult*A.MAX_HP),1)
				else
					sucked = max(round((1/8)*A.MAX_HP),1)
				sucked = (sucked > A.HP)?(A.HP):(sucked)
				A.HP = max(A.HP-sucked,0)
				if(A == E)
					C.pack.draw_give_text(C,"LEECH SEED saps Enemy [A.name].")
					C.battle.PVP_draw_text("LEECH SEED saps [A.name].")
					if(E.ability == "Liquid Ooze")
						P.HP = max(P.HP-sucked,0)
					else
						P.HP = min(P.HP+sucked,P.MAX_HP)
				else
					C.pack.draw_give_text(C,"LEECH SEED saps [A.name].")
					C.battle.PVP_draw_text("LEECH SEED saps Enemy [A.name].")
					if(P.ability == "Liquid Ooze")
						E.HP = max(E.HP-sucked,0)
					else
						E.HP = min(E.HP+sucked,E.MAX_HP)
				if(A.cum)
					A.dmult++
				draw_hp(P)
				PVP_draw_hp(P)
				draw_hp(E)
				PVP_draw_hp(E)
				sleep(10)

			if(A.HP <= 0)return

			if(A.cursed)
				if(A == P)
					C.pack.draw_give_text(C,"[A.name] is cursed!")
					PVP_draw_text("Enemy [A.name] is cursed!")
				else
					C.pack.draw_give_text(C,"Enemy [A.name] is cursed!")
					PVP_draw_text("[A.name] is cursed!")
				dmg = max(round(1/4*A.MAX_HP),1)
				A.HP  = max(A.HP - dmg,0)
				draw_hp(A)
				PVP_draw_hp(A)
				sleep(10)




		draw_level(mob/pokemon/A)
			if(A == E)
				draw_enemy_level()
			else
				draw_player_level()

		draw_hp(mob/pokemon/A)
			if(A == E)
				draw_enemy_hp()
			else
				draw_player_hp()

		check_able_status(mob/pokemon/A)
			//Checks to see if we can actually perform a move this turn
			//Check sleep
			//Check confusion
			//Check paralysis
			//Return something
			if(A.status&FROZE)
				var/frz = 1
				if(A == E)
					if(istype(emove,/obj/attack/flame_wheel) || istype(emove,/obj/attack/sacred_fire))
						frz = 0
						A.status = 0
						draw_level(A)
						PVP_draw_level(A)
						C.pack.draw_give_text(C,"Enemy [A.name] thawed itself out!")
						C.battle.PVP_draw_text("[A.name] thawed itself out!")
						sleep(10)
				else
					if(istype(pmove,/obj/attack/flame_wheel) || istype(pmove,/obj/attack/sacred_fire))
						frz = 0
						A.status = 0
						draw_level(A)
						PVP_draw_level(A)
						C.pack.draw_give_text(C,"[A.name] thawed itself out!")
						C.battle.PVP_draw_text("Enemy [A.name] thawed itself out!")
						sleep(10)


				if(frz)
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name] is frozen solid!")
						C.battle.PVP_draw_text("[A.name] is frozen solid!")
					else
						C.pack.draw_give_text(C,"[A.name] is frozen solid!")
						C.battle.PVP_draw_text("Enemy [A.name] is frozen solid!")
					sleep(10)
					return 0

			if(A.status&SLEEP)
				A.slpcount--
				if(!A.slpcount)
					A.status = 0
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name] woke up!")
						C.battle.PVP_draw_text("[A.name] woke up!")
					else
						C.pack.draw_give_text(C,"[A.name] woke up!")
						C.battle.PVP_draw_text("Enemy [A.name] woke up!")
					draw_level(A)
					PVP_draw_level(A)
					sleep(10)
				else
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name] is fast asleep!")
						C.battle.PVP_draw_text("[A.name] is fast asleep!")
					else
						C.pack.draw_give_text(C,"[A.name] is fast asleep!")
						C.battle.PVP_draw_text("Enemy [A.name] is fast asleep!")
					sleep(10)
					if(A.nightmare)
						if(A == E)
							C.pack.draw_give_text(C,"Enemy [A.name] is having a*nightmare!")
							C.battle.PVP_draw_text("[A.name] is having a*nightmare!")
						else
							C.pack.draw_give_text(C,"[A.name] is having a*nightmare!")
							C.battle.PVP_draw_text("Enemy [A.name] is having a*nightmare!")

						A.HP  = max(A.HP - round(0.25*A.MAX_HP),0)
						draw_hp(A)
						PVP_draw_hp(A)
					//Still alive?
					if(A.HP > 0)
						if(A == E)
							return (emove.name == "SNORE" || emove.name == "SLEEP TALK")
						else
							return (pmove.name == "SNORE" || pmove.name == "SLEEP TALK")


					return 0

			if(A.sstatus&CONF)
				A.concount--
				if(!A.concount)
					A.sstatus &= ~CONF
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name]' confused no more!")
						C.battle.PVP_draw_text("[A.name]' confused no more!")
					else
						C.pack.draw_give_text(C,"[A.name]' confused no more!")
						C.battle.PVP_draw_text("Enemy [A.name]' confused no more!")
					sleep(10)
				else
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name] is confused!")
						C.battle.PVP_draw_text("[A.name] is confused!")
					else
						C.pack.draw_give_text(C,"[A.name] is confused!")
						C.battle.PVP_draw_text("Enemy [A.name] is confused!")

					sleep(10)
					if(prob(50))
						C.pack.draw_give_text(C,"It hurt itself in confusion!")
						C.battle.PVP_draw_text("It hurt itself in confusion!")
						var/atk = min(A.atk*stat_mod["[A.strmod]"],999)
						var/def = min(A.def*stat_mod["[A.defmod]"],999)
						var/dmg = round((((2*A.level/5+2)*atk*40)/def)/50 + 2)
						A.HP = max(A.HP-dmg,0)
						draw_hp(A)
						PVP_draw_hp(A)
						sleep(10)
						return 0

			if(A.sstatus&CHARM)
				if(prob(50))
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name] is attracted to*[P.name]!")
						C.battle.PVP_draw_text("[A.name] is attracted to*Enemy [E.name]!")
					else
						C.pack.draw_give_text(C,"[A.name] is attracted to*Enemy [E.name]!")
						C.battle.PVP_draw_text("Enemy [A.name] is attracted to*[P.name]!")

					sleep(10)
					return 0

			if(A.status&PARA)
				if(prob(25))
					if(A == E)
						C.pack.draw_give_text(C,"Enemy [A.name]' fully paralyzed!")
						C.battle.PVP_draw_text("[A.name]' fully paralyzed!")
					else
						C.pack.draw_give_text(C,"[A.name]' fully paralyzed!")
						C.battle.PVP_draw_text("Enemy [A.name]' fully paralyzed!")
					sleep(10)
					return 0


			if(A.ability == "Truant")
				if((A.turn_in&1))
					if(!(turn&1))
						C.pack.draw_give_text(C,"Truant prevents a turn this round!")
						C.battle.PVP_draw_text("Truant prevents a turn this round!")
						sleep(10)
						return 0
				else
					if((turn&1))
						C.pack.draw_give_text(C,"Truant prevents a turn this round!")
						C.battle.PVP_draw_text("Truant prevents a turn this round!")
						sleep(10)
						return 0
			return 1


		//Need to fix some things
		//At the start of a turn, decrement lockedon
		//If flinch, still check for status effects and other things
		process_turn()
			//Same structure where we do one turn, then the other and check the returned status
			//Need to add switching
			//Spikes to be added
			var/status
			if(istype(PVP_option,/mob/pokemon))
				var/do_turn = 1
				get_enemy_move()
				if(emove.name == "PURSUIT")
					//Do the puruit attack and then switch if still alive
					do_turn = 0
					status = battle_turn(emove,E,P)
					switch(status)
						if(1)
							//Player dead
							//Only check grudge if the enemy killed us
							//Forced switch loops until a pokemon is picked
							//world << "Player dead"
							forced_switch()
							spikes(P)
							if(PVP_ability(P))sleep(10)
							turn_end()
							spawn()turn_start()
							return
						if(2)
							//Enemy dead
							//ONly grudge if player killed
							//world << "Enemy dead"
							do_exp_gain()
							if(!E.id)
								end_battle()
								return
							else
								if(!get_next_trainer_pokemon())end_battle()
								partic.Cut()
								partic += P
								if(PVP_ability(E))sleep(10)
								//Not sure if there was a switch or not
								if(ismob(PVP_option))
									if(PVP_ability(P))sleep(10)
									PVP_option = null
								turn_end()
								spawn()turn_start()
							return
						if(3)
							//Both dead
							C.screen -= C.pack.text_window_text
							forced_switch()
							E = get_active_pokemon()
							//Both are gotten, now add stuff to the screen
							if(!E)
								end_battle()
								return
							E.turn_in = turn+1
							C.pack.draw_give_text(C,"Go! [E.name]!")
							draw_enemy_hp()
							draw_enemy_level()
							draw_enemy_name()
							draw_enemy_pic()
							sleep(10)
							spikes(E)
							spikes(P)
							if(PVP_ability(P))sleep(10)
							if(PVP_ability(E))sleep(10)
							turn_end()
							spawn()turn_start()
							return
				var/mob/pokemon/old_pok = P
				reset_stats(P)
				P = PVP_option
				P.turn_in = turn+1
				if(E.sstatus&CHARM)
					E.sstatus &= ~CHARM

				C.pack.draw_give_text(C,"[old_pok.name], that'*enough! Come back!")
				sleep(10)
				if(!(P in partic))
					partic += P
				C.pack.draw_give_text(C,"Go! [P.name]!")
				sleep(10)
				draw_player_hp()
				draw_player_name()
				draw_exp_bar()
				draw_player_pic()
				draw_player_level()
				spikes(P)
				if(PVP_ability(P))sleep(10)
				if(do_turn)
					battle_turn(emove,E,P)
					switch(status)
						if(1)
							//Player dead
							//Only check grudge if the enemy killed us
							//Forced switch loops until a pokemon is picked
							//world << "Player dead"
							forced_switch()
							spikes(P)
							if(PVP_ability(P))sleep(10)
							turn_end()
							spawn()turn_start()
							return
						if(2)
							//Enemy dead
							//ONly grudge if player killed
							//world << "Enemy dead"
							do_exp_gain()
							if(!E.id)
								end_battle()
								return
							else
								if(!get_next_trainer_pokemon())end_battle()
								spikes(E)
								partic.Cut()
								partic += P
								if(PVP_ability(E))sleep(10)
								//Not sure if there was a switch or not
								if(ismob(PVP_option))
									if(PVP_ability(P))sleep(10)
									PVP_option = null
								turn_end()
								spawn()turn_start()
							return
						if(3)
							//Both dead
							C.screen -= C.pack.text_window_text
							forced_switch()
							E = get_active_pokemon()
							//Both are gotten, now add stuff to the screen
							E.turn_in = turn+1
							C.pack.draw_give_text(C,"Go! [E.name]!")
							draw_enemy_hp()
							draw_enemy_level()
							draw_enemy_name()
							draw_enemy_pic()
							sleep(10)
							spikes(E)
							spikes(P)
							if(PVP_ability(P))sleep(10)
							if(PVP_ability(E))sleep(10)
							turn_end()
							spawn()turn_start()
							return
				turn_end()
				spawn()turn_start()
				return

			if(istype(PVP_option,/obj/attack))
				get_enemy_move()
				turn_order()
				if(first in owner.pokemon)
					status = battle_turn(pmove,P,E)
				else
					status = battle_turn(emove,E,P)

				//Check the status
				switch(status)
					if(0)
						//No problem, do the other turn
						if(first in owner.pokemon)
							status = battle_turn(emove,E,P)
						else
							status = battle_turn(pmove,P,E)
					if(1)
						//Player dead
						//Only check grudge if the enemy killed us
						//Forced switch loops until a pokemon is picked
						//world << "Player dead"
						forced_switch()
						spikes(P)
						if(PVP_ability(P))sleep(10)
						turn_end()
						spawn()turn_start()
						return
					if(2)
						//Enemy dead
						//ONly grudge if player killed
						//world << "Enemy dead"
						do_exp_gain()
						if(!E.id)
							end_battle()
							return
						else
							if(!get_next_trainer_pokemon())end_battle()
							partic.Cut()
							partic += P
							spikes(E)
							if(PVP_ability(E))sleep(10)
							//Not sure if there was a switch or not
							if(ismob(PVP_option))
								if(PVP_ability(P))sleep(10)
								PVP_option = null
							turn_end()
							spawn()turn_start()
						return
					if(3)
						//Both dead
						C.screen -= C.pack.text_window_text
						forced_switch()
						E = get_active_pokemon()
						//Both are gotten, now add stuff to the screen
						E.turn_in = turn+1
						C.pack.draw_give_text(C,"Go! [E.name]!")
						draw_enemy_hp()
						draw_enemy_level()
						draw_enemy_name()
						draw_enemy_pic()
						sleep(10)
						spikes(E)
						spikes(P)
						if(PVP_ability(P))sleep(10)
						if(PVP_ability(E))sleep(10)
						turn_end()
						spawn()turn_start()
						return

					if(4) //Flinch, no one dead
						//Start the turn over again
						turn_end()
						spawn()turn_start()
						return

				//Status for the other turn
				switch(status)
					if(1)
						//Player dead
						if(P.grudge)
							P.grudge = 0
							lastemove.PP = 0
						//Forced switch loops until a pokemon is picked
						//world << "player dead"
						forced_switch()
						spikes(P)
						if(PVP_ability(P))sleep(10)
						turn_end()
						spawn()turn_start()
						return
					if(2)
						//Enemy dead
						//world << "enemy dead"
						do_exp_gain()
						if(!E.id)
							end_battle()
							return
						else
							if(!get_next_trainer_pokemon())end_battle()
							partic.Cut()
							partic += P
							spikes(E)
							if(PVP_ability(E))sleep(10)
							//Not sure if there was a switch or not
							if(ismob(PVP_option))
								if(PVP_ability(P))sleep(10)
								PVP_option = null
							turn_end()
							spawn()turn_start()
						return
					if(3)
						//Both dead
						C.screen -= C.pack.text_window_text
						forced_switch()
						E = get_active_pokemon()
						E.turn_in = turn+1
						C.pack.draw_give_text(C,"Go! [E.name]!")
						draw_enemy_hp()
						draw_enemy_level()
						draw_enemy_name()
						draw_enemy_pic()
						sleep(10)
						spikes(E)
						spikes(P)
						if(PVP_ability(P))sleep(10)
						if(PVP_ability(E))sleep(10)
						turn_end()
						spawn()turn_start()
						return
				turn_end()
				spawn()turn_start()
			return

		battle_turn(obj/attack/A,mob/pokemon/At,mob/pokemon/D)
			C.screen -= C.pack.text_window_text
			var/flinch
			var/able = 1
			if(!At.recharge)
				able = check_able_status(At)
			At.bond = null
			if(At.lockedon)At.lockedon--
			if(At.charged)At.charged--
			if(!able && At.HP <= 0)
				//0 no death, 1 player death, 2 enemy death
				return deathcheck(At)
				//forced_switch()
				//partic.Cut()
				//partic += P
				//spawn()turn_start()

			if(able)
				if(At.recharge)
					At.recharge = 0
					C.pack.draw_give_text(C,"[At.name] needs to recharge!")
					sleep(10)
				else
					if(At.encore && (lastpmove || lastemove))
						A = (At==P)?(lastpmove):(lastemove)
					if(At==P)
						lastpmove = A
					else
						lastemove = A

					flinch = A.effect(C,At,D)
					//We died from recoil
					if(flinch == 2)
						deathcheck(At)
					if(deathcheck(D))
						if(D.grudge)
							if(At == E)
								lastemove.PP = 0
							else
								lastpmove.PP = 0
					//1 is player death, 2 is enemy death, 3 is both
					if(At == P)
						if(At.HP <= 0 && D.HP > 0)return 1
						if(At.HP > 0 && D.HP <= 0)return 2
						if(At.HP <= 0 && D.HP <= 0)return 3
					else
						if(At.HP <= 0 && D.HP > 0)return 2
						if(At.HP > 0 && D.HP <= 0)return 1
						if(At.HP <= 0 && D.HP <= 0)return 3

				status_effects(At)

				At.subbroken = 0

				//1 for player, 2 for enemy
				. = deathcheck(At)
				if(.)return .
			else
				if(At.digging || At.flying)
					if(At==P)
						C.screen += C.battle.ppic
					else
						C.screen += C.battle.epic
					At.digging = 0
					At.flying = 0

				status_effects(At)

				At.subbroken = 0

				. = deathcheck(At)
				//1 for player 2 for enemy
				if(.)return .

				if(A.two_turn_timer)
					A.two_turn_timer = 0
				if(At.recharge)
					At.recharge = 0
				if(A.turn_counter)

					if((A.name in list("OUTRAGE","THRASH","PETAL DANCE")) && At.ability != "Own Tempo")
						if(!(At.sstatus&CONF))
							A.do_effect(C,At,"conf")
							sleep(10)
					A.turn_counter = 0
					A.power = A.initpow
			//Alive down here
			if((first in owner.pokemon) && emove.name == "FOCUS PUNCH" && !flinch && emove.flinch)
				C.pack.draw_give_text(C,"Enemy [E.name] flinched!")
				sleep(10)
				C.screen -= C.pack.text_window_text
				//Return 4, flinch
				flinch = 1

			if(!(first in owner.pokemon) && pmove.name == "FOCUS PUNCH" && !flinch && pmove.flinch)
				C.pack.draw_give_text(C,"[P.name] flinched!")
				sleep(10)
				C.screen -= C.pack.text_window_text
				//Return 4, flinch
				status_effects(D)
				flinch = 1

			if(!flinch)return 0

			//Flinch so the second one won't get a turn
			//Check for status effects
			status_effects(D)
			D.subbroken = 0
			. = deathcheck(D)
			if(.)return .

			return 4


		spikes(mob/pokemon/A)
			if(A == E)
				if(pspikes)
					if(E.type1 != FLYING && E.type2 != FLYING && E.ability != "Levitate")
						E.HP = max(E.HP - round(0.125*pspikes*E.MAX_HP),0)
						draw_enemy_hp()
						C.pack.draw_give_text(C,"The spikes hurt Enemy [E.name]!")
						pspikes = 0
						sleep(10)
					if(E.HP <= 0)
						deathcheck(E)
						do_exp_gain()
						if(!get_next_trainer_pokemon())end_battle()
						partic.Cut()
						partic += P
			else
				if(espikes)
					if(P.type1 != FLYING && P.type2 != FLYING && P.ability != "Levitate")
						P.HP = max(P.HP - round(0.125*espikes*P.MAX_HP),0)
						draw_player_hp()
						C.pack.draw_give_text(C,"The spikes hurt [P.name]!")
						espikes = 0
						sleep(10)
					if(P.HP <= 0)
						deathcheck(P)
						forced_switch()
		check_move()
			//Need to see if there are any valid moves left
			var/valid = 0
			for(var/obj/attack/A in P.moves)
				if(A.disabled)continue
				if(!A.PP || (A.PP < 2 && E.ability == "Pressure"))continue
				if(E.imprison && (locate(A.type) in E.moves))continue
				valid++
			return valid
		use_move()
			//Get the move based on position
			var/mov = 1
			if(mcurs.aty == 1)
				if(mcurs.atx == 2)mov = 2
			else
				if(mcurs.atx == 1)mov = 3
				else mov = 4
			var/obj/attack/new_move = P.moves[mov]
			if(new_move.PP == 0)
				/*C.noinput = 1
				C.noscroll = 1
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+9)
				C.pack.draw_give_text(C,"There' no PP left*for this move.",MOB_LAYER+10)
				C.screen += C.pack.text_window
				sleep(20)
				C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
				C.pack.text_window.Cut()
				C.pack.text_window_text.Cut()
				C.noinput = 0
				C.noscroll = 0*/
				return

			else if(new_move.disabled)
				return
			else if(new_move.PP < 2 && E.ability == "Pressure")
				/*C.noinput = 1
				C.noscroll = 1
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+9)
				C.pack.draw_give_text(C,"There' not enough*PP for this move.",MOB_LAYER+10)
				C.screen += C.pack.text_window
				sleep(20)
				C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
				C.pack.text_window.Cut()
				C.pack.text_window_text.Cut()
				C.noinput = 0
				C.noscroll = 0*/
				return
			else if(E.imprison && (locate(new_move.type) in E.moves))
				/*C.noinput = 1
				C.noscroll = 1
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+9)
				C.pack.draw_give_text(C,"Imprison prevents*using this move.",MOB_LAYER+10)
				C.screen += C.pack.text_window
				sleep(20)
				C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
				C.pack.text_window.Cut()
				C.pack.text_window_text.Cut()
				C.noinput = 0
				C.noscroll = 0*/
			//Can't forget taunt
			else
				//We'll have to see who goes first
				//This is where a move is normally selected;
				//If here, we chose a move from the menu
				//HERE COMMENT
				if(pmove && pmove.turn_counter && new_move.name != "FURY CUTTER")
					pmove.turn_counter = 0
				if(pmove.name == "RAGE" && new_move.name != "RAGE")
					P.strmod = max(P.strmod-pmove.usage,-6)
					pmove.usage = 0

				pmove = new_move
				C.screen.Remove(boptions,mbacking,minfo)
				minfo.Cut()
				//boptions.Cut()
				del ocurs
				del mcurs
				C.noinput = 1
				C.noscroll = 1
				//I think this will work
				//Might be overthinking too much
				//And it does, just need to do process_turn() for regular battles
				PVP_option = pmove
				if(!pvp)
					spawn()process_turn()


////////////////////Process options

		get_option()
			switch("[ocurs.atx][ocurs.aty]")
				if("11")
					//If no moves available, then have to use struggle
					//Need a check move
					var/okay = check_move()
					if(okay)draw_moves()
					else
						C.screen.Remove(boptions,mbacking,minfo)
						boptions.Cut()
						minfo.Cut()
						del ocurs
						del mcurs
						C.noinput = 1
						C.noscroll = 1
						C.pack.draw_give_text(C,"[P.name] is out*of usable moves.")
						PVP_draw_text("[P.name] is*out of usable moves.")
						sleep(20)
						if(pmove && pmove.turn_counter)
							pmove.turn_counter = 0
						if(pmove && pmove.name == "RAGE")
							P.strmod = max(P.strmod-pmove.usage,-6)
							pmove.usage = 0
						pmove = pstrug
						if(!pvp)
							process_turn()
						else
							PVP_option = pmove

				if("21")
					var/obj/ITEMS/a=input("What item will you use?","Use Item")in usr.contents
					if(!a)
						usr<<"<font color=yellow>You don't have any items!"
					if(a.name=="Pokeball")
						a.amt--;call(/obj/ITEMS/proc/Update)(a)
						usr<<"<font color=yellow>[usr.name] uses a [a.name] on [E.name]!"
						var/e = 0
						if(E.HP >= 20)
							e = rand(1,10)
						if(E.HP >= 10)
							e = rand(1,3)
						if(E.HP < 10)
							e = rand(1,2)
						if(e != 1)
							usr<<"<font color=red>Foe [E.name] broke free!"
							if(a.amt<=0)del a
							spawn()turn_end()
						else
							usr<<"<font color=green>You caught Foe [E.name]!"
							if(a.amt<=0)del a
							add_to_party()
							end_battle()
					if(a.name=="Potion")
						a.amt--;call(/obj/ITEMS/proc/Update)(a)
						usr<<"[usr.name] uses a [a.name] on [P.name]!"
						P.HP = P.MAX_HP
						if(a.amt<=0)del a
						turn_end()
					C.noscroll = 0
					C.noinput = 0
					//C.pack.draw_give_text(C,"Hello!")
					sleep(10)
					C.screen -= C.pack.text_window_text
					C.noscroll = 0
					C.noinput = 0
					return
					screen_stuff = C.screen.Copy()
					C.screen.Cut()
					//C.pack.open_item_menu(C)


				if("12")
					C.pkmn.open2()
					return
					C.pkmn.open()

				if("22")
					if(E.id || E.meanlook || E.ingrain || pvp)
						//C.screen.Remove(boptions,mbacking,minfo)
						//minfo.Cut()
						//del ocurs
						//del mcurs
						C.noinput = 1
						C.noscroll = 1
						C.pack.draw_give_text(C,"Can# escape!")
						sleep(20)
						C.screen -= C.pack.text_window_text
						C.noscroll = 0
						C.noinput = 0
						first = null
						//C.screen += boptions
						//ocurs = new(null,8,3,17,-17)
						//C.screen += ocurs

					else
						C.screen.Remove(boptions,mbacking,minfo)
						minfo.Cut()
						del ocurs
						del mcurs
						C.noinput = 1
						C.noscroll = 1
						if(prob(100))
							C.pack.draw_give_text(C,"Got away safely.")
							sleep(20)
							end_battle()
						else
							C.pack.draw_give_text(C,"Can# escape!")
							sleep(20)
							//first = P
							//get_enemy_move()
							//enemy_turn()




		start(var/mob/pokemon/list/L)
			for(var/mob/pokemon/Pok in owner.pokemon)
				if(Pok.HP > 0 && !P)
					P = Pok

				Pok.itype1 = Pok.type1
				Pok.itype2 = Pok.type2
				Pok.iability = Pok.ability
				if(Pok.held)
					Pok.istore = Pok.held.type
			//C.view = "15x15"
			if(!L || !L.len)
				E = set_pokemon("articuno",4)
				tpokemon += E
				E.itype1 = E.type1
				E.itype2 = E.type2
			else
				tpokemon = L
				E = tpokemon[1]
				E.itype1 = E.type1
				E.itype2 = E.type2
			//battle/backing.dmi
			//world << "HERE"
			var/xmax = 14
			var/ymax = 9
			for(var/_y=0;_y<=ymax;_y++)
				for(var/_x=0;_x<=xmax;_x++)
					backing += new/obj/bbacking(null,_x,_y,"[_x],[_y]",'battle/backingnew.dmi')
			C.screen += backing
			/*P = owner.pokemon[1]
			E = L[1]
			draw_player_pic2()
			draw_enemy_pic2()
			draw_player_name2()
			draw_enemy_name2()
			draw_player_level2()
			draw_enemy_level2()
			draw_player_hp2()
			draw_enemy_hp2()
			add_options2()
			draw_moves2()
			return*/
			/*var/list/states = icon_states('battle/backing.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				backing += new/obj/bbacking(null,_x,_y,state)


			for(var/i = 0;i<=14;i++)
				backing += new/obj/bbacking(null,i,14,"0,13")*/
			//Draw the balls
			/*var/_x = 10
			var/_y = 7
			var/px = -27
			var/py = -8
			for(var/i=1;i<=6;i++)
				var/state = "ball"
				if(i <= owner.pokemon.len)
					var/mob/pokemon/Pok = owner.pokemon[i]
					if(Pok.HP == 0)
						state = "balldead"
				else
					state = "none"

				balls += new/obj/misc(null,_x,_y,px,py,state)
				px += 24*/
			//px = -1
			//py = 26
			//Draw enemy picture
			//********************/
			//E.pic_icon = 'testing.dmi'
			draw_enemy_pic()

			/*****************************/
			//C.screen += backing
			//C.screen += balls
			/*var/status = "Wild"
			if(E.id)status = "Enemy"
			C.pack.draw_give_text(C,"[status] [E.name]*appeared!")
			//Draw picon
			//Perfect
			var/list/states = icon_states('iconsb/16.dmi')
			for(var/y=0;y<=4;y++)
				for(var/x=0;x<=5;x++)
					if(!("[x+77],[y]") in states)
						continue
					ppic += new/obj/pkmnpicture(null,1+x,6+y,0,0,"[x+77],[y]",'iconsb/16.dmi',MOB_LAYER+2)
			C.screen += ppic*/
			//Player initially
			//Wait for input
			/*tadv = new
			tadv.active = 1
			C.noscroll = 1
			while(tadv.active)
				sleep(2)
			C.noinput = 1
			C.screen -= ppic
			ppic.Cut()*/
			//Need to get first alive pokemon


			//C.screen -= balls
			C.pack.draw_give_text(C,"Go! [P.name]!",MOB_LAYER+2)
			sleep(10)
			//Draw the HP thing too
			/*
			_x = 9
			for(var/i=1;i<=7;i++)
				var/obj/I = new/obj/hpmeter(null,_x++,8,-16,-8,"meter[i]",MOB_LAYER+2)
				C.screen += I
				backing += I
			//Enemy swoosh
			states = icon_states('battle/eswoosh.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				_x = text2num(copytext(state,1,pos))
				_y = text2num(copytext(state,pos+1))

				var/obj/I = new/obj/eswoosh(null,_x+2,_y+13,-5,-29,state)
				swoosh += I
				C.screen += I*/

			partic += P
			//Only need to update the bar and numbers
			C.screen -= C.pack.text_window_text
			//balls.Cut()
			C.pack.text_window_text.Cut()
			draw_battle_screen()
			PVP_ability(P)
			PVP_ability(E)
			P.turn_in = 1
			E.turn_in = 1
			turn_start()


		do_exp_gain()
			//NO MORE BIG STAT EXPERIENCE
			C.screen.Remove(ehp,elev,ename)
			ehp.Cut()
			elev.Cut()
			ename.Cut()
			var/fact = (E.id)?(1.5):(1)
			var/texp = round((E.get_info(E.level,"baseexp") * E.level * fact) / 7)
			var/acount = 0
			for(var/mob/pokemon/Po in partic)
				acount += (Po.HP > 0)

			for(var/mob/pokemon/Po in partic)
				if(Po.HP <= 0)continue
				if(Po.level == 100)continue
				fact = (Po.id == owner.id)?(1):(1.5)
				var/_exp = round((texp/acount)*fact)
				C.pack.draw_give_text(C,"[Po.name] gained*[_exp] Exp. Points!")
				Po.exp += _exp
				//Needs effort points
				/*Po.HP_exp = min(Po.HP_exp+round((E.base_HP/acount)),65502)
				Po.attack_exp = min(Po.attack_exp+round((E.base_attack/acount)),65502)
				Po.defense_exp = min(Po.defense_exp+round((E.base_defense/acount)),65502)
				Po.speed_exp = min(Po.speed_exp+round((E.base_speed/acount)),65502)
				Po.spec_atk_exp = min(Po.spec_atk_exp+round((E.base_spec_attack/acount)),65502)
				Po.spec_def_exp = min(Po.spec_def_exp+round((E.base_spec_defense/acount)),65502)*/
				//sleep(10)
				if(Po == P)
					draw_exp_bar()

				sleep(10)
				var/lev = 0
				while(Po.exp >= get_nextlev_exp(Po.growth,Po.level+1))
					Po.level++
					lev = 1
				if(lev)
					Po.level_up(C,owner.pokemon.Find(Po))

				sleep(10)

			sleep(10)

		end_battle()
			if(payout)
				owner.gold += payout
				C.pack.draw_give_text(C,"Gained [payout]!")
				sleep(10)

			C.screen -= C.pack.text_window_text
			C.screen -= yncurs
			C.screen.Remove(pexp,php,pname,ppic,plev,phpbar,backing,boptions,mbacking,minfo,swoosh,pstat)
			C.screen.Remove(ehp,elev,ename,epic,estat)
			ehp.Cut()
			elev.Cut()
			ename.Cut()
			epic.Cut()
			estat.Cut()
			swoosh.Cut()
			pexp.Cut()
			php.Cut()
			pname.Cut()
			ppic.Cut()
			plev.Cut()
			phpbar.Cut()
			pstat.Cut()
			backing.Cut()
			boptions.Cut()
			mbacking.Cut()
			minfo.Cut()
			del ocurs
			del mcurs
			del yncurs
			del scurs
			C.view = "15x10"
			C.screen.Remove(C.pack.text_window_text,C.pack.text_window)
			C.pack.text_window_text.Cut()
			C.pack.text_window.Cut()
			C.noinput = 0
			C.noscroll = 0
			for(var/mob/pokemon/P in owner.pokemon)
				reset_stats(P)
			owner.invisibility = 0
			owner.density = 1
			/*owner.pokemon.Cut()
			owner.pokemon = random_team()
			for(var/mob/pokemon/N in owner.pokemon)
				N.trainer = owner
				N.id = owner.id*/
			del src
	Del()
		C.screen -= C.pack.text_window_text
		C.screen.Remove(pexp,php,pname,ppic,plev,phpbar,backing,boptions,mbacking,minfo,swoosh,pstat)
		C.screen.Remove(ehp,elev,ename,epic,estat)
		ehp.Cut()
		elev.Cut()
		ename.Cut()
		epic.Cut()
		estat.Cut()
		swoosh.Cut()
		pexp.Cut()
		php.Cut()
		pname.Cut()
		ppic.Cut()
		plev.Cut()
		phpbar.Cut()
		pstat.Cut()
		backing.Cut()
		boptions.Cut()
		mbacking.Cut()
		minfo.Cut()
		del ocurs
		del mcurs
		C.view = "15x10"
		C.screen.Remove(C.pack.text_window_text,C.pack.text_window)
		C.pack.text_window_text.Cut()
		C.pack.text_window.Cut()
		C.noinput = 0
		C.noscroll = 0
		for(var/mob/pokemon/P in owner.pokemon)
			reset_stats(P)
			P.status = 0
			P.sstatus = 0
			P.HP = P.MAX_HP
			for(var/obj/attack/A in P.moves)
				A.reset()
				A.PP = A.max_PP
		owner.invisibility = 0
		owner.density = 1
		..()

obj
	byesno
		layer = MOB_LAYER+3

		New(loc,_x,_y,px,py,is,_icon,_layer)
			..()
			screen_loc = "[_x]:[px],[_y]:[py]"
			icon = _icon
			icon_state = is
			if(_layer)layer = _layer
	byesnocurs
		layer = MOB_LAYER+4
		var/at_which = 1
		var/status = 1 	//1 for wild out 2 for trainer pokemon out
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		New(loc,_x,_y,px,py)
			..()
			src._y = _y
			src.py = py
			src._x = _x
			src.px = px
			screen_loc = "[_x]:[px],[_y]:[py]"

		proc
			up()
				if(at_which == 1)return
				screen_loc = "[_x]:[px],[++_y]:[py]"
				at_which = 1
			down()
				if(at_which == 2)return
				screen_loc = "[_x]:[px],[--_y]:[py]"
				at_which = 2

	eswoosh
		icon = 'battle/eswoosh.dmi'
		layer = MOB_LAYER+2
		New(loc,_x,_y,px,py,state)
			..()
			icon_state = state
			screen_loc = "[_x]:[px],[_y]:[py]"

	textadv
		var/active = 0

	mbacking
		layer = MOB_LAYER+7
		icon = 'battle/movesnew.dmi'

		New(loc,_x,_y,px,py,state,_icon)
			..()
			icon_state = state
			screen_loc = "[_x+1],[_y+1]:[py]"

	bbacking
		layer = MOB_LAYER+1
		icon = 'battle/backing.dmi'

		New(loc,_x,_y,state,_icon)
			..()
			icon_state = state
			screen_loc = "[_x+1],[_y+1]"
			if(_icon)icon = _icon
	optcurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		layer = MOB_LAYER+3//5
		var/aty = 1
		var/atx = 1
		New(loc,_x1,_y1,px1,py1)
			..()
			_x = _x1
			_y = _y1
			px = px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"

		proc
			left()
				if(atx == 1)return
				atx--
				_x -= 3
				px -= 16
				screen_loc = "[_x]:[px],[_y]:[py]"
			right()
				if(atx == 2)return
				atx++
				_x += 3
				px += 16
				screen_loc = "[_x]:[px],[_y]:[py]"
			up()
				if(aty == 1)return
				aty--
				py += 32
				screen_loc = "[_x]:[px],[_y]:[py]"
			down()
				if(aty == 2)return
				aty++
				py -= 32
				screen_loc = "[_x]:[px],[_y]:[py]"
	movcurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		layer = MOB_LAYER+8
		var/aty = 1
		var/atx = 1
		var/mob/player/own
		var/select
		New(loc,_x1,_y1,px1,py1,_own)
			..()
			own = _own
			_x = _x1
			_y = _y1
			px = px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"

		proc
			//Need to restrict going to a non-move
			up()
				if(aty == 1)return
				aty--
				py += 32
				screen_loc = "[_x]:[px],[_y]:[py]"
				own.client.battle.draw_move_info(own.client.battle.P.moves[(atx==2)?(2):(1)])
			down()
				if(aty == 2)return
					//Go to the top of the list
				if(own.client.battle.P.moves.len < 3)return
				if(atx == 2 && own.client.battle.P.moves.len < 4)return
				aty++
				py -= 32
				screen_loc = "[_x]:[px],[_y]:[py]"
				own.client.battle.draw_move_info(own.client.battle.P.moves[(atx==2)?(4):(3)])

			left()
				if(atx == 1)return
				atx--
				_x -= 4
				px -= 16
				screen_loc = "[_x]:[px],[_y]:[py]"
				own.client.battle.draw_move_info(own.client.battle.P.moves[(aty==2)?(3):(1)])

			right()
				if(atx == 2)return
				if(own.client.battle.P.moves.len < 2)return
				atx++
				_x += 4
				px += 16
				screen_loc = "[_x]:[px],[_y]:[py]"
				own.client.battle.draw_move_info(own.client.battle.P.moves[(aty==2)?(4):(2)])
	bopt
		icon = 'battle/boptionnew.dmi'
		layer = MOB_LAYER+2//4

		New(loc,_x,_y,px,py,state)
			..()
			icon_state = state
			screen_loc = "[_x]:[px],[_y]:[py]"
	misc
		icon = 'misc.dmi'
		layer = MOB_LAYER+2

		New(loc,_x,_y,px,py,is)
			..()
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	switchb
		icon = 'battle/switch.dmi'
		layer = MOB_LAYER+7

		New(loc,_x,_y,px,py,is)
			..()
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	imenu
		layer = MOB_LAYER+7
		New(loc,_x,_y,px,py,_icon,is)
			..()
			icon = _icon
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	swcurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		var/at_which = 1
		layer = MOB_LAYER+8

		New(loc,_x1,_y1,px1,py1)
			..()
			_x = _x1
			_y = _y1
			px = px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"

		proc
			up()
				if(at_which == 1)return
				at_which--
				//py -= 16
				_y++
				screen_loc = "[_x]:[px],[_y]:[py]"

			down()
				if(at_which == 3)return
				at_which++
				//py += 16
				_y--
				screen_loc = "[_x]:[px],[_y]:[py]"

	itemcurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		var/at_which = 1
		var/blim = 0
		layer = MOB_LAYER+9
		New(loc,_x1,_y1,px1,py1)
			..()
			_x = _x1
			_y = _y1
			px = px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"

		proc
			up()
				if(at_which == 1)return
				at_which--
				py += 16
				_y++
				screen_loc = "[_x]:[px],[_y]:[py]"

			down()
				if(at_which == blim)return
				at_which++
				py -= 16
				_y--
				screen_loc = "[_x]:[px],[_y]:[py]"

	ball
		//icon = 'misc.dmi'
		//icon_state = "capball"
		icon = 'misc.dmi'
		icon_state = "capball"
		screen_loc = "12,12"
		layer = MOB_LAYER+10




