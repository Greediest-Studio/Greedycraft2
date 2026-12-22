/*
 * This script is created for the GreedyCraft Tweaks by 孤梦梦梦梦 & mc_Edwin & Shiver.
 */

#priority 50

import crafttweaker.item.IItemStack;

import mods.modularmachinery.IMachineController;
import mods.modularmachinery.MachineEvent;
import mods.modularmachinery.MachineTickEvent;
import mods.modularmachinery.MachineUpgrade;
import mods.modularmachinery.MachineUpgradeBuilder;
import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.RecipeModifier;
import mods.modularmachinery.RecipeModifierBuilder;


// 电容物品列表
static capacitorItems as IItemStack[] = [
    <additions:upgrade_stainless_steel>,
    <additions:upgrade_durasteel>,
    <additions:upgrade_aeonsteel>,
    <additions:upgrade_chromasteel>,
    <additions:upgrade_cosmilite>,
    <additions:upgrade_finallium>,
    <additions:upgrade_wavite>
];

// 升级注册 ID 列表
static capacitorUpgradeIds as string[] = [
    "additions:upgrade_stainless_steel0_upg",
    "additions:upgrade_durasteel0_upg",
    "additions:upgrade_aeonsteel0_upg",
    "additions:upgrade_chromasteel0_upg",
    "additions:upgrade_cosmilite0_upg",
    "additions:upgrade_finallium0_upg",
    "additions:upgrade_wavite0_upg"
];

// 修改器键名列表
static capacitorDurationKeys as string[] = [
    "unit_upgrade_duration_0",
    "unit_upgrade_duration_1",
    "unit_upgrade_duration_2",
    "unit_upgrade_duration_3",
    "unit_upgrade_duration_4",
    "unit_upgrade_duration_5",
    "unit_upgrade_duration_6"
];

// 速度倍率列表
static capacitorSpeeds as int[] = [2, 3, 4, 6, 8, 10, 12];

// 并行加成列表
static capacitorParallelisms as int[] = [8, 24, 64, 192, 512, 1536, 4096];

// 显示名称列表
static capacitorNames as string[] = [
    "不锈钢单元升级",
    "耐钢单元升级",
    "恒钢单元升级",
    "炫钢单元升级",
    "寰宇单元升级",
    "终焉单元升级",
    "波动单元升级"
];

// 配方时间修改器列表
static capacitorDurationModifiers as RecipeModifier[] = [
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 2.0f, 1, false).build(),
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 3.0f, 1, false).build(),
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 4.0f, 1, false).build(),
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 6.0f, 1, false).build(),
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 8.0f, 1, false).build(),
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 10.0f, 1, false).build(),
    RecipeModifierBuilder.create("modularmachinery:duration", "input", 1.0f / 12.0f, 1, false).build()
];

// 兼容电容升级的机械列表
static compatibleMachines as string[] = [
    "elysia_alloyer",
    "elysia_crusher",
    "elysia_forger",
    "elysia_liquefier",
    "elysia_melter",
    "elysia_pyrolyzer",
    "elysia_reactor",
    "elysia_smelter",
    "elysia_solidifier",
    "elysia_vaporizer",
    "elysia_centrifuge",
    "elysia_electrolyzer",
    "elysia_grinder",
    "elysia_polymer",
    "elysia_etcher",
    "elysia_enricher",
    "elysia_impregnator"
];

function getHighestCapacitorIndex(controller as IMachineController) as int {
    if (isNull(controller)) {
        return -1;
    }
    var i as int = capacitorUpgradeIds.length - 1;
    while (i >= 0) {
        if (controller.hasMachineUpgrade(capacitorUpgradeIds[i])) {
            return i;
        }
        i -= 1;
    }
    return -1;
}

function syncCapacitorDurationModifier(controller as IMachineController) as void {
    if (isNull(controller) || controller.world.remote) {
        return;
    }
    val highestIndex as int = getHighestCapacitorIndex(controller);
    if (highestIndex >= 0) {
        val activeKey as string = capacitorDurationKeys[highestIndex];
        if (controller.hasModifier(activeKey)) {
            return;
        }
        for i in 0 .. capacitorDurationKeys.length {
            if (i != highestIndex) {
                val key as string = capacitorDurationKeys[i];
                if (controller.hasModifier(key)) {
                    controller.removePermanentModifier(key);
                }
            }
        }
        controller.addPermanentModifier(activeKey, capacitorDurationModifiers[highestIndex]);
        return;
    }
    for key in capacitorDurationKeys {
        if (controller.hasModifier(key)) {
            controller.removePermanentModifier(key);
        }
    }
}

for i in 0 .. capacitorItems.length {
    val tierIndex as int = i;
    val upgradeId as string = capacitorUpgradeIds[tierIndex];
    val speed as int = capacitorSpeeds[tierIndex];
    val parallelism as int = capacitorParallelisms[tierIndex];
    val builder as MachineUpgradeBuilder = MachineUpgradeBuilder.newBuilder(upgradeId, capacitorNames[tierIndex], 1, 1)
        .addDescriptions("§b降低ELYSIA单元配方处理时间至1/" ~ speed)
        .addDescriptions("§b增加ELYSIA单元到" ~ parallelism ~ "条并行")
        .addPreRecipeCheckHandler(function(event as MachineEvent, upgrade as MachineUpgrade) {
            if (isNull(event) || getHighestCapacitorIndex(event.controller) != tierIndex) {
                return;
            }
            val activeRecipe = event.controller.activeRecipe;
            if (!isNull(activeRecipe)) {
                activeRecipe.maxParallelism += parallelism;
            }
        });
    for machine in compatibleMachines {
        builder.addCompatibleMachines(machine);
    }
    builder.buildAndRegister();

    MachineUpgradeHelper.addFixedUpgrade(capacitorItems[tierIndex], upgradeId);
}

for machine in compatibleMachines {
    MMEvents.onMachinePreTick(machine, function(event as MachineTickEvent) {
        if (isNull(event)) {
            return;
        }
        val controller = event.controller;
        if (isNull(controller) || controller.world.remote || controller.ticksExisted % 5 != 0) {
            return;
        }
        syncCapacitorDurationModifier(controller);
    });
}
