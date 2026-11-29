extends Control
## Original vector trophy drawn at runtime for result screens.
static var _trophy_texture: Texture2D
const TROPHY_SVG := """<svg xmlns='http://www.w3.org/2000/svg' width='440' height='300' viewBox='0 0 220 150'>
<defs>
 <radialGradient id='glow'><stop stop-color='#317fff' stop-opacity='.48'/><stop offset='1' stop-color='#131350' stop-opacity='0'/></radialGradient>
 <linearGradient id='gold' x1='0' y1='0' x2='1' y2='1'><stop stop-color='#fff6a0'/><stop offset='.23' stop-color='#ffdb48'/><stop offset='.55' stop-color='#f99a00'/><stop offset='.78' stop-color='#ffd849'/><stop offset='1' stop-color='#b55a00'/></linearGradient>
 <linearGradient id='rim' x1='0' y1='0' x2='0' y2='1'><stop stop-color='#fff5a1'/><stop offset='.38' stop-color='#ffc335'/><stop offset='1' stop-color='#d77700'/></linearGradient>
</defs>
<circle cx='110' cy='70' r='69' fill='url(#glow)'/>
<path d='M110 4v16M53 17l11 11M167 17l-11 11M39 67h18M181 67h-18' fill='none' stroke='#6dcfff' stroke-opacity='.75' stroke-width='2'/>
<g fill='#ffdb48' stroke='#f4950a' stroke-width='1'>
 <path d='M63 120q-16-14-20-37 12 6 17 18-3-13-11-21 13 3 19 14-1-14-9-23 15 5 19 19-1 19 8 30Z'/>
 <path d='M157 120q16-14 20-37-12 6-17 18 3-13 11-21-13 3-19 14 1-14 9-23-15 5-19 19 1 19-8 30Z'/>
</g>
<path d='M75 40C52 33 53 66 78 77M145 40c23-7 22 26-3 37' fill='none' stroke='#d67600' stroke-width='11' stroke-linecap='round'/>
<path d='M75 40C52 33 53 66 78 77M145 40c23-7 22 26-3 37' fill='none' stroke='#ffdf61' stroke-width='6' stroke-linecap='round'/>
<path d='M73 29h74l-5 41c-2 18-14 28-26 31v13h14v7H90v-7h14v-13C92 98 80 88 78 70Z' fill='url(#gold)' stroke='#d87900' stroke-width='2'/>
<path d='M80 36h12l2 39c1 9 6 16 12 20-15-4-22-13-24-28Z' fill='#fff6a0' fill-opacity='.5'/>
<path d='M138 35h7l-4 34c-2 16-11 25-20 29 8-10 11-18 12-30Z' fill='#bd6100' fill-opacity='.45'/>
<path d='M70 27q0-4 5-4h70q5 0 5 4v7H70Z' fill='url(#rim)' stroke='#a95b00' stroke-width='2'/>
<path d='M78 27h64' stroke='#fff8b9' stroke-width='2' stroke-linecap='round'/>
<path d='M110 44l5.5 11 12 2-8.5 8 2 12-11-5.8-11 5.8 2-12-8.5-8 12-2Z' fill='#fff2a3' stroke='#d58b0a' stroke-width='1.5'/>
<path d='M91 116h38l4 7H87Z' fill='url(#rim)' stroke='#b56000' stroke-width='2'/><path d='M83 123h54v11H83Z' fill='url(#gold)' stroke='#b56000' stroke-width='2'/><path d='M88 126h44' stroke='#fff2a3' stroke-width='2'/>
<g fill='#ffdc56'><circle cx='35' cy='45' r='2'/><circle cx='184' cy='46' r='2'/><circle cx='55' cy='124' r='2'/><circle cx='163' cy='127' r='2'/></g><g fill='#fc69d7'><circle cx='45' cy='26' r='2'/><circle cx='175' cy='27' r='2'/></g>
</svg>"""
func _ready() -> void:
 mouse_filter = Control.MOUSE_FILTER_IGNORE
 custom_minimum_size = Vector2(0, 130)
 if _trophy_texture==null:
  var image:=Image.new()
  if image.load_svg_from_string(TROPHY_SVG)==OK:_trophy_texture=ImageTexture.create_from_image(image)

func _draw() -> void:
 if _trophy_texture!=null:
  var width: float=minf(size.x,190.0)
  draw_texture_rect(_trophy_texture,Rect2((size.x-width)*.5,0,width,130),false)
  return
 var c := Vector2(size.x * .5, 55)
 for i in range(7,0,-1):
  draw_circle(c,float(i)*12,Color("418aff",.024))
 # Draw laurel branches and small confetti as native vectors.
 for side in [-1,1]:
  var direction: float = float(side)
  draw_arc(c + Vector2(direction*12,20), 48, PI*.20 if side==1 else PI*.55, PI*.45 if side==1 else PI*.80, 20, Color("d88e13"), 2.0, true)
  for leaf in range(5):
   var center := c + Vector2(direction*(37.0 + leaf*5.0), 29.0 - leaf*9.0)
   draw_colored_polygon(PackedVector2Array([center+Vector2(0,-8),center+Vector2(direction*7,-4),center+Vector2(direction*5,4),center+Vector2(-direction*3,6)]),Color("ffc93c") if leaf%2==0 else Color("e79a12"))
 for i in range(12):
  var point := c + Vector2(float((i*47)%180)-90,float((i*31)%88)-45)
  var confetti: Color = [Color("f95cdd"),Color("41cfff"),Color("ffd34e")][i%3]
  draw_circle(point,2.0 if i%2==0 else 3.0,confetti)
 var gold := Color("ffcb39")
 var highlight := Color("fff3a0")
 draw_arc(c+Vector2(-32,-12),18,-PI*.82,PI*.50,24,gold,5,true)
 draw_arc(c+Vector2(32,-12),18,PI*.50,PI*1.82,24,gold,5,true)
 draw_colored_polygon(PackedVector2Array([c+Vector2(-32,-34),c+Vector2(32,-34),c+Vector2(26,4),c+Vector2(15,18),c+Vector2(-15,18),c+Vector2(-26,4)]),gold)
 draw_colored_polygon(PackedVector2Array([c+Vector2(-24,-28),c+Vector2(24,-28),c+Vector2(19,1),c+Vector2(12,12),c+Vector2(-12,12),c+Vector2(-19,1)]),Color("f49a08"))
 draw_line(c+Vector2(-30,-34),c+Vector2(30,-34),highlight,3,true)
 draw_rect(Rect2(c+Vector2(-5,18),Vector2(10,14)),gold)
 draw_rect(Rect2(c+Vector2(-23,30),Vector2(46,7)),gold)
 draw_rect(Rect2(c+Vector2(-30,37),Vector2(60,9)),Color("d87d08"))
 var star := PackedVector2Array()
 for i in range(10):
  var r: float=14 if i%2==0 else 6
  star.append(c+Vector2.from_angle(-PI/2+float(i)*PI/5)*r+Vector2(0,-10))
 draw_colored_polygon(star,highlight)
