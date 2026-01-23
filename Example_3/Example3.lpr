program Example3;

{$mode objfpc}{$H+}
(**
 * Example 3
 *
 * Tabview with three tabs, use of animated GIF, custom fonts and arc.
 *
 *)

uses
  initunit,
  RaspberryPi3,
  GlobalConfig,
  GlobalConst,
  GlobalTypes,
  Platform,
  Threads,
  SysUtils,
  Classes,
  SysCalls,
  Uhlvgl,
  Ublvgl,
  fbulb;  

{$I fLato_Font.inc}

var
  lb1, lb2, lb3, arclb: Plv_obj_t;
  tabview, tab1, tab2, tab3, imgGif, roller1, arc : Plv_obj_t;

  myfont1, myfont2: Plv_font_t;

//* Procedure when arc value changed */
procedure arc_changed(e: Plv_event_t);
var
  arcz, labelz : Plv_obj_t;
begin
  arcz := lv_event_get_target_obj(e);
  labelz := Plv_obj_t(lv_event_get_user_data(e));

  lv_label_set_text_fmt(labelz, '%' + LV_PRId32 + '%%', lv_arc_get_value(arcz));

  //*Rotate the label to the current position of the arc*/
  lv_arc_rotate_obj_to_angle(arcz, labelz, 25);
end;

//* LVGL code to use in the main program */
procedure LVGL_GUI_3;
begin
  //* Tabview with three tabs */
  tabview := lv_tabview_create(lv_screen_active);
  tab1 := lv_tabview_add_tab(tabview, 'Tab 1');
  tab2 := lv_tabview_add_tab(tabview, 'Tab 2');
  tab3 := lv_tabview_add_tab(tabview, 'Tab 3');

  //* Tab1 Content */
  myfont1 := lv_tiny_ttf_create_data(@lato_font[0], length(lato_font), 20);

  lb1 := lv_label_create(tab1);
  lv_obj_set_style_text_font(lb1,myfont1,0);
  lv_label_set_text(lb1, 'Text using the "Lato" font. Año 2026');

  imgGif := lv_gif_create(tab1);
  lv_gif_set_color_format(imgGif, LV_COLOR_FORMAT_ARGB8888);
  lv_gif_set_src(imgGif, @bulb);
  lv_obj_center(imgGif);

  //* Tab2 Content */
  myfont2 := lv_freetype_font_create('C:\Ubuntu-Medium.ttf',LV_FREETYPE_FONT_RENDER_MODE_BITMAP,24,LV_FREETYPE_FONT_STYLE_NORMAL);

  lb2 := lv_label_create(tab2);
  lv_obj_set_style_text_font(lb2,myfont2,0);
  lv_label_set_text(lb2, 'Text using the "Ubuntu-Medium" font');

  roller1 := lv_roller_create(tab2);
  lv_roller_set_visible_row_count(roller1, 4);
  lv_roller_set_options(roller1,'Sunday'+#10 + 'Monday'+#10 +'Tuesday'+#10 +'Wednesday'+#10 +'Thursday'+#10 +'Friday'+#10 +'Saturday',LV_ROLLER_MODE_NORMAL);
  lv_obj_center(roller1);

  //* Tab3 Content */
  lb3 := lv_label_create(tab3);
  lv_label_set_text(lb3, 'Label with multiple lines:' + #10 + 'Arc Usage');

  arclb := lv_label_create(tab3);

  arc := lv_arc_create(tab3);
  lv_obj_set_size(arc, 150, 150);
  lv_arc_set_rotation(arc, 135);
  lv_arc_set_bg_angles(arc, 0, 270);
  lv_arc_set_value(arc, 10);
  lv_obj_center(arc);
  lv_obj_add_event_cb(arc, @arc_changed, LV_EVENT_VALUE_CHANGED, arclb);

  //*Manually update the label for the first time*/
  lv_obj_send_event(arc, LV_EVENT_VALUE_CHANGED, nil);
end;

//* Main Program */
begin
  //* Initialize the app configuration */
  config := AllocMem(SizeOf(APP_CONFIG));

  //* Waiting for drive "C:\" */
  while not DirectoryExists('C:\') do Sleep (100);

  //* Initialize display configuration */
  display_init_configuration(config);

  //* Initialize touch configuration */
  touch_init_configuration(config);

  //* Initialize LVGL configuration */
  lvgl_init_configuration(config);

  //* Show LVGL GUI */
  LVGL_GUI_3;

  //* Start the LVGL tick thread */
  pthread_create(@tick_thread, nil, @lvgl_tick_thread, nil);

  //* Start the main loop, running the LVGL timer */
  while True do
  begin
    //* Process LVGL events */
    time_till_next := lv_timer_handler();

    //* Wait for next event time */
    usleep(time_till_next*1000);
  end;

  //* Halt the main thread if we return */
  ThreadHalt(0);
end.

