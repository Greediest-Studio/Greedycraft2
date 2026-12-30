/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 100

import crafttweaker.event.PlayerLoggedInEvent;
import crafttweaker.event.PlayerRespawnEvent;
import crafttweaker.event.WorldTickEvent;

events.onWorldTick(function(event as WorldTickEvent) {
    if (event.world.getWorldTime() as long % 100 == 0 && event.phase == "END" && event.side == "SERVER") {
        event.world.gameRules.setOrCreateGameRule("keepInventory", "true");
    }
});

events.onPlayerRespawn(function(event as PlayerRespawnEvent) {
    event.player.world.gameRules.setOrCreateGameRule("keepInventory", "true");
});

events.onPlayerLoggedIn(function(event as PlayerLoggedInEvent) {
    event.player.world.gameRules.setOrCreateGameRule("keepInventory", "true");
    server.commandManager.executeCommand(server, "/gamerule keepInventory true");
});
