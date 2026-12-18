//proc

	/*draw_text2(x,y,px,py,_text,layer,width=10,font)
		//L,T,Y,I -->8
		var/ix = x
		var/ipx = px
		var/iwidth = width
		var/list/tlist = list()
		for(var/i=1;i<=length(_text);i++)
			var/shift = 0
			var/let = copytext(_text,i,i+1)
			//Little
			if(width == 10)
				if(let == "T" || let == "Y" || let == "I")width = 8
				if(let == "i")width = 8
			//Big
			if(width == 12)
				if(let == "s" || let == "n" || let == "r" || let == "t" || let == "l" || let == "(" || let == ")")width = 10
			//Big
				if(let == "y" || let == "g" || let == "q")shift = -2
				if(let == "(" || let == ")")shift = -4
			tlist += new/obj/letter(null,x,y,px,py+shift,let,layer,font)
			if(px + width >= 127)
				px = (px + width) - 127 - 1
				x += 4
			else
				px += width
			width = iwidth
		return tlist

	draw_text_back2(x,y,px,py,_text,layer,font)
		var/list/tlist = list()
		var/width = 10
		for(var/i=length(_text);i>=1;i--)
			width = 10
			tlist += new/obj/letter(null,x,y,px,py,copytext(_text,i,i+1),layer,font)
			if(i-1)
				var/let = copytext(_text,i-1,i)
				if(let=="~")width = 16
			if(px - width <= -127)
				px = (px - width) + 127 + 1
				x -= 4
			else
				px -= width
		return tlist

mob/verb/testing2()
	client.screen += draw_text2(1,3,20,-12,"What will*GRAVELER do?",MOB_LAYER+2,12)*/

