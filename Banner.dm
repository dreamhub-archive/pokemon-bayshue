obj
	ROUTE101
		icon='banner.dmi'
		icon_state="top"
		screen_loc="7,5"
		layer=8888
		New()
			var/obj/route101top1/A=new()
			var/obj/route101top2/B=new()
			var/obj/route101top3/C=new()
			var/obj/route101top4/D=new()
			var/obj/route101top5/Q=new()
			var/obj/route101top6/R=new()
			var/obj/route101bottom1/E=new()
			var/obj/route101bottom2/F=new()
			var/obj/route101bottom3/G=new()
			var/obj/route101bottom4/H=new()
			var/obj/route101bottom5/I=new()
			var/obj/route101bottom6/S=new()
			var/obj/route101bottom7/T=new()
			var/obj/route101center1/J=new()
			var/obj/route101center2/K=new()
			var/obj/route101center3/L=new()
			var/obj/route101center4/M=new()
			var/obj/route101center5/N=new()
			var/obj/route101center6/O=new()
			var/obj/route101center7/P=new()
			var/obj/route101topright/U=new()
			var/obj/route101topleft/V=new()
			var/obj/route101bottomright/W=new()
			var/obj/route101bottomleft/X=new()
			var/obj/route101left/Y=new()
			var/obj/route101right/Z=new()
			overlays+=D
			overlays+=A
			overlays+=B
			overlays+=C
			overlays+=E
			overlays+=F
			overlays+=G
			overlays+=H
			overlays+=I
			overlays+=J
			overlays+=K
			overlays+=L
			overlays+=M
			overlays+=N
			overlays+=O
			overlays+=P
			overlays+=Q
			overlays+=R
			overlays+=S
			overlays+=T
			overlays+=U
			overlays+=V
			overlays+=W
			overlays+=X
			overlays+=Y
			overlays+=Z
			spawn(60) del(src)
	route101top1
		icon='banner.dmi'
		icon_state="top"
		layer=8888
		pixel_x=-32
	route101top2
		icon='banner.dmi'
		icon_state="top"
		layer=8888
		pixel_x=32
	route101top3
		icon='banner.dmi'
		icon_state="top"
		layer=8888
		pixel_x=64
	route101top4
		icon='banner.dmi'
		icon_state="top"
		layer=8888
		pixel_x=-64
	route101top5
		icon='banner.dmi'
		icon_state="top"
		layer=8888
		pixel_x=-96
	route101top6
		icon='banner.dmi'
		icon_state="top"
		layer=8888
		pixel_x=96
	route101center1
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		pixel_x=-32
	route101center2
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		pixel_x=32
	route101center3
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		pixel_x=64
	route101center4
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		pixel_x=-64
	route101center5
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		New()
			var/obj/BustersLetters/R=new()
			R.icon_state="R"
			R.pixel_x=-100
			overlays+=R
			var/obj/BustersLetters/O=new()
			O.icon_state="O"
			O.pixel_x=-87
			overlays+=O
			var/obj/BustersLetters/U=new()
			U.icon_state="U"
			U.pixel_x=-75
			overlays+=U
			var/obj/BustersLetters/T=new()
			T.icon_state="T"
			T.pixel_x=-64
			overlays+=T
			var/obj/BustersLetters/E=new()
			E.icon_state="E"
			E.pixel_x=-53
			overlays+=E
			var/obj/BustersLetters/A1=new()
			A1.icon_state="1"
			A1.pixel_x=-41
			overlays+=A1
			var/obj/BustersLetters/A0=new()
			A0.icon_state="0"
			A0.pixel_x=-30
			overlays+=A0
			var/obj/BustersLetters/B1=new()
			B1.icon_state="1"
			B1.pixel_x=-18
			overlays+=B1
	route101center6
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		pixel_x=-96
	route101center7
		icon='banner.dmi'
		icon_state="center"
		layer=8888
		pixel_y=-32
		pixel_x=96
	route101bottom1
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
		pixel_x=-32
	route101bottom2
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
		pixel_x=32
	route101bottom3
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
		pixel_x=64
	route101bottom4
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
		pixel_x=-64
	route101bottom5
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
	route101bottom6
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
		pixel_x=96
	route101bottom7
		icon='banner.dmi'
		icon_state="bottom"
		layer=8888
		pixel_y=-64
		pixel_x=-96
	route101topright
		icon='banner.dmi'
		icon_state="topright"
		layer=8888
		pixel_x=128
	route101topleft
		icon='banner.dmi'
		icon_state="topleft"
		layer=8888
		pixel_x=-128
	route101bottomright
		icon='banner.dmi'
		icon_state="bottomright"
		layer=8888
		pixel_y=-64
		pixel_x=128
	route101bottomleft
		icon='banner.dmi'
		icon_state="bottomleft"
		layer=8888
		pixel_y=-64
		pixel_x=-128
	route101right
		icon='banner.dmi'
		icon_state="right"
		layer=8888
		pixel_y=-32
		pixel_x=128
	route101left
		icon='banner.dmi'
		icon_state="left"
		layer=8888
		pixel_y=-32
		pixel_x=-128
turf
	Route101ENTER
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.client.screen+=new/obj/ROUTE101
				return 1
obj
	BustersLetters
		icon='ABCs.dmi'
		layer=999999