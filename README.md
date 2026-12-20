<div style="white-space: nowrap; width: 100%" align="center">
  <img src="./images/picker1.png" style="width: 32%">
  <img src="./images/picker2.png" style="width: 32%">
  <img src="./images/picker3.png" style="width: 32%">
</div>

<div align="center">
<h1>Skyglow File Picker</h1>
</div>

A static UIKit file picker for devices before iOS 8, doing what `UIDocumentPicker` does, browsing with filters, hidden files and symlinks, and an HTTP upload page for importing files from another device on the same network.

## Usage

Link `SFPFilePicker.a` from the [releases](https://github.com/ObscureMosquito/Skyglow-File-Picker/releases) with `UIKit` and `CoreGraphics`, and include `SFPFilePicker.h`.

```objc
SFPFilePickerFilter *filter = [[[SFPFilePickerFilter alloc] init] autorelease];
filter.allowedExtensions = [NSArray arrayWithObject:@"plist"];

SFPFilePickerViewController *picker = [SFPFilePickerViewController pickerWithFilter:filter delegate:self];
[picker showFromViewController:self];
```

`showFromViewController:` pushes the picker onto the host's navigation controller, such as a Settings pane, or presents it on its own, as a form sheet on iPad. Once a file is picked or the picker is cancelled it returns to the host, and the delegate's `filePicker:didSelectFileAtPath:` gets the file.

Files can be filtered by extension, filename or full path; without a filter any file can be picked. `initWithPath:filter:delegate:` starts somewhere other than `/var/mobile`, and `allowsHTTPUpload` and `httpUploadStartPort` control the upload page.

## Building

Building requires [Theos](https://theos.dev) with the iOS 5.1, 6.0 and 7.0 SDKs.

```sh
./build.sh
```

The script produces `SFPFilePicker-Release.zip` with the library and its header.

## Notes

The upload page is meant for importing files of up to 256 MB on a local network.
