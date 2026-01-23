program Example1;

{$mode objfpc}{$H+}

(**
 * Example 1
 *
 * It's "Hello World", including an image and with custom colors.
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
  fUltiboLogo; 

var
  lb, lb2, img1: Plv_obj_t;

//* LVGL GUI code to use in the main program */
procedure LVGL_GUI_1;
begin
  //* Change the active screen's background color */
  lv_obj_set_style_bg_color(lv_screen_active, lv_color_hex($003a57), LongWord(LV_PART_MAIN));
  lv_obj_set_style_text_color(lv_screen_active, lv_color_hex($ffffff), LongWord(LV_PART_MAIN));

  //* Create a white label, set its text and align it to the center */
  lb := lv_label_create(lv_screen_active);
  lv_label_set_text(lb, 'Hello from Ultibo');
  lv_obj_align(lb, LV_ALIGN_CENTER, 0, -60);

  //* Create a image and align it to the center */
  img1 := lv_image_create(lv_screen_active);
  lv_image_set_src(img1, @UltiboLogo);
  lv_obj_align(img1, LV_ALIGN_CENTER, 0, 0);

  //* Create a white label, set its text and align it to the center */
  lb2 := lv_label_create(lv_screen_active);
  lv_label_set_text(lb2, '2026');
  lv_obj_align(lb2, LV_ALIGN_CENTER, 0, 60);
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
  LVGL_GUI_1;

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

