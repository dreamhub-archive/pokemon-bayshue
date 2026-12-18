world/name="Pokemon Bayshue Ss4gogeta0's Server"
world/hub="Gogeta_00.PokemonBayshue"



turf
	name = "Pokemon Bayshue"
	lightgrass
		var/pokestrong=1
		icon='lightgreengrass.dmi'
		lightgrass
			icon_state=""
		lightgrass1
			icon_state="1"
		lightgrass2
			icon_state="2"
		lightgrass3
			icon_state="3"
		lightgrass4
			icon_state="4"
		lightgrass5
			icon_state="5"
		lightgrass6
			icon_state="6"
		lightgrass7
			icon_state="7"
		lightgrass8
			icon_state="8"
		lightgrass9
			icon_state="9"
		lightgrass10
			icon_state="10"
		lightgrass11
			icon_state="11"
		lightgrass12
			icon_state="12"
		lightgrass13
			icon_state="13"
		lightgrass14
			icon_state="14"
		lightgrass15
			icon_state="15"
		lightgrass16
			icon_state="16"
		lightgrass17
			icon_state="17"
		lightgrass18
			icon_state="18"
		lightgrass19
			icon_state="19"
		lightgrass20
			icon_state="20"
		lightgrass21
			icon_state="21"
		lightgrass22
			icon_state="22"
		lightgrass23
			icon_state="23"
		lightgrass24
			icon_state="24"
		lightgrass25
			icon_state="25"
		lightgrass26
			icon_state="26"
		lightgrass27
			icon_state="27"
		lightgrass28
			icon_state="28"
		lightgrass29
			icon_state="29"
		lightgrass30
			icon_state="30"
		lightgrass31
			icon_state="31"
		lightgrass32
			icon_state="32"
		lightgrass33
			icon_state="33"
		lightgrass34
			icon_state="34"
		lightgrass35
			icon_state="35"
		lightgrass36
			icon_state="36"
		lightgrass37
			icon_state="37"
		lightgrass38
			icon_state="38"
		lightgrass39
			icon_state="39"
		lightgrass40
			density = 1
			icon_state="40"
	cliff
		density = 1
		icon='cliffs.dmi'
		cliffs1
			icon_state="1"
			Enter()
				if(usr.dir == SOUTH)
					usr.loc = locate(x,y-1,z)
					sleep(5)
					usr.loc = locate(x,y-1,z)
					usr.overlays -= /obj/grass_overlay


		cliffs2
			icon_state="2"
			Enter()
				if(usr.dir == SOUTH)
					usr.loc = locate(x,y-1,z)
					sleep(5)
					usr.loc = locate(x,y-1,z)
					usr.overlays -= /obj/grass_overlay


		cliffs3
			icon_state="3"
			Enter()
				if(usr.dir == SOUTH)
					usr.loc = locate(x,y-1,z)
					sleep(5)
					usr.loc = locate(x,y-1,z)
					usr.overlays -= /obj/grass_overlay
		cliffs4
			icon_state="4"
			Enter()
				if(usr.dir == SOUTH)
					usr.loc = locate(x,y-1,z)
					sleep(5)
					usr.loc = locate(x,y-1,z)
					usr.overlays -= /obj/grass_overlay


	tree
		icon='bush.dmi'
		smalltree
			density = 1
			icon_state="smalltree"
		treetop
			density = 0
			layer=MOB_LAYER+1
			icon_state="treetop"
		treebottom
			density = 1
			icon_state="treebottom"
		treemiddle
			density = 1
			icon_state="treemiddle"
		treemiddle2
			density = 1
			icon = 'turf5.dmi'
			icon_state="treemiddle2"
		tallgrass
			icon_state="tallgrass"
			density = 0
			layer=MOB_LAYER+1

	snow
		icon='Snow.dmi'
		snowtreemiddle
			icon_state="snowtreemiddle"
			density = 1
		snowgrass
			icon_state="snowgrass"
		snowrock
			icon_state="snowrock"
			density = 1
		snowtreebottom
			icon_state="snowtreebottom"
			density = 1
		snowtreetop
			icon_state="snowtreetop"
			layer=MOB_LAYER+1
		snowwater
			icon_state="snow-water"
			density = 0
		snowflower
			icon_state="snowflower"
			density = 0
		snowtallgrass
			icon_state="snowtallgrass"
			density = 0
		snowclifffront
			icon_state="snowclifffront"
			density = 1
		snowcliffcorner1
			icon_state="snowcliffcorner1"
			density = 1
		snowcliffcorner2
			icon_state="snowcliffcorner2"
			density = 1
		snowcliffside2
			icon_state="snowcliffside2"
			density = 1
		snowcliffside1
			icon_state="snowcliffside1"
			density = 1
		snowcliffcorner3
			icon_state="snowcliffcorner3"
			density = 1
		snowcliffback
			icon_state="snowcliffback"
			density = 1
		snowposts
			icon_state="snowposts"
			density = 1
		snowposts2
			icon_state="snowposts2"
			density = 1
		snowposts3
			icon_state="snowposts3"
			density = 1
		stairs
			icon_state="stairs"
		stairs2
			icon_state="stairs2"
		snowsign
			icon_state="snowsign"
			density = 1




	redhouse
		density = 1
		icon='redhouse.dmi'
		redhouse1
			icon_state="1"
		redhouse2
			icon_state="2"
		redhouse3
			icon_state="3"
		redhouse4
			icon_state="4"
		redhouse5
			icon_state="5"
		redhouse6
			icon_state="6"
		redhouse7
			icon_state="7"
		redhouse8
			icon_state="8"
		redhouse9
			icon_state="9"
		redhouse10
			icon_state="10"
		redhouse11
			icon_state="11"
		redhouse12
			icon_state="12"
		redhouse13
			icon_state="13"
		redhouse14
			icon_state="14"
		redhouse15
			icon_state="15"
		redhouse16
			icon_state="16"
		redhouse17
			icon_state="17"
		redhouse18
			icon_state="18"
		redhouse19
			icon_state="19"
		redhouse20
			icon_state="20"
		redhouse21
			icon_state="21"
		redhouse22
			icon_state="22"
		redhouse23
			icon_state="23"
		redhouse24
			icon_state="24"
		redhouse25
			icon_state="25"
	lab
		density = 1
		icon='oaklab.dmi'
		oaklab1
			icon_state="1"
		oaklab2
			icon_state="2"
		oaklab3
			icon_state="3"
		oaklab4
			icon_state="4"
		oaklab5
			icon_state="5"
		oaklab6
			icon_state="6"
		oaklab7
			icon_state="7"
		oaklab8
			icon_state="8"
		oaklab9
			icon_state="9"
		oaklab10
			icon_state="10"
		oaklab11
			icon_state="11"
		oaklab12
			icon_state="12"
		oaklab13
			icon_state="13"
		oaklab14
			icon_state="14"
		oaklab15
			icon_state="15"
		oaklab16
			icon_state="16"
		oaklab17
			icon_state="17"
		oaklab18
			icon_state="18"
		oaklab19
			icon_state="19"
		oaklab20
			icon_state="20"
		oaklab21
			icon_state="21"
		oaklab22
			icon_state="22"
		oaklab23
			icon_state="23"
		oaklab24
			icon_state="24"
		oaklab25
			icon_state="25"
		oaklab26
			icon_state="26"
		oaklab27
			icon_state="27"
		oaklab28
			icon_state="28"
		oaklab29
			icon_state="29"
		oaklab30
			icon_state="30"
		oaklab31
			icon_state="31"
		oaklab32
			icon_state="32"
		oaklab33
			icon_state="33"
		oaklab34
			icon_state="34"
		oaklab35
			icon_state="35"
	greenhouse
		icon='newgreenhouse.dmi'
		density = 1
		greenhouse
			icon_state=""
		greenhouse1
			icon_state="1"
		greenhouse2
			icon_state="2"
		greenhouse3
			icon_state="3"
		greenhouse4
			icon_state="4"
		greenhouse5
			icon_state="5"
		greenhouse6
			icon_state="6"
		greenhouse7
			icon_state="7"
		greenhouse8
			icon_state="8"
		greenhouse9
			icon_state="9"
		greenhouse10
			icon_state="10"
		greenhouse11
			icon_state="11"
		greenhouse12
			icon_state="12"
		greenhouse13
			icon_state="13"
		greenhouse14
			icon_state="14"
		greenhouse15
			icon_state="15"
		greenhouse16
			icon_state="16"
		greenhouse17
			icon_state="17"
		greenhouse18
			icon_state="18"
		greenhouse19
			icon_state="19"
		greenhouse20
			icon_state="20"

	whitehouse
		icon='whitehouse.dmi'
		density = 1
		whitehouse1
			icon_state="1"
		whitehouse2
			icon_state="2"
		whitehouse3
			icon_state="3"
		whitehouse4
			icon_state="4"
		whitehouse5
			icon_state="5"
		whitehouse6
			icon_state="6"
		whitehouse7
			icon_state="7"
		whitehouse8
			icon_state="8"
		whitehouse9
			icon_state="9"
		whitehouse10
			icon_state="10"
		whitehouse11
			icon_state="11"
		whitehouse12
			icon_state="12"
		whitehouse13
			icon_state="13"
		whitehouse14
			icon_state="14"
		whitehouse15
			icon_state="15"
		whitehouse16
			icon_state="16"
		whitehouse17
			icon_state="17"
		whitehouse18
			icon_state="18"
		whitehouse19
			icon_state="19"
		whitehouse20
			icon_state="20"

	yellowhouse
		icon='yellowhouse.dmi'
		density = 1
		yellowhouse1
			icon_state="1"
		yellowhouse2
			icon_state="2"
		yellowhouse3
			icon_state="3"
		yellowhouse4
			icon_state="4"
		yellowhouse5
			icon_state="5"
		yellowhouse6
			icon_state="6"
		yellowhouse7
			icon_state="7"
		yellowhouse8
			icon_state="8"
		yellowhouse9
			icon_state="9"
		yellowhouse10
			icon_state="10"
		yellowhouse11
			icon_state="11"
		yellowhouse12
			icon_state="12"
		yellowhouse13
			icon_state="13"
		yellowhouse14
			icon_state="14"
		yellowhouse15
			icon_state="15"
		yellowhouse16
			icon_state="16"
		yellowhouse17
			icon_state="17"
		yellowhouse18
			icon_state="18"
		yellowhouse19
			icon_state="19"
		yellowhouse20
			icon_state="20"
		yellowhouse21
			icon_state="21"
		yellowhouse22
			icon_state="22"
		yellowhouse23
			icon_state="23"
		yellowhouse24
			icon_state="24"
		yellowhouse25
			icon_state="25"

	stonepath
		icon='stonepath2.dmi'
		stonepath
			icon_state=""
		stonepaths1
			icon_state="s1"
		stonepaths2
			icon_state="s2"
		stonepaths3
			icon_state="s3"
		stonepaths6
			icon_state="s6"
		stonepaths12
			icon_state="s12"
		stonepaths13
			icon_state="s13"
		stonepaths15
			icon_state="s15"
		stonepaths17
			icon_state="s17"
		stonepaths18
			icon_state="s18"

	gym
		icon='gym2.dmi'
		density = 1
		gym1
			icon_state="1"
		gym2
			icon_state="2"
		gym3
			icon_state="3"
		gym4
			icon_state="4"
		gym5
			icon_state="5"
		gym6
			icon_state="6"
		gym7
			icon_state="7"
		gym8
			icon_state="8"
		gym9
			icon_state="9"
		gym10
			icon_state="10"
		gym11
			icon_state="11"
			density = 0
		gym12
			icon_state="12"
		gym13
			icon_state="13"
		gym14
			icon_state="14"
		gym15
			icon_state="15"
		gym16
			icon_state="16"
		gym17
			icon_state="17"
		gym18
			icon_state="18"
		gym19
			icon_state="19"
		gym20
			icon_state="20"
		gym21
			icon_state="21"
		gym22
			icon_state="22"
		gym23
			icon_state="23"
		gym24
			icon_state="24"
		gym25
			icon_state="25"
		gym26
			icon_state="26"
		gym27
			icon_state="27"
		gym28
			icon_state="28"
		gym29
			icon_state="29"
		gym30
			icon_state="30"

	logfence
		icon='logfence2.dmi'
		density = 1
		logfence
			icon_state=""
		logfence1
			icon_state="1"
		logfence2
			icon_state="2"
		logfence3
			icon_state="3"
		fence1
			icon_state="4"
		fence2
			icon_state="5"
		fence3
			icon_state="6"
	mudtree
		icon='bush2.dmi'
		density = 1
		mudtree
			icon_state="1"
		mudtree1
			icon_state="2"
			density = 0
			layer=MOB_LAYER+1
		mudtree2
			icon_state="3"
	flower
		icon='flower.dmi'
		flower1
			icon_state="1"
		flower2
			icon_state="2"
		flower3
			icon_state="3"
	newsign
		density = 1
		icon='newsign.dmi'
		newsign1
			icon_state="1"
		newsign2
			icon_state="2"
		newsign3
			icon_state="3"
		newsign4
			icon_state="4"
	pond
		icon='pond.dmi'
		density = 1
		pond4
			icon_state="4"
		pond5
			icon_state="5"
		pond20
			icon_state="20"
		pond21
			icon_state="21"
		pond24
			icon_state="24"
			density = 0
		pond29
			icon_state="29"
		pond30
			icon_state="30"
		pond31
			icon_state="31"
		pond32
			icon_state="32"
	center
		icon='pokecenter.dmi'
		density = 1
		pokecenter
			icon_state=""
		pokecenter1
			icon_state="1"
		pokecenter2
			icon_state="2"
		pokecenter3
			icon_state="3"
		pokecenter4
			icon_state="4"
		pokecenter5
			icon_state="5"
		pokecenter6
			icon_state="6"
		pokecenter7
			icon_state="7"
		pokecenter8
			icon_state="8"
		pokecenter9
			icon_state="9"
		pokecenter10
			icon_state="10"
		pokecenter11
			icon_state="11"
			density = 0
		pokecenter12
			icon_state="12"
		pokecenter13
			icon_state="13"
		pokecenter14
			icon_state="14"
		pokecenter15
			icon_state="15"
		pokecenter16
			icon_state="16"
		pokecenter17
			icon_state="17"
		pokecenter18
			icon_state="18"
		pokecenter19
			icon_state="19"
		pokecenter20
			icon_state="20"
		pokecenter21
			icon_state="21"
		pokecenter22
			icon_state="22"
		pokecenter23
			icon_state="23"
		pokecenter24
			icon_state="24"
		pokecenter25
			icon_state="25"

	shop
		icon='pokeshop.dmi'
		density = 1
		poekshop1
			icon_state="1"
		poekshop2
			icon_state="2"
		poekshop3
			icon_state="3"
		poekshop4
			icon_state="4"
		poekshop5
			icon_state="5"
			density = 0
		poekshop6
			icon_state="6"
		poekshop7
			icon_state="7"
		poekshop8
			icon_state="8"
		poekshop9
			icon_state="9"
		poekshop10
			icon_state="10"
		poekshop11
			icon_state="11"
		poekshop12
			icon_state="12"
		poekshop13
			icon_state="13"
		poekshop14
			icon_state="14"
		poekshop15
			icon_state="15"
		poekshop16
			icon_state="16"
	Yhouse
		icon='yellow house 2.dmi'
		density = 1
		Yellowhouse1
			icon_state="1"
		Yellowhouse2
			icon_state="2"
		Yellowhouse3
			icon_state="3"
		Yellowhouse4
			icon_state="4"
			density = 0
		Yellowhouse5
			icon_state="5"
		Yellowhouse6
			icon_state="6"
		Yellowhouse7
			icon_state="7"
		Yellowhouse8
			icon_state="8"
		Yellowhouse9
			icon_state="9"
		Yellowhouse10
			icon_state="10"
		Yellowhouse11
			icon_state="11"
		Yellowhouse12
			icon_state="12"
		Yellowhouse13
			icon_state="13"
		Yellowhouse14
			icon_state="14"
		Yellowhouse15
			icon_state="15"
	movingwater
		icon = 'turf5.dmi'
		density = 1
		edge1
			icon_state = "wedge1"
		edge2
			icon_state = "wedge2"
		edge3
			icon_state = "wedge3"
		edge4
			icon_state = "wedge4"
		edge5
			icon_state = "wedge5"
		water1
			icon_state = "water1"
		water2
			density = 0
			icon_state = "water2"
		water3
			icon_state = "water3"
		water4
			icon_state = "water4"
		water5
			icon_state = "water5"
		water6
			icon_state = "water6"
		movingwaterwrock
			icon = 'water.dmi'
			icon_state="wrock"
	waterfall
		icon = 'waterfall.dmi'
		icon_state = "waterfall"
	gyms
		pewtergym
			icon = 'pewtergym.png'
		viridiangym
			icon = 'gym2.png'
		ceruleangym
			icon = 'gym3.png'
		saffrongym
			icon = 'gym4.png'
	castle
		icon = 'castle.png'
	rooms
		PokeshopInside
			icon = 	'martinside.png'
		Centerinside
			icon = 'pokemoncenter1.png'
		Centerinside2
			icon = 'pokemoncenter2.png'
		room1
			icon = 'room1.png'
		room2
			icon = 'room2.png'
	dock
		icon='Turfs.dmi'
		density = 0
		docks1
			icon_state="1"
		docks2
			icon_state="2"
		docks3
			icon_state="3"
		docks4
			icon_state="4"
			density = 0
		docks5
			icon_state="5"
			density = 0
		docks6
			icon_state="6"
		docks7
			icon_state="7"
	OakInside
		name = ""
		icon = 'oakinside.png'
	void
		icon = 'black.dmi'
		density = 1
		opacity = 1
	titlescreen
		TitleScreen
			name="Title screen"
			icon = 'login.png'
		oakscreen
			icon = 'oakscreen.png'
			layer=MOB_LAYER+3


