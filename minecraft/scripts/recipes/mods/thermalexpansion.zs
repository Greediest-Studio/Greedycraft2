/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */


#priority 3000

import crafttweaker.item.IWeightedIngredient;

import mods.thermalexpansion.Transposer;
import mods.thermalexpansion.Compactor;
import mods.thermalexpansion.InductionSmelter;
import mods.thermalexpansion.Insolator;
import mods.thermalexpansion.Pulverizer;
import mods.thermalexpansion.Infuser;
import mods.thermalexpansion.Coolant;
import mods.thermalexpansion.Enchanter;
import mods.thermalexpansion.Crucible;
import mods.thermalexpansion.Refinery;
import mods.thermalexpansion.Centrifuge;
import mods.thermalexpansion.Factorizer;
import mods.thermalexpansion.Extruder;

Transposer.addFillRecipe(<thermalfoundation:fertilizer:1>, <thermalfoundation:fertilizer:0>, <liquid:resin> * 200, 20);

Crucible.addRecipe(<liquid:hellstone> * 144, <divinerpg:hellstone_ingot>, 50);
Crucible.addRecipe(<liquid:experience> * 16, <additions:experience_nugget>, 300);
Crucible.addRecipe(<liquid:experience> * 144, <additions:experience_ingot>, 2700);
Crucible.addRecipe(<liquid:experience> * 1296, <additions:experience_block>, 24300);

InductionSmelter.removeRecipe(<thermalfoundation:material:768>, <thermalfoundation:material>);
InductionSmelter.removeRecipe(<thermalfoundation:material:769>, <thermalfoundation:material>);
InductionSmelter.removeRecipe(<thermalfoundation:material:802>, <thermalfoundation:material>);
InductionSmelter.removeRecipe(<thermalfoundation:material:768>, <minecraft:iron_ingot>);
InductionSmelter.removeRecipe(<thermalfoundation:material:769>, <minecraft:iron_ingot>);
InductionSmelter.removeRecipe(<thermalfoundation:material:802>, <minecraft:iron_ingot>);

Insolator.removeRecipe(<appliedenergistics2:crystal_seed>, <minecraft:glowstone_dust>);
Insolator.removeRecipe(<appliedenergistics2:crystal_seed:600>, <minecraft:glowstone_dust>);
Insolator.removeRecipe(<appliedenergistics2:crystal_seed:1200>, <minecraft:glowstone_dust>);

Insolator.addRecipe(<thebetweenlands:spirit_fruit>, <thebetweenlands:sapling_spirit_tree>, <thebetweenlands:sap_spit> * 4, 25000, <thebetweenlands:sapling_spirit_tree>, 105);
Insolator.addRecipe(<thebetweenlands:forbidden_fig>, <thebetweenlands:forbidden_fig>, <thebetweenlands:sap_spit> * 4, 25000, <thebetweenlands:forbidden_fig>, 15);

Pulverizer.addRecipe(<additions:purifying_dust> * 8, <botania:specialflower>.withTag({type: "puredaisy"}), 600);
Pulverizer.addRecipe(<additions:dragonbone_dust> * 6, <iceandfire:dragonbone>, 3000);
Pulverizer.addRecipe(<additions:dragonbone_dust> * 54, <iceandfire:dragon_bone_block>, 13500);
Pulverizer.addRecipe(<additions:dragonbone_dust> * 36, <iceandfire:dragon_bone_wall>, 9000);
Pulverizer.addRecipe(<additions:dragonbone_dust> * 18, <iceandfire:dragon_skull>, 4500);
Pulverizer.addRecipe(<additions:dragonbone_dust> * 18, <iceandfire:dragon_skull:1>, 4500);
Pulverizer.addRecipe(<additions:dragonbone_dust> * 18, <iceandfire:dragon_skull:2>, 4500);
Pulverizer.addRecipe(<enderio:item_material:20> * 12, <tiths:broken_bedrock>, 102400);
Pulverizer.addRecipe(<additions:ancient_sand>, <thaumcraft:stone_ancient>, 4000);
Pulverizer.addRecipe(<evilcraft:dark_gem_crushed>, <evilcraft:dark_gem>, 600);
Pulverizer.addRecipe(<journey:celestiumdust> * 2, <journey:celestiumore>, 4000);
Pulverizer.addRecipe(<journey:celestiumdust>, <journey:celestiumingot>, 2000);

