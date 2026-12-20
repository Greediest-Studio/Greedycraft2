#priority 40

import mods.farmersfuturedelight.Raids;

import crafttweaker.event.PlayerInteractEntityEvent;
import crafttweaker.entity.IEntityLiving;
import crafttweaker.item.IItemStack;
import crafttweaker.player.IPlayer;

events.onPlayerInteractEntity(function(event as PlayerInteractEntityEvent) {
    if (isNull(event.target) || event.hand != "MAIN_HAND") {
        return;
    }
    var player as IPlayer = event.player;
    if (event.target instanceof IEntityLiving && (!player.world.remote)) {
        var entityLiving as IEntityLiving = event.target;
        if (entityLiving.definition.id has "ant_shell") {
            if (!isNull(player.mainHandHeldItem)) {
                var item as IItemStack = player.mainHandHeldItem;
                if (item.definition.id == "additions:ant_emperor_bait") {
                    if (player.dimension != 66) {
                        player.sendChat("§c你发现这里根本没有蚂蚁的踪迹……");
                        return;
                    }
                    if (player.isInRaid()) {
                        player.sendChat("§c你已经在参与一场袭击事件了！");
                        return;
                    }
                    if (player.startRaid("gctcore:ant_invasion", entityLiving.position)) {
                        item.mutable().shrink(1);
                    }
                } else if (player.isInRaid("gctcore:ant_invasion")) {
                    player.sendChat("§e已高亮剩余袭击者！");
                    player.highlightRaiders("gctcore:ant_invasion");
                }
            } else if (player.isInRaid("gctcore:ant_invasion")) {
                player.sendChat("§e已高亮剩余袭击者！");
                player.highlightRaiders("gctcore:ant_invasion");
            }
        }
    }
});

Raids.onResult("gctcore:ant_invasion", "victory", function(event) {
    var player as IPlayer = event.player;
    player.addPotionEffect(<potion:contenttweaker:erebus_protection>.makePotionEffect(24000, 0, false, false));
});