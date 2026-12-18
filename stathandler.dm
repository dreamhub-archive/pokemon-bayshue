

statmenu
	var/obj/list
		main_pieces = list()
		status = list()
		moves = list()
		stats = list()
		//The boxes that tell which menu you're in
		move_desc = list()
		description = list()
	var/mob/player/owner
	var/client/C
	var/wind = 1
	var/scroll = 1
	var/active
	var/savefile/F
	var/mob/pokemon/P	//Pokemon for which the menu is open
	var/obj/movebar/bar
	New(_owner)
		..()
		owner = _owner
		C = owner.client
		bar = new
		bar.owner = owner
	proc
		draw_main()
			if(!main_pieces.len)
			//Draw name, level, picture
			//Level first
				var/lev = "~[P.level]"
				if(P.level == 100)lev = "100"
				//Good
				var/gen = ""
				if(P.gender == MALE)gen = "%"
				if(P.gender == FEMALE)gen = "^"
				main_pieces += draw_text(1,9,8,4,lev,MOB_LAYER+10,12,'fonts/font2.dmi')
				main_pieces += draw_text(4,9,-16,4,P.pname,MOB_LAYER+12,12,'fonts/font2.dmi')
				main_pieces += draw_text(7,9,18,4,gen,MOB_LAYER+12,12,'fonts/font2.dmi')

				//Draw picture
				var/px = -15
				var/py = 0
				var/_icon = get_icon(P.pic_icon,P.shiny)
				var/list/states = icon_states(_icon)
				//E.pic_offset = 0

				for(var/y=0;y<=3;y++)
					for(var/x=0;x<=3;x++)
						if(!("[x+P.pic_offset],[y]" in states))continue
						main_pieces += new/obj/pkmnpicture(null,x+3,y+5,px,py,"[x+P.pic_offset],[y]",_icon,MOB_LAYER+10)

				//Draw status or dead
				//Good
				var/status
				if(P.HP <= 0)status = "F"
				if(P.status&31)status = "[P.status]"
				if(status)
					main_pieces += new/obj/letter(null,1,9,12,-20,"[status]1",MOB_LAYER+10,'fonts/status.dmi')
					main_pieces += new/obj/letter(null,1,9,32,-20,"[status]2",MOB_LAYER+10,'fonts/status.dmi')
				C.screen += main_pieces


		open()
			active = 1
			var/pos = 1
			if(C.pkmn.S)pos = C.pkmn.S.at_which
			P = owner.pokemon[pos]
			draw_main()
			draw_status()



		draw_status()
			if(!status.len)
				var/list/states = icon_states('statmenu/info.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					status += new/obj/statmenubacking(null,_x+1,_y+1,0,0,state,'statmenu/info.dmi')

			//No, Name, Type, OT, ID, item
			//All good
				status += draw_text(11,9,14,-2,P.number,MOB_LAYER+10,12,'fonts/font3.dmi')
				status += draw_text(11,8,14,2,P.pname,MOB_LAYER+10,12,'fonts/font3.dmi')
				//Type(s) Good
				status += new/obj/letter(null,11,7,14,2,"[P.type1]1",MOB_LAYER+10,'statmenu/types.dmi')
				status += new/obj/letter(null,12,7,14,2,"[P.type1]2",MOB_LAYER+10,'statmenu/types.dmi')
				if(P.type2)
					status += new/obj/letter(null,13,7,22,2,"[P.type2]1",MOB_LAYER+10,'statmenu/types.dmi')
					status += new/obj/letter(null,14,7,22,2,"[P.type2]2",MOB_LAYER+10,'statmenu/types.dmi')
				//status += draw_text(11,6,14,6,P.trainer.name,MOB_LAYER+10,12,'fonts/font3.dmi')
				//status += draw_text(11,5,14,8,P.id,MOB_LAYER+10,12,'fonts/font3.dmi')
				var/item = (P.held)?(P.held.name):("NONE")
				status += draw_text(11,4,14,10,item,MOB_LAYER+10,12,'fonts/font3.dmi')

				//Good
				status += draw_text(1,3,16,2,"[P.personality] nature.",MOB_LAYER+10,12,'fonts/font3.dmi')
			C.screen += status




		draw_moves()
			if(!moves.len)
				var/list/states = icon_states('statmenu/moves.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					moves += new/obj/statmenubacking(null,_x+1,_y+1,0,0,state,'statmenu/moves.dmi')

				var/y = 9
				var/py = -2
				for(var/i=1;i<=P.moves.len;i++)
					var/obj/attack/A = P.moves[i]
					var/pp = "[A.PP]/" + ((A.max_PP < 10)?(" [A.max_PP]"):("[A.max_PP]"))
					moves += new/obj/letter(null,8,y,22,py,"[A._type]1",MOB_LAYER+10,'statmenu/types.dmi')
					moves += new/obj/letter(null,9,y,22,py,"[A._type]2",MOB_LAYER+10,'statmenu/types.dmi')
					moves += draw_text(11,y,6,py,A.name,MOB_LAYER+10,12,'fonts/font3.dmi')
					moves += draw_text_back(15,y,12,py-22,pp,MOB_LAYER+10,12,'fonts/font3.dmi')
					y-=2
					py += 8
			C.screen += moves









		draw_stats()
			if(!stats.len)
				var/list/states = icon_states('statmenu/stats.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					stats += new/obj/statmenubacking(null,_x+1,_y+1,0,0,state,'statmenu/stats.dmi')

				//Ability
				stats += draw_text(5,2,20,6,uppertext(P.ability),MOB_LAYER+10,12,'fonts/font3.dmi')
				//Ability description
				stats += draw_text(1,1,20,10,abil_desc(P.ability),MOB_LAYER+10,12,'fonts/font3.dmi')

				//Stats--good
				var/_hp
				if(P.HP < 10)
					_hp = "  [P.HP]"
				else if(P.HP < 100)
					_hp = " [P.HP]"
				else
					_hp = "[P.HP]"
				_hp += "/"

				if(P.MAX_HP < 10)
					_hp += "  [P.MAX_HP]"
				else if(P.MAX_HP < 100)
					_hp += " [P.MAX_HP]"
				else
					_hp += "[P.MAX_HP]"
				stats += draw_text_back(15,9,14,0,_hp,MOB_LAYER+10,12,'fonts/font3.dmi')
				stats += draw_text_back(15,8,14,-4,"[P.atk]",MOB_LAYER+10,12,'fonts/font3.dmi')
				stats += draw_text_back(15,7,14,2,"[P.def]",MOB_LAYER+10,12,'fonts/font3.dmi')
				stats += draw_text_back(15,6,14,8,"[P.satk]",MOB_LAYER+10,12,'fonts/font3.dmi')
				stats += draw_text_back(15,5,14,14,"[P.sdef]",MOB_LAYER+10,12,'fonts/font3.dmi')
				stats += draw_text_back(15,4,14,20,"[P.speed]",MOB_LAYER+10,12,'fonts/font3.dmi')
				//Exp
				var/_exp = num2text(P.exp,8)
				var/to_next = num2text(get_nextlev_exp(P.growth,P.level+1) - P.exp,8)
				if(P.level == 100)to_next = "0"
				stats += draw_text_back(15,3,16,26,_exp,MOB_LAYER+10,12,'fonts/font3.dmi')
				//Next level
				stats += draw_text_back(15,2,16,32,to_next,MOB_LAYER+10,12,'fonts/font3.dmi')
				//HP bars

				var/color = "g"
				if((P.HP/P.MAX_HP)*100 <= 50)
					color = "y"
				if((P.HP/P.MAX_HP)*100 <= 20)
					color = ""
				var/obj/rbar = new/obj/hpbar(null,14,9,16,-11,"32[color]",MOB_LAYER+10)
				var/obj/mbar = new/obj/hpbar(null,14,9,-16,-11,"32[color]",MOB_LAYER+10)
				var/obj/lbar = new/obj/hpbar(null,14,9,-48,-11,"32[color]",MOB_LAYER+10)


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
				stats.Add(lbar,mbar,rbar)
			C.screen += stats

		close()
			owner.client.screen.Remove(main_pieces,status,moves,stats,move_desc,description)
			main_pieces.Cut()
			status.Cut()
			moves.Cut()
			stats.Cut()
			move_desc.Cut()
			description.Cut()
			owner.client.noinput = 0
			active = 0
			wind = 1
			F = null
			scroll = 1

		close_desc()
			scroll = 1
			C.screen.Remove(description,move_desc,bar)
			description.Cut()
		left()
			if(!scroll)return
			if(wind == 1)return
			wind--
			if(wind == 1)
				C.screen -= stats
				draw_status()
				return
			if(wind == 2)
				C.screen -= moves
				draw_stats()
				return

		right()
			if(!scroll)return
			if(wind==3)return
			wind++
			if(wind == 2)
				C.screen -= status
				draw_stats()
				return
			if(wind == 3)
				C.screen -= stats
				draw_moves()
				return

		draw_desc(desc)
			var/x = 1
			var/y = 5
			var/px = 14
			var/py = -28
			var/width = 12
			var/list/text = list()
			for(var/i=1;i<=length(desc);i++)
				var/let = copytext(desc,i,i+1)
				//Big
				if(let == "k" || let == "s" || let == "n" || let == "r" || let == "t" || let == "l" || let == "(" || let == ")")width = 10
				if(let == "i")width = 8
				//Big
				var/shift = 0
				if(let == "y" || let == "g" || let == "q" || let == "p")shift = -2
				if(let == "(" || let == ")")shift = -4
				if(let == "*")
					x = 1
					px = 14
					//y--
					py -= 28
					continue
				text += new/obj/letter(null,x,y,px,py+shift,let,MOB_LAYER+12,'fonts/font3.dmi')
				if(px + width >= 127)
					px = (px + width) - 127 - 1
					x += 4
				else
					px += width
				width = 12
			return text
		change_desc(obj/attack/A)
			C.screen -= description
			description.Cut()
			//Power
			description += draw_text_back(5,7,10,-10,(A.power)?("[A.power]"):("---"),MOB_LAYER+12,12,'fonts/font3.dmi')
			//Accuracy
			description += draw_text_back(5,6,10,-6,"[A.accuracy]",MOB_LAYER+12,12,'fonts/font3.dmi')
			//Text
			description += draw_desc(A.desc)
			C.screen += description
		move_input()
			if(!scroll)return
			scroll = 0
			if(!move_desc.len)
				var/list/states = icon_states('statmenu/movedesc.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					move_desc += new/obj/statmenubacking(null,_x+1,_y+1,0,0,state,'statmenu/movedesc.dmi',MOB_LAYER+11)

					//Add in types
					move_desc += new/obj/letter(null,4,8,0,2,"[P.type1]1",MOB_LAYER+12,'statmenu/types.dmi')
					move_desc += new/obj/letter(null,5,8,0,2,"[P.type1]2",MOB_LAYER+12,'statmenu/types.dmi')
					if(P.type2)
						move_desc += new/obj/letter(null,6,8,8,2,"[P.type2]1",MOB_LAYER+12,'statmenu/types.dmi')
						move_desc += new/obj/letter(null,7,8,8,2,"[P.type2]2",MOB_LAYER+12,'statmenu/types.dmi')

			//Draw info for first move
			C.screen += move_desc
			change_desc(P.moves[1])

			//Add in the big highlighter thingy
			bar.aty = 1
			bar._y = 8
			bar.py = 2
			bar.screen_loc = "12:15,8:2"
			C.screen += bar


obj
	movebar
		layer = MOB_LAYER+12
		_y = 8
		py = 2
		var/aty = 1
		var/mob/player/owner
		New(loc)
			..()
			//Going to need some overlays
			var/px = -127
			var/py = 0
			for(var/j=0;j<=1;j++)
				for(var/i=0;i<=7;i++)
					var/image/I = image('statmenu/bar.dmi',src,"[i],[j]",MOB_LAYER+13)
					I.pixel_x = px
					I.pixel_y = py
					px += 32
					overlays += I
				px = -127
				py = 32
		proc
			up()
				if(aty==1)return
				aty--
				_y += 2
				py -= 8
				screen_loc = "12:15,[_y]:[py]"
				owner.client.statm.change_desc(owner.client.statm.P.moves[aty])

			down(lim)
				if(aty==lim)return
				aty++
				_y -= 2
				py += 8
				screen_loc = "12:15,[_y]:[py]"
				owner.client.statm.change_desc(owner.client.statm.P.moves[aty])
	expbar
		layer = MOB_LAYER+10
		icon = 'expbar.dmi'
		New(loc,_x,_y,px,py,is,_layer)
			..()
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"
			if(_layer)layer = _layer

	statmenubacking
		layer = MOB_LAYER+9
		New(loc,_x,_y,px,py,is,_icon,_layer)
			..()
			if(_layer)layer = _layer
			icon = _icon
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	box
		layer = MOB_LAYER+10
		icon = 'menuboxes.dmi'
		New(loc,_x,_y,px,py,is)
			..()
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"

	pkmnpicture
		layer = MOB_LAYER+10

		New(loc,_x,_y,px,py,is,_icon,_layer)
			..()
			icon = _icon
			icon_state = is
			screen_loc = "[_x]:[px],[_y]:[py]"
			if(_layer)layer = _layer