/*mob/verb/polp(lev as num)
	world << get_nextlev_exp("Fast",lev)
	world << get_nextlev_exp("Med",lev)
	world << get_nextlev_exp("Slow",lev)
	world << get_nextlev_exp("Para",lev)
	world << ""*/

/*mob/verb/hpcalc()
	var/num1 = A.attack_DV
	var/num2 = A.defense_DV
	var/num3 = A.speed_DV
	var/num4 = A.special_DV
	//Isolate lower bits
	num1 &= 3
	num2 &= 3
	num1<<=2
	_type = num1+num2+2
	//Determine power
	num1 = A.attack_DV
	num2 = A.defense_DV
	num1 &= 8
	num2 &= 8
	num3 &= 8
	num4 &= 8
	var/X = (num1)+(num2>>1)+(num3>>2)+(num4>>3)
	var/Y = min(A.special_DV,3)
	power = (X*5+Y)/2+31*/

turf
	icon = 'turfs/turfs.dmi'
	water
		icon_state = "water"

		Enter(atom/movable/A)
			return 0
			if(istype(A,/mob/player))
				var/mob/player/P = A
				for(var/mob/pokemon/Pok in P.pokemon)
					if(locate(/obj/attack/surf) in Pok.moves)return ..()

				return 0
	waterfall
	whirlpool
	grass
		icon_state = "grass"

	tallgrass
		icon_state = "testg"
		layer = MOB_LAYER+1

	longgrass
	cave
	mountain
	sand
	flower
		icon_state = "flower"
	treet
		icon_state = "treet"
		density = 1
	treeb
		icon_state = "treeb"
		density = 1

	path
		icon_state = "path"

	tree
		icon_state = "smalltree"
		density = 1

	pokecenter
		wall
			icon_state = "pcenterwall"
			density = 1
		tile
			icon_state = "pcentertile"
		shadetile
			icon_state = "pcentertileshade"
		stool
			icon_state = "stool"
			density = 1
		stairsup
			icon_state = "stairsup"
		carpet
			icon_state = "carpet"

		computer
			icon = 'turfs/comp.dmi'
			density = 1
			t1
				icon_state = "1"
			t2
				icon_state = "2"
			t3
				icon_state = "3"
			t4
				icon_state = "4"
			t5
				icon_state = "5"
			t6
				icon_state = "6"
			t7
				icon_state = "7"
			t8
				icon_state = "8"
			t9
				icon_state = "9"
			t10
				icon_state = "10"
			t11
				icon_state = "11"
			t12
				icon_state = "12"

			cbottom
				icon_state = "cb"
			ctop
				icon_state = "ct"

	building
		icon = 'turfs/building.dmi'
		density = 1
		mart
			icon_state = "mart"

		poke
			icon_state = "poke"

		t1
			icon_state = "1"
		t2
			icon_state = "2"
			density = 0
		t3
			icon_state = "3"
		t4
			icon_state = "4"
		t5
			icon_state = "5"
		t6
			icon_state = "6"
		t7
			icon_state = "7"
		t8
			icon_state = "8"
		t9
			icon_state = "9"
		t10
			icon_state = "10"
		t11
			icon_state = "11"
		t12
			icon_state = "12"

		b1
			icon_state = "b1"
		b2
			icon_state = "b2"
		b3
			icon_state = "b3"
		b4
			icon_state = "b4"
		b5
			icon_state = "b5"
		b6
			icon_state = "b6"
		b7
			icon_state = "b7"

	pokelab
		tile
			icon_state = "labtile"

		table
			density = 1
			t1
				icon_state = "t1"
			t2
				icon_state = "t2"
			t3
				icon_state = "t3"
			t4
				icon_state = "t4"
			t5
				icon_state = "t5"
			t6
				icon_state = "t6"

		bcase
			density = 1
			t
				icon_state = "bcaset"
			b
				icon_state = "bcaseb"


obj
	sign
		density = 1
		icon = 'turfs/turfs.dmi'
		icon_state = "sign"

		proc
			read_sign(client/C)
				C.noscroll = 1
				C.noinput = 1
				C.pack.text_window.Cut()
				var/list/states = icon_states('biggertext.dmi')
				for(var/state in states)
					var/pos = findtext(state,",")
					var/_x = text2num(copytext(state,1,pos))
					var/_y = text2num(copytext(state,pos+1))

					C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+8)

				C.screen += C.pack.text_window
				C.pack.draw_give_text(C,desc)
				sleep(20)
				C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
				C.noscroll = 0
				C.noinput = 0

		labsign
			desc = "Prof.' POK@MON lab"
		sign1
			desc = "Test sign"
		sign2
			desc = "This is another*sign in town two."

		sign3
			desc = "POK@MON fossil*research"

	pball
		icon = 'turfs/turfs.dmi'
		icon_state = "ball"
		pixel_y = 24
		var/pkmn
		bulba
			desc = "Take BULBASAUR,*the grass POK@MON?"
			pkmn = "bulbasaur"
		squirt
			desc = "Take SQUIRTLE,*the water POK@MON?"
			pkmn = "squirtle"
		char
			desc = "Take CHARMANDER,*the fire POK@MON?"
			pkmn = "charmander"

		chiko
			desc = "Take CHIKORITA,*the grass POK@MON?"
			pkmn = "chikorita"
		toto
			desc = "Take TOTDILE,*the water POK@MON?"
			pkmn = "totodile"
		cynda
			desc = "Take CYNDAQUIL,*the fire POK@MON?"
			pkmn = "cyndaquil"

		tree
			desc = "Take TREECKO,*the grass POK@MON?"
			pkmn = "treecko"
		mud
			desc = "Take MUDKIP,*the water POK@MON?"
			pkmn = "mudkip"
		torch
			desc = "Take TORCHIC,*the fire POK@MON?"
			pkmn = "torchic"



obj/heads
	female
		icon='NPCs.dmi'
		icon_state="female2"
		pixel_y=32
	male
		icon='NPCs.dmi'
		icon_state="male2"
		pixel_y=32
	surf2
		icon='surf.dmi'
		icon_state="surf2"
		pixel_y=-32
	hair
		icon='hair.dmi'
		icon_state="blue"
		pixel_y=32
