<h1 align="center">Ultibo LVGL</h1>
<p align="center"><strong>Using Ultibo with LVGL v9</strong></p>

<p align="center">
    <img align="center" src="Interimg/MainA.png" width="auto" alt="UltiboLVGLmain">
</p>

<br></br>

## 📑 Overview

From scratch I have managed to translate most of the original LVGL v9.4.0 headers to Ultibo (Pascal), maintaining the original comments of each structure, procedure and function.

It's a way to take advantage of both LVGL and Ultibo's Baremetal Raspberry. 

Very useful in industrial projects that require a GUI.

I tested it with:

- Rapberry Pi Zero2W
- Rapberry Pi 3B
- Rapberry Pi 4B
- Official Raspberry Pi touch screen (v1)
- Peripherals: FHD monitor, mouse and keyboard.

To develop a project, you absolutely need these three files:

|  File          | Description|
|:--------------------|:-------------|
| [initunit.pas](https://github.com/rcla/Ultibo-LVGL/blob/master/assets/initunit.pas)| Disable Console Autocreate during boot.|
| [UhLVGL.pas](https://github.com/rcla/Ultibo-LVGL/blob/master/uLVGL/UhLVGL.pas)| Ultibo LVGL handling. All credit goes to the Ultibo team.|
| [UbLVGL.pas](https://github.com/rcla/Ultibo-LVGL/blob/master/uLVGL/UbLVGL.pas)| Ultibo binding for LVGL v9.|


> Note: It is required to have the latest version of the RTL from the `develop` branch updated.

<br></br>

## 📋 Examples

These are short examples intended to show how some components work using Ultibo.


|  Example          | Description|
|:--------------------|:-------------|
| [1](https://github.com/rcla/Ultibo-LVGL/tree/master/Example_1)| It's "Hello World", including an image and with custom colors.|
| [2](https://github.com/rcla/Ultibo-LVGL/tree/master/Example_2)| Handling different events including animation.|
| [3](https://github.com/rcla/Ultibo-LVGL/tree/master/Example_3)| Tabview with three tabs, use of animated GIF, custom fonts and arc.|
| [4](https://github.com/rcla/Ultibo-LVGL/tree/master/Example_4)| Tabview with three tabs, gradient buttons, checkboxes, and a text area with a keyboard.|


<br></br>
## ⚙ Ultibo LVGL Tool

I developed a tool to convert images, animated GIFs, and TrueType fonts into LVGL v9 compatible code, generating a file for use with Ultibo.

It also shows you how to use the file generated within Ultibo.

This tool was used in the development of the examples.

Detailed information can be found at [Tool](https://github.com/rcla/Ultibo-LVGL/tree/master/Tool).

<br></br>
## 🌐 Additional Links

- Official forum and solution to doubts from [Forum Ultibo](https://ultibo.org/forum/index.php).
- [LVGL Repository](https://github.com/lvgl/lvgl).
- [LVGL documentation](https://docs.lvgl.io/9.4/).
