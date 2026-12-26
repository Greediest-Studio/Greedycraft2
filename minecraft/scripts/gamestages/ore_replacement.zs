/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 930

import mods.orestages.OreStages;
import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import mods.ItemStages;

import scripts.util.gamestages as GameStagesUtil;


OreStages.addReplacement(GameStagesUtil.stageQuardstate, <additions:infernium_ore>, <quark:basalt>);
OreStages.addReplacement(GameStagesUtil.stageQuardstate, <additions:plasmarite_ore>, <minecraft:end_stone>);
OreStages.addReplacement(GameStagesUtil.stageQuardstate, <additions:canopium_ore>, <twilightforest:deadrock:2>);
OreStages.addReplacement(GameStagesUtil.stageQuardstate, <additions:freezite_ore>, <netherex:frostburn_ice>);

OreStages.addReplacement(GameStagesUtil.stageEnderCharm, <minecraft:end_portal_frame:*>, <additions:unknown_block>);

OreStages.addReplacements(GameStagesUtil.stageGettingStarted, [<ore:chest>, <ore:workbench>] as IIngredient[], <additions:unknown_block>);

OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:cytosinite_ore>, <biomesoplenty:mud>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <biomesoplenty:gem_ore:*>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <biomesoplenty:gem_ore:0>, <minecraft:end_stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <draconicevolution:draconium_ore:1>, <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <draconicevolution:draconium_ore:2>, <minecraft:end_stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <draconicevolution:draconium_ore>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <netherex:amethyst_ore>, <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <ore:oreCryonium>, <minecraft:stone>);
OreStages.addReplacements(GameStagesUtil.stageHardmode, [<ore:oreTitanium>, <taiga:abyssum_ore:*>, <taiga:aurorium_ore:*>] as IIngredient[], <minecraft:end_stone>);
OreStages.addReplacements(GameStagesUtil.stageHardmode, [<taiga:dilithium_ore:*>, <taiga:duranite_ore:*>, <taiga:eezo_ore:*>] as IIngredient[], <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:jauxum_ore:*>, <minecraft:stone:1>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:karmesine_ore:*>, <minecraft:stone:5>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:meteorite_block>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:meteoritecobble_block>, <minecraft:cobblestone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:obsidiorite_block>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:obsidioritecobble_block>, <minecraft:cobblestone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:osram_ore:*>, <taiga:basalt_block>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:ovium_ore:*>, <minecraft:stone:3>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:palladium_ore:*>, <minecraft:end_stone>);
OreStages.addReplacements(GameStagesUtil.stageHardmode, [<taiga:prometheum_ore:*>, <taiga:tiberium_ore:*>] as IIngredient[], <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:uru_ore:*>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:valyrium_ore:*>, <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <taiga:vibranium_ore:*>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:aetherium_ore:*>, <aether_legacy:quicksoil>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:mistium_ore:*>, <abyssalcraft:stone:6>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:thyminite_ore:*>, <biomesoplenty:ash_block>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:lavarite_ore:*>, <taiga:basalt_block>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:bnightium_ore:*>, <abyssalcraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:guaninite_ore:*>, <abyssalcraft:abyssalsand>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <gct_additions:reditrite_cobblestone:*>, <minecraft:cobblestone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <gct_additions:reditrite_block:*>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:snowingium_ore:*>, <minecraft:snow>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:oceanium_ore:*>, <quark:elder_prismarine>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <additions:adeninite_ore:*>, <abyssalcraft:stone:3>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <gct_additions:witherium_ore_overworld:*>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <gct_additions:witherium_ore_nether:*>, <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageHardmode, <gct_additions:witherium_ore_end:*>, <minecraft:end_stone>);

