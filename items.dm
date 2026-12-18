
obj
	digit
		icon = 'font.dmi'
	item_half //Need to display stuff at right sid
	items


		var/tmp/obj/item_half/s_half  //Reference to the tail end
		var/tmp/obj/item_half/n_half
		var/how_many = 1//Exactly the number we're holding
		var/which //Which item in the list we are;might be changed
		var/tmp/image/lnum
		var/tmp/image/rnum
		var/submenu = 'uc.dmi'
		var/bmenu = 'quit.dmi'
		var/num
		var/knockedoff = 0

		proc
			draw_hm()
				var/image/L = image('font.dmi',src,"H",MOB_LAYER+2)//FLY_LAYER)
				var/image/R = image('font.dmi',src,"[num%10]",MOB_LAYER+2)//FLY_LAYER)
				L.pixel_x = -8
				R.pixel_x = 16
				n_half = new
				n_half.overlays.Add(L,R)

			draw_tm()
				var/image/L = image('font.dmi',src,"[(num/10)%10]",MOB_LAYER+2)
				var/image/R = image('font.dmi',src,"[num%10]",MOB_LAYER+2)
				L.pixel_x = -8
				R.pixel_x = 16
				n_half = new
				n_half.overlays.Add(L,R)

			draw_amt()
				//Done after draw_name()
				var/image/I = image('font.dmi',src,"times",MOB_LAYER+2)//FLY_LAYER)
				I.pixel_y = -24
				I.pixel_x = -45
				s_half.overlays += I
				update_amt()

			draw_name(_name)
				var/image/I
				var/x_off = -127
				var/len = (length(_name)<6)?(length(_name)):(6)
				var/i
				for(i = 1;i <= len;i++)
					I = image('font.dmi',src,copytext(_name,i,i+1),MOB_LAYER+2)
					I.pixel_x = x_off
					x_off += 24
					overlays += I

				//Start second half
				//Need two parts for everything to display correctly
				s_half = new
				x_off = -111
				for(var/j = i;j <= length(_name);j++)
					I = image('font.dmi',src,copytext(_name,j,j+1),MOB_LAYER+2)
					I.pixel_x = x_off
					x_off += 24
					s_half.overlays += I



			do_tm(client/C,mob/pokemon/P)
				var/obj/items/tms/T = C.pack.displayed_items[C.pack.curs.at_which]
				if(!(P.pname in TM[num]))
					C.pack.draw_give_text(C,"[P.name] can#*learn [T.move_name].")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.curs.icon_state = "reditemcursor"
					var/obj/items/I = C.pack.displayed_items[C.pack.curs.at_which]
					C.pack.draw_description(I.desc,C)
				else
					var/obj/attack/A = new T.move
					if(locate(A.type) in P.moves)
						C.pack.draw_give_text(C,"[P.name] knows*[T.move_name].")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.curs.icon_state = "reditemcursor"
						var/obj/items/I = C.pack.displayed_items[C.pack.curs.at_which]
						C.pack.draw_description(I.desc,C)
						return

					P.learn_move(C,A,T)
					if(!C.pack.curs.learned_move)
						del A

					return C.pack.curs.learned_move

			pp_increase(client/C,mob/pokemon/P)
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				C.pkmn.curs.icon_state = C.pkmn.curs.icon_state + "outline"
				var/list/states = icon_states('movebacking.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))
					C.pkmn.moves += new/obj/movebacking(null,_x+4,_y+6,24,-4,state)

				var/x = 6
				var/y = 12
				var/px = 8
				var/py = -22
				for(var/i=1;i<=4;i++)
					var/obj/attack/A = P.moves[i]
					C.pkmn.moves += draw_text(x,y,px,py,A.name,MOB_LAYER+12)
					y--
					py -= 16
				C.screen += C.pkmn.moves
				C.pkmn.ppcurs = new(null,5,11,2,6)
				C.pkmn.ppcurs.state = "ppup"
				C.screen += C.pkmn.ppcurs
				C.noscroll = 0
				C.noinput = 0
				C.pack.draw_give_text(C,"Raise the PP of*which move?")
				C.screen.Add(C.pack.text_window,C.pack.text_window_text)
				return

			pp_restore(client/C,mob/pokemon/P,amt,_type)
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(_type == "all")
					var/full
					for(var/obj/attack/A in P.moves)
						if(A.PP == A.max_PP)
							full++
						A.PP = min(A.PP+amt,A.max_PP)

					if(full == P.moves.len)
						C.pack.draw_give_text(C,"It won# have any*effect.")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					else
						var/obj/items/I = src
						src = null
						I.dec_item(C,I)
						C.pack.draw_give_text(C,"PP was restored.")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)

				else
					C.pkmn.curs.icon_state = C.pkmn.curs.icon_state + "outline"
					var/list/states = icon_states('movebacking.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))
						C.pkmn.moves += new/obj/movebacking(null,_x+4,_y+6,24,-4,state)

					var/x = 6
					var/y = 12
					var/px = 8
					var/py = -22
					for(var/i=1;i<=4;i++)
						var/obj/attack/A = P.moves[i]
						C.pkmn.moves += draw_text(x,y,px,py,A.name,MOB_LAYER+12)
						y--
						py -= 16
					C.screen += C.pkmn.moves
					C.pkmn.ppcurs = new(null,5,11,2,6)
					C.pkmn.ppcurs.amt = amt
					C.screen += C.pkmn.ppcurs
					C.noscroll = 0
					C.noinput = 0
					C.pack.draw_give_text(C,"Restore the PP of*which move?")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					return

				sleep(20)

			revival(client/C,mob/pokemon/P,amt,bitter)
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(P.HP != 0)
					C.pack.draw_give_text(C,"It won# have any*effect.")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
				else
					var/obj/items/I = src
					src = null
					I.dec_item(C,I)
					switch(amt)
						if("full")
							P.HP = P.MAX_HP
						if("half")
							P.HP = round(P.MAX_HP/2)
					C.pkmn.draw_hp(C.pkmn.curs.at_which,P.HP,P.MAX_HP)
					C.screen += C.pkmn.hp[C.pkmn.curs.at_which]
					if(bitter)
						if(P.happiness <= 199)
							P.happiness = max(P.happiness-15,0)
						else
							P.happiness = max(P.happiness-20,0)
					C.pack.draw_give_text(C,"[P.name]*is revitalized.")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)

				sleep(20)
			full_restore(client/C,mob/pokemon/P)
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(P.HP == P.MAX_HP && !(P.status&31))
					C.pack.draw_give_text(C,"It won# have any*effect.")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
				else
					var/obj/items/I = src
					src = null
					I.dec_item(C,I)
					var/hpdif = P.MAX_HP - P.HP
					C.pack.draw_give_text(C,"[P.name]*recovered [hpdif]HP!")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					P.HP = P.MAX_HP
					P.status = 0
					C.pkmn.draw_hp(C.pkmn.curs.at_which,P.HP,P.MAX_HP)
					C.pkmn.draw_level(C.pkmn.curs.at_which,P.level)
					C.screen.Add(C.pkmn.hp[C.pkmn.curs.at_which],C.pkmn.lev[C.pkmn.curs.at_which])
				sleep(20)
			//Need to redo these
			stat_adjust(client/C,mob/pokemon/P,_stat)
				var/obj/items/I
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(P.effort() == 510)
					C.pack.draw_give_text(C,"It won# have any*effect.")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					sleep(20)
					C.noscroll = 1
					C.noinput = 1
					return
				switch(_stat)
					if("hp")
						if(P.hp_used == 10 || P.HP_exp >= 100)
							C.pack.draw_give_text(C,"It won# have any*effect.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						else

							if(P.happiness <= 99)
								P.happiness = min(P.happiness+5,255)
							else if(P.happiness >= 100 && P.happiness <= 199)
								P.happiness = min(P.happiness+3,255)
							else
								P.happiness = min(P.happiness+2,255)
							I = src
							src = null
							I.dec_item(C,I)
							P.hp_used++
							P.HP_exp += 10
							P.compute_stats()
							C.pack.draw_give_text(C,"[P.name]'*HP rose.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						C.noscroll = 1
						C.noinput = 1
						sleep(20)
					if("attack")
						if(P.atk_used == 10 || P.attack_exp >= 100)
							C.pack.draw_give_text(C,"It won# have any*effect.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						else
							if(P.happiness <= 99)
								P.happiness = min(P.happiness+5,255)
							else if(P.happiness >= 100 && P.happiness <= 199)
								P.happiness = min(P.happiness+3,255)
							else
								P.happiness = min(P.happiness+2,255)
							I = src
							src = null
							I.dec_item(C,I)
							P.atk_used++
							P.attack_exp += 10
							P.compute_stats()
							C.pack.draw_give_text(C,"[P.name]'*ATTACK rose.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						C.noscroll = 1
						C.noinput = 1
						sleep(20)
					if("speed")
						if(P.spd_used == 10 || P.speed_exp >= 100)
							C.pack.draw_give_text(C,"It won# have any*effect.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						else
							if(P.happiness <= 99)
								P.happiness = min(P.happiness+5,255)
							else if(P.happiness >= 100 && P.happiness <= 199)
								P.happiness = min(P.happiness+3,255)
							else
								P.happiness = min(P.happiness+2,255)
							I = src
							src = null
							I.dec_item(C,I)
							P.spd_used++
							P.speed_exp += 10
							P.compute_stats()
							C.pack.draw_give_text(C,"[P.name]'*SPEED rose.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						C.noscroll = 1
						C.noinput = 1
						sleep(20)
					if("defense")
						if(P.def_used == 10 || P.defense_exp >= 100)
							C.pack.draw_give_text(C,"It won# have any*effect.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						else
							if(P.happiness <= 99)
								P.happiness = min(P.happiness+5,255)
							else if(P.happiness >= 100 && P.happiness <= 199)
								P.happiness = min(P.happiness+3,255)
							else
								P.happiness = min(P.happiness+2,255)
							I = src
							src = null
							I.dec_item(C,I)
							P.def_used++
							P.defense_exp += 10
							P.compute_stats()
							C.pack.draw_give_text(C,"[P.name]'*DEFENSE rose.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						C.noscroll = 1
						C.noinput = 1
						sleep(20)
					if("aspecial")
						if(P.spec_used == 10 || P.spec_atk_exp >= 100)
							C.pack.draw_give_text(C,"It won# have any*effect.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						else
							if(P.happiness <= 99)
								P.happiness = min(P.happiness+5,255)
							else if(P.happiness >= 100 && P.happiness <= 199)
								P.happiness = min(P.happiness+3,255)
							else
								P.happiness = min(P.happiness+2,255)
							I = src
							src = null
							I.dec_item(C,I)
							P.spec_used++
							P.spec_atk_exp += 10
							P.compute_stats()
							C.pack.draw_give_text(C,"[P.name]'*SPCL.ATTACK rose.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						C.noscroll = 1
						C.noinput = 1
						sleep(20)

					if("dspecial")
						if(P.spec_used == 10 || P.spec_def_exp >= 100)
							C.pack.draw_give_text(C,"It won# have any*effect.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						else
							if(P.happiness <= 99)
								P.happiness = min(P.happiness+5,255)
							else if(P.happiness >= 100 && P.happiness <= 199)
								P.happiness = min(P.happiness+3,255)
							else
								P.happiness = min(P.happiness+2,255)
							I = src
							src = null
							I.dec_item(C,I)
							P.spec_used++
							P.spec_def_exp += 10
							P.compute_stats()
							C.pack.draw_give_text(C,"[P.name]'*SPCL.DEFENSE rose.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)

						C.noscroll = 1
						C.noinput = 1
						sleep(20)
			//Change-a-roo!
			evo_stone(client/C,mob/pokemon/P,stone)
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(!(P.stoneevo&stone))
					C.pack.draw_give_text(C,"It won# have any*effect.")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					C.noscroll = 1
					C.noinput = 1
					sleep(20)
					return
				else
					switch(P.number)
						//Eevee
						if("133")
							switch(stone)
								if(FSTONE)
									P.evo = "flareon"
								if(TSTONE)
									P.evo = "jolteon"
								if(WSTONE)
									P.evo = "vaporeon"
								if(MSTONE)
									P.evo = "umbreon"
								if(SSTONE)
									P.evo = "espeon"
						if("044")
							//Gloom leaf ->vileplume sun->bellosom
							switch(stone)
								if(LSTONE)
									P.evo = "vileplume"
								if(SSTONE)
									P.evo = "bellossom"

					var/obj/items/I = src
					var/mob/player/Pl = C.mob
					src = null
					I.dec_item(C,I)
					C.pack.draw_give_text(C,"What? [P.name]*is evolving!")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					sleep(5)
					P.evolve(C,Pl.pokemon.Find(P))


			status_heal(client/C,mob/pokemon/P,effect,bitter)
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(!(P.status&effect))
					C.pack.draw_give_text(C,"It won# have any*effect.")
					C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					C.noscroll = 1
					C.noinput = 1
					sleep(20)
				else
					var/obj/items/I = src
					src = null
					I.dec_item(C,I)
					if(bitter)
						if(P.happiness <= 199)
							P.happiness = max(P.happiness-5,0)
						else
							P.happiness = max(P.happiness-10,0)
					P.status = 0
					C.pkmn.draw_level(C.pkmn.curs.at_which,P.level)
					C.screen += C.pkmn.lev[C.pkmn.curs.at_which]
					switch(effect)
						if(POIS)
							C.pack.draw_give_text(C,"[P.name]'*cured of poison.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						if(PARA)
							C.pack.draw_give_text(C,"[P.name]'*rid of paralysis.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						if(SLEEP)
							C.pack.draw_give_text(C,"[P.name]*woke up.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						if(BURN)
							C.pack.draw_give_text(C,"[P.name]'*burn is healed.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						if(FROZE)
							C.pack.draw_give_text(C,"[P.name]*is defrosted.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						else
							C.pack.draw_give_text(C,"[P.name]'*health returned.")
							C.screen.Add(C.pack.text_window,C.pack.text_window_text)
					sleep(20)


			heal(client/C,mob/pokemon/P,amt,bitter)
				//amt is # for full healing
				C.pack.text_window.Cut()
				var/list/states2 = icon_states('biggertext.dmi')
				for(var/state in states2)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)
				if(amt == "#")
					return
				else
					if(P.HP == P.MAX_HP)
						C.pack.draw_give_text(C,"It won# have any*effect.")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)

					else
						//Remove item...
						if(bitter)
							if(P.happiness <= 199)
								P.happiness = max(P.happiness-(bitter*2),0)
							else
								P.happiness = max(P.happiness-(bitter*5+5),0)
						var/hamt
						if(P.HP + amt >= P.MAX_HP)
							hamt = "[P.MAX_HP-P.HP]"
						else
							hamt = "[amt]"

						var/obj/items/I = src
						src = null
						I.dec_item(C,I)

						P.HP = min(P.HP+amt,P.MAX_HP)
						C.pkmn.draw_hp(C.pkmn.curs.at_which,P.HP,P.MAX_HP)
						C.screen.Add(C.pkmn.hp[C.pkmn.curs.at_which])
						C.pack.draw_give_text(C,"[P.name]*recovered [hamt]HP!")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)

					sleep(20)

				C.noscroll = 1
				C.noinput = 1





			dec_item(client/C,obj/items/I)
				I.how_many--
				if(I.how_many > 0)
					I.update_amt()
				else
					C.pack.remove_item(C)

			update_amt()
				//Update the amount of the item we have
				//Remove from overlays
				//Adjust lnum,rnum and readd to overlays
				var/num = how_many
				var/ris //Right icon_state
				var/lis //Left icon_state
				s_half.overlays.Remove(lnum,rnum)
				ris = num % 10
				if(num < 10)
					lis = ""
				else
					num /= 10
					lis = num % 10
				lnum = image('font.dmi',src,"[lis]",MOB_LAYER+2)//FLY_LAYER)
				rnum = image('font.dmi',src,"[ris]",MOB_LAYER+2)//FLY_LAYER)
				lnum.pixel_y = -24
				rnum.pixel_y = -24
				lnum.pixel_x = -15
				rnum.pixel_x = 9
				s_half.overlays.Add(lnum,rnum)

			select(client/C)
				if(C.pack.active == 10)
					//Choosing an item
					if(istype(src,/obj/items/keyitems))
						C.noinput = 1
						var/list/states = icon_states('biggertext.dmi')
						for(var/state in states)
							var/pos = findtext(state,",")
							var/_x = text2num(copytext(state,1,pos))
							var/_y = text2num(copytext(state,pos+1))

							C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)

						C.pack.draw_give_text(C,"This item can# be*held.")

						C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						C.pack.curs.icon_state = C.pack.curs.icon_state + "outline"
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						C.pack.curs.icon_state = "reditemcursor"
						C.noinput = 0
						return

					var/mob/player/P = C.mob
					var/mob/pokemon/Pok = P.pokemon[C.pkmn.curs.at_which]
					src = null
					if(!Pok.held)
						C.noscroll = 1
						C.noinput = 1
						C.pack.do_give(C,C.pkmn.curs.at_which)
						C.noscroll = 0
						C.noinput = 0
						var/list/L = C.pkmn.pos[C.pkmn.curs.at_which]
						var/obj/O = L[1]
						var/image/I = image('pkmnicons.dmi',O,"box",O.layer)
						I.pixel_y = 8
						O.overlays += I
						var/old_act = C.pack.active
						C.pack.close_item_menu(C)
						if(old_act == 10)
							C.screen.Add(C.pkmn.mlist,C.pkmn.curs,C.pkmn.window_text,C.pkmn.cancel,C.pkmn.pos[1],C.pkmn.pos[2],C.pkmn.pos[3],C.pkmn.pos[4],C.pkmn.pos[5],C.pkmn.pos[6])
							for(var/i=1;i<=6;i++)
								C.screen.Add(C.pkmn.hp[i],C.pkmn.lev[i])
							C.pkmn.curs.icon_state = "blackitemcursor"
							C.pkmn.active = 1
					else
						C.noscroll = 1
						C.noinput = 1
						C.pack.do_give(C,C.pkmn.curs.at_which)
						C.noscroll = 0
						C.noinput = 0

				else
					C.pack.draw_submenu(C,submenu)

			use(client/C,mob/pokemon/P)
				//Default is closing pkmn menu
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)

		items
			submenu = 'ugtc.dmi'
			bmenu = 'usequit.dmi'

			var/stonen
			Read()
				..()
				draw_name(name)
				draw_amt()

			select(client/C)
				..()

			potion
				name = "POTION"
				desc = "Restores POK@MON*HP by 20."

				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,20)



			super_potion
				name = "SUPER POTION"
				desc = "Restores POK@MON*HP by 50."

				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,50)

			hyper_potion
				name = "HYPER POTION"
				desc = "Restores POK@MON*HP by 200."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,200)



			max_potion
				name = "MAX POTION"
				desc = "Fully restores*POK@MON HP."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,"#")


			full_restore
				name = "FULL RESTORE"
				desc = "Fully restores HP*& status."
				use(client/C,mob/pokemon/P)
					..()
					full_restore(C,P)

			ragecandybar
				name = "RAGECANDYBAR"
				desc = "Restores POK@MON*HP by 20."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,20)

			fresh_water
				name = "FRESH WATER"
				desc = "Restores POK@MON*HP by 50."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,50)

			soda_pop
				name = "SODA POP"
				desc = "Restores POK@MON*HP by 60."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,60)

			lemonade
				name = "LEMONADE"
				desc = "Restores POK@MON*HP by 80."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,80)

			moomoo_milk
				name = "MOOMOO MILK"
				desc = "Restores POK@MON*HP by 100."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,100)

			energypowder
				name = "ENERGYPOWDER"
				desc = "Restores POK@MON*HP by 50. Bitter."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,50,1)

			energy_root
				name = "ENERGY ROOT"
				desc = "Restores POK@MON*HP by 200. Bitter."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,200,2)

			revive
				name = "REVIVE"
				desc = "Restores a fainted*POK@MON to 1/2 HP."
				use(client/C,mob/pokemon/P)
					..()
					revival(C,P,"half")

			max_revive
				name = "MAX REVIVE"
				desc = "Fully restores a*fainted POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					revival(C,P,"full")

			revival_herb
				name = "REVIVAL HERB"
				desc = "Revives fainted*POK@MON. Bitter."
				use(client/C,mob/pokemon/P)
					..()
					revival(C,P,"full",1)

			sacred_ash
				name = "SACRED ASH"
				desc = "Fully revives all*fainted POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					if(!C.battle)
						C.pack.draw_give_text(C,"It won# have any*effect.")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						C.noscroll = 1
						C.noinput = 1
						sleep(20)

			repel
				name = "REPEL"
				desc = "Repels weak POK@-*MON for 100 steps."
				bmenu = 'quit.dmi'

			super_repel
				name = "SUPER REPEL"
				desc = "Repels weak POK@-*MON for 200 steps."
				bmenu = 'quit.dmi'

			max_repel
				name = "MAX REPEL"
				desc = "Repels weak POK@-*MON for 250 steps."
				bmenu = 'quit.dmi'

			antidote
				name = "ANTIDOTE"
				desc = "Cures poisoned*POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,POIS)

			heal_powder
				name = "HEAL POWDER"
				desc = "Cures all status*problems. Bitter."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,31,1)

			burn_heal
				name = "BURN HEAL"
				desc = "Heals burned*POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,BURN)

			ice_heal
				name = "ICE HEAL"
				desc = "Defrosts frozen*POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,FROZE)

			paralyze_heal
				name = "PARLYZ HEAL"
				desc = "Heals paralyzed*POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,PARA)
			awakening
				name = "AWAKENING"
				desc = "Awakens sleeping*POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,SLEEP)

			full_heal
				name = "FULL HEAL"
				desc = "Eliminates all*status problems."
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,31)

			fire_stone
				name = "FIRE STONE"
				desc = "Evolves certain*kinds of POK@MON."
				stonen = FSTONE
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					evo_stone(C,P,stonen)

			thunder_stone
				name = "THUNDERSTONE"
				desc = "Evolves certain*kinds of POK@MON."
				stonen = TSTONE
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					evo_stone(C,P,stonen)

			water_stone
				name = "WATER STONE"
				desc = "Evolves certain*kinds of POK@MON."
				stonen = WSTONE
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					evo_stone(C,P,stonen)

			leaf_stone
				name = "LEAF STONE"
				desc = "Evolves certain*kinds of POK@MON."
				stonen = LSTONE
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					evo_stone(C,P,stonen)

			moon_stone
				name = "MOON STONE"
				desc = "Evolves certain*kinds of POK@MON."
				stonen = MSTONE
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					evo_stone(C,P,stonen)

			sun_stone
				name = "SUN STONE"
				desc = "Evolves certain*kinds of POK@MON."
				stonen = SSTONE
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					evo_stone(C,P,stonen)

			rare_candy
				name = "RARE CANDY"
				desc = "Raises level of a*POK@MON by one."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					if(P.level == 100)
						C.pack.draw_give_text(C,"It won# have any*effect.")
						C.screen.Add(C.pack.text_window,C.pack.text_window_text)
						sleep(20)
						return
					var/obj/items/I = src
					src = null
					I.dec_item(C,I)
					var/mob/player/Pl = C.mob
					C.noscroll = 1
					C.noinput = 1
					P.level++
					P.compute_stats()
					C.pkmn.draw_hp(C.pkmn.curs.at_which,P.HP,P.MAX_HP)
					C.pkmn.draw_level(C.pkmn.curs.at_which,P.level)
					C.screen.Add(C.pkmn.hp[C.pkmn.curs.at_which],C.pkmn.lev[C.pkmn.curs.at_which])
					P.level_up(C,Pl.pokemon.Find(P))

					return


			ether
				name = "ETHER"
				desc = "Restores PP of one*move by 10."

				use(client/C,mob/pokemon/P)
					..()
					pp_restore(C,P,10,"one")
					return 1

			max_ether
				name = "MAX ETHER"
				desc = "Fully restores PP*of one*move."

				use(client/C,mob/pokemon/P)
					..()
					pp_restore(C,P,100,"one")
					return 1

			max_elixir
				name = "MAX ELIXIR"
				desc = "Fully restores the*PP of one POK@MON."
				use(client/C,mob/pokemon/P)
					..()
					pp_restore(C,P,100,"all")

			elixir
				name = "ELIXIR"
				desc = "Restores PP of all*moves by 10."
				use(client/C,mob/pokemon/P)
					..()
					pp_restore(C,P,10,"all")

			megaelixir
				name = "MEGAELIXIR"

			hp_up
				name = "HP UP"
				desc = "Raises the HP of*one POK@MON."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					stat_adjust(C,P,"hp")

			protein
				name = "PROTEIN"
				desc = "Raises ATTACK of*one POK@MON."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					stat_adjust(C,P,"attack")

			iron
				name = "IRON"
				desc = "Raises DEFENSE of*one POK@MON."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					stat_adjust(C,P,"defense")

			carbos
				name = "CARBOS"
				desc = "Raises SPEED of*one POK@MON."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					stat_adjust(C,P,"speed")

			calcium
				name = "CALCIUM"
				desc = "Raises SPCL.ATK*of one POK@MON."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					stat_adjust(C,P,"aspecial")
			zinc
				name = "ZINC"
				desc = "Raises SPCL.DEF*of one POK@MON."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					stat_adjust(C,P,"dspecial")
			pp_up
				name = "PP UP"
				desc = "Raises max PP of*a selected move."
				bmenu = 'quit.dmi'
				use(client/C,mob/pokemon/P)
					..()
					pp_increase(C,P)
					return 1

			escape_rope
				name = "ESCAPE ROPE"
				desc = "Used for escaping*from caves, etc."
				bmenu = 'quit.dmi'

			berry
				name = "BERRY"
				desc = "A self-restore*item. (10 HP, HOLD)"

				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,10)

			berry_juice
				name = "BERRY JUICE"
				desc = "Restores POK@MON*HP by 20."
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,20)

			gold_berry
				name = "GOLD BERRY"
				desc = "A self-restore*item. (30 HP, HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					heal(C,P,23)

			mint_berry
				name = "MINT BERRY"
				desc = "A self-awakening*for sleep. (HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,SLEEP)

			bitter_berry
				name = "BITTER BERRY"
				desc = "A self-cure for*confusion. (HOLD)"
				submenu = 'gtc.dmi'

			psncureberry
				name = "PSNCUREBERRY"
				desc = "A self-cure for*poison. (HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,POIS)

			przcureberry
				name = "PRZCUREBERRY"
				desc = "A self-cure for*paralysis. (HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,PARA)

			burnt_berry
				name = "BURNT BERRY"
				desc = "A self-cure for*freezing. (HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,FROZE)

			ice_berry
				name = "ICE BERRY"
				desc = "A self-cure for a*burn. (HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,BURN)

			miracleberry
				name = "MIRACLEBERRY"
				desc = "Cures all status*problems. (HOLD)"
				use(client/C,mob/pokemon/P)
					..()
					status_heal(C,P,31)

			mysteryberry
				name = "MYSTERYBERRY"
				desc = "A self-restore*for PP. (HOLD)"

				use(client/C,mob/pokemon/P)
					..()
					pp_restore(C,P,5,"one")
			/**************See what menu we need.... */
			//
			xattack
				name = "X ATTACK"
				desc = "Raises ATTACK.*(1 BTL)"
				submenu = 'gtc.dmi'

			xaccuracy
				name = "X ACCURACY"
				desc = "Raises accuracy.*(1 BTL)"
				submenu = 'gtc.dmi'

			xdefend
				name = "X DEFEND"
				desc = "Raises DEFENSE.*(1 BTL)"
				submenu = 'gtc.dmi'

			xspeed
				name = "X SPEED"
				desc = "Raises SPEED.*(1 BTL)"
				submenu = 'gtc.dmi'

			xspecial
				name = "X SPECIAL"
				desc = "Raises special*stats. (1 BTL)"
				submenu = 'gtc.dmi'

			dire_hit
				name = "DIRE HIT"
				desc = "Ups critical hit*ratio. (1 BTL)"
				submenu = 'gtc.dmi'

			guardspec
				name = "GUARD SPEC."
				desc = "Prevents stat*reduction. (1 BTL)"
				submenu = 'gtc.dmi'



			nugget
				name = "NUGGET"
				desc = "Made of pure gold.*Sell high."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			upgrade
				name = "UP-GRADE"
				desc = "A mysterious box*made by SILPH CO."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			dragon_scale
				name = "DRAGON SCALE"
				desc = "A rare dragon-type*item."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			leftovers
				name = "LEFTOVERS"
				desc = "Restores HP during*battle. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			pink_bow
				name = "PINK BOW"
				desc = "Powers up normal-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			polkadot_bow
				name = "POLKADOT BOW"
				desc = "Powers up normal-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			charcoal
				name = "CHARCOAL"
				desc = "Powers up fire-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			mystic_water
				name = "MYSTIC WATER"
				desc = "Powers up water-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			magnet
				name = "MAGNET"
				desc = "Boosts electric-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			miracle_seed
				name = "MIRACLE SEED"
				desc = "Powers up grass-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			nevermeltice
				name = "NEVERMELTICE"
				desc = "Powers up ice-type*moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			black_belt
				name = "BLACKBELT"
				desc = "Powers up fighting-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			poison_barb
				name = "POISON BARB"
				desc = "Powers up poison-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			soft_sand
				name = "SOFT SAND"
				desc = "Powers up ground-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			sharp_beak
				name = "SHARP BEAK"
				desc = "Powers up flying-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			twistedspoon
				name = "TWISTEDSPOON"
				desc = "Powers up psychic-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			silver_powder
				name = "SILVERPOWDER"
				desc = "Powers up bug-type*moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			hard_stone
				name = "HARD STONE"
				desc = "Powers up rock-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			spell_tag
				name = "SPELL TAG"
				desc = "Powers up ghost-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			dragon_fang
				name = "DRAGON FANG"
				desc = "Powers up dragon-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			blackglasses
				name = "BLACKGLASSES"
				desc = "Powers up dark-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			metal_coat
				name = "METAL COAT"
				desc = "Powers up steel-*type moves. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			bright_powder
				name = "BRIGHT POWDER"
				desc = "Lowers the foe'*accuracy. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			berserk_gene
				name = "BERSERK GENE"
				desc = "Boosts ATTACK but*causes confusion."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			smoke_ball
				name = "SMOKE BALL"
				desc = "Escape from wild*POK@MON. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			scope_lens
				name = "SCOPE LENS"
				desc = "Raises critical*hit ratio. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			kings_rock
				name = "KINGS ROCK"
				desc = "May make the foe*flinch. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			exp_share
				name = "EXP.SHARE"
				desc = "Shares battle EXP.*points. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			quick_claw
				name = "QUICK CLAW"
				desc = "Raises 1st strike*ratio. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			amulet_coin
				name = "AMULET COIN"
				desc = "Doubles monetary*earnings. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			everstone
				name = "EVERSTONE"
				desc = "Stops evolution.* (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			lucky_egg
				name = "LUCKY EGG"
				desc = "Earns extra EXP.*points. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			stick
				name = "STICK"
				desc = "An ordinary stick.*Sell low."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			thick_club
				name = "THICK CLUB"
				desc = "A bone of some*sort. Sell low."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			light_ball
				name = "LIGHT BALL"
				desc = "An odd, electrical*orb. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			lucky_punch
				name = "LUCKY PUNCH"
				desc = "Ups critical hit*ratio of CHANSEY."
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			metal_powder
				name = "METAL POWDER"
				desc = "Raises DEFENSE of*DITTO. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			focus_band
				name = "FOCUS BAND"
				desc = "May prevent faint-*ing. (HOLD)"
				submenu = 'gtc.dmi'
				bmenu = 'quit.dmi'

			New(loc)
				..()
				//Also add in the 'x' sign for quantities
				//On second half and below

				//****************Draws timesfor items


		tms
			//move is move path
			var/move
			var/move_name
			var/move_desc
			submenu = 'ugtc.dmi'
			bmenu = 'quit.dmi'
			select(client/C)
				..()
			//Need to draw TM/HM names here


			use(client/C,mob/pokemon/P)
				..()
				//Teach a move
			tm
				name = "TM"
				Read()
					..()
					draw_name(move_name)
					draw_tm()
					draw_amt()
				//Need to know which move to give
				//Needs a descript too
				desc = ""
				use(client/C,mob/pokemon/P)
					..()
					do_tm(C,P)




				New(loc,client/C,_which,tmnumber,_name,_desc,_move)
					//Which is the number
					//Format: 01,10 etc.

					//************Draws TM information, goes to default New() then draws times

					if(_name)move_name = _name
					if(tmnumber)num = tmnumber
					if(_move)move = _move
					if(_desc)
						move_desc = _desc
						desc = _desc
					if(_which)which = _which
					var/number = (num<10)?("0[num]"):("[num]")
					name += number
					/*world << "------------TM-------------"
					world << "move_name = [move_name]"
					world << "num = [num]"
					world << "which = [number]"
					world << "move_desc = [move_desc]"
					world << "desc = [desc]"
					world << "move = [move]"
					world << "------------TM-------------"*/





			hm
				name = "HM"
				//Need to know which move to give
				//Needs a descript too
				desc = ""
				submenu = 'uc.dmi'
				Read()
					..()
					draw_name(move_name)
					draw_hm()
					draw_amt()

				use(client/C,mob/pokemon/P)
					//This can be used like a TM
					//Don't update the amount, though
					//Takes you to pokemon listing and lists who can/can't use it
					//Much like all the other usables
					..()
					do_tm(C,P)

				New(loc,client/C,_which,hmnumber,_name,_desc,_move)
					//Which is the number

					//*************Draws HM information
					//Then it goes to default New() for name draw
					if(_move)
						move = _move
					if(_desc)
						move_desc = _desc
						desc = _desc
					if(_name)move_name = _name
					if(hmnumber)num = hmnumber
					if(_which)which = _which
					name += "0[num]"



		balls
			Read()
				..()
				draw_name(name)
				draw_amt()
			submenu = 'gtc.dmi'
			bmenu = 'usequit.dmi'
			pokeball
				name = "POK@ BALL"
				desc = "An item for catch-*ing POK@MON."

			greatball
				name = "GREAT BALL"
				desc = "A BALL with a de-*cent success rate."

			ultraball
				name = "ULTRA BALL"
				desc = "A BALL with a high*rate of success."

			masterball
				name = "MASTER BALL"
				desc = "The best BALL. It*never misses."

			heavyball
				name = "HEAVY BALL"
				desc = "A BALL for catch-*ing heavy POK@MON."

			levelball
				name = "LEVEL BALL"
				desc = "A BALL for lower-*level POK@MON."

			lureball
				name = "LURE BALL"
				desc = "A BALL for POK@MON*hooked by a rod."

			friendball
				name = "FRIEND BALL"
				desc = "A BALL that makes*POK@MON friendly."

			fastball
				name = "FAST BALL"
				desc = "A BALL for catch-*ing fast POK@MON."

			moonball
				name = "MOON BALL"
				desc = "A BALL for MOON*STONE evolvers."

			loveball
				name = "LOVE BALL"
				desc = "For catching the*opposite gender."

			parkball
				name = "PARK BALL"
				desc = "The Bug-Catching*Contest BALL."
			select(client/C)
				..()
			New(loc)
				..()
				//Also add in the 'x' sign for quantities
				//On second half and below

				//********Draws times for pokeballs and draws the amount

				//Also add in the item quantity
		keyitems
			bmenu = 'quit.dmi'
			Read()
				..()
			select(client/C)
				..()

			itemfinder
				name = "ITEMFINDER"
				desc = "Checks for unseen*items in the area."

			coin_case
				name = "COIN CASE"
				desc = "Holds up to 9,999*game coins."

			old_rod
				name = "OLD ROD"
				desc = "Use by water to*fish for POK@MON."

			good_rod
				name = "GOOD ROD"
				desc = "A good ROD for*catching POK@MON."

			super_rod
				name = "SUPER ROD"
				desc = "The best ROD for*catching POK@MON."

			use(client/C,mob/pokemon/P)
















		cancel
			name = "CANCEL"
			Read()
				..()
				//Just draws the name, nothing else
				draw_name(name)
			select(client/C)
				var/old_act = C.pack.active
				C.screen -= C.pack.text_window
				C.pack.text_window.Cut()
				C.pack.close_item_menu(C)
				if(old_act == 10)
					C.screen.Add(C.pkmn.mlist,C.pkmn.curs,C.pkmn.window_text,C.pkmn.cancel,C.pkmn.pos[1],C.pkmn.pos[2],C.pkmn.pos[3],C.pkmn.pos[4],C.pkmn.pos[5],C.pkmn.pos[6])
					for(var/i=1;i<=6;i++)
						C.screen.Add(C.pkmn.hp[i],C.pkmn.lev[i])
					C.pkmn.curs.icon_state = "blackitemcursor"
					C.pkmn.active = 1
				C.pack.curs.icon_state = "reditemcursor"







		New(loc,client/C,number,_name)
			..()
			//Draw the name as an overlay for when we display item names in menu
			//First half
			//Just draws the name
			//I should note that TM's are different
			//It draws the move name as the name;also, it has the number drawn to the side...
			//This draws the name for every item

			//********************The first half and second half
			if(_name && istext(_name))name = _name
			if(number)which = number

