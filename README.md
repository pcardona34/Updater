# Updater

 AGNoStep  Applications  
 (c) 2026 - Patrick Cardona

Thanks for the GNUstep Developers Community.  
This is Free and Open Source software.  
Read License in the root directory.

## What is Updater?

It is a System Packages Updater with a GNUstep gui an Badge notification on the AppIcon.

![Updates List](./Screenshots/Updater_1.png)

[More screenshots](./Screenshots)

## Dependencies

- You must have a GNUstep system correctly setup: see by example [Agnostep](../../../agnostep).
- Renaissance framework
- A compatible Operating System: see below.

### Operating System Compatibility

#### Sucessfully tested

- {octicons/approved} [Debian Trixie](https://www.debian.org/releases/trixie/).

> [!CAUTION]
> Until now, only avaible for GNU/Linux and Debian Trixie.

### Porting to another context

If you want to adapt Updater to another context:
1. Clone this repo.
2. Add a new `yourOSName_root_crontab.txt` with your package manager.
3. Add also your package manager in `upgrade_unit.sh`.
4. Submit your Pull Request.

## Installation

### Install Updater with Agnostep Apps Manager

1. Run [agnostep-apps-manager](../../../agnostep-apps-manager]
2. Select the category: *agnostep-applications*
3. Select the application: *Updater*
4. Read info.
5. Confirm installation.

### Install by yourself

> [!NOTE]
> Updater needs a bash script, `upgrade_unit.sh`, with **setuid** to perform the upgrades.

1) Copy `upgrade_unit.sh` script to `/usr/local/bin` and set UID.
2) Set root's crontab: loot at sample in `SU_CRONTAB` folder.
3) Build and install `Updater.app` as usual:

```
make clean
make
sudo -E make install
``` 

## Using

From the main menu, execute `List Updates...` menuItem.

Read also help within the app from `Info/Help...` menuItem.

## FAQ

**QUESTION**: is Updater useful to get updated Agnostep Native Applications?
> **ANSWER**: No. Updater relies only on System Packages. On an Agnostep Desktop, never use System Packages to install any GNUstep related library, framework or application. Use instead [Agnostep Apps Manager](../../../agnostep-apps-manager).

