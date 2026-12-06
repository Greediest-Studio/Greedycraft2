/*
 * This script is created for the GreedyCraft Tweaks by 咕咕咕.
 */

#priority 50

import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;

import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeAdapterBuilder;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.ctutils.utils.Math;
import mods.jei.JEI;

import scripts.util.machines as MMUtil;

MachineModifier.setMaxThreads("elysia_crusher", 8);
MachineModifier.setInternalParallelism("elysia_crusher", 4);
MachineModifier.setMaxParallelism("elysia_crusher", 65536);

MMEvents.onControllerGUIRender("elysia_crusher", function(event as ControllerGUIRenderEvent) {
    var info as string[] = [
        "§e///大型粉碎单元控制面板///",
        "§a机器名称：§eELYSIA单元 - 大型粉碎单元",
        "§a附属模块：" ~ (event.controller.hasModule("advanced") ? "§e升级模块" : "§c无")
    ];
    event.extraInfo = info;
});

RecipeAdapterBuilder.create("elysia_crusher", "thermalexpansion:pulverizer")
    .addRecipeTooltip("§d粉碎配方支持模块化电容升级，详情请查询“模块化电容”")
    //.setMaxThreads(1)
    .build();

function addCrusherRecipe(id as int, input as IIngredient, output as IItemStack, energy as int, tick as int) {
    RecipeBuilder.newBuilder("crusher_more_recipe_" + id, "elysia_crusher", tick)
        .addInput(input)
        .addOutput(output)
        .addEnergyPerTickInput(energy)
        .addRecipeTooltip("§d粉碎配方支持模块化电容升级，详情请查询“模块化电容”")
        .setMaxThreads(1)
        .build();
}

addCrusherRecipe(1, <ore:itemPulsatingCrystal>, <enderio:item_material:36>, 20, 100);
addCrusherRecipe(2, <botania:specialflower>.withTag({type: "puredaisy"}), <additions:purifying_dust> * 8, 60, 100);
addCrusherRecipe(3, <iceandfire:dragonbone>, <additions:dragonbone_dust> * 6, 300, 100);
addCrusherRecipe(4, <iceandfire:dragon_bone_block>, <additions:dragonbone_dust> * 54, 1350, 100);
addCrusherRecipe(5, <iceandfire:dragon_bone_wall>, <additions:dragonbone_dust> * 36, 900, 100);
addCrusherRecipe(6, <iceandfire:dragon_skull>, <additions:dragonbone_dust> * 18, 450, 100);
addCrusherRecipe(7, <iceandfire:dragon_skull:1>, <additions:dragonbone_dust> * 18, 450, 100);
addCrusherRecipe(8, <iceandfire:dragon_skull:2>, <additions:dragonbone_dust> * 18, 450, 100);
addCrusherRecipe(9, <tiths:broken_bedrock>, <enderio:item_material:20> * 12, 10240, 100);
addCrusherRecipe(10, <thaumcraft:stone_ancient>, <additions:ancient_sand>, 400, 100);
addCrusherRecipe(11, <evilcraft:dark_gem>, <evilcraft:dark_gem_crushed>, 60, 100);
addCrusherRecipe(12, <ore:oreKnightmetal>, <moretcon:dustknightmetal>, 20, 200);