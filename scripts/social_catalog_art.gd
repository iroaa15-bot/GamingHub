extends RefCounted
## Presentation only: the caller supplies an existing social-game button.
## No routes, game availability or permissions are changed here.
const VisualSkinRef = preload("res://scripts/visual_skin.gd")
static var _icons: Dictionary = {}

const ICON_PATHS: Array[String] = [
 "<path d='M32 51 13 34C3 23 17 10 27 20l5 5 5-5c10-10 24 3 14 14Z' fill='#ff6b9f' stroke='#fff3c0' stroke-width='3'/>",
 "<path d='M8 14q12 7 23 0v17q-3 11-12 13Q8 41 8 31Z' fill='#53daff' stroke='#fff' stroke-width='2'/><path d='M33 22q11 5 22 0v15q-3 10-11 11-8-2-11-11Z' fill='#ff647e' stroke='#fff' stroke-width='2'/><path d='M13 25h5m5 0h5M13 33q7 7 14 0M37 31h4m5 0h4M38 40q6-5 12 0' fill='none' stroke='#17255d' stroke-width='3' stroke-linecap='round'/>",
 "<circle cx='32' cy='22' r='8' fill='#fff2b4'/><circle cx='15' cy='26' r='6' fill='#7eeaff'/><circle cx='49' cy='26' r='6' fill='#ffb0dd'/><path d='M19 48q0-15 13-15t13 15M5 48q0-12 10-12M59 48q0-12-10-12' fill='#73c9ff' stroke='#fff' stroke-width='3' stroke-linecap='round'/>",
 "<path d='m32 8 6 13 14 2-10 10 3 15-13-7-13 7 3-15-10-10 14-2Z' fill='#ffd64d' stroke='#fff9c4' stroke-width='3'/><path d='M24 48v8l8-4 8 4v-8' fill='#ff81ae' stroke='#fff' stroke-width='2'/>",
 "<path d='M9 13h20v35H9z' fill='#39c1ff' stroke='#fff' stroke-width='3'/><path d='M35 13h20v35H35z' fill='#ff6089' stroke='#fff' stroke-width='3'/><path d='m14 30 4 4 7-9M41 24q4-5 8 0 1 4-4 6v3M45 39h.1' fill='none' stroke='#fff' stroke-width='3' stroke-linecap='round'/>",
 "<path d='M10 29h44v7H10zM15 36l-3 15m37-15 3 15' fill='#ffcf65' stroke='#fff' stroke-width='3' stroke-linecap='round'/><path d='M19 16q13-9 26 0l-5 3m5-3-1-6M45 23q-13 8-26 0l5-3m-5 3 1 6' fill='none' stroke='#fff' stroke-width='3' stroke-linecap='round' stroke-linejoin='round'/>"
]

static func icon(index: int) -> Texture2D:
 if index < 0 or index >= ICON_PATHS.size():return null
 if not _icons.has(index):
  var svg: String="<svg xmlns='http://www.w3.org/2000/svg' width='64' height='64' viewBox='0 0 64 64'><defs><linearGradient id='g' x2='1' y2='1'><stop stop-color='#44d9ff'/><stop offset='.48' stop-color='#3045c5'/><stop offset='1' stop-color='#6d1a9e'/></linearGradient></defs><rect x='2' y='2' width='60' height='60' rx='18' fill='url(#g)' stroke='#c3f8ff' stroke-width='2'/>%s</svg>" % ICON_PATHS[index]
  var image:=Image.new()
  if image.load_svg_from_string(svg)!=OK:return null
  _icons[index]=ImageTexture.create_from_image(image)
 return _icons[index]

static func decorate(button: Button, index: int, reading_scale: float = 1.0) -> void:
 var picture:=icon(index)
 if picture==null:return
 VisualSkinRef.decorate_button(button,"violet")
 button.icon=picture
 button.expand_icon=true
 button.icon_alignment=HORIZONTAL_ALIGNMENT_LEFT
 button.add_theme_constant_override("icon_max_width",40 if reading_scale<1.25 else 48)
 button.add_theme_constant_override("h_separation",6)
 button.add_theme_font_size_override("font_size",roundi(16*reading_scale))
 button.set_meta("admin_base_font_size",roundi(16*reading_scale))
 button.custom_minimum_size.y=maxf(button.custom_minimum_size.y,72 if reading_scale<1.25 else 92)
 button.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 button.set_meta("social_catalog_art",index)
