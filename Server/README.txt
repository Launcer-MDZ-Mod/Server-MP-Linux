MDZ+ SERVER
===========

Windows  start-server.bat   starts it (the first start writes server.json; stop, change it, start again)
         stop-server.bat    ends it (the players are told, the world is saved)
Linux    ./start-server.sh  the same; needs 64-bit x86 (Ubuntu 22.04 or newer, Debian 12 or newer), no screen and no graphics card
         ./stop-server.sh   the same; Ctrl+C in the window does it too
         mdz-server.service starts the server together with the computer (read its first lines)
         If Linux says "permission denied":  chmod +x start-server.sh stop-server.sh ../MDZ+Server

Memory: about 300 MB, more with many players. Do not run it as root.

Players join with this computer's address and the port of server.json, for example 192.168.1.20:47777. In the same network the server is in the list by itself.
From the internet: open or forward the port as UDP (not TCP), in your router or in the firewall of a rented computer (Ubuntu: sudo ufw allow 47777/udp). Server and players need the same version of the game.


server.json
-----------
A comma too many or too few and the server does not start; log.txt says so.

name, password, hostName, region   what the list shows; password "" = everybody may come in
adminPassword                      see "Admins"
port                               one UDP port
maxPlayers                         up to 60
pvp, lan, public                   true or false. public = in the online list
autosaveMinutes                    how often the world is saved and copied to "backups" (the last 24 are kept)
autoRestartHours                   0 = never. The players are told 10, 5 and 1 minutes before
joinCountdown                      seconds a new player cannot be hurt
bodyLoot                           true (also without this line): what dead people had stays on their
                                   bodies and is taken there; false: it falls on the ground
tickRate                           20 to 60 steps a second. 30 needs half the processor
park                               where the server's own hidden survivor stands
largeMap, locations, island, biome, noAcidRain     only for a new world

rules           all world rules (loot, items, raiding, bunkers, islands, NPCs ...): names and values are in RULES.txt
                "rules": { "mp_loot_pct": 150, "perk_keepinv": 1, "mp_no_raid": 1 }
kit             what new players start with; respawn: also after death; cond: condition in %; items: numbers from ITEMS.txt, up to 30
                "kit": { "on": true, "respawn": true, "cond": 100, "items": [245, 237, 142, 303, 355, 263, 257, 140, 85, 85, 85] }
                Clothes, shoes, gloves and a balaclava are put on. The first rifle comes into the hands, the second on the back if the kit has
                a sling (142). Guns have a full magazine. A number written three times gives three. Give a jacket, trousers or a bag for things that need room.
antiCheat       "antiCheat": { "on": true, "sure": "kick", "maybe": "tell" }
                what happens to who certainly cheats, and to who only looks like it: tell (the admins), kick or ban
announcements   "announcements": { "join": "Welcome!", "list": [
                  { "text": "Join our Discord", "mode": "every", "every": 30 },
                  { "text": "Restart in one hour", "mode": "at", "at": "05:00" } ] }

rules, kit, antiCheat and the greeting are read again when you save the file; no restart is needed. What admins change in the game stays until you change that line here.
server.json has the same names as the Construct 2 server, so an old file can be copied here. Not used any more: admins, showWorldWindow, nobuild.


Admins
------
Set "adminPassword", join, and write in the chat   /admin yourpassword   The password is not sent over the network. An admin stays one until another admin takes it back.
After that /admin opens the admins' page:
  Players       kick, ban, make admin, god, heal, go to, bring, watch, see the bag and take things out, give items
  World         time, PvP, vehicles, infected and animals, teleport, announcements, clear items on the ground
  Items         give any item
  Starting kit  as "kit" above
  World rules   as RULES.txt
  Bans          who is banned and why; unban
  Anti-cheat    what it does, and what it noticed
In the chat: /stop /restart /save /say text /hello text (the greeting) /every minutes text /kick name reason /ban name reason /unban name
             /item number how-many /time hour /pvp on or off /bunker on or off /boat on or off /travel island /rule name value


Files
-----
world        the server's world, survivors, admins and bans. Delete the folder for a new world.
backups      copies of it. To go back: stop, empty "world", unpack a copy into it, start.
status.json  who is here and how fast the server runs, new every 10 seconds (for your own web page or bot)
log.txt      what happened
Update: stop, unpack the new version over the old one. server.json, world and backups stay.