turf
	Water
		icon='Turfs.dmi'
		density=1
		Water1
			icon_state="water1"
		Water2
			icon_state="water2"
		Water3
			icon_state="water3"
		Water4
			icon_state="water4"
		Water5
			icon_state="water5"
	Ledges
		Ledges
			icon='Turfs.dmi'
			Ledge1
				icon_state="ledge1"
			Ledge2
				icon_state="ledge2"
			Ledge3
				icon_state="ledge3"
			Ledge4
				icon_state="ledge4"
			Ledge5
				icon_state="ledge5"
			Ledge6
				icon_state="ledge6"
			Ledge7
				icon_state="ledge7"
			Ledge8
				icon_state="ledge8"
			Ledge9
				icon_state="ledge9"
			Ledge10
				icon_state="ledge10"
		Ledges2
			icon='Turfs.dmi'
			density=1
			Ledge1
				icon_state="ledge1"
			Ledge2
				icon_state="ledge2"
			Ledge3
				icon_state="ledge3"
			Ledge4
				icon_state="ledge4"
			Ledge5
				icon_state="ledge5"
			Ledge6
				icon_state="ledge6"
			Ledge7
				icon_state="ledge7"
			Ledge8
				icon_state="ledge8"
			Ledge9
				icon_state="ledge9"
			Ledge10
				icon_state="ledge10"
	Shop
		icon='shop.dmi'
		density=1
		Shop1
			icon_state="0,0"
		Shop2
			icon_state="1,0"
		Shop3
			icon_state="2,0"
			density=0
		Shop4
			icon_state="3,0"
		Shop5
			icon_state="0,1"
		Shop6
			icon_state="1,1"
		Shop7
			icon_state="2,1"
		Shop8
			icon_state="3,1"
		Shop9
			icon_state="0,2"
		Shop10
			icon_state="1,2"
		Shop11
			icon_state="2,2"
		Shop12
			icon_state="3,2"
		Shop13
			icon_state="0,3"
			density=0
			layer=MOB_LAYER+1
		Shop14
			icon_state="1,3"
			density=0
			layer=MOB_LAYER+1
		Shop15
			icon_state="2,3"
			density=0
			layer=MOB_LAYER+1
		Shop16
			icon_state="3,3"
			density=0
			layer=MOB_LAYER+1
	Gym
		icon='gym.dmi'
		density=1
		Gym1
			icon_state="0,0"
			density=0
		Gym2
			icon_state="1,0"
			density=0
		Gym3
			icon_state="2,0"
		Gym4
			icon_state="3,0"
			density=0
		Gym5
			icon_state="4,0"
		Gym6
			icon_state="5,0"
			density=0
		Gym7
			icon_state="0,1"
		Gym8
			icon_state="1,1"
		Gym9
			icon_state="2,1"
		Gym10
			icon_state="3,1"
		Gym11
			icon_state="4,1"
		Gym12
			icon_state="5,1"
		Gym13
			icon_state="0,2"
		Gym14
			icon_state="1,2"
		Gym15
			icon_state="2,2"
		Gym16
			icon_state="3,2"
		Gym17
			icon_state="4,2"
		Gym18
			icon_state="5,2"
		Gym19
			icon_state="0,3"
		Gym20
			icon_state="1,3"
		Gym21
			icon_state="2,3"
		Gym22
			icon_state="3,3"
		Gym23
			icon_state="4,3"
		Gym24
			icon_state="5,3"
		Gym25
			icon_state="0,4"
		Gym26
			icon_state="1,4"
		Gym27
			icon_state="2,4"
		Gym28
			icon_state="3,4"
		Gym29
			icon_state="4,4"
		Gym30
			icon_state="5,4"
	Lab
		icon='lab.dmi'
		density=1
		Lab1
			icon_state="0,0"
		Lab2
			icon_state="1,0"
		Lab3
			icon_state="2,0"
		Lab4
			icon_state="3,0"
			density=0
		Lab5
			icon_state="4,0"
		Lab6
			icon_state="5,0"
		Lab7
			icon_state="6,0"
		Lab8
			icon_state="0,1"
		Lab9
			icon_state="1,1"
		Lab10
			icon_state="2,1"
		Lab11
			icon_state="3,1"
		Lab12
			icon_state="4,1"
		Lab13
			icon_state="5,1"
		Lab14
			icon_state="6,1"
		Lab15
			icon_state="0,2"
		Lab16
			icon_state="1,2"
		Lab17
			icon_state="2,2"
		Lab18
			icon_state="3,2"
		Lab19
			icon_state="4,2"
		Lab20
			icon_state="5,2"
		Lab21
			icon_state="6,2"
		Lab22
			icon_state="0,3"
		Lab23
			icon_state="1,3"
		Lab24
			icon_state="2,3"
		Lab25
			icon_state="3,3"
		Lab26
			icon_state="4,3"
		Lab27
			icon_state="5,3"
		Lab28
			icon_state="6,3"
		Lab29
			icon_state="0,4"
			density=0
			layer=MOB_LAYER+1
		Lab30
			icon_state="1,4"
			density=0
			layer=MOB_LAYER+1
		Lab31
			icon_state="2,4"
			density=0
			layer=MOB_LAYER+1
		Lab32
			icon_state="3,4"
			density=0
			layer=MOB_LAYER+1
		Lab33
			icon_state="4,4"
			density=0
			layer=MOB_LAYER+1
		Lab34
			icon_state="5,4"
			density=0
			layer=MOB_LAYER+1
		Lab35
			icon_state="6,4"
			density=0
			layer=MOB_LAYER+1
	Signs
		var/p=""
		icon='turfs.dmi'
		icon_state="sign"
		density=1
		verb/Look()
			set src in oview(1)
			usr<<"[p]"
		Sign1
			New()
				p+="Route 135/Floral Town - West \n"
				p+="Route 136 - North \n"
				p+="Route 138 - East \n"
				..()
		OakLab
			New()
				p+="Professer Oaks Lab"
	Ground
		Tiles
			icon='turfs.dmi'
			Tiles1
				icon_state="tile"
	Houses
		HouseSet1
			icon='house.dmi'
			density=1
			House1
				icon_state="0,0"
			House2
				icon_state="1,0"
				density=0
			House3
				icon_state="2,0"
			House4
				icon_state="3,0"
			House5
				icon_state="4,0"
			House6
				icon_state="0,1"
			House7
				icon_state="1,1"
			House8
				icon_state="2,1"
			House9
				icon_state="3,1"
			House10
				icon_state="4,1"
			House11
				icon_state="0,2"
			House12
				icon_state="1,2"
			House13
				icon_state="2,2"
			House14
				icon_state="3,2"
			House15
				icon_state="4,2"
			House16
				icon_state="0,3"
				density=0
				layer=MOB_LAYER+1
			House17
				icon_state="1,3"
				density=0
				layer=MOB_LAYER+1
			House18
				icon_state="2,3"
				density=0
				layer=MOB_LAYER+1
			House19
				icon_state="3,3"
				density=0
				layer=MOB_LAYER+1
			House20
				icon_state="4,3"
				density=0
				layer=MOB_LAYER+1
	Misc
		icon='turfs.dmi'
		Poles
			icon_state="poles"
			density=1
		Sand
			icon_state="sand"

		OakScreen
			icon='oakscreen.png'
			layer=MOB_LAYER+10
			density=1
		Pokemon_Center
			icon='pokemoncenter1.PNG'
		Route1
			icon='frroute1.png'
		Route2
			icon='frroute2.png'
		Pokemon_Center2
			icon='pokemoncenter2.PNG'
		Shop
			icon='shoproom.png'
		Pallet
			icon='frpallet.png'
		Pewter
			icon='frpewter.png'
		Viridian
			icon='frvirid.png'
		Void
			density=1
		Oaks_Lab
			icon='oaklab.png'
	Pokemon_Center
		icon='pokemoncenter.dmi'
		density=1
		PC1
			icon_state="0,0"
		PC2
			icon_state="1,0"
		PC3
			icon_state="2,0"
			density=0
		PC4
			icon_state="3,0"
		PC5
			icon_state="4,0"
		PC6
			icon_state="5,0"
		PC7
			icon_state="0,1"
		PC8
			icon_state="1,1"
		PC9
			icon_state="2,1"
		PC10
			icon_state="3,1"
		PC11
			icon_state="4,1"
		PC12
			icon_state="5,1"
		PC13
			icon_state="0,2"
		PC14
			icon_state="1,2"
		PC15
			icon_state="2,2"
		PC16
			icon_state="3,2"
		PC17
			icon_state="4,2"
		PC18
			icon_state="5,2"
		PC19
			icon_state="0,3"
		PC20
			icon_state="1,3"
		PC21
			icon_state="2,3"
		PC22
			icon_state="3,3"
		PC23
			icon_state="4,3"
		PC24
			icon_state="5,3"
		PC25
			icon_state="0,4"
			density=0
			layer=MOB_LAYER+1
		PC26
			icon_state="1,4"
			density=0
			layer=MOB_LAYER+1
		PC27
			icon_state="2,4"
			density=0
			layer=MOB_LAYER+1
		PC28
			icon_state="3,4"
			density=0
			layer=MOB_LAYER+1
		PC29
			icon_state="4,4"
			density=0
			layer=MOB_LAYER+1
		PC30
			icon_state="5,4"
	Caves
		icon='Turfs.dmi'
		density=1
		Cavedoor
			icon_state="cavedoor"
			density=0
		Cave1
			icon_state="cave1"
		Cave2
			icon_state="cave2"
		Cave3
			icon_state="cave3"
		Cave4
			icon_state="cave4"
		Cave5
			icon_state="cave5"
		Cave6
			icon_state="cave6"
		Cave7
			icon_state="cave7"
			density=0
		Cave8
			icon_state="cave8"
		Cave9
			icon_state="cave9"
		Cave10
			icon_state="cave10"
		Cave11
			icon_state="cave11"
		Cave12
			icon_state="cave12"
		Cave13
			icon_state="cave13"
		Cave14
			icon_state="cave14"
		Cave15
			icon_state="cave15"
		Cave16
			icon_state="cave16"
		Cave17
			icon_state="cave17"
		Ground
			icon_state="ground"
			density=0
		rock
			icon_state="rock"
	NewIcons
		icon = 'Turfs.dmi'
		tree1
			icon_state="tree1"
		tree2
			icon_state="tree2"
		tree3
			icon_state="tree3"
		tree4
			icon_state="tree4"
		tree5
			icon_state="tree5"
		tree6
			icon_state="tree6"
		tree7
			icon_state="tree7"
		tree8
			icon_state="tree8"
		tree9
			icon_state="tree9"
		bridge3
			icon_state="bridge3"
		bridge4
			icon_state="bridge4"
		bridge5
			icon_state="bridge5"
		bridge6
			icon_state="bridge6"
		bridge1
			icon_state="bridge1"
		bridge2
			icon_state="bridge2"
		gymsign
			icon_state="gymsign"
		gymsign2
			icon_state="gymsign2"
		leftstreetcorner
			icon_state="leftstreetcorner"
		rightstreetcorner
			icon_state="rightstreetcorner"
		toprightstreecorner
			icon_state="toprightstreecorner"
		topleftstreetcorner
			icon_state="topleftstreetcorner"
		leftside
			icon_state="leftside"
		rightside
			icon_state="rightside"
		bottom1side
			icon_state="bottom"
		topside
			icon_state="top"
		middle
			icon_state="middle"

	CareCenter
		icon='pokemoncarecenter.dmi'
		Care1
			icon_state="1"
		Care2
			icon_state="2"
		Care3
			icon_state="3"
		Care4
			icon_state="4"
		Care5
			icon_state="5"
		Care6
			icon_state="6"
		Care7
			icon_state="7"
		Care8
			icon_state="8"
		Care9
			icon_state="9"
		Care10
			icon_state="10"
		Care11
			icon_state="11"
		Care12
			icon_state="12"
		Care13
			icon_state="13"
		Care14
			icon_state="14"
		Care15
			icon_state="15"
		Care16
			icon_state="16"
		Care17
			icon_state="17"
		Care18
			icon_state="18"
		Care19
			icon_state="19"
		Care20
			icon_state="20"
		Care21
			icon_state="21"
		Care22
			icon_state="22"
		Care23
			icon_state="23"
		Care24
			icon_state="24"
		Care25
			icon_state="25"
		Care26
			icon_state="26"
		Care27
			icon_state="27"
		Care28
			icon_state="28"
		Care29
			icon_state="29"
		Care30
			icon_state="30"
		Care31
			icon_state="31"
		Care32
			icon_state="32"
		Care33
			icon_state="33"
		Care34
			icon_state="34"
		Care35
			icon_state="35"
	cabin
		icon='cabinhouse.dmi'
		cabin0_0
			icon_state="0,0"
		cabin1_0
			icon_state="1,0"
		cabin2_0
			icon_state="2,0"
		cabin3_0
			icon_state="3,0"
		cabin4_0
			icon_state="4,0"
		cabin0_1
			icon_state="0,1"
		cabin1_1
			icon_state="1,1"
		cabin2_1
			icon_state="2,1"
		cabin3_1
			icon_state="3,1"
		cabin4_1
			icon_state="4,1"
		cabin0_2
			icon_state="0,2"
		cabin1_2
			icon_state="1,2"
		cabin2_2
			icon_state="2,2"
		cabin3_2
			icon_state="3,2"
		cabin4_2
			icon_state="4,2"
		cabin0_3
			icon_state="0,3"
		cabin1_3
			icon_state="1,3"
		cabin2_3
			icon_state="2,3"
		cabin3_3
			icon_state="3,3"
		cabin4_3
			icon_state="4,3"

	ChinaHouse1
		icon='china house.dmi'
		Chinahouse0_0
			icon_state="0,0"
		Chinahouse1_0
			icon_state="1,0"
		Chinahouse2_0
			icon_state="2,0"
		Chinahouse3_0
			icon_state="3,0"
		Chinahouse4_0
			icon_state="4,0"
		Chinahouse5_0
			icon_state="5,0"
		Chinahouse6_0
			icon_state="6,0"
		Chinahouse0_1
			icon_state="0,1"
		Chinahouse1_1
			icon_state="1,1"
		Chinahouse2_1
			icon_state="2,1"
		Chinahouse3_1
			icon_state="3,1"
		Chinahouse4_1
			icon_state="4,1"
		Chinahouse5_1
			icon_state="5,1"
		Chinahouse6_1
			icon_state="6,1"
		Chinahouse0_2
			icon_state="0,2"
		Chinahouse1_2
			icon_state="1,2"
		Chinahouse2_2
			icon_state="2,2"
		Chinahouse3_2
			icon_state="3,2"
		Chinahouse4_2
			icon_state="4,2"
		Chinahouse5_2
			icon_state="5,2"
		Chinahouse6_2
			icon_state="6,2"
		Chinahouse0_3
			icon_state="0,3"
		Chinahouse1_3
			icon_state="1,3"
		Chinahouse2_3
			icon_state="2,3"
		Chinahouse3_3
			icon_state="3,3"
		Chinahouse4_3
			icon_state="4,3"
		Chinahouse5_3
			icon_state="5,3"
		Chinahouse6_3
			icon_state="6,3"
		Chinahouse0_4
			icon_state="0,4"
		Chinahouse1_4
			icon_state="1,4"
		Chinahouse2_4
			icon_state="2,4"
		Chinahouse3_4
			icon_state="3,4"
		Chinahouse4_4
			icon_state="4,4"
		Chinahouse5_4
			icon_state="5,4"
		Chinahouse6_4
			icon_state="6,4"
		Chinahouse0_5
			icon_state="0,5"
		Chinahouse1_5
			icon_state="1,5"
		Chinahouse2_5
			icon_state="2,5"
		Chinahouse3_5
			icon_state="3,5"
		Chinahouse4_5
			icon_state="4,5"
		Chinahouse5_5
			icon_state="5,5"
		Chinahouse6_5
			icon_state="6,5"
		Chinahouse0_6
			icon_state="0,6"
		Chinahouse1_6
			icon_state="1,6"
		Chinahouse2_6
			icon_state="2,6"
		Chinahouse3_6
			icon_state="3,6"
		Chinahouse4_6
			icon_state="4,6"
		Chinahouse5_6
			icon_state="5,6"
		Chinahouse6_6
			icon_state="6,6"
		Chinahouse0_7
			icon_state="0,7"
		Chinahouse1_7
			icon_state="1,7"
		Chinahouse2_7
			icon_state="2,7"
		Chinahouse3_7
			icon_state="3,7"
		Chinahouse4_7
			icon_state="4,7"
		Chinahouse5_7
			icon_state="5,7"
		Chinahouse6_7
			icon_state="6,7"
		Chinahouse0_8
			icon_state="0,8"
		Chinahouse1_8
			icon_state="1,8"
		Chinahouse2_8
			icon_state="2,8"
		Chinahouse3_8
			icon_state="3,8"
		Chinahouse4_8
			icon_state="4,8"
		Chinahouse5_8
			icon_state="5,8"
		Chinahouse6_8
			icon_state="6,8"
		Chinahouse0_9
			icon_state="0,9"
		Chinahouse1_9
			icon_state="1,9"
		Chinahouse2_9
			icon_state="2,9"
		Chinahouse3_9
			icon_state="3,9"
		Chinahouse4_9
			icon_state="4,9"
		Chinahouse5_9
			icon_state="5,9"
		Chinahouse6_9
			icon_state="6,9"
		Chinahouse0_10
			icon_state="0,10"
		Chinahouse1_10
			icon_state="1,10"
		Chinahouse2_10
			icon_state="2,10"
		Chinahouse3_10
			icon_state="3,10"
		Chinahouse4_10
			icon_state="4,10"
		Chinahouse5_10
			icon_state="5,10"
		Chinahouse6_10
			icon_state="6,10"
		Chinahouse0_11
			icon_state="0,11"
		Chinahouse1_11
			icon_state="1,11"
		Chinahouse2_11
			icon_state="2,11"
		Chinahouse3_11
			icon_state="3,11"
		Chinahouse4_11
			icon_state="4,11"
		Chinahouse5_11
			icon_state="5,11"
		Chinahouse6_11
			icon_state="6,11"

	ChinaHouse2
		icon='china house2.dmi'
		China2house0_0
			icon_state="0,0"
		China2house1_0
			icon_state="1,0"
		China2house2_0
			icon_state="2,0"
		China2house3_0
			icon_state="3,0"
		China2house4_0
			icon_state="4,0"
		China2house0_1
			icon_state="0,1"
		China2house1_1
			icon_state="1,1"
		China2house2_1
			icon_state="2,1"
		China2house3_1
			icon_state="3,1"
		China2house4_1
			icon_state="4,1"
		China2house0_2
			icon_state="0,2"
		China2house1_2
			icon_state="1,2"
		China2house2_2
			icon_state="2,2"
		China2house3_2
			icon_state="3,2"
		China2house4_2
			icon_state="4,2"
		China2house0_3
			icon_state="0,3"
			layer=MOB_LAYER+1
		China2house1_3
			icon_state="1,3"
			layer=MOB_LAYER+1
		China2house2_3
			icon_state="2,3"
			layer=MOB_LAYER+1
		China2house3_3
			icon_state="3,3"
			layer=MOB_LAYER+1
		China2house4_3
			icon_state="4,3"
			layer=MOB_LAYER+1


	ChinaHouse3
		icon='china house3.dmi'
		China3house0_0
			icon_state="0,0"
		China3house1_0
			icon_state="1,0"
		China3house2_0
			icon_state="2,0"
		China3house3_0
			icon_state="3,0"
		China3house4_0
			icon_state="4,0"
		China3house0_1
			icon_state="0,1"
		China3house1_1
			icon_state="1,1"
		China3house2_1
			icon_state="2,1"
		China3house3_1
			icon_state="3,1"
		China3house4_1
			icon_state="4,1"
		China3house0_2
			icon_state="0,2"
		China3house1_2
			icon_state="1,2"
		China3house2_2
			icon_state="2,2"
		China3house3_2
			icon_state="3,2"
		China3house4_2
			icon_state="4,2"
		China3house0_3
			icon_state="0,3"
			layer=MOB_LAYER+1
		China3house1_3
			icon_state="1,3"
			layer=MOB_LAYER+1
		China3house2_3
			icon_state="2,3"
			layer=MOB_LAYER+1
		China3house3_3
			icon_state="3,3"
			layer=MOB_LAYER+1
		China3house4_3
			icon_state="4,3"
			layer=MOB_LAYER+1


	ChinaBell
		icon='china bell.dmi'
		ChinaBell0_0
			icon_state="0,0"
		ChinaBell1_0
			icon_state="1,0"
		ChinaBell2_0
			icon_state="2,0"
		ChinaBell3_0
			icon_state="3,0"
		ChinaBell0_1
			icon_state="0,1"
		ChinaBell1_1
			icon_state="1,1"
		ChinaBell2_1
			icon_state="2,1"
		ChinaBell3_1
			icon_state="3,1"
		ChinaBell4_1
			icon_state="4,1"
		ChinaBell0_2
			icon_state="0,2"
		ChinaBell1_2
			icon_state="1,2"
		ChinaBell2_2
			icon_state="2,2"
		ChinaBell3_2
			icon_state="3,2"
		ChinaBell0_3
			icon_state="0,3"
		ChinaBell1_3
			icon_state="1,3"
		ChinaBell2_3
			icon_state="2,3"
		ChinaBell3_3
			icon_state="3,3"
		ChinaBell0_4
			icon_state="0,4"
		ChinaBell1_4
			icon_state="1,4"
		ChinaBell2_4
			icon_state="2,4"
		ChinaBell3_4
			icon_state="3,4"


	ChinaStand
		icon='china stand.dmi'
		ChinaStand0_0
			icon_state="0,0"
		ChinaStand1_0
			icon_state="1,0"
		ChinaStand5_0
			icon_state="5,0"
		ChinaStand6_0
			icon_state="6,0"
		ChinaStand7_0
			icon_state="7,0"
		ChinaStand8_0
			icon_state="8,0"
		ChinaStand0_1
			icon_state="0,1"
		ChinaStand1_1
			icon_state="1,1"
		ChinaStand5_1
			icon_state="5,1"
		ChinaStand6_1
			icon_state="6,1"
		ChinaStand7_1
			icon_state="7,1"
		ChinaStand8_1
			icon_state="8,1"
		ChinaStand0_2
			icon_state="0,2"
		ChinaStand1_2
			icon_state="1,2"
		ChinaStand2_2
			icon_state="2,2"
			layer=MOB_LAYER+2
		ChinaStand3_2
			icon_state="3,2"
			layer=MOB_LAYER+2
		ChinaStand4_2
			icon_state="4,2"
			layer=MOB_LAYER+2
		ChinaStand5_2
			icon_state="5,2"
		ChinaStand6_2
			icon_state="6,2"
		ChinaStand7_2
			icon_state="7,2"
		ChinaStand8_2
			icon_state="8,2"
		ChinaStand1_3
			icon_state="1,3"
		ChinaStand2_3
			icon_state="2,3"
			layer=MOB_LAYER+2
		ChinaStand3_3
			icon_state="3,3"
			layer=MOB_LAYER+2
		ChinaStand4_3
			icon_state="4,3"
			layer=MOB_LAYER+2
		ChinaStand5_3
			icon_state="5,3"
		ChinaStand1_4
			icon_state="1,4"
			layer=MOB_LAYER+2
		ChinaStand2_4
			icon_state="2,4"
			layer=MOB_LAYER+2
		ChinaStand3_4
			icon_state="3,4"
			layer=MOB_LAYER+2
		ChinaStand4_4
			icon_state="4,4"
			layer=MOB_LAYER+2
		ChinaStand5_4
			icon_state="5,4"
			layer=MOB_LAYER+2



