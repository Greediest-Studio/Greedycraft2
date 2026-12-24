/*
 * This script is created for the GreedyCraft Tweaks by 孤梦梦.
 */


#priority 50

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;
import crafttweaker.world.IBlockPos;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.SmartInterfaceUpdateEvent;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.MachineTickEvent;

import mods.modularmachinery.IMachineController;
import mods.modularmachinery.SmartInterfaceData;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.ControllerMode;

import mods.modularmachinery.GeoMachineModel;
import mods.modularmachinery.ControllerModelAnimationEvent;

import mods.mmce_complement.RedstoneInterface;

mods.modularmachinery.GeoMachineModel.registerGeoMachineModel(
    "chaos_reactor",
    "modularmachinery:geo/chaos_reactor.geo.json",
    "modularmachinery:textures/model/chaos_reactor.png",
    "modularmachinery:animations/chaos_reactor.animation.json"
);

mods.modularmachinery.MachineModifier.setMachineGeoModel("chaos_reactor", "chaos_reactor");

MMEvents.onControllerModelAnimation("chaos_reactor", function(event as ControllerModelAnimationEvent) {
    var ctrl = event.controller;
    if (ctrl.isWorking) {
        event.setAnimation("working", true);
    } else {
        event.setAnimation("idle", true);
    }
});

MachineModifier.addControllerMode("chaos_reactor",
    ControllerMode.create("模式", 0)
        .addMode(0, "稳定模式")
        .addMode(1, "失稳模式")
        .setControllerButtonVisible(true)
        .setControllerButtonTooltip(
            "§e按下按钮切换运行模式",
            "§a当前模式：§f%s"
        )
);

function cut(value as float) as float {
    return (value * 10.0f) as int as float / 10.0f;
}

//数据接口
MachineModifier.addSmartInterfaceType("chaos_reactor", 
    SmartInterfaceType.create("速度调节", 1.0f)
        .setHeaderInfo("§e///反应速率设置///")
        .setValueInfo("§e///当前反应速率：%.2fx")
        .setNotEqualMessage("§e反应速率非法")
        .setFooterInfo("§e/////////////////")
);

MachineModifier.addCoreThread("chaos_reactor", FactoryRecipeThread.createCoreThread("混沌汲能模块"));
MachineModifier.addCoreThread("chaos_reactor", FactoryRecipeThread.createCoreThread("混沌稳定模块"));
MachineModifier.addCoreThread("chaos_reactor", FactoryRecipeThread.createCoreThread("混沌注入模块"));

MachineModifier.setMaxThreads("chaos_reactor", 0);
MachineModifier.setInternalParallelism("chaos_reactor", 2147483647);
MachineModifier.setMaxParallelism("chaos_reactor", 2147483647);

RedstoneInterface.newRedstone("modularmachinery:chaos_reactor", "已存储燃料所占比例").build();
RedstoneInterface.newRedstone("modularmachinery:chaos_reactor", "已存储冷却剂所占比例").build();

val modeList = [
    "稳定模式",
    "失稳模式"
];

val fuelMaxValue = 600000;
val coolantMaxValue = 150000;
val outputEnergy = 100000;

//燃料
val fuelType = [
    <ore:coreBasic>,
    <ore:coreExcellent>,
    <ore:coreSuperior>,
    <ore:coreEpic>,
    <ore:coreOrdered>
];
val fuelValue as float[] = [
    1.0f,
    10.0f,
    100.0f,
    1000.0f,
    10000.0f
];
//冷却剂
val coolantName = [
    "水",
    "碎冰",
    "极寒之凛冰",
    "极寒金属",
    "凛冰-液氦溶液"
];
val coolantType = [
    <liquid:water>,
    <liquid:ice>,
    <liquid:cryotheum>,
    <liquid:cryonium>,
    <liquid:hecryo_liquid>
];
val coolantValue as double[] = [
    1,
    1.2,
    2,
    2.5,
    3
];

MMEvents.onControllerGUIRender("chaos_reactor", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    var info as string[] = [
        "§a///混沌汲能反应堆控制面板///",
        "§a机器名称：§eLV4 - 混沌汲能反应堆"
    ];
    val mode = modeList[ctrl.getControllerMode("模式")];
    var speed = isNull(ctrl.getSmartInterfaceData("速度调节")) ? 1.0f : ctrl.getSmartInterfaceData("速度调节").value as float;
    val fuelLevel = isNull(ctrl.customData.fuelLevel) ? "§e无燃料" : "§a燃料等级：§e" ~ (ctrl.customData.fuelLevel + 1);
    val fuelAmount = isNull(ctrl.customData.fuelAmount) ? 0 : ctrl.customData.fuelAmount as int;
    val coolantLevel = isNull(ctrl.customData.coolantLevel) ? "§e无冷却剂" : "§a冷却剂：§e" ~ coolantName[ctrl.customData.coolantLevel];
    val coolantAmount = isNull(ctrl.customData.coolantAmount) ? 0 : ctrl.customData.coolantAmount as int;

    info += "§a运行模式：§e" ~ mode;
    info += "§a反应速率：§e" ~ speed ~ "x";
    info += fuelLevel;
    info += "§a燃料数量：§e" ~ fuelAmount ~ " / " ~ fuelMaxValue;
    info += coolantLevel;
    info += "§a冷却剂数量：§e" ~ coolantAmount ~ " / " ~ coolantMaxValue;
    event.extraInfo = info;
});

