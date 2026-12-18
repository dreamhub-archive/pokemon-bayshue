mob/proc/Get_Pokemon()
	set background = 1
	switch(input("What would you like as your first Pokémon?","Choose A Pokémon")in list("Bulbasaur","Charmander","Squirtle"))
		if("Bulbasaur")
			var/mob/pokemon/P = new
			P.stats = params2list("HP=45&attack=49&defense=49&speed=45&spec_att=65&spec_def=65&base_exp=64")
			P.learned_moves = list()
			P.egg_moves = list("/obj/attack/grasswhistle","/obj/attack/charm", "/obj/attack/curse","/obj/attack/safeguard", "/obj/attack/light_screen", "/obj/attack/skull_bash", "/obj/attack/magical_leaf", "/obj/attack/petal_dance")
			P.start_moves = list(/obj/attack/tackle,/obj/attack/growl)
			P.type1 = GRASS
			P.type2 = POISON
			P.level = 5
			P.which_icon = 9
			P.pic_icon = "icons/2.dmi"
			P.pic_offset = 0
			P.evo = "ivysaur"
			P.evolevel = 16
			P.bicon = "iconsb/9.dmi"
			P.number = "001"
			P.growth = "Para"
			P.lowevo = "bulbasaur"
			P.moves = newlist(/obj/attack/tackle,/obj/attack/growl)
			P.ability = "Overgrow"
			P.name = input("What will you name your new Pokémon?","Name your Pokémon",P.name)as text
			if(P.name == "")
				P.name = "Bulbasaur"
			src:pokemon += set_pokemon("bulbasaur",5)
			src.ownpoke += 1
		if("Charmander")
			var/mob/pokemon/P = new
			P.stats = params2list("HP=39&attack=52&defense=43&speed=65&spec_att=60&spec_def=50&base_exp=65")
			P.learned_moves = list(6)
			P.egg_moves = list("/obj/attack/dragon_dance","/obj/attack/rock_slide", "/obj/attack/bite", "/obj/attack/outrage", "/obj/attack/ancientpower", "/obj/attack/swords_dance", "/obj/attack/beat_up")
			P.start_moves = list("/obj/attack/scratch","/obj/attack/growl")
			P.type1 = FIRE
			P.type2 = null
			P.level = 5
			P.which_icon = 8
			P.pic_icon = "icons/4.dmi"
			P.pic_offset = 0
			P.evo = "charmeleon"
			P.evolevel = 16
			P.bicon = "iconsb/8.dmi"
			P.number = "004"
			P.growth = "Para"
			P.lowevo = "charmander"
			P.moves = newlist(/obj/attack/iron_tail,/obj/attack/dragon_dance,/obj/attack/outrage,/obj/attack/fire_blast)
			P.ability = "Blaze"
			P.name = input("What will you name your new Pokémon?","Name your Pokémon",P.name)as text
			if(P.name == "")
				P.name = "Charmander"
			src:pokemon += set_pokemon("charmander",5)
			src.ownpoke += 1
		if("Squirtle")
			var/mob/pokemon/P = new
			P.stats = params2list("HP=44&attack=48&defense=65&speed=43&spec_att=43&spec_def=50&base_exp=66")
			P.learned_moves = list()
			P.egg_moves = list("/obj/attack/haze", "/obj/attack/flail", "/obj/attack/mist", "/obj/attack/mud_sport", "/obj/attack/foresight", "/obj/attack/mirror_coat", "/obj/attack/refresh", "/obj/attack/yawn")
			P.start_moves = list("/obj/attack/tackle","/obj/attack/tail_whip")
			P.type1 = WATER
			P.type2 = null
			P.level = 5
			P.which_icon = 7
			P.pic_icon = "icons/32.dmi"
			P.pic_offset = 0
			P.evo = "wartortle"
			P.evolevel = 16
			P.bicon = "iconsb/7.dmi"
			P.number = "007"
			P.growth = "Para"
			P.lowevo = "squirtle"
			P.moves = newlist(/obj/attack/bite,/obj/attack/mud_sport,/obj/attack/mist,/obj/attack/waterfall)
			P.ability = "Torrent"
			P.name = input("What will you name your new Pokémon?","Name your Pokémon",P.name)as text
			if(P.name == "")
				P.name = "Squirtle"
			src:pokemon += set_pokemon("squirtle",5)
			usr.ownpoke += 1
	src.Paused=0

