program Example2;

{$mode objfpc}{$H+}
(**
 * Example 2
 *
 * Handling different events including animation.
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
  fanimimg001,
  fanimimg002,
  fanimimg003;  

var
  lb, btnlb, sliderlb, swlb: Plv_obj_t;
  btn, slider, sw, animimg: Plv_obj_t;

  anim_imgs : array [0..2] of Plv_image_dsc_t;

  NClicks: Word = 0;

//* Procedure when switch value changed */
procedure sw_changed({%H-}e: Plv_event_t);
begin
  if lv_obj_has_state(sw,LV_STATE_CHECKED) then
    lv_obj_set_flag(animimg, LV_OBJ_FLAG_HIDDEN, False)
  else
    lv_obj_set_flag(animimg, LV_OBJ_FLAG_HIDDEN, True);
end;

//* Procedure when slider value changed */
procedure slider_value_changed({%H-}e: Plv_event_t);
begin
  //* Refresh the text */
  lv_label_set_text_fmt(sliderlb, '%'+ LV_PRId32, lv_slider_get_value(slider));
  lv_obj_align_to(sliderlb, slider, LV_ALIGN_OUT_TOP_MID, 0, -15); //*Align top of the slider*/
end;

//* Procedure when clicked on the button */
procedure btn_clicked({%H-}e: Plv_event_t);
begin
  NClicks := NClicks + 1;
  lv_label_set_text(lb, 'Clicked ' + InttoStr(NClicks) + ' times');
end;

//* LVGL code to use in the main program */
procedure LVGL_GUI_2;
begin
  //* Change the active screen's background color */
  lv_obj_set_style_bg_color(lv_screen_active, lv_color_hex($003a57), LongWord(LV_PART_MAIN));
  lv_obj_set_style_text_color(lv_screen_active, lv_color_hex($ffffff), LongWord(LV_PART_MAIN));

  //* Create a label, set its text */
  lb := lv_label_create(lv_screen_active);
  lv_label_set_text(lb, 'Example 2');
  lv_obj_set_pos(lb, 40, 40); //*Set Position*/

  //* Create a button, set its text and assign the clicked event */
  btn := lv_button_create(lv_screen_active);
  btnlb := lv_label_create(btn);
  lv_label_set_text(btnlb, 'Test Button');
  lv_obj_center(btnlb);
  lv_obj_set_pos(btn, 40, 70); //*Set Position*/
  lv_obj_add_event_cb(btn, @btn_clicked, LV_EVENT_CLICKED, nil); //*Assign an event function*/

  //* Create a slider and assign the value changed event */
  slider := lv_slider_create(lv_screen_active());
  lv_obj_set_width(slider, 200);   //*Set the width*/
  lv_obj_set_pos(slider, 40, 220); //*Set Position*/
  lv_obj_add_event_cb(slider, @slider_value_changed, LV_EVENT_VALUE_CHANGED, nil); //*Assign an event function*/

  //* Create a label above the slider */
  sliderlb := lv_label_create(lv_screen_active);
  lv_label_set_text(sliderlb, '0');
  lv_obj_align_to(sliderlb, slider, LV_ALIGN_OUT_TOP_MID, 0, -15); //*Align top of the slider*/

  //* Create a switch */
  sw := lv_switch_create(lv_screen_active);
  lv_obj_add_state(sw, LV_STATE_CHECKED);
  lv_obj_align(sw, LV_ALIGN_TOP_RIGHT, -120, 60); //*Set Position*/

  swlb := lv_label_create(lv_screen_active);
  lv_obj_add_state(sw, LV_STATE_CHECKED);
  lv_label_set_text(swlb, 'Show animation');
  lv_obj_align_to(swlb, sw, LV_ALIGN_OUT_TOP_LEFT, 0, -15); //*Align top of the switch*/
  lv_obj_add_event_cb(sw, @sw_changed, LV_EVENT_VALUE_CHANGED, nil); //*Assign an event function*/

  //* Create animation */
  anim_imgs[0] := @animimg001;
  anim_imgs[1] := @animimg002;
  anim_imgs[2] := @animimg003;

  animimg := lv_animimg_create(lv_screen_active);
  lv_obj_align(animimg, LV_ALIGN_TOP_RIGHT, -40, 120); //*Set Position*/
  lv_animimg_set_src(animimg, @anim_imgs, 3);
  lv_animimg_set_duration(animimg, 1000);
  lv_animimg_set_repeat_count(animimg, LV_ANIM_REPEAT_INFINITE);
  lv_animimg_start(animimg);
end;

//* Main Program */
begin
  //* Initialize the app configuration */
  config := AllocMem(SizeOf(APP_CONFIG));
  
  //* Waiting for drive 'C:\' */
  while not DirectoryExists('C:\') do Sleep (100);  

  //* Initialize display configuration */
  display_init_configuration(config);

  //* Initialize touch configuration */
  touch_init_configuration(config);

  //* Initialize LVGL configuration */
  lvgl_init_configuration(config);

  //* Show LVGL GUI */
  LVGL_GUI_2;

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

