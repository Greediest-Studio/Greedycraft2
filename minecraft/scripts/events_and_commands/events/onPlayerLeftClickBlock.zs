/*
 * This script is created for the GreedyCraft modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */


#priority 90

import crafttweaker.event.PlayerLeftClickBlockEvent;
import crafttweaker.player.IPlayer;
import crafttweaker.item.IItemStack;

events.onPlayerLeftClickBlock(function(event as PlayerLeftClickBlockEvent) {
    if (!isNull(event.player.mainHandHeldItem)) {
        var item as IItemStack = event.player.mainHandHeldItem;
        var player as IPlayer = event.player;
    }
});