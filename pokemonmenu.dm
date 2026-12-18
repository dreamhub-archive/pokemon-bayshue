



//This has a few unique items
//The options here could include some HM or other moves
//I'll need to expand the menu somehow...
//Deal with that later

//Seems this saves menu position too. Bleh. Good thing it's only one screen

//Need player pkmn list
pkmnmenu
	New(_owner)
		..()
		for(var/i=1;i<=6;i++)
			if(i <= 4)
				movelist[i] = list()
			pos[i] = list()
			hp[i] = list()
			lev[i] = list()
		owner = _owner
		C = owner.client

		var/_y = 9
		var/py = 0
		for(var/i=1;i<=5;i++)
			var/obj/menubar/B = new
			B.screen_loc = "10:16,[_y]:[py]"
			B.rhalf.screen_loc = "14:16,[_y]:[py]"

			_y -= 2
			py += 16

			menubars += B

	var/tmp
		obj
			list/cancel = list()
			pkmnmenu/list/mlist = list()
			moveback/list/mvlist = list()
			pcursor/curs
			pcursor/subcursor/scurs
			pcursor/mcursor/mcurs
			pcursor/movecursor/mvcurs
			yesnocurs/yncurs
			mvcurs/ppcurs
			list/moves = list()
			list/yes_no = list()
			list/givetake = list()
			list/window_text = list()
			list/submenu = list()
			list/movedesc = list()
			list/typep = list()
			list/atkp = list()
			list/where = list()
			list/typeT = list()

			//Chuck in 5 of these to start with
			list/menubars = list()
			//In these poses. The little pokemon icon will be the FIRST item
			//Has to move in, out plus have the little box if it's holding something
			hp[6]
			lev[6]
			pos[6]
			movelist[4]

			highlight/S
			highlight/B
			highlight/Sw
			highlight/Bw
		tmp/mob/player/owner
		tmp/active = 0
	var/client/C

	proc
		get_input(option)
			switch(option)
				if("up")
					if(S.active)
						//Go left or up
						if(S.at_which == 1)return
						if(S.at_which == 2)
							//Up
							S.at_which = 1
							C.screen.Remove(S,S.rhalf)
							C.screen += B
						else
							S.at_which--
							S._y += 2
							S.py -= 16
							S.screen_loc = "10:16,[S._y]:[S.py]"
							S.rhalf.screen_loc = "14:16,[S._y]:[S.py]"
					else
						if(scurs)
							scurs.up()
							return
				if("down")
					if(S.active)
						//Go right or down
						if(S.at_which == 1 && owner.pokemon.len == 1)return
						if(S.at_which == 1)
							C.screen -= B
							S.at_which = 2
							S._y = 9
							S.py = 0
							S.screen_loc = "10:16,[S._y]:[S.py]"
							S.rhalf.screen_loc = "14:16,[S._y]:[S.py]"
							C.screen.Add(S,S.rhalf)
						else
							if(S.at_which == owner.pokemon.len)return
							S.at_which++
							S._y -= 2
							S.py += 16
							S.screen_loc = "10:16,[S._y]:[S.py]"
							S.rhalf.screen_loc = "14:16,[S._y]:[S.py]"
					else
						if(scurs)
							scurs.down()
							return

				if("left")
					if(S.active)
						//Go left
						S.at_which = 1
						C.screen.Remove(S,S.rhalf)
						C.screen += B
				if("right")
					if(S.active)
						//Go right
						if(S.at_which != 1)return
						if(owner.pokemon.len == 1)return
						S.at_which = 2
						C.screen -= B
						S._y = 9
						S.py = 0
						S.screen_loc = "10:16,[S._y]:[S.py]"
						S.rhalf.screen_loc = "14:16,[S._y]:[S.py]"
						C.screen.Add(S,S.rhalf)

				if("input")
					if(S.active == 1)
						//Open submenu
						S.active = 0
						//Add scurs
						//Submenu or switch
						if(!submenu.len)
							var/list/states = icon_states('pokemenu/submenu.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))

								submenu += new/obj/pkmnsub(null,_x+10,_y+1,2,2,state,'pokemenu/submenu.dmi')
						C.screen += submenu
						scurs = new
						scurs._x = 10
						scurs._y = 4
						scurs.px = 0
						scurs.py = 16
						scurs.active = 1
						scurs.screen_loc = "[scurs._x]:[scurs.px],[scurs._y]:[scurs.py]"
						C.screen += scurs
					else if(S.active == 2)
						//Need to get the right position
						do_switch()
						//Good
						S.active = 1
					else if(scurs.active)
						switch(scurs.at_which)
							if(1)
								//world << "Summary"
								scurs.active = 0
								C.statm.open()
							if(2)
								switch_pkmn()
							if(3)
								//world << "Item"
								C << "Disabled right now"
							if(4)
								//Close submenu
								close_submenu()
								//world << "Exit"


		draw_name_hpbar(mob/pokemon/P,_x,_y,px,py)
			var/list/temp_list = list()
			var/_icon = get_picon(P.bicon)
			for(var/y=0;y<=1;y++)
				for(var/x=0;x<=1;x++)
					temp_list += new/obj/pkmnpicture(null,_x-2+x,_y+y,-20,py-12,"[x+(0.5*P.boff)],[y]",_icon,MOB_LAYER+6)

			temp_list += draw_text(_x,_y,px,py,P.name,MOB_LAYER+6,10,'fonts/font4.dmi')
			var/color = "g"
			if((P.HP/P.MAX_HP)*100 <= 50)
				color = "y"
			if((P.HP/P.MAX_HP)*100 <= 20)
				color = ""
			var/obj/rbar = new/obj/hpbar(null,_x+6,_y,px+4,py+3,"32[color]",MOB_LAYER+6)
			var/obj/mbar = new/obj/hpbar(null,_x+5,_y,px+4,py+3,"32[color]",MOB_LAYER+6)
			var/obj/lbar = new/obj/hpbar(null,_x+4,_y,px+4,py+3,"32[color]",MOB_LAYER+6)


			var/bars = (P.HP < 1)?(0):(max(round(P.HP/P.MAX_HP*96),1))
			if(!bars)
				rbar.icon_state = ""
				mbar.icon_state = ""
				lbar.icon_state = ""
			else
				if(bars > 64)
					bars = 96 - bars
					rbar.icon_state = "[32-bars%32][color]"
				else if(bars > 32 && bars <= 64)
					rbar.icon_state = ""
					bars = 64 - bars
					mbar.icon_state = "[32-bars%32][color]"
				else
					rbar.icon_state = ""
					mbar.icon_state = ""
					bars = 32 - bars
					lbar.icon_state = "[32-bars%32][color]"
			temp_list.Add(lbar,mbar,rbar)
			var/_pos = owner.pokemon.Find(P)
			var/list/L = pos[_pos]
			L += temp_list
			mlist += temp_list
		draw_level_gen_HP(mob/pokemon/P,_x,_y,px,py)
			var/list/temp_list = list()
			var/font = 'fonts/font4.dmi'
			var/lev = "~[P.level]"
			if(P.level==100)lev = "100"
			//If a staus effect or dead
			if((P.status&31) || P.HP <= 0)
				if(P.HP <= 0)
					temp_list += new/obj/letter(null,_x,_y,px,py,"F1",MOB_LAYER+6,'fonts/status.dmi')
					temp_list += new/obj/letter(null,_x,_y,px+20,py,"F2",MOB_LAYER+6,'fonts/status.dmi')
				else if(P.status&31)
					temp_list += new/obj/letter(null,_x,_y,px,py,"[P.status]1",MOB_LAYER+6,'fonts/status.dmi')
					temp_list += new/obj/letter(null,_x,_y,px+20,py,"[P.status]2",MOB_LAYER+6,'fonts/status.dmi')
			else
				temp_list += draw_text(_x,_y,px,py,lev,MOB_LAYER+6,10,font)
			var/gen = ""
			if(P.gender == MALE)gen = "%"
			if(P.gender == FEMALE)gen = "^"
			temp_list += draw_text(_x+2,_y,0,py,gen,MOB_LAYER+6,10,'fonts/font4.dmi')
			var/_hp = "[P.HP]/"
			if(P.MAX_HP < 10)_hp += "  [P.MAX_HP]"
			else if(P.MAX_HP >= 10 && P.MAX_HP < 100)_hp += " [P.MAX_HP]"
			else _hp += "[P.MAX_HP]"
			temp_list += draw_text_back(_x+6,_y,px+8,py,_hp,MOB_LAYER+6,10,'fonts/font4.dmi')
			var/_pos = owner.pokemon.Find(P)
			var/list/L = pos[_pos]
			L += temp_list
			mlist += temp_list
		draw_first_pos(mob/pokemon/P)
			//Draw the menu
			//Name
			var/list/temp_list = list()
			//Little picture
			var/_icon = get_picon(P.bicon)
			for(var/y=0;y<=1;y++)
				for(var/x=0;x<=1;x++)
					temp_list += new/obj/pkmnpicture(null,x+1,y+8,0,18,"[x+(0.5*P.boff)],[y]",_icon,MOB_LAYER+6)

			temp_list += draw_text(3,8,0,2,P.name,MOB_LAYER+5,10,'fonts/font4.dmi')
			//Level-->status if one
			var/lev = "~[P.level]"
			if(P.level==100)lev = "100"
			if((P.status&31) || P.HP <= 0)
				if(P.HP <= 0)
					temp_list += new/obj/letter(null,3,7,16,16,"F1",MOB_LAYER+5,'fonts/status.dmi')
					temp_list += new/obj/letter(null,3,7,36,16,"F2",MOB_LAYER+5,'fonts/status.dmi')
				else if(P.status&31)
					temp_list += new/obj/letter(null,3,7,16,16,"[P.status]1",MOB_LAYER+5,'fonts/status.dmi')
					temp_list += new/obj/letter(null,3,7,36,16,"[P.status]2",MOB_LAYER+5,'fonts/status.dmi')
			else
				temp_list += draw_text(3,7,16,16,lev,MOB_LAYER+5,10,'fonts/font4.dmi')
			//Gender
			var/gen = ""
			if(P.gender == MALE)gen = "%"
			if(P.gender == FEMALE)gen = "^"
			temp_list += draw_text(5,7,16,16,gen,MOB_LAYER+5,10,'fonts/font4.dmi')
			//HP
			var/_hp = "[P.HP]/"
			if(P.MAX_HP < 10)_hp += "  [P.MAX_HP]"
			else if(P.MAX_HP >= 10 && P.MAX_HP < 100)_hp += " [P.MAX_HP]"
			else _hp += "[P.MAX_HP]"
			temp_list += draw_text_back(6,6,-8,16,_hp,MOB_LAYER+5,10,'fonts/font4.dmi')
			//HP bars
			var/color = "g"
			if((P.HP/P.MAX_HP)*100 <= 50)
				color = "y"
			if((P.HP/P.MAX_HP)*100 <= 20)
				color = ""
			var/obj/rbar = new/obj/hpbar(null,5,7,0,3,"32[color]",MOB_LAYER+5)
			var/obj/mbar = new/obj/hpbar(null,4,7,0,3,"32[color]",MOB_LAYER+5)
			var/obj/lbar = new/obj/hpbar(null,3,7,0,3,"32[color]",MOB_LAYER+5)


			var/bars = (P.HP < 1)?(0):(max(round(P.HP/P.MAX_HP*96),1))
			if(!bars)
				rbar.icon_state = ""
				mbar.icon_state = ""
				lbar.icon_state = ""
			else
				if(bars > 64)
					bars = 96 - bars
					rbar.icon_state = "[32-bars%32][color]"
				else if(bars > 32 && bars <= 64)
					rbar.icon_state = ""
					bars = 64 - bars
					mbar.icon_state = "[32-bars%32][color]"
				else
					rbar.icon_state = ""
					mbar.icon_state = ""
					bars = 32 - bars
					lbar.icon_state = "[32-bars%32][color]"
			temp_list.Add(lbar,mbar,rbar)
			var/list/L = pos[1]
			L += temp_list
			mlist += temp_list
		open2()
			//world << "La"
			//Need a way ti store these so I can move them around
			S = new(null,"small")
			B = new(null,"big")
			active = 1
			if(!mlist.len)
				//Make the pieces
				//pkmnmenu.dmi
				var/list/states = icon_states('pokemenu/mainmenu.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					mlist += new/obj/pkmnmenu(null,_x,_y,state)
			draw_first_pos(owner.pokemon[1])
			/**********Done with first position*********/
			//Need backing for others
			//Might want to keep a list of these

			//1
			var/_x = 9
			var/_y = 9
			var/py = 0
			for(var/i=2;i<=owner.pokemon.len;i++)
				var/obj/menubar/B = menubars[i-1]
				mlist.Add(B,B.rhalf)
				draw_name_hpbar(owner.pokemon[i],_x,_y,-20,py+18)
				draw_level_gen_HP(owner.pokemon[i],_x,_y,0,py)

				_y -= 2
				py += 16




			S.at_which = 1
			B.at_which = 1
			S.screen_loc = "10:16,9"
			S.rhalf.screen_loc = "14:16,9"
			S.owner = owner
			S.active = 1
			S._y = 9
			S.py = 0
			B.screen_loc = "5:15,6:10"
			C.screen += B
			C.screen += mlist


		process_submenu()
			//Need to trap the correct input here...
			/*if(scurs.blimit == 3)
					//Give/Take
				if(scurs._y == 4)
					//Give
					give()
				else
					//Take
					take()
			else
				var/count
				var/mob/pokemon/P = owner.pokemon[curs.at_which]
				for(var/obj/attack/A in P.moves)
					count += (A.name in outofbattlemoves)

				switch(scurs._y)
					if(4)
						//Cancel
						//Good
						close_submenu()
						if(count == 4)
							open_give_take()
					if(5)
						//Item
						close_submenu()
						if(count == 4)
							draw_moves()
						else
							open_give_take()
					if(6)
						//Move
						close_submenu()
						if(count == 4)
							switch_pkmn()
						else
							draw_moves()
					if(7)
						//Switch
						//Looks good
						close_submenu()
						if(count == 4)
							owner.client.statm.open()
						else
							switch_pkmn()
					if(8)
						//Stats

						if(count == 4)
							var/obj/attack/A = P.moves[scurs.index[4]]
							A.field_effect(owner.client)
						else
							close_submenu()
							owner.client.statm.open()
					if(9)
						var/obj/attack/A
						if(count >= 3)
							A = P.moves[scurs.index[3]]
						else if(count == 2)
							A = P.moves[scurs.index[2]]
						else
							A = P.moves[scurs.index[1]]

						A.field_effect(owner.client)

					if(10)
						var/obj/attack/A
						if(count == 2)
							A = P.moves[scurs.index[1]]
						else
							A = P.moves[scurs.index[2]]

						A.field_effect(owner.client)
					if(11)
						var/obj/attack/A = P.moves[1]
						A.field_effect(owner.client)
						//Some other skill to use
						*/


		give()
			//Works the same as give from item menu
			//Open item menu
			active = 0
			owner.client.pack.open_item_menu(owner.client)
			owner.client.screen.Remove(mlist,curs,window_text,cancel,pos[1],pos[2],pos[3],pos[4],pos[5],pos[6])
			for(var/i=1;i<=6;i++)
				owner.client.screen.Remove(hp[i],lev[i])
			owner.client.screen -= scurs
			owner.client.screen -= givetake
			del scurs
			owner.client.pack.active = 10
			givetake.Cut()
		take()
			var/mob/pokemon/P = owner.pokemon[curs.at_which]
			if(!owner.client.pack.text_window.len)
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					owner.client.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+7)//5

			owner.client.screen -= scurs
			owner.client.screen += owner.client.pack.text_window
			owner.client.noinput = 1
			owner.client.noscroll = 1
			if(!P.held)

				owner.client.pack.draw_give_text(owner.client,"[P.name] isn#*holding anything.")
				sleep(20)

			else
				var/obj/items/H = P.held
				var/list/stuff = list()
				if(istype(H,/obj/items/items))
					stuff = owner.client.pack.items
				else if(istype(H,/obj/items/tms))
					stuff = owner.client.pack.TMs
				else if(istype(H,/obj/items/balls))
					stuff = owner.client.pack.pokeballs
				else if(istype(H,/obj/items/keyitems))
					stuff = owner.client.pack.key_items

				var/obj/items/I = locate(H.type) in stuff
				if(I)
					I.how_many++
					I.update_amt()
				else
					stuff += new H.type(null,owner.client,stuff.len,H.num)
					stuff.Swap(stuff.len,stuff.len-1)
					P.held = null


				owner.client.pack.draw_give_text(owner.client,"Took [H.name]*from [P.name].")
				del H
				sleep(20)

				stuff = pos[curs.at_which]
				var/obj/O = stuff[1]
				O.overlays.Cut()

				var/image/I2 = image('pkmnicons.dmi',O,"[P.which_icon]br",O.layer)
				I2.pixel_x = 32
				O.overlays += I2
				I2 = image('pkmnicons.dmi',O,"[P.which_icon]tl",O.layer)
				I2.pixel_y = 32
				O.overlays += I2
				I2 = image('pkmnicons.dmi',O,"[P.which_icon]tr",O.layer)
				I2.pixel_y = 32
				I2.pixel_x = 32
				O.overlays += I2

			owner.client.noinput = 0
			owner.client.noscroll = 0

			owner.client.screen -= owner.client.pack.text_window
			owner.client.screen -= owner.client.pack.text_window_text
			owner.client.screen -= givetake
			window_draw("Choose a POK@MON.")
			del scurs
			curs.icon_state = "blackitemcursor"
			owner.client.pack.text_window.Cut()
			owner.client.pack.text_window_text.Cut()
			givetake.Cut()


		open_give_take()
			var/list/states = icon_states('givetake.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				givetake += new/obj/givetake(null,_x,_y,state)


			window_draw("")
			scurs = new
			scurs._x = 10
			scurs._y = 4
			scurs.px = 10
			scurs.py = -9
			scurs.tlimit = 4
			scurs.blimit = 3
			scurs.screen_loc = "[scurs._x]:[scurs.px],[scurs._y]:[scurs.py]"
			curs.icon_state = curs.icon_state + "outline"
			owner.client.screen += scurs

			owner.client.screen += givetake

		move_switch()
			//Looks good
			if(mvcurs.start != mvcurs.end)
				var/mob/pokemon/P = owner.pokemon[curs.at_which]

				var/list/L1 = movelist[mvcurs.start]
				var/list/L2 = movelist[mvcurs.end]
				owner.client.screen.Remove(L1,L2)
				L1.Cut()
				L2.Cut()
				draw_move(P,mvcurs.start,mvcurs.end)
				draw_move(P,mvcurs.end,mvcurs.start)
				L1 = movelist[mvcurs.start]
				L2 = movelist[mvcurs.end]
				owner.client.screen.Add(L1,L2)
				P.moves.Swap(mvcurs.start,mvcurs.end)

			owner.client.screen -= where
			where.Cut()
			owner.client.screen.Add(movedesc,atkp,typep,typeT)
			owner.client.screen -= mvcurs.hold
			del mvcurs.hold
			mvcurs.start = 0
			mvcurs.end = 0
			owner.client.noclose = 0
			return



		draw_atk(_pow)
			var/x = 9
			var/y = 5
			var/px = 8
			var/py = 10
			var/pow = "ATTK/"
			if(_pow == 0)
				pow += "---"
			else
				if(_pow < 100)
					pow += " [_pow]"
				else
					pow += "[_pow]"

			owner.client.screen -= atkp
			atkp.Cut()
			atkp += draw_text(x,y,px,py,pow,MOB_LAYER+9)//5
			owner.client.screen += atkp

		draw_type(_type)
			var/x = 2
			var/y = 5
			var/px = 16
			var/py = 10
			owner.client.screen -= typep
			typep.Cut()
			typep += draw_text(x,y,px,py,_type,MOB_LAYER+9)//5
			owner.client.screen += typep

		close_moves()
			owner.client.screen -= mvlist
			owner.client.screen.Remove(movelist[1],movelist[2],movelist[3],movelist[4],typep,atkp,typeT)
			for(var/i=1;i<=4;i++)
				var/list/L = movelist[i]
				L.Cut()
			mvlist.Cut()
			typep.Cut()
			atkp.Cut()
			typeT.Cut()

			owner.client.screen -= mvcurs
			owner.client.screen -= movedesc
			movedesc.Cut()
			del mvcurs

		draw_move(mob/pokemon/P,move,_loc)
			var/list/ys = list(12,11,10,9)
			var/list/pys = list(2,-14,-30,-46)
			var/_x
			var/_y
			var/_px
			var/_py
			var/x = 3
			var/y = ys[_loc]
			var/px = -16
			var/py = pys[_loc]
			var/obj/attack/A = P.moves[move]
			var/list/L = movelist[_loc]
			if(A)
				L += draw_text(x,y,px,py,A.name,MOB_LAYER+9)//5
				//Draw the PP and move stuff
				_x = 8
				_y = y-1
				_py = py+8//10
				_px = 15
				L += new/obj/letter(null,_x,_y,_px,_py,"{",MOB_LAYER+9)//5
				_px = 39
				L += new/obj/letter(null,_x,_y,_px,_py,"{",MOB_LAYER+9)//5

				//Draw in the PP
				_x = 11
				_px = -8
				var/pp
				if(A.max_PP < 10)
					pp = " [A.PP]/ [A.max_PP]"
				else
					if(A.PP >= 10)
						pp = "[A.PP]/[A.max_PP]"
					else
						pp = " [A.PP]/[A.max_PP]"

				L += draw_text(_x,_y,_px,_py,pp,MOB_LAYER+9)//5


			else
				mvlist += new/obj/letter(null,x,y,px,py,"-",MOB_LAYER+9)//5
				_x = 8
				_y = y-1
				_py = py+8//10
				_px = 15
				mvlist += new/obj/letter(null,_x,_y,_px,_py,"-",MOB_LAYER+9)//5
				_px = 39
				mvlist += new/obj/letter(null,_x,_y,_px,_py,"-",MOB_LAYER+9)//5


		draw_moves()
			var/x = 0
			var/y= 0
			var/px = 0
			var/py= 0
			var/mob/pokemon/P = owner.pokemon[owner.client.pkmn.curs.at_which]
			//moveback.dmi
			for(var/_y=0;_y<=13;_y++)
				for(var/_x=0;_x<=14;_x++)
					mvlist += new/obj/moveback(null,_x+1,_y+1,px,py,"[_x],[_y]")




			//Draw icon, name, level and add blocks to top of menu;one continuous thing
			//Icon first, then
			//Good
			x = 3
			y = 13
			px = -12
			py = 2
			mvlist += new/obj/pkmnicon(null,x,y,px,py,P.which_icon,0,MOB_LAYER+9)//5

			var/_text = "[P.name]"
			if(P.level == 100)
				_text += "100"
			else if(P.level > 10)
				_text += "~[P.level]"
			else
				_text += "~[P.level] "

			x = 4
			y = 13
			px = 24
			py = 18
			//Do this the long way to get x to start at for filling the menu
			for(var/i=1;i<=length(_text);i++)
				mvlist += new/obj/letter(null,x,y,px,py,copytext(_text,i,i+1),MOB_LAYER+9)//5
				if(px + 24 >= 127)
					px = (px + 24) - 127 - 1
					x += 4
				else
					px += 24

			var/start = x+2

			if(px > 100)
				start+=2
			for(var/i=start;i<=14;i++)
				mvlist += new/obj/moveback(null,i,y,0,0,"extra")

			//Draw the moves

			var/obj/attack/A


			for(var/i=1;i<=length(P.moves);i++)
				draw_move(P,i,i)


			//Draw in stuff at bottom
			A = P.moves[1]
			x = 2
			y = 6
			px = -8
			py = 2
			typeT += draw_text(x,y,px,py,"TYPE/",MOB_LAYER+9)//5
			//Draw type


			var/_type = get_type_text(A._type)
			draw_type(_type)


			//Power




			draw_atk(A.power)


			move_descript(A.desc)

			owner.client.screen += mvlist
			owner.client.screen.Add(movelist[1],movelist[2],movelist[3],movelist[4],typeT)

			//Add cursor
			mvcurs = new(null,1,12,10,-2)
			owner.client.screen += mvcurs


		move_descript(_text)
			//PERFECT!
			owner.client.screen -= movedesc
			movedesc.Cut()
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

				movedesc += new/obj/letter(null,_x,_y,x_off,y_off,let,MOB_LAYER+9)//6

			owner.client.screen += movedesc

		do_switch()
			//world <<"Do switch!"
			//world << "S pos = [S.at_which]"
			//world << "Other pos = [(Sw)?(Sw.at_which):(Bw.at_which)]"
			var/pos1 = S.at_which
			var/pos2 = (Sw)?(Sw.at_which):(Bw.at_which)
			if(Sw)
				C.screen.Remove(Sw,Sw.rhalf)
				del Sw.rhalf
				del Sw
			if(Bw)
				C.screen -= Bw
				del Bw
			if(pos1 != pos2)
				//world << "Switch"
				var/list/L1 = pos[pos1]
				var/list/L2 = pos[pos2]
				C.screen.Remove(L1,L2)
				mlist.Remove(L1,L2)
				L1.Cut()
				L2.Cut()
				owner.pokemon.Swap(pos1,pos2)
				//Draw stuff at the new position
				var/_x = 9
				var/_y = 0
				var/py = 0
				//9 0	-->2 7
				//7 16  -->3 4
				//5 32  -->4 1
				//3 48  -->5 -2
				//1 64  -->6 -5
				var/list/yconv = list("2"=9,"3"=7,"4"=5,"5"=3,"6"=1)
				var/list/pyconv = list("2"=0,"3"=16,"4"=32,"5"=48,"6"=64)
				if(pos1 == 1)
					draw_first_pos(owner.pokemon[pos1])
				else
					_y = yconv["[pos1]"]
					py = pyconv["[pos1]"]
					draw_name_hpbar(owner.pokemon[pos1],_x,_y,-20,py+18)
					draw_level_gen_HP(owner.pokemon[pos1],_x,_y,0,py)

				if(pos2 == 1)
					draw_first_pos(owner.pokemon[pos2])
				else
					_y = yconv["[pos2]"]
					py = pyconv["[pos2]"]
					draw_name_hpbar(owner.pokemon[pos2],_x,_y,-20,py+18)
					draw_level_gen_HP(owner.pokemon[pos2],_x,_y,0,py)
				L1 = pos[pos1]
				L2 = pos[pos2]
				C.screen.Add(L1,L2)
				//world << "Done switch"





		switch_pkmn()
			close_submenu()
			if(owner.pokemon.len == 1)return
			//world << "Here switch!"

			if(S.at_which != 1)
				Sw = new(null,"small")
				Sw.screen_loc = S.screen_loc
				Sw.rhalf.screen_loc = S.rhalf.screen_loc
				Sw.at_which = S.at_which
				C.screen.Add(Sw,Sw.rhalf)
			else
				Bw = new(null,"big")
				Bw.screen_loc = B.screen_loc
				Bw.at_which = 1
				C.screen += Bw
			S.active = 2
			//owner.client.screen -= window_text
			//window_draw("Move to where?")
			//if(owner.pokemon.len == 1)return
			/*var/list/conv = list("13"=1,"11"=2,"9"=3,"7"=4,"5"=5,"3"=6)
			curs.icon_state = "blackitemcursoroutline"
			mcurs = new(null,owner)
			mcurs._x = curs._x
			mcurs._y = curs._y
			mcurs.px = curs.px
			mcurs.py = curs.py
			mcurs.screen_loc = curs.screen_loc
			owner.client.screen += mcurs
			mcurs.start = conv["[curs._y]"]*/


		moves()
		item()
		stats()
		open_submenu()
			/*owner.client.screen -= window_text
			window_text.Cut()
			//Extra attack options in the menu...
			//First, see what menu we'll need
			var/_len
			var/list/to_draw = list()
			var/list/ind = list()
			var/list/existing = list("STATS","SWITCH","MOVE","ITEM","CANCEL")
			var/mob/pokemon/P = owner.pokemon[curs.at_which]
			for(var/i=1;i<=P.moves.len;i++)
				var/obj/attack/A = P.moves[i]
				if(A.name in outofbattlemoves)
					to_draw += A.name
					ind += i
			var/cmenu
			_len = to_draw.len
			switch(to_draw.len)
				if(0)
					cmenu = 'pkmnsub.dmi'
				if(1)
					cmenu = 'pkmnsub1.dmi'
				if(2)
					cmenu = 'pkmnsub2.dmi'
				if(3,4)
					cmenu = 'pkmnsub3.dmi'
			var/list/states = icon_states(cmenu)
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				submenu += new/obj/pkmnsub(null,_x,_y,state,cmenu)

			//Now, add move names in
			if(to_draw.len && to_draw.len <= 2)
				var/_y = 9
				var/_x = 7
				var/py = 26
				var/px = 0
				for(var/i=to_draw.len;i>=1;i--)
					submenu += draw_text(_x,_y,px,py,to_draw[i],MOB_LAYER+8)//6
					_y++
					py += 16
			if(to_draw.len >= 3)
				to_draw += existing
				if(_len == 4)
					to_draw.Cut(9)
				var/_y = 2
				var/_x = 7
				var/py = 10
				var/px = 0
				for(var/i=to_draw.len;i>=1;i--)
					submenu += draw_text(_x,_y,px,py,to_draw[i],MOB_LAYER+8)//6
					_y++
					py += 16
					if(py > 127)
						py = py - 127
						_y += 4

			owner.client.screen += submenu

			curs.icon_state = "blackitemcursoroutline"
			var/cur_y
			var/_py
			switch(_len)
				if(0)
					cur_y = 8
					_py = 8
				if(1)
					cur_y = 9
					_py = 20
				if(2)
					cur_y = 10
					_py = 36
				if(3,4)
					cur_y = 11
					_py = 52
			scurs = new
			scurs.index = ind.Copy()
			scurs._x = 5
			scurs._y = cur_y
			scurs.px = 26
			scurs.py = _py
			scurs.tlimit = cur_y
			scurs.screen_loc = "[scurs._x]:[scurs.px],[scurs._y]:[scurs.py]"

			owner.client.screen += scurs*/

		close_submenu()
			C.screen -= submenu
			del scurs
			S.active = 1
			/*owner.client.screen -= scurs
			owner.client.screen -= submenu
			owner.client.screen -= givetake
			del scurs
			curs.icon_state = "blackitemcursor"
			submenu.Cut()
			givetake.Cut()
			window_draw("Choose a POK@MON.")*/

		open()
			open2()
			return
			/*active = 1

			if(!mlist.len)
				//Make the pieces
				//pkmnmenu.dmi
				for(var/_y=0;_y<=13;_y++)
					for(var/_x=0;_x<=14;_x++)
						mlist += new/obj/pkmnmenu(null,_x,_y,"[_x],[_y]")



			owner.client.screen += mlist

			draw_pkmn()

			//Add cursor
			//See if it was saved
			//if(!saved_pos.len)
			curs = new
			curs._x = 1
			curs._y = 13
			curs.px = -14
			curs.py = 14
			curs.screen_loc = "[curs._x]:[curs.px],[curs._y]:[curs.py]"
			owner.client.screen += curs
			//var/obj/I = pos1[1]
			var/list/L = pos[1]
			var/obj/I = L[1]
			I.px += 16
			I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

			//Need to draw in window at bottom, too
			window_draw("Choose a POK@MON.")*/

		draw_level(which,level)
			var/list/stuff = lev[which]
			owner.client.screen -= stuff
			stuff.Cut()
			var/_lev
			var/mob/pokemon/P = owner.pokemon[which]
			switch(P.status)
				if(1)
					_lev = "PSN"
				if(2)
					_lev = "PAR"
				if(4)
					_lev = "SLP"
				if(8)
					_lev = "BRN"
				if(16)
					_lev = "FRZ"
				else
					if(level < 10)
						_lev = "~[level] "
					else if(level < 100)
						_lev = "~[level]"
					else
						_lev = "100"

			if(P.HP <= 0)
				_lev = "FNT"
			var/_py = (which-1)*16
			var/y = 13 - (which-1)*2
			stuff += draw_text(7,y,0,-6+_py,_lev,MOB_LAYER+5)//3

		draw_hp(which,HP,maxHP,stone,tm)
			var/list/stuff = hp[which]
			owner.client.screen -= stuff
			stuff.Cut()
			var/x = 10
			var/y = 13 - (which-1)*2
			var/_py = (which-1)*16
			if(!HP && !maxHP)
				//We're going to draw able/not able
				var/_able
				if(stone)
					var/mob/pokemon/P = owner.pokemon[which]
					_able = "NOT ABLE"
					if(P.stoneevo&stone)
						_able = "ABLE"
				if(tm)
					var/obj/items/tms/I = owner.client.pack.displayed_items[owner.client.pack.curs.at_which]
					var/mob/pokemon/P = owner.pokemon[which]
					_able = "NOT ABLE"
					if(P.pname in TM[I.num])
						_able = "ABLE"

				stuff += draw_text(x,y,0,-6+_py,_able,MOB_LAYER+5)//3
			else
				x = 9
				//var/state = "32"
				for(var/i = 1 to 7)
					//Could draw it in here;just steps down the bar pieces
					//Wouldn't need it for the last piece
					stuff += new/obj/hpmeter(null,x,y,8,_py,"meter[i]")
					x++
				var/color = "g"
				var/bars = round((HP/maxHP)*144,1)
				if((HP/maxHP)*100 <= 50)
					color = "y"
				if((HP/maxHP)*100 <= 20)
					color = ""

				var/state = "32"

				x = 10
				for(var/i=2;i<=6;i++)
					switch(i)
						if(2)
							if(bars <= 16)
								state = "[(bars%32)-1][color]"
							else
								state = "15[color]"
							stuff += new/obj/hpbar(null,x,y,8,_py,state)
						if(3)
							if(bars > 16 && bars <= 48)
								state = "[(bars%32)+16][color]"
							else if(bars > 48)
								state = "32[color]"
							else
								state = ""

							stuff += new/obj/hpbar(null,x,y,8,_py,state)

						if(4)
							if(bars > 48 && bars <= 80)
								state = "[(bars%32)+16][color]"
							else if(bars > 80)
								state = "32[color]"
							else
								state = ""
							stuff += new/obj/hpbar(null,x,y,8,_py,state)
						if(5)
							if(bars > 80 && bars <= 112)
								state = "[(bars%32)+16][color]"
							else if(bars > 112)
								state = "32[color]"
							else
								state = ""

							stuff += new/obj/hpbar(null,x,y,8,_py,state)
						if(6)
							if(bars > 112 && bars <= 144)
								state = "[(bars%32)+16][color]"
							else
								state = ""

							stuff += new/obj/hpbar(null,x,y,8,_py,state)
					x++
					state = "32[color]"

				var/_hp
				if(HP < 10)
					_hp = "  [HP]"
				else if(HP < 100)
					_hp = " [HP]"
				else
					_hp = "[HP]"
				_hp += "/"

				if(maxHP < 10)
					_hp += "  [maxHP]"
				else if(maxHP < 100)
					_hp += " [maxHP]"
				else
					_hp += "[maxHP]"

				stuff += draw_text_back(15,y,8,18+_py,_hp,MOB_LAYER+5)//3




		draw_stats(name,HP,maxHP,level,y,_py,which,holding,count)
			//Still need to add little pictures
			//They shift over when cursor is pointing there
			var/list/stuff = list()

			//Add in little icon first
			//Need HP bar
			//Add meter here
			stuff = pos[count]


			var/_x = 1
			stuff += new/obj/pkmnicon(null,_x,y,-4,_py,which,holding)

			draw_hp(count,HP,maxHP)
			/*var/color = "g"
			var/bars = round((HP/maxHP)*144,1)
			if((HP/maxHP)*100 <= 50)
				color = "y"
			if((HP/maxHP)*100 <= 20)
				color = ""*/






			/*****Name draw ********/
			//Looks good, we'll so how good when we add more...

			var/x = 3
			var/px = 8
			var/py = 18
			stuff += draw_text(x,y,px,py+_py,name,MOB_LAYER+5)//3


			/********HP/MAXHP************/



			/**************Cur HP first **********/
			//Need to handle faint, also as well as status effects





			/******Level **********/
			//If less than 10, needs to be in tens position
			draw_level(count,level)





		window_draw(_text)
			owner.client.screen -= window_text
			window_text.Cut()
			var/px = -8
			var/py = 10
			var/x = 2
			var/y = 2
			window_text += draw_text(x,y,px,py,_text,MOB_LAYER+5)//3

			owner.client.screen += window_text


		close()
			//world << "Close"
			C.screen -= mlist
			C.screen.Remove(S,S.rhalf,B)
			mlist.Cut()
			for(var/i=1;i<=6;i++)
				var/list/L = pos[i]
				L.Cut()
			active = 0
			del curs
			del S.rhalf
			del S
			del B


		/*draw_pkmn()
			//By the way, we'll want to save all of this so when we swtich pokemon, we can move
			//Everything to the right location

			//Draw then add the cursor in

			/************HP meter *******/
			//Need to add green
			//Going to need a py offset
			//Great!
			var/x = 0
			var/y = 13
			var/px = 0
			var/py = 0
			var/count = 1
			var/holding = 0
			for(var/mob/pokemon/P in owner.pokemon)
				if(P.held)
					holding = 1
				draw_stats(P.name,P.HP,P.MAX_HP,P.level,y,py,P.which_icon,holding,count++)
				y -= 2
				py += 16
				holding = 0




			//Need to add cancel
			//Has to be under last one...

			var/name= "CANCEL"

			py -= 16
			y += 2

			x = 2
			y--
			px = -8
			py = 18+py-16
			cancel += draw_text(x,y,px,py,name,MOB_LAYER+5)//3


			owner.client.screen.Add(pos[1],pos[2],pos[3],pos[4],pos[5],pos[6],cancel)
			for(var/i=1;i<=6;i++)
				owner.client.screen.Add(hp[i],lev[i])*/




obj
	highlight
		icon = 'pokemenu/menuhighlight.dmi'
		layer = MOB_LAYER+5
		var/obj/rhalf
		var/at_which = 1
		var/which
		var/active = 0
		var/mob/player/owner
		New(loc,_which)
			..()
			which = _which
			if(_which == "small")
				var/px = -127
				var/py = 0
				for(var/j=0;j<=1;j++)
					for(var/i=0;i<=4;i++)
						var/image/I = image('pokemenu/menuhighlight.dmi',src,"[i],[j]",MOB_LAYER+5)
						I.pixel_x = px
						I.pixel_y = py
						px += 32
						overlays += I
					px = -127
					py = 32

				rhalf = new
				px = -127
				py = 0
				for(var/j=0;j<=1;j++)
					for(var/i=4;i<=9;i++)
						var/image/I = image('pokemenu/menuhighlight.dmi',src,"[i],[j]",MOB_LAYER+5)
						I.pixel_x = px
						I.pixel_y = py
						px += 32
						rhalf.overlays += I
					px = -127
					py = 32
			else
				var/px = -127
				var/py = 0
				for(var/j=0;j<=3;j++)
					for(var/i=0;i<=4;i++)
						var/image/I = image('pokemenu/menuhighlightB.dmi',src,"[i],[j]",MOB_LAYER+5)
						I.pixel_x = px
						I.pixel_y = py
						px += 32
						overlays += I
					px = -127
					py += 32
	menubar
		icon = 'pokemenu/menubar.dmi'
		layer = MOB_LAYER+5
		var/obj/rhalf
		New(loc)
			..()
			var/px = -127
			var/py = 0
			for(var/j=0;j<=1;j++)
				for(var/i=0;i<=4;i++)
					var/image/I = image('pokemenu/menubar.dmi',src,"[i],[j]",MOB_LAYER+5)
					I.pixel_x = px
					I.pixel_y = py
					px += 32
					overlays += I
				px = -127
				py = 32

			rhalf = new
			px = -127
			py = 0
			for(var/j=0;j<=1;j++)
				for(var/i=4;i<=9;i++)
					var/image/I = image('pokemenu/menubar.dmi',src,"[i],[j]",MOB_LAYER+5)
					I.pixel_x = px
					I.pixel_y = py
					px += 32
					rhalf.overlays += I
				px = -127
				py = 32

	givetake
		icon = 'givetake.dmi'
		layer = MOB_LAYER+6//4

		New(loc,_x,_y,is)
			icon_state = is
			screen_loc = "[_x+10],[_y+2]:-15"

	moveback
		icon = 'moveback.dmi'
		layer = MOB_LAYER+8//4

		New(loc,_x,_y,px,py,is)
			..()
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	pkmnicon
		icon = 'pkmnicons.dmi'
		layer = MOB_LAYER+5//3

		New(loc,_x1,_y1,px1,py1,is,holding,_layer)
			..()
			if(_layer)layer = _layer
			_x = _x1
			_y = _y1
			px = px1
			py = py1
			icon_state = "[is]bl"
			var/image/I = image('pkmnicons.dmi',src,"[is]br",layer)
			I.pixel_x = 32
			overlays += I
			I = image('pkmnicons.dmi',src,"[is]tl",layer)
			I.pixel_y = 32
			overlays += I
			I = image('pkmnicons.dmi',src,"[is]tr",layer)
			I.pixel_y = 32
			I.pixel_x = 32
			overlays += I
			//screen_loc = "1,1"
			if(holding)
				I = image('pkmnicons.dmi',src,"box",layer+1)
				I.pixel_y = 8
				overlays += I
			screen_loc = "[_x1]:[px1],[_y1]:[py1]"


	pkmnsub
		layer = MOB_LAYER+7//4
		New(loc,_x,_y,px,py,state,_icon)
			..()
			icon = _icon
			icon_state = state
			screen_loc = "[_x]:[px],[_y]:[py]"

	pkmnmenu
		icon = 'pokemenu/mainmenu.dmi'
		layer = MOB_LAYER+4//2

		New(loc,_x,_y,state)
			..()
			icon_state = state
			screen_loc = "[_x+1],[_y+1]"

	pcursor
		icon = 'sprites.dmi'
		layer = MOB_LAYER+5//3
		icon_state = "blackitemcursor"
		var/active = 0
		var/at_which = 1
		var/state
		proc
			up(client/C,limit)
				var/list/L
				var/obj/I
				if(_y == 13)
					//Go to the bottom of the list
					at_which = limit+1
					_y = 13 - limit*2
					py = 14 + limit*16
					//Kind of hacky
					L = C.pkmn.pos[1]
					I = L[1]
					I.px -= 16
					I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"
				else
					at_which--
					_y += 2
					py -= 16


				//Move out
				if(at_which != limit+1)
					L = C.pkmn.pos[at_which]
					I = L[1]
					I.px += 16
					I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"
				//Move back in
				if(at_which+1 <= limit)
					L = C.pkmn.pos[at_which+1]
					I = L[1]
					I.px -= 16
					I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"


				screen_loc = "[_x]:[px],[_y]:[py]"

			down(client/C,limit)
				if(_y == (13 - limit*2))
					//Go to the top of the list
					at_which = 1
					_y = 13
					py = 14
				else
					at_which++
					_y -= 2
					py += 16
				var/list/L
				var/obj/I
				//Move out
				if(at_which <= limit)
					L = C.pkmn.pos[at_which]
					I = L[1]
					I.px += 16
					I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

				//Move back in
				if(at_which-1)
					L = C.pkmn.pos[at_which-1]
					I = L[1]
					I.px -= 16
					I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

				screen_loc = "[_x]:[px],[_y]:[py]"

		mcursor
			layer = MOB_LAYER+7//5
			var/start
			var/end

			New(loc,mob/owner)
				at_which = owner.client.pkmn.curs.at_which

			up(client/C,_len)
				var/list/conv = list("2"=11,"3"=9,"4"=7,"5"=5,"6"=3)
				var/list/L
				var/obj/I
				if(_y == 13)
					//We're at the first position ready to go to bottom
					_y = conv["[_len]"]
					py = (_len-1)*16+14
					at_which = _len
					//First, see if we need to adjust first pos
					if(C.pkmn.curs.at_which != 1)
						L = C.pkmn.pos[1]
						I = L[1]
						I.px -= 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

					if(C.pkmn.curs.at_which != at_which)
						L = C.pkmn.pos[at_which]
						I = L[1]
						I.px += 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"



				else
					at_which--
					_y += 2
					py -= 16
					if(C.pkmn.curs.at_which != at_which+1)
						L = C.pkmn.pos[at_which+1]
						I = L[1]
						I.px -= 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

					if(C.pkmn.curs.at_which != at_which)
						L = C.pkmn.pos[at_which]
						I = L[1]
						I.px += 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

				screen_loc = "[_x]:[px],[_y]:[py]"

			down(client/C,_len)
				var/list/conv = list("2"=11,"3"=9,"4"=7,"5"=5,"6"=3)
				var/list/L
				var/obj/I
				if(_y == conv["[_len]"])
					_y = 13
					py = 14
					at_which = 1
					if(C.pkmn.curs.at_which != 1)
						L = C.pkmn.pos[1]
						I = L[1]
						I.px += 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

					if(C.pkmn.curs.at_which != _len)
						L = C.pkmn.pos[_len]
						I = L[1]
						I.px -= 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"


				else
					_y -= 2
					py += 16
					at_which++
					if(C.pkmn.curs.at_which != at_which-1)
						L = C.pkmn.pos[at_which-1]
						I = L[1]
						I.px -= 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"

					if(C.pkmn.curs.at_which != at_which)
						L = C.pkmn.pos[at_which]
						I = L[1]
						I.px += 16
						I.screen_loc = "[I._x]:[I.px],[I._y]:[I.py]"
				screen_loc = "[_x]:[px],[_y]:[py]"

		subcursor
			layer = MOB_LAYER+8//5
			at_which = 1
			var/tlimit
			var/blimit
			up()
				if(at_which == 1)return
				at_which--
				_y += 1
				//py -= 32
				screen_loc = "[_x]:[px],[_y]:[py]"
			down()
				if(at_which == 4)return
				at_which++
				_y -= 1
				//py += 32
				screen_loc = "[_x]:[px],[_y]:[py]"

		holder
			icon = 'sprites.dmi'
			icon_state = "blackitemcursoroutline"
			layer = MOB_LAYER+9//5

		movecursor
			layer = MOB_LAYER+9//5
			var/start
			var/end
			var/obj/pcursor/holder/hold



			Del()
				del hold
				..()

			New(loc,x1,y1,px1,py1)
				_x = x1
				_y = y1
				px = px1
				py = py1

				screen_loc = "[_x]:[px],[_y]:[py]"


			up(client/C)
				if(at_which == 1)return
				at_which--
				var/mob/player/P = C.mob
				var/mob/pokemon/Pok = P.pokemon[C.pkmn.curs.at_which]
				var/obj/attack/A = Pok.moves[at_which]
				if(!start)
					C.pkmn.draw_type(get_type_text(A._type))
					C.pkmn.draw_atk(A.power)
					C.pkmn.move_descript(A.desc)

				_y += 1
				py -= -16
				screen_loc = "[_x]:[px],[_y]:[py]"




			down(client/C)
				var/mob/player/P = C.mob
				var/mob/pokemon/Pok = P.pokemon[C.pkmn.curs.at_which]
				var/obj/attack/A
				if(at_which == Pok.moves.len)return
				at_which++
				A = Pok.moves[at_which]
				if(!start)
					C.pkmn.draw_type(get_type_text(A._type))
					C.pkmn.draw_atk(A.power)
					C.pkmn.move_descript(A.desc)

				_y -= 1
				py += -16
				screen_loc = "[_x]:[px],[_y]:[py]"




	hpmeter
		icon = 'hpmeter.dmi'
		layer = MOB_LAYER+6//3

		New(loc,_x1,_y1,px1,_py1,is,_layer)
			..()
			_x = _x1
			_y = _y1
			px = px1
			py = -5+_py1
			screen_loc = "[_x]:[px],[_y]:[py]"
			icon_state = is
			if(_layer)layer = _layer

	hpbar
		icon = 'HPbar.dmi'
		layer = MOB_LAYER+6//3

		New(loc,_x1,_y1,_px1,_py1,is,_layer)
			..()
			if(_layer)layer = _layer
			_x = _x1
			_y = _y1
			px = _px1
			py = -5+_py1
			screen_loc = "[_x]:[px],[_y]:[py]"
			icon_state = is

obj/var
	_x
	_y
	px
	py



