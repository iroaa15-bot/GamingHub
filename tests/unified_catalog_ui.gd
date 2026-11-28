extends SceneTree
func _initialize() -> void: call_deferred("run")
func run() -> void:
 var content=root.get_node("PublishedContent")
 content.busy=true
 var saved_settings: Dictionary=content.settings.duplicate(true)
 # A published primary count previously hid the last four games.
 content.settings={"primary_count":6}
 var main=Control.new()
 root.add_child(main)
 main.set_script(load("res://scripts/main.gd"))
 main.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 main.age_group="18plus"
 main.sound_enabled=false
 main.reduced_motion=true
 main.show_home()
 var grid=main.root.get_node("UnifiedGameCatalog")
 var ids=[]
 for tile in grid.get_children():ids.append(tile.get_meta("game_id"))
 var valid=ids.size()==main.GAMES.size() and ids.count(0)==1
 valid=valid and not main.root.has_node("MoreOriginalGames") and grid.visible
 for id in range(main.GAMES.size()): valid=valid and ids.count(id)==1
 var guess_buttons=0
 for control in main.root.find_children("*","Button",true,false):
  if control.text.contains("خمن صورتك"): guess_buttons+=1
 valid=valid and guess_buttons==1
 main.show_more_games()
 valid=valid and main.root.get_node("UnifiedGameCatalog").get_child_count()==ids.size()
 for language in ["ar","en"]:
  main.selected_language=language
  for scale_value in [1.0,1.5]:
   main.reading_scale=scale_value
   main.show_home_legacy()
   grid=main.root.get_node("UnifiedGameCatalog")
   valid=valid and grid.get_child_count()==10 and grid.visible
   valid=valid and (grid.columns==1 if scale_value>=1.25 else grid.columns==2)
   for tile in grid.get_children():
    var action: Button=tile.get_node("GameAction")
    var caption: Label=action.get_node("Content/Caption")
    valid=valid and action.custom_minimum_size.y>=48 and caption.get_theme_font_size("font_size")>=int(16*scale_value)
 for game in range(main.GAMES.size()):
  main.show_modes(game)
  var actions=[]
  for control in main.root.find_children("*","Button",true,false):
   if control.has_meta("mode_action"):actions.append(control.get_meta("mode_action"))
  valid=valid and actions.size()==3 and actions.has("friends") and actions.has("offline") and actions.has("games")
 print("UNIFIED_CATALOG_UI ",valid," — original catalog; exactly three game routes")
 content.settings=saved_settings
 main.queue_free()
 await process_frame
 quit(0 if valid else 1)