OreStages.addReplacements(GameStagesUtil.stageNether, [<minecraft:anvil:*>, <minecraft:beacon:*>, <minecraft:enchanting_table:*>] as IIngredient[], <additions:unknown_block>);
OreStages.addReplacement(GameStagesUtil.stageNether, <netherendingores:ore_other_1>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageNether, <ore:oreAeroite>, <aether_legacy:aercloud>);
OreStages.addReplacements(GameStagesUtil.stageNether, [<divinerpg:rupee_ore>, <divinerpg:arlemite_ore>, <divinerpg:realmite_ore>] as IIngredient[], <minecraft:stone>);

OreStages.addReplacements(GameStagesUtil.stageNoviceEngineer, [<enderio:block_simple_alloy_smelter>, <enderio:block_simple_crafter>, <enderio:block_simple_furnace>, <enderio:block_simple_sag_mill>, <enderio:block_simple_stirling_generator>] as IIngredient[], <additions:unknown_block>);
OreStages.addReplacement(GameStagesUtil.stageNoviceEngineer, <tiths:ore_broken_bedrock>, <minecraft:bedrock>);

OreStages.addReplacement(GameStagesUtil.stageSkilledEngineer, <mekanism:oreblock>, <minecraft:stone>);
OreStages.addReplacements(GameStagesUtil.stageSkilledEngineer, [<netherendingores:ore_end_modded_1:11>, <netherendingores:ore_end_modded_1:13>, <netherendingores:ore_end_modded_1:2>, <netherendingores:ore_end_modded_1:6>] as IIngredient[], <minecraft:end_stone>);
OreStages.addReplacements(GameStagesUtil.stageSkilledEngineer, [<netherendingores:ore_nether_modded_1:11>, <netherendingores:ore_nether_modded_1:13>, <netherendingores:ore_nether_modded_1:2>, <netherendingores:ore_nether_modded_1:6>] as IIngredient[], <minecraft:netherrack>);
OreStages.addReplacements(GameStagesUtil.stageSkilledEngineer, [<thermalfoundation:ore:6>, <thermalfoundation:ore:7>] as IIngredient[], <minecraft:stone>);

OreStages.addReplacement(GameStagesUtil.stageFusionMatrix, <additions:pyrotheum_ore>, <journey:scorched_rubble>);
OreStages.addReplacement(GameStagesUtil.stageFusionMatrix, <additions:cryotheum_ore>, <divinerpg:frozen_stone>);
OreStages.addReplacement(GameStagesUtil.stageFusionMatrix, <additions:aerotheum_ore>, <aether_legacy:holystone>);
OreStages.addReplacement(GameStagesUtil.stageFusionMatrix, <additions:petrotheum_ore>, <theaurorian:aurorianstone>);

OreStages.addReplacement(GameStagesUtil.stageWitherSlayer, <journey:hellstoneore>, <minecraft:netherrack>);
OreStages.addReplacements(GameStagesUtil.stageWitherSlayer, [<journey:shadiumore>, <journey:luniumore>] as IIngredient[], <minecraft:stone>);

OreStages.addReplacement(GameStagesUtil.stageChaoticDominator, <gct_additions:gravity_debris>, <aether_legacy:holystone>);
OreStages.addReplacement(GameStagesUtil.stageChaoticDominator, <betterendforge:thallasium_ore>, <minecraft:end_stone>);

OreStages.addReplacements(GameStagesUtil.stageChaotic, [<additions:harcadium_ore>, <additions:nether_harcadium_ore>, <additions:end_harcadium_ore>, <tiths:ore_redins>, <tiths:ore_corundum>, <tiths:ore_pyrophyllite>] as IIngredient[], <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageChaotic, <tiths:ore_lizanite>, <minecraft:netherrack>);
OreStages.addReplacements(GameStagesUtil.stageChaotic, [<tiths:ore_spinel>, <tiths:ore_tourmaline>, <tiths:ore_opal>, <tiths:ore_cordierite>, <tiths:ore_prehnite>] as IIngredient[], <minecraft:stone>);

