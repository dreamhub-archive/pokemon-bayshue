#define DEBUG
//This file needs to handle drawing the backpack menus and menus for battle
//Possibly with the same code
//Little pieces that show which bag. Need a separate list() and just change the icon states.

//These client procs are going to be used for MANY things including movement
//Going to need some procs and a switch() maybe to clean things up

//mob/verb/add_item()
//	client.pack.add_item(/obj/items/items/protein,1)



client
	proc/handle_move_stuff()
		if(pkmn.yncurs.mcurs)
			noscroll = 1
			noinput = 1
			screen -= pkmn.moves
			screen -= pkmn.yncurs.mcurs
			screen -= pkmn.yes_no
			screen -= pkmn.yncurs
			var/obj/attack/A = pkmn.yncurs.P.moves[pkmn.yncurs.mcurs.at_which]
			if(A.name in global.hms)

				pack.draw_give_text(src,"HM moves can# be*forgotten now.")
				screen.Add(pack.text_window,pack.text_window_text)
				sleep(20)
				pack.draw_give_text(src,"Which move should*be forgotten?")
				screen.Add(pack.text_window,pack.text_window_text)
				noscroll = 0
				noinput = 0
				screen += pkmn.moves
				screen += pkmn.yncurs.mcurs
				screen += pkmn.yes_no
				screen += pkmn.yncurs
				return

			pkmn.yes_no.Cut()
			pkmn.moves.Cut()
			pack.draw_give_text(src,"[pkmn.yncurs.P.name] forgot*[A.name]...")
			screen.Add(pack.text_window,pack.text_window_text)
			sleep(20)
			pack.draw_give_text(src,"And learned*[pkmn.yncurs._move.name].")
			screen.Add(pack.text_window,pack.text_window_text)
			pkmn.yncurs.P.moves += pkmn.yncurs._move
			pkmn.yncurs.P.moves -= A
			pkmn.yncurs.P.moves.Swap(pkmn.yncurs.mcurs.at_which,pkmn.yncurs.P.moves.len)
			pack.curs.learned_move = 1
			del A
			del pkmn.yncurs.mcurs
			del pkmn.yncurs
			return

		if(pkmn.yncurs.state == "del")
			//Yes
			if(pkmn.yncurs.at_which == 1)
			//No
				//Need to draw moves
				var/list/states = icon_states('movebacking.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))
					pkmn.moves += new/obj/movebacking(null,_x+4,_y+6,24,-4,state,MOB_LAYER+12)

				var/x = 6
				var/y = 12
				var/px = 8
				var/py = -22
				for(var/i=1;i<=4;i++)
					var/obj/attack/A = pkmn.yncurs.P.moves[i]
					pkmn.moves += draw_text(x,y,px,py,A.name,MOB_LAYER+13)
					y--
					py -= 16
				screen += pkmn.moves
				pkmn.yncurs.mcurs = new(null,5,11,2,6)
				screen += pkmn.yncurs.mcurs
				pkmn.yncurs.can_close = 1

			else
				pack.draw_give_text(src,"Stop learning*[pkmn.yncurs._move.name]?")
				screen.Add(pack.text_window,pack.text_window_text)
				pkmn.yncurs.up()
				pkmn.yncurs.state = "stop"
		else
			if(pkmn.yncurs.at_which == 1)
				pack.draw_give_text(src,"[pkmn.yncurs.P.name] didn#*get [pkmn.yncurs._move.name].")
				screen.Add(pack.text_window,pack.text_window_text)
				screen -= pkmn.yes_no
				screen -= pkmn.yncurs
				pkmn.yes_no.Cut()
				noinput = 1
				noscroll = 1
				del pkmn.yncurs._move
				del pkmn.yncurs

			else
				pkmn.yncurs.state = "del"
				pkmn.yncurs.up()
				pack.draw_give_text(src,"Delete a move and*get [pkmn.yncurs._move.name]?")
				screen.Add(pack.text_window,pack.text_window_text)

	Northeast()return
	Southeast()return
	Southwest()return
	Northwest()
		if(battle && battle.scurs && statm.active)
			//world << "here232"
			if(statm.active && statm.scroll)
				statm.close()
				if(pkmn.scurs)pkmn.scurs.active = 1
				return
			if(statm.active && !statm.scroll)
				statm.close_desc()
				return
		if(battle && battle.scurs && !statm.active)
			//Close battle submenu
			screen -= battle.oswitch
			battle.oswitch.Cut()
			del battle.scurs
			return

		if(pkmn.active && pkmn.S.active)
			if(battle && battle.forced)return
			if(pkmn.S.active == 2)return
			pkmn.close()
			if(battle && battle.yncurs)
				screen += battle.yncurs
				screen += pack.text_window_text
			return
		if(battle && battle.mcurs && !battle.mcurs.select)
			screen.Remove(battle.minfo,battle.mbacking,battle.mcurs)
			battle.minfo.Cut()
			del battle.mcurs
			return
		if(quests.mainc)
			quests.mainc.at_which = 6
			quests.main_select()
			return
		if(pkmn.scurs && pkmn.scurs.active)
			pkmn.close_submenu()
			return
		if(can_stop_evo)
			evostop = 1
			can_stop_evo = 0
			return

		if(pkmn.ppcurs)
			screen.Remove(pack.text_window,pack.text_window_text)
			pack.text_window.Cut()
			pack.text_window_text.Cut()
			screen -= pkmn.moves
			screen -= pkmn.ppcurs
			pkmn.moves.Cut()
			del pkmn.ppcurs
			pkmn.window_draw("Use on which <>?")
			pkmn.curs.icon_state = "blackitemcursor"
			return

		if(noclose)return
		if(pack.tdigitl)
			noclose = 1
			screen -= pack.tossmenu
			pack.tossmenu.Cut()
			screen.Remove(pack.tdigitl,pack.tdigitr)
			del pack.tdigitl
			del pack.tdigitr
			pack.tosscounter = 0
			pack.curs.icon_state = "reditemcursor"
			var/obj/items/O = pack.displayed_items[pack.curs.at_which]
			pack.draw_description(O.desc,src)
			return

		if(pkmn.yncurs)
			if(pkmn.yncurs.can_close)
				//Looks good
				pkmn.yncurs.can_close = 0
				screen -= pkmn.yncurs.mcurs
				screen -= pkmn.moves
				del pkmn.yncurs.mcurs
				pkmn.moves.Cut()
				pack.draw_give_text(src,"Stop learning*[pkmn.yncurs._move.name]?")
				screen.Add(pack.text_window,pack.text_window_text)
				pkmn.yncurs.state = "stop"

			return
		if(statm.active && statm.scroll)
			statm.close()
			if(pkmn.scurs)pkmn.scurs.active = 1
			return
		if(statm.active && !statm.scroll)
			statm.close_desc()
			return
		/*if(pkmn.mvcurs)
			pkmn.close_moves()
			return*/

	Center()
		//If this is cancel, just close the menu
		//Separated out the cases so far...
		//Needs to be a better way
		if(noinput)return
		if(statm && statm.active)
			if(statm.wind != 3)return
			statm.move_input()
			return
		if(comp && comp.compc)
			comp.get_option()
			return

		if(quests && quests.mainc)
			quests.main_select()
			return

		if(quests && quests.yncurs)
			quests.yes_no_handle()
			return
		if(battle && battle.yncurs && !pkmn.S)
			battle.get_yes_no()
			return
		if(battle && battle.icurs)
			battle.packoption()
			return
		if(battle && pack.active && !pkmn.active)
			battle.packmenu()
			return
		if(battle && battle.scurs)

			battle.swoption()
			return
		if(battle && pkmn.yncurs)
			handle_move_stuff()
			return
		if(battle && battle.tadv && battle.tadv.active && !pkmn.yncurs)
			battle.tadv.active = 0
			return
		if(battle && battle.mcurs && !pkmn.yncurs)
			battle.mcurs.select = 1
			battle.use_move()
			return
		if(!pack.active)
			if((battle && battle.ocurs && !pkmn.yncurs) || (battle && battle.forced) || (battle && battle.yn))
				if(!pkmn.active)
					battle.get_option()
				else
					//world << "Battle pkmn menu"
					battle.pkmnmenu()
					//world << "PKMN menu"
				return

		if(pack.active == 10)
			if(pack.yesno_curs)
				//Check to see...
				//Yes/no to swap items
				//8 yes
				//7 no
				if(pack.yesno_curs._y == 8)
					noinput = 1
					screen -= pack.yesnomenu
					screen -= pack.yesno_curs
					pack.yesnomenu.Cut()
					del pack.yesno_curs
					noscroll = 1
					pack.item_swap(src,pkmn.curs.at_which)
					noscroll = 0
				else
					screen -= pack.yesnomenu
					screen -= pack.yesno_curs
					pack.yesnomenu.Cut()
					del pack.yesno_curs

				screen -= pack.text_window
				screen -= pack.text_window_text
				pack.text_window.Cut()
				pack.text_window_text.Cut()
				pack.curs.icon_state = "reditemcursor"
				var/old_act = pack.active
				pack.close_item_menu(src)
				if(old_act == 10)
					screen.Add(pkmn.mlist,pkmn.curs,pkmn.window_text,pkmn.cancel,pkmn.pos[1],pkmn.pos[2],pkmn.pos[3],pkmn.pos[4],pkmn.pos[5],pkmn.pos[6])
					for(var/i=1;i<=6;i++)
						screen.Add(pkmn.hp[i],pkmn.lev[i])
					pkmn.curs.icon_state = "blackitemcursor"
					pkmn.active = 1
				noinput = 0
				return

		if(pkmn.active)
			pkmn.get_input("input")
			return
			/*
			if(pkmn.ppcurs)
				if(pkmn.ppcurs.state == "ppup")
					var/mob/player/Pl = mob
					var/mob/pokemon/P = Pl.pokemon[pkmn.curs.at_which]
					var/obj/attack/A = P.moves[pkmn.ppcurs.at_which]
					noscroll = 1
					noinput = 1
					if(A.usedppup == 3)
						pack.draw_give_text(src,"[A.name]' PP*is maxed out.")
						screen.Add(pack.text_window,pack.text_window_text)
						sleep(20)
						pack.draw_give_text(src,"Raise the PP of*which move?")
						screen.Add(pack.text_window,pack.text_window_text)
						noscroll = 0
						noinput = 0
						return
					else
						screen -= pkmn.moves
						screen -= pkmn.ppcurs
						pkmn.moves.Cut()
						var/obj/items/I = pack.displayed_items[pack.curs.at_which]
						I.dec_item(src,I)
						A.usedppup++
						A.max_PP += round(0.2*A.initPP)
						pack.draw_give_text(src,"[A.name]' PP*increased.")
						screen.Add(pack.text_window,pack.text_window_text)
						del pkmn.ppcurs
						sleep(20)
						pkmn.close()
						screen.Remove(pack.text_window,pack.text_window_text)
						pack.text_window.Cut()
						pack.text_window_text.Cut()
						noscroll = 0
						noinput = 0
						return


				else
					noscroll = 1
					noinput = 1
					var/mob/player/Pl = mob
					var/mob/pokemon/P = Pl.pokemon[pkmn.curs.at_which]
					var/obj/attack/A = P.moves[pkmn.ppcurs.at_which]
					screen -= pkmn.moves
					screen -= pkmn.ppcurs
					pkmn.moves.Cut()
					var/healed = 0
					if(A.PP < A.max_PP)
						var/obj/items/I = pack.displayed_items[pack.curs.at_which]
						I.dec_item(src,I)
						A.PP = min(A.PP+pkmn.ppcurs.amt,A.max_PP)
						pack.draw_give_text(src,"PP was restored.")
						screen.Add(pack.text_window,pack.text_window_text)
						//**************PP of a move was restored***********/
						//If in battle, this is our turn
						healed = 1
					else
						pack.draw_give_text(src,"It won# have any*effect.")
						screen.Add(pack.text_window,pack.text_window_text)
					del pkmn.ppcurs
					sleep(20)
					pkmn.close()
					screen.Remove(pack.text_window,pack.text_window_text)
					pack.text_window.Cut()
					pack.text_window_text.Cut()
					noscroll = 0
					noinput = 0
					if(battle && healed)
						pack.close_item_menu(src)
						screen += battle.screen_stuff
						screen -= battle.extra
						battle.extra.Cut()
						screen.Remove(battle.boptions,battle.mbacking,battle.minfo)
						battle.minfo.Cut()
						del battle.ocurs
						del battle.mcurs
						noinput = 1
						noscroll = 1
						battle.screen_stuff.Cut()
						//battle.get_enemy_move()
						//battle.first = P
						//spawn()battle.enemy_turn()
					return
			if(pkmn.yncurs)
				handle_move_stuff()
				return
			if(pkmn.mvcurs)
				//Switch moves
				if(pkmn.mvcurs.start)
					pkmn.mvcurs.end = pkmn.mvcurs.at_which
					pkmn.move_switch()
				else
					noclose = 1
					pkmn.mvcurs.start = pkmn.mvcurs.at_which
					pkmn.mvcurs.hold = new
					pkmn.mvcurs.hold.screen_loc = pkmn.mvcurs.screen_loc
					screen += pkmn.mvcurs.hold
					screen.Remove(pkmn.movedesc,pkmn.atkp,pkmn.typep,pkmn.typeT)
					var/x = 2
					var/y = 5
					var/px = -8
					var/py = 10
					var/wheret = "Where?"
					for(var/i=1;i<=length(wheret);i++)
						pkmn.where += draw_text(x,y,px,py,wheret,MOB_LAYER+9)
					screen += pkmn.where




				return
			if(pkmn.mcurs)
				//I think this is looking good
				pkmn.mcurs.end = pkmn.mcurs.at_which
				pkmn.do_switch()
				return

			if(pkmn.scurs)
				pkmn.process_submenu()

				return
			//If pack is also active we're giving OR using
			//Need to decide which

			if(pack.active)
				//Do give
				//Need to get
				if(pack.yesno_curs)
					//Check to see...
					//Yes/no to swap items
					//8 yes
					//7 no
					if(pack.yesno_curs._y == 8)
						noinput = 1
						screen -= pack.yesnomenu
						screen -= pack.yesno_curs
						pack.yesnomenu.Cut()
						del pack.yesno_curs
						noscroll = 1
						pack.item_swap(src,pkmn.curs.at_which)
						noscroll = 0
					else
						screen -= pack.yesnomenu
						screen -= pack.yesno_curs
						pack.yesnomenu.Cut()
						del pack.yesno_curs

					screen -= pack.text_window
					screen -= pack.text_window_text
					pack.text_window.Cut()
					pack.text_window_text.Cut()
					pkmn.close()
					noinput = 0
					pack.curs.icon_state = "reditemcursor"
					return
				//This is where input when using/giving items is trapped
				var/mob/player/P = mob
				if(pkmn.curs._y == (13 - (P.pokemon.len*2)))
					pkmn.close()
					if(pack.active)
						pack.curs.icon_state = "reditemcursor"
						var/obj/items/I = pack.displayed_items[pack.curs.at_which]
						pack.draw_description(I.desc,src)
					return

				if(pkmn.curs.state == "give")
					noinput = 1
					if(pack.do_give(src,pkmn.curs.at_which))
						pkmn.close()
					noinput = 0
					return
				else
					//Do use
					var/obj/items/I = pack.displayed_items[pack.curs.at_which]
					var/mob/pokemon/Pok = P.pokemon[pkmn.curs.at_which]
					noinput = 1
					noscroll = 1
					if(I.use(src,Pok))
						//We're here with Ether/Max Ether... Not sure what this is about...
						return
					if(!I)
						I = pack.displayed_items[pack.curs.at_which]
					pkmn.close()
					screen.Remove(pack.text_window,pack.text_window_text)
					pack.text_window.Cut()
					pack.text_window_text.Cut()
					noscroll = 0
					noinput = 0
					pack.curs.icon_state = "reditemcursor"
					pack.draw_description(I.desc,src)
					if(battle)
						//End turn
						pack.close_item_menu(src)
						screen += battle.screen_stuff
						screen -= battle.extra
						battle.extra.Cut()
						screen.Remove(battle.boptions,battle.mbacking,battle.minfo)
						battle.minfo.Cut()
						del battle.ocurs
						del battle.mcurs
						noinput = 1
						noscroll = 1
						battle.screen_stuff.Cut()
						//battle.get_enemy_move()
						//battle.first = P
						//spawn()battle.enemy_turn()
					return

			var/mob/player/P = mob
			if(pkmn.curs._y == (13 - (P.pokemon.len*2)))
				pkmn.close()
				return

			pkmn.open_submenu()
			return*/

		if(pack.active)
			if(pack.yesno_curs)
				if(pack.yesno_curs.state == "tm")
					screen -= pack.yesnomenu
					screen -= pack.yesno_curs
					pack.yesnomenu.Cut()
					if(pack.yesno_curs.at_which == 1)
						pkmn.open()
						var/mob/player/P = mob
						for(var/i=1;i<=P.pokemon.len;i++)
							pkmn.draw_hp(i,0,0,0,1)
							screen += pkmn.hp[i]
						pkmn.window_draw("Teach which <>?")
					else
						pack.curs.icon_state = "reditemcursor"
						var/obj/items/O = pack.displayed_items[pack.curs.at_which]
						pack.draw_description(O.desc,src)

					del pack.yesno_curs
					return

				if(pack.yesno_curs._y == 7)
					for(var/obj/O in pack.yesnomenu)
						pack.yesnomenu -= O
						del O

					del pack.yesno_curs
					pack.curs.icon_state = "reditemcursor"
					var/obj/items/O = pack.displayed_items[pack.curs.at_which]
					pack.draw_description(O.desc,src)
				else
					//Throw it away and update display
					noinput = 1
					var/obj/items/O = pack.displayed_items[pack.curs.at_which]
					O.how_many -= pack.yesno_curs.num
					//Still have some left
					for(var/obj/I in pack.yesnomenu)
						pack.yesnomenu -= I
						del I



					pack.draw_description("Threw away*[O.name](S).",src)
					screen -= pack.yesno_curs
					sleep(15)
					if(O.how_many != 0)
						O.update_amt()
						pack.draw_description(O.desc,src)
					else
						//Need to adjust item listing
						//Dicey here
						//We need to keep saved positions, but we're remvoing an item...
						//We need to reconstruct the display listing

						//Same as using last item

						//Looks good. :)
						pack.remove_item(src)


					del pack.yesno_curs
					pack.curs.icon_state = "reditemcursor"
					noinput = 0
				return

			if(pack.tosscounter)
				//Throw away this many
				var/obj/items/O = pack.displayed_items[pack.curs.at_which]
				pack.draw_description("Throw away [pack.tosscounter]*[O.name](S)?",src)

				for(var/obj/I in pack.tossmenu)
					pack.tossmenu -= I
					del I
				del pack.tdigitl
				del pack.tdigitr
				//Add in yes/no menu and add new cursor. Uggh.

				var/list/states = icon_states('yesno.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))
					pack.yesnomenu += new/obj/yesno(null,_x,_y,'yesno.dmi')
				screen += pack.yesnomenu
				pack.yesno_curs = new(null,8)
				pack.yesno_curs.state = "item"
				pack.yesno_curs.num = pack.tosscounter
				pack.tosscounter = 0
				screen += pack.yesno_curs
				return

			if(pack.scurs)
					//submenu action
					//Ooh, need to check which type of menu, too
				switch(pack.scurs._y)
					//For use and give we need ANOTHER screen, this time the pokemon listing
					//Looks the same as normal listing; do that one first then adapt
					if(10)
						//Always use
						var/mob/player/Pl = mob
						var/obj/items/items/I = pack.displayed_items[pack.curs.at_which]

						if(istype(I,/obj/items/tms))
							var/obj/items/tms/T = I
							pack.close_submenu()
							pack.draw_description("Teach [T.move_name]*to a POK@MON?",src)
							//Need yes/no
							var/list/states = icon_states('yesno.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))
								pack.yesnomenu += new/obj/yesno(null,_x,_y,'yesno.dmi',MOB_LAYER+6)
							pack.curs.icon_state = pack.curs.icon_state + "outline"
							screen += pack.yesnomenu
							pack.yesno_curs = new(null,8,MOB_LAYER+7)
							pack.yesno_curs.state = "tm"
							screen += pack.yesno_curs

							return
						pack.close_submenu()
						pkmn.open()
						pkmn.window_draw("Use on which <>?")

						if(findtext(I.desc,"Evolves"))
							for(var/i=1;i<=Pl.pokemon.len;i++)
								pkmn.draw_hp(i,0,0,I.stonen)
								screen += pkmn.hp[i]
					if(9)
						//Give:always give
						pack.give(src)
					if(8)
						//Could be cancel...
						//Toss
						//Add the toss counter
						//Also up/down changes the amount now...
						//Tossing looks good
						var/obj/items/items/I = pack.displayed_items[pack.curs.at_which]
						if(I.submenu == "ugc.dmi")
							pack.close_submenu()
							return
						if(pack.scurs.tlimit == 8)
							//var/mob/player/Pl = mob
							//var/obj/items/items/I = pack.displayed_items[pack.curs.at_which]
							if(istype(I,/obj/items/tms))
								var/obj/items/tms/T = I
								pack.close_submenu()
								pack.draw_description("Teach [T.move_name]*to a POK@MON?",src)
								//Need yes/no
								var/list/states = icon_states('yesno.dmi')
								for(var/state in states)
									var/pos = findtext(state,",")
									var/_x = text2num(copytext(state,1,pos))
									var/_y = text2num(copytext(state,pos+1))
									pack.yesnomenu += new/obj/yesno(null,_x,_y,'yesno.dmi',MOB_LAYER+6)
								pack.curs.icon_state = pack.curs.icon_state + "outline"
								screen += pack.yesnomenu
								pack.yesno_curs = new(null,8,MOB_LAYER+7)
								pack.yesno_curs.state = "tm"
								screen += pack.yesno_curs

								return

							noscroll = 1
							noinput = 1
							pack.close_submenu()
							pack.curs.icon_state = pack.curs.icon_state + "outline"
							pack.draw_description("This isn# the*time to use that!",src)
							sleep(20)
							pack.curs.icon_state = "reditemcursor"
							var/obj/items/O = pack.displayed_items[pack.curs.at_which]
							pack.draw_description(O.desc,src)
							noscroll = 0
							noinput = 0
						else
							pack.draw_description("Throw away how*many?",src)
							pack.tosscounter = 1
							var/list/states = icon_states('toss.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))
								pack.tossmenu += new/obj/toss(null,_x,_y,'toss.dmi')
							for(var/obj/O in pack.submenu)
								pack.submenu -= O
								del O

							del pack.scurs
							screen += pack.tossmenu
							//Need tdigits
							//Needs to display: 'Throw away how*many?'
							pack.tdigitl = new(null,0)
							pack.tdigitr = new(null,1)
							screen.Add(pack.tdigitl,pack.tdigitr)
							noclose = 0


					if(7)
						//Quit
						//Looks good
						pack.close_submenu()


				return

			var/obj/items/O = pack.displayed_items[pack.curs.at_which]
			O.select(src)
			return

		var/obj/pball/P = locate() in get_step(mob,mob.dir)
		if(P && !(quests.quests1&STARTER))
			pack.text_window.Cut()
			var/list/states = icon_states('biggertext.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+7)
			screen += pack.text_window
			pack.draw_give_text(src,P.desc)
			states = icon_states('yesno.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				quests.yesno += new/obj/qyesno(null,_x,_y,'yesno.dmi')
			quests.yncurs = new(null,1,2)
			screen += quests.yesno
			screen += quests.yncurs
			noscroll = 0
			noinput = 0
			quests.yncurs.store = P.pkmn
			return

		var/mob/M = locate() in get_step(mob,mob.dir)
		if(M)
			M.talk(src)
			return
		var/obj/sign/S = locate() in get_step(mob,mob.dir)
		if(S)
			S.read_sign(src)
			return

		var/turf/pokecenter/computer/cbottom/Comp = get_step(mob,mob.dir)
		if(istype(Comp))
			comp = new
			comp.C = src
			comp.open()
			return

		//Open the main menu
		if(!battle)
			var/list/states = icon_states('mainmenu.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				quests.main += new/obj/mainpieces(null,_x+11,_y+4,18,16,state)

			//quests.main += draw_text(10,8,0,12,copytext(mob.name,1,8),MOB_LAYER+3)
			quests.mainc = new(null,11,9,15,18)
			screen += quests.main
			screen += quests.mainc


		//world << "main menu!"


	//Gah, need to refine this
	North()
		if(noscroll)return
		if(statm.active)
			if(statm.scroll)return
			statm.bar.up()
			return
		if(comp && comp.compc)
			comp.compc.up()
			return
		if(quests && quests.mainc)
			quests.mainc.up()
			return
		if(quests && quests.yncurs)
			quests.yncurs.up()
			return
		if(battle && battle.yncurs && !pkmn.S)
			battle.yncurs.up()
			return
		if(battle && battle.icurs)
			battle.icurs.up()
			return
		if(battle && pack.active && pkmn.active && !pkmn.ppcurs)
			var/mob/player/P = mob
			pkmn.curs.up(src,P.pokemon.len)
			return
		if(battle && pack.active && !pkmn.ppcurs)
			pack.curs.scroll_up(src,pack)
			return
		if(battle && battle.scurs)
			battle.scurs.up()
			return
		if(battle && pkmn.yncurs)
			if(pkmn.yncurs.mcurs)
				pkmn.yncurs.mcurs.up()
			else
				pkmn.yncurs.up()
			return
		if(battle && battle.mcurs)
			battle.mcurs.up()
			return
		if(battle && battle.ocurs && pkmn.active)
			//Manual switch
			pkmn.get_input("up")
			return
		if(battle && battle.ocurs && !pkmn.ppcurs)
			if(!pkmn.curs)
				battle.ocurs.up()
			else
				var/mob/player/P = mob
				pkmn.curs.up(src,P.pokemon.len)
			return
		//world << "forced"
		if(pkmn.active)

			/*if(pkmn.ppcurs)
				pkmn.ppcurs.up()
				return
			if(pkmn.yncurs)
				if(pkmn.yncurs.mcurs)
					pkmn.yncurs.mcurs.up()
				else
					pkmn.yncurs.up()
				return
			if(pack.active && pack.yesno_curs)
				pack.yesno_curs.up()
				return
			if(pkmn.mvcurs)
				pkmn.mvcurs.up(src)
				return
			if(pkmn.mcurs)
				var/mob/player/P = mob
				pkmn.mcurs.up(src,P.pokemon.len)
				return
			if(pkmn.scurs)
				pkmn.scurs.up()
				return*/
			//world << "hereUP"
			pkmn.get_input("up")
			return
			//var/mob/player/P = mob
			//pkmn.curs.up(src,P.pokemon.len)
			//return

		if(pack.active)
			if(pack.yesno_curs)
				pack.yesno_curs.up()
				return
			if(pack.tosscounter)
				pack.adjust_tdigit("up",pack.displayed_items[pack.curs.at_which])
				return
			if(pack.scurs)
				pack.scurs.up()
				return

			pack.curs.scroll_up(src,pack)
			return
		if(!battle)
			..()

	South()
		if(noscroll)return
		if(statm.active)
			if(statm.scroll)return
			statm.bar.down(statm.P.moves.len)
			return
		if(comp && comp.compc)
			comp.compc.down()
			return
		if(quests && quests.mainc)
			quests.mainc.down()
			return
		if(quests && quests.yncurs)
			quests.yncurs.down()
			return
		if(battle && battle.yncurs && !pkmn.S && !pkmn.ppcurs)
			battle.yncurs.down()
			return
		if(battle && battle.icurs)
			battle.icurs.down()
			return
		if(battle && pack.active && pkmn.active && !pkmn.ppcurs)
			var/mob/player/P = mob
			pkmn.curs.down(src,P.pokemon.len)
			return

		if(battle && pack.active && !pkmn.ppcurs)
			pack.curs.scroll_down(src,pack)
			return
		if(battle && battle.scurs)
			battle.scurs.down()
			return
		if(battle && pkmn.yncurs)
			if(pkmn.yncurs.mcurs)
				pkmn.yncurs.mcurs.down()
			else
				pkmn.yncurs.down()
			return
		if(battle && battle.mcurs)
			battle.mcurs.down()
			return
		if(battle && battle.ocurs && pkmn.active)
			//Manual switch
			pkmn.get_input("down")
			return
		if(battle && battle.ocurs && !pkmn.ppcurs)
			if(!pkmn.curs)
				battle.ocurs.down()
			else
				var/mob/player/P = mob
				pkmn.curs.down(src,P.pokemon.len)
			return
		if(pkmn.active)
			/*if(pkmn.ppcurs)
				pkmn.ppcurs.down()
				return
			if(pkmn.yncurs)
				if(pkmn.yncurs.mcurs)
					pkmn.yncurs.mcurs.down()
				else
					pkmn.yncurs.down()
				return
			if(pack.active && pack.yesno_curs)
				pack.yesno_curs.down()
				return
			if(pkmn.mvcurs)
				pkmn.mvcurs.down(src)
				return
			if(pkmn.mcurs)
				var/mob/player/P = mob
				pkmn.mcurs.down(src,P.pokemon.len)
				return
			if(pkmn.scurs)
				pkmn.scurs.down()
				return*/
			//world << "hereDOWN"
			pkmn.get_input("down")
			return

			/*var/mob/player/P = mob
			pkmn.curs.down(src,P.pokemon.len)
			return*/
		if(pack.active)
			if(pack.yesno_curs)
				pack.yesno_curs.down()
				return
			if(pack.tosscounter)
				pack.adjust_tdigit("down",pack.displayed_items[pack.curs.at_which])
				return
			if(pack.scurs)
				pack.scurs.down()
				return

			pack.curs.scroll_down(src,pack)
			return
		if(!battle)
			..()
	East()
		//When we're in the item, this switches the pocket
		//Switch to ball, TM etc.
		//Save the last menu position
		if(noscroll)return
		if(comp && comp.compc)
			//All depends on status
			if(statm.active)
				statm.right()
				return
			if(comp.compc.status == 2 ||comp.compc.status == 3)comp.compc.right()
			return
		if(quests && (quests.mainc || quests.yncurs))return
		if(battle && battle.yncurs && !pkmn.S)return
		if(battle && battle.icurs)return
		if(battle && pack.active && pkmn.active)return
		if(battle && pack.active)
			pack.pocket = (pack.pocket == 4)?(1):(pack.pocket+1)
			call(pack,pack.pocket_switch[pack.pocket])(src)
			return

		if(battle && battle.mcurs)
			battle.mcurs.right()
			return
		if(battle && battle.scurs && statm.active)
			statm.right()
			return
		if(battle && battle.scurs && pkmn.active && !statm.active)return
		if(battle && battle.ocurs && pkmn.active)
			//Manual switch
			pkmn.get_input("right")
			return
		if(battle && battle.ocurs)
			if(pkmn.active && !statm.active)return
			if(statm.active)
				statm.right()
				return
			battle.ocurs.right()
			return
		if(statm.active)
			statm.right()
			return
		if(pkmn.active)
			//world << "RIGHT"
			pkmn.get_input("right")
			return

		if(pack.active)
			if(pack.yesno_curs)return
			if(pack.tosscounter)return
			if(pack.scurs)
				return
			pack.pocket = (pack.pocket == 4)?(1):(pack.pocket+1)
			call(pack,pack.pocket_switch[pack.pocket])(src)
			return

		if(!battle)
			..()
	West()
		//When we're in the item, this switches the pocket
		//Switch to ball, TM etc.
		//Switch the item listing as well
		//Save last menu position
		if(noscroll)return
		if(comp && comp.compc)
			//All depends on status
			if(statm.active)
				statm.left()
				return
			if(comp.compc.status == 2 ||comp.compc.status == 3)comp.compc.left()
			return
		if(quests && (quests.mainc || quests.yncurs))return
		if(battle && battle.yncurs && !pkmn.S)return
		if(battle && battle.icurs)return
		if(battle && pack.active && pkmn.active)return
		if(battle && pack.active)
			pack.pocket = (pack.pocket == 1)?(4):(pack.pocket-1)
			call(pack,pack.pocket_switch[pack.pocket])(src)
			return
		if(battle && battle.mcurs)
			battle.mcurs.left()
			return
		if(battle && battle.scurs && statm.active)
			statm.left()
			return
		if(battle && battle.scurs && pkmn.active && !statm.active)return
		if(battle && battle.ocurs && pkmn.active)
			//Manual switch
			pkmn.get_input("left")
			return
		if(battle && battle.ocurs)
			if(pkmn.active && !statm.active)return
			if(statm.active)
				statm.left()
				return
			battle.ocurs.left()
			return
		if(statm.active)
			statm.left()
			return
		if(pkmn.active)
			//world << "LEFT"
			pkmn.get_input("left")
			return
		if(pack.active)
			if(pack.yesno_curs)return
			if(pack.tosscounter)return
			if(pack.scurs)
				return
			pack.pocket = (pack.pocket == 1)?(4):(pack.pocket-1)
			call(pack,pack.pocket_switch[pack.pocket])(src)
			return
		if(!battle)
			..()








obj
	yesno
		layer = MOB_LAYER+3

		New(loc,_x,_y,_icon,_layer)
			..()
			screen_loc = "[_x+11]:14,[_y+5]:17"
			icon = _icon
			icon_state = "[_x],[_y]"
			if(_layer)layer = _layer

	tdigit
		layer = MOB_LAYER+4
		icon = 'font.dmi'
		New(loc,dig)
			..()
			icon_state = "[dig]"
			if(dig)
				screen_loc = "14:16,6:13"
			else
				screen_loc = "13:25,6:13"
	letter
		//Description display letters
		layer = MOB_LAYER+1
		//icon = 'font.dmi'
		icon = 'fonts/font.dmi'
		New(loc,_x1,_y1,px1,py1,is,_layer,font)
			..()
			if(font)icon = font
			if(is in list("y","g","p","q",","))py1-=2
			_x = _x1
			_y = _y1
			px = px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"
			icon_state = is
			if(_layer)layer = _layer
	toss
		layer = MOB_LAYER+3
		New(loc,_x,_y,_icon)
			..()
			screen_loc = "[_x+12]:12,[_y+5]:17"
			icon = _icon
			icon_state = "[_x],[_y]"
	option
		layer = MOB_LAYER+3
		New(loc,_x,_y,_icon)
			..()
			screen_loc = "[_x+1],[_y+5]:12"
			icon = _icon
			icon_state = "[_x],[_y]"

	menupieces
		layer = MOB_LAYER+1
		New(loc,_x,_y,_icon,_layer,state)
			..()
			screen_loc = "[_x+1],[_y+1]"
			icon = _icon
			if(state)
				icon_state = state
			else
				icon_state = "[_x],[_y]"

			if(_layer)layer = _layer

	cursor
		icon = 'sprites.dmi'
		icon_state = "reditemcursor"
		layer = MOB_LAYER+1
		var/at_which = 1//Which item we're pointed at
		var/list/cursor_pos = list() //List of screen_locs for the cursor
		var/list/saved_pos = list() //List of lists for saved position info
		var/learned_move = 0
		New(loc)
			..()
			var/_y = 12
			var/list/offsets = list("1"="6","2"="-10","3"="-26","4"="-42","5"="-58")
			for(var/at in offsets)
				cursor_pos[at] = "5:26,[_y--]:[offsets[at]]"

			saved_pos['itemsmall.dmi'] = list(0,0,0,0)
			saved_pos['ballsmall.dmi'] = list(0,0,0,0)
			saved_pos['tmsmall.dmi'] = list(0,0,0,0)
			saved_pos['keysmall.dmi'] = list(0,0,0,0)
			/*************************************
			 Saved position stores:
			   saved_pos[1] = cursor position
			   saved_pos[2] = at_which Where the cursor was at
			   saved_pos[3] = top displayed item, will be number of the item in the list
			   saved_pos[4] = bottom displayed item, will be number of item in list
			**************************************/

		submenu_cursor
			layer = MOB_LAYER+4
			icon_state = "blackitemcursor"
			var/tlimit

			New(loc,toplimit)
				..()
				tlimit = toplimit
				_x = 1
				_y = toplimit
				var/list/off = list("10"=21,"9"=5,"8"=-11,"7"=-27)
				py = off["[_y]"]
				screen_loc = "1:7,[_y]:[py]"

			proc
				up()
					if(_y == tlimit)return
					_y++
					py += 16
					screen_loc = "[_x]:7,[_y]:[py]"
				down()
					if(_y == 7)return
					_y--
					py -= 16
					screen_loc = "[_x]:7,[_y]:[py]"

		yesno_cursor
			layer = MOB_LAYER+4
			icon_state = "blackitemcursor"
			var/tlimit
			var/state = "tm"
			var/num
			New(loc,toplimit,_layer)
				..()
				tlimit = toplimit
				_x = 11
				_y = toplimit
				var/list/off = list("8"=-9,"7"=-25)
				py = off["[_y]"]
				screen_loc = "[_x]:26,[_y]:[py]"
				if(_layer)layer = _layer

			proc
				up()
					if(at_which == 1)return
					//if(_y == tlimit)return
					at_which--
					_y++
					py += 16
					screen_loc = "[_x]:26,[_y]:[py]"
				down()
					if(at_which == 2)return
					//if(_y == 7)return
					at_which++
					_y--
					py -= 16
					screen_loc = "[_x]:26,[_y]:[py]"
		proc
			scroll_up(client/C,backpack/pack)
				//Need to get which item set to edit
				var/obj/items/list/stuff
				switch(pack.current_menu)
					if('itemsmall.dmi')
						stuff = pack.items
					if('ballsmall.dmi')
						stuff = pack.pokeballs
					if('tmsmall.dmi')
						stuff = pack.TMs
					if('keysmall.dmi')
						stuff = pack.key_items
				if(at_which == 1)
					//Just update items, no need to move cursor
					//Need to pick the correct list to check from
					var/obj/items/I = pack.displayed_items[1] //Top displayed item
					if(I.which == 1) //At the beginning of the item list. Nothing to be displayed
						return
					//Change items listing
					//Get screen loc of first item;new item will have this screen loc
					var/obj/items/I1 = pack.displayed_items[1]
					var/s_loc = I1.screen_loc
					var/s_half_loc = I1.s_half.screen_loc
					var/n_half_loc
					if(I1.n_half)
						n_half_loc = I1.n_half.screen_loc
					var/new_index = I.which-1 //The new item to be displayed
					var/obj/items/I2
					//Shift items down
					for(var/i = 1;i <= pack.displayed_items.len-1;i++)
						I1 = pack.displayed_items[i]
						I2 = pack.displayed_items[i+1]
						I1.screen_loc = I2.screen_loc
						I1.s_half.screen_loc = I2.s_half.screen_loc
						if(I1.n_half)
							if(I2.n_half)
								I1.n_half.screen_loc = I2.n_half.screen_loc
							else
								var/pos = findtext(I2.screen_loc,":")
								var/_x = text2num(copytext(I2.screen_loc,1,pos))
								var/_end = copytext(I2.screen_loc,pos)
								I1.n_half.screen_loc = "[_x-6]"+_end
					//Next we need to find out what item to get next
					//Hrm... we don't have a fifth item, yet we need to move to it
					if(pack.displayed_items.len == 5)
						I = pack.displayed_items[5]  //The last item will not be displayed
						pack.displayed_items.Cut(5)
						C.screen.Remove(I,I.s_half)
						if(I.n_half)
							C.screen -= I.n_half
					else
						I1 = pack.displayed_items[pack.displayed_items.len]
						I1.screen_loc = pack.itempos[(pack.displayed_items.len+1)*2-1]
						I1.s_half.screen_loc = pack.itempos[(pack.displayed_items.len+1)*2]
						if(I1.n_half)
							var/pos = findtext(I1.s_half.screen_loc,":")
							var/_x = text2num(copytext(I1.s_half.screen_loc,1,pos))
							var/_end = copytext(I1.s_half.screen_loc,pos)
							I1.n_half.screen_loc = "[_x-10]"+_end

					var/obj/items/_new = stuff[new_index] //Get the new item to be displayed
					_new.screen_loc = s_loc
					_new.s_half.screen_loc = s_half_loc
					if(_new.n_half)
						_new.n_half.screen_loc = n_half_loc
					pack.displayed_items.Insert(1,_new)
					C.screen.Add(_new,_new.s_half)
					if(_new.n_half)
						C.screen += _new.n_half

				else
					screen_loc = cursor_pos["[--at_which]"]

				var/obj/O = pack.displayed_items[at_which]
				pack.draw_description(O.desc,C)
			scroll_down(client/C,backpack/pack)
				//Need to get which item set to edit
				var/obj/items/list/stuff
				switch(pack.current_menu)
					if('itemsmall.dmi')
						stuff = pack.items
					if('ballsmall.dmi')
						stuff = pack.pokeballs
					if('tmsmall.dmi')
						stuff = pack.TMs
					if('keysmall.dmi')
						stuff = pack.key_items
				//Make sure we don't go passed the end of our items
				//Need to pick the correct list to check from
				//See if we're at cancel
				//It'll always be last
				if(istype(pack.displayed_items[at_which],/obj/items/cancel))
					return
				//No check to see if we'll scroll the items
				if(at_which == 5)
					var/obj/items/I = pack.displayed_items[5] //The bottom displayed item
					if(istype(I,/obj/items/cancel))
						return

					//Update item listing
					//Take out first item and shift the rest up
					//First shift the screen_locs up
					//Get the screen_loc of the fifth item which will be screen loc of newest item
					var/obj/items/I1 = pack.displayed_items[5]
					var/s_loc = I1.screen_loc
					var/s_half_loc = I1.s_half.screen_loc
					var/n_half_loc
					if(I1.n_half)
						n_half_loc = I1.n_half.screen_loc
					var/new_index = I.which+1 //The new item to be displayed
					var/obj/items/I2
					//Shift items up
					for(var/i = 5;i > 1;i--)
						I1 = pack.displayed_items[i]
						I2 = pack.displayed_items[i-1]
						I1.screen_loc = I2.screen_loc
						I1.s_half.screen_loc = I2.s_half.screen_loc
						if(I1.n_half)
							I1.n_half.screen_loc = I2.n_half.screen_loc
					//Next we need to find out what item to get next
					I = pack.displayed_items[1]  //The first item will not be displayed
					pack.displayed_items.Cut(1,2)
					C.screen.Remove(I,I.s_half)
					if(I.n_half)
						C.screen -= I.n_half
					var/obj/items/_new = stuff[new_index] //Get the new item to be displayed
					_new.screen_loc = s_loc
					_new.s_half.screen_loc = s_half_loc
					if(_new.n_half)
						_new.n_half.screen_loc = n_half_loc
					pack.displayed_items += _new
					C.screen.Add(_new,_new.s_half)
					if(_new.n_half)
						C.screen += _new.n_half

				else
					screen_loc = cursor_pos["[++at_which]"]

				var/obj/O = pack.displayed_items[at_which]
				pack.draw_description(O.desc,C)

//This backpack stuff look good
//Things that need to be done:
//Using items
//Throwing them away + amount to throw away
//Close on cancel...
//When we get rid of or use the last of an item, we need to adjust the which for all items
//Possibly update the display

backpack
	New()
		..()
		curs = new
	var
		obj/list
			key_items = list(/obj/items/cancel)
			pokeballs = list(/obj/items/cancel)
			TMs = list(/obj/items/tms/tm,/obj/items/cancel)
			items = list(/obj/items/items/rare_candy,/obj/items/items/water_stone,/obj/items/items/moon_stone,/obj/items/items/leaf_stone,/obj/items/items/elixir,/obj/items/cancel)
			tmp/which_menu = list()  //Little side HUD;if nothing here, change icon
			tmp/menu_pieces = list() //Item menu background pieces
			tmp/displayed_items = list() //Items that are currently displayed;easier to remove and move around;easier to pick, etc. brilliant
			tmp/description = list("")//The current description that is displayed at the bottom of the screen
			tmp/submenu = list()	//Use, give, toss, exit: delete these when done
			tmp/tossmenu = list()
			tmp/yesnomenu = list()
			tmp/text_window = list()
			tmp/text_window_text = list()


		tmp/obj/tdigit/tdigitl
		tmp/obj/tdigit/tdigitr
		tmp/obj/cursor/curs
		tmp/obj/cursor/submenu_cursor/scurs
		tmp/obj/cursor/yesno_cursor/yesno_curs
		tmp/tosscounter = 0
		tmp/current_menu = 'itemsmall.dmi'//Icon of the current menu
		tmp/list/pocket_switch = list(/backpack/proc/switch_to_items,/backpack/proc/switch_to_balls,/backpack/proc/switch_to_tms,/backpack/proc/switch_to_keyitems)
		tmp/pocket = 1 //Which pocket we're currently in
		tmp/list/itempos = list()
		tmp/active = 0

	proc
		update_display(obj/items/N)
			var/list/saved =  curs.saved_pos[current_menu] //Need to check if we have saved stuff
			var/start = saved[3] //First item to be displayed[the number in the actual list, not displayed list
			var/end = saved[4] //
			//var/list/stuff = list()
			//stuff = pokeballs
			if(start && end)

				switch(items.len)
					if(2)
						displayed_items.Cut()
						displayed_items.Add(items[1],items[2])
						curs.saved_pos[current_menu] = list(curs.screen_loc,curs.at_which,1,2)

					if(3)
						displayed_items.Cut()
						displayed_items.Add(items[1],items[2],items[3])
						curs.saved_pos[current_menu] = list(curs.screen_loc,curs.at_which,1,3)
					if(4)
						displayed_items.Cut()
						displayed_items.Add(items[1],items[2],items[3],items[4])
						curs.saved_pos[current_menu] = list(curs.screen_loc,curs.at_which,1,4)
					if(5)
						displayed_items.Cut()
						displayed_items.Add(items[1],items[2],items[3],items[4],items[5])
						curs.saved_pos[current_menu] = list(curs.screen_loc,curs.at_which,1,5)
					//else
						//if(N.which > end)
							//world << "Not to be displayed"
							//return
		add_key(nitem)
		add_tm(nitem,_move,_move_name,_move_desc,_number)

		add_item(nitem)
			//This is good for adding items/balls
			var/obj/items/I = locate(nitem) in items
			if(I)
				//Best case
				I.how_many++
				I.update_amt()

			else
				var/obj/items/N = new nitem
				N.which = items.len
				items.Insert(items.len,N)
				var/obj/items/cancel/C = locate() in items
				C.which = items.len
				N.draw_name(N.name)
				N.draw_amt()

				update_display(N)

		item_swap(client/C,which)

			var/mob/player/P = C.mob
			var/mob/pokemon/Pok = P.pokemon[which]
			var/obj/items/O = displayed_items[curs.at_which]
			var/obj/items/H = Pok.held
			var/hname = H.name

			//Need to recredit item...
			var/list/stuff = list()
			if(istype(H,/obj/items/items))
				stuff = items

			else if(istype(H,/obj/items/tms))
				stuff = TMs

			else if(istype(H,/obj/items/balls))
				stuff = pokeballs

			else if(istype(H,/obj/items/keyitems))
				stuff = key_items


			//Either recredit or add a new one
			var/obj/items/I = locate(H.type) in stuff
			if(I)
				I.how_many++
				I.update_amt()
			else
				stuff += new H.type(null,C,stuff.len,H.num)
				stuff.Swap(stuff.len,stuff.len-1)

				save_display_info()
				for(var/obj/items/I2 in displayed_items)
					C.screen.Remove(I2,I2.s_half)
					if(I2.n_half)
						C.screen -= I2.n_half
				displayed_items.Cut()
				add_items(C)

			Pok.held = new O.type(null,C,0,O.num)
			O.how_many--
			var/_name = O.name
			if(O.how_many != 0)
				//At least some left
				O.update_amt()
			else
				remove_item(C)
			draw_give_text(C,"Took [Pok.name]'*[hname] and")
			sleep(20)
			draw_give_text(C,"made it hold*[_name].")
			sleep(20)


		do_give(client/C,which)
			C.noinput = 1
			C.noscroll = 1
			var/mob/player/P = C.mob
			var/mob/pokemon/Pok = P.pokemon[which]
			var/obj/items/O = displayed_items[curs.at_which]



			//A little more complicated
			//Ahh... but it's the item description window size :)
			//Use draw description?
			//Need to display message in bigger window
			if(!text_window.len)
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
			C.screen += text_window
			C.pkmn.curs.icon_state = "blackitemcursoroutline"

			//Going to need a scrollable system
			if(!Pok.held)
				draw_give_text(C,"Made [Pok.name]*hold [O.name].")
				sleep(20)
				C.screen -= text_window
				C.screen -= text_window_text
				text_window.Cut()
				text_window_text.Cut()
				Pok.held = new O.type(null,C,0,O.num)
				O.how_many--
				if(O.how_many != 0)
					//At least some left
					O.update_amt()
				else
					remove_item(C)
				C.noinput = 0
				C.noscroll = 0
				return 1
			else
				C.noinput = 1
				C.noscroll = 1
				curs.icon_state = curs.icon_state + "outline"
				draw_give_text(C,"[Pok.name] is*already holding")
				sleep(20)
				draw_give_text(C,"[Pok.held.name].*Switch items?")
				//Add in yes/no
				var/list/states = icon_states('yesno.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))
					yesnomenu += new/obj/yesno(null,_x,_y,'yesno.dmi',MOB_LAYER+6)

				C.screen += yesnomenu
				yesno_curs = new(null,8,MOB_LAYER+7)
				C.screen += yesno_curs
				C.noinput = 0
				C.noscroll = 0
				return 0


			//Pok.held = new O.type(null,C,0)

		draw_give_text(client/C,_text,_layer)
			C.screen -= text_window_text
			text_window_text.Cut()
			var/layer = MOB_LAYER+9
			if(_layer)layer = _layer
			if(C.battle)
				draw_battle_text(C,_text,layer)
				return
			var/_x = 1
			var/_y = 3
			var/x_off = 0
			var/y_off = 26
			var/let
			for(var/i = 1;i <= length(_text);i++)
				let = copytext(_text,i,i+1)
				if(let == "*")
					_y -= 1
					_x = 1
					x_off = 0
					y_off = 10
					continue //Line break

				if(x_off + 24 >= 127)
					x_off = (x_off + 24) - 127 - 1
					_x += 4
				else
					x_off += 24

				text_window_text += new/obj/letter(null,_x,_y,x_off,y_off,let,layer)

			C.screen += text_window_text

		give(client/C)
			close_submenu()
			C.pkmn.open()
			C.pkmn.window_draw("To which <>?")
			C.pkmn.curs.state = "give"

		remove_item(client/C)
			var/list/stuff
			var/obj/items/O = displayed_items[curs.at_which]
			switch(current_menu)
				if('itemsmall.dmi')
					stuff = items
				if('ballsmall.dmi')
					stuff = pokeballs
				if('tmsmall.dmi')
					stuff = TMs
				if('keysmall.dmi')
					stuff = key_items

			//Take the item out of the correct list
			stuff -= O
			var/count = 1
			//Re-number the items
			for(var/obj/items/I in stuff)
				I.which = count++
			//Take it out of display
			displayed_items -= O
			C.screen.Remove(O,O.s_half)
			if(O.n_half)
				C.screen -= O.n_half

			//Need to shift in new display
			//Get last item in display list
			var/obj/items/P = displayed_items[displayed_items.len]
			//Ifthe last item isn't cancel, add an item that's off screen
			if(!istype(P,/obj/items/cancel))
				displayed_items += stuff[P.which+1]
				//Move items in

			save_display_info()
			for(var/obj/items/I in displayed_items)
				C.screen.Remove(I,I.s_half)
				if(I.n_half)
					C.screen -= I.n_half
			displayed_items.Cut()
			del O

			add_items(C)

		adjust_tdigit(_dir,obj/items/O)
			if(_dir == "up")
				if(tosscounter == O.how_many)
					//Wrap around
					tdigitl.icon_state = "0"
					tdigitr.icon_state = "1"
					tosscounter = 1
				else
					tosscounter++
					var/ones = tosscounter % 10
					var/tens = (tosscounter/10)%10

					tdigitl.icon_state = "[tens]"
					tdigitr.icon_state = "[ones]"
			else
				if(tosscounter == 1)
					tosscounter = O.how_many
					var/ones = tosscounter % 10
					var/tens = (tosscounter/10)%10

					tdigitl.icon_state = "[tens]"
					tdigitr.icon_state = "[ones]"

				else
					tosscounter--

					var/ones = tosscounter % 10
					var/tens = (tosscounter/10)%10

					tdigitl.icon_state = "[tens]"
					tdigitr.icon_state = "[ones]"



		close_submenu()
			for(var/obj/O in submenu)
				submenu -= O
				del O

			del scurs
			curs.icon_state = "reditemcursor"

		draw_submenu(client/C,_submenu)
			var/list/states = icon_states(_submenu)
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				submenu += new/obj/option(null,_x,_y,_submenu)

			C.screen += submenu
			curs.icon_state = "[curs.icon_state]outline"
			var/tlimit
			switch(_submenu)
				if('ugtc.dmi')
					tlimit = 10
				if('gtc.dmi')
					tlimit = 9
				if('uc.dmi')
					tlimit = 8
			scurs = new(null,tlimit)

			C.screen += scurs

		draw_description(descript,client/C)
			if(!descript)
				description.Cut(1,2) //Get rid of first item
				C.screen -= description //Remove it from view
				description.Cut() //Get rid of everything else
				description += "" //Put something back in there
				return //Get rid of existing stuff, too

			var/descr = description[1] //Not an object, but what is actually displayed
			if(descr == descript)return //If this is already displayed, don't make it again
			description.Cut(1,2) //Get rid of first item
			C.screen -= description //Remove it from view
			description.Cut() //Get rid of everything else
			description += descript //What is actually displayed

			var/_x = 1
			var/_y = 3
			var/x_off = 0
			var/y_off = 10
			var/let
			for(var/i = 1;i <= length(descript);i++)
				let = copytext(descript,i,i+1)
				if(let == "*")
					_y -= 2
					_x = 1
					x_off = 0
					y_off = 26
					continue //Line break

				if(x_off + 24 >= 127)
					x_off = (x_off + 24) - 127 - 1
					_x += 4
				else
					x_off += 24

				description += new/obj/letter(null,_x,_y,x_off,y_off,let)

			C.screen += (description - description[1])

		save_display_info()
			//Saves the position of the cursor and the starting and ending items
			//that were displayed in the menu
			var/obj/items/start = displayed_items[1]
			var/obj/items/end = displayed_items[displayed_items.len]
			curs.saved_pos[current_menu] = list(curs.screen_loc,curs.at_which,start.which,end.which)

		switch_to_items(client/C)
			//Save the old display info before switching
			save_display_info()
			//Changes the little side indicator to show the item tab
			current_menu = 'itemsmall.dmi'
			for(var/obj/O in which_menu)
				O.icon = 'itemsmall.dmi'
			//Remove existing display
			for(var/obj/items/I in displayed_items)
				C.screen.Remove(I,I.s_half)
				if(I.n_half)
					C.screen -= I.n_half
			displayed_items.Cut()
			add_items(C)

		switch_to_balls(client/C)
			//Save the old display info before switching
			save_display_info()
			//Changes the little side indicator to show the balls tab
			current_menu = 'ballsmall.dmi'
			for(var/obj/O in which_menu)
				O.icon = 'ballsmall.dmi'
			//Add in the correct items
			for(var/obj/items/I in displayed_items)
				C.screen.Remove(I,I.s_half)
				if(I.n_half)
					C.screen -= I.n_half
			displayed_items.Cut()
			add_items(C)

		switch_to_tms(client/C)
			//Save the old display info before switching
			save_display_info()
			//Changes the little side indicator to show the TM/HM tab
			current_menu = 'tmsmall.dmi'
			for(var/obj/O in which_menu)
				O.icon = 'tmsmall.dmi'
			//Add in the correct items
			for(var/obj/items/I in displayed_items)
				C.screen.Remove(I,I.s_half)
				if(I.n_half)
					C.screen -= I.n_half
			displayed_items.Cut()
			add_items(C)

		switch_to_keyitems(client/C)
			//Save the old display info before switching
			save_display_info()
			//Changes the little side indicator to show the keyitem tab
			current_menu = 'keysmall.dmi'
			for(var/obj/O in which_menu)
				O.icon = 'keysmall.dmi'

			//Add in the correct items
			for(var/obj/items/I in displayed_items)
				C.screen.Remove(I,I.s_half)
				if(I.n_half)
					C.screen -= I.n_half
			displayed_items.Cut()
			//var/list/saved =  curs.saved_pos[current_menu]
			add_items(C)

		open_item_menu(client/C)
			//Opens up the item menu
			//If the menu pieces haven't already been created, do that now
			active = 1
			//if(!menu_pieces.len)
				//Get the states from the icon
			var/list/states = icon_states('itemmenu.dmi')
			//Parse out the pieces
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				//Cache the pieces
				menu_pieces += new/obj/menupieces(null,_x,_y,'itemmenu.dmi')

			//If we haven't created the pieces that show the tab, do that too
			if(!which_menu.len)
				//Get the states
				states = icon_states(current_menu)
				//Parse out the pieces
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))
					//Cache the pieces
					which_menu += new/obj/menupieces(null,_x,_y,current_menu)

			//Add the menu pieces and item names
			C.screen += menu_pieces + which_menu
			add_items(C)

		add_items(client/C)
			//Adds the items to the menu
			//Plus scrolling option
			var/x_pix_off = 31
			var/y_pix_off = 10
			var/y_pos = 12
			var/obj/list/stuff //Which item list we're working from
			var/list/saved =  curs.saved_pos[current_menu] //Need to check if we have saved stuff
			var/pos = saved[1] //See if we have a screen_loc saved
			var/at = saved[2] //at_which saved?
			var/start = saved[3] //First item to be displayed[the number in the actual list, not displayed list
			var/end = saved[4] //Last item to be displayed[the number in the actual list, not displayed list
			//If not start or end, then we need to start at the first item
			switch(current_menu)
				if('itemsmall.dmi')
					stuff = items
				if('ballsmall.dmi')
					stuff = pokeballs
				if('tmsmall.dmi')
					stuff = TMs
				if('keysmall.dmi')
					stuff = key_items

			//Need a pixel offsetting as well
			//Only draw the first five
			//Could be a different starting point
			//Saved cursor position
			//If there isn't one, we need to start at the beginning

			if(!start || !end)
				start = 1
				end = (stuff.len < 5)?(stuff.len):(5)

			for(var/i = start;i<=end;i++)
				var/obj/items/O = stuff[i]

				O.screen_loc = "10:[x_pix_off],[y_pos]:[y_pix_off]"
				O.s_half.screen_loc = "14:[x_pix_off],[y_pos]:[y_pix_off]"
				if(O.n_half)
					O.n_half.screen_loc = "4:[x_pix_off],[y_pos]:[y_pix_off]"

				if(start == 1 && end == 5)
					if(itempos.len < 10)
						itempos.Add(O.screen_loc,O.s_half.screen_loc)
				C.screen.Add(O,O.s_half)
				if(O.n_half)
					C.screen += O.n_half
				y_pos--
				y_pix_off -= 16
				displayed_items += O  //Add to our display list


			//Add on the cursor as well
			//If switching, then just adjust screen_loc
			curs.at_which = (!at)?(1):(at)
			curs.screen_loc = (!pos)?(curs.cursor_pos["[curs.at_which]"]):(pos)

			if(!(curs in C.screen))C.screen += curs

			var/obj/O = displayed_items[curs.at_which]
			draw_description(O.desc,C)

		close_item_menu(client/C)
			save_display_info()
			for(var/obj/items/I in displayed_items)
				C.screen.Remove(I,I.s_half)
				if(I.n_half)C.screen -= I.n_half
			C.screen -= menu_pieces
			C.screen -= which_menu
			C.screen -= description
			C.screen -= curs
			menu_pieces.Cut()
			which_menu.Cut()
			displayed_items.Cut()
			description.Cut(1,2) //Get rid of first item
			C.screen -= description //Remove it from view
			description.Cut() //Get rid of everything else
			description += ""
			active = 0