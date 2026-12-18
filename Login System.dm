mob
	New() {pixel_y+=2}
	Write(savefile/F)
		..()
		F["X"]<<x
		F["Y"]<<y
		F["Z"]<<z
	Read(savefile/F)
		..()
		var{X;Y;Z}
		F["X"]>>X
		F["Y"]>>Y
		F["Z"]>>Z
		loc=locate(X,Y,Z)
	Start
		Login()
			..()
			client.show_verb_panel=0
			loc=locate(478,496,2)
			src<<sound('Music/Title Screen.mid',1,channel=2)

		Logout()
			del src
			..()

		Move() return 0

		proc
			New_Character()
				src.name=input(src,"What is your name?","Temporary Login",key)as null|text
				if(!src.name) src.name=key
				src.sex=input(src,"What is your gender?","Temporary Login")in list("Male","Female")
				if(src.sex=="Male")
					src.icon='NPCs.dmi'
					src.icon_state="Male FRLG"
					src.layer=MOB_LAYER
					src.icon='Hair.dmi'
					src.icon_state="Male FRLG"
					src.pixel_y+=32
					src.overlays+=src
				else if(src.sex=="Female")
					src.icon='NPCs.dmi'
					src.icon_state="Female FRLG"
					src.layer=MOB_LAYER
					src.icon='Hair.dmi'
					src.icon_state="Female FRLG"
					src.pixel_y+=32
					src.overlays+=src
				src.ID=rand(1000,99999)
				src.Music_File="TOWN_SONG_1"
				src.Location="New Heights Meadow"
				src.OldIcon=icon(src.icon,src.icon_state)
				src.OldOverlay=src.overlays.Copy()
				if(client.IsByondMember()) src.gold+=3000
				src.loc=locate(24,8,2)
				client.mob=src
				del src

mob/proc
	SavePlayer(){src.CV=src.verbs;
		var/savefile/F=new("players/[src.ckey]/mobs.sav");
		var/char_ckey=cKey(src.name);F["/[ckey]/[char_ckey]"]<<src}
	LoadPlayer(char_ckey)
		var/savefile/F=new("players/[src.ckey]/mobs.sav")
		F["/[ckey]/[char_ckey]"]>>src

	PlayerList(){
		var/savefile/F=new("players/[src.ckey]/mobs.sav");
		F.cd="/[ckey]";var/list/players=F.dir;return players}
mob/Logout()
	if(src.gender==null)
		del(src)
		return
	else
		src.SavePlayer()
		world<<"<font color=red>[src] has logged out."
		del(src)
	..()

mob/var/list/CV

/*turf/login/NewChar
	name=" "
	Click()
		if (fexists("players/[usr.ckey]/mobs.sav")) // Check if they have a save file
			switch(alert("You are making a new character. When you save in-game, your old character will be deleted. Continue?","[world.name]","Yes","No"))
				if ("Yes")
					usr.NewCharacter()
					return ..()
				if ("No")
					return ..()
		else
			usr.NewCharacter() // No savefile found, create a new character
			return ..()
		..()*/



/*turf/login/LoadChar
	name=" "
	Click()
		switch(input("What would you like to do today?","Menu")in list("Delete Character","Load Character","Leave"))
			if("Load Character")
				usr.LoadCharacter()
			if("Delete Character")
				usr.DeleteCharacter()
			if("Leave")
				usr.Logout()*/