MMEvents.onMachinePreTick("chaos_reactor", function(event as MachineTickEvent) {
    val ctrl = event.controller;
    val data = ctrl.customData;

    val fuelsignal = isNull(data.fuelAmount) ? 0 : (data.fuelAmount as int) * 15 / fuelMaxValue;
    val coolantsignal = isNull(data.coolantAmount) ? 0 : (data.coolantAmount as int) * 15 / coolantMaxValue;
    ctrl.setRedstone("已存储燃料所占比例", fuelsignal);
    ctrl.setRedstone("已存储冷却剂所占比例", coolantsignal);
});

for i, input in fuelType {
    RecipeBuilder.newBuilder("fuel" ~ i, "chaos_reactor", 1)
        .addItemInput(input)
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            if (isNull(ctrl.customData.fuelLevel) || ctrl.customData.fuelLevel != i) {
                ctrl.customData = ctrl.customData.update({fuelLevel : i, fuelAmount : 24000});
            } else {
                ctrl.customData = ctrl.customData.update({fuelAmount : (ctrl.customData.fuelAmount + 24000 > fuelMaxValue ? fuelMaxValue : ctrl.customData.fuelAmount + 24000)});
            }
        })
        .addRecipeTooltip("§9燃料等级：§e" ~ (i + 1))
        .addRecipeTooltip("§9添加24,000点燃料值")
        .addRecipeTooltip("§9发电倍率：§e" ~ fuelValue[i] ~ "x")
        .setThreadName("混沌注入模块")
        .setParallelized(false)
        .build();
}

for i, input in coolantType {
    RecipeBuilder.newBuilder("coolant" ~ i, "chaos_reactor", 1)
        .addFluidInput(input * 1000)
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val bx = event.activeRecipe.parallelism;
            if (isNull(ctrl.customData.coolantLevel) || ctrl.customData.coolantLevel != i) {
                ctrl.customData = ctrl.customData.update({coolantLevel : i, coolantAmount : (1000 * bx)});
            } else {
                ctrl.customData = ctrl.customData.update({coolantAmount : (ctrl.customData.coolantAmount + (1000 * bx) > coolantMaxValue ? coolantMaxValue : ctrl.customData.coolantAmount + (1000 * bx))});
            }
        })
        .addRecipeTooltip("§9冷却剂等级：§e" ~ (i + 1))
        .addRecipeTooltip("§9添加1000点冷却剂值")
        .addRecipeTooltip("§9冷却剂倍率：§e" ~ coolantValue[i] ~ "x")
        .setThreadName("混沌稳定模块")
        .build();
}

RecipeBuilder.newBuilder("react", "chaos_reactor", 20)
    .addItemInput(<mekanism:configurator>).setChance(0)
    .addEnergyPerTickOutput(outputEnergy)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val speed = cut(isNull(ctrl.getSmartInterfaceData("速度调节")) ? 1.0f : ctrl.getSmartInterfaceData("速度调节").value as float);

        if (isNull(data.fuelAmount) || data.fuelAmount < (speed * 20) as int) {
            event.setFailed("燃料不足");
        }
    })
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val thread = event.factoryRecipeThread;
        val fuelLevel = isNull(data.fuelLevel) ? 1 : data.fuelLevel as int;
        val coolantLevel = isNull(data.coolantLevel) ? 1 : data.coolantLevel as int;
        val fuelAmount = isNull(data.fuelAmount) ? 0 : data.fuelAmount as int;
        val coolantAmount = isNull(data.coolantAmount) ? 0 : data.coolantAmount as int;
        val speed = cut(isNull(ctrl.getSmartInterfaceData("速度调节")) ? 1.0f : ctrl.getSmartInterfaceData("速度调节").value as float);
        var mul = 1.0f;

        val fuelCost = (speed * 20) as int;
        val coolantCost = fuelCost * 10 * fuelLevel;

        
        //冷却剂乘数
        if (ctrl.getControllerMode("模式") == 1) {
            mul = -0.00003f * coolantAmount + 5.0f;
            mul += coolantValue[coolantLevel] as float;
        }

        ctrl.customData = data.update({
            fuelAmount : (fuelAmount - fuelCost < 0 ? 0 : fuelAmount - fuelCost),
            coolantAmount : (coolantAmount - coolantCost < 0 ? 0 : coolantAmount - coolantCost)
        });
        
        if (isNull(data.coolantAmount) || data.coolantAmount <= 0) {
            ctrl.customData = data.update({fuelAmount : 0});
        } else  {
            if (data.coolantAmount < coolantCost) {
                ctrl.customData = data.update({fuelAmount : 0, coolantAmount : 0});
            }
        }

        thread.addPermanentModifier("rf", RecipeModifierBuilder.create("modularmachinery:energy", "output", mul * speed * fuelValue[fuelLevel], 1, false).build());
    })
    .setThreadName("混沌汲能模块")
    .build();
    