mob/verb
	Fix_Grass_Overlay()
		usr.overlays -= /obj/grass_overlay
	New_Game()
		set category = "Game"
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
	Load_Game()
		set category = "Game"
		switch(input("What would you like to do today?","Menu")in list("Delete Character","Load Character","Leave"))
			if("Load Character")
				usr.LoadCharacter()
			if("Delete Character")
				usr.DeleteCharacter()
			if("Leave")
				usr.Logout()
	World_Say(msg as text)
		if(!msg)return
		if(src.Mute)
			src<<"You are muted.";return
		world<<"<B>[html_encode(src.name)]</B>: [html_encode(msg)]"
	Say(msg as text)
		if(!msg)return
		if(src.Mute)
			src<<"You are muted.";return
		view()<<"<font color=green><B>[html_encode(src.name)]</B></font>: [html_encode(msg)]"
	Who()
		src<<"<B>Players in World:</B>"
		for(var/mob/M in world)
			if(M.client&&M.gender!=null)src<<"[html_encode(M.name)] ([M.key])([M.number1])"
	Poke_Gear_Options()
		switch(input("Choose an option.","Pokè Gear","Radio")in list("Item Count","Cell Phone","Cancel"))
			if("Item Count")
				var/tmp/counter = 0
				for(var/obj/O in usr.contents)
					counter++
				usr << "You are currently holding [counter] items."
			if("Cell Phone")
				usr.Cell()
			else
				return

	RP(msg as text)
		if(!msg)return
		if(src.Mute)
			src<<"You are muted.";return
		world<<"*<B>[html_encode(src.name)]</B> [html_encode(msg)]*"

	Help()
		usr.StartHelp()
	Cell()
		set category = null
		var/number1 = input("Call what numbers?(Ex:233-2323)") as text
		for(var/mob/M in world)
			if(number1 == M.number1)
				switch(alert(M,"You have a call coming from [usr.number1], accept?","Call","Yes","No"))
					if("Yes")
						usr << "Connection made"
						start
						var/t = input("What message?")as text
						usr << "<b>[usr]([usr.number1]) says, \"[html_encode(t)]\""
						switch(alert(M,"Respond to their message?","Respond","Yes","No"))
							if("Yes")
								var/y = input(M,"What is your message?")as text
								usr << "[M]([M.number1]) says, \"[html_encode(y)]\""
								switch(alert("Respond?","Respond","Yes","No"))
									if("Yes")
										goto start
									else
										M << "[usr]([usr.number1]) hangs up."
							else
								usr << "[M]([M.number1]) hangs up."
					else
						usr << "[M]([M.number1]) rejects the call."
mob
	verb

	bike/verb/
		Bike_Toggle()
			if(usr.icon_state == "bike")
				walk(src,0)
				usr.icon_state = "male"
				usr << sound(null,-1)
				usr.overlays -= /obj/heads/BikePart1
				usr.overlays -= /obj/heads/BikePart2
				usr.overlays -= /obj/heads/BikeHair
				usr.overlays += /obj/heads/male
			else
				usr.icon = 'NPCs.dmi'
				usr.icon_state = "bike"
				usr << sound("BICYCLE",-1)
				usr.overlays=0
				usr.overlays += new/obj/heads/BikePart1
				usr.overlays += new/obj/heads/BikePart2
				usr.overlays += new/obj/heads/BikeHair



