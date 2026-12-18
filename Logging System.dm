mob/var/list/CV
mob/Login()
//	if(ban.Find(src.client.address))//Searches the ban list, then matches it to the persons client
//		src << "You are ban."//If found, tells them there banned.
//	..()
	if(src.key=="Gogeta_00")
		src.verbs+=typesof(/mob/Admin/verb/)
		src.verbs+=typesof(/mob/Admin2/verb/)
		src.rating="Main Staff"
	if(src.key=="Fastburn")
		src.verbs+=typesof(/mob/Admin/verb/)
		src.verbs+=typesof(/mob/Admin2/verb/)
		src.rating="Main Staff"
	if(src.key=="Abatis")
		src.verbs+=typesof(/mob/Admin/verb/)
		src.verbs+=typesof(/mob/Admin2/verb/)
		src.rating="Main Staff"
	if(src.key=="Ss4gogeta0")
		src.verbs+=typesof(/mob/Admin/verb/)
		src.verbs+=typesof(/mob/Admin2/verb/)
		src.rating="Main Staff"
	if(src.key=="Enzan")
		src.verbs+=typesof(/mob/Admin/verb/)
		src.verbs+=typesof(/mob/Admin2/verb/)
		src.rating="Main Staff"
//	if(src.key=="Unknown1")
//		src.verbs+=typesof(/mob/Admin/verb/)
//		src.verbs+=typesof(/mob/Admin2/verb/)
//		src.rating="Main Staff"
	if(src.key=="The Golden Warrior")
		src.verbs+=typesof(/mob/Admin/verb/)
		src.rating="Game Guru"
	if(src.client.address == world.address || src.client.address == null)
		hostkey = "[src.key]"
		world.UpdateWorldStatus()
		//src.verbs+=typesof(/mob/Admin/verb/)
	if(src.gender==null)
		src.loc=locate(6,34,10)
	else
		world<<"<font color=green>[src] has logged on."
		if(src.GM)
			src.verbs+=typesof(/mob/Admin/verb/)
		return


client/New()
	world.UpdateWorldStatus()
	..()

mob/proc/NewCharacter()
	src.loc=locate(22,34,10)
	usr.textonscreenbackground(1,1,15,3)//Sets up hwo big you want the background to be.
	usr.textonscreenTEXT(1.5,12,3,1.5,"Hello, Welcome to    Pokemon Bayshue")
	usr.close_menu()
	sleep(20)
	switch(alert("Now tell me, Are you a boy? Or are you a girl?","Professer Oak","Boy","Girl"))
		if("Boy")
			src.sex="Male"
			src.icon='NPCs.dmi'
			src.icon_state="male"
			src.overlays+=new/obj/heads/male
			gold = 2500
		if("Girl")
			src.sex="Female"
			src.icon='NPCs.dmi'
			src.icon_state="female"
			src.overlays+=new/obj/heads/female
			gold = 2500
	sleep(20)
	up
	var/name=input("Let's begin with your name. What is it?","Professer Oak")as text
	if(!name)name=src.key
	sleep(5)
	switch(alert("Right...So your name is [name]?","Professer Oak","Yes","No"))
		if("Yes")
			src.name=name
		if("No")
			goto up
	sleep(20)
	usr.textonscreenbackground(1,1,15,3)//Sets up hwo big you want the background to be.
	usr.textonscreenTEXT(1.5,12,3,1.5,"[src.name]: Your very own Pokemon legend isabout to unfold!")
	usr.close_menu()
	sleep(20)
	usr.textonscreenbackground(1,1,15,3)//Sets up hwo big you want the background to be.
	usr.textonscreenTEXT(1.5,12,3,1.5,"[src.name]: A world ofdreams and adventure awaits! Lets go!")
	usr.close_menu()
	src.loc=locate(4,4,4)
	src.client.mob=src
	var/savefile/F = new("Save Files/[client.ckey]storage.sav")
	for(var/i = 1;i<=20;i++)
		F["box[i]"] << list()
	world<<"<font color=green>[src.name] has logged on."
