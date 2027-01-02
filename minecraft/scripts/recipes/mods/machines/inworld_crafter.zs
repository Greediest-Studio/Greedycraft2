/*
 * This script is created for mc_Edwin's GreedyCraft2 modpack by WD.
 * ModularMachinery-CE script for "inworld_crafter" (LV4 - 世界流体合成器).
 * Structure: config/modularmachinery/machinery/lv4_inworld_crafter.json
 * Source:    groovy/postInit/mods/in_world_crafting.groovy (GreedyCraft2-2.8.6dev16)
 * Generator: tools/gen_inworld_crafter_recipes.py
 * Rules:     100 ticks, 2000 RF/t, 1000 mB fluid per craft, maxThreads = 1.
 *            Non-consumed fluids (0.0f) use setChance(0.0f) + setParallelizeUnaffected(true).
 *            39 fluidToItem recipes generated; inWorldCrafting.explosion recipes skipped.
 */

#priority 50

import crafttweaker.item.IIngredient;
import crafttweaker.item.IItemStack;
import crafttweaker.liquid.ILiquidStack;

import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipePrimer;

static machineName as string = "inworld_crafter";
static baseTicks as int = 100;
static baseEnergyPerTick as long = 2000 as long;
static fluidAmount as int = 1000;
static recipeMaxThreads as int = 1;

MachineModifier.setMaxThreads(machineName, 16);
MachineModifier.setInternalParallelism(machineName, 1);
MachineModifier.setMaxParallelism(machineName, 65536);

MMEvents.onControllerGUIRender(machineName, function(event as ControllerGUIRenderEvent) {
    if (isNull(event)) {
        return;
    }
    val info as string[] = [
        "§a///世界流体合成器控制面板///",
        "§a机器名称：§eLV4 - 世界流体合成器"
    ];
    event.extraInfo = info;
});

function addFluidCraftRecipe(recipeName as string, fluid as ILiquidStack, consumeFluid as bool, inputs as IIngredient[], output as IItemStack) as void {
    if (isNull(fluid) || isNull(inputs) || inputs.length == 0 || isNull(output)) {
        return;
    }
    val builder as RecipePrimer = RecipeBuilder.newBuilder(recipeName, machineName, baseTicks);
    builder.addEnergyPerTickInput(baseEnergyPerTick);
    builder.addFluidInput(fluid);
    if (!consumeFluid) {
        builder.setChance(0.0f);
        builder.setParallelizeUnaffected(true);
    }
    for input in inputs {
        if (!isNull(input)) {
            builder.addItemInput(input);
        }
    }
    builder.addItemOutput(output);
    builder.setMaxThreads(recipeMaxThreads);
    builder.build();
}

addFluidCraftRecipe("inworld_crafter_fluid_00", <liquid:blackhole_alloy> * fluidAmount, false, [
        <gct_additions:shadownuclear>,
        <additions:cosmilite_ingot>
    ], <thebetweenlands:swamp_talisman:1>);

addFluidCraftRecipe("inworld_crafter_fluid_01", <liquid:blackhole_alloy> * fluidAmount, false, [
        <aether_legacy:dungeon_key:2>,
        <aether_legacy:dungeon_key:1>,
        <aether_legacy:dungeon_key>,
        <additions:cosmilite_ingot>
    ], <thebetweenlands:swamp_talisman:2>);

addFluidCraftRecipe("inworld_crafter_fluid_02", <liquid:blackhole_alloy> * fluidAmount, false, [
        <gct_additions:ancientmud>,
        <additions:cosmilite_ingot>
    ], <thebetweenlands:swamp_talisman:3>);

addFluidCraftRecipe("inworld_crafter_fluid_03", <liquid:blackhole_alloy> * fluidAmount, false, [
        <gct_additions:shoggothtancale>,
        <additions:cosmilite_ingot>
    ], <thebetweenlands:swamp_talisman:4>);

addFluidCraftRecipe("inworld_crafter_fluid_04", <liquid:ender> * fluidAmount, true, [
        <endreborn:item_ingot_endorium> * 6,
        <moretcon:gemenderal> * 5,
        <tiths:ender_crevice_shard> * 5,
        <gct_additions:resonated_scrap>
    ], <moretcon:compositeenderexamite> * 3);

addFluidCraftRecipe("inworld_crafter_fluid_05", <liquid:darkest> * fluidAmount, true, [
        <abyssalcraft:shadowgem> * 8,
        <thaumcraft:void_seed> * 16,
        <gct_additions:stormy_witherium_ingot> * 3,
        <additions:shadowium_ingot> * 4
    ], <moretcon:compositeshadowglass> * 3);

