/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 90

import crafttweaker.player.IPlayer;
import crafttweaker.block.IBlock;
import crafttweaker.world.IBlockPos;
import crafttweaker.block.IBlockState;
import crafttweaker.world.IWorld;
import crafttweaker.event.BlockHarvestDropsEvent;
import crafttweaker.world.IBiome;
import crafttweaker.item.IItemStack;

import mods.ticlib.TicTool;

function isOcean(biome as IBiome, world as IWorld) as bool {
    if(world.dimension != 0) {
        return false;
    }
    for oceanBiome in <biomeTypes:OCEAN>.biomes {
        if (biome.name == oceanBiome.name) {
            return true;
        }
    }
    return false;
}

events.onBlockHarvestDrops(function(event as BlockHarvestDropsEvent) {
    if (event.isPlayer) {
        var player as IPlayer = event.player;

        // Broken blocks in ocean are filled with water 
        if (!isNull(player) && !player.creative && isOcean(event.world.getBiome(event.position), event.world) && event.y < 40.0) {
            var blockState as IBlockState = IBlockState.getBlockState("minecraft:water", [] as string[]);
            event.world.setBlockState(blockState, event.position as IBlockPos);
        }

        // Prevent bottom's end Trait drops doubled bedrock
        if (!isNull(player) && event.block.definition.id == "minecraft:bedrock") {
            if (!isNull(player.mainHandHeldItem)) {
                var tool as IItemStack = player.mainHandHeldItem;
                if (TicTool.hasTrait(tool, "moretcon.bottomsend")) {
                    event.drops = [];
                }
            }
        }

        // Prevent drops from Solarys Ore without proper trait
        var block as IBlock = event.block;
        if (block.definition.id == "additions:solarys_ore") {
            var pass as bool = false;
            if (!isNull(player.mainHandHeldItem)) {
                var tool as IItemStack = player.mainHandHeldItem;
                if (TicTool.hasTrait(tool, "solarys_refined")) {
                    pass = true;
                }
            }
            if (!pass) {
                event.drops = [];
            }
        }
    }
});
