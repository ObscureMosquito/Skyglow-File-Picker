include $(THEOS)/makefiles/common.mk

LIBRARY_NAME = SFPFilePicker

SFPFilePicker_LINKAGE_TYPE = static

SFPFilePicker_FILES = SFPFilePicker/SFPEmbeddedAssets.m SFPFilePicker/SFPFilePicker.m SFPFilePicker/SFPUploadViewController.m SFPFilePicker/HTTP/SFHTTPServer.m
SFPFilePicker_CFLAGS = -fno-objc-arc
SFPFilePicker_FRAMEWORKS = UIKit CoreGraphics

include $(THEOS_MAKE_PATH)/library.mk
