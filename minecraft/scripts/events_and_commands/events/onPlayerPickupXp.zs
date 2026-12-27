/*
 * This script is created for the GreedyCraft II modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 90
import crafttweaker.player.IPlayer;
import crafttweaker.event.PlayerPickupXpEvent;

import mods.ctutils.utils.Math;

events.onPlayerPickupXp(function(event as PlayerPickupXpEvent) {
    if (!event.player.world.remote) {
        var player as IPlayer = event.player;
        var slots = player.getArmorTraitSlots("copy_armor");
        var equipped = player.armorInventory;
        for slot in slots {
            if (Math.random() < 0.1f) {
                player.sendChat(slot);
                var dura = Math.ceil(Math.random() * 6 + 4) as int;
                equipped[slot].mutable().attemptDamageItem(-dura, player);
            }
        }
    }
});