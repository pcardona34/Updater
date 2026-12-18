include $(GNUSTEP_MAKEFILES)/common.make

#
# Application
#
VERSION = 0.3
PACKAGE_NAME = Updater
APP_NAME = Updater
Updater_APPLICATION_ICON = "Upgrade.tiff"

#
# Resource files
#
Updater_RESOURCE_FILES = \
Resources/Upgrade.tiff \
Resources/Menu-GNUstep.gsmarkup \
Resources/Menu-OSX.gsmarkup \
Resources/Window.gsmarkup

#
# Header files
#
Updater_HEADER_FILES = \
MyDelegate.h \
ListController.h \
ProgressController.h

#
# Objective-C Class files
#
Updater_OBJC_FILES = \
MyDelegate.m \
ListController.m \
ProgressController.m

#
# Other sources
#
Updater_OBJC_FILES += \
Main.m

#
# Localization
#
Updater_LANGUAGES = English French
Updater_LOCALIZED_RESOURCE_FILES = \
Menu-GNUstep.strings \
Menu-OSX.strings \
Localizable.strings \
Updater.help \
InfoPlist.strings

#
#  Lib Renaissance
#
ifeq ($(FOUNDATION_LIB), apple)
  ADDITIONAL_INCLUDE_DIRS += -framework Renaissance
  ADDITIONAL_GUI_LIBS += -framework Renaissance
else
  ADDITIONAL_LIB_DIRS += -L$(GNUSTEP_LOCAL_LIBRARIES)
  ADDITIONAL_GUI_LIBS += -Wl,--no-as-needed -lRenaissance -Wl,--as-needed

endif

#
# Makefiles
#
include $(GNUSTEP_MAKEFILES)/application.make
