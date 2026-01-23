program Example4;

{$mode objfpc}{$H+}
(**
 * Example 4
 *
 * Tabview with three tabs, gradient buttons, checkboxes, and a text area with a keyboard.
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
  Ublvgl;

var
  lb1, lb2, btnlb: Plv_obj_t;
  tabview, tab1, tab2, tab3, btn, cb: Plv_obj_t;
  text_ta, oneline_label, kb: Plv_obj_t;

//*Procedure when an event occurs in the Text area*/
procedure ta_event(e: Plv_event_t);
var
  code: lv_event_code_t;
  ta: Plv_obj_t;
begin
  code := lv_event_get_code(e);
  ta := lv_event_get_target_obj(e);

  if (code = LV_EVENT_CLICKED) OR (code = LV_EVENT_FOCUSED) then
  begin
    //*Focus on the clicked text area*/
    if(kb <> nil) then
    begin
      lv_keyboard_set_textarea(kb, ta);
      lv_obj_update_layout(tabview);   //*Be sure the sizes are recalculated*/
      lv_obj_remove_flag(kb, LV_OBJ_FLAG_HIDDEN);
      lv_obj_scroll_to_view_recursive(ta, LV_ANIM_OFF);
      lv_indev_wait_release(lv_event_get_param(e));
    end;
  end
  else if(code = LV_EVENT_DEFOCUSED) then
  begin
    lv_keyboard_set_textarea(kb, nil);
    lv_obj_add_flag(kb, LV_OBJ_FLAG_HIDDEN);
    lv_indev_reset(nil, ta);
  end
  else if(code = LV_EVENT_READY) OR (code = LV_EVENT_CANCEL) then
  begin
    lv_obj_add_flag(kb, LV_OBJ_FLAG_HIDDEN);
    lv_indev_reset(nil, ta);   ///*To forget the last clicked object to make it focusable again*/
  end;
end;

//* LVGL code to use in the main program */
procedure LVGL_GUI_4;
var
  grad_colors : array [0..1] of lv_color_t;

begin
  tabview := lv_tabview_create(lv_screen_active);
  tab1 := lv_tabview_add_tab(tabview, 'Tab 1');
  tab2 := lv_tabview_add_tab(tabview, 'Tab 2');
  tab3 := lv_tabview_add_tab(tabview, 'Tab 3');


  //* Tab1 content */
  lb1 := lv_label_create(tab1);
  lv_label_set_text(lb1, 'Buttons with gradients');

  grad_colors[0] := LV_COLOR_MAKE($26, $a0, $da);
  grad_colors[1] := LV_COLOR_MAKE($31, $47, $55);

  btn := lv_button_create(tab1);
  lv_obj_set_style_bg_color(btn, grad_colors[0], 0);
  lv_obj_set_style_bg_grad_color(btn, grad_colors[1], 0);
  lv_obj_set_style_bg_grad_dir(btn, LV_GRAD_DIR_HOR, 0);
  lv_obj_set_size(btn, 150, 50);
  lv_obj_align(btn, LV_ALIGN_CENTER, 0, -40);

  btnlb := lv_label_create(btn);
  lv_label_set_text(btnlb, 'Horizontal');
  lv_obj_center(btnlb);

  btn := lv_button_create(tab1);
  lv_obj_set_style_bg_color(btn, grad_colors[0], 0);
  lv_obj_set_style_bg_grad_color(btn, grad_colors[1], 0);
  lv_obj_set_style_bg_grad_dir(btn, LV_GRAD_DIR_VER, 0);
  lv_obj_set_size(btn, 150, 50);
  lv_obj_align(btn, LV_ALIGN_CENTER, 0, 40);

  btnlb := lv_label_create(btn);
  lv_label_set_text(btnlb, 'Vertical');
  lv_obj_center(btnlb);

  //* Tab2 content */

  //*Create Flexbox*/
  lv_obj_set_flex_flow(tab2, LV_FLEX_FLOW_COLUMN);
  lv_obj_set_flex_align(tab2, LV_FLEX_ALIGN_CENTER, LV_FLEX_ALIGN_START, LV_FLEX_ALIGN_CENTER);

  lb2 := lv_label_create(tab2);
  lv_label_set_text(lb2, 'Checkboxes with different states');

  cb := lv_checkbox_create(tab2);
  lv_checkbox_set_text(cb, 'Apple');

  cb := lv_checkbox_create(tab2);
  lv_checkbox_set_text(cb, 'Banana');
  lv_obj_add_state(cb, LV_STATE_CHECKED);

  cb := lv_checkbox_create(tab2);
  lv_checkbox_set_text(cb, 'Lemon');
  lv_obj_add_state(cb, LV_STATE_DISABLED);

  cb := lv_checkbox_create(tab2);
  lv_obj_add_state(cb, LV_STATE_CHECKED);
  lv_obj_add_state(cb, LV_STATE_DISABLED);
  lv_checkbox_set_text(cb, 'Melon' + #10 + 'and a new line');


  //* Tab3 content */

  //*Create the one-line mode text area*/
  text_ta := lv_textarea_create(tab3);
  lv_textarea_set_one_line(text_ta, true);
  lv_textarea_set_password_mode(text_ta, false);
  lv_obj_set_width(text_ta, lv_pct(40));
  lv_obj_add_event_cb(text_ta, @ta_event, LV_EVENT_ALL, nil); //*Assign an event function*/
  lv_obj_align(text_ta, LV_ALIGN_TOP_MID, 0, 40);

  //*Create a label and position it above the text box*/
  oneline_label := lv_label_create(tab3);
  lv_label_set_text(oneline_label, 'First Name');
  lv_obj_align_to(oneline_label, text_ta, LV_ALIGN_OUT_TOP_LEFT, 0, 0);

  //*Create a keyboard*/
  kb := lv_keyboard_create(tab3);
  lv_obj_set_size(kb,  LV_HOR_RES, LV_VER_RES div 2);
  lv_obj_add_flag(kb, LV_OBJ_FLAG_HIDDEN);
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
  LVGL_GUI_4;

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

