/*
 * This script is created for the GreedyCraft modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */


#priority 90

import mods.ticlib.TicTool;
import crafttweaker.player.IPlayer;
import crafttweaker.event.EntityTravelToDimensionEvent;


events.onEntityTravelToDimension(function(event as EntityTravelToDimensionEvent) {
    if (event.entity instanceof IPlayer) {
        var player as IPlayer = event.entity;
        if (player.hasArmorTrait("world_beginning_armor")) {
            player.addPotionEffect(<potion:contenttweaker:worldguard>.makePotionEffect(1000, 0, false, false));
        } else if (!isNull(player.mainHandHeldItem)) {
            if (TicTool.getTraits(player.mainHandHeldItem) has "world_beginning") {
                player.addPotionEffect(<potion:contenttweaker:worldguard>.makePotionEffect(1000, 0, false, false));
            }
        } else if (!isNull(player.offHandHeldItem)) {
            if (TicTool.getTraits(player.offHandHeldItem) has "world_beginning") {
                player.addPotionEffect(<potion:contenttweaker:worldguard>.makePotionEffect(1000, 0, false, false));
            }
        }
    }
});
