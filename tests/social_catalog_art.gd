extends SceneTree
const SocialArt=preload("res://scripts/social_catalog_art.gd")
func _initialize() -> void: call_deferred("run")
func run() -> void:
 root.content_scale_size=Vector2i(360,810)
 root.size=Vector2i(360,810)
 root.get_node("PublishedContent").busy=true
 var main=load("res://tests/picture_ui_preview.gd").new()
 root.add_child(main)
 main.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 main.ui_tr=JSON.parse_string(FileAccess.get_file_as_string("res://data/ui_tr.json"))
 main.load_catalog();main.age_group="18plus";main.sound_enabled=false;main.reduced_motion=true
 for lang in ["ar","en"]:
  for scale_value in [1.0,1.5]:
   main.selected_language=lang;main.reading_scale=scale_value;main.show_home_legacy()
   var grid: GridContainer=main.root.get_node("SocialGameCatalog")
   assert(grid.get_child_count()==6)
   for index in range(6):
    var button: Button=grid.get_child(index)
    assert(not button.text.is_empty() and not button.pressed.get_connections().is_empty())
    assert(button.icon!=null and button.get_meta("social_game_id")==index and button.get_meta("social_catalog_art")==index)
    assert(button.custom_minimum_size.y>=72 and button.get_theme_font_size("font_size")>=16*scale_value)
   # The real home screen styles all buttons after creating the grid.
   load("res://scripts/visual_skin.gd").compact_menu(main.root)
   for index in range(6):
    var button: Button=grid.get_child(index)
    assert(button.icon!=null and button.get_meta("social_catalog_art")==index)
    assert(button.get_theme_font_size("font_size")>=16*scale_value)
   var scroll: ScrollContainer=main.root.get_parent().get_parent()
   await process_frame;await process_frame
   scroll.ensure_control_visible(grid)
   await process_frame;await process_frame;await RenderingServer.frame_post_draw
   var target: String="user://social-"+lang+"-"+str(scale_value)+".png"
   for arg in OS.get_cmdline_user_args():
    if arg.begins_with("--capture-dir="):target=arg.trim_prefix("--capture-dir=").path_join("social-"+lang+"-"+str(scale_value)+".png")
   assert(root.get_texture().get_image().save_png(target)==OK)
 main.queue_free();await process_frame
 print("SOCIAL_CATALOG_ART_PASS: six real buttons, routes preserved, AR/EN and large text")
 quit()
