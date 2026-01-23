unit UhLVGL;

{$mode objfpc}{$H+}

(** 
*
* Ultibo LVGL handling 
*
* Based on the source code implemented by Ultibo API
* All credit goes to the Ultibo team
* https://github.com/ultibohub/API/blob/master/samples/advanced/lvgl_demo/lvgldemo.c
*
*)

interface

uses
  GlobalConfig,
  GlobalConst,
  Platform,
  Threads,
  Framebuffer,
  SysUtils,
  Classes,
  SysCalls,
  Console,
  Mouse,
  Touch,
  Keyboard,
  //RPiFT5406, //Official 7" Touch Controller
  UbLVGL;
  

(* App configuration structure
 *
 * Instead of declaring global variables for various pieces of information
 * like the display size and depth, rendering buffers and the mouse or touch
 * device we utilize the capability of LVGL to attach a data parameter to
 * many objects and pass that too us when it calls the various device callback
 * functions. We can use the data parameter to obtain the information we need
 * during the callback and avoid the problems caused by global variables
 *)
type
  APP_CONFIG = record
    display_device: PFramebufferDevice;
    display_properties: TFramebufferProperties;

    display_width: Integer;
    display_height: Integer;
    display_depth: Integer;
    display_bytes_per_pixel: Integer;

    display_buffer_bytes: LongWord;
    display_render_buf1: Pointer;
    display_render_buf2: Pointer;
    display_driver: Plv_display_t;

    touch_device: PTouchDevice;
    touch_properties: TTouchProperties;

    touch_max_x: LongWord;
    touch_max_y: LongWord;

    touch_use_mouse: Boolean;
    touch_show_cursor: Boolean;
    touch_config_delay: LongWord;
    touch_scaling_x: Double;
    touch_scaling_y: Double;
    touch_last_x: Integer;
    touch_last_y: Integer;

    touch_driver: Plv_indev_t;

    keyboard_last_key: LongWord;

    keyboard_driver: Plv_indev_t;
  end;
  PAPP_CONFIG = ^APP_CONFIG;

var
  config: PAPP_CONFIG;

  tick_thread: pthread_t;
  time_till_next: Longword;
  
  function lvgl_tick_thread({%H-}arg: Pointer): Pointer; cdecl;
  
  function display_init_configuration(config: PAPP_CONFIG): Boolean;
  function lvgl_init_configuration(config: PAPP_CONFIG): Boolean;
  function touch_init_configuration(config: PAPP_CONFIG): Boolean;
  

implementation

//* LVGL keyboard read callback, called periodically to determine if any keyboard events have occurred */
procedure keyboard_read_callback(indev: Plv_indev_t; data: Plv_indev_data_t);
var
  key: LongWord;
  state: lv_indev_state_t;
  config: PAPP_CONFIG;

begin
  //* Recover our configuration as user data */
  config := PAPP_CONFIG(lv_indev_get_user_data(indev));

  //* Check for keypress */
  if (ConsoleKeypressed) then
  begin
    //* Get key press */
    key := Byte(ConsoleReadKey);
    if (key <> 0) then
    begin
      //* Store key press */
      data^.key := key;
      data^.state := LV_INDEV_STATE_PRESSED;
    end
    else
    begin
      //* Get extended key */
      key := Byte(ConsoleReadKey);

      //* Translate extended key */
      case key of
        $48:
           begin
     	     key := LongWord(LV_KEY_UP);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	$50:
           begin
     	     key := LongWord(LV_KEY_DOWN);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
        $4D:
           begin
     	     key := LongWord(LV_KEY_RIGHT);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	$4B:
           begin
     	     key := LongWord(LV_KEY_LEFT);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	//KEY_CODE_ESCAPE:
        //begin
  	//  key := LongWord(LV_KEY_ESC);
  	//  state := LV_INDEV_STATE_PRESSED;
        //end;
	$53:
           begin
     	     key := LongWord(LV_KEY_DEL);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	//KEY_CODE_BACKSPACE:
        //begin
  	//  key := LongWord(LV_KEY_BACKSPACE);
  	//  state := LV_INDEV_STATE_PRESSED;
        //end;
	KEY_CODE_ENTER:
           begin
     	     key := LongWord(LV_KEY_ENTER);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	//KEY_CODE_TAB:
        //begin
  	//  key := LongWord(LV_KEY_NEXT);
  	//  state := LV_INDEV_STATE_PRESSED;
        //end;
	$0F:
           begin
     	     key := LongWord(LV_KEY_PREV);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	$47:
           begin
     	     key := LongWord(LV_KEY_HOME);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	$4F:
           begin
     	     key := LongWord(LV_KEY_END);
     	     state := LV_INDEV_STATE_PRESSED;
           end;
	else
           begin
     	     key := config^.keyboard_last_key;
     	     state := LV_INDEV_STATE_RELEASED;
           end;
        end;

        //* Store extended key */
	data^.key := key;
	data^.state := state;
      end;

      //* Update last key */
      config^.keyboard_last_key := key;
    end
  else
  begin
    //* Store key release */
    data^.key := config^.keyboard_last_key;
    data^.state := LV_INDEV_STATE_RELEASED;

    //* Clear last key */
    config^.keyboard_last_key := 0;
  end;
