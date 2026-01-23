<h1 align="center">Ultibo LVGL Tool</h1>
<p align="center"><strong>Image and Font Converter</strong></p>

<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/ToolP.png" width="auto" alt="UTool">
</p>

## 📋 Overview

Generates an LVGL v9 Ultibo code file from images, animated GIFs, or Truetype fonts.

This tool previews the selected Image or Truetype Font. It automatically detects if the image is an animated GIF.

Steps to generate the file needed for Ultibo:

- Select `Image` or `Font`.

- You can change the name of the variable you will use within the code if you prefer.

- Click the Conversion button.

- Depending on the file size, the conversion will take some time to complete.

- You will be notified that the `conversion is OK` and that you can save the file.

- Image files will be saved with the `.pas` extension. Font files will be saved with the `.inc` extension.

- If you want to see how to use the generated file, you must click the button. <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/BtnCode.png" width="auto" alt="UBtnC">

<br></br>
> Note1: By default, the saved filename begins with the letter `f` followed by the variable name.
This is because FPC does not allow the filename to be the same as the variable name used.

> Note2: It is recommended that the files to be converted be of a small size, due to RAM consumption and performance.


## 📑 Image

Generate the file from an Image.
<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/ImgP.png" width="auto" alt="UImgP">
</p>

How to use the generated file for that Image.
<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/ImgC.png" width="auto" alt="UImgC">
</p>


## 📑 Animated GIF

Generate the file from an Animated GIF.
<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/AniGP.png" width="auto" alt="UAniGP">
</p>

How to use the generated file for that Animated GIF.
<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/AniGC.png" width="auto" alt="UAniGC">
</p>

## 📑 Font

Generate the file from an TrueType font. 
<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/FontP.png" width="auto" alt="UFontP">
</p>

How to use the generated file for that TrueType font.
<p align="center">
    <img align="center" src="https://github.com/rcla/Ultibo-LVGL/blob/master/Interimg/FontC.png" width="auto" alt="UFontC">
</p>

## 🌐 Download

Tested on Windows 11 and Ubuntu 24.04 LTS

- [Windows 32 or 64 bits (x86-64)](https://github.com/rcla/Ultibo-LVGL/blob/master/Tool/bin/Windows/ImgFontToUltibo-x86_64.exe)

- [Linux 64 bits (x86-64)](https://github.com/rcla/Ultibo-LVGL/blob/master/Tool/bin/Linux/ImgFontToUltibo-x86_64.AppImage)

