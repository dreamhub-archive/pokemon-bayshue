area
	var/dest
	no_starter
		Enter(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(P.client.quests.quests1&STARTER)return ..()

			return 0
	dense
		Enter(atom/movable/A)
			return 0



	pcenterexit
		Enter(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				P.loc = locate(dest)

			return 0



		Entered(atom/movable/A)
			var/mob/player/P = A
			P.loc = locate(dest)
	Route_Passages
		NewHeights_and_Route135/Exited(mob/Player/M)
			if(M.dir==WEST) {M.Location="New Heights Meadow";M.Music_File="TOWN_SONG_1";M.Check_Audio(M.Music_File);M.Route_Display("NEW HEIGHTS MEADOW")}
			if(M.dir==EAST) {M.Location="Route 134";M.Music_File="ROUTE_SONG_1";M.Check_Audio(M.Music_File);M.Route_Display("ROUTE 134")}
		Route134_and_Route135/Exited(mob/Player/M)
			if(M.dir==NORTH) {M.Route_Display("ROUTE 135");M.Location="Route 135"}
			if(M.dir==SOUTH) {M.Route_Display("ROUTE 134");M.Location="Route 134"}

	random_battle
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("rattata","pikachu","caterpie","weedle","hoothoot"),rand(3,5))))
	snow_pokemon
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("jynx","sneasel","spheal","smoochum","swinub"),rand(27,35))))

	snow_water
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("dewgong","lapras","delibird","spheal","seel"),rand(25,32))))


	route2
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("oddish","vulpix","nidoran%","nidoran^","sandshrew"),rand(7,10))))


	route3
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("bellsprout","growlithe","mankey","jigglypuff","clefairy"),rand(17,22))))
					P.client.battle.payout = 150

	route4
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("sentret","voltorb","machop","ponyta","doduo"),rand(17,22))))
					P.client.battle.payout = 150
	testroute
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WEIRD_WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("ditto","ditto","ditto","ditto","ditto"),rand(17,22))))
					P.client.battle.payout = 150


	WaterRoute1
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(prob(15))
					usr << sound(null,-1)
					usr << sound("WILD_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("staryu","krabby","seel","horsea","dratini"),rand(17,22))))
					P.client.battle.payout = 150







	Grant
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.gym1)
					usr<<"<font color=Red><B>Grant</b>: You have already beaten me now BE GONE!!!."
					return
				usr.gym1=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Grant: Hello, welcome to my gym if you want to battle here i am!")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Grant</b>: Lets! GO."
				sleep(5)
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("TRAINER_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("oddish"),rand(9,9))))
					P.client.battle.payout = 1500
					P.badges+=new/obj/Badges/Boulder
	Josh
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.trainer1)
					usr<<"<font color=red><B>Josh</b>: That's it, I've had enough. This whole goddamn adventure has been nothing but pointless build ups toward pay offs that never happen."
					return
				usr.trainer1=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Josh: I traveled a thousand miles away from anything like civilization")
				usr.close_menu()
				sleep(10)
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Josh: moved into the innards of an unpredictable volcano, set up dozens of pitfalls, hell, I even put up a sign!")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=red><B>Josh</b>: Lets! GO."
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("RIVAL_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("caterpie"),rand(6,6))))
					P.client.battle.payout = 150

	Randy
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.trainer2)
					usr<<"<font color=red><B>Randy</b>: May those who accept their fate find happiness. May those who defy their fate find glory!"
					return
				usr.trainer2=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Randy: Tell me what you cherish most... Give me the pleasure of taking it away.")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=red><B>Randy</b>: Cast in the name of God, ye guilty!"
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("TRAINER_BATTLE7",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("sandshrew"),rand(11,11))))
					P.client.battle.payout = 200

	Justin
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.trainer3)
					usr<<"<font color=red><B>Justin</b>: AT LEAST I'M NOT A MYSTIC LOSER!"
					return
				usr.trainer3=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Justin: WHO THE HELL DO YOU THINK I AM!?")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Justin</b>: Fight ME!!!."
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("TRAINER_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("pikachu"),rand(8,8))))
					P.client.battle.payout = 150

	Zach
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.trainer4)
					usr<<"Zach: Don't gain the world and lose your soul,."
					return
				usr.trainer4=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Zach: History is written by the victors, The losers are forgotten...")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Zach</b>: The Wheel Of Fate Is Turning, Heaven or Hell... LETS ROCK!!"
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("TRAINER_BATTLE2",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("hitmonchan"),rand(16,16))))
					P.client.battle.payout = 150


	Pokey
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.trainer5)
					usr<<"Pokey: Don't cheat."
					return
				usr.trainer5=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Grant: Hello, welcome to my gym if you want to battle. Here I am!")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Grant</b>: Lets! GO."
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("GYM_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("onyx"),rand(14,14))))
					P.client.battle.payout = 150

	Kandace
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.gym3)
					usr<<"<font color=Red><B>Kandace</b>: You have already beaten me now BE GONE!!!."
					return
				usr.gym3=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Kandace: Hello, welcome to my gym if you wantto battle here i am!")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Kandace</b>: Lets! FIGHT!!!."
				sleep(5)
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("GYM_BATTLE3",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("dewgong"),rand(25,25))))
					P.client.battle.payout = 1500
					P.badges+=new/obj/Badges/Water

	Stacy
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.gym2)
					usr<<"<font color=Red><B>Stacy</b>: You have already beaten me now BE GONE!!!."
					return
				usr.gym2=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Stacy: Hello, welcome to my gym if you wantto battle here i am!")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Stacy</b>: Lets! Brawl!!!."
				sleep(5)
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("GYM_BATTLE4",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("weepinbell"),rand(23,23))))
					P.client.battle.payout = 1500
					P.badges+=new/obj/Badges/Earth
	Giovanni
		Entered(atom/movable/A)
			if(istype(A,/mob/player))
				var/mob/player/P = A
				if(usr.trainer3)
					usr<<"<font color=red><B>Giovanni</b>: You havn't seen the last of me...."
					return
				usr.trainer3=1
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Giovanni: I am Giovanni. And I am leader of Team Rocket. I possess a power beyond mortal imagination.")
				usr.close_menu()
				sleep(10)
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Giovanni: My plans will not be undone by such amateur-hour horseshit as being beaten by a mere child.")
				usr.close_menu()
				sleep(10)
				usr<<"<font color=yellow><B>Giovanni</b>: I am Giovanni. My will be done."
				if(prob(100))
					usr << sound(null,-1)
					usr << sound("ROCKET_LEADER_BATTLE",-1)
					P.client.noinput = 1
					P.client.noscroll = 1
					P.invisibility = 101
					P.density = 0
					P.client.battle = new(P)
					P.client.noinput = 0
					P.client.noscroll = 0
					P.client.battle.start(list(set_pokemon(pick("persian"),rand(8,8))))
					P.client.battle.payout = 15000


