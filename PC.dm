proc/PC(var/mob/usr,var/a)
	set background = 1
	usr.choice = alert("Access whose PC?","Welcome to the PC database!","BILL's PC","[usr.name]'s PC","TURN OFF")
	if(usr.choice == "TURN OFF")
		usr << "..."
		usr << "Link closed..."
		usr.Paused = 0
	if(usr.choice == "BILL's PC")
		usr << "Accessing BILL's PC..."
		sleep(6)
		call(/proc/BILL)(usr)
		return 0
	if(usr.choice == "[usr.name]'s PC")
		usr << "Accessing your PC..."
		sleep(6)
		call(/proc/MYPC)(usr)
		return 0

proc/MYPC(var/mob/usr)
	set background = 1
	usr.choice = alert("What will you do?","Welcome to the Item Storage System!","Withdraw","Deposit","Cancel")
	switch(usr.choice)
		if("Cancel")
			call(/proc/PC)(usr)
			return 0
		if("Withdraw")
			call(/proc/takeitem)(usr)
			return 0
		if("Deposit")
			call(/proc/putitem)(usr)
			return

proc/BILL(var/mob/usr)
	set background = 1
	usr.choice = alert("What will you do?","Welcome to the Pokémon Storage System!","Withdraw","Deposit","Cancel")
	switch(usr.choice)
		if("Cancel")
			call(/proc/PC)(usr)
			return 0
		if("Withdraw")
			call(/proc/takepoke)(usr)
			return 0
		if("Deposit")
			call(/proc/putpoke)(usr)
			return

proc/takepoke(var/mob/usr)
	set background = 1
	if(usr.pokecarry == 6)
		usr << "You can't carry any more Pokémon!"
		sleep(4)
		call(/proc/BILL)(usr)
		return 0
	else
		var/L[]
		L = usr.box
		L.Add("Cancel")
		var/P = input("Which pokemon will you take out?","Withdraw")in L
		if(P == "Cancel")
			L.Remove("Cancel")
			call(/proc/BILL)(usr)
			return 0
		sleep(2)
		usr << "[P:name] taken out!"
		usr.box -= P
		usr.pokemon1 += P
		usr.pokecarry += 1
		L.Remove("Cancel")
		call(/proc/BILL)(usr)
		return 0

proc/putpoke(var/mob/usr)
	set background = 1
	if(usr.pokecarry == 1)
		usr << "You can't deposit your last pokemon!"
		sleep(4)
		call(/proc/BILL)(usr)
		return 0
	else
		var/L[]
		L = usr.pokemon1
		L.Add("Cancel")
		var/P = input("Which pokemon will you put away?","Withdraw")in L
		if(P == "Cancel")
			L.Remove("Cancel")
			call(/proc/BILL)(usr)
			return 0
		sleep(2)
		usr << "[P:name] stored!"
		usr.box += P
		usr.pokemon1 -= P
		usr.pokecarry -= 1
		L.Remove("Cancel")
		call(/proc/BILL)(usr)
		return 0
proc/takeitem(var/mob/usr)
	set background = 1
	var/L[]
	L = usr.mypc
	L.Add("Cancel")
	var/P = input("Which item will you take out?","Withdraw")in L
	if(P == "Cancel")
		L.Remove("Cancel")
		call(/proc/MYPC)(usr)
		return 0
	sleep(2)
	usr << "[P:name] taken out!"
	usr.mypc -= P
	usr.contents += P
	L.Remove("Cancel")
	call(/proc/MYPC)(usr)
	return 0

proc/putitem(var/mob/usr)
	set background = 1
	var/L[]
	L = usr.contents
	var/P = input("Which item will you put away?","Withdraw")as null|obj in L
	if(isnull(P))
		call(/proc/MYPC)(usr)
		return 0
	sleep(2)
	usr << "[P:name] stored!"
	usr.mypc += P
	usr.contents -= P
	call(/proc/MYPC)(usr)
	return 0