obj/ITEMS
	icon = 'items.dmi'
	var/amt = 1
	var/max_group = 99
	var/itempower
	var/mob/U
	var/mob/pokemon/F
	var/mob/pokemon/A
	var/mob/pokemon/P
	var/client/C
	var/obj/ITEMS/a
	var/inp
	potion
		icon = 'Potions.dmi'
		icon_state = "Potion"
		name = "Potion"
		itempower=20
		verb
			Get()
				set src in oview(0)
				Move(usr)
				icon_state = "Potion"
			Drop()
				set src in usr
				Move(usr.loc)
				icon_state = "Potion"
	superpotion
		icon = 'Potions.dmi'
		icon_state = "Super Potion"
		name = "Super Potion"
		itempower=50
		verb
			Get()
				set src in oview(0)
				Move(usr)
				icon_state = "Super Potion"
			Drop()
				set src in usr
				Move(usr.loc)
				icon_state = "Super Potion"
	pokeball
		Click()
			usr << "<font color=blue><B>Professer Oak</B>: This is not the time to use that!"
		icon = 'Pokeballs.dmi'
		icon_state = "Pokeball"
		name = "Pokeball"

	oval
		icon='Badges.dmi'
		icon_state="Oval"
		name="Oval Badge"
		verb
			Get()
				set src in oview(0)
				Move(usr)
				icon_state = "Oval"
			Drop()
				set src in usr
				Move(usr.loc)
				icon_state = "Oval"




	proc/GroupItems(mob/player, type, max_number)
		src = null
		var/obj/ITEMS/O
		var/group = 0
		for(O in player)
			if(istype(O,type))
				group += O.amt
				del(O)
		if(max_number)
			while(group >= max_number)
				new type(player, max_number)
				group -= max_number
		if(group)
			new type(player, group)

	proc/Update(var/obj/ITEMS/a)
		if(a.amt <= 1)
			a.suffix = ""
		else
			a.suffix = "x[a:amt]"

	New(loc,amt)
		..(loc)
		src.amt = 1

		if(amt)
			src.amt = amt
		src.Update(src)

obj
	Badges
		Boulder
			icon = 'Badges.dmi'
			icon_state = "Boulder"
			Click()
				usr << "Boulder Badge"
		Water
			icon = 'Badges.dmi'
			icon_state = "Water"
			Click()
				usr << "Water Badge"
		Thunder
			icon = 'Badges.dmi'
			icon_state = "Thunder"
			Click()
				usr << "Thunder Badge"
		Rainbow
			icon = 'Badges.dmi'
			icon_state = "Rainbow"
			Click()
				usr << "Rainbow Badge"
		Marsh
			icon = 'Badges.dmi'
			icon_state = "Marsh"
			Click()
				usr << "Marsh Badge"
		Soul
			icon = 'Badges.dmi'
			icon_state = "Soul"
			Click()
				usr << "Soul Badge"
		Volcano
			icon = 'Badges.dmi'
			icon_state = "Volcano"
			Click()
				usr << "Volcano Badge"
		Earth
			icon = 'Badges.dmi'
			icon_state = "Earth"
			Click()
				usr << "Earth Badge"