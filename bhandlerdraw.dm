

proc
	draw_battle_text(client/C,_text,_layer)
		var/x = 1
		var/y = 3
		var/px = 20
		var/py = -12
		var/width = 12
		C.screen -= C.pack.text_window_text
		C.pack.text_window_text.Cut()
		for(var/i=1;i<=length(_text);i++)
			var/let = copytext(_text,i,i+1)
			//Big
			if(let == "k" || let == "s" || let == "n" || let == "r" || let == "t" || let == "l" || let == "(" || let == ")")width = 10
			if(let == "i")width = 8
			//Big
			var/shift = 0
			if(let == "y" || let == "g" || let == "q" || let == "p")shift = -2
			if(let == "(" || let == ")")shift = -4
			if(let == "*")
				x = 1
				px = 20
				y--
				continue
			C.pack.text_window_text += new/obj/letter(null,x,y,px,py+shift,let,_layer,'fonts/font2.dmi')
			if(px + width >= 127)
				px = (px + width) - 127 - 1
				x += 4
			else
				px += width
			width = 12
		C.screen += C.pack.text_window_text

battlehandler
	proc
		draw_battle_screen()
			//P HP, exp
			draw_exp_bar()
			draw_player_hp()
			draw_enemy_hp()
			draw_player_pic()
			draw_player_name()
			draw_enemy_name()
			draw_player_level()
			draw_enemy_level()
			//add_options()

		add_options()
			boptions.Cut()
			var/list/states = icon_states('battle/boptionnew.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				boptions += new/obj/bopt(null,_x+8,_y+1,16,0,state)

			C.screen += boptions

			//ocurs = new(null,8,3,17,-17)
		draw_player_status()
			C.screen -= pstat
			pstat.Cut()
			pstat += new/obj/letter(null,10,5,-4,-16,"[P.status]1",MOB_LAYER+2,'fonts/status.dmi')
			pstat += new/obj/letter(null,10,5,16,-16,"[P.status]2",MOB_LAYER+2,'fonts/status.dmi')
			//pstat += draw_text(10,5,-4,18,"[P.name][gen]",MOB_LAYER+2,10,'fonts/status.dmi')
			C.screen += pstat
		draw_enemy_status()
			C.screen -= estat
			estat.Cut()
			estat += new/obj/letter(null,2,9,0,-12,"[E.status]1",MOB_LAYER+2,'fonts/status.dmi')
			estat += new/obj/letter(null,2,9,20,-12,"[E.status]2",MOB_LAYER+2,'fonts/status.dmi')
			//estat += draw_text(2,9,8,6,"[E.name][gen]",MOB_LAYER+2,10,'fonts/status.dmi')
			C.screen += estat
		draw_enemy_pic()
			C.screen -= epic
			epic.Cut()
			var/px = 0
			var/py = 15
			var/_icon = get_icon(E.pic_icon,E.shiny)
			var/list/states = icon_states(_icon)
			//E.pic_offset = 0
			if(E.pname == "CASTFORM")
				switch(E.type1)
					if(FIRE)
						E.pic_offset = 2/3*54
					if(ICE)
						E.pic_offset = 2/3*66
					if(WATER)
						E.pic_offset = 2/3*60
					if(NORMAL)
						E.pic_offset = 2/3*42

			for(var/y=0;y<=3;y++)
				for(var/x=0;x<=3;x++)
					if(!("[x+E.pic_offset],[y]" in states))continue
					epic += new/obj/pkmnpicture(null,x+10,y+6,px,py,"[x+E.pic_offset],[y]",_icon,MOB_LAYER+2)

			C.screen += epic

		draw_player_level()
			C.screen -= plev
			plev.Cut()
			var/lev
			if(P.level < 10)
				lev = "~ [P.level]"
			else if(P.level < 100)
				lev = "~[P.level]"
			else
				lev = "[P.level]"
			plev += draw_text_back(15,5,-16,18,lev,MOB_LAYER+2,10,'fonts/font.dmi')
			C.screen += plev
			draw_player_status()

		draw_enemy_level()
			C.screen -= elev
			elev.Cut()
			var/lev
			if(E.level < 10)
				lev = "~ [E.level]"
			else if(E.level < 100)
				lev = "~[E.level]"
			else
				lev = "[E.level]"
			elev += draw_text_back(7,9,-4,6,lev,MOB_LAYER+2,10,'fonts/font.dmi')
			C.screen += elev
			draw_enemy_status()

		draw_player_hp()
			//110/324 not working correctly
			//88/260
			//143/213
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

			C.screen -= php
			php.Cut()
			php += draw_text_back(15,4,-16,14,_hp,MOB_LAYER+2,10,'fonts/font.dmi')
			var/color = "g"
			if((P.HP/P.MAX_HP)*100 <= 50)
				color = "y"
			if((P.HP/P.MAX_HP)*100 <= 20)
				color = ""
			var/bars = (P.HP < 1)?(0):(max(round(P.HP/P.MAX_HP*96),1))
			var/obj/lbar = new/obj/hpbar(null,14,5,-68,3,"32[color]",MOB_LAYER+2)
			var/obj/mbar = new/obj/hpbar(null,14,5,-36,3,"32[color]",MOB_LAYER+2)
			var/obj/rbar = new/obj/hpbar(null,14,5,-4,3,"32[color]",MOB_LAYER+2)
			//Right bar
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
			//Middle bar
			//Left bar
			//Bar length is 96
			//3 tiles wide
			php.Add(lbar,mbar,rbar)
			C.screen += php

		draw_enemy_hp()
			C.screen -= ehp
			ehp.Cut()
			var/color = "g"
			if((E.HP/E.MAX_HP)*100 <= 50)
				color = "y"
			if((E.HP/E.MAX_HP)*100 <= 20)
				color = ""
			var/obj/rbar = new/obj/hpbar(null,6,9,8,-9,"32[color]",MOB_LAYER+2)
			var/obj/mbar = new/obj/hpbar(null,6,9,-24,-9,"32[color]",MOB_LAYER+2)
			var/obj/lbar = new/obj/hpbar(null,6,9,-56,-9,"32[color]",MOB_LAYER+2)


			var/bars = (E.HP < 1)?(0):(max(round(E.HP/E.MAX_HP*96),1))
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
			ehp.Add(lbar,mbar,rbar)
			C.screen += ehp


		draw_player_pic()
			C.screen -= ppic
			ppic.Cut()
			//	P.bicon = 'testing.dmi'
			//P.boff = 0
			var/_icon = get_bicon(P.bicon,P.shiny)
			var/list/states = icon_states(_icon)
			if(P.pname == "CASTFORM")
				switch(P.type1)
					if(FIRE)
						P.boff = 64
					if(ICE)
						P.boff = 72
					if(WATER)
						P.boff = 68
					if(NORMAL)
						P.boff = 60
			for(var/y=0;y<=3;y++)
				for(var/x=0;x<=3;x++)
					if(!("[x+P.boff],[y]") in states)
						continue
					ppic += new/obj/pkmnpicture(null,3+x,4+y,0,0,"[x+P.boff],[y]",_icon,MOB_LAYER+2)
			C.screen += ppic
		//Looks just about right


		draw_player_name()
			C.screen -= pname
			pname.Cut()
			var/gen = ""
			if(P.gender == MALE)gen = "%"
			if(P.gender == FEMALE)gen = "^"
			pname += draw_text(10,5,-4,18,"[P.name][gen]",MOB_LAYER+2,10,'fonts/font.dmi')
			C.screen += pname
		draw_enemy_name()
			C.screen -= ename
			ename.Cut()
			var/gen = ""
			if(E.gender == MALE)gen = "%"
			if(E.gender == FEMALE)gen = "^"
			ename += draw_text(2,9,8,6,"[E.name][gen]",MOB_LAYER+2,10,'fonts/font.dmi')
			C.screen += ename






		draw_exp_bar()
			return
			C.screen -= pexp
			pexp.Cut()
			var/tonext = get_nextlev_exp(P.growth,P.level+1)
			var/tot = tonext - get_nextlev_exp(P.growth,P.level)
			var/per = 1 - (tonext - P.exp)/tot
			var/bars = round(per*192,1)
			var/x = 14
			var/y = 6
			var/px = -16
			var/py = 3
			for(var/i=1;i<=6;i++)
				var/obj/I = new/obj/expbar(null,x,y,px,py,"",MOB_LAYER+3)
				//Adjust icon_state
				switch(x)
					if(14)
						if(!bars)
							I.icon_state = ""
						else if(bars <= 32)
							I.icon_state = "[bars%32]"
						else
							I.icon_state = "0"
					if(13)
						if(bars > 64)
							I.icon_state = "0"
						else if(bars > 32 && bars <= 64)
							I.icon_state = "[bars%32]"
						else
							I.icon_state = ""

					if(12)
						if(bars > 96)
							I.icon_state = "0"
						else if(bars > 64 && bars <= 96)
							I.icon_state = "[bars%32]"
						else
							I.icon_state = ""

					if(11)
						if(bars > 128)
							I.icon_state = "0"
						else if(bars > 96 && bars <= 128)
							I.icon_state = "[bars%32]"
						else
							I.icon_state = ""

					if(10)
						if(bars > 160)
							I.icon_state = "0"
						else if(bars > 128 && bars <= 160)
							I.icon_state = "[bars%32]"
						else
							I.icon_state = ""
					if(9)
						if(bars <= 160)
							I.icon_state = ""
						else
							I.icon_state = "[bars%32]"
				pexp += I
				x--

			C.screen += pexp

		draw_move_info(obj/attack/A)
			C.screen -= minfo
			minfo.Cut()
			var/_type
			if(A.disabled)
				_type = "Disabled"
			else if(E.imprison && (locate(A.type) in E.moves))
				_type = "Imprison"
			else
				_type = get_type_text(A._type)
			minfo += draw_text(13,2,0,-12,_type,MOB_LAYER+8,10,'fonts/font.dmi')
			var/_pp
			if(A.max_PP < 10)
				_pp = " [A.PP]/ [A.max_PP]"
			else
				if(A.PP >= 10)
					_pp = "[A.PP]/[A.max_PP]"
				else
					_pp = " [A.PP]/[A.max_PP]"

			minfo += draw_text_back(15,3,0,-10,_pp,MOB_LAYER+8,10,'fonts/font.dmi')
			C.screen += minfo

		draw_moves()
			C.screen -= mbacking
			mbacking.Cut()
			var/list/states = icon_states('battle/movesnew.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				mbacking += new/obj/mbacking(null,_x,_y,0,0,state)

			//Draw moves then add cursor
			//1       2
			//3       4
			var/obj/attack/A = P.moves[1]
			draw_move_info(A)
			//var/list/names = list("CUT","SLEEP POWDER","LEECH SEED","RAZOR LEAF")
			var/x = 2
			var/y = 3
			var/px = 0
			var/py = -10
			for(var/i=1;i<=4;i++)
				var/_name = "-"
				if(i <= P.moves.len)
					A = P.moves[i]
					_name = A.name
				mbacking += draw_text(x,y,px,py,_name,MOB_LAYER+8,10,'fonts/font.dmi')
				if(i == 2)
					x = 2
					y--
					px = 0
					py = -10
				else
					x = 7
					px = -16

			C.screen += mbacking

			mcurs = new(null,1,3,1,-17,owner)
			C.screen += mcurs