OreStages.addReplacements(GameStagesUtil.stageEpicEngineer, [<nuclearcraft:ore:3>, <nuclearcraft:ore:4>] as IIngredient[], <minecraft:stone>);
OreStages.addReplacements(GameStagesUtil.stageEpicEngineer, [<netherendingores:ore_end_modded_1:12>, <netherendingores:ore_end_modded_1:13>] as IIngredient[], <minecraft:end_stone>);
OreStages.addReplacements(GameStagesUtil.stageEpicEngineer, [<netherendingores:ore_nether_modded_1:12>, <netherendingores:ore_nether_modded_1:13>] as IIngredient[], <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageEpicEngineer, <mekanism:oreblock:5>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageEpicEngineer, <additions:thallium_ore>, <minecraft:end_stone>);

OreStages.addReplacements(GameStagesUtil.stageMasterEngineer, [<nuclearcraft:ore:5>, <nuclearcraft:ore:6>] as IIngredient[], <minecraft:stone>);

OreStages.addReplacements(GameStagesUtil.stageCosmic, [<additions:fraxinium_ore>, <additions:rubium_ore>, <additions:cestium_ore>, <additions:vanadium_ore>, <additions:indium_ore>, <additions:swinium_ore>] as IIngredient[], <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:gallium_ore>, <minecraft:packed_ice>);
OreStages.addReplacements(GameStagesUtil.stageCosmic, [<additions:xenidium_ore>, <additions:lighteum_ore>, <additions:rapesesium_ore>] as IIngredient[], <minecraft:netherrack>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:mangisite_ore>, <biomesoplenty:flesh>);
OreStages.addReplacements(GameStagesUtil.stageCosmic, [<additions:manarium_ore>, <additions:breakium_ore>, <additions:fenzium_ore>, <additions:sissidium_ore>, <additions:technetium_ore>] as IIngredient[], <minecraft:end_stone>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:soilium_ore>, <stygian:endobsidian>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:stripium_ore>, <abyssalcraft:stone:1>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:togrium_ore>, <abyssalcraft:stone:2>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:antimony_ore>, <abyssalcraft:stone:3>);
OreStages.addReplacements(GameStagesUtil.stageCosmic, [<additions:dimesium_ore>, <additions:yoggleseum_ore>] as IIngredient[], <abyssalcraft:stone:6>);
OreStages.addReplacements(GameStagesUtil.stageCosmic, [<additions:cloudite_ore>, <additions:molybdenum_ore>] as IIngredient[], <aether_legacy:holystone>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:dawnium_ore>, <gct_additions:reditrite_block>);
OreStages.addReplacement(GameStagesUtil.stageCosmic, <additions:losessium_ore>, <gct_additions:bloodyrock>);
OreStages.addReplacements(GameStagesUtil.stageCosmic, [<additions:oneo_ore>, <additions:ttwo_ore>] as IIngredient[], <minecraft:bedrock>);

OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:izumium_ore>, <thebetweenlands:betweenstone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:arimite_ore>, <additions:astral_aquamarine_ore>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <iceandfire:amethyst_ore>, <minecraft:stone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:lumixeium_ore>, <journey:eucastone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:noxexeum_ore>, <journey:depthsstone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:tonitruium_ore>, <journey:cloudiarock>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:naturaeum_ore>, <journey:corbastone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:breedum_ore>, <minecraft:end_stone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <additions:primal_metal_ore>, <thaumicaugmentation:stone>);
OreStages.addReplacements(GameStagesUtil.stageFinal, [<moretcon:oregravitonium>, <moretcon:oregravitoniumdense>] as IIngredient[], <minecraft:end_stone>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <endexpansion:key_block>, <minecraft:purpur_block>);
OreStages.addReplacement(GameStagesUtil.stageFinal, <endexpansion:ash_key_block>, <endexpansion:ash_brick>);

OreStages.addReplacement(GameStagesUtil.stageWakeUp, <additions:shadowberry_leaves>, <gct_additions:reversed_dreamwood_leaves>);
