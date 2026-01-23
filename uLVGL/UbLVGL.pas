unit UbLVGL;

{$mode objfpc}{$H+}
{$PACKENUM 1}
{$PACKRECORDS C}
{$notes off}

interface

{$linklib lvgl}
{$linklib m}
{$linklib libfreetype}

{
  Ultibo binding for LVGL v9.
  Done by @rcla
  2026
}
(* v 1.0.12  First version, based on LVGL v9.4.0 *)
(* v 1.0.13  fix anim: lv_anim_enable_t, Add support qrcode and add coordinate functions  *)

const
  LV_SYMBOL_BULLET = #226''#128''#162;
  LV_SYMBOL_AUDIO = #239''#128''#129;
  LV_SYMBOL_VIDEO = #239''#128''#136;
  LV_SYMBOL_LIST = #239''#128''#139;
  LV_SYMBOL_OK = #239''#128''#140;
  LV_SYMBOL_CLOSE = #239''#128''#141;
  LV_SYMBOL_POWER = #239''#128''#145;
  LV_SYMBOL_SETTINGS = #239''#128''#147;
  LV_SYMBOL_HOME = #239''#128''#149;
  LV_SYMBOL_DOWNLOAD = #239''#128''#153;
  LV_SYMBOL_DRIVE = #239''#128''#156;
  LV_SYMBOL_REFRESH = #239''#128''#161;
  LV_SYMBOL_MUTE = #239''#128''#166;
  LV_SYMBOL_VOLUME_MID = #239''#128''#167;
  LV_SYMBOL_VOLUME_MAX = #239''#128''#168;
  LV_SYMBOL_IMAGE = #239''#128''#190;
  LV_SYMBOL_TINT = #239''#129''#131;
  LV_SYMBOL_PREV = #239''#129''#136;
  LV_SYMBOL_PLAY = #239''#129''#139;
  LV_SYMBOL_PAUSE = #239''#129''#140;
  LV_SYMBOL_STOP = #239''#129''#141;
  LV_SYMBOL_NEXT = #239''#129''#145;
  LV_SYMBOL_EJECT = #239''#129''#146;
  LV_SYMBOL_LEFT = #239''#129''#147;
  LV_SYMBOL_RIGHT = #239''#129''#148;
  LV_SYMBOL_PLUS = #239''#129''#167;
  LV_SYMBOL_MINUS = #239''#129''#168;
  LV_SYMBOL_EYE_OPEN = #239''#129''#174;
  LV_SYMBOL_EYE_CLOSE = #239''#129''#176;
  LV_SYMBOL_WARNING = #239''#129''#177;
  LV_SYMBOL_SHUFFLE = #239''#129''#180;
  LV_SYMBOL_UP = #239''#129''#183;
  LV_SYMBOL_DOWN = #239''#129''#184;
  LV_SYMBOL_LOOP = #239''#129''#185;
  LV_SYMBOL_DIRECTORY = #239''#129''#187;
  LV_SYMBOL_UPLOAD = #239''#130''#147;
  LV_SYMBOL_CALL = #239''#130''#149;
  LV_SYMBOL_CUT = #239''#131''#132;
  LV_SYMBOL_COPY = #239''#131''#133;
  LV_SYMBOL_SAVE = #239''#131''#135;
  LV_SYMBOL_BARS = #239''#131''#137;
  LV_SYMBOL_ENVELOPE = #239''#131''#160;
  LV_SYMBOL_CHARGE = #239''#131''#167;
  LV_SYMBOL_PASTE = #239''#131''#170;
  LV_SYMBOL_BELL = #239''#131''#179;
  LV_SYMBOL_KEYBOARD = #239''#132''#156;
  LV_SYMBOL_GPS = #239''#132''#164;
  LV_SYMBOL_FILE = #239''#133''#155;
  LV_SYMBOL_WIFI = #239''#135''#171;
  LV_SYMBOL_BATTERY_FULL = #239''#137''#128;
  LV_SYMBOL_BATTERY_3 = #239''#137''#129;
  LV_SYMBOL_BATTERY_2 = #239''#137''#130;
  LV_SYMBOL_BATTERY_1 = #239''#137''#131;
  LV_SYMBOL_BATTERY_EMPTY = #239''#137''#132;
  LV_SYMBOL_USB = #239''#138''#135;
  LV_SYMBOL_BLUETOOTH = #239''#138''#147;
  LV_SYMBOL_TRASH = #239''#139''#173;
  LV_SYMBOL_EDIT = #239''#140''#132;
  LV_SYMBOL_BACKSPACE = #239''#149''#154;
  LV_SYMBOL_SD_CARD = #239''#159''#130;
  LV_SYMBOL_NEW_LINE = #239''#162''#162;
  LV_SYMBOL_DUMMY = #239''#163''#191;
  LV_TRIGO_SIN_MAX = 32768;
  LV_TRIGO_SHIFT = 15;
  LV_BEZIER_VAL_SHIFT = 10;
  LV_BEZIER_VAL_MAX = (1 shl LV_BEZIER_VAL_SHIFT);
  LV_COORD_TYPE_SHIFT = (29);
  LV_COORD_TYPE_MASK = (3 shl LV_COORD_TYPE_SHIFT);
  LV_COORD_TYPE_PX = (0 shl LV_COORD_TYPE_SHIFT);
  LV_COORD_TYPE_SPEC = (1 shl LV_COORD_TYPE_SHIFT);
  LV_COORD_TYPE_PX_NEG = (3 shl LV_COORD_TYPE_SHIFT);
  LV_COORD_MAX = ((1 shl LV_COORD_TYPE_SHIFT)-1);
  LV_COORD_MIN = (-LV_COORD_MAX);
  LV_PCT_STORED_MAX = (LV_COORD_MAX-1);
  LV_PCT_POS_MAX = (LV_PCT_STORED_MAX div 2);
  LV_LOG_LEVEL_TRACE = 0;
  LV_LOG_LEVEL_INFO = 1;
  LV_LOG_LEVEL_WARN = 2;
  LV_LOG_LEVEL_ERROR = 3;
  LV_LOG_LEVEL_USER = 4;
  LV_LOG_LEVEL_NONE = 5;
  LV_LOG_LEVEL_NUM = 5;
  LV_OPA_MIN = 2;
  LV_OPA_MAX = 253;
  LV_IMAGE_HEADER_MAGIC = ($19);
  LV_IMAGE_FLAGS_USER_MASK = ($FF00);
  LV_STRIDE_AUTO = 0;
  LV_NO_TIMER_READY = $FFFFFFFF;
  LV_ANIM_REPEAT_INFINITE = $FFFFFFFF;
  LV_ANIM_PLAYTIME_INFINITE = $FFFFFFFF;
  LV_ANIM_PAUSE_FOREVER = $FFFFFFFF;

  LV_PRId32 = 'd';
  LV_PRIu32 = 'u';
  LV_PRIx32 = 'x';
  LV_PRId64 = 'lld';
  LV_PRIu64 = 'llu';
  LV_PRIx64 = 'llx';
  LV_BIDI_LRO = #226''#128''#173;
  LV_BIDI_RLO = #226''#128''#174;
  LV_STYLE_SENTINEL_VALUE = $AABBCCDD;
  LV_STYLE_PROP_FLAG_NONE = (0);
  LV_STYLE_PROP_FLAG_INHERITABLE = (1 shl 0);
  LV_STYLE_PROP_FLAG_EXT_DRAW_UPDATE = (1 shl 1);
  LV_STYLE_PROP_FLAG_LAYOUT_UPDATE = (1 shl 2);
  LV_STYLE_PROP_FLAG_PARENT_LAYOUT_UPDATE = (1 shl 3);
  LV_STYLE_PROP_FLAG_LAYER_UPDATE = (1 shl 4);
  LV_STYLE_PROP_FLAG_TRANSFORM = (1 shl 5);
  LV_STYLE_PROP_FLAG_ALL = ($3F);
  LV_SCALE_NONE = 256;

  UINT32_MAX = 4294967295;

  LV_ARRAY_DEFAULT_CAPACITY = 4;
  LV_ARRAY_DEFAULT_SHRINK_RATIO = 2;
  LV_FS_MAX_FN_LENGTH = 64;
  LV_FS_MAX_PATH_LENGTH = 256;
  LV_FS_CACHE_FROM_BUFFER = UINT32_MAX;
  LV_DRAW_UNIT_NONE = 0;
  LV_DRAW_UNIT_IDLE = -1;

  LV_RADIUS_CIRCLE = $7FFF;
  LV_DRAW_LABEL_NO_TXT_SEL = ($FFFF);

  LV_MASK_ID_INV = (-1);
  LV_MASK_MAX_NUM = 1;
  ZERO_MEM_SENTINEL = $a1b2c3d4;
  LV_INV_BUF_SIZE = 32;
  DL_CLEAR = $26000000;
  DL_CLEAR_RGB = $02000000;
  DL_COLOR_RGB = $04000000;
  DL_POINT_SIZE = $0D000000;
  DL_END = $21000000;
  DL_BEGIN = $1F000000;
  DL_DISPLAY = $00000000;
  CLR_COL = $4;
  CLR_STN = $2;
  CLR_TAG = $1;

  LV_INDEV_VECT_HIST_SIZE = 8;
  CODE128_FNC1 = #241;
  CODE128_FNC2 = #242;
  CODE128_FNC3 = #243;
  CODE128_FNC4 = #244;
  FT_RENDER_POOL_SIZE = 16384;
  FT_MAX_MODULES = 32;
  TT_CONFIG_OPTION_SUBPIXEL_HINTING = 2;
  TT_CONFIG_OPTION_MAX_RUNNABLE_OPCODES = 1000000;
  T1_MAX_DICT_DEPTH = 5;
  T1_MAX_SUBRS_CALLS = 16;
  T1_MAX_CHARSTRINGS_OPERANDS = 256;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_X1 = 500;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_Y1 = 400;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_X2 = 1000;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_Y2 = 275;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_X3 = 1667;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_Y3 = 275;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_X4 = 2333;
  CFF_CONFIG_OPTION_DARKENING_PARAMETER_Y4 = 0;
  FROGFS_MAGIC = $474F5246;
  FROGFS_VER_MAJOR = 1;
  FROGFS_VER_MINOR = 0;
  FROGFS_OPEN_RAW = (1 shl 0);

  LV_FS_MAX_PATH_LEN = 256;

  E_OK = 0;
  E_NOT_OK = 1;

  LV_ANIM_OFF = False;
  LV_ANIM_ON = True;

  MAX_CHUNK_SIZE = 255;
  TURBO_BUFFER_SIZE = $6100;
  MAX_CODE_SIZE = 12;
  MAX_COLORS = 256;
  MAX_WIDTH = 480;
  LZW_BUF_SIZE = (6*MAX_CHUNK_SIZE);
  LZW_HIGHWATER = (4*MAX_CHUNK_SIZE);
  FILE_BUF_SIZE = (1 shl MAX_CODE_SIZE);
  PIXEL_FIRST = 0;
  PIXEL_LAST = (1 shl MAX_CODE_SIZE);
  LINK_UNUSED = 5911;
  LINK_END = 5912;
  MAX_HASH = 5003;
  LZW_BUF_SIZE_TURBO = (LZW_BUF_SIZE+(2 shl MAX_CODE_SIZE)+(PIXEL_LAST*2)+MAX_WIDTH);
  LZW_HIGHWATER_TURBO = ((LZW_BUF_SIZE_TURBO*14) div 16);

  LITTLE_ENDIAN_PIXELS = 0;
  BIG_ENDIAN_PIXELS = 1;
  REGISTER_WIDTH = 32;


  LVGL_VERSION_MAJOR = 9;
  LVGL_VERSION_MINOR = 4;
  LVGL_VERSION_PATCH = 0;
  LVGL_VERSION_INFO = '';
  LV_ANIM_TIMELINE_PROGRESS_MAX = $FFFF;


  STB_RECT_PACK_VERSION = 1;
  STBRP__MAXVAL = $7fffffff;
  STBTT_MACSTYLE_DONTCARE = 0;
  STBTT_MACSTYLE_BOLD = 1;
  STBTT_MACSTYLE_ITALIC = 2;
  STBTT_MACSTYLE_UNDERSCORE = 4;
  STBTT_MACSTYLE_NONE = 8;
  JD_SZBUF = 512;
  JD_FORMAT = 0;
  JD_USE_SCALE = 0;
  JD_TBLCLIP = 1;
  JD_FASTDECODE = 1;

  LV_CACHE_ENTRY_FLAG_INVALID = (1 shl 0);
  LV_CACHE_ENTRY_FLAG_DISABLE_DELETE = (1 shl 1);
  LV_CACHE_ENTRY_FLAG_CLASS_CUSTOM = (1 shl 7);
  LV_TXT_COLOR_CMD = '#';
  LV_TXT_ENC_UTF8 = 1;
  LV_TXT_ENC_ASCII = 2;
  LV_TEXT_LEN_MAX = UINT32_MAX;
  VGLITE_HEADER_VERSION = 7;
  VGLITE_VERSION_3_0 = 1;

  VGL_FALSE = 0;
  VGL_TRUE = 1;
  VLC_OP_END = $00;
  VLC_OP_CLOSE = $01;
  VLC_OP_MOVE = $02;
  VLC_OP_MOVE_REL = $03;
  VLC_OP_LINE = $04;
  VLC_OP_LINE_REL = $05;
  VLC_OP_QUAD = $06;
  VLC_OP_QUAD_REL = $07;
  VLC_OP_CUBIC = $08;
  VLC_OP_CUBIC_REL = $09;
  VLC_OP_BREAK = $0A;
  VLC_OP_HLINE = $0B;
  VLC_OP_HLINE_REL = $0C;
  VLC_OP_VLINE = $0D;
  VLC_OP_VLINE_REL = $0E;
  VLC_OP_SQUAD = $0F;
  VLC_OP_SQUAD_REL = $10;
  VLC_OP_SCUBIC = $11;
  VLC_OP_SCUBIC_REL = $12;
  VLC_OP_SCCWARC = $13;
  VLC_OP_SCCWARC_REL = $14;
  VLC_OP_SCWARC = $15;
  VLC_OP_SCWARC_REL = $16;
  VLC_OP_LCCWARC = $17;
  VLC_OP_LCCWARC_REL = $18;
  VLC_OP_LCWARC = $19;
  VLC_OP_LCWARC_REL = $1A;

  VLC_MAX_COLOR_RAMP_STOPS = 256;
  VLC_MAX_GRADIENT_STOPS = 16;
  VLC_GRADIENT_BUFFER_WIDTH = 1024;

  VG_LITE_ERROR = 1;

type
  lv_layout_t = (
    LV_LAYOUT_NONE = 0,
    LV_LAYOUT_FLEX = 1,
    LV_LAYOUT_GRID = 2,
    LV_LAYOUT_LAST = 3);
  Plv_layout_t = ^lv_layout_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_flex_align_t = (
    LV_FLEX_ALIGN_START = 0,
    LV_FLEX_ALIGN_END = 1,
    LV_FLEX_ALIGN_CENTER = 2,
    LV_FLEX_ALIGN_SPACE_EVENLY = 3,
    LV_FLEX_ALIGN_SPACE_AROUND = 4,
    LV_FLEX_ALIGN_SPACE_BETWEEN = 5);
  Plv_flex_align_t = ^lv_flex_align_t;

  lv_flex_flow_t = (
    LV_FLEX_FLOW_ROW = 0,
    LV_FLEX_FLOW_COLUMN = 1,
    LV_FLEX_FLOW_ROW_WRAP = 4,
    LV_FLEX_FLOW_ROW_REVERSE = 8,
    LV_FLEX_FLOW_ROW_WRAP_REVERSE = 12,
    LV_FLEX_FLOW_COLUMN_WRAP = 5,
    LV_FLEX_FLOW_COLUMN_REVERSE = 9,
    LV_FLEX_FLOW_COLUMN_WRAP_REVERSE = 13);
  Plv_flex_flow_t = ^lv_flex_flow_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_grid_align_t = (
    LV_GRID_ALIGN_START = 0,
    LV_GRID_ALIGN_CENTER = 1,
    LV_GRID_ALIGN_END = 2,
    LV_GRID_ALIGN_STRETCH = 3,
    LV_GRID_ALIGN_SPACE_EVENLY = 4,
    LV_GRID_ALIGN_SPACE_AROUND = 5,
    LV_GRID_ALIGN_SPACE_BETWEEN = 6);
  Plv_grid_align_t = ^lv_grid_align_t;

type
  PPUTF8Char = ^PUTF8Char;
  PPInteger = ^PInteger;
  PUInt32 = ^UInt32;
  PInt32 = ^Int32;
  P_lv_event_t = Pointer;
  PP_lv_event_t = ^P_lv_event_t;
  P_lv_theme_t = Pointer;
  PP_lv_theme_t = ^P_lv_theme_t;
  P_lv_anim_timeline_t = Pointer;
  PP_lv_anim_timeline_t = ^P_lv_anim_timeline_t;
  P_lv_font_manager_t = Pointer;
  PP_lv_font_manager_t = ^P_lv_font_manager_t;
  P_lv_fragment_t = Pointer;
  PP_lv_fragment_t = ^P_lv_fragment_t;
  P_lv_fragment_class_t = Pointer;
  PP_lv_fragment_class_t = ^P_lv_fragment_class_t;
  P_lv_fragment_managed_states_t = Pointer;
  PP_lv_fragment_managed_states_t = ^P_lv_fragment_managed_states_t;
  P_lv_profiler_builtin_config_t = Pointer;
  PP_lv_profiler_builtin_config_t = ^P_lv_profiler_builtin_config_t;
  P_lv_rb_node_t = Pointer;
  PP_lv_rb_node_t = ^P_lv_rb_node_t;
  P_lv_rb_t = Pointer;
  PP_lv_rb_t = ^P_lv_rb_t;
  P_lv_event_dsc_t = Pointer;
  PP_lv_event_dsc_t = ^P_lv_event_dsc_t;
  P_lv_fs_file_cache_t = Pointer;
  PP_lv_fs_file_cache_t = ^P_lv_fs_file_cache_t;
  P_lv_image_t = Pointer;
  PP_lv_image_t = ^P_lv_image_t;
  P_lv_animimg_t = Pointer;
  PP_lv_animimg_t = ^P_lv_animimg_t;
  P_lv_arc_t = Pointer;
  PP_lv_arc_t = ^P_lv_arc_t;
  P_lv_arclabel_t = Pointer;
  PP_lv_arclabel_t = ^P_lv_arclabel_t;
  P_lv_label_t = Pointer;
  PP_lv_label_t = ^P_lv_label_t;
  P_lv_bar_anim_t = Pointer;
  PP_lv_bar_anim_t = ^P_lv_bar_anim_t;
  P_lv_bar_t = Pointer;
  PP_lv_bar_t = ^P_lv_bar_t;
  P_lv_button_t = Pointer;
  PP_lv_button_t = ^P_lv_button_t;
  P_lv_buttonmatrix_t = Pointer;
  PP_lv_buttonmatrix_t = ^P_lv_buttonmatrix_t;
  P_lv_calendar_t = Pointer;
  PP_lv_calendar_t = ^P_lv_calendar_t;
  P_lv_canvas_t = Pointer;
  PP_lv_canvas_t = ^P_lv_canvas_t;
  P_lv_chart_series_t = Pointer;
  PP_lv_chart_series_t = ^P_lv_chart_series_t;
  P_lv_chart_cursor_t = Pointer;
  PP_lv_chart_cursor_t = ^P_lv_chart_cursor_t;
  P_lv_chart_t = Pointer;
  PP_lv_chart_t = ^P_lv_chart_t;
  P_lv_checkbox_t = Pointer;
  PP_lv_checkbox_t = ^P_lv_checkbox_t;
  P_lv_dropdown_t = Pointer;
  PP_lv_dropdown_t = ^P_lv_dropdown_t;
  P_lv_dropdown_list_t = Pointer;
  PP_lv_dropdown_list_t = ^P_lv_dropdown_list_t;
  P_lv_imagebutton_src_info_t = Pointer;
  PP_lv_imagebutton_src_info_t = ^P_lv_imagebutton_src_info_t;
  P_lv_imagebutton_t = Pointer;
  PP_lv_imagebutton_t = ^P_lv_imagebutton_t;
  P_lv_keyboard_t = Pointer;
  PP_lv_keyboard_t = ^P_lv_keyboard_t;
  P_lv_led_t = Pointer;
  PP_lv_led_t = ^P_lv_led_t;
  P_lv_line_t = Pointer;
  PP_lv_line_t = ^P_lv_line_t;
  P_lv_menu_load_page_event_data_t = Pointer;
  PP_lv_menu_load_page_event_data_t = ^P_lv_menu_load_page_event_data_t;
  P_lv_menu_history_t = Pointer;
  PP_lv_menu_history_t = ^P_lv_menu_history_t;
  P_lv_menu_t = Pointer;
  PP_lv_menu_t = ^P_lv_menu_t;
  P_lv_menu_page_t = Pointer;
  PP_lv_menu_page_t = ^P_lv_menu_page_t;
  P_lv_msgbox_t = Pointer;
  PP_lv_msgbox_t = ^P_lv_msgbox_t;
  P_lv_roller_t = Pointer;
  PP_lv_roller_t = ^P_lv_roller_t;
  P_lv_scale_section_t = Pointer;
  PP_lv_scale_section_t = ^P_lv_scale_section_t;
  P_lv_scale_t = Pointer;
  PP_lv_scale_t = ^P_lv_scale_t;
  P_lv_slider_t = Pointer;
  PP_lv_slider_t = ^P_lv_slider_t;
  P_lv_span_t = Pointer;
  PP_lv_span_t = ^P_lv_span_t;
  P_lv_spangroup_t = Pointer;
  PP_lv_spangroup_t = ^P_lv_spangroup_t;
  P_lv_textarea_t = Pointer;
  PP_lv_textarea_t = ^P_lv_textarea_t;
  P_lv_spinbox_t = Pointer;
  PP_lv_spinbox_t = ^P_lv_spinbox_t;
  P_lv_switch_t = Pointer;
  PP_lv_switch_t = ^P_lv_switch_t;
  P_lv_table_cell_t = Pointer;
  PP_lv_table_cell_t = ^P_lv_table_cell_t;
  P_lv_table_t = Pointer;
  PP_lv_table_t = ^P_lv_table_t;
  P_lv_tabview_t = Pointer;
  PP_lv_tabview_t = ^P_lv_tabview_t;
  P_lv_tileview_t = Pointer;
  PP_lv_tileview_t = ^P_lv_tileview_t;
  P_lv_tileview_tile_t = Pointer;
  PP_lv_tileview_tile_t = ^P_lv_tileview_tile_t;
  P_lv_win_t = Pointer;
  PP_lv_win_t = ^P_lv_win_t;
  P_lv_3dtexture_t = Pointer;
  PP_lv_3dtexture_t = ^P_lv_3dtexture_t;
  P_lv_gltf_t = Pointer;
  PP_lv_gltf_t = ^P_lv_gltf_t;
  P_lv_gltf_model_t = Pointer;
  PP_lv_gltf_model_t = ^P_lv_gltf_model_t;
  P_lv_observer_t = Pointer;
  PP_lv_observer_t = ^P_lv_observer_t;
  P_lv_subject_increment_dsc_t = Pointer;
  PP_lv_subject_increment_dsc_t = ^P_lv_subject_increment_dsc_t;
  P_lv_monkey_config_t = Pointer;
  PP_lv_monkey_config_t = ^P_lv_monkey_config_t;
  P_lv_ime_pinyin_t = Pointer;
  PP_lv_ime_pinyin_t = ^P_lv_ime_pinyin_t;
  P_lv_file_explorer_t = Pointer;
  PP_lv_file_explorer_t = ^P_lv_file_explorer_t;
  P_lv_barcode_t = Pointer;
  PP_lv_barcode_t = ^P_lv_barcode_t;
  P_lv_qrcode_t = Pointer;
  PP_lv_qrcode_t = ^P_lv_qrcode_t;
  P_lv_freetype_outline_vector_t = Pointer;
  PP_lv_freetype_outline_vector_t = ^P_lv_freetype_outline_vector_t;
  P_lv_freetype_outline_event_param_t = Pointer;
  PP_lv_freetype_outline_event_param_t = ^P_lv_freetype_outline_event_param_t;
  P_lv_fpoint_t = Pointer;
  PP_lv_fpoint_t = ^P_lv_fpoint_t;
  P_lv_matrix_t = Pointer;
  PP_lv_matrix_t = ^P_lv_matrix_t;
  P_lv_vector_path_t = Pointer;
  PP_lv_vector_path_t = ^P_lv_vector_path_t;
  P_lv_vector_gradient_t = Pointer;
  PP_lv_vector_gradient_t = ^P_lv_vector_gradient_t;
  P_lv_vector_fill_dsc_t = Pointer;
  PP_lv_vector_fill_dsc_t = ^P_lv_vector_fill_dsc_t;
  P_lv_vector_stroke_dsc_t = Pointer;
  PP_lv_vector_stroke_dsc_t = ^P_lv_vector_stroke_dsc_t;
  P_lv_vector_path_ctx_t = Pointer;
  PP_lv_vector_path_ctx_t = ^P_lv_vector_path_ctx_t;
  P_lv_draw_vector_dsc_t = Pointer;
  PP_lv_draw_vector_dsc_t = ^P_lv_draw_vector_dsc_t;
  P_lv_xkb_t = Pointer;
  PP_lv_xkb_t = ^P_lv_xkb_t;
  P_lv_libinput_event_t = Pointer;
  PP_lv_libinput_event_t = ^P_lv_libinput_event_t;
  P_lv_libinput_t = Pointer;
  PP_lv_libinput_t = ^P_lv_libinput_t;
  P_lv_draw_sw_unit_t = Pointer;
  PP_lv_draw_sw_unit_t = ^P_lv_draw_sw_unit_t;
  P_lv_draw_sw_mask_common_dsc_t = Pointer;
  PP_lv_draw_sw_mask_common_dsc_t = ^P_lv_draw_sw_mask_common_dsc_t;
  P_lv_draw_sw_mask_line_param_t = Pointer;
  PP_lv_draw_sw_mask_line_param_t = ^P_lv_draw_sw_mask_line_param_t;
  P_lv_draw_sw_mask_angle_param_t = Pointer;
  PP_lv_draw_sw_mask_angle_param_t = ^P_lv_draw_sw_mask_angle_param_t;
  P_lv_draw_sw_mask_radius_param_t = Pointer;
  PP_lv_draw_sw_mask_radius_param_t = ^P_lv_draw_sw_mask_radius_param_t;
  P_lv_draw_sw_mask_fade_param_t = Pointer;
  PP_lv_draw_sw_mask_fade_param_t = ^P_lv_draw_sw_mask_fade_param_t;
  P_lv_draw_sw_mask_map_param_t = Pointer;
  PP_lv_draw_sw_mask_map_param_t = ^P_lv_draw_sw_mask_map_param_t;
  P_lv_draw_sw_blend_dsc_t = Pointer;
  PP_lv_draw_sw_blend_dsc_t = ^P_lv_draw_sw_blend_dsc_t;
  P_lv_draw_sw_blend_fill_dsc_t = Pointer;
  PP_lv_draw_sw_blend_fill_dsc_t = ^P_lv_draw_sw_blend_fill_dsc_t;
  P_lv_draw_sw_blend_image_dsc_t = Pointer;
  PP_lv_draw_sw_blend_image_dsc_t = ^P_lv_draw_sw_blend_image_dsc_t;
  P_lv_rlottie_t = Pointer;
  PP_lv_rlottie_t = ^P_lv_rlottie_t;
  P_lv_ffmpeg_player_t = Pointer;
  PP_lv_ffmpeg_player_t = ^P_lv_ffmpeg_player_t;
  P_lv_opengles_window_t = Pointer;
  PP_lv_opengles_window_t = ^P_lv_opengles_window_t;
  P_lv_opengles_window_texture_t = Pointer;
  PP_lv_opengles_window_texture_t = ^P_lv_opengles_window_texture_t;
  P_lv_iter_t = Pointer;
  PP_lv_iter_t = ^P_lv_iter_t;
  P_lv_circle_buf_t = Pointer;
  PP_lv_circle_buf_t = ^P_lv_circle_buf_t;
  P_lv_xml_component_scope_t = Pointer;
  PP_lv_xml_component_scope_t = ^P_lv_xml_component_scope_t;
  P_lv_xml_parser_state_t = Pointer;
  PP_lv_xml_parser_state_t = ^P_lv_xml_parser_state_t;
  P_lv_xml_load_t = Pointer;
  PP_lv_xml_load_t = ^P_lv_xml_load_t;
  P_lv_cache_entry_t = Pointer;
  PP_lv_cache_entry_t = ^P_lv_cache_entry_t;
  Plv_point_precise_t = ^lv_point_precise_t;
  P_lv_color_filter_dsc_t = ^_lv_color_filter_dsc_t;
  P_lv_draw_buf_t = ^_lv_draw_buf_t;
  P_lv_font_t = ^_lv_font_t;
  P_lv_font_class_t = ^_lv_font_class_t;
  P_lv_font_info_t = ^_lv_font_info_t;
  P_lv_anim_t = ^_lv_anim_t;
  P_lv_array_t = ^_lv_array_t;
  P_lv_fs_drv_t = ^_lv_fs_drv_t;
  Plv_fs_file_t = ^lv_fs_file_t;
  Plv_fs_dir_t = ^lv_fs_dir_t;
  Plv_fs_path_ex_t = ^lv_fs_path_ex_t;
  P_lv_layer_t = ^_lv_layer_t;
  P_lv_draw_image_dsc_t = ^_lv_draw_image_dsc_t;
  P_lv_timer_t = ^_lv_timer_t;
  P_lv_draw_buf_handlers_t = ^_lv_draw_buf_handlers_t;
  P_lv_cache_ops_t = ^_lv_cache_ops_t;
  P_lv_cache_t = ^_lv_cache_t;
  P_lv_cache_class_t = ^_lv_cache_class_t;
  P_lv_cache_slot_size_t = ^_lv_cache_slot_size_t;
  P_lv_draw_task_t = ^_lv_draw_task_t;
  P_lv_draw_mask_t = ^_lv_draw_mask_t;
  P_lv_draw_unit_t = ^_lv_draw_unit_t;
  Plv_layout_dsc_t = ^lv_layout_dsc_t;
  P_lv_global_t = ^_lv_global_t;
  P_lv_group_t = ^_lv_group_t;
  P_lv_obj_class_t = ^_lv_obj_class_t;
  P_lv_hit_test_info_t = ^_lv_hit_test_info_t;
  P_lv_cover_check_info_t = ^_lv_cover_check_info_t;
  P_lv_obj_spec_attr_t = ^_lv_obj_spec_attr_t;
  P_lv_obj_t = ^_lv_obj_t;
  P_lv_obj_style_t = ^_lv_obj_style_t;
  P_lv_obj_style_transition_dsc_t = ^_lv_obj_style_transition_dsc_t;
  P_lv_display_t = ^_lv_display_t;
  P_lv_draw_image_sup_t = ^_lv_draw_image_sup_t;
  P_lv_draw_label_hint_t = ^_lv_draw_label_hint_t;
  P_lv_draw_glyph_dsc_t = ^_lv_draw_glyph_dsc_t;
  P_lv_draw_mask_rect_dsc_t = ^_lv_draw_mask_rect_dsc_t;
  P_lv_image_decoder_args_t = ^_lv_image_decoder_args_t;
  P_lv_image_decoder_t = ^_lv_image_decoder_t;
  P_lv_image_cache_data_t = ^_lv_image_cache_data_t;
  P_lv_image_header_cache_data_t = ^_lv_image_header_cache_data_t;
  P_lv_image_decoder_dsc_t = ^_lv_image_decoder_dsc_t;
  P_lv_indev_t = ^_lv_indev_t;
  Pfrogfs_config_t = ^frogfs_config_t;
  Pfrogfs_stat_t = ^frogfs_stat_t;
  Pfrogfs_dh_t = ^frogfs_dh_t;
  Pfrogfs_fh_t = ^frogfs_fh_t;
  Pfrogfs_head_t = ^frogfs_head_t;
  Pfrogfs_hash_t = ^frogfs_hash_t;
  Pfrogfs_entry_t = ^frogfs_entry_t;
  Pfrogfs_dir_t = ^frogfs_dir_t;
  Pfrogfs_file_t = ^frogfs_file_t;
  Pfrogfs_comp_t = ^frogfs_comp_t;
  Pfrogfs_foot_t = ^frogfs_foot_t;
  Pfrogfs_decomp_funcs_t = ^frogfs_decomp_funcs_t;
  Pgif_file_tag = ^gif_file_tag;
  Pgif_info_tag = ^gif_info_tag;
  Pgif_draw_tag = ^gif_draw_tag;
  Pgif_image_tag = ^gif_image_tag;
  Pstbi_io_callbacks = ^stbi_io_callbacks;
  P_lv_anim_timeline_dsc_t = ^_lv_anim_timeline_dsc_t;
  P_lv_tree_class_t = ^_lv_tree_class_t;
  P_lv_tree_node_t = ^_lv_tree_node_t;

  (**
   * LVGL error codes.
   *)
  lv_result_t = (
    LV_RESULT_INVALID = 0,
    LV_RESULT_OK = 1);
  Plv_result_t = ^lv_result_t;
  lv_uintptr_t = Integer;
  lv_intptr_t = Integer;
  lv_value_precise_t = Integer;

  Plv_fragment_t = Pointer;
  PPlv_fragment_t = ^Plv_fragment_t;
  Plv_fragment_class_t = Pointer;
  PPlv_fragment_class_t = ^Plv_fragment_class_t;
  Plv_fragment_managed_states_t = Pointer;
  PPlv_fragment_managed_states_t = ^Plv_fragment_managed_states_t;
  Plv_profiler_builtin_config_t = Pointer;
  PPlv_profiler_builtin_config_t = ^Plv_profiler_builtin_config_t;
  Plv_rb_node_t = Pointer;
  PPlv_rb_node_t = ^Plv_rb_node_t;
  Plv_rb_t = Pointer;
  PPlv_rb_t = ^Plv_rb_t;

  Plv_event_dsc_t = Pointer;
  PPlv_event_dsc_t = ^Plv_event_dsc_t;

  Plv_cache_entry_t = Pointer;
  PPlv_cache_entry_t = ^Plv_cache_entry_t;
  Plv_fs_file_cache_t = Pointer;
  PPlv_fs_file_cache_t = ^Plv_fs_file_cache_t;

  Plv_image_t = Pointer;
  PPlv_image_t = ^Plv_image_t;
  Plv_animimg_t = Pointer;
  PPlv_animimg_t = ^Plv_animimg_t;
  Plv_arc_t = Pointer;
  PPlv_arc_t = ^Plv_arc_t;
  Plv_arclabel_t = Pointer;
  PPlv_arclabel_t = ^Plv_arclabel_t;
  Plv_label_t = Pointer;
  PPlv_label_t = ^Plv_label_t;
  Plv_bar_anim_t = Pointer;
  PPlv_bar_anim_t = ^Plv_bar_anim_t;
  Plv_bar_t = Pointer;
  PPlv_bar_t = ^Plv_bar_t;
  Plv_button_t = Pointer;
  PPlv_button_t = ^Plv_button_t;
  Plv_buttonmatrix_t = Pointer;
  PPlv_buttonmatrix_t = ^Plv_buttonmatrix_t;
  Plv_calendar_t = Pointer;
  PPlv_calendar_t = ^Plv_calendar_t;
  Plv_canvas_t = Pointer;
  PPlv_canvas_t = ^Plv_canvas_t;
  Plv_chart_series_t = Pointer;
  PPlv_chart_series_t = ^Plv_chart_series_t;
  Plv_chart_cursor_t = Pointer;
  PPlv_chart_cursor_t = ^Plv_chart_cursor_t;
  Plv_chart_t = Pointer;
  PPlv_chart_t = ^Plv_chart_t;
  Plv_checkbox_t = Pointer;
  PPlv_checkbox_t = ^Plv_checkbox_t;
  Plv_dropdown_t = Pointer;
  PPlv_dropdown_t = ^Plv_dropdown_t;
  Plv_dropdown_list_t = Pointer;
  PPlv_dropdown_list_t = ^Plv_dropdown_list_t;
  Plv_imagebutton_src_info_t = Pointer;
  PPlv_imagebutton_src_info_t = ^Plv_imagebutton_src_info_t;
  Plv_imagebutton_t = Pointer;
  PPlv_imagebutton_t = ^Plv_imagebutton_t;
  Plv_keyboard_t = Pointer;
  PPlv_keyboard_t = ^Plv_keyboard_t;
  Plv_led_t = Pointer;
  PPlv_led_t = ^Plv_led_t;
  Plv_line_t = Pointer;
  PPlv_line_t = ^Plv_line_t;
  Plv_menu_load_page_event_data_t = Pointer;
  PPlv_menu_load_page_event_data_t = ^Plv_menu_load_page_event_data_t;
  Plv_menu_history_t = Pointer;
  PPlv_menu_history_t = ^Plv_menu_history_t;
  Plv_menu_t = Pointer;
  PPlv_menu_t = ^Plv_menu_t;
  Plv_menu_page_t = Pointer;
  PPlv_menu_page_t = ^Plv_menu_page_t;
  Plv_msgbox_t = Pointer;
  PPlv_msgbox_t = ^Plv_msgbox_t;
  Plv_roller_t = Pointer;
  PPlv_roller_t = ^Plv_roller_t;
  Plv_scale_section_t = Pointer;
  PPlv_scale_section_t = ^Plv_scale_section_t;
  Plv_scale_t = Pointer;
  PPlv_scale_t = ^Plv_scale_t;
  Plv_slider_t = Pointer;
  PPlv_slider_t = ^Plv_slider_t;
  Plv_span_t = Pointer;
  PPlv_span_t = ^Plv_span_t;
  Plv_spangroup_t = Pointer;
  PPlv_spangroup_t = ^Plv_spangroup_t;
  Plv_textarea_t = Pointer;
  PPlv_textarea_t = ^Plv_textarea_t;
  Plv_spinbox_t = Pointer;
  PPlv_spinbox_t = ^Plv_spinbox_t;
  Plv_switch_t = Pointer;
  PPlv_switch_t = ^Plv_switch_t;
  Plv_table_cell_t = Pointer;
  PPlv_table_cell_t = ^Plv_table_cell_t;
  Plv_table_t = Pointer;
  PPlv_table_t = ^Plv_table_t;
  Plv_tabview_t = Pointer;
  PPlv_tabview_t = ^Plv_tabview_t;
  Plv_tileview_t = Pointer;
  PPlv_tileview_t = ^Plv_tileview_t;
  Plv_tileview_tile_t = Pointer;
  PPlv_tileview_tile_t = ^Plv_tileview_tile_t;
  Plv_win_t = Pointer;
  PPlv_win_t = ^Plv_win_t;
  Plv_3dtexture_t = Pointer;
  PPlv_3dtexture_t = ^Plv_3dtexture_t;
  Plv_gltf_t = Pointer;
  PPlv_gltf_t = ^Plv_gltf_t;
  Plv_gltf_model_t = Pointer;
  PPlv_gltf_model_t = ^Plv_gltf_model_t;
  Plv_observer_t = Pointer;
  PPlv_observer_t = ^Plv_observer_t;
  Plv_subject_increment_dsc_t = Pointer;
  PPlv_subject_increment_dsc_t = ^Plv_subject_increment_dsc_t;
  Plv_monkey_config_t = Pointer;
  PPlv_monkey_config_t = ^Plv_monkey_config_t;
  Plv_ime_pinyin_t = Pointer;
  PPlv_ime_pinyin_t = ^Plv_ime_pinyin_t;
  Plv_file_explorer_t = Pointer;
  PPlv_file_explorer_t = ^Plv_file_explorer_t;
  Plv_barcode_t = Pointer;
  PPlv_barcode_t = ^Plv_barcode_t;
  Plv_qrcode_t = Pointer;
  PPlv_qrcode_t = ^Plv_qrcode_t;
  Plv_freetype_outline_vector_t = Pointer;
  PPlv_freetype_outline_vector_t = ^Plv_freetype_outline_vector_t;
  Plv_freetype_outline_event_param_t = Pointer;
  PPlv_freetype_outline_event_param_t = ^Plv_freetype_outline_event_param_t;
  Plv_fpoint_t = Pointer;
  PPlv_fpoint_t = ^Plv_fpoint_t;
  Plv_matrix_t = Pointer;
  PPlv_matrix_t = ^Plv_matrix_t;
  Plv_vector_path_t = Pointer;
  PPlv_vector_path_t = ^Plv_vector_path_t;
  Plv_vector_gradient_t = Pointer;
  PPlv_vector_gradient_t = ^Plv_vector_gradient_t;
  Plv_vector_fill_dsc_t = Pointer;
  PPlv_vector_fill_dsc_t = ^Plv_vector_fill_dsc_t;
  Plv_vector_stroke_dsc_t = Pointer;
  PPlv_vector_stroke_dsc_t = ^Plv_vector_stroke_dsc_t;
  Plv_vector_path_ctx_t = Pointer;
  PPlv_vector_path_ctx_t = ^Plv_vector_path_ctx_t;
  Plv_draw_vector_dsc_t = Pointer;
  PPlv_draw_vector_dsc_t = ^Plv_draw_vector_dsc_t;
  Plv_xkb_t = Pointer;
  PPlv_xkb_t = ^Plv_xkb_t;
  Plv_libinput_event_t = Pointer;
  PPlv_libinput_event_t = ^Plv_libinput_event_t;
  Plv_libinput_t = Pointer;
  PPlv_libinput_t = ^Plv_libinput_t;
  Plv_draw_sw_unit_t = Pointer;
  PPlv_draw_sw_unit_t = ^Plv_draw_sw_unit_t;
  Plv_draw_sw_mask_common_dsc_t = Pointer;
  PPlv_draw_sw_mask_common_dsc_t = ^Plv_draw_sw_mask_common_dsc_t;
  Plv_draw_sw_mask_line_param_t = Pointer;
  PPlv_draw_sw_mask_line_param_t = ^Plv_draw_sw_mask_line_param_t;
  Plv_draw_sw_mask_angle_param_t = Pointer;
  PPlv_draw_sw_mask_angle_param_t = ^Plv_draw_sw_mask_angle_param_t;
  Plv_draw_sw_mask_radius_param_t = Pointer;
  PPlv_draw_sw_mask_radius_param_t = ^Plv_draw_sw_mask_radius_param_t;
  Plv_draw_sw_mask_fade_param_t = Pointer;
  PPlv_draw_sw_mask_fade_param_t = ^Plv_draw_sw_mask_fade_param_t;
  Plv_draw_sw_mask_map_param_t = Pointer;
  PPlv_draw_sw_mask_map_param_t = ^Plv_draw_sw_mask_map_param_t;
  Plv_draw_sw_blend_dsc_t = Pointer;
  PPlv_draw_sw_blend_dsc_t = ^Plv_draw_sw_blend_dsc_t;
  Plv_draw_sw_blend_fill_dsc_t = Pointer;
  PPlv_draw_sw_blend_fill_dsc_t = ^Plv_draw_sw_blend_fill_dsc_t;
  Plv_draw_sw_blend_image_dsc_t = Pointer;
  PPlv_draw_sw_blend_image_dsc_t = ^Plv_draw_sw_blend_image_dsc_t;

  Plv_rlottie_t = Pointer;
  PPlv_rlottie_t = ^Plv_rlottie_t;
  Plv_ffmpeg_player_t = Pointer;
  PPlv_ffmpeg_player_t = ^Plv_ffmpeg_player_t;
  Plv_opengles_window_t = Pointer;
  PPlv_opengles_window_t = ^Plv_opengles_window_t;
  Plv_opengles_window_texture_t = Pointer;
  PPlv_opengles_window_texture_t = ^Plv_opengles_window_texture_t;
  lv_prop_id_t = Integer;

  Plv_iter_t = Pointer;
  PPlv_iter_t = ^Plv_iter_t;
  Plv_circle_buf_t = Pointer;
  PPlv_circle_buf_t = ^Plv_circle_buf_t;

  Plv_xml_component_scope_t = Pointer;
  PPlv_xml_component_scope_t = ^Plv_xml_component_scope_t;
  Plv_xml_parser_state_t = Pointer;
  PPlv_xml_parser_state_t = ^Plv_xml_parser_state_t;
  Plv_xml_load_t = Pointer;
  PPlv_xml_load_t = ^Plv_xml_load_t;

  _lv_str_symbol_id_t = (
    LV_STR_SYMBOL_BULLET = 0,
    LV_STR_SYMBOL_AUDIO = 1,
    LV_STR_SYMBOL_VIDEO = 2,
    LV_STR_SYMBOL_LIST = 3,
    LV_STR_SYMBOL_OK = 4,
    LV_STR_SYMBOL_CLOSE = 5,
    LV_STR_SYMBOL_POWER = 6,
    LV_STR_SYMBOL_SETTINGS = 7,
    LV_STR_SYMBOL_HOME = 8,
    LV_STR_SYMBOL_DOWNLOAD = 9,
    LV_STR_SYMBOL_DRIVE = 10,
    LV_STR_SYMBOL_REFRESH = 11,
    LV_STR_SYMBOL_MUTE = 12,
    LV_STR_SYMBOL_VOLUME_MID = 13,
    LV_STR_SYMBOL_VOLUME_MAX = 14,
    LV_STR_SYMBOL_IMAGE = 15,
    LV_STR_SYMBOL_TINT = 16,
    LV_STR_SYMBOL_PREV = 17,
    LV_STR_SYMBOL_PLAY = 18,
    LV_STR_SYMBOL_PAUSE = 19,
    LV_STR_SYMBOL_STOP = 20,
    LV_STR_SYMBOL_NEXT = 21,
    LV_STR_SYMBOL_EJECT = 22,
    LV_STR_SYMBOL_LEFT = 23,
    LV_STR_SYMBOL_RIGHT = 24,
    LV_STR_SYMBOL_PLUS = 25,
    LV_STR_SYMBOL_MINUS = 26,
    LV_STR_SYMBOL_EYE_OPEN = 27,
    LV_STR_SYMBOL_EYE_CLOSE = 28,
    LV_STR_SYMBOL_WARNING = 29,
    LV_STR_SYMBOL_SHUFFLE = 30,
    LV_STR_SYMBOL_UP = 31,
    LV_STR_SYMBOL_DOWN = 32,
    LV_STR_SYMBOL_LOOP = 33,
    LV_STR_SYMBOL_DIRECTORY = 34,
    LV_STR_SYMBOL_UPLOAD = 35,
    LV_STR_SYMBOL_CALL = 36,
    LV_STR_SYMBOL_CUT = 37,
    LV_STR_SYMBOL_COPY = 38,
    LV_STR_SYMBOL_SAVE = 39,
    LV_STR_SYMBOL_BARS = 40,
    LV_STR_SYMBOL_ENVELOPE = 41,
    LV_STR_SYMBOL_CHARGE = 42,
    LV_STR_SYMBOL_PASTE = 43,
    LV_STR_SYMBOL_BELL = 44,
    LV_STR_SYMBOL_KEYBOARD = 45,
    LV_STR_SYMBOL_GPS = 46,
    LV_STR_SYMBOL_FILE = 47,
    LV_STR_SYMBOL_WIFI = 48,
    LV_STR_SYMBOL_BATTERY_FULL = 49,
    LV_STR_SYMBOL_BATTERY_3 = 50,
    LV_STR_SYMBOL_BATTERY_2 = 51,
    LV_STR_SYMBOL_BATTERY_1 = 52,
    LV_STR_SYMBOL_BATTERY_EMPTY = 53,
    LV_STR_SYMBOL_USB = 54,
    LV_STR_SYMBOL_BLUETOOTH = 55,
    LV_STR_SYMBOL_TRASH = 56,
    LV_STR_SYMBOL_EDIT = 57,
    LV_STR_SYMBOL_BACKSPACE = 58,
    LV_STR_SYMBOL_SD_CARD = 59,
    LV_STR_SYMBOL_NEW_LINE = 60,
    LV_STR_SYMBOL_DUMMY = 61);
  P_lv_str_symbol_id_t = ^_lv_str_symbol_id_t;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_1 = ^_anonymous_type_1;
  _anonymous_type_1 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_sqrt_res_t = _anonymous_type_1;
  Plv_sqrt_res_t = ^lv_sqrt_res_t;

  (**
   * Represents a point on the screen.
   *)
  P_anonymous_type_2 = ^_anonymous_type_2;
  _anonymous_type_2 = record
  end;

  (**
   * Represents a point on the screen.
   *)
   lv_point_t = record
     x : Int32;
     y : Int32;
   end;
  Plv_point_t = ^lv_point_t;

  lv_point_precise_t = record
    x: lv_value_precise_t;
    y: lv_value_precise_t;
  end;

  (** Represents an area of the screen.*)
  lv_area_t = record
      x1: Int32;
      y1: Int32;
      x2: Int32;
      y2: Int32;
    end;
  Plv_area_t = ^lv_area_t;

  (** Alignments*)
  lv_align_t = (
    LV_ALIGN_DEFAULT = 0,
    LV_ALIGN_TOP_LEFT = 1,
    LV_ALIGN_TOP_MID = 2,
    LV_ALIGN_TOP_RIGHT = 3,
    LV_ALIGN_BOTTOM_LEFT = 4,
    LV_ALIGN_BOTTOM_MID = 5,
    LV_ALIGN_BOTTOM_RIGHT = 6,
    LV_ALIGN_LEFT_MID = 7,
    LV_ALIGN_RIGHT_MID = 8,
    LV_ALIGN_CENTER = 9,
    LV_ALIGN_OUT_TOP_LEFT = 10,
    LV_ALIGN_OUT_TOP_MID = 11,
    LV_ALIGN_OUT_TOP_RIGHT = 12,
    LV_ALIGN_OUT_BOTTOM_LEFT = 13,
    LV_ALIGN_OUT_BOTTOM_MID = 14,
    LV_ALIGN_OUT_BOTTOM_RIGHT = 15,
    LV_ALIGN_OUT_LEFT_TOP = 16,
    LV_ALIGN_OUT_LEFT_MID = 17,
    LV_ALIGN_OUT_LEFT_BOTTOM = 18,
    LV_ALIGN_OUT_RIGHT_TOP = 19,
    LV_ALIGN_OUT_RIGHT_MID = 20,
    LV_ALIGN_OUT_RIGHT_BOTTOM = 21);
  Plv_align_t = ^lv_align_t;

  lv_dir_t = (
    LV_DIR_NONE = 0,
    LV_DIR_LEFT = 1,
    LV_DIR_RIGHT = 2,
    LV_DIR_TOP = 4,
    LV_DIR_BOTTOM = 8,
    LV_DIR_HOR = 3,
    LV_DIR_VER = 12,
    LV_DIR_ALL = 15);
  Plv_dir_t = ^lv_dir_t;
  lv_log_level_t = Integer;
  (**********************
   *      TYPEDEFS
   **********************)
  lv_mem_pool_t = Pointer;

  (**
   * Heap information structure.
   *)
  P_anonymous_type_4 = ^_anonymous_type_4;
  _anonymous_type_4 = record
  end;

  (**
   * Heap information structure.
   *)
  lv_mem_monitor_t = _anonymous_type_4;
  Plv_mem_monitor_t = ^lv_mem_monitor_t;

  lv_opa_t = Integer;
  Plv_opa_t = ^lv_opa_t;

  (**
   * Opacity percentages.
   *)
  _lv_opacity_level_t = (
    LV_OPA_TRANSP = 0,
    LV_OPA_0 = 0,
    LV_OPA_10 = 25,
    LV_OPA_20 = 51,
    LV_OPA_30 = 76,
    LV_OPA_40 = 102,
    LV_OPA_50 = 127,
    LV_OPA_60 = 153,
    LV_OPA_70 = 178,
    LV_OPA_80 = 204,
    LV_OPA_90 = 229,
    LV_OPA_100 = 255,
    LV_OPA_COVER = 255);
  P_lv_opacity_level_t = ^_lv_opacity_level_t;

  lv_color_t = record
     blue : byte;
     green : byte;
     red : byte;
  end;
  Plv_color_t = ^lv_color_t;

  P_anonymous_type_6 = ^_anonymous_type_6;
  _anonymous_type_6 = record
  end;

  lv_color16_t = _anonymous_type_6;
  Plv_color16_t = ^lv_color16_t;

  lv_color32_t = record
     blue : byte;
     green : byte;
     red : byte;
     alpha : byte;
  end;
  Plv_color32_t = ^lv_color32_t;

  lv_color_hsv_t = record
     h : Word;
     s : byte;
     v : byte;
  end;

  lv_color16a_t = record
     lumi : byte;
     alpha : byte;
  end;

  lv_color_format_t = (
    LV_COLOR_FORMAT_UNKNOWN = 0,
    LV_COLOR_FORMAT_RAW = 1,
    LV_COLOR_FORMAT_RAW_ALPHA = 2,
    LV_COLOR_FORMAT_L8 = 6,
    LV_COLOR_FORMAT_I1 = 7,
    LV_COLOR_FORMAT_I2 = 8,
    LV_COLOR_FORMAT_I4 = 9,
    LV_COLOR_FORMAT_I8 = 10,
    LV_COLOR_FORMAT_A8 = 14,
    LV_COLOR_FORMAT_RGB565 = 18,
    (** Not supported by sw renderer yet. *)
    LV_COLOR_FORMAT_ARGB8565 = 19,
    (** Color array followed by Alpha array*)
    LV_COLOR_FORMAT_RGB565A8 = 20,
    (** L8 with alpha >*)
    LV_COLOR_FORMAT_AL88 = 21,
    LV_COLOR_FORMAT_RGB565_SWAPPED = 27,
    LV_COLOR_FORMAT_RGB888 = 15,
    LV_COLOR_FORMAT_ARGB8888 = 16,
    LV_COLOR_FORMAT_XRGB8888 = 17,
    LV_COLOR_FORMAT_ARGB8888_PREMULTIPLIED = 26,
    LV_COLOR_FORMAT_A1 = 11,
    LV_COLOR_FORMAT_A2 = 12,
    LV_COLOR_FORMAT_A4 = 13,
    LV_COLOR_FORMAT_ARGB1555 = 22,
    LV_COLOR_FORMAT_ARGB4444 = 23,
    LV_COLOR_FORMAT_ARGB2222 = 24,
    LV_COLOR_FORMAT_YUV_START = 32,
    LV_COLOR_FORMAT_I420 = 32,
    LV_COLOR_FORMAT_I422 = 33,
    LV_COLOR_FORMAT_I444 = 34,
    LV_COLOR_FORMAT_I400 = 35,
    LV_COLOR_FORMAT_NV21 = 36,
    LV_COLOR_FORMAT_NV12 = 37,
    LV_COLOR_FORMAT_YUY2 = 38,
    LV_COLOR_FORMAT_UYVY = 39,
    LV_COLOR_FORMAT_YUV_END = 39,
    LV_COLOR_FORMAT_PROPRIETARY_START = 48,
    LV_COLOR_FORMAT_NEMA_TSC_START = 48,
    LV_COLOR_FORMAT_NEMA_TSC4 = 48,
    LV_COLOR_FORMAT_NEMA_TSC6 = 49,
    LV_COLOR_FORMAT_NEMA_TSC6A = 50,
    LV_COLOR_FORMAT_NEMA_TSC6AP = 51,
    LV_COLOR_FORMAT_NEMA_TSC12 = 52,
    LV_COLOR_FORMAT_NEMA_TSC12A = 53,
    LV_COLOR_FORMAT_NEMA_TSC_END = 53);
  Plv_color_format_t = ^lv_color_format_t;

  lv_color_filter_cb_t = function(const p1: P_lv_color_filter_dsc_t; p2: lv_color_t; p3: lv_opa_t): lv_color_t; cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_color_filter_dsc_t = record
    filter_cb: lv_color_filter_cb_t;
    user_data: Pointer;
  end;

  lv_color_filter_dsc_t = _lv_color_filter_dsc_t;
  Plv_color_filter_dsc_t = ^lv_color_filter_dsc_t;


  (**********************
   *      TYPEDEFS
   **********************)
  _lvimage_flags_t = (
    (**
     * For RGB map of the image data, mark if it's pre-multiplied with alpha.
     * For indexed image, this bit indicated palette data is pre-multiplied with alpha.
     *)
    LV_IMAGE_FLAGS_PREMULTIPLIED = 1,
    (**
     * The image data is compressed, so decoder needs to decode image firstly.
     * If this flag is set, the whole image will be decompressed upon decode, and
     * `get_area_cb` won't be necessary.
     *)
    LV_IMAGE_FLAGS_COMPRESSED = 8,
    (**
     * The image is allocated from heap, thus should be freed after use.
     *)
    LV_IMAGE_FLAGS_ALLOCATED = 16,
    (**
     * If the image data is malloced and can be processed in place.
     * In image decoder post processing, this flag means we modify it in-place.
     *)
    LV_IMAGE_FLAGS_MODIFIABLE = 32,
    (**
     * The image has custom drawing methods.
     *)
    LV_IMAGE_FLAGS_CUSTOM_DRAW = 64,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER1 = 256,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER2 = 512,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER3 = 1024,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER4 = 2048,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER5 = 4096,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER6 = 8192,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER7 = 16384,
    (**
     * Flags reserved for user, lvgl won't use these bits.
     *)
    LV_IMAGE_FLAGS_USER8 = 32768);
  P_lvimage_flags_t = ^_lvimage_flags_t;
  (**********************
   *      TYPEDEFS
   **********************)
  lv_image_flags_t = _lvimage_flags_t;

  lv_image_compress_t = (
    LV_IMAGE_COMPRESS_NONE = 0,
    (** LVGL custom RLE compression *)
    LV_IMAGE_COMPRESS_RLE = 1,
    LV_IMAGE_COMPRESS_LZ4 = 2);
  Plv_image_compress_t = ^lv_image_compress_t;

  P_anonymous_type_10 = ^_anonymous_type_10;
  _anonymous_type_10 = record
  end;

  P_anonymous_type_11 = ^_anonymous_type_11;
  _anonymous_type_11 = record
  end;

  lv_yuv_plane_t = _anonymous_type_11;

  P_anonymous_type_12 = ^_anonymous_type_12;
  _anonymous_type_12 = record
  end;

  P_anonymous_type_13 = ^_anonymous_type_13;
  _anonymous_type_13 = record
  end;

  P_anonymous_type_14 = ^_anonymous_type_14;
  _anonymous_type_14 = record
  end;

  lv_yuv_buf_t = _anonymous_type_14;

  lv_image_header_t = packed record
    magic: Byte;         //**< Magic number. Must be LV_IMAGE_HEADER_MAGIC*/
    cf: Byte;            //**< Color format: See `lv_color_format_t`*/
    flags: Word;         //**< Image flags, see `lv_image_flags_t`*/

    w: Word;             //**< Width of the image*/
    h: Word;             //**< Heigth of the image*/
    stride: Word;        //**< Number of bytes in a row*/
    reserved_2: Word;    //**< Reserved to be used later*/
  end;
  Plv_image_header_t = ^lv_image_header_t;

  (**
   * Struct to describe a constant image resource.
   * It's similar to lv_draw_buf_t, but the data is constant.
   *)
  lv_image_dsc_t = record
    header : lv_image_header_t;  //**< A header describing the basics of the image*/
    data_size : LongWord;        //**< Size of the image in bytes*/
    data : PByte;                //**< Pointer to the data of the image*/
    reserved : Pointer;      	 //**< A reserved field to make it has same size as lv_draw_buf_t*/
    reserved_2 : Pointer;    	 //**< A reserved field to make it has same size as lv_draw_buf_t*/
  end;  
  Plv_image_dsc_t = ^lv_image_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)

   _lv_draw_buf_t = record
   end;
   lv_draw_buf_t = _lv_draw_buf_t;
   Plv_draw_buf_t = ^lv_draw_buf_t;

  lv_draw_buf_malloc_cb_t = function(size: NativeUInt; color_format: lv_color_format_t): Pointer; cdecl;

  lv_draw_buf_free_cb_t = procedure(draw_buf: Pointer); cdecl;

  lv_draw_buf_copy_cb_t = procedure(dest: Plv_draw_buf_t; const dest_area: Plv_area_t; const src: Plv_draw_buf_t; const src_area: Plv_area_t); cdecl;

  lv_draw_buf_align_cb_t = function(buf: Pointer; color_format: lv_color_format_t): Pointer; cdecl;

  lv_draw_buf_cache_operation_cb_t = procedure(const draw_buf: Plv_draw_buf_t; const area: Plv_area_t); cdecl;

  (** The font format.*)
  lv_font_glyph_format_t = (
    (** Maybe not visible*)
    LV_FONT_GLYPH_FORMAT_NONE = 0,
    (** 1 bit per pixel*)
    LV_FONT_GLYPH_FORMAT_A1 = 1,
    (** 2 bit per pixel*)
    LV_FONT_GLYPH_FORMAT_A2 = 2,
    (** 3 bit per pixel*)
    LV_FONT_GLYPH_FORMAT_A3 = 3,
    (** 4 bit per pixel*)
    LV_FONT_GLYPH_FORMAT_A4 = 4,
    (** 8 bit per pixel*)
    LV_FONT_GLYPH_FORMAT_A8 = 8,
    (** Image format*)
    LV_FONT_GLYPH_FORMAT_IMAGE = 25,
    (** Vectorial format*)
    LV_FONT_GLYPH_FORMAT_VECTOR = 26,
    (** SVG format*)
    LV_FONT_GLYPH_FORMAT_SVG = 27,
    (** Custom format*)
    LV_FONT_GLYPH_FORMAT_CUSTOM = 255);
  Plv_font_glyph_format_t = ^lv_font_glyph_format_t;

  P_anonymous_type_16 = ^_anonymous_type_16;
  _anonymous_type_16 = record
  end;

  (** Describes the properties of a glyph.*)
  P_anonymous_type_17 = ^_anonymous_type_17;
  _anonymous_type_17 = record
  end;

  (** Describes the properties of a glyph.*)
  lv_font_glyph_dsc_t = _anonymous_type_17;
  Plv_font_glyph_dsc_t = ^lv_font_glyph_dsc_t;

  (** The bitmaps might be upscaled by 3 to achieve subpixel rendering.*)
  lv_font_subpx_t = (
    LV_FONT_SUBPX_NONE = 0,
    LV_FONT_SUBPX_HOR = 1,
    LV_FONT_SUBPX_VER = 2,
    LV_FONT_SUBPX_BOTH = 3);
  Plv_font_subpx_t = ^lv_font_subpx_t;

  (** Adjust letter spacing for specific character pairs.*)
  lv_font_kerning_t = (
    LV_FONT_KERNING_NORMAL = 0,
    LV_FONT_KERNING_NONE = 1);
  Plv_font_kerning_t = ^lv_font_kerning_t;

  (** Describe the properties of a font*)
  _lv_font_t = record
  end;
  lv_font_t = _lv_font_t;
  Plv_font_t = ^lv_font_t;

  _lv_font_info_t = record
  end;
  lv_font_info_t = _lv_font_info_t;
  Plv_font_info_t = ^lv_font_info_t;

  _lv_font_class_t = record
    (** Font creation callback function*)
    create_cb: function(const info: Plv_font_info_t; const src: Pointer): Plv_font_t; cdecl;
    (** Font deletion callback function*)
    delete_cb: procedure(font: Plv_font_t); cdecl;
    (** Font source duplication callback function*)
    dup_src_cb: function(const src: Pointer): Pointer; cdecl;
    (** Font source free callback function*)
    free_src_cb: procedure(src: Pointer); cdecl;
  end;
  //=======================================================================================================================================
  //======================================================================
  lv_freetype_font_style_t = (
      LV_FREETYPE_FONT_STYLE_NORMAL = 0,
      LV_FREETYPE_FONT_STYLE_ITALIC = 1 shl 0,
      LV_FREETYPE_FONT_STYLE_BOLD = 1 shl 1
  );

  LV_FT_FONT_STYLE = lv_freetype_font_style_t;

  lv_freetype_font_render_mode_t = (
      LV_FREETYPE_FONT_RENDER_MODE_BITMAP = 0,
      LV_FREETYPE_FONT_RENDER_MODE_OUTLINE = 1
  );

  lv_freetype_outline_t = Pointer;

  lv_freetype_outline_type_t = (
      LV_FREETYPE_OUTLINE_END,
      LV_FREETYPE_OUTLINE_MOVE_TO,
      LV_FREETYPE_OUTLINE_LINE_TO,
      LV_FREETYPE_OUTLINE_CUBIC_TO,
      LV_FREETYPE_OUTLINE_CONIC_TO,
      LV_FREETYPE_OUTLINE_BORDER_START     //* When line width > 0 the border glyph is drawn after the regular glyph */
  );

  lv_freetype_font_src_t = PAnsiChar;

  //=====================================================

  lv_tiny_ttf_font_src_t = record
    path: AnsiString;       //**< Path to the font file*/
    data: Pointer;          //**< Pointer to the font data*/
    data_size: NativeUInt;  //**< Size of the font data*/
    cache_size: NativeUInt; //**< Size of the font cache*/
  end;

  lv_palette_t = (
      LV_PALETTE_RED,
      LV_PALETTE_PINK,
      LV_PALETTE_PURPLE,
      LV_PALETTE_DEEP_PURPLE,
      LV_PALETTE_INDIGO,
      LV_PALETTE_BLUE,
      LV_PALETTE_LIGHT_BLUE,
      LV_PALETTE_CYAN,
      LV_PALETTE_TEAL,
      LV_PALETTE_GREEN,
      LV_PALETTE_LIGHT_GREEN,
      LV_PALETTE_LIME,
      LV_PALETTE_YELLOW,
      LV_PALETTE_AMBER,
      LV_PALETTE_ORANGE,
      LV_PALETTE_DEEP_ORANGE,
      LV_PALETTE_BROWN,
      LV_PALETTE_BLUE_GREY,
      LV_PALETTE_GREY,
      LV_PALETTE_LAST,
      LV_PALETTE_NONE = $ff
  );


  //=======================================================================================================================================================

  (**********************
   *      TYPEDEFS
   **********************)
  lv_tick_get_cb_t = function(): UInt32; cdecl;

  lv_delay_cb_t = procedure(ms: UInt32); cdecl;
  (** Dummy type to make handling easier*)
  lv_ll_node_t = Integer;
  Plv_ll_node_t = ^lv_ll_node_t;

  (** Description of a linked list*)
  P_anonymous_type_18 = ^_anonymous_type_18;
  _anonymous_type_18 = record
  end;

  (** Description of a linked list*)
  lv_ll_t = _anonymous_type_18;
  Plv_ll_t = ^lv_ll_t;

  (**
   * Descriptor of a lv_timer
   *)
  _lv_timer_t = record
  end;
  lv_timer_t = _lv_timer_t;
  Plv_timer_t = ^lv_timer_t;


  (**
   * Timers execute this type of functions.
   *)
  lv_timer_cb_t = procedure(p1: Plv_timer_t); cdecl;

  (**
   * Timer handler resume this type of function.
   *)
  lv_timer_handler_resume_cb_t = procedure(data: Pointer); cdecl;

  lv_anim_enable_t = Boolean;

  (** Describes an animation*)
  _lv_anim_t = record
  end;
  lv_anim_t = _lv_anim_t;
  Plv_anim_t = ^lv_anim_t;

  (** Get the current value during an animation*)
  lv_anim_path_cb_t = function(const a: Plv_anim_t): Int32; cdecl;

  (** Generic prototype of "animator" functions.
   * First parameter is the variable to animate.
   * Second parameter is the value to set.
   * Compatible with `lv_xxx_set_yyy(obj, value)` functions
   * The `x` in `_xcb_t` means it's not a fully generic prototype because
   * it doesn't receive `lv_anim_t *` as its first argument*)
  lv_anim_exec_xcb_t = procedure(p1: Pointer; p2: Int32); cdecl;

  (** Same as `lv_anim_exec_xcb_t` but receives `lv_anim_t *` as the first parameter.
   * It's more consistent but less convenient. Might be used by binding generator functions.*)
  lv_anim_custom_exec_cb_t = procedure(p1: Plv_anim_t; p2: Int32); cdecl;

  (** Callback to call when the animation is ready*)
  lv_anim_completed_cb_t = procedure(p1: Plv_anim_t); cdecl;

  (** Callback to call when the animation really stars (considering `delay`)*)
  lv_anim_start_cb_t = procedure(p1: Plv_anim_t); cdecl;

  (** Callback used when the animation values are relative to get the current value*)
  lv_anim_get_value_cb_t = function(anim: Plv_anim_t): Int32; cdecl;

  (** Callback used when the animation is deleted*)
  lv_anim_deleted_cb_t = procedure(p1: Plv_anim_t); cdecl;

  (** Parameter used when path is custom_bezier *)
  P_anonymous_type_19 = ^_anonymous_type_19;
  _anonymous_type_19 = record
  end;

  (** Parameter used when path is custom_bezier *)
  lv_anim_bezier3_para_t = _anonymous_type_19;

  _lv_anim_path_para_t = record
  end;

  (**
   * Options for text rendering.
   *)
  lv_text_flag_t = (
    LV_TEXT_FLAG_NONE = 0,
    LV_TEXT_FLAG_EXPAND = 1,
    (**Max-width is already equal to the longest line. (Used to skip some calculation)*)
    LV_TEXT_FLAG_FIT = 2,
    (**To prevent overflow, insert breaks between any two characters.
        Otherwise breaks are inserted at word boundaries, as configured via LV_TXT_BREAK_CHARS
        or according to LV_TXT_LINE_BREAK_LONG_LEN, LV_TXT_LINE_BREAK_LONG_PRE_MIN_LEN,
        and LV_TXT_LINE_BREAK_LONG_POST_MIN_LEN.*)
    LV_TEXT_FLAG_BREAK_ALL = 4,
    (**Enable parsing of recolor command*)
    LV_TEXT_FLAG_RECOLOR = 8);
  Plv_text_flag_t = ^lv_text_flag_t;

  (** Label align policy*)
  lv_text_align_t = (
    (** Align text auto*)
    LV_TEXT_ALIGN_AUTO = 0,
    (** Align text to left*)
    LV_TEXT_ALIGN_LEFT = 1,
    (** Align text to center*)
    LV_TEXT_ALIGN_CENTER = 2,
    (** Align text to right*)
    LV_TEXT_ALIGN_RIGHT = 3);
  Plv_text_align_t = ^lv_text_align_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_base_dir_t = (
    LV_BASE_DIR_LTR = 0,
    LV_BASE_DIR_RTL = 1,
    LV_BASE_DIR_AUTO = 2,
    LV_BASE_DIR_NEUTRAL = 32,
    LV_BASE_DIR_WEAK = 33);
  Plv_base_dir_t = ^lv_base_dir_t;

  (**
   * The direction of the gradient.
   *)
  lv_grad_dir_t = (
    (** No gradient (the `grad_color` property is ignored)*)
    LV_GRAD_DIR_NONE = 0,
    (** Simple vertical (top to bottom) gradient*)
    LV_GRAD_DIR_VER = 1,
    (** Simple horizontal (left to right) gradient*)
    LV_GRAD_DIR_HOR = 2,
    (** Linear gradient defined by start and end points. Can be at any angle.*)
    LV_GRAD_DIR_LINEAR = 3,
    (** Radial gradient defined by start and end circles*)
    LV_GRAD_DIR_RADIAL = 4,
    (** Conical gradient defined by center point, start and end angles*)
    LV_GRAD_DIR_CONICAL = 5);
  Plv_grad_dir_t = ^lv_grad_dir_t;

  (**
   * Gradient behavior outside the defined range.
   *)
  lv_grad_extend_t = (
    (** Repeat the same color*)
    LV_GRAD_EXTEND_PAD = 0,
    (** Repeat the pattern*)
    LV_GRAD_EXTEND_REPEAT = 1,
    (** Repeat the pattern mirrored*)
    LV_GRAD_EXTEND_REFLECT = 2);
  Plv_grad_extend_t = ^lv_grad_extend_t;

  (** A gradient stop definition.
   *  This matches a color and a position in a virtual 0-255 scale.
   *)
  P_anonymous_type_20 = ^_anonymous_type_20;
  _anonymous_type_20 = record
  end;

  (** A gradient stop definition.
   *  This matches a color and a position in a virtual 0-255 scale.
   *)
  lv_grad_stop_t = _anonymous_type_20;

  P_anonymous_type_21 = ^_anonymous_type_21;
  _anonymous_type_21 = record
  end;

  P_anonymous_type_22 = ^_anonymous_type_22;
  _anonymous_type_22 = record
  end;

  P_anonymous_type_23 = ^_anonymous_type_23;
  _anonymous_type_23 = record
  end;

  P_anonymous_type_24 = ^_anonymous_type_24;
  _anonymous_type_24 = record
  end;

  (** A descriptor of a gradient. *)
  P_anonymous_type_25 = ^_anonymous_type_25;
  _anonymous_type_25 = record
  end;

  (** A descriptor of a gradient. *)
  lv_grad_dsc_t = _anonymous_type_25;
  Plv_grad_dsc_t = ^lv_grad_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)


  {lv_layout_t = (
    LV_LAYOUT_NONE = 0,
    LV_LAYOUT_LAST = 1);
  Plv_layout_t = ^lv_layout_t;}

  (**
   * Possible options for blending opaque drawings
   *)
  lv_blend_mode_t = (
    (** Simply mix according to the opacity value*)
    LV_BLEND_MODE_NORMAL = 0,
    (** Add the respective color channels*)
    LV_BLEND_MODE_ADDITIVE = 1,
    (** Subtract the foreground from the background*)
    LV_BLEND_MODE_SUBTRACTIVE = 2,
    (** Multiply the foreground and background*)
    LV_BLEND_MODE_MULTIPLY = 3,
    (** Absolute difference between foreground and background*)
    LV_BLEND_MODE_DIFFERENCE = 4);
  Plv_blend_mode_t = ^lv_blend_mode_t;

  (**
   * Some options to apply decorations on texts.
   * 'OR'ed values can be used.
   *)
  lv_text_decor_t = (
    LV_TEXT_DECOR_NONE = 0,
    LV_TEXT_DECOR_UNDERLINE = 1,
    LV_TEXT_DECOR_STRIKETHROUGH = 2);
  Plv_text_decor_t = ^lv_text_decor_t;

  (**
   * Selects on which sides border should be drawn
   * 'OR'ed values can be used.
   *)
  lv_border_side_t = (
    LV_BORDER_SIDE_NONE = 0,
    LV_BORDER_SIDE_BOTTOM = 1,
    LV_BORDER_SIDE_TOP = 2,
    LV_BORDER_SIDE_LEFT = 4,
    LV_BORDER_SIDE_RIGHT = 8,
    LV_BORDER_SIDE_FULL = 15,
    (** FOR matrix-like objects (e.g. Button matrix)*)
    LV_BORDER_SIDE_INTERNAL = 16);
  Plv_border_side_t = ^lv_border_side_t;

  (** A image colorkey definition.
   *  The transparency within the color range of [low, high] will be set to LV_OPA_TRANSP If the "enable" flag is set to true.
   *)
  P_anonymous_type_26 = ^_anonymous_type_26;
  _anonymous_type_26 = record
  end;

  (** A image colorkey definition.
   *  The transparency within the color range of [low, high] will be set to LV_OPA_TRANSP If the "enable" flag is set to true.
   *)
  lv_image_colorkey_t = _anonymous_type_26;
  Plv_image_colorkey_t = ^lv_image_colorkey_t;

  (**
   * A common type to handle all the property types in the same way.
   *)
  P_anonymous_type_27 = ^_anonymous_type_27;
  _anonymous_type_27 = record
  end;

  (**
   * A common type to handle all the property types in the same way.
   *)
  lv_style_value_t = _anonymous_type_27;
  Plv_style_value_t = ^lv_style_value_t;

  (**
   * Enumeration of all built in style properties
   *
   * Props are split into groups of 16. When adding a new prop to a group, ensure it does not overflow into the next one.
   *)
  _lv_style_id_t = (
    LV_STYLE_PROP_INV = 0,
    LV_STYLE_WIDTH = 1,
    LV_STYLE_HEIGHT = 2,
    LV_STYLE_LENGTH = 3,
    LV_STYLE_MIN_WIDTH = 4,
    LV_STYLE_MAX_WIDTH = 5,
    LV_STYLE_MIN_HEIGHT = 6,
    LV_STYLE_MAX_HEIGHT = 7,
    LV_STYLE_X = 8,
    LV_STYLE_Y = 9,
    LV_STYLE_ALIGN = 10,
    LV_STYLE_RADIUS = 12,
    LV_STYLE_RADIAL_OFFSET = 13,
    LV_STYLE_PAD_RADIAL = 14,
    LV_STYLE_PAD_TOP = 16,
    LV_STYLE_PAD_BOTTOM = 17,
    LV_STYLE_PAD_LEFT = 18,
    LV_STYLE_PAD_RIGHT = 19,
    LV_STYLE_PAD_ROW = 20,
    LV_STYLE_PAD_COLUMN = 21,
    LV_STYLE_LAYOUT = 22,
    LV_STYLE_MARGIN_TOP = 24,
    LV_STYLE_MARGIN_BOTTOM = 25,
    LV_STYLE_MARGIN_LEFT = 26,
    LV_STYLE_MARGIN_RIGHT = 27,
    LV_STYLE_BG_COLOR = 28,
    LV_STYLE_BG_OPA = 29,
    LV_STYLE_BG_GRAD_DIR = 32,
    LV_STYLE_BG_MAIN_STOP = 33,
    LV_STYLE_BG_GRAD_STOP = 34,
    LV_STYLE_BG_GRAD_COLOR = 35,
    LV_STYLE_BG_MAIN_OPA = 36,
    LV_STYLE_BG_GRAD_OPA = 37,
    LV_STYLE_BG_GRAD = 38,
    LV_STYLE_BASE_DIR = 39,
    LV_STYLE_BG_IMAGE_SRC = 40,
    LV_STYLE_BG_IMAGE_OPA = 41,
    LV_STYLE_BG_IMAGE_RECOLOR = 42,
    LV_STYLE_BG_IMAGE_RECOLOR_OPA = 43,
    LV_STYLE_BG_IMAGE_TILED = 44,
    LV_STYLE_CLIP_CORNER = 45,
    LV_STYLE_BORDER_WIDTH = 48,
    LV_STYLE_BORDER_COLOR = 49,
    LV_STYLE_BORDER_OPA = 50,
    LV_STYLE_BORDER_SIDE = 52,
    LV_STYLE_BORDER_POST = 53,
    LV_STYLE_OUTLINE_WIDTH = 56,
    LV_STYLE_OUTLINE_COLOR = 57,
    LV_STYLE_OUTLINE_OPA = 58,
    LV_STYLE_OUTLINE_PAD = 59,
    LV_STYLE_SHADOW_WIDTH = 60,
    LV_STYLE_SHADOW_COLOR = 61,
    LV_STYLE_SHADOW_OPA = 62,
    LV_STYLE_SHADOW_OFFSET_X = 64,
    LV_STYLE_SHADOW_OFFSET_Y = 65,
    LV_STYLE_SHADOW_SPREAD = 66,
    LV_STYLE_IMAGE_OPA = 68,
    LV_STYLE_IMAGE_RECOLOR = 69,
    LV_STYLE_IMAGE_RECOLOR_OPA = 70,
    LV_STYLE_LINE_WIDTH = 72,
    LV_STYLE_LINE_DASH_WIDTH = 73,
    LV_STYLE_LINE_DASH_GAP = 74,
    LV_STYLE_LINE_ROUNDED = 75,
    LV_STYLE_LINE_COLOR = 76,
    LV_STYLE_LINE_OPA = 77,
    LV_STYLE_ARC_WIDTH = 80,
    LV_STYLE_ARC_ROUNDED = 81,
    LV_STYLE_ARC_COLOR = 82,
    LV_STYLE_ARC_OPA = 83,
    LV_STYLE_ARC_IMAGE_SRC = 84,
    LV_STYLE_TEXT_COLOR = 88,
    LV_STYLE_TEXT_OPA = 89,
    LV_STYLE_TEXT_FONT = 90,
    LV_STYLE_TEXT_LETTER_SPACE = 91,
    LV_STYLE_TEXT_LINE_SPACE = 92,
    LV_STYLE_TEXT_DECOR = 93,
    LV_STYLE_TEXT_ALIGN = 94,
    LV_STYLE_TEXT_OUTLINE_STROKE_WIDTH = 95,
    LV_STYLE_TEXT_OUTLINE_STROKE_OPA = 96,
    LV_STYLE_TEXT_OUTLINE_STROKE_COLOR = 97,
    LV_STYLE_OPA = 98,
    LV_STYLE_OPA_LAYERED = 99,
    LV_STYLE_COLOR_FILTER_DSC = 100,
    LV_STYLE_COLOR_FILTER_OPA = 101,
    LV_STYLE_ANIM = 102,
    LV_STYLE_ANIM_DURATION = 103,
    LV_STYLE_TRANSITION = 104,
    LV_STYLE_BLEND_MODE = 105,
    LV_STYLE_TRANSFORM_WIDTH = 106,
    LV_STYLE_TRANSFORM_HEIGHT = 107,
    LV_STYLE_TRANSLATE_X = 108,
    LV_STYLE_TRANSLATE_Y = 109,
    LV_STYLE_TRANSFORM_SCALE_X = 110,
    LV_STYLE_TRANSFORM_SCALE_Y = 111,
    LV_STYLE_TRANSFORM_ROTATION = 112,
    LV_STYLE_TRANSFORM_PIVOT_X = 113,
    LV_STYLE_TRANSFORM_PIVOT_Y = 114,
    LV_STYLE_TRANSFORM_SKEW_X = 115,
    LV_STYLE_TRANSFORM_SKEW_Y = 116,
    LV_STYLE_BITMAP_MASK_SRC = 117,
    LV_STYLE_ROTARY_SENSITIVITY = 118,
    LV_STYLE_TRANSLATE_RADIAL = 119,
    LV_STYLE_RECOLOR = 120,
    LV_STYLE_RECOLOR_OPA = 121,
    LV_STYLE_FLEX_FLOW = 122,
    LV_STYLE_FLEX_MAIN_PLACE = 123,
    LV_STYLE_FLEX_CROSS_PLACE = 124,
    LV_STYLE_FLEX_TRACK_PLACE = 125,
    LV_STYLE_FLEX_GROW = 126,
    LV_STYLE_GRID_COLUMN_ALIGN = 127,
    LV_STYLE_GRID_ROW_ALIGN = 128,
    LV_STYLE_GRID_ROW_DSC_ARRAY = 129,
    LV_STYLE_GRID_COLUMN_DSC_ARRAY = 130,
    LV_STYLE_GRID_CELL_COLUMN_POS = 131,
    LV_STYLE_GRID_CELL_COLUMN_SPAN = 132,
    LV_STYLE_GRID_CELL_X_ALIGN = 133,
    LV_STYLE_GRID_CELL_ROW_POS = 134,
    LV_STYLE_GRID_CELL_ROW_SPAN = 135,
    LV_STYLE_GRID_CELL_Y_ALIGN = 136,
    LV_STYLE_IMAGE_COLORKEY = 137,
    LV_STYLE_LAST_BUILT_IN_PROP = 138,
    LV_STYLE_NUM_BUILT_IN_PROPS = 139,
    LV_STYLE_PROP_ANY = 255,
    LV_STYLE_PROP_CONST = 255);
  P_lv_style_id_t = ^_lv_style_id_t;

  lv_style_res_t = (
    LV_STYLE_RES_NOT_FOUND = 0,
    LV_STYLE_RES_FOUND = 1);
  Plv_style_res_t = ^lv_style_res_t;

  (**
   * Descriptor for style transitions
   *)
  P_anonymous_type_28 = ^_anonymous_type_28;
  _anonymous_type_28 = record
  end;

  (**
   * Descriptor for style transitions
   *)
  lv_style_transition_dsc_t = _anonymous_type_28;
  Plv_style_transition_dsc_t = ^lv_style_transition_dsc_t;

  (**
   * Descriptor of a constant style property.
   *)
  P_anonymous_type_29 = ^_anonymous_type_29;
  _anonymous_type_29 = record
  end;

  (**
   * Descriptor of a constant style property.
   *)
  lv_style_const_prop_t = _anonymous_type_29;

  (**
   * Descriptor of a style (a collection of properties and values).
   *)
  P_anonymous_type_30 = ^_anonymous_type_30;
  _anonymous_type_30 = record
  end;

  (**
   * Descriptor of a style (a collection of properties and values).
   *)
  lv_style_t = _anonymous_type_30;
  Plv_style_t = ^lv_style_t;

  (** Description of a array*)
  _lv_array_t = record
  end;
  lv_array_t = _lv_array_t;
  Plv_array_t = ^lv_array_t;

  (**********************
   *      TYPEDEFS
   **********************)

   Plv_event_t = Pointer;
   PPlv_event_t = ^Plv_event_t;

  lv_event_cb_t = procedure(e: Plv_event_t); //cdecl;

  (**
   * Type of event being sent to Widget
   *)
  lv_event_code_t = (
    LV_EVENT_ALL = 0,
    (** Widget has been pressed *)
    LV_EVENT_PRESSED = 1,
    (** Widget is being pressed (sent continuously while pressing)*)
    LV_EVENT_PRESSING = 2,
    (** Widget is still being pressed but slid cursor/finger off Widget *)
    LV_EVENT_PRESS_LOST = 3,
    (** Widget was pressed for a short period of time, then released. Not sent if scrolled. *)
    LV_EVENT_SHORT_CLICKED = 4,
    (** Sent for first short click within a small distance and short time *)
    LV_EVENT_SINGLE_CLICKED = 5,
    (** Sent for second short click within small distance and short time *)
    LV_EVENT_DOUBLE_CLICKED = 6,
    (** Sent for third short click within small distance and short time *)
    LV_EVENT_TRIPLE_CLICKED = 7,
    (** Object has been pressed for at least `long_press_time`.  Not sent if scrolled. *)
    LV_EVENT_LONG_PRESSED = 8,
    (** Sent after `long_press_time` in every `long_press_repeat_time` ms.  Not sent if scrolled. *)
    LV_EVENT_LONG_PRESSED_REPEAT = 9,
    (** Sent on release if not scrolled (regardless to long press)*)
    LV_EVENT_CLICKED = 10,
    (** Sent in every cases when Widget has been released *)
    LV_EVENT_RELEASED = 11,
    (** Scrolling begins. The event parameter is a pointer to the animation of the scroll. Can be modified *)
    LV_EVENT_SCROLL_BEGIN = 12,
    LV_EVENT_SCROLL_THROW_BEGIN = 13,
    (** Scrolling ends *)
    LV_EVENT_SCROLL_END = 14,
    (** Scrolling *)
    LV_EVENT_SCROLL = 15,
    (** A gesture is detected. Get gesture with `lv_indev_get_gesture_dir(lv_indev_active());` *)
    LV_EVENT_GESTURE = 16,
    (** A key is sent to Widget. Get key with `lv_indev_get_key(lv_indev_active());`*)
    LV_EVENT_KEY = 17,
    (** An encoder or wheel was rotated. Get rotation count with `lv_event_get_rotary_diff(e);`*)
    LV_EVENT_ROTARY = 18,
    (** Widget received focus *)
    LV_EVENT_FOCUSED = 19,
    (** Widget's focus has been lost *)
    LV_EVENT_DEFOCUSED = 20,
    (** Widget's focus has been lost but is still selected *)
    LV_EVENT_LEAVE = 21,
    (** Perform advanced hit-testing *)
    LV_EVENT_HIT_TEST = 22,
    (** Indev has been reset *)
    LV_EVENT_INDEV_RESET = 23,
    (** Indev hover over object *)
    LV_EVENT_HOVER_OVER = 24,
    (** Indev hover leave object *)
    LV_EVENT_HOVER_LEAVE = 25,
    (** Check if Widget fully covers an area. The event parameter is `lv_cover_check_info_t *`. *)
    LV_EVENT_COVER_CHECK = 26,
    (** Get required extra draw area around Widget (e.g. for shadow). The event parameter is `int32_t *` to store the size. *)
    LV_EVENT_REFR_EXT_DRAW_SIZE = 27,
    (** Starting the main drawing phase *)
    LV_EVENT_DRAW_MAIN_BEGIN = 28,
    (** Perform the main drawing *)
    LV_EVENT_DRAW_MAIN = 29,
    (** Finishing the main drawing phase *)
    LV_EVENT_DRAW_MAIN_END = 30,
    (** Starting the post draw phase (when all children are drawn)*)
    LV_EVENT_DRAW_POST_BEGIN = 31,
    (** Perform the post draw phase (when all children are drawn)*)
    LV_EVENT_DRAW_POST = 32,
    (** Finishing the post draw phase (when all children are drawn)*)
    LV_EVENT_DRAW_POST_END = 33,
    (** Adding a draw task. The `LV_OBJ_FLAG_SEND_DRAW_TASK_EVENTS` flag needs to be set *)
    LV_EVENT_DRAW_TASK_ADDED = 34,
    (** Widget's value has changed (i.e. slider moved)*)
    LV_EVENT_VALUE_CHANGED = 35,
    (** Text has been inserted into Widget. The event data is `char *` being inserted. *)
    LV_EVENT_INSERT = 36,
    (** Notify Widget to refresh something on it (for user)*)
    LV_EVENT_REFRESH = 37,
    (** A process has finished *)
    LV_EVENT_READY = 38,
    (** A process has been cancelled *)
    LV_EVENT_CANCEL = 39,
    (** Object is being created *)
    LV_EVENT_CREATE = 40,
    (** Object is being deleted *)
    LV_EVENT_DELETE = 41,
    (** Child was removed, added, or its size, position were changed *)
    LV_EVENT_CHILD_CHANGED = 42,
    (** Child was created, always bubbles up to all parents *)
    LV_EVENT_CHILD_CREATED = 43,
    (** Child was deleted, always bubbles up to all parents *)
    LV_EVENT_CHILD_DELETED = 44,
    (** A screen unload started, fired immediately when scr_load is called *)
    LV_EVENT_SCREEN_UNLOAD_START = 45,
    (** A screen load started, fired when the screen change delay is expired *)
    LV_EVENT_SCREEN_LOAD_START = 46,
    (** A screen was loaded *)
    LV_EVENT_SCREEN_LOADED = 47,
    (** A screen was unloaded *)
    LV_EVENT_SCREEN_UNLOADED = 48,
    (** Object coordinates/size have changed *)
    LV_EVENT_SIZE_CHANGED = 49,
    (** Object's style has changed *)
    LV_EVENT_STYLE_CHANGED = 50,
    (** A child's position position has changed due to a layout recalculation *)
    LV_EVENT_LAYOUT_CHANGED = 51,
    (** Get internal size of a widget *)
    LV_EVENT_GET_SELF_SIZE = 52,
    (** An area is invalidated (marked for redraw). `lv_event_get_param(e)`
     * returns a pointer to an `lv_area_t` object with the coordinates of the
     * area to be invalidated.  The area can be freely modified if needed to
     * adapt it a special requirement of the display. Usually needed with
     * monochrome displays to invalidate `N x 8` rows or columns in one pass. *)
    LV_EVENT_INVALIDATE_AREA = 53,
    (** Sent when the resolution changes due to `lv_display_set_resolution()` or `lv_display_set_rotation()`. *)
    LV_EVENT_RESOLUTION_CHANGED = 54,
    (** Sent as a result of any call to `lv_display_set_color_format()`. *)
    LV_EVENT_COLOR_FORMAT_CHANGED = 55,
    (** Sent when something happened that requires redraw. *)
    LV_EVENT_REFR_REQUEST = 56,
    (** Sent before a refreshing cycle starts. Sent even if there is nothing to redraw. *)
    LV_EVENT_REFR_START = 57,
    (** Sent when refreshing has been completed (after rendering and calling flush callback). Sent even if no redraw happened. *)
    LV_EVENT_REFR_READY = 58,
    (** Sent just before rendering begins. *)
    LV_EVENT_RENDER_START = 59,
    (** Sent after rendering has been completed. *)
    LV_EVENT_RENDER_READY = 60,
    (** Sent before flush callback is called. *)
    LV_EVENT_FLUSH_START = 61,
    (** Sent after flush callback call has returned. *)
    LV_EVENT_FLUSH_FINISH = 62,
    (** Sent before flush wait callback is called. *)
    LV_EVENT_FLUSH_WAIT_START = 63,
    (** Sent after flush wait callback call has returned. *)
    LV_EVENT_FLUSH_WAIT_FINISH = 64,
    LV_EVENT_VSYNC = 65,
    LV_EVENT_VSYNC_REQUEST = 66,
    LV_EVENT_LAST = 67,
    (** Number of default events *)
    LV_EVENT_PREPROCESS = 32768,
    (** This is a flag that can be set with an event so it's processed
                                          before the class default event processing *)
    LV_EVENT_MARKED_DELETING = 65536);
  Plv_event_code_t = ^lv_event_code_t;

  P_anonymous_type_31 = ^_anonymous_type_31;
  _anonymous_type_31 = record
  end;

  lv_event_list_t = _anonymous_type_31;
  Plv_event_list_t = ^lv_event_list_t;

  (**
   * Errors in the file system module.
   *)
  lv_fs_res_t = (
    LV_FS_RES_OK = 0,
    LV_FS_RES_HW_ERR = 1,
    LV_FS_RES_FS_ERR = 2,
    LV_FS_RES_NOT_EX = 3,
    LV_FS_RES_FULL = 4,
    LV_FS_RES_LOCKED = 5,
    LV_FS_RES_DENIED = 6,
    LV_FS_RES_BUSY = 7,
    LV_FS_RES_TOUT = 8,
    LV_FS_RES_NOT_IMP = 9,
    LV_FS_RES_OUT_OF_MEM = 10,
    LV_FS_RES_INV_PARAM = 11,
    LV_FS_RES_UNKNOWN = 12);
  Plv_fs_res_t = ^lv_fs_res_t;

  (**
   * File open mode.
   *)
  lv_fs_mode_t = (
    LV_FS_MODE_WR = 1,
    LV_FS_MODE_RD = 2);
  Plv_fs_mode_t = ^lv_fs_mode_t;

  (**
   * Seek modes.
   *)
  lv_fs_whence_t = (
    (** Set the position from absolutely (from the start of file)*)
    LV_FS_SEEK_SET = 0,
    (** Set the position from the current position*)
    LV_FS_SEEK_CUR = 1,
    (** Set the position from the end of the file*)
    LV_FS_SEEK_END = 2);
  Plv_fs_whence_t = ^lv_fs_whence_t;

  _lv_fs_drv_t = record
  end;
  lv_fs_drv_t = _lv_fs_drv_t;
  Plv_fs_drv_t = ^lv_fs_drv_t;

  lv_fs_file_t = record
    file_d: Pointer;
    drv: Plv_fs_drv_t;
    cache: Plv_fs_file_cache_t;
  end;

  lv_fs_dir_t = record
    dir_d: Pointer;
    drv: Plv_fs_drv_t;
  end;

  (** Extended path object to specify buffer for memory-mapped files *)
  lv_fs_path_ex_t = record
    (**  Store the driver letter address and size*)
    path: array [0..63] of UTF8Char;
  end;

  (**
   * Source of image.*)
  lv_image_src_t = (
    LV_IMAGE_SRC_VARIABLE = 0,
    (** Binary/C variable*)
    LV_IMAGE_SRC_FILE = 1,
    (** File in filesystem*)
    LV_IMAGE_SRC_SYMBOL = 2,
    (** Symbol (@ref lv_symbol_def.h)*)
    LV_IMAGE_SRC_UNKNOWN = 3);
  Plv_image_src_t = ^lv_image_src_t;

  (**
   * Image size mode, when image size and object size is different
   *)
  lv_image_align_t = (
    LV_IMAGE_ALIGN_DEFAULT = 0,
    LV_IMAGE_ALIGN_TOP_LEFT = 1,
    LV_IMAGE_ALIGN_TOP_MID = 2,
    LV_IMAGE_ALIGN_TOP_RIGHT = 3,
    LV_IMAGE_ALIGN_BOTTOM_LEFT = 4,
    LV_IMAGE_ALIGN_BOTTOM_MID = 5,
    LV_IMAGE_ALIGN_BOTTOM_RIGHT = 6,
    LV_IMAGE_ALIGN_LEFT_MID = 7,
    LV_IMAGE_ALIGN_RIGHT_MID = 8,
    LV_IMAGE_ALIGN_CENTER = 9,
    (** Marks the start of modes that transform the image*)
    _LV_IMAGE_ALIGN_AUTO_TRANSFORM = 10,
    (** Set X and Y scale to fill the Widget's area. *)
    LV_IMAGE_ALIGN_STRETCH = 11,
    (** Tile image to fill Widget's area. Offset is applied to shift the tiling. *)
    LV_IMAGE_ALIGN_TILE = 12,
    (** The image keeps its aspect ratio, but is resized to the maximum size that fits within the Widget's area. *)
    LV_IMAGE_ALIGN_CONTAIN = 13,
    (** The image keeps its aspect ratio and fills the Widget's area. *)
    LV_IMAGE_ALIGN_COVER = 14);
  Plv_image_align_t = ^lv_image_align_t;

  (** Image parts *)
  lv_animimg_part_t = (
    LV_ANIM_IMAGE_PART_MAIN = 0);
  Plv_animimg_part_t = ^lv_animimg_part_t;



  (**
   * Get info from an image and store in the `header`
   * @param decoder  pointer to decoder object
   * @param dsc      pointer to decoder descriptor
   * @param header   store the info here
   * @return LV_RESULT_OK: info written correctly; LV_RESULT_INVALID: failed
   *)
   //lv_image_decoder_info_f_t = function(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t; header: Plv_image_header_t): lv_result_t; cdecl;


  (**
   * Open an image for decoding. Prepare it as it is required to read it later
   * @param decoder  pointer to the decoder the function associated with
   * @param dsc      pointer to decoder descriptor. `src`, `color` are already initialized in it.
   *)
  //lv_image_decoder_open_f_t = function(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t): lv_result_t; cdecl;

  (**
   * Decode `full_area` pixels incrementally by calling in a loop. Set `decoded_area` values to `LV_COORD_MIN` on first call.
   * Required only if the "open" function can't return with the whole decoded pixel array.
   * @param decoder pointer to the decoder the function associated with
   * @param dsc pointer to decoder descriptor
   * @param full_area input parameter. the full area to decode after enough subsequent calls
   * @param decoded_area input+output parameter. set the values to `LV_COORD_MIN` for the first call and to reset decoding.
   *                     the decoded area is stored here after each call.
   * @return LV_RESULT_OK: ok; LV_RESULT_INVALID: failed or there is nothing left to decode
   *)
  //lv_image_decoder_get_area_cb_t = function(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t; const full_area: Plv_area_t; decoded_area: Plv_area_t): lv_result_t; cdecl;

  (**
   * Close the pending decoding. Free resources etc.
   * @param decoder pointer to the decoder the function associated with
   * @param dsc pointer to decoder descriptor
   *)
  //lv_image_decoder_close_f_t = procedure(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t); cdecl;

  (**
   * Custom drawing functions for special image formats.
   * @param layer pointer to a layer
   * @param dsc pointer to decoder descriptor
   * @param coords the coordinates of the image
   * @param draw_dsc the draw image descriptor
   * @param clip_area the clip area of the image
   *)
  //lv_image_decoder_custom_draw_t = procedure(layer: Plv_layer_t; const dsc: Plv_image_decoder_dsc_t; const coords: Plv_area_t; const draw_dsc: Plv_draw_image_dsc_t; const clip_area: Plv_area_t); cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_task_type_t = (
    LV_DRAW_TASK_TYPE_NONE = 0,
    LV_DRAW_TASK_TYPE_FILL = 1,
    LV_DRAW_TASK_TYPE_BORDER = 2,
    LV_DRAW_TASK_TYPE_BOX_SHADOW = 3,
    LV_DRAW_TASK_TYPE_LETTER = 4,
    LV_DRAW_TASK_TYPE_LABEL = 5,
    LV_DRAW_TASK_TYPE_IMAGE = 6,
    LV_DRAW_TASK_TYPE_LAYER = 7,
    LV_DRAW_TASK_TYPE_LINE = 8,
    LV_DRAW_TASK_TYPE_ARC = 9,
    LV_DRAW_TASK_TYPE_TRIANGLE = 10,
    LV_DRAW_TASK_TYPE_MASK_RECTANGLE = 11,
    LV_DRAW_TASK_TYPE_MASK_BITMAP = 12);
  Plv_draw_task_type_t = ^lv_draw_task_type_t;

  lv_draw_task_state_t = (
    (** Waiting for an other task to be finished.
     * For example in case of `LV_DRAW_TASK_TYPE_LAYER` (used to blend a layer)
     * is blocked until all the draw tasks of the layer is rendered. *)
    LV_DRAW_TASK_STATE_BLOCKED = 0,
    (** The draw task is added to the layers list and waits to be rendered. *)
    LV_DRAW_TASK_STATE_WAITING = 1,
    (** The draw task is added to the command queue of the draw unit.
     * As the queued task are executed in order it's possible to queue multiple draw task
     * (for the same draw unit) even if they are depending on each other.
     * Therefore `lv_draw_get_available_task` and `lv_draw_get_next_available_task` can return
     * draw task for the same draw unit even if a dependent draw task is not finished ready yet.*)
    LV_DRAW_TASK_STATE_QUEUED = 2,
    (** The draw task is being rendered. This draw task needs to be finished before
     * `lv_draw_get_available_task` and `lv_draw_get_next_available_task` would
     * return any depending draw tasks.*)
    LV_DRAW_TASK_STATE_IN_PROGRESS = 3,
    (** The draw task is rendered. It will be removed from the draw task list of the layer
     * and freed automatically. *)
    LV_DRAW_TASK_STATE_FINISHED = 4);
  Plv_draw_task_state_t = ^lv_draw_task_state_t;

  _lv_layer_t = record
  end;

  P_anonymous_type_32 = ^_anonymous_type_32;
  _anonymous_type_32 = record
  end;

  lv_draw_dsc_base_t = _anonymous_type_32;
  (**********************
   *      TYPEDEFS
   **********************)
  lv_mutex_t = Integer;
  Plv_mutex_t = ^lv_mutex_t;
  lv_thread_t = Integer;
  Plv_thread_t = ^lv_thread_t;
  lv_thread_sync_t = Integer;
  Plv_thread_sync_t = ^lv_thread_sync_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_thread_prio_t = (
    LV_THREAD_PRIO_LOWEST = 0,
    LV_THREAD_PRIO_LOW = 1,
    LV_THREAD_PRIO_MID = 2,
    LV_THREAD_PRIO_HIGH = 3,
    LV_THREAD_PRIO_HIGHEST = 4);
  Plv_thread_prio_t = ^lv_thread_prio_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_display_rotation_t = (
    LV_DISPLAY_ROTATION_0 = 0,
    LV_DISPLAY_ROTATION_90 = 1,
    LV_DISPLAY_ROTATION_180 = 2,
    LV_DISPLAY_ROTATION_270 = 3);
  Plv_display_rotation_t = ^lv_display_rotation_t;

  lv_display_render_mode_t = (
    (**
     * Use the buffer(s) to render the screen is smaller parts.
     * This way the buffers can be smaller then the display to save RAM. At least 1/10 screen size buffer(s) are recommended.
     *)
    LV_DISPLAY_RENDER_MODE_PARTIAL = 0,
    (**
     * The buffer(s) has to be screen sized and LVGL will render into the correct location of the buffer.
     * This way the buffer always contain the whole image. Only the changed ares will be updated.
     * With 2 buffers the buffers' content are kept in sync automatically and in flush_cb only address change is required.
     *)
    LV_DISPLAY_RENDER_MODE_DIRECT = 1,
    (**
     * Always redraw the whole screen even if only one pixel has been changed.
     * With 2 buffers in flush_cb only an address change is required.
     *)
    LV_DISPLAY_RENDER_MODE_FULL = 2);
  Plv_display_render_mode_t = ^lv_display_render_mode_t;

  lv_screen_load_anim_t = (
    LV_SCREEN_LOAD_ANIM_NONE = 0,
    LV_SCREEN_LOAD_ANIM_OVER_LEFT = 1,
    LV_SCREEN_LOAD_ANIM_OVER_RIGHT = 2,
    LV_SCREEN_LOAD_ANIM_OVER_TOP = 3,
    LV_SCREEN_LOAD_ANIM_OVER_BOTTOM = 4,
    LV_SCREEN_LOAD_ANIM_MOVE_LEFT = 5,
    LV_SCREEN_LOAD_ANIM_MOVE_RIGHT = 6,
    LV_SCREEN_LOAD_ANIM_MOVE_TOP = 7,
    LV_SCREEN_LOAD_ANIM_MOVE_BOTTOM = 8,
    LV_SCREEN_LOAD_ANIM_FADE_IN = 9,
    LV_SCREEN_LOAD_ANIM_FADE_ON = 9,
    LV_SCREEN_LOAD_ANIM_FADE_OUT = 10,
    LV_SCREEN_LOAD_ANIM_OUT_LEFT = 11,
    LV_SCREEN_LOAD_ANIM_OUT_RIGHT = 12,
    LV_SCREEN_LOAD_ANIM_OUT_TOP = 13,
    LV_SCREEN_LOAD_ANIM_OUT_BOTTOM = 14);
  Plv_screen_load_anim_t = ^lv_screen_load_anim_t;



  (**********************
   *      TYPEDEFS
   **********************)
  lv_obj_tree_walk_res_t = (
    LV_OBJ_TREE_WALK_NEXT = 0,
    LV_OBJ_TREE_WALK_SKIP_CHILDREN = 1,
    LV_OBJ_TREE_WALK_END = 2);
  Plv_obj_tree_walk_res_t = ^lv_obj_tree_walk_res_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_obj_point_transform_flag_t = (
    (** No flags *)
    LV_OBJ_POINT_TRANSFORM_FLAG_NONE = 0,
    (** Consider the transformation properties of the parents too *)
    LV_OBJ_POINT_TRANSFORM_FLAG_RECURSIVE = 1,
    (** Execute the inverse of the transformation (-angle and 1/zoom) *)
    LV_OBJ_POINT_TRANSFORM_FLAG_INVERSE = 2,
    (** Both inverse and recursive*)
    LV_OBJ_POINT_TRANSFORM_FLAG_INVERSE_RECURSIVE = 3);
  Plv_obj_point_transform_flag_t = ^lv_obj_point_transform_flag_t;

  (** Scrollbar modes: shows when should the scrollbars be visible*)
  lv_scrollbar_mode_t = (
    (** Never show scrollbars*)
    LV_SCROLLBAR_MODE_OFF = 0,
    (** Always show scrollbars*)
    LV_SCROLLBAR_MODE_ON = 1,
    (** Show scroll bars when Widget is being scrolled*)
    LV_SCROLLBAR_MODE_ACTIVE = 2,
    (** Show scroll bars when the content is large enough to be scrolled*)
    LV_SCROLLBAR_MODE_AUTO = 3);
  Plv_scrollbar_mode_t = ^lv_scrollbar_mode_t;

  (** Scroll span align options. Tells where to align the snappable children when scroll stops.*)
  lv_scroll_snap_t = (
    (** Do not align, leave where it is*)
    LV_SCROLL_SNAP_NONE = 0,
    (** Align to the left/top*)
    LV_SCROLL_SNAP_START = 1,
    (** Align to the right/bottom*)
    LV_SCROLL_SNAP_END = 2,
    (** Align to the center*)
    LV_SCROLL_SNAP_CENTER = 3);
  Plv_scroll_snap_t = ^lv_scroll_snap_t;

  (**
   * Possible states of a widget.
   * OR-ed values are possible
   *)
  lv_state_t = (
    LV_STATE_DEFAULT = 0,
    LV_STATE_CHECKED = 1,
    LV_STATE_FOCUSED = 2,
    LV_STATE_FOCUS_KEY = 4,
    LV_STATE_EDITED = 8,
    LV_STATE_HOVERED = 16,
    LV_STATE_PRESSED = 32,
    LV_STATE_SCROLLED = 64,
    LV_STATE_DISABLED = 128,
    LV_STATE_USER_1 = 4096,
    LV_STATE_USER_2 = 8192,
    LV_STATE_USER_3 = 16384,
    LV_STATE_USER_4 = 32768,
    (** Special value can be used in some functions to target all states*)
    LV_STATE_ANY = 65535);
  Plv_state_t = ^lv_state_t;

  (**
   * The possible parts of widgets.
   * The parts can be considered as the internal building block of the widgets.
   * E.g. slider = background + indicator + knob
   * Not all parts are used by every widget
   *)
  lv_part_t = (
    (** A background like rectangle*)
    LV_PART_MAIN = 0,
    (** The scrollbar(s)*)
    LV_PART_SCROLLBAR = 65536,
    (** Indicator, e.g. for slider, bar, switch, or the tick box of the checkbox*)
    LV_PART_INDICATOR = 131072,
    (** Like handle to grab to adjust the value*)
    LV_PART_KNOB = 196608,
    (** Indicate the currently selected option or section*)
    LV_PART_SELECTED = 262144,
    (** Used if the widget has multiple similar elements (e.g. table cells)*)
    LV_PART_ITEMS = 327680,
    (** Mark a specific place e.g. for text area's cursor or on a chart*)
    LV_PART_CURSOR = 393216,
    (** Extension point for custom widgets*)
    LV_PART_CUSTOM_FIRST = 524288,
    (** Special value can be used in some functions to target all parts*)
    LV_PART_ANY = 983040);
  Plv_part_t = ^lv_part_t;

  lv_style_state_cmp_t = (
    (** The style properties in the 2 states are identical *)
    LV_STYLE_STATE_CMP_SAME = 0,
    (** The differences can be shown with a simple redraw *)
    LV_STYLE_STATE_CMP_DIFF_REDRAW = 1,
    (** The differences can be shown with a simple redraw *)
    LV_STYLE_STATE_CMP_DIFF_DRAW_PAD = 2,
    (** The differences can be shown with a simple redraw *)
    LV_STYLE_STATE_CMP_DIFF_LAYOUT = 3);
  Plv_style_state_cmp_t = ^lv_style_state_cmp_t;
  (**
   * A joint type for `lv_part_t` and `lv_state_t`. Example values
   * - `0`: means `LV_PART_MAIN | LV_STATE_DEFAULT`
   * - `LV_STATE_PRSSED`
   * - `LV_PART_KNOB`
   * - `LV_PART_KNOB | LV_STATE_PRESSED | LV_STATE_CHECKED`
   *)
  lv_style_selector_t = LongWord;



  (**
   * In which direction the indicator should grow.
   *)
  lv_arc_mode_t = (
    (** Clock-wise *)
    LV_ARC_MODE_NORMAL = 0,
    (** Left/right from the midpoint *)
    LV_ARC_MODE_SYMMETRICAL = 1,
    (** Counterclock-wise *)
    LV_ARC_MODE_REVERSE = 2);
  Plv_arc_mode_t = ^lv_arc_mode_t;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_arc_t = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_arclabel_dir_t = (
    LV_ARCLABEL_DIR_CLOCKWISE = 0,
    LV_ARCLABEL_DIR_COUNTER_CLOCKWISE = 1);
  Plv_arclabel_dir_t = ^lv_arclabel_dir_t;

  lv_arclabel_text_align_t = (
    LV_ARCLABEL_TEXT_ALIGN_DEFAULT = 0,
    LV_ARCLABEL_TEXT_ALIGN_LEADING = 1,
    LV_ARCLABEL_TEXT_ALIGN_CENTER = 2,
    LV_ARCLABEL_TEXT_ALIGN_TRAILING = 3);
  Plv_arclabel_text_align_t = ^lv_arclabel_text_align_t;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_arclabel_t = record
  end;

  (** Long mode behaviors. Used in 'lv_label_ext_t'*)
  lv_label_long_mode_t = (
    (** Keep the object width, wrap lines longer than object width and expand the object height*)
    LV_LABEL_LONG_MODE_WRAP = 0,
    (** Keep the size and write dots at the end if the text is too long*)
    LV_LABEL_LONG_MODE_DOTS = 1,
    (** Keep the size and roll the text back and forth*)
    LV_LABEL_LONG_MODE_SCROLL = 2,
    (** Keep the size and roll the text circularly*)
    LV_LABEL_LONG_MODE_SCROLL_CIRCULAR = 3,
    (** Keep the size and clip the text out of it*)
    LV_LABEL_LONG_MODE_CLIP = 4);
  Plv_label_long_mode_t = ^lv_label_long_mode_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_bar_mode_t = (
    LV_BAR_MODE_NORMAL = 0,
    LV_BAR_MODE_SYMMETRICAL = 1,
    LV_BAR_MODE_RANGE = 2);
  Plv_bar_mode_t = ^lv_bar_mode_t;

  lv_bar_orientation_t = (
    LV_BAR_ORIENTATION_AUTO = 0,
    LV_BAR_ORIENTATION_HORIZONTAL = 1,
    LV_BAR_ORIENTATION_VERTICAL = 2);
  Plv_bar_orientation_t = ^lv_bar_orientation_t;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_bar_anim_t = record
  end;

  _lv_bar_t = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_button_t = record
  end;

  (** Type to store button control flags (disabled, hidden etc.)
   *  The least-significant 4 bits are used to store button-width proportions in range [1..15]. *)
  lv_buttonmatrix_ctrl_t = (
    (** No extra control, use the default settings*)
    LV_BUTTONMATRIX_CTRL_NONE = 0,
    (** Set the width to 1 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_1 = 1,
    (** Set the width to 2 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_2 = 2,
    (** Set the width to 3 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_3 = 3,
    (** Set the width to 4 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_4 = 4,
    (** Set the width to 5 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_5 = 5,
    (** Set the width to 6 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_6 = 6,
    (** Set the width to 7 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_7 = 7,
    (** Set the width to 8 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_8 = 8,
    (** Set the width to 9 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_9 = 9,
    (** Set the width to 10 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_10 = 10,
    (** Set the width to 11 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_11 = 11,
    (** Set the width to 12 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_12 = 12,
    (** Set the width to 13 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_13 = 13,
    (** Set the width to 14 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_14 = 14,
    (** Set the width to 15 relative to the other buttons in the same row *)
    LV_BUTTONMATRIX_CTRL_WIDTH_15 = 15,
    (** Hides button; it continues to hold its space in layout. *)
    LV_BUTTONMATRIX_CTRL_HIDDEN = 16,
    (** Do not emit LV_EVENT_LONG_PRESSED_REPEAT events while button is long-pressed. *)
    LV_BUTTONMATRIX_CTRL_NO_REPEAT = 32,
    (** Disables button like LV_STATE_DISABLED on normal Widgets. *)
    LV_BUTTONMATRIX_CTRL_DISABLED = 64,
    (** Enable toggling of LV_STATE_CHECKED when clicked. *)
    LV_BUTTONMATRIX_CTRL_CHECKABLE = 128,
    (** Make the button checked. It will use the :cpp:enumerator:`LV_STATE_CHECHKED` styles. *)
    LV_BUTTONMATRIX_CTRL_CHECKED = 256,
    (** 1: Enables sending LV_EVENT_VALUE_CHANGE on CLICK, 0: sends LV_EVENT_VALUE_CHANGE on PRESS. *)
    LV_BUTTONMATRIX_CTRL_CLICK_TRIG = 512,
    (** Show button text in a pop-over while being pressed. *)
    LV_BUTTONMATRIX_CTRL_POPOVER = 1024,
    (** Enable text recoloring with `#color` *)
    LV_BUTTONMATRIX_CTRL_RECOLOR = 2048,
    (** Reserved for later use *)
    LV_BUTTONMATRIX_CTRL_RESERVED_1 = 4096,
    (** Reserved for later use *)
    LV_BUTTONMATRIX_CTRL_RESERVED_2 = 8192,
    (** Custom free-to-use flag *)
    LV_BUTTONMATRIX_CTRL_CUSTOM_1 = 16384,
    (** Custom free-to-use flag *)
    LV_BUTTONMATRIX_CTRL_CUSTOM_2 = 32768);
  Plv_buttonmatrix_ctrl_t = ^lv_buttonmatrix_ctrl_t;

  (** Data of button matrix *)
  _lv_buttonmatrix_t = record
  end;


    (**
     * Represents a date on the calendar object (platform-agnostic).
     *)
    lv_calendar_date_t = _anonymous_type_1;
    Plv_calendar_date_t = ^lv_calendar_date_t;

    (** Data of calendar *)
    _lv_calendar_t = record
    end;

    (** Canvas data *)
    _lv_canvas_t = record
    end;

    (**
     * Chart types
     *)
    lv_chart_type_t = (
      (** Don't draw the series*)
      LV_CHART_TYPE_NONE = 0,
      (** Connect the points with lines*)
      LV_CHART_TYPE_LINE = 1,
      (** Draw bars for each series*)
      LV_CHART_TYPE_BAR = 2,
      (** Draw a single stacked bar for each data point. Supports only positive values*)
      LV_CHART_TYPE_STACKED = 3,
      (** Draw points and lines in 2D (x,y coordinates)*)
      LV_CHART_TYPE_SCATTER = 4);
    Plv_chart_type_t = ^lv_chart_type_t;

    (**
     * Chart update mode for `lv_chart_set_next`
     *)
    lv_chart_update_mode_t = (
      (** Shift old data to the left and add the new one the right*)
      LV_CHART_UPDATE_MODE_SHIFT = 0,
      (** Add the new data in a circular way*)
      LV_CHART_UPDATE_MODE_CIRCULAR = 1);
    Plv_chart_update_mode_t = ^lv_chart_update_mode_t;

    (**
     * Enumeration of the axis'
     *)
    lv_chart_axis_t = (
      LV_CHART_AXIS_PRIMARY_Y = 0,
      LV_CHART_AXIS_SECONDARY_Y = 1,
      LV_CHART_AXIS_PRIMARY_X = 2,
      LV_CHART_AXIS_SECONDARY_X = 4,
      LV_CHART_AXIS_LAST = 5);
    Plv_chart_axis_t = ^lv_chart_axis_t;

    (**
     * Descriptor a chart series
     *)
    _lv_chart_series_t = record
    end;

    _lv_chart_cursor_t = record
    end;

    _lv_chart_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_checkbox_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_dropdown_t = record
    end;

    _lv_dropdown_list_t = record
    end;

    (*********************
     *      DEFINES
     *********************)
    lv_imagebutton_state_t = (
      LV_IMAGEBUTTON_STATE_RELEASED = 0,
      LV_IMAGEBUTTON_STATE_PRESSED = 1,
      LV_IMAGEBUTTON_STATE_DISABLED = 2,
      LV_IMAGEBUTTON_STATE_CHECKED_RELEASED = 3,
      LV_IMAGEBUTTON_STATE_CHECKED_PRESSED = 4,
      LV_IMAGEBUTTON_STATE_CHECKED_DISABLED = 5,
      LV_IMAGEBUTTON_STATE_NUM = 6);
    Plv_imagebutton_state_t = ^lv_imagebutton_state_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_imagebutton_src_info_t = record
    end;

    (** Data of image button *)
    _lv_imagebutton_t = record
    end;

    (** Current keyboard mode.*)
    lv_keyboard_mode_t = (
      LV_KEYBOARD_MODE_TEXT_LOWER = 0,
      LV_KEYBOARD_MODE_TEXT_UPPER = 1,
      LV_KEYBOARD_MODE_SPECIAL = 2,
      LV_KEYBOARD_MODE_NUMBER = 3,
      LV_KEYBOARD_MODE_USER_1 = 4,
      LV_KEYBOARD_MODE_USER_2 = 5,
      LV_KEYBOARD_MODE_USER_3 = 6,
      LV_KEYBOARD_MODE_USER_4 = 7);
    Plv_keyboard_mode_t = ^lv_keyboard_mode_t;

    (** Data of keyboard *)
    _lv_keyboard_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_label_t = record
    end;

    (** Data of led *)
    _lv_led_t = record
    end;

    (** Data of line *)
    _lv_line_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    lv_menu_mode_header_t = (
      (** Header is positioned at the top *)
      LV_MENU_HEADER_TOP_FIXED = 0,
      (** Header is positioned at the top and can be scrolled out of view*)
      LV_MENU_HEADER_TOP_UNFIXED = 1,
      (** Header is positioned at the bottom *)
      LV_MENU_HEADER_BOTTOM_FIXED = 2);
    Plv_menu_mode_header_t = ^lv_menu_mode_header_t;

    lv_menu_mode_root_back_button_t = (
      LV_MENU_ROOT_BACK_BUTTON_DISABLED = 0,
      LV_MENU_ROOT_BACK_BUTTON_ENABLED = 1);
    Plv_menu_mode_root_back_button_t = ^lv_menu_mode_root_back_button_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_menu_load_page_event_data_t = record
    end;

    _lv_menu_history_t = record
    end;

    _lv_menu_t = record
    end;

    _lv_menu_page_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_msgbox_t = record
    end;

    (** Roller mode. *)
    lv_roller_mode_t = (
      (** Normal mode (roller ends at the end of the options). *)
      LV_ROLLER_MODE_NORMAL = 0,
      (** Infinite mode (roller can be scrolled forever). *)
      LV_ROLLER_MODE_INFINITE = 1);
    Plv_roller_mode_t = ^lv_roller_mode_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_roller_t = record
    end;

    (**
     * Scale mode
     *)
    lv_scale_mode_t = (
      LV_SCALE_MODE_HORIZONTAL_TOP = 0,
      LV_SCALE_MODE_HORIZONTAL_BOTTOM = 1,
      LV_SCALE_MODE_VERTICAL_LEFT = 2,
      LV_SCALE_MODE_VERTICAL_RIGHT = 4,
      LV_SCALE_MODE_ROUND_INNER = 8,
      LV_SCALE_MODE_ROUND_OUTER = 16,
      LV_SCALE_MODE_LAST = 17);
    Plv_scale_mode_t = ^lv_scale_mode_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_scale_section_t = record
    end;

    _lv_scale_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    lv_slider_mode_t = (
      LV_SLIDER_MODE_NORMAL = 0,
      LV_SLIDER_MODE_SYMMETRICAL = 1,
      LV_SLIDER_MODE_RANGE = 2);
    Plv_slider_mode_t = ^lv_slider_mode_t;

    lv_slider_orientation_t = (
      LV_SLIDER_ORIENTATION_AUTO = 0,
      LV_SLIDER_ORIENTATION_HORIZONTAL = 1,
      LV_SLIDER_ORIENTATION_VERTICAL = 2);
    Plv_slider_orientation_t = ^lv_slider_orientation_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_slider_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    lv_span_overflow_t = (
      LV_SPAN_OVERFLOW_CLIP = 0,
      LV_SPAN_OVERFLOW_ELLIPSIS = 1,
      (** Fence member*)
      LV_SPAN_OVERFLOW_LAST = 2);
    Plv_span_overflow_t = ^lv_span_overflow_t;

    lv_span_mode_t = (
      (** fixed the obj size *)
      LV_SPAN_MODE_FIXED = 0,
      (** Expand the object size to the text size *)
      LV_SPAN_MODE_EXPAND = 1,
      (** Keep width, break the too long lines and expand height *)
      LV_SPAN_MODE_BREAK = 2,
      (** Fence member *)
      LV_SPAN_MODE_LAST = 3);
    Plv_span_mode_t = ^lv_span_mode_t;

    (** Coords of a span *)
    _lv_span_coords_t = record
    end;

    (** Coords of a span *)
    lv_span_coords_t = _lv_span_coords_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_span_t = record
    end;

    (** Data of label*)
    _lv_spangroup_t = record
    end;

    (** Data of text area *)
    _lv_textarea_t = record
    end;

    (** Data of spinbox *)
    _lv_spinbox_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    lv_switch_orientation_t = (
      LV_SWITCH_ORIENTATION_AUTO = 0,
      LV_SWITCH_ORIENTATION_HORIZONTAL = 1,
      LV_SWITCH_ORIENTATION_VERTICAL = 2);
    Plv_switch_orientation_t = ^lv_switch_orientation_t;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_switch_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    lv_table_cell_ctrl_t = (
      LV_TABLE_CELL_CTRL_NONE = 0,
      LV_TABLE_CELL_CTRL_MERGE_RIGHT = 1,
      LV_TABLE_CELL_CTRL_TEXT_CROP = 2,
      LV_TABLE_CELL_CTRL_CUSTOM_1 = 16,
      LV_TABLE_CELL_CTRL_CUSTOM_2 = 32,
      LV_TABLE_CELL_CTRL_CUSTOM_3 = 64,
      LV_TABLE_CELL_CTRL_CUSTOM_4 = 128);
    Plv_table_cell_ctrl_t = ^lv_table_cell_ctrl_t;

    (** Cell data *)
    _lv_table_cell_t = record
      ctrl: lv_table_cell_ctrl_t;
      (** Custom user data *)
      user_data: Pointer;
      (** Variable length array *)
      txt: array [0..0] of UTF8Char;
    end;

    (** Table data *)
    _lv_table_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_tabview_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_tileview_t = record
    end;

    _lv_tileview_tile_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    _lv_win_t = record
    end;

    (**********************
     *      TYPEDEFS
     **********************)
    lv_layout_dsc_t = record
      cb: Pointer;
      user_data: Pointer;
    end;


  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_33 = ^_anonymous_type_33;
  _anonymous_type_33 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_rect_dsc_t = _anonymous_type_33;
  Plv_draw_rect_dsc_t = ^lv_draw_rect_dsc_t;

  P_anonymous_type_34 = ^_anonymous_type_34;
  _anonymous_type_34 = record
  end;

  lv_draw_fill_dsc_t = _anonymous_type_34;
  Plv_draw_fill_dsc_t = ^lv_draw_fill_dsc_t;

  P_anonymous_type_35 = ^_anonymous_type_35;
  _anonymous_type_35 = record
  end;

  lv_draw_border_dsc_t = _anonymous_type_35;
  Plv_draw_border_dsc_t = ^lv_draw_border_dsc_t;

  P_anonymous_type_36 = ^_anonymous_type_36;
  _anonymous_type_36 = record
  end;

  lv_draw_box_shadow_dsc_t = _anonymous_type_36;
  Plv_draw_box_shadow_dsc_t = ^lv_draw_box_shadow_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_37 = ^_anonymous_type_37;
  _anonymous_type_37 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_label_dsc_t = _anonymous_type_37;
  Plv_draw_label_dsc_t = ^lv_draw_label_dsc_t;

  P_anonymous_type_38 = ^_anonymous_type_38;
  _anonymous_type_38 = record
  end;

  lv_draw_letter_dsc_t = _anonymous_type_38;
  Plv_draw_letter_dsc_t = ^lv_draw_letter_dsc_t;

  (**
   * Passed as a parameter to `lv_draw_label_iterate_characters` to
   * draw the characters one by one
   * @param t             pointer to a draw task
   * @param dsc           pointer to `lv_draw_glyph_dsc_t` to describe the character to draw
   *                      if NULL don't draw character
   * @param fill_dsc      pointer to a fill descriptor to draw a background for the character or
   *                      underline or strike through
   *                      if NULL do not fill anything
   * @param fill_area     the area to fill
   *                      if NULL do not fill anything
   *)
  //lv_draw_glyph_cb_t = procedure(t: Plv_draw_task_t; dsc: Plv_draw_glyph_dsc_t; fill_dsc: Plv_draw_fill_dsc_t; const fill_area: Plv_area_t); cdecl;

  (**********************
   *      MACROS
   **********************)
  _lv_draw_image_dsc_t = record
  end;

  (**
   * PErform the actual rendering of a decoded image
   * @param t                 pointer to a draw task
   * @param draw_dsc          the draw descriptor of the image
   * @param decoder_dsc       pointer to the decoded image's descriptor
   * @param sup               supplementary data
   * @param img_coords        the absolute coordinates of the image
   * @param clipped_img_area  the absolute clip coordinates
   *)
  //lv_draw_image_core_cb = procedure(t: Plv_draw_task_t; const draw_dsc: Plv_draw_image_dsc_t; const decoder_dsc: Plv_image_decoder_dsc_t; sup: Plv_draw_image_sup_t; const img_coords: Plv_area_t; const clipped_img_area: Plv_area_t); cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_39 = ^_anonymous_type_39;
  _anonymous_type_39 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_line_dsc_t = _anonymous_type_39;
  Plv_draw_line_dsc_t = ^lv_draw_line_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_40 = ^_anonymous_type_40;
  _anonymous_type_40 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_arc_dsc_t = _anonymous_type_40;
  Plv_draw_arc_dsc_t = ^lv_draw_arc_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_41 = ^_anonymous_type_41;
  _anonymous_type_41 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_triangle_dsc_t = _anonymous_type_41;
  Plv_draw_triangle_dsc_t = ^lv_draw_triangle_dsc_t;

  (** Store the type of layer required to render a widget.*)
  lv_layer_type_t = (
    (**No layer is needed. *)
    LV_LAYER_TYPE_NONE = 0,
    (**Simple layer means that the layer can be rendered in chunks.
     * For example with opa_layered = 140 it's possible to render only 10 lines
     * from the layer. When it's ready go to the next 10 lines.
     * It avoids large memory allocations for the layer buffer.
     * The buffer size for a chunk can be set by `LV_DRAW_LAYER_SIMPLE_BUF_SIZE` in lv_conf.h.*)
    LV_LAYER_TYPE_SIMPLE = 1,
    (**The widget is transformed and cannot be rendered in chunks.
     * It's because - due to the transformations -  pixel outside of
     * a given area will also contribute to the final image.
     * In this case there is no limitation on the buffer size.
     * LVGL will allocate as large buffer as needed to render the transformed area.*)
    LV_LAYER_TYPE_TRANSFORM = 2);
  Plv_layer_type_t = ^lv_layer_type_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_obj_class_editable_t = (
    (** Check the base class. Must have 0 value to let zero initialized class inherit*)
    LV_OBJ_CLASS_EDITABLE_INHERIT = 0,
    LV_OBJ_CLASS_EDITABLE_TRUE = 1,
    LV_OBJ_CLASS_EDITABLE_FALSE = 2);
  Plv_obj_class_editable_t = ^lv_obj_class_editable_t;

  lv_obj_class_group_def_t = (
    (** Check the base class. Must have 0 value to let zero initialized class inherit*)
    LV_OBJ_CLASS_GROUP_DEF_INHERIT = 0,
    LV_OBJ_CLASS_GROUP_DEF_TRUE = 1,
    LV_OBJ_CLASS_GROUP_DEF_FALSE = 2);
  Plv_obj_class_group_def_t = ^lv_obj_class_group_def_t;

  lv_obj_class_theme_inheritable_t = (
    (** Do not inherit theme from base class. *)
    LV_OBJ_CLASS_THEME_INHERITABLE_FALSE = 0,
    LV_OBJ_CLASS_THEME_INHERITABLE_TRUE = 1);
  Plv_obj_class_theme_inheritable_t = ^lv_obj_class_theme_inheritable_t;

  (*********************
   *      DEFINES
   *********************)
  (** Predefined keys to control which Widget has focus via lv_group_send(group, c) *)
  lv_key_t = (
    LV_KEY_UP = 17,
    LV_KEY_DOWN = 18,
    LV_KEY_RIGHT = 19,
    LV_KEY_LEFT = 20,
    LV_KEY_ESC = 27,
    LV_KEY_DEL = 127,
    LV_KEY_BACKSPACE = 8,
    LV_KEY_ENTER = 10,
    LV_KEY_NEXT = 9,
    LV_KEY_PREV = 11,
    LV_KEY_HOME = 2,
    LV_KEY_END = 3);
  Plv_key_t = ^lv_key_t;

  (**********************
   *      TYPEDEFS
   **********************)


  lv_group_refocus_policy_t = (
    LV_GROUP_REFOCUS_POLICY_NEXT = 0,
    LV_GROUP_REFOCUS_POLICY_PREV = 1);
  Plv_group_refocus_policy_t = ^lv_group_refocus_policy_t;

  (** Possible input device types*)
  lv_indev_type_t = (
    (** Uninitialized state*)
    LV_INDEV_TYPE_NONE = 0,
    (** Touch pad, mouse, external button*)
    LV_INDEV_TYPE_POINTER = 1,
    (** Keypad or keyboard*)
    LV_INDEV_TYPE_KEYPAD = 2,
    (** External (hardware button) which is assigned to a specific point of the screen*)
    LV_INDEV_TYPE_BUTTON = 3,
    (** Encoder with only Left, Right turn and a Button*)
    LV_INDEV_TYPE_ENCODER = 4);
  Plv_indev_type_t = ^lv_indev_type_t;

  (** States for input devices*)
  lv_indev_state_t = (
    LV_INDEV_STATE_RELEASED = 0,
    LV_INDEV_STATE_PRESSED = 1);
  Plv_indev_state_t = ^lv_indev_state_t;

  lv_indev_mode_t = (
    LV_INDEV_MODE_NONE = 0,
    LV_INDEV_MODE_TIMER = 1,
    LV_INDEV_MODE_EVENT = 2);
  Plv_indev_mode_t = ^lv_indev_mode_t;

  lv_indev_gesture_type_t = (
    LV_INDEV_GESTURE_NONE = 0,
    LV_INDEV_GESTURE_PINCH = 1,
    LV_INDEV_GESTURE_SWIPE = 2,
    LV_INDEV_GESTURE_ROTATE = 3,
    LV_INDEV_GESTURE_TWO_FINGERS_SWIPE = 4,
    LV_INDEV_GESTURE_SCROLL = 5,
    LV_INDEV_GESTURE_CNT = 6);
  Plv_indev_gesture_type_t = ^lv_indev_gesture_type_t;

  (** Data structure passed to an input driver to fill*)
  P_anonymous_type_42 = ^_anonymous_type_42;
  _anonymous_type_42 = record
  end;

  (** Data structure passed to an input driver to fill*)
  lv_indev_data_t = record
    gesture_type: array[0..5] of lv_indev_gesture_type_t; // Current gesture types, per gesture
    gesture_data: array[0..5] of Pointer; // Used to store data per gesture

    state: lv_indev_state_t; // LV_INDEV_STATE_RELEASED or LV_INDEV_STATE_PRESSED

    point: lv_point_t; // For LV_INDEV_TYPE_POINTER the currently pressed point
    key: Cardinal;     // For LV_INDEV_TYPE_KEYPAD the currently pressed key
    btn_id: Cardinal;  // For LV_INDEV_TYPE_BUTTON the currently pressed button
    enc_diff: SmallInt; // For LV_INDEV_TYPE_ENCODER number of steps since the previous read

    timestamp: Cardinal; // Initialized to lv_tick_get(). Driver may provide more accurate timestamp for buffered events
    continue_reading: Boolean; // If set to true, the read callback is invoked again, unless the device is in event-driven mode
  end;
  Plv_indev_data_t = ^lv_indev_data_t;

  (** Cover check results.*)
  lv_cover_res_t = (
    LV_COVER_RES_COVER = 0,
    LV_COVER_RES_NOT_COVER = 1,
    LV_COVER_RES_MASKED = 2);
  Plv_cover_res_t = ^lv_cover_res_t;

  (**********************
   *      TYPEDEFS
   **********************)
  (**
   * On/Off features controlling the object's behavior.
   * OR-ed values are possible
   *
   * Note: update obj flags corresponding properties below
   * whenever add/remove flags or change bit definition of flags.
   *)
  lv_obj_flag_t = (
    (** Make the object hidden. (Like it wasn't there at all)*)
    LV_OBJ_FLAG_HIDDEN = 1,
    (** Make the object clickable by the input devices*)
    LV_OBJ_FLAG_CLICKABLE = 2,
    (** Add focused state to the object when clicked*)
    LV_OBJ_FLAG_CLICK_FOCUSABLE = 4,
    (** Toggle checked state when the object is clicked*)
    LV_OBJ_FLAG_CHECKABLE = 8,
    (** Make the object scrollable*)
    LV_OBJ_FLAG_SCROLLABLE = 16,
    (** Allow scrolling inside but with slower speed*)
    LV_OBJ_FLAG_SCROLL_ELASTIC = 32,
    (** Make the object scroll further when "thrown"*)
    LV_OBJ_FLAG_SCROLL_MOMENTUM = 64,
    (** Allow scrolling only one snappable children*)
    LV_OBJ_FLAG_SCROLL_ONE = 128,
    (** Allow propagating the horizontal scroll to a parent*)
    LV_OBJ_FLAG_SCROLL_CHAIN_HOR = 256,
    (** Allow propagating the vertical scroll to a parent*)
    LV_OBJ_FLAG_SCROLL_CHAIN_VER = 512,
    LV_OBJ_FLAG_SCROLL_CHAIN = 768,
    (** Automatically scroll object to make it visible when focused*)
    LV_OBJ_FLAG_SCROLL_ON_FOCUS = 1024,
    (** Allow scrolling the focused object with arrow keys*)
    LV_OBJ_FLAG_SCROLL_WITH_ARROW = 2048,
    (** If scroll snap is enabled on the parent it can snap to this object*)
    LV_OBJ_FLAG_SNAPPABLE = 4096,
    (** Keep the object pressed even if the press slid from the object*)
    LV_OBJ_FLAG_PRESS_LOCK = 8192,
    (** Propagate the events to the parent too*)
    LV_OBJ_FLAG_EVENT_BUBBLE = 16384,
    (** Propagate the gestures to the parent*)
    LV_OBJ_FLAG_GESTURE_BUBBLE = 32768,
    (** Allow performing more accurate hit (click) test. E.g. consider rounded corners.*)
    LV_OBJ_FLAG_ADV_HITTEST = 65536,
    (** Make the object not positioned by the layouts*)
    LV_OBJ_FLAG_IGNORE_LAYOUT = 131072,
    (** Do not scroll the object when the parent scrolls and ignore layout*)
    LV_OBJ_FLAG_FLOATING = 262144,
    (** Send `LV_EVENT_DRAW_TASK_ADDED` events*)
    LV_OBJ_FLAG_SEND_DRAW_TASK_EVENTS = 524288,
    (** Do not clip the children to the parent's ext draw size*)
    LV_OBJ_FLAG_OVERFLOW_VISIBLE = 1048576,
    (** Propagate the events to the children too*)
    LV_OBJ_FLAG_EVENT_TRICKLE = 2097152,
    (** Propagate the states to the children too*)
    LV_OBJ_FLAG_STATE_TRICKLE = 4194304,
    (** Custom flag, free to use by layouts*)
    LV_OBJ_FLAG_LAYOUT_1 = 8388608,
    (** Custom flag, free to use by layouts*)
    LV_OBJ_FLAG_LAYOUT_2 = 16777216,
    (** Custom flag, free to use by widget*)
    LV_OBJ_FLAG_WIDGET_1 = 33554432,
    (** Custom flag, free to use by widget*)
    LV_OBJ_FLAG_WIDGET_2 = 67108864,
    (** Custom flag, free to use by user*)
    LV_OBJ_FLAG_USER_1 = 134217728,
    (** Custom flag, free to use by user*)
    LV_OBJ_FLAG_USER_2 = 268435456,
    (** Custom flag, free to use by user*)
    LV_OBJ_FLAG_USER_3 = 536870912,
    (** Custom flag, free to use by user*)
    LV_OBJ_FLAG_USER_4 = 1073741824);
  Plv_obj_flag_t = ^lv_obj_flag_t;
  lv_tlsf_t = Pointer;
  lv_pool_t = Pointer;

  lv_tlsf_walker = procedure(ptr: Pointer; size: NativeUInt; used: Integer; user: Pointer); cdecl;

  P_anonymous_type_43 = ^_anonymous_type_43;
  _anonymous_type_43 = record
  end;

  lv_timer_state_t = _anonymous_type_43;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_44 = ^_anonymous_type_44;
  _anonymous_type_44 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_anim_state_t = _anonymous_type_44;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_45 = ^_anonymous_type_45;
  _anonymous_type_45 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_tick_state_t = _anonymous_type_45;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_draw_buf_handlers_t = record
  end;
  lv_draw_buf_handlers_t = _lv_draw_buf_handlers_t;
  Plv_draw_buf_handlers_t = ^lv_draw_buf_handlers_t;

  (**
   * The result of the cache reserve condition callback
   *)
  lv_cache_reserve_cond_res_t = (
    (** The condition is met and no entries need to be evicted *)
    LV_CACHE_RESERVE_COND_OK = 0,
    (** The condition is not met and the reserve size is too large *)
    LV_CACHE_RESERVE_COND_TOO_LARGE = 1,
    (** The condition is not met and a victim is needed to be evicted *)
    LV_CACHE_RESERVE_COND_NEED_VICTIM = 2,
    (** An error occurred while checking the condition *)
    LV_CACHE_RESERVE_COND_ERROR = 3);
  Plv_cache_reserve_cond_res_t = ^lv_cache_reserve_cond_res_t;

  lv_cache_compare_res_t = Integer;

  lv_cache_free_cb_t = procedure(node: Pointer; user_data: Pointer); cdecl;

  lv_cache_compare_cb_t = function(const a: Pointer; const b: Pointer): lv_cache_compare_res_t; cdecl;

  (**
   * The cache instance allocation function, used by the cache class to allocate memory for cache instances.
   * @return It should return a pointer to the allocated instance.
   *)
  lv_cache_alloc_cb_t = function(): Pointer; cdecl;

  (**
   * The cache entry struct
   *)
  _lv_cache_t = record
  end;

  lv_cache_t = _lv_cache_t;
  Plv_cache_t = ^lv_cache_t;

  (**
   * The cache instance initialization function, used by the cache class to initialize the cache instance.
   * @return It should return true if the initialization is successful, false otherwise.
   *)
  lv_cache_init_cb_t = function(cache: Plv_cache_t): Boolean; cdecl;

  (**
   * The cache instance destruction function, used by the cache class to destroy the cache instance.
   *)
  lv_cache_destroy_cb_t = procedure(cache: Plv_cache_t; user_data: Pointer); cdecl;

  (**
   * The cache get function, used by the cache class to get a cache entry by its key.
   * @return `NULL` if the key is not found.
   *)
  lv_cache_get_cb_t = function(cache: Plv_cache_t; const key: Pointer; user_data: Pointer): Plv_cache_entry_t; cdecl;

  (**
   * The cache add function, used by the cache class to add a cache entry with a given key.
   * This function only cares about how to add the entry, it doesn't check if the entry already exists and doesn't care about is it a victim or not.
   * @return the added cache entry, or NULL if the entry is not added.
   *)
  lv_cache_add_cb_t = function(cache: Plv_cache_t; const key: Pointer; user_data: Pointer): Plv_cache_entry_t; cdecl;

  (**
   * The cache remove function, used by the cache class to remove a cache entry from the cache but doesn't free the memory..
   * This function only cares about how to remove the entry, it doesn't care about is it a victim or not.
   *)
  lv_cache_remove_cb_t = procedure(cache: Plv_cache_t; entry: Plv_cache_entry_t; user_data: Pointer); cdecl;

  (**
   * The cache drop function, used by the cache class to remove a cache entry from the cache and free the memory.
   *)
  lv_cache_drop_cb_t = procedure(cache: Plv_cache_t; const key: Pointer; user_data: Pointer); cdecl;

  (**
   * The cache drop all function, used by the cache class to remove all cache entries from the cache and free the memory.
   *)
  lv_cache_drop_all_cb_t = procedure(cache: Plv_cache_t; user_data: Pointer); cdecl;

  (**
   * The cache get victim function, used by the cache class to get a victim entry to be evicted.
   *)
  lv_cache_get_victim_cb = function(cache: Plv_cache_t; user_data: Pointer): Plv_cache_entry_t; cdecl;

  (**
   * The cache reserve condition function, used by the cache class to check if a new entry can be added to the cache without exceeding its maximum size.
   * See lv_cache_reserve_cond_res_t for the possible results.
   *)
  lv_cache_reserve_cond_cb = function(cache: Plv_cache_t; const key: Pointer; size: NativeUInt; user_data: Pointer): lv_cache_reserve_cond_res_t; cdecl;

  (**
   * The cache iterator creation function, used by the cache class to create an iterator for the cache.
   * @return A pointer to the created iterator, or NULL if the iterator cannot be created.
   *)
  lv_cache_iter_create_cb = function(cache: Plv_cache_t): Plv_iter_t; cdecl;

  (**
   * The cache operations struct
   *)
  _lv_cache_ops_t = record
  end;
  lv_cache_ops_t = _lv_cache_ops_t;


  (**
   * Cache class struct for building custom cache classes
   *
   * Examples:
   * - lv_cache_class_lru_rb_count for LRU-based cache with count-based eviction policy.
   * - lv_cache_class_lru_rb_size for LRU-based cache with size-based eviction policy.
   *)
  _lv_cache_class_t = record
    (** The allocation function for cache entries *)
    alloc_cb: lv_cache_alloc_cb_t;
    (** The initialization function for cache entries *)
    init_cb: lv_cache_init_cb_t;
    (** The destruction function for cache entries *)
    destroy_cb: lv_cache_destroy_cb_t;
    (** The get function for cache entries *)
    get_cb: lv_cache_get_cb_t;
    (** The add function for cache entries *)
    add_cb: lv_cache_add_cb_t;
    (** The remove function for cache entries *)
    remove_cb: lv_cache_remove_cb_t;
    (** The drop function for cache entries *)
    drop_cb: lv_cache_drop_cb_t;
    (** The drop all function for cache entries *)
    drop_all_cb: lv_cache_drop_all_cb_t;
    (** The get victim function for cache entries *)
    get_victim_cb: lv_cache_get_victim_cb;
    (** The reserve condition function for cache entries *)
    reserve_cond_cb: lv_cache_reserve_cond_cb;
    (** The iterator creation function for cache entries *)
    iter_create_cb: lv_cache_iter_create_cb;
  end;
  lv_cache_class_t = _lv_cache_class_t;
  Plv_cache_class_t = ^lv_cache_class_t;

  (**
   * Image decoder args.
   * It determines how to decoder an image, e.g. whether to premultiply the alpha or not.
   * It should be passed to lv_img_decoder_open() function. If NULL is provided, default
   * args are used.
   *
   * Default args:
   * all field are zero or false.
   *)
  _lv_image_decoder_args_t = record
  end;
  lv_image_decoder_args_t = _lv_image_decoder_args_t;
  Plv_image_decoder_args_t = ^lv_image_decoder_args_t;

  _lv_image_decoder_t = record
      info_cb: pointer;
      open_cb: pointer;
      get_area_cb: pointer;
      close_cb: pointer;
      custom_draw_cb: pointer;
      name: AnsiString;
      user_data: Pointer;
    end;
    lv_image_decoder_t = _lv_image_decoder_t;
    Plv_image_decoder_t = ^lv_image_decoder_t;

    (**
     * Cache entry slot struct
     *
     * To add new fields to the cache entry, add them to a new struct and add it to the first
     * field of the cache data struct.  And this one is a size slot for the cache entry.
     *)
    _lv_cache_slot_size_t = record
      size: NativeUInt;
    end;
    lv_cache_slot_size_t = _lv_cache_slot_size_t;

    _lv_image_cache_data_t = record
      slot: lv_cache_slot_size_t;
      src: Pointer;
      src_type: lv_image_src_t;
      decoded: Plv_draw_buf_t;
      decoder: Plv_image_decoder_t;
      user_data: Pointer;
    end;
    lv_image_cache_data_t = _lv_image_cache_data_t;
    Plv_image_cache_data_t = ^lv_image_cache_data_t;

    _lv_image_header_cache_data_t = record
    end;
    lv_image_header_cache_data_t = _lv_image_header_cache_data_t;


    (**Describe an image decoding session. Stores data about the decoding*)
    _lv_image_decoder_dsc_t = record
    end;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_draw_task_t = record
  end;

  _lv_draw_mask_t = record
    user_data: Pointer;
  end;
  lv_draw_mask_t = _lv_draw_mask_t;

  _lv_draw_unit_t = record
  end;

  P_anonymous_type_46 = ^_anonymous_type_46;
  _anonymous_type_46 = record
  end;

  lv_draw_global_info_t = _anonymous_type_46;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_draw_sw_mask_res_t = (
    LV_DRAW_SW_MASK_RES_TRANSP = 0,
    LV_DRAW_SW_MASK_RES_FULL_COVER = 1,
    LV_DRAW_SW_MASK_RES_CHANGED = 2,
    LV_DRAW_SW_MASK_RES_UNKNOWN = 3);
  Plv_draw_sw_mask_res_t = ^lv_draw_sw_mask_res_t;

  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_47 = ^_anonymous_type_47;
  _anonymous_type_47 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_tlsf_state_t = _anonymous_type_47;

  (**********************
   *      TYPEDEFS
   **********************)
  {lv_layout_dsc_t = record
    cb: Pointer; //lv_layout_update_cb_t;
    user_data: Pointer;
  end; }

  _lv_global_t = record
  end;

  lv_global_t = _lv_global_t;

  (**
   * Groups can be used to logically hold objects so that they can be individually focused.
   * They are NOT for laying out objects on a screen (try layouts for that).
   *)
  _lv_group_t = record
  end;

  (**
   * Describe the common methods of every object.
   * Similar to a C++ class.
   *)
  _lv_obj_class_t = record
  end;

  (**
   * Used as the event parameter of ::LV_EVENT_HIT_TEST to check if an `point` can click the object or not.
   * `res` should be set like this:
   *   - If already set to `false` another event wants that point non clickable. If you want to respect it leave it as `false` or set `true` to overwrite it.
   *   - If already set `true` and `point` shouldn't be clickable set to `false`
   *   - If already set to `true` you agree that `point` can click the object leave it as `true`
   *)
  _lv_hit_test_info_t = record
  end;
  lv_hit_test_info_t = _lv_hit_test_info_t;
  Plv_hit_test_info_t = ^lv_hit_test_info_t;

  (**
   * Used as the event parameter of ::LV_EVENT_COVER_CHECK to check if an area is covered by the object or not.
   * In the event use `const lv_area_t * area = lv_event_get_cover_area(e)` to get the area to check
   * and `lv_event_set_cover_res(e, res)` to set the result.
   *)
  _lv_cover_check_info_t = record
    res: lv_cover_res_t;
    area: Plv_area_t;
  end;
  lv_cover_check_info_t = _lv_cover_check_info_t;

  (**
   * Special, rarely used attributes.
   * They are allocated automatically if any elements is set.
   *)
  _lv_obj_spec_attr_t = record
  end;
  lv_obj_spec_attr_t = _lv_obj_spec_attr_t;
  Plv_obj_spec_attr_t = ^lv_obj_spec_attr_t;

  _lv_obj_t = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_obj_style_t = record
  end;
  lv_obj_style_t = _lv_obj_style_t;
  Plv_obj_style_t = ^lv_obj_style_t;

  _lv_obj_style_transition_dsc_t = record
  end;
  lv_obj_style_transition_dsc_t = _lv_obj_style_transition_dsc_t;
  Plv_obj_style_transition_dsc_t = ^lv_obj_style_transition_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_display_t = record
  end;
  lv_display_t = _lv_display_t;
  Plv_display_t = ^lv_display_t;

  lv_display_flush_cb_t = procedure(disp: Plv_display_t; const area: Plv_area_t; px_map: PByte);

  lv_display_flush_wait_cb_t = procedure(disp: Plv_display_t); cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_draw_image_sup_t = record
  end;
  lv_draw_image_sup_t = _lv_draw_image_sup_t;
  Plv_draw_image_sup_t = ^lv_draw_image_sup_t;

  (** Store some info to speed up drawing of very large texts
   * It takes a lot of time to get the first visible character because
   * all the previous characters needs to be checked to calculate the positions.
   * This structure stores an earlier (e.g. at -1000 px) coordinate and the index of that line.
   * Therefore the calculations can start from here.*)
  _lv_draw_label_hint_t = record
  end;
  lv_draw_label_hint_t = _lv_draw_label_hint_t;
  Plv_draw_label_hint_t = ^lv_draw_label_hint_t;

  _lv_draw_glyph_dsc_t = record
  end;
  lv_draw_glyph_dsc_t = _lv_draw_glyph_dsc_t;
  Plv_draw_glyph_dsc_t = ^lv_draw_glyph_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_draw_mask_rect_dsc_t = record
  end;
  lv_draw_mask_rect_dsc_t = _lv_draw_mask_rect_dsc_t;
  Plv_draw_mask_rect_dsc_t = ^lv_draw_mask_rect_dsc_t;

  (**
   * Typedefs from various lvgl modules.
   * They are defined here to avoid circular dependencies.
   *)
  lv_obj_t = _lv_obj_t;
  Plv_obj_t = ^lv_obj_t;
  PPlv_obj_t = ^Plv_obj_t;

  lv_screen_create_cb_t = function(): Plv_obj_t; cdecl;
  lv_layout_update_cb_t = procedure(p1: Plv_obj_t; user_data: Pointer); cdecl;

  lv_obj_tree_walk_cb_t = function(p1: Plv_obj_t; p2: Pointer): lv_obj_tree_walk_res_t; cdecl;

  lv_style_prop_t = Integer;
  Plv_style_prop_t = ^lv_style_prop_t;
  lv_obj_class_t = _lv_obj_class_t;
  Plv_obj_class_t = ^lv_obj_class_t;

  lv_obj_class_event_cb_t = procedure(class_p: Plv_obj_class_t; e: Plv_event_t); cdecl;

  lv_group_t = _lv_group_t;
  Plv_group_t = ^lv_group_t;

  lv_group_focus_cb_t = procedure(p1: Plv_group_t); cdecl;

  lv_group_edge_cb_t = procedure(p1: Plv_group_t; bool: Integer); cdecl;

  lv_layer_t = _lv_layer_t;
  Plv_layer_t = ^lv_layer_t;
  lv_draw_unit_t = _lv_draw_unit_t;
  Plv_draw_unit_t = ^lv_draw_unit_t;
  lv_draw_task_t = _lv_draw_task_t;
  Plv_draw_task_t = ^lv_draw_task_t;


  Plv_theme_t = Pointer;
  PPlv_theme_t = ^Plv_theme_t;

  Plv_anim_timeline_t = Pointer;
  PPlv_anim_timeline_t = ^Plv_anim_timeline_t;

  lv_font_class_t = _lv_font_class_t;
  Plv_font_class_t = ^lv_font_class_t;

  Plv_font_manager_t = Pointer;
  PPlv_font_manager_t = ^Plv_font_manager_t;

  lv_image_decoder_dsc_t = _lv_image_decoder_dsc_t;
  Plv_image_decoder_dsc_t = ^lv_image_decoder_dsc_t;
  lv_draw_image_dsc_t = _lv_draw_image_dsc_t;
  Plv_draw_image_dsc_t = ^lv_draw_image_dsc_t;



  (**********************
   *      TYPEDEFS
   **********************)
  P_anonymous_type_48 = ^_anonymous_type_48;
  _anonymous_type_48 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_binfont_font_src_t = _anonymous_type_48;

  (** This describes a glyph.*)
  P_anonymous_type_49 = ^_anonymous_type_49;
  _anonymous_type_49 = record
  end;

  (** This describes a glyph.*)
  lv_font_fmt_txt_glyph_dsc_t = _anonymous_type_49;
  Plv_font_fmt_txt_glyph_dsc_t = ^lv_font_fmt_txt_glyph_dsc_t;

  (** Format of font character map.*)
  lv_font_fmt_txt_cmap_type_t = (
    LV_FONT_FMT_TXT_CMAP_FORMAT0_FULL = 0,
    LV_FONT_FMT_TXT_CMAP_SPARSE_FULL = 1,
    LV_FONT_FMT_TXT_CMAP_FORMAT0_TINY = 2,
    LV_FONT_FMT_TXT_CMAP_SPARSE_TINY = 3);
  Plv_font_fmt_txt_cmap_type_t = ^lv_font_fmt_txt_cmap_type_t;

  (**
   * Map codepoints to a `glyph_dsc`s
   * Several formats are supported to optimize memory usage
   * See https://github.com/lvgl/lv_font_conv/blob/master/doc/font_spec.md
   *)
  P_anonymous_type_50 = ^_anonymous_type_50;
  _anonymous_type_50 = record
  end;

  (**
   * Map codepoints to a `glyph_dsc`s
   * Several formats are supported to optimize memory usage
   * See https://github.com/lvgl/lv_font_conv/blob/master/doc/font_spec.md
   *)
  lv_font_fmt_txt_cmap_t = _anonymous_type_50;
  Plv_font_fmt_txt_cmap_t = ^lv_font_fmt_txt_cmap_t;

  (** A simple mapping of kern values from pairs*)
  P_anonymous_type_51 = ^_anonymous_type_51;
  _anonymous_type_51 = record
  end;

  (** A simple mapping of kern values from pairs*)
  lv_font_fmt_txt_kern_pair_t = _anonymous_type_51;

  (** More complex but more optimal class based kern value storage*)
  P_anonymous_type_52 = ^_anonymous_type_52;
  _anonymous_type_52 = record
  end;

  (** More complex but more optimal class based kern value storage*)
  lv_font_fmt_txt_kern_classes_t = _anonymous_type_52;

  (** Bitmap formats*)
  lv_font_fmt_txt_bitmap_format_t = (
    LV_FONT_FMT_TXT_PLAIN = 0,
    LV_FONT_FMT_TXT_COMPRESSED = 1,
    LV_FONT_FMT_TXT_COMPRESSED_NO_PREFILTER = 2);
  Plv_font_fmt_txt_bitmap_format_t = ^lv_font_fmt_txt_bitmap_format_t;

  (** Describe store for additional data for fonts *)
  P_anonymous_type_53 = ^_anonymous_type_53;
  _anonymous_type_53 = record
  end;

  (** Describe store for additional data for fonts *)
  lv_font_fmt_txt_dsc_t = _anonymous_type_53;

  P_anonymous_type_54 = ^_anonymous_type_54;
  _anonymous_type_54 = record
  end;

  lv_builtin_font_src_t = _anonymous_type_54;

  P_anonymous_type_55 = ^_anonymous_type_55;
  _anonymous_type_55 = record
  end;

  P_anonymous_type_56 = ^_anonymous_type_56;
  _anonymous_type_56 = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_indev_t = record
  end;
  lv_indev_t = _lv_indev_t;
  Plv_indev_t = ^lv_indev_t;

  lv_indev_read_cb_t = procedure(indev: Plv_indev_t; data: Plv_indev_data_t); //cdecl;

  (**
   * \brief       Enum of frogfs entry types
   *)
  frogfs_entry_type_t = (
    FROGFS_ENTRY_TYPE_DIR = 0,
    FROGFS_ENTRY_TYPE_FILE = 1);
  Pfrogfs_entry_type_t = ^frogfs_entry_type_t;

  (**
   * \brief       Compression algorithm ids
   *)
  frogfs_comp_algo_t = (
    FROGFS_COMP_ALGO_NONE = 0,
    FROGFS_COMP_ALGO_ZLIB = 1,
    FROGFS_COMP_ALGO_HEATSHRINK = 2,
    FROGFS_COMP_ALGO_GZIP = 3);
  Pfrogfs_comp_algo_t = ^frogfs_comp_algo_t;

  (**
   * \brief       Configuration for the \a frogfs_init function
   *)
  frogfs_config_t = record
    (** address of an frogfs filesystem in memory *)
    addr: Pointer;
  end;

  Pfrogfs_fs_t = Pointer;
  PPfrogfs_fs_t = ^Pfrogfs_fs_t;

  (**
   * \brief       Structure filled by the \a frogfs_stat function
   *)
  frogfs_stat_t = record
    (** entry type *)
    &type: frogfs_entry_type_t;
    (** uncompressed file size *)
    size: NativeUInt;
    (** compression type *)
    compression: frogfs_comp_algo_t;
    (** compressed file size *)
    compressed_sz: NativeUInt;
  end;

  (**
   * \brief       A frogfs directory handle
   *)
  frogfs_dh_t = record
    (** filesystem handle *)
    fs: Pfrogfs_fs_t;
    (** directory entry *)
    entry: Pfrogfs_entry_t;
  end;

  (**
   * \brief       A frogfs file handle
   *)
  frogfs_fh_t = record
    (** filesystem handle *)
    fs: Pfrogfs_fs_t;
    (** file entry *)
    entry: Pfrogfs_entry_t;
  end;

  (**
   * \brief       Filesystem header
   *)
  frogfs_head_t = record
  end;

  (**
   * \brief       Hash table entry
   *)
  frogfs_hash_t = record
  end;

  P_anonymous_type_57 = ^_anonymous_type_57;
  _anonymous_type_57 = record
  end;

  (**
   * \brief       Entry header
   *)
  frogfs_entry_t = record
  end;

  (**
   * \brief       Directory object header
   *)
  frogfs_dir_t = record
  end;

  (**
   * \brief       File object header
   *)
  frogfs_file_t = record
  end;

  (**
   * \brief       Compressed file object header
   *)
  frogfs_comp_t = record
  end;

  (**
   * \brief       Filesystem footer
   *)
  frogfs_foot_t = record
  end;

  (**
   * \brief       Structure describing a frogfs file entry
   *)
  P_anonymous_type_58 = ^_anonymous_type_58;
  _anonymous_type_58 = record
  end;

  (**
   * \brief       Structure describing a frogfs directory entry
   *)
  P_anonymous_type_59 = ^_anonymous_type_59;
  _anonymous_type_59 = record
  end;

  (**
   * \brief       Structure of function pointers that describe a decompressor
   *)
  frogfs_decomp_funcs_t = record
  end;

  _anonymous_type_60 = (
    GIF_PALETTE_RGB565_LE = 0,
    GIF_PALETTE_RGB565_BE = 1,
    GIF_PALETTE_RGB888 = 2,
    GIF_PALETTE_RGB8888 = 3,
    GIF_PALETTE_1BPP = 4,
    GIF_PALETTE_1BPP_OLED = 5);
  P_anonymous_type_60 = ^_anonymous_type_60;

  _anonymous_type_61 = (
    GIF_DRAW_RAW = 0,
    GIF_DRAW_COOKED = 1);
  P_anonymous_type_61 = ^_anonymous_type_61;

  _anonymous_type_62 = (
    GIF_SUCCESS = 0,
    GIF_DECODE_ERROR = 1,
    GIF_TOO_WIDE = 2,
    GIF_INVALID_PARAMETER = 3,
    GIF_UNSUPPORTED_FEATURE = 4,
    GIF_FILE_NOT_OPEN = 5,
    GIF_EARLY_EOF = 6,
    GIF_EMPTY_FRAME = 7,
    GIF_BAD_FILE = 8,
    GIF_ERROR_MEMORY = 9);
  P_anonymous_type_62 = ^_anonymous_type_62;

  gif_file_tag = record
  end;

  GIFFILE = gif_file_tag;

  gif_info_tag = record
  end;

  GIFINFO = gif_info_tag;
  PGIFINFO = ^GIFINFO;

  gif_draw_tag = record
  end;

  GIFDRAW = gif_draw_tag;
  PGIFDRAW = ^GIFDRAW;

  PGIF_READ_CALLBACK = function(): Integer; cdecl;

  PGIF_SEEK_CALLBACK = function(): Integer; cdecl;

  PGIF_DRAW_CALLBACK = procedure(pDraw: PGIFDRAW); cdecl;

  PGIF_OPEN_CALLBACK = function(const szFilename: AnsiString; pFileSize: PInt32): Pointer; cdecl;

  PGIF_CLOSE_CALLBACK = procedure(pHandle: Plv_fs_file_t); cdecl;

  PGIF_ALLOC_CALLBACK = function(iSize: UInt32): Pointer; cdecl;

  PGIF_FREE_CALLBACK = procedure(buffer: Pointer); cdecl;

  gif_image_tag = record
  end;

  GIFIMAGE = gif_image_tag;
  PGIFIMAGE = ^GIFIMAGE;

  _anonymous_type_63 = (
    STBI_default = 0,
    STBI_grey = 1,
    STBI_grey_alpha = 2,
    STBI_rgb = 3,
    STBI_rgb_alpha = 4);
  P_anonymous_type_63 = ^_anonymous_type_63;
  stbi_uc = Byte;
  Pstbi_uc = ^stbi_uc;
  stbi_us = Word;
  Pstbi_us = ^stbi_us;

  //////////////////////////////////////////////////////////////////////////////
  stbi_io_callbacks = record
    read: function(user: Pointer; data: AnsiString; size: Integer): Integer; cdecl;
    skip: procedure(user: Pointer; n: Integer); cdecl;
    eof: function(user: Pointer): Integer; cdecl;
  end;

  (**
   * Type for async callback.
   *)
  lv_async_cb_t = procedure(p1: Pointer); cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  _lv_anim_timeline_dsc_t = record
  end;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_anim_timeline_dsc_t = _lv_anim_timeline_dsc_t;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_rb_color_t = (
    LV_RB_COLOR_RED = 0,
    LV_RB_COLOR_BLACK = 1);
  Plv_rb_color_t = ^lv_rb_color_t;
  lv_rb_compare_res_t = Integer;

  lv_rb_compare_t = function(const a: Pointer; const b: Pointer): lv_rb_compare_res_t; cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_iter_next_cb = function(instance: Pointer; context: Pointer; elem: Pointer): lv_result_t; cdecl;

  lv_iter_inspect_cb = procedure(elem: Pointer); cdecl;

  (**********************
   *      TYPEDEFS
   **********************)
  lv_circle_buf_fill_cb_t = function(buf: Pointer; buff_len: Cardinal; index: Integer; user_data: Pointer): Boolean; cdecl;
  (**********************
   *      TYPEDEFS
   **********************)

   (**
    * Describe the common methods of every object.
    * Similar to a C++ class.
    *)
   _lv_tree_class_t = record
   end;

   (** Description of a tree node*)
   _lv_tree_node_t = record
   end;


  lv_tree_class_t = _lv_tree_class_t;
  Plv_tree_class_t = ^lv_tree_class_t;
  lv_tree_node_t = _lv_tree_node_t;
  Plv_tree_node_t = ^lv_tree_node_t;
  PPlv_tree_node_t = ^Plv_tree_node_t;

  lv_tree_constructor_cb_t = procedure(const class_p: Plv_tree_class_t; node: Plv_tree_node_t); cdecl;

  lv_tree_destructor_cb_t = procedure(const class_p: Plv_tree_class_t; node: Plv_tree_node_t); cdecl;

  _lv_tree_walk_mode_t = (
    LV_TREE_WALK_PRE_ORDER = 0,
    LV_TREE_WALK_POST_ORDER = 1);
  P_lv_tree_walk_mode_t = ^_lv_tree_walk_mode_t;
  lv_tree_walk_mode_t = _lv_tree_walk_mode_t;

  lv_tree_traverse_cb_t = function(const node: Plv_tree_node_t; user_data: Pointer): Boolean; cdecl;

  lv_tree_before_cb_t = function(const node: Plv_tree_node_t; user_data: Pointer): Boolean; cdecl;

  lv_tree_after_cb_t = procedure(const node: Plv_tree_node_t; user_data: Pointer); cdecl;

  (**********************
   *    TYPEDEFS
   **********************)
  lv_theme_apply_cb_t = procedure(p1: Plv_theme_t; p2: Plv_obj_t); cdecl;

(**
 * Return with sinus of an angle
 * @param angle
 * @return sinus of 'angle'. sin(-90) = -32767, sin(90) = 32767
 *)
function lv_trigo_sin(angle: SmallInt): Integer; cdecl; external;

function lv_trigo_cos(angle: SmallInt): Integer; cdecl; external;

(**
 * Calculate the y value of cubic-bezier(x1, y1, x2, y2) function as specified x.
 * @param x time in range of [0..LV_BEZIER_VAL_MAX]
 * @param x1 x of control point 1 in range of [0..LV_BEZIER_VAL_MAX]
 * @param y1 y of control point 1 in range of [0..LV_BEZIER_VAL_MAX]
 * @param x2 x of control point 2 in range of [0..LV_BEZIER_VAL_MAX]
 * @param y2 y of control point 2 in range of [0..LV_BEZIER_VAL_MAX]
 * @return the value calculated
 *)
function lv_cubic_bezier(x, x1, y1, x2, y2: Integer): Integer; cdecl; external;

(**
 * Calculate a value of a Cubic Bezier function.
 * @param t time in range of [0..LV_BEZIER_VAL_MAX]
 * @param u0 must be 0
 * @param u1 control value 1 values in range of [0..LV_BEZIER_VAL_MAX]
 * @param u2 control value 2 in range of [0..LV_BEZIER_VAL_MAX]
 * @param u3 must be LV_BEZIER_VAL_MAX
 * @return the value calculated from the given parameters in range of [0..LV_BEZIER_VAL_MAX]
 *)
function lv_bezier3(t: Integer; u0: Integer; u1: LongWord; u2: Integer; u3: Integer): Integer; cdecl; external;

(**
 * Calculate the atan2 of a vector.
 * @param x
 * @param y
 * @return the angle in degree calculated from the given parameters in range of [0..360]
 *)
function lv_atan2(x: Integer; y: Integer): Word; cdecl; external;

(**
 * Get the square root of a number
 * @param x integer which square root should be calculated
 * @param q store the result here. q->i: integer part, q->f: fractional part in 1/256 unit
 * @param mask optional to skip some iterations if the magnitude of the root is known.
 * Set to 0x8000 by default.
 * If root < 16: mask = 0x80
 * If root < 256: mask = 0x800
 * Else: mask = 0x8000
 *)
procedure lv_sqrt(x: Integer; q: Plv_sqrt_res_t; mask: Integer); cdecl; external;

(**
 * Alternative (fast, approximate) implementation for getting the square root of an integer.
 * @param x integer which square root should be calculated
 *)
function lv_sqrt32(x: LongWord): Integer; cdecl; external;

(**
 * Calculate the integer exponents.
 * @param base
 * @param exp
 * @return base raised to the power exponent
 *)
function lv_pow(base: Int64; exp: ShortInt): Int64; cdecl; external;

(**
 * Get the mapped of a number given an input and output range
 * @param x integer which mapped value should be calculated
 * @param min_in min input range
 * @param max_in max input range
 * @param min_out max output range
 * @param max_out max output range
 * @return the mapped number
 *)
function lv_map(x, min_in, max_in, min_out, max_out: Integer): Integer; cdecl; external;

(**
 * Set the seed of the pseudo random number generator
 * @param seed a number to initialize the random generator
 *)
procedure lv_rand_set_seed(seed: LongWord); cdecl; external;

(**
 * Get a pseudo random number in the given range
 * @param min   the minimum value
 * @param max   the maximum value
 * @return return the random number. min <= return_value <= max
 *)
function lv_rand(min, max: LongWord): LongWord; cdecl; external;

(**
 * Initialize an area
 * @param area_p pointer to an area
 * @param x1 left coordinate of the area
 * @param y1 top coordinate of the area
 * @param x2 right coordinate of the area
 * @param y2 bottom coordinate of the area
 *)
procedure lv_area_set(area_p: Plv_area_t; x1: Integer; y1: Integer; x2: Integer; y2: Integer); cdecl; external;

(**
 * Get the width of an area
 * @param area_p pointer to an area
 * @return the width of the area (if x1 == x2 -> width = 1)
 *)
function lv_area_get_width(const area_p: Plv_area_t): Integer; cdecl; external;

(**
 * Get the height of an area
 * @param area_p pointer to an area
 * @return the height of the area (if y1 == y2 -> height = 1)
 *)
function lv_area_get_height(const area_p: Plv_area_t): Integer; cdecl; external;

(**
 * Set the width of an area
 * @param area_p pointer to an area
 * @param w the new width of the area (w == 1 makes x1 == x2)
 *)
procedure lv_area_set_width(area_p: Plv_area_t; w: Integer); cdecl; external;

(**
 * Set the height of an area
 * @param area_p pointer to an area
 * @param h the new height of the area (h == 1 makes y1 == y2)
 *)
procedure lv_area_set_height(area_p: Plv_area_t; h: Integer); cdecl; external;

(**
 * Return with area of an area (x * y)
 * @param area_p pointer to an area
 * @return size of area
 *)
function lv_area_get_size(const area_p: Plv_area_t): Integer; cdecl; external;

procedure lv_area_increase(area: Plv_area_t; w_extra: Integer; h_extra: Integer); cdecl; external;

procedure lv_area_move(area: Plv_area_t; x_ofs: Integer; y_ofs: Integer); cdecl; external;

(**
 * Align an area to another
 * @param base an area where the other will be aligned
 * @param to_align the area to align
 * @param align `LV_ALIGN_...`
 * @param ofs_x X offset
 * @param ofs_y Y offset
 *)
procedure lv_area_align(const base: Plv_area_t; to_align: Plv_area_t; align: lv_align_t; ofs_x: Integer; ofs_y: Integer); cdecl; external;

(**
 * Transform a point
 * @param point         pointer to a point
 * @param angle         angle with 0.1 resolutions (123 means 12.3Â°)
 * @param scale_x       horizontal zoom, 256 means 100%
 * @param scale_y       vertical zoom, 256 means 100%
 * @param pivot         pointer to the pivot point of the transformation
 * @param zoom_first    true: zoom first and rotate after that; else: opposite order
 *)
procedure lv_point_transform(point: Plv_point_t; angle: Integer; scale_x: Integer; scale_y: Integer; const pivot: Plv_point_t; zoom_first: Integer); cdecl; external;

(**
 * Transform an array of points
 * @param points        pointer to an array of points
 * @param count         number of points in the array
 * @param angle         angle with 0.1 resolutions (123 means 12.3Â°)
 * @param scale_x       horizontal zoom, 256 means 100%
 * @param scale_y       vertical zoom, 256 means 100%
 * @param pivot         pointer to the pivot point of the transformation
 * @param zoom_first    true: zoom first and rotate after that; else: opposite order
 *)
procedure lv_point_array_transform(points: Plv_point_t; count: NativeUInt; angle: Integer; scale_x: Integer; scale_y: Integer; const pivot: Plv_point_t; zoom_first: Integer); cdecl; external;

function lv_point_from_precise(const p: Plv_point_precise_t): lv_point_t; cdecl; external;

function lv_point_to_precise(const p: Plv_point_t): lv_point_precise_t; cdecl; external;

procedure lv_point_set(p: Plv_point_t; x: Integer; y: Integer); cdecl; external;

procedure lv_point_precise_set(p: Plv_point_precise_t; x: lv_value_precise_t; y: lv_value_precise_t); cdecl; external;

procedure lv_point_swap(p1: Plv_point_t; p2: Plv_point_t); cdecl; external;

procedure lv_point_precise_swap(p1: Plv_point_precise_t; p2: Plv_point_precise_t); cdecl; external;

(**
 * Convert a percentage value to `int32_t`.
 * Percentage values are stored in special range
 * @param x the percentage (0..1000)
 * @return a coordinate that stores the percentage
 *)
function lv_pct(x: Word): Integer; cdecl; external;

function lv_pct_to_px(v, base: Integer): Integer; cdecl; external;

(**
 * @brief Copies a block of memory from a source address to a destination address.
 * @param dst Pointer to the destination array where the content is to be copied.
 * @param src Pointer to the source of data to be copied.
 * @param len Number of bytes to copy.
 * @return Pointer to the destination array.
 * @note The function does not check for any overlapping of the source and destination memory blocks.
 *)
function lv_memcpy(dst: Pointer; const src: Pointer; len: NativeUInt): Pointer; cdecl; external;

(**
 * @brief Fills a block of memory with a specified value.
 * @param dst Pointer to the destination array to fill with the specified value.
 * @param v Value to be set. The value is passed as an int, but the function fills
 *          the block of memory using the unsigned char conversion of this value.
 * @param len Number of bytes to be set to the value.
 *)
procedure lv_memset(dst: Pointer; v: Integer; len: NativeUInt); cdecl; external;

(**
 * @brief Move a block of memory from source to destination
 * @param dst Pointer to the destination array where the content is to be copied.
 * @param src Pointer to the source of data to be copied.
 * @param len Number of bytes to copy
 * @return Pointer to the destination array.
 *)
function lv_memmove(dst: Pointer; const src: Pointer; len: NativeUInt): Pointer; cdecl; external;

(**
 * @brief This function will compare two memory blocks
 * @param p1 Pointer to the first memory block
 * @param p2 Pointer to the second memory block
 * @param len Number of bytes to compare
 * @return The difference between the value of the first unmatching byte.
 *)
function lv_memcmp(const p1: Pointer; const p2: Pointer; len: NativeUInt): Integer; cdecl; external;

(**
 * @brief Computes the length of the string str up to (but not including) the terminating null character.
 * @param str Pointer to the null-terminated byte string to be examined.
 * @return The length of the string in bytes.
 *)
function lv_strlen(const str: AnsiString): NativeUInt; cdecl; external;

(**
 * @brief Computes the length of the string str up to (but not including) the terminating null character,
 *        or the given maximum length.
 * @param str Pointer to byte string that is null-terminated or at least max_len bytes long.
 * @param max_len Maximum number of characters to examine.
 * @return The length of the string in bytes.
 *)
function lv_strnlen(const str: AnsiString; max_len: NativeUInt): NativeUInt; cdecl; external;

(**
 * @brief Copies up to dst_size-1 (non-null) characters from src to dst. A null terminator is always added.
 * @param dst Pointer to the destination array where the content is to be copied.
 * @param src Pointer to the source of data to be copied.
 * @param dst_size Maximum number of characters to be copied to dst, including the null character.
 * @return The length of src. The return value is equivalent to the value returned by lv_strlen(src)
 *)
function lv_strlcpy(dst: AnsiString; const src: AnsiString; dst_size: NativeUInt): NativeUInt; cdecl; external;

(**
 * @brief Copies up to dest_size characters from the string pointed to by src to the character array pointed to by dst
 *        and fills the remaining length with null bytes.
 * @param dst Pointer to the destination array where the content is to be copied.
 * @param src Pointer to the source of data to be copied.
 * @param dest_size Maximum number of characters to be copied to dst.
 * @return A pointer to the destination array, which is dst.
 * @note dst will not be null terminated if dest_size bytes were copied from src before the end of src was reached.
 *)
function lv_strncpy(dst: AnsiString; const src: AnsiString; dest_size: NativeUInt): AnsiString; cdecl; external;

(**
 * @brief Copies the string pointed to by src, including the terminating null character,
 *        to the character array pointed to by dst.
 * @param dst Pointer to the destination array where the content is to be copied.
 * @param src Pointer to the source of data to be copied.
 * @return A pointer to the destination array, which is dst.
 *)
function lv_strcpy(dst: AnsiString; const src: AnsiString): AnsiString; cdecl; external;

(**
 * @brief  This function will compare two strings without specified length.
 * @param s1    pointer to the first string
 * @param s2    pointer to the second string
 * @return      the difference between the value of the first unmatching character.
 *)
function lv_strcmp(const s1: AnsiString; const s2: AnsiString): Integer; cdecl; external;

(**
 * @brief  This function will compare two strings up to the given length.
 * @param s1    pointer to the first string
 * @param s2    pointer to the second string
 * @param len   the maximum amount of characters to compare
 * @return      the difference between the value of the first unmatching character.
 *)
function lv_strncmp(const s1: AnsiString; const s2: AnsiString; len: NativeUInt): Integer; cdecl; external;

(**
 * @brief Duplicate a string by allocating a new one and copying the content.
 * @param src Pointer to the source of data to be copied.
 * @return A pointer to the new allocated string. NULL if failed.
 *)
function lv_strdup(const src: AnsiString): AnsiString; cdecl; external;

(**
 * @brief Duplicate a string by allocating a new one and copying the content
 *        up to the end or the specified maximum length, whichever comes first.
 * @param src Pointer to the source of data to be copied.
 * @param max_len Maximum number of characters to be copied.
 * @return Pointer to a newly allocated null-terminated string. NULL if failed.
 *)
function lv_strndup(const src: AnsiString; max_len: NativeUInt): AnsiString; cdecl; external;

(**
 * @brief Copies the string pointed to by src, including the terminating null character,
 *        to the end of the string pointed to by dst.
 * @param dst Pointer to the destination string where the content is to be appended.
 * @param src Pointer to the source of data to be copied.
 * @return A pointer to the destination string, which is dst.
 *)
function lv_strcat(dst: AnsiString; const src: AnsiString): AnsiString; cdecl; external;

(**
 * @brief Copies up to src_len characters from the string pointed to by src
 *        to the end of the string pointed to by dst.
 *        A terminating null character is appended to dst even if no null character
 *        was encountered in src after src_len characters were copied.
 * @param dst Pointer to the destination string where the content is to be appended.
 * @param src Pointer to the source of data to be copied.
 * @param src_len Maximum number of characters from src to be copied to the end of dst.
 * @return A pointer to the destination string, which is dst.
 *)
function lv_strncat(dst: AnsiString; const src: AnsiString; src_len: NativeUInt): AnsiString; cdecl; external;

(**
 * @brief Searches for the first occurrence of character c in the string str.
 * @param str Pointer to the null-terminated byte string to be searched.
 * @param c The character to be searched for.
 * @return A pointer to the first occurrence of character c in the string str, or a null pointer if c is not found.
 *)
function lv_strchr(const str: AnsiString; c: Integer): AnsiString; cdecl; external;

(**
 * Initialize to use malloc/free/realloc etc
 *)
procedure lv_mem_init(); cdecl; external;

(**
 * Drop all dynamically allocated memory and reset the memory pools' state
 *)
procedure lv_mem_deinit(); cdecl; external;

function lv_mem_add_pool(mem: Pointer; bytes: NativeUInt): lv_mem_pool_t; cdecl; external;

procedure lv_mem_remove_pool(pool: lv_mem_pool_t); cdecl; external;

(**
 * Allocate memory dynamically
 * @param size requested size in bytes
 * @return pointer to allocated uninitialized memory, or NULL on failure
 *)
function lv_malloc(size: NativeUInt): Pointer; cdecl; external;

(**
 * Allocate a block of zeroed memory dynamically
 * @param num requested number of element to be allocated.
 * @param size requested size of each element in bytes.
 * @return pointer to allocated zeroed memory, or NULL on failure
 *)
function lv_calloc(num: NativeUInt; size: NativeUInt): Pointer; cdecl; external;

(**
 * Allocate zeroed memory dynamically
 * @param size requested size in bytes
 * @return pointer to allocated zeroed memory, or NULL on failure
 *)
function lv_zalloc(size: NativeUInt): Pointer; cdecl; external;

(**
 * Allocate zeroed memory dynamically
 * @param size requested size in bytes
 * @return pointer to allocated zeroed memory, or NULL on failure
 *)
function lv_malloc_zeroed(size: NativeUInt): Pointer; cdecl; external;

(**
 * Free an allocated data
 * @param data pointer to an allocated memory
 *)
procedure lv_free(data: Pointer); cdecl; external;

(**
 * Reallocate a memory with a new size. The old content will be kept.
 * @param data_p pointer to an allocated memory.
 *               Its content will be copied to the new memory block and freed
 * @param new_size the desired new size in byte
 * @return pointer to the new memory, NULL on failure
 *)
function lv_realloc(data_p: Pointer; new_size: NativeUInt): Pointer; cdecl; external;

(**
 * Reallocate a memory with a new size. The old content will be kept.
 * In case of failure, the old pointer is free'd.
 * @param data_p pointer to an allocated memory.
 *               Its content will be copied to the new memory block and freed
 * @param new_size the desired new size in byte
 * @return pointer to the new memory, NULL on failure
 *)
function lv_reallocf(data_p: Pointer; new_size: NativeUInt): Pointer; cdecl; external;

(**
 * Used internally to execute a plain `malloc` operation
 * @param size      size in bytes to `malloc`
 *)
function lv_malloc_core(size: NativeUInt): Pointer; cdecl; external;

(**
 * Used internally to execute a plain `free` operation
 * @param p      memory address to free
 *)
procedure lv_free_core(p: Pointer); cdecl; external;

(**
 * Used internally to execute a plain realloc operation
 * @param p         memory address to realloc
 * @param new_size  size in bytes to realloc
 *)
function lv_realloc_core(p: Pointer; new_size: NativeUInt): Pointer; cdecl; external;

(**
 * Used internally by lv_mem_monitor() to gather LVGL heap state information.
 * @param mon_p      pointer to lv_mem_monitor_t object to be populated.
 *)
procedure lv_mem_monitor_core(mon_p: Plv_mem_monitor_t); cdecl; external;

function lv_mem_test_core(): lv_result_t; cdecl; external;

(**
 * @brief Tests the memory allocation system by allocating and freeing a block of memory.
 * @return LV_RESULT_OK if the memory allocation system is working properly, or LV_RESULT_INVALID if there is an error.
 *)
function lv_mem_test(): lv_result_t; cdecl; external;

(**
 * Give information about the work memory of dynamic allocation
 * @param mon_p pointer to a lv_mem_monitor_t variable,
 *              the result of the analysis will be stored here
 *)
procedure lv_mem_monitor(mon_p: Plv_mem_monitor_t); cdecl; external;

(**
 * Get the pixel size of a color format in bits, bpp
 * @param cf        a color format (`LV_COLOR_FORMAT_...`)
 * @return          the pixel size in bits
 * @sa              LV_COLOR_FORMAT_GET_BPP
 *)
function lv_color_format_get_bpp(): Integer; cdecl; external;

(**
 * Get the pixel size of a color format in bytes
 * @param cf        a color format (`LV_COLOR_FORMAT_...`)
 * @return          the pixel size in bytes
 * @sa              LV_COLOR_FORMAT_GET_SIZE
 *)
function lv_color_format_get_size(): Integer; cdecl; external;

(**
 * Check if a color format has alpha channel or not
 * @param src_cf    a color format (`LV_COLOR_FORMAT_...`)
 * @return          true: has alpha channel; false: doesn't have alpha channel
 *)
function lv_color_format_has_alpha(src_cf: lv_color_format_t): Boolean; cdecl; external;

(**
 * Create an ARGB8888 color from RGB888 + alpha
 * @param color     an RGB888 color
 * @param opa       the alpha value
 * @return          the ARGB8888 color
 *)
function lv_color_to_32(color: lv_color_t; opa: lv_opa_t): lv_color32_t; cdecl; external;

(**
 * Convert an RGB888 color to an integer
 * @param c     an RGB888 color
 * @return      `c` as an integer
 *)
function lv_color_to_int(c: lv_color_t): Integer; cdecl; external;

(**
 * Check if two RGB888 color are equal
 * @param c1    the first color
 * @param c2    the second color
 * @return      true: equal
 *)
function lv_color_eq(c1, c2: lv_color_t): Boolean; cdecl; external;

(**
 * Check if two ARGB8888 color are equal
 * @param c1    the first color
 * @param c2    the second color
 * @return      true: equal
 *)
function lv_color32_eq(c1, c2: lv_color_t): Boolean; cdecl; external;

(**
 * Create a color from 0x000000..0xffffff input
 * @param c     the hex input
 * @return      the color
 *)
function lv_color_hex(c: LongWord): lv_color_t; cdecl; external;

(**
 * Create an RGB888 color
 * @param r     the red channel (0..255)
 * @param g     the green channel (0..255)
 * @param b     the blue channel (0..255)
 * @return      the color
 *)
function lv_color_make(r: byte; g: byte; b: byte): lv_color_t; cdecl; external;

(**
 * Create an ARGB8888 color
 * @param r     the red channel (0..255)
 * @param g     the green channel (0..255)
 * @param b     the blue channel (0..255)
 * @param a     the alpha channel (0..255)
 * @return      the color
 *)
function lv_color32_make(r: byte; g: byte; b: byte; a: byte): lv_color32_t; cdecl; external;

(**
 * Create a color from 0x000..0xfff input
 * @param c     the hex input (e.g. 0x123 will be 0x112233)
 * @return      the color
 *)
function lv_color_hex3(c: Integer): lv_color_t; cdecl; external;

(**
 * Convert am RGB888 color to RGB565 stored in `uint16_t`
 * @param color     and RGB888 color
 * @return          `color` as RGB565 on `uin16_t`
 *)
function lv_color_to_u16(color: lv_color_t): Word; cdecl; external;

(**
 * Convert am RGB888 color to XRGB8888 stored in `uint32_t`
 * @param color     and RGB888 color
 * @return          `color` as XRGB8888 on `uin32_t` (the alpha channel is always set to 0xFF)
 *)
function lv_color_to_u32(color: lv_color_t): LongWord; cdecl; external;

(**
 * Mix white to a color
 * @param c     the base color
 * @param lvl   the intensity of white (0: no change, 255: fully white)
 * @return      the mixed color
 *)
function lv_color_lighten(c: lv_color_t; lvl: lv_opa_t): lv_color_t; cdecl; external;

(**
 * Mix black to a color
 * @param c     the base color
 * @param lvl   the intensity of black (0: no change, 255: fully black)
 * @return      the mixed color
 *)
function lv_color_darken(c: lv_color_t; lvl: lv_opa_t): lv_color_t; cdecl; external;

(**
 * Convert a HSV color to RGB
 * @param h hue [0..359]
 * @param s saturation [0..100]
 * @param v value [0..100]
 * @return the given RGB color in RGB (with LV_COLOR_DEPTH depth)
 *)
function lv_color_hsv_to_rgb(h: Integer; s: Integer; v: Integer): lv_color_t; cdecl; external;

(**
 * Convert a 32-bit RGB color to HSV
 * @param r8 8-bit red
 * @param g8 8-bit green
 * @param b8 8-bit blue
 * @return the given RGB color in HSV
 *)
function lv_color_rgb_to_hsv(r8: Integer; g8: Integer; b8: Integer): lv_color_hsv_t; cdecl; external;

(**
 * Convert a color to HSV
 * @param color color
 * @return the given color in HSV
 *)
function lv_color_to_hsv(color: lv_color_t): lv_color_hsv_t; cdecl; external;

(**
 * A helper for white color
 * @return      a white color
 *)
function lv_color_white(): lv_color_t; cdecl; external;

(**
 * A helper for black color
 * @return      a black color
 *)
function lv_color_black(): lv_color_t; cdecl; external;

procedure lv_color_premultiply(c: Plv_color32_t); cdecl; external;

procedure lv_color16_premultiply(c: Plv_color16_t; a: lv_opa_t); cdecl; external;

(**
 * Get the luminance of a color: luminance = 0.3 R + 0.59 G + 0.11 B
 * @param c a color
 * @return the brightness [0..255]
 *)
function lv_color_luminance(c: lv_color_t): Byte; cdecl; external;

(**
 * Get the luminance of a color16: luminance = 0.3 R + 0.59 G + 0.11 B
 * @param c a color
 * @return the brightness [0..255]
 *)
function lv_color16_luminance(const c: lv_color16_t): Byte; cdecl; external;

(**
 * Get the luminance of a color24: luminance = 0.3 R + 0.59 G + 0.11 B
 * @param c a color
 * @return the brightness [0..255]
 *)
function lv_color24_luminance(const c: PByte): Byte; cdecl; external;

(**
 * Get the luminance of a color32: luminance = 0.3 R + 0.59 G + 0.11 B
 * @param c a color
 * @return the brightness [0..255]
 *)
function lv_color32_luminance(c: lv_color32_t): Byte; cdecl; external;

function lv_palette_main(p: lv_palette_t): lv_color_t; cdecl; external;

function lv_palette_lighten(p: lv_palette_t; lvl: Byte): lv_color_t; cdecl; external;

function lv_palette_darken(p: lv_palette_t; lvl: Byte): lv_color_t; cdecl; external;

(**
 *
 * @param fg
 * @param bg
 * @return
 * @note Use bg.alpha in the return value
 * @note Use fg.alpha as mix ratio
 *)
function lv_color_mix32(fg: lv_color32_t; bg: lv_color32_t): lv_color32_t; cdecl; external;

(**
 * @brief Blends two premultiplied ARGB8888 colors while maintaining correct alpha compositing.
 *
 * This function correctly blends the foreground (fg) and background (bg) colors,
 * ensuring that the output remains in a premultiplied alpha format.
 *
 * @param fg The foreground color in premultiplied ARGB8888 format.
 * @param bg The background color in premultiplied ARGB8888 format.
 * @return The resulting blended color in premultiplied ARGB8888 format.
 *
 * @note If the foreground is fully opaque, it is returned as is.
 * @note If the foreground is fully transparent, the background is returned.
 *)
function lv_color_mix32_premultiplied(fg: lv_color32_t; bg: lv_color32_t): lv_color32_t; cdecl; external;

(**
 * Get the brightness of a color
 * @param c   a color
 * @return brightness in range [0..255]
 *)
function lv_color_brightness(c: lv_color_t): Byte; cdecl; external;

procedure lv_color_filter_dsc_init(dsc: Plv_color_filter_dsc_t; cb: lv_color_filter_cb_t); cdecl; external;

(**
 * Blend two colors that have not been pre-multiplied using their alpha values
 * @param fg the foreground color
 * @param bg the background color
 * @return result color
 *)
function lv_color_over32(fg: lv_color32_t; bg: lv_color32_t): lv_color32_t; cdecl; external;

(**
 * Initialize the draw buffer with the default handlers.
 *
 * @param handlers  the draw buffer handlers to set
 *)
procedure lv_draw_buf_init_with_default_handlers(handlers: Plv_draw_buf_handlers_t); cdecl; external;

(**
 * Initialize the draw buffer with given handlers.
 *
 * @param handlers             the draw buffer handlers to set
 * @param buf_malloc_cb        the callback to allocate memory for the buffer
 * @param buf_free_cb          the callback to free memory of the buffer
 * @param buf_copy_cb          the callback to copy a draw buffer to an other
 * @param align_pointer_cb     the callback to align the buffer
 * @param invalidate_cache_cb  the callback to invalidate the cache of the buffer
 * @param flush_cache_cb       the callback to flush buffer
 * @param width_to_stride_cb   the callback to calculate the stride based on the width and color format
 *)
procedure lv_draw_buf_handlers_init(handlers: Plv_draw_buf_handlers_t; buf_malloc_cb: lv_draw_buf_malloc_cb_t; buf_free_cb: lv_draw_buf_free_cb_t; buf_copy_cb: lv_draw_buf_copy_cb_t; align_pointer_cb: lv_draw_buf_align_cb_t; invalidate_cache_cb: lv_draw_buf_cache_operation_cb_t; flush_cache_cb: lv_draw_buf_cache_operation_cb_t; width_to_stride_cb: Integer); cdecl; external;

(**
 * Get the struct which holds the callbacks for draw buf management.
 * Custom callback can be set on the returned value
 * @return                  pointer to the struct of handlers
 *)
function lv_draw_buf_get_handlers(): Plv_draw_buf_handlers_t; cdecl; external;

function lv_draw_buf_get_font_handlers(): Plv_draw_buf_handlers_t; cdecl; external;

function lv_draw_buf_get_image_handlers(): Plv_draw_buf_handlers_t; cdecl; external;

(**
 * Align the address of a buffer. The buffer needs to be large enough for the real data after alignment
 * @param buf           the data to align
 * @param color_format  the color format of the buffer
 * @return              the aligned buffer
 *)
function lv_draw_buf_align(buf: Pointer; color_format: lv_color_format_t): Pointer; cdecl; external;

(**
 * Align the address of a buffer with custom draw buffer handlers.
 * The buffer needs to be large enough for the real data after alignment
 * @param handlers      the draw buffer handlers
 * @param buf           the data to align
 * @param color_format  the color format of the buffer
 * @return              the aligned buffer
 *)
function lv_draw_buf_align_ex(const handlers: Plv_draw_buf_handlers_t; buf: Pointer; color_format: lv_color_format_t): Pointer; cdecl; external;

(**
 * Invalidate the cache of the buffer
 * @param draw_buf     the draw buffer needs to be invalidated
 * @param area         the area to invalidate in the buffer,
 *                     use NULL to invalidate the whole draw buffer address range
 *)
procedure lv_draw_buf_invalidate_cache(const draw_buf: Plv_draw_buf_t; const area: Plv_area_t); cdecl; external;

(**
 * Flush the cache of the buffer
 * @param draw_buf     the draw buffer needs to be flushed
 * @param area         the area to flush in the buffer,
 *                     use NULL to flush the whole draw buffer address range
 *)
procedure lv_draw_buf_flush_cache(const draw_buf: Plv_draw_buf_t; const area: Plv_area_t); cdecl; external;

(**
 * Calculate the stride in bytes based on a width and color format
 * @param w                 the width in pixels
 * @param color_format      the color format
 * @return                  the stride in bytes
 *)
function lv_draw_buf_width_to_stride(w: LongWord; color_format: lv_color_format_t): LongWord; cdecl; external;

(**
 * Calculate the stride in bytes based on a width and color format
 * @param handlers          the draw buffer handlers
 * @param w                 the width in pixels
 * @param color_format      the color format
 * @return                  the stride in bytes
 *)
function lv_draw_buf_width_to_stride_ex(const handlers: Plv_draw_buf_handlers_t; w: LongWord; color_format: lv_color_format_t): LongWord; cdecl; external;

(**
 * Clear an area on the buffer
 * @param draw_buf          pointer to draw buffer
 * @param a                 the area to clear, or NULL to clear the whole buffer
 *)
procedure lv_draw_buf_clear(draw_buf: Plv_draw_buf_t; const a: Plv_area_t); cdecl; external;

(**
 * Note: Eventually, lv_draw_buf_malloc/free will be kept as private.
 *       For now, we use `create` to distinguish with malloc.
 *
 * Create an draw buf by allocating struct for `lv_draw_buf_t` and allocating a buffer for it
 * that meets specified requirements.
 *
 * @param w         the buffer width in pixels
 * @param h         the buffer height in pixels
 * @param cf        the color format for image
 * @param stride    the stride in bytes for image. Use 0 for automatic calculation based on
 *                  w, cf, and global stride alignment configuration.
 *)
function lv_draw_buf_create(w: UInt32; h: UInt32; cf: lv_color_format_t; stride: UInt32): Plv_draw_buf_t; cdecl; external;

(**
 * Note: Eventually, lv_draw_buf_malloc/free will be kept as private.
 *       For now, we use `create` to distinguish with malloc.
 *
 * Create an draw buf by allocating struct for `lv_draw_buf_t` and allocating a buffer for it
 * that meets specified requirements.
 *
 * @param handlers  the draw buffer handlers
 * @param w         the buffer width in pixels
 * @param h         the buffer height in pixels
 * @param cf        the color format for image
 * @param stride    the stride in bytes for image. Use 0 for automatic calculation based on
 *                  w, cf, and global stride alignment configuration.
 *)
function lv_draw_buf_create_ex(const handlers: Plv_draw_buf_handlers_t; w: UInt32; h: UInt32; cf: lv_color_format_t; stride: UInt32): Plv_draw_buf_t; cdecl; external;

(**
 * Duplicate a draw buf with same image size, stride and color format. Copy the image data too.
 * @param draw_buf  the draw buf to duplicate
 * @return          the duplicated draw buf on success, NULL if failed
 *)
function lv_draw_buf_dup(const draw_buf: Plv_draw_buf_t): Plv_draw_buf_t; cdecl; external;

(**
 * Duplicate a draw buf with same image size, stride and color format. Copy the image data too.
 * @param handlers  the draw buffer handlers
 * @param draw_buf  the draw buf to duplicate
 * @return          the duplicated draw buf on success, NULL if failed
 *)
function lv_draw_buf_dup_ex(const handlers: Plv_draw_buf_handlers_t; const draw_buf: Plv_draw_buf_t): Plv_draw_buf_t; cdecl; external;

(**
 * Initialize a draw buf with the given buffer and parameters. Clear draw buffer flag to zero.
 * @param draw_buf  the draw buf to initialize
 * @param w         the buffer width in pixels
 * @param h         the buffer height in pixels
 * @param cf        the color format
 * @param stride    the stride in bytes. Use 0 for automatic calculation
 * @param data      the buffer used for drawing. Unaligned `data` will be aligned internally
 * @param data_size the size of the buffer in bytes
 * @return          return LV_RESULT_OK on success, LV_RESULT_INVALID otherwise
 *)
function lv_draw_buf_init(draw_buf: Plv_draw_buf_t; w: UInt32; h: UInt32; cf: lv_color_format_t; stride: UInt32; data: Pointer; data_size: UInt32): lv_result_t; cdecl; external;

(**
 * Keep using the existing memory, reshape the draw buffer to the given width and height.
 * Return NULL if data_size is smaller than the required size.
 * @param draw_buf  pointer to a draw buffer
 * @param cf        the new color format, use 0 or LV_COLOR_FORMAT_UNKNOWN to keep using the original color format.
 * @param w         the new width in pixels
 * @param h         the new height in pixels
 * @param stride    the stride in bytes for image. Use 0 for automatic calculation.
 *)
function lv_draw_buf_reshape(draw_buf: Plv_draw_buf_t; cf: lv_color_format_t; w: UInt32; h: UInt32; stride: UInt32): Plv_draw_buf_t; cdecl; external;

(**
 * Destroy a draw buf by freeing the actual buffer if it's marked as LV_IMAGE_FLAGS_ALLOCATED in header.
 * Then free the lv_draw_buf_t struct.
 *
 * @param draw_buf  the draw buffer to destroy
 *)
procedure lv_draw_buf_destroy(draw_buf: Plv_draw_buf_t); cdecl; external;

(**
 * Copy an area from a buffer to another
 * @param dest      pointer to the destination draw buffer
 * @param dest_area the area to copy from the destination buffer, if NULL, use the whole buffer
 * @param src       pointer to the source draw buffer
 * @param src_area  the area to copy from the destination buffer, if NULL, use the whole buffer
 * @note `dest_area` and `src_area` should have the same width and height
 * @note  The default copy function required `dest` and `src` to have the same color format.
 * Overwriting dest->handlers->buf_copy_cb can resolve this limitation.
 *)
procedure lv_draw_buf_copy(dest: Plv_draw_buf_t; const dest_area: Plv_area_t; const src: Plv_draw_buf_t; const src_area: Plv_area_t); cdecl; external;

(**
 * Return pointer to the buffer at the given coordinates
 *)
function lv_draw_buf_goto_xy(const buf: Plv_draw_buf_t; x: UInt32; y: UInt32): Pointer; cdecl; external;

(**
 * Adjust the stride of a draw buf in place.
 * @param src       pointer to a draw buffer
 * @param stride    the new stride in bytes for image. Use LV_STRIDE_AUTO for automatic calculation.
 * @return          LV_RESULT_OK: success or LV_RESULT_INVALID: failed
 *)
function lv_draw_buf_adjust_stride(src: Plv_draw_buf_t; stride: UInt32): lv_result_t; cdecl; external;

(**
 * Premultiply draw buffer color with alpha channel.
 * If it's already premultiplied, return directly.
 * Only color formats with alpha channel will be processed.
 *
 * @return LV_RESULT_OK: premultiply success
 *)
function lv_draw_buf_premultiply(draw_buf: Plv_draw_buf_t): lv_result_t; cdecl; external;

function lv_draw_buf_has_flag(const draw_buf: lv_draw_buf_t; flag: lv_image_flags_t): Boolean; cdecl; external;

procedure lv_draw_buf_set_flag(draw_buf: Plv_draw_buf_t; flag: lv_image_flags_t); cdecl; external;

procedure lv_draw_buf_clear_flag(draw_buf: Plv_draw_buf_t; flag: lv_image_flags_t); cdecl; external;

(**
 * As of now, draw buf share same definition as `lv_image_dsc_t`.
 * And is interchangeable with `lv_image_dsc_t`.
 *)
function lv_draw_buf_from_image(buf: Plv_draw_buf_t; const img: Plv_image_dsc_t): lv_result_t; cdecl; external;

procedure lv_draw_buf_to_image(const buf: Plv_draw_buf_t; img: Plv_image_dsc_t); cdecl; external;

(**
 * Set the palette color of an indexed image. Valid only for `LV_COLOR_FORMAT_I1/2/4/8`
 * @param draw_buf pointer to an image descriptor
 * @param index the palette color to set:
 *   - for `LV_COLOR_FORMAT_I1`: 0..1
 *   - for `LV_COLOR_FORMAT_I2`: 0..3
 *   - for `LV_COLOR_FORMAT_I4`: 0..15
 *   - for `LV_COLOR_FORMAT_I8`: 0..255
 * @param color the color to set in lv_color32_t format
 *)
procedure lv_draw_buf_set_palette(draw_buf: Plv_draw_buf_t; index: Integer; color: lv_color32_t); cdecl; external;

(**
 * @deprecated Use lv_draw_buf_set_palette instead.
 *)
procedure lv_image_buf_set_palette(dsc: Plv_image_dsc_t; id: Integer; c: lv_color32_t); cdecl; external;

(**
 * @deprecated Use lv_draw_buffer_create/destroy instead.
 * Free the data pointer and dsc struct of an image.
 *)
procedure lv_image_buf_free(dsc: Plv_image_dsc_t); cdecl; external;

(**
 * Return with the bitmap of a font.
 * It always converts the normal fonts to A8 format in a draw_buf with
 * LV_DRAW_BUF_ALIGN and LV_DRAW_BUF_STRIDE_ALIGN
 * @note You must call lv_font_get_glyph_dsc() to get `g_dsc` (lv_font_glyph_dsc_t)
 *       before you can call this function.
 * @param g_dsc         the glyph descriptor including which font to use, which supply the glyph_index
 *                      and the format.
 * @param draw_buf      a draw buffer that can be used to store the bitmap of the glyph.
 * @return              pointer to the glyph's data.
 *                      It can be a draw buffer for bitmap fonts or an image source for imgfonts.
 *)
function lv_font_get_glyph_bitmap(g_dsc: Plv_font_glyph_dsc_t; draw_buf: Plv_draw_buf_t): Pointer; cdecl; external;

(**
 * Return the bitmap as it is. It works only if the font stores the bitmap in
 * a non-volitile memory.
 * @param g_dsc         the glyph descriptor including which font to use, which supply the glyph_index
 *                      and the format.
 * @return              the bitmap as it is
 *)
function lv_font_get_glyph_static_bitmap(g_dsc: Plv_font_glyph_dsc_t): Pointer; cdecl; external;

(**
 * Get the descriptor of a glyph
 * @param font          pointer to font
 * @param dsc_out       store the result descriptor here
 * @param letter        a UNICODE letter code
 * @param letter_next   the next letter after `letter`. Used for kerning
 * @return true: descriptor is successfully loaded into `dsc_out`.
 *         false: the letter was not found, no data is loaded to `dsc_out`
 *)
function lv_font_get_glyph_dsc(const font: Plv_font_t; dsc_out: Plv_font_glyph_dsc_t; letter: LongWord; letter_next: LongWord): Boolean; cdecl; external;

(**
 * Release the bitmap of a font.
 * @note You must call lv_font_get_glyph_dsc() to get `g_dsc` (lv_font_glyph_dsc_t) before you can call this function.
 * @param g_dsc         the glyph descriptor including which font to use, which supply the glyph_index and the format.
 *)
procedure lv_font_glyph_release_draw_data(g_dsc: Plv_font_glyph_dsc_t); cdecl; external;

(**
 * Get the width of a glyph with kerning
 * @param font          pointer to a font
 * @param letter        a UNICODE letter
 * @param letter_next   the next letter after `letter`. Used for kerning
 * @return the width of the glyph
 *)
function lv_font_get_glyph_width(const font: Plv_font_t; letter: LongWord; letter_next: LongWord): Word; cdecl; external;

(**
 * Get the line height of a font. All characters fit into this height
 * @param font      pointer to a font
 * @return the height of a font
 *)
function lv_font_get_line_height(const font: Plv_font_t): Integer; cdecl; external;

(**
 * Configure the use of kerning information stored in a font
 * @param font    pointer to a font
 * @param kerning `LV_FONT_KERNING_NORMAL` (default) or `LV_FONT_KERNING_NONE`
 *)
procedure lv_font_set_kerning(font: Plv_font_t; kerning: lv_font_kerning_t); cdecl; external;

(**
 * Get the default font, defined by LV_FONT_DEFAULT
 * @return  return      pointer to the default font
 *)
function lv_font_get_default(): Plv_font_t; cdecl; external;

(**
 * Compare font information.
 * @param ft_info_1 font information 1.
 * @param ft_info_2 font information 2.
 * @return return true if the fonts are equal.
 *)
function lv_font_info_is_equal(const ft_info_1: Plv_font_info_t; const ft_info_2: Plv_font_info_t): Boolean; cdecl; external;

(**
 * Checks if a font has a static rendering bitmap.
 * @param font    pointer to a font
 * @return return true if the font has a bitmap generated for static rendering.
 *)
function lv_font_has_static_bitmap(font: Plv_font_t): Boolean; cdecl; external;

(**
 * You have to call this function periodically.
 * It is typically safe to call from an interrupt handler or a different thread.
 * @param tick_period   the call period of this function in milliseconds
 *)
procedure lv_tick_inc(tick_period: UInt32); cdecl; external;

(**
 * Get the elapsed milliseconds since start up
 * @return          the elapsed milliseconds
 *)
function lv_tick_get(): UInt32; cdecl; external;

(**
 * Get the elapsed milliseconds since a previous time stamp
 * @param prev_tick     a previous time stamp (return value of lv_tick_get() )
 * @return              the elapsed milliseconds since 'prev_tick'
 *)
function lv_tick_elaps(prev_tick: UInt32): UInt32; cdecl; external;

(**
 * Get the elapsed milliseconds between two time stamps
 * @param tick          a time stamp
 * @param prev_tick     a time stamp before `tick`
 * @return              the elapsed milliseconds between `prev_tick` and `tick`
 *)
function lv_tick_diff(tick, prev_tick: UInt32): UInt32; cdecl; external;

(**
 * Delay for the given milliseconds.
 * By default it's a blocking delay, but with `lv_delay_set_cb()`
 * a custom delay function can be set too
 * @param ms        the number of milliseconds to delay
 *)
procedure lv_delay_ms(ms: UInt32); cdecl; external;

(**
 * Set a callback for a blocking delay
 * @param cb        pointer to a callback
 *)
procedure lv_delay_set_cb(cb: lv_delay_cb_t); cdecl; external;

(**
 * Set the custom callback for 'lv_tick_get'
 * @param cb        call this callback on 'lv_tick_get'
 *)
procedure lv_tick_set_cb(cb: lv_tick_get_cb_t); cdecl; external;

(**
 * Get the custom callback for 'lv_tick_get'
 * @return      call this callback on 'lv_tick_get'
 *)
function lv_tick_get_cb(): lv_tick_get_cb_t; cdecl; external;

(**
 * Initialize linked list
 * @param ll_p pointer to lv_ll_t variable
 * @param node_size the size of 1 node in bytes
 *)
procedure lv_ll_init(ll_p: Plv_ll_t; node_size: UInt32); cdecl; external;

(**
 * Add a new head to a linked list
 * @param ll_p pointer to linked list
 * @return pointer to the new head
 *)
function lv_ll_ins_head(ll_p: Plv_ll_t): Pointer; cdecl; external;

(**
 * Insert a new node in front of the n_act node
 * @param ll_p pointer to linked list
 * @param n_act pointer a node
 * @return pointer to the new node
 *)
function lv_ll_ins_prev(ll_p: Plv_ll_t; n_act: Pointer): Pointer; cdecl; external;

(**
 * Add a new tail to a linked list
 * @param ll_p pointer to linked list
 * @return pointer to the new tail
 *)
function lv_ll_ins_tail(ll_p: Plv_ll_t): Pointer; cdecl; external;

(**
 * Remove the node 'node_p' from 'll_p' linked list.
 * It does not free the memory of node.
 * @param ll_p pointer to the linked list of 'node_p'
 * @param node_p pointer to node in 'll_p' linked list
 *)
procedure lv_ll_remove(ll_p: Plv_ll_t; node_p: Pointer); cdecl; external;

type
  lv_ll_clear_custom_cleanup = procedure(p1: Pointer); cdecl;

procedure lv_ll_clear_custom(ll_p: Plv_ll_t; cleanup: lv_ll_clear_custom_cleanup); cdecl; external;

(**
 * Remove and free all elements from a linked list. The list remain valid but become empty.
 * @param ll_p pointer to linked list
 *)
procedure lv_ll_clear(ll_p: Plv_ll_t); cdecl; external;

(**
 * Move a node to a new linked list
 * @param ll_ori_p pointer to the original (old) linked list
 * @param ll_new_p pointer to the new linked list
 * @param node pointer to a node
 * @param head true: be the head in the new list
 *             false be the tail in the new list
 *)
procedure lv_ll_chg_list(ll_ori_p: Plv_ll_t; ll_new_p: Plv_ll_t; node: Pointer; head: Integer); cdecl; external;

(**
 * Return with head node of the linked list
 * @param ll_p pointer to linked list
 * @return pointer to the head of 'll_p'
 *)
function lv_ll_get_head(const ll_p: Plv_ll_t): Pointer; cdecl; external;

(**
 * Return with tail node of the linked list
 * @param ll_p pointer to linked list
 * @return pointer to the tail of 'll_p'
 *)
function lv_ll_get_tail(const ll_p: Plv_ll_t): Pointer; cdecl; external;

(**
 * Return with the pointer of the next node after 'n_act'
 * @param ll_p pointer to linked list
 * @param n_act pointer a node
 * @return pointer to the next node
 *)
function lv_ll_get_next(const ll_p: Plv_ll_t; const n_act: Pointer): Pointer; cdecl; external;

(**
 * Return with the pointer of the previous node after 'n_act'
 * @param ll_p pointer to linked list
 * @param n_act pointer a node
 * @return pointer to the previous node
 *)
function lv_ll_get_prev(const ll_p: Plv_ll_t; const n_act: Pointer): Pointer; cdecl; external;

(**
 * Return the length of the linked list.
 * @param ll_p pointer to linked list
 * @return length of the linked list
 *)
function lv_ll_get_len(const ll_p: Plv_ll_t): LongWord; cdecl; external;

(**
 * Move a node before another node in the same linked list
 *
 * @param ll_p pointer to a linked list
 * @param n_act pointer to node to move
 * @param n_after pointer to a node which should be after `n_act`
 *)
procedure lv_ll_move_before(ll_p: Plv_ll_t; n_act: Pointer; n_after: Pointer); cdecl; external;

(**
 * Check if a linked list is empty
 * @param ll_p pointer to a linked list
 * @return true: the linked list is empty; false: not empty
 *)
function lv_ll_is_empty(const ll_p: Plv_ll_t): Boolean; cdecl; external;

(**
 * Call it periodically to handle lv_timers.
 * @return time till it needs to be run next (in ms)
 *)
function lv_timer_handler(): LongWord; cdecl; external;

(**
 * Call it in the super-loop of main() or threads. It will run lv_timer_handler()
 * with a given period in ms. You can use it with sleep or delay in OS environment.
 * This function is used to simplify the porting.
 * @param period the period for running lv_timer_handler()
 * @return the time after which it must be called again
 *)
function lv_timer_handler_run_in_period(period: LongWord): LongWord; cdecl; external;

(**
 * Call it in the super-loop of main() or threads. It will automatically call lv_timer_handler() at the right time.
 * This function is used to simplify the porting.
 *)
procedure lv_timer_periodic_handler(); cdecl; external;

(**
 * Set the resume callback to the timer handler
 * @param cb the function to call when timer handler is resumed
 * @param data pointer to a resume data
 *)
procedure lv_timer_handler_set_resume_cb(cb: lv_timer_handler_resume_cb_t; data: Pointer); cdecl; external;

(**
 * Create an "empty" timer. It needs to be initialized with at least
 * `lv_timer_set_cb` and `lv_timer_set_period`
 * @return pointer to the created timer
 *)
function lv_timer_create_basic(): Plv_timer_t; cdecl; external;

(**
 * Create a new lv_timer
 * @param timer_xcb a callback to call periodically.
 *                 (the 'x' in the argument name indicates that it's not a fully generic function because it not follows
 *                  the `func_name(object, callback, ...)` convention)
 * @param period call period in ms unit
 * @param user_data custom parameter
 * @return pointer to the new timer
 *)
function lv_timer_create(timer_xcb: lv_timer_cb_t; period: UInt32; user_data: Pointer): Plv_timer_t; cdecl;  external;

(**
 * Delete a lv_timer
 * @param timer pointer to an lv_timer
 *)
procedure lv_timer_delete(timer: Plv_timer_t); cdecl; external;

(**
 * Pause a timer.
 * It is typically safe to call from an interrupt handler or a different thread.
 * @param timer pointer to an lv_timer
 *)
procedure lv_timer_pause(timer: Plv_timer_t); cdecl; external;

(**
 * Resume a timer.
 * @param timer pointer to an lv_timer
 *)
procedure lv_timer_resume(timer: Plv_timer_t); cdecl; external;

(**
 * Set the callback to the timer (the function to call periodically)
 * @param timer pointer to a timer
 * @param timer_cb the function to call periodically
 *)
procedure lv_timer_set_cb(timer: Plv_timer_t; timer_cb: lv_timer_cb_t); cdecl; external;

(**
 * Set new period for a lv_timer
 * @param timer pointer to a lv_timer
 * @param period the new period
 *)
procedure lv_timer_set_period(timer: Plv_timer_t; period: UInt32); cdecl; external;

(**
 * Make a lv_timer ready. It will not wait its period.
 * @param timer pointer to a lv_timer.
 *)
procedure lv_timer_ready(timer: Plv_timer_t); cdecl; external;

(**
 * Set the number of times a timer will repeat.
 * @param timer pointer to a lv_timer.
 * @param repeat_count -1 : infinity;  0 : stop ;  n>0: residual times
 *)
procedure lv_timer_set_repeat_count(timer: Plv_timer_t; repeat_count: Integer); cdecl; external;

(**
 * Set whether a lv_timer will be deleted automatically when it is called `repeat_count` times.
 * @param timer pointer to a lv_timer.
 * @param auto_delete true: auto delete; false: timer will be paused when it is called `repeat_count` times.
 *)
procedure lv_timer_set_auto_delete(timer: Plv_timer_t; auto_delete: Integer); cdecl; external;

(**
 * Set custom parameter to the lv_timer.
 * @param timer pointer to a lv_timer.
 * @param user_data custom parameter
 *)
procedure lv_timer_set_user_data(timer: Plv_timer_t; user_data: Pointer); cdecl; external;

(**
 * Reset a lv_timer.
 * It will be called the previously set period milliseconds later.
 * @param timer pointer to a lv_timer.
 *)
procedure lv_timer_reset(timer: Plv_timer_t); cdecl; external;

(**
 * Enable or disable the whole lv_timer handling
 * @param en true: lv_timer handling is running, false: lv_timer handling is suspended
 *)
procedure lv_timer_enable(en: Boolean); cdecl; external;

(**
 * Get idle percentage
 * @return the lv_timer idle in percentage
 *)
function lv_timer_get_idle(): LongWord; cdecl; external;

(**
 * Get the time remaining until the next timer will run
 * @return the time remaining in ms
 *)
function lv_timer_get_time_until_next(): LongWord; cdecl; external;

(**
 * Iterate through the timers
 * @param timer NULL to start iteration or the previous return value to get the next timer
 * @return the next timer or NULL if there is no more timer
 *)
function lv_timer_get_next(timer: Plv_timer_t): Plv_timer_t; cdecl; external;

(**
 * Get the user_data passed when the timer was created
 * @param timer pointer to the lv_timer
 * @return pointer to the user_data
 *)
function lv_timer_get_user_data(timer: Plv_timer_t): Pointer; cdecl; external;

(**
 * Get the pause state of a timer
 * @param timer pointer to a lv_timer
 * @return true: timer is paused; false: timer is running
 *)
function lv_timer_get_paused(timer: Plv_timer_t): Boolean; cdecl; external;

(**
 * Initialize an animation variable.
 * E.g.:
 * lv_anim_t a;
 * lv_anim_init(&a);
 * lv_anim_set_...(&a);
 * lv_anim_start(&a);
 * @param a     pointer to an `lv_anim_t` variable to initialize
 *)
procedure lv_anim_init(a: Plv_anim_t); cdecl; external;

(**
 * Set a variable to animate
 * @param a     pointer to an initialized `lv_anim_t` variable
 * @param var   pointer to a variable to animate
 *)
procedure lv_anim_set_var(a: Plv_anim_t; &var: Pointer); cdecl; external;

(**
 * Set a function to animate `var`
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param exec_cb   a function to execute during animation
 *                  LVGL's built-in functions can be used.
 *                  E.g. lv_obj_set_x
 *)
procedure lv_anim_set_exec_cb(a: Plv_anim_t; exec_cb: lv_anim_exec_xcb_t); cdecl; external;

(**
 * Set the duration of an animation
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param duration  duration of the animation in milliseconds
 *)
procedure lv_anim_set_duration(a: Plv_anim_t; duration: UInt32); cdecl; external;

(**
 * Set a delay before starting the animation
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param delay     delay before the animation in milliseconds
 *)
procedure lv_anim_set_delay(a: Plv_anim_t; delay: UInt32); cdecl; external;

(**
 * Resumes a paused animation
 * @param a         pointer to an initialized `lv_anim_t` variable
 *)
procedure lv_anim_resume(a: Plv_anim_t); cdecl; external;

(**
 * Pauses the animation
 * @param a         pointer to an initialized `lv_anim_t` variable
 *)
procedure lv_anim_pause(a: Plv_anim_t); cdecl; external;

(**
 * Pauses the animation for ms milliseconds
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param ms        the pause time in milliseconds
 *)
procedure lv_anim_pause_for(a: Plv_anim_t; ms: UInt32); cdecl; external;

(**
 * Check if the animation is paused
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @return          true if the animation is paused else false
 *)
function lv_anim_is_paused(a: Plv_anim_t): Boolean; cdecl; external;

(**
 * Set the start and end values of an animation
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param start     the start value
 * @param end       the end value
 *)
procedure lv_anim_set_values(a: Plv_anim_t; start: Int32; &end: Int32); cdecl; external;

(**
 * Similar to `lv_anim_set_exec_cb` but `lv_anim_custom_exec_cb_t` receives
 * `lv_anim_t * ` as its first parameter instead of `void *`.
 * This function might be used when LVGL is bound to other languages because
 * it's more consistent to have `lv_anim_t *` as first parameter.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param exec_cb   a function to execute.
 *)
procedure lv_anim_set_custom_exec_cb(a: Plv_anim_t; exec_cb: lv_anim_custom_exec_cb_t); cdecl; external;

(**
 * Set the path (curve) of the animation.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param path_cb a function to set the current value of the animation.
 *)
procedure lv_anim_set_path_cb(a: Plv_anim_t; path_cb: Integer); cdecl; external;

(**
 * Set a function call when the animation really starts (considering `delay`)
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param start_cb  a function call when the animation starts
 *)
procedure lv_anim_set_start_cb(a: Plv_anim_t; start_cb: lv_anim_start_cb_t); cdecl; external;

(**
 * Set a function to use the current value of the variable and make start and end value
 * relative to the returned current value.
 * @param a             pointer to an initialized `lv_anim_t` variable
 * @param get_value_cb  a function call when the animation starts
 *)
procedure lv_anim_set_get_value_cb(a: Plv_anim_t; get_value_cb: lv_anim_get_value_cb_t); cdecl; external;

(**
 * Set a function call when the animation is completed
 * @param a             pointer to an initialized `lv_anim_t` variable
 * @param completed_cb  a function call when the animation is fully completed
 *)
procedure lv_anim_set_completed_cb(a: Plv_anim_t; completed_cb: lv_anim_completed_cb_t); cdecl; external;

(**
 * Set a function call when the animation is deleted.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param deleted_cb  a function call when the animation is deleted
 *)
procedure lv_anim_set_deleted_cb(a: Plv_anim_t; deleted_cb: lv_anim_deleted_cb_t); cdecl; external;

(**
 * Make the animation to play back to when the forward direction is ready
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param duration  duration of playback animation in milliseconds. 0: disable playback
 *)
procedure lv_anim_set_reverse_duration(a: Plv_anim_t; duration: UInt32); cdecl; external;

(**
 * Legacy `lv_anim_set_reverse_time` API will be removed soon, use `lv_anim_set_reverse_duration` instead.
 *)
procedure lv_anim_set_reverse_time(a: Plv_anim_t; duration: UInt32); cdecl; external;

(**
 * Make the animation to play back to when the forward direction is ready
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param delay     delay in milliseconds before starting the playback animation.
 *)
procedure lv_anim_set_reverse_delay(a: Plv_anim_t; delay: UInt32); cdecl; external;

(**
 * Make the animation repeat itself.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param cnt       repeat count or `LV_ANIM_REPEAT_INFINITE` for infinite repetition. 0: to disable repetition.
 *)
procedure lv_anim_set_repeat_count(a: Plv_anim_t; cnt: UInt32); cdecl; external;

(**
 * Set a delay before repeating the animation.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param delay     delay in milliseconds before repeating the animation.
 *)
procedure lv_anim_set_repeat_delay(a: Plv_anim_t; delay: UInt32); cdecl; external;

(**
 * Set a whether the animation's should be applied immediately or only when the delay expired.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param en        true: apply the start value immediately in `lv_anim_start`;
 *                  false: apply the start value only when `delay` ms is elapsed and the animations really starts
 *)
procedure lv_anim_set_early_apply(a: Plv_anim_t; en: Integer); cdecl; external;

(**
 * Set the custom user data field of the animation.
 * @param a           pointer to an initialized `lv_anim_t` variable
 * @param user_data   pointer to the new user_data.
 *)
procedure lv_anim_set_user_data(a: Plv_anim_t; user_data: Pointer); cdecl; external;

(**
 * Set parameter for cubic bezier path
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @param x1        first control point X
 * @param y1        first control point Y
 * @param x2        second control point X
 * @param y2        second control point Y
 *)
procedure lv_anim_set_bezier3_param(a: Plv_anim_t; x1: Integer; y1: Integer; x2: Integer; y2: Integer); cdecl; external;

(**
 * Create an animation
 * @param a         an initialized 'anim_t' variable. Not required after call.
 * @return          pointer to the created animation (different from the `a` parameter)
 *)
function lv_anim_start(const a: Plv_anim_t): Plv_anim_t; cdecl; external;

(**
 * Get a delay before starting the animation
 * @param a pointer to an initialized `lv_anim_t` variable
 * @return delay before the animation in milliseconds
 *)
function lv_anim_get_delay(const a: Plv_anim_t): LongWord; cdecl; external;

(**
 * Get the time used to play the animation.
 * @param a pointer to an animation.
 * @return the play time in milliseconds.
 *)
function lv_anim_get_playtime(const a: Plv_anim_t): LongWord; cdecl; external;

(**
 * Get the duration of an animation
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @return the duration of the animation in milliseconds
 *)
function lv_anim_get_time(const a: Plv_anim_t): LongWord; cdecl; external;

(**
 * Get the repeat count of the animation.
 * @param a         pointer to an initialized `lv_anim_t` variable
 * @return the repeat count or `LV_ANIM_REPEAT_INFINITE` for infinite repetition. 0: disabled repetition.
 *)
function lv_anim_get_repeat_count(const a: Plv_anim_t): LongWord; cdecl; external;

(**
 * Get the user_data field of the animation
 * @param   a pointer to an initialized `lv_anim_t` variable
 * @return  the pointer to the custom user_data of the animation
 *)
function lv_anim_get_user_data(const a: Plv_anim_t): Pointer; cdecl; external;

(**
 * Delete animation(s) of a variable with a given animator function
 * @param var       pointer to variable
 * @param exec_cb   a function pointer which is animating 'var',
 *                  or NULL to ignore it and delete all the animations of 'var
 * @return          true: at least 1 animation is deleted, false: no animation is deleted
 *)
function lv_anim_delete(vara: Pointer; exec_cb: lv_anim_exec_xcb_t): Boolean; cdecl; external;

(**
 * Delete all the animations
 *)
procedure lv_anim_delete_all(); cdecl; external;

(**
 * Get the animation of a variable and its `exec_cb`.
 * @param var       pointer to variable
 * @param exec_cb   a function pointer which is animating 'var', or NULL to return first matching 'var'
 * @return          pointer to the animation.
 *)
function lv_anim_get(&var: Pointer; exec_cb: lv_anim_exec_xcb_t): Plv_anim_t; cdecl; external;

(**
 * Get global animation refresher timer.
 * @return pointer to the animation refresher timer.
 *)
function lv_anim_get_timer(): Plv_timer_t; cdecl; external;

(**
 * Delete an animation by getting the animated variable from `a`.
 * Only animations with `exec_cb` will be deleted.
 * This function exists because it's logical that all anim. functions receives an
 * `lv_anim_t` as their first parameter. It's not practical in C but might make
 * the API more consequent and makes easier to generate bindings.
 * @param a         pointer to an animation.
 * @param exec_cb   a function pointer which is animating 'var',
 *                  or NULL to ignore it and delete all the animations of 'var
 * @return          true: at least 1 animation is deleted, false: no animation is deleted
 *)
function lv_anim_custom_delete(a: Plv_anim_t; exec_cb: lv_anim_custom_exec_cb_t): Boolean; cdecl; external;

(**
 * Get the animation of a variable and its `exec_cb`.
 * This function exists because it's logical that all anim. functions receives an
 * `lv_anim_t` as their first parameter. It's not practical in C but might make
 * the API more consequent and makes easier to generate bindings.
 * @param a         pointer to an animation.
 * @param exec_cb   a function pointer which is animating 'var', or NULL to return first matching 'var'
 * @return          pointer to the animation.
 *)
function lv_anim_custom_get(a: Plv_anim_t; exec_cb: lv_anim_custom_exec_cb_t): Plv_anim_t; cdecl; external;

(**
 * Get the number of currently running animations
 * @return      the number of running animations
 *)
function lv_anim_count_running(): Word; cdecl; external;

(**
 * Store the speed as a special value which can be used as time in animations.
 * It will be converted to time internally based on the start and end values.
 * The return value can be used as a constant with multiple animations
 * and let LVGL convert the speed to time based on the actual values.
 * LIMITATION: the max time stored this way can be 10,000 ms.
 * @param speed         the speed of the animation in with unit / sec resolution in 0..10k range
 * @return              a special value which can be used as an animation time
 * @note                internally speed is stored as 10 unit/sec
 *)
function lv_anim_speed(speed: LongWord): LongWord; cdecl; external;

(**
 * Store the speed as a special value which can be used as time in animations.
 * It will be converted to time internally based on the start and end values.
 * The return value can be used as a constant with multiple animations
 * and let LVGL convert the speed to time based on the actual values.
 * @param speed         the speed of the animation in as unit / sec resolution in 0..10k range
 * @param min_time      the minimum time in 0..10k range
 * @param max_time      the maximum time in 0..10k range
 * @return              a special value in where all three values are stored and can be used as an animation time
 * @note                internally speed is stored as 10 unit/sec
 * @note                internally min/max_time are stored with 10 ms unit
 *
 *)
function lv_anim_speed_clamped(speed, min_time, max_time: LongWord): LongWord; cdecl; external;

(**
 * Resolve the speed (created with `lv_anim_speed` or `lv_anim_speed_clamped`) to time
 * based on start and end values.
 * @param speed     return values of `lv_anim_speed` or `lv_anim_speed_clamped`
 * @param starta     the start value of the animation
 * @param enda       the end value of the animation
 * @return          the time required to get from `start` to `end` with the given `speed` setting
 *)
function lv_anim_resolve_speed(speed: LongWord; starta: Integer;  enda: Integer): LongWord; cdecl; external;

(**
 * Calculate the time of an animation based on its speed, start and end values.
 * It simpler than `lv_anim_speed` or `lv_anim_speed_clamped` as it converts
 * speed, start, and end to a time immediately.
 * As it's simpler there is no limit on the maximum time.
 * @param speed         the speed of the animation
 * @param starta         the start value
 * @param enda           the end value
 * @return              the time of the animation in milliseconds
 *)
function lv_anim_speed_to_time(speed: LongWord; starta: Integer;  enda: Integer): LongWord; cdecl; external;

(**
 * Manually refresh the state of the animations.
 * Useful to make the animations running in a blocking process where
 * `lv_timer_handler` can't run for a while.
 * Shouldn't be used directly because it is called in `lv_refr_now()`.
 *)
procedure lv_anim_refr_now(); cdecl; external;

(**
 * Calculate the current value of an animation applying linear characteristic
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_linear(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * Calculate the current value of an animation slowing down the start phase
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_ease_in(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * Calculate the current value of an animation slowing down the end phase
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_ease_out(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * Calculate the current value of an animation applying an "S" characteristic (cosine)
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_ease_in_out(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * Calculate the current value of an animation with overshoot at the end
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_overshoot(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * Calculate the current value of an animation with 3 bounces
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_bounce(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * Calculate the current value of an animation applying step characteristic.
 * (Set end value on the end of the animation)
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_step(const a: Plv_anim_t): Integer; cdecl; external;

(**
 * A custom cubic bezier animation path, need to specify cubic-parameters in a->parameter.bezier3
 * @param a     pointer to an animation
 * @return      the current value to set
 *)
function lv_anim_path_custom_bezier3(const a: Plv_anim_t): Integer; cdecl; external;

function lv_snprintf(buffer: AnsiString; count: NativeUInt; const format: AnsiString): Integer; cdecl varargs;  external;

function lv_vsnprintf(buffer: AnsiString; count: NativeUInt; const format: AnsiString; va: Integer): Integer; cdecl;  external;

(**
 * Get size of a text
 * @param size_res pointer to a 'point_t' variable to store the result
 * @param text pointer to a text
 * @param font pointer to font of the text
 * @param letter_space letter space of the text
 * @param line_space line space of the text
 * @param max_width max width of the text (break the lines to fit this size). Set COORD_MAX to avoid
 * @param flag settings for the text from ::lv_text_flag_t
 *)
procedure lv_text_get_size(size_res: Plv_point_t; const text: AnsiString; const font: Plv_font_t; letter_space: Int32; line_space: Int32; max_width: Int32; flag: lv_text_flag_t); cdecl; external;

(**
 * Initialize gradient color map from a table
 * @param grad      pointer to a gradient descriptor
 * @param colors    color array
 * @param fracs     position array (0..255): if NULL, then colors are distributed evenly
 * @param opa       opacity array: if NULL, then LV_OPA_COVER is assumed
 * @param num_stops number of gradient stops (1..LV_GRADIENT_MAX_STOPS)
 *)
procedure lv_grad_init_stops(grad: Plv_grad_dsc_t; colors: Plv_color_t; opa: Plv_opa_t; fracs: PInteger; num_stops: Integer); cdecl; external;

(**
 * Helper function to initialize a horizontal gradient.
 * @param dsc      gradient descriptor
 *)
procedure lv_grad_horizontal_init(dsc: Plv_grad_dsc_t); cdecl; external;

(**
 * Helper function to initialize a vertical gradient.
 * @param dsc      gradient descriptor
 *)
procedure lv_grad_vertical_init(dsc: Plv_grad_dsc_t); cdecl; external;

(**
 * Helper function to initialize linear gradient
 * @param dsc      gradient descriptor
 * @param from_x   start x position: can be a coordinate or an lv_pct() value
 *                 predefined constants LV_GRAD_LEFT, LV_GRAD_RIGHT, LV_GRAD_TOP, LV_GRAD_BOTTOM, LV_GRAD_CENTER can be used as well
 * @param from_y   start y position
 * @param to_x     end x position
 * @param to_y     end y position
 * @param extend   one of LV_GRAD_EXTEND_PAD, LV_GRAD_EXTEND_REPEAT or LV_GRAD_EXTEND_REFLECT
 *)
procedure lv_grad_linear_init(dsc: Plv_grad_dsc_t; from_x: Int32; from_y: Int32; to_x: Int32; to_y: Int32; extend: lv_grad_extend_t); cdecl; external; external;

(**
 * Helper function to initialize radial gradient
 * @param dsc      gradient descriptor
 * @param center_x center x position: can be a coordinate or an lv_pct() value
 *                 predefined constants LV_GRAD_LEFT, LV_GRAD_RIGHT, LV_GRAD_TOP, LV_GRAD_BOTTOM, LV_GRAD_CENTER can be used as well
 * @param center_y center y position
 * @param to_x     point on the end circle x position
 * @param to_y     point on the end circle y position
 * @param extend   one of LV_GRAD_EXTEND_PAD, LV_GRAD_EXTEND_REPEAT or LV_GRAD_EXTEND_REFLECT
 *)
procedure lv_grad_radial_init(dsc: Plv_grad_dsc_t; center_x: Int32; center_y: Int32; to_x: Int32; to_y: Int32; extend: lv_grad_extend_t); cdecl; external;

(**
 * Set focal (starting) circle of a radial gradient
 * @param dsc      gradient descriptor
 * @param center_x center x position: can be a coordinate or an lv_pct() value
 *                 predefined constants LV_GRAD_LEFT, LV_GRAD_RIGHT, LV_GRAD_TOP, LV_GRAD_BOTTOM, LV_GRAD_CENTER can be used as well
 * @param center_y center y position
 * @param radius   radius of the starting circle (NOTE: this must be a scalar number, not percentage)
 *)
procedure lv_grad_radial_set_focal(dsc: Plv_grad_dsc_t; center_x: Int32; center_y: Int32; radius: Int32); cdecl; external;

(**
 * Helper function to initialize conical gradient
 * @param dsc      gradient descriptor
 * @param center_x center x position: can be a coordinate or an lv_pct() value
 *                 predefined constants LV_GRAD_LEFT, LV_GRAD_RIGHT, LV_GRAD_TOP, LV_GRAD_BOTTOM, LV_GRAD_CENTER can be used as well
 * @param center_y center y position
 * @param start_angle   start angle in degrees
 * @param end_angle     end angle in degrees
 * @param extend   one of LV_GRAD_EXTEND_PAD, LV_GRAD_EXTEND_REPEAT or LV_GRAD_EXTEND_REFLECT
 *)
procedure lv_grad_conical_init(dsc: Plv_grad_dsc_t; center_x: Int32; center_y: Int32; start_angle: Int32; end_angle: Int32; extend: lv_grad_extend_t); cdecl; external;

(**
 * Register a new layout
 * @param cb        the layout update callback
 * @param user_data custom data that will be passed to `cb`
 * @return          the ID of the new layout
 *)
function lv_layout_register(cb: lv_layout_update_cb_t; user_data: Pointer): LongWord; cdecl; external;

(**
 * Initialize a style
 * @param style pointer to a style to initialize
 * @note Do not call `lv_style_init` on styles that already have some properties
 *       because this function won't free the used memory, just sets a default state for the style.
 *       In other words be sure to initialize styles only once!
 *)
procedure lv_style_init(style: Plv_style_t); cdecl; external;

(**
 * Clear all properties from a style and free all allocated memories.
 * @param style pointer to a style
 *)
procedure lv_style_reset(style: Plv_style_t); cdecl; external;

(**
 * Copy all properties of a style to an other.
 * It has the same affect callying the same `lv_set_style_...`
 * functions on both styles.
 * It means new memory will be allocated to store the properties in
 * the destination style.
 * After the copy the destination style is fully independent of the source
 * and source can removed without affecting the destination style.
 * @param dst   the destination to copy into (can not the a constant style)
 * @param src   the source style to copy from.
 *)
procedure lv_style_copy(dst: Plv_style_t; const src: Plv_style_t); cdecl; external;

(**
 * Copy all properties of a style to an other without resetting the dst style.
 * It has the same effect as calling the same `lv_set_style_...`
 * functions on both styles.
 * It means new memory will be allocated to store the properties in
 * the destination style.
 * After the copy the destination style is fully independent of the source
 * and source can removed without affecting the destination style.
 * @param dst   the destination to copy into (cannot be a constant style)
 * @param src   the source style to copy from.
 *)
procedure lv_style_merge(dst: Plv_style_t; const src: Plv_style_t); cdecl; external;

(**
 * Register a new style property for custom usage
 * @return a new property ID, or LV_STYLE_PROP_INV if there are no more available.
 *
 * Example:
 * @code
 * lv_style_prop_t MY_PROP;
 * static inline void lv_style_set_my_prop(lv_style_t * style, lv_color_t value) {
 * lv_style_value_t v = {.color = value}; lv_style_set_prop(style, MY_PROP, v); }
 *
 * ...
 * MY_PROP = lv_style_register_prop();
 * ...
 * lv_style_set_my_prop(&style1, lv_palette_main(LV_PALETTE_RED));
 * @endcode
 *)
function lv_style_register_prop(flag: Integer): lv_style_prop_t; cdecl; external;

(**
 * Get the number of custom properties that have been registered thus far.
 *)
function lv_style_get_num_custom_props(): lv_style_prop_t; cdecl; external;

(**
 * Remove a property from a style
 * @param style pointer to a style
 * @param prop  a style property ORed with a state.
 * @return true: the property was found and removed; false: the property wasn't found
 *)
function lv_style_remove_prop(style: Plv_style_t; prop: lv_style_prop_t): Boolean; cdecl; external;

(**
 * Set the value of property in a style.
 * This function shouldn't be used directly by the user.
 * Instead use `lv_style_set_<prop_name>()`. E.g. `lv_style_set_bg_color()`
 * @param style pointer to style
 * @param prop the ID of a property (e.g. `LV_STYLE_BG_COLOR`)
 * @param value `lv_style_value_t` variable in which a field is set according to the type of `prop`
 *)
procedure lv_style_set_prop(style: Plv_style_t; prop: lv_style_prop_t; value: lv_style_value_t); cdecl; external;

(**
 * Get the value of a property
 * @param style pointer to a style
 * @param prop  the ID of a property
 * @param value pointer to a `lv_style_value_t` variable to store the value
 * @return LV_RESULT_INVALID: the property wasn't found in the style (`value` is unchanged)
 *         LV_RESULT_OK: the property was fond, and `value` is set accordingly
 * @note For performance reasons there are no sanity check on `style`
 *)
function lv_style_get_prop(const style: Plv_style_t; prop: lv_style_prop_t; value: Plv_style_value_t): lv_style_res_t; cdecl; external;

(**
 * Initialize a transition descriptor.
 * @param tr        pointer to a transition descriptor to initialize
 * @param props     an array with the properties to transition. The last element must be zero.
 * @param path_cb   an animation path (ease) callback. If `NULL` liner path will be used.
 * @param time      duration of the transition in [ms]
 * @param delay     delay before the transition in [ms]
 * @param user_data any custom data that will be saved in the transition animation and will be available when `path_cb` is called
 *
 * Example:
 * @code
 * const static lv_style_prop_t trans_props[] = { LV_STYLE_BG_OPA, LV_STYLE_BG_COLOR, 0 };
 * static lv_style_transition_dsc_t trans1;
 * lv_style_transition_dsc_init(&trans1, trans_props, NULL, 300, 0, NULL);
 * @endcode
 *)
procedure lv_style_transition_dsc_init(tr: Plv_style_transition_dsc_t; props: Plv_style_prop_t; path_cb: Integer; time: UInt32; delay: UInt32; user_data: Pointer); cdecl; external;

(**
 * Get the default value of a property
 * @param prop the ID of a property
 * @return the default value
 *)
function lv_style_prop_get_default(prop: lv_style_prop_t): lv_style_value_t; cdecl; external;

(**
 * Checks if a style is empty (has no properties)
 * @param style pointer to a style
 * @return true if the style is empty
 *)
function lv_style_is_empty(style: Plv_style_t): Boolean; cdecl; external;

(**
 * Get the flags of a built-in or custom property.
 *
 * @param prop a style property
 * @return the flags of the property
 *)
function lv_style_prop_lookup_flags(prop: lv_style_prop_t): Integer; cdecl; external;

procedure lv_style_set_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_min_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_max_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_height(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_min_height(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_max_height(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_length(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_x(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_y(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_align(style: Plv_style_t; value: lv_align_t); cdecl; external;

procedure lv_style_set_transform_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_height(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_translate_x(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_translate_y(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_translate_radial(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_scale_x(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_scale_y(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_rotation(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_pivot_x(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_pivot_y(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_skew_x(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_transform_skew_y(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_top(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_bottom(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_left(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_right(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_row(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_column(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_pad_radial(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_margin_top(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_margin_bottom(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_margin_left(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_margin_right(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_bg_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_bg_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_bg_grad_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_bg_grad_dir(style: Plv_style_t; value: lv_grad_dir_t); cdecl; external;

procedure lv_style_set_bg_main_stop(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_bg_grad_stop(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_bg_main_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_bg_grad_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_bg_grad(style: Plv_style_t; const value: Plv_grad_dsc_t); cdecl; external;

procedure lv_style_set_bg_image_src(style: Plv_style_t; const value: Pointer); cdecl; external;

procedure lv_style_set_bg_image_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_bg_image_recolor(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_bg_image_recolor_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_bg_image_tiled(style: Plv_style_t; value: Integer); cdecl; external;

procedure lv_style_set_border_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_border_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_border_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_border_side(style: Plv_style_t; value: lv_border_side_t); cdecl; external;

procedure lv_style_set_border_post(style: Plv_style_t; value: Integer); cdecl; external;

procedure lv_style_set_outline_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_outline_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_outline_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_outline_pad(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_shadow_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_shadow_offset_x(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_shadow_offset_y(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_shadow_spread(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_shadow_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_shadow_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_image_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_image_recolor(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_image_recolor_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_image_colorkey(style: Plv_style_t; const value: Plv_image_colorkey_t); cdecl; external;

procedure lv_style_set_line_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_line_dash_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_line_dash_gap(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_line_rounded(style: Plv_style_t; value: Integer); cdecl; external;

procedure lv_style_set_line_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_line_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_arc_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_arc_rounded(style: Plv_style_t; value: Integer); cdecl; external;

procedure lv_style_set_arc_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_arc_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_arc_image_src(style: Plv_style_t; const value: Pointer); cdecl; external;

procedure lv_style_set_text_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_text_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_text_font(style: Plv_style_t; const value: Plv_font_t); cdecl; external;

procedure lv_style_set_text_letter_space(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_text_line_space(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_text_decor(style: Plv_style_t; value: lv_text_decor_t); cdecl; external;

procedure lv_style_set_text_align(style: Plv_style_t; value: lv_text_align_t); cdecl; external;

procedure lv_style_set_text_outline_stroke_color(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_text_outline_stroke_width(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_text_outline_stroke_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_radius(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_radial_offset(style: Plv_style_t; value: Int32); cdecl; external;

procedure lv_style_set_clip_corner(style: Plv_style_t; value: Integer); cdecl; external;

procedure lv_style_set_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_opa_layered(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_color_filter_dsc(style: Plv_style_t; const value: Plv_color_filter_dsc_t); cdecl; external;

procedure lv_style_set_color_filter_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_recolor(style: Plv_style_t; value: lv_color_t); cdecl; external;

procedure lv_style_set_recolor_opa(style: Plv_style_t; value: lv_opa_t); cdecl; external;

procedure lv_style_set_anim(style: Plv_style_t; const value: Plv_anim_t); cdecl; external;

procedure lv_style_set_anim_duration(style: Plv_style_t; value: UInt32); cdecl; external;

procedure lv_style_set_transition(style: Plv_style_t; const value: Plv_style_transition_dsc_t); cdecl; external;

procedure lv_style_set_blend_mode(style: Plv_style_t; value: lv_blend_mode_t); cdecl; external;

procedure lv_style_set_layout(style: Plv_style_t; value: Integer); cdecl; external;

procedure lv_style_set_base_dir(style: Plv_style_t; value: lv_base_dir_t); cdecl; external;

procedure lv_style_set_bitmap_mask_src(style: Plv_style_t; const value: Pointer); cdecl; external;

procedure lv_style_set_rotary_sensitivity(style: Plv_style_t; value: UInt32); cdecl; external;

(**
 * Init an array.
 * @param array pointer to an `lv_array_t` variable to initialize
 * @param capacity the initial capacity of the array
 * @param element_size the size of an element in bytes
 *)
procedure lv_array_init(&array: Plv_array_t; capacity: UInt32; element_size: UInt32); cdecl; external;

(**
 * Init an array from a buffer.
 * @note The buffer must be large enough to store `capacity` elements. The array will not release the buffer and reallocate it.
 *       The user must ensure that the buffer is valid during the lifetime of the array. And release the buffer when the array is no longer needed.
 * @param array pointer to an `lv_array_t` variable to initialize
 * @param buf pointer to a buffer to use as the array's data
 * @param capacity the initial capacity of the array
 * @param element_size the size of an element in bytes
 *)
procedure lv_array_init_from_buf(&array: Plv_array_t; buf: Pointer; capacity: UInt32; element_size: UInt32); cdecl; external;

(**
 * Resize the array to the given capacity.
 * @note if the new capacity is smaller than the current size, the array will be truncated.
 * @param array pointer to an `lv_array_t` variable
 * @param new_capacity the new capacity of the array
 *)
function lv_array_resize(&array: Plv_array_t): Boolean; cdecl; external;

(**
 * Deinit the array, and free the allocated memory
 * @param array pointer to an `lv_array_t` variable to deinitialize
 *)
procedure lv_array_deinit(&array: Plv_array_t); cdecl; external;

(**
 * Copy an array to another.
 * @note this will create a new array with the same capacity and size as the source array.
 * @param target pointer to an `lv_array_t` variable to copy to
 * @param source pointer to an `lv_array_t` variable to copy from
 *)
procedure lv_array_copy(target: Plv_array_t; const source: Plv_array_t); cdecl; external;

(**
 * Shrink the memory capacity of array if necessary.
 * @param array pointer to an `lv_array_t` variable
 *)
procedure lv_array_shrink(&array: Plv_array_t); cdecl; external;

(**
 * Remove the element at the specified position in the array.
 * @param array pointer to an `lv_array_t` variable
 * @param index the index of the element to remove
 * @return LV_RESULT_OK: success, otherwise: error
 *)
function lv_array_remove(&array: Plv_array_t; index: UInt32): lv_result_t; cdecl; external;

(**
 * Remove from the array either a single element or a range of elements ([start, end)).
 * @note This effectively reduces the container size by the number of elements removed.
 * @note When start equals to end, the function has no effect.
 * @param array pointer to an `lv_array_t` variable
 * @param start the index of the first element to be removed
 * @param end the index of the first element that is not to be removed
 * @return LV_RESULT_OK: success, otherwise: error
 *)
function lv_array_erase(&array: Plv_array_t; start: UInt32; &end: UInt32): lv_result_t; cdecl; external;

(**
 * Concatenate two arrays. Adds new elements to the end of the array.
 * @note The destination array is automatically expanded as necessary.
 * @param array pointer to an `lv_array_t` variable
 * @param other pointer to the array to concatenate
 * @return LV_RESULT_OK: success, otherwise: error
 *)
function lv_array_concat(&array: Plv_array_t; const other: Plv_array_t): lv_result_t; cdecl; external;

(**
 * Push back element. Adds a new element to the end of the array.
 * If the array capacity is not enough for the new element, the array will be resized automatically.
 * @note If the element is NULL, it will be added as an empty element.
 * @param array pointer to an `lv_array_t` variable
 * @param element pointer to the element to add. NULL to push an empty element.
 * @return LV_RESULT_OK: success, otherwise: error
 *)
function lv_array_push_back(&array: Plv_array_t; const element: Pointer): lv_result_t; cdecl; external;

(**
 * Assigns one content to the array, replacing its current content.
 * @param array pointer to an `lv_array_t` variable
 * @param index the index of the element to replace
 * @param value pointer to the elements to add
 * @return true: success; false: error
 *)
function lv_array_assign(&array: Plv_array_t; index: UInt32; const value: Pointer): lv_result_t; cdecl; external;

(**
 * Returns a pointer to the element at position n in the array.
 * @param array pointer to an `lv_array_t` variable
 * @param index the index of the element to return
 * @return a pointer to the requested element, NULL if `index` is out of range
 *)
function lv_array_at(const &array: Plv_array_t; index: UInt32): Pointer; cdecl; external;

(**
 * @brief Event callback.
 * Events are used to notify the user of some action being taken on Widget.
 * For details, see ::lv_event_t.
 *)
function lv_event_send(list: Plv_event_list_t; e: Plv_event_t; preprocess: Integer): lv_result_t; cdecl; external;

function lv_event_add(list: Plv_event_list_t; cb: lv_event_cb_t; filter: lv_event_code_t; user_data: Pointer): Plv_event_dsc_t; cdecl; external;

function lv_event_remove_dsc(list: Plv_event_list_t; dsc: Plv_event_dsc_t): Integer; cdecl; external;

function lv_event_get_count(list: Plv_event_list_t): LongWord; cdecl; external;

function lv_event_get_dsc(list: Plv_event_list_t; index: UInt32): Plv_event_dsc_t; cdecl; external;

function lv_event_dsc_get_cb(dsc: Plv_event_dsc_t): lv_event_cb_t; cdecl; external;

function lv_event_dsc_get_user_data(dsc: Plv_event_dsc_t): Pointer; cdecl; external;

function lv_event_remove(list: Plv_event_list_t; index: UInt32): Boolean; cdecl; external;

procedure lv_event_remove_all(list: Plv_event_list_t); cdecl; external;

(**
 * Get Widget originally targeted by the event. It's the same even if event was bubbled.
 * @param e     pointer to the event descriptor
 * @return      the target of the event_code
 *)
function lv_event_get_target(e: Plv_event_t): Pointer; cdecl; external;

(**
 * Get current target of the event. It's the Widget for which the event handler being called.
 * If the event is not bubbled it's the same as "normal" target.
 * @param e     pointer to the event descriptor
 * @return      pointer to the current target of the event_code
 *)
function lv_event_get_current_target(e: Plv_event_t): Pointer; cdecl; external;

(**
 * Get event code of an event.
 * @param e     pointer to the event descriptor
 * @return      the event code. (E.g. `LV_EVENT_CLICKED`, `LV_EVENT_FOCUSED`, etc)
 *)
function lv_event_get_code(e: Plv_event_t): lv_event_code_t; cdecl; external;

(**
 * Get parameter passed when event was sent.
 * @param e     pointer to the event descriptor
 * @return      pointer to the parameter
 *)
function lv_event_get_param(e: Plv_event_t): Pointer; cdecl; external;

(**
 * Get user_data passed when event was registered on Widget.
 * @param e     pointer to the event descriptor
 * @return      pointer to the user_data
 *)
function lv_event_get_user_data(e: Plv_event_t): Pointer; cdecl; external;

(**
 * Stop event from bubbling.
 * This is only valid when called in the middle of an event processing chain.
 * @param e     pointer to the event descriptor
 *)
procedure lv_event_stop_bubbling(e: Plv_event_t); cdecl; external;

(**
 * Stop event from trickling down to children.
 * This is only valid when called in the middle of an event processing chain.
 * @param e     pointer to the event descriptor
 *)
procedure lv_event_stop_trickling(e: Plv_event_t); cdecl; external;

(**
 * Stop processing this event.
 * This is only valid when called in the middle of an event processing chain.
 * @param e     pointer to the event descriptor
 *)
procedure lv_event_stop_processing(e: Plv_event_t); cdecl; external;

(**
 * Helper function typically used in LV_EVENT_DELETE
 * to free the event's user_data
 * @param e     pointer to an event descriptor
 *)
procedure lv_event_free_user_data_cb(e: Plv_event_t); cdecl; external;

(**
 * Register a new, custom event ID.
 * It can be used the same way as e.g. `LV_EVENT_CLICKED` to send custom events
 * @return      the new event id
 *
 * Example:
 * @code
 * uint32_t LV_EVENT_MINE = 0;
 * ...
 * e = lv_event_register_id();
 * ...
 * lv_obj_send_event(obj, LV_EVENT_MINE, &some_data);
 * @endcode
 *)
function lv_event_register_id(): Integer; cdecl; external;

(**
 * Get the name of an event code.
 * @param code  the event code
 * @return      the name of the event code as a string
 *)
function lv_event_code_get_name(code: lv_event_code_t): AnsiString; cdecl; external;

(**
 * Initialize a file system driver with default values.
 * It is used to ensure all fields have known values and not memory junk.
 * After it you can set the fields.
 * @param drv     pointer to driver variable to initialize
 *)
procedure lv_fs_drv_init(drv: Plv_fs_drv_t); cdecl; external;

(**
 * Add a new drive
 * @param drv       pointer to an lv_fs_drv_t structure which is inited with the
 *                  corresponding function pointers. Only pointer is saved, so the
 *                  driver should be static or dynamically allocated.
 *)
procedure lv_fs_drv_register(drv: Plv_fs_drv_t); cdecl; external;

(**
 * Give a pointer to a driver from its letter
 * @param letter    the driver-identifier letter
 * @return          pointer to a driver or NULL if not found
 *)
function lv_fs_get_drv(letter: UTF8Char): Plv_fs_drv_t; cdecl; external;

(**
 * Test if a drive is ready or not. If the `ready` function was not initialized `true` will be
 * returned.
 * @param letter    letter of the drive
 * @return          true: drive is ready; false: drive is not ready
 *)
function lv_fs_is_ready(letter: UTF8Char): Boolean; cdecl; external;

(**
 * Open a file
 * @param file_p    pointer to a lv_fs_file_t variable
 * @param path      path to the file beginning with the driver letter (e.g. S:/folder/file.txt)
 * @param mode      read: FS_MODE_RD, write: FS_MODE_WR, both: FS_MODE_RD | FS_MODE_WR
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_open(file_p: Plv_fs_file_t; const path: AnsiString; mode: lv_fs_mode_t): lv_fs_res_t; cdecl; external;

(**
 * Create a special object from buffer/ memory address which looks like a file and can be passed
 * as path to `lv_fs_open` and other functions accepting a path.
 *
 * For example
 * @code
 *      //Create a PNG file from t a buffer and use it
 *      lv_fs_path_ex_t p;
 *      lv_fs_make_path_from_buffer(&p, 'A', my_buf, my_buf_size, "png");
 *      lv_image_set_src(image1, &p);
 *
 * @endcode
 * @param path      path to a lv_fs_path_ex object
 * @param letter    the identifier letter of the driver. E.g. `LV_FS_MEMFS_LETTER`
 * @param buf       address of the memory buffer
 * @param size      size of the memory buffer in bytes
 * @param ext       the extension, e.g. "png", if NULL no extension will be added.
 *)
procedure lv_fs_make_path_from_buffer(path: Plv_fs_path_ex_t; letter: UTF8Char; const buf: Pointer; size: UInt32; const ext: AnsiString); cdecl; external;

(**
 * Get the buffer address and size from a path object
 * @param path      pointer to an initialized `lv_fs_path_ex` data
 * @param buffer    pointer to a `void *` variable to store the address
 * @param size      pointer to an `uint32_t` data to store the size
 * @return          LV_RESULT_OK: buffer and size are set; LV_RESULT_INVALID: an error happened.
 *)
function lv_fs_get_buffer_from_path(path: Plv_fs_path_ex_t; buffer: PPointer; size: PUInt32): lv_result_t; cdecl; external;

(**
 * Close an already opened file
 * @param file_p    pointer to a lv_fs_file_t variable
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_close(file_p: Plv_fs_file_t): lv_fs_res_t; cdecl; external;

(**
 * Read from a file
 * @param file_p    pointer to a lv_fs_file_t variable
 * @param buf       pointer to a buffer where the read bytes are stored
 * @param btr       Bytes To Read
 * @param br        the number of real read bytes (Bytes Read). NULL if unused.
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_read(file_p: Plv_fs_file_t; buf: Pointer; btr: UInt32; br: PUInt32): lv_fs_res_t; cdecl; external;

(**
 * Write into a file
 * @param file_p    pointer to a lv_fs_file_t variable
 * @param buf       pointer to a buffer with the bytes to write
 * @param btw       Bytes To Write
 * @param bw        the number of real written bytes (Bytes Written). NULL if unused.
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_write(file_p: Plv_fs_file_t; const buf: Pointer; btw: UInt32; bw: PUInt32): lv_fs_res_t; cdecl; external;

(**
 * Set the position of the 'cursor' (read write pointer) in a file
 * @param file_p    pointer to a lv_fs_file_t variable
 * @param pos       the new position expressed in bytes index (0: start of file)
 * @param whence    tells from where to set position. See lv_fs_whence_t
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_seek(file_p: Plv_fs_file_t; pos: UInt32; whence: lv_fs_whence_t): lv_fs_res_t; cdecl; external;

(**
 * Give the position of the read write pointer
 * @param file_p    pointer to a lv_fs_file_t variable
 * @param pos       pointer to store the position of the read write pointer
 * @return          LV_FS_RES_OK or any error from 'fs_res_t'
 *)
function lv_fs_tell(file_p: Plv_fs_file_t; pos: PUInt32): lv_fs_res_t; cdecl; external;

(**
 * Get the size in bytes of an open file.
 * The file read/write position will not be affected.
 * @param file_p    pointer to a lv_fs_file_t variable
 * @param size_res  pointer to store the file size
 * @return          LV_FS_RES_OK or any error from `lv_fs_res_t`
 *)
function lv_fs_get_size(file_p: Plv_fs_file_t; size_res: PUInt32): lv_fs_res_t; cdecl; external;

(**
 * Get the size in bytes of a file at the given path.
 * @param path      the path of the file
 * @param size_res  pointer to store the file size
 * @return          LV_FS_RES_OK or any error from `lv_fs_res_t`
 *)
function lv_fs_path_get_size(const path: AnsiString; size_res: PUInt32): lv_fs_res_t; cdecl; external;

(**
 * Read the contents of a file at the given path into a buffer.
 * @param buf        a buffer to read the contents of the file into
 * @param buf_size   the size of the buffer and the amount to read from the file
 * @param path       the path of the file
 * @return           LV_FS_RES_OK on success, LV_FS_RES_UNKNOWN if fewer than
 *                   `buf_size` bytes could be read from the file,
 *                   or any error from `lv_fs_res_t`
 *)
function lv_fs_load_to_buf(buf: Pointer; buf_size: UInt32; const path: AnsiString): lv_fs_res_t; cdecl; external;

(**
 * Initialize a 'fs_dir_t' variable for directory reading
 * @param rddir_p   pointer to a 'lv_fs_dir_t' variable
 * @param path      path to a directory
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_dir_open(rddir_p: Plv_fs_dir_t; const path: AnsiString): lv_fs_res_t; cdecl; external;

(**
 * Read the next filename form a directory.
 * The name of the directories will begin with '/'
 * @param rddir_p   pointer to an initialized 'fs_dir_t' variable
 * @param fn        pointer to a buffer to store the filename
 * @param fn_len    length of the buffer to store the filename
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_dir_read(rddir_p: Plv_fs_dir_t; fn: AnsiString; fn_len: UInt32): lv_fs_res_t; cdecl; external;

(**
 * Close the directory reading
 * @param rddir_p   pointer to an initialized 'fs_dir_t' variable
 * @return          LV_FS_RES_OK or any error from lv_fs_res_t enum
 *)
function lv_fs_dir_close(rddir_p: Plv_fs_dir_t): lv_fs_res_t; cdecl; external;

(**
 * Fill a buffer with the letters of existing drivers
 * @param buf       buffer to store the letters ('\0' added after the last letter)
 * @return          the buffer
 *)
function lv_fs_get_letters(buf: AnsiString): AnsiString; cdecl; external;

(**
 * Return with the extension of the filename
 * @param fn        string with a filename
 * @return          pointer to the beginning extension or empty string if no extension
 *)
function lv_fs_get_ext(const fn: AnsiString): AnsiString; cdecl; external;

(**
 * Step up one level
 * @param path      pointer to a file name
 * @return          the truncated file name
 *)
function lv_fs_up(path: AnsiString): AnsiString; cdecl; external;

(**
 * Get the last element of a path (e.g. U:/folder/file -> file)
 * @param path      pointer to a file name
 * @return          pointer to the beginning of the last element in the path
 *)
function lv_fs_get_last(const path: AnsiString): AnsiString; cdecl; external;

(**
 * Concatenate two path components and automatically add/remove a separator as needed.
 * buf, buf_sz, and the return value are analogous to lv_snprintf
 * @param buf     the buffer to place the result in
 * @param buf_sz  the size of buf. At most buf_sz - 1 characters will be written to buf,
 *                and a null terminator
 * @param base    the first path component
 * @param end     the second path component
 * @return        the number of characters (not including the null terminator)
 *                that would be written to buf, even if buf_sz-1 was smaller
 *)
function lv_fs_path_join(buf: AnsiString; buf_sz: NativeUInt; const base: AnsiString; const &end: AnsiString): Integer; cdecl; external;

(**
 * Get information about an image.
 * Try the created image decoder one by one. Once one is able to get info that info will be used.
 * @param src the image source. Can be
 *  1) File name: E.g. "S:folder/img1.png" (The drivers needs to registered via `lv_fs_drv_register()`)
 *  2) Variable: Pointer to an `lv_image_dsc_t` variable
 *  3) Symbol: E.g. `LV_SYMBOL_OK`
 * @param header the image info will be stored here
 * @return LV_RESULT_OK: success; LV_RESULT_INVALID: wasn't able to get info about the image
 *)
function lv_image_decoder_get_info(const src: Pointer; header: Plv_image_header_t): lv_result_t; cdecl; external;

(**
 * Open an image.
 * Try the created image decoders one by one. Once one is able to open the image that decoder is saved in `dsc`
 * @param dsc    describes a decoding session. Simply a pointer to an `lv_image_decoder_dsc_t` variable.
 * @param src    the image source. Can be
 *                 1) File name: E.g. "S:folder/img1.png" (The drivers needs to registered via `lv_fs_drv_register())`)
 *                 2) Variable: Pointer to an `lv_image_dsc_t` variable
 *                 3) Symbol: E.g. `LV_SYMBOL_OK`
 * @param args   args about how the image should be opened.
 * @return LV_RESULT_OK: opened the image. `dsc->decoded` and `dsc->header` are set.
 *         LV_RESULT_INVALID: none of the registered image decoders were able to open the image.
 *)
function lv_image_decoder_open(dsc: Plv_image_decoder_dsc_t; const src: Pointer; const args: Plv_image_decoder_args_t): lv_result_t; cdecl; external;

(**
 * Decode `full_area` pixels incrementally by calling in a loop. Set `decoded_area` to `LV_COORD_MIN` on first call.
 * @param dsc           image decoder descriptor
 * @param full_area     input parameter. the full area to decode after enough subsequent calls
 * @param decoded_area  input+output parameter. set the values to `LV_COORD_MIN` for the first call and to reset decoding.
 *                      the decoded area is stored here after each call.
 * @return              LV_RESULT_OK: success; LV_RESULT_INVALID: an error occurred or there is nothing left to decode
 *)
function lv_image_decoder_get_area(dsc: Plv_image_decoder_dsc_t; const full_area: Plv_area_t; decoded_area: Plv_area_t): lv_result_t; cdecl; external;

(**
 * Close a decoding session
 * @param dsc pointer to `lv_image_decoder_dsc_t` used in `lv_image_decoder_open`
 *)
procedure lv_image_decoder_close(dsc: Plv_image_decoder_dsc_t); cdecl; external;

(**
 * Create a new image decoder
 * @return pointer to the new image decoder
 *)
function lv_image_decoder_create(): Plv_image_decoder_t; cdecl; external;

(**
 * Delete an image decoder
 * @param decoder pointer to an image decoder
 *)
procedure lv_image_decoder_delete(decoder: Plv_image_decoder_t); cdecl; external;

(**
 * Get the next image decoder in the linked list of image decoders
 * @param decoder pointer to an image decoder or NULL to get the first one
 * @return the next image decoder or NULL if no more image decoder exists
 *)
function lv_image_decoder_get_next(decoder: Plv_image_decoder_t): Plv_image_decoder_t; cdecl; external;

(**
 * Set a callback to get information about the image
 * @param decoder pointer to an image decoder
 * @param info_cb a function to collect info about an image (fill an `lv_image_header_t` struct)
 *)
procedure lv_image_decoder_set_info_cb(decoder: Plv_image_decoder_t; info_cb: Pointer); cdecl; external;

(**
 * Set a callback to open an image
 * @param decoder pointer to an image decoder
 * @param open_cb a function to open an image
 *)
procedure lv_image_decoder_set_open_cb(decoder: Plv_image_decoder_t; open_cb: Pointer); cdecl; external;

(**
 * Set a callback to a decoded line of an image
 * @param decoder pointer to an image decoder
 * @param read_line_cb a function to read a line of an image
 *)
procedure lv_image_decoder_set_get_area_cb(decoder: Plv_image_decoder_t; read_line_cb: Pointer); cdecl; external;

(**
 * Set a callback to close a decoding session. E.g. close files and free other resources.
 * @param decoder pointer to an image decoder
 * @param close_cb a function to close a decoding session
 *)
procedure lv_image_decoder_set_close_cb(decoder: Plv_image_decoder_t; close_cb: Pointer); cdecl; external;

function lv_image_decoder_add_to_cache(decoder: Plv_image_decoder_t; search_key: Plv_image_cache_data_t; const decoded: Plv_draw_buf_t; user_data: Pointer): Plv_cache_entry_t; cdecl; external;

(**
 * Check the decoded image, make any modification if decoder `args` requires.
 * @note A new draw buf will be allocated if provided `decoded` is not modifiable or stride mismatch etc.
 * @param dsc       pointer to a decoder descriptor
 * @param decoded   pointer to a decoded image to post process to meet dsc->args requirement.
 * @return          post processed draw buffer, when it differs with `decoded`, it's newly allocated.
 *)
function lv_image_decoder_post_process(dsc: Plv_image_decoder_dsc_t; decoded: Plv_draw_buf_t): Plv_draw_buf_t; cdecl; external;

(**
 * Used internally to initialize the drawing module
 *)
procedure lv_draw_init(); cdecl; external;

(**
 * Deinitialize the drawing module
 *)
procedure lv_draw_deinit(); cdecl; external;

(**
 * Allocate a new draw unit with the given size and appends it to the list of draw units
 * @param size      the size to allocate. E.g. `sizeof(my_draw_unit_t)`,
 *                  where the first element of `my_draw_unit_t` is `lv_draw_unit_t`.
 *)
function lv_draw_create_unit(size: NativeUInt): Pointer; cdecl; external;

(**
 * Add an empty draw task to the draw task list of a layer.
 * @param layer     pointer to a layer
 * @param coords    the coordinates of the draw task
 * @return          the created draw task which needs to be
 *                  further configured e.g. by added a draw descriptor
 *)
function lv_draw_add_task(layer: Plv_layer_t; const coords: Plv_area_t; &type: lv_draw_task_type_t): Plv_draw_task_t; cdecl; external;

(**
 * Needs to be called when a draw task is created and configured.
 * It will send an event about the new draw task to the widget
 * and assign it to a draw unit.
 * @param layer     pointer to a layer
 * @param t         pointer to a draw task
 *)
procedure lv_draw_finalize_task_creation(layer: Plv_layer_t; t: Plv_draw_task_t); cdecl; external;

(**
 * Try dispatching draw tasks to draw units
 *)
procedure lv_draw_dispatch(); cdecl; external;

(**
 * Used internally to try dispatching draw tasks of a specific layer
 * @param disp      pointer to a display on which the dispatching was requested
 * @param layer     pointer to a layer
 * @return          at least one draw task is being rendered (maybe it was taken earlier)
 *)
function lv_draw_dispatch_layer(disp: Plv_display_t; layer: Plv_layer_t): Boolean; cdecl; external;

(**
 * Wait for a new dispatch request.
 * It's blocking if `LV_USE_OS == 0` else it yields
 *)
procedure lv_draw_dispatch_wait_for_request(); cdecl; external;

(**
 * Wait for draw finish in case of asynchronous task execution.
 * If `LV_USE_OS == 0` it just return.
 *)
procedure lv_draw_wait_for_finish(); cdecl; external;

(**
 * When a draw unit finished a draw task it needs to request dispatching
 * to let LVGL assign a new draw task to it
 *)
procedure lv_draw_dispatch_request(); cdecl; external;

(**
 * Get the total number of draw units.
 *)
function lv_draw_get_unit_count(): LongWord; cdecl; external;

(**
 * If there is only one draw unit check the first draw task if it's available.
 * If there are multiple draw units call `lv_draw_get_next_available_task` to find a task.
 * @param layer             the draw layer to search in
 * @param t_prev            continue searching from this task
 * @param draw_unit_id      check the task where `preferred_draw_unit_id` equals this value or `LV_DRAW_UNIT_NONE`
 * @return                  an available draw task or NULL if there is not any
 *)
function lv_draw_get_available_task(layer: Plv_layer_t; t_prev: Plv_draw_task_t; draw_unit_id: Integer): Plv_draw_task_t; cdecl; external;

(**
 * Find and available draw task
 * @param layer             the draw layer to search in
 * @param t_prev            continue searching from this task
 * @param draw_unit_id      check the task where `preferred_draw_unit_id` equals this value or `LV_DRAW_UNIT_NONE`
 * @return                  an available draw task or NULL if there is not any
 *)
function lv_draw_get_next_available_task(layer: Plv_layer_t; t_prev: Plv_draw_task_t; draw_unit_id: Integer): Plv_draw_task_t; cdecl; external;

(**
 * Tell how many draw task are waiting to be drawn on the area of `t_check`.
 * It can be used to determine if a GPU shall combine many draw tasks into one or not.
 * If a lot of tasks are waiting for the current ones it makes sense to draw them one-by-one
 * to not block the dependent tasks' rendering
 * @param t_check   the task whose dependent tasks shall be counted
 * @return          number of tasks depending on `t_check`
 *)
function lv_draw_get_dependent_count(t_check: Plv_draw_task_t): Integer; cdecl; external;

(**
 * Send an event to the draw units
 * @param name              the name of the draw unit to send the event to
 * @param code              the event code
 * @param param             the event parameter
 *)
procedure lv_draw_unit_send_event(const name: AnsiString; code: lv_event_code_t; param: Pointer); cdecl; external;

(**
 * Initialize a layer
 * @param layer pointer to a layer to initialize
 *)
procedure lv_layer_init(layer: Plv_layer_t); cdecl; external;

(**
 * Reset the layer to a drawable state
 * @param layer pointer to a layer to reset
 *)
procedure lv_layer_reset(layer: Plv_layer_t); cdecl; external;

(**
 * Create (allocate) a new layer on a parent layer
 * @param parent_layer      the parent layer to which the layer will be merged when it's rendered
 * @param color_format      the color format of the layer
 * @param area              the areas of the layer (absolute coordinates)
 * @return                  the new target_layer or NULL on error
 *)
function lv_draw_layer_create(parent_layer: Plv_layer_t; color_format: lv_color_format_t; const area: Plv_area_t): Plv_layer_t; cdecl; external;

(**
 * Initialize a layer which is allocated by the user
 * @param layer             pointer the layer to initialize (its lifetime needs to be managed by the user)
 * @param parent_layer      the parent layer to which the layer will be merged when it's rendered
 * @param color_format      the color format of the layer
 * @param area              the areas of the layer (absolute coordinates)
 * @return                  the new target_layer or NULL on error
 *)
procedure lv_draw_layer_init(layer: Plv_layer_t; parent_layer: Plv_layer_t; color_format: lv_color_format_t; const area: Plv_area_t); cdecl; external;

(**
 * Try to allocate a buffer for the layer.
 * @param layer             pointer to a layer
 * @return                  pointer to the allocated aligned buffer or NULL on failure
 *)
function lv_draw_layer_alloc_buf(layer: Plv_layer_t): Pointer; cdecl; external;

(**
 * Got to a pixel at X and Y coordinate on a layer
 * @param layer             pointer to a layer
 * @param x                 the target X coordinate
 * @param y                 the target X coordinate
 * @return                  `buf` offset to point to the given X and Y coordinate
 *)
function lv_draw_layer_go_to_xy(layer: Plv_layer_t; x: Int32; y: Int32): Pointer; cdecl; external;

(**
 * Get the type of a draw task
 * @param t   the draw task to get the type of
 * @return    the draw task type
 *)
function lv_draw_task_get_type(const t: Plv_draw_task_t): lv_draw_task_type_t; cdecl; external;

(**
 * Get the draw descriptor of a draw task
 * @param t   the draw task to get the draw descriptor of
 * @return    a void pointer to the draw descriptor
 *)
function lv_draw_task_get_draw_dsc(const t: Plv_draw_task_t): Pointer; cdecl; external;

(**
 * Get the draw area of a draw task
 * @param t      the draw task to get the draw area of
 * @param area   the destination where the draw area will be stored
 *)
procedure lv_draw_task_get_area(const t: Plv_draw_task_t; area: Plv_area_t); cdecl; external;

(**
 * Lock LVGL's general mutex.
 * LVGL is not thread safe, so a mutex is used to avoid executing multiple LVGL functions at the same time
 * from different threads. It shall be called when calling LVGL functions from threads
 * different than lv_timer_handler's thread. It doesn't need to be called in LVGL events because
 * they are called from lv_timer_handler().
 * It is called internally in lv_timer_handler().
 *)
procedure lv_lock(); cdecl; external;

(**
 * Same as `lv_lock()` but can be called from an interrupt.
 * @return              LV_RESULT_OK: success; LV_RESULT_INVALID: failure
 *)
function lv_lock_isr(): lv_result_t; cdecl; external;

(**
 * The pair of `lv_lock()` and `lv_lock_isr()`.
 * It unlocks LVGL general mutex.
 * It is called internally in lv_timer_handler().
 *)
procedure lv_unlock(); cdecl; external;

(**
 * Sleeps the current thread by an amount of milliseconds.
 * @param ms     amount of milliseconds to sleep the current thread.
 *)
procedure lv_sleep_ms(ms: UInt32); cdecl; external;

(**
 * Initialize the OS layer
 *)
procedure lv_os_init(); cdecl; external;

(**
 * Set it for `LV_SYSMON_GET_IDLE` to show the CPU usage
 * @return the idle percentage since the last call
 *)
function lv_os_get_idle_percent(): Integer; cdecl; external;

(**
 * Create a new display with the given resolution
 * @param hor_res   horizontal resolution in pixels
 * @param ver_res   vertical resolution in pixels
 * @return          pointer to a display object or `NULL` on error
 *)
function lv_display_create(hor_res: Int32; ver_res: Int32): Plv_display_t; cdecl; external;

(**
 * Remove a display
 * @param disp      pointer to display
 *)
procedure lv_display_delete(disp: Plv_display_t); cdecl; external;

(**
 * Set a default display. The new screens will be created on it by default.
 * @param disp      pointer to a display
 *)
procedure lv_display_set_default(disp: Plv_display_t); cdecl; external;

(**
 * Get the default display
 * @return          pointer to the default display
 *)
function lv_display_get_default(): Plv_display_t; cdecl; external;

(**
 * Get the next display.
 * @param disp      pointer to the current display. NULL to initialize.
 * @return          the next display or NULL if no more. Gives the first display when the parameter is NULL.
 *)
function lv_display_get_next(disp: Plv_display_t): Plv_display_t; cdecl; external;

(**
 * Sets the resolution of a display. `LV_EVENT_RESOLUTION_CHANGED` event will be sent.
 * Here the native resolution of the device should be set. If the display will be rotated later with
 * `lv_display_set_rotation` LVGL will swap the hor. and ver. resolution automatically.
 * @param disp      pointer to a display
 * @param hor_res   the new horizontal resolution
 * @param ver_res   the new vertical resolution
 *)
procedure lv_display_set_resolution(disp: Plv_display_t; hor_res: Int32; ver_res: Int32); cdecl; external;

(**
 * It's not mandatory to use the whole display for LVGL, however in some cases physical resolution is important.
 * For example the touchpad still sees whole resolution and the values needs to be converted
 * to the active LVGL display area.
 * @param disp      pointer to a display
 * @param hor_res   the new physical horizontal resolution, or -1 to assume it's the same as the normal hor. res.
 * @param ver_res   the new physical vertical resolution, or -1 to assume it's the same as the normal hor. res.
 *)
procedure lv_display_set_physical_resolution(disp: Plv_display_t; hor_res: Int32; ver_res: Int32); cdecl; external;

(**
 * If physical resolution is not the same as the normal resolution
 * the offset of the active display area can be set here.
 * @param disp      pointer to a display
 * @param x         X offset
 * @param y         Y offset
 *)
procedure lv_display_set_offset(disp: Plv_display_t; x: Int32; y: Int32); cdecl; external;

(**
 * Set the rotation of this display. LVGL will swap the horizontal and vertical resolutions internally.
 * @param disp      pointer to a display (NULL to use the default display)
 * @param rotation  `LV_DISPLAY_ROTATION_0/90/180/270`
 *)
procedure lv_display_set_rotation(disp: Plv_display_t; rotation: lv_display_rotation_t); cdecl; external;

(**
 * Use matrix rotation for the display. This function is depended on `LV_DRAW_TRANSFORM_USE_MATRIX`
 * @param disp      pointer to a display (NULL to use the default display)
 * @param enable    true: enable matrix rotation, false: disable
 *)
procedure lv_display_set_matrix_rotation(disp: Plv_display_t; enable: Boolean); cdecl; external;

(**
 * Set the DPI (dot per inch) of the display.
 * dpi = sqrt(hor_res^2 + ver_res^2) / diagonal"
 * @param disp      pointer to a display
 * @param dpi       the new DPI
 *)
procedure lv_display_set_dpi(disp: Plv_display_t; dpi: Int32); cdecl; external;

(**
 * Get the horizontal resolution of a display.
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the horizontal resolution of the display.
 *)
function lv_display_get_horizontal_resolution(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the vertical resolution of a display
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the vertical resolution of the display
 *)
function lv_display_get_vertical_resolution(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the original horizontal resolution of a display without considering rotation
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the horizontal resolution of the display.
 *)
function lv_display_get_original_horizontal_resolution(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the original vertical resolution of a display without considering rotation
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the vertical resolution of the display
 *)
function lv_display_get_original_vertical_resolution(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the physical horizontal resolution of a display
 * @param disp      pointer to a display (NULL to use the default display)
 * @return the      physical horizontal resolution of the display
 *)
function lv_display_get_physical_horizontal_resolution(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the physical vertical resolution of a display
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the physical vertical resolution of the display
 *)
function lv_display_get_physical_vertical_resolution(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the horizontal offset from the full / physical display
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the horizontal offset from the physical display
 *)
function lv_display_get_offset_x(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the vertical offset from the full / physical display
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the horizontal offset from the physical display
 *)
function lv_display_get_offset_y(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Get the current rotation of this display.
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          the current rotation
 *)
function lv_display_get_rotation(disp: Plv_display_t): lv_display_rotation_t; cdecl; external;

(**
 * Get if matrix rotation is enabled for a display or not
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          true: matrix rotation is enabled; false: disabled
 *)
function lv_display_get_matrix_rotation(disp: Plv_display_t): Boolean; cdecl; external;

(**
 * Get the DPI of the display
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          dpi of the display
 *)
function lv_display_get_dpi(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Set the buffers for a display, similarly to `lv_display_set_draw_buffers`, but accept the raw buffer pointers.
 * For DIRECT/FULL rending modes, the buffer size must be at least
 * `hor_res * ver_res * lv_color_format_get_size(lv_display_get_color_format(disp))`
 * @param disp              pointer to a display
 * @param buf1              first buffer
 * @param buf2              second buffer (can be `NULL`)
 * @param buf_size          buffer size in byte
 * @param render_mode       LV_DISPLAY_RENDER_MODE_PARTIAL/DIRECT/FULL
 *)
procedure lv_display_set_buffers(disp: Plv_display_t; buf1: Pointer; buf2: Pointer; buf_size: UInt32; render_mode: lv_display_render_mode_t); cdecl; external;

(**
 * Set the frame buffers for a display, similarly to `lv_display_set_buffers`, but allow
 * for a custom stride as required by a display controller.
 * This allows the frame buffers to have a stride alignment different from the rest of
 * the buffers`
 * @param disp              pointer to a display
 * @param buf1              first buffer
 * @param buf2              second buffer (can be `NULL`)
 * @param buf_size          buffer size in byte
 * @param stride            buffer stride in bytes
 * @param render_mode       LV_DISPLAY_RENDER_MODE_PARTIAL/DIRECT/FULL
 *)
procedure lv_display_set_buffers_with_stride(disp: Plv_display_t; buf1: Pointer; buf2: Pointer; buf_size: UInt32; stride: UInt32; render_mode: lv_display_render_mode_t); cdecl; external;

(**
 * Set the buffers for a display, accept a draw buffer pointer.
 * Normally use `lv_display_set_buffers` is enough for most cases.
 * Use this function when an existing lv_draw_buf_t is available.
 * @param disp              pointer to a display
 * @param buf1              first buffer
 * @param buf2              second buffer (can be `NULL`)
 *)
procedure lv_display_set_draw_buffers(disp: Plv_display_t; buf1: Plv_draw_buf_t; buf2: Plv_draw_buf_t); cdecl; external;

(**
 * Set the third draw buffer for a display.
 * @param disp              pointer to a display
 * @param buf3              third buffer
 *)
procedure lv_display_set_3rd_draw_buffer(disp: Plv_display_t; buf3: Plv_draw_buf_t); cdecl; external;

(**
 * Set display render mode
 * @param disp              pointer to a display
 * @param render_mode       LV_DISPLAY_RENDER_MODE_PARTIAL/DIRECT/FULL
 *)
procedure lv_display_set_render_mode(disp: Plv_display_t; render_mode: lv_display_render_mode_t); cdecl; external;

(**
 * Set the flush callback which will be called to copy the rendered image to the display.
 * @param disp      pointer to a display
 * @param flush_cb  the flush callback (`px_map` contains the rendered image as raw pixel map and it should be copied to `area` on the display)
 *)
procedure lv_display_set_flush_cb(disp: Plv_display_t; flush_cb: lv_display_flush_cb_t); cdecl; external;

(**
 * Set a callback to be used while LVGL is waiting flushing to be finished.
 * It can do any complex logic to wait, including semaphores, mutexes, polling flags, etc.
 * If not set the `disp->flushing` flag is used which can be cleared with `lv_display_flush_ready()`
 * @param disp      pointer to a display
 * @param wait_cb   a callback to call while LVGL is waiting for flush ready.
 *                  If NULL `lv_display_flush_ready()` can be used to signal that flushing is ready.
 *)
procedure lv_display_set_flush_wait_cb(disp: Plv_display_t; wait_cb: lv_display_flush_wait_cb_t); cdecl; external;

(**
 * Set the color format of the display.
 * @param disp              pointer to a display
 * @param color_format      Possible values are
 *                          - LV_COLOR_FORMAT_RGB565
 *                          - LV_COLOR_FORMAT_RGB888
 *                          - LV_COLOR_FORMAT_XRGB888
 *                          - LV_COLOR_FORMAT_ARGB888
 *@note To change the endianness of the rendered image in case of RGB565 format
 *      (i.e. swap the 2 bytes) call `lv_draw_sw_rgb565_swap` in the flush_cb
 *)
procedure lv_display_set_color_format(disp: Plv_display_t; color_format: lv_color_format_t); cdecl; external;

(**
 * Get the color format of the display
 * @param disp              pointer to a display
 * @return                  the color format
 *)
function lv_display_get_color_format(disp: Plv_display_t): lv_color_format_t; cdecl; external;

(**
 * Set the number of tiles for parallel rendering.
 * @param disp              pointer to a display
 * @param tile_cnt          number of tiles (1 =< tile_cnt < 256)
 *)
procedure lv_display_set_tile_cnt(disp: Plv_display_t; tile_cnt: UInt32); cdecl; external;

(**
 * Get the number of tiles used for parallel rendering
 * @param disp              pointer to a display
 * @return                  number of tiles
 *)
function lv_display_get_tile_cnt(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Disabling anti-aliasing is not supported since v9. This function will be removed.
 * Enable anti-aliasing for the render engine
 * @param disp      pointer to a display
 * @param en        true/false
 *)
procedure lv_display_set_antialiasing(disp: Plv_display_t; en: Boolean); cdecl; external;

(**
 * Get if anti-aliasing is enabled for a display or not
 * @param disp      pointer to a display (NULL to use the default display)
 * @return          true/false
 *)
function lv_display_get_antialiasing(disp: Plv_display_t): Boolean; cdecl; external;

(**
 * Call from the display driver when the flushing is finished
 * @param disp      pointer to display whose `flush_cb` was called
 *)
procedure lv_display_flush_ready(disp: Plv_display_t); cdecl; external;

(**
 * Tell if it's the last area of the refreshing process.
 * Can be called from `flush_cb` to execute some special display refreshing if needed when all areas area flushed.
 * @param disp      pointer to display
 * @return          true: it's the last area to flush;
 *                  false: there are other areas too which will be refreshed soon
 *)
function lv_display_flush_is_last(disp: Plv_display_t): Boolean; cdecl; external;

function lv_display_is_double_buffered(disp: Plv_display_t): Boolean; cdecl; external;

(**
 * Return a pointer to the active screen on a display
 * @param disp      pointer to display which active screen should be get.
 *                  (NULL to use the default screen)
 * @return          pointer to the active screen object (loaded by 'lv_screen_load()')
 *)
function lv_display_get_screen_active(disp: Plv_display_t): Plv_obj_t; cdecl; external;

(**
 * Return with a pointer to the previous screen. Only used during screen transitions.
 * @param disp      pointer to display which previous screen should be get.
 *                  (NULL to use the default screen)
 * @return          pointer to the previous screen object or NULL if not used now
 *)
function lv_display_get_screen_prev(disp: Plv_display_t): Plv_obj_t; cdecl; external;

(**
 * Return the screen that is currently being loaded by the display
 * @param disp      pointer to a display object (NULL to use the default screen)
 * @return          pointer to the screen being loaded or NULL if no screen is currently being loaded
 *)
function lv_display_get_screen_loading(disp: Plv_display_t): Plv_obj_t; cdecl; external;

(**
 * Return the top layer. The top layer is the same on all screens and it is above the normal screen layer.
 * @param disp      pointer to display which top layer should be get. (NULL to use the default screen)
 * @return          pointer to the top layer object
 *)
function lv_display_get_layer_top(disp: Plv_display_t): Plv_obj_t; cdecl; external;

(**
 * Return the sys. layer. The system layer is the same on all screen and it is above the normal screen and the top layer.
 * @param disp      pointer to display which sys. layer should be retrieved. (NULL to use the default screen)
 * @return          pointer to the sys layer object
 *)
function lv_display_get_layer_sys(disp: Plv_display_t): Plv_obj_t; cdecl; external;

(**
 * Return the bottom layer. The bottom layer is the same on all screen and it is under the normal screen layer.
 * It's visible only if the screen is transparent.
 * @param disp      pointer to display (NULL to use the default screen)
 * @return          pointer to the bottom layer object
 *)
function lv_display_get_layer_bottom(disp: Plv_display_t): Plv_obj_t; cdecl; external;

(**
 * Load a screen on the default display
 * @param scr       pointer to a screen
 *)
procedure lv_screen_load(scr: P_lv_obj_t); cdecl; external;

(**
 * Switch screen with animation
 * @param scr       pointer to the new screen to load
 * @param anim_type type of the animation from `lv_screen_load_anim_t`, e.g. `LV_SCREEN_LOAD_ANIM_MOVE_LEFT`
 * @param time      time of the animation
 * @param delay     delay before the transition
 * @param auto_del  true: automatically delete the old screen
 *)
procedure lv_screen_load_anim(scr: Plv_obj_t; anim_type: lv_screen_load_anim_t; time: UInt32; delay: UInt32; auto_del: Integer); cdecl; external;

(**
 * Get the active screen of the default display
 * @return          pointer to the active screen
 *)
function lv_screen_active(): Plv_obj_t; cdecl; external;

(**
 * Get the top layer  of the default display
 * @return          pointer to the top layer
 *)
function lv_layer_top(): Plv_obj_t; cdecl; external;

(**
 * Get the system layer  of the default display
 * @return          pointer to the sys layer
 *)
function lv_layer_sys(): Plv_obj_t; cdecl; external;

(**
 * Get the bottom layer  of the default display
 * @return          pointer to the bottom layer
 *)
function lv_layer_bottom(): Plv_obj_t; cdecl; external;

(**
 * Add an event handler to the display
 * @param disp          pointer to a display
 * @param event_cb      an event callback
 * @param filter        event code to react or `LV_EVENT_ALL`
 * @param user_data     optional user_data
 *)
procedure lv_display_add_event_cb(disp: Plv_display_t; event_cb: lv_event_cb_t; filter: lv_event_code_t; user_data: Pointer); cdecl; external;

(**
 * Get the number of event attached to a display
 * @param disp          pointer to a display
 * @return              number of events
 *)
function lv_display_get_event_count(disp: Plv_display_t): LongWord; cdecl; external;

(**
 * Get an event descriptor for an event
 * @param disp          pointer to a display
 * @param index         the index of the event
 * @return              the event descriptor
 *)
function lv_display_get_event_dsc(disp: Plv_display_t; index: UInt32): Plv_event_dsc_t; cdecl; external;

(**
 * Remove an event
 * @param disp          pointer to a display
 * @param index         the index of the event to remove
 * @return              true: and event was removed; false: no event was removed
 *)
function lv_display_delete_event(disp: Plv_display_t; index: UInt32): Boolean; cdecl; external;

(**
 * Remove an event_cb with user_data
 * @param disp          pointer to a display
 * @param event_cb      the event_cb of the event to remove
 * @param user_data     user_data
 * @return              the count of the event removed
 *)
function lv_display_remove_event_cb_with_user_data(disp: Plv_display_t; event_cb: lv_event_cb_t; user_data: Pointer): LongWord; cdecl; external;

(**
 * Send an event to a display
 * @param disp          pointer to a display
 * @param code          an event code. LV_EVENT_...
 * @param param         optional param
 * @return              LV_RESULT_OK: disp wasn't deleted in the event.
 *)
function lv_display_send_event(disp: Plv_display_t; code: lv_event_code_t; param: Pointer): lv_result_t; cdecl; external;

(**
 * Get the area to be invalidated. Can be used in `LV_EVENT_INVALIDATE_AREA`
 * @param e     pointer to an event
 * @return      the area to invalidated (can be modified as required)
 *)
function lv_event_get_invalidated_area(e: Plv_event_t): Plv_area_t; cdecl; external;

(**
 * Set the theme of a display. If there are no user created widgets yet the screens' theme will be updated
 * @param disp      pointer to a display
 * @param th        pointer to a theme
 *)
procedure lv_display_set_theme(disp: Plv_display_t; th: Plv_theme_t); cdecl; external;

(**
 * Get the theme of a display
 * @param disp      pointer to a display
 * @return          the display's theme (can be NULL)
 *)
function lv_display_get_theme(disp: Plv_display_t): Plv_theme_t; cdecl; external;

(**
 * Get elapsed time since last user activity on a display (e.g. click)
 * @param disp      pointer to a display (NULL to get the overall smallest inactivity)
 * @return          elapsed ticks (milliseconds) since the last activity
 *)
function lv_display_get_inactive_time(disp: Plv_display_t): Integer; cdecl; external;

(**
 * Manually trigger an activity on a display
 * @param disp      pointer to a display (NULL to use the default display)
 *)
procedure lv_display_trigger_activity(disp: Plv_display_t); cdecl; external;

(**
 * Temporarily enable and disable the invalidation of the display.
 * @param disp      pointer to a display (NULL to use the default display)
 * @param en        true: enable invalidation; false: invalidation
 *)
procedure lv_display_enable_invalidation(disp: Plv_display_t; en: Boolean); cdecl; external;

(**
 * Get display invalidation is enabled.
 * @param disp      pointer to a display (NULL to use the default display)
 * @return return   true if invalidation is enabled
 *)
function lv_display_is_invalidation_enabled(disp: Plv_display_t): Boolean; cdecl; external;

(**
 * Get a pointer to the screen refresher timer to
 * modify its parameters with `lv_timer_...` functions.
 * @param disp      pointer to a display
 * @return          pointer to the display refresher timer. (NULL on error)
 *)
function lv_display_get_refr_timer(disp: Plv_display_t): Plv_timer_t; cdecl; external;

(**
 * Delete screen refresher timer
 * @param disp      pointer to a display
 *)
procedure lv_display_delete_refr_timer(disp: Plv_display_t); cdecl; external;

(**
 * Register vsync event of a display. `LV_EVENT_VSYNC` event will be sent periodically.
 * Please don't use it in display event listeners, as it may cause memory leaks and illegal access issues.
 *
 * @param disp      pointer to a display
 * @param event_cb      an event callback
 * @param user_data     optional user_data
 *)
function lv_display_register_vsync_event(disp: Plv_display_t; event_cb: lv_event_cb_t; user_data: Pointer): Boolean; cdecl; external;

(**
 * Unregister vsync event of a display. `LV_EVENT_VSYNC` event won't be sent periodically.
 * Please don't use it in display event listeners, as it may cause memory leaks and illegal access issues.
 * @param disp      pointer to a display
 * @param event_cb      an event callback
 * @param user_data     optional user_data
 *)
function lv_display_unregister_vsync_event(disp: Plv_display_t; event_cb: lv_event_cb_t; user_data: Pointer): Boolean; cdecl; external;

(**
 * Send an vsync event to a display
 * @param disp          pointer to a display
 * @param param         optional param
 * @return              LV_RESULT_OK: disp wasn't deleted in the event.
 *)
function lv_display_send_vsync_event(disp: Plv_display_t; param: Pointer): lv_result_t; cdecl; external;

procedure lv_display_set_user_data(disp: Plv_display_t; user_data: Pointer); cdecl; external;

procedure lv_display_set_driver_data(disp: Plv_display_t; driver_data: Pointer); cdecl; external;

function lv_display_get_user_data(disp: Plv_display_t): Pointer; cdecl; external;

function lv_display_get_driver_data(disp: Plv_display_t): Pointer; cdecl; external;

function lv_display_get_buf_active(disp: Plv_display_t): Plv_draw_buf_t; cdecl; external;

(**
 * Rotate an area in-place according to the display's rotation
 * @param disp      pointer to a display
 * @param area      pointer to an area to rotate
 *)
procedure lv_display_rotate_area(disp: Plv_display_t; area: Plv_area_t); cdecl; external;

(**
 * Get the size of the draw buffers
 * @param disp      pointer to a display
 * @return          the size of the draw buffer in bytes for valid display, 0 otherwise
 *)
function lv_display_get_draw_buf_size(disp: Plv_display_t): LongWord; cdecl; external;

(**
 * Get the size of the invalidated draw buffer. Can be used in the flush callback
 * to get the number of bytes used in the current render buffer.
 * @param disp      pointer to a display
 * @param width     the width of the invalidated area
 * @param height    the height of the invalidated area
 * @return          the size of the invalidated draw buffer in bytes, not accounting for
 *                  any preceding palette information for a valid display, 0 otherwise
 *)
function lv_display_get_invalidated_draw_buf_size(disp: Plv_display_t; width: LongWord; height: LongWord): LongWord; cdecl; external;

(**
 * For default display, computes the number of pixels (a distance or size) as if the
 * display had 160 DPI.  This allows you to specify 1/160-th fractions of an inch to
 * get real distance on the display that will be consistent regardless of its current
 * DPI.  It ensures `lv_dpx(100)`, for example, will have the same physical size
 * regardless to the DPI of the display.
 * @param n     number of 1/160-th-inch units to compute with
 * @return      number of pixels to use to make that distance
 *)
function lv_dpx(n: Integer): Integer; cdecl; external;
(**
 * For specified display, computes the number of pixels (a distance or size) as if the
 * display had 160 DPI.  This allows you to specify 1/160-th fractions of an inch to
 * get real distance on the display that will be consistent regardless of its current
 * DPI.  It ensures `lv_dpx(100)`, for example, will have the same physical size
 * regardless to the DPI of the display.
 * @param disp  pointer to display whose dpi should be considered
 * @param n     number of 1/160-th-inch units to compute with
 * @return      number of pixels to use to make that distance
 *)
function lv_display_dpx(const disp: Plv_display_t; n: Integer): Integer; cdecl; external;

(**
 * Delete an object and all of its children.
 * Also remove the objects from their group and remove all animations (if any).
 * Send `LV_EVENT_DELETE` to deleted objects.
 * @param obj       pointer to an object
 *)
procedure lv_obj_delete(obj: Plv_obj_t); cdecl; external;

(**
 * Delete all children of an object.
 * Also remove the objects from their group and remove all animations (if any).
 * Send `LV_EVENT_DELETE` to deleted objects.
 * @param obj       pointer to an object
 *)
procedure lv_obj_clean(obj: Plv_obj_t); cdecl; external;

(**
 * Delete an object after some delay
 * @param obj       pointer to an object
 * @param delay_ms  time to wait before delete in milliseconds
 *)
procedure lv_obj_delete_delayed(obj: Plv_obj_t; delay_ms: UInt32); cdecl; external;

(**
 * A function to be easily used in animation ready callback to delete an object when the animation is ready
 * @param a         pointer to the animation
 *)
procedure lv_obj_delete_anim_completed_cb(a: Plv_anim_t); cdecl; external;

(**
 * Helper function for asynchronously deleting objects.
 * Useful for cases where you can't delete an object directly in an `LV_EVENT_DELETE` handler (i.e. parent).
 * @param obj       object to delete
 * @see lv_async_call
 *)
procedure lv_obj_delete_async(obj: Plv_obj_t); cdecl; external;

(**
 * Move the parent of an object. The relative coordinates will be kept.
 *
 * @param obj       pointer to an object whose parent needs to be changed
 * @param parent pointer to the new parent
 *)
procedure lv_obj_set_parent(obj: Plv_obj_t; parent: Plv_obj_t); cdecl; external;

(**
 * Swap the positions of two objects.
 * When used in listboxes, it can be used to sort the listbox items.
 * @param obj1  pointer to the first object
 * @param obj2  pointer to the second object
 *)
procedure lv_obj_swap(obj1: Plv_obj_t; obj2: Plv_obj_t); cdecl; external;

(**
 * moves the object to the given index in its parent.
 * When used in listboxes, it can be used to sort the listbox items.
 * @param obj  pointer to the object to be moved.
 * @param index  new index in parent. -1 to count from the back
 * @note to move to the background: lv_obj_move_to_index(obj, 0)
 * @note to move forward (up): lv_obj_move_to_index(obj, lv_obj_get_index(obj) - 1)
 *)
procedure lv_obj_move_to_index(obj: Plv_obj_t; index: Int32); cdecl; external;

(**
 * Get the screen of an object
 * @param obj       pointer to an object
 * @return          pointer to the object's screen
 *)
function lv_obj_get_screen(const obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the display of the object
 * @param obj       pointer to an object
 * @return          pointer to the object's display
 *)
function lv_obj_get_display(const obj: Plv_obj_t): Plv_display_t; cdecl; external;

(**
 * Get the parent of an object
 * @param obj       pointer to an object
 * @return          the parent of the object. (NULL if `obj` was a screen)
 *)
function lv_obj_get_parent(const obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the child of an object by the child's index.
 * @param obj       pointer to an object whose child should be get
 * @param idx       the index of the child.
 *                  0: the oldest (firstly created) child
 *                  1: the second oldest
 *                  child count-1: the youngest
 *                  -1: the youngest
 *                  -2: the second youngest
 * @return          pointer to the child or NULL if the index was invalid
 *)
function lv_obj_get_child(const obj: Plv_obj_t; idx: Int32): Plv_obj_t; cdecl; external;

(**
 * Get the child of an object by the child's index. Consider the children only with a given type.
 * @param obj       pointer to an object whose child should be get
 * @param idx       the index of the child.
 *                  0: the oldest (firstly created) child
 *                  1: the second oldest
 *                  child count-1: the youngest
 *                  -1: the youngest
 *                  -2: the second youngest
 * @param class_p   the type of the children to check
 * @return          pointer to the child or NULL if the index was invalid
 *)
function lv_obj_get_child_by_type(const obj: Plv_obj_t; idx: Int32; const class_p: Plv_obj_class_t): Plv_obj_t; cdecl; external;

(**
 * Return a sibling of an object
 * @param obj       pointer to an object whose sibling should be get
 * @param idx       0: `obj` itself
 *                  -1: the first older sibling
 *                  -2: the next older sibling
 *                  1: the first younger sibling
 *                  2: the next younger sibling
 *                  etc
 * @return          pointer to the requested sibling  or NULL if there is no such sibling
 *)
function lv_obj_get_sibling(const obj: Plv_obj_t; idx: Int32): Plv_obj_t; cdecl; external;

(**
 * Return a sibling of an object. Consider the siblings only with a given type.
 * @param obj       pointer to an object whose sibling should be get
 * @param idx       0: `obj` itself
 *                  -1: the first older sibling
 *                  -2: the next older sibling
 *                  1: the first younger sibling
 *                  2: the next younger sibling
 *                  etc
 * @param class_p   the type of the children to check
 * @return          pointer to the requested sibling  or NULL if there is no such sibling
 *)
function lv_obj_get_sibling_by_type(const obj: Plv_obj_t; idx: Int32; const class_p: Plv_obj_class_t): Plv_obj_t; cdecl; external;

(**
 * Get the number of children
 * @param obj       pointer to an object
 * @return          the number of children
 *)
function lv_obj_get_child_count(const obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the number of children having a given type.
 * @param obj       pointer to an object
 * @param class_p   the type of the children to check
 * @return          the number of children
 *)
function lv_obj_get_child_count_by_type(const obj: Plv_obj_t; const class_p: Plv_obj_class_t): LongWord; cdecl; external;

(**
 * Get the index of a child.
 * @param obj       pointer to an object
 * @return          the child index of the object.
 *                  E.g. 0: the oldest (firstly created child).
 *                  (-1 if child could not be found or no parent exists)
 *)
function lv_obj_get_index(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the index of a child. Consider the children only with a given type.
 * @param obj       pointer to an object
 * @param class_p   the type of the children to check
 * @return          the child index of the object.
 *                  E.g. 0: the oldest (firstly created child with the given class).
 *                  (-1 if child could not be found or no parent exists)
 *)
function lv_obj_get_index_by_type(const obj: Plv_obj_t; const class_p: Plv_obj_class_t): Integer; cdecl; external;

(**
 * Iterate through all children of any object.
 * @param start_obj     start integrating from this object
 * @param cb            call this callback on the objects
 * @param user_data     pointer to any user related data (will be passed to `cb`)
 *)
procedure lv_obj_tree_walk(start_obj: Plv_obj_t; cb: lv_obj_tree_walk_cb_t; user_data: Pointer); cdecl; external;

(**
 * Iterate through all children of any object and print their ID.
 * @param start_obj     start integrating from this object
 *)
procedure lv_obj_dump_tree(start_obj: Plv_obj_t); cdecl; external;

(**
 * Set the position of an object relative to the set alignment.
 * @param obj       pointer to an object
 * @param x         new x coordinate
 * @param y         new y coordinate
 * @note            With default alignment it's the distance from the top left corner
 * @note            E.g. LV_ALIGN_CENTER alignment it's the offset from the center of the parent
 * @note            The position is interpreted on the content area of the parent
 * @note            The values can be set in pixel or in percentage of parent size with `lv_pct(v)`
 *)
procedure lv_obj_set_pos(obj: Plv_obj_t; x: Int32; y: Int32); cdecl; external;

(**
 * Set the x coordinate of an object
 * @param obj       pointer to an object
 * @param x         new x coordinate
 * @note            With default alignment it's the distance from the top left corner
 * @note            E.g. LV_ALIGN_CENTER alignment it's the offset from the center of the parent
 * @note            The position is interpreted on the content area of the parent
 * @note            The values can be set in pixel or in percentage of parent size with `lv_pct(v)`
 *)
procedure lv_obj_set_x(obj: Plv_obj_t; x: Int32); cdecl; external;

(**
 * Set the y coordinate of an object
 * @param obj       pointer to an object
 * @param y         new y coordinate
 * @note            With default alignment it's the distance from the top left corner
 * @note            E.g. LV_ALIGN_CENTER alignment it's the offset from the center of the parent
 * @note            The position is interpreted on the content area of the parent
 * @note            The values can be set in pixel or in percentage of parent size with `lv_pct(v)`
 *)
procedure lv_obj_set_y(obj: Plv_obj_t; y: Int32); cdecl; external;

(**
 * Set the size of an object.
 * @param obj       pointer to an object
 * @param w         the new width
 * @param h         the new height
 * @note            possible values are:
 *                  pixel               simple set the size accordingly
 *                  LV_SIZE_CONTENT     set the size to involve all children in the given direction
 *                  lv_pct(x)           to set size in percentage of the parent's content area size (the size without paddings).
 *                                      x should be in [0..1000]% range
 *)
procedure lv_obj_set_size(obj: Plv_obj_t; w: Int32; h: Int32); cdecl; external;

(**
 * Recalculate the size of the object
 * @param obj       pointer to an object
 * @return          true: the size has been changed
 *)
function lv_obj_refr_size(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Set the width of an object
 * @param obj       pointer to an object
 * @param w         the new width
 * @note            possible values are:
 *                  pixel               simple set the size accordingly
 *                  LV_SIZE_CONTENT     set the size to involve all children in the given direction
 *                  lv_pct(x)           to set size in percentage of the parent's content area size (the size without paddings).
 *                                      x should be in [0..1000]% range
 *)
procedure lv_obj_set_width(obj: Plv_obj_t; w: Int32); cdecl; external;

(**
 * Set the height of an object
 * @param obj       pointer to an object
 * @param h         the new height
 * @note            possible values are:
 *                  pixel               simple set the size accordingly
 *                  LV_SIZE_CONTENT     set the size to involve all children in the given direction
 *                  lv_pct(x)           to set size in percentage of the parent's content area size (the size without paddings).
 *                                      x should be in [0..1000]% range
 *)
procedure lv_obj_set_height(obj: Plv_obj_t; h: Int32); cdecl; external;

(**
 * Set the width reduced by the left and right padding and the border width.
 * @param obj       pointer to an object
 * @param w         the width without paddings in pixels
 *)
procedure lv_obj_set_content_width(obj: Plv_obj_t; w: Int32); cdecl; external;

(**
 * Set the height reduced by the top and bottom padding and the border width.
 * @param obj       pointer to an object
 * @param h         the height without paddings in pixels
 *)
procedure lv_obj_set_content_height(obj: Plv_obj_t; h: Int32); cdecl; external;

(**
 * Set a layout for an object
 * @param obj       pointer to an object
 * @param layout    pointer to a layout descriptor to set
 *)
procedure lv_obj_set_layout(obj: Plv_obj_t; layout: UInt32); cdecl; external;

(**
 * Test whether the and object is positioned by a layout or not
 * @param obj       pointer to an object to test
 * @return true:    positioned by a layout; false: not positioned by a layout
 *)
function lv_obj_is_layout_positioned(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Mark the object for layout update.
 * @param obj      pointer to an object whose children need to be updated
 *)
procedure lv_obj_mark_layout_as_dirty(obj: Plv_obj_t); cdecl; external;

(**
 * Update the layout of an object.
 * @param obj      pointer to an object whose position and size needs to be updated
 *)
procedure lv_obj_update_layout(const obj: Plv_obj_t); cdecl; external;

(**
 * Change the alignment of an object.
 * @param obj       pointer to an object to align
 * @param align     type of alignment (see 'lv_align_t' enum) `LV_ALIGN_OUT_...` can't be used.
 *)
procedure lv_obj_set_align(obj: Plv_obj_t; align: lv_align_t); cdecl; external;

(**
 * Change the alignment of an object and set new coordinates.
 * Equivalent to:
 * lv_obj_set_align(obj, align);
 * lv_obj_set_pos(obj, x_ofs, y_ofs);
 * @param obj       pointer to an object to align
 * @param align     type of alignment (see 'lv_align_t' enum) `LV_ALIGN_OUT_...` can't be used.
 * @param x_ofs     x coordinate offset after alignment
 * @param y_ofs     y coordinate offset after alignment
 *)
procedure lv_obj_align(obj: Plv_obj_t; align: lv_align_t; x_ofs: Int32; y_ofs: Int32); cdecl; external;

(**
 * Align an object to another object.
 * @param obj       pointer to an object to align
 * @param base      pointer to another object (if NULL `obj`s parent is used). 'obj' will be aligned to it.
 * @param align     type of alignment (see 'lv_align_t' enum)
 * @param x_ofs     x coordinate offset after alignment
 * @param y_ofs     y coordinate offset after alignment
 * @note            if the position or size of `base` changes `obj` needs to be aligned manually again
 *)
procedure lv_obj_align_to(obj: Plv_obj_t; const base: Plv_obj_t; align: lv_align_t; x_ofs: Int32; y_ofs: Int32); cdecl; external;

(**
 * Align an object to the center on its parent.
 * @param obj       pointer to an object to align
 * @note            if the parent size changes `obj` needs to be aligned manually again
 *)
procedure lv_obj_center(obj: Plv_obj_t); cdecl; external;

(**
 * Set the transform matrix of an object
 * @param obj       pointer to an object
 * @param matrix    pointer to a matrix to set
 * @note `LV_DRAW_TRANSFORM_USE_MATRIX` needs to be enabled.
 *)
procedure lv_obj_set_transform(obj: Plv_obj_t; const matrix: Plv_matrix_t); cdecl; external;

(**
 * Reset the transform matrix of an object to identity matrix
 * @param obj       pointer to an object
 * @note `LV_DRAW_TRANSFORM_USE_MATRIX` needs to be enabled.
 *)
procedure lv_obj_reset_transform(obj: Plv_obj_t); cdecl; external;

(**
 * Copy the coordinates of an object to an area
 * @param obj       pointer to an object
 * @param coords    pointer to an area to store the coordinates
 *)
procedure lv_obj_get_coords(const obj: Plv_obj_t; coords: Plv_area_t); cdecl; external;

(**
 * Get the x coordinate of object.
 * @param obj       pointer to an object
 * @return          distance of `obj` from the left side of its parent plus the parent's left padding
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @note            Zero return value means the object is on the left padding of the parent, and not on the left edge.
 * @note            Scrolling of the parent doesn't change the returned value.
 * @note            The returned value is always the distance from the parent even if `obj` is positioned by a layout.
 *)
function lv_obj_get_x(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the x2 coordinate of object.
 * @param obj       pointer to an object
 * @return          distance of `obj` from the right side of its parent plus the parent's right padding
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @note            Zero return value means the object is on the right padding of the parent, and not on the right edge.
 * @note            Scrolling of the parent doesn't change the returned value.
 * @note            The returned value is always the distance from the parent even if `obj` is positioned by a layout.
 *)
function lv_obj_get_x2(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the y coordinate of object.
 * @param obj       pointer to an object
 * @return          distance of `obj` from the top side of its parent plus the parent's top padding
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @note            Zero return value means the object is on the top padding of the parent, and not on the top edge.
 * @note            Scrolling of the parent doesn't change the returned value.
 * @note            The returned value is always the distance from the parent even if `obj` is positioned by a layout.
 *)
function lv_obj_get_y(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the y2 coordinate of object.
 * @param obj       pointer to an object
 * @return          distance of `obj` from the bottom side of its parent plus the parent's bottom padding
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @note            Zero return value means the object is on the bottom padding of the parent, and not on the bottom edge.
 * @note            Scrolling of the parent doesn't change the returned value.
 * @note            The returned value is always the distance from the parent even if `obj` is positioned by a layout.
 *)
function lv_obj_get_y2(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the actually set x coordinate of object, i.e. the offset from the set alignment
 * @param obj       pointer to an object
 * @return          the set x coordinate
 *)
function lv_obj_get_x_aligned(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the actually set y coordinate of object, i.e. the offset from the set alignment
 * @param obj       pointer to an object
 * @return          the set y coordinate
 *)
function lv_obj_get_y_aligned(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the width of an object
 * @param obj       pointer to an object
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @return          the width in pixels
 *)
function lv_obj_get_width(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the height of an object
 * @param obj       pointer to an object
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @return          the height in pixels
 *)
function lv_obj_get_height(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the width reduced by the left and right padding and the border width.
 * @param obj       pointer to an object
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @return          the width which still fits into its parent without causing overflow (making the parent scrollable)
 *)
function lv_obj_get_content_width(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the height reduced by the top and bottom padding and the border width.
 * @param obj       pointer to an object
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @return          the height which still fits into the parent without causing overflow (making the parent scrollable)
 *)
function lv_obj_get_content_height(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the area reduced by the paddings and the border width.
 * @param obj       pointer to an object
 * @note            The position of the object is recalculated only on the next redraw. To force coordinate recalculation
 *                  call `lv_obj_update_layout(obj)`.
 * @param area      the area which still fits into the parent without causing overflow (making the parent scrollable)
 *)
procedure lv_obj_get_content_coords(const obj: Plv_obj_t; area: Plv_area_t); cdecl; external;

(**
 * Get the width occupied by the "parts" of the widget. E.g. the width of all columns of a table.
 * @param obj       pointer to an objects
 * @return          the width of the virtually drawn content
 * @note            This size independent from the real size of the widget.
 *                  It just tells how large the internal ("virtual") content is.
 *)
function lv_obj_get_self_width(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the height occupied by the "parts" of the widget. E.g. the height of all rows of a table.
 * @param obj       pointer to an objects
 * @return          the width of the virtually drawn content
 * @note            This size independent from the real size of the widget.
 *                  It just tells how large the internal ("virtual") content is.
 *)
function lv_obj_get_self_height(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Handle if the size of the internal ("virtual") content of an object has changed.
 * @param obj       pointer to an object
 * @return          false: nothing happened; true: refresh happened
 *)
function lv_obj_refresh_self_size(const obj: Plv_obj_t): Boolean; cdecl; external;

procedure lv_obj_refr_pos(obj: Plv_obj_t); cdecl; external;

procedure lv_obj_move_to(obj: Plv_obj_t; x: Int32; y: Int32); cdecl; external;

procedure lv_obj_move_children_by(obj: Plv_obj_t; x_diff: Int32; y_diff: Int32; ignore_floating: Integer); cdecl; external;

(**
 * Get the transform matrix of an object
 * @param obj       pointer to an object
 * @return          pointer to the transform matrix or NULL if not set
 *)
function lv_obj_get_transform(const obj: Plv_obj_t): Plv_matrix_t; cdecl; external;

(**
 * Transform a point using the angle and zoom style properties of an object
 * @param obj           pointer to an object whose style properties should be used
 * @param p             a point to transform, the result will be written back here too
 * @param flags         OR-ed valued of :cpp:enum:`lv_obj_point_transform_flag_t`
 *)
procedure lv_obj_transform_point(const obj: Plv_obj_t; p: Plv_point_t; flags: lv_obj_point_transform_flag_t); cdecl; external;

(**
 * Transform an array of points using the angle and zoom style properties of an object
 * @param obj           pointer to an object whose style properties should be used
 * @param points        the array of points to transform, the result will be written back here too
 * @param count         number of points in the array
 * @param flags         OR-ed valued of :cpp:enum:`lv_obj_point_transform_flag_t`
 *)
procedure lv_obj_transform_point_array(const obj: Plv_obj_t; points: Plv_point_t; count: NativeUInt; flags: lv_obj_point_transform_flag_t); cdecl; external;

(**
 * Transform an area using the angle and zoom style properties of an object
 * @param obj           pointer to an object whose style properties should be used
 * @param area          an area to transform, the result will be written back here too
 * @param flags         OR-ed valued of :cpp:enum:`lv_obj_point_transform_flag_t`
 *)
procedure lv_obj_get_transformed_area(const obj: Plv_obj_t; area: Plv_area_t; flags: lv_obj_point_transform_flag_t); cdecl; external;

(**
 * Mark an area of an object as invalid.
 * The area will be truncated to the object's area and marked for redraw.
 * @param obj       pointer to an object
 * @param           area the area to redraw
 *)
procedure lv_obj_invalidate_area(const obj: Plv_obj_t; const area: Plv_area_t); cdecl; external;

(**
 * Mark the object as invalid to redrawn its area
 * @param obj       pointer to an object
 *)
procedure lv_obj_invalidate(const obj: Plv_obj_t); cdecl; external;

(**
 * Tell whether an area of an object is visible (even partially) now or not
 * @param obj       pointer to an object
 * @param area      the are to check. The visible part of the area will be written back here.
 * @return true     visible; false not visible (hidden, out of parent, on other screen, etc)
 *)
function lv_obj_area_is_visible(const obj: Plv_obj_t; const area: Plv_area_t): Boolean; cdecl; external;

(**
 * Tell whether an object is visible (even partially) now or not
 * @param obj       pointer to an object
 * @return      true: visible; false not visible (hidden, out of parent, on other screen, etc)
 *)
function lv_obj_is_visible(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Set the size of an extended clickable area
 * @param obj       pointer to an object
 * @param size      extended clickable area in all 4 directions [px]
 *)
procedure lv_obj_set_ext_click_area(obj: Plv_obj_t; size: Int32); cdecl; external;

(**
 * Get the an area where to object can be clicked.
 * It's the object's normal area plus the extended click area.
 * @param obj       pointer to an object
 * @param area      store the result area here
 *)
procedure lv_obj_get_click_area(const obj: Plv_obj_t; area: Plv_area_t); cdecl; external;

(**
 * Hit-test an object given a particular point in screen space.
 * @param obj       object to hit-test
 * @param point     screen-space point (absolute coordinate)
 * @return          true: if the object is considered under the point
 *)
function lv_obj_hit_test(obj: Plv_obj_t; const point: Plv_point_t): Boolean; cdecl; external;

(**
 * Clamp a width between min and max width. If the min/max width is in percentage value use the ref_width
 * @param width         width to clamp
 * @param min_width     the minimal width
 * @param max_width     the maximal width
 * @param ref_width     the reference width used when min/max width is in percentage
 * @return              the clamped width
 *)
function lv_clamp_width(width, min_width, max_width, ref_width: Integer): Integer; cdecl; external;

(**
 * Clamp a height between min and max height. If the min/max height is in percentage value use the ref_height
 * @param height         height to clamp
 * @param min_height     the minimal height
 * @param max_height     the maximal height
 * @param ref_height     the reference height used when min/max height is in percentage
 * @return              the clamped height
 *)
function lv_clamp_height(height, min_height, max_height, ref_height: Integer): Integer; cdecl; external;

(**
 * Set how the scrollbars should behave.
 * @param obj       pointer to Widget
 * @param mode      LV_SCROLL_MODE_ON/OFF/AUTO/ACTIVE
 *)
procedure lv_obj_set_scrollbar_mode(obj: Plv_obj_t; mode: lv_scrollbar_mode_t); cdecl; external;

(**
 * Set direction Widget can be scrolled
 * @param obj       pointer to Widget
 * @param dir       one or more bit-wise OR-ed values of `lv_dir_t` enumeration
 *)
procedure lv_obj_set_scroll_dir(obj: Plv_obj_t; dir: lv_dir_t); cdecl; external;

(**
 * Set where to snap the children when scrolling ends horizontally
 * @param obj       pointer to Widget
 * @param align     value from `lv_scroll_snap_t` enumeration
 *)
procedure lv_obj_set_scroll_snap_x(obj: Plv_obj_t; align: lv_scroll_snap_t); cdecl; external;

(**
 * Set where to snap the children when scrolling ends vertically
 * @param obj       pointer to Widget
 * @param align     value from `lv_scroll_snap_t` enumeration
 *)
procedure lv_obj_set_scroll_snap_y(obj: Plv_obj_t; align: lv_scroll_snap_t); cdecl; external;

(**
 * Get the current scroll mode (when to hide the scrollbars)
 * @param obj       pointer to Widget
 * @return          the current scroll mode from `lv_scrollbar_mode_t`
 *)
function lv_obj_get_scrollbar_mode(const obj: Plv_obj_t): lv_scrollbar_mode_t; cdecl; external;

(**
 * Get directions Widget can be scrolled (set with `lv_obj_set_scroll_dir()`)
 * @param obj       pointer to Widget
 * @return          current scroll direction bit(s)
 *)
function lv_obj_get_scroll_dir(const obj: Plv_obj_t): lv_dir_t; cdecl; external;

(**
 * Get where to snap child Widgets when horizontal scrolling ends.
 * @param obj       pointer to Widget
 * @return          current snap value from `lv_scroll_snap_t`
 *)
function lv_obj_get_scroll_snap_x(const obj: Plv_obj_t): lv_scroll_snap_t; cdecl; external;

(**
 * Get where to snap child Widgets when vertical scrolling ends.
 * @param  obj      pointer to Widget
 * @return          current snap value from `lv_scroll_snap_t`
 *)
function lv_obj_get_scroll_snap_y(const obj: Plv_obj_t): lv_scroll_snap_t; cdecl; external;

(**
 * Get current X scroll position.  Identical to `lv_obj_get_scroll_left()`.
 * @param obj       pointer to scrollable container Widget
 * @return          current scroll position from left edge
 *                      - If Widget is not scrolled return 0.
 *                      - If scrolled return > 0.
 *                      - If scrolled inside (elastic scroll) return < 0.
 *)
function lv_obj_get_scroll_x(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get current Y scroll position.  Identical to `lv_obj_get_scroll_top()`.
 * @param obj       pointer to scrollable container Widget
 * @return          current scroll position from top edge
 *                      - If Widget is not scrolled return 0.
 *                      - If scrolled return > 0.
 *                      - If scrolled inside (elastic scroll) return < 0.
 *)
function lv_obj_get_scroll_y(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Number of pixels a scrollable container Widget can be scrolled down
 * before its top edge appears.  When LV_OBJ_FLAG_SCROLL_ELASTIC flag
 * is set in Widget, this value can go negative while Widget is being
 * dragged below its normal top-edge boundary.
 * @param obj       pointer to scrollable container Widget
 * @return          pixels Widget can be scrolled down before its top edge appears
 *)
function lv_obj_get_scroll_top(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Number of pixels a scrollable container Widget can be scrolled up
 * before its bottom edge appears.  When LV_OBJ_FLAG_SCROLL_ELASTIC flag
 * is set in Widget, this value can go negative while Widget is being
 * dragged above its normal bottom-edge boundary.
 * @param obj       pointer to scrollable container Widget
 * @return          pixels Widget can be scrolled up before its bottom edge appears
 *)
function lv_obj_get_scroll_bottom(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Number of pixels a scrollable container Widget can be scrolled right
 * before its left edge appears.  When LV_OBJ_FLAG_SCROLL_ELASTIC flag
 * is set in Widget, this value can go negative while Widget is being
 * dragged farther right than its normal left-edge boundary.
 * @param obj       pointer to scrollable container Widget
 * @return          pixels Widget can be scrolled right before its left edge appears
 *)
function lv_obj_get_scroll_left(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Number of pixels a scrollable container Widget can be scrolled left
 * before its right edge appears.  When LV_OBJ_FLAG_SCROLL_ELASTIC flag
 * is set in Widget, this value can go negative while Widget is being
 * dragged farther left than its normal right-edge boundary.
 * @param obj       pointer to scrollable container Widget
 * @return          pixels Widget can be scrolled left before its right edge appears
 *)
function lv_obj_get_scroll_right(const obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the X and Y coordinates where the scrolling will end for Widget if a scrolling animation is in progress.
 * If no scrolling animation, give the current `x` or `y` scroll position.
 * @param obj       pointer to scrollable Widget
 * @param end       pointer to `lv_point_t` object in which to store result
 *)
procedure lv_obj_get_scroll_end(obj: Plv_obj_t; &end: Plv_point_t); cdecl; external;

(**
 * Scroll by given amount of pixels.
 * @param obj       pointer to scrollable Widget to scroll
 * @param dx        pixels to scroll horizontally
 * @param dy        pixels to scroll vertically
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 * @note            > 0 value means scroll right/bottom (show the more content on the right/bottom)
 * @note            e.g. dy = -20 means scroll down 20 px
 *)
procedure lv_obj_scroll_by(obj: Plv_obj_t; dx: Int32; dy: Int32; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Scroll by given amount of pixels.
 * `dx` and `dy` will be limited internally to allow scrolling only on the content area.
 * @param obj       pointer to scrollable Widget to scroll
 * @param dx        pixels to scroll horizontally
 * @param dy        pixels to scroll vertically
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 * @note            e.g. dy = -20 means scroll down 20 px
 *)
procedure lv_obj_scroll_by_bounded(obj: Plv_obj_t; dx: Int32; dy: Int32; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Scroll to given coordinate on Widget.
 * `x` and `y` will be limited internally to allow scrolling only on the content area.
 * @param obj       pointer to scrollable Widget to scroll
 * @param x         pixels to scroll horizontally
 * @param y         pixels to scroll vertically
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 *)
procedure lv_obj_scroll_to(obj: Plv_obj_t; x: Int32; y: Int32; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Scroll to X coordinate on Widget.
 * `x` will be limited internally to allow scrolling only on the content area.
 * @param obj       pointer to scrollable Widget to scroll
 * @param x         pixels to scroll horizontally
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 *)
procedure lv_obj_scroll_to_x(obj: Plv_obj_t; x: Int32; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Scroll to Y coordinate on Widget.
 * `y` will be limited internally to allow scrolling only on the content area.
 * @param obj       pointer to scrollable Widget to scroll
 * @param y         pixels to scroll vertically
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 *)
procedure lv_obj_scroll_to_y(obj: Plv_obj_t; y: Int32; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Scroll `obj`'s parent Widget until `obj` becomes visible.
 * @param obj       pointer to Widget to scroll into view
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 *)
procedure lv_obj_scroll_to_view(obj: Plv_obj_t; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Scroll `obj`'s parent Widgets recursively until `obj` becomes visible.
 * Widget will be scrolled into view even it has nested scrollable parents.
 * @param obj       pointer to Widget to scroll into view
 * @param anim_en   LV_ANIM_ON: scroll with animation; LV_ANIM_OFF: scroll immediately
 *)
procedure lv_obj_scroll_to_view_recursive(obj: Plv_obj_t; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Tell whether Widget is being scrolled or not at this moment
 * @param obj   pointer to Widget
 * @return      true: `obj` is being scrolled
 *)
function lv_obj_is_scrolling(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Stop scrolling the current object
 *
 * @param obj The object being scrolled
 *)
procedure lv_obj_stop_scroll_anim(const obj: Plv_obj_t); cdecl; external;

(**
 * Check children of `obj` and scroll `obj` to fulfill scroll_snap settings.
 * @param obj       Widget whose children need to be checked and snapped
 * @param anim_en   LV_ANIM_ON/OFF
 *)
procedure lv_obj_update_snap(obj: Plv_obj_t; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Get the area of the scrollbars
 * @param obj   pointer to Widget
 * @param hor   pointer to store the area of the horizontal scrollbar
 * @param ver   pointer to store the area of the vertical  scrollbar
 *)
procedure lv_obj_get_scrollbar_area(obj: Plv_obj_t; hor: Plv_area_t; ver: Plv_area_t); cdecl; external;

(**
 * Invalidate the area of the scrollbars
 * @param obj       pointer to Widget
 *)
procedure lv_obj_scrollbar_invalidate(obj: Plv_obj_t); cdecl; external;

(**
 * Checks if the content is scrolled "in" and adjusts it to a normal position.
 * @param obj       pointer to Widget
 * @param anim_en   LV_ANIM_ON/OFF
 *)
procedure lv_obj_readjust_scroll(obj: Plv_obj_t; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Add a style to an object.
 * @param obj       pointer to an object
 * @param style     pointer to a style to add
 * @param selector  OR-ed value of parts and state to which the style should be added
 *
 * Examples:
 * @code
 * lv_obj_add_style(btn, &style_btn, 0); //Default button style
 *
 * lv_obj_add_style(btn, &btn_red, LV_STATE_PRESSED); //Overwrite only some colors to red when pressed
 * @endcode
 *)
procedure lv_obj_add_style(obj: Plv_obj_t; const style: Plv_style_t; selector: lv_style_selector_t); cdecl; external;

(**
 * Replaces a style of an object, preserving the order of the style stack (local styles and transitions are ignored).
 * @param obj           pointer to an object
 * @param old_style     pointer to a style to replace.
 * @param new_style     pointer to a style to replace the old style with.
 * @param selector      OR-ed values of states and a part to replace only styles with matching selectors. LV_STATE_ANY and LV_PART_ANY can be used
 *
 * Examples:
 * @code
 * lv_obj_replace_style(obj, &yellow_style, &blue_style, LV_PART_ANY | LV_STATE_ANY); //Replace a specific style
 *
 * lv_obj_replace_style(obj, &yellow_style, &blue_style, LV_PART_MAIN | LV_STATE_PRESSED); //Replace a specific style assigned to the main part when it is pressed
 * @endcode
 *)
function lv_obj_replace_style(lobj: Plv_obj_t; const old_style: Plv_style_t; const new_style: Plv_style_t; selector: lv_style_selector_t): Boolean; cdecl; external;

(**
 * Remove a style from an object.
 * @param obj       pointer to an object
 * @param style     pointer to a style to remove. Can be NULL to check only the selector
 * @param selector  OR-ed values of states and a part to remove only styles with matching selectors. LV_STATE_ANY and LV_PART_ANY can be used
 *
 * Examples:
 * @code
 * lv_obj_remove_style(obj, &style, LV_PART_ANY | LV_STATE_ANY); //Remove a specific style
 *
 * lv_obj_remove_style(obj, NULL, LV_PART_MAIN | LV_STATE_ANY); //Remove all styles from the main part
 *
 * lv_obj_remove_style(obj, NULL, LV_PART_ANY | LV_STATE_ANY); //Remove all styles
 * @endcode
 *)
procedure lv_obj_remove_style(obj: Plv_obj_t; const style: Plv_style_t; selector: lv_style_selector_t); cdecl; external;

(**
 * Remove all styles from an object
 * @param obj       pointer to an object
 *)
procedure lv_obj_remove_style_all(obj: Plv_obj_t); cdecl; external;

(**
 * Notify all object if a style is modified
 * @param style     pointer to a style. Only the objects with this style will be notified
 *                  (NULL to notify all objects)
 *)
procedure lv_obj_report_style_change(style: Plv_style_t); cdecl; external;

(**
 * Notify an object and its children about its style is modified.
 * @param obj       pointer to an object
 * @param part      the part whose style was changed. E.g. `LV_PART_ANY`, `LV_PART_MAIN`
 * @param prop      `LV_STYLE_PROP_ANY` or an `LV_STYLE_...` property.
 *                  It is used to optimize what needs to be refreshed.
 *                  `LV_STYLE_PROP_INV` to perform only a style cache update
 *)
procedure lv_obj_refresh_style(obj: Plv_obj_t; part: lv_part_t; prop: lv_style_prop_t); cdecl; external;

(**
 * Temporary disable a style for a selector. It will look like is the style wasn't added
 * @param obj       pointer to an object
 * @param style     pointer to a style
 * @param selector  the selector of a style (e.g. LV_STATE_PRESSED | LV_PART_KNOB)
 * @param dis       true: disable the style, false: enable the style
 *)
procedure lv_obj_style_set_disabled(obj: Plv_obj_t; const style: Plv_style_t; selector: lv_style_selector_t; dis: Boolean); cdecl; external;

(**
 * Get if a given style is disabled on an object.
 * @param obj       pointer to an object
 * @param style     pointer to a style
 * @param selector  the selector of a style (e.g. LV_STATE_PRESSED | LV_PART_KNOB)
 * @return          true: disable the style, false: enable the style
 *)
function lv_obj_style_get_disabled(obj: Plv_obj_t; const style: Plv_style_t; selector: lv_style_selector_t): Boolean; cdecl; external;

(**
 * Enable or disable automatic style refreshing when a new style is added/removed to/from an object
 * or any other style change happens.
 * @param en        true: enable refreshing; false: disable refreshing
 *)
procedure lv_obj_enable_style_refresh(en: Boolean); cdecl; external;

(**
 * Get the value of a style property. The current state of the object will be considered.
 * Inherited properties will be inherited.
 * If a property is not set a default value will be returned.
 * @param obj       pointer to an object
 * @param part      a part from which the property should be get
 * @param prop      the property to get
 * @return          the value of the property.
 *                  Should be read from the correct field of the `lv_style_value_t` according to the type of the property.
 *)
function lv_obj_get_style_prop(const obj: Plv_obj_t; part: lv_part_t; prop: lv_style_prop_t): lv_style_value_t; cdecl; external;

(**
 * Check if an object has a specified style property for a given style selector.
 * @param obj       pointer to an object
 * @param selector  the style selector to be checked, defining the scope of the style to be examined.
 * @param prop      the property to be checked.
 * @return          true if the object has the specified selector and property, false otherwise.
 *)
function lv_obj_has_style_prop(const obj: Plv_obj_t; selector: lv_style_selector_t; prop: lv_style_prop_t): Boolean; cdecl; external;

(**
 * Set local style property on an object's part and state.
 * @param obj       pointer to an object
 * @param prop      the property
 * @param value     value of the property. The correct element should be set according to the type of the property
 * @param selector  OR-ed value of parts and state for which the style should be set
 *)
procedure lv_obj_set_local_style_prop(obj: Plv_obj_t; prop: lv_style_prop_t; value: lv_style_value_t; selector: lv_style_selector_t); cdecl; external;

function lv_obj_get_local_style_prop(obj: Plv_obj_t; prop: lv_style_prop_t; value: Plv_style_value_t; selector: lv_style_selector_t): lv_style_res_t; cdecl; external;

(**
 * Remove a local style property from a part of an object with a given state.
 * @param obj       pointer to an object
 * @param prop      a style property to remove.
 * @param selector  OR-ed value of parts and state for which the style should be removed
 * @return true     the property was found and removed; false: the property was not found
 *)
function lv_obj_remove_local_style_prop(obj: Plv_obj_t; prop: lv_style_prop_t; selector: lv_style_selector_t): Boolean; cdecl; external;

(**
 * Used internally for color filtering
 *)
function lv_obj_style_apply_color_filter(const obj: Plv_obj_t; part: lv_part_t; v: lv_style_value_t): lv_style_value_t; cdecl; external;

(**
 * Fade in an an object and all its children.
 * @param obj       the object to fade in
 * @param time      time of fade
 * @param delay     delay to start the animation
 *)
procedure lv_obj_fade_in(obj: Plv_obj_t; time: UInt32; delay: UInt32); cdecl; external;

(**
 * Fade out an an object and all its children.
 * @param obj       the object to fade out
 * @param time      time of fade
 * @param delay     delay to start the animation
 *)
procedure lv_obj_fade_out(obj: Plv_obj_t; time: UInt32; delay: UInt32); cdecl; external;

procedure lv_obj_set_style_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_min_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_max_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_height(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_min_height(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_max_height(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_length(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_x(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_y(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_align(obj: Plv_obj_t; value: lv_align_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_height(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_translate_x(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_translate_y(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_translate_radial(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_scale_x(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_scale_y(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_rotation(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_pivot_x(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_pivot_y(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_skew_x(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transform_skew_y(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_top(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_bottom(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_left(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_right(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_row(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_column(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_pad_radial(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_margin_top(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_margin_bottom(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_margin_left(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_margin_right(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_grad_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_grad_dir(obj: Plv_obj_t; value: lv_grad_dir_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_main_stop(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_grad_stop(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_main_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_grad_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_grad(obj: Plv_obj_t; const value: Plv_grad_dsc_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_image_src(obj: Plv_obj_t; const value: Pointer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_image_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_image_recolor(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_image_recolor_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bg_image_tiled(obj: Plv_obj_t; value: Integer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_border_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_border_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_border_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_border_side(obj: Plv_obj_t; value: lv_border_side_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_border_post(obj: Plv_obj_t; value: Integer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_outline_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_outline_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_outline_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_outline_pad(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_shadow_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_shadow_offset_x(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_shadow_offset_y(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_shadow_spread(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_shadow_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_shadow_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_image_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_image_recolor(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_image_recolor_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_image_colorkey(obj: Plv_obj_t; const value: Plv_image_colorkey_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_line_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_line_dash_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_line_dash_gap(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_line_rounded(obj: Plv_obj_t; value: Integer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_line_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_line_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_arc_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_arc_rounded(obj: Plv_obj_t; value: Integer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_arc_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_arc_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_arc_image_src(obj: Plv_obj_t; const value: Pointer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_font(obj: Plv_obj_t; const value: Plv_font_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_letter_space(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_line_space(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_decor(obj: Plv_obj_t; value: lv_text_decor_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_align(obj: Plv_obj_t; value: lv_text_align_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_outline_stroke_color(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_outline_stroke_width(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_text_outline_stroke_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_radius(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_radial_offset(obj: Plv_obj_t; value: Int32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_clip_corner(obj: Plv_obj_t; value: Integer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_opa_layered(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_color_filter_dsc(obj: Plv_obj_t; const value: Plv_color_filter_dsc_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_color_filter_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_recolor(obj: Plv_obj_t; value: lv_color_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_recolor_opa(obj: Plv_obj_t; value: lv_opa_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_anim(obj: Plv_obj_t; const value: Plv_anim_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_anim_duration(obj: Plv_obj_t; value: UInt32; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_transition(obj: Plv_obj_t; const value: Plv_style_transition_dsc_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_blend_mode(obj: Plv_obj_t; value: lv_blend_mode_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_layout(obj: Plv_obj_t; value: Integer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_base_dir(obj: Plv_obj_t; value: lv_base_dir_t; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_bitmap_mask_src(obj: Plv_obj_t; const value: Pointer; selector: lv_style_selector_t); cdecl; external;

procedure lv_obj_set_style_rotary_sensitivity(obj: Plv_obj_t; value: UInt32; selector: lv_style_selector_t); cdecl; external;

function lv_obj_calculate_style_text_align(const obj: Plv_obj_t; part: lv_part_t; const txt: AnsiString): lv_text_align_t; cdecl; external;

(**
 * Get the `opa` style property from all parents and multiply and `>> 8` them.
 * @param obj       the object whose opacity should be get
 * @param part      the part whose opacity should be get. Non-MAIN parts will consider the `opa` of the MAIN part too
 * @return          the final opacity considering the parents' opacity too
 *)
function lv_obj_get_style_opa_recursive(const obj: Plv_obj_t; part: lv_part_t): lv_opa_t; cdecl; external;

(**
 * Apply recolor effect to the input color based on the object's style properties.
 * @param obj       the target object containing recolor style properties
 * @param part      the part to retrieve recolor styles.
 * @param color     the original color to be modified
 * @return          the blended color after applying recolor and opacity
 *)
function lv_obj_style_apply_recolor(const obj: Plv_obj_t; part: lv_part_t; color: lv_color32_t): lv_color32_t; cdecl; external;

(**
 * Get the `recolor` style property from all parents and blend them recursively.
 * @param obj       the object whose recolor value should be retrieved
 * @param part      the target part to check. Non-MAIN parts will also consider
 *                  the `recolor` value from the MAIN part during calculation
 * @return          the final blended recolor value combining all parent's recolor values
 *)
function lv_obj_get_style_recolor_recursive(const obj: Plv_obj_t; part: lv_part_t): lv_color32_t; cdecl;  external;

(**
 * Initialize a rectangle draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_rect_dsc_init(dsc: Plv_draw_rect_dsc_t); cdecl; external;

(**
 * Initialize a fill draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_fill_dsc_init(dsc: Plv_draw_fill_dsc_t); cdecl; external;

(**
 * Try to get a fill draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_FILL
 *)
function lv_draw_task_get_fill_dsc(task: Plv_draw_task_t): Plv_draw_fill_dsc_t; cdecl; external;

(**
 * Fill an area
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor variable
 * @param coords        the coordinates of the rectangle
 *)
procedure lv_draw_fill(layer: Plv_layer_t; const dsc: Plv_draw_fill_dsc_t; const coords: Plv_area_t); cdecl; external;

(**
 * Initialize a border draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_border_dsc_init(dsc: Plv_draw_border_dsc_t); cdecl; external;

(**
 * Try to get a border draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_BORDER
 *)
function lv_draw_task_get_border_dsc(task: Plv_draw_task_t): Plv_draw_border_dsc_t; cdecl; external;

(**
 * Draw a border
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor variable
 * @param coords        the coordinates of the rectangle
 *)
procedure lv_draw_border(layer: Plv_layer_t; const dsc: Plv_draw_border_dsc_t; const coords: Plv_area_t); cdecl; external;

(**
 * Initialize a box shadow draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_box_shadow_dsc_init(dsc: Plv_draw_box_shadow_dsc_t); cdecl; external;

(**
 * Try to get a box shadow draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_BOX_SHADOW
 *)
function lv_draw_task_get_box_shadow_dsc(task: Plv_draw_task_t): Plv_draw_box_shadow_dsc_t; cdecl; external;

(**
 * Draw a box shadow
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor variable
 * @param coords        the coordinates of the rectangle
 *)
procedure lv_draw_box_shadow(layer: Plv_layer_t; const dsc: Plv_draw_box_shadow_dsc_t; const coords: Plv_area_t); cdecl; external;

(**
 * The rectangle is a wrapper for fill, border, bg. image and box shadow.
 * Internally fill, border, image and box shadow draw tasks will be created.
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor variable
 * @param coords        the coordinates of the rectangle
 *)
procedure lv_draw_rect(layer: Plv_layer_t; const dsc: Plv_draw_rect_dsc_t; const coords: Plv_area_t); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_draw_letter_dsc_init(dsc: Plv_draw_letter_dsc_t); cdecl; external;

(**
 * Initialize a label draw descriptor
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_label_dsc_init(dsc: Plv_draw_label_dsc_t); cdecl; external;

(**
 * Try to get a label draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_LABEL
 *)
function lv_draw_task_get_label_dsc(task: Plv_draw_task_t): Plv_draw_label_dsc_t; cdecl; external;

(**
 * Initialize a glyph draw descriptor.
 * Used internally.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_glyph_dsc_init(dsc: Plv_draw_glyph_dsc_t); cdecl; external;

(**
 * Create a draw task to render a text
 * @param layer         pointer to a layer
 * @param dsc           pointer to draw descriptor
 * @param coords        coordinates of the character
 *)
procedure lv_draw_label(layer: Plv_layer_t; const dsc: Plv_draw_label_dsc_t; const coords: Plv_area_t); cdecl; external;

(**
 * Create a draw task to render a single character
 * @param layer          pointer to a layer
 * @param dsc            pointer to draw descriptor
 * @param point          position of the label
 * @param unicode_letter the letter to draw
 *)
procedure lv_draw_character(layer: Plv_layer_t; dsc: Plv_draw_label_dsc_t; const point: Plv_point_t; unicode_letter: UInt32); cdecl; external;

(**
 * Draw a single letter
 * @param layer          pointer to a layer
 * @param dsc            pointer to draw descriptor
 * @param point          position of the label
 *)
procedure lv_draw_letter(layer: Plv_layer_t; dsc: Plv_draw_letter_dsc_t; const point: Plv_point_t); cdecl; external;

(**
 * Should be used during rendering the characters to get the position and other
 * parameters of the characters
 * @param t             pointer to a draw task
 * @param dsc           pointer to draw descriptor
 * @param coords        coordinates of the label
 * @param cb            a callback to call to draw each glyphs one by one
 *)
procedure lv_draw_label_iterate_characters(t: Plv_draw_task_t; const dsc: Plv_draw_label_dsc_t; const coords: Plv_area_t; cb: Pointer); cdecl; external;

(**
 * @brief Draw a single letter using the provided draw unit, glyph descriptor, position, font, and callback.
 *
 * This function is responsible for rendering a single character from a text string,
 * applying the necessary styling described by the glyph descriptor (`dsc`). It handles
 * the retrieval of the glyph's description, checks its visibility within the clipping area,
 * and invokes the callback (`cb`) to render the glyph at the specified position (`pos`)
 * using the given font (`font`).
 *
 * @param t             Pointer to the drawing task.
 * @param dsc           Pointer to the descriptor containing styling for the glyph to be drawn.
 * @param pos           Pointer to the point coordinates where the letter should be drawn.
 * @param font          Pointer to the font containing the glyph.
 * @param letter        The Unicode code point of the letter to be drawn.
 * @param cb            Callback function to execute the actual rendering of the glyph.
 *)
procedure lv_draw_unit_draw_letter(t: Plv_draw_task_t; dsc: Plv_draw_glyph_dsc_t; const pos: Plv_point_t; const font: Plv_font_t; letter: UInt32; cb: Pointer); cdecl; external;


(**
 * Initialize an image draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_image_dsc_init(dsc: Plv_draw_image_dsc_t); cdecl; external;

(**
 * Try to get an image draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_IMAGE
 *)
function lv_draw_task_get_image_dsc(task: Plv_draw_task_t): Plv_draw_image_dsc_t; cdecl; external;

(**
 * Create an image draw task
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor
 * @param coords        the coordinates of the image
 * @note                `coords` can be small than the real image area
 *                      (if only a part of the image is rendered)
 *                      or can be larger (in case of tiled images).   .
 *)
procedure lv_draw_image(layer: Plv_layer_t; const dsc: Plv_draw_image_dsc_t; const coords: Plv_area_t); cdecl; external;

(**
 * Create a draw task to blend a layer to another layer
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor. `src` must be set to the layer to blend
 * @param coords        the coordinates of the layer.
 * @note                `coords` can be small than the total widget area from which the layer is created
 *                      (if only a part of the widget was rendered to a layer)
 *)
procedure lv_draw_layer(layer: Plv_layer_t; const dsc: Plv_draw_image_dsc_t; const coords: Plv_area_t); cdecl; external;

(**
 * Get the type of an image source
 * @param src pointer to an image source:
 *  - pointer to an 'lv_image_t' variable (image stored internally and compiled into the code)
 *  - a path to a file (e.g. "S:/folder/image.bin")
 *  - or a symbol (e.g. LV_SYMBOL_CLOSE)
 * @return type of the image source LV_IMAGE_SRC_VARIABLE/FILE/SYMBOL/UNKNOWN
 *)
function lv_image_src_get_type(const src: Pointer): lv_image_src_t; cdecl; external;

(**
 * Initialize a line draw descriptor
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_line_dsc_init(dsc: Plv_draw_line_dsc_t); cdecl; external;

(**
 * Try to get a line draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_LINE
 *)
function lv_draw_task_get_line_dsc(task: Plv_draw_task_t): Plv_draw_line_dsc_t; cdecl; external;

(**
 * Create a line draw task
 * @param layer     pointer to a layer
 * @param dsc       pointer to an initialized `lv_draw_line_dsc_t` variable
 *)
procedure lv_draw_line(layer: Plv_layer_t; const dsc: Plv_draw_line_dsc_t); cdecl; external;

(**
 * Initialize an arc draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_arc_dsc_init(dsc: Plv_draw_arc_dsc_t); cdecl; external;

(**
 * Try to get an arc draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_ARC
 *)
function lv_draw_task_get_arc_dsc(task: Plv_draw_task_t): Plv_draw_arc_dsc_t; cdecl; external;

(**
 * Create an arc draw task.
 * @param layer         pointer to a layer
 * @param dsc           pointer to an initialized draw descriptor variable
 *)
procedure lv_draw_arc(layer: Plv_layer_t; const dsc: Plv_draw_arc_dsc_t); cdecl; external;

(**
 * Get an area the should be invalidated when the arcs angle changed between start_angle and end_ange
 * @param x             the x coordinate of the center of the arc
 * @param y             the y coordinate of the center of the arc
 * @param radius        the radius of the arc
 * @param start_angle   the start angle of the arc (0 deg on the bottom, 90 deg on the right)
 * @param end_angle     the end angle of the arc
 * @param w             width of the arc
 * @param rounded       true: the arc is rounded
 * @param area          store the area to invalidate here
 *)
procedure lv_draw_arc_get_area(x: Int32; y: Int32; radius: Integer; start_angle: lv_value_precise_t; end_angle: lv_value_precise_t; w: Int32; rounded: Integer; area: Plv_area_t); cdecl; external;

(**
 * Initialize a triangle draw descriptor
 * @param draw_dsc  pointer to a draw descriptor
 *)
procedure lv_draw_triangle_dsc_init(draw_dsc: Plv_draw_triangle_dsc_t); cdecl; external;

(**
 * Try to get a triangle draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_TRIANGLE
 *)
function lv_draw_task_get_triangle_dsc(task: Plv_draw_task_t): Plv_draw_triangle_dsc_t; cdecl; external;

(**
 * Create a triangle draw task
 * @param layer     pointer to a layer
 * @param draw_dsc  pointer to an initialized `lv_draw_triangle_dsc_t` object
 *)
procedure lv_draw_triangle(layer: Plv_layer_t; const draw_dsc: Plv_draw_triangle_dsc_t); cdecl; external;

(**
 * Initialize a rectangle draw descriptor from an object's styles in its current state
 * @param obj       pointer to an object
 * @param part      part of the object, e.g. `LV_PART_MAIN`, `LV_PART_SCROLLBAR`, `LV_PART_KNOB`, etc
 * @param draw_dsc  the descriptor to initialize.
 *                  If an `..._opa` field is set to `LV_OPA_TRANSP` the related properties won't be initialized.
 *                  Should be initialized with `lv_draw_rect_dsc_init(draw_dsc)`.
 * @note Only the relevant fields will be set.
 *       E.g. if `border width == 0` the other border properties won't be evaluated.
 *)
procedure lv_obj_init_draw_rect_dsc(obj: Plv_obj_t; part: lv_part_t; draw_dsc: Plv_draw_rect_dsc_t); cdecl; external;

(**
 * Initialize a label draw descriptor from an object's styles in its current state
 * @param obj       pointer to an object
 * @param part      part of the object, e.g. `LV_PART_MAIN`, `LV_PART_SCROLLBAR`, `LV_PART_KNOB`, etc
 * @param draw_dsc  the descriptor to initialize.
 *                  If the `opa` field is set to or the property is equal to `LV_OPA_TRANSP` the rest won't be initialized.
 *                  Should be initialized with `lv_draw_label_dsc_init(draw_dsc)`.
 *)
procedure lv_obj_init_draw_label_dsc(obj: Plv_obj_t; part: lv_part_t; draw_dsc: Plv_draw_label_dsc_t); cdecl; external;

(**
 * Initialize an image draw descriptor from an object's styles in its current state
 * @param obj       pointer to an object
 * @param part      part of the object, e.g. `LV_PART_MAIN`, `LV_PART_SCROLLBAR`, `LV_PART_KNOB`, etc
 * @param draw_dsc  the descriptor to initialize.
 *                  Should be initialized with `lv_draw_image_dsc_init(draw_dsc)`.
 *)
procedure lv_obj_init_draw_image_dsc(obj: Plv_obj_t; part: lv_part_t; draw_dsc: Plv_draw_image_dsc_t); cdecl; external;

(**
 * Initialize a line draw descriptor from an object's styles in its current state
 * @param obj pointer to an object
 * @param part      part of the object, e.g. `LV_PART_MAIN`, `LV_PART_SCROLLBAR`, `LV_PART_KNOB`, etc
 * @param draw_dsc  the descriptor to initialize.
 *                  Should be initialized with `lv_draw_line_dsc_init(draw_dsc)`.
 *)
procedure lv_obj_init_draw_line_dsc(obj: Plv_obj_t; part: lv_part_t; draw_dsc: Plv_draw_line_dsc_t); cdecl; external;

(**
 * Initialize an arc draw descriptor from an object's styles in its current state
 * @param obj       pointer to an object
 * @param part      part of the object, e.g. `LV_PART_MAIN`, `LV_PART_SCROLLBAR`, `LV_PART_KNOB`, etc
 * @param draw_dsc  the descriptor to initialize.
 *                  Should be initialized with `lv_draw_arc_dsc_init(draw_dsc)`.
 *)
procedure lv_obj_init_draw_arc_dsc(obj: Plv_obj_t; part: lv_part_t; draw_dsc: Plv_draw_arc_dsc_t); cdecl; external;

(**
 * Get the required extra size (around the object's part) to draw shadow, outline, value etc.
 * @param obj       pointer to an object
 * @param part      part of the object
 * @return          the extra size required around the object
 *)
function lv_obj_calculate_ext_draw_size(obj: Plv_obj_t; part: lv_part_t): Integer; cdecl; external;

(**
 * Send a 'LV_EVENT_REFR_EXT_DRAW_SIZE' Call the ancestor's event handler to the object to refresh the value of the extended draw size.
 * The result will be saved in `obj`.
 * @param obj       pointer to an object
 *)
procedure lv_obj_refresh_ext_draw_size(obj: Plv_obj_t); cdecl; external;

(**
 * Create an object form a class descriptor
 * @param class_p   pointer to a class
 * @param parent    pointer to an object where the new object should be created
 * @return          pointer to the created object
 *)
function lv_obj_class_create_obj(const class_p: Plv_obj_class_t; parent: Plv_obj_t): Plv_obj_t; cdecl; external;

procedure lv_obj_class_init_obj(obj: Plv_obj_t); cdecl; external;

function lv_obj_is_editable(obj: Plv_obj_t): Boolean; cdecl; external;

function lv_obj_is_group_def(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Create new Widget group.
 * @return          pointer to the new Widget group
 *)
function lv_group_create(): Plv_group_t; cdecl; external;

(**
 * Delete group object.
 * @param group     pointer to a group
 *)
procedure lv_group_delete(group: Plv_group_t); cdecl; external;

(**
 * Set default group. New Widgets will be added to this group if it's enabled in
 * their class with `add_to_def_group = true`.
 * @param group     pointer to a group (can be `NULL`)
 *)
procedure lv_group_set_default(group: Plv_group_t); cdecl; external;

(**
 * Get default group.
 * @return          pointer to the default group
 *)
function lv_group_get_default(): Plv_group_t; cdecl; external;

(**
 * Add an Widget to group.
 * @param group     pointer to a group
 * @param obj       pointer to a Widget to add
 *)
procedure lv_group_add_obj(group: Plv_group_t; obj: Plv_obj_t); cdecl; external;

(**
 * Swap 2 Widgets in group.  Widgets must be in the same group.
 * @param obj1  pointer to a Widget
 * @param obj2  pointer to another Widget
 *)
procedure lv_group_swap_obj(obj1: Plv_obj_t; obj2: Plv_obj_t); cdecl; external;

(**
 * Remove a Widget from its group.
 * @param obj       pointer to Widget to remove
 *)
procedure lv_group_remove_obj(obj: Plv_obj_t); cdecl; external;

(**
 * Remove all Widgets from a group.
 * @param group     pointer to a group
 *)
procedure lv_group_remove_all_objs(group: Plv_group_t); cdecl; external;

(**
 * Focus on a Widget (defocus the current).
 * @param obj       pointer to Widget to focus on
 *)
procedure lv_group_focus_obj(obj: Plv_obj_t); cdecl; external;

(**
 * Focus on next Widget in a group (defocus the current).
 * @param group     pointer to a group
 *)
procedure lv_group_focus_next(group: Plv_group_t); cdecl; external;

(**
 * Focus on previous Widget in a group (defocus the current).
 * @param group     pointer to a group
 *)
procedure lv_group_focus_prev(group: Plv_group_t); cdecl; external;

(**
 * Do not allow changing focus from current Widget.
 * @param group     pointer to a group
 * @param en        true: freeze, false: release freezing (normal mode)
 *)
procedure lv_group_focus_freeze(group: Plv_group_t; en: Integer); cdecl; external;

(**
 * Send a control character to Widget that has focus in a group.
 * @param group     pointer to a group
 * @param c         a character (use LV_KEY_.. to navigate)
 * @return          result of Widget with focus in group.
 *)
function lv_group_send_data(group: Plv_group_t; c: UInt32): lv_result_t; cdecl; external;

(**
 * Set a function for a group which will be called when a new Widget has focus.
 * @param group         pointer to a group
 * @param focus_cb      the call back function or NULL if unused
 *)
procedure lv_group_set_focus_cb(group: Plv_group_t; focus_cb: lv_group_focus_cb_t); cdecl; external;

(**
 * Set a function for a group which will be called when a focus edge is reached
 * @param group         pointer to a group
 * @param edge_cb      the call back function or NULL if unused
 *)
procedure lv_group_set_edge_cb(group: Plv_group_t; edge_cb: lv_group_edge_cb_t); cdecl; external;

(**
 * Set whether the next or previous Widget in a group gets focus when Widget that has
 * focus is deleted.
 * @param group         pointer to a group
 * @param policy        new refocus policy enum
 *)
procedure lv_group_set_refocus_policy(group: Plv_group_t; policy: lv_group_refocus_policy_t); cdecl; external;

(**
 * Manually set the current mode (edit or navigate).
 * @param group         pointer to group
 * @param edit          true: edit mode; false: navigate mode
 *)
procedure lv_group_set_editing(group: Plv_group_t; edit: Boolean); cdecl; external;

(**
 * Set whether moving focus to next/previous Widget will allow wrapping from
 * first->last or last->first Widget.
 * @param group         pointer to group
 * @param               en true: wrapping enabled; false: wrapping disabled
 *)
procedure lv_group_set_wrap(group: Plv_group_t; en: Boolean); cdecl; external;

(**
 * Get Widget that has focus, or NULL if there isn't one.
 * @param group         pointer to a group
 * @return              pointer to Widget with focus
 *)
function lv_group_get_focused(const group: Plv_group_t): Plv_obj_t; cdecl; external;

(**
 * Get focus callback function of a group.
 * @param group pointer to a group
 * @return the call back function or NULL if not set
 *)
function lv_group_get_focus_cb(const group: Plv_group_t): lv_group_focus_cb_t; cdecl; external;

(**
 * Get edge callback function of a group.
 * @param group pointer to a group
 * @return the call back function or NULL if not set
 *)
function lv_group_get_edge_cb(const group: Plv_group_t): lv_group_edge_cb_t; cdecl; external;

(**
 * Get current mode (edit or navigate).
 * @param group         pointer to group
 * @return              true: edit mode; false: navigate mode
 *)
function lv_group_get_editing(const group: Plv_group_t): Boolean; cdecl; external;

(**
 * Get whether moving focus to next/previous Widget will allow wrapping from
 * first->last or last->first Widget.
 * @param group         pointer to group
 *)
function lv_group_get_wrap(const group: Plv_group_t): Boolean; cdecl; external;

(**
 * Get number of Widgets in group.
 * @param group         pointer to a group
 * @return              number of Widgets in the group
 *)
function lv_group_get_obj_count(const group: Plv_group_t): LongWord; cdecl; external;

(**
 * Get nth Widget within group.
 * @param group         pointer to a group
 * @param index         index of Widget within the group
 * @return              pointer to Widget
 *)
function lv_group_get_obj_by_index(group: Plv_group_t; index: UInt32): Plv_obj_t; cdecl; external;

(**
 * Get the number of groups.
 * @return              number of groups
 *)
function lv_group_get_count(): Integer; cdecl; external;

(**
 * Get a group by its index.
 * @param index         index of the group
 * @return              pointer to the group
 *)
function lv_group_by_index(index: UInt32): Plv_group_t; cdecl; external;

(**
 * Create an indev
 * @return Pointer to the created indev or NULL when allocation failed
 *)
function lv_indev_create(): Plv_indev_t; cdecl; external;

(**
 * Remove the provided input device. Make sure not to use the provided input device afterwards anymore.
 * @param indev pointer to delete
 *)
procedure lv_indev_delete(indev: Plv_indev_t); cdecl; external;

(**
 * Get the next input device.
 * @param indev pointer to the current input device. NULL to initialize.
 * @return the next input device or NULL if there are no more. Provide the first input device when
 * the parameter is NULL
 *)
function lv_indev_get_next(indev: Plv_indev_t): Plv_indev_t; cdecl; external;

(**
 * Read data from an input device.
 * @param indev pointer to an input device
 *)
procedure lv_indev_read(indev: Plv_indev_t); cdecl; external;

(**
 * Called periodically to read the input devices
 * @param timer pointer to a timer to read
 *)
procedure lv_indev_read_timer_cb(timer: Plv_timer_t); cdecl; external;

(**
 * Enable or disable one or all input devices (default enabled)
 * @param indev pointer to an input device or NULL to enable/disable all of them
 * @param enable true to enable, false to disable
 *)
procedure lv_indev_enable(indev: Plv_indev_t; enable: Boolean); cdecl; external;

(**
 * Get the currently processed input device. Can be used in action functions too.
 * @return pointer to the currently processed input device or NULL if no input device processing
 * right now
 *)
function lv_indev_active(): Plv_indev_t; cdecl; external;

(**
 * Set the type of an input device
 * @param indev pointer to an input device
 * @param indev_type the type of the input device from `lv_indev_type_t` (`LV_INDEV_TYPE_...`)
 *)
procedure lv_indev_set_type(indev: Plv_indev_t; indev_type: lv_indev_type_t); cdecl; external;

(**
 * Set a callback function to read input device data to the indev
 * @param indev pointer to an input device
 * @param read_cb pointer to callback function to read input device data
 *)
procedure lv_indev_set_read_cb(indev: Plv_indev_t; read_cb: lv_indev_read_cb_t); cdecl; external;

(**
 * Set user data to the indev
 * @param indev pointer to an input device
 * @param user_data pointer to user data
 *)
procedure lv_indev_set_user_data(indev: Plv_indev_t; user_data: Pointer); cdecl; external;

(**
 * Set driver data to the indev
 * @param indev pointer to an input device
 * @param driver_data pointer to driver data
 *)
procedure lv_indev_set_driver_data(indev: Plv_indev_t; driver_data: Pointer); cdecl; external;

(**
 * Assign a display to the indev
 * @param indev pointer to an input device
 * @param disp pointer to an display
 *)
procedure lv_indev_set_display(indev: Plv_indev_t; disp: P_lv_display_t); cdecl; external;

(**
 * Set long press time to indev
 * @param  indev            pointer to input device
 * @param  long_press_time  time long press time in ms
 *)
procedure lv_indev_set_long_press_time(indev: Plv_indev_t; long_press_time: Integer); cdecl; external;

(**
 * Set long press repeat time to indev
 * @param  indev            pointer to input device
 * @param  long_press_repeat_time  long press repeat time in ms
 *)
procedure lv_indev_set_long_press_repeat_time(indev: Plv_indev_t; long_press_repeat_time: Integer); cdecl; external;

(**
 * Set scroll limit to the input device
 * @param indev pointer to an input device
 * @param scroll_limit the number of pixels to slide before actually drag the object
 *)
procedure lv_indev_set_scroll_limit(indev: Plv_indev_t; scroll_limit: Integer); cdecl; external;

(**
 * Set scroll throw slow-down to the indev. Greater value means faster slow-down
 * @param indev pointer to an input device
 * @param scroll_throw the slow-down in [%]
 *)
procedure lv_indev_set_scroll_throw(indev: Plv_indev_t; scroll_throw: Integer); cdecl; external;

(**
 * Get the type of an input device
 * @param indev pointer to an input device
 * @return the type of the input device from `lv_hal_indev_type_t` (`LV_INDEV_TYPE_...`)
 *)
function lv_indev_get_type(const indev: Plv_indev_t): lv_indev_type_t; cdecl; external;

(**
 * Get the callback function to read input device data to the indev
 * @param indev pointer to an input device
 * @return Pointer to callback function to read input device data or NULL if indev is NULL
 *)
function lv_indev_get_read_cb(indev: Plv_indev_t): lv_indev_read_cb_t; cdecl; external;

(**
 * Get the indev state
 * @param indev pointer to an input device
 * @return Indev state or LV_INDEV_STATE_RELEASED if indev is NULL
 *)
function lv_indev_get_state(const indev: Plv_indev_t): lv_indev_state_t; cdecl; external;

(**
 * Get the indev assigned group
 * @param indev pointer to an input device
 * @return Pointer to indev assigned group or NULL if indev is NULL
 *)
function lv_indev_get_group(const indev: Plv_indev_t): Plv_group_t; cdecl; external;

(**
 * Get a pointer to the assigned display of the indev
 * @param indev pointer to an input device
 * @return pointer to the assigned display or NULL if indev is NULL
 *)
function lv_indev_get_display(const indev: Plv_indev_t): Plv_display_t; cdecl; external;

(**
 * Get a pointer to the user data of the indev
 * @param indev pointer to an input device
 * @return pointer to the user data or NULL if indev is NULL
 *)
function lv_indev_get_user_data(const indev: Plv_indev_t): Pointer; cdecl; external;

(**
 * Get a pointer to the driver data of the indev
 * @param indev pointer to an input device
 * @return pointer to the driver data or NULL if indev is NULL
 *)
function lv_indev_get_driver_data(const indev: Plv_indev_t): Pointer; cdecl; external;

(**
 * Get whether indev is moved while pressed
 * @param indev pointer to an input device
 * @return true: indev is moved while pressed; false: indev is not moved while pressed
 *)
function lv_indev_get_press_moved(const indev: Plv_indev_t): Boolean; cdecl; external;

(**
 * Reset one or all input devices
 * @param indev pointer to an input device to reset or NULL to reset all of them
 * @param obj pointer to an object which triggers the reset.
 *)
procedure lv_indev_reset(indev: Plv_indev_t; obj: Plv_obj_t); cdecl; external;

(**
 * Touch and key related events are sent to the input device first and to the widget after that.
 * If this functions called in an indev event, the event won't be sent to the widget.
 * @param indev pointer to an input device
 *)
procedure lv_indev_stop_processing(indev: Plv_indev_t); cdecl; external;

(**
 * Reset the long press state of an input device
 * @param indev pointer to an input device
 *)
procedure lv_indev_reset_long_press(indev: Plv_indev_t); cdecl; external;

(**
 * Set a cursor for a pointer input device (for LV_INPUT_TYPE_POINTER and LV_INPUT_TYPE_BUTTON)
 * @param indev pointer to an input device
 * @param cur_obj pointer to an object to be used as cursor
 *)
procedure lv_indev_set_cursor(indev: Plv_indev_t; cur_obj: Plv_obj_t); cdecl; external;

(**
 * Set a destination group for a keypad input device (for LV_INDEV_TYPE_KEYPAD)
 * @param indev pointer to an input device
 * @param group pointer to a group
 *)
procedure lv_indev_set_group(indev: Plv_indev_t; group: Plv_group_t); cdecl; external;

(**
 * Set the an array of points for LV_INDEV_TYPE_BUTTON.
 * These points will be assigned to the buttons to press a specific point on the screen
 * @param indev pointer to an input device
 * @param points array of points
 *)
procedure lv_indev_set_button_points(indev: Plv_indev_t; points: Plv_point_t); cdecl; external;

(**
 * Get the last point of an input device (for LV_INDEV_TYPE_POINTER and LV_INDEV_TYPE_BUTTON)
 * @param indev pointer to an input device
 * @param point pointer to a point to store the result
 *)
procedure lv_indev_get_point(const indev: Plv_indev_t; point: Plv_point_t); cdecl; external;

(**
 * Get the current gesture direct
 * @param indev pointer to an input device
 * @return current gesture direct
 *)
function lv_indev_get_gesture_dir(const indev: Plv_indev_t): lv_dir_t; cdecl; external;

(**
 * Get the last pressed key of an input device (for LV_INDEV_TYPE_KEYPAD)
 * @param indev pointer to an input device
 * @return the last pressed key (0 on error)
 *)
function lv_indev_get_key(const indev: Plv_indev_t): LongWord; cdecl; external;

(**
 * Get the counter for consecutive clicks within a short distance and time.
 * The counter is updated before LV_EVENT_SHORT_CLICKED is fired.
 * @param indev pointer to an input device
 * @return short click streak counter
 *)
function lv_indev_get_short_click_streak(const indev: Plv_indev_t): Byte; cdecl; external;

(**
 * Check the current scroll direction of an input device (for LV_INDEV_TYPE_POINTER and
 * LV_INDEV_TYPE_BUTTON)
 * @param indev pointer to an input device
 * @return LV_DIR_NONE: no scrolling now
 *         LV_DIR_HOR/VER
 *)
function lv_indev_get_scroll_dir(const indev: Plv_indev_t): lv_dir_t; cdecl; external;

(**
 * Get the currently scrolled object (for LV_INDEV_TYPE_POINTER and
 * LV_INDEV_TYPE_BUTTON)
 * @param indev pointer to an input device
 * @return pointer to the currently scrolled object or NULL if no scrolling by this indev
 *)
function lv_indev_get_scroll_obj(const indev: Plv_indev_t): Plv_obj_t; cdecl; external;

(**
 * Get the movement vector of an input device (for LV_INDEV_TYPE_POINTER and
 * LV_INDEV_TYPE_BUTTON)
 * @param indev pointer to an input device
 * @param point pointer to a point to store the types.pointer.vector
 *)
procedure lv_indev_get_vect(const indev: Plv_indev_t; point: Plv_point_t); cdecl; external;

(**
 * Get the cursor object of an input device (for LV_INDEV_TYPE_POINTER only)
 * @param indev pointer to an input device
 * @return pointer to the cursor object
 *)
function lv_indev_get_cursor(indev: Plv_indev_t): Plv_obj_t; cdecl; external;

(**
 * Do nothing until the next release
 * @param indev pointer to an input device
 *)
procedure lv_indev_wait_release(indev: Plv_indev_t); cdecl; external;

(**
 * Gets a pointer to the currently active object in the currently processed input device.
 * @return pointer to currently active object or NULL if no active object
 *)
function lv_indev_get_active_obj(): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to the indev read timer to
 * modify its parameters with `lv_timer_...` functions.
 * @param indev pointer to an input device
 * @return pointer to the indev read refresher timer. (NULL on error)
 *)
function lv_indev_get_read_timer(indev: Plv_indev_t): Plv_timer_t; cdecl; external;

(**
 * Set the input device's event model: event-driven mode or timer mode.
 * @param indev pointer to an input device
 * @param mode the mode of input device
 *)
procedure lv_indev_set_mode(indev: Plv_indev_t; mode: lv_indev_mode_t); cdecl; external;

(**
 * Get the input device's running mode.
 * @param indev pointer to an input device
 * @return the running mode for the specified input device.
 *)
function lv_indev_get_mode(indev: Plv_indev_t): lv_indev_mode_t; cdecl; external;

(**
 * Search the most top, clickable object by a point
 * @param obj pointer to a start object, typically the screen
 * @param point pointer to a point for searching the most top child
 * @return pointer to the found object or NULL if there was no suitable object
 *)
function lv_indev_search_obj(obj: Plv_obj_t; point: Plv_point_t): Plv_obj_t; cdecl; external;

(**
 * Add an event handler to the indev
 * @param indev          pointer to an indev
 * @param event_cb      an event callback
 * @param filter        event code to react or `LV_EVENT_ALL`
 * @param user_data     optional user_data
 *)
procedure lv_indev_add_event_cb(indev: Plv_indev_t; event_cb: lv_event_cb_t; filter: lv_event_code_t; user_data: Pointer); cdecl; external;

(**
 * Get the number of event attached to an indev
 * @param indev          pointer to an indev
 * @return              number of events
 *)
function lv_indev_get_event_count(indev: Plv_indev_t): LongWord; cdecl; external;

(**
 * Get an event descriptor for an event
 * @param indev          pointer to an indev
 * @param index         the index of the event
 * @return              the event descriptor
 *)
function lv_indev_get_event_dsc(indev: Plv_indev_t; index: UInt32): Plv_event_dsc_t; cdecl; external;

(**
 * Remove an event
 * @param indev         pointer to an indev
 * @param index         the index of the event to remove
 * @return              true: and event was removed; false: no event was removed
 *)
function lv_indev_remove_event(indev: Plv_indev_t; index: UInt32): Boolean; cdecl; external;

(**
 * Remove an event_cb with user_data
 * @param indev         pointer to a indev
 * @param event_cb      the event_cb of the event to remove
 * @param user_data     user_data
 * @return              the count of the event removed
 *)
function lv_indev_remove_event_cb_with_user_data(indev: Plv_indev_t; event_cb: lv_event_cb_t; user_data: Pointer): LongWord; cdecl; external;

(**
 * Send an event to an indev
 * @param indev         pointer to an indev
 * @param code          an event code. LV_EVENT_...
 * @param param         optional param
 * @return              LV_RESULT_OK: indev wasn't deleted in the event.
 *)
function lv_indev_send_event(indev: Plv_indev_t; code: lv_event_code_t; param: Pointer): lv_result_t; cdecl; external;

(**
 * Send an event to the object
 * @param obj           pointer to an object
 * @param event_code    the type of the event from `lv_event_t`
 * @param param         arbitrary data depending on the widget type and the event. (Usually `NULL`)
 * @return LV_RESULT_OK: `obj` was not deleted in the event; LV_RESULT_INVALID: `obj` was deleted in the event_code
 *)
function lv_obj_send_event(obj: Plv_obj_t; event_code: lv_event_code_t; param: Pointer): lv_result_t; cdecl; external;

(**
 * Used by the widgets internally to call the ancestor widget types's event handler
 * @param class_p   pointer to the class of the widget (NOT the ancestor class)
 * @param e         pointer to the event descriptor
 * @return          LV_RESULT_OK: the target object was not deleted in the event; LV_RESULT_INVALID: it was deleted in the event_code
 *)
function lv_obj_event_base(const class_p: Plv_obj_class_t; e: Plv_event_t): lv_result_t; cdecl; external;

(**
 * Get the current target of the event. It's the object which event handler being called.
 * If the event is not bubbled it's the same as "original" target.
 * @param e     pointer to the event descriptor
 * @return      the target of the event_code
 *)
function lv_event_get_current_target_obj(e: Plv_event_t): Plv_obj_t; cdecl; external;

(**
 * Get the object originally targeted by the event. It's the same even if the event is bubbled.
 * @param e     pointer to the event descriptor
 * @return      pointer to the original target of the event_code
 *)
function lv_event_get_target_obj(e: Plv_event_t): Plv_obj_t; cdecl; external;

(**
 * Add an event handler function for an object.
 * Used by the user to react on event which happens with the object.
 * An object can have multiple event handler. They will be called in the same order as they were added.
 * @param obj       pointer to an object
 * @param filter    an event code (e.g. `LV_EVENT_CLICKED`) on which the event should be called. `LV_EVENT_ALL` can be used to receive all the events.
 * @param event_cb  the new event function
 * @param           user_data custom data will be available in `event_cb`
 * @return          handler to the event. It can be used in `lv_obj_remove_event_dsc`.
 *)
function lv_obj_add_event_cb(obj: Plv_obj_t; event_cb: lv_event_cb_t; filter: lv_event_code_t; user_data: Pointer): Plv_event_dsc_t; cdecl; external;

function lv_obj_get_event_count(obj: Plv_obj_t): LongWord; cdecl; external;

function lv_obj_get_event_dsc(obj: Plv_obj_t; index: UInt32): Plv_event_dsc_t; cdecl; external;

function lv_obj_remove_event(obj: Plv_obj_t; index: UInt32): Boolean; cdecl; external;

function lv_obj_remove_event_dsc(obj: Plv_obj_t; dsc: Plv_event_dsc_t): Boolean; cdecl; external;

(**
 * Remove an event_cb from an object
 * @param obj           pointer to a obj
 * @param event_cb      the event_cb of the event to remove
 * @return              the count of the event removed
 *)
function lv_obj_remove_event_cb(obj: Plv_obj_t; event_cb: lv_event_cb_t): LongWord; cdecl; external;

(**
 * Remove an event_cb with user_data
 * @param obj           pointer to a obj
 * @param event_cb      the event_cb of the event to remove
 * @param user_data     user_data
 * @return              the count of the event removed
 *)
function lv_obj_remove_event_cb_with_user_data(obj: Plv_obj_t; event_cb: lv_event_cb_t; user_data: Pointer): LongWord; cdecl; external;

(**
 * Get the input device passed as parameter to indev related events.
 * @param e     pointer to an event
 * @return      the indev that triggered the event or NULL if called on a not indev related event
 *)
function lv_event_get_indev(e: Plv_event_t): Plv_indev_t; cdecl; external;

(**
 * Get the draw context which should be the first parameter of the draw functions.
 * Namely: `LV_EVENT_DRAW_MAIN/POST`, `LV_EVENT_DRAW_MAIN/POST_BEGIN`, `LV_EVENT_DRAW_MAIN/POST_END`
 * @param e     pointer to an event
 * @return      pointer to a draw context or NULL if called on an unrelated event
 *)
function lv_event_get_layer(e: Plv_event_t): Plv_layer_t; cdecl; external;

(**
 * Get the old area of the object before its size was changed. Can be used in `LV_EVENT_SIZE_CHANGED`
 * @param e     pointer to an event
 * @return      the old absolute area of the object or NULL if called on an unrelated event
 *)
function lv_event_get_old_size(e: Plv_event_t): Plv_area_t; cdecl; external;

(**
 * Get the key passed as parameter to an event. Can be used in `LV_EVENT_KEY`
 * @param e     pointer to an event
 * @return      the triggering key or NULL if called on an unrelated event
 *)
function lv_event_get_key(e: Plv_event_t): LongWord; cdecl; external;

(**
 * Get the signed rotary encoder diff. passed as parameter to an event. Can be used in `LV_EVENT_ROTARY`
 * @param e     pointer to an event
 * @return      the triggering key or NULL if called on an unrelated event
 *)
function lv_event_get_rotary_diff(e: Plv_event_t): Integer; cdecl; external;

(**
 * Get the animation descriptor of a scrolling. Can be used in `LV_EVENT_SCROLL_BEGIN`
 * @param e     pointer to an event
 * @return      the animation that will scroll the object. (can be modified as required)
 *)
function lv_event_get_scroll_anim(e: Plv_event_t): Plv_anim_t; cdecl; external;

(**
 * Set the new extra draw size. Can be used in `LV_EVENT_REFR_EXT_DRAW_SIZE`
 * @param e     pointer to an event
 * @param size  The new extra draw size
 *)
procedure lv_event_set_ext_draw_size(e: Plv_event_t; size: Int32); cdecl; external;

(**
 * Get a pointer to an `lv_point_t` variable in which the self size should be saved (width in `point->x` and height `point->y`).
 * Can be used in `LV_EVENT_GET_SELF_SIZE`
 * @param e     pointer to an event
 * @return      pointer to `lv_point_t` or NULL if called on an unrelated event
 *)
function lv_event_get_self_size_info(e: Plv_event_t): Plv_point_t; cdecl; external;

(**
 * Get a pointer to an `lv_hit_test_info_t` variable in which the hit test result should be saved. Can be used in `LV_EVENT_HIT_TEST`
 * @param e     pointer to an event
 * @return      pointer to `lv_hit_test_info_t` or NULL if called on an unrelated event
 *)
function lv_event_get_hit_test_info(e: Plv_event_t): Plv_hit_test_info_t; cdecl; external;

(**
 * Get a pointer to an area which should be examined whether the object fully covers it or not.
 * Can be used in `LV_EVENT_HIT_TEST`
 * @param e     pointer to an event
 * @return      an area with absolute coordinates to check
 *)
function lv_event_get_cover_area(e: Plv_event_t): Plv_area_t; cdecl; external;

(**
 * Set the result of cover checking. Can be used in `LV_EVENT_COVER_CHECK`
 * @param e     pointer to an event
 * @param res   an element of ::lv_cover_check_info_t
 *)
procedure lv_event_set_cover_res(e: Plv_event_t; res: lv_cover_res_t); cdecl; external;

(**
 * Get the draw task which was just added.
 * Can be used in `LV_EVENT_DRAW_TASK_ADDED event`
 * @param e     pointer to an event
 * @return      the added draw task
 *)
function lv_event_get_draw_task(e: Plv_event_t): Plv_draw_task_t; cdecl; external;

(**
 * Create a base object (a rectangle)
 * @param parent    pointer to a parent object. If NULL then a screen will be created.
 * @return          pointer to the new object
 *)
function lv_obj_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set one or more flags
 * @param obj   pointer to an object
 * @param f     OR-ed values from `lv_obj_flag_t` to set.
 *)
procedure lv_obj_add_flag(obj: Plv_obj_t; f: lv_obj_flag_t); cdecl; external;

(**
 * Remove one or more flags
 * @param obj   pointer to an object
 * @param f     OR-ed values from `lv_obj_flag_t` to clear.
 *)
procedure lv_obj_remove_flag(obj: Plv_obj_t; f: lv_obj_flag_t); cdecl; external;

(**
 * Set add or remove one or more flags.
 * @param obj   pointer to an object
 * @param f     OR-ed values from `lv_obj_flag_t` to update.
 * @param v     true: add the flags; false: remove the flags
 *)
procedure lv_obj_set_flag(obj: Plv_obj_t; f: lv_obj_flag_t; v: Boolean); cdecl; external;

(**
 * Add one or more states to the object. The other state bits will remain unchanged.
 * If specified in the styles, transition animation will be started from the previous state to the current.
 * @param obj       pointer to an object
 * @param state     the states to add. E.g `LV_STATE_PRESSED | LV_STATE_FOCUSED`
 *)
procedure lv_obj_add_state(obj: Plv_obj_t; state: lv_state_t); cdecl; external;

(**
 * Remove one or more states to the object. The other state bits will remain unchanged.
 * If specified in the styles, transition animation will be started from the previous state to the current.
 * @param obj       pointer to an object
 * @param state     the states to add. E.g `LV_STATE_PRESSED | LV_STATE_FOCUSED`
 *)
procedure lv_obj_remove_state(obj: Plv_obj_t; state: lv_state_t); cdecl; external;

(**
 * Add or remove one or more states to the object. The other state bits will remain unchanged.
 * @param obj       pointer to an object
 * @param state     the states to add. E.g `LV_STATE_PRESSED | LV_STATE_FOCUSED`
 * @param v         true: add the states; false: remove the states
 *)
procedure lv_obj_set_state(obj: Plv_obj_t; state: lv_state_t; v: Integer); cdecl; external;

(**
 * Set the user_data field of the object
 * @param obj   pointer to an object
 * @param user_data   pointer to the new user_data.
 *)
procedure lv_obj_set_user_data(obj: Plv_obj_t; user_data: Pointer); cdecl; external;

(**
 * Check if a given flag or all the given flags are set on an object.
 * @param obj   pointer to an object
 * @param f     the flag(s) to check (OR-ed values can be used)
 * @return      true: all flags are set; false: not all flags are set
 *)
function lv_obj_has_flag(const obj: Plv_obj_t; f: lv_obj_flag_t): Boolean; cdecl; external;

(**
 * Check if a given flag or any of the flags are set on an object.
 * @param obj   pointer to an object
 * @param f     the flag(s) to check (OR-ed values can be used)
 * @return      true: at least one flag is set; false: none of the flags are set
 *)
function lv_obj_has_flag_any(const obj: Plv_obj_t; f: lv_obj_flag_t): Boolean; cdecl; external;

(**
 * Get the state of an object
 * @param obj   pointer to an object
 * @return      the state (OR-ed values from `lv_state_t`)
 *)
function lv_obj_get_state(const obj: Plv_obj_t): lv_state_t; cdecl; external;

(**
 * Check if the object is in a given state or not.
 * @param obj       pointer to an object
 * @param state     a state or combination of states to check
 * @return          true: `obj` is in `state`; false: `obj` is not in `state`
 *)
function lv_obj_has_state(obj: Plv_obj_t; state: lv_state_t): Boolean; cdecl; external;

(**
 * Get the group of the object
 * @param       obj pointer to an object
 * @return      the pointer to group of the object
 *)
function lv_obj_get_group(const obj: Plv_obj_t): Plv_group_t; cdecl; external;

(**
 * Get the user_data field of the object
 * @param obj   pointer to an object
 * @return      the pointer to the user_data of the object
 *)
function lv_obj_get_user_data(obj: Plv_obj_t): Pointer; cdecl; external;

(**
 * Allocate special data for an object if not allocated yet.
 * @param obj   pointer to an object
 *)
procedure lv_obj_allocate_spec_attr(obj: Plv_obj_t); cdecl; external;

(**
 * Check the type of obj.
 * @param obj       pointer to an object
 * @param class_p   a class to check (e.g. `lv_slider_class`)
 * @return          true: `class_p` is the `obj` class.
 *)
function lv_obj_check_type(const obj: Plv_obj_t; const class_p: lv_obj_class_t): Boolean; cdecl; external;

(**
 * Check if any object has a given class (type).
 * It checks the ancestor classes too.
 * @param obj       pointer to an object
 * @param class_p   a class to check (e.g. `lv_slider_class`)
 * @return          true: `obj` has the given class
 *)
function lv_obj_has_class(const obj: Plv_obj_t; const class_p: lv_obj_class_t): Boolean; cdecl; external;

(**
 * Get the class (type) of the object
 * @param obj   pointer to an object
 * @return      the class (type) of the object
 *)
function lv_obj_get_class(const obj: Plv_obj_t): Plv_obj_class_t; cdecl; external;

(**
 * Check if any object is still "alive".
 * @param obj       pointer to an object
 * @return          true: valid
 *)
function lv_obj_is_valid(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Utility to set an object reference to NULL when it gets deleted.
 * The reference should be in a location that will not become invalid
 * during the object's lifetime, i.e. static or allocated.
 * @param obj_ptr   a pointer to a pointer to an object
 *)
procedure lv_obj_null_on_delete(obj_ptr: PPlv_obj_t); cdecl; external;

(**
 * Add an event handler to a widget that will load a screen on a trigger.
 * @param obj           pointer to widget which should load the screen
 * @param trigger       an event code, e.g. `LV_EVENT_CLICKED`
 * @param screen        the screen to load (must be a valid widget)
 * @param anim_type     element of `lv_screen_load_anim_t` the screen load animation
 * @param duration      duration of the animation in milliseconds
 * @param delay         delay before the screen load in milliseconds
 *)
procedure lv_obj_add_screen_load_event(obj: Plv_obj_t; trigger: lv_event_code_t; screen: Plv_obj_t; anim_type: lv_screen_load_anim_t; duration: UInt32; delay: UInt32); cdecl; external;

(**
 * Add an event handler to a widget that will create a screen on a trigger.
 * The created screen will be deleted when it's unloaded
 * @param obj               pointer to widget which should load the screen
 * @param trigger           an event code, e.g. `LV_EVENT_CLICKED`
 * @param screen_create_cb  a callback to create the screen, e.g. `lv_obj_t * myscreen_create(void)`
 * @param anim_type         element of `lv_screen_load_anim_t` the screen load animation
 * @param duration          duration of the animation in milliseconds
 * @param delay             delay before the screen load in milliseconds
 *)
procedure lv_obj_add_screen_create_event(obj: Plv_obj_t; trigger: lv_event_code_t; screen_create_cb: lv_screen_create_cb_t; anim_type: lv_screen_load_anim_t; duration: UInt32; delay: UInt32); cdecl; external;

(**
 * Play a timeline animation on a trigger
 * @param obj               pointer to widget which should trigger playing the animation
 * @param trigger           an event code, e.g. `LV_EVENT_CLICKED`
 * @param at                pointer to an animation timeline
 * @param delay             wait time before starting the animation
 * @param reverse           true: play in reverse
 *)
procedure lv_obj_add_play_timeline_event(obj: Plv_obj_t; trigger: lv_event_code_t; at: Plv_anim_timeline_t; delay: UInt32; reverse: Integer); cdecl; external;

function lv_tlsf_create(mem: Pointer): lv_tlsf_t; cdecl; external;

function lv_tlsf_create_with_pool(mem: Pointer; bytes: NativeUInt): lv_tlsf_t; cdecl; external;

procedure lv_tlsf_destroy(tlsf: lv_tlsf_t); cdecl; external;

function lv_tlsf_get_pool(tlsf: lv_tlsf_t): lv_pool_t; cdecl; external;

function lv_tlsf_add_pool(tlsf: lv_tlsf_t; mem: Pointer; bytes: NativeUInt): lv_pool_t; cdecl; external;

procedure lv_tlsf_remove_pool(tlsf: lv_tlsf_t; pool: lv_pool_t); cdecl; external;

function lv_tlsf_malloc(tlsf: lv_tlsf_t; bytes: NativeUInt): Pointer; cdecl; external;

function lv_tlsf_memalign(tlsf: lv_tlsf_t; align: NativeUInt; bytes: NativeUInt): Pointer; cdecl; external;

function lv_tlsf_realloc(tlsf: lv_tlsf_t; ptr: Pointer; size: NativeUInt): Pointer; cdecl; external;

function lv_tlsf_free(tlsf: lv_tlsf_t; const ptr: Pointer): NativeUInt; cdecl; external;

function lv_tlsf_block_size(ptr: Pointer): NativeUInt; cdecl; external;

function lv_tlsf_size(): NativeUInt; cdecl; external;

function lv_tlsf_align_size(): NativeUInt; cdecl; external;

function lv_tlsf_block_size_min(): NativeUInt; cdecl; external;

function lv_tlsf_block_size_max(): NativeUInt; cdecl; external;

function lv_tlsf_pool_overhead(): NativeUInt; cdecl; external;

function lv_tlsf_alloc_overhead(): NativeUInt; cdecl; external;

procedure lv_tlsf_walk_pool(pool: lv_pool_t; walker: lv_tlsf_walker; user: Pointer); cdecl; external;

function lv_tlsf_check(tlsf: lv_tlsf_t): Integer; cdecl; external;

function lv_tlsf_check_pool(pool: lv_pool_t): Integer; cdecl; external;

(**
 * Init the lv_timer module
 *)
procedure lv_timer_core_init(); cdecl; external;

(**
 * Deinit the lv_timer module
 *)
procedure lv_timer_core_deinit(); cdecl; external;

(**
 * Init the animation module
 *)
procedure lv_anim_core_init(); cdecl; external;

(**
 * Deinit the animation module
 *)
procedure lv_anim_core_deinit(); cdecl; external;

procedure lv_anim_enable_vsync_mode(enable: Boolean); cdecl; external;

(**
 * Called internally to initialize the draw_buf_handlers in lv_global
 *)
procedure lv_draw_buf_init_handlers(); cdecl; external;

(**
 * Get the size of a cache entry.
 * @param node_size     The size of the node in the cache.
 * @return              The size of the cache entry.
 *)
function lv_cache_entry_get_size(const node_size: LongWord): LongWord; cdecl; external;

(**
 * Get the reference count of a cache entry.
 * @param entry        The cache entry to get the reference count of.
 * @return             The reference count of the cache entry.
 *)
function lv_cache_entry_get_ref(entry: Plv_cache_entry_t): Integer; cdecl; external;

(**
 * Get the node size of a cache entry. Which is the same size with lv_cache_entry_get_size()'s node_size parameter.
 * @param entry        The cache entry to get the node size of.
 * @return             The node size of the cache entry.
 *)
function lv_cache_entry_get_node_size(entry: Plv_cache_entry_t): LongWord; cdecl; external;

(**
 * Check if a cache entry is invalid.
 * @param entry        The cache entry to check.
 * @return             True: the cache entry is invalid. False: the cache entry is valid.
 *)
function lv_cache_entry_is_invalid(entry: Plv_cache_entry_t): Boolean; cdecl; external;

(**
 * Get the data of a cache entry.
 * @param entry        The cache entry to get the data of.
 * @return             The pointer to the data of the cache entry.
 *)
function lv_cache_entry_get_data(entry: Plv_cache_entry_t): Pointer; cdecl; external;

(**
 * Get the cache instance of a cache entry.
 * @param entry        The cache entry to get the cache instance of.
 * @return             The pointer to the cache instance of the cache entry.
 *)
function lv_cache_entry_get_cache(const entry: Plv_cache_entry_t): Plv_cache_t; cdecl; external;

(**
 * Get the cache entry of a data. The data should be allocated by the cache instance.
 * @param data         The data to get the cache entry of.
 * @param node_size    The size of the node in the cache.
 * @return             The pointer to the cache entry of the data.
 *)
function lv_cache_entry_get_entry(data: Pointer; node_size: UInt32): Plv_cache_entry_t; cdecl; external;

(**
 * Allocate a cache entry.
 * @param node_size    The size of the node in the cache.
 * @param cache        The cache instance to allocate the cache entry from.
 * @return             The pointer to the allocated cache entry.
 *)
function lv_cache_entry_alloc(node_size: UInt32; const cache: Plv_cache_t): Plv_cache_entry_t; cdecl; external;

(**
 * Initialize a cache entry.
 * @param entry        The cache entry to initialize.
 * @param cache        The cache instance to allocate the cache entry from.
 * @param node_size    The size of the node in the cache.
 *)
procedure lv_cache_entry_init(entry: Plv_cache_entry_t; const cache: Plv_cache_t; node_size: UInt32); cdecl; external;

(**
 * Deallocate a cache entry. And the data of the cache entry will be freed.
 * @param entry        The cache entry to deallocate.
 *)
procedure lv_cache_entry_delete(entry: Plv_cache_entry_t); cdecl; external;

(**
 * Initialize image header cache.
 * @param  count initial size of the cache in count of image headers.
 * @return LV_RESULT_OK: initialization succeeded, LV_RESULT_INVALID: failed.
 *)
function lv_image_header_cache_init(count: UInt32): lv_result_t; cdecl; external;

(**
 * Resize image header cache.
 * If set to 0, the cache is disabled.
 * @param count  new max count of cached image headers.
 * @param evict_now true: evict the image headers should be removed by the eviction policy, false: wait for the next cache cleanup.
 *)
procedure lv_image_header_cache_resize(count: UInt32; evict_now: boolean); cdecl; external;

(**
 * Invalidate image header cache. Use NULL to invalidate all image headers.
 * It's also automatically called when an image is invalidated.
 * @param src pointer to an image source.
 *)
procedure lv_image_header_cache_drop(const src: Pointer); cdecl; external;

(**
 * Return true if the image header cache is enabled.
 * @return true: enabled, false: disabled.
 *)
function lv_image_header_cache_is_enabled(): Boolean; cdecl; external;

(**
 * Create an iterator to iterate over the image header cache.
 * @return an iterator to iterate over the image header cache.
 *)
function lv_image_header_cache_iter_create(): Plv_iter_t; cdecl; external;

(**
 * Dump the content of the image header cache in a human-readable format with cache order.
 *)
procedure lv_image_header_cache_dump(); cdecl; external;

(**
 * Initialize image cache.
 * @param  size size of the cache in bytes.
 * @return LV_RESULT_OK: initialization succeeded, LV_RESULT_INVALID: failed.
 *)
function lv_image_cache_init(size: UInt32): lv_result_t; cdecl; external;

(**
 * Resize image cache.
 * If set to 0, the cache will be disabled.
 * @param new_size  new size of the cache in bytes.
 * @param evict_now true: evict the images should be removed by the eviction policy, false: wait for the next cache cleanup.
 *)
procedure lv_image_cache_resize(new_size: UInt32; evict_now: boolean); cdecl; external;

(**
 * Invalidate image cache. Use NULL to invalidate all images.
 * @param src pointer to an image source.
 *)
procedure lv_image_cache_drop(const src: Pointer); cdecl; external;

(**
 * Return true if the image cache is enabled.
 * @return true: enabled, false: disabled.
 *)
function lv_image_cache_is_enabled(): Boolean; cdecl; external;

(**
 * Create an iterator to iterate over the image cache.
 * @return an iterator to iterate over the image cache.
 *)
function lv_image_cache_iter_create(): Plv_iter_t; cdecl; external;

(**
 * Dump the content of the image cache in a human-readable format with cache order.
 *)
procedure lv_image_cache_dump(); cdecl; external;

(**
 * Create a cache object with the given parameters.
 * @param cache_class   The class of the cache. Currently only support one two builtin classes:
 *                        - lv_cache_class_lru_rb_count for LRU-based cache with count-based eviction policy.
 *                        - lv_cache_class_lru_rb_size for LRU-based cache with size-based eviction policy.
 * @param node_size     The node size is the size of the data stored in the cache..
 * @param max_size      The max size is the maximum amount of memory or count that the cache can hold.
 *                        - lv_cache_class_lru_rb_count: max_size is the maximum count of nodes in the cache.
 *                        - lv_cache_class_lru_rb_size: max_size is the maximum size of the cache in bytes.
 * @param ops           A set of operations that can be performed on the cache. See lv_cache_ops_t for details.
 * @return              Returns a pointer to the created cache object on success, `NULL` on error.
 *)
function lv_cache_create(const cache_class: Plv_cache_class_t; node_size: NativeUInt; max_size: NativeUInt; ops: lv_cache_ops_t): Plv_cache_t; cdecl; external;

(**
 * Destroy a cache object.
 * @param cache         The cache object pointer to destroy.
 * @param user_data     A user data pointer that will be passed to the free callback.
 *)
procedure lv_cache_destroy(cache: Plv_cache_t; user_data: Pointer); cdecl; external;

(**
 * Acquire a cache entry with the given key. If entry not in cache, it will return `NULL` (not found).
 * If the entry is found, it's priority will be changed by the cache's policy. And the `lv_cache_entry_t::ref_cnt` will be incremented.
 * @param cache         The cache object pointer to acquire the entry.
 * @param key           The key of the entry to acquire.
 * @param user_data     A user data pointer that will be passed to the create callback.
 * @return              Returns a pointer to the acquired cache entry on success with `lv_cache_entry_t::ref_cnt` incremented, `NULL` on error.
 *)
function lv_cache_acquire(cache: Plv_cache_t; const key: Pointer; user_data: Pointer): Plv_cache_entry_t; cdecl; external;

(**
 * Acquire a cache entry with the given key. If the entry is not in the cache, it will create a new entry with the given key.
 * If the entry is found, it's priority will be changed by the cache's policy. And the `lv_cache_entry_t::ref_cnt` will be incremented.
 * If you want to use this API to simplify the code, you should provide a `lv_cache_ops_t::create_cb` that creates a new entry with the given key.
 * This API is a combination of lv_cache_acquire() and lv_cache_add(). The effect is the same as calling lv_cache_acquire() and lv_cache_add() separately.
 * And the internal impact on cache is also consistent with these two APIs.
 * @param cache         The cache object pointer to acquire the entry.
 * @param key           The key of the entry to acquire or create.
 * @param user_data     A user data pointer that will be passed to the create callback.
 * @return              Returns a pointer to the acquired or created cache entry on success with `lv_cache_entry_t::ref_cnt` incremented, `NULL` on error.
 *)
function lv_cache_acquire_or_create(cache: Plv_cache_t; const key: Pointer; user_data: Pointer): Plv_cache_entry_t; cdecl; external;

(**
 * Add a new cache entry with the given key and data. If the cache is full, the cache's policy will be used to evict an entry.
 * @param cache         The cache object pointer to add the entry.
 * @param key           The key of the entry to add.
 * @param user_data     A user data pointer that will be passed to the create callback.
 * @return              Returns a pointer to the added cache entry on success with `lv_cache_entry_t::ref_cnt` incremented, `NULL` on error.
 *)
function lv_cache_add(cache: Plv_cache_t; const key: Pointer; user_data: Pointer): Plv_cache_entry_t; cdecl; external;

(**
 * Release a cache entry. The `lv_cache_entry_t::ref_cnt` will be decremented. If the `lv_cache_entry_t::ref_cnt` is zero, it will issue an error.
 * If the entry passed to this function is the last reference to the data and the entry is marked as invalid, the cache's policy will be used to evict the entry.
 * @param cache         The cache object pointer to release the entry.
 * @param entry         The cache entry pointer to release.
 * @param user_data     A user data pointer that will be passed to the free callback.
 *)
procedure lv_cache_release(cache: Plv_cache_t; entry: Plv_cache_entry_t; user_data: Pointer); cdecl; external;

(**
 * Reserve a certain amount of memory/count in the cache. This function is useful when you want to reserve a certain amount of memory/count in advance,
 * for example, when you know that you will need it later.
 * When the current cache size is max than the reserved size, the function will evict entries until the reserved size is reached.
 * @param cache         The cache object pointer to reserve.
 * @param reserved_size The amount of memory/count to reserve.
 * @param user_data     A user data pointer that will be passed to the free callback.
 *)
procedure lv_cache_reserve(cache: Plv_cache_t; reserved_size: UInt32; user_data: Pointer); cdecl; external;

(**
 * Drop a cache entry with the given key. If the entry is not in the cache, nothing will happen to it.
 * If the entry is found, it will be removed from the cache and its data will be freed when the last reference to it is released.
 * @note The data will not be freed immediately but when the last reference to it is released. But this entry will not be found by lv_cache_acquire().
 *       If you want cache a same key again, you should use lv_cache_add() or lv_cache_acquire_or_create().
 * @param cache         The cache object pointer to drop the entry.
 * @param key           The key of the entry to drop.
 * @param user_data     A user data pointer that will be passed to the free callback.
 *)
procedure lv_cache_drop(cache: Plv_cache_t; const key: Pointer; user_data: Pointer); cdecl; external;

(**
 * Drop all cache entries. All entries will be removed from the cache and their data will be freed when the last reference to them is released.
 * @note If some entries are still referenced by other objects, it will issue an error. And this case shouldn't happen in normal cases..
 * @param cache         The cache object pointer to drop all entries.
 * @param user_data     A user data pointer that will be passed to the free callback.
 *)
procedure lv_cache_drop_all(cache: Plv_cache_t; user_data: Pointer); cdecl; external;

(**
 * Evict one entry from the cache. The eviction policy will be used to select the entry to evict.
 * @param cache         The cache object pointer to evict an entry.
 * @param user_data     A user data pointer that will be passed to the free callback.
 * @return              Returns true if an entry is evicted, false if no entry is evicted.
 *)
function lv_cache_evict_one(cache: Plv_cache_t; user_data: Pointer): Boolean; cdecl; external;

(**
 * Set the maximum size of the cache.
 * If the current cache size is greater than the new maximum size, the cache's policy will be used to evict entries until the new maximum size is reached.
 * If set to 0, the cache will be disabled.
 * @note But this behavior will happen only new entries are added to the cache.
 * @param cache         The cache object pointer to set the maximum size.
 * @param max_size      The new maximum size of the cache.
 * @param user_data     A user data pointer that will be passed to the free callback.
 *)
procedure lv_cache_set_max_size(cache: Plv_cache_t; max_size: NativeUInt; user_data: Pointer); cdecl; external;

(**
 * Get the maximum size of the cache.
 * @param cache         The cache object pointer to get the maximum size.
 * @param user_data     A user data pointer that will be passed to the free callback.
 * @return              Returns the maximum size of the cache.
 *)
function lv_cache_get_max_size(cache: Plv_cache_t; user_data: Pointer): NativeUInt; cdecl; external;

(**
 * Get the current size of the cache.
 * @param cache         The cache object pointer to get the current size.
 * @param user_data     A user data pointer that will be passed to the free callback.
 * @return              Returns the current size of the cache.
 *)
function lv_cache_get_size(cache: Plv_cache_t; user_data: Pointer): NativeUInt; cdecl; external;

(**
 * Get the free size of the cache.
 * @param cache         The cache object pointer to get the free size.
 * @param user_data     A user data pointer that will be passed to the free callback.
 * @return              Returns the free size of the cache.
 *)
function lv_cache_get_free_size(cache: Plv_cache_t; user_data: Pointer): NativeUInt; cdecl; external;

(**
 * Return true if the cache is enabled.
 * Disabled cache means that when the max_size of the cache is 0. In this case, all cache operations will be no-op.
 * @param cache         The cache object pointer to check if it's disabled.
 * @return              Returns true if the cache is enabled, false otherwise.
 *)
function lv_cache_is_enabled(cache: Plv_cache_t): Boolean; cdecl; external;

(**
 * Set the compare callback of the cache.
 * @param cache         The cache object pointer to set the compare callback.
 * @param compare_cb    The compare callback to set.
 * @param user_data     A user data pointer.
 *)
procedure lv_cache_set_compare_cb(cache: Plv_cache_t; compare_cb: lv_cache_compare_cb_t; user_data: Pointer); cdecl; external;

(**
 * Set the create callback of the cache.
 * @param cache         The cache object pointer to set the create callback.
 * @param alloc_cb      The create callback to set.
 * @param user_data     A user data pointer.
 *)
procedure lv_cache_set_create_cb(cache: Plv_cache_t; alloc_cb: Integer; user_data: Pointer); cdecl; external;

(**
 * Set the free callback of the cache.
 * @param cache         The cache object pointer to set the free callback.
 * @param free_cb       The free callback to set.
 * @param user_data     A user data pointer.
 *)
procedure lv_cache_set_free_cb(cache: Plv_cache_t; free_cb: lv_cache_free_cb_t; user_data: Pointer); cdecl; external;

(**
 * Give a name for a cache object. Only the pointer of the string is saved.
 * @param cache         The cache object pointer to set the name.
 * @param name          The name of the cache.
 *)
procedure lv_cache_set_name(cache: Plv_cache_t; const name: AnsiString); cdecl; external;

(**
 * Get the name of a cache object.
 * @param cache         The cache object pointer to get the name.
 * @return              Returns the name of the cache.
 *)
function lv_cache_get_name(cache: Plv_cache_t): AnsiString; cdecl; external;

(**
 * Create an iterator for the cache object. The iterator is used to iterate over all cache entries.
 * @param cache         The cache object pointer to create the iterator.
 * @return              Returns a pointer to the created iterator on success, `NULL` on error.
 *)
function lv_cache_iter_create(cache: Plv_cache_t): Plv_iter_t; cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_layout_init(); cdecl; external;

procedure lv_layout_deinit(); cdecl; external;

(**
 * Update the layout of a widget
 * @param obj   pointer to a widget
 *)
procedure lv_layout_apply(obj: Plv_obj_t); cdecl; external;

(**
 * Init the group module
 * @remarks Internal function, do not call directly.
 *)
procedure lv_group_init(); cdecl; external;

(**
 * Deinit the group module
 * @remarks Internal function, do not call directly.
 *)
procedure lv_group_deinit(); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_obj_destruct(obj: Plv_obj_t); cdecl; external;

(**
 * Get the extended draw area of an object.
 * @param obj       pointer to an object
 * @return          the size extended draw area around the real coordinates
 *)
function lv_obj_get_ext_draw_size(const obj: Plv_obj_t): Integer; cdecl; external;

function lv_obj_get_layer_type(const obj: Plv_obj_t): lv_layer_type_t; cdecl; external;

(**
 * Low level function to scroll by given x and y coordinates.
 * `LV_EVENT_SCROLL` is sent.
 * @param obj       pointer to an object to scroll
 * @param x         pixels to scroll horizontally
 * @param y         pixels to scroll vertically
 * @return          `LV_RESULT_INVALID`: to object was deleted in `LV_EVENT_SCROLL`;
 *                  `LV_RESULT_OK`: if the object is still valid
 *)
function lv_obj_scroll_by_raw(obj: Plv_obj_t; x: Int32; y: Int32): lv_result_t; cdecl; external;

(**
 * Initialize the object related style manager module.
 * Called by LVGL in `lv_init()`
 *)
procedure lv_obj_style_init(); cdecl; external;

(**
 * Deinitialize the object related style manager module.
 * Called by LVGL in `lv_deinit()`
 *)
procedure lv_obj_style_deinit(); cdecl; external;

(**
 * Used internally to create a style transition
 * @param obj
 * @param part
 * @param prev_state
 * @param new_state
 * @param tr
 *)
procedure lv_obj_style_create_transition(obj: Plv_obj_t; part: lv_part_t; prev_state: lv_state_t; new_state: lv_state_t; const tr: Plv_obj_style_transition_dsc_t); cdecl; external;

(**
 * Used internally to compare the appearance of an object in 2 states
 * @param obj
 * @param state1
 * @param state2
 * @return
 *)
function lv_obj_style_state_compare(obj: Plv_obj_t; state1: lv_state_t; state2: lv_state_t): lv_style_state_cmp_t; cdecl; external;

(**
 * Update the layer type of a widget bayed on its current styles.
 * The result will be stored in `obj->spec_attr->layer_type`
 * @param obj       the object whose layer should be updated
 *)
procedure lv_obj_update_layer_type(obj: Plv_obj_t); cdecl; external;

(**
 * Redraw the invalidated areas now.
 * Normally the redrawing is periodically executed in `lv_timer_handler` but a long blocking process
 * can prevent the call of `lv_timer_handler`. In this case if the GUI is updated in the process
 * (e.g. progress bar) this function can be called when the screen should be updated.
 * @param disp pointer to display to refresh. NULL to refresh all displays.
 *)
procedure lv_refr_now(disp: Plv_display_t); cdecl; external;

(**
 * Redrawn on object and all its children using the passed draw context
 * @param layer pointer to a layer where to draw.
 * @param obj   the start object from the redraw should start
 *)
procedure lv_obj_redraw(layer: Plv_layer_t; obj: Plv_obj_t); cdecl; external;

(**
 * Called periodically to handle the refreshing
 * @param timer pointer to the timer itself, or `NULL`
 *)
procedure lv_display_refr_timer(timer: Plv_timer_t); cdecl; external;

(**
 * Initialize the screen refresh subsystem
 *)
procedure lv_refr_init(); cdecl; external;

(**
 * Deinitialize the screen refresh subsystem
 *)
procedure lv_refr_deinit(); cdecl; external;

(**
 * Invalidate an area on display to redraw it
 * @param area_p pointer to area which should be invalidated (NULL: delete the invalidated areas)
 * @param disp pointer to display where the area should be invalidated (NULL can be used if there is
 * only one display)
 *)
procedure lv_inv_area(disp: Plv_display_t; const area_p: Plv_area_t); cdecl; external;

(**
 * Get the display which is being refreshed
 * @return the display being refreshed
 *)
function lv_refr_get_disp_refreshing(): Plv_display_t; cdecl; external;

(**
 * Set the display which is being refreshed
 * @param disp the display being refreshed
 *)
procedure lv_refr_set_disp_refreshing(disp: Plv_display_t); cdecl; external;

(**
 * Search the most top object which fully covers an area
 * @param area_p pointer to an area
 * @param obj the first object to start the searching (typically a screen)
 * @return
 *)
function lv_refr_get_top_obj(const area_p: Plv_area_t; obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Render an object to a layer
 * @param layer target drawing layer
 * @param obj   object to render
 *)
procedure lv_obj_refr(layer: Plv_layer_t; obj: Plv_obj_t); cdecl; external;

(**
 * Convert indexed draw_buf to premultiplied format with helium specific optimizations
 * @param buf     pointer to a draw buf
 *)
function _lv_draw_buf_convert_premultiply_indexed_helium(buf: Plv_draw_buf_t): lv_result_t; cdecl; external;

(**
 * Convert argb8888 draw_buf to premultiplied format with helium specific optimizations
 * @param buf     pointer to a draw buf
 *)
function _lv_draw_buf_convert_premultiply_argb8888_helium(buf: Plv_draw_buf_t): lv_result_t; cdecl; external;

(**
 * Convert draw_buf  to premultiplied format
 * @param buf     pointer to a draw buf
 *)
function lv_draw_buf_convert_premultiply(buf: Plv_draw_buf_t): lv_result_t; cdecl; external;

(**
 * Convert indexed draw_buf to premultiplied format with neon specific optimizations
 * @param buf     pointer to a draw buf
 *)
function _lv_draw_buf_convert_premultiply_indexed_neon(buf: Plv_draw_buf_t): lv_result_t; cdecl; external;

(**
 * Convert argb8888 draw_buf to premultiplied format with neon specific optimizations
 * @param buf     pointer to a draw buf
 *)
function _lv_draw_buf_convert_premultiply_argb8888_neon(buf: Plv_draw_buf_t): lv_result_t; cdecl; external;

(**
 * Can be used by draw units to handle the decoding and
 * prepare everything for the actual image rendering
 * @param t             pointer to a draw task
 * @param draw_dsc      the draw descriptor of the image
 * @param coords        the absolute coordinates of the image
 * @param draw_core_cb  a callback to perform the actual rendering
 *)
procedure lv_draw_image_normal_helper(t: Plv_draw_task_t; const draw_dsc: Plv_draw_image_dsc_t; const coords: Plv_area_t; draw_core_cb: Pointer); cdecl; external;

(**
 * Can be used by draw units for TILED images to handle the decoding and
 * prepare everything for the actual image rendering
 * @param t             pointer to a draw task
 * @param draw_dsc      the draw descriptor of the image
 * @param coords        the absolute coordinates of the image
 * @param draw_core_cb  a callback to perform the actual rendering
 *)
procedure lv_draw_image_tiled_helper(t: Plv_draw_task_t; const draw_dsc: Plv_draw_image_dsc_t; const coords: Plv_area_t; draw_core_cb: Pointer); cdecl; external;

(**
 * Get the area of a rectangle if its rotated and scaled
 * @param res store the coordinates here
 * @param w width of the rectangle to transform
 * @param h height of the rectangle to transform
 * @param angle angle of rotation
 * @param scale_x zoom in x direction, (256 no zoom)
 * @param scale_y zoom in y direction, (256 no zoom)
 * @param pivot x,y pivot coordinates of rotation
 *)
procedure lv_image_buf_get_transformed_area(res: Plv_area_t; w: Int32; h: Int32; angle: Int32; scale_x: Integer; scale_y: Integer; const pivot: Plv_point_t); cdecl; external;

(**
 * Initialize a rectangle mask draw descriptor.
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_mask_rect_dsc_init(dsc: Plv_draw_mask_rect_dsc_t); cdecl; external;

(**
 * Try to get a rectangle mask draw descriptor from a draw task.
 * @param task      draw task
 * @return          the task's draw descriptor or NULL if the task is not of type LV_DRAW_TASK_TYPE_MASK_RECTANGLE
 *)
function lv_draw_task_get_mask_rect_dsc(task: Plv_draw_task_t): Plv_draw_mask_rect_dsc_t; cdecl; external;

(**
 * Create a draw task to mask a rectangle from the buffer
 * @param layer     pointer to a layer
 * @param dsc       pointer to a draw descriptor
 *)
procedure lv_draw_mask_rect(layer: Plv_layer_t; const dsc: Plv_draw_mask_rect_dsc_t); cdecl; external;

(**
 * Initialize the image decoder module
 * @param image_cache_size    Image cache size in bytes. 0 to disable cache.
 * @param image_header_count  Number of header cache entries. 0 to disable header cache.
 *)
procedure lv_image_decoder_init(image_cache_size: UInt32; image_header_count: UInt32); cdecl; external;

(**
 * Deinitialize the image decoder module
 *)
procedure lv_image_decoder_deinit(); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
function lv_draw_dave2d_lv_colour_to_d2_colour(color: lv_color_t): Integer; cdecl; external;

function lv_draw_dave2d_lv_colour_fmt_to_d2_fmt(colour_format: lv_color_format_t): Integer; cdecl; external;

procedure d2_framebuffer_from_layer(handle: PInteger; layer: Plv_layer_t); cdecl; external;

function lv_draw_dave2d_is_dest_cf_supported(cf: lv_color_format_t): Boolean; cdecl; external;

(**
 * Set the position of an area (width and height will be kept)
 * @param area_p pointer to an area
 * @param x the new x coordinate of the area
 * @param y the new y coordinate of the area
 *)
procedure lv_area_set_pos(area_p: Plv_area_t; x: Int32; y: Int32); cdecl; external;

(**
 * Get the common parts of two areas
 * @param res_p pointer to an area, the result will be stored her
 * @param a1_p pointer to the first area
 * @param a2_p pointer to the second area
 * @return false: the two area has NO common parts, res_p is invalid
 *)
function lv_area_intersect(res_p: Plv_area_t; const a1_p: Plv_area_t; const a2_p: Plv_area_t): Boolean; cdecl; external;

(**
 * Get resulting sub areas after removing the common parts of two areas from the first area
 * @param res_p pointer to an array of areas with a count of 4, the resulting areas will be stored here
 * @param a1_p pointer to the first area
 * @param a2_p pointer to the second area
 * @return number of results (max 4) or -1 if no intersect
 *)
function lv_area_diff(): Integer; cdecl; external;

(**
 * Join two areas into a third which involves the other two
 * @param a_res_p pointer to an area, the result will be stored here
 * @param a1_p pointer to the first area
 * @param a2_p pointer to the second area
 *)
procedure lv_area_join(a_res_p: Plv_area_t; const a1_p: Plv_area_t; const a2_p: Plv_area_t); cdecl; external;

(**
 * Check if a point is on an area
 * @param a_p pointer to an area
 * @param p_p pointer to a point
 * @param radius radius of area (e.g. for rounded rectangle)
 * @return false:the point is out of the area
 *)
function lv_area_is_point_on(const a_p: Plv_area_t; const p_p: Plv_point_t; radius: Integer): Boolean; cdecl; external;

(**
 * Check if two area has common parts
 * @param a1_p pointer to an area.
 * @param a2_p pointer to another area
 * @return false: a1_p and a2_p has no common parts
 *)
function lv_area_is_on(a1_p, a2_p: Plv_area_t): Boolean; cdecl; external;

(**
 * Check if an area is fully on another
 * @param ain_p pointer to an area which could be in 'aholder_p'
 * @param aholder_p pointer to an area which could involve 'ain_p'
 * @param radius radius of `aholder_p` (e.g. for rounded rectangle)
 * @return true: `ain_p` is fully inside `aholder_p`
 *)
function lv_area_is_in(const ain_p: Plv_area_t; const aholder_p: Plv_area_t; radius: Integer): Boolean; cdecl; external;

(**
 * Check if an area is fully out of another
 * @param aout_p pointer to an area which could be in 'aholder_p'
 * @param aholder_p pointer to an area which could involve 'ain_p'
 * @param radius radius of `aholder_p` (e.g. for rounded rectangle)
 * @return true: `aout_p` is fully outside `aholder_p`
 *)
function lv_area_is_out(aout_p: Plv_area_t; const aholder_p: Plv_area_t; radius: Integer): Boolean; cdecl; external;

(**
 * Check if 2 area is the same
 * @param a pointer to an area
 * @param b pointer to another area
 *)
function lv_area_is_equal(a, b: Plv_area_t): Boolean; cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
function lv_draw_sw_blend_neon_color_to_rgb565(dsc: Plv_draw_sw_blend_fill_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_color_to_rgb565_with_opa(dsc: Plv_draw_sw_blend_fill_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_color_to_rgb565_with_mask(dsc: Plv_draw_sw_blend_fill_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_color_to_rgb565_with_opa_mask(dsc: Plv_draw_sw_blend_fill_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_l8_to_rgb565(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb565(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb565_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb565_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb565_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb565(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb565_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb565_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb565_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb565(dsc: Plv_draw_sw_blend_image_dsc_t; src_px_size: Integer): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb565_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t; src_px_size: Integer): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb565_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t; src_px_size: Integer): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb565_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t; src_px_size: Integer): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb565(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_premultiplied_to_rgb565(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb565_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb565_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb565_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
function lv_draw_sw_blend_neon_color_to_rgb888(dsc: Plv_draw_sw_blend_fill_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_color_to_rgb888_with_opa(dsc: Plv_draw_sw_blend_fill_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_color_to_rgb888_with_mask(dsc: Plv_draw_sw_blend_fill_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_color_to_rgb888_with_opa_mask(dsc: Plv_draw_sw_blend_fill_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb888(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb888_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb888_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_al88_to_rgb888_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb888(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb888_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb888_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb565_to_rgb888_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb888(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32; src_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb888_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32; src_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb888_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32; src_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_rgb888_to_rgb888_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32; src_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb888(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_premultiplied_to_rgb888(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb888_with_opa(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb888_with_mask(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

function lv_draw_sw_blend_neon_argb888_to_rgb888_with_opa_mask(dsc: Plv_draw_sw_blend_image_dsc_t; dest_px_size: UInt32): lv_result_t; cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_nuttx_cache_init(); cdecl; external;

procedure lv_nuttx_cache_deinit(); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_nuttx_image_cache_init(use_independent_image_heap: boolean); cdecl; external;

procedure lv_nuttx_image_cache_deinit(); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_nuttx_profiler_init(); cdecl; external;

procedure lv_nuttx_profiler_set_file(const &file: AnsiString); cdecl; external;

procedure lv_nuttx_profiler_deinit(); cdecl; external;

(**
 * Loads a `lv_font_t` object from a binary font file
 * @param path   path to font file
 * @return  pointer to font where to load
 *)
function lv_binfont_create(const path: AnsiString): Plv_font_t; cdecl; external;

(**
 * Frees the memory allocated by the `lv_binfont_create()` function
 * @param font          lv_font_t object created by the lv_binfont_create function
 *)
procedure lv_binfont_destroy(font: Plv_font_t); cdecl; external;

(**
 * Used as `get_glyph_bitmap` callback in lvgl's native font format if the font is uncompressed.
 * @param g_dsc         the glyph descriptor including which font to use, which supply the glyph_index and format.
 * @param draw_buf      a draw buffer that can be used to store the bitmap of the glyph, it's OK not to use it.
 * @return pointer to an A8 bitmap (not necessarily bitmap_out) or NULL if `unicode_letter` not found
 *)
function lv_font_get_bitmap_fmt_txt(g_dsc: Plv_font_glyph_dsc_t; draw_buf: Plv_draw_buf_t): Pointer; cdecl; external;

(**
 * Used as `get_glyph_dsc` callback in lvgl's native font format if the font is uncompressed.
 * @param font pointer to font
 * @param dsc_out store the result descriptor here
 * @param unicode_letter a UNICODE letter code
 * @param unicode_letter_next the unicode letter succeeding the letter under test
 * @return true: descriptor is successfully loaded into `dsc_out`.
 *         false: the letter was not found, no data is loaded to `dsc_out`
 *)
function lv_font_get_glyph_dsc_fmt_txt(const font: Plv_font_t; dsc_out: Plv_font_glyph_dsc_t; unicode_letter: LongWord; unicode_letter_next: LongWord): Boolean; cdecl; external;

(**
 * Handle scrolling. Called by LVGL during input device processing
 * @param indev      pointer to an input device
 *)
procedure lv_indev_scroll_handler(indev: Plv_indev_t); cdecl; external;

(**
 * Handle throwing after scrolling. Called by LVGL during input device processing
 * @param indev      pointer to an input device
 *)
procedure lv_indev_scroll_throw_handler(indev: Plv_indev_t); cdecl; external;

(**
 * Predict where would a scroll throw end
 * @param indev     pointer to an input device
 * @param dir `     LV_DIR_VER` or `LV_DIR_HOR`
 * @return          the difference compared to the current position when the throw would be finished
 *)
function lv_indev_scroll_throw_predict(indev: Plv_indev_t; dir: lv_dir_t): Integer; cdecl; external;

(**
 * Get the distance of the nearest snap point
 * @param obj       the object on which snap points should be found
 * @param p         save the distance of the found snap point there
 *)
procedure lv_indev_scroll_get_snap_dist(obj: Plv_obj_t; p: Plv_point_t); cdecl; external;

(**
 * Find a scrollable object based on the current scroll vector in the indev.
 * In handles scroll propagation to the parent if needed, and scroll directions too.
 * @param indev     pointer to an indev
 * @return          the found scrollable object or NULL if not found.
 *)
function lv_indev_find_scroll_obj(indev: Plv_indev_t): Plv_obj_t; cdecl; external;

function code128_estimate_len(const s: AnsiString): NativeUInt; cdecl; external;

function code128_encode_gs1(const s: AnsiString; &out: AnsiString; maxlength: NativeUInt): NativeUInt; cdecl; external;

function code128_encode_raw(const s: AnsiString; &out: AnsiString; maxlength: NativeUInt): NativeUInt; cdecl; external;

(**
 * Initialize the binary image decoder module
 *)
procedure lv_bin_decoder_init(); cdecl; external;

(**
 * Get info about a lvgl binary image
 * @param decoder the decoder where this function belongs
 * @param dsc image descriptor containing the source and type of the image and other info.
 * @param header store the image data here
 * @return LV_RESULT_OK: the info is successfully stored in `header`; LV_RESULT_INVALID: unknown format or other error.
 *)
function lv_bin_decoder_info(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t; header: Plv_image_header_t): lv_result_t; cdecl; external;

function lv_bin_decoder_get_area(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t; const full_area: Plv_area_t; decoded_area: Plv_area_t): lv_result_t; cdecl;  external;

(**
 * Open a lvgl binary image
 * @param decoder the decoder where this function belongs
 * @param dsc pointer to decoder descriptor. `src`, `style` are already initialized in it.
 * @return LV_RESULT_OK: the info is successfully stored in `header`; LV_RESULT_INVALID: unknown format or other error.
 *)
function lv_bin_decoder_open(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t): lv_result_t; cdecl; external;

(**
 * Close the pending decoding. Free resources etc.
 * @param decoder pointer to the decoder the function associated with
 * @param dsc pointer to decoder descriptor
 *)
procedure lv_bin_decoder_close(decoder: Plv_image_decoder_t; dsc: Plv_image_decoder_dsc_t); cdecl; external;

(**
 * \brief      Initialize and return a \a frogfs_fs_t instance
 * \param[in]  config   frogfs configuration
 * \return              \a frogfs_fs_t pointer or \a NULL on error
 *)
function frogfs_init(const conf: Pfrogfs_config_t): Pfrogfs_fs_t; cdecl; external;

(**
 * \brief      Tear down a \a frogfs_fs_t instance
 * \param[in]  fs       \a frogfs_fs_t pointer
 *)
procedure frogfs_deinit(fs: Pfrogfs_fs_t); cdecl; external;

(**
 * \brief       Get frogfs entry for path
 * \param[in]   fs      \a frogfs_fs_t pointer
 * \param[in]   path    path string
 * \return              \a frogfs_entry_t pointer or \a NULL if path was not
 *                      found
 *)
function frogfs_get_entry(const fs: Pfrogfs_fs_t; const path: AnsiString): Pfrogfs_entry_t; cdecl; external;

(**
 * \brief       Get name for frogfs entry
 * \param[in]   entry   \a frogfs_entry_t pointer
 * \return              name string, caller is expected to free
 *)
function frogfs_get_name(const entry: Pfrogfs_entry_t): AnsiString; cdecl; external;

(**
 * \brief       Get full path for frogfs entry
 * \param[in]   fs      \a frogfs_fs_t pointer
 * \param[in]   entry   \a frogfs_entry_t pointer
 * \return              full path string or \a NULL if entry is NULL, caller is
 *                      expected to free
 *)
function frogfs_get_path(const fs: Pfrogfs_fs_t; const entry: Pfrogfs_entry_t): AnsiString; cdecl; external;

(**
 * \brief       Return if entry is a directory
 * \param[in]   entry   \a frogfs_entry_t pointer
 * \return              1 if directory, 0 otherwise
 *)
function frogfs_is_dir(const entry: Pfrogfs_entry_t): Integer; cdecl; external;

(**
 * \brief       Return if entry is a file
 * \param[in]   entry   \a frogfs_entry_t pointer
 * \return              1 if file, 0 otherwise
 *)
function frogfs_is_file(const entry: Pfrogfs_entry_t): Integer; cdecl; external;

(**
 * \brief       Get information about a frogfs entry
 * \param[in]   fs      \a frogfs_fs_t pointer
 * \param[in]   entry   \a frogfs_entry_t pointer
 * \param[out]  st      \a frogfs_stat_t structure
 *)
procedure frogfs_stat(const fs: Pfrogfs_fs_t; const entry: Pfrogfs_entry_t; st: Pfrogfs_stat_t); cdecl; external;

(**
 * \brief       Open a frogfs entry as a file from a \a frogfs_fs_t instance
 * \param[in]   fs      \a frogfs_fs_t poitner
 * \param[in]   entry   \a frogfs_entry_t pointer
 * \param[in]   flags   open flags
 * \return              \a frogfs_fh_t or \a NULL if not found
 *)
function frogfs_open(const fs: Pfrogfs_fs_t; const entry: Pfrogfs_entry_t; flags: Cardinal): Pfrogfs_fh_t; cdecl; external;

(**
 * \brief       Close an open file entry
 * \param[in]   f       \a frogfs_fh_t pointer
 *)
procedure frogfs_close(fh: Pfrogfs_fh_t); cdecl; external;

(**
 * \brief       Determine if file handle is opened raw.
 * \param[in]   f       \a frogfs_fh_t pointer
 * \return              1 if file is open raw, 0 otherwise
 *)
function frogfs_is_raw(fh: Pfrogfs_fh_t): Integer; cdecl; external;

(**
 * \brief       Read data from an open file entry
 * \param[in]   f       \a frogfs_fh_t pointer
 * \param[out]  buf     buffer to read into
 * \param[in]   len     maximum number of bytes to read
 * \return              actual number of bytes read, zero if end of file
 *                      reached
 *)
function frogfs_read(): Integer; cdecl; external;

(**
 * \brief       Seek to a position within an open file entry
 * \param[in]   f       \a frogfs_fh_t pointer
 * \param[in]   offset  file position (relative or absolute)
 * \param[in]   mode    \a SEEK_SET, \a SEEK_CUR, or \a SEEK_END
 * \return              current position in file or < 0 upon error
 *)
function frogfs_seek(): Integer; cdecl; external;

(**
 * \brief       Get the current position in an open file entry
 * \param[in]   f       \a frogfs_fh_t pointer
 * \return              current position in file or < 0 upon error
 *)
function frogfs_tell(fh: Pfrogfs_fh_t): NativeUInt; cdecl; external;

(**
 * \brief       Get raw memory for raw file entry
 * \param[in]   f       \a frogfs_fh_t pointer
 * \param[out]  buf     pointer pointer to buf
 * \return              length of raw data
 *)
function frogfs_access(fh: Pfrogfs_fh_t; buf: PPointer): NativeUInt; cdecl; external;

(**
 * \brief       Open a directory for reading child entrys
 * \param[in]   fs      \a frogfs_fs_t pointer
 * \param[in]   entry   \a frogfs_entry_t pointer to root director
 * \return              \a frogfs_dh_t pointer or \a NULL if invalid
 *)
function frogfs_opendir(fs: Pfrogfs_fs_t; const entry: Pfrogfs_entry_t): Pfrogfs_dh_t; cdecl; external;

(**
 * \brief       Close a directory
 * \param[in]   d       \a frogfs_dh_t pointer
 *)
procedure frogfs_closedir(dh: Pfrogfs_dh_t); cdecl; external;

(**
 * \brief       Get the next child entry in directory
 * \param[in]   d       \a frogfs_dh_t pointer
 * \return              \a frogfs_entry_t pointer or \a NULL if end has been
 *                      reached
 *)
function frogfs_readdir(dh: Pfrogfs_dh_t): Pfrogfs_entry_t; cdecl; external;

(**
 * \brief       Set dir entry index to a value returned by \a frogfs_telldir
 *              for the current \a frogfs_dh_t pointer
 * \param[in]   d       \a frogfs_dh_t pointer
 * \param[in]   loc     entry index
 *)
procedure frogfs_seekdir(dh: Pfrogfs_dh_t; loc: Longint); cdecl; external;

(**
 * \brief       Return the current entry index for a directory
 * \param[in]   d       \a frogfs_dh_t pointer
 * \return              entry index
 *)
function frogfs_telldir(dh: Pfrogfs_dh_t): Longint; cdecl; external;

type
  lv_utils_bsearch_cmp = function(const pRef: Pointer; const pElement: Pointer): Integer; cdecl;

(** Searches base[0] to base[n - 1] for an item that matches *key.
 *
 * @note The function cmp must return negative if it's first
 *  argument (the search key) is less that it's second (a table entry),
 *  zero if equal, and positive if greater.
 *
 * @note Items in the array must be in ascending order.
 *
 * @param key    Pointer to item being searched for
 * @param base   Pointer to first element to search
 * @param n      Number of elements
 * @param size   Size of each element
 * @param cmp    Pointer to comparison function (see unicode_list_compare()
 *                 as a comparison function example)
 *
 * @return a pointer to a matching item, or NULL if none exists.
 *)
function lv_utils_bsearch(const key: Pointer; const base: Pointer; n: NativeUInt; size: NativeUInt; cmp: lv_utils_bsearch_cmp): Pointer; cdecl;  external;

(**
 * Save a draw buf to a file
 * @param draw_buf  pointer to a draw buffer
 * @param path      path to the file to save
 * @return          LV_RESULT_OK: success; LV_RESULT_INVALID: error
 *)
function lv_draw_buf_save_to_file(const draw_buf: Plv_draw_buf_t; const path: AnsiString): lv_result_t; cdecl; external;

function GIF_openRAM(pGIF: PGIFIMAGE; pData: PInteger; iDataSize: Integer; pfnDraw: PGIF_DRAW_CALLBACK): Integer; cdecl; external;

function GIF_openFile(pGIF: PGIFIMAGE; const szFilename: AnsiString; pfnDraw: PGIF_DRAW_CALLBACK): Integer; cdecl; external;

procedure GIF_close(pGIF: PGIFIMAGE); cdecl; external;

procedure GIF_begin(pGIF: PGIFIMAGE; ucPaletteType: Byte); cdecl; external;

procedure GIF_reset(pGIF: PGIFIMAGE); cdecl; external;

function GIF_playFrame(pGIF: PGIFIMAGE; delayMilliseconds: PInteger; pUser: Pointer): Integer; cdecl; external;

function GIF_getCanvasWidth(pGIF: PGIFIMAGE): Integer; cdecl; external;

function GIF_getCanvasHeight(pGIF: PGIFIMAGE): Integer; cdecl; external;

function GIF_getComment(pGIF: PGIFIMAGE; destBuffer: AnsiString): Integer; cdecl; external;

function GIF_getInfo(pGIF: PGIFIMAGE; pInfo: PGIFINFO): Integer; cdecl; external;

function GIF_getLastError(pGIF: PGIFIMAGE): Integer; cdecl; external;

function GIF_getLoopCount(pGIF: PGIFIMAGE): Integer; cdecl; external;

////////////////////////////////////
function stbi_load_from_memory(const buffer: Pstbi_uc; len: Integer; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_uc; cdecl; external;

function stbi_load_from_callbacks(const clbk: Pstbi_io_callbacks; user: Pointer; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_uc; cdecl; external;

function stbi_load(const filename: AnsiString; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_uc; cdecl; external;

function stbi_load_from_file(f: PInteger; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_uc; cdecl; external;

function stbi_load_gif_from_memory(const buffer: Pstbi_uc; len: Integer; delays: PPInteger; x: PInteger; y: PInteger; z: PInteger; comp: PInteger; req_comp: Integer): Pstbi_uc; cdecl; external;

////////////////////////////////////
function stbi_load_16_from_memory(const buffer: Pstbi_uc; len: Integer; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_us; cdecl; external;

function stbi_load_16_from_callbacks(const clbk: Pstbi_io_callbacks; user: Pointer; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_us; cdecl; external;

function stbi_load_16(const filename: AnsiString; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_us; cdecl; external;

function stbi_load_from_file_16(f: PInteger; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): Pstbi_us; cdecl; external;

function stbi_loadf_from_memory(const buffer: Pstbi_uc; len: Integer; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): PSingle; cdecl; external;

function stbi_loadf_from_callbacks(const clbk: Pstbi_io_callbacks; user: Pointer; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): PSingle; cdecl; external;

function stbi_loadf(const filename: AnsiString; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): PSingle; cdecl; external;

function stbi_loadf_from_file(f: PInteger; x: PInteger; y: PInteger; channels_in_file: PInteger; desired_channels: Integer): PSingle; cdecl; external;

procedure stbi_hdr_to_ldr_gamma(gamma: Single); cdecl; external;

procedure stbi_hdr_to_ldr_scale(scale: Single); cdecl; external;

procedure stbi_ldr_to_hdr_gamma(gamma: Single); cdecl; external;

procedure stbi_ldr_to_hdr_scale(scale: Single); cdecl; external;

function stbi_is_hdr_from_callbacks(const clbk: Pstbi_io_callbacks; user: Pointer): Integer; cdecl; external;

function stbi_is_hdr_from_memory(const buffer: Pstbi_uc; len: Integer): Integer; cdecl; external;

function stbi_is_hdr(const filename: AnsiString): Integer; cdecl; external;

function stbi_is_hdr_from_file(f: PInteger): Integer; cdecl; external;

function stbi_failure_reason(): AnsiString; cdecl; external;

procedure stbi_image_free(retval_from_stbi_load: Pointer); cdecl; external;

function stbi_info_from_memory(const buffer: Pstbi_uc; len: Integer; x: PInteger; y: PInteger; comp: PInteger): Integer; cdecl; external;

function stbi_info_from_callbacks(const clbk: Pstbi_io_callbacks; user: Pointer; x: PInteger; y: PInteger; comp: PInteger): Integer; cdecl; external;

function stbi_is_16_bit_from_memory(const buffer: Pstbi_uc; len: Integer): Integer; cdecl; external;

function stbi_is_16_bit_from_callbacks(const clbk: Pstbi_io_callbacks; user: Pointer): Integer; cdecl; external;

function stbi_info(const filename: AnsiString; x: PInteger; y: PInteger; comp: PInteger): Integer; cdecl; external;

function stbi_info_from_file(f: PInteger; x: PInteger; y: PInteger; comp: PInteger): Integer; cdecl; external;

function stbi_is_16_bit(const filename: AnsiString): Integer; cdecl; external;

function stbi_is_16_bit_from_file(f: PInteger): Integer; cdecl; external;

procedure stbi_set_unpremultiply_on_load(flag_true_if_should_unpremultiply: Integer); cdecl; external;

procedure stbi_convert_iphone_png_to_rgb(flag_true_if_should_convert: Integer); cdecl; external;

procedure stbi_set_flip_vertically_on_load(flag_true_if_should_flip: Integer); cdecl; external;

procedure stbi_set_unpremultiply_on_load_thread(flag_true_if_should_unpremultiply: Integer); cdecl; external;

procedure stbi_convert_iphone_png_to_rgb_thread(flag_true_if_should_convert: Integer); cdecl; external;

procedure stbi_set_flip_vertically_on_load_thread(flag_true_if_should_flip: Integer); cdecl; external;

function stbi_zlib_decode_malloc_guesssize(const buffer: AnsiString; len: Integer; initial_size: Integer; outlen: PInteger): AnsiString; cdecl; external;

function stbi_zlib_decode_malloc_guesssize_headerflag(const buffer: AnsiString; len: Integer; initial_size: Integer; outlen: PInteger; parse_header: Integer): AnsiString; cdecl; external;

function stbi_zlib_decode_malloc(const buffer: AnsiString; len: Integer; outlen: PInteger): AnsiString; cdecl; external;

function stbi_zlib_decode_buffer(obuffer: AnsiString; olen: Integer; const ibuffer: AnsiString; ilen: Integer): Integer; cdecl; external;

function stbi_zlib_decode_noheader_malloc(const buffer: AnsiString; len: Integer; outlen: PInteger): AnsiString; cdecl; external;

function stbi_zlib_decode_noheader_buffer(obuffer: AnsiString; olen: Integer; const ibuffer: AnsiString; ilen: Integer): Integer; cdecl; external;

(**
 * Call an asynchronous function the next time lv_timer_handler() is run. This function is likely to return
 * **before** the call actually happens!
 * @param async_xcb a callback which is the task itself.
 *                 (the 'x' in the argument name indicates that it's not a fully generic function because it not follows
 *                  the `func_name(object, callback, ...)` convention)
 * @param user_data custom parameter
 *)
function lv_async_call(async_xcb: lv_async_cb_t; user_data: Pointer): lv_result_t; cdecl; external;

(**
 * Cancel an asynchronous function call
 * @param async_xcb a callback which is the task itself.
 * @param user_data custom parameter
 *)
function lv_async_call_cancel(async_xcb: lv_async_cb_t; user_data: Pointer): lv_result_t; cdecl; external;

(**
 * Create an animation timeline.
 * @return pointer to the animation timeline.
 *)
function lv_anim_timeline_create(): Plv_anim_timeline_t; cdecl; external;

(**
 * Delete animation timeline.
 * @param at    pointer to the animation timeline.
 *)
procedure lv_anim_timeline_delete(at: Plv_anim_timeline_t); cdecl; external;

(**
 * Add animation to the animation timeline.
 * @param at            pointer to the animation timeline.
 * @param start_time    the time the animation started on the timeline, note that start_time will override the value of delay.
 * @param a             pointer to an animation.
 *)
procedure lv_anim_timeline_add(at: Plv_anim_timeline_t; start_time: UInt32; const a: Plv_anim_t); cdecl; external;

(**
 * Start the animation timeline.
 * @param at    pointer to the animation timeline.
 * @return      total time spent in animation timeline.
 *)
function lv_anim_timeline_start(at: Plv_anim_timeline_t): LongWord; cdecl; external;

(**
 * Pause the animation timeline.
 * @param at    pointer to the animation timeline.
 *)
procedure lv_anim_timeline_pause(at: Plv_anim_timeline_t); cdecl; external;

(**
 * Set the playback direction of the animation timeline.
 * @param at        pointer to the animation timeline.
 * @param reverse   whether to play in reverse.
 *)
procedure lv_anim_timeline_set_reverse(at: Plv_anim_timeline_t; reverse: boolean); cdecl; external;

(**
 * Set the time to wait before starting the animation.
 * Applies only when playing from the very start, or reverse from the very end.
 * @param at        pointer to an animation timeline
 * @param delay     the delay time in milliseconds
 *)
procedure lv_anim_timeline_set_delay(at: Plv_anim_timeline_t; delay: UInt32); cdecl; external;

(**
 * Make the animation timeline repeat itself.
 * @param at        pointer to the animation timeline.
 * @param cnt       repeat count or `LV_ANIM_REPEAT_INFINITE` for infinite repetition. 0: to disable repetition.
 *)
procedure lv_anim_timeline_set_repeat_count(at: Plv_anim_timeline_t; cnt: UInt32); cdecl; external;

(**
 * Set a delay before repeating the animation timeline.
 * @param at        pointer to the animation timeline.
 * @param delay     delay in milliseconds before repeating the animation timeline.
 *)
procedure lv_anim_timeline_set_repeat_delay(at: Plv_anim_timeline_t; delay: UInt32); cdecl; external;

(**
 * Set the progress of the animation timeline.
 * @param at        pointer to the animation timeline.
 * @param progress  set value 0~65535 to map 0~100% animation progress.
 *)
procedure lv_anim_timeline_set_progress(at: Plv_anim_timeline_t; progress: Integer); cdecl; external;

(**
 * Set the user_data of a an animation timeline
 * @param at        pointer to the animation timeline.
 * @param user_data pointer to any data. Only the pointer will be saved.
 *)
procedure lv_anim_timeline_set_user_data(at: Plv_anim_timeline_t; user_data: Pointer); cdecl; external;

(**
 * Get the time used to play the animation timeline.
 * @param at        pointer to the animation timeline.
 * @return total    time spent in animation timeline.
 *)
function lv_anim_timeline_get_playtime(at: Plv_anim_timeline_t): LongWord; cdecl; external;

(**
 * Get whether the animation timeline is played in reverse.
 * @param at        pointer to the animation timeline.
 * @return return   true if it is reverse playback.
 *)
function lv_anim_timeline_get_reverse(at: Plv_anim_timeline_t): Boolean; cdecl; external;

(**
 * Get the wait time when  playing from the very start, or reverse from the very end.
 * @param at    pointer to an animation timeline
 * @return      the remaining time in milliseconds
 *)
function lv_anim_timeline_get_delay(at: Plv_anim_timeline_t): LongWord; cdecl; external;

(**
 * Get the progress of the animation timeline.
 * @param at    pointer to the animation timeline.
 * @return      return value 0~65535 to map 0~100% animation progress.
 *)
function lv_anim_timeline_get_progress(at: Plv_anim_timeline_t): Word; cdecl; external;

(**
 * Get repeat count of the animation timeline.
 * @param at    pointer to the animation timeline.
 *)
function lv_anim_timeline_get_repeat_count(at: Plv_anim_timeline_t): LongWord; cdecl; external;

(**
 * Get repeat delay of the animation timeline.
 * @param at    pointer to the animation timeline.
 *)
function lv_anim_timeline_get_repeat_delay(at: Plv_anim_timeline_t): LongWord; cdecl; external;

(**
 * Get the user_data of a an animation timeline
 * @param at    pointer to the animation timeline.
 *)
function lv_anim_timeline_get_user_data(at: Plv_anim_timeline_t): Pointer; cdecl; external;

(**
 * Merge (add) all animations of a timeline to another
 * @param dest      merge animation into this timeline
 * @param src       merge the animations of this timeline
 * @param delay     add the animations with this extra delay
 *)
procedure lv_anim_timeline_merge(dest: Plv_anim_timeline_t; const src: Plv_anim_timeline_t; delay: Int32); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
function lv_rb_init(): Integer; cdecl; external;

function lv_rb_insert(tree: Plv_rb_t; key: Pointer): Plv_rb_node_t; cdecl; external;

function lv_rb_find(tree: Plv_rb_t; const key: Pointer): Plv_rb_node_t; cdecl; external;

function lv_rb_remove_node(tree: Plv_rb_t; node: Plv_rb_node_t): Pointer; cdecl; external;

function lv_rb_remove(tree: Plv_rb_t; const key: Pointer): Pointer; cdecl; external;

function lv_rb_drop_node(): Integer; cdecl; external;

function lv_rb_drop(): Integer; cdecl; external;

function lv_rb_minimum(node: Plv_rb_t): Plv_rb_node_t; cdecl; external;

function lv_rb_maximum(node: Plv_rb_t): Plv_rb_node_t; cdecl; external;

function lv_rb_minimum_from(node: Plv_rb_node_t): Plv_rb_node_t; cdecl; external;

function lv_rb_maximum_from(node: Plv_rb_node_t): Plv_rb_node_t; cdecl; external;

procedure lv_rb_destroy(tree: Plv_rb_t); cdecl; external;

(**
 * Create an iterator based on an instance, and then the next element of the iterator can be obtained through lv_iter_next,
 * In order to obtain the next operation in a unified and abstract way.
 * @param instance       The instance to be iterated
 * @param elem_size      The size of the element to be iterated in bytes
 * @param context_size   The size of the context to be passed to the next_cb in bytes
 * @param next_cb        The callback function to get the next element
 * @return               The iterator object
 *)
function lv_iter_create(instance: Pointer; elem_size: UInt32; context_size: UInt32; next_cb: lv_iter_next_cb): Plv_iter_t; cdecl; external;

(**
 * Get the context of the iterator. You can use it to store some temporary variables associated with current iterator..
 * @param iter           `lv_iter_t` object create before
 * @return the iter context
 *)
function lv_iter_get_context(const iter: Plv_iter_t): Pointer; cdecl; external;

(**
 * Destroy the iterator object, and release the context. Other resources allocated by the user are not released.
 * The user needs to release it by itself.
 * @param iter          `lv_iter_t` object create before
 *)
procedure lv_iter_destroy(iter: Plv_iter_t); cdecl; external;

(**
 * Get the next element of the iterator.
 * @param iter          `lv_iter_t` object create before
 * @param elem          The pointer to store the next element
 * @return              LV_RESULT_OK: Get the next element successfully
 *                      LV_RESULT_INVALID: The next element is invalid
 *)
function lv_iter_next(iter: Plv_iter_t; elem: Pointer): lv_result_t; cdecl; external;

(**
 * Make the iterator peekable, which means that the user can peek the next element without advancing the iterator.
 * @param iter          `lv_iter_t` object create before
 * @param capacity      The capacity of the peek buffer
 *)
procedure lv_iter_make_peekable(iter: Plv_iter_t; capacity: UInt32); cdecl; external;

(**
 * Peek the next element of the iterator without advancing the iterator.
 * @param iter          `lv_iter_t` object create before
 * @param elem          The pointer to store the next element
 * @return              LV_RESULT_OK: Peek the next element successfully
 *                      LV_RESULT_INVALID: The next element is invalid
 *)
function lv_iter_peek(iter: Plv_iter_t; elem: Pointer): lv_result_t; cdecl; external;

(**
 * Only advance the iterator without getting the next element.
 * @param iter          `lv_iter_t` object create before
 * @return              LV_RESULT_OK: Peek the next element successfully
 *                      LV_RESULT_INVALID: The next element is invalid
 *)
function lv_iter_peek_advance(iter: Plv_iter_t): lv_result_t; cdecl; external;

(**
 * Reset the peek cursor to the `next` cursor.
 * @param iter          `lv_iter_t` object create before
 * @return              LV_RESULT_OK: Reset the peek buffer successfully
 *                      LV_RESULT_INVALID: The peek buffer is invalid
 *)
function lv_iter_peek_reset(iter: Plv_iter_t): lv_result_t; cdecl; external;

(**
 * Inspect the element of the iterator. The callback function will be called for each element of the iterator.
 * @param iter          `lv_iter_t` object create before
 * @param inspect_cb    The callback function to inspect the element
 *)
procedure lv_iter_inspect(iter: Plv_iter_t; inspect_cb: lv_iter_inspect_cb); cdecl; external;

(**
 * Create a circle buffer
 * @param capacity the maximum number of elements in the buffer
 * @param element_size the size of an element in bytes
 * @return pointer to the created buffer
 *)
function lv_circle_buf_create(capacity: UInt32; element_size: UInt32): Plv_circle_buf_t; cdecl; external;

(**
 * Create a circle buffer from an existing buffer
 * @param buf pointer to a buffer
 * @param capacity the maximum number of elements in the buffer
 * @param element_size the size of an element in bytes
 * @return pointer to the created buffer
 *)
function lv_circle_buf_create_from_buf(buf: Pointer; capacity: UInt32; element_size: UInt32): Plv_circle_buf_t; cdecl; external;

(**
 * Create a circle buffer from an existing array
 * @param array pointer to an array
 * @return pointer to the created buffer
 *)
function lv_circle_buf_create_from_array(const &array: Plv_array_t): Plv_circle_buf_t; cdecl; external;

(**
 * Resize the buffer
 * @param circle_buf pointer to a buffer
 * @param capacity the new capacity of the buffer
 * @return LV_RESULT_OK: the buffer is resized; LV_RESULT_INVALID: the buffer is not resized
 *)
function lv_circle_buf_resize(circle_buf: Plv_circle_buf_t; capacity: UInt32): lv_result_t; cdecl; external;

(**
 * Destroy a circle buffer
 * @param circle_buf pointer to buffer
 *)
procedure lv_circle_buf_destroy(circle_buf: Plv_circle_buf_t); cdecl; external;

(**
 * Get the size of the buffer
 * @param circle_buf pointer to buffer
 * @return the number of elements in the buffer
 *)
function lv_circle_buf_size(circle_buf: Plv_circle_buf_t): LongWord; cdecl; external;

(**
 * Get the capacity of the buffer
 * @param circle_buf pointer to buffer
 * @return the maximum number of elements in the buffer
 *)
function lv_circle_buf_capacity(circle_buf: Plv_circle_buf_t): LongWord; cdecl; external;

(**
 * Get the remaining space in the buffer
 * @param circle_buf pointer to buffer
 * @return the number of elements that can be written to the buffer
 *)
function lv_circle_buf_remain(circle_buf: Plv_circle_buf_t): LongWord; cdecl; external;

(**
 * Check if the buffer is empty
 * @param circle_buf pointer to buffer
 * @return true: the buffer is empty; false: the buffer is not empty
 *)
function lv_circle_buf_is_empty(circle_buf: Plv_circle_buf_t): Boolean; cdecl; external;

(**
 * Check if the buffer is full
 * @param circle_buf pointer to buffer
 * @return true: the buffer is full; false: the buffer is not full
 *)
function lv_circle_buf_is_full(circle_buf: Plv_circle_buf_t): Boolean; cdecl; external;

(**
 * Reset the buffer
 * @param circle_buf pointer to buffer
 * @return LV_RESULT_OK: the buffer is reset; LV_RESULT_INVALID: the buffer is not reset
 *)
procedure lv_circle_buf_reset(circle_buf: Plv_circle_buf_t); cdecl; external;

(**
 * Get the head of the buffer
 * @param circle_buf pointer to buffer
 * @return pointer to the head of the buffer
 *)
function lv_circle_buf_head(const circle_buf: Plv_circle_buf_t): Pointer; cdecl; external;

(**
 * Get the tail of the buffer
 * @param circle_buf pointer to buffer
 * @return pointer to the tail of the buffer
 *)
function lv_circle_buf_tail(const circle_buf: Plv_circle_buf_t): Pointer; cdecl; external;

(**
 * Read a value
 * @param circle_buf pointer to buffer
 * @param data pointer to a variable to store the read value
 * @return LV_RESULT_OK: the value is read; LV_RESULT_INVALID: the value is not read
 *)
function lv_circle_buf_read(circle_buf: Plv_circle_buf_t; data: Pointer): lv_result_t; cdecl; external;

(**
 * Write a value
 * @param circle_buf pointer to buffer
 * @param data pointer to the value to write
 * @return LV_RESULT_OK: the value is written; LV_RESULT_INVALID: the value is not written
 *)
function lv_circle_buf_write(circle_buf: Plv_circle_buf_t; const data: Pointer): lv_result_t; cdecl; external;

(**
 * Fill the buffer with values
 * @param circle_buf pointer to buffer
 * @param count the number of values to fill
 * @param fill_cb the callback function to fill the buffer
 * @param user_data
 * @return the number of values filled
 *)
function lv_circle_buf_fill(circle_buf: Plv_circle_buf_t; count: LongWord; fill_cb: lv_circle_buf_fill_cb_t; user_data: Pointer): LongWord; cdecl; external;

(**
 * Skip a value
 * @param circle_buf pointer to buffer
 * @return LV_RESULT_OK: the value is skipped; LV_RESULT_INVALID: the value is not skipped
 *)
function lv_circle_buf_skip(circle_buf: Plv_circle_buf_t): lv_result_t; cdecl; external;

(**
 * Peek a value
 * @param circle_buf pointer to buffer
 * @param data pointer to a variable to store the peeked value
 * @return LV_RESULT_OK: the value is peeked; LV_RESULT_INVALID: the value is not peeked
 *)
function lv_circle_buf_peek(const circle_buf: Plv_circle_buf_t; data: Pointer): lv_result_t; cdecl; external;

(**
 * Peek a value at an index
 * @param circle_buf pointer to buffer
 * @param index the index of the value to peek, if the index is greater than the size of the buffer, it will return looply.
 * @param data pointer to a variable to store the peeked value
 * @return LV_RESULT_OK: the value is peeked; LV_RESULT_INVALID: the value is not peeked
 *)
function lv_circle_buf_peek_at(const circle_buf: Plv_circle_buf_t; index: UInt32; data: Pointer): lv_result_t; cdecl; external;

(**
 * @brief Create a tree node
 * @param class_p pointer to a class of the node
 * @param parent pointer to the parent node (or NULL if it's the root node)
 * @return pointer to the new node
 *)
function lv_tree_node_create(const class_p: Plv_tree_class_t; parent: Plv_tree_node_t): Plv_tree_node_t; cdecl; external;

(**
 * @brief Delete a tree node and all its children recursively
 * @param node pointer to the node to delete
 *)
procedure lv_tree_node_delete(node: Plv_tree_node_t); cdecl; external;

(**
 * @brief Walk the tree recursively and call a callback function on each node
 * @param node pointer to the root node of the tree
 * @param mode LV_TREE_WALK_PRE_ORDER or LV_TREE_WALK_POST_ORDER
 * @param cb callback function to call on each node
 * @param bcb callback function to call before visiting a node
 * @param acb callback function to call after visiting a node
 * @param user_data user data to pass to the callback functions
 * @return true: traversal is finished; false: traversal broken
 *)
function lv_tree_walk(const node: Plv_tree_node_t;
                  mode: lv_tree_walk_mode_t;
                  cb: lv_tree_traverse_cb_t;
                  bcb: lv_tree_before_cb_t;
                  acb: lv_tree_after_cb_t;
                  user_data: Pointer): Boolean; cdecl; external;

(**
 * Get the theme assigned to the display of the object
 * @param obj       pointer to a theme object
 * @return          the theme of the object's display (can be NULL)
 *)
function lv_theme_get_from_obj(obj: Plv_obj_t): Plv_theme_t; cdecl; external;

(**
 * Apply the active theme on an object
 * @param obj pointer to an object
 *)
procedure lv_theme_apply(obj: Plv_obj_t); cdecl; external;

(**
 * Set a base theme for a theme.
 * The styles from the base them will be added before the styles of the current theme.
 * Arbitrary long chain of themes can be created by setting base themes.
 * @param new_theme pointer to theme which base should be set
 * @param parent pointer to the base theme
 *)
procedure lv_theme_set_parent(new_theme: Plv_theme_t; parent: Plv_theme_t); cdecl; external;

(**
 * Set an apply callback for a theme.
 * The apply callback is used to add styles to different objects
 * @param theme pointer to theme which callback should be set
 * @param apply_cb pointer to the callback
 *)
procedure lv_theme_set_apply_cb(theme: Plv_theme_t; apply_cb: lv_theme_apply_cb_t); cdecl; external;

(**
 * Get the small font of the theme
 * @param obj pointer to an object
 * @return pointer to the font
 *)
function lv_theme_get_font_small(obj: Plv_obj_t): Plv_font_t; cdecl; external;

(**
 * Get the normal font of the theme
 * @param obj pointer to an object
 * @return pointer to the font
 *)
function lv_theme_get_font_normal(obj: Plv_obj_t): Plv_font_t; cdecl; external;

(**
 * Get the subtitle font of the theme
 * @param obj pointer to an object
 * @return pointer to the font
 *)
function lv_theme_get_font_large(obj: Plv_obj_t): Plv_font_t; cdecl; external;

(**
 * Get the primary color of the theme
 * @param obj pointer to an object
 * @return the color
 *)
function lv_theme_get_color_primary(obj: Plv_obj_t): lv_color_t; cdecl; external;

(**
 * Get the secondary color of the theme
 * @param obj pointer to an object
 * @return the color
 *)
function lv_theme_get_color_secondary(obj: Plv_obj_t): lv_color_t; cdecl; external;



(**
 * Initialize LVGL library.
 * Should be called before any other LVGL related function.
 *)
procedure lv_init(); cdecl; external;

(**
 * Deinit the 'lv' library
 *)
procedure lv_deinit(); cdecl; external;

(**
 * Returns whether the 'lv' library is currently initialized
 *)
function lv_is_initialized(): Integer; cdecl; external;

(**
 * Create an image object
 * @param parent pointer to an object, it will be the parent of the new image
 * @return pointer to the created image
 *)
function lv_image_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the image data to display on the object
 * @param obj       pointer to an image object
 * @param src       1) pointer to an ::lv_image_dsc_t descriptor (converted by LVGL's image converter) (e.g. &my_img) or
 *                  2) path to an image file (e.g. "S:/dir/img.bin")or
 *                  3) a SYMBOL (e.g. LV_SYMBOL_OK)
 *)
procedure lv_image_set_src(obj: Plv_obj_t; const src: Pointer); cdecl; external;

(**
 * Set an offset for the source of an image so the image will be displayed from the new origin.
 * @param obj       pointer to an image
 * @param x         the new offset along x axis.
 *)
procedure lv_image_set_offset_x(obj: Plv_obj_t; x: Integer); cdecl; external;

(**
 * Set an offset for the source of an image.
 * so the image will be displayed from the new origin.
 * @param obj       pointer to an image
 * @param y         the new offset along y axis.
 *)
procedure lv_image_set_offset_y(obj: Plv_obj_t; y: Integer); cdecl; external;

(**
 * Set the rotation angle of the image.
 * The image will be rotated around the set pivot set by `lv_image_set_pivot()`
 * Note that indexed and alpha only images can't be transformed.
 * @param obj       pointer to an image object
 * @param angle     rotation in degree with 0.1 degree resolution (0..3600: clock wise)
 * @note            if image_align is `LV_IMAGE_ALIGN_STRETCH` or `LV_IMAGE_ALIGN_FIT`
 *                  rotation will be set to 0 automatically.
 *
 *)
procedure lv_image_set_rotation(obj: Plv_obj_t; angle: Integer); cdecl; external;

(**
 * Set the rotation center of the image.
 * The image will be rotated around this point.
 * x, y can be set with value of LV_PCT, lv_image_get_pivot will return the true pixel coordinate of pivot in this case.
 * @param obj       pointer to an image object
 * @param x         rotation center x of the image
 * @param y         rotation center y of the image
 *)
procedure lv_image_set_pivot(obj: Plv_obj_t; x: Integer; y: Integer); cdecl; external;

(**
 * Set the rotation horizontal center of the image.
 * @param obj       pointer to an image object
 * @param x         rotation center x of the image, or lv_pct()
 *)
procedure lv_image_set_pivot_x(obj: Plv_obj_t; x: Integer); cdecl; external;

(**
 * Set the rotation vertical center of the image.
 * @param obj       pointer to an image object
 * @param y         rotation center y of the image, or lv_pct()
 *)
procedure lv_image_set_pivot_y(obj: Plv_obj_t; y: Integer); cdecl; external;

(**
 * Set the zoom factor of the image.
 * Note that indexed and alpha only images can't be transformed.
 * @param obj       pointer to an image object
 * @param zoom      the zoom factor.  Example values:
 *                      - 256 or LV_SCALE_NONE:  no zoom
 *                      - <256:  scale down
 *                      - >256:  scale up
 *                      - 128:  half size
 *                      - 512:  double size
 *)
procedure lv_image_set_scale(obj: Plv_obj_t; zoom: Integer); cdecl; external;

(**
 * Set the horizontal zoom factor of the image.
 * Note that indexed and alpha only images can't be transformed.
 * @param obj       pointer to an image object
 * @param zoom      the zoom factor.  Example values:
 *                      - 256 or LV_SCALE_NONE:  no zoom
 *                      - <256:  scale down
 *                      - >256:  scale up
 *                      - 128:  half size
 *                      - 512:  double size
 *)
procedure lv_image_set_scale_x(obj: Plv_obj_t; zoom: Integer); cdecl; external;

(**
 * Set the vertical zoom factor of the image.
 * Note that indexed and alpha only images can't be transformed.
 * @param obj       pointer to an image object
 * @param zoom      the zoom factor.  Example values:
 *                      - 256 or LV_SCALE_NONE:  no zoom
 *                      - <256:  scale down
 *                      - >256:  scale up
 *                      - 128:  half size
 *                      - 512:  double size
 *)
procedure lv_image_set_scale_y(obj: Plv_obj_t; zoom: Integer); cdecl; external;

(**
 * Set the blend mode of an image.
 * @param obj           pointer to an image object
 * @param blend_mode    the new blend mode
 *)
procedure lv_image_set_blend_mode(obj: Plv_obj_t; blend_mode: Integer); cdecl; external;

(**
 * Enable/disable anti-aliasing for the transformations (rotate, zoom) or not.
 * The quality is better with anti-aliasing looks better but slower.
 * @param obj       pointer to an image object
 * @param antialias true: anti-aliased; false: not anti-aliased
 *)
procedure lv_image_set_antialias(obj: Plv_obj_t; antialias: Boolean); cdecl; external;

(**
 * Set the image object size mode.
 * @param obj       pointer to an image object
 * @param align     the new align mode.
 * @note            if image_align is `LV_IMAGE_ALIGN_STRETCH` or `LV_IMAGE_ALIGN_FIT`
 *                  rotation, scale and pivot will be overwritten and controlled internally.
 *)
procedure lv_image_set_inner_align(obj: Plv_obj_t; align: lv_image_align_t); cdecl; external;

(**
 * Set an A8 bitmap mask for the image.
 * @param obj       pointer to an image object
 * @param src       an lv_image_dsc_t bitmap mask source.
 *)
procedure lv_image_set_bitmap_map_src(obj: Plv_obj_t; const src: Plv_obj_t); cdecl; external;

(**
 * Get the source of the image
 * @param obj       pointer to an image object
 * @return          the image source (symbol, file name or ::lv-img_dsc_t for C arrays)
 *)
function lv_image_get_src(obj: Plv_obj_t): Pointer; cdecl; external;

(**
 * Get the offset's x attribute of the image object.
 * @param obj       pointer to an image
 * @return          offset X value.
 *)
function lv_image_get_offset_x(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the offset's y attribute of the image object.
 * @param obj       pointer to an image
 * @return          offset Y value.
 *)
function lv_image_get_offset_y(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the rotation of the image.
 * @param obj       pointer to an image object
 * @return          rotation in 0.1 degrees (0..3600)
 * @note            if image_align is `LV_IMAGE_ALIGN_STRETCH` or  `LV_IMAGE_ALIGN_FIT`
 *                  rotation will be set to 0 automatically.
 *)
function lv_image_get_rotation(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the pivot (rotation center) of the image.
 * If pivot is set with LV_PCT, convert it to px before return.
 * @param obj       pointer to an image object
 * @param pivot     store the rotation center here
 *)
procedure lv_image_get_pivot(obj: Plv_obj_t; pivot: Plv_obj_t); cdecl; external;

(**
 * Get the zoom factor of the image.
 * @param obj       pointer to an image object
 * @return          zoom factor (256: no zoom)
 *)
function lv_image_get_scale(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the horizontal zoom factor of the image.
 * @param obj       pointer to an image object
 * @return          zoom factor (256: no zoom)
 *)
function lv_image_get_scale_x(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the vertical zoom factor of the image.
 * @param obj       pointer to an image object
 * @return          zoom factor (256: no zoom)
 *)
function lv_image_get_scale_y(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the width of an image before any transformations.
 * @param obj Pointer to an image object.
 * @return The width of the image.
 *)
function lv_image_get_src_width(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the height of an image before any transformations.
 * @param obj Pointer to an image object.
 * @return The height of the image.
 *)
function lv_image_get_src_height(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the transformed width of an image object.
 * @param obj Pointer to an image object.
 * @return The transformed width of the image.
 *)
function lv_image_get_transformed_width(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the transformed height of an image object.
 * @param obj Pointer to an image object.
 * @return The transformed height of the image.
 *)
function lv_image_get_transformed_height(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the current blend mode of the image
 * @param obj       pointer to an image object
 * @return          the current blend mode
 *)
function lv_image_get_blend_mode(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get whether the transformations (rotate, zoom) are anti-aliased or not
 * @param obj       pointer to an image object
 * @return          true: anti-aliased; false: not anti-aliased
 *)
function lv_image_get_antialias(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the size mode of the image
 * @param obj       pointer to an image object
 * @return          element of `lv_image_align_t`
 *)
function lv_image_get_inner_align(obj: Plv_obj_t): lv_image_align_t; cdecl; external;

(**
 * Get the bitmap mask source.
 * @param obj       pointer to an image object
 * @return          an lv_image_dsc_t bitmap mask source.
 *)
function lv_image_get_bitmap_map_src(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Bind a pointer Subject to an Image's source.
 * @param obj       pointer to Image
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_image_bind_src(): Plv_obj_t; cdecl; external;

(**
 * Create an animation image objects
 * @param parent pointer to an object, it will be the parent of the new button
 * @return pointer to the created animation image object
 *)
function lv_animimg_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the image animation images source.
 * @param obj       pointer to an animation image object
 * @param dsc       pointer to a series images
 * @param num       images' number
 *)
procedure lv_animimg_set_src(obj: Plv_obj_t; dsc: PPointer; num: NativeUInt); cdecl; external;

(**
 *  Set the images source for flip playback of animation image.
 * @param obj       pointer to an animation image object
 * @param dsc       pointer to a series images
 * @param num       images' number
 *)
procedure lv_animimg_set_src_reverse(obj: Plv_obj_t; dsc: PPointer; num: NativeUInt); cdecl; external;

(**
 * Startup the image animation.
 * @param obj   pointer to an animation image object
 *)
procedure lv_animimg_start(obj: Plv_obj_t); cdecl; external;

(**
 * Delete the image animation.
 * @param obj   pointer to an animation image object
 *)
function lv_animimg_delete(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Set the image animation duration time. unit:ms
 * @param obj       pointer to an animation image object
 * @param duration  the duration in milliseconds
 *)
procedure lv_animimg_set_duration(obj: Plv_obj_t; duration: LongWord); cdecl; external;

(**
 * Set the image animation repeatedly play times.
 * @param obj       pointer to an animation image object
 * @param count     the number of times to repeat the animation
 *)
procedure lv_animimg_set_repeat_count(obj: Plv_obj_t; count: LongWord); cdecl; external;

(**
 * Make the image animation to play back to when the forward direction is ready.
 * @param obj   pointer to an animation image object
 * @param duration   the duration of the playback image animation in milliseconds. 0: disable playback
 *)
procedure lv_animimg_set_reverse_duration(obj: Plv_obj_t; duration: LongWord); cdecl; external;

(**
 * Make the image animation to play back to when the forward direction is ready.
 * @param obj   pointer to an animation image object
 * @param duration   delay in milliseconds before starting the playback image animation.
 *)
procedure lv_animimg_set_reverse_delay(obj: Plv_obj_t; duration: LongWord); cdecl; external;

(**
 * Set a function call when the animation image really starts (considering `delay`)
 * @param obj   pointer to an animation image object
 * @param start_cb   a function call when the animation is start
 *)
procedure lv_animimg_set_start_cb(obj: Plv_obj_t; start_cb: Integer); cdecl; external;

(**
 * Set a function call when the animation is completed
 * @param obj pointer to an animation image object
 * @param completed_cb  a function call when the animation is completed
 *)
procedure lv_animimg_set_completed_cb(obj: Plv_obj_t; completed_cb: Integer); cdecl; external;

(**
 * Get the image animation images source.
 * @param obj   pointer to an animation image object
 * @return a     pointer that will point to a series images
 *)
function lv_animimg_get_src(obj: Plv_obj_t): PPointer; cdecl; external;

(**
 * Get the image animation images source.
 * @param obj   pointer to an animation image object
 * @return      the number of source images
 *)
function lv_animimg_get_src_count(obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the image animation duration time. unit:ms
 * @param obj   pointer to an animation image object
 * @return      the animation duration time
 *)
function lv_animimg_get_duration(obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the image animation repeat play times.
 * @param obj   pointer to an animation image object
 * @return      the repeat count
 *)
function lv_animimg_get_repeat_count(obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the image animation underlying animation.
 * @param obj   pointer to an animation image object
 * @return      the animation reference
 *)
function lv_animimg_get_anim(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create an arc object
 * @param parent    pointer to an object, it will be the parent of the new arc
 * @return          pointer to the created arc
 *)
function lv_arc_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the start angle of an arc. 0 deg: right, 90 bottom, etc.
 * @param obj       pointer to an arc object
 * @param start     the start angle. (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arc_set_start_angle(obj: Plv_obj_t; start: Integer); cdecl; external;

(**
 * Set the end angle of an arc. 0 deg: right, 90 bottom, etc.
 * @param obj       pointer to an arc object
 * @param end       the end angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arc_set_end_angle(obj: Plv_obj_t; &end: Integer); cdecl; external;

(**
 * Set the start and end angles
 * @param obj       pointer to an arc object
 * @param start     the start angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 * @param end       the end angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arc_set_angles(obj: Plv_obj_t; start: Integer; &end: Integer); cdecl; external;

(**
 * Set the start angle of an arc background. 0 deg: right, 90 bottom, etc.
 * @param obj       pointer to an arc object
 * @param start     the start angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arc_set_bg_start_angle(obj: Plv_obj_t; start: Integer); cdecl; external;

(**
 * Set the start angle of an arc background. 0 deg: right, 90 bottom etc.
 * @param obj       pointer to an arc object
 * @param end       the end angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arc_set_bg_end_angle(obj: Plv_obj_t; &end: Integer); cdecl; external;

(**
 * Set the start and end angles of the arc background
 * @param obj       pointer to an arc object
 * @param start     the start angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 * @param end       the end angle  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arc_set_bg_angles(obj: Plv_obj_t; start: Integer; &end: Integer); cdecl; external;

(**
 * Set the rotation for the whole arc
 * @param obj           pointer to an arc object
 * @param rotation      rotation angle
 *)
procedure lv_arc_set_rotation(obj: Plv_obj_t; rotation: Integer); cdecl; external;

(**
 * Set in which direction the indicator should grow.
 * @param obj       pointer to arc object
 * @param type      arc's mode
 *)
procedure lv_arc_set_mode(obj: Plv_obj_t; &type: lv_arc_mode_t); cdecl; external;

(**
 * Set a new value on the arc
 * @param obj       pointer to an arc object
 * @param value     new value
 *)
procedure lv_arc_set_value(obj: Plv_obj_t; value: Integer); cdecl; external;

(**
 * Set minimum and the maximum values of an arc
 * @param obj       pointer to the arc object
 * @param min       minimum value
 * @param max       maximum value
 *)
procedure lv_arc_set_range(obj: Plv_obj_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set the minimum values of an arc
 * @param obj       pointer to the arc object
 * @param min       minimum value
 *)
procedure lv_arc_set_min_value(obj: Plv_obj_t; min: Integer); cdecl; external;

(**
 * Set the maximum values of an arc
 * @param obj       pointer to the arc object
 * @param max       maximum value
 *)
procedure lv_arc_set_max_value(obj: Plv_obj_t; max: Integer); cdecl; external;

(**
 * Set a change rate to limit the speed how fast the arc should reach the pressed point.
 * @param obj       pointer to an arc object
 * @param rate      the change rate
 *)
procedure lv_arc_set_change_rate(obj: Plv_obj_t; rate: Integer); cdecl; external;

(**
 * Set an offset angle for the knob
 * @param obj       pointer to an arc object
 * @param offset    knob offset from main arc in degrees
 *)
procedure lv_arc_set_knob_offset(obj: Plv_obj_t; offset: Integer); cdecl; external;

(**
 * Get the start angle of an arc.
 * @param obj       pointer to an arc object
 * @return          the start angle [0..360]  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
function lv_arc_get_angle_start(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the end angle of an arc.
 * @param obj       pointer to an arc object
 * @return          the end angle [0..360]  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
function lv_arc_get_angle_end(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the start angle of an arc background.
 * @param obj       pointer to an arc object
 * @return          the  start angle [0..360]  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
function lv_arc_get_bg_angle_start(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the end angle of an arc background.
 * @param obj       pointer to an arc object
 * @return          the end angle [0..360]  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
function lv_arc_get_bg_angle_end(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the value of an arc
 * @param obj       pointer to an arc object
 * @return          the value of the arc
 *)
function lv_arc_get_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the minimum value of an arc
 * @param obj       pointer to an arc object
 * @return          the minimum value of the arc
 *)
function lv_arc_get_min_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the maximum value of an arc
 * @param obj       pointer to an arc object
 * @return          the maximum value of the arc
 *)
function lv_arc_get_max_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get whether the arc is type or not.
 * @param obj       pointer to an arc object
 * @return          arc's mode
 *)
function lv_arc_get_mode(const obj: Plv_obj_t): lv_arc_mode_t; cdecl; external;

(**
 * Get the rotation for the whole arc
 * @param obj       pointer to an arc object
 * @return          arc's current rotation
 *)
function lv_arc_get_rotation(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the current knob angle offset
 * @param obj       pointer to an arc object
 * @return          arc's current knob offset
 *)
function lv_arc_get_knob_offset(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Bind an integer subject to an Arc's value.
 * @param obj       pointer to Arc
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_arc_bind_value(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Align an object to the current position of the arc (knob)
 * @param obj           pointer to an arc object
 * @param obj_to_align  pointer to an object to align
 * @param r_offset      consider the radius larger with this value (< 0: for smaller radius)
 *)
procedure lv_arc_align_obj_to_angle(const obj: Plv_obj_t; obj_to_align: Plv_obj_t; r_offset: Integer); cdecl; external;

(**
 * Rotate an object to the current position of the arc (knob)
 * @param obj            pointer to an arc object
 * @param obj_to_rotate  pointer to an object to rotate
 * @param r_offset       consider the radius larger with this value (< 0: for smaller radius)
 *)
procedure lv_arc_rotate_obj_to_angle(const obj: Plv_obj_t; obj_to_rotate: Plv_obj_t; r_offset: Integer); cdecl; external;

(**
 * Create an arc label object
 * @param parent    pointer to an object, it will be the parent of the new arc label
 * @return          pointer to the created arc label
 *)
function lv_arclabel_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the text of the arc label.
 *
 * This function sets the text displayed by an arc label object.
 *
 * @param obj       Pointer to the arc label object.
 * @param text      Pointer to a null-terminated string containing the new text for the label.
 *)
procedure lv_arclabel_set_text(obj: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Sets a new static text for the arc label or refreshes it with the current text.
 * The 'text' must remain valid in memory; the arc label does not manage its lifecycle.
 *
 * @param obj       Pointer to the arc label object.
 * @param text      Pointer to the new text. If NULL, the label is refreshed with its current text.
 *)
procedure lv_arclabel_set_text_static(obj: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set the start angle of an arc. 0 deg: right, 90 bottom, etc.
 * @param obj       pointer to an arc label object
 * @param start     the start angle. (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arclabel_set_angle_start(obj: Plv_obj_t; start: Integer); cdecl; external;

(**
 * Set the end angle of an arc. 0 deg: right, 90 bottom, etc.
 * @param obj       pointer to an arc label object
 * @param size      the angle size (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
procedure lv_arclabel_set_angle_size(obj: Plv_obj_t; size: Integer); cdecl; external;

(**
 * Set the rotation for the whole arc
 * @param obj       pointer to an arc label object
 * @param offset    rotation angle
 *)
procedure lv_arclabel_set_offset(obj: Plv_obj_t; offset: Integer); cdecl; external;

(**
 * Set the type of arc.
 * @param obj       pointer to and arc label object
 * @param dir      arc label's direction
 *)
procedure lv_arclabel_set_dir(obj: Plv_obj_t; dir: lv_arclabel_dir_t); cdecl; external;

(**
 * Enable the recoloring by in-line commands
 * @param obj       pointer to an arc label object
 * @param en        true: enable recoloring, false: disable
 * Example: "This is a #ff0000 red# word"
 *)
procedure lv_arclabel_set_recolor(obj: Plv_obj_t; en: Boolean); cdecl; external;

(**
 * Set the radius for an arc label object.
 *
 * @param obj       pointer to the arc label object.
 * @param radius    The radius value to set for the label's curvature, in pixels.
 *)
procedure lv_arclabel_set_radius(obj: Plv_obj_t; radius: Integer); cdecl; external;

(**
 * Set the center offset x for an arc label object.
 * @param obj       pointer to an arc label object
 * @param x         the x offset
 *)
procedure lv_arclabel_set_center_offset_x(obj: Plv_obj_t; x: Integer); cdecl; external;

(**
 * Set the center offset y for an arc label object.
 * @param obj       pointer to an arc label object
 * @param y         the y offset
 *)
procedure lv_arclabel_set_center_offset_y(obj: Plv_obj_t; y: Integer); cdecl; external;

(**
 * Set the text vertical alignment for an arc label object.
 * @param obj       pointer to an arc label object
 * @param align     the vertical alignment
 *)
procedure lv_arclabel_set_text_vertical_align(obj: Plv_obj_t; align: lv_arclabel_text_align_t); cdecl; external;

(**
 * Set the text horizontal alignment for an arc label object.
 * @param obj       pointer to an arc label object
 * @param align     the horizontal alignment
 *)
procedure lv_arclabel_set_text_horizontal_align(obj: Plv_obj_t; align: lv_arclabel_text_align_t); cdecl; external;

(**
 * Get the start angle of an arc label.
 * @param obj       pointer to an arc label object
 * @return          the start angle [0..360]  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
function lv_arclabel_get_angle_start(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the angle size of an arc label.
 * @param obj       pointer to an arc label object
 * @return          the end angle [0..360]  (if `LV_USE_FLOAT` is enabled it can be fractional too.)
 *)
function lv_arclabel_get_angle_size(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get whether the arc label is type or not.
 * @param obj       pointer to an arc label object
 * @return          arc label's direction
 *)
function lv_arclabel_get_dir(const obj: Plv_obj_t): lv_arclabel_dir_t; cdecl; external;

(**
 * Enable the recoloring by in-line commands
 *
 * @see lv_arclabel_set_recolor
 *
 * @param obj       pointer to a label object
 * @return          true: enable recoloring, false: disable
 *)
function lv_arclabel_get_recolor(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the text of the arc label.
 * @param obj       pointer to an arc label object
 * @return          the radius of the arc label
 *)
function lv_arclabel_get_radius(obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the center offset x for an arc label object.
 * @param obj       pointer to an arc label object
 * @return          the x offset
 *)
function lv_arclabel_get_center_offset_x(obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the center offset y for an arc label object.
 * @param obj       pointer to an arc label object
 * @return          the y offset
 *)
function lv_arclabel_get_center_offset_y(obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the text vertical alignment for an arc label object.
 * @param obj       pointer to an arc label object
 * @return          the vertical alignment
 *)
function lv_arclabel_get_text_vertical_align(obj: Plv_obj_t): lv_arclabel_text_align_t; cdecl; external;

(**
 * Get the text horizontal alignment for an arc label object.
 * @param obj       pointer to an arc label object
 * @return          the horizontal alignment
 *)
function lv_arclabel_get_text_horizontal_align(obj: Plv_obj_t): lv_arclabel_text_align_t; cdecl; external;

(**
 * Create a label object
 * @param parent    pointer to an object, it will be the parent of the new label.
 * @return          pointer to the created button
 *)
function lv_label_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set a new text for a label. Memory will be allocated to store the text by the label.
 * @param obj           pointer to a label object
 * @param text          '\0' terminated character string. NULL to refresh with the current text.
 * @note If `LV_USE_ARABIC_PERSIAN_CHARS` is enabled the text will be modified to have the correct Arabic
 * characters in it.
 *)
procedure lv_label_set_text(obj: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set a new formatted text for a label. Memory will be allocated to store the text by the label.
 * @param obj           pointer to a label object
 * @param fmt           `printf`-like format string
 * Example:
 * @code
 * lv_label_set_text_fmt(label1, "%d user", user_num);
 * @endcode
 * @note If `LV_USE_ARABIC_PERSIAN_CHARS` is enabled the text will be modified to have the correct Arabic characters in it.
 *)
procedure lv_label_set_text_fmt(obj: Plv_obj_t; const fmt: AnsiString; user_num: Integer); cdecl; external;

(**
 * Set a new formatted text for a label. Memory will be allocated to store the text by the label.
 * @param obj           pointer to a label object
 * @param fmt           `printf`-like format string
 * @param args          variadic arguments list
 *
 * Example:
 * @code
 * va_list args;
 * va_start(args, fmt);
 * lv_label_set_text_vfmt(label1, fmt, args);
 * va_end(args);
 * @endcode
 * @note It ignores `LV_USE_ARABIC_PERSIAN_CHARS`
 *)
procedure lv_label_set_text_vfmt(obj: Plv_obj_t; const fmt: AnsiString; args: Integer); cdecl; external;

(**
 * Set a static text. It will not be saved by the label so the 'text' variable
 * has to be 'alive' while the label exists.
 * @param obj           pointer to a label object
 * @param text          pointer to a text. NULL to refresh with the current text.
 * @note It ignores `LV_USE_ARABIC_PERSIAN_CHARS`
 *)
procedure lv_label_set_text_static(obj: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set the behavior of the label with text longer than the object size
 * @param obj           pointer to a label object
 * @param long_mode     the new mode from 'lv_label_long_mode' enum.
 *                      In LV_LONG_WRAP/DOT/SCROLL/SCROLL_CIRC the size of the label should be set AFTER this function
 *)
procedure lv_label_set_long_mode(obj: Plv_obj_t; long_mode: lv_label_long_mode_t); cdecl; external;

(**
 * Set where text selection should start
 * @param obj       pointer to a label object
 * @param index     character index from where selection should start. `LV_LABEL_TEXT_SELECTION_OFF` for no selection
 *)
procedure lv_label_set_text_selection_start(obj: Plv_obj_t; index: Integer); cdecl; external;

(**
 * Set where text selection should end
 * @param obj       pointer to a label object
 * @param index     character index where selection should end. `LV_LABEL_TEXT_SELECTION_OFF` for no selection
 *)
procedure lv_label_set_text_selection_end(obj: Plv_obj_t; index: Integer); cdecl; external;

(**
 * Enable the recoloring by in-line commands
 * @param obj           pointer to a label object
 * @param en            true: enable recoloring, false: disable
 * Example: "This is a #ff0000 red# word"
 *)
procedure lv_label_set_recolor(obj: Plv_obj_t; en: Boolean); cdecl; external;

(**
 * Get the text of a label
 * @param obj       pointer to a label object
 * @return          the text of the label
 *)
function lv_label_get_text(const obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the long mode of a label
 * @param obj       pointer to a label object
 * @return          the current long mode
 *)
function lv_label_get_long_mode(const obj: Plv_obj_t): lv_label_long_mode_t; cdecl; external;

(**
 * Get the relative x and y coordinates of a letter
 * @param obj       pointer to a label object
 * @param char_id   index of the character [0 ... text length - 1].
 *                  Expressed in character index, not byte index (different in UTF-8)
 * @param pos       store the result here (E.g. index = 0 gives 0;0 coordinates if the text if aligned to the left)
 *)
procedure lv_label_get_letter_pos(const obj: Plv_obj_t; char_id: Integer; pos: Plv_obj_t); cdecl; external;

(**
 * Get the index of letter on a relative point of a label.
 * @param obj       pointer to label object
 * @param pos_in    pointer to point with coordinates on a the label
 * @param bidi      whether to use bidi processed
 * @return          The index of the letter on the 'pos_p' point (E.g. on 0;0 is the 0. letter if aligned to the left)
 *                  Expressed in character index and not byte index (different in UTF-8)
 *)
function lv_label_get_letter_on(const obj: Plv_obj_t; pos_in: Plv_point_t; bidi: Boolean): LongWord; cdecl; external;

(**
 * Check if a character is drawn under a point.
 * @param obj       pointer to a label object
 * @param posche    Point to check for character under
 * @return          whether a character is drawn under the point
 *)
function lv_label_is_char_under_pos(const obj: Plv_obj_t; posche: Plv_point_t): Boolean; cdecl; external;

(**
 * @brief Get the selection start index.
 * @param obj       pointer to a label object.
 * @return          selection start index. `LV_LABEL_TEXT_SELECTION_OFF` if nothing is selected.
 *)
function lv_label_get_text_selection_start(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * @brief Get the selection end index.
 * @param obj       pointer to a label object.
 * @return          selection end index. `LV_LABEL_TXT_SEL_OFF` if nothing is selected.
 *)
function lv_label_get_text_selection_end(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * @brief Get the recoloring attribute
 * @param obj       pointer to a label object.
 * @return          true: recoloring is enabled, false: recoloring is disabled
 *)
function lv_label_get_recolor(obj: Plv_obj_t): Boolean cdecl; external;

(**
 * Bind an integer, string, or pointer Subject to a Label.
 * @param obj       pointer to Label
 * @param subject   pointer to Subject
 * @param fmt       optional printf-like format string with 1 format specifier (e.g. "%d Â°C")
 *                  or NULL to bind to the value directly.
 * @return          pointer to newly-created Observer
 * @note            If `fmt == NULL` strings and pointers (`\0` terminated string) will be shown
 *                  as text as they are, integers as %d, floats as %0.1f
 *)
function lv_label_bind_text(): Plv_obj_t; cdecl; external;

(**
 * Insert a text to a label. The label text cannot be static.
 * @param obj       pointer to a label object
 * @param pos       character index to insert. Expressed in character index and not byte index.
 *                  0: before first char. LV_LABEL_POS_LAST: after last char.
 * @param txt       pointer to the text to insert
 *)
procedure lv_label_ins_text(obj: Plv_obj_t; pos: Integer; const txt: AnsiString); cdecl; external;

(**
 * Delete characters from a label. The label text cannot be static.
 * @param obj       pointer to a label object
 * @param pos       character index from where to cut. Expressed in character index and not byte index.
 *                  0: start in front of the first character
 * @param cnt       number of characters to cut
 *)
procedure lv_label_cut_text(obj: Plv_obj_t; pos: Integer; cnt: Integer); cdecl; external;

(**
 * Create a bar object
 * @param parent        pointer to an object, it will be the parent of the new bar
 * @return              pointer to the created bar
 *)
function lv_bar_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set a new value on the bar
 * @param obj           pointer to a bar object
 * @param value         new value
 * @param anim          LV_ANIM_ON: set the value with an animation; LV_ANIM_OFF: change the value immediately
 *)
procedure lv_bar_set_value(obj: Plv_obj_t; value: Integer; anim: lv_anim_enable_t); cdecl; external;

(**
 * Set a new start value on the bar
 * @param obj             pointer to a bar object
 * @param start_value     new start value
 * @param anim            LV_ANIM_ON: set the value with an animation; LV_ANIM_OFF: change the value immediately
 *)
procedure lv_bar_set_start_value(obj: Plv_obj_t; start_value: Integer; anim: lv_anim_enable_t); cdecl; external;

(**
 * Set minimum and the maximum values of a bar
 * @param obj       pointer to the bar object
 * @param min       minimum value
 * @param max       maximum value
 * @note If min is greater than max, the drawing direction becomes to the opposite direction.
 *)
procedure lv_bar_set_range(obj: Plv_obj_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set minimum value of a bar
 * @param obj       pointer to the bar object
 * @param min       minimum value
 *)
procedure lv_bar_set_min_value(obj: Plv_obj_t; min: Integer); cdecl; external;

(**
 * Set maximum value of a bar
 * @param obj       pointer to the bar object
 * @param max       maximum value
 *)
procedure lv_bar_set_max_value(obj: Plv_obj_t; max: Integer); cdecl; external;

(**
 * Set the type of bar.
 * @param obj       pointer to bar object
 * @param mode      bar type from `lv_bar_mode_t`
 *)
procedure lv_bar_set_mode(obj: Plv_obj_t; mode: lv_bar_mode_t); cdecl; external;

(**
 * Set the orientation of bar.
 * @param obj           pointer to bar object
 * @param orientation   bar orientation from `lv_bar_orientation_t`
 *)
procedure lv_bar_set_orientation(obj: Plv_obj_t; orientation: lv_bar_orientation_t); cdecl; external;

(**
 * Get the value of a bar
 * @param obj       pointer to a bar object
 * @return          the value of the bar
 *)
function lv_bar_get_value(obj: Plv_obj_t): Integer; cdecl;  external;

(**
 * Get the start value of a bar
 * @param obj       pointer to a bar object
 * @return          the start value of the bar
 *)
function lv_bar_get_start_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the minimum value of a bar
 * @param obj       pointer to a bar object
 * @return          the minimum value of the bar
 *)
function lv_bar_get_min_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the maximum value of a bar
 * @param obj       pointer to a bar object
 * @return          the maximum value of the bar
 *)
function lv_bar_get_max_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the type of bar.
 * @param obj       pointer to bar object
 * @return          bar type from `lv_bar_mode_t`
 *)
function lv_bar_get_mode(obj: Plv_obj_t): lv_bar_mode_t; cdecl; external;

(**
 * Get the orientation of bar.
 * @param obj       pointer to bar object
 * @return          bar orientation from `lv_bar_orientation_t`
 *)
function lv_bar_get_orientation(obj: Plv_obj_t): lv_bar_orientation_t; cdecl; external;

(**
 * Give the bar is in symmetrical mode or not
 * @param obj       pointer to bar object
 * @return          true: in symmetrical mode false : not in
 *)
function lv_bar_is_symmetrical(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Bind an integer or float Subject to a Bar's value.
 * @param obj       pointer to Bar
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_bar_bind_value(): Plv_obj_t; cdecl; external;

(**
 * Create a button object
 * @param parent    pointer to an object, it will be the parent of the new button
 * @return          pointer to the created button
 *)
function lv_button_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a button matrix object
 * @param parent    pointer to an object, it will be the parent of the new button matrix
 * @return          pointer to the created button matrix
 *)
function lv_buttonmatrix_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set a new map. Buttons will be created/deleted according to the map. The
 * button matrix keeps a reference to the map and so the string array must not
 * be deallocated during the life of the matrix.
 * @param obj       pointer to a button matrix object
 * @param map       pointer a string array. The last string has to be: "". Use "\n" to make a line break.
 *)
procedure lv_buttonmatrix_set_map(obj: Plv_obj_t; map: PAnsiString); cdecl; external;

(**
 * Set the button control map (hidden, disabled etc.) for a button matrix.
 * The control map array will be copied and so may be deallocated after this
 * function returns.
 * @param obj       pointer to a button matrix object
 * @param ctrl_map  pointer to an array of `lv_button_ctrl_t` control bytes. The
 *                  length of the array and position of the elements must match
 *                  the number and order of the individual buttons (i.e. excludes
 *                  newline entries).
 *                  An element of the map should look like e.g.:
 *                 `ctrl_map[0] = width | LV_BUTTONMATRIX_CTRL_NO_REPEAT |  LV_BUTTONMATRIX_CTRL_TGL_ENABLE`
 *)
procedure lv_buttonmatrix_set_ctrl_map(obj: Plv_obj_t; ctrl_map: Plv_buttonmatrix_ctrl_t); cdecl; external;

(**
 * Set the selected buttons
 * @param obj        pointer to button matrix object
 * @param btn_id     0 based index of the button to modify. (Not counting new lines)
 *)
procedure lv_buttonmatrix_set_selected_button(obj: Plv_obj_t; btn_id: Integer); cdecl; external;

(**
 * Set the attributes of a button of the button matrix
 * @param obj       pointer to button matrix object
 * @param btn_id    0 based index of the button to modify. (Not counting new lines)
 * @param ctrl      OR-ed attributes. E.g. `LV_BUTTONMATRIX_CTRL_NO_REPEAT | LV_BUTTONMATRIX_CTRL_CHECKABLE`
 *)
procedure lv_buttonmatrix_set_button_ctrl(obj: Plv_obj_t; btn_id: Integer; ctrl: lv_buttonmatrix_ctrl_t); cdecl; external;

(**
 * Clear the attributes of a button of the button matrix
 * @param obj       pointer to button matrix object
 * @param btn_id    0 based index of the button to modify. (Not counting new lines)
 * @param ctrl      OR-ed attributes. E.g. `LV_BUTTONMATRIX_CTRL_NO_REPEAT | LV_BUTTONMATRIX_CTRL_CHECKABLE`
 *)
procedure lv_buttonmatrix_clear_button_ctrl(obj: Plv_obj_t; btn_id: Integer; ctrl: lv_buttonmatrix_ctrl_t); cdecl; external;

(**
 * Set attributes of all buttons of a button matrix
 * @param obj       pointer to a button matrix object
 * @param ctrl      attribute(s) to set from `lv_buttonmatrix_ctrl_t`. Values can be ORed.
 *)
procedure lv_buttonmatrix_set_button_ctrl_all(obj: Plv_obj_t; ctrl: lv_buttonmatrix_ctrl_t); cdecl; external;

(**
 * Clear the attributes of all buttons of a button matrix
 * @param obj       pointer to a button matrix object
 * @param ctrl      attribute(s) to set from `lv_buttonmatrix_ctrl_t`. Values can be ORed.
 *)
procedure lv_buttonmatrix_clear_button_ctrl_all(obj: Plv_obj_t; ctrl: lv_buttonmatrix_ctrl_t); cdecl; external;

(**
 * Set a single button's relative width.
 * This method will cause the matrix be regenerated and is a relatively
 * expensive operation. It is recommended that initial width be specified using
 * `lv_buttonmatrix_set_ctrl_map` and this method only be used for dynamic changes.
 * @param obj       pointer to button matrix object
 * @param btn_id    0 based index of the button to modify.
 * @param width     relative width compared to the buttons in the same row. [1..15]
 *)
procedure lv_buttonmatrix_set_button_width(obj: Plv_obj_t; btn_id: Integer; width: Integer); cdecl; external;

(**
 * Make the button matrix like a selector widget (only one button may be checked at a time).
 * `LV_BUTTONMATRIX_CTRL_CHECKABLE` must be enabled on the buttons to be selected using
 * `lv_buttonmatrix_set_ctrl()` or `lv_buttonmatrix_set_button_ctrl_all()`.
 * @param obj       pointer to a button matrix object
 * @param en        whether "one check" mode is enabled
 *)
procedure lv_buttonmatrix_set_one_checked(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Get the current map of a button matrix
 * @param obj       pointer to a button matrix object
 * @return          the current map
 *)
function lv_buttonmatrix_get_map(const obj: Plv_obj_t): PAnsiString; cdecl;  external;

(**
 * Get the index of the lastly "activated" button by the user (pressed, released, focused etc)
 * Useful in the `event_cb` to get the text of the button, check if hidden etc.
 * @param obj       pointer to button matrix object
 * @return          index of the last released button (LV_BUTTONMATRIX_BUTTON_NONE: if unset)
 *)
function lv_buttonmatrix_get_selected_button(const obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the button's text
 * @param obj       pointer to button matrix object
 * @param btn_id    the index a button not counting new line characters.
 * @return          text of btn_index` button
 *)
function lv_buttonmatrix_get_button_text(const obj: Plv_obj_t; btn_id: Integer): AnsiString; cdecl; external;

(**
 * Get the whether a control value is enabled or disabled for button of a button matrix
 * @param obj       pointer to a button matrix object
 * @param btn_id    the index of a button not counting new line characters.
 * @param ctrl      control values to check (ORed value can be used)
 * @return          true: the control attribute is enabled false: disabled
 *)
function lv_buttonmatrix_has_button_ctrl(obj: Plv_obj_t; btn_id: LongWord; ctrl: lv_buttonmatrix_ctrl_t): Boolean; cdecl; external;

(**
 * Tell whether "one check" mode is enabled or not.
 * @param obj       Button matrix object
 * @return          true: "one check" mode is enabled; false: disabled
 *)
function lv_buttonmatrix_get_one_checked(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Create a calendar widget
 * @param parent    pointer to an object, it will be the parent of the new calendar
 * @return          pointer the created calendar
 *)
function lv_calendar_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the today's year, month and day at once
 * @param obj  pointer to a calendar object
 * @param year      today's year
 * @param month     today's month [1..12]
 * @param day       today's day [1..31]
 *)
procedure lv_calendar_set_today_date(obj: Plv_obj_t; year: Integer; month: Integer; day: Integer); cdecl; external;

(**
 * Set the today's year
 * @param obj  pointer to a calendar object
 * @param year      today's year
 *)
procedure lv_calendar_set_today_year(obj: Plv_obj_t; year: Integer); cdecl; external;

(**
 * Set the today's year
 * @param obj  pointer to a calendar object
 * @param month     today's month [1..12]
 *)
procedure lv_calendar_set_today_month(obj: Plv_obj_t; month: Integer); cdecl; external;

(**
 * Set the today's year
 * @param obj  pointer to a calendar object
 * @param day       today's day [1..31]
 *)
procedure lv_calendar_set_today_day(obj: Plv_obj_t; day: Integer); cdecl; external;

(**
 * Set the currently shown year and month at once
 * @param obj           pointer to a calendar object
 * @param year          shown year
 * @param month         shown month [1..12]
 *)
procedure lv_calendar_set_month_shown(obj: Plv_obj_t; year: Integer; month: Integer); cdecl; external;

(**
 * Set the currently shown year
 * @param obj           pointer to a calendar object
 * @param year          shown year
 *)
procedure lv_calendar_set_shown_year(obj: Plv_obj_t; year: Integer); cdecl; external;

(**
 * Set the currently shown month
 * @param obj           pointer to a calendar object
 * @param month         shown month [1..12]
 *)
procedure lv_calendar_set_shown_month(obj: Plv_obj_t; month: Integer); cdecl; external;

(**
 * Set the highlighted dates
 * @param obj           pointer to a calendar object
 * @param highlighted   pointer to an `lv_calendar_date_t` array containing the dates.
 *                      Only the pointer will be saved so this variable can't be local which will be destroyed later.
 * @param date_num number of dates in the array
 *)
procedure lv_calendar_set_highlighted_dates(obj: Plv_obj_t; highlighted: Plv_calendar_date_t; date_num: NativeUInt); cdecl; external;

(**
 * Set the name of the days
 * @param obj           pointer to a calendar object
 * @param day_names     pointer to an array with the names.
 *                      E.g. `const char * days[7] = {"Sun", "Mon", ...}`
 *                      Only the pointer will be saved so this variable can't be local which will be destroyed later.
 *)
procedure lv_calendar_set_day_names(obj: Plv_obj_t; day_names: PAnsiString); cdecl; external;

(**
 * Get the button matrix object of the calendar.
 * It shows the dates and day names.
 * @param obj       pointer to a calendar object
 * @return          pointer to a the button matrix
 *)
function lv_calendar_get_btnmatrix(const obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the today's date
 * @param calendar  pointer to a calendar object
 * @return          return pointer to an `lv_calendar_date_t` variable containing the date of today.
 *)
function lv_calendar_get_today_date(const calendar: Plv_obj_t): Plv_calendar_date_t; cdecl; external;

(**
 * Get the currently showed
 * @param calendar  pointer to a calendar object
 * @return          pointer to an `lv_calendar_date_t` variable containing the date is being shown.
 *)
function lv_calendar_get_showed_date(const calendar: Plv_obj_t): Plv_calendar_date_t; cdecl; external;

(**
 * Get the highlighted dates
 * @param calendar  pointer to a calendar object
 * @return          pointer to an `lv_calendar_date_t` array containing the dates.
 *)
function lv_calendar_get_highlighted_dates(const calendar: Plv_obj_t): Plv_calendar_date_t; cdecl; external;

(**
 * Get the number of the highlighted dates
 * @param calendar  pointer to a calendar object
 * @return          number of highlighted days
 *)
function lv_calendar_get_highlighted_dates_num(const calendar: Plv_obj_t): NativeUInt; cdecl; external;

(**
 * Get the currently pressed day
 * @param calendar  pointer to a calendar object
 * @param datec     store the pressed date here
 * @return          LV_RESULT_OK: there is a valid pressed date
 *                  LV_RESULT_INVALID: there is no pressed data
 *)
function lv_calendar_get_pressed_date(const calendar: Plv_obj_t; datec: Plv_calendar_date_t): lv_result_t; cdecl; external;

(**
 * Create a calendar header with drop-drowns to select the year and month
 * @param parent    pointer to a calendar object.
 * @return          the created header
 *)
function lv_calendar_add_header_arrow(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a calendar header with drop-drowns to select the year and month
 * @param parent    pointer to a calendar object.
 * @return          the created header
 *)
function lv_calendar_add_header_dropdown(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Sets a custom calendar year list
 * @param parent        pointer to a calendar object
 * @param years_list    pointer to an const char array with the years list, see lv_dropdown set_options for more information.
 *                      E.g. `const char * years = "2023\n2022\n2021\n2020\n2019"
 *                      Only the pointer will be saved so this variable can't be local which will be destroyed later.
 *)
procedure lv_calendar_header_dropdown_set_year_list(parent: Plv_obj_t; const years_list: AnsiString); cdecl; external;

(**
 * Create a canvas object
 * @param parent     pointer to an object, it will be the parent of the new canvas
 * @return           pointer to the created canvas
 *)
function lv_canvas_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set a buffer for the canvas.
 *
 * Use lv_canvas_set_draw_buf() instead if you need to set a buffer with alignment requirement.
 *
 * @param obj    pointer to a canvas object
 * @param buf    buffer where content of canvas will be.
 *                 The required size is (lv_image_color_format_get_px_size(cf) * w) / 8 * h)
 *                 It can be allocated with `lv_malloc()` or
 *                 it can be statically allocated array (e.g. static lv_color_t buf[100*50]) or
 *                 it can be an address in RAM or external SRAM
 * @param w      width of canvas
 * @param h      height of canvas
 * @param cf     color format. `LV_COLOR_FORMAT...`
 *)
procedure lv_canvas_set_buffer(obj: Plv_obj_t; buf: Pointer; w: Integer; h: Integer; cf: Integer); cdecl; external;

(**
 * Set a draw buffer for the canvas. A draw buffer either can be allocated by `lv_draw_buf_create()`
 * or defined statically by `LV_DRAW_BUF_DEFINE_STATIC`. When buffer start address and stride has alignment
 * requirement, it's recommended to use `lv_draw_buf_create`.
 * @param obj       pointer to a canvas object
 * @param draw_buf  pointer to a draw buffer
 *)
procedure lv_canvas_set_draw_buf(obj: Plv_obj_t; draw_buf: Plv_obj_t); cdecl; external;

(**
 * Set a pixel's color and opacity
 * @param obj   pointer to a canvas
 * @param x     X coordinate of the pixel
 * @param y     Y coordinate of the pixel
 * @param color the color
 * @param opa   the opacity
 * @note        The following color formats are supported
 *              LV_COLOR_FORMAT_I1/2/4/8, LV_COLOR_FORMAT_A8,
 *              LV_COLOR_FORMAT_RGB565, LV_COLOR_FORMAT_RGB888,
 *              LV_COLOR_FORMAT_XRGB8888, LV_COLOR_FORMAT_ARGB8888
 *)
procedure lv_canvas_set_px(obj: Plv_obj_t; x: Integer; y: Integer; color: Integer; opa: Integer); cdecl; external;

(**
 * Set the palette color of a canvas for index format. Valid only for `LV_COLOR_FORMAT_I1/2/4/8`
 * @param obj       pointer to canvas object
 * @param index     the palette color to set:
 *                  - for `LV_COLOR_FORMAT_I1`: 0..1
 *                  - for `LV_COLOR_FORMAT_I2`: 0..3
 *                  - for `LV_COLOR_FORMAT_I4`: 0..15
 *                  - for `LV_COLOR_FORMAT_I8`: 0..255
 * @param color     the color to set
 *)
procedure lv_canvas_set_palette(obj: Plv_obj_t; index: Integer; color: Integer); cdecl; external;

function lv_canvas_get_draw_buf(obj: Plv_obj_t): Plv_draw_buf_t; cdecl; external;

(**
 * Get a pixel's color and opacity
 * @param obj   pointer to a canvas
 * @param x     X coordinate of the pixel
 * @param y     Y coordinate of the pixel
 * @return      ARGB8888 color of the pixel
 *)
function lv_canvas_get_px(obj: Plv_obj_t; x: Integer; y: Integer): lv_color32_t; cdecl; external;

(**
 * Get the image of the canvas as a pointer to an `lv_image_dsc_t` variable.
 * @param canvas    pointer to a canvas object
 * @return          pointer to the image descriptor.
 *)
function lv_canvas_get_image(canvas: Plv_obj_t): Plv_image_dsc_t; cdecl; external;

(**
 * Return the pointer for the buffer.
 * It's recommended to use this function instead of the buffer form the
 * return value of lv_canvas_get_image() as is can be aligned
 * @param canvas    pointer to a canvas object
 * @return          pointer to the buffer
 *)
function lv_canvas_get_buf(canvas: Plv_obj_t): Pointer; cdecl; external;

(**
 * Copy a buffer to the canvas
 * @param obj           pointer to a canvas object
 * @param canvas_area   the area of the canvas to copy
 * @param dest_buf      pointer to a buffer to store the copied data
 * @param dest_area     the area of the destination buffer to copy to. If omitted NULL, copy to the whole `dest_buf`
 *)
procedure lv_canvas_copy_buf(obj: Plv_obj_t; const canvas_area: Plv_obj_t; dest_buf: Plv_obj_t; const dest_area: Plv_obj_t); cdecl; external;

(**
 * Fill the canvas with color
 * @param obj       pointer to a canvas
 * @param color     the background color
 * @param opa       the desired opacity
 *)
procedure lv_canvas_fill_bg(obj: Plv_obj_t; color: Integer; opa: Integer); cdecl; external;

(**
 * Initialize a layer to use LVGL's generic draw functions (lv_draw_rect/label/...) on the canvas.
 * Needs to be usd in pair with `lv_canvas_finish_layer`.
 * @param canvas    pointer to a canvas
 * @param layer     pointer to a layer variable to initialize
 *)
procedure lv_canvas_init_layer(canvas: Plv_obj_t; layer: Plv_obj_t); cdecl; external;

(**
 * Wait until all the drawings are finished on layer.
 * Needs to be usd in pair with `lv_canvas_init_layer`.
 * @param canvas    pointer to a canvas
 * @param layer     pointer to a layer to finalize
 *)
procedure lv_canvas_finish_layer(canvas: Plv_obj_t; layer: Plv_obj_t); cdecl; external;

(**
 * Just a wrapper to `LV_CANVAS_BUF_SIZE` for bindings.
 *)
function lv_canvas_buf_size(w: Integer; h: Integer; bpp: Byte; stride: Byte): LongWord; cdecl; external;

(**
 * Create a chart object
 * @param parent    pointer to an object, it will be the parent of the new chart
 * @return          pointer to the created chart
 *)
function lv_chart_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set a new type for a chart
 * @param obj       pointer to a chart object
 * @param type      new type of the chart (from 'lv_chart_type_t' enum)
 *)
procedure lv_chart_set_type(obj: Plv_obj_t; &type: lv_chart_type_t); cdecl; external;

(**
 * Set the number of points on a data line on a chart
 * @param obj       pointer to a chart object
 * @param cnt       new number of points on the data lines
 *)
procedure lv_chart_set_point_count(obj: Plv_obj_t; cnt: Integer); cdecl; external;

(**
 * Set the minimal and maximal y values on an axis
 * @param obj       pointer to a chart object
 * @param axis      `LV_CHART_AXIS_PRIMARY_Y` or `LV_CHART_AXIS_SECONDARY_Y`
 * @param min       minimum value of the y axis
 * @param max       maximum value of the y axis
 *)
procedure lv_chart_set_axis_range(obj: Plv_obj_t; axis: lv_chart_axis_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set the minimal values on an axis
 * @param obj       pointer to a chart object
 * @param axis      `LV_CHART_AXIS_PRIMARY_Y` or `LV_CHART_AXIS_SECONDARY_Y`
 * @param min       minimal value of the y axis
 *)
procedure lv_chart_set_axis_min_value(obj: Plv_obj_t; axis: lv_chart_axis_t; min: Integer); cdecl; external;

(**
 * Set the maximal y values on an axis
 * @param obj       pointer to a chart object
 * @param axis      `LV_CHART_AXIS_PRIMARY_Y` or `LV_CHART_AXIS_SECONDARY_Y`
 * @param max       maximum value of the y axis
 *)
procedure lv_chart_set_axis_max_value(obj: Plv_obj_t; axis: lv_chart_axis_t; max: Integer); cdecl; external;

(**
 * Set update mode of the chart object. Affects
 * @param obj              pointer to a chart object
 * @param update_mode      the update mode
 *)
procedure lv_chart_set_update_mode(obj: Plv_obj_t; update_mode: lv_chart_update_mode_t); cdecl; external;

(**
 * Set the number of horizontal and vertical division lines
 * @param obj       pointer to a chart object
 * @param hdiv      number of horizontal division lines
 * @param vdiv      number of vertical division lines
 *)
procedure lv_chart_set_div_line_count(obj: Plv_obj_t; hdiv: Integer; vdiv: Integer); cdecl; external;

(**
 * Set the number of horizontal division lines
 * @param obj       pointer to a chart object
 * @param cnt       number of horizontal division lines
 *)
procedure lv_chart_set_hor_div_line_count(obj: Plv_obj_t; cnt: Integer); cdecl; external;

(**
 * Set the number of vertical division lines
 * @param obj       pointer to a chart object
 * @param cnt       number of vertical division lines
 *)
procedure lv_chart_set_ver_div_line_count(obj: Plv_obj_t; cnt: Integer); cdecl; external;

(**
 * Get the type of a chart
 * @param obj       pointer to chart object
 * @return          type of the chart (from 'lv_chart_t' enum)
 *)
function lv_chart_get_type(const obj: Plv_obj_t): lv_chart_type_t; cdecl; external;

(**
 * Get the data point number per data line on chart
 * @param obj       pointer to chart object
 * @return          point number on each data line
 *)
function lv_chart_get_point_count(const obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the current index of the x-axis start point in the data array
 * @param obj       pointer to a chart object
 * @param ser       pointer to a data series on 'chart'
 * @return          the index of the current x start point in the data array
 *)
function lv_chart_get_x_start_point(const obj: Plv_obj_t; ser: Plv_chart_series_t): LongWord; cdecl; external;

(**
 * Get the position of a point to the chart.
 * @param obj       pointer to a chart object
 * @param ser       pointer to series
 * @param id        the index.
 * @param p_out     store the result position here
 *)
procedure lv_chart_get_point_pos_by_id(obj: Plv_obj_t; ser: Plv_obj_t; id: Integer; p_out: Plv_obj_t); cdecl; external;

(**
 * Refresh a chart if its data line has changed
 * @param   obj   pointer to chart object
 *)
procedure lv_chart_refresh(obj: Plv_obj_t); cdecl; external;

(**
 * Allocate and add a data series to the chart
 * @param obj       pointer to a chart object
 * @param color     color of the data series
 * @param axis      the y axis to which the series should be attached (::LV_CHART_AXIS_PRIMARY_Y or ::LV_CHART_AXIS_SECONDARY_Y)
 * @return          pointer to the allocated data series or NULL on failure
 *)
function lv_chart_add_series(obj: Plv_obj_t; color: lv_color_t; axis: lv_chart_axis_t): Plv_obj_t; cdecl; external;

(**
 * Deallocate and remove a data series from a chart
 * @param obj       pointer to a chart object
 * @param series    pointer to a data series on 'chart'
 *)
procedure lv_chart_remove_series(obj: Plv_obj_t; series: Plv_obj_t); cdecl; external;

(**
 * Hide/Unhide a single series of a chart.
 * @param chart     pointer to a chart object.
 * @param series    pointer to a series object
 * @param hide      true: hide the series
 *)
procedure lv_chart_hide_series(chart: Plv_obj_t; series: Plv_obj_t; hide: boolean); cdecl; external;

(**
 * Change the color of a series
 * @param chart     pointer to a chart object.
 * @param series    pointer to a series object
 * @param color     the new color of the series
 *)
procedure lv_chart_set_series_color(chart: Plv_obj_t; series: Plv_obj_t; color: lv_color_t); cdecl; external;

(**
 * Get the color of a series
 * @param chart     pointer to a chart object.
 * @param series    pointer to a series object
 * @return          the color of the series
 *)
function lv_chart_get_series_color(chart: Plv_obj_t; series: Plv_obj_t): lv_color_t; cdecl; external;

(**
 * Set the index of the x-axis start point in the data array.
 * This point will be considers the first (left) point and the other points will be drawn after it.
 * @param obj       pointer to a chart object
 * @param ser       pointer to a data series on 'chart'
 * @param id        the index of the x point in the data array
 *)
procedure lv_chart_set_x_start_point(obj: Plv_obj_t; ser: Plv_obj_t; id: Integer); cdecl; external;

(**
 * Get the next series.
 * @param chart     pointer to a chart
 * @param ser      the previous series or NULL to get the first
 * @return          the next series or NULL if there is no more.
 *)
function lv_chart_get_series_next(chart: Plv_obj_t; ser: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Add a cursor with a given color
 * @param obj       pointer to chart object
 * @param color     color of the cursor
 * @param dir       direction of the cursor. `LV_DIR_RIGHT/LEFT/TOP/DOWN/HOR/VER/ALL`. OR-ed values are possible
 * @return          pointer to the created cursor
 *)
function lv_chart_add_cursor(obj: Plv_obj_t; color: lv_color_t; dir: lv_dir_t): Plv_obj_t; cdecl; external;

(**
 * Remove a cursor
 * @param obj       pointer to chart object
 * @param cursor    pointer to the cursor
 *)
procedure lv_chart_remove_cursor(obj: Plv_obj_t; cursor: Plv_obj_t); cdecl; external;

(**
 * Set the coordinate of the cursor with respect to the paddings
 * @param chart     pointer to a chart object
 * @param cursor    pointer to the cursor
 * @param pos       the new coordinate of cursor relative to the chart
 *)
procedure lv_chart_set_cursor_pos(chart: Plv_obj_t; cursor: Plv_obj_t; pos: PInteger); cdecl; external;

(**
 * Set the X coordinate of the cursor with respect to the paddings
 * @param chart     pointer to a chart object
 * @param cursor    pointer to the cursor
 * @param x         the new X coordinate of cursor relative to the chart
 *)
procedure lv_chart_set_cursor_pos_x(chart: Plv_obj_t; cursor: Plv_obj_t; x: Integer); cdecl; external;

(**
 * Set the coordinate of the cursor with respect to the paddings
 * @param chart     pointer to a chart object
 * @param cursor    pointer to the cursor
 * @param y         the new Y coordinate of cursor relative to the chart
 *)
procedure lv_chart_set_cursor_pos_y(chart: Plv_obj_t; cursor: Plv_obj_t; y: Integer); cdecl; external;

(**
 * Stick the cursor to a point
 * @param chart     pointer to a chart object
 * @param cursor    pointer to the cursor
 * @param ser       pointer to a series
 * @param point_id  the point's index or `LV_CHART_POINT_NONE` to not assign to any points.
 *)
procedure lv_chart_set_cursor_point(chart: Plv_obj_t; cursor: Plv_obj_t; ser: Plv_obj_t; point_id: Integer); cdecl; external;

(**
 * Get the coordinate of the cursor with respect to the paddings
 * @param chart     pointer to a chart object
 * @param cursor    pointer to cursor
 * @return          coordinate of the cursor as lv_point_t
 *)
function lv_chart_get_cursor_point(chart: Plv_obj_t; cursor: Plv_obj_t): Integer; cdecl; external;

(**
 * Initialize all data points of a series with a value
 * @param obj       pointer to chart object
 * @param ser       pointer to a data series on 'chart'
 * @param value     the new value for all points. `LV_CHART_POINT_NONE` can be used to hide the points.
 *)
procedure lv_chart_set_all_values(obj: Plv_obj_t; ser: Plv_obj_t; value: Integer); cdecl; external;

(**
 * Set the next point's Y value according to the update mode policy.
 * @param obj       pointer to chart object
 * @param ser       pointer to a data series on 'chart'
 * @param value     the new value of the next data
 *)
procedure lv_chart_set_next_value(obj: Plv_obj_t; ser: Plv_obj_t; value: Integer); cdecl; external;

(**
 * Set the next point's X and Y value according to the update mode policy.
 * @param obj       pointer to chart object
 * @param ser       pointer to a data series on 'chart'
 * @param x_value   the new X value of the next data
 * @param y_value   the new Y value of the next data
 *)
procedure lv_chart_set_next_value2(obj: Plv_obj_t; ser: Plv_obj_t; x_value: Integer; y_value: Integer); cdecl; external;

(**
 * Same as `lv_chart_set_next_value` but set the values from an array
 * @param obj           pointer to chart object
 * @param ser           pointer to a data series on 'chart'
 * @param values        the new values to set
 * @param values_cnt    number of items in `values`
 *)
procedure lv_chart_set_series_values(obj: Plv_obj_t; ser: Plv_obj_t; values: PInteger; values_cnt: NativeUInt); cdecl; external;

(**
 * Same as `lv_chart_set_next_value2` but set the values from an array
 * @param obj           pointer to chart object
 * @param ser           pointer to a data series on 'chart'
 * @param x_values      the new values to set on the X axis
 * @param y_values      the new values to set o nthe Y axis
 * @param values_cnt    number of items in `x_values` and `y_values`
 *)
procedure lv_chart_set_series_values2(obj: Plv_obj_t; ser: Plv_obj_t; x_values: PInteger; y_values: PInteger; values_cnt: NativeUInt); cdecl; external;

(**
 * Set an individual point's y value of a chart's series directly based on its index
 * @param obj     pointer to a chart object
 * @param ser     pointer to a data series on 'chart'
 * @param id      the index of the x point in the array
 * @param value   value to assign to array point
 *)
procedure lv_chart_set_series_value_by_id(obj: Plv_obj_t; ser: Plv_obj_t; id: Integer; value: Integer); cdecl; external;

(**
 * Set an individual point's x and y value of a chart's series directly based on its index
 * Can be used only with `LV_CHART_TYPE_SCATTER`.
 * @param obj       pointer to chart object
 * @param ser       pointer to a data series on 'chart'
 * @param id        the index of the x point in the array
 * @param x_value   the new X value of the next data
 * @param y_value   the new Y value of the next data
 *)
procedure lv_chart_set_series_value_by_id2(obj: Plv_obj_t; ser: Plv_obj_t; id: Integer; x_value: Integer; y_value: Integer); cdecl; external;

(**
 * Set an external array for the y data points to use for the chart
 * NOTE: It is the users responsibility to make sure the `point_cnt` matches the external array size.
 * @param obj       pointer to a chart object
 * @param ser       pointer to a data series on 'chart'
 * @param array     external array of points for chart
 *)
procedure lv_chart_set_series_ext_y_array(obj: Plv_obj_t; ser: Plv_obj_t; &array: PInteger); cdecl; external;

(**
 * Set an external array for the x data points to use for the chart
 * NOTE: It is the users responsibility to make sure the `point_cnt` matches the external array size.
 * @param obj       pointer to a chart object
 * @param ser       pointer to a data series on 'chart'
 * @param array     external array of points for chart
 *)
procedure lv_chart_set_series_ext_x_array(obj: Plv_obj_t; ser: Plv_obj_t; &array: PInteger); cdecl; external;

(**
 * Get the array of y values of a series
 * @param obj   pointer to a chart object
 * @param ser   pointer to a data series on 'chart'
 * @return      the array of values with 'point_count' elements
 *)
function lv_chart_get_series_y_array(obj: Plv_obj_t; ser: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the array of x values of a series
 * @param obj   pointer to a chart object
 * @param ser   pointer to a data series on 'chart'
 * @return      the array of values with 'point_count' elements
 *)
function lv_chart_get_series_x_array(obj: Plv_obj_t; ser: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the index of the currently pressed point. It's the same for every series.
 * @param obj       pointer to a chart object
 * @return          the index of the point [0 .. point count] or LV_CHART_POINT_ID_NONE if no point is being pressed
 *)
function lv_chart_get_pressed_point(const obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the overall offset from the chart's side to the center of the first point.
 * In case of a bar chart it will be the center of the first column group
 * @param obj       pointer to a chart object
 * @return          the offset of the center
 *)
function lv_chart_get_first_point_center_offset(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Create a check box object
 * @param parent    pointer to an object, it will be the parent of the new button
 * @return          pointer to the created check box
 *)
function lv_checkbox_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the text of a check box. `txt` will be copied and may be deallocated
 * after this function returns.
 * @param obj   pointer to a check box
 * @param txt   the text of the check box. NULL to refresh with the current text.
 *)
procedure lv_checkbox_set_text(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Set the text of a check box. `txt` must not be deallocated during the life
 * of this checkbox.
 * @param obj   pointer to a check box
 * @param txt   the text of the check box.
 *)
procedure lv_checkbox_set_text_static(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Get the text of a check box
 * @param obj   pointer to check box object
 * @return      pointer to the text of the check box
 *)
function lv_checkbox_get_text(const obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Create a drop-down list object
 * @param parent pointer to an object, it will be the parent of the new drop-down list
 * @return pointer to the created drop-down list
 *)
function lv_dropdown_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set text of the drop-down list's button.
 * If set to `NULL` the selected option's text will be displayed on the button.
 * If set to a specific text then that text will be shown regardless of the selected option.
 * @param obj       pointer to a drop-down list object
 * @param txt       the text as a string (Only its pointer is saved)
 *)
procedure lv_dropdown_set_text(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Set the options in a drop-down list from a string.
 * The options will be copied and saved in the object so the `options` can be destroyed after calling this function
 * @param obj       pointer to drop-down list object
 * @param options   a string with '\n' separated options. E.g. "One\nTwo\nThree"
 *)
procedure lv_dropdown_set_options(obj: Plv_obj_t; const options: AnsiString); cdecl; external;

(**
 * Set the options in a drop-down list from a static string (global, static or dynamically allocated).
 * Only the pointer of the option string will be saved.
 * @param obj       pointer to drop-down list object
 * @param options   a static string with '\n' separated options. E.g. "One\nTwo\nThree"
 *)
procedure lv_dropdown_set_options_static(obj: Plv_obj_t; const options: AnsiString); cdecl; external;

(**
 * Add an options to a drop-down list from a string.  Only works for non-static options.
 * @param obj       pointer to drop-down list object
 * @param option    a string without '\n'. E.g. "Four"
 * @param pos       the insert position, indexed from 0, LV_DROPDOWN_POS_LAST = end of string
 *)
procedure lv_dropdown_add_option(obj: Plv_obj_t; const option: AnsiString; pos: Integer); cdecl; external;

(**
 * Clear all options in a drop-down list.  Works with both static and dynamic options.
 * @param obj       pointer to drop-down list object
 *)
procedure lv_dropdown_clear_options(obj: Plv_obj_t); cdecl; external;

(**
 * Set the selected option
 * @param obj       pointer to drop-down list object
 * @param sel_opt   id of the selected option (0 ... number of option - 1);
 *)
procedure lv_dropdown_set_selected(obj: Plv_obj_t; sel_opt: Integer); cdecl; external;

(**
 * Set the direction of the a drop-down list
 * @param obj       pointer to a drop-down list object
 * @param dir       LV_DIR_LEFT/RIGHT/TOP/BOTTOM
 *)
procedure lv_dropdown_set_dir(obj: Plv_obj_t; dir: lv_dir_t); cdecl; external;

(**
 * Set an arrow or other symbol to display when on drop-down list's button. Typically a down caret or arrow.
 * @param obj       pointer to drop-down list object
 * @param symbol    a text like `LV_SYMBOL_DOWN`, an image (pointer or path) or NULL to not draw symbol icon
 * @note angle and zoom transformation can be applied if the symbol is an image.
 * E.g. when drop down is checked (opened) rotate the symbol by 180 degree
 *)
procedure lv_dropdown_set_symbol(obj: Plv_obj_t; const symbol: Pointer); cdecl; external;

(**
 * Set whether the selected option in the list should be highlighted or not
 * @param obj       pointer to drop-down list object
 * @param en        true: highlight enabled; false: disabled
 *)
procedure lv_dropdown_set_selected_highlight(obj:Plv_obj_t; en: boolean); cdecl; external;

(**
 * Get the list of a drop-down to allow styling or other modifications
 * @param obj       pointer to a drop-down list object
 * @return          pointer to the list of the drop-down
 *)
function lv_dropdown_get_list(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get text of the drop-down list's button.
 * @param obj   pointer to a drop-down list object
 * @return      the text as string, `NULL` if no text
 *)
function lv_dropdown_get_text(obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the options of a drop-down list
 * @param obj       pointer to drop-down list object
 * @return          the options separated by '\n'-s (E.g. "Option1\nOption2\nOption3")
 *)
function lv_dropdown_get_options(const obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the index of the selected option
 * @param obj       pointer to drop-down list object
 * @return          index of the selected option (0 ... number of option - 1);
 *)
function lv_dropdown_get_selected(obj:Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the total number of options
 * @param obj       pointer to drop-down list object
 * @return          the total number of options in the list
 *)
function lv_dropdown_get_option_count(obj:Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the current selected option as a string
 * @param obj       pointer to drop-down object
 * @param buf       pointer to an array to store the string
 * @param buf_size  size of `buf` in bytes. 0: to ignore it.
 *)
procedure lv_dropdown_get_selected_str(const obj: Plv_obj_t; buf: AnsiString; buf_size: Integer); cdecl; external;

(**
 * Get the index of an option.
 * @param obj       pointer to drop-down object
 * @param option    an option as string
 * @return          index of `option` in the list of all options. -1 if not found.
 *)
function lv_dropdown_get_option_index(obj: Plv_obj_t; const option: AnsiString): Integer; cdecl; external;

(**
 * Get the symbol on the drop-down list. Typically a down caret or arrow.
 * @param obj       pointer to drop-down list object
 * @return          the symbol or NULL if not enabled
 *)
function lv_dropdown_get_symbol(obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get whether the selected option in the list should be highlighted or not
 * @param obj       pointer to drop-down list object
 * @return          true: highlight enabled; false: disabled
 *)
function lv_dropdown_get_selected_highlight(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the direction of the drop-down list
 * @param obj       pointer to a drop-down list object
 * @return          LV_DIR_LEF/RIGHT/TOP/BOTTOM
 *)
function lv_dropdown_get_dir(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Open the drop.down list
 * @param dropdown_obj       pointer to drop-down list object
 *)
procedure lv_dropdown_open(dropdown_obj:Plv_obj_t); cdecl; external;

(**
 * Close (Collapse) the drop-down list
 * @param obj       pointer to drop-down list object
 *)
procedure lv_dropdown_close(obj: Plv_obj_t); cdecl; external;

(**
 * Tells whether the list is opened or not
 * @param obj       pointer to a drop-down list object
 * @return          true if the list os opened
 *)
function lv_dropdown_is_open(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Bind an integer Subject to a Dropdown's value.
 * @param obj       pointer to Dropdown
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_dropdown_bind_value(): Plv_obj_t; cdecl; external;

(**
 * Create an image button object
 * @param parent pointer to an object, it will be the parent of the new image button
 * @return pointer to the created image button
 *)
function lv_imagebutton_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set images for a state of the image button
 * @param imagebutton   pointer to an image button object
 * @param state         for which state set the new image
 * @param src_left      pointer to an image source for the left side of the button (a C array or path to
 * a file)
 * @param src_mid       pointer to an image source for the middle of the button (ideally 1px wide) (a C
 * array or path to a file)
 * @param src_right     pointer to an image source for the right side of the button (a C array or path
 * to a file)
 *)
procedure lv_imagebutton_set_src(imagebutton: Plv_obj_t; state: lv_imagebutton_state_t; const src_left: Pointer; const src_mid: Pointer; const src_right: Pointer); cdecl; external;

(**
 * Use this function instead of `lv_obj_add/remove_state` to set a state manually
 * @param imagebutton   pointer to an image button object
 * @param state         the new state
 *)
procedure lv_imagebutton_set_state(imagebutton: Plv_obj_t; state: lv_imagebutton_state_t); cdecl; external;

(**
 * Get the left image in a given state
 * @param imagebutton   pointer to an image button object
 * @param state         the state where to get the image (from `lv_button_state_t`) `
 * @return              pointer to the left image source (a C array or path to a file)
 *)
function lv_imagebutton_get_src_left(imagebutton: Plv_obj_t; state: lv_imagebutton_state_t): Pointer; cdecl; external;

(**
 * Get the middle image in a given state
 * @param imagebutton   pointer to an image button object
 * @param state         the state where to get the image (from `lv_button_state_t`) `
 * @return              pointer to the middle image source (a C array or path to a file)
 *)
function lv_imagebutton_get_src_middle(imagebutton: Plv_obj_t; state: lv_imagebutton_state_t): Pointer; cdecl; external;

(**
 * Get the right image in a given state
 * @param imagebutton   pointer to an image button object
 * @param state         the state where to get the image (from `lv_button_state_t`) `
 * @return              pointer to the left image source (a C array or path to a file)
 *)
function lv_imagebutton_get_src_right(imagebutton: Plv_obj_t; state: lv_imagebutton_state_t): Pointer; cdecl; external;

(**
 * Create a Keyboard object
 * @param parent    pointer to an object, it will be the parent of the new keyboard
 * @return          pointer to the created keyboard object
 *)
function lv_keyboard_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Assign a text area to the keyboard. Pressed characters will be inserted there.
 * @param kb        pointer to a keyboard object
 * @param ta        pointer to a text area object to write into
 *)
procedure lv_keyboard_set_textarea(kb: Plv_obj_t; ta: Plv_obj_t); cdecl; external;

(**
 * Set a new mode (e.g., text, number, special characters).
 * @param kb        pointer to a keyboard object
 * @param mode      the desired mode (see 'lv_keyboard_mode_t')
 *)
procedure lv_keyboard_set_mode(kb: Plv_obj_t; mode: lv_keyboard_mode_t); cdecl; external;

(**
 * Enable or disable popovers showing button titles on press.
 * @param kb        pointer to a keyboard object
 * @param en        true to enable popovers; false to disable
 *)
procedure lv_keyboard_set_popovers(kb: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Set a custom button map for the keyboard.
 * @param kb        pointer to a keyboard object
 * @param mode      the mode to assign the new map to (see 'lv_keyboard_mode_t')
 * @param map       pointer to a string array describing the button map
 *                  see 'lv_buttonmatrix_set_map()' for more details
 * @param ctrl_map  pointer to the control map. See 'lv_buttonmatrix_set_ctrl_map()'

 *)
procedure lv_keyboard_set_map(kb: Plv_obj_t; mode: lv_keyboard_mode_t; map: PAnsiString; ctrl_map: Plv_buttonmatrix_ctrl_t); cdecl; external;

(**
 * Get the text area currently assigned to the keyboard.
 * @param kb        pointer to a keyboard object
 * @return          pointer to the assigned text area object
 *)
function lv_keyboard_get_textarea(kb: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the current mode of the keyboard.
 * @param kb        pointer to a keyboard object
 * @return          the current mode (see 'lv_keyboard_mode_t')
 *)
function lv_keyboard_get_mode(const kb: Plv_obj_t): lv_keyboard_mode_t; cdecl; external;

(**
 * Check whether popovers are enabled on the keyboard.
 * @param obj       pointer to a keyboard object
 * @return          true if popovers are enabled; false otherwise
 *)
function lv_keyboard_get_popovers(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the current button map of the keyboard.
 * @param kb        pointer to a keyboard object
 * @return          pointer to the map array
 *)
function lv_keyboard_get_map_array(const kb: Plv_obj_t): PAnsiString; cdecl; external;

(**
 * Get the index of the last selected button (pressed, released, focused, etc.).
 * Useful in the `event_cb` to retrieve button text or properties.
 * @param obj       pointer to a keyboard object
 * @return          index of the last interacted button
 *                  returns LV_BUTTONMATRIX_BUTTON_NONE if not set
 *)
function lv_keyboard_get_selected_button(const obj: Plv_obj_t): LongWord; cdecl; external;

(**
 * Get the text of a button by index.
 * @param obj       pointer to a keyboard object
 * @param btn_id    index of the button (excluding newline characters)
 * @return          pointer to the text of the button
 *)
function lv_keyboard_get_button_text(const obj: Plv_obj_t; btn_id: Integer): AnsiString; cdecl; external;

(**
 * Default keyboard event callback to handle button presses.
 * Adds characters to the text area and switches map if needed.
 * If a custom `event_cb` is used, this function can be called within it.
 * @param e         the triggering event
 *)
procedure lv_keyboard_def_event_cb(e: Plv_obj_t); cdecl; external;

(**
 * Create a led object
 * @param parent    pointer to an object, it will be the parent of the new led
 * @return          pointer to the created led
 *)
function lv_led_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the color of the LED
 * @param led       pointer to a LED object
 * @param color     the color of the LED
 *)
procedure lv_led_set_color(led: Plv_obj_t; color: Integer); cdecl; external;

(**
 * Set the brightness of a LED object
 * @param led       pointer to a LED object
 * @param bright    LV_LED_BRIGHT_MIN (max. dark) ... LV_LED_BRIGHT_MAX (max. light)
 *)
procedure lv_led_set_brightness(led: Plv_obj_t; bright: Integer); cdecl; external;

(**
 * Light on a LED
 * @param led       pointer to a LED object
 *)
procedure lv_led_on(led: Plv_obj_t); cdecl; external;

(**
 * Light off a LED
 * @param led       pointer to a LED object
 *)
procedure lv_led_off(led: Plv_obj_t); cdecl; external;

(**
 * Toggle the state of a LED
 * @param led       pointer to a LED object
 *)
procedure lv_led_toggle(led: Plv_obj_t); cdecl; external;

(**
 * Get the brightness of a LED object
 * @param obj       pointer to LED object
 * @return bright   0 (max. dark) ... 255 (max. light)
 *)
function lv_led_get_brightness(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Create a line object
 * @param parent pointer to an object, it will be the parent of the new line
 * @return pointer to the created line
 *)
function lv_line_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set an array of points. The line object will connect these points.
 * @param obj           pointer to a line object
 * @param points        an array of points. Only the address is saved, so the array needs to be alive while the line exists
 * @param point_num     number of points in 'point_a'
 *)
procedure lv_line_set_points(obj: Plv_obj_t; points: PInteger; point_num: Integer); cdecl; external;

(**
 * Set a non-const array of points. Identical to `lv_line_set_points` except the array may be retrieved by `lv_line_get_points_mutable`.
 * @param obj           pointer to a line object
 * @param points        a non-const array of points. Only the address is saved, so the array needs to be alive while the line exists.
 * @param point_num     number of points in 'point_a'
 *)
procedure lv_line_set_points_mutable(obj: Plv_obj_t; points: PInteger; point_num: Integer); cdecl; external;

(**
 * Enable (or disable) the y coordinate inversion.
 * If enabled then y will be subtracted from the height of the object,
 * therefore the y = 0 coordinate will be on the bottom.
 * @param obj       pointer to a line object
 * @param en        true: enable the y inversion, false:disable the y inversion
 *)
procedure lv_line_set_y_invert(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Get the pointer to the array of points.
 * @param obj           pointer to a line object
 * @return              const pointer to the array of points
 *)
function lv_line_get_points(obj: Plv_obj_t): PInteger; cdecl; external;

(**
 * Get the number of points in the array of points.
 * @param obj           pointer to a line object
 * @return              number of points in array of points
 *)
function lv_line_get_point_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Check the mutability of the stored point array pointer.
 * @param obj           pointer to a line object
 * @return              true: the point array pointer is mutable, false: constant
 *)
function lv_line_is_point_array_mutable(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get a pointer to the mutable array of points or NULL if it is not mutable
 * @param obj           pointer to a line object
 * @return              pointer to the array of points. NULL if not mutable.
 *)
function lv_line_get_points_mutable(obj: Plv_obj_t): PInteger; cdecl; external;

(**
 * Get the y inversion attribute
 * @param obj       pointer to a line object
 * @return          true: y inversion is enabled, false: disabled
 *)
function lv_line_get_y_invert(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Create a list object
 * @param parent    pointer to an object, it will be the parent of the new list
 * @return          pointer to the created list
 *)
function lv_list_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Add text to a list
 * @param list      pointer to a list, it will be the parent of the new label
 * @param txt       text of the new label
 * @return          pointer to the created label
 *)
function lv_list_add_text(list: Plv_obj_t; const txt: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Add button to a list
 * @param list      pointer to a list, it will be the parent of the new button
 * @param icon      icon for the button, when NULL it will have no icon
 * @param txt       text of the new button, when NULL no text will be added
 * @return          pointer to the created button
 *)
function lv_list_add_button(list: Plv_obj_t; const icon: Pointer; const txt: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Get text of a given list button
 * @param list      pointer to a list
 * @param btn       pointer to the button
 * @return          text of btn, if btn doesn't have text "" will be returned
 *)
function lv_list_get_button_text(list: Plv_obj_t; btn: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Set text of a given list button
 * @param list      pointer to a list
 * @param btn       pointer to the button
 * @param txt       pointer to the text
 *)
procedure lv_list_set_button_text(list: Plv_obj_t; btn: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Create a menu object
 * @param parent    pointer to an object, it will be the parent of the new menu
 * @return          pointer to the created menu
 *)
function lv_menu_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a menu page object.
 *
 * This call inserts the new page under menu->storage as its parent, which is itself a
 * child of the menu, so the resulting object hierarchy is: menu => storage => new_page
 * where `storage` is a Base Widget.
 * @param menu      pointer to menu object.
 * @param title     pointer to text for title in header (NULL to not display title)
 * @return          pointer to the created menu page
 *)
function lv_menu_page_create(menu: Plv_obj_t; const title: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Create a menu cont object
 * @param parent    pointer to a menu page or menu section object, it will be the parent of the new menu cont object
 * @return          pointer to the created menu cont
 *)
function lv_menu_cont_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a menu section object
 * @param parent    pointer to a menu page object, it will be the parent of the new menu section object
 * @return          pointer to the created menu section
 *)
function lv_menu_section_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a menu separator object
 * @param parent    pointer to a menu page object, it will be the parent of the new menu separator object
 * @return          pointer to the created menu separator
 *)
function lv_menu_separator_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set menu page to display in main
 * @param obj       pointer to the menu
 * @param page      pointer to the menu page to set (NULL to clear main and clear menu history)
 *)
procedure lv_menu_set_page(obj: Plv_obj_t; page: Plv_obj_t); cdecl; external;

(**
 * Set menu page title
 * @param page      pointer to the menu page
 * @param title     pointer to text for title in header (NULL to not display title)
 *)
procedure lv_menu_set_page_title(page: Plv_obj_t; const title: AnsiString); cdecl; external;

(**
 * Set menu page title with a static text. It will not be saved by the label so the 'text' variable
 * has to be 'alive' while the page exists.
 * @param page      pointer to the menu page
 * @param title     pointer to text for title in header (NULL to not display title)
 *)
procedure lv_menu_set_page_title_static(page: Plv_obj_t; const title: AnsiString); cdecl; external;

(**
 * Set menu page to display in sidebar
 * @param obj       pointer to the menu
 * @param page      pointer to the menu page to set (NULL to clear sidebar)
 *)
procedure lv_menu_set_sidebar_page(obj: Plv_obj_t; page: Plv_obj_t); cdecl; external;

(**
 * Set the how the header should behave and its position
 * @param obj       pointer to a menu
 * @param mode      LV_MENU_HEADER_TOP_FIXED/TOP_UNFIXED/BOTTOM_FIXED
 *)
procedure lv_menu_set_mode_header(obj: Plv_obj_t; mode: lv_menu_mode_header_t); cdecl; external;

(**
 * Set whether back button should appear at root
 * @param obj       pointer to a menu
 * @param mode      LV_MENU_ROOT_BACK_BUTTON_DISABLED/ENABLED
 *)
procedure lv_menu_set_mode_root_back_button(obj: Plv_obj_t; mode: lv_menu_mode_root_back_button_t); cdecl; external;

(**
 * Add menu to the menu item
 * @param menu      pointer to the menu
 * @param obj       pointer to the obj
 * @param page      pointer to the page to load when obj is clicked
 *)
procedure lv_menu_set_load_page_event(menu: Plv_obj_t; obj: Plv_obj_t; page: Plv_obj_t); cdecl; external;

(**
 * Get a pointer to menu page that is currently displayed in main
 * @param obj        pointer to the menu
 * @return           pointer to current page
 *)
function lv_menu_get_cur_main_page(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to menu page that is currently displayed in sidebar
 * @param obj        pointer to the menu
 * @return           pointer to current page
 *)
function lv_menu_get_cur_sidebar_page(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to main header obj
 * @param obj        pointer to the menu
 * @return           pointer to main header obj
 *)
function lv_menu_get_main_header(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to main header back btn obj
 * @param obj        pointer to the menu
 * @return           pointer to main header back btn obj
 *)
function lv_menu_get_main_header_back_button(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to sidebar header obj
 * @param obj        pointer to the menu
 * @return           pointer to sidebar header obj
 *)
function lv_menu_get_sidebar_header(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to sidebar header obj
 * @param obj        pointer to the menu
 * @return           pointer to sidebar header back btn obj
 *)
function lv_menu_get_sidebar_header_back_button(obj:Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Check if an obj is a root back btn
 * @param menu      pointer to the menu
 * @param obj       pointer to the back button
 * @return          true if it is a root back btn
 *)
function lv_menu_back_button_is_root(menu:Plv_obj_t; obj:Plv_obj_t): Boolean; cdecl; external;

(**
 * Clear menu history
 * @param obj       pointer to the menu
 *)
procedure lv_menu_clear_history(obj: Plv_obj_t); cdecl; external;

(**
 * Create an empty message box
 * @param parent        the parent or NULL to create a modal msgbox
 * @return              the created message box
 *)
function lv_msgbox_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Add title to the message box. It also creates a header for the title.
 * @param obj           pointer to a message box
 * @param title         the text of the tile
 * @return              the created title label
 *)
function lv_msgbox_add_title(obj: Plv_obj_t; const title: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Add a button to the header of to the message box. It also creates a header.
 * @param obj           pointer to a message box
 * @param icon          the icon of the button
 * @return              the created button
 *)
function lv_msgbox_add_header_button(obj: Plv_obj_t; const icon: Pointer): Plv_obj_t; cdecl; external;

(**
 * Add a text to the content area of message box. Multiple texts will be created below each other.
 * @param obj           pointer to a message box
 * @param text          text to add
 * @return              the created button
 *)
function lv_msgbox_add_text(obj: Plv_obj_t; const text: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Add a button to the footer of to the message box. It also creates a footer.
 * @param obj           pointer to a message box
 * @param text          the text of the button
 * @return              the created button
 *)
function lv_msgbox_add_footer_button(obj: Plv_obj_t; const text: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Add a close button to the message box. It also creates a header.
 * @param obj           pointer to a message box
 * @return              the created close button
 *)
function lv_msgbox_add_close_button(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the header widget
 * @param obj           pointer to a message box
 * @return              the header, or NULL if not exists
 *)
function lv_msgbox_get_header(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the footer widget
 * @param obj           pointer to a message box
 * @return              the footer, or NULL if not exists
 *)
function lv_msgbox_get_footer(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the content widget
 * @param obj           pointer to a message box
 * @return              the content
 *)
function lv_msgbox_get_content(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the title label
 * @param obj           pointer to a message box
 * @return              the title, or NULL if it does not exist
 *)
function lv_msgbox_get_title(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Close a message box
 * @param mbox           pointer to a message box
 *)
procedure lv_msgbox_close(mbox: Plv_obj_t); cdecl; external;

(**
 * Close a message box in the next call of the message box
 * @param mbox           pointer to a message box
 *)
procedure lv_msgbox_close_async(mbox: Plv_obj_t); cdecl; external;

(**
 * Create a roller object
 * @param parent    pointer to an object, it will be the parent of the new roller.
 * @return          pointer to the created roller
 *)
function lv_roller_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the options on a roller
 * @param obj       pointer to roller object
 * @param options   a string with '\n' separated options. E.g. "One\nTwo\nThree"
 * @param mode      `LV_ROLLER_MODE_NORMAL` or `LV_ROLLER_MODE_INFINITE`
 *)
procedure lv_roller_set_options(obj: Plv_obj_t; const options: AnsiString; mode: lv_roller_mode_t); cdecl; external;

(**
 * Set the selected option
 * @param obj       pointer to a roller object
 * @param sel_opt   index of the selected option (0 ... number of option - 1);
 * @param anim   LV_ANIM_ON: set with animation; LV_ANIM_OFF set immediately
 *)
procedure lv_roller_set_selected(obj: Plv_obj_t; sel_opt: Integer; anim: lv_anim_enable_t); cdecl; external;

(**
 * Sets the given string as the selection on the roller. Does not alter the current selection on failure.
 * @param obj               pointer to roller object
 * @param sel_opt   pointer to the string you want to set as an option
 * @param anim          LV_ANIM_ON: set with animation; LV_ANIM_OFF set immediately
 * @return                  `true` if set successfully and `false` if the given string does not exist as an option in the roller
 *)
function lv_roller_set_selected_str(obj: Plv_obj_t; const sel_opt: AnsiString; anim: lv_anim_enable_t): Boolean; cdecl; external;

(**
 * Set the height to show the given number of rows (options)
 * @param obj       pointer to a roller object
 * @param row_cnt   number of desired visible rows
 *)
procedure lv_roller_set_visible_row_count(obj: Plv_obj_t; row_cnt: Integer); cdecl; external;

(**
 * Get the index of the selected option
 * @param obj       pointer to a roller object
 * @return          index of the selected option (0 ... number of option - 1);
 *)
function lv_roller_get_selected(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the current selected option as a string.
 * @param obj       pointer to roller object
 * @param buf       pointer to an array to store the string
 * @param buf_size  size of `buf` in bytes. 0: to ignore it.
 *)
procedure lv_roller_get_selected_str(const obj: Plv_obj_t; buf: AnsiString; buf_size: Integer); cdecl; external;

(**
 * Get the options of a roller
 * @param obj       pointer to roller object
 * @return          the options separated by '\n'-s (E.g. "Option1\nOption2\nOption3")
 *)
function lv_roller_get_options(const obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the total number of options
 * @param obj   pointer to a roller object
 * @return      the total number of options
 *)
function lv_roller_get_option_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get an option as a string.
 * @param obj       pointer to roller object
 * @param option    index of chosen option
 * @param buf       pointer to an array to store the string
 * @param buf_size  size of `buf` in bytes. 0: to ignore it.
 * @return          LV_RESULT_OK if option found
 *)
function lv_roller_get_option_str(obj: Plv_obj_t; option: LongWord; buf: PChar; buf_size: LongWord): Integer; cdecl; external;

(**
 * Bind an integer Subject to a Roller's value.
 * @param obj       pointer to Roller
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_roller_bind_value(obj: Plv_obj_t; subject: Pointer): Plv_obj_t; cdecl; external;

(**
 * Create an scale object
 * @param parent    pointer to an object, it will be the parent of the new scale
 * @return          pointer to created Scale Widget
 *)
function lv_scale_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set scale mode. See lv_scale_mode_t.
 * @param obj       pointer to Scale Widget
 * @param mode      the new scale mode
 *)
procedure lv_scale_set_mode(obj: Plv_obj_t; mode: lv_scale_mode_t); cdecl; external;

(**
 * Set scale total tick count (including minor and major ticks).
 * @param obj       pointer to Scale Widget
 * @param total_tick_count    New total tick count
 *)
procedure lv_scale_set_total_tick_count(obj: Plv_obj_t; total_tick_count: Integer); cdecl; external;

(**
 * Sets how often major ticks are drawn.
 * @param obj                 pointer to Scale Widget
 * @param major_tick_every    the new count for major tick drawing
 *)
procedure lv_scale_set_major_tick_every(obj: Plv_obj_t; major_tick_every: Integer); cdecl; external;

(**
 * Sets label visibility.
 * @param obj           pointer to Scale Widget
 * @param show_label    true/false to enable tick label
 *)
procedure lv_scale_set_label_show(obj: Plv_obj_t; show_label: boolean); cdecl; external;

(**
 * Set minimum and maximum values on Scale.
 * @param obj       pointer to Scale Widget
 * @param min       minimum value of Scale
 * @param max       maximum value of Scale
 *)
procedure lv_scale_set_range(obj: Plv_obj_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set minimum values on Scale.
 * @param obj       pointer to Scale Widget
 * @param min       minimum value of Scale
 *)
procedure lv_scale_set_min_value(obj: Plv_obj_t; min: Integer); cdecl; external;

(**
 * Set maximum values on Scale.
 * @param obj       pointer to Scale Widget
 * @param min       minimum value of Scale
 *)
procedure lv_scale_set_max_value(obj: Plv_obj_t; max: Integer); cdecl; external;

(**
 * Set angle between the low end and the high end of the Scale.
 * (Applies only to round Scales.)
 * @param obj         pointer to Scale Widget
 * @param max_angle   angle in degrees from Scale minimum where top end of Scale will be drawn
 *)
procedure lv_scale_set_angle_range(obj: Plv_obj_t; angle_range: Integer); cdecl;  external;

(**
 * Set angular offset from the 3-o'clock position of the low end of the Scale.
 * (Applies only to round Scales.)
 * @param obj       pointer to Scale Widget
 * @param rotation  clockwise angular offset (in degrees) from the 3-o'clock position
 *                  of the low end of the scale; negative and >360 values are first normalized
 *                  to range [0..360].
 *                  Examples:
 *                      -   0 = 3 o'clock (right side)
 *                      -  30 = 4 o'clock
 *                      -  60 = 5 o'clock
 *                      -  90 = 6 o'clock
 *                      - 135 = midway between 7 and 8 o'clock (default)
 *                      - 180 = 9 o'clock
 *                      - 270 = 12 o'clock
 *                      - 300 = 1 o'clock
 *                      - 330 = 2 o'clock
 *                      - -30 = 2 o'clock
 *                      - 390 = 4 o'clock
 *)
procedure lv_scale_set_rotation(obj: Plv_obj_t; rotation: Integer); cdecl; external;

(**
 * Point line needle to specified value.
 * @param obj              pointer to Scale Widget
 * @param needle_line      needle_line of the Scale. The line points will be allocated and
 *                         managed by the Scale unless the line point array was previously set
 *                         using `lv_line_set_points_mutable`.
 * @param needle_length    length of the needle
 *                         - needle_length>0: needle_length=needle_length;
 *                         - needle_length<0: needle_length=radius-|needle_length|;
 * @param value            Scale value needle will point to
 *)
procedure lv_scale_set_line_needle_value(obj: Plv_obj_t; needle_line: Plv_obj_t; needle_length: Integer; value: Integer); cdecl; external;

(**
 * Point image needle to specified value;
   image must point to the right. E.g. -O------>
 * @param obj              pointer to Scale Widget
 * @param needle_img       pointer to needle's Image
 * @param value            Scale value needle will point to
 *)
procedure lv_scale_set_image_needle_value(obj: Plv_obj_t; needle_img: Plv_obj_t; value: Integer); cdecl; external;

(**
 * Set custom text source for major ticks labels.
 * @param obj       pointer to Scale Widget
 * @param txt_src   pointer to an array of strings which will be display at major ticks;
 *                  last element must be a NULL pointer.
 *)
procedure lv_scale_set_text_src(obj: Plv_obj_t; txt_src: PAnsiString); cdecl; external;

(**
 * Draw Scale after all its children are drawn.
 * @param obj       pointer to Scale Widget
 * @param en        true: enable post draw
 *)
procedure lv_scale_set_post_draw(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Draw Scale ticks on top of all other parts.
 * @param obj       pointer to Scale Widget
 * @param en        true: enable draw ticks on top of all parts
 *)
procedure lv_scale_set_draw_ticks_on_top(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Add a Section to specified Scale.  Section will not be drawn until
 * a valid range is set for it using `lv_scale_set_section_range()`.
 * @param obj       pointer to Scale Widget
 * @return          pointer to new Section
 *)
function lv_scale_add_section(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * DEPRECATED, use lv_scale_set_section_range instead.
 * Set range for specified Scale Section
 * @param section       pointer to Section
 * @param range_min     Section new minimum value
 * @param range_max     Section new maximum value
 *)
procedure lv_scale_section_set_range(section: Plv_obj_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set the range of a scale section
 * @param scale         pointer to scale
 * @param section       pointer to section
 * @param range_min     the section's new minimum value
 * @param range_max     the section's new maximum value
 *)
procedure lv_scale_set_section_range(scale: Plv_obj_t; section: Plv_obj_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set the minimum value of a scale section
 * @param scale         pointer to scale
 * @param section       pointer to section
 * @param min           the section's new minimum value
 *)
procedure lv_scale_set_section_min_value(scale: Plv_obj_t; section: Plv_obj_t; min: Integer); cdecl; external;

(**
 * Set the maximum value of a scale section
 * @param scale         pointer to scale
 * @param section       pointer to section
 * @param max           the section's new maximum value
 *)
procedure lv_scale_set_section_max_value(scale: Plv_obj_t; section: Plv_obj_t; max: Integer); cdecl; external;

(**
 * DEPRECATED, use lv_scale_set_section_style_main/indicator/items instead.
 * Set style for specified part of Section.
 * @param section             pointer to Section
 * @param part                the part of the Scale the style will apply to, e.g. LV_PART_INDICATOR
 * @param section_part_style  pointer to style to apply
 *)
procedure lv_scale_section_set_style(section: Plv_obj_t; part: Integer; section_part_style: Plv_obj_t); cdecl; external;

(**
 * Set the style of the line on a section.
 * @param scale         pointer to scale
 * @param section       pointer to section
 * @param style         point to a style
 *)
procedure lv_scale_set_section_style_main(scale: Plv_obj_t; section: Plv_obj_t; const style: Plv_obj_t); cdecl; external;

(**
 * Set the style of the major ticks and label on a section.
 * @param scale         pointer to scale
 * @param section       pointer to section
 * @param style         point to a style
 *)
procedure lv_scale_set_section_style_indicator(scale: Plv_obj_t; section: Plv_obj_t; const style: Plv_obj_t); cdecl; external;

(**
 * Set the style of the minor ticks on a section.
 * @param scale         pointer to scale
 * @param section       pointer to section
 * @param style         point to a style
 *)
procedure lv_scale_set_section_style_items(scale: Plv_obj_t; section: Plv_obj_t; const style: Plv_obj_t); cdecl; external;

(**
 * Get scale mode. See lv_scale_mode_t
 * @param obj   pointer to Scale Widget
 * @return      Scale mode
 *)
function lv_scale_get_mode(obj: Plv_obj_t): lv_scale_mode_t; cdecl; external;

(**
 * Get scale total tick count (including minor and major ticks)
 * @param obj   pointer to Scale Widget
 * @return      Scale total tick count
 *)
function lv_scale_get_total_tick_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get how often the major tick will be drawn
 * @param obj   pointer to Scale Widget
 * @return      Scale major tick every count
 *)
function lv_scale_get_major_tick_every(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get angular location of low end of Scale.
 * @param obj   pointer to Scale Widget
 * @return      Scale low end angular location
 *)
function lv_scale_get_rotation(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Gets label visibility
 * @param obj   pointer to Scale Widget
 * @return      true if tick label is enabled, false otherwise
 *)
function lv_scale_get_label_show(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get Scale's range in degrees
 * @param obj   pointer to Scale Widget
 * @return      Scale's angle_range
 *)
function lv_scale_get_angle_range(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get minimum value for Scale
 * @param obj   pointer to Scale Widget
 * @return      Scale's minimum value
 *)
function lv_scale_get_range_min_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get maximum value for Scale
 * @param obj   pointer to Scale Widget
 * @return      Scale's maximum value
 *)
function lv_scale_get_range_max_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Bind an integer subject to a scales section minimum value
 * @param obj       pointer to a Scale
 * @param section   pointer to a Scale section
 * @param subject   pointer to a Subject
 * @return          pointer to newly-created Observer
 *)
function lv_scale_bind_section_min_value(): Plv_obj_t; cdecl; external;

(**
 * Bind an integer subject to a scales section maximum value
 * @param obj       pointer to an Scale
 * @param section   pointer to a Scale section
 * @param subject   pointer to a Subject
 * @return          pointer to newly-created Observer
 *)
function lv_scale_bind_section_max_value(): Plv_obj_t; cdecl; external;

(**
 * Create a slider object
 * @param parent    pointer to an object, it will be the parent of the new slider.
 * @return          pointer to the created slider
 *)
function lv_slider_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set a new value on the slider
 * @param obj       pointer to a slider object
 * @param value     the new value
 * @param anim      LV_ANIM_ON: set the value with an animation; LV_ANIM_OFF: change the value immediately
 *)
procedure lv_slider_set_value(obj: Plv_obj_t; value: Integer; anim: lv_anim_enable_t); cdecl; external;

(**
 * Set a new value for the left knob of a slider
 * @param obj       pointer to a slider object
 * @param value     new value
 * @param anim      LV_ANIM_ON: set the value with an animation; LV_ANIM_OFF: change the value immediately
 *)
procedure lv_slider_set_start_value(obj: Plv_obj_t; value: Integer; anim: lv_anim_enable_t); cdecl; external;

(**
 * Set the minimum and the maximum values of a bar
 * @param obj       pointer to the slider object
 * @param min       minimum value
 * @param max       maximum value
 *)
procedure lv_slider_set_range(obj: Plv_obj_t; min: Integer; max: Integer); cdecl; external;

(**
 * Set the minimum values of a bar
 * @param obj       pointer to the slider object
 * @param min       minimum value
 *)
procedure lv_slider_set_min_value(obj: Plv_obj_t; min: Integer); cdecl; external;

(**
 * Set the maximum values of a bar
 * @param obj       pointer to the slider object
 * @param max       maximum value
 *)
procedure lv_slider_set_max_value(obj: Plv_obj_t; max: Integer); cdecl; external;

(**
 * Set the mode of slider.
 * @param obj       pointer to a slider object
 * @param mode      the mode of the slider. See `lv_slider_mode_t`
 *)
procedure lv_slider_set_mode(obj: Plv_obj_t; mode: lv_slider_mode_t); cdecl; external;

(**
 * Set the orientation of slider.
 * @param obj           pointer to a slider object
 * @param orientation   slider  orientation from `lv_slider_orientation_t`
 *)
procedure lv_slider_set_orientation(obj: Plv_obj_t; orientation: lv_slider_orientation_t); cdecl; external;

(**
 * Get the value of the main knob of a slider
 * @param obj       pointer to a slider object
 * @return          the value of the main knob of the slider
 *)
function lv_slider_get_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the value of the left knob of a slider
 * @param obj       pointer to a slider object
 * @return          the value of the left knob of the slider
 *)
function lv_slider_get_left_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the minimum value of a slider
 * @param obj       pointer to a slider object
 * @return          the minimum value of the slider
 *)
function lv_slider_get_min_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the maximum value of a slider
 * @param obj       pointer to a slider object
 * @return          the maximum value of the slider
 *)
function lv_slider_get_max_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Give the slider is being dragged or not
 * @param obj       pointer to a slider object
 * @return          true: drag in progress false: not dragged
 *)
function lv_slider_is_dragged(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the mode of the slider.
 * @param slider       pointer to a slider object
 * @return          see `lv_slider_mode_t`
 *)
function lv_slider_get_mode(slider: Plv_obj_t): lv_slider_mode_t; cdecl; external;

(**
 * Get the orientation of slider.
 * @param obj       pointer to a slider object
 * @return          slider orientation from `lv_slider_orientation_t`
 *)
function lv_slider_get_orientation(slider: Plv_obj_t): lv_slider_orientation_t; cdecl; external;

(**
 * Give the slider is in symmetrical mode or not
 * @param obj       pointer to slider object
 * @return          true: in symmetrical mode false : not in
 *)
function lv_slider_is_symmetrical(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Bind an integer or float Subject to a Slider's value.
 * @param obj       pointer to Slider
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_slider_bind_value(): Plv_obj_t; cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_span_stack_init(); cdecl; external;

procedure lv_span_stack_deinit(); cdecl; external;

(**
 * Create a spangroup object
 * @param parent    pointer to an object, it will be the parent of the new spangroup
 * @return          pointer to the created spangroup
 *)
function lv_spangroup_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a span string descriptor and add to spangroup.
 * @param obj       pointer to a spangroup object.
 * @return          pointer to the created span.
 *)
function lv_spangroup_add_span(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Remove the span from the spangroup and free memory.
 * @param obj   pointer to a spangroup object.
 * @param span  pointer to a span.
 * @note        Note that before calling `lv_spangroup_delete_span`
 *              `lv_observer_remove` needs to be called manually as LVGL can't remove the
 *              binding automatically.
 *)
procedure lv_spangroup_delete_span(obj: Plv_obj_t; span: Plv_obj_t); cdecl; external;

(**
 * Set a new text for a span. Memory will be allocated to store the text by the span.
 * As the spangroup is not passed a redraw (invalidation) can't be triggered automatically.
 * Therefore `lv_spangroup_refresh(spangroup)` needs to be called manually,
 * @param span  pointer to a span.
 * @param text  pointer to a text.
 *)
procedure lv_span_set_text(span: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set a static text. It will not be saved by the span so the 'text' variable
 * has to be 'alive' while the span exist.
 * As the spangroup is not passed a redraw (invalidation) can't be triggered automatically.
 * Therefore `lv_spangroup_refresh(spangroup)` needs to be called manually,
 *
 * @param span  pointer to a span.
 * @param text  pointer to a text.
 *)
procedure lv_span_set_text_static(span: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set a new text for a span. Memory will be allocated to store the text by the span.
 * @param obj   pointer to a spangroup widget.
 * @param span  pointer to a span.
 * @param text  pointer to a text.
 *)
procedure lv_spangroup_set_span_text(obj: Plv_obj_t; span: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set a new text for a span. Memory will be allocated to store the text by the span.
 * @param obj   pointer to a spangroup widget.
 * @param span  pointer to a span.
 * @param text  pointer to a text.
 *)
procedure lv_spangroup_set_span_text_static(obj: Plv_obj_t; span: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Set a static text. It will not be saved by the span so the 'text' variable
 * has to be 'alive' while the span exist.
 * @param span  pointer to a span.
 * @param text  pointer to a text.
 *)
//procedure lv_span_set_text_static(span: Plv_obj_t; const text: AnsiString); cdecl; external;

(**
 * Copy all style properties of style to the bbuilt-in static style of the span.
 * @param obj       pointer_to a spangroup
 * @param span      pointer to a span.
 * @param style     pointer to a style to copy into the span's built-in style
 *)
procedure lv_spangroup_set_span_style(obj: Plv_obj_t; span: Plv_obj_t; const style: Plv_obj_t); cdecl; external;

(**
 * DEPRECATED. Use the text_align style property instead
 * Set the align of the spangroup.
 * @param obj   pointer to a spangroup object.
 * @param align see lv_text_align_t for details.
 *)
procedure lv_spangroup_set_align(obj: Plv_obj_t; align: Integer); cdecl; external;

(**
 * Set the overflow of the spangroup.
 * @param obj       pointer to a spangroup object.
 * @param overflow  see lv_span_overflow_t for details.
 *)
procedure lv_spangroup_set_overflow(obj: Plv_obj_t; overflow: lv_span_overflow_t); cdecl; external;

(**
 * Set the indent of the spangroup.
 * @param obj       pointer to a spangroup object.
 * @param indent    the first line indentation
 *)
procedure lv_spangroup_set_indent(obj: Plv_obj_t; indent: Integer); cdecl; external;

(**
 * DEPRECATED, set the width to LV_SIZE_CONTENT or fixed value to control expanding/wrapping"
 * Set the mode of the spangroup.
 * @param obj       pointer to a spangroup object.
 * @param mode      see lv_span_mode_t for details.
 *)
procedure lv_spangroup_set_mode(obj: Plv_obj_t; mode: lv_span_mode_t); cdecl; external;

(**
 * Set maximum lines of the spangroup.
 * @param obj       pointer to a spangroup object.
 * @param lines     max lines that can be displayed in LV_SPAN_MODE_BREAK mode. < 0 means no limit.
 *)
procedure lv_spangroup_set_max_lines(obj: Plv_obj_t; lines: Integer); cdecl; external;

(**
 * Get a pointer to the style of a span's built-in style.
 * Any lv_style_set_... functions can be applied on the returned style.
 * @param span  pointer to the span
 * @return      pointer to the style. (valid as long as the span is valid)
 *)
function lv_span_get_style(span: Plv_span_t): Plv_obj_t; cdecl; external;

(**
 * Get a pointer to the text of a span
 * @param span  pointer to the span
 * @return      pointer to the text
 *)
function lv_span_get_text(span: Plv_span_t): AnsiString; cdecl; external;

(**
 * Get a spangroup child by its index.
 *
 * @param obj   The spangroup object
 * @param id    the index of the child.
 *              0: the oldest (firstly created) child
 *              1: the second oldest
 *              child count-1: the youngest
 *              -1: the youngest
 *              -2: the second youngest
 * @return      The child span at index `id`, or NULL if the ID does not exist
 *)
function lv_spangroup_get_child(obj: Plv_obj_t; id: Integer): Plv_obj_t; cdecl; external;

(**
 * Get number of spans
 * @param obj   the spangroup object to get the child count of.
 * @return      the span count of the spangroup.
 *)
function lv_spangroup_get_span_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the align of the spangroup.
 * @param obj   pointer to a spangroup object.
 * @return      the align value.
 *)
function lv_spangroup_get_align(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the overflow of the spangroup.
 * @param obj   pointer to a spangroup object.
 * @return      the overflow value.
 *)
function lv_spangroup_get_overflow(obj: Plv_obj_t): lv_span_overflow_t; cdecl; external;

(**
 * Get the indent of the spangroup.
 * @param obj   pointer to a spangroup object.
 * @return      the indent value.
 *)
function lv_spangroup_get_indent(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the mode of the spangroup.
 * @param obj   pointer to a spangroup object.
 *)
function lv_spangroup_get_mode(obj: Plv_obj_t): lv_span_mode_t; cdecl; external;

(**
 * Get maximum lines of the spangroup.
 * @param obj   pointer to a spangroup object.
 * @return      the max lines value.
 *)
function lv_spangroup_get_max_lines(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get max line height of all span in the spangroup.
 * @param obj   pointer to a spangroup object.
 *)
function lv_spangroup_get_max_line_height(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the text content width when all span of spangroup on a line.
 * @param obj       pointer to a spangroup object.
 * @param max_width if text content width >= max_width, return max_width
 * to reduce computation, if max_width == 0, returns the text content width.
 * @return text     content width or max_width.
 *)
function lv_spangroup_get_expand_width(obj: Plv_obj_t; max_width: LongWord): Integer; cdecl; external;

(**
 * Get the text content height with width fixed.
 * @param obj       pointer to a spangroup object.
 * @param width     the width of the span group.

 *)
function lv_spangroup_get_expand_height(obj: Plv_obj_t; width: LongWord): Integer; cdecl; external;

(**
 * Get the span's coords in the spangroup.
 * @note Before calling this function, please make sure that the layout of span group has been updated.
 * Like calling lv_obj_update_layout() like function.
 *
 *     +--------+
 *     |Heading +--->------------------+
 *     |  Pos   |   |     Heading      |
 *     +--------+---+------------------+
 *     |                               |
 *     |                               |
 *     |                               |
 *     |            Middle   +--------+|
 *     |                     |Trailing||
 *     |                   +-|  Pos   ||
 *     |                   | +--------+|
 *     +-------------------v-----------+
 *     |     Trailing      |
 *     +-------------------+
 * @param obj       pointer to a spangroup object.
 * @param span      pointer to a span.
 * @return the span's coords in the spangroup.
 *)
function lv_spangroup_get_span_coords(obj: Plv_obj_t; const span: Plv_obj_t): lv_span_coords_t; cdecl; external;

(**
 * Get the span object by point.
 * @param obj       pointer to a spangroup object.
 * @param point     pointer to point containing absolute coordinates
 * @return          pointer to the span under the point or `NULL` if not found.
 *)
function lv_spangroup_get_span_by_point(obj: Plv_obj_t; point: Plv_point_t): Plv_obj_t; cdecl; external;

(**
 * Update the mode of the spangroup.
 * @param obj   pointer to a spangroup object.
 *)
procedure lv_spangroup_refresh(obj: Plv_obj_t); cdecl; external;

(**
 * Bind an integer, string, or pointer Subject to a Spangroup's Span.
 * @param obj       pointer to Spangroup
 * @param span      pointer to Span
 * @param subject   pointer to Subject
 * @param fmt       optional printf-like format string with 1 format specifier (e.g. "%d Â°C")
 *                  or NULL to bind to the value directly.
 * @return          pointer to newly-created Observer
 * @note            If `fmt == NULL` strings and pointers (`\0` terminated string) will be shown
 *                  as text as they are, integers as %d, floats as %0.1f
 *)
function lv_spangroup_bind_span_text(): Plv_obj_t; cdecl; external;

(**
 * Create a text area object
 * @param parent    pointer to an object, it will be the parent of the new text area
 * @return          pointer to the created text area
 *)
function lv_textarea_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Insert a character to the current cursor position.
 * To add a wide char, e.g. 'Á' use `lv_text_encoded_conv_wc('Á')`
 * @param obj       pointer to a text area object
 * @param c         a character (e.g. 'a')
 *)
procedure lv_textarea_add_char(obj: Plv_obj_t; c: Integer); cdecl; external;

(**
 * Insert a text to the current cursor position
 * @param obj       pointer to a text area object
 * @param txt       a '\0' terminated string to insert
 *)
procedure lv_textarea_add_text(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Delete a the left character from the current cursor position
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_delete_char(obj: Plv_obj_t); cdecl; external;

(**
 * Delete the right character from the current cursor position
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_delete_char_forward(obj: Plv_obj_t); cdecl; external;

(**
 * Set the text of a text area
 * @param obj       pointer to a text area object
 * @param txt       pointer to the text
 *)
procedure lv_textarea_set_text(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Set the placeholder text of a text area
 * @param obj       pointer to a text area object
 * @param txt       pointer to the text
 *)
procedure lv_textarea_set_placeholder_text(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Set the cursor position
 * @param obj       pointer to a text area object
 * @param pos       the new cursor position in character index
 *                  < 0 : index from the end of the text
 *                  LV_TEXTAREA_CURSOR_LAST: go after the last character
 *)
procedure lv_textarea_set_cursor_pos(obj: Plv_obj_t; pos: Integer); cdecl; external;

(**
 * Enable/Disable the positioning of the cursor by clicking the text on the text area.
 * @param obj       pointer to a text area object
 * @param en        true: enable click positions; false: disable
 *)
procedure lv_textarea_set_cursor_click_pos(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Enable/Disable password mode
 * @param obj       pointer to a text area object
 * @param en        true: enable, false: disable
 *)
procedure lv_textarea_set_password_mode(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Set the replacement characters to show in password mode
 * @param obj       pointer to a text area object
 * @param bullet    pointer to the replacement text
 *)
procedure lv_textarea_set_password_bullet(obj: Plv_obj_t; const bullet: AnsiString); cdecl; external;

(**
 * Configure the text area to one line or back to normal
 * @param obj       pointer to a text area object
 * @param en        true: one line, false: normal
 *)
procedure lv_textarea_set_one_line(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Set a list of characters. Only these characters will be accepted by the text area
 * @param obj       pointer to a text area object
 * @param list      list of characters. Only the pointer is saved. E.g. "+-.,0123456789"
 *)
procedure lv_textarea_set_accepted_chars(obj: Plv_obj_t; const list: AnsiString); cdecl; external;

(**
 * Set max length of a Text Area.
 * @param obj       pointer to a text area object
 * @param num       the maximal number of characters can be added (`lv_textarea_set_text` ignores it)
 *)
procedure lv_textarea_set_max_length(obj: Plv_obj_t; num: Integer); cdecl; external;

(**
 * In `LV_EVENT_INSERT` the text which planned to be inserted can be replaced by another text.
 * It can be used to add automatic formatting to the text area.
 * @param obj       pointer to a text area object
 * @param txt       pointer to a new string to insert. If `""` no text will be added.
 *                  The variable must be live after the `event_cb` exists. (Should be `global` or `static`)
 *)
procedure lv_textarea_set_insert_replace(obj: Plv_obj_t; const txt: AnsiString); cdecl; external;

(**
 * Enable/disable selection mode.
 * @param obj       pointer to a text area object
 * @param en        true or false to enable/disable selection mode
 *)
procedure lv_textarea_set_text_selection(obj: Plv_obj_t; en: boolean); cdecl; external;

(**
 * Set how long show the password before changing it to '*'
 * @param obj       pointer to a text area object
 * @param time      show time in milliseconds. 0: hide immediately.
 *)
procedure lv_textarea_set_password_show_time(obj: Plv_obj_t; time: Integer); cdecl; external;

(**
 * @deprecated Use the normal text_align style property instead
 * Set the label's alignment.
 * It sets where the label is aligned (in one line mode it can be smaller than the text area)
 * and how the lines of the area align in case of multiline text area
 * @param obj       pointer to a text area object
 * @param align     the align mode from ::lv_text_align_t
 *)
procedure lv_textarea_set_align(obj: Plv_obj_t; align: Integer); cdecl; external;

(**
 * Get the text of a text area. In password mode it gives the real text (not '*'s).
 * @param obj       pointer to a text area object
 * @return          pointer to the text
 *)
function lv_textarea_get_text(const obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the placeholder text of a text area
 * @param obj       pointer to a text area object
 * @return          pointer to the text
 *)
function lv_textarea_get_placeholder_text(obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the label of a text area
 * @param obj       pointer to a text area object
 * @return          pointer to the label object
 *)
function lv_textarea_get_label(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the current cursor position in character index
 * @param obj       pointer to a text area object
 * @return          the cursor position
 *)
function lv_textarea_get_cursor_pos(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get whether the cursor click positioning is enabled or not.
 * @param obj       pointer to a text area object
 * @return          true: enable click positions; false: disable
 *)
function lv_textarea_get_cursor_click_pos(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the password mode attribute
 * @param obj       pointer to a text area object
 * @return          true: password mode is enabled, false: disabled
 *)
function lv_textarea_get_password_mode(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the replacement characters to show in password mode
 * @param obj       pointer to a text area object
 * @return          pointer to the replacement text
 *)
function lv_textarea_get_password_bullet(obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get the one line configuration attribute
 * @param obj       pointer to a text area object
 * @return          true: one line configuration is enabled, false: disabled
 *)
function lv_textarea_get_one_line(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get a list of accepted characters.
 * @param obj       pointer to a text area object
 * @return          list of accented characters.
 *)
function lv_textarea_get_accepted_chars(obj: Plv_obj_t): AnsiString; cdecl; external;

(**
 * Get max length of a Text Area.
 * @param obj       pointer to a text area object
 * @return          the maximal number of characters to be add
 *)
function lv_textarea_get_max_length(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Find whether text is selected or not.
 * @param obj       pointer to a text area object
 * @return          whether text is selected or not
 *)
function lv_textarea_text_is_selected(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Find whether selection mode is enabled.
 * @param obj       pointer to a text area object
 * @return          true: selection mode is enabled, false: disabled
 *)
function lv_textarea_get_text_selection(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Set how long show the password before changing it to '*'
 * @param obj       pointer to a text area object
 * @return          show time in milliseconds. 0: hide immediately.
 *)
function lv_textarea_get_password_show_time(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get a the character from the current cursor position
 * @param obj       pointer to a text area object
 * @return          a the character or 0
 *)
function lv_textarea_get_current_char(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Clear the selection on the text area.
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_clear_selection(obj: Plv_obj_t); cdecl; external;

(**
 * Move the cursor one character right
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_cursor_right(obj: Plv_obj_t); cdecl; external;

(**
 * Move the cursor one character left
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_cursor_left(obj: Plv_obj_t); cdecl; external;

(**
 * Move the cursor one line down
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_cursor_down(obj: Plv_obj_t); cdecl; external;

(**
 * Move the cursor one line up
 * @param obj       pointer to a text area object
 *)
procedure lv_textarea_cursor_up(obj: Plv_obj_t); cdecl; external;

(**
 * Create a spinbox object
 * @param parent    pointer to an object, it will be the parent of the new spinbox
 * @return          pointer to the created spinbox
 *)
function lv_spinbox_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set spinbox value
 * @param obj   pointer to spinbox
 * @param v     value to be set
 *)
procedure lv_spinbox_set_value(obj: Plv_obj_t; v: Integer); cdecl; external;

(**
 * Set spinbox rollover function
 * @param obj       pointer to spinbox
 * @param rollover  true or false to enable or disable (default)
 *)
procedure lv_spinbox_set_rollover(obj: Plv_obj_t; rollover: boolean); cdecl; external;

(**
 * Set spinbox digit format (digit count and decimal format)
 * @param obj           pointer to spinbox
 * @param digit_count   number of digit excluding the decimal separator and the sign
 * @param sep_pos       number of digit before the decimal point. If 0, decimal point is not
 * shown
 *)
procedure lv_spinbox_set_digit_format(obj: Plv_obj_t; digit_count: Integer; sep_pos: Integer); cdecl; external;

(**
 * Set the number of digits
 * @param obj           pointer to spinbox
 * @param digit_count   number of digits
 *)
procedure lv_spinbox_set_digit_count(obj: Plv_obj_t; digit_count: Integer); cdecl; external;

(**
 * Set the position of the decimal point
 * @param obj           pointer to spinbox
 * @param dec_point_pos 0: there is no separator, 2: two integer digits
 *)
procedure lv_spinbox_set_dec_point_pos(obj: Plv_obj_t; dec_point_pos: Integer); cdecl; external;

(**
 * Set spinbox step
 * @param obj   pointer to spinbox
 * @param step  steps on increment/decrement. Can be 1, 10, 100, 1000, etc the digit that will change.
 *)
procedure lv_spinbox_set_step(obj: Plv_obj_t; step: Integer); cdecl; external;

(**
 * Set spinbox value range
 * @param obj       pointer to spinbox
 * @param min_value minimum value, inclusive
 * @param max_value maximum value, inclusive
 *)
procedure lv_spinbox_set_range(obj: Plv_obj_t; min_value: Integer; max_value: Integer); cdecl; external;

(**
 * Set the minimum value
 * @param obj       pointer to spinbox
 * @param min_value the minimum value
 *)
procedure lv_spinbox_set_min_value(obj: Plv_obj_t; min_value: Integer); cdecl; external;

(**
 * Set the maximum value
 * @param obj       pointer to spinbox
 * @param max_value the maximum value
 *)
procedure lv_spinbox_set_max_value(obj: Plv_obj_t; max_value: Integer); cdecl; external;

(**
 * Set cursor position to a specific digit for edition
 * @param obj   pointer to spinbox
 * @param pos   selected position in spinbox
 *)
procedure lv_spinbox_set_cursor_pos(obj: Plv_obj_t; pos: Integer); cdecl; external;

(**
 * Set direction of digit step when clicking an encoder button while in editing mode
 * @param obj           pointer to spinbox
 * @param direction     the direction (LV_DIR_RIGHT or LV_DIR_LEFT)
 *)
procedure lv_spinbox_set_digit_step_direction(obj: Plv_obj_t; direction: Integer); cdecl; external;

(**
 * Get spinbox rollover function status
 * @param obj   pointer to spinbox
 *)
function lv_spinbox_get_rollover(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the spinbox numeral value (user has to convert to float according to its digit format)
 * @param obj   pointer to spinbox
 * @return      value integer value of the spinbox
 *)
function lv_spinbox_get_value(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the spinbox step value (user has to convert to float according to its digit format)
 * @param obj   pointer to spinbox
 * @return      value integer step value of the spinbox
 *)
function lv_spinbox_get_step(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Select next lower digit for edition by dividing the step by 10
 * @param obj   pointer to spinbox
 *)
procedure lv_spinbox_step_next(obj: Plv_obj_t); cdecl; external;

(**
 * Select next higher digit for edition by multiplying the step by 10
 * @param obj   pointer to spinbox
 *)
procedure lv_spinbox_step_prev(obj: Plv_obj_t); cdecl; external;

(**
 * Increment spinbox value by one step
 * @param obj   pointer to spinbox
 *)
procedure lv_spinbox_increment(obj: Plv_obj_t); cdecl; external;

(**
 * Decrement spinbox value by one step
 * @param obj   pointer to spinbox
 *)
procedure lv_spinbox_decrement(obj: Plv_obj_t); cdecl; external;

(**
 * Bind an integer subject to a Spinbox's value.
 * @param obj       pointer to Spinbox
 * @param subject   pointer to Subject
 * @return          pointer to newly-created Observer
 *)
function lv_spinbox_bind_value(): Plv_obj_t; cdecl; external;

(**
 * Create a spinner widget
 * @param parent    pointer to an object, it will be the parent of the new spinner.
 * @return          the created spinner
 *)
function lv_spinner_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the animation time and arc length of the spinner
 * @param obj       pointer to a spinner
 * @param t         the animation time in milliseconds
 * @param angle     the angle of the arc in degrees
 *)
procedure lv_spinner_set_anim_params(obj: Plv_obj_t; t: Integer; angle: Integer); cdecl; external;

(**
 * Create a switch object
 * @param parent    pointer to an object, it will be the parent of the new switch
 * @return          pointer to the created switch
 *)
function lv_switch_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the orientation of switch.
 * @param obj           pointer to switch object
 * @param orientation   switch orientation from `lv_switch_orientation_t`
 *)
procedure lv_switch_set_orientation(obj: Plv_obj_t; orientation: lv_switch_orientation_t); cdecl; external;

(**
 * Get the orientation of switch.
 * @param obj       pointer to switch object
 * @return          switch orientation from ::lv_switch_orientation_t
 *)
function lv_switch_get_orientation(obj: Plv_obj_t): lv_switch_orientation_t; cdecl; external;

(**
 * Create a table object
 * @param parent        pointer to an object, it will be the parent of the new table
 * @return              pointer to the created table
 *)
function lv_table_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the value of a cell.
 * @param obj           pointer to a Table object
 * @param row           id of the row [0 .. row_cnt -1]
 * @param col           id of the column [0 .. col_cnt -1]
 * @param txt           text to display in the cell. It will be copied and saved so this variable is not required after this function call.
 * @note                New roes/columns are added automatically if required
 *)
procedure lv_table_set_cell_value(obj: Plv_obj_t; row: Integer; col: Integer; const txt: AnsiString); cdecl; external;

(**
 * Set the number of rows
 * @param obj           table pointer to a Table object
 * @param row_cnt       number of rows
 *)
procedure lv_table_set_row_count(obj: Plv_obj_t; row_cnt: Integer); cdecl; external;

(**
 * Set the number of columns
 * @param obj       table pointer to a Table object
 * @param col_cnt   number of columns.
 *)
procedure lv_table_set_column_count(obj: Plv_obj_t; col_cnt: Integer); cdecl; external;

(**
 * Set the width of a column
 * @param obj       table pointer to a Table object
 * @param col_id    id of the column [0 .. LV_TABLE_COL_MAX -1]
 * @param w         width of the column
 *)
procedure lv_table_set_column_width(obj: Plv_obj_t; col_id: Integer; w: Integer); cdecl; external;

(**
 * Add control bits to the cell.
 * @param obj       pointer to a Table object
 * @param row       id of the row [0 .. row_cnt -1]
 * @param col       id of the column [0 .. col_cnt -1]
 * @param ctrl      OR-ed values from ::lv_table_cell_ctrl_t
 *)
procedure lv_table_set_cell_ctrl(obj: Plv_obj_t; row: Integer; col: Integer; ctrl: lv_table_cell_ctrl_t); cdecl; external;

(**
 * Clear control bits of the cell.
 * @param obj       pointer to a Table object
 * @param row       id of the row [0 .. row_cnt -1]
 * @param col       id of the column [0 .. col_cnt -1]
 * @param ctrl      OR-ed values from ::lv_table_cell_ctrl_t
 *)
procedure lv_table_clear_cell_ctrl(obj: Plv_obj_t; row: Integer; col: Integer; ctrl: lv_table_cell_ctrl_t); cdecl; external;

(**
 * Add custom user data to the cell.
 * @param obj       pointer to a Table object
 * @param row       id of the row [0 .. row_cnt -1]
 * @param col       id of the column [0 .. col_cnt -1]
 * @param user_data pointer to the new user_data.
 *                  Should be allocated by `lv_malloc`,
 *                  and it will be freed automatically when the table is deleted or
 *                  when the cell is dropped due to lower row or column count.
 *)
procedure lv_table_set_cell_user_data(obj: Plv_obj_t; row: Integer; col: Integer; user_data: Pointer); cdecl; external;

(**
 * Set the selected cell
 * @param obj       pointer to a table object
 * @param row       id of the cell row to select
 * @param col       id of the cell column to select
 *)
procedure lv_table_set_selected_cell(obj: Plv_obj_t; row: Integer; col: Integer); cdecl; external;

(**
 * Get the value of a cell.
 * @param obj       pointer to a Table object
 * @param row       id of the row [0 .. row_cnt -1]
 * @param col       id of the column [0 .. col_cnt -1]
 * @return          text in the cell
 *)
function lv_table_get_cell_value(obj: Plv_obj_t; row: Integer; col: Integer): AnsiString; cdecl; external;

(**
 * Get the number of rows.
 * @param obj       table pointer to a Table object
 * @return          number of rows.
 *)
function lv_table_get_row_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the number of columns.
 * @param obj       table pointer to a Table object
 * @return          number of columns.
 *)
function lv_table_get_column_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the width of a column
 * @param obj       table pointer to a Table object
 * @param col       id of the column [0 .. LV_TABLE_COL_MAX -1]
 * @return          width of the column
 *)
function lv_table_get_column_width(obj: Plv_obj_t; col: LongWord): Integer; cdecl; external;

(**
 * Get whether a cell has the control bits
 * @param obj       pointer to a Table object
 * @param row       id of the row [0 .. row_cnt -1]
 * @param col       id of the column [0 .. col_cnt -1]
 * @param ctrl      OR-ed values from ::lv_table_cell_ctrl_t
 * @return          true: all control bits are set; false: not all control bits are set
 *)
function lv_table_has_cell_ctrl(obj: Plv_obj_t; row: LongWord; col: LongWord; ctrl: lv_table_cell_ctrl_t): Boolean; cdecl; external;

(**
 * Get the selected cell (pressed and or focused)
 * @param obj       pointer to a table object
 * @param row       pointer to variable to store the selected row (LV_TABLE_CELL_NONE: if no cell selected)
 * @param col       pointer to variable to store the selected column  (LV_TABLE_CELL_NONE: if no cell selected)
 *)
procedure lv_table_get_selected_cell(obj: Plv_obj_t; row: Plv_obj_t; col: Plv_obj_t); cdecl; external;

(**
 * Get custom user data to the cell.
 * @param obj       pointer to a Table object
 * @param row       id of the row [0 .. row_cnt -1]
 * @param col       id of the column [0 .. col_cnt -1]
 *)
function lv_table_get_cell_user_data(obj: Plv_obj_t; row: Integer; col: Integer): Pointer; cdecl; external;

(**
 * Create a tabview widget
 * @param parent    pointer to a parent widget
 * @return          the created tabview
 *)
function lv_tabview_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Add a tab to the tabview
 * @param obj       pointer to a tabview widget
 * @param name      the name of the tab, it will be displayed on the tab bar
 * @return          the widget where the content of the tab can be created
 *)
function lv_tabview_add_tab(obj: Plv_obj_t; name: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Change the name of the tab
 * @param obj       pointer to a tabview widget
 * @param idx       the index of the tab to rename
 * @param new_name  the new name as a string
 *)
procedure lv_tabview_rename_tab(obj: Plv_obj_t; idx: Integer; const new_name: AnsiString); cdecl; external;

(**
 * Show a tab
 * @param obj       pointer to a tabview widget
 * @param idx       the index of the tab to show
 * @param anim_en   LV_ANIM_ON/OFF
 *)
procedure lv_tabview_set_active(obj: Plv_obj_t; idx: Integer; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Set the position of the tab bar
 * @param obj       pointer to a tabview widget
 * @param dir       LV_DIR_TOP/BOTTOM/LEFT/RIGHT
 *)
procedure lv_tabview_set_tab_bar_position(obj: Plv_obj_t; dir: Integer); cdecl; external;

(**
 * Set the width or height of the tab bar
 * @param obj       pointer to tabview widget
 * @param size      size of the tab bar in pixels or percentage.
 *                  will be used as width or height based on the position of the tab bar)
 *)
procedure lv_tabview_set_tab_bar_size(obj: Plv_obj_t; size: Integer); cdecl; external;

(**
 * Get the number of tabs
 * @param obj       pointer to a tabview widget
 * @return          the number of tabs
 *)
function lv_tabview_get_tab_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get the current tab's index
 * @param obj       pointer to a tabview widget
 * @return          the zero based index of the current tab
 *)
function lv_tabview_get_tab_active(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Get a given tab button by index
 * @param obj       pointer to a tabview widget
 * @param idx       zero based index of the tab button to get.
 *                  < 0 means start counting tab button from the back (-1 is the last tab button)
 * @return          pointer to the tab button, or NULL if the index was out of range
 *)
function lv_tabview_get_tab_button(obj: Plv_obj_t; idx: Integer): Plv_obj_t; cdecl; external;

(**
 * Get the widget where the container of each tab is created
 * @param obj       pointer to a tabview widget
 * @return          the main container widget
 *)
function lv_tabview_get_content(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the tab bar where the buttons are created
 * @param obj       pointer to a tabview widget
 * @return          the tab bar
 *)
function lv_tabview_get_tab_bar(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a tileview object
 * @param parent      pointer to an object, it will be the parent of the new tileview
 * @return            pointer to the created tileview
 *)
function lv_tileview_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Add a tile to the tileview
 * @param tv          pointer to the tileview object
 * @param col_id      column id of the tile
 * @param row_id      row id of the tile
 * @param dir         direction to move to the next tile
 * @return            pointer to the added tile object
 *)
function lv_tileview_add_tile(tv: Plv_obj_t; col_id: Byte; row_id: Byte; dir: lv_dir_t): Plv_obj_t; cdecl; external;

(**
 * Set the active tile in the tileview.
 * @param parent      pointer to the tileview object
 * @param tile_obj    pointer to the tile object to be set as active
 * @param anim_en     animation enable flag (LV_ANIM_ON or LV_ANIM_OFF)
 *)
procedure lv_tileview_set_tile(tv: Plv_obj_t; tile_obj: Plv_obj_t; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Set the active tile by index in the tileview
 * @param tv          pointer to the tileview object
 * @param col_id      column id of the tile to be set as active
 * @param row_id      row id of the tile to be set as active
 * @param anim_en     animation enable flag (LV_ANIM_ON or LV_ANIM_OFF)
 *)
procedure lv_tileview_set_tile_by_index(tv: Plv_obj_t; col_id: Integer; row_id: Integer; anim_en: lv_anim_enable_t); cdecl; external;

(**
 * Get the currently active tile in the tileview
 * @param obj         pointer to the tileview object
 * @return            pointer to the currently active tile object
 *)
function lv_tileview_get_tile_active(obj: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Create a window widget
 * @param parent    pointer to a parent widget
 * @return          the created window
 *)
function lv_win_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Add a title to the window
 * @param obj       pointer to a window widget
 * @param txt       the text of the title
 * @return          the widget where the content of the title can be created
 *)
function lv_win_add_title(obj: Plv_obj_t; idx: Integer; const txt: AnsiString): Plv_obj_t; cdecl; external;

(**
 * Add a button to the window
 * @param obj       pointer to a window widget
 * @param icon      an icon to be displayed on the button
 * @param btn_w     width of the button
 * @return          the widget where the content of the button can be created
 *)
function lv_win_add_button(obj: Plv_obj_t; icon: Pointer; btn_w: Integer): Plv_obj_t; cdecl; external;

(**
 * Get the header of the window
 * @param win       pointer to a window widget
 * @return          the header of the window
 *)
function lv_win_get_header(win: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Get the content of the window
 * @param win       pointer to a window widget
 * @return          the content of the window
 *)
function lv_win_get_content(win: Plv_obj_t): Plv_obj_t; cdecl; external;


(**
 * Register a new layout
 * @param cb        the layout update callback
 * @param user_data custom data that will be passed to `cb`
 * @return          the ID of the new layout
 *)
//function lv_layout_register(): Integer; cdecl; external;

(**
 * Initialize a flex layout to default values
 *)
procedure lv_flex_init(); cdecl; external;

(**
 * Set how the item should flow
 * @param obj pointer to an object. The parent must have flex layout else nothing will happen.
 * @param flow an element of `lv_flex_flow_t`.
 *)
procedure lv_obj_set_flex_flow(obj: Plv_obj_t; flow: lv_flex_flow_t); cdecl; external;

(**
 * Set how to place (where to align) the items and tracks
 * @param obj pointer to an object. The parent must have flex layout else nothing will happen.
 * @param main_place where to place the items on main axis (in their track). Any value of `lv_flex_align_t`.
 * @param cross_place where to place the item in their track on the cross axis. `LV_FLEX_ALIGN_START/END/CENTER`
 * @param track_cross_place where to place the tracks in the cross direction. Any value of `lv_flex_align_t`.
 *)
procedure lv_obj_set_flex_align(obj: Plv_obj_t; main_place: lv_flex_align_t; cross_place: lv_flex_align_t; track_cross_place: lv_flex_align_t); cdecl; external;

(**
 * Sets the width or height (on main axis) to grow the object in order fill the free space
 * @param obj pointer to an object. The parent must have flex layout else nothing will happen.
 * @param grow a value to set how much free space to take proportionally to other growing items.
 *)
procedure lv_obj_set_flex_grow(obj: Plv_obj_t; grow: Integer); cdecl; external;

(**********************
 * GLOBAL PROTOTYPES
 **********************)
procedure lv_grid_init(); cdecl; external;

procedure lv_obj_set_grid_dsc_array(obj: Plv_obj_t; col_dsc: Plv_obj_t; row_dsc: Plv_obj_t); cdecl; external;

procedure lv_obj_set_grid_align(obj: Plv_obj_t; column_align: lv_grid_align_t; row_align: lv_grid_align_t); cdecl; external;

(**
 * Set the cell of an object. The object's parent needs to have grid layout, else nothing will happen
 * @param obj pointer to an object
 * @param column_align the vertical alignment in the cell. `LV_GRID_START/END/CENTER/STRETCH`
 * @param col_pos column ID
 * @param col_span number of columns to take (>= 1)
 * @param row_align the horizontal alignment in the cell. `LV_GRID_START/END/CENTER/STRETCH`
 * @param row_pos row ID
 * @param row_span number of rows to take (>= 1)
 *)
procedure lv_obj_set_grid_cell(obj: Plv_obj_t; column_align: lv_grid_align_t; col_pos: Integer; col_span: Integer; row_align: lv_grid_align_t; row_pos: Integer; row_span: Integer); cdecl; external;

(**
 * Just a wrapper to `LV_GRID_FR` for bindings.
 *)
function lv_grid_fr(): Integer; cdecl; external;

(**
 * Initialize the theme
 * @param disp pointer to display
 * @param color_primary the primary color of the theme
 * @param color_secondary the secondary color for the theme
 * @param dark
 * @param font pointer to a font to use.
 * @return a pointer to reference this theme later
 *)
function lv_theme_default_init(disp: Plv_display_t; color_primary: lv_color_t; color_secondary: lv_color_t; dark: Boolean; const font: Plv_font_t): Plv_theme_t; cdecl; external;

(**
 * Check if default theme is initialized
 * @return true if default theme is initialized, false otherwise
 *)
function lv_theme_default_is_inited(): Boolean; cdecl; external;

(**
 * Get default theme
 * @return a pointer to default theme, or NULL if this is not initialized
 *)
 function lv_theme_default_get(): Plv_theme_t; cdecl; external;

(**
 * Deinitialize the default theme
 *)
procedure lv_theme_default_deinit(); cdecl; external;

(**
 * Wrapper functions for VERSION macros
 *)
function lv_version_major(): Word;

function lv_version_minor(): Word;

function lv_version_patch(): Word;

function lv_version_info(): AnsiString;

(*------------------------------------------------
 * To improve backward compatibility
 * Recommended only if you have one display
 *------------------------------------------------*)

(**
 * The horizontal resolution of the currently active display.
 *)
function LV_HOR_RES: Integer;

(**
 * The The vertical resolution of the currently active display.
 *)
function LV_VER_RES: Integer;

(**
 * Initialize the freetype library.
 * @return LV_RESULT_OK on success, otherwise LV_RESULT_INVALID.
 *)
function lv_freetype_init(max_glyph_cnt: UInt32): lv_result_t; cdecl; external;

(**
 * Uninitialize the freetype library
 *)
procedure lv_freetype_uninit(); cdecl; external;

(**
 * Initialize a font info structure.
 * @param font_info font info structure to be initialized.
 *)
procedure lv_freetype_init_font_info(font_info: Plv_font_info_t); cdecl; external;

(**
 * Create a freetype font with a font info structure.
 * @param font_info font info structure.
 * @return Created font, or NULL on failure.
 *)
function lv_freetype_font_create_with_info(const font_info: Plv_font_info_t) : Plv_font_t; cdecl; external;

(**
 * Create a freetype font.
 * @param pathname font file path.
 * @param render_mode font render mode(see @lv_freetype_font_render_mode_t for details).
 * @param size font size.
 * @param style font style(see lv_freetype_font_style_t for details).
 * @return Created font, or NULL on failure.
 *)
 function lv_freetype_font_create(const pathname: AnsiString; render_mode: lv_freetype_font_render_mode_t; size: UInt32;
                                    style: lv_freetype_font_style_t): Plv_font_t; cdecl; external;

(**
 * Delete a freetype font.
 * @param font freetype font to be deleted.
 *)
procedure lv_freetype_font_delete(font: Plv_font_t); cdecl; external;

(**
 * Register a callback function to generate outlines for FreeType fonts.
 *
 * @param cb The callback function to be registered.
 * @param user_data User data to be passed to the callback function.
 * @return The ID of the registered callback function, or a negative value on failure.
 *)
procedure lv_freetype_outline_add_event(event_cb: lv_event_cb_t; filter: lv_event_code_t; user_data: Pointer); cdecl; external;

(**
 * Get the scale of a FreeType font.
 *
 * @param font The FreeType font to get the scale of.
 * @return The scale of the FreeType font.
 *)
function lv_freetype_outline_get_scale(const font: Plv_font_t): UInt32; cdecl; external;

(**
 * Check if the font is an outline font.
 *
 * @param font The FreeType font.
 * @return Is outline font on success, otherwise false.
 *)
function lv_freetype_is_outline_font(const font: Plv_font_t): Boolean; cdecl; external;

(**
 * Create a font from the specified file or path with the specified line height.
 * @param path        the path or file name of the font
 * @param font_size   the font size in pixel
 * @return a font object
 *)
function lv_tiny_ttf_create_file(const path: AnsiString; font_size: Integer): Plv_font_t; cdecl; external;

(**
 * Create a font from the specified file or path with the specified line height with the specified cache size.
 * @param path        the path or file name of the font
 * @param font_size   the font size in pixel
 * @param kerning     kerning value in pixel
 * @param cache_size  the cache size in count
 * @return a font object
 *)
function lv_tiny_ttf_create_file_ex(const path: AnsiString; font_size: Integer; kerning: lv_font_kerning_t;
                                       cache_size: NativeUInt): Plv_font_t; cdecl; external;

(**
 * Create a font from the specified data pointer with the specified line height.
 * @param data        the data pointer
 * @param data_size   the data size
 * @param font_size   the font size in pixel
 * @return a font object
 *)
function lv_tiny_ttf_create_data(const data: Pointer; data_size: NativeUInt; font_size: Integer): Plv_font_t; cdecl; external;

(**
 * Create a font from the specified data pointer with the specified line height and the specified cache size.
 * @param data        the data pointer
 * @param data_size   the data size
 * @param font_size   the font size in pixel
 * @param kerning     kerning value in pixel
 * @param cache_size  the cache size in count
 * @return
 *)
function lv_tiny_ttf_create_data_ex(const data: Pointer; data_size: NativeUInt; font_size: Integer;
                                       kerning: lv_font_kerning_t; cache_size: NativeUInt): Plv_font_t; cdecl; external;

(**
 * Set the size of the font to a new font_size
 * @note the font bitmap cache and glyph cache will be flushed.
 * @param font        the font object
 * @param font_size   the font size in pixel
 *)
procedure lv_tiny_ttf_set_size(font: Plv_font_t; font_size: Integer); cdecl; external;

(**
 * Destroy a font previously created with lv_tiny_ttf_create_xxxx()
 * @param font        the font object
 *)
procedure lv_tiny_ttf_destroy(font: Plv_font_t); cdecl; external;


(**
 * Create a gif object
 * @param parent    pointer to an object, it will be the parent of the new gif.
 * @return          pointer to the gif obj
 *)
function lv_gif_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set the color format of the internally allocated framebuffer that the gif
 * will be decoded to. The default is LV_COLOR_FORMAT_ARGB8888.
 * Call this before `lv_gif_set_src` to avoid reallocating the framebuffer.
 * @param obj            pointer to a gif object
 * @param color_format   the color format of the gif framebuffer
 *)
procedure lv_gif_set_color_format(obj: Plv_obj_t; color_format: lv_color_format_t); cdecl; external;

(**
 * Set the gif data to display on the object
 * @param obj       pointer to a gif object
 * @param src       1) pointer to an ::lv_image_dsc_t descriptor (which contains gif raw data) or
 *                  2) path to a gif file (e.g. "S:/dir/anim.gif")
 *)
procedure lv_gif_set_src(obj: Plv_obj_t; const src: Pointer); cdecl; external;

(**
 * Restart a gif animation.
 * @param obj pointer to a gif obj
 *)
procedure lv_gif_restart(obj: Plv_obj_t); cdecl; external;

(**
 * Pause a gif animation.
 * @param obj pointer to a gif obj
 *)
procedure lv_gif_pause(obj: Plv_obj_t); cdecl; external;

(**
 * Resume a gif animation.
 * @param obj pointer to a gif obj
 *)
procedure lv_gif_resume(obj: Plv_obj_t); cdecl; external;

(**
 * Checks if the GIF was loaded correctly.
 * @param obj pointer to a gif obj
 *)
function lv_gif_is_loaded(obj: Plv_obj_t): Boolean; cdecl; external;

(**
 * Get the loop count for the GIF.
 * @param obj pointer to a gif obj
 *)
function lv_gif_get_loop_count(obj: Plv_obj_t): Integer; cdecl; external;

(**
 * Set the loop count for the GIF.
 * @param obj   pointer to a gif obj
 * @param count the loop count to set
 *)
procedure lv_gif_set_loop_count(obj: Plv_obj_t; count: Integer); cdecl; external;

function LV_COORD_TYPE(x: Integer): Integer;
function LV_COORD_PLAIN(x: Integer): Integer;
function LV_COORD_IS_PX(x: Integer): Boolean;
function LV_COORD_IS_SPEC(x: Integer): Boolean;
function LV_COORD_SET_SPEC(x: Integer): Integer;
function LV_SIZE_CONTENT: Integer;

(**
 * Create an empty QR code (an `lv_canvas`) object.
 * @param parent point to an object where to create the QR code
 * @return pointer to the created QR code object
 *)
function lv_qrcode_create(parent: Plv_obj_t): Plv_obj_t; cdecl; external;

(**
 * Set QR code size.
 * @param obj pointer to a QR code object
 * @param size width and height of the QR code
 *)
procedure lv_qrcode_set_size(obj: Plv_obj_t; size: Integer); cdecl; external;

(**
 * Set QR code dark color.
 * @param obj pointer to a QR code object
 * @param color dark color of the QR code
 *)
procedure lv_qrcode_set_dark_color(obj: Plv_obj_t; color: lv_color_t); cdecl; external;

(**
 * Set QR code light color.
 * @param obj pointer to a QR code object
 * @param color light color of the QR code
 *)
procedure lv_qrcode_set_light_color(obj: Plv_obj_t; color: lv_color_t); cdecl; external;

(**
 * Set the data of a QR code object
 * @param obj pointer to a QR code object
 * @param data data to display
 * @param data_len length of data in bytes
 * @return LV_RESULT_OK: if no error; LV_RESULT_INVALID: on error
 *)
function lv_qrcode_update(obj: Plv_obj_t; const data: Pointer; data_len: LongWord): lv_result_t; cdecl; external;

(**
 * Helper function to set the data of a QR code object
 * @param obj pointer to a QR code object
 * @param data data to display as a string
 *)
procedure lv_qrcode_set_data(obj: Plv_obj_t; const data: AnsiString); cdecl; external;

(**
 * Enable or disable quiet zone.
 * Quiet zone is the area around the QR code where no data is encoded.
 * @param obj pointer to a QR code object
 * @param enable true: enable quiet zone; false: disable quiet zone
 *)
procedure lv_qrcode_set_quiet_zone(obj: Plv_obj_t; enable: Boolean); cdecl; external;


(**
 * Some demos included
 *)
procedure lv_demo_widgets(); cdecl; external;
procedure lv_demo_music(); cdecl; external;

var
  lv_font_montserrat_8:  lv_font_t; cvar; external;
  lv_font_montserrat_10: lv_font_t; cvar; external;
  lv_font_montserrat_12: lv_font_t; cvar; external;
  lv_font_montserrat_14: lv_font_t; cvar; external;
  lv_font_montserrat_16: lv_font_t; cvar; external;
  lv_font_montserrat_18: lv_font_t; cvar; external;
  lv_font_montserrat_20: lv_font_t; cvar; external;
  lv_font_montserrat_22: lv_font_t; cvar; external;
  lv_font_montserrat_24: lv_font_t; cvar; external;
  lv_font_montserrat_26: lv_font_t; cvar; external;
  lv_font_montserrat_28: lv_font_t; cvar; external;
  lv_font_montserrat_30: lv_font_t; cvar; external;
  lv_font_montserrat_32: lv_font_t; cvar; external;
  lv_font_montserrat_34: lv_font_t; cvar; external;
  lv_font_montserrat_36: lv_font_t; cvar; external;
  lv_font_montserrat_38: lv_font_t; cvar; external;
  lv_font_montserrat_40: lv_font_t; cvar; external;
  lv_font_montserrat_42: lv_font_t; cvar; external;
  lv_font_montserrat_44: lv_font_t; cvar; external;
  lv_font_montserrat_46: lv_font_t; cvar; external;
  lv_font_montserrat_48: lv_font_t; cvar; external;


implementation

function LV_HOR_RES: Integer;
begin
  Result := lv_display_get_horizontal_resolution(lv_display_get_default);
end;

function LV_VER_RES: Integer;
begin
  Result := lv_display_get_vertical_resolution(lv_display_get_default);
end;

function lv_version_major(): Word;
begin
  Result := LVGL_VERSION_MAJOR;
end;

function lv_version_minor(): Word;
begin
  Result := LVGL_VERSION_MINOR;
end;

function lv_version_patch(): Word;
begin
  Result := LVGL_VERSION_PATCH;
end;

function lv_version_info(): AnsiString;
begin
  Result := LVGL_VERSION_INFO;
end;

function LV_COORD_TYPE(x: Integer): Integer;
begin
  Result := x and LV_COORD_TYPE_MASK;
end;

function LV_COORD_PLAIN(x: Integer): Integer;
begin
  Result := x and not LV_COORD_TYPE_MASK;
end;

function LV_COORD_IS_PX(x: Integer): Boolean;
begin
  Result := (LV_COORD_TYPE(x) = LV_COORD_TYPE_PX) or (LV_COORD_TYPE(x) = LV_COORD_TYPE_PX_NEG);
end;

function LV_COORD_IS_SPEC(x: Integer): Boolean;
begin
  Result := LV_COORD_TYPE(x) = LV_COORD_TYPE_SPEC;
end;

function LV_COORD_SET_SPEC(x: Integer): Integer;
begin
  Result := x or LV_COORD_TYPE_SPEC;
end;

function LV_SIZE_CONTENT: Integer;
begin
  Result := LV_COORD_SET_SPEC(LV_COORD_MAX);
end;

end.
