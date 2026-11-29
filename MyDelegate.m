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
### Implementation: MyDelegate.m
####################################################
*/

#include <Foundation/Foundation.h>
#import <AppKit/AppKit.h>
#import "MyDelegate.h"
#import "ListController.h"

@implementation MyDelegate


/*
 * Check Operating system
 *
 */

- (NSString *) operatingSystem
{
  NSProcessInfo *processInfo = [NSProcessInfo processInfo];
  NSString *myOS = [processInfo operatingSystemName];
  NSString *path = @"/etc/debian_version";
  //NSLog(@"myOS: %@", myOS);
  NSString *expected = @"Debian";
  if ([myOS containsString: @"Linux"]) {
      NSFileHandle *readHandle = [NSFileHandle fileHandleForReadingAtPath: path];
      if (readHandle){
        NSString *version = [NSString stringWithContentsOfFile: path];
        [readHandle closeFile];
        return [NSString stringWithFormat: @"%@\n%@", expected, version];
       } else {
        NSLog(@"Error: your GNU/Linux System is not yet compatible with Updater.");
        [readHandle closeFile];  
        [NSApp terminate: nil];
        return nil;
       }
  } else {
     NSLog(@"Error: your Operating System is not yet compatible with Updater.");
      [NSApp terminate: nil];
      return nil;
  }  
}

/* ****************************************************************** */
// Action to launch the Updates List Panel from menu 
- (IBAction) openList:(id)sender 
{    
  // We close SystemInfo window
  [self close:nil];
  [listController showList:sender];
  
}

/* **************************************************************************** */
- (NSUInteger) counter
{
  return counter;  
}

- (void) setCounter: (NSUInteger) newValue
{
  counter = newValue;
}

/* *********************************** */
- (void) setCounterWithData
{
  NSUInteger mycounter = 0;
  NSData *data = [self updateData];
  NSString *str = [[NSString alloc] initWithData: data
                                      encoding: NSUTF8StringEncoding];
  NSArray *lines = [str componentsSeparatedByString: @"\n"];
  for(id line in lines) 
    {
      NSRange range = [line rangeOfString:@"/"];
      if (range.location != NSNotFound) 
        {  
          mycounter = (mycounter + 1);
          //NSLog(@"Counter: %u", mycounter);
            
         }
     }

  [self updateBadge: mycounter];
}


/* **************************************************************************** */
- (void) autoUpdateCounter   
{    
  [self setCounterWithData];   
}

/* **************************************************************************** */

- (void) updateBadge: (NSUInteger)newValue    
{    
  [self setCounter: newValue];    
      
  // Update the dock tile badge    
      
  if (newValue > 0) {
    NSString *str = (newValue > 99) ? @"99+" : [NSString stringWithFormat:@"%lu", newValue];  
    [dockTile setBadgeLabel: str];  
    [dockTile setShowsApplicationBadge: YES];  
  } else {  
    [dockTile setBadgeLabel: nil];  
    [dockTile setShowsApplicationBadge: NO];  
  }  
       
}

/* ****************************************************************************
 * updateData: improved by @try ... statement
 */

- (NSData *)updateData
{
    NSTask *task = [[NSTask alloc] init];
    NSPipe *stdoutPipe = [NSPipe pipe];
    NSPipe *stderrPipe = [NSPipe pipe];

    [task setLaunchPath:@"/usr/bin/apt"];
    [task setArguments:[NSArray arrayWithObjects:@"list",
                                                   @"--upgradable",
                                                   nil]];
    [task setStandardOutput:stdoutPipe];
    [task setStandardError:stderrPipe];

    NSFileHandle *stdoutHandle = [stdoutPipe fileHandleForReading];
    NSFileHandle *stderrHandle = [stderrPipe fileHandleForReading];

    NSData *output = nil;
    NSData *errorOutput = nil;

    @try {
        [task launch];

        // Drain both pipes before waiting; otherwise a full pipe can block apt.
        output = [stdoutHandle readDataToEndOfFile];
        errorOutput = [stderrHandle readDataToEndOfFile];

        [task waitUntilExit];

        if ([task terminationStatus] != 0) {
            NSString *errorText =
                [[[NSString alloc] initWithData:errorOutput
                                       encoding:NSUTF8StringEncoding] autorelease];

            NSLog(@"apt exited with status %d: %@",
                  [task terminationStatus],
                  errorText);
            return nil;
        }
    }
    @catch (NSException *exception) {
        NSLog(@"Could not run apt: %@", [exception reason]);
        return nil;
    }
    @finally {
        [stdoutHandle closeFile];
        [stderrHandle closeFile];
        [task release];
    }

    return output;
}

/* **************************************************************************** */
/*
 * System Info: also main window at startup
 *
 */
 
- (void) systemInfo: (id) sender
{
 	[NSBundle loadGSMarkupNamed: @"Window" owner: self];
    // Min Size of the Window
    NSSize minSize = [myWindow minSize];
    	minSize.width = 400;
    	minSize.height = 200;
    	[myWindow setMinSize:minSize];
    	
    [scroll setHasVerticalScroller:YES];
    [scroll setHasHorizontalScroller:NO];
    [scroll setDocumentView:message];
	 
	 [message setString: os];
    [message setEditable: NO];
      
    // Centering and displaying
    [myWindow center];
    [myWindow makeKeyAndOrderFront:nil];
}

/* ****************************************************************************
  * Close window
  */

- (void) close : (id) sender 
{
	[myWindow close];
}

/* **************************************************************************** */
/*
 * Standard method to prepare the UI from the delegate: applicationDidFinishLaunching
 *
 */

- (void)applicationDidFinishLaunching:(NSNotification *)notification 
{
    // Uncomment to debug
    //NSLog(@"Application did finish launching");
    os = [self operatingSystem];
    NSLog(@"Operating  System: %@", os);
  
    dockTile = [[NSDockTile alloc] init];  // We do not release to allow then updating
    [dockTile setOwner: NSApp];
   
    [self setCounterWithData];
    [self updateBadge: counter];
    
    listController = [[ListController alloc] init];
	
	[self systemInfo: nil];
    
   //Timer to call drawRepOnIcon every n sec. 
   [NSTimer scheduledTimerWithTimeInterval: 3600.0
                      target: self
                      selector:@selector(autoUpdateCounter)
                      userInfo: nil 
                      repeats:YES];
                              
   
     
}

/* *************************************
 * Dealloc
 *************************************** */
 
- (void)dealloc
{
    [dockTile release];
    [super dealloc];
}
     
@end
