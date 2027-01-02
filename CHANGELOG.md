# Changelog

What each version of Enlace changes.

## 2.4.99

- Enlace [looks as your desktop](README.md#how-it-looks): light when it is light and dark when it is dark, with its accent colour in the buttons and switches, and it changes while it is open. **Who has the desktop in the light sees Enlace in the light after this update.** To keep it dark: Settings, General, Look.
- It has two manners, the one of the programs of GNOME and the one of Plasma, with the colours of the theme of Plasma, straighter corners and the buttons in its order. Enlace picks the one of your desktop, or you do, in the same place.
- The field of the limit of who lends the internet shows what was chosen.

## 2.4.0

- **[Ultra private](README.md#ultra-private)**, in Settings, General: another profile, with its own name, photo and networks, where everything goes inside Tor. Your friends do not see your IP address, and when Tor stops the connection stops: nothing goes another way, and the firewall of the PC holds that too. It is off until you turn it on. It is good for talking, small files and ports as the one of SSH; calls, screen sharing and remote access are off in it, and conversations are not saved. The common networks wait, and come back as they were. Who you invite needs Enlace 2.4.0 and the program `tor`.
- In the terminal, `enlace-cli ultra on NAME` and `enlace-cli ultra off`.

## 2.3.0

- Friends can reach a port that this PC sends on to a [container or a virtual machine](README.md#containers-and-virtual-machines). Before, it stayed shut even when it was allowed. Each allowed port has a key for it, **Let pass**, and Enlace asks when you allow such a port. Nothing opens by this update. A new switch in Settings, Network, lets all of them pass at once, and it is off.

## 2.2.0

- Conversations with friends and groups [stay on your PC](README.md#saved-conversations), and you can read them with the friend away. **It is on, and Enlace says so once after this update.** To turn it off: Settings, General. To clear one: the Properties of the friend, or the menu of the network. Your friends do not need this version.

## 2.1.0

- A port of your PC can [go on to another PC](README.md#ports-that-go-on-to-another-pc): a friend reaches a device of your home without Enlace, or a phone or console of your home reaches a friend. For one port or a row of them, TCP, UDP or both, for good or for a time, and you see who is using it. It is in Settings, Network, and in `enlace-cli forward`. Friends do not need this version.

## 2.0.0

Enlace has a network of its own now, and begins from zero. **It does not connect to an Enlace before it**: everybody updates, makes the networks again and invites again. [How to come from Enlace 1](README.md#install).

- Enlace and the official Elo can be installed and on at the same time on one PC, each with its own networks, and a game finds the friends of both. Everything has its own name: the programs `enlace` and `enlaced`, the service `enlace.service`, the folder `/var/lib/enlace`, the addresses `10.77`, and the invitations, that begin with `enlace-`. What was saved in `/var/lib/elo` stays there.
- Each PC signs its own name and addresses. Before, a member of a network with a changed program could pass on a wrong name or a wrong address of another member.
- What a friend sends counts only with the address of that friend. Before, a member could pretend to be another one, or a PC of the home of that one.
- The network with the official Elo ended: since its version 0.28.0 it only connects to the same official Elo.
- The version of a friend, in Properties and in `enlace-cli`, is only the one of Enlace.

## 1.8.0

- Friends find each other again [over Tor](README.md#tor-as-a-meeting-point) when the addresses of both changed, without a domain or an open port. It is off until both turn it on in Settings, P2P, and only the new address goes over Tor, never your traffic.
- An invitation can hide your IP address: the text has a place inside Tor in its stead, and the two PCs tell each other where they are only after you accept. Both uses need the program `tor` of the system, and Enlace 1.8.0 on both sides.

## 1.7.0

- The [graphics card](README.md#screens-by-the-graphics-card) compresses the screen that you share, and opens the one that you watch: about twenty times less work for the processor of who shares, with the same Internet and a slightly better picture. It is AV1, or HEVC, between two Enlaces 1.7.0 with a card that VA-API reaches (AMD and Intel). With Elo and with older ones it goes on as it was, and by itself when the card fails. A card that stops answering stays off until you turn it on again.

## 1.6.0

- Friends find each other again by a [domain](README.md#a-domain-to-meet-again), as the ones of DuckDNS, also when the addresses of both changed while they were off. One of the two needs a domain that already follows its address, and both need Enlace 1.6.0. It is in Settings, P2P.

## 1.5.0

- A new network can be [organic](README.md#organic-networks): it belongs to nobody. Every member invites, nobody removes anybody, and it goes on when the one who began it leaves. All of its members need Enlace 1.5.0.
- In an organic network you choose whether your PC connects with everybody or only with who you allow. Who you did not allow does not get your IP address.

## 1.4.0

- You can [invite with one text](README.md#invitations): your friend pastes it, and you accept the request. Nobody has to send a code first. It works with friends who have Enlace or Elo, for one person or for many, for the time that you choose, and can be cancelled.
- An invitation can ask for a PIN of four digits, that you say in another way. It is off until you want it, and the friend needs Enlace 1.4.0.
- Join has the invitation that you copied already there.
- A network can have [managers](README.md#managers), who invite or remove people for you while you are away, without the key of the network. You choose what each one may do, and can take it back.

## 1.3.0

- A network can have [several administrators](README.md#several-administrators). Right click a friend and choose Make administrator: that friend invites, accepts and removes people like you, also while your PC is off. Friends with Elo stay in the same network.
- Who made a network can leave it, and it goes on. The last administrator can hand it over, or delete it for everybody.

## 1.2.0

- Everything of Elo up to 0.25.1. The largest part is [remote access](docs/elo.md#remote-access): use the PC of a friend with your mouse, keyboard and controllers. The friend needs Enlace 1.2.0 or Elo 0.25.0.
- Access to this PC, in the right click, is now called Ports for this friend, or Ports for this network, because it was easy to mistake for remote access. It works as before.
- Who you block stops using your PC at once, and loses the permission to come in without asking.

## 1.1.0

- The main window no longer stops answering, as if it was frozen, when Enlace was opened again with one of its dialogs open. It happened on GNOME and on every desktop with Wayland.
- For servers: a version without the window, which starts with the PC and stays on. The installer chooses it on a PC without a desktop. Before, the network turned off one minute after the last command.
- enlace-cli: Enlace in the terminal, with menus for the arrows and the numbers, or as commands for scripts. Networks, invitations, requests, ports, help for friends, server mode, a diagnosis and updates.
- A crown shows who owns each network, and a small sign how each friend is connected.
- A shared screen starts with Balanced, which leaves room for games and calls. Who chose another one keeps it.

## 1.0.0

- The first version of Enlace, a fork of Elo 0.24.0 by Kxinha, made for Linux. It takes the place of Elo on this PC with the same friends and networks, and keeps connecting to friends who have Elo.
- Ports for one friend or one network. Right click and choose Access to this PC. Choose for how long, turn off the general list for somebody, or ask a friend for a port. Asking needs Enlace on both PCs.
- Block a friend on this PC, without leaving the network. That friend sees you as offline.
- Voice messages are in the chat again, for a friend and for a group. A friend with Elo gets a sound file.
- Updates come from github.com/JumperLuko/Enlace, signed with a key of its own.
