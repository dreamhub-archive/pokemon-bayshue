/*
      I advise you don't worry about this. Worry about Misc.dm, Note: Do not edit this in anyway
      if you use it in your game, give the credit that is needed, Thankyou and enjoy the demo

           RaeKwon
*/
mob/proc
	close_menu(){for(var/obj/text/O in client.screen)del O;for(var/obj/back/O in client.screen)del O}
	TOSP(var/textonscreen){text1=list();for(var/a=1,a<=length(textonscreen),a++){text1+=copytext(textonscreen,a,a+1)}}
	textonscreenbackground(var/XC1,YC1,XC2,YC2)
		for(var/XC=XC1,XC<=XC2,XC++)
			for(var/YC=YC1,YC<=YC2,YC++){var/obj/back/b=new(client);
				if(XC==XC1)b.icon_state="l";if(XC==XC2)b.icon_state="r";if(YC==YC1)b.icon_state="b";
				if(YC==YC2)b.icon_state="t";if(XC==XC1&&YC==YC1)b.icon_state="ll";
				if(XC==XC2&&YC==YC2)b.icon_state="ur";if(XC==XC1&&YC==YC2)b.icon_state="ul";
				if(XC==XC2&&YC==YC1)b.icon_state="lr";b.screen_loc="[XC],[YC]"}
	textonscreenbackground2(var/XC1,YC1,XC2,YC2)
		for(var/XC=XC1,XC<=XC2,XC++)
			for(var/YC=YC1,YC<=YC2,YC++){var/obj/textback2/b=new(client);
				if(XC==XC1)b.icon_state="l";if(XC==XC2)b.icon_state="r";if(YC==YC1)b.icon_state="b";
				if(YC==YC2)b.icon_state="t";if(XC==XC1&&YC==YC1)b.icon_state="ll";
				if(XC==XC2&&YC==YC2)b.icon_state="ur";if(XC==XC1&&YC==YC2)b.icon_state="ul";
				if(XC==XC2&&YC==YC1)b.icon_state="lr";b.screen_loc="[XC],[YC]"}
	textonscreenTEXT(var/XC1,XC2,YC1,YC2,T)
		var{XC=XC1;YC=YC1}TOSP(T)
		for(var/Y in text1){var/obj/text/C=new(client);
			if(XC==round(XC)&&YC==round(YC)) C.screen_loc="[XC],[YC]";else if(XC!=round(XC)&&YC==round(YC))C.screen_loc="[XC-0.5]:16,[YC]";else if(XC==round(XC)&&YC!=round(YC))C.screen_loc="[XC],[YC-0.5]:+16";
			else if(XC!=round(XC)&&YC!=round(YC))C.screen_loc="[XC-0.5]:16,[YC-0.5]:+16";C.icon_state="[Y]";
			sleep(1) // Important. If you wish for the text to sleep leave it, otherwise remove sleep(1)!
			XC+=0.5
			if(XC==XC2)
				XC=XC1;YC-=0.5
			if(YC==YC2-0.5)break}
mob/var/text1
obj
	back
		icon='back.dmi'
		layer=MOB_LAYER+15
		New(client/C)C.screen+=src
	textback2
		icon='text back2.dmi'
	text
		icon='font.dmi'
		layer=MOB_LAYER+16
		New(client/C)C.screen+=src

proc
	MakeHelperPortrait() // create an obj for each and display em on screen
		var/obj/p1=new
		p1.icon='faceoak.dmi'
		p1.icon_state="oak"
		p1.screen_loc="14,2"
		p1.layer = MOB_LAYER+7
		usr.client.screen+=p1
	MakeHelperPortrait2() // create an obj for each and display em on screen
		var/obj/p1=new
		p1.icon='faceoak.dmi'
		p1.icon_state="joy"
		p1.screen_loc="14,2"
		p1.layer = MOB_LAYER+7
		usr.client.screen+=p1



	DelHelperPortrait() // kill the portrait after
		for(var/obj/p1 in usr.client.screen)del(p1)

client/script="<STYLE>BODY{background:black; color:white; font:8px Tahoma}</STYLE>"