/*
 * This script is created for the GreedyCraft Tweaks by mc_Edwin.
 */

#priority 50


import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.Sync;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

import mods.modularmachinery.IMachineController;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.FactoryRecipeThread;

import scripts.util.machines as MMUtil;

MachineModifier.setMaxParallelism("aura_crafter", 65536);
MachineModifier.setInternalParallelism("aura_crafter", 1);
MachineModifier.setMaxThreads("aura_crafter", 16);

MMEvents.onControllerGUIRender("aura_crafter", function(event as ControllerGUIRenderEvent) {
    var info as string[] = ["§a///灵气聚集台控制面板///", "§a机器名称：§eLV4 - 灵气聚集台"];
    event.extraInfo = info;
});

RecipeBuilder.newBuilder("aurune_craft", "aura_crafter", 240)
    .addItemInput(<ore:ingotSky> * 2)
    .addItemInput(<ore:ingotEarth> * 2)
    .addItemInput(<ore:ingotEverite> * 1)
    .addItemInput(<naturesaura:gold_powder> * 2)
    .addItemInput(<ore:gemAmbrosium> * 4)
    .addAuraInput(1000, true)
    .addGasInput(<gas:air> * 1000)
    .addGasInput(<gas:airnether> * 1000)
    .addGasInput(<gas:airend> * 1000)
    .addItemOutput(<additions:aurune_ingot> * 3)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("sky_craft", "aura_crafter", 120)
    .addItemInput(<ore:ingotAuraIron> * 4)
    .addItemInput(<ore:dustDiamond>)
    .addAuraInput(200, true)
    .addGasInput(<gas:air> * 500)
    .addGasInput(<gas:airnether> * 500)
    .addItemOutput(<naturesaura:sky_ingot> * 2)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("earth_craft", "aura_crafter", 180)
    .addItemInput(<ore:ingotHolysteel> * 2)
    .addItemInput(<ore:ingotTerrasteel>)
    .addAuraInput(800, true)
    .addGasInput(<gas:air> * 800)
    .addGasInput(<gas:airend> * 800)
    .addItemOutput(<gct_additions:earth_ingot> * 2)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("iron_craft", "aura_crafter", 100)
    .addItemInput(<ore:ingotIron>)
    .addAuraInput(100, true)
    .addItemOutput(<naturesaura:infused_iron>)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("daynight_craft", "aura_crafter", 100)
    .addItemInput(<ore:ingotApollonium>)
    .addItemInput(<ore:ingotAurorianSteel>)
    .addItemInput(<ore:gemGorbite> * 4)
    .addFluidInput(<liquid:daynight> * 72)
    .addAuraInput(200, true)
    .addItemOutput(<additions:daynight_ingot> * 4)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("arcanium_craft", "aura_crafter", 100)
    .addItemInput(<ore:oreArcanium>)
    .addAuraInput(400, true)
    .addItemOutput(<divinerpg:arcanium> * 2)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("springium_craft", "aura_crafter", 100)
    .addItemInput(<ore:ingotKianate> * 2)
    .addItemInput(<ore:ingotAurune>)
    .addItemInput(<ore:gemPhantasm> * 4)
    .addItemInput(<additions:token_emotion> * 2)
    .addItemInput(<randomthings:weatheregg> * 5)
    .addItemInput(<ore:runeSpringB> * 4)
    .addAuraInput(1800, true)
    .addSeasonInput("spring")
    .addItemOutput(<additions:springium_ingot>)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("summerium_craft", "aura_crafter", 100)
    .addItemInput(<ore:ingotKianate> * 2)
    .addItemInput(<ore:ingotAurune>)
    .addItemInput(<ore:gemPhantasm> * 4)
    .addItemInput(<additions:token_emotion> * 2)
    .addItemInput(<randomthings:weatheregg> * 5)
    .addItemInput(<ore:runeSummerB> * 4)
    .addAuraInput(1800, true)
    .addSeasonInput("summer")
    .addItemOutput(<additions:summerium_ingot>)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("autumnium_craft", "aura_crafter", 100)
    .addItemInput(<ore:ingotKianate> * 2)
    .addItemInput(<ore:ingotAurune>)
    .addItemInput(<ore:gemPhantasm> * 4)
    .addItemInput(<additions:token_emotion> * 2)
    .addItemInput(<randomthings:weatheregg> * 5)
    .addItemInput(<ore:runeAutumnB> * 4)
    .addAuraInput(1800, true)
    .addSeasonInput("autumn")
    .addItemOutput(<additions:autumnium_ingot>)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("winterium_craft", "aura_crafter", 100)
    .addItemInput(<ore:ingotKianate> * 2)
    .addItemInput(<ore:ingotAurune>)
    .addItemInput(<ore:gemPhantasm> * 4)
    .addItemInput(<additions:token_emotion> * 2)
    .addItemInput(<randomthings:weatheregg> * 5)
    .addItemInput(<ore:runeWinterB> * 4)
    .addAuraInput(1800, true)
    .addSeasonInput("winter")
    .addItemOutput(<additions:winterium_ingot>)
    .setMaxThreads(1)
    .build();

RecipeBuilder.newBuilder("gold_leaf_craft", "aura_crafter", 100)
    .addItemInput(<ore:treeLeaves> * 16)
    .addItemInput(<naturesaura:gold_fiber>)
    .addAuraInput(75, true)
    .addItemOutput(<naturesaura:gold_leaf> * 16)
    .setMaxThreads(1)
    .build();
    
RecipeBuilder.newBuilder("spirit_fragment_craft", "aura_crafter", 100)
    .addItemInput(<extrabotany:spiritfuel> * 48)
    .addItemInput(<extrabotany:terrasteelhammer>)
    .addAuraInput(480, true)
    .addItemOutput(<extrabotany:material> * 48)
    .setMaxThreads(1)
    .build();
    
RecipeBuilder.newBuilder("gilded_potato_craft", "aura_crafter", 100)
    .addItemInput(<extrabotany:material:2> * 16)
    .addItemInput(<extrabotany:ultimatehammer>).setChance(0.0f)
    .addAuraInput(160, true)
    .addItemOutput(<extrabotany:gildedmashedpotato> * 16)
    .setMaxThreads(1)
    .build();