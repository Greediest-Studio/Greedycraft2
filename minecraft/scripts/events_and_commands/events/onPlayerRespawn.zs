/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 90

import crafttweaker.event.PlayerRespawnEvent;


val killEntities as string[] = [
    "mowziesmobs:barako",
    "mowziesmobs:barakoaya",
    "mowziesmobs:barakoana",
    "mowziesmobs:frostmaw",
    "twilightforest:yeti",
    "dungeonsmod:kraken",
    "gct_additions:zethur",
    "gct_additions:weather_eyevil",
    "aether_legacy:zephyr",
    "gct_additions:weather_water_rod",
    "endreborn:endlord",
    "endreborn:endguard",
    "minecraft:ghast",
    "netherex:ghast_queen",
    "dungeonsmod:ironslime",
    "minecraft:slime",
    "dungeonsmod:kraken",
    "minecraft:guardian"
];

events.onPlayerRespawn(function (event as crafttweaker.event.PlayerRespawnEvent) {
    if (!event.endConquered && !event.player.world.remote) {
        event.player.native.getEntityData().getCompoundTag("PlayerPersisted").removeTag("greedycraft.chivalryUsed");
    }

    for entity in killEntities {
        server.commandManager.executeCommand(server, "/ctrlkill " + entity + " 0");
    }
});
