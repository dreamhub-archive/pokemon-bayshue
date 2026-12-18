mob
	icon = 'people/peeps.dmi'
	proc/talk(client/C)
		//Default being a standard talk message
	nurse
		icon_state = "nurse"
		pixel_y = 8




	nurse_talk
		icon = 'comp.dmi'
		icon_state = "12"
		talk(client/C)
			C.pack.text_window.Cut()
			var/list/states = icon_states('biggertext.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))

				C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+7)
			C.screen += C.pack.text_window
			C.pack.draw_give_text(C,"Would you like to*heal your POK@MON?")
			states = icon_states('yesno.dmi')
			for(var/state in states)
				var/pos = findtext(state,",")
				var/_x = text2num(copytext(state,1,pos))
				var/_y = text2num(copytext(state,pos+1))
				C.quests.yesno += new/obj/qyesno(null,_x,_y,'yesno.dmi')
			C.quests.yncurs = new(null,1,2)
			C.quests.yncurs.status = 2
			C.screen += C.quests.yesno
			C.screen += C.quests.yncurs
			C.noscroll = 0
			C.noinput = 0


	Professer_Oak
		icon='NPCs.dmi'
		icon_state="Oak"
		hair = /obj/heads/Oak
		density=1
		New()
			src.overlays += new src.hair
		DblClick()
			set src in oview(1)
			if(usr.Paused)
				usr<<"You have already recieved your pokemon and pokegear."
				return
			usr.Paused=1
			if(usr.oak == 0)
				usr.oak = 1
				MakeHelperPortrait() // creates the portrait
				usr.textonscreenbackground(1,1,15,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,14,3,1.5,"Oak: Hello! Welcome  To Pokemon Bayshue,Please Choose a Pokemon!")
				sleep(10) // how long after the text is writtin out
				usr.close_menu() // kill the menu
				DelHelperPortrait()
				usr.Get_Pokemon()
				usr.oak1 = 1
			else
				usr<< "\icon [face1]Oak: Hello, how are you?"
				sleep(15)
				if(usr.talkbike == 0)
					usr.talkbike = 1
					usr<< "\icon [face1]Oak: Oh, I forgot to give you a few things."
					sleep(15)
					usr<< "You receive a Bike Voucher!"
					usr<< "You receive your Pokè Gear!"
					usr<< "You receive 5 pokeballs to help you along!"
					usr.verbs += /mob/verb/Poke_Gear_Options
					var/first = rand(100,999)
					var/last = rand(1000,9999)
					usr.number1 = "[first]-[last]"
					var/obj/ITEMS/r=new/obj/ITEMS/pokeball
					r.Move(usr)
					r.amt=5
					call(/obj/ITEMS/proc/Update)(r)
					usr << "Your cell phone number is [first]-[last]"
					sleep(15)
					usr<< "\icon [face1]Oak: Now be on your way."
					usr.havevoucher = 1
				else
					..()
			usr.oaktalkin = 0

