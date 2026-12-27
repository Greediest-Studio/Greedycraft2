/*
 * This script is created for the GreedyCraft II modpack by 咕咕咕.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */


#priority 70

import crafttweaker.event.BlockPlaceEvent;

val cannotbeplacedblock as string[] = [
    "modularmachinery:blockcontroller",
    "twilightforest:uncrafting_table"
];

events.onBlockPlace(function(event as BlockPlaceEvent) {
    if (!isNull(event.player)){
        if cannotbeplacedblock has event.block.definition.id && !event.player.creative {
            event.player.sendChat("§2你的偷鸡行为被小白菌阻止了！！！请去jei寻找对应机器控制器");
            event.cancel();
            }
        }
});