mob
	verb
		ChangeIcon()
			switch(alert("What would you like to do","Server Info","Preset Icon","Custom Icon"))
				if("Preset Icon")
					switch(input("What icon would you like?","Server Info") in list("G/S/C Guy","Rival","G/S/C Girl","Girl in Green","Lady in Blue Dress","Gate Guard","Teen in Red","Fisherman","Fat Old Man","Old Man","Cancel"))
						if("Fat Old Man")
							icon = 'Peeps.dmi'
							icon_state = "fatoldman"
							src.overlays=0
							//overlays += new/obj/heads/SpikyBlonde
						if("G/S/C Guy")
							icon = 'Peeps.dmi'
							icon_state = "male1"
							src.overlays=0
							//overlays += new/obj/heads/SpikyBlonde
						if("Gate Guard")
							icon = 'Peeps.dmi'
							icon_state = "man_gate"
							src.overlays=0
							//overlays += new/obj/heads/SpikyBlonde
						if("Fisherman")
							icon = 'Peeps.dmi'
							icon_state = "Fisherman"
							//hair = /obj/heads/SpikyRed
							src.overlays=0
							//src.overlays += new src.hair
						if("Old Man")
							icon = 'Peeps.dmi'
							icon_state = "old_man"
							src.overlays=0
							//overlays += new/obj/heads/MainBlond
						if("Rival")
							icon = 'Peeps.dmi'
							icon_state = "rival"
							usr.overlays=0
							//overlays += new/obj/heads/SpikyBlue
						if("Teen in Red")
							icon = 'Peeps.dmi'
							icon_state = "teen_brown"
							src.overlays=0
							//overlays += new/obj/heads/route1_hair
						if("G/S/C Girl")
							icon = 'Peeps.dmi'
							icon_state = "female_hero"
							src.overlays=0
							//overlays += new/obj/heads/female
						if("Lady in Blue Dress")
							icon = 'Peeps.dmi'
							icon_state = "female_hero"
							src.overlays=0
							//overlays += new/obj/heads/female
						if("Girl in Green")
							icon = 'Peeps.dmi'
							icon_state = "female_hero"
							src.overlays=0
							//overlays += new/obj/heads/female


		Music()
			var/choice=input("Radio?","What Channel do you want to change to?")in list("off","Lucky Channel","Pokemon March","Places & People","Oaks Pokemon Talk")
			if(choice=="off")
				usr<<sound(null,-1)
			else if(choice=="Lucky Channel")
				usr<<sound(null,-1)
				usr<<sound('Embassy_Function_GM2.mid',1)
			else if(choice=="Pokemon March")
				usr<<sound(null,-1)
				usr<<sound('do1_ow-town.mid',1)
			else if(choice=="Places & People")
				usr<<sound(null,-1)
				usr<<sound('damon_gant.mid',1)
			else
				usr<<sound(null,-1)
				usr<<sound('brambles.mid',1)


mob/Player/proc
	Route_Display(Text)
		usr.textonscreenbackground2(1,9,8,10,"Route",null,0,0,10,3)
		usr.textonscreenTEXT(Text,2,10,8,10,"Route",,-16,-16,11,0,null,"Talking")
		sleep(20)

//mob/var/tmp//make the variables down here temperary so that they dont save(if you have a mute verb you might want to change the OOC variable to mob/var instead of mob/var/tmp so people dont relog to get unmuted
//	afk = 1//if they are afk or not
//	host = 0//used to tell if someone is the host
//	OOC = 1//variable that tells if ooc is on or off

//var
//	checking = 0

//proc/AFKCHECK()//the afk checker
//	sleep(9000)//wait half an hour
//	checking = 1//make checking = 1
//	world<<"<font color = red><font size = 2>Talk in OOC to show your not afk!"//tell them to talk
//	sleep(300)//wait 30 seconds
//	for(var/mob/M in world)//Look through all the mobs in the world
//		if(M.afk&&!M.host&&M.client)//if they are afk and they arn't the host or a NPC
//			world<<"[M] has been booted!"//tell them they have been booted
//			del(M)//boot them
//		else
//			M.afk = 1
//	AFKCHECK()//Do the proc again
//	checking = 0

//world.New()//when a new world is created
//	AFKCHECK()

client
	proc
		AutoSave()
			set category = "Index"
			usr << "<I><B>Currently Saving Characters Profile.</B></I>"
			sleep(20)
			usr << "<I><B>Save Complete</B></I>"
			src.Save()
			spawn(90)
			AutoSave()


//proc/AutoSave()
//	for(var/mob/M in world)//all players in world
//		if(M.key)//Make sure its a player
//			M.Save()
//			M << "Game is saved"
//	spawn(600)//It saves every minute
//		AutoSave()//Starts the loop again