end;


//* LVGL touch read callback, called periodically to determine if any touch events have occurred */
procedure touch_read_callback(indev: Plv_indev_t; data: Plv_indev_data_t);
var
  mousedata : TMouseData;
  status, count : LongWord;
  scaling_x, scaling_y : Double;
  config: PAPP_CONFIG;

begin
  //* Recover our configuration as user data */
  config := PAPP_CONFIG(lv_indev_get_user_data(indev));

  while True do
  begin
    //* Perform a non blocking read from the mouse event queue */
    status := MouseReadEx(@mousedata, SizeOf(TMouseData), MOUSE_FLAG_NON_BLOCK, {%H-}count);
    if status <> ERROR_SUCCESS then Break;

    //* Check for absolute X value */
    if (mousedata.buttons AND MOUSE_ABSOLUTE_X) <> 0 then
    begin
      scaling_x := (mousedata.maximumx / config^.display_width);
      if (scaling_x <= 0) then scaling_x := 1.0;
      config^.touch_last_x := Trunc(mousedata.offsetx / scaling_x);
    end
    else
      config^.touch_last_x += mousedata.offsetx;

    //* Check for X value outside display */
    if (config^.touch_last_x < 0) then config^.touch_last_x := 0;
    if (config^.touch_last_x >= config^.display_width) then config^.touch_last_x := config^.display_width - 1;

    //* Check for absolute Y value */
    if (mousedata.buttons AND MOUSE_ABSOLUTE_Y) <> 0 then
    begin
      scaling_y := (mousedata.maximumy / config^.display_height);
      if (scaling_y <= 0) then scaling_y := 1.0;
      config^.touch_last_y := Trunc(mousedata.offsety / scaling_y);
    end
    else
      config^.touch_last_y += mousedata.offsety;

    //* Check for Y value outside display */
    if (config^.touch_last_y < 0) then config^.touch_last_y := 0;
    if (config^.touch_last_y >= config^.display_height) then config^.touch_last_y := config^.display_height - 1;

    //* Update the current touch state */
    if (mousedata.buttons AND (MOUSE_LEFT_BUTTON OR MOUSE_TOUCH_BUTTON)) <> 0  then
      data^.state := LV_INDEV_STATE_PRESSED
    else
      data^.state := LV_INDEV_STATE_RELEASED;

    //* Update the current touch X and Y */
    data^.point.x := config^.touch_last_x;
    data^.point.y := config^.touch_last_y;
  end;

  //* Show the cursor if needed */
  if config^.touch_show_cursor then FramebufferDeviceUpdateCursor(config^.display_device,True,config^.touch_last_x,config^.touch_last_y,False);
end;

//* LVGL display flush callback, called whenever an area of the UI needs to be written to the display */
procedure display_flush_callback(disp: Plv_display_t; const area: Plv_area_t; px_map: PByte);
var
  act_x1, act_x2, act_y1, act_y2 : integer;
  config: PAPP_CONFIG;

begin
  //* Recover our configuration as user data */
  config := PAPP_CONFIG(lv_display_get_user_data(disp));

  //* Check for valid parameters */
  if( (config^.display_device = nil) or (area^.x2 < 0) or (area^.y2 < 0) or (area^.x1 > config^.display_width - 1) or
      (area^.y1 > config^.display_height - 1) ) then
  begin
    lv_display_flush_ready(disp);
    Exit;
  end;

  //* Clip the drawing area to the screen */
  if area^.x1 < 0 then act_x1 := 0 else act_x1 := area^.x1;
  if area^.y1 < 0 then act_y1 := 0 else act_y1 := area^.y1;
  if area^.x2 > config^.display_width - 1 then act_x2 := config^.display_width - 1 else act_x2 := area^.x2;
  if area^.y2 > config^.display_height - 1 then act_y2 := config^.display_height - 1 else act_y2 := area^.y2;

  //* Render the entire buffer to the display device using DMA */
  FramebufferDevicePutRect(config^.display_device, act_x1, act_y1, px_map, (act_x2 - act_x1 + 1), (act_y2 - act_y1 + 1), 0, FRAMEBUFFER_FLAG_DMA);

  //* Show the cursor if needed */
  if config^.touch_show_cursor then FramebufferDeviceUpdateCursor(config^.display_device,True,config^.touch_last_x,config^.touch_last_y,False);

  //* Indicate to LVGL we are ready with the flushing */
  lv_display_flush_ready(disp);
end;

//* LVGL tick thread (See: https://docs.lvgl.io/9.4/details/integration/overview/connecting_lvgl.html#tick-interface) */
function lvgl_tick_thread({%H-}arg: Pointer): Pointer; cdecl;
begin
  ThreadSetName(GetCurrentThreadId,'LVGL Tick');

  while True do
  begin
    //* Sleep for 5 milliseconds */
    usleep(5000);

    //* Tell LVGL that 5 milliseconds have elapsed */
    lv_tick_inc(5);
  end;

  Result := nil;