turf
	var
		ack
//-----------------------------------------------------------------------------------------
// Misc. Icons
//-----------------------------------------------------------------------------------------
	Lava
		icon = 'hturfs.dmi'
		icon_state = "lava"
		density = 1
	Azumarill
		icon = 'hturfs.dmi'
		icon_state = "Azumarill"
		density = 0
	Azumarill2
		icon = 'hturfs.dmi'
		icon_state = "Azumarill2"
		density = 0
	Sand
		icon = 'hturfs.dmi'
		icon_state = "sand"
		density = 0
	Soil
		icon = 'hturfs.dmi'
		icon_state = "soil"
		density = 0
	Plant
		icon = 'hturfs.dmi'
		icon_state = "lilgrass"
		density = 0
	Beach_Tree
		icon = 'hturfs.dmi'
		icon_state = "btree"
		density = 1
	Round_Tree
		icon = 'hturfs.dmi'
		icon_state = "rtree"
		density = 1
	Oval_Tree
		icon = 'hturfs.dmi'
		icon_state = "otree"
		density = 1

turf

	newturf
		icon='new turfs.dmi'
		newturfrufflegrass
			icon_state="rufflegrass"
		newturftallgrass
			icon_state="tallgrass"
		newturfnewflower
			icon_state="newflower"
		newturfflower
			icon_state="flower"
		newturfsandtopleftcorner
			icon_state="sandtopleftcorner"
		newturfsand
			icon_state="sand"
		newturfsandtoprightcorner
			icon_state="sandtoprightcorner"
		newturfborderleft
			icon_state="borderleft"
		newturffenceleft
			icon_state="fenceleft"
		newturffencemiddle
			icon_state="fencemiddle"
		newturfnew_grass
			icon_state="new grass"
		newturfmudtreebottom
			icon_state="mudtreebottom"
		newturfmudtreetop
			icon_state="mudtreetop"
		newturfmudtreemiddle
			icon_state="mudtreemiddle"


