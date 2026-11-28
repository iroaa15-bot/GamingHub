extends SceneTree
func _initialize() -> void: call_deferred("run")
func run() -> void:
 root.get_node("PublishedContent").busy = true
 var policy=root.get_node("RoomAudioPolicy");policy.set_music_enabled(false);policy.set_effects_enabled(false)
 var main = load("res://tests/picture_ui_preview.gd").new()
 root.add_child(main)
 main.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 main.ui_tr = JSON.parse_string(FileAccess.get_file_as_string("res://data/ui_tr.json"))
 main.load_catalog(); main.age_group = "18plus"; main.audience = "youth"
 main.sound_enabled = false; main.reduced_motion = true
 for language in ["ar", "en"]:
  main.selected_language = language
  for index in range(10):
   main.game = -1; main.clear_ui()
   var tile: PanelContainer = load("res://scripts/reference_game_tile.gd").make(main,index,"tiger",false)
   main.root.add_child(tile)
   var action := tile.get_node("GameAction") as Button
   assert(action != null and action.text == main.game_title(index))
   assert(action.has_meta("reference_game_tile"))
   assert(action.get_node("Content/Caption").text == action.text)
   action.pressed.emit()
   await process_frame; await process_frame
   assert(main.game == index)
   var routes := {}
   for control in main.root.find_children("*","Button",true,false):
    if control.has_meta("mode_action"):routes[control.get_meta("mode_action")]=control
   assert(routes.size()==3 and routes.has("friends") and routes.has("offline") and routes.has("games"))
   assert(routes.friends.get_meta("menu_tone")=="teal" and routes.friends.icon!=null)
   assert(routes.offline.get_meta("menu_tone")=="gold" and routes.offline.icon!=null)
   assert(routes.games.get_meta("menu_tone")=="violet")
 print("REFERENCE_GAME_TILE_PASS: 10 actual routes AR/EN")
 main.queue_free();await process_frame
 quit()