turf
	Ice_Cave
		icon='Ice Mountain.dmi'
		density=1
		_1/icon_state ="ice1"
		_2/icon_state ="ice2"
		_3/icon_state ="ice3"
		_4/icon_state ="ice4"
		_5/icon_state ="ice5"
		_6/icon_state ="ice6"
		_7/icon_state ="ice7"
		_9/icon_state ="ice9"
		_10/icon_state ="ice10"
		_11/icon_state ="ice11"
		_12/icon_state ="ice12"
		_13/icon_state ="rock"
		_14/icon_state ="ledge1"
		_15/icon_state ="ledge2"
		_16/icon_state ="ledge3"
		Door{icon_state ="icecave";density=1}
		floor
			icon_state = "ice8"
			density=0
	Ice
		icon='Outdoor Tiles.dmi'
		icon_state="ice"
		Entered(mob/Player/M)
			if(ismob(M)&&M.client)
				M.Paused=1
				while(1)
					var/atom/T=get_step(M,M.dir)
					if(T.density){M.Paused=0;return ..()}
					else
						if(M.dir==NORTH)M.loc=locate(M.x,M.y+1,M.z)
						if(M.dir==SOUTH)M.loc=locate(M.x,M.y-1,M.z)
						if(M.dir==EAST)M.loc=locate(M.x+1,M.y,M.z)
						if(M.dir==WEST)M.loc=locate(M.x-1,M.y,M.z)
					sleep(10)
	Misc_Images
		Center
			icon='Press Center.dmi'
			_1{icon_state="1"}
			_2{icon_state="2"}
			_3{icon_state="3"}
			_4{icon_state="4"}
			_5{icon_state="5"}
			_6{icon_state="6"}
			_7{icon_state="7"}