obj
	grass_overlay
		layer = MOB_LAYER+1
		icon = 'mob.dmi'
		icon_state = "Grass Overlay"


obj/heads
	male
		icon='NPCs.dmi'
		icon_state="male2"
		pixel_y=32
		layer = MOB_LAYER+1
	Oak
		icon='NPCs.dmi'
		icon_state="Oak2"
		pixel_y=32
	female
		icon='NPCs.dmi'
		icon_state="female2"
		pixel_y=32
	Joy
		icon='NPCs.dmi'
		icon_state="Nursejoy2"
		pixel_y=32
	SpikyRed
		icon = 'hair.dmi'
		icon_state = "Spiky Style Red."
		pixel_y = 32
		layer = MOB_LAYER+1
	route1_hair
		icon = 'hair.dmi'
		icon_state = "route1_hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	MainBlond
		icon = 'hair.dmi'
		icon_state = "Main Blond."
		pixel_y = 32
		layer = MOB_LAYER+1
	GogetaHair
		icon = 'Gm.dmi'
		icon_state = "gogeta_hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	GaryHair
		icon = 'Gm.dmi'
		icon_state = "hair2"
		pixel_y = 32
		layer = MOB_LAYER+1
	VaidroHair
		icon = 'Gm.dmi'
		icon_state = "vaidro_hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	SpikyBlue
		icon = 'hair.dmi'
		icon_state = "Spiky Style blue"
		pixel_y = 32
		layer = MOB_LAYER+1
	SpikyBlonde
		icon = 'Spiky boy Blonde hair.dmi'
		icon_state = ""
		pixel_y = 32
		layer = MOB_LAYER+1
	ShopHair
		icon = 'male.dmi'
		icon_state = "shophair"
		pixel_y = 32
		layer = MOB_LAYER+1
	BrockHair
		icon = 'male.dmi'
		icon_state = "Brock_Hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	MistyHair
		icon = 'male.dmi'
		icon_state = "Misty_hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	ErikaHair
		icon = 'male.dmi'
		icon_state = "Erika_hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	Assist1Hair
		icon = 'male.dmi'
		icon_state = "assisthair"
		pixel_y = 32
		layer = MOB_LAYER+1
	Assist2Hair
		icon = 'male.dmi'
		icon_state = "assist2hair"
		pixel_y = 32
		layer = MOB_LAYER+1
	FatHair
		icon = 'male.dmi'
		icon_state = "fatguyhair"
		pixel_y = 32
		layer = MOB_LAYER+1
	BikePart1
		icon = 'hair.dmi'
		icon_state = "bikepart"
		pixel_x = 32
		layer = MOB_LAYER+50
	BikePart2
		icon = 'hair.dmi'
		icon_state = "bikepart2"
		pixel_x = -32
		layer = MOB_LAYER+50
	BikeHair
		icon = 'hair.dmi'
		icon_state = "bike"
		pixel_y = 32
		layer = MOB_LAYER+50

area
	Teleporting
		warp
		Entered()
			usr.loc=locate(GX,GY,GZ)
		var/GX
		var/GY
		var/GZ


	nosee
		opacity = 1
		layer = MOB_LAYER+1
		density = 1
	dense
		density = 1
		layer = MOB_LAYER



turf
	PVP_grass
		icon='lightgreengrass.dmi'
		icon_state="36"
		Entered()
		//	src.verbs += /mob/Admin/verb/PVP

	PVP_grass2
		icon='lightgreengrass.dmi'
		icon_state="36"
		Entered()
		//	src.verbs-=typesof(/mob/pvp/verb/)