obj
	statl
		icon = 'stats.dmi'
		layer = MOB_LAYER+7

		New(loc,_x,_y,px,py,is)
			..()
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	movebacking
		icon = 'movebacking.dmi'
		layer = MOB_LAYER+11

		New(loc,_x,_y,px,py,state)
			..()
			icon_state = state
			screen_loc = "[_x]:[px],[_y]:[py]"
	mvcurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		var/at_which = 1
		var/amt
		var/state
		layer = MOB_LAYER+12
		New(loc,_x1,_y1,px1,py1)
			..()
			_x = _x1
			_y =_y1
			px = px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"

		proc
			up()
				if(at_which == 1)return
				at_which--
				_y++
				py += 16
				screen_loc = "[_x]:[px],[_y]:[py]"

			down()
				if(at_which == 4)return
				at_which++
				_y--
				py -= 16
				screen_loc = "[_x]:[px],[_y]:[py]"

	yesnocurs
		var/at_which = 1
		//State will be delete for first
		//And Stop for stop learning new move
		//del or stop
		var/obj/mvcurs/mcurs
		var/can_close = 0
		var/state = "del"
		var/obj/attack/_move
		var/mob/pokemon/P
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		layer = MOB_LAYER+10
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
				_y++
				py += 16
				screen_loc = "[_x]:[px],[_y]:[py]"
			down()
				if(at_which == 2)return
				at_which++
				_y--
				py -= 16
				screen_loc = "[_x]:[px],[_y]:[py]"
	yesnob
		icon = 'yesno.dmi'
		layer = MOB_LAYER+9
		New(loc,_x,_y,px,py,state)
			..()
			icon_state = state
			screen_loc = "[_x]:[px],[_y]:[py]"