area/enterwater
	Entered(mob/player/O)
		usr.icon = 'surf.dmi'
		usr.icon_state = "Surf1"
		usr.overlays = 0
		usr.overlays+=new/obj/heads/hair
		usr.overlays+=new/obj/heads/surf2

area/leavewater
	Entered(mob/player/O)
		usr.icon='NPCs.dmi'
		usr.icon_state="male"
		usr.overlays = 0
		usr.overlays+=new/obj/heads/male

area/NoPokemon
	Entered()
		if(!usr.ownpoke)
			usr<<"<B><font color=red>You don't have a Pokemon! Go back, and talk to Professer Oak to get one!"
			usr.loc=locate(usr.x-1,usr.y,usr.z)

turf
	newtree
		Trees
			icon='Outdoor Tiles.dmi'
			density=1
			b_tree1/icon_state="b_tree1"
			b_tree2/icon_state="b_tree2"
			m_tree1_a/icon_state="m_tree1_a"
			m_tree2_a/icon_state="m_tree2_a"
			m_tree1_b/icon_state="m_tree1_b"
			m_tree2_b/icon_state="m_tree2_b"
			t_tree1_a{icon_state="t_tree1_a";density=0;layer=MOB_LAYER+2}
			t_tree2_a{icon_state="t_tree2_a";density=0;layer=MOB_LAYER+2}
			t_tree1_b/icon_state="t_tree1_b"
			t_tree2_b/icon_state="t_tree2_b"

