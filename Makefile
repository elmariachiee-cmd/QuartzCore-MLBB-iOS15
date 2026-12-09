ARCHS = arm64
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = QuartzCoreMLBB
QuartzCoreMLBB_FILES = Tweak.x
QuartzCoreMLBB_CFLAGS = -fobjc-arc
QuartzCoreMLBB_FRAMEWORKS = UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