end;

//* Initialize display configuration and determine display properties */
function display_init_configuration(config: PAPP_CONFIG): Boolean;
begin
  Result:= False;

  //* Get default framebuffer device */
  config^.display_device:=FramebufferDeviceGetDefault;
  if config^.display_device = nil then Result:= False;

  //* Get the default framebuffer device */
  if FramebufferDeviceGetProperties(config^.display_device,@config^.display_properties) <> ERROR_SUCCESS then Result:= False;

  //* Store the display configuration */
  config^.display_width:=config^.display_properties.PhysicalWidth;
  config^.display_height:=config^.display_properties.PhysicalHeight;
  config^.display_depth:=config^.display_properties.Depth;
  config^.display_bytes_per_pixel:=config^.display_properties.Depth shr 3;

  Result := True;
end;

//* Initialize the LVGL configuration including display, touch and keyboard drivers */
function lvgl_init_configuration(config: PAPP_CONFIG): Boolean;
begin
  Result := False;

  //* Initialize LVGL */
  lv_init;

  //* Determine the render buffer size (1/10 of screen size) */
  config^.display_buffer_bytes := Trunc((config^.display_width * config^.display_bytes_per_pixel) * (config^.display_height * config^.display_bytes_per_pixel) /10);

  //* Allocate render buffers */
  if DMAAvailable then
  begin
    config^.display_render_buf1 := DMAAllocateBuffer(config^.display_buffer_bytes);
    config^.display_render_buf2 := nil;
  end
  else
  begin
    config^.display_render_buf1 := GetMem(config^.display_buffer_bytes);
    config^.display_render_buf2 := nil;
  end;

  //* Initialize the display driver */
  //* Basic initialization, horizontal and vertical resolution */
  config^.display_driver := lv_display_create(config^.display_width, config^.display_height);
  //* Set the callback function */
  lv_display_set_flush_cb(config^.display_driver, @display_flush_callback);
  //* Assign the draw buffers to the display */
  lv_display_set_buffers(config^.display_driver, config^.display_render_buf1, config^.display_render_buf2, config^.display_buffer_bytes, LV_DISPLAY_RENDER_MODE_PARTIAL);
  //* Store our configuration as user data */
  lv_display_set_user_data(config^.display_driver, config);

  //* Initialize the touch driver */
  //* Basic initialization*/
  config^.touch_driver := lv_indev_create;
  //* Touch pad is a pointer-like device */
  lv_indev_set_type(config^.touch_driver, LV_INDEV_TYPE_POINTER);
  //* Set the driver callback function */
  lv_indev_set_read_cb(config^.touch_driver, @touch_read_callback);
  //* Store our configuration as user data */
  lv_indev_set_user_data(config^.touch_driver, config);
  //* By default the Raspberry Pi uses the same ARGB8888 (COLOR_FORMAT_ARGB32 in Ultibo) format as LVGL */
  //* Some displays require a color format other than ARGB888 */
  //lv_display_set_color_format(config^.display_driver, LV_COLOR_FORMAT_RGB565_SWAPPED);

  //* Initialize keyboard driver */
  //* Basic initialization */
  config^.keyboard_driver := lv_indev_create;
  //* Keyboard is a keypad-like device */
  lv_indev_set_type(config^.keyboard_driver, LV_INDEV_TYPE_KEYPAD);
  //* Set the driver callback function */
  lv_indev_set_read_cb(config^.keyboard_driver, @keyboard_read_callback);
  //* Store our configuration as user data */
  lv_indev_set_user_data(config^.keyboard_driver, config);

  Result := True;
end;

//* Initialize the touch configuration and determine touch properties */
function touch_init_configuration(config: PAPP_CONFIG): Boolean;
begin
  Result := False;

  //* Determine whether the cursor should be displayed */
  config^.touch_show_cursor := True;
  config^.touch_device := TouchDeviceGetDefault;
  if config^.touch_device <> nil then
  begin
    if TouchDeviceProperties(config^.touch_device,@config^.touch_properties) = ERROR_SUCCESS then
    begin
      //* Save the maximum X and Y values from the touch device */
      config^.touch_max_x := config^.touch_properties.maxx;
      config^.touch_max_y := config^.touch_properties.maxy;

      //* Don't show the cursor for a touch device */
      config^.touch_show_cursor := False;
    end;
  end;

  //* Setup last position */
  config^.touch_last_x := config^.display_width div 2;
  config^.touch_last_y := config^.display_height div 2;

  if config^.touch_show_cursor then
  begin
    FramebufferDeviceSetCursor(config^.display_device,0,0,0,0,nil,0);
    FramebufferDeviceUpdateCursor(config^.display_device, True, config^.touch_last_x, config^.touch_last_y, False);
  end;

  Result := True;
end; 
  
 
end.
