/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission. 
 */

#priority 4000

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import scripts.util.recipes as RecipeUtil;
import scripts.util.lang as LangUtil;

////////////////////////////////
//                            //
//      Shaped   Recipes      //
//                            //
////////////////////////////////

recipes.remove(<ymadditions:network_hub>);
recipes.remove(<tconstruct:piggybackpack>.withTag({}));
recipes.remove(<mekeng:gas_core_2g>);
recipes.remove(<enderutilities:enderpart:30>);
recipes.remove(<enderutilities:handybag:1>);
recipes.remove(<mekanismmultiblockmachine:largewindgenerator>);
recipes.remove(<mekanismmultiblockmachine:largegasgenerator>);
recipes.remove(<functionalstoragelegacy:netherite_upgrade>);
recipes.removeByRecipeName("biomesoplenty:amber_block");
recipes.removeByRecipeName("biomesoplenty:amber");
recipes.removeByRecipeName("botania:quartztypedark_0");
recipes.removeByRecipeName("thaumictinkerer:black_quartz_block");
recipes.removeByRecipeName("actuallyadditions:recipes149");


RecipeUtil.addShaped("me_gas_2g", <mekeng:gas_core_2g>, [
    [<ore:dustRefinedObsidian>, <appliedenergistics2:material:23>, <ore:dustRefinedObsidian>],
    [<mekeng:gas_core_1g>, <appliedenergistics2:quartz_glass>, <mekeng:gas_core_1g>],
    [<ore:dustRefinedObsidian>, <ore:dustRefinedObsidian>, <ore:dustRefinedObsidian>]
]);
RecipeUtil.addShaped("calculator_subsystem_l4", <ecoaeextension:extendable_calculator_subsystem_l4>, [
    [<ecoaeextension:ecalculator_casing>, <additions:calculation_processor_2>, <ecoaeextension:ecalculator_casing>],
    [<additions:calculation_processor_2>, <projecte:item.pe_philosophers_stone>, <additions:calculation_processor_2>],
    [<ecoaeextension:ecalculator_casing>, <additions:calculation_processor_2>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("extendable_calculator_subsystem_l6", <ecoaeextension:extendable_calculator_subsystem_l6>, [
    [<ecoaeextension:ecalculator_casing>, <additions:glowing_crystal_block>, <ecoaeextension:ecalculator_casing>],
    [<additions:glowing_crystal_block>, <ecoaeextension:extendable_calculator_subsystem_l4>, <additions:glowing_crystal_block>],
    [<ecoaeextension:ecalculator_casing>, <additions:glowing_crystal_block>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("extendable_calculator_subsystem_l9>", <ecoaeextension:extendable_calculator_subsystem_l9>, [
    [<mekanism:controlcircuit:3>, <additions:durasteel_block>, <mekanism:controlcircuit:3>],
    [<additions:durasteel_block>, <ecoaeextension:extendable_calculator_subsystem_l6>, <additions:durasteel_block>],
    [<mekanism:controlcircuit:3>, <additions:durasteel_block>, <mekanism:controlcircuit:3>]
]);
RecipeUtil.addShaped("ecalculator_parallel_proc_l4", <ecoaeextension:ecalculator_parallel_proc_l4>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<crazyae:crafting_accelerator_16x>, <crazyae:crafting_accelerator_16x>, <crazyae:crafting_accelerator_16x>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_parallel_proc_l6", <ecoaeextension:ecalculator_parallel_proc_l6>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.aeonsteel>, <ecoaeextension:ecalculator_casing>],
    [<crazyae:crafting_accelerator_16x>, <ecoaeextension:ecalculator_parallel_proc_l4>, <crazyae:crafting_accelerator_16x>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.aeonsteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_parallel_proc_l9", <ecoaeextension:ecalculator_parallel_proc_l9>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.chromasteel>, <ecoaeextension:ecalculator_casing>],
    [<crazyae:crafting_accelerator_16x>, <ecoaeextension:ecalculator_parallel_proc_l6>, <crazyae:crafting_accelerator_16x>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.chromasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_thread_core_l4", <ecoaeextension:ecalculator_thread_core_l4>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_parallel_proc_l4>, <ecoaeextension:ecalculator_parallel_proc_l4>, <ecoaeextension:ecalculator_parallel_proc_l4>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_thread_core_l6", <ecoaeextension:ecalculator_thread_core_l6>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_parallel_proc_l6>, <ecoaeextension:ecalculator_thread_core_l4>, <ecoaeextension:ecalculator_parallel_proc_l6>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_thread_core_l9", <ecoaeextension:ecalculator_thread_core_l9>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_parallel_proc_l9>, <ecoaeextension:ecalculator_thread_core_l6>, <ecoaeextension:ecalculator_parallel_proc_l9>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_thread_core_hyper_l4", <ecoaeextension:ecalculator_thread_core_hyper_l4>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_parallel_proc_l4>, <crazyae:crafting_accelerator_64x>, <ecoaeextension:ecalculator_parallel_proc_l4>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_thread_core_hyper_l6", <ecoaeextension:ecalculator_thread_core_hyper_l6>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_parallel_proc_l6>, <ecoaeextension:ecalculator_thread_core_hyper_l4>, <ecoaeextension:ecalculator_parallel_proc_l6>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_thread_core_hyper_l9", <ecoaeextension:ecalculator_thread_core_hyper_l9>, [
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_parallel_proc_l9>, <ecoaeextension:ecalculator_thread_core_hyper_l6>, <ecoaeextension:ecalculator_parallel_proc_l9>],
    [<ecoaeextension:ecalculator_casing>, <jaopca:gear.durasteel>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_tail_l4", <ecoaeextension:ecalculator_tail_l4>, [
    [<ecoaeextension:ecalculator_casing>, <redstonerepository:storage>, null],
    [<ecoaeextension:ecalculator_casing>, <redstonerepository:storage>, null],
    [<ecoaeextension:ecalculator_casing>, <redstonerepository:storage>, null]
]);
RecipeUtil.addShaped("ecalculator_tail_l6", <ecoaeextension:ecalculator_tail_l6>, [
    [<ecoaeextension:ecalculator_casing>, <additions:cryonium_block>, null],
    [<ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_tail_l4>, null],
    [<ecoaeextension:ecalculator_casing>, <additions:cryonium_block>, null]
]);
RecipeUtil.addShaped("ecalculator_tail_l9", <ecoaeextension:ecalculator_tail_l9>, [
    [<ecoaeextension:ecalculator_casing>, <gct_additions:ice_alloy_block>, null],
    [<ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_tail_l6>, null],
    [<ecoaeextension:ecalculator_casing>, <gct_additions:ice_alloy_block>, null]
]);
RecipeUtil.addShaped("ecalculator_me_channel", <ecoaeextension:ecalculator_me_channel>, [
    [<ecoaeextension:ecalculator_casing>, <appliedenergistics2:io_port>, <ecoaeextension:ecalculator_casing>],
    [<appliedenergistics2:io_port>, <appliedenergistics2:interface>, <appliedenergistics2:io_port>],
    [<ecoaeextension:ecalculator_casing>, <appliedenergistics2:io_port>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_cell_drive", <ecoaeextension:ecalculator_cell_drive>, [
    [<ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_casing>, <appliedenergistics2:drive>, <ecoaeextension:ecalculator_casing>],
    [<ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_transmitter_bus", <ecoaeextension:ecalculator_transmitter_bus>, [
    [<ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>],
    [<crazyae:fluixilized_block>, <crazyae:fluixilized_block>, <crazyae:fluixilized_block>],
    [<ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>, <ecoaeextension:ecalculator_casing>]
]);
RecipeUtil.addShaped("ecalculator_casing", <ecoaeextension:ecalculator_casing>, [
    [<ore:ingotEcoBasicAlloy>, <minecraft:concrete>, <ore:ingotEcoBasicAlloy>],
    [<minecraft:concrete>, <minecraft:concrete>, <minecraft:concrete>],
    [<ore:ingotEcoBasicAlloy>, <minecraft:concrete>, <ore:ingotEcoBasicAlloy>]
]);
RecipeUtil.addShaped("ecalculator_cell_64m", <ecoaeextension:ecalculator_cell_64m>, [
    [null, <ecoaeextension:ecalculator_casing>, null],
    [<ecoaeextension:ecalculator_casing>, <crazyae:material:4>, <ecoaeextension:ecalculator_casing>],
    [null, <ecoaeextension:ecalculator_casing>, null]
]);
RecipeUtil.addShaped("ecalculator_cell_1024m", <ecoaeextension:ecalculator_cell_1024m>, [
    [null, <additions:durasteel_ingot>, null],
    [<additions:durasteel_ingot>, <ecoaeextension:ecalculator_cell_64m>, <additions:durasteel_ingot>],
    [null, <additions:durasteel_ingot>, null]
]);
RecipeUtil.addShaped("ecalculator_cell_16384m", <ecoaeextension:ecalculator_cell_16384m>, [
    [null, <additions:aeonsteel_ingot>, null],
    [<additions:aeonsteel_ingot>, <ecoaeextension:ecalculator_cell_1024m>, <additions:aeonsteel_ingot>],
    [null, <additions:aeonsteel_ingot>, null]
]);
RecipeUtil.addShaped("mmce_blockupgradebus_1", <modularmachinery:blockupgradebus>, [
    [<modularmachinery:itemmodularium>, <additions:stainless_steel_ingot>, <modularmachinery:itemmodularium>],
    [<additions:stainless_steel_ingot>, <minecraft:chest>, <additions:stainless_steel_ingot>],
    [<modularmachinery:itemmodularium>, <additions:stainless_steel_ingot>, <modularmachinery:itemmodularium>]
]);
RecipeUtil.addShaped("mmce_blockupgradebus_2", <modularmachinery:blockupgradebus:1>, [
    [<modularmachinery:itemmodularium>, <additions:durasteel_ingot>, <modularmachinery:itemmodularium>],
    [<additions:durasteel_ingot>, <modularmachinery:blockupgradebus>, <additions:durasteel_ingot>],
    [<modularmachinery:itemmodularium>, <additions:durasteel_ingot>, <modularmachinery:itemmodularium>]
]);
RecipeUtil.addShaped("mmce_blockupgradebus_3", <modularmachinery:blockupgradebus:2>, [
    [<modularmachinery:itemmodularium>, <additions:aeonsteel_ingot>, <modularmachinery:itemmodularium>],
    [<additions:aeonsteel_ingot>, <modularmachinery:blockupgradebus:1>, <additions:aeonsteel_ingot>],
    [<modularmachinery:itemmodularium>, <additions:aeonsteel_ingot>, <modularmachinery:itemmodularium>]
]);
RecipeUtil.addShaped("mmce_blockupgradebus_4", <modularmachinery:blockupgradebus:3>, [
    [<modularmachinery:itemmodularium>, <additions:chromasteel_ingot>, <modularmachinery:itemmodularium>],
    [<additions:chromasteel_ingot>, <modularmachinery:blockupgradebus:2>, <additions:chromasteel_ingot>],
    [<modularmachinery:itemmodularium>, <additions:chromasteel_ingot>, <modularmachinery:itemmodularium>]
]);
RecipeUtil.addShaped("mmce_blockupgradebus_5", <modularmachinery:blockupgradebus:4>, [
    [<modularmachinery:itemmodularium>, <additions:cosmilite_ingot>, <modularmachinery:itemmodularium>],
    [<additions:cosmilite_ingot>, <modularmachinery:blockupgradebus:3>, <additions:cosmilite_ingot>],
    [<modularmachinery:itemmodularium>, <additions:cosmilite_ingot>, <modularmachinery:itemmodularium>]
]);
RecipeUtil.addShaped("blockwillproviderinput", <modularmachinery:blockwillproviderinput>, [
    [<ore:plateSentientMetal>, <ore:ingotModularium>, <ore:plateSentientMetal>],
    [<ore:ingotModularium>, <bloodmagic:item_demon_crystal:1>, <ore:ingotModularium>],
    [<ore:plateSentientMetal>, <ore:ingotModularium>, <ore:plateSentientMetal>]
]);
RecipeUtil.addShaped("blockwillprovideroutput", <modularmachinery:blockwillprovideroutput>, [
    [<ore:plateSentientMetal>, <ore:ingotModularium>, <ore:plateSentientMetal>],
    [<ore:ingotModularium>, <bloodmagic:item_demon_crystal:3>, <ore:ingotModularium>],
    [<ore:plateSentientMetal>, <ore:ingotModularium>, <ore:plateSentientMetal>]
]);
RecipeUtil.addShaped("ecoc_16m_gas", <ecoaeextension:estorage_cell_gas_16m>, [
    [<additions:durasteel_ingot>,<thermalfoundation:material:1>,<additions:durasteel_ingot>],
    [<mekeng:gas_core_64k>,<crazyae:material:11>,<mekeng:gas_core_64k>],
    [<additions:durasteel_ingot>,<mekeng:gas_core_64k>,<additions:durasteel_ingot>]
]);
RecipeUtil.addShaped("ecoc_64m_gas", <ecoaeextension:estorage_cell_gas_64m>, [
    [null,<additions:aeonsteel_ingot>,null],
    [<additions:aeonsteel_ingot>,<ecoaeextension:estorage_cell_gas_16m>,<additions:aeonsteel_ingot>],
    [null,<additions:aeonsteel_ingot>,null]
]);
RecipeUtil.addShaped("ecoc_256m_gas", <ecoaeextension:estorage_cell_gas_256m>, [
    [null,<additions:chromasteel_ingot>,null],
    [<additions:chromasteel_ingot>,<ecoaeextension:estorage_cell_gas_64m>,<additions:chromasteel_ingot>],
    [null,<additions:chromasteel_ingot>,null]
]);
RecipeUtil.addShaped("aspcet_gugu_output", <whimcraft:blockmeaspectoutputbus>, [
    [<modularmachinery:blockcasing>,<thaumicenergistics:essentia_export>,<modularmachinery:blockcasing>],
    [<thaumicenergistics:essentia_export>,<thaumicenergistics:infusion_provider>,<thaumicenergistics:essentia_export>],
    [<modularmachinery:blockcasing>,<thaumicenergistics:essentia_export>,<modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("aspcet_gugu_input", <whimcraft:blockmeaspectinputbus>, [
    [<modularmachinery:blockcasing>,<thaumicenergistics:essentia_import>,<modularmachinery:blockcasing>],
    [<thaumicenergistics:essentia_import>,<thaumicenergistics:infusion_provider>,<thaumicenergistics:essentia_import>],
    [<modularmachinery:blockcasing>,<thaumicenergistics:essentia_import>,<modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("pattern_provider_share", <modularmachinery:blockmepatternmirrorimage>, [
    [<ore:blockModularium>, <additions:wireless_processor>, <ore:blockModularium>],
    [<appliedenergistics2:material:52>, <modularmachinery:blockmepatternprovider>, <appliedenergistics2:material:52>],
    [<ore:blockModularium>, <additions:engineering_processor_2>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("cordless_YM", <ymadditions:network_hub>, [
    [<crazyae:material:16>,<appliedenergistics2:quantum_link>,<additions:wireless_processor>],
    [<crazyae:material:16>,<ae2stuff:wireless>,<additions:wireless_processor>],
    [<appliedenergistics2:quantum_ring>,<appliedenergistics2:quantum_link>,<appliedenergistics2:quantum_ring>]
]);
RecipeUtil.addShaped("therm_Ardite", <tconstruct:ingots:1>, [
    [<ore:oreArdite>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Ardite_1", <tconstruct:ingots:1>, [
    [<ore:dustArdite>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Ardite_2", <tconstruct:ingots:1> * 2, [
    [<ore:oreArdite>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Ethaxium", <abyssalcraft:ethaxiumingot>, [
    [<ore:oreEthaxium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Ethaxium_1", <abyssalcraft:ethaxiumingot>, [
    [<ore:dustEthaxium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Ethaxium_2", <abyssalcraft:ethaxiumingot> * 2, [
    [<ore:oreEthaxium>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Chloroplast", <tiths:ingot_chloroplast>, [
    [<ore:oreChloroplast>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Chloroplast_1", <tiths:ingot_chloroplast>, [
    [<ore:dustChloroplast>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Chloroplast_2", <tiths:ingot_chloroplast> * 2, [
    [<ore:oreChloroplast>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Sanite", <gct_additions:sanite_ingot>, [
    [<ore:oreSanite>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Sanite_1", <gct_additions:sanite_ingot>, [
    [<ore:dustSanite>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Sanite_2", <gct_additions:sanite_ingot> * 2, [
    [<ore:oreSanite>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Imitatium", <tiths:ingot_imitatium>, [
    [<ore:oreImitatium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Imitatium_1", <tiths:ingot_imitatium>, [
    [<ore:dustImitatium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Imitatium_2", <tiths:ingot_imitatium> * 2, [
    [<ore:oreImitatium>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Tanatonium", <tiths:ingot_tanatonium>, [
    [<ore:oreTanatonium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Tanatonium_1", <tiths:ingot_tanatonium>, [
    [<ore:dustTanatonium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Tanatonium_2", <tiths:ingot_tanatonium> * 2, [
    [<ore:oreTanatonium>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Dreadium", <abyssalcraft:dreadiumingot>, [
    [<ore:oreDreadium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Dreadium_1", <abyssalcraft:dreadiumingot>, [
    [<ore:dustDreadium>, <thermalfoundation:material:1024>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("therm_Dreadium_2", <abyssalcraft:dreadiumingot> * 2, [
    [<ore:oreDreadium>, <thermalfoundation:material:1027>, null],
    [<thermalfoundation:material:1024>, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("mystical_Dreadium", <abyssalcraft:dreadiumingot>, [
    [<mysticalagriculture:dreadium_essence>, <mysticalagriculture:dreadium_essence>, <mysticalagriculture:dreadium_essence>],
    [<mysticalagriculture:dreadium_essence>, null, <mysticalagriculture:dreadium_essence>],
    [<mysticalagriculture:dreadium_essence>, <mysticalagriculture:dreadium_essence>, <mysticalagriculture:dreadium_essence>]
]);
RecipeUtil.addShaped("machine_assembler2", <additions:basic_assembler>, [
    [null, <ore:ingotAluminum>, null],
    [null, <ore:ingotAluminum>, null],
    [null, <ore:stickWood>, null]
]);
RecipeUtil.addShaped("efficiency_rune", <bloodmagic:blood_rune:2>, [
    [<bloodmagic:blood_rune>, <ore:ingotBoundMetal>, <bloodmagic:blood_rune>],
    [<ore:fragmentTime>, <bloodmagic:slate:4>, <ore:fragmentTime>], 
    [<bloodmagic:blood_rune>, <bloodmagic:blood_orb>.withTag({orb: "bloodmagic:archmage"}).reuse(), <bloodmagic:blood_rune>]
]);
RecipeUtil.addShaped("biome_hatch", <modularmachineryaddons:blockbiomeproviderinput>, [
    [<modularmachinery:blockcasing>, <biomesoplenty:biome_essence>, <modularmachinery:blockcasing>],
    [<biomesoplenty:biome_essence>, <modularmachinery:blockcontroller>, <biomesoplenty:biome_essence>],
    [<modularmachinery:blockcasing>, <biomesoplenty:biome_essence>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("dimension_hatch", <modularmachineryaddons:blockdimensionproviderinput>, [
    [<modularmachinery:blockcasing>, <ore:fragmentTime>, <modularmachinery:blockcasing>],
    [<ore:fragmentTime>, <modularmachinery:blockcontroller>, <ore:fragmentTime>],
    [<modularmachinery:blockcasing>, <ore:fragmentTime>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("flux_provider_output", <modularmachineryaddons:blockfluxprovideroutput>, [
    [<ore:ingotModularium>, <thaumadditions:flux_concentrator>, <ore:ingotModularium>],
    [<ore:ingotMithrillium>, <modularmachinery:blockcasing>, <ore:ingotMithrillium>], 
    [<ore:ingotModularium>, <ore:ingotMithrillium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("flux_provider_input", <modularmachineryaddons:blockfluxproviderinput>, [
    [<ore:ingotModularium>, <thaumcraft:condenser>, <ore:ingotModularium>],
    [<ore:ingotVoid>, <modularmachinery:blockcasing>, <ore:ingotVoid>], 
    [<ore:ingotModularium>, <ore:ingotVoid>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("me_essentia_output_bus", <modularmachineryaddons:blockmeessentiaoutputbus>, [
    [<ore:ingotModularium>, <thaumicenergistics:essentia_export>, <ore:ingotModularium>],
    [<ore:ingotModularium>, <thaumicenergistics:coalescence_core>, <ore:ingotModularium>], 
    [<ore:ingotModularium>, <modularmachinery:blockcasing>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("me_essentia_input_bus", <modularmachineryaddons:blockmeessentiainputbus>, [
    [<ore:ingotModularium>, <thaumicenergistics:essentia_import>, <ore:ingotModularium>],
    [<ore:ingotModularium>, <thaumicenergistics:diffusion_core>, <ore:ingotModularium>], 
    [<ore:ingotModularium>, <modularmachinery:blockcasing>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("meteor_provider_output", <modularmachineryaddons:blockmeteorprovideroutput>, [
    [<ore:ingotModularium>, <bloodmagic:activation_crystal:1>, <ore:ingotModularium>],
    [<ore:blockPorpezite>, <ore:blockIgnite>, <ore:blockPorpezite>], 
    [<ore:ingotModularium>, <ore:blockPorpezite>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("scrubber_provider_input", <modularmachineryaddons:blockscrubberproviderinput>, [
    [<ore:ingotModularium>, <ore:ingotWavite>, <ore:ingotModularium>],
    [<ore:ingotPruified>, <modularmachinery:blockcasing>, <ore:ingotPruified>], 
    [<ore:ingotModularium>, <ore:ingotPruified>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("radiation_provider_output", <modularmachineryaddons:blockradiationprovideroutput>, [
    [<ore:ingotModularium>, <nuclearcraft:ingot_block:8>, <ore:ingotModularium>],
    [<ore:ingotHafnium>, <modularmachinery:blockcasing>, <ore:ingotHafnium>], 
    [<ore:ingotModularium>, <nuclearcraft:ingot_block:8>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("radiation_provider_input", <modularmachineryaddons:blockradiationproviderinput>, [
    [<ore:ingotModularium>, <forge:bucketfilled>.withTag({FluidName: "heavy_water", Amount: 1000}).transformReplace(<minecraft:bucket>), <ore:ingotModularium>],
    [<ore:ingotZirconium>, <modularmachinery:blockcasing>, <ore:ingotZirconium>], 
    [<ore:ingotModularium>, <ore:ingotZirconium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("aether_portal", <aether_legacy:aether_portal_frame>, [
    [null, <ore:compressedGlowstone1>, null],
    [<ore:compressedGlowstone1>, <minecraft:water_bucket>.transformReplace(<minecraft:bucket>), <ore:compressedGlowstone1>],
    [null, <ore:compressedGlowstone1>, null]
]);
RecipeUtil.addShaped("spike_stone", <extrautils2:spike_stone>, [
    [null, <ore:slabCobblestone>, null],
    [<ore:slabCobblestone>, <ore:cobblestone>, <ore:slabCobblestone>],
    [<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>]
]);
RecipeUtil.addShaped("upgrade_blank", <additions:upgrade_blank>, [
    [null, <ore:ingotZincargentum>, <ore:ingotZincargentum>],
    [<ore:ingotZincargentum>, <ore:plateZincargentum>, <ore:ingotZincargentum>],
    [<ore:ingotZincargentum>, <ore:ingotZincargentum>, null]
]);
RecipeUtil.addShaped("upgrade_stainless", <additions:upgrade_stainless_steel>, [
    [<ore:gearStainlessSteel>, <ore:ingotModularium>, <ore:gearStainlessSteel>],
    [<ore:ingotModularium>, <ore:modularUpgradeBlank>, <ore:ingotModularium>],
    [<ore:gearStainlessSteel>, <ore:ingotModularium>, <ore:gearStainlessSteel>]
]);
RecipeUtil.addShaped("upgrade_durasteel", <additions:upgrade_durasteel>, [
    [<ore:gearDurasteel>, <ore:ingotModularium>, <ore:gearDurasteel>],
    [<ore:ingotModularium>, <ore:modularUpgradeStainlessSteel>, <ore:ingotModularium>],
    [<ore:gearDurasteel>, <ore:ingotModularium>, <ore:gearDurasteel>]
]);
RecipeUtil.addShaped("upgrade_aeonsteel", <additions:upgrade_aeonsteel>, [
    [<ore:gearAeonsteel>, <ore:ingotModularium>, <ore:gearAeonsteel>],
    [<ore:ingotModularium>, <ore:modularUpgradeDurasteel>, <ore:ingotModularium>],
    [<ore:gearAeonsteel>, <ore:ingotModularium>, <ore:gearAeonsteel>]
]);
RecipeUtil.addShaped("upgrade_chromasteel", <additions:upgrade_chromasteel>, [
    [<ore:gearChromasteel>, <ore:ingotModularium>, <ore:gearChromasteel>],
    [<ore:ingotModularium>, <ore:modularUpgradeAeonsteel>, <ore:ingotModularium>],
    [<ore:gearChromasteel>, <ore:ingotModularium>, <ore:gearChromasteel>]
]);
RecipeUtil.addShaped("upgrade_cosmilite", <additions:upgrade_cosmilite>, [
    [<ore:gearCosmilite>, <ore:ingotModularium>, <ore:gearCosmilite>],
    [<ore:ingotModularium>, <ore:modularUpgradeChromasteel>, <ore:ingotModularium>],
    [<ore:gearCosmilite>, <ore:ingotModularium>, <ore:gearCosmilite>]
]);
RecipeUtil.addShaped("upgrade_finallium", <additions:upgrade_finallium>, [
    [<ore:gearFinallium>, <ore:ingotModularium>, <ore:gearFinallium>],
    [<ore:ingotModularium>, <ore:modularUpgradeCosmilite>, <ore:ingotModularium>],
    [<ore:gearFinallium>, <ore:ingotModularium>, <ore:gearFinallium>]
]);
RecipeUtil.addShaped("upgrade_wavite", <additions:upgrade_wavite>, [
    [<ore:gearWavite>, <ore:ingotModularium>, <ore:gearWavite>],
    [<ore:ingotModularium>, <ore:modularUpgradeFinallium>, <ore:ingotModularium>],
    [<ore:gearWavite>, <ore:ingotModularium>, <ore:gearWavite>]
]);
RecipeUtil.addShaped("upgrade_nature", <additions:upgrade_nature>, [
    [<ore:gearStone>, <ore:ingotModularium>, <ore:gearStone>],
    [<ore:treeSapling>, <ore:modularUpgradeBlank>, <ore:treeSapling>],
    [<ore:gearStone>, <ore:ingotModularium>, <ore:gearStone>]
]);
RecipeUtil.addModeRecipe("mm_upgrade_t4", <modularmachinery:blockcasing:5>, [
    [<ore:blockChromasteel>, <ore:ingotModularium>, <ore:blockChromasteel>],
    [<ore:ingotModularium>, <modularmachinery:blockcasing:3>, <ore:ingotModularium>],
    [<ore:blockChromasteel>, <ore:ingotModularium>, <ore:blockChromasteel>]
]);
RecipeUtil.addModeRecipe("mm_upgrade_t3", <modularmachinery:blockcasing:3>, [
    [<ore:blockAeonsteel>, <ore:ingotModularium>, <ore:blockAeonsteel>],
    [<ore:ingotModularium>, <modularmachinery:blockcasing:2>, <ore:ingotModularium>],
    [<ore:blockAeonsteel>, <ore:ingotModularium>, <ore:blockAeonsteel>]
]);
RecipeUtil.addModeRecipe("mm_upgrade_t2", <modularmachinery:blockcasing:2>, [
    [<ore:blockDurasteel>, <ore:ingotModularium>, <ore:blockDurasteel>],
    [<ore:ingotModularium>, <modularmachinery:blockcasing:1>, <ore:ingotModularium>],
    [<ore:blockDurasteel>, <ore:ingotModularium>, <ore:blockDurasteel>]
]);
RecipeUtil.addModeRecipe("mm_upgrade_t1", <modularmachinery:blockcasing:1>, [
    [<ore:blockStainlessSteel>, <ore:ingotModularium>, <ore:blockStainlessSteel>],
    [<ore:ingotModularium>, <modularmachinery:blockcasing:4>, <ore:ingotModularium>],
    [<ore:blockStainlessSteel>, <ore:ingotModularium>, <ore:blockStainlessSteel>]
]);
RecipeUtil.addShaped("thaumcraft_amber_block", <thaumcraft:amber_block>, [
    [<thaumcraft:amber>, <thaumcraft:amber>, null],
    [<thaumcraft:amber>, <thaumcraft:amber>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("aa_quartztypedark", <actuallyadditions:block_misc:2>, [
    [<ore:gemQuartzBlack>, <ore:gemQuartzBlack>, null],
    [<ore:gemQuartzBlack>, <ore:gemQuartzBlack>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("botania_quartztypedark", <botania:quartztypedark>, [
    [null, <ore:gemQuartzBlack>, <ore:gemQuartzBlack>],
    [null, <ore:gemQuartzBlack>, <ore:gemQuartzBlack>],
    [null, null, null]
]);
RecipeUtil.addShaped("thaumictinkerer_black_quartz_block", <thaumictinkerer:black_quartz_block>, [
    [null, null, null],
    [null, <ore:gemQuartzBlack>, <ore:gemQuartzBlack>],
    [null, <ore:gemQuartzBlack>, <ore:gemQuartzBlack>]
]);
RecipeUtil.addShaped("circuit_dreamic", <additions:dreamic_control_circuit>, [
    [null, <ore:ingotBalancedMatrix>, null],
    [<ore:alloyImitate>, <additions:arcane_control_circuit>, <ore:alloyImitate>],
    [null, <ore:ingotBalancedMatrix>, null]
]);
RecipeUtil.addShaped("mana_speed_card_plus", <crazyae:upgrade:1>, [
    [<appliedenergistics2:quartz_glass>, <additions:calculation_processor_2>, <appliedenergistics2:quartz_glass>],
    [<crazyae:upgrade:2>, <appliedenergistics2:material:47>, <crazyae:upgrade:2>],
    [<appliedenergistics2:quartz_glass>, <crazyae:upgrade:2>, <appliedenergistics2:quartz_glass>]
]);
RecipeUtil.addShaped("infinity_cell_water", <extendedae:infinity_cell>.withTag({r: {FluidName: "water", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}), [
    [<minecraft:water_bucket>, <minecraft:water_bucket>, <minecraft:water_bucket>],
    [<minecraft:water_bucket>, <appliedenergistics2:material:39>, <minecraft:water_bucket>],
    [<minecraft:water_bucket>, <minecraft:water_bucket>, <minecraft:water_bucket>]
]);
RecipeUtil.addShaped("infinity_cell_cobblestone", <extendedae:infinity_cell>.withTag({r: {Craft: 0 as byte, Cnt: 1 as long, id: "minecraft:cobblestone", Count: 1, Damage: 0 as short, Req: 0 as long}, t: "i"}), [
    [<extrautils2:compressedcobblestone:7>, <extrautils2:compressedcobblestone:7>, <extrautils2:compressedcobblestone:7>],
    [<extrautils2:compressedcobblestone:7>, <appliedenergistics2:material:39>, <extrautils2:compressedcobblestone:7>],
    [<extrautils2:compressedcobblestone:7>, <extrautils2:compressedcobblestone:7>, <extrautils2:compressedcobblestone:7>]
]);
RecipeUtil.addShaped("primordial_stonebrick", <gct_additions:primordial_stonebrick> * 4, [
    [<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, null],
    [<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("primordial_stonebrick_stairs", <gct_additions:primordial_stonebrick_stairs> * 8, [
    [<gct_additions:primordial_stonebrick>, null, null],
    [<gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>, null],
    [<gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>]
]);
RecipeUtil.addShaped("primordial_stonebrick_slab", <gct_additions:primordial_stonebrick_slab> * 6, [
    [null, null, null],
    [<gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>],
    [null, null, null]
]);
RecipeUtil.addShaped("primordial_stonebrick_wall", <gct_additions:primordial_stonebrick_wall> * 6, [
    [null, null, null],
    [<gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>],
    [<gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>, <gct_additions:primordial_stonebrick>]
]);
RecipeUtil.addShaped("link_card", <whimcraft:link_card>, [
    [null, <crazyae:material:35>, null],
    [<crazyae:material:35>, <additions:wireless_processor>, <crazyae:material:35>],
    [null, <crazyae:material:35>, null]
]);
RecipeUtil.addShaped("ancient_collection", <additions:ancient_collection>, [
    [<additions:ancient_tome>, <additions:ancient_tome>, <additions:ancient_tome>],
    [<additions:ancient_tome>, <additions:ancient_tome>, <additions:ancient_tome>],
    [<additions:ancient_tome>, <additions:ancient_tome>, <additions:ancient_tome>]
]);
RecipeUtil.addShaped("primordial_stone_slab", <gct_additions:primordial_stone_slab> * 6, [
    [null, null, null],
    [<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>],
    [null, null, null]
]);
RecipeUtil.addShaped("primordial_stone_stairs", <gct_additions:primordial_stone_stairs> * 8, [
    [<gct_additions:primordial_stone>, null, null],
    [<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, null],
    [<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>]
]);
RecipeUtil.addShaped("summoning_crystal_lightning", <iceandfire:summoning_crystal_lightning>, [
    [<iceandfire:lightning_dragon_blood>, <ore:enderpearl>, null],
    [<ore:gemDiamond>, <ore:gemAmethyst>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("command_dismantler", <gct_additions:command_dismantler>, [
    [null, <ore:gemDiamond>, <ore:ingotEverite>],
    [null, <tconstruct:stone_stick>, <ore:gemDiamond>],
    [<tconstruct:stone_stick>, null, null]
]);
RecipeUtil.addShaped("nether_eye", <elementalend:nether_eye>, [
    [<divinerpg:purple_blaze>, <ore:gemCincinnasite>, <divinerpg:purple_blaze>],
    [<ore:gemRime>, <minecraft:ender_eye>, <ore:gemRime>],
    [<divinerpg:purple_blaze>, <ore:dustNetherite>, <divinerpg:purple_blaze>]
]);
RecipeUtil.addShaped("mixed_dragonbone_block", <additions:dragonbone_block_mixed>, [
    [<ore:boneDragonFire>, <ore:boneDragonFire>, <ore:boneDragonFire>],
    [<ore:boneDragonIce>, <ore:boneDragonIce>, <ore:boneDragonIce>],
    [<ore:boneDragonLightning>, <ore:boneDragonLightning>, <ore:boneDragonLightning>]
]);
RecipeUtil.addShaped("super_factory_manager", <superfactorymanager:manager>, [
    [<ore:ingotDurasteel>, <ore:ingotDurasteel>, <ore:ingotDurasteel>],
    [<ore:ingotDurasteel>, <ore:blockRedstone>, <ore:ingotDurasteel>],
    [<ore:stone>, <minecraft:piston>, <ore:stone>]
]);
RecipeUtil.addShaped("vis_provider_input", <modularmachineryaddons:blockvisproviderinput>, [
    [<ore:ingotModularium>, <thaumicwonders:vis_capacitor>, <ore:ingotModularium>],
    [<ore:ingotPrimordial>, <modularmachinery:blockcasing>, <ore:ingotPrimordial>], 
    [<ore:ingotModularium>, <ore:ingotPrimordial>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("vis_provider_output", <modularmachineryaddons:blockvisprovideroutput>, [
    [<ore:ingotModularium>, <thaumcraft:arcane_workbench_charger>, <ore:ingotModularium>],
    [<ore:ingotPrimordial>, <modularmachinery:blockcasing>, <ore:ingotPrimordial>], 
    [<ore:ingotModularium>, <ore:ingotPrimordial>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("aether_eye", <elementalend:aether_eye>, [
    [null, <aether_legacy:golden_amber>, null],
    [<additions:asgardium_ingot>, <minecraft:ender_eye>, <additions:sun_crystal>],
    [null, <lost_aether:platinum_key>, null]
]);
RecipeUtil.addShaped("chemical_x", <mutantbeasts:chemical_x>, [
	[<minecraft:dragon_breath>, <enderio:block_enderman_skull:2>, <minecraft:dragon_breath>], 
	[<ore:skullSkeleton>, <minecraft:brewing_stand>, <ore:skullZombie>], 
	[<ore:ingotSoularium>, <minecraft:splash_potion>.withTag({Potion: "minecraft:water"}), <ore:ingotSoularium>]
]);
RecipeUtil.addShaped("wolf_egg",<minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:wolf"}}) , [
   [null, <minecraft:bone>, null],
   [<minecraft:bone>, <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "spiritus"}]}), <minecraft:bone>],
   [null, <minecraft:bone>, null]
]);
RecipeUtil.addShaped("chicken_egg",<minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:chicken"}}) , [
   [null, <minecraft:feather>, null],
   [<minecraft:feather>, <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "spiritus"}]}), <minecraft:feather>],
   [null, <minecraft:feather>, null]
]);
RecipeUtil.addShaped("sheep_egg",<minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:sheep"}}) , [
   [null, <minecraft:wool>, null],
   [<minecraft:wool>, <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "spiritus"}]}), <minecraft:wool>],
   [null, <minecraft:wool>, null]
]);
RecipeUtil.addShaped("pig_egg",<minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:pig"}}) , [
   [null, <minecraft:porkchop>, null],
   [<minecraft:porkchop>, <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "spiritus"}]}), <minecraft:porkchop>],
   [null, <minecraft:porkchop>, null]
]);
RecipeUtil.addShaped("cow_egg",<minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:cow"}}) , [
   [null, <minecraft:leather>, null],
   [<minecraft:leather>, <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "spiritus"}]}), <minecraft:leather>],
   [null, <minecraft:leather>, null]
]);
RecipeUtil.addShaped("malevolent_fruit", <contenttweaker:malevolent_fruit>, [
    [null, <ore:ingotMalevolencite>, null],
    [<ore:ingotMalevolencite>, <minecraft:golden_apple:1>, <ore:ingotMalevolencite>],
    [null, <ore:ingotMalevolencite>, null]
]);
RecipeUtil.addShaped("parallel_controller", <modularmachinery:blockparallelcontroller>, [
    [<ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>],
    [<ore:circuitBasic>, <modularmachinery:blockcontroller>, <ore:circuitBasic>], 
    [<ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("parallel_controller_5", <modularmachinery:blockparallelcontroller:5>, [
    [<modularmachinery:blockparallelcontroller>, <ore:ingotStainlessSteel>, <modularmachinery:blockparallelcontroller>],
    [<ore:ingotStainlessSteel>, <modularmachinery:blockcontroller>, <ore:ingotStainlessSteel>], 
    [<ore:blockModularium>, <ore:ingotStainlessSteel>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("parallel_controller_1", <modularmachinery:blockparallelcontroller:1>, [
    [<modularmachinery:blockparallelcontroller:5>, <ore:ingotDurasteel>, <modularmachinery:blockparallelcontroller:5>],
    [<ore:ingotDurasteel>, <modularmachinery:blockcontroller>, <ore:ingotDurasteel>], 
    [<ore:blockModularium>, <ore:ingotDurasteel>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("parallel_controller_6", <modularmachinery:blockparallelcontroller:6>, [
    [<modularmachinery:blockparallelcontroller:1>, <ore:ingotAeonsteel>, <modularmachinery:blockparallelcontroller:1>],
    [<ore:ingotAeonsteel>, <modularmachinery:blockcontroller>, <ore:ingotAeonsteel>], 
    [<ore:blockModularium>, <ore:ingotAeonsteel>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("blackhole_capacitor", <ometweaks:blackhole_capacitor>, [
    [null, <ore:ingotBlackholeAlloy>, null],
    [<enderio:item_capacitor_stellar>, <ore:ingotEnderite>, <enderio:item_capacitor_stellar>],
    [null, <ore:ingotBlackholeAlloy>, null]
]);
RecipeUtil.addShaped("creative_capacitor", <ometweaks:creative_capacitor>, [
    [null, <ore:ingotCreativeAlloy>, null],
    [<ometweaks:blackhole_capacitor>, <ore:ingotEndestSteel>, <ometweaks:blackhole_capacitor>],
    [null, <ore:ingotCreativeAlloy>, null]
]);
RecipeUtil.addShaped("twilit_capacitor", <ometweaks:twilit_capacitor>, [
    [null, <ore:ingotTwilitAlloy>, null],
    [<enderio:item_capacitor_stellar>, <ore:ingotApocalypsium>, <enderio:item_capacitor_stellar>],
    [null, <ore:ingotTwilitAlloy>, null]
]);
RecipeUtil.addShaped("clock_capacitor", <ometweaks:clock_capacitor>, [
    [null, <ore:ingotClockAlloy>, null],
    [<enderio:item_capacitor_melodic>, <ore:ingotEden>, <enderio:item_capacitor_melodic>],
    [null, <ore:ingotClockAlloy>, null]
]);
RecipeUtil.addShaped("curse_capacitor", <ometweaks:curse_capacitor>, [
    [null, <ore:ingotCurseAlloy>, null],
    [<ometweaks:blackhole_capacitor>, <ore:ingotBlackiron>, <ometweaks:blackhole_capacitor>],
    [null, <ore:ingotCurseAlloy>, null]
]);
RecipeUtil.addShaped("killer_capacitor", <ometweaks:killer_capacitor>, [
    [null, <ore:ingotKillerAlloy>, null],
    [<ometweaks:twilit_capacitor>, <ore:ingotCrimsonite>, <ometweaks:twilit_capacitor>],
    [null, <ore:ingotKillerAlloy>, null]
]);
RecipeUtil.addShaped("mist_capacitor", <ometweaks:mist_capacitor>, [
    [null, <ore:ingotMistAlloy>, null],
    [<enderio:item_capacitor_melodic>, <ore:ingotViolium>, <enderio:item_capacitor_melodic>],
    [null, <ore:ingotMistAlloy>, null]
]);
RecipeUtil.addShaped("sharpen_capacitor", <ometweaks:sharpen_capacitor>, [
    [null, <ore:ingotSharpenAlloy>, null],
    [<enderio:item_capacitor_stellar> | <ometweaks:mist_capacitor>, <ore:ingotChromasteel>, <enderio:item_capacitor_stellar> | <ometweaks:mist_capacitor>],
    [null, <ore:ingotSharpenAlloy>, null]
]);
RecipeUtil.addShaped("boundless_capacitor", <ometweaks:boundless_capacitor>, [
    [null, <ore:ingotBoundlessAlloy>, null],
    [<ometweaks:blackhole_capacitor>, <ore:ingotAetherite>, <ometweaks:blackhole_capacitor>],
    [null, <ore:ingotBoundlessAlloy>, null]
]);
RecipeUtil.addShaped("slime_block", <minecraft:slime>, [
    [<minecraft:slime_ball>, <minecraft:slime_ball>, <minecraft:slime_ball>],
    [<minecraft:slime_ball>, <minecraft:slime_ball>, <minecraft:slime_ball>],
    [<minecraft:slime_ball>, <minecraft:slime_ball>, <minecraft:slime_ball>]
]);
RecipeUtil.addShaped("crimson_token_copy", <additions:crimson_token>, [
    [<ore:ingotSpironium>, <ore:ingotSpironium>, <ore:ingotSpironium>],
    [<ore:ingotSpironium>, <additions:crimson_token>.reuse(), <ore:ingotSpironium>],
    [<ore:ingotSpironium>, <ore:ingotSpironium>, <ore:ingotSpironium>]
]);
RecipeUtil.addShaped("dimension_teleporter", <contenttweaker:dim_item>, [
    [<ore:ingotIron>, <ore:ingotIron>, <ore:ingotIron>],
    [<ore:ingotIron>, <ore:shardSpace>, <ore:ingotIron>],
    [<ore:ingotIron>, <ore:ingotIron>, <ore:ingotIron>]
]);
RecipeUtil.addShaped("nebu_torch", <atum:pharaoh_torch>, [
    [null, <additions:nebu_block>, null],
    [null, <minecraft:torch>, null],
    [null, <additions:nebu_block>, null]
]);
RecipeUtil.addShaped("black_quartz_essence", <actuallyadditions:item_misc:5> * 6, [
    [<mysticalagriculture:black_quartz_essence>, <mysticalagriculture:black_quartz_essence>, <mysticalagriculture:black_quartz_essence>],
    [<mysticalagriculture:black_quartz_essence>, null, <mysticalagriculture:black_quartz_essence>],
    [<mysticalagriculture:black_quartz_essence>, <mysticalagriculture:black_quartz_essence>, <mysticalagriculture:black_quartz_essence>]
]);
RecipeUtil.addShaped("seed_tier_7", <additions:seed_tier_7>, [
    [null, <ore:essenceExtremium>, null],
    [<ore:essenceExtremium>, <mysticalagradditions:insanium:1>, <ore:essenceExtremium>],
    [null, <ore:essenceExtremium>, null]
]);
RecipeUtil.addShaped("seed_tier_8", <additions:seed_tier_8>, [
    [null, <ore:essenceGodlikeum>, null],
    [<ore:essenceGodlikeum>, <additions:seed_tier_7>, <ore:essenceGodlikeum>],
    [null, <ore:essenceGodlikeum>, null]
]);
RecipeUtil.addShaped("seed_tier_9", <additions:seed_tier_9>, [
    [null, <ore:essenceNonenium>, null],
    [<ore:essenceNonenium>, <additions:seed_tier_8>, <ore:essenceNonenium>],
    [null, <ore:essenceNonenium>, null]
]);
RecipeUtil.addShaped("upgrade_cast_1", <tinkertoolcasts:upgrade_advanced>, [
    [null, <ore:ingotIridium>, null],
    [<ore:ingotIridium>, <ore:blockGlass>, <ore:ingotIridium>],
    [null, <ore:ingotIridium>, null]
]);
RecipeUtil.addShaped("upgrade_cast_2", <tinkertoolcasts:upgrade_reinforced>, [
    [null, <ore:ingotElectronium>, null],
    [<ore:ingotElectronium>, <tinkertoolcasts:upgrade_advanced>, <ore:ingotElectronium>],
    [null, <ore:ingotElectronium>, null]
]);
RecipeUtil.addShaped("upgrade_cast_3", <tinkertoolcasts:upgrade_iridium>, [
    [null, <ore:ingotAdamantium>, null],
    [<ore:ingotAdamantium>, <tinkertoolcasts:upgrade_reinforced>, <ore:ingotAdamantium>],
    [null, <ore:ingotAdamantium>, null]
]);
RecipeUtil.addShaped("upgrade_cast_4", <tinkertoolcasts:upgrade_ultimate>, [
    [null, <ore:ingotOverlaite>, null],
    [<ore:ingotOverlaite>, <tinkertoolcasts:upgrade_iridium>, <ore:ingotOverlaite>],
    [null, <ore:ingotOverlaite>, null]
]);
RecipeUtil.addShaped("ultimate_farm", <tinymobfarm:ultimate_farm>, [
    [<ore:dragonEgg>, <draconicevolution:draconium_ingot> | <tiths:ingot_witherium>, <ore:dragonEgg>],
    [<tinymobfarm:inferno_farm>, <additions:creative_shard>, <tinymobfarm:inferno_farm>],
    [<ore:dragonEgg>, <draconicevolution:draconium_ingot> | <tiths:ingot_witherium>, <ore:dragonEgg>]
]);
RecipeUtil.addShaped("charge_sodium", <moretcon:explosive_charge>.withTag({Material: "sodium"}), [
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>],
    [<ore:gunpowder>, <ore:blockSodium>, <ore:gunpowder>],
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>]
]);
RecipeUtil.addShaped("charge_potassium", <moretcon:explosive_charge>.withTag({Material: "potassium"}), [
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>],
    [<ore:gunpowder>, <ore:blockPotassium>, <ore:gunpowder>],
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>]
]);
RecipeUtil.addShaped("charge_rubidium", <moretcon:explosive_charge>.withTag({Material: "rubidium"}), [
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>],
    [<ore:gunpowder>, <ore:blockRubidium>, <ore:gunpowder>],
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>]
]);
RecipeUtil.addShaped("charge_caesium", <moretcon:explosive_charge>.withTag({Material: "caesium"}), [
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>],
    [<ore:gunpowder>, <ore:blockCaesium>, <ore:gunpowder>],
    [<minecraft:water_bucket>, <ore:gunpowder>, <minecraft:water_bucket>]
]);
RecipeUtil.addShaped("charge_nitronite", <moretcon:explosive_charge>.withTag({Material: "nitronite"}), [
    [<minecraft:skull:4>, <ore:ingotNitronite>, <minecraft:skull:4>],
    [<ore:ingotNitronite>, <minecraft:tnt>, <ore:ingotNitronite>],
    [<minecraft:skull:4>, <ore:ingotNitronite>, <minecraft:skull:4>]
]);
RecipeUtil.addShaped("moontemplecellkey", <theaurorian:moontemplecellkeyfragment>, [
    [null, <ore:ingotMoonstone>, null],
    [<ore:ingotMoonstone>, <ore:ingotUmbra>, <ore:ingotMoonstone>],
    [<ore:ingotMoonstone>, <theaurorian:moongem>, <ore:ingotMoonstone>]
]);
RecipeUtil.addShaped("damage_viewer", <contenttweaker:bauble_damage_viewer>, [
    [null, null, null],
    [null, <testdummy:dummy>, null],
    [<minecraft:diamond_sword>, <minecraft:bow>, <minecraft:splash_potion>.withTag({Potion: "minecraft:harming"})]
]);
RecipeUtil.addShaped("lamented_eye", <endexpansion:lamented>, [
    [null, <ore:blockAmethyst>, null],
    [<ore:blockAmethyst>, <endexpansion:lamented>.giveBack(<endexpansion:lamented>), <ore:blockAmethyst>],
    [null, <ore:ingotFinallium>, null]
]);
RecipeUtil.addShaped("sink_sodium", <nuclearcraft:solid_fission_sink_sodium>, [
    [null, <ore:ingotSodium>, null],
    [<ore:ingotSodium>, <nuclearcraft:part:14>, <ore:ingotSodium>],
    [null, <ore:ingotSodium>, null]
]);
RecipeUtil.addShaped("sink_potassium", <nuclearcraft:solid_fission_sink_potassium>, [
    [null, <ore:ingotPotassium>, null],
    [<ore:ingotPotassium>, <nuclearcraft:part:14>, <ore:ingotPotassium>],
    [null, <ore:ingotPotassium>, null]
]);
RecipeUtil.addShaped("sink_rubidium", <nuclearcraft:solid_fission_sink_rubidium>, [
    [null, <ore:ingotRubidium>, null],
    [<ore:ingotRubidium>, <nuclearcraft:part:14>, <ore:ingotRubidium>],
    [null, <ore:ingotRubidium>, null]
]);
RecipeUtil.addShaped("sink_caesium", <nuclearcraft:solid_fission_sink_cesium>, [
    [null, <ore:ingotCaesium>, null],
    [<ore:ingotCaesium>, <nuclearcraft:part:14>, <ore:ingotCaesium>],
    [null, <ore:ingotCaesium>, null]
]);
RecipeUtil.addShaped("sink_everite", <nuclearcraft:solid_fission_sink_everite>, [
    [null, <ore:ingotEverite>, null],
    [<ore:ingotEverite>, <nuclearcraft:part:14>, <ore:ingotEverite>],
    [null, <ore:ingotEverite>, null]
]);
RecipeUtil.addShaped("sink_swinium", <nuclearcraft:solid_fission_sink_swinium>, [
    [null, <ore:ingotSwinium>, null],
    [<ore:ingotSwinium>, <nuclearcraft:part:14>, <ore:ingotSwinium>],
    [null, <ore:ingotSwinium>, null]
]);
RecipeUtil.addShaped("sink_durasteel", <nuclearcraft:solid_fission_sink_durasteel>, [
    [null, <ore:ingotDurasteel>, null],
    [<ore:ingotDurasteel>, <nuclearcraft:part:14>, <ore:ingotDurasteel>],
    [null, <ore:ingotDurasteel>, null]
]);
RecipeUtil.addShaped("sink_aeonsteel", <nuclearcraft:solid_fission_sink_aeonsteel>, [
    [null, <ore:ingotAeonsteel>, null],
    [<ore:ingotAeonsteel>, <nuclearcraft:part:14>, <ore:ingotAeonsteel>],
    [null, <ore:ingotAeonsteel>, null]
]);
RecipeUtil.addShaped("sink_chromasteel", <nuclearcraft:solid_fission_sink_chromasteel>, [
    [null, <ore:ingotChromasteel>, null],
    [<ore:ingotChromasteel>, <nuclearcraft:part:14>, <ore:ingotChromasteel>],
    [null, <ore:ingotChromasteel>, null]
]);
RecipeUtil.addShaped("sink_cosmilite", <nuclearcraft:solid_fission_sink_cosmilite>, [
    [null, <ore:ingotCosmilite>, null],
    [<ore:ingotCosmilite>, <nuclearcraft:part:14>, <ore:ingotCosmilite>],
    [null, <ore:ingotCosmilite>, null]
]);
RecipeUtil.addShaped("sink_finallium", <nuclearcraft:solid_fission_sink_finallium>, [
    [null, <ore:ingotFinallium>, null],
    [<ore:ingotFinallium>, <nuclearcraft:part:14>, <ore:ingotFinallium>],
    [null, <ore:ingotFinallium>, null]
]);
RecipeUtil.addShaped("sink_neutronium", <nuclearcraft:solid_fission_sink_neutronium>, [
    [null, <ore:ingotNeutronium>, null],
    [<ore:ingotNeutronium>, <nuclearcraft:part:14>, <ore:ingotNeutronium>],
    [null, <ore:ingotNeutronium>, null]
]);
RecipeUtil.addShaped("sink_reactor_conductor", <nuclearcraft:solid_fission_sink_reactor_conductor>, [
    [null, <nuclearcraft:fission_conductor>, null],
    [<nuclearcraft:fission_conductor>, <nuclearcraft:part:14>, <nuclearcraft:fission_conductor>],
    [null, <nuclearcraft:fission_conductor>, null]
]);
RecipeUtil.addShaped("sink_manyullyn", <nuclearcraft:solid_fission_sink_manyullyn>, [
    [null, <ore:ingotManyullyn>, null],
    [<ore:ingotManyullyn>, <nuclearcraft:part:14>, <ore:ingotManyullyn>],
    [null, <ore:ingotManyullyn>, null]
]);
RecipeUtil.addShaped("sink_draconium", <nuclearcraft:solid_fission_sink_draconium>, [
    [null, <ore:ingotDraconium>, null],
    [<ore:ingotDraconium>, <nuclearcraft:part:14>, <ore:ingotDraconium>],
    [null, <ore:ingotDraconium>, null]
]);
RecipeUtil.addShaped("sink_osmium", <nuclearcraft:solid_fission_sink_osmium>, [
    [null, <ore:ingotOsmium>, null],
    [<ore:ingotOsmium>, <nuclearcraft:part:14>, <ore:ingotOsmium>],
    [null, <ore:ingotOsmium>, null]
]);
RecipeUtil.addShaped("sink_osgloglas", <nuclearcraft:solid_fission_sink_osgloglas>, [
    [null, <ore:ingotOsgloglas>, null],
    [<ore:ingotOsgloglas>, <nuclearcraft:part:14>, <ore:ingotOsgloglas>],
    [null, <ore:ingotOsgloglas>, null]
]);
RecipeUtil.addShaped("sink_cobalt", <nuclearcraft:solid_fission_sink_cobalt>, [
    [null, <ore:ingotCobalt>, null],
    [<ore:ingotCobalt>, <nuclearcraft:part:14>, <ore:ingotCobalt>],
    [null, <ore:ingotCobalt>, null]
]);
RecipeUtil.addShaped("sink_ardite", <nuclearcraft:solid_fission_sink_ardite>, [
    [null, <ore:ingotArdite>, null],
    [<ore:ingotArdite>, <nuclearcraft:part:14>, <ore:ingotArdite>],
    [null, <ore:ingotArdite>, null]
]);
RecipeUtil.addShaped("sink_flashite", <nuclearcraft:solid_fission_sink_flashite>, [
    [null, <ore:ingotFlashite>, null],
    [<ore:ingotFlashite>, <nuclearcraft:part:14>, <ore:ingotFlashite>],
    [null, <ore:ingotFlashite>, null]
]);
RecipeUtil.addShaped("sink_overlaite", <nuclearcraft:solid_fission_sink_overlaite>, [
    [null, <ore:ingotOverlaite>, null],
    [<ore:ingotOverlaite>, <nuclearcraft:part:14>, <ore:ingotOverlaite>],
    [null, <ore:ingotOverlaite>, null]
]);
RecipeUtil.addShaped("sink_balanced_matrix", <nuclearcraft:solid_fission_sink_balanced_matrix>, [
    [null, <ore:ingotBalancedMatrix>, null],
    [<ore:ingotBalancedMatrix>, <nuclearcraft:part:14>, <ore:ingotBalancedMatrix>],
    [null, <ore:ingotBalancedMatrix>, null]
]);
RecipeUtil.addShaped("mechanical_teraplate", <crazyae:mechanical_teraplate>, [
    [<ore:ingotOrichalcos>, <ore:blockMythsteel>, <ore:ingotOrichalcos>],
    [<crazyae:crafting_accelerator_1024x>, <botania:terraplate>, <crazyae:crafting_accelerator_1024x>],
    [<ore:ingotOrichalcos>, <ore:blockMythsteel>, <ore:ingotOrichalcos>]
]);
RecipeUtil.addShaped("elder_prismarine", <quark:elder_prismarine>, [
    [<additions:time_fragment>, <additions:time_fragment>, <additions:time_fragment>],
    [<additions:time_fragment>, <minecraft:prismarine>, <additions:time_fragment>],
    [<additions:time_fragment>, <additions:time_fragment>, <additions:time_fragment>]
]);
RecipeUtil.addShaped("reversed_elven_passes", <additions:reversed_elven_passes>, [
    [null, <additions:shadowberry>, null],
    [<additions:shadowberry>, <gct_additions:elf_passes>, <additions:shadowberry>],
    [null, <additions:shadowberry>, null]
]);
RecipeUtil.addShaped("extendedcrafting_interface", <extendedcrafting:interface>, [
    [<ore:ingotBlackiron>, <extendedcrafting:material:9>, <ore:ingotBlackiron>],
    [<extendedcrafting:material:15>, <extendedcrafting:frame>, <extendedcrafting:material:15>],
    [<ore:ingotBlackiron>, <extendedcrafting:material:2>, <ore:ingotBlackiron>]
]);
RecipeUtil.addShaped("fun_stone_t1", <functionalstoragelegacy:stone_generation_upgrade_t1>, [
    [<thermalexpansion:machine:15>, <thermalexpansion:machine:15>, <thermalexpansion:machine:15>],
    [<thermalexpansion:machine:15>, <thermalexpansion:machine:15>, <thermalexpansion:machine:15>],
    [<thermalexpansion:machine:15>, <thermalexpansion:machine:15>, <thermalexpansion:machine:15>]
]);
RecipeUtil.addShaped("fun_stone_t2", <functionalstoragelegacy:stone_generation_upgrade_t2>, [
    [<ore:ingotCopper>, <ore:ingotCopper>, <ore:ingotCopper>],
    [<functionalstoragelegacy:stone_generation_upgrade_t1>, <functionalstoragelegacy:stone_generation_upgrade_t1>, <functionalstoragelegacy:stone_generation_upgrade_t1>],
    [<ore:ingotCopper>, <ore:ingotCopper>, <ore:ingotCopper>]
]);
RecipeUtil.addShaped("fun_stone_t3", <functionalstoragelegacy:stone_generation_upgrade_t3>, [
    [<ore:gemDiamond>, <ore:gemDiamond>, <ore:gemDiamond>],
    [<functionalstoragelegacy:stone_generation_upgrade_t2>, <functionalstoragelegacy:stone_generation_upgrade_t2>, <functionalstoragelegacy:stone_generation_upgrade_t2>],
    [<ore:gemDiamond>, <ore:gemDiamond>, <ore:gemDiamond>]
]);
RecipeUtil.addShaped("fun_stone_t4", <functionalstoragelegacy:stone_generation_upgrade_t4>, [
    [<ore:ingotManyullyn>, <ore:ingotManyullyn>, <ore:ingotManyullyn>],
    [<functionalstoragelegacy:stone_generation_upgrade_t3>, <nuclearcraft:cobblestone_generator_compact>, <functionalstoragelegacy:stone_generation_upgrade_t3>],
    [<ore:ingotManyullyn>, <ore:ingotManyullyn>, <ore:ingotManyullyn>]
]);
RecipeUtil.addShaped("fun_universal_t1", <functionalstoragelegacy:universal_item_generation_t1>, [
    [<additions:sand_of_time>, <additions:sand_of_time>, <additions:sand_of_time>],
    [<additions:sand_of_time>, <additions:sand_of_time>, <additions:sand_of_time>],
    [<additions:sand_of_time>, <additions:sand_of_time>, <additions:sand_of_time>]
]);
RecipeUtil.addShaped("fun_universal_t2 ", <functionalstoragelegacy:universal_item_generation_t2>, [
    [<functionalstoragelegacy:universal_item_generation_t1>, <functionalstoragelegacy:universal_item_generation_t1>, <functionalstoragelegacy:universal_item_generation_t1>],
    [<functionalstoragelegacy:universal_item_generation_t1>, <naturesaura:clock_hand>, <functionalstoragelegacy:universal_item_generation_t1>],
    [<functionalstoragelegacy:universal_item_generation_t1>, <functionalstoragelegacy:universal_item_generation_t1>, <functionalstoragelegacy:universal_item_generation_t1>]
]);
RecipeUtil.addShaped("fun_universal_t3", <functionalstoragelegacy:universal_item_generation_t3>, [
    [<functionalstoragelegacy:universal_item_generation_t2>, <functionalstoragelegacy:universal_item_generation_t2>, <functionalstoragelegacy:universal_item_generation_t2>],
    [<functionalstoragelegacy:universal_item_generation_t2>, <naturesaura:clock_hand>, <functionalstoragelegacy:universal_item_generation_t2>],
    [<functionalstoragelegacy:universal_item_generation_t2>, <functionalstoragelegacy:universal_item_generation_t2>, <functionalstoragelegacy:universal_item_generation_t2>]
]);
RecipeUtil.addShaped("fun_universal_t4", <functionalstoragelegacy:universal_item_generation_t4>, [
    [<functionalstoragelegacy:universal_item_generation_t3>, <functionalstoragelegacy:universal_item_generation_t3>, <functionalstoragelegacy:universal_item_generation_t3>],
    [<functionalstoragelegacy:universal_item_generation_t3>, <naturesaura:clock_hand>, <functionalstoragelegacy:universal_item_generation_t3>],
    [<functionalstoragelegacy:universal_item_generation_t3>, <functionalstoragelegacy:universal_item_generation_t3>, <functionalstoragelegacy:universal_item_generation_t3>]
]);
RecipeUtil.addShaped("fun_water_t1", <functionalstoragelegacy:water_generation_upgrade_t1>, [
    [<minecraft:water_bucket>, <minecraft:glass>, <minecraft:water_bucket>],
    [<minecraft:glass>, <functionalstoragelegacy:fluid_1>, <minecraft:glass>],
    [<minecraft:water_bucket>, <minecraft:glass>, <minecraft:water_bucket>]
]);
RecipeUtil.addShaped("fun_water_t2", <functionalstoragelegacy:water_generation_upgrade_t2>, [
    [<ore:ingotCopper>, <ore:ingotCopper>, <ore:ingotCopper>],
    [<functionalstoragelegacy:water_generation_upgrade_t1>, <functionalstoragelegacy:fluid_1>, <functionalstoragelegacy:water_generation_upgrade_t1>],
    [<ore:ingotCopper>, <ore:ingotCopper>, <ore:ingotCopper>]
]);
RecipeUtil.addShaped("fun_water_t3", <functionalstoragelegacy:water_generation_upgrade_t3>, [
    [<ore:gemDiamond>, <ore:gemDiamond>, <ore:gemDiamond>],
    [<functionalstoragelegacy:water_generation_upgrade_t2>, <functionalstoragelegacy:fluid_1>, <functionalstoragelegacy:water_generation_upgrade_t2>],
    [<ore:gemDiamond>, <ore:gemDiamond>, <ore:gemDiamond>]
]);
RecipeUtil.addShaped("fun_water_t4", <functionalstoragelegacy:water_generation_upgrade_t4>, [
    [<ore:ingotManyullyn>, <ore:ingotManyullyn>, <ore:ingotManyullyn>],
    [<functionalstoragelegacy:water_generation_upgrade_t3>, <functionalstoragelegacy:fluid_1>, <functionalstoragelegacy:water_generation_upgrade_t3>],
    [<ore:ingotManyullyn>, <ore:ingotManyullyn>, <ore:ingotManyullyn>]
]);
RecipeUtil.addShaped("spark_elf", <gctcore:alf_spark>, [
    [null, <ore:nuggetTerrasteel>, null],
    [<botania:spark>, <ore:ingotElvenElementium>, <botania:spark>],
    [null, <ore:nuggetTerrasteel>, null]
]);
RecipeUtil.addShaped("spark_gaia", <gctcore:gaia_spark>, [
    [null, <ore:nuggetElfsteel>, null],
    [<gctcore:alf_spark>, <ore:ingotGaia>, <gctcore:alf_spark>],
    [null, <ore:nuggetElfsteel>, null]
]);
RecipeUtil.addShaped("spark_niflheim", <botaniverse:spark_nilfheim>, [
    [null, <ore:nuggetOrichalcos>, null],
    [<gctcore:gaia_spark>, <ore:ingotMythsteel>, <gctcore:gaia_spark>],
    [null, <ore:nuggetOrichalcos>, null]
]);
RecipeUtil.addShaped("spark_jotunheim", <gctcore:joetunheim_spark>, [
    [null, <ore:nuggetBotanical>, null],
    [<botaniverse:spark_nilfheim>, <ore:ingotKianate>, <botaniverse:spark_nilfheim>],
    [null, <ore:nuggetBotanical>, null]
]);
RecipeUtil.addShaped("manapool_myth", <botania:pool:3>, [
    [<botania:shimmerrock>, <botania:shimmerrock>, <botania:shimmerrock>],
    [<botania:shimmerrock>, <botanicadds:pool_dreaming>, <botania:shimmerrock>],
    [<ore:nuggetElfsteel>, <ore:nuggetElfsteel>, <ore:nuggetElfsteel>]
]);
RecipeUtil.addShaped("manapool_niflheim", <botaniverse:morepool>, [
    [<botaniverse:morerock>, <botaniverse:morerock>, <botaniverse:morerock>],
    [<botaniverse:morerock>, <botania:pool:3>, <botaniverse:morerock>],
    [<ore:nuggetOrichalcos>, <ore:nuggetOrichalcos>, <ore:nuggetOrichalcos>]
]);
RecipeUtil.addShaped("manapool_jotunheim", <gctcore:gct_mana_pool>, [
    [<gctcore:gct_mana_rock>, <gctcore:gct_mana_rock>, <gctcore:gct_mana_rock>],
    [<gctcore:gct_mana_rock>, <botaniverse:morepool>, <gctcore:gct_mana_rock>],
    [<ore:nuggetBotanical>, <ore:nuggetBotanical>, <ore:nuggetBotanical>]
]);
RecipeUtil.addShaped("manapool_nidavellir", <gctcore:gct_mana_pool:1>, [
    [<gctcore:gct_mana_rock:1>, <gctcore:gct_mana_rock:1>, <gctcore:gct_mana_rock:1>],
    [<gctcore:gct_mana_rock:1>, <gctcore:gct_mana_pool>, <gctcore:gct_mana_rock:1>],
    [<ore:nuggetBotanicalAwakened>, <ore:nuggetBotanicalAwakened>, <ore:nuggetBotanicalAwakened>]
]);
RecipeUtil.addShaped("manaspreader_jotunheim", <gctcore:gct_mana_spreader>, [
    [<gctcore:gct_mana_wood>, <gctcore:gct_mana_wood>, <gctcore:gct_mana_wood>],
    [<ore:soulBotanical>, <botaniverse:morespreader>, <botania:petalblock:1>],
    [<gctcore:gct_mana_wood>, <gctcore:gct_mana_wood>, <gctcore:gct_mana_wood>]
]);
RecipeUtil.addShaped("manaspreader_nidavellir", <gctcore:gct_mana_spreader:1>, [
    [<gctcore:gct_mana_wood:1>, <gctcore:gct_mana_wood:1>, <gctcore:gct_mana_wood:1>],
    [<ore:soulOriginal>, <gctcore:gct_mana_spreader>, <botania:petalblock:15>],
    [<gctcore:gct_mana_wood:1>, <gctcore:gct_mana_wood:1>, <gctcore:gct_mana_wood:1>]
]);
RecipeUtil.addShaped("fun_netherite_upgrade", <functionalstoragelegacy:netherite_upgrade>, [
    [<ore:chest>, <minecraft:obsidian>, <ore:chest>],
    [<ore:ingotNetherite>, <functionalstoragelegacy:diamond_upgrade>, <ore:ingotNetherite>],
    [<ore:chest>, <minecraft:obsidian>, <ore:chest>]
]);
RecipeUtil.addShaped("casing_upgrade_5", <mmce_complement:blockcasing>, [
    [<ore:blockCosmilite>, <ore:ingotModularium>, <ore:blockCosmilite>],
    [<ore:ingotModularium>, <modularmachinery:blockcasing:5>, <ore:ingotModularium>],
    [<ore:blockCosmilite>, <ore:ingotModularium>, <ore:blockCosmilite>]
]);
RecipeUtil.addShaped("casing_upgrade_6", <mmce_complement:blockcasing:1>, [
    [<ore:blockFinallium>, <ore:ingotModularium>, <ore:blockFinallium>],
    [<ore:ingotModularium>, <mmce_complement:blockcasing>, <ore:ingotModularium>],
    [<ore:blockFinallium>, <ore:ingotModularium>, <ore:blockFinallium>]
]);
RecipeUtil.addShaped("casing_upgrade_7", <mmce_complement:blockcasing:2>, [
    [<ore:blockWavite>, <ore:ingotModularium>, <ore:blockWavite>],
    [<ore:ingotModularium>, <mmce_complement:blockcasing:1>, <ore:ingotModularium>],
    [<ore:blockWavite>, <ore:ingotModularium>, <ore:blockWavite>]
]);
RecipeUtil.addShaped("casing_glass_1", <mmce_complement:machine_glass>, [
    [null, <ore:ingotModularium>, null],
    [<ore:ingotModularium>, <ore:blockGlass>, <ore:ingotModularium>],
    [null, <ore:ingotModularium>, null]
]);
RecipeUtil.addShaped("casing_glass_2", <mmce_complement:machine_glass> * 4, [
    [null, <ore:ingotModularium>, null],
    [<ore:ingotModularium>, <ore:blockGlassHardened>, <ore:ingotModularium>],
    [null, <ore:ingotModularium>, null]
]);
RecipeUtil.addShaped("me_muffler_hatch", <godular_tachinery:me_muffler_hatch>, [
    [<ore:ingotModularium>, <appliedenergistics2:part:56>, <ore:ingotModularium>],
    [<ore:ingotChromasteel>, <godular_tachinery:huge_muffler_hatch>, <ore:ingotChromasteel>],
    [<ore:blockModularium>, <additions:logic_circuit_printed_2>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("huge_muffler_hatch", <godular_tachinery:huge_muffler_hatch>, [
    [<ore:ingotModularium>, <thermaldynamics:duct_32:*>, <ore:ingotModularium>],
    [<ore:ingotAeonsteel>, <godular_tachinery:large_muffler_hatch>, <ore:ingotAeonsteel>],
    [<ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("large_muffler_hatch", <godular_tachinery:large_muffler_hatch>, [
    [<ore:ingotModularium>, <thermaldynamics:duct_32:*>, <ore:ingotModularium>],
    [<ore:ingotDurasteel>, <godular_tachinery:medium_muffler_hatch>, <ore:ingotDurasteel>],
    [<ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("medium_muffler_hatch", <godular_tachinery:medium_muffler_hatch>, [
    [<ore:ingotModularium>, <thermaldynamics:duct_32:*>, <ore:ingotModularium>],
    [<ore:ingotStainlessSteel>, <godular_tachinery:muffler_hatch>, <ore:ingotStainlessSteel>],
    [<ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("small_muffler_hatch", <godular_tachinery:muffler_hatch>, [
    [<ore:ingotModularium>, <thermaldynamics:duct_32:*>, <ore:ingotModularium>],
    [<ore:ingotSteel>, <modularmachinery:blockcasing:4>, <ore:ingotSteel>],
    [<ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("modular_terminal", <modularmachinery_terminal:terminal>, [
    [null, <appliedenergistics2:material:41>, null],
    [null, <modularmachinery:blockcontroller>, null],
    [null, <appliedenergistics2:dense_energy_cell>, null]
]);
RecipeUtil.addShaped("laser_input_hatch", <modularmachineryaddons:blocklaserinput>, [
    [<mekanismgenerators:reactorglass:1>, <ore:blockModularium>, <ore:ingotModularium>],
    [<ore:ingotModularium>, <mekanismmultiblockmachine:laserlenses>, <mekanism:machineblock2:14>],
    [<mekanismgenerators:reactorglass:1>, <ore:blockModularium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("heat_output_hatch", <modularmachineryaddons:blockheatoutput>, [
    [<ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>],
    [<mekanism:transmitter:6>.withTag({tier: 3}).onlyWithTag({tier: 3}), <forge:bucketfilled>.withTag({FluidName: "hecryo_liquid", Amount: 1000}).onlyWithTag({FluidName: "hecryo_liquid", Amount: 1000}), <mekanism:transmitter:6>.withTag({tier: 3}).onlyWithTag({tier: 3})],
    [<ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("heat_input_hatch", <modularmachineryaddons:blockheatinput>, [
    [<ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>],
    [<mekanism:machineblock3:4>, <mekanism:machineblock3:4>, <mekanism:machineblock3:4>],
    [<ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("dragon_breath_input_hatch", <modularmachineryaddons:blockdragonbreathinput>, [
    [<ore:ingotModularium>, <iceandfire:dragonforge_lightning_input>, <ore:ingotModularium>],
    [<iceandfire:dragonforge_fire_input>, <ore:ingotFrostburnMetal>, <iceandfire:dragonforge_ice_input>],
    [<ore:ingotFrostburnMetal>, <ore:blockModularium>, <ore:ingotFrostburnMetal>]
]);
RecipeUtil.addShaped("potential_energy_provider_output_hatch", <modularmachineryaddons:blockpotentialenergyprovideroutput>, [
    [<ore:ingotModularium>, <abyssalcraft:stone:7>, <ore:ingotModularium>],
    [<abyssalcraft:stone:7>, <abyssalcraft:tieredenergycontainer:3>, <abyssalcraft:stone:7>],
    [<ore:ingotModularium>, <abyssalcraft:tieredenergycollector:3>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("potential_energy_provider_input_hatch", <modularmachineryaddons:blockpotentialenergyproviderinput>, [
    [<ore:ingotModularium>, <abyssalcraft:tieredenergycollector:3>, <ore:ingotModularium>],
    [<abyssalcraft:stone:7>, <abyssalcraft:tieredenergycontainer:3>, <abyssalcraft:stone:7>],
    [<ore:ingotModularium>, <abyssalcraft:stone:7>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("order", <whimcraft:order>, [
    [null, <ore:paper>, null],
    [<ore:paper>, <cyclicmagic:carbon_paper>, <ore:paper>],
    [null, <ore:paper>, null]
]);
RecipeUtil.addShaped("mana_eco_le4", <eco_expand:estorage_cell_mana_16m>, [
    [null, <additions:durasteel_ingot>, null],
    [<additions:durasteel_ingot>, <crazyae:material:25>, <additions:durasteel_ingot>],
    [null, <additions:durasteel_ingot>, null]
]);
RecipeUtil.addShaped("mana_eco_le6", <eco_expand:estorage_cell_mana_64m>, [
    [null, <additions:aeonsteel_ingot>, null],
    [<additions:aeonsteel_ingot>, <eco_expand:estorage_cell_mana_16m>, <additions:aeonsteel_ingot>],
    [null, <additions:aeonsteel_ingot>, null]
]);
RecipeUtil.addShaped("mana_eco_le9", <eco_expand:estorage_cell_mana_256m>, [
    [null, <additions:chromasteel_ingot>, null],
    [<additions:chromasteel_ingot>, <eco_expand:estorage_cell_mana_64m>, <additions:chromasteel_ingot>],
    [null, <additions:chromasteel_ingot>, null]
]);
RecipeUtil.addShaped("rf_eco_le4", <eco_expand:estorage_cell_energy_16m>, [
    [null, <additions:durasteel_ingot>, null],
    [<additions:durasteel_ingot>, <crazyae:material:43>, <additions:durasteel_ingot>],
    [null, <additions:durasteel_ingot>, null]
]);
RecipeUtil.addShaped("rf_eco_le6", <eco_expand:estorage_cell_energy_64m>, [
    [null, <additions:aeonsteel_ingot>, null],
    [<additions:aeonsteel_ingot>, <eco_expand:estorage_cell_energy_16m>, <additions:aeonsteel_ingot>],
    [null, <additions:aeonsteel_ingot>, null]
]);
RecipeUtil.addShaped("rf_eco_le9", <eco_expand:estorage_cell_energy_256m>, [
    [null, <additions:chromasteel_ingot>, null],
    [<additions:chromasteel_ingot>, <eco_expand:estorage_cell_energy_64m>, <additions:chromasteel_ingot>],
    [null, <additions:chromasteel_ingot>, null]
]);
RecipeUtil.addShaped("essentia_eco_le4", <eco_expand:estorage_cell_essentia_16m>, [
    [null, <additions:durasteel_ingot>, null],
    [<additions:durasteel_ingot>, <thaumicenergistics:essentia_component_16m>, <additions:durasteel_ingot>],
    [null, <additions:durasteel_ingot>, null]
]);
RecipeUtil.addShaped("essentia_eco_le6", <eco_expand:estorage_cell_essentia_64m>, [
    [null, <additions:aeonsteel_ingot>, null],
    [<additions:aeonsteel_ingot>, <eco_expand:estorage_cell_essentia_16m>, <additions:aeonsteel_ingot>],
    [null, <additions:aeonsteel_ingot>, null]
]);
RecipeUtil.addShaped("essentia_eco_le9", <eco_expand:estorage_cell_essentia_256m>, [
    [null, <additions:chromasteel_ingot>, null],
    [<additions:chromasteel_ingot>, <eco_expand:estorage_cell_essentia_64m>, <additions:chromasteel_ingot>],
    [null, <additions:chromasteel_ingot>, null]
]);
RecipeUtil.addShaped("universal_eco_le6", <eco_expand:estorage_cell_universal_64m>, [
    [<additions:upgrade_cosmilite>, <additions:cosmilite_ingot>, <additions:upgrade_cosmilite>],
    [<additions:cosmilite_ingot>, <eco_expand:estorage_cell_universal_16m>, <additions:cosmilite_ingot>],
    [<additions:upgrade_cosmilite>, <additions:cosmilite_ingot>, <additions:upgrade_cosmilite>]
]);
RecipeUtil.addShaped("universal_eco_le9", <eco_expand:estorage_cell_universal_256m>, [
    [<additions:upgrade_finallium>, <gct_additions:finallium_ingot>, <additions:upgrade_finallium>],
    [<gct_additions:finallium_ingot>, <eco_expand:estorage_cell_universal_64m>, <gct_additions:finallium_ingot>],
    [<additions:upgrade_finallium>, <gct_additions:finallium_ingot>, <additions:upgrade_finallium>]
]);
RecipeUtil.addShaped("universal_eco_le12", <eco_expand:estorage_cell_universal_1024m>, [
    [<additions:upgrade_wavite>, <gct_additions:wavite_ingot>, <additions:upgrade_wavite>],
    [<gct_additions:wavite_ingot>, <eco_expand:estorage_cell_universal_256m>, <gct_additions:wavite_ingot>],
    [<additions:upgrade_wavite>, <gct_additions:wavite_ingot>, <additions:upgrade_wavite>]
]);
RecipeUtil.addShaped("trinity_pit_cf253", <additions:pit_cf253>, [
    [<contenttweaker:californium53>, <contenttweaker:californium53>, <contenttweaker:californium53>],
    [<contenttweaker:californium53>, <trinity:neutron_initiator>, <contenttweaker:californium53>],
    [<contenttweaker:californium53>, <contenttweaker:californium53>, <contenttweaker:californium53>]
]);
RecipeUtil.addShaped("trinity_pit_es254", <additions:pit_es254>, [
    [<contenttweaker:einsteinium54>, <contenttweaker:einsteinium54>, <contenttweaker:einsteinium54>],
    [<contenttweaker:einsteinium54>, <trinity:neutron_initiator>, <contenttweaker:einsteinium54>],
    [<contenttweaker:einsteinium54>, <contenttweaker:einsteinium54>, <contenttweaker:einsteinium54>]
]);
RecipeUtil.addShaped("trinity_pit_cf253_wg", <additions:pit_cf253>, [
    [<contenttweaker:wgcf_253>, <contenttweaker:wgcf_253>, <contenttweaker:wgcf_253>],
    [<contenttweaker:wgcf_253>, <trinity:neutron_initiator>, <contenttweaker:wgcf_253>],
    [<contenttweaker:wgcf_253>, <contenttweaker:wgcf_253>, <contenttweaker:wgcf_253>]
]);
RecipeUtil.addShaped("trinity_pit_es254_wg", <additions:pit_es254>, [
    [<contenttweaker:wge_254>, <contenttweaker:wge_254>, <contenttweaker:wge_254>],
    [<contenttweaker:wge_254>, <trinity:neutron_initiator>, <contenttweaker:wge_254>],
    [<contenttweaker:wge_254>, <contenttweaker:wge_254>, <contenttweaker:wge_254>]
]);
RecipeUtil.addShaped("trinity_core_cf253", <trinity:core_cf253>, [
    [<ore:ingotUranium238>, <ore:ingotUranium238>, <ore:ingotUranium238>],
    [<ore:ingotUranium238>, <additions:pit_cf253>, <ore:ingotUranium238>],
    [<ore:ingotUranium238>, <ore:ingotUranium238>, <ore:ingotUranium238>]
]);
RecipeUtil.addShaped("trinity_core_es254", <trinity:core_es254>, [
    [<ore:ingotUranium238>, <ore:ingotUranium238>, <ore:ingotUranium238>],
    [<ore:ingotUranium238>, <additions:pit_es254>, <ore:ingotUranium238>],
    [<ore:ingotUranium238>, <ore:ingotUranium238>, <ore:ingotUranium238>]
]);
RecipeUtil.addShaped("trinity_salted_core_cf253", <trinity:salted_core_cf253>, [
    [<ore:ingotGold>, <ore:ingotGold>, <ore:ingotGold>],
    [<ore:ingotGold>, <additions:pit_cf253>, <ore:ingotGold>],
    [<ore:ingotGold>, <ore:ingotGold>, <ore:ingotGold>]
]);
RecipeUtil.addShaped("trinity_salted_core_es254", <trinity:salted_core_es254>, [
    [<ore:ingotGold>, <ore:ingotGold>, <ore:ingotGold>],
    [<ore:ingotGold>, <additions:pit_es254>, <ore:ingotGold>],
    [<ore:ingotGold>, <ore:ingotGold>, <ore:ingotGold>]
]);
RecipeUtil.addShaped("boundless_ball", <additions:boundless_alloy_ball> * 24, [
    [null, <ore:ingotBoundlessAlloy>, null],
    [<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>],
    [null, <ore:ingotBoundlessAlloy>, null]
]);
RecipeUtil.addShaped("basic_solar_panel", <crazyae:basic_solar_panel>, [
    [<solarflux:photovoltaic_cell_1>, <solarflux:photovoltaic_cell_1>, <solarflux:photovoltaic_cell_1>],
    [<ore:ingotFluixSteel>, <solarflux:solar_panel_alchemical>, <ore:ingotFluixSteel>],
    [<appliedenergistics2:smooth_sky_stone_block>, <appliedenergistics2:smooth_sky_stone_block>, <appliedenergistics2:smooth_sky_stone_block>]
]);
RecipeUtil.addShaped("modifier_worktable", <tt2:modifier_worktable>, [
    [<ore:blockSeared>, <ore:blockSeared>, <ore:blockSeared>],
    [<minecraft:stone>, <additions:experience_transporter>, <minecraft:stone>],
    [<minecraft:stone>, null, <minecraft:stone>]
]);
RecipeUtil.addShaped("max_storage_upgrade", <functionalstoragelegacy:max_storage_upgrade> * 4, [
    [<functionalstoragelegacy:netherite_upgrade>, <functionalstoragelegacy:diamond_upgrade>, <functionalstoragelegacy:netherite_upgrade>],
    [<additions:creative_shard>, <functionalstoragelegacy:oak_1>, <additions:creative_shard>],
    [<functionalstoragelegacy:netherite_upgrade>, <functionalstoragelegacy:diamond_upgrade>, <functionalstoragelegacy:netherite_upgrade>]
]);
RecipeUtil.addShaped("original_steel_ingot", <additions:original_steel_ingot>, [
    [null, <ore:soulOriginal>, null],
    [<ore:soulOriginal>, <ore:ingotOrichalcos>, <ore:soulOriginal>],
    [null, <ore:soulOriginal>, null]
]);
RecipeUtil.addShaped("maintainance_hatch", <godular_tachinery:maintenance_hatch>, [
    [<ore:ingotModularium>, <tconstruct:pickaxe>.anyDamage(), <ore:ingotModularium>],
    [<tconstruct:shovel>.anyDamage(), <modularmachinery:blockcasing>, <tconstruct:hatchet>.anyDamage()],
    [<ore:ingotModularium>, <tcomplement:chisel>.anyDamage(), <ore:ingotModularium>]
]);
RecipeUtil.addShaped("maintainance_hatch_auto", <godular_tachinery:auto_maintenance_hatch>, [
    [<ore:ingotModularium>, <ore:ingotAeonsteel>, <ore:ingotModularium>],
    [<ore:ingotAeonsteel>, <godular_tachinery:maintenance_hatch>, <ore:ingotAeonsteel>],
    [<ore:ingotModularium>, <ore:ingotAeonsteel>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("basic_miner", <modularmachinery:simple_miner_factory_controller>, [
    [<ore:blockModularium>, <ore:gearDark>, <ore:blockModularium>],
    [<ore:gearDimensionalShard>, <modularmachinery:blockcontroller>, <ore:gearDimensionalShard>],
    [<ore:blockModularium>, <ore:gearDark>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("packaged_speed_card", <packaged_acceleration:speed_card>, [
    [<ore:dustRedstone>, <ore:ingotDraconium>, <ore:dustRedstone>],
    [<ore:ingotVibrantAlloy>, <packagedauto:package_component>, <ore:ingotVibrantAlloy>],
    [<ore:dustRedstone>, <appliedenergistics2:material:28>, <ore:dustRedstone>]
]);
RecipeUtil.addShaped("packaged_energy_card", <packaged_acceleration:energy_card>, [
    [<ore:dustRedstone>, <ore:ingotDraconium>, <ore:dustRedstone>],
    [<ore:ingotEnergeticAlloy>, <packagedauto:package_component>, <ore:ingotEnergeticAlloy>],
    [<ore:dustRedstone>, <appliedenergistics2:material:28>, <ore:dustRedstone>]
]);
RecipeUtil.addShaped("mininglevel_upgrade", <gctcore:mining_level_upgrade>, [
    [null, <ore:circuitAdvanced>, null],
    [<ore:alloyAdvanced>, <minecraft:diamond_pickaxe>, <ore:alloyAdvanced>],
    [null, <ore:circuitAdvanced>, null]
]);
RecipeUtil.addShaped("energy_input_bus", <mmce_complement:me_energy_input_bus>, [
    [<modularmachinery:blockcasing>, <crazyae:part:7>, <modularmachinery:blockcasing>],
    [<crazyae:part:7>, <enderio:block_cap_bank:3>, <crazyae:part:7>],
    [<modularmachinery:blockcasing>, <crazyae:part:7>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("energy_output_bus", <mmce_complement:me_energy_output_bus>, [
    [<modularmachinery:blockcasing>, <crazyae:part:8>, <modularmachinery:blockcasing>],
    [<crazyae:part:8>, <enderio:block_cap_bank:3>, <crazyae:part:8>],
    [<modularmachinery:blockcasing>, <crazyae:part:8>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("mana_input_bus", <mmce_complement:me_mana_input_bus>, [
    [<modularmachinery:blockcasing>, <crazyae:part:4>, <modularmachinery:blockcasing>],
    [<crazyae:part:4>, <extrabotany:manabarrel>, <crazyae:part:4>],
    [<modularmachinery:blockcasing>, <crazyae:part:4>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("mana_output_bus", <mmce_complement:me_mana_output_bus>, [
    [<modularmachinery:blockcasing>, <crazyae:part:5>, <modularmachinery:blockcasing>],
    [<crazyae:part:5>, <extrabotany:manabarrel>, <crazyae:part:5>],
    [<modularmachinery:blockcasing>, <crazyae:part:5>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("flux_network_input_bus", <mmce_complement:flux_input_hatch>, [
    [<modularmachinery:blockcasing>, <fluxnetworks:fluxpoint>, <modularmachinery:blockcasing>],
    [<fluxnetworks:fluxpoint>, <fluxnetworks:fluxblock>, <fluxnetworks:fluxpoint>],
    [<modularmachinery:blockcasing>, <fluxnetworks:fluxpoint>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("flux_network_output_bus", <mmce_complement:flux_output_hatch>, [
    [<modularmachinery:blockcasing>, <fluxnetworks:fluxplug>, <modularmachinery:blockcasing>],
    [<fluxnetworks:fluxplug>, <fluxnetworks:fluxblock>, <fluxnetworks:fluxplug>],
    [<modularmachinery:blockcasing>, <fluxnetworks:fluxplug>, <modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("ae_chisel", <ae_chisel:ae_chisel>, [
    [<appliedenergistics2:material:38>, <chisel:chisel_hitech>, <appliedenergistics2:material:38>],
    [<appliedenergistics2:interface>, <appliedenergistics2:molecular_assembler>, <appliedenergistics2:interface>],
    [<appliedenergistics2:material:58>, <chisel:auto_chisel>, <appliedenergistics2:material:58>]
]);
RecipeUtil.addShaped("extendedcrafting_assembler_mk1", <gctcore:basic_extended_assembler>, [
    [<extendedcrafting:material:14>, <extendedcrafting:table_basic>, <extendedcrafting:material:14>],
    [<extendedcrafting:material:14>, <appliedenergistics2:molecular_assembler>, <extendedcrafting:material:14>],
    [<extendedcrafting:material:14>, <ore:circuitFinal>, <extendedcrafting:material:14>]
]);
RecipeUtil.addShaped("extendedcrafting_assembler_mk2", <gctcore:advanced_extended_assembler>, [
    [<extendedcrafting:material:15>, <extendedcrafting:table_advanced>, <extendedcrafting:material:15>],
    [<extendedcrafting:material:15>, <gctcore:basic_extended_assembler>, <extendedcrafting:material:15>],
    [<extendedcrafting:material:15>, <ore:circuitArcane>, <extendedcrafting:material:15>]
]);
RecipeUtil.addShaped("extendedcrafting_assembler_mk3", <gctcore:elite_extended_assembler>, [
    [<extendedcrafting:material:16>, <extendedcrafting:table_elite>, <extendedcrafting:material:16>],
    [<extendedcrafting:material:16>, <gctcore:advanced_extended_assembler>, <extendedcrafting:material:16>],
    [<extendedcrafting:material:16>, <ore:circuitDreamic>, <extendedcrafting:material:16>]
]);
RecipeUtil.addShaped("extendedcrafting_assembler_mk4", <gctcore:ultimate_extended_assembler>, [
    [<extendedcrafting:material:17>, <extendedcrafting:table_ultimate>, <extendedcrafting:material:17>],
    [<extendedcrafting:material:17>, <gctcore:elite_extended_assembler>, <extendedcrafting:material:17>],
    [<extendedcrafting:material:17>, <ore:circuitFinest>, <extendedcrafting:material:17>]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_tiny", <mmce_complement:quad_fluid_input_hatch_tiny>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_tiny", <mmce_complement:quad_fluid_output_hatch_tiny>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_small", <mmce_complement:quad_fluid_input_hatch_tiny:1>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:1>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_small", <mmce_complement:quad_fluid_output_hatch_tiny:1>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:1>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_medium", <mmce_complement:quad_fluid_input_hatch_tiny:2>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:2>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_medium", <mmce_complement:quad_fluid_output_hatch_tiny:2>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:2>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_enhanced", <mmce_complement:quad_fluid_input_hatch_tiny:3>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:3>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_enhanced", <mmce_complement:quad_fluid_output_hatch_tiny:3>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:3>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_big", <mmce_complement:quad_fluid_input_hatch_tiny:4>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:4>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_big", <mmce_complement:quad_fluid_output_hatch_tiny:4>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:4>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_giant", <mmce_complement:quad_fluid_input_hatch_tiny:5>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:5>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_giant", <mmce_complement:quad_fluid_output_hatch_tiny:5>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:5>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_super", <mmce_complement:quad_fluid_input_hatch_tiny:6>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:6>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_super", <mmce_complement:quad_fluid_output_hatch_tiny:6>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:6>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_input_hatch_vaccum", <mmce_complement:quad_fluid_input_hatch_tiny:7>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidinputhatch:7>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("4x_fluid_output_hatch_vaccum", <mmce_complement:quad_fluid_output_hatch_tiny:7>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <modularmachinery:blockfluidoutputhatch:7>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_input_hatch_medium", <mmce_complement:nine_fluid_input_hatch_normal:2>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_input_hatch_tiny:2>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_output_hatch_medium", <mmce_complement:nine_fluid_output_hatch_normal:2>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_output_hatch_tiny:2>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_input_hatch_enhanced", <mmce_complement:nine_fluid_input_hatch_normal:3>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_input_hatch_tiny:3>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_output_hatch_enhanced", <mmce_complement:nine_fluid_output_hatch_normal:3>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_output_hatch_tiny:3>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_input_hatch_big", <mmce_complement:nine_fluid_input_hatch_normal:4>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_input_hatch_tiny:4>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_output_hatch_big", <mmce_complement:nine_fluid_output_hatch_normal:4>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_output_hatch_tiny:4>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_input_hatch_giant", <mmce_complement:nine_fluid_input_hatch_normal:5>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_input_hatch_tiny:5>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_output_hatch_giant", <mmce_complement:nine_fluid_output_hatch_normal:5>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_output_hatch_tiny:5>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_input_hatch_super", <mmce_complement:nine_fluid_input_hatch_normal:6>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_input_hatch_tiny:6>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_output_hatch_super", <mmce_complement:nine_fluid_output_hatch_normal:6>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_output_hatch_tiny:6>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_input_hatch_vaccum", <mmce_complement:nine_fluid_input_hatch_normal:7>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_input_hatch_tiny:7>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("9x_fluid_output_hatch_vaccum", <mmce_complement:nine_fluid_output_hatch_normal:7>, [
    [null, <ore:plateModularium>, null],
    [<ore:plateModularium>, <mmce_complement:quad_fluid_output_hatch_tiny:7>, <ore:plateModularium>],
    [null, <ore:plateModularium>, null]
]);
RecipeUtil.addShaped("energizer_hatch_tiny", <mmce_complement:liquid_energizer_hatch>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_small", <mmce_complement:liquid_energizer_hatch:1>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:1>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_medium", <mmce_complement:liquid_energizer_hatch:2>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:2>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_enhanced", <mmce_complement:liquid_energizer_hatch:3>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:3>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_big", <mmce_complement:liquid_energizer_hatch:4>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:4>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_giant", <mmce_complement:liquid_energizer_hatch:5>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:5>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_super", <mmce_complement:liquid_energizer_hatch:6>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:6>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("energizer_hatch_vaccum", <mmce_complement:liquid_energizer_hatch:7>, [
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockfluidinputhatch:7>, <modularmachinery:blockcasing:4>],
    [<ore:blockEnergeticSilver>, <modularmachinery:flux_reducer_factory_controller>, <ore:blockEnergeticSilver>],
    [<modularmachinery:blockcasing:4>, <modularmachinery:blockenergyinputhatch:2>, <modularmachinery:blockcasing:4>]
]);
RecipeUtil.addShaped("input_assembly_hatch_medium", <mmce_complement:input_assembly_hatch:1>, [
    [<ore:ingotModularium>, <ore:ingotAeonsteel>, <ore:ingotModularium>],
    [<ore:ingotAeonsteel>, <mmce_complement:input_assembly_hatch>, <ore:ingotAeonsteel>],
    [<ore:ingotModularium>, <ore:ingotAeonsteel>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("input_assembly_hatch_large", <mmce_complement:input_assembly_hatch:2>, [
    [<ore:ingotModularium>, <ore:ingotChromasteel>, <ore:ingotModularium>],
    [<ore:ingotChromasteel>, <mmce_complement:input_assembly_hatch:1>, <ore:ingotChromasteel>],
    [<ore:ingotModularium>, <ore:ingotChromasteel>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("input_assembly_hatch_giant", <mmce_complement:input_assembly_hatch:3>, [
    [<ore:ingotModularium>, <ore:ingotCosmilite>, <ore:ingotModularium>],
    [<ore:ingotCosmilite>, <mmce_complement:input_assembly_hatch:2>, <ore:ingotCosmilite>],
    [<ore:ingotModularium>, <ore:ingotCosmilite>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("input_assembly_hatch_super", <mmce_complement:input_assembly_hatch:4>, [
    [<ore:ingotModularium>, <ore:ingotFinallium>, <ore:ingotModularium>],
    [<ore:ingotFinallium>, <mmce_complement:input_assembly_hatch:3>, <ore:ingotFinallium>],
    [<ore:ingotModularium>, <ore:ingotFinallium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("output_assembly_hatch_medium", <mmce_complement:output_assembly_hatch:1>, [
    [<ore:ingotModularium>, <ore:ingotAeonsteel>, <ore:ingotModularium>],
    [<ore:ingotAeonsteel>, <mmce_complement:output_assembly_hatch>, <ore:ingotAeonsteel>],
    [<ore:ingotModularium>, <ore:ingotAeonsteel>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("output_assembly_hatch_large", <mmce_complement:output_assembly_hatch:2>, [
    [<ore:ingotModularium>, <ore:ingotChromasteel>, <ore:ingotModularium>],
    [<ore:ingotChromasteel>, <mmce_complement:output_assembly_hatch:1>, <ore:ingotChromasteel>],
    [<ore:ingotModularium>, <ore:ingotChromasteel>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("output_assembly_hatch_giant", <mmce_complement:output_assembly_hatch:3>, [
    [<ore:ingotModularium>, <ore:ingotCosmilite>, <ore:ingotModularium>],
    [<ore:ingotCosmilite>, <mmce_complement:output_assembly_hatch:2>, <ore:ingotCosmilite>],
    [<ore:ingotModularium>, <ore:ingotCosmilite>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("output_assembly_hatch_super", <mmce_complement:output_assembly_hatch:4>, [
    [<ore:ingotModularium>, <ore:ingotFinallium>, <ore:ingotModularium>],
    [<ore:ingotFinallium>, <mmce_complement:output_assembly_hatch:3>, <ore:ingotFinallium>],
    [<ore:ingotModularium>, <ore:ingotFinallium>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("filtered_fluid_output_hatch", <mmce_complement:filtered_fluid_output_hatch>, [
    [<ore:ingotModularium>, <compactmachines3:wallbreakable>, <ore:ingotModularium>],
    [<thermaldynamics:filter:3>, <functionalstoragelegacy:fluid_1>, <thermaldynamics:retriever:3>],
    [<ore:ingotModularium>, <compactmachines3:wallbreakable>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("filtered_item_output_hatch", <mmce_complement:filtered_item_output_hatch>, [
    [<ore:ingotModularium>, <compactmachines3:wallbreakable>, <ore:ingotModularium>],
    [<thermaldynamics:filter:3>, <functionalstoragelegacy:oak_1>|<functionalstoragelegacy:spruce_1>|<functionalstoragelegacy:birch_1>|<functionalstoragelegacy:jungle_1>|<functionalstoragelegacy:acacia_1>|<functionalstoragelegacy:dark_oak_1>, <thermaldynamics:retriever:3>],
    [<ore:ingotModularium>, <compactmachines3:wallbreakable>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("energymk2_upgrade", <gctcore:energy_mk2_upgrade>, [
    [null, <ore:blockGlassHardened>, null],
    [<ore:alloyUltimate>, <ore:ingotDurasteel>, <ore:alloyUltimate>],
    [null, <ore:blockGlassHardened>, null]
]);
RecipeUtil.addShaped("trichromadentium_frame", <additions:trichromadentium_frame>, [
    [<ore:ingotTrichromadentium>, null, <ore:ingotTrichromadentium>],
    [null, <ore:gearTrichromadentium>, null],
    [<ore:ingotTrichromadentium>, null, <ore:ingotTrichromadentium>]
]);
RecipeUtil.addShaped("original_steel_frame", <additions:original_steel_frame>, [
    [<ore:ingotOriginalSteel>, null, <ore:ingotOriginalSteel>],
    [null, <ore:gearOriginalSteel>, null],
    [<ore:ingotOriginalSteel>, null, <ore:ingotOriginalSteel>]
]);
RecipeUtil.addShaped("mmce_builder_tool", <mmce_advanced_builder_tool:advanced_builder_tool>.withTag({mmce_abt_dynamic_length: 1}), [
    [<ore:gemQuartz>, <ore:ingotModularium>, <ore:gemQuartz>],
    [<appliedenergistics2:material:23>, <modularmachinery:blockcontroller>, <appliedenergistics2:material:24>],
    [<ore:gemQuartz>, <ore:ingotModularium>, <ore:gemQuartz>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_1k", <botania_applie:mana_storage_component_1k>, [
    [<ore:nuggetMythsteel>, <ore:elvenPixieDust>, <ore:nuggetMythsteel>],
    [<ore:elvenPixieDust>, <crazyae:material:18>, <ore:elvenPixieDust>],
    [<ore:nuggetMythsteel>, <ore:elvenPixieDust>, <ore:nuggetMythsteel>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_4k", <botania_applie:mana_storage_component_4k>, [
    [<ore:dustManaLapis>, <ore:ingotElvenElementium>, <ore:dustManaLapis>],
    [<botania_applie:mana_storage_component_1k>, <botania:elfglass>, <botania_applie:mana_storage_component_1k>],
    [<ore:dustManaLapis>, <botania_applie:mana_storage_component_1k>, <ore:dustManaLapis>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_16k", <botania_applie:mana_storage_component_16k>, [
    [<ore:dustManaLapis>, <ore:ingotElvenElementium>, <ore:dustManaLapis>],
    [<botania_applie:mana_storage_component_4k>, <botania:elfglass>, <botania_applie:mana_storage_component_4k>],
    [<ore:dustManaLapis>, <botania_applie:mana_storage_component_4k>, <ore:dustManaLapis>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_64k", <botania_applie:mana_storage_component_64k>, [
    [<ore:dustManaLapis>, <ore:ingotElvenElementium>, <ore:dustManaLapis>],
    [<botania_applie:mana_storage_component_16k>, <botania:elfglass>, <botania_applie:mana_storage_component_16k>],
    [<ore:dustManaLapis>, <botania_applie:mana_storage_component_16k>, <ore:dustManaLapis>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_256k", <botania_applie:mana_storage_component_256k>, [
    [<ore:dustFirestoneMana>, <ore:ingotGaiasteel>, <ore:dustFirestoneMana>],
    [<botania_applie:mana_storage_component_64k>, <botania:elfglass>, <botania_applie:mana_storage_component_64k>],
    [<ore:dustFirestoneMana>, <botania_applie:mana_storage_component_64k>, <ore:dustFirestoneMana>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_1m", <botania_applie:mana_storage_component_1m>, [
    [<ore:dustFirestoneMana>, <ore:ingotGaiasteel>, <ore:dustFirestoneMana>],
    [<botania_applie:mana_storage_component_256k>, <botania:elfglass>, <botania_applie:mana_storage_component_256k>],
    [<ore:dustFirestoneMana>, <botania_applie:mana_storage_component_256k>, <ore:dustFirestoneMana>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_4m", <botania_applie:mana_storage_component_4m>, [
    [<ore:dustFirestoneMana>, <ore:ingotGaiasteel>, <ore:dustFirestoneMana>],
    [<botania_applie:mana_storage_component_1m>, <botania:elfglass>, <botania_applie:mana_storage_component_1m>],
    [<ore:dustFirestoneMana>, <botania_applie:mana_storage_component_1m>, <ore:dustFirestoneMana>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_16m", <botania_applie:mana_storage_component_16m>, [
    [<ore:dustFirestoneMana>, <ore:ingotGaiasteel>, <ore:dustFirestoneMana>],
    [<botania_applie:mana_storage_component_4m>, <botania:elfglass>, <botania_applie:mana_storage_component_4m>],
    [<ore:dustFirestoneMana>, <botania_applie:mana_storage_component_4m>, <ore:dustFirestoneMana>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_64m", <botania_applie:mana_storage_component_64m>, [
    [<ore:dustGorbite>, <ore:ingotOrichalcos>, <ore:dustGorbite>],
    [<botania_applie:mana_storage_component_16m>, <botania:elfglass>, <botania_applie:mana_storage_component_16m>],
    [<ore:dustGorbite>, <botania_applie:mana_storage_component_16m>, <ore:dustGorbite>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_256m", <botania_applie:mana_storage_component_256m>, [
    [<ore:dustGorbite>, <ore:ingotOrichalcos>, <ore:dustGorbite>],
    [<botania_applie:mana_storage_component_64m>, <botania:elfglass>, <botania_applie:mana_storage_component_64m>],
    [<ore:dustGorbite>, <botania_applie:mana_storage_component_64m>, <ore:dustGorbite>]
]);
RecipeUtil.addShaped("myth_mana_storage_component_1g", <botania_applie:mana_storage_component_1g>, [
    [<ore:dustGorbite>, <ore:ingotOrichalcos>, <ore:dustGorbite>],
    [<botania_applie:mana_storage_component_256m>, <botania:elfglass>, <botania_applie:mana_storage_component_256m>],
    [<ore:dustGorbite>, <botania_applie:mana_storage_component_256m>, <ore:dustGorbite>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_1k", <flux_applied:flux_storage_component_1k>, [
    [<ore:nuggetVibrantAlloy>, <ore:dustGlowingSignalum>, <ore:nuggetVibrantAlloy>],
    [<ore:dustGlowingSignalum>, <crazyae:material:36>, <ore:dustGlowingSignalum>],
    [<ore:nuggetVibrantAlloy>, <ore:dustGlowingSignalum>, <ore:nuggetVibrantAlloy>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_4k", <flux_applied:flux_storage_component_4k>, [
    [<ore:dustGlowingSignalum>, <appliedenergistics2:material:47>, <ore:dustGlowingSignalum>],
    [<flux_applied:flux_storage_component_1k>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_1k>],
    [<ore:dustGlowingSignalum>, <flux_applied:flux_storage_component_1k>, <ore:dustGlowingSignalum>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_16k", <flux_applied:flux_storage_component_16k>, [
    [<ore:dustGlowingSignalum>, <appliedenergistics2:material:47>, <ore:dustGlowingSignalum>],
    [<flux_applied:flux_storage_component_4k>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_4k>],
    [<ore:dustGlowingSignalum>, <flux_applied:flux_storage_component_4k>, <ore:dustGlowingSignalum>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_64k", <flux_applied:flux_storage_component_64k>, [
    [<ore:dustGlowingSignalum>, <appliedenergistics2:material:47>, <ore:dustGlowingSignalum>],
    [<flux_applied:flux_storage_component_16k>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_16k>],
    [<ore:dustGlowingSignalum>, <flux_applied:flux_storage_component_16k>, <ore:dustGlowingSignalum>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_256k", <flux_applied:flux_storage_component_256k>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_64k>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_64k>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_64k>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_1m", <flux_applied:flux_storage_component_1m>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_256k>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_256k>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_256k>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_4m", <flux_applied:flux_storage_component_4m>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_1m>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_1m>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_1m>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_16m", <flux_applied:flux_storage_component_16m>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_4m>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_4m>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_4m>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_64m", <flux_applied:flux_storage_component_64m>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_16m>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_16m>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_16m>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_256m", <flux_applied:flux_storage_component_256m>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_64m>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_64m>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_64m>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("advanced_flux_storage_component_1g", <flux_applied:flux_storage_component_1g>, [
    [<ore:blockFluixRefined>, <appliedenergistics2:material:47>, <ore:blockFluixRefined>],
    [<flux_applied:flux_storage_component_256m>, <ore:blockGlowingSignalum>, <flux_applied:flux_storage_component_256m>],
    [<ore:blockFluixRefined>, <flux_applied:flux_storage_component_256m>, <ore:blockFluixRefined>]
]);
RecipeUtil.addShaped("glowing_niflheim_wood", <botaniverse:morewood:4>, [
    [<botaniverse:morewood>, <ore:dustCerlinite>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("growth_accelerator", <mysticalagriculture:growth_accelerator>, [
    [<ore:blockInsaniumEssence>, <ore:blockSupremiumEssence>, <ore:blockInsaniumEssence>],
    [<ore:blockSupremiumEssence>, <ore:blockDiamond>, <ore:blockSupremiumEssence>],
    [<ore:blockInsaniumEssence>, <ore:blockSupremiumEssence>, <ore:blockInsaniumEssence>]
]);
RecipeUtil.addShaped("time_adjuster", <gctcore:time_adjuster>, [
    [null, null, null],
    [null, <contenttweaker:dim_item>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("aurora_block_inf_cell", <extendedae:infinity_cell>.withTag({r: {Req: 0 as long, Cnt: 1 as long, Damage: 0 as short, Count: 1, id: "twilightforest:aurora_block", Craft: 0 as byte}, t: "i"}), [
    [<ore:ingotAurorianite>, <additions:aurora_heart>, <ore:ingotAurorianite>],
    [<ore:ingotAurorianSteel>, <appliedenergistics2:material:39>, <ore:ingotAurorianSteel>],
    [<ore:ingotAurorianite>, <additions:aurora_heart>, <ore:ingotAurorianite>]
]);
RecipeUtil.addShaped("polarisite_brick", <gct_additions:polarisite_brick> * 4, [
    [<gct_additions:polarisite>, <gct_additions:polarisite>, null],
    [<gct_additions:polarisite>, <gct_additions:polarisite>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("polarisite_slab", <gct_additions:polarisite_slab> * 6, [
    [null, null, null],
    [<gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>],
    [null, null, null]
]);
RecipeUtil.addShaped("polarisite_stair", <gct_additions:polarisite_stair> * 6, [
    [<gct_additions:polarisite_brick>, null, null],
    [<gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>, null],
    [<gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>]
]);
RecipeUtil.addShaped("polarisite_wall", <gct_additions:polarisite_wall> * 6, [
    [null, null, null],
    [<gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>],
    [<gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>, <gct_additions:polarisite_brick>]
]);
RecipeUtil.addShaped("polarisite_dark_brick", <gct_additions:polarisite_dark_brick> * 4, [
    [<gct_additions:polarisite_dark>, <gct_additions:polarisite_dark>, null],
    [<gct_additions:polarisite_dark>, <gct_additions:polarisite_dark>, null],
    [null, null, null]
]);
RecipeUtil.addShaped("polarisite_dark_slab", <gct_additions:polarisite_dark_slab> * 6, [
    [null, null, null],
    [<gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>],
    [null, null, null]
]);
RecipeUtil.addShaped("polarisite_dark_stair", <gct_additions:polarisite_dark_stair> * 6, [
    [<gct_additions:polarisite_dark_brick>, null, null],
    [<gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>, null],
    [<gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>]
]);
RecipeUtil.addShaped("polarisite_dark_wall", <gct_additions:polarisite_dark_wall> * 6, [
    [null, null, null],
    [<gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>],
    [<gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>, <gct_additions:polarisite_dark_brick>]
]);
RecipeUtil.addShaped("redstone_control_hatch", <mmce_complement:redstone_control_hatch>, [
    [<ore:ingotModularium>, <minecraft:repeater>, <ore:ingotModularium>],
    [<ore:dustRedstone>, <minecraft:lever>, <ore:dustRedstone>],
    [<ore:ingotModularium>, <minecraft:comparator>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("environment_hatch", <gugu-utils:environmenthatch>,[
    [<modularmachinery:blockcasing>,<appliedenergistics2:material:9>,<modularmachinery:blockcasing>],
    [<appliedenergistics2:material:9>,<modularmachinery:blockcontroller>,<appliedenergistics2:material:9>],
    [<modularmachinery:blockcasing>,<appliedenergistics2:material:9>,<modularmachinery:blockcasing>]
]);
RecipeUtil.addShaped("formidibomb", <witherstormmod:formidibomb>, [
    [<ore:blockSupremium>, <ore:coreEpic>, <ore:blockSupremium>],
    [<ore:metalChaotic>, <witherstormmod:super_tnt>, <ore:metalChaotic>],
    [<ore:blockSupremium>, <ore:coreEpic>, <ore:blockSupremium>]
]);
RecipeUtil.addShaped("redstone_signal_output_hatch", <mmce_complement:redstone_signal_output_hatch>, [
    [null, <minecraft:comparator>, null],
    [<jaopca:gear.redstone_alloy>, <modularmachinery:blockcasing>, <jaopca:gear.redstone_alloy>],
    [null, <minecraft:repeater>, null]
]);
RecipeUtil.addShaped("redstone_signal_input_hatch", <mmce_complement:redstone_signal_input_hatch>, [
    [null, <minecraft:repeater>, null],
    [<jaopca:gear.redstone_alloy>, <modularmachinery:blockcasing>, <jaopca:gear.redstone_alloy>],
    [null, <minecraft:comparator>, null]
]);
RecipeUtil.addShaped("me_connection_share_hatch", <mmce_complement:me_connection_share_hatch>, [
    [<ore:blockModularium>, <ore:gearEndestSteel>, <ore:blockModularium>],
    [<ore:gearEndestSteel>, <ymadditions:network_hub>, <ore:gearEndestSteel>],
    [<ore:blockModularium>, <ore:gearEndestSteel>, <ore:blockModularium>]
]);
RecipeUtil.addShaped("jotunheim_glowing_wood", <gctcore:gct_mana_wood:3>, [
    [<gctcore:gct_mana_wood>, <ore:dustHighfield>, null],
    [null, null, null],
    [null, null, null]
]);
RecipeUtil.addShaped("season_detector_hatch", <mmce_complement:season_detector_hatch>, [
    [<ore:ingotModularium>, <sereneseasons:season_sensor_spring>, <ore:ingotModularium>],
    [<sereneseasons:season_sensor_spring>, <modularmachinery:blockcasing>, <sereneseasons:season_sensor_spring>],
    [<ore:ingotModularium>, <sereneseasons:season_sensor_spring>, <ore:ingotModularium>]
]);
RecipeUtil.addShaped("structure_compass_vethea", <structurecompasslegacy:structure_compass>, [
    [<divinerpg:dark_dream_bricks>, <ore:ingotBronze>, <divinerpg:dark_dream_bricks>],
    [<ore:ingotBronze>, <divinerpg:firelight>, <ore:ingotBronze>],
    [<divinerpg:dark_dream_bricks>, <ore:ingotBronze>, <divinerpg:dark_dream_bricks>]
]);
RecipeUtil.addShaped("miner_range_upgrade", <gctcore:miner_range_upgrade>, [
    [null, <ore:blockGlass>, null],
    [<mekanism:hdpe_sheet>, <additions:arcane_control_circuit>, <mekanism:hdpe_sheet>],
    [null, <ore:blockGlass>, null]
]);
RecipeUtil.addShaped("void_hook", <gctcore:void_hook>, [
    [<ore:ingotVoid>, <ore:rodBninz>, <extrautils2:angelblock>],
    [null, <hooked:hook:4>.withTag({}), <ore:rodBninz>],
    [<ore:ingotVoidEssence>, null, <ore:ingotVoid>]
]);
RecipeUtil.addShaped("alloy_controller_tc", <gctcore:alloy_controller>, [
    [<ore:blockSeared>, <ore:blockRedstone>, <ore:blockSeared>],
    [<ore:blockRedstone>, <actuallyadditions:item_filter>, <ore:blockRedstone>],
    [<ore:blockSeared>, <ore:blockRedstone>, <ore:blockSeared>]
]);
RecipeUtil.addShaped("alloy_blocker_tc", <gctcore:alloy_blocker>, [
    [<ore:blockSeared>, <ore:blockSteel>, <ore:blockSeared>],
    [<ore:blockRedstone>, <enderio:block_industrial_insulation>, <ore:blockRedstone>],
    [<ore:blockSeared>, <ore:blockSteel>, <ore:blockSeared>]
]);
RecipeUtil.addShaped("exp_generator", <modularmachinery:exp_power_generator_factory_controller>, [
    [<ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>],
    [<ore:gearExperience>, <modularmachinery:blockcontroller>, <ore:gearExperience>],
    [<ore:ingotElementium>, <appliedenergistics2:material:38>, <ore:ingotElementium>]
]);
RecipeUtil.addShaped("mek_arcane_tier_installer", <mekanism_extras:arcane_tier_installer>, [
    [<ore:alloyArcane>, <ore:circuitArcane>, <ore:alloyArcane>],
    [<ore:gemLapis>, <ore:plankWood>, <ore:gemLapis>],
    [<ore:alloyArcane>, <ore:circuitArcane>, <ore:alloyArcane>]
]);
RecipeUtil.addShaped("mek_absolute_tier_installer", <mekanism_extras:absolute_tier_installer>, [
    [<ore:alloyImitate>, <ore:circuitDreamic>, <ore:alloyImitate>],
    [<minecraft:redstone_block>, <ore:plankWood>, <minecraft:redstone_block>],
    [<ore:alloyImitate>, <ore:circuitDreamic>, <ore:alloyImitate>]
]);
RecipeUtil.addShaped("mek_supreme_tier_installer", <mekanism_extras:supreme_tier_installer>, [
    [<mekanism_extras:alloy_thermonuclear>, <ore:circuitFinest>, <mekanism_extras:alloy_thermonuclear>],
    [<ore:ingotNetherite>, <ore:plankWood>, <ore:ingotNetherite>],
    [<mekanism_extras:alloy_thermonuclear>, <ore:circuitFinest>, <mekanism_extras:alloy_thermonuclear>]
]);
RecipeUtil.addShaped("mek_cosmic_tier_installer", <mekanism_extras:cosmic_tier_installer>, [
    [<mekanism_extras:alloy_shining>, <ore:circuitImmortal>, <mekanism_extras:alloy_shining>],
    [<ore:ingotRefinedObsidian>, <ore:plankWood>, <ore:ingotRefinedObsidian>],
    [<mekanism_extras:alloy_shining>, <ore:circuitImmortal>, <mekanism_extras:alloy_shining>]
]);
RecipeUtil.addShaped("mek_infinite_tier_installer", <mekanism_extras:infinite_tier_installer>, [
    [<mekanism_extras:alloy_spectrum>, <ore:circuitNovachrome>, <mekanism_extras:alloy_spectrum>],
    [<ore:PlutoniumPellet>, <ore:plankWood>, <ore:PoloniumPellet>],
    [<mekanism_extras:alloy_spectrum>, <ore:circuitNovachrome>, <mekanism_extras:alloy_spectrum>]
]);
RecipeUtil.addShaped("spawnegg_jitl_frozenfrostbiter", <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:frozenfrostbiter"}}), [
    [null, <divinerpg:snow_globe>, null],
    [<ore:ingotChillinium>, <ore:egg>, <ore:ingotChillinium>],
    [null, <ore:ice>, null]
]);
RecipeUtil.addShaped("spawnegg_jitl_stonewalker", <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:stonewalker"}}), [
    [null, <journey:magic_dust>, null],
    [<journey:stoneclump>, <ore:egg>, <journey:stoneclump>],
    [null, <journey:spawnerclump>, null]
]);
RecipeUtil.addShaped("spawnegg_drpg_cyclops", <minecraft:spawn_egg>.withTag({EntityTag: {id: "divinerpg:cyclops"}}), [
    [null, <divinerpg:cyclops_pumpkin>, null], 
	[<ore:ingotGold>, <ore:listAllegg>, <ore:ingotGold>], 
	[null, <ore:gemBloodgem>, null]
]);
RecipeUtil.addShaped("spawnegg_ac_dragonminion", <minecraft:spawn_egg>.withTag({EntityTag: {id: "abyssalcraft:dragonminion"}}), [
    [null, <abyssalcraft:essence>, null], 
	[<abyssalcraft:platec>, <ore:listAllegg>, <abyssalcraft:platec>], 
	[null, <ore:ingotLiquifiedCoralium>, null]
]);
RecipeUtil.addShaped("spawnegg_gctadd_bnatuz", <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bnatuz"}}), [
    [null, <ore:ingotCompressite>, null],
    [<ore:dustPyrotheum>, <ore:egg>, <ore:dustPyrotheum>],
    [null, <ore:ingotCompressite>, null]
]);
RecipeUtil.addShaped("spawnegg_gctadd_bthdz", <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bthdz"}}), [
    [null, <ore:ingotCompressite>, null],
    [<ore:dustCryotheum>, <ore:egg>, <ore:dustCryotheum>],
    [null, <ore:ingotCompressite>, null]
]);
RecipeUtil.addShaped("spawnegg_gctadd_bligtz", <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bligtz"}}), [
    [null, <ore:ingotCompressite>, null],
    [<ore:dustAerotheum>, <ore:egg>, <ore:dustAerotheum>],
    [null, <ore:ingotCompressite>, null]
]);
RecipeUtil.addShaped("spawnegg_gctadd_bninz", <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bninz"}}), [
    [null, <ore:ingotCompressite>, null],
    [<ore:dustPetrotheum>, <ore:egg>, <ore:dustPetrotheum>],
    [null, <ore:ingotCompressite>, null]
]);
RecipeUtil.addShaped("celestial_manipulator_advanced", <gctcore:advanced_celestial_manipulator>, [
    [<ore:blockClearite>, <sereneseasons:season_clock>, <ore:blockClearite>],
    [<ore:ingotSeasonite>, <draconicevolution:celestial_manipulator>, <ore:ingotSeasonite>],
    [<ore:ingotHafnium>, <gct_additions:ordered_core>, <ore:ingotHafnium>]
]);
/*
RecipeUtil.addShaped("", , [
    [null, null, null],
    [null, null, null],
    [null, null, null]
]);
 */
