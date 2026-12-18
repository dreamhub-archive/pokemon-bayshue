//Quest bit flags
var/const
	STARTER = 1

questhandler
	var/tmp/obj/list/main = list()
	var/tmp/obj/maincurs/mainc
	var/tmp/obj/list/yesno = list()
	var/tmp/obj/qyncurs/yncurs
	var/tmp/mob/player/owner
	var/tmp/client/C

	var/quests1 = 0

	//New(mob/O,client/Cl)
		//..()
		//owner = O
		//C = O.client

	proc
		main_select()

			switch(mainc.at_which)
				if(1)
					owner << "Pokedex"
				if(2)
					if(usr.oak == 1)
						C.pkmn.open2()
				if(3)
					owner << "Pack disabled right now"
				//	C.pack.open_item_menu(C)
				if(4)
					owner << "You"
				if(5)
					//owner.save()
					owner<<"Saving...."
					owner.client.Save()
					sleep(15)
					owner<<"Save complete!"

			C.screen.Remove(main,mainc)
			main.Cut()
			del mainc

		yes_no_handle()
			switch(yncurs.status)
				if(1)
					C.screen.Remove(yncurs,yesno)
					yesno.Cut()
					if(yncurs.at_which == 1)
						C.pack.draw_give_text(C,"Here' your*[uppertext(yncurs.store)]!")
						C.noinput = 1
						C.noscroll = 1
						sleep(10)
						C.noinput = 0
						C.noscroll = 0
						var/mob/pokemon/P = set_pokemon(yncurs.store,5)
						owner.dex[text2num(P.number)] = 1
						P.id = owner.id
						P.ot = owner.name
						owner.pokemon += P
						quests1 |= STARTER

					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					del yncurs
				if(2)
					//Poke center healing yes/no
					C.screen.Remove(yncurs,yesno)
					yesno.Cut()
					C.noinput = 1
					C.noscroll = 1
					if(yncurs.at_which == 1)
						for(var/mob/pokemon/P in owner.pokemon)
							P.HP = P.MAX_HP
							P.status = 0
							P.slpcount = 0
							for(var/obj/attack/A in P.moves)
								A.PP = A.max_PP

						C.pack.draw_give_text(C,"Your POK@MON are*fully healed!")


					else
						C.pack.draw_give_text(C,"Please be careful!")

					sleep(10)
					C.noinput = 0
					C.noscroll = 0
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					del yncurs



obj
	mainpieces
		icon = 'mainmenu.dmi'
		layer = MOB_LAYER+2

		New(loc,_x,_y,px,py,state)
			..()
			icon_state = state
			screen_loc = "[_x]:[px],[_y]:[py]"

	maincurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		layer = MOB_LAYER+3
		var/at_which = 1

		New(lox,_x1,_y1,px1,py1)
			..()
			_x =_x1
			_y = _y1
			px =px1
			py = py1
			screen_loc = "[_x]:[px],[_y]:[py]"
		proc
			up()
				if(at_which == 1)return
				at_which--
				_y++
				py -= 2
				screen_loc = "[_x]:[px],[_y]:[py]"

			down()
				if(at_which == 6)return
				at_which++
				_y--
				py += 2
				screen_loc = "[_x]:[px],[_y]:[py]"


	qyesno
		layer = MOB_LAYER+3

		New(loc,_x,_y,_icon,_layer)
			..()
			screen_loc = "[_x+11]:17,[_y+5]:22"
			icon = _icon
			icon_state = "[_x],[_y]"
			if(_layer)layer = _layer

	qyncurs
		layer = MOB_LAYER+4
		var/at_which = 1
		var/status = 1 	//This will have various statuses
		var/store
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		New(loc,_x,_y)
			..()
			screen_loc = "[_x+11]:-2,[_y+5]:29"

		proc
			up()
				if(at_which == 1)return
				screen_loc = "12:-2,7:29"
				at_which = 1
			down()
				if(at_which == 2)return
				screen_loc = "12:-2,6:13"
				at_which = 2