addFluidCraftRecipe("inworld_crafter_fluid_06", <liquid:liquidgoldenamber> * fluidAmount, true, [
        <moretcon:compositeamberwood> * 6,
        <aether_legacy:golden_amber> * 4,
        <additions:asgardium_ingot> * 2,
        <extrabotany:material:8> * 2
    ], <additions:amberwood_composite> * 3);

addFluidCraftRecipe("inworld_crafter_fluid_07", <liquid:fierymetal> * fluidAmount, true, [
        <twilightforest:steeleaf_ingot> * 4,
        <twilightforest:ironwood_raw> * 6,
        <twilightforest:knightmetal_ingot> * 2
    ], <moretcon:compositeferroherb> * 3);

addFluidCraftRecipe("inworld_crafter_fluid_08", <liquid:cosmilite> * fluidAmount, false, [
        <additions:rotiron_scrap> * 9,
        <additions:bone_shard>
    ], <moretcon:ingotrotiron>);

addFluidCraftRecipe("inworld_crafter_fluid_09", <liquid:stagnant_water> * fluidAmount, false, [
        <thebetweenlands:mire_scramble>,
        <thebetweenlands:items_misc:61>,
        <thebetweenlands:weeping_blue_petal_salad>,
        <thebetweenlands:sushi>
    ], <thebetweenlands:bl_bucket_plant_tonic>);

addFluidCraftRecipe("inworld_crafter_fluid_10", <liquid:burningsulfurflow> * fluidAmount, true, [
        <moretcon:gravitoniumsponge>
    ], <moretcon:itemtrichromadentiumsponge:1>);

addFluidCraftRecipe("inworld_crafter_fluid_11", <liquid:ichor> * fluidAmount, true, [
        <moretcon:itemtrichromadentiumsponge:1>
    ], <moretcon:itemtrichromadentiumsponge:2>);

addFluidCraftRecipe("inworld_crafter_fluid_12", <liquid:tamoltencerulean> * fluidAmount, true, [
        <moretcon:itemtrichromadentiumsponge:2>
    ], <moretcon:itemtrichromadentiumsponge:3>);

addFluidCraftRecipe("inworld_crafter_fluid_13", <liquid:liquified_coralium> * fluidAmount, true, [
        <moretcon:itemtrichromadentiumsponge:3>
    ], <moretcon:itemtrichromadentiumsponge:4>);

addFluidCraftRecipe("inworld_crafter_fluid_14", <liquid:balanced_matrix> * fluidAmount, false, [
        <moretcon:itemtrichromadentiumsponge:4>
    ], <moretcon:itemtrichromadentiumsponge:0>);

addFluidCraftRecipe("inworld_crafter_fluid_15", <liquid:liquidgallium> * fluidAmount, true, [
        <moretcon:gravitoniumsponge>
    ], <moretcon:itemvalasiumsponge:1>);

addFluidCraftRecipe("inworld_crafter_fluid_16", <liquid:tonitruium> * fluidAmount, true, [
        <moretcon:itemvalasiumsponge:1>
    ], <moretcon:itemvalasiumsponge:2>);

addFluidCraftRecipe("inworld_crafter_fluid_17", <liquid:sanite> * fluidAmount, true, [
        <moretcon:itemvalasiumsponge:2>
    ], <moretcon:itemvalasiumsponge:3>);

addFluidCraftRecipe("inworld_crafter_fluid_18", <liquid:errorite> * fluidAmount, true, [
        <moretcon:itemvalasiumsponge:3>
    ], <moretcon:itemvalasiumsponge:4>);

addFluidCraftRecipe("inworld_crafter_fluid_19", <liquid:izumium> * fluidAmount, true, [
        <moretcon:itemvalasiumsponge:4>
    ], <moretcon:itemvalasiumsponge:5>);

addFluidCraftRecipe("inworld_crafter_fluid_20", <liquid:balanced_matrix> * fluidAmount, false, [
        <moretcon:itemvalasiumsponge:5>
    ], <moretcon:itemvalasiumsponge:0>);

addFluidCraftRecipe("inworld_crafter_fluid_21", <liquid:cosmilite> * fluidAmount, true, [
        <thebetweenlands:life_crystal>
    ], <additions:gemundyingember>);

addFluidCraftRecipe("inworld_crafter_fluid_22", <liquid:liquidember> * fluidAmount, true, [
        <moretcon:dustoctine>,
        <thebetweenlands:wisp>,
        <thebetweenlands:items_misc:46>,
        <thebetweenlands:items_crushed:21>
    ], <thebetweenlands:shimmer_stone>);

addFluidCraftRecipe("inworld_crafter_fluid_23", <liquid:rubber> * fluidAmount, true, [
        <thebetweenlands:items_misc:19> * 16,
        <thebetweenlands:items_misc:39> * 24,
        <thebetweenlands:sap_spit> * 12,
        <additions:dirtshape>
    ], <additions:valonitedruse> * 2);

