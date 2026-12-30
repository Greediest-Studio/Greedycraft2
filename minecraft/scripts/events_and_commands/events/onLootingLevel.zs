#priority 90

import crafttweaker.item.IItemStack;
import crafttweaker.player.IPlayer;
import mods.ticlib.TicTool;
import mods.zenutils.EventPriority;
import native.net.minecraft.entity.player.EntityPlayer;
import native.net.minecraftforge.event.entity.living.LootingLevelEvent;
import native.slimeknights.tconstruct.library.entity.EntityProjectileBase;
import native.slimeknights.tconstruct.library.utils.ToolHelper;

events.register(function(event as LootingLevelEvent) {
    val source = event.getDamageSource();
    if (event.getEntityLiving().getEntityWorld().isRemote || isNull(source)) {
        return;
    }
    val killer = source.getTrueSource();
    if (!(killer instanceof EntityPlayer)) {
        return;
    }
    val replayDirect = source.getImmediateSource();
    var replayKill as bool = false;
    if (replayDirect instanceof EntityProjectileBase) {
        val replayProjectile = (replayDirect as EntityProjectileBase).tinkerProjectile;
        for nativeStack in [replayProjectile.getItemStack(), replayProjectile.getLaunchingStack()] {
            if (isNull(nativeStack)) {
                continue;
            }
            val stack as IItemStack = nativeStack.wrapper;
            if (!isNull(stack) && TicTool.hasTrait(stack, "replay") && !ToolHelper.isBroken(nativeStack)) {
                replayKill = true;
                break;
            }
        }
    } else if (replayDirect == killer) {
        val player as IPlayer = (killer as EntityPlayer).wrapper;
        val stack = player.mainHandHeldItem;
        replayKill = !isNull(stack) && TicTool.hasTrait(stack, "replay") && !ToolHelper.isBroken(stack.native);
    }
    if (replayKill) {
        event.setLootingLevel(event.getLootingLevel() + 2);
    }
}, EventPriority.lowest());
