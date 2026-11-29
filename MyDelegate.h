/* 
####################################################
### A G N o S t e p  -  Desktop - by Patrick Cardona
### (c) 2026 - pcardona34 @ Github
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This application is free software.
### Read complete License in the root directory.
####################################################

####################################################
### Updater.app: Debian packages updater
### Interface: MyDelegate.h
####################################################
*/

#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>
#import <Renaissance/Renaissance.h>
#import "ListController.h"

@interface MyDelegate : NSObject
{
  
  NSString *os;
  NSUInteger counter; // upgradable packages count
  NSString *currentPackageName;
  ListController *listController;
  NSDockTile *dockTile;
	
  IBOutlet NSWindow *myWindow;
  IBOutlet NSScrollView *scroll;
  IBOutlet NSTextView *message;
  IBOutlet NSButton *closer;

}

- (NSString *) operatingSystem;
- (void) updateBadge: (NSUInteger) newValue;
- (void) autoUpdateCounter;
- (void) setCounterWithData;
- (void) setCounter: (NSUInteger) newValue;
- (NSUInteger) counter;
- (void) systemInfo: (id) sender;
- (void) close : (id) sender;
- (NSData *) updateData; // return data containing the list of upgradable packages
- (void)applicationDidFinishLaunching: (NSNotification *)notification;
- (void) systemInfo: (id) sender;

@end
