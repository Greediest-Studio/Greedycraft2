/*
 * This script is created for the GreedyCraft modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */


#priority 90
#sideonly client

import crafttweaker.player.IPlayer;
import crafttweaker.item.IItemStack;

import mods.zenutils.NetworkHandler;

import native.net.minecraftforge.event.entity.player.PlayerInteractEvent.LeftClickEmpty;
import native.com.smd.gctcore.common.integration.extrabotany.SubspaceHelper;
import native.slimeknights.tconstruct.library.utils.ToolHelper;

events.register(function(event as LeftClickEmpty) {
    var player as IPlayer = event.getEntityPlayer().wrapper;
    if (!isNull(player.mainHandHeldItem)) {
        var item as IItemStack = player.mainHandHeldItem;
        if (item.isTool() && item.hasTrait("subspace")) {
            NetworkHandler.sendToServer("subspaceLeftClick");
        }
        if (item.definition.id == "additions:emergency_button") {
            player.sendStatusMessage("§c§l已清除所有敌对实体！");
            NetworkHandler.sendToServer("emergencyButtonLeftClick");
        }
        if (player.hasArmorSlotTrait("helmet","dragon_body_armor") &&
            player.hasArmorSlotTrait("chestplate","dragon_body_armor") &&
            player.hasArmorSlotTrait("leggings","dragon_body_armor") &&
            player.hasArmorSlotTrait("boots","dragon_body_armor")) {
            NetworkHandler.sendToServer("dragonBodyTraitLeftClick");
        }
    }
});

