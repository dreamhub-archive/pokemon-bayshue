//This seems buggy;problem with saves?
//I thought it was working...
computer
	var/obj/list/maincomp/main = list()
	var/obj/list/mainbox = list()
	var/obj/list/picture = list()
	var/obj/list/backing = list()
	var/obj/list/compsub = list()
	var/obj/compcurs/compc
	var/client/C
	var/savefile/F
	proc
		draw_party_listing()
			var/mob/player/P = C.mob
			C.screen -= backing
			backing.Cut()
			for(var/_y=0;_y<=13;_y++)
				for(var/_x=0;_x<=14;_x++)
					backing += new/obj/evoback(null,_x,_y,"",MOB_LAYER+5)
			var/y = 14
			var/x = 2
			var/py = 10
			var/py2 = -12
			for(var/i=1;i<=P.pokemon.len;i+=2)
				var/mob/pokemon/Pok = P.pokemon[i]
				var/mob/pokemon/Pok2
				if(i+1 <= P.pokemon.len)
					Pok2 = P.pokemon[i+1]
				backing += draw_text(x,y,0,py,Pok.name,MOB_LAYER+6)
				if(Pok2)
					backing += draw_text(x,y--,0,py2,Pok2.name,MOB_LAYER+6)
				py -= 12
				py2 -= 12
				Pok2 = null
				//if(i == 10)
					//y = 14
					//x = 10
					//py = 10

			C.screen += backing
			compc.layer = MOB_LAYER+6
			compc._x = 1
			compc._y = 14
			compc.px = -6
			compc.py = 4
			compc.status = 6
			compc.at_x = 1
			compc.at_which = 1
			compc.plen = P.pokemon.len
			compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
			draw_ppicture()

		draw_listing()
			C.screen -= backing
			backing.Cut()
			var/list/poke = list()
			for(var/_y=0;_y<=13;_y++)
				for(var/_x=0;_x<=14;_x++)
					backing += new/obj/evoback(null,_x,_y,"",MOB_LAYER+5)
			var/y = 14
			var/x = 2
			var/py = 10
			var/py2 = -12
			F["box[C.curbox]"] >> poke
			for(var/i=1;i<=poke.len;i+=2)
				var/mob/pokemon/Pok = poke[i]
				var/mob/pokemon/Pok2
				if(i+1 <= poke.len)
					Pok2 = poke[i+1]
				backing += draw_text(x,y,0,py,Pok.name,MOB_LAYER+6)
				if(Pok2)
					backing += draw_text(x,y--,0,py2,Pok2.name,MOB_LAYER+6)
				py -= 12
				py2 -= 12
				Pok2 = null
				//if(i == 10)
					//y = 14
					//x = 10
					//py = 10

			C.screen += backing
			compc.layer = MOB_LAYER+6
			compc._x = 1
			compc._y = 14
			compc.px = -6
			compc.py = 4
			compc.status = 3
			compc.at_x = 1
			compc.at_which = 1
			compc.plen = poke.len
			compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
			draw_picture()

		draw_ppicture()
			var/mob/player/P = C.mob
			var/mob/pokemon/Pok = P.pokemon[compc.at_which]
			C.screen -= picture
			picture.Cut()
			var/px = 15
			var/py = 1//23
			var/_icon = get_icon(Pok.pic_icon,Pok.shiny)
			var/list/states = icon_states(_icon)
			for(var/y=0;y<=5;y++)
				for(var/x=0;x<=5;x++)
					if(!("[x+Pok.pic_offset],[y]" in states))continue
					picture += new/obj/pkmnpicture(null,x+9,y+8,px,py,"[x+Pok.pic_offset],[y]",_icon,MOB_LAYER+6)


			var/_level = "~[Pok.level]"
			if(Pok.level == 100)
				_level = "100"

			var/x = 11
			var/y = 14
			px = 19
			py = 9
			picture += draw_text(x,y,px,py,_level,MOB_LAYER+6)

			//Gender icon
			x = 14
			y = 14
			px = 16
			py = 6
			var/gicon
			if(Pok.gender == FEMALE)
				gicon = "^"
				px = 19
			else if(Pok.gender == MALE)
				gicon = "%"
			picture += new/obj/letter(null,x,y,px,py,gicon,MOB_LAYER+6)

			C.screen += picture

		draw_picture()
			var/list/poke = list()
			F["box[C.curbox]"] >> poke
			var/mob/pokemon/Pok = poke[compc.at_which]
			C.screen -= picture
			picture.Cut()
			var/px = 15
			var/py = 1//23
			var/_icon = get_icon(Pok.pic_icon,Pok.shiny)
			var/list/states = icon_states(_icon)
			for(var/y=0;y<=5;y++)
				for(var/x=0;x<=5;x++)
					if(!("[x+Pok.pic_offset],[y]" in states))continue
					picture += new/obj/pkmnpicture(null,x+9,y+8,px,py,"[x+Pok.pic_offset],[y]",_icon,MOB_LAYER+6)



			var/_level = "~[Pok.level]"
			if(Pok.level == 100)
				_level = "100"

			var/x = 11
			var/y = 14
			px = 19
			py = 9
			picture += draw_text(x,y,px,py,_level,MOB_LAYER+6)

			//Gender icon
			x = 14
			y = 14
			px = 16
			py = 6
			var/gicon
			if(Pok.gender == FEMALE)
				gicon = "^"
				px = 19
			else if(Pok.gender == MALE)
				gicon = "%"
			picture += new/obj/letter(null,x,y,px,py,gicon,MOB_LAYER+6)

			C.screen += picture
		open()
			F = new("Save Files/[C.ckey]storage.sav")
			var/list/states = icon_states('maincomp.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				main += new/obj/maincomp(null,_x,_y,state)
			mainbox += draw_text(11,10,0,-6,"Box[C.curbox]",MOB_LAYER+4)
			compc = new(null,1,12,8,20)
			compc.C = src
			C.screen.Add(main,compc,mainbox)
		close()
			F = null
			C.screen.Remove(main,compc,mainbox)
			main.Cut()
			mainbox.Cut()
			del compc
			del src
		get_option()
			var/mob/player/P = C.mob
			var/list/poke = list()
			switch(compc.status)
				if(1)
					//Main screen
					switch(compc.at_which)
						if(1)
							//Withdraw

							F["box[C.curbox]"] >> poke
							if(P.pokemon.len == 6)
								C.noscroll = 1
								C.noinput = 1
								C.pack.draw_give_text(C,"The party is full!")
								sleep(20)
								C.screen -= C.pack.text_window_text
								C.pack.text_window_text.Cut()
								C.noscroll = 0
								C.noinput = 0
							else if(!poke.len)
								C.noscroll = 1
								C.noinput = 1
								C.pack.draw_give_text(C,"Box[C.curbox] is empty!")
								sleep(20)
								C.screen -= C.pack.text_window_text
								C.pack.text_window_text.Cut()
								C.noscroll = 0
								C.noinput = 0
							else
								//Draw up the Pokemon in the box


								draw_listing()


						if(2)
							poke = list()
							F["box[C.curbox]"] >> poke
							if(poke.len == 20)
								C.noscroll = 1
								C.noinput = 1
								C.pack.draw_give_text(C,"Box[C.curbox] is full!")
								sleep(20)
								C.screen -= C.pack.text_window_text
								C.pack.text_window_text.Cut()
								C.noscroll = 0
								C.noinput = 0
							else if(P.pokemon.len == 1)
								C.noscroll = 1
								C.noinput = 1
								C.pack.draw_give_text(C,"You can# leave*your last POK@MON!")
								sleep(20)
								C.screen -= C.pack.text_window_text
								C.pack.text_window_text.Cut()
								C.noscroll = 0
								C.noinput = 0
							else

								//Open it up
								draw_party_listing()
						if(3)
							poke = list()
							for(var/_y=0;_y<=13;_y++)
								for(var/_x=0;_x<=14;_x++)
									backing += new/obj/evoback(null,_x,_y,"",MOB_LAYER+5)

							var/y = 14
							//var/y2 = 14
							var/x = 2
							var/py = 10
							var/py2 = -10
							for(var/i=1;i<=20;i++)
								F["box[i]"] >> poke
								var/btext = " [poke.len]/20"
								if(poke.len >= 10)btext = "[poke.len]/20"
								backing += draw_text(x,y,0,py,"Box[i]",MOB_LAYER+6)
								backing += draw_text(x+2,y--,-16,py2,btext,MOB_LAYER+6)
								poke.Cut()
								py -= 12
								py2 -= 12
								if(i == 10)
									y = 14
									x = 10
									py = 10
									py2 = -10
							C.screen += backing
							compc.layer = MOB_LAYER+6
							compc._x = 1
							compc._y = 14
							compc.px = -6
							compc.py = 4
							compc.status = 2
							compc.at_which = 1
							compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
						if(4)
							close()
				if(2)
					var/change_box = 0
					if(C.curbox != compc.at_which + (compc.at_x - 1)*10)
						change_box = 1
					C.curbox = compc.at_which + (compc.at_x - 1)*10
					C.screen -= backing
					backing.Cut()
					compc.status = 1
					compc.layer = MOB_LAYER+4
					compc.at_which = 3
					compc._x = 1
					compc.px = 8
					compc._y = 10
					compc.py = -12
					compc.at_x = 1
					compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
					if(change_box)
						C.noscroll = 1
						C.noinput = 1
						C.pack.draw_give_text(C,"Switched to Box[C.curbox].")
						sleep(20)
						C.screen -= mainbox
						mainbox.Cut()
						mainbox += draw_text(11,10,0,-6,"Box[C.curbox]",MOB_LAYER+4)
						C.screen += mainbox
						C.noscroll = 0
						C.noinput = 0
					C.screen -= C.pack.text_window_text
					C.pack.text_window_text.Cut()

				if(3)
					//Add to the party and update the list
					//Open menu with
					//Withdraw
					//Release
					//Stats
					//Cancel
					var/list/states = icon_states('compsub.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						compsub += new/obj/compsub(null,_x+7,_y+1,state)
					var/option = (compc.status == 3)?("WITHDRAW"):("DEPOSIT")
					compsub += draw_text(9,6,12,12,option,MOB_LAYER+8)
					C.screen += compsub
					compc.layer = MOB_LAYER+8
					compc._x = 8
					compc._y = 6
					compc.px = 8
					compc.py = 6
					compc.status = 4
					//Store where we were
					compc.oat_which = compc.at_which
					compc.at_which = 1
					compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"


				if(4)

					switch(compc.at_which)
						if(1)

							F["box[C.curbox]"] >> poke
							var/mob/pokemon/Pok = poke[compc.oat_which]
							P.pokemon += Pok
							poke.Cut(compc.oat_which,compc.oat_which+1)
							F["box[C.curbox]"] << poke
							C.screen -= compsub
							compsub.Cut()
							var/list/states = icon_states('biggertext.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))

								C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+11)
							C.screen -= compc
							C.screen += C.pack.text_window
							C.pack.draw_give_text(C,"[Pok.name] was*added!",MOB_LAYER+12)
							C.noinput = 1
							C.noscroll = 1
							sleep(20)
							C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
							C.pack.text_window.Cut()
							C.pack.text_window_text.Cut()
							C.noinput = 0
							C.noscroll = 0
							C.screen += compc
							if(P.pokemon.len == 6|| poke.len == 0)
								C.screen -= backing
								C.screen -= picture
								C.screen -= compsub
								picture.Cut()
								compsub.Cut()
								backing.Cut()
								compc.status = 1
								compc.layer = MOB_LAYER+4
								compc.at_which = 1
								compc._x = 1
								compc.px = 8
								compc._y = 12
								compc.py = 20
								compc.at_x = 1
								compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
								return
							draw_listing()


						if(2)
							C.statm.open()
						if(3)
							C.screen -= compsub
							compsub.Cut()
							var/list/states = icon_states('biggertext.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))

								C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+11)

							states = icon_states('yesno.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))
								compsub += new/obj/yesnob(null,_x+11,_y+7,16,0,state)

							F["box[C.curbox]"] >> poke
							var/mob/pokemon/Pok = poke[compc.oat_which]
							C.screen += compsub
							C.screen += C.pack.text_window
							C.pack.draw_give_text(C,"Release [Pok.name]?",MOB_LAYER+12)
							compc.layer = MOB_LAYER+12
							compc.at_which = 1
							compc.status = 5
							compc._x = 11
							compc.px = 24
							compc._y = 8
							compc.py = 8
							compc.at_x = 1
							compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"


						if(4)
							C.screen -= backing
							C.screen -= picture
							C.screen -= compsub
							picture.Cut()
							compsub.Cut()
							backing.Cut()
							compc.status = 1
							compc.layer = MOB_LAYER+4
							compc.at_which = 1
							compc._x = 1
							compc.px = 8
							compc._y = 12
							compc.py = 20
							compc.at_x = 1
							compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
				if(5)
					C.screen -= compsub
					compsub.Cut()
					if(compc.at_which == 1)
						C.screen -= compc
						F["box[C.curbox]"] >> poke
						var/mob/pokemon/Pok = poke[compc.oat_which]
						C.pack.draw_give_text(C,"[Pok.name] was*released.",MOB_LAYER+12)
						poke.Cut(compc.oat_which,compc.oat_which+1)
						del Pok
						F["box[C.curbox]"] << poke
						C.noinput = 1
						C.noscroll = 1
						sleep(20)
						C.screen += compc
						C.noinput = 0
						C.noscroll = 0
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						compc.layer = MOB_LAYER+6
						compc._x = 1
						compc._y = 14
						compc.px = -6
						compc.py = 4
						compc.status = 3
						compc.at_x = 1
						compc.at_which = 1
						compc.plen = poke.len
						compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
						draw_listing()

					else
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						compc.layer = MOB_LAYER+6
						compc._x = 1
						compc._y = 14
						compc.px = -6
						compc.py = 4
						compc.status = 3
						compc.at_x = 1
						compc.at_which = 1
						compc.plen = poke.len
						compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
						draw_picture()

				if(6)
					//Deposit screen
					var/list/states = icon_states('compsub.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						compsub += new/obj/compsub(null,_x+7,_y+1,state)
					var/option = (compc.status == 3)?("WITHDRAW"):("DEPOSIT")
					compsub += draw_text(9,6,12,12,option,MOB_LAYER+8)
					C.screen += compsub
					compc.layer = MOB_LAYER+8
					compc._x = 8
					compc._y = 6
					compc.px = 8
					compc.py = 6
					compc.status = 7
					//Store where we were
					compc.oat_which = compc.at_which
					compc.at_which = 1
					compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"

				if(7)
					//Deposit/stat option
					switch(compc.at_which)
						if(1)

							F["box[C.curbox]"] >> poke
							var/mob/pokemon/Pok = P.pokemon[compc.oat_which]
							poke += Pok
							P.pokemon.Cut(compc.oat_which,compc.oat_which+1)
							F["box[C.curbox]"] << poke
							C.screen -= compsub
							compsub.Cut()
							var/list/states = icon_states('biggertext.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))

								C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+11)
							C.screen -= compc
							C.screen += C.pack.text_window
							C.pack.draw_give_text(C,"[Pok.name] was*left in Box[C.curbox]!",MOB_LAYER+12)
							C.noinput = 1
							C.noscroll = 1
							sleep(20)
							C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
							C.pack.text_window.Cut()
							C.pack.text_window_text.Cut()
							C.noinput = 0
							C.noscroll = 0
							C.screen += compc
							if(P.pokemon.len == 1 || poke.len == 20)
								C.screen -= backing
								C.screen -= picture
								C.screen -= compsub
								picture.Cut()
								compsub.Cut()
								backing.Cut()
								compc.status = 1
								compc.layer = MOB_LAYER+4
								compc.at_which = 1
								compc._x = 1
								compc.px = 8
								compc._y = 12
								compc.py = 20
								compc.at_x = 1
								compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
								return
							draw_party_listing()


						if(2)
							C.statm.open()
						if(3)
							C.screen -= compsub
							compsub.Cut()
							var/list/states = icon_states('biggertext.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+1))

								C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+11)

							states = icon_states('yesno.dmi')
							for(var/state in states)
								var/pos = findtext(state,",")
								var/_x = text2num(copytext(state,1,pos))
								var/_y = text2num(copytext(state,pos+2))
								compsub += new/obj/yesnob(null,_x+5,_y+6,16,0,state)


							var/mob/pokemon/Pok = P.pokemon[compc.oat_which]
							C.screen += compsub
							C.screen += C.pack.text_window
							C.pack.draw_give_text(C,"Release [Pok.name]?",MOB_LAYER+12)
							compc.layer = MOB_LAYER+12
							compc.at_which = 1
							compc.status = 8
							compc._x = 12
							compc.px = 15
							compc._y = 8
							compc.py = 8
							compc.at_x = 1
							compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"


						if(4)
							C.screen -= backing
							C.screen -= picture
							C.screen -= compsub
							picture.Cut()
							compsub.Cut()
							backing.Cut()
							compc.status = 1
							compc.layer = MOB_LAYER+4
							compc.at_which = 1
							compc._x = 1
							compc.px = 8
							compc._y = 12
							compc.py = 20
							compc.at_x = 1
							compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
				if(8)
					C.screen -= compsub
					compsub.Cut()
					if(compc.at_which == 1)
						C.screen -= compc
						var/mob/pokemon/Pok = P.pokemon[compc.oat_which]
						C.pack.draw_give_text(C,"[Pok.name] was*released.",MOB_LAYER+12)
						P.pokemon.Cut(compc.oat_which,compc.oat_which+1)
						del Pok
						C.noinput = 1
						C.noscroll = 1
						sleep(20)
						C.screen += compc
						C.noinput = 0
						C.noscroll = 0
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						compc.layer = MOB_LAYER+6
						compc._x = 1
						compc._y = 14
						compc.px = -6
						compc.py = 4
						compc.status = 6
						compc.at_x = 1
						compc.at_which = 1
						compc.plen = poke.len
						compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
						draw_party_listing()

					else
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						compc.layer = MOB_LAYER+6
						compc._x = 1
						compc._y = 14
						compc.px = -6
						compc.py = 4
						compc.status = 6
						compc.at_x = 1
						compc.at_which = 1
						compc.plen = poke.len
						compc.screen_loc = "[compc._x]:[compc.px],[compc._y]:[compc.py]"
						draw_ppicture()



obj
	compsub
		icon = 'compsub.dmi'
		layer = MOB_LAYER+7
		New(loc,_x,_y,state)
			..()
			icon_state = state
			screen_loc = "[_x]:28,[_y]"
	maincomp
		icon = 'maincomp.dmi'
		layer = MOB_LAYER+3
		New(loc,_x,_y,state)
			..()
			icon_state = state
			screen_loc = "[_x+1],[_y+1]"

	compcurs
		icon = 'sprites.dmi'
		icon_state = "blackitemcursor"
		layer = MOB_LAYER+4
		var/at_which = 1
		var/at_x = 1
		var/status = 1
		var/plen = 0
		var/computer/C
		var/oat_which = 1
		New(loc,x1,y1,px1,py1)
			..()
			_x = x1
			_y = y1
			px = px1
			py = py1

			screen_loc = "[_x]:[px],[_y]:[py]"
		proc
			up()
				switch(status)
					if(1,4,5,7,8)
						//Main screen
						if(at_which == 1)return
						at_which--
						_y++
						py += 16
						screen_loc = "[_x]:[px],[_y]:[py]"
					if(2)
						if(at_which == 1)return
						at_which--
						_y++
						py += 12
						screen_loc = "[_x]:[px],[_y]:[py]"
					if(3,6)
						if(at_which == 1)return
						at_which--
						/******************HACK***********/
						//Works around pixel_y limit--good
						if(at_which == 19)
							_y = 5
							py = -104
							screen_loc = "[_x]:[px],[_y]:[py]"
							C.draw_picture()
							return
						/******************HACK***********/
						if((at_which&1) && at_which != 1)
							py -= 10
							_y++
						else
							py += 22
						screen_loc = "[_x]:[px],[_y]:[py]"
						if(status == 3)
							C.draw_picture()
						else
							C.draw_ppicture()

			down()
				switch(status)
					if(1,4,7,8)
						//Main screen
						if(at_which == 4)return
						at_which++
						_y--
						py -= 16
						screen_loc = "[_x]:[px],[_y]:[py]"
					if(2)
						if(at_which == 10)return
						at_which++
						_y--
						py -= 12
						screen_loc = "[_x]:[px],[_y]:[py]"

					if(3,6)
						//Very good!
						if(at_which == plen)return
						at_which++

						if(at_which&1)
							py += 10
							_y--
						else
							py -= 22
						//py -= 12
						screen_loc = "[_x]:[px],[_y]:[py]"
						if(status == 3)
							C.draw_picture()
						else
							C.draw_ppicture()
					if(5)
						if(at_which == 2)return
						at_which++
						_y--
						py -= 16
						screen_loc = "[_x]:[px],[_y]:[py]"

			//Need to restrict these more
			left()
				switch(status)
					if(2)
						if(at_x == 1)return
						at_x--
						_x = 1
						screen_loc = "[_x]:[px],[_y]:[py]"


			right()
				switch(status)
					if(2)
						if(at_x == 2)return
						at_x++
						_x = 9
						screen_loc = "[_x]:[px],[_y]:[py]"
					/*if(3)
						if(plen <= 10)return
						if(at_which + 10 > plen)return
						if(at_x == 2)return
						at_x++
						_x = 9
						screen_loc = "[_x]:[px],[_y]:[py]"*/