mob/proc
	LoadCharacter()
		switch(input("What would you like to do today?","[world.name]")in list("Load Character"))
			if("Load Character"){
				var/list{players=src.PlayerList();listing=new()};
				listing+=players;
				var/selection=input("which character do you wish to load?", "Load Character") in listing;
				client.Load(selection)}


mob/proc
	DeleteCharacter()
		switch(input("What would you like to do today?","[world.name]")in list("Delete Character","Nevermind"))
			if("Delete Character"){there;
				var/savefile/F=new("players/[src.ckey]/mobs.sav");
				F.cd="/[ckey]";var/list{Players=F.dir;listing=new()};
				var/Cancel="Cancel";listing+=Players;listing+=Cancel;
				var/selection=input("Which character do you wish to delete?","Deleteing Character") in listing;
				if(selection){F.cd="/[ckey]";F.dir.Remove(selection)};if(selection==Cancel){usr<<"Character Deleted.."()};
				else goto there}
			if("Nevermind")
				usr<<"Ok."

mob/proc
//	SavePlayer(){src.CV=src.verbs;
//		var/savefile/F
//		F=new("players/[src.ckey]/mobs.sav");
//		var/char_ckey=cKey(src.name);F["/[ckey]/[char_ckey]"]<<src}
//	LoadPlayer(char_ckey)
//		var/savefile/F=new("Save Files/[src.mob.ckey].sav")
//		F["/[ckey]/[char_ckey]"]>>src

	PlayerList(){
		var/savefile/F=new("players/[src.ckey]/mobs.sav");
		F.cd="/[ckey]";var/list/players=F.dir;return players}
mob/Logout()
	if(src.gender==null)
		del(src)
		return
	else
		client.Save()
		world<<"<font color=red>[src] has logged out."
		del(src)
	..()
mob
	Login()
		..()

	Write(savefile/F)
		..()
		F["last_x"] << x
		F["last_y"] << y
		F["last_z"] << z

	Read(savefile/F)
		..()
		var/last_x
		var/last_y
		var/last_z
		F["last_x"] >> last_x
		F["last_y"] >> last_y
		F["last_z"] >> last_z
		loc = locate(last_x, last_y, last_z)

mob/login/NewChar
	name="New"
	//icon='Login.dmi'
	//icon_state="new"
	layer = AREA_LAYER+11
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
		..()



mob/login/LoadChar
	name="Load"
	//icon='Login.dmi'
	//icon_state="load"
	layer = AREA_LAYER+11
	Click()
		switch(input("What would you like to do today?","Menu")in list("Delete Character","Load Character","Leave"))
			if("Load Character")
				usr.LoadCharacter()
			if("Delete Character")
				usr.DeleteCharacter()
			if("Leave")
				usr.Logout()

var/versiontext="1"
var/hostkey
world/proc/UpdateWorldStatus()
	var/i
	for(var/mob/L in world) if(L.client) i++
	var/stattext = "<font color=red><B>Version</B>: [versiontext]</font> <B>|</B> "
	if(hostkey) stattext += "<font color=red> <B>Host</B>: [hostkey]</font> <B>|</B>"
	stattext += "<font color=red> <B>Players</B>: [i]/</font>"
	if(!world.port) stattext += "<B>|</B><font color=red> Open Testing </font>"
	world.status = stattext



client/proc/Save()
	var/savefile/F = new("Save Files/[src.mob.ckey].sav")
	src.mob.lastx = src.mob.x
	src.mob.lasty = src.mob.y
	src.mob.lastz = src.mob.z
	F["mob"] << src.mob
	F["x"] << src.mob.x
	F["y"] << src.mob.y
	F["z"] << src.mob.z

client/proc/Load()
	var/savefile/F = new("Save Files/[src.mob.ckey].sav")
	F["mob"] >> src.mob
	F["x"] >> src.mob.x
	F["y"] >> src.mob.y
	F["z"] >> src.mob.z