addFluidCraftRecipe("inworld_crafter_fluid_24", <liquid:lava> * fluidAmount, true, [
        <additions:living_fire>
    ], <additions:cthughate_ingot> * 3);

addFluidCraftRecipe("inworld_crafter_fluid_25", <liquid:lava> * fluidAmount, true, [
        <additions:holium_ingot> * 4,
        <additions:sun_crystal> * 4,
        <aether_legacy:golden_amber>
    ], <additions:apollonium_overheat_ingot>);

addFluidCraftRecipe("inworld_crafter_fluid_26", <liquid:astralsorcery.liquidstarlight> * fluidAmount, true, [
        <astralsorcery:itemcraftingcomponent:4>,
        <additions:resonating_ruby>,
        <avaritia:block_resource:2>,
        <additions:nasalum_ingot>
    ], <additions:brightine>);

addFluidCraftRecipe("inworld_crafter_fluid_27", <liquid:unshapable_liquid> * fluidAmount, true, [
        <draconicevolution:chaos_shard>,
        <gct_additions:stormy_shard>,
        <thaumicaugmentation:material:5>,
        <additions:malevolence_core>
    ], <additions:pruified_matter>);

addFluidCraftRecipe("inworld_crafter_fluid_28", <liquid:lava_solid> * fluidAmount, false, [
        <appliedenergistics2:sky_stone_block> * 8,
        <astralsorcery:itemcraftingcomponent:1> * 4
    ], <additions:ignite_ingot>);

addFluidCraftRecipe("inworld_crafter_fluid_29", <liquid:rottensludge> * fluidAmount, true, [
        <thebetweenlands:bl_bucket_plant_tonic>,
        <moretcon:ingotrunesteel>,
        <thebetweenlands:items_misc:11> * 3,
        <thaumcraft:bottle_taint>
    ], <additions:rotiron_scrap> * 8);

addFluidCraftRecipe("inworld_crafter_fluid_30", <liquid:betweensludge> * fluidAmount, false, [
        <extendedcrafting:material> * 2,
        <journey:storoningot> * 8
    ], <moretcon:ingotgravitonium> * 5);

addFluidCraftRecipe("inworld_crafter_fluid_31", <liquid:organic_fluid> * fluidAmount, true, [
        <thebetweenlands:chiromaw_barb>,
        <thebetweenlands:anadia_meat_smoked>,
        <thebetweenlands:pearled_pear>,
        <thebetweenlands:nibblestick>
    ], <thebetweenlands:forbidden_fig> * 16);

addFluidCraftRecipe("inworld_crafter_fluid_32", <liquid:water> * fluidAmount, true, [
        <additions:soul_of_slider> * 2,
        <aether_legacy:aercloud> * 4,
        <aether_legacy:golden_amber>
    ], <additions:slider_gem_unforked>);

addFluidCraftRecipe("inworld_crafter_fluid_33", <liquid:cosmilite> * fluidAmount, true, [
        <thebetweenlands:mire_snail_egg>
    ], <minecraft:spawn_egg>.withTag({EntityTag: {id: "thebetweenlands:olm"}}));

addFluidCraftRecipe("inworld_crafter_fluid_34", <liquid:betweensludge> * fluidAmount, true, [
        <additions:soul_of_slider> * 2,
        <aether_legacy:aercloud> * 4,
        <aether_legacy:golden_amber>
    ], <additions:slider_gem_unforked>);

addFluidCraftRecipe("inworld_crafter_fluid_35", <liquid:betweensludge> * fluidAmount, true, [
        <gct_additions:shoggoth_slimeball> * 4,
        <jaopca:dust.darkest>,
        <thebetweenlands:items_misc:25>
    ], <gct_additions:shoggy_slime>);

addFluidCraftRecipe("inworld_crafter_fluid_36", <liquid:abyssine> * fluidAmount, false, [
        <thaumcraft:crystal_essence>.withTag({Aspects: [{key: "coralos", amount: 1}]}),
        <thaumcraft:crystal_essence>.withTag({Aspects: [{key: "dreadia", amount: 1}]}),
        <thaumcraft:crystal_essence>.withTag({Aspects: [{key: "abyss", amount: 1}]})
    ], <thaumcraft:crystal_essence>.withTag({Aspects: [{key: "cthulhu", amount: 1}]}));

addFluidCraftRecipe("inworld_crafter_fluid_37", <liquid:chillinium> * fluidAmount, true, [
        <minecraft:ender_eye>,
        <journey:brittleice> * 16,
        <journey:workshopstone> * 16
    ], <elementalend:icy_eye>);

addFluidCraftRecipe("inworld_crafter_fluid_38", <liquid:blueflame_lava> * fluidAmount, true, [
        <gct_additions:warped_eye>,
        <jaopca:dust.thermallite>,
        <thaumcraft:primordial_pearl>
    ], <gct_additions:plagueflame_pearl>);