turf
	PalletTown
		icon='Pallet Town.dmi'
		Pallet0_0/icon_state = "0,0"
		Pallet1_0/icon_state = "1,0"
		Pallet2_0/icon_state = "2,0"
		Pallet3_0/icon_state = "3,0"
		Pallet4_0/icon_state = "4,0"
		Pallet5_0/icon_state = "5,0"
		Pallet6_0/icon_state = "6,0"
		Pallet7_0/icon_state = "7,0"
		Pallet8_0/icon_state = "8,0"
		Pallet9_0/icon_state = "9,0"
		Pallet10_0/icon_state = "10,0"
		Pallet11_0/icon_state = "11,0"
		Pallet12_0/icon_state = "12,0"
		Pallet13_0/icon_state = "13,0"
		Pallet14_0/icon_state = "14,0"
		Pallet15_0/icon_state = "15,0"
		Pallet16_0/icon_state = "16,0"
		Pallet17_0/icon_state = "17,0"
		Pallet18_0/icon_state = "18,0"
		Pallet19_0/icon_state = "19,0"
		Pallet20_0/icon_state = "20,0"
		Pallet21_0/icon_state = "21,0"
		Pallet22_0/icon_state = "22,0"
		Pallet23_0/icon_state = "23,0"
		Pallet0_1/icon_state = "0,1"
		Pallet1_1/icon_state = "1,1"
		Pallet2_1/icon_state = "2,1"
		Pallet3_1/icon_state = "3,1"
		Pallet4_1/icon_state = "4,1"
		Pallet5_1/icon_state = "5,1"
		Pallet6_1/icon_state = "6,1"
		Pallet7_1/icon_state = "7,1"
		Pallet8_1/icon_state = "8,1"
		Pallet9_1/icon_state = "9,1"
		Pallet10_1/icon_state = "10,1"
		Pallet11_1/icon_state = "11,1"
		Pallet12_1/icon_state = "12,1"
		Pallet13_1/icon_state = "13,1"
		Pallet14_1/icon_state = "14,1"
		Pallet15_1/icon_state = "15,1"
		Pallet16_1/icon_state = "16,1"
		Pallet17_1/icon_state = "17,1"
		Pallet18_1/icon_state = "18,1"
		Pallet19_1/icon_state = "19,1"
		Pallet20_1/icon_state = "20,1"
		Pallet21_1/icon_state = "21,1"
		Pallet22_1/icon_state = "22,1"
		Pallet23_1/icon_state = "23,1"
		Pallet0_2/icon_state = "0,2"
		Pallet1_2/icon_state = "1,2"
		Pallet2_2/icon_state = "2,2"
		Pallet3_2/icon_state = "3,2"
		Pallet4_2/icon_state = "4,2"
		Pallet5_2/icon_state = "5,2"
		Pallet6_2/icon_state = "6,2"
		Pallet7_2/icon_state = "7,2"
		Pallet8_2/icon_state = "8,2"
		Pallet9_2/icon_state = "9,2"
		Pallet10_2/icon_state = "10,2"
		Pallet11_2/icon_state = "11,2"
		Pallet12_2/icon_state = "12,2"
		Pallet13_2/icon_state = "13,2"
		Pallet14_2/icon_state = "14,2"
		Pallet15_2/icon_state = "15,2"
		Pallet16_2/icon_state = "16,2"
		Pallet17_2/icon_state = "17,2"
		Pallet18_2/icon_state = "18,2"
		Pallet19_2/icon_state = "19,2"
		Pallet20_2/icon_state = "20,2"
		Pallet21_2/icon_state = "21,2"
		Pallet22_2/icon_state = "22,2"
		Pallet23_2/icon_state = "23,2"
		Pallet0_3/icon_state = "0,3"
		Pallet1_3/icon_state = "1,3"
		Pallet2_3/icon_state = "2,3"
		Pallet3_3/icon_state = "3,3"
		Pallet4_3/icon_state = "4,3"
		Pallet5_3/icon_state = "5,3"
		Pallet6_3/icon_state = "6,3"
		Pallet7_3/icon_state = "7,3"
		Pallet8_3/icon_state = "8,3"
		Pallet9_3/icon_state = "9,3"
		Pallet10_3/icon_state = "10,3"
		Pallet11_3/icon_state = "11,3"
		Pallet12_3/icon_state = "12,3"
		Pallet13_3/icon_state = "13,3"
		Pallet14_3/icon_state = "14,3"
		Pallet15_3/icon_state = "15,3"
		Pallet16_3/icon_state = "16,3"
		Pallet17_3/icon_state = "17,3"
		Pallet18_3/icon_state = "18,3"
		Pallet19_3/icon_state = "19,3"
		Pallet20_3/icon_state = "20,3"
		Pallet21_3/icon_state = "21,3"
		Pallet22_3/icon_state = "22,3"
		Pallet23_3/icon_state = "23,3"
		Pallet0_4/icon_state = "0,4"
		Pallet1_4/icon_state = "1,4"
		Pallet2_4/icon_state = "2,4"
		Pallet3_4/icon_state = "3,4"
		Pallet4_4/icon_state = "4,4"
		Pallet5_4/icon_state = "5,4"
		Pallet6_4/icon_state = "6,4"
		Pallet7_4/icon_state = "7,4"
		Pallet8_4/icon_state = "8,4"
		Pallet9_4/icon_state = "9,4"
		Pallet10_4/icon_state = "10,4"
		Pallet11_4/icon_state = "11,4"
		Pallet12_4/icon_state = "12,4"
		Pallet13_4/icon_state = "13,4"
		Pallet14_4/icon_state = "14,4"
		Pallet15_4/icon_state = "15,4"
		Pallet16_4/icon_state = "16,4"
		Pallet17_4/icon_state = "17,4"
		Pallet18_4/icon_state = "18,4"
		Pallet19_4/icon_state = "19,4"
		Pallet20_4/icon_state = "20,4"
		Pallet21_4/icon_state = "21,4"
		Pallet22_4/icon_state = "22,4"
		Pallet23_4/icon_state = "23,4"
		Pallet0_5/icon_state = "0,5"
		Pallet1_5/icon_state = "1,5"
		Pallet2_5/icon_state = "2,5"
		Pallet3_5/icon_state = "3,5"
		Pallet4_5/icon_state = "4,5"
		Pallet5_5/icon_state = "5,5"
		Pallet6_5/icon_state = "6,5"
		Pallet7_5/icon_state = "7,5"
		Pallet8_5/icon_state = "8,5"
		Pallet9_5/icon_state = "9,5"
		Pallet10_5/icon_state = "10,5"
		Pallet11_5/icon_state = "11,5"
		Pallet12_5/icon_state = "12,5"
		Pallet13_5/icon_state = "13,5"
		Pallet14_5/icon_state = "14,5"
		Pallet15_5/icon_state = "15,5"
		Pallet16_5/icon_state = "16,5"
		Pallet17_5/icon_state = "17,5"
		Pallet18_5/icon_state = "18,5"
		Pallet19_5/icon_state = "19,5"
		Pallet20_5/icon_state = "20,5"
		Pallet21_5/icon_state = "21,5"
		Pallet22_5/icon_state = "22,5"
		Pallet23_5/icon_state = "23,5"
		Pallet0_6/icon_state = "0,6"
		Pallet1_6/icon_state = "1,6"
		Pallet2_6/icon_state = "2,6"
		Pallet3_6/icon_state = "3,6"
		Pallet4_6/icon_state = "4,6"
		Pallet5_6/icon_state = "5,6"
		Pallet6_6/icon_state = "6,6"
		Pallet7_6/icon_state = "7,6"
		Pallet8_6/icon_state = "8,6"
		Pallet9_6/icon_state = "9,6"
		Pallet10_6/icon_state = "10,6"
		Pallet11_6/icon_state = "11,6"
		Pallet12_6/icon_state = "12,6"
		Pallet13_6/icon_state = "13,6"
		Pallet14_6/icon_state = "14,6"
		Pallet15_6/icon_state = "15,6"
		Pallet16_6/icon_state = "16,6"
		Pallet17_6/icon_state = "17,6"
		Pallet18_6/icon_state = "18,6"
		Pallet19_6/icon_state = "19,6"
		Pallet20_6/icon_state = "20,6"
		Pallet21_6/icon_state = "21,6"
		Pallet22_6/icon_state = "22,6"
		Pallet23_6/icon_state = "23,6"
		Pallet0_7/icon_state = "0,7"
		Pallet1_7/icon_state = "1,7"
		Pallet2_7/icon_state = "2,7"
		Pallet3_7/icon_state = "3,7"
		Pallet4_7/icon_state = "4,7"
		Pallet5_7/icon_state = "5,7"
		Pallet6_7/icon_state = "6,7"
		Pallet7_7/icon_state = "7,7"
		Pallet8_7/icon_state = "8,7"
		Pallet9_7/icon_state = "9,7"
		Pallet10_7/icon_state = "10,7"
		Pallet11_7/icon_state = "11,7"
		Pallet12_7/icon_state = "12,7"
		Pallet13_7/icon_state = "13,7"
		Pallet14_7/icon_state = "14,7"
		Pallet15_7/icon_state = "15,7"
		Pallet16_7/icon_state = "16,7"
		Pallet17_7/icon_state = "17,7"
		Pallet18_7/icon_state = "18,7"
		Pallet19_7/icon_state = "19,7"
		Pallet20_7/icon_state = "20,7"
		Pallet21_7/icon_state = "21,7"
		Pallet22_7/icon_state = "22,7"
		Pallet23_7/icon_state = "23,7"
		Pallet0_8/icon_state = "0,8"
		Pallet1_8/icon_state = "1,8"
		Pallet2_8/icon_state = "2,8"
		Pallet3_8/icon_state = "3,8"
		Pallet4_8/icon_state = "4,8"
		Pallet5_8/icon_state = "5,8"
		Pallet6_8/icon_state = "6,8"
		Pallet7_8/icon_state = "7,8"
		Pallet8_8/icon_state = "8,8"
		Pallet9_8/icon_state = "9,8"
		Pallet10_8/icon_state = "10,8"
		Pallet11_8/icon_state = "11,8"
		Pallet12_8/icon_state = "12,8"
		Pallet13_8/icon_state = "13,8"
		Pallet14_8/icon_state = "14,8"
		Pallet15_8/icon_state = "15,8"
		Pallet16_8/icon_state = "16,8"
		Pallet17_8/icon_state = "17,8"
		Pallet18_8/icon_state = "18,8"
		Pallet19_8/icon_state = "19,8"
		Pallet20_8/icon_state = "20,8"
		Pallet21_8/icon_state = "21,8"
		Pallet22_8/icon_state = "22,8"
		Pallet23_8/icon_state = "23,8"
		Pallet0_9/icon_state = "0,9"
		Pallet1_9/icon_state = "1,9"
		Pallet2_9/icon_state = "2,9"
		Pallet3_9/icon_state = "3,9"
		Pallet4_9/icon_state = "4,9"
		Pallet5_9/icon_state = "5,9"
		Pallet6_9/icon_state = "6,9"
		Pallet7_9/icon_state = "7,9"
		Pallet8_9/icon_state = "8,9"
		Pallet9_9/icon_state = "9,9"
		Pallet10_9/icon_state = "10,9"
		Pallet11_9/icon_state = "11,9"
		Pallet12_9/icon_state = "12,9"
		Pallet13_9/icon_state = "13,9"
		Pallet14_9/icon_state = "14,9"
		Pallet15_9/icon_state = "15,9"
		Pallet16_9/icon_state = "16,9"
		Pallet17_9/icon_state = "17,9"
		Pallet18_9/icon_state = "18,9"
		Pallet19_9/icon_state = "19,9"
		Pallet20_9/icon_state = "20,9"
		Pallet21_9/icon_state = "21,9"
		Pallet22_9/icon_state = "22,9"
		Pallet23_9/icon_state = "23,9"
		Pallet0_10/icon_state = "0,10"
		Pallet1_10/icon_state = "1,10"
		Pallet2_10/icon_state = "2,10"
		Pallet3_10/icon_state = "3,10"
		Pallet4_10/icon_state = "4,10"
		Pallet5_10/icon_state = "5,10"
		Pallet6_10/icon_state = "6,10"
		Pallet7_10/icon_state = "7,10"
		Pallet8_10/icon_state = "8,10"
		Pallet9_10/icon_state = "9,10"
		Pallet10_10/icon_state = "10,10"
		Pallet11_10/icon_state = "11,10"
		Pallet12_10/icon_state = "12,10"
		Pallet13_10/icon_state = "13,10"
		Pallet14_10/icon_state = "14,10"
		Pallet15_10/icon_state = "15,10"
		Pallet16_10/icon_state = "16,10"
		Pallet17_10/icon_state = "17,10"
		Pallet18_10/icon_state = "18,10"
		Pallet19_10/icon_state = "19,10"
		Pallet20_10/icon_state = "20,10"
		Pallet21_10/icon_state = "21,10"
		Pallet22_10/icon_state = "22,10"
		Pallet23_10/icon_state = "23,10"
		Pallet0_11/icon_state = "0,11"
		Pallet1_11/icon_state = "1,11"
		Pallet2_11/icon_state = "2,11"
		Pallet3_11/icon_state = "3,11"
		Pallet4_11/icon_state = "4,11"
		Pallet5_11/icon_state = "5,11"
		Pallet6_11/icon_state = "6,11"
		Pallet7_11/icon_state = "7,11"
		Pallet8_11/icon_state = "8,11"
		Pallet9_11/icon_state = "9,11"
		Pallet10_11/icon_state = "10,11"
		Pallet11_11/icon_state = "11,11"
		Pallet12_11/icon_state = "12,11"
		Pallet13_11/icon_state = "13,11"
		Pallet14_11/icon_state = "14,11"
		Pallet15_11/icon_state = "15,11"
		Pallet16_11/icon_state = "16,11"
		Pallet17_11/icon_state = "17,11"
		Pallet18_11/icon_state = "18,11"
		Pallet19_11/icon_state = "19,11"
		Pallet20_11/icon_state = "20,11"
		Pallet21_11/icon_state = "21,11"
		Pallet22_11/icon_state = "22,11"
		Pallet23_11/icon_state = "23,11"
		Pallet0_12/icon_state = "0,12"
		Pallet1_12/icon_state = "1,12"
		Pallet2_12/icon_state = "2,12"
		Pallet3_12/icon_state = "3,12"
		Pallet4_12/icon_state = "4,12"
		Pallet5_12/icon_state = "5,12"
		Pallet6_12/icon_state = "6,12"
		Pallet7_12/icon_state = "7,12"
		Pallet8_12/icon_state = "8,12"
		Pallet9_12/icon_state = "9,12"
		Pallet10_12/icon_state = "10,12"
		Pallet11_12/icon_state = "11,12"
		Pallet12_12/icon_state = "12,12"
		Pallet13_12/icon_state = "13,12"
		Pallet14_12/icon_state = "14,12"
		Pallet15_12/icon_state = "15,12"
		Pallet16_12/icon_state = "16,12"
		Pallet17_12/icon_state = "17,12"
		Pallet18_12/icon_state = "18,12"
		Pallet19_12/icon_state = "19,12"
		Pallet20_12/icon_state = "20,12"
		Pallet21_12/icon_state = "21,12"
		Pallet22_12/icon_state = "22,12"
		Pallet23_12/icon_state = "23,12"
		Pallet0_13/icon_state = "0,13"
		Pallet1_13/icon_state = "1,13"
		Pallet2_13/icon_state = "2,13"
		Pallet3_13/icon_state = "3,13"
		Pallet4_13/icon_state = "4,13"
		Pallet5_13/icon_state = "5,13"
		Pallet6_13/icon_state = "6,13"
		Pallet7_13/icon_state = "7,13"
		Pallet8_13/icon_state = "8,13"
		Pallet9_13/icon_state = "9,13"
		Pallet10_13/icon_state = "10,13"
		Pallet11_13/icon_state = "11,13"
		Pallet12_13/icon_state = "12,13"
		Pallet13_13/icon_state = "13,13"
		Pallet14_13/icon_state = "14,13"
		Pallet15_13/icon_state = "15,13"
		Pallet16_13/icon_state = "16,13"
		Pallet17_13/icon_state = "17,13"
		Pallet18_13/icon_state = "18,13"
		Pallet19_13/icon_state = "19,13"
		Pallet20_13/icon_state = "20,13"
		Pallet21_13/icon_state = "21,13"
		Pallet22_13/icon_state = "22,13"
		Pallet23_13/icon_state = "23,13"
		Pallet0_14/icon_state = "0,14"
		Pallet1_14/icon_state = "1,14"
		Pallet2_14/icon_state = "2,14"
		Pallet3_14/icon_state = "3,14"
		Pallet4_14/icon_state = "4,14"
		Pallet5_14/icon_state = "5,14"
		Pallet6_14/icon_state = "6,14"
		Pallet7_14/icon_state = "7,14"
		Pallet8_14/icon_state = "8,14"
		Pallet9_14/icon_state = "9,14"
		Pallet10_14/icon_state = "10,14"
		Pallet11_14/icon_state = "11,14"
		Pallet12_14/icon_state = "12,14"
		Pallet13_14/icon_state = "13,14"
		Pallet14_14/icon_state = "14,14"
		Pallet15_14/icon_state = "15,14"
		Pallet16_14/icon_state = "16,14"
		Pallet17_14/icon_state = "17,14"
		Pallet18_14/icon_state = "18,14"
		Pallet19_14/icon_state = "19,14"
		Pallet20_14/icon_state = "20,14"
		Pallet21_14/icon_state = "21,14"
		Pallet22_14/icon_state = "22,14"
		Pallet23_14/icon_state = "23,14"
		Pallet0_15/icon_state = "0,15"
		Pallet1_15/icon_state = "1,15"
		Pallet2_15/icon_state = "2,15"
		Pallet3_15/icon_state = "3,15"
		Pallet4_15/icon_state = "4,15"
		Pallet5_15/icon_state = "5,15"
		Pallet6_15/icon_state = "6,15"
		Pallet7_15/icon_state = "7,15"
		Pallet8_15/icon_state = "8,15"
		Pallet9_15/icon_state = "9,15"
		Pallet10_15/icon_state = "10,15"
		Pallet11_15/icon_state = "11,15"
		Pallet12_15/icon_state = "12,15"
		Pallet13_15/icon_state = "13,15"
		Pallet14_15/icon_state = "14,15"
		Pallet15_15/icon_state = "15,15"
		Pallet16_15/icon_state = "16,15"
		Pallet17_15/icon_state = "17,15"
		Pallet18_15/icon_state = "18,15"
		Pallet19_15/icon_state = "19,15"
		Pallet20_15/icon_state = "20,15"
		Pallet21_15/icon_state = "21,15"
		Pallet22_15/icon_state = "22,15"
		Pallet23_15/icon_state = "23,15"
		Pallet0_16/icon_state = "0,16"
		Pallet1_16/icon_state = "1,16"
		Pallet2_16/icon_state = "2,16"
		Pallet3_16/icon_state = "3,16"
		Pallet4_16/icon_state = "4,16"
		Pallet5_16/icon_state = "5,16"
		Pallet6_16/icon_state = "6,16"
		Pallet7_16/icon_state = "7,16"
		Pallet8_16/icon_state = "8,16"
		Pallet9_16/icon_state = "9,16"
		Pallet10_16/icon_state = "10,16"
		Pallet11_16/icon_state = "11,16"
		Pallet12_16/icon_state = "12,16"
		Pallet13_16/icon_state = "13,16"
		Pallet14_16/icon_state = "14,16"
		Pallet15_16/icon_state = "15,16"
		Pallet16_16/icon_state = "16,16"
		Pallet17_16/icon_state = "17,16"
		Pallet18_16/icon_state = "18,16"
		Pallet19_16/icon_state = "19,16"
		Pallet20_16/icon_state = "20,16"
		Pallet21_16/icon_state = "21,16"
		Pallet22_16/icon_state = "22,16"
		Pallet23_16/icon_state = "23,16"
		Pallet0_17/icon_state = "0,17"
		Pallet1_17/icon_state = "1,17"
		Pallet2_17/icon_state = "2,17"
		Pallet3_17/icon_state = "3,17"
		Pallet4_17/icon_state = "4,17"
		Pallet5_17/icon_state = "5,17"
		Pallet6_17/icon_state = "6,17"
		Pallet7_17/icon_state = "7,17"
		Pallet8_17/icon_state = "8,17"
		Pallet9_17/icon_state = "9,17"
		Pallet10_17/icon_state = "10,17"
		Pallet11_17/icon_state = "11,17"
		Pallet12_17/icon_state = "12,17"
		Pallet13_17/icon_state = "13,17"
		Pallet14_17/icon_state = "14,17"
		Pallet15_17/icon_state = "15,17"
		Pallet16_17/icon_state = "16,17"
		Pallet17_17/icon_state = "17,17"
		Pallet18_17/icon_state = "18,17"
		Pallet19_17/icon_state = "19,17"
		Pallet20_17/icon_state = "20,17"
		Pallet21_17/icon_state = "21,17"
		Pallet22_17/icon_state = "22,17"
		Pallet23_17/icon_state = "23,17"
		Pallet0_18/icon_state = "0,18"
		Pallet1_18/icon_state = "1,18"
		Pallet2_18/icon_state = "2,18"
		Pallet3_18/icon_state = "3,18"
		Pallet4_18/icon_state = "4,18"
		Pallet5_18/icon_state = "5,18"
		Pallet6_18/icon_state = "6,18"
		Pallet7_18/icon_state = "7,18"
		Pallet8_18/icon_state = "8,18"
		Pallet9_18/icon_state = "9,18"
		Pallet10_18/icon_state = "10,18"
		Pallet11_18/icon_state = "11,18"
		Pallet12_18/icon_state = "12,18"
		Pallet13_18/icon_state = "13,18"
		Pallet14_18/icon_state = "14,18"
		Pallet15_18/icon_state = "15,18"
		Pallet16_18/icon_state = "16,18"
		Pallet17_18/icon_state = "17,18"
		Pallet18_18/icon_state = "18,18"
		Pallet19_18/icon_state = "19,18"
		Pallet20_18/icon_state = "20,18"
		Pallet21_18/icon_state = "21,18"
		Pallet22_18/icon_state = "22,18"
		Pallet23_18/icon_state = "23,18"
		Pallet0_19/icon_state = "0,19"
		Pallet1_19/icon_state = "1,19"
		Pallet2_19/icon_state = "2,19"
		Pallet3_19/icon_state = "3,19"
		Pallet4_19/icon_state = "4,19"
		Pallet5_19/icon_state = "5,19"
		Pallet6_19/icon_state = "6,19"
		Pallet7_19/icon_state = "7,19"
		Pallet8_19/icon_state = "8,19"
		Pallet9_19/icon_state = "9,19"
		Pallet10_19/icon_state = "10,19"
		Pallet11_19/icon_state = "11,19"
		Pallet12_19/icon_state = "12,19"
		Pallet13_19/icon_state = "13,19"
		Pallet14_19/icon_state = "14,19"
		Pallet15_19/icon_state = "15,19"
		Pallet16_19/icon_state = "16,19"
		Pallet17_19/icon_state = "17,19"
		Pallet18_19/icon_state = "18,19"
		Pallet19_19/icon_state = "19,19"
		Pallet20_19/icon_state = "20,19"
		Pallet21_19/icon_state = "21,19"
		Pallet22_19/icon_state = "22,19"
		Pallet23_19/icon_state = "23,19"