mob
	people
		Nurse_Joy
			hair = /obj/heads/Joy
			icon='NPCs.dmi'
			icon_state="Nursejoy1"
			var/tmp/mob/player/owner
			New()
				src.overlays += new src.hair
			DblClick()
				set src in oview(2)
				MakeHelperPortrait2()
				usr.textonscreenbackground(1,1,15,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Nurse Joy: Hello, welcome to the Pokemon Center. We heal trainers Pokemon for free")
				usr.close_menu()
				DelHelperPortrait()
				sleep(10)
				MakeHelperPortrait2()
				usr.textonscreenbackground(1,1,12,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Nurse Joy: Would you like your Pokemon healed?")
				sleep(10)
				usr.close_menu()
				DelHelperPortrait()
				switch(alert("Heal your Pokemon?","Nurse Joy","Yes","No"))
					if("Yes")
						usr<<"<font color=red><B>Nurse Joy</b>: Just a moment..."
						sleep(30)
						usr<<"<font color=red><B>Nurse Joy</B>: There, all done."
						sleep(10)
						usr<<"<font color=red><B>Nurse Joy</B> Please come again!"
						for(var/mob/pokemon/P in owner.pokemon)
							P.HP = P.MAX_HP
							P.status = 0
							P.slpcount = 0
					if("No")
						usr<<"<font color=red><B>Nurse Joy</B> Please come again!"

		PVP_Lady
			hair = /obj/heads/Joy
			icon='NPCs.dmi'
			icon_state="Nursejoy1"
			New()
				src.overlays += new src.hair
			DblClick()
				set src in oview(2)
				MakeHelperPortrait2()
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"PVP Lady: Hello, welcome to the Pokemon PVP Area. We setup trainer battles for free")
				usr.close_menu()
				DelHelperPortrait()
				switch(alert("Go to PVP Arena","PVP Lady","Yes","No"))
					if("Yes")
						usr.loc=locate(4,6,2)
					if("No")
						usr<<"<font color=red><B>PVP Lady</B> Please come again!"
		Breeder_Lady
			hair = /obj/heads/Joy
			icon='NPCs.dmi'
			icon_state="Nursejoy1"
			New()
				src.overlays += new src.hair
			DblClick()
				set src in oview(2)
				MakeHelperPortrait2()
				usr.textonscreenbackground(1,1,13,3)//Sets up hwo big you want the background to be.
				usr.textonscreenTEXT(1.5,12,3,1.5,"Breeder Lady: Hello, welcome to the Pokemon Breeder Center. We Breed your Pokemon for Free")
				usr.close_menu()
				DelHelperPortrait()
				switch(alert("Breed your Pokemon","Breeder Lady","Yes","No"))
					if("Yes")
						usr.breed_test()
					if("No")
						usr<<"<font color=red><B>Breeder Lady</B> Please come again!"
		Shopguy
			icon='NPCs.dmi'
			icon_state="Shopguy"
			density=1
			DblClick()
				set src in oview(2)
				usr.shop()
		Shopguy2
			icon='NPCs.dmi'
			icon_state="Shopguy2"
		Bike_Owner
			name = "Bike Shop Owner"
			icon = 'male.dmi'
			icon_state = "fatguy"
			hair = /obj/heads/FatHair
			New()
				src.overlays += new src.hair
			Click()
				if(src in oview(2))
					if(usr.biketalkin == 0)
						usr.biketalkin = 1
						if(usr.havebike == 0)
							alert("Owner: Hi there, I'm guessing you've come for a bike.")
							alert("Owner: Well, its just your luck, but I have ONE left!")
							alert("Owner: If you can show me a Bike Voucher, I'll give you one!")
							alert("Owner: So, do you have one?")
							if(usr.havevoucher)
								alert("You show the Bike Shop Owner your voucher.")
								alert("Owner: Well! There it is!")
								alert("You hand the voucher to the Bike Shop Owner.")
								alert("Owner: Thank ya, and heres your bike!")
								alert("You receive a Bike!")
								usr.verbs += /mob/bike/verb/Bike_Toggle
								usr.havebike = 1
							else
								alert("[usr]: I don't have one...")
								alert("Owner: Well, I suggest you get one!")
						else
							alert("Owner: It seems you already have a bike!")
						usr.biketalkin = 0

		/*Shop_Keeper
			name = "Shop Owner"
			icon = 'male.dmi'
			icon_state = "shop"
		//	hair = /obj/ShopHair
			New()
				src.overlays += new src.hair
			Click()
				if(src in oview(2))
					if(usr.shoptalkin == 0)
						usr.shoptalkin = 1
						switch(input("What can I help ya with?","Shop","Poke Ball")in list("Potion","","","Poke Ball","Cancel"))
							if("Poke Ball")
								switch(alert("Poke Ball: $30","Poke Ball","Yes","No"))
									if("Yes")
										if(usr.gold >= 30)
											usr.gold -= 30
											for(var/obj/ITEMS/pokeball/a in usr.client.screen)
												a.amt+=1
												a.Update(usr)
											new/obj/ITEMS/pokeball(usr)
											usr << "Thanks, hope to see you again!"
									else
										return

							if("Potion")
								switch(alert("Potion: $10","Potion","Yes","No"))
									if("Yes")
										if(usr.gold >= 10)
											usr.gold -= 10
											var/obj/a=new/obj/ITEMS/potion(usr)
											a.icon_state = "potion"
											usr << "Thanks, hope to see you again!"


							if("Super Potion")
								switch(alert("Super Potion: $100","Super Potion","Yes","No"))
									if("Yes")
										if(usr.gold >= 100)
											usr.gold -= 100
											var/obj/a=new/obj/ITEMS/superpotion(usr)
											a.icon_state = "superpotion"
											usr << "Thanks, hope to see you again!"*/

mob
	trainers
		icon='NPCs.dmi'
		Grant2
			icon_state="Grant2"
		Grant
			icon_state="Grant"
			density=0
			Entered(atom/movable/A)
				if(istype(A,/mob/player))
					var/mob/player/P = A
					if(usr.gym1)
						usr<<"Don't cheat."
						return
					usr.gym1=1
					if(prob(100))
						P.client.noinput = 1
						P.client.noscroll = 1
						P.invisibility = 101
						P.density = 0
						P.client.battle = new(P)
						P.client.noinput = 0
						P.client.noscroll = 0
						P.client.battle.start(list(set_pokemon(pick("oddish"),rand(13,13))))

		Youngster2
			icon_state="Youngster2"
		Josh
			icon_state="Youngster"


		trainer1
			icon_state="trainer1hair"
		Randy
			icon_state="trainer1"
		trainer2
			icon_state="trainer2hair"
		Justin
			icon_state="trainer2"
		zach2
			icon_state="trainer7hair"
		Zach
			icon_state="trainer7"

		pokey2
			icon_state="trainer8hair"
		Pokey
			icon_state="trainer8"

		dustin2
			icon_state="trainer9hair"
		Dustin
			icon_state="trainer9"



		Kandace2
			icon_state="kandace2"
		Kandace
			icon_state="kandace"

		Stacy2
			icon_state="stacy2"
		Stacy
			icon_state="stacy"
