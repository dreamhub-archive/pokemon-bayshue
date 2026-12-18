mob/proc/StartHelp()
	var/list/Menu = new()
	Menu += "Controls"
	Menu += ""
	Menu += ""
	Menu += ""
	Menu += ""
	Menu += ""
	Menu += "Cancel"
	var/Choice = input("What do you need help on?", "Help", null) in Menu
	if (Choice == "Cancel")
		return
	switch(Choice)
		if ("Tutorial")
			src << browse("<center><h1>Controls</h1></center>\
				 ")
		if ("Buying a Car")
			src << browse("<center><h1>Buying a Car</h1></center>\
			Well, in order to race, you're going to need a car, right?  When you \
			first start out, you'll only have $12000.  This is enough to buy one of 3 \
			cars (Civic, CRX, Storm).  I suggest you buy the Civic, as its an automatic and \
			has more parts (not to mention its faster when everything is added to it).  Click \
			on the Car Shop button on the title screen and click on the category you wish \
			to shop in.  A car should appear in the center of the screen with some specs \
			on the car.  You can click the next or back buttons to change the car you're \
			viewing (only within that category).  If you like the car (and have enough cash), \
			you can buy it by clicking the buy button.  If you want to go back to the category \
			selection, click the menu button.  Click the leave button if you want to go back \
			to the title screen.  Simple enough, eh?")
		if ("The Garage")
			src << browse("<center><h1>The Garage</h1></center>\
			All of your cars are stored in your garage.  To enter your garage, click on \
			the garage button.  A car should appear in the center of the screen with some \
			specs on the car.  This is one of the cars you own, and you can scroll through \
			your vehicles with the next and back buttons.  Click on the use button to select \
			that car.  If you do not select a car, you cannot race or practice, so select a \
			car if you want to have some fun.  If you're tired of a car, or just need some \
			cash, you can click on the sell button and get rid of the car you're viewing.")
		if ("Buying Parts")
			src << browse("<center><h1>Buying Parts</h1></center>\
			Buying parts is practically the same procedure as buying a car.  Click on \
			the parts shop button then select the category you wish to shop in.  The next and \
			back buttons scroll through the list of parts, and the buy button purchases the \
			part and automatically installs it for you.  Each car has its own list of parts \
			and limits of what it can handle.  Almost every part you can buy will help \
			increase your car's performance, whether its by increasing power or lightening \
			the car.")
		if ("Practicing and Racing")
			src << browse("<center><h1>Practicing and Racing</h1></center>\
			Racing isn't too hard.  First you have to understand the basic controls.  \
			To accelerate, press the up (8 on numpad) key.  It is suggested that you use \
			the numpad instead of your standard arrow keys, because you will be using some \
			of these keys for other features.  The brake is down (2), but you won't need \
			that one too often just yet.  Left (4) and right (6) move the car around, if \
			you are driving in an area that permits such a thing (as in a track or stunt \
			course).  If your car has NOS installed on it, you may use NOS by pressing the \
			center (5) key.  Note that NOS can only be used once each race (during a drag), \
			and cannot be used on tracks or stunt courses at all.  NOS is great when you \
			need a quick boost to get ahead, but it also wears out your engine.  Keep an eye \
			on your engine temperature and let off the button if your engine can't handle it.  \
			As for shifting, if you are on the track or stunt course, don't worry about \
			shifting at all.  You have your hands full without having to shift.  On the drag \
			strips though, if you have a manual transmission you can shift up with 9 on \
			the numpad, and down with 7 on the numpad.  Auto transmission users don't have \
			to worry about this at all.  The most important thing on the strip is getting \
			a good launch.  If you get a bad take-off, it hurts your time dramatically.  \
			It is recomended that you practice before you try racing a real opponent.")
		if ("Rules")
			src << browse("<center><h1>Rules of 2Fast 2Furious</h1></center>\
			-NO yelling at gms<br>\
			--NO asking for gm or money<br>\
			---NO cursing(2)<br>\
			----NO spaming or advertising in game<br>\
			-----NO abusing bugs")