InductionSmelter.addRecipe(<additions:glowing_signalum_ingot>, <additions:glowing_signalum_dust>, <minecraft:sand>, 4000);
InductionSmelter.addRecipe(<minecraft:dye:15>, <additions:cytosinite_ingot>, <mekanism:otherdust>, 1000000, <additions:uracilite_ingot>, 2);
InductionSmelter.addRecipe(<minecraft:dye:15>, <additions:adeninite_ingot>, <mekanism:otherdust>, 1000000, <additions:uracilite_ingot>, 2);
InductionSmelter.addRecipe(<minecraft:dye:15>, <additions:guaninite_ingot>, <mekanism:otherdust>, 1000000, <additions:uracilite_ingot>, 2);
InductionSmelter.addRecipe(<minecraft:dye:15>, <additions:thyminite_ingot>, <mekanism:otherdust>, 1000000, <additions:uracilite_ingot>, 2);

Transposer.addFillRecipe(<additions:glowing_signalum_dust>, <thermalfoundation:material:101>, <fluid:glowstone> * 1000, 4000);
Transposer.addFillRecipe(<additions:thermallite_core_1>, <additions:balance_core>, <liquid:pyrotheum> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_core_2>, <additions:thermallite_core_1>, <liquid:cryotheum> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_core_3>, <additions:thermallite_core_2>, <liquid:aerotheum> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_core_4>, <additions:thermallite_core_3>, <liquid:petrotheum> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_core_5>, <additions:thermallite_core_4>, <liquid:lumixeium> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_core_6>, <additions:thermallite_core_5>, <liquid:noxexeum> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_core_7>, <additions:thermallite_core_6>, <liquid:tonitruium> * 10000, 256000);
Transposer.addFillRecipe(<additions:thermallite_ingot>, <additions:thermallite_core_7>, <liquid:naturaeum> * 10000, 256000);
Transposer.addFillRecipe(<jaopca:dust.husturite>, <jaopca:dust.cthulhurite>, <liquid:aerotheum> * 6400, 400000);
Transposer.addFillRecipe(<additions:glowing_crystal>, <astralsorcery:itemcraftingcomponent>, <liquid:glowstone> * 750, 3000);
Transposer.addFillRecipe(<elementalend:arid_eye>, <minecraft:ender_eye>, <liquid:sand> * 5000, 20000);
Transposer.addFillRecipe(<industrialforegoing:pink_slime_ingot>, <additions:stainless_steel_ingot>, <liquid:if.pink_slime> * 2000, 4000);
Transposer.addFillRecipe(<additions:between_essence>, <mysticalagriculture:fertilized_essence>, <liquid:betweensludge> * 500, 25600);

Transposer.addExtractRecipe(<liquid:tarantula_poison> * 250, <additions:tarantula_poison_bottle>, 400, <minecraft:glass_bottle> as IWeightedIngredient);

Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:1>, 200000);
Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:2>, 400000);
Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:3>, 600000);
Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:4>, 800000);
Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:5>, 1000000);
Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:6>, 1200000);
Infuser.addRecipe(<thaumcraft:primordial_pearl>, <thaumcraft:primordial_pearl:7>, 1400000);
Infuser.addRecipe(<draconicevolution:draconium_block:1>, <draconicevolution:draconium_block>, 100000);
Infuser.addRecipe(<tiths:block_inert_witherium>, <tiths:block_witherium>, 100000);

Coolant.addCoolant(<liquid:cryonium>, 6000000, 75);
Coolant.addCoolant(<liquid:ice_alloy>, 7000000, 80);
Coolant.addCoolant(<liquid:liquid_helium>, 8000000, 100);
Coolant.addCoolant(<liquid:hecryo_liquid>, 10000000, 100);

Refinery.addRecipe(<liquid:rich_brine> * 100, null, <liquid:brine> * 1000, 100000);
Refinery.addRecipe(<liquid:mixed_hydrocarbon> * 100, null, <liquid:refined_fuel> * 150, 50000);
Refinery.addRecipe(<liquid:serum> * 10, null, <liquid:blood> * 1000, 100000);

Factorizer.removeRecipeSplit(<minecraft:blaze_powder>);

Centrifuge.removeRecipe(<extrabees:honey_comb:26>);
