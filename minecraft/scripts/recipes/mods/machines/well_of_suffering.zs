/*
 * This script is created for the GreedyCraft Tweaks by 孤梦梦梦梦.
 * A shooting star falls through the sea ~
 * Floating down into my dream ~
 * Your echo cries from ~
 * Far away ~
 * Oblivion calls out my name ~
 * Never mind what I became ~
 */

#priority 50

import crafttweaker.world.IWorld;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.block.IBlock;
import crafttweaker.block.IBlockDefinition;
import crafttweaker.world.IBlockPos;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;
import crafttweaker.player.IPlayer;
import crafttweaker.util.Math;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.FactoryRecipeEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.MachineStructureUpdateEvent;
import mods.modularmachinery.Sync;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.MachineTickEvent;

import mods.modularmachinery.MachineController;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.ControllerMode;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.RecipeFinishEvent;
import mods.modularmachinery.RecipeTickEvent;

import mods.gctweaker.IBigInteger;
import mods.gctweaker.IBigDecimal;

MachineModifier.setMaxThreads("well_of_suffering", 0);
MachineModifier.setMaxParallelism("well_of_suffering", 1);

MachineModifier.addControllerMode("well_of_suffering",
    ControllerMode.create("模式", 0)
        .addMode(0, "输出至输出仓")
        .addMode(1, "输出至模块化祭坛")
        .setControllerButtonVisible(true)
        .setControllerButtonTooltip(
            "§e按下按钮切换运行模式",
            "§a当前模式：§f%s"
        )
);

MachineModifier.addCoreThread("well_of_suffering", FactoryRecipeThread.createCoreThread("苦难之井模块"));

val modeList = ["输出至输出仓", "输出至模块化祭坛"];

$expand IMachineController$getAltarCapacity() as string {
    if (!isNull(this.customData.capacityLP)) {
        return this.customData.capacityLP as string;
    } else {
        return "0";
    }
}

$expand IMachineController$getAltarLP() as string {
    if (!isNull(this.customData.LP)) {
        return this.customData.LP as string;
    } else {
        return "0";
    }
}

function outputValue(data as IData) as IBigDecimal {
    val xj = isNull(data.xj) ? 0 : data.xj as int;
    return xj > 200 ? IBigDecimal.create("86462904") + IBigDecimal.create((4000000 * (xj - 200)) as string) : IBigDecimal.create("5000") * IBigDecimal.create("1.06").pow(xj);
}

function getStoredAltarLP(controller as IMachineController) as IBigInteger {
    return IBigInteger.create(controller.getAltarLP()).max(IBigInteger.zero());
}

function setStoredAltarLP(controller as IMachineController, amount as IBigInteger) as void {
    controller.customData = controller.customData.update({LP : amount.max(IBigInteger.zero()).toString()});
}

function addCommas(input as string) as string {
    var result = "";
    var len = input.length();
    var i = len;
    var first = true;

    if (input.length() <= 3) {
        return input;
    }

    while (i > 0) {
        var chunkSize = 3;
        if (i - 3 < 0) {
            chunkSize = i;
        }
        var startIndex = i - chunkSize;
        var part = input.substring(startIndex, i);

        if (first) {
            result = part;
            first = false;
        } else {
            result = part + "," + result;
        }

        i = startIndex;
    }

    return result;
}

MMEvents.onMachinePreTick("well_of_suffering", function(event as MachineTickEvent) {
    val ctrl = event.controller;
    val ctrlPos = ctrl.pos;
    var ctrlData = ctrl.customData;
    if (!ctrl.world.isRemote() && ctrl.world.getWorldTime() % 20 == 0) {
        if (isNull(ctrlData.pos) || ctrl.world.getBlock(ctrlData.pos[0],ctrlData.pos[1],ctrlData.pos[2]).definition.id != "modularmachinery:blood_altar_factory_controller") {
            var x = ctrlPos.x - 11;
            var y = ctrlPos.y - 11;
            var z = ctrlPos.z - 11;
            while (x <= ctrlPos.x + 11) {
                while (y <= ctrlPos.y + 11) {
                    while (z <= ctrlPos.z + 11) {
                        if (ctrl.world.getBlock(x,y,z).definition.id == "modularmachinery:blood_altar_factory_controller") {
                            ctrl.customData = ctrlData.update({pos: [x,y,z]});
                            return;
                        }
                        z += 1;
                    }
                    z = ctrlPos.z - 11;
                    y += 1;
                }
                y = ctrlPos.y - 11;
                x += 1;
            }
        }
        if (!isNull(ctrlData.pos) && ctrl.world.getBlock(ctrlData.pos[0],ctrlData.pos[1],ctrlData.pos[2]).definition.id == "modularmachinery:blood_altar_factory_controller") {
            val altar = MachineController.getControllerAt(ctrl.world,ctrlData.pos[0],ctrlData.pos[1],ctrlData.pos[2]);
            val xj = isNull(altar.customData.rune) ? 0 : altar.customData.rune[3] as int;
            ctrl.customData = ctrlData.update({xj: xj});
        }
    }
});

MMEvents.onControllerGUIRender("well_of_suffering", function(event as ControllerGUIRenderEvent) {
    var info as string[] = [
        "§a///数字化苦难之井控制面板///",
        "§a机器名称：§eLV3 - 数字化苦难之井"
    ];
    val ctrl = event.controller;
    val data = ctrl.customData;
    if (!isNull(data.pos) && ctrl.world.getBlock(data.pos[0], data.pos[1], data.pos[2]).definition.id == "modularmachinery:blood_altar_factory_controller") {
        info += "§a绑定血之祭坛控制器坐标：§e" ~ data.pos[0] as string ~ ", " ~ data.pos[1] as string ~ ", " ~ data.pos[2] as string;
        info += "§a献祭符文数：§e" ~ (isNull(data.xj) ? 0 : data.xj) as string;
        info += "§a当前运行模式：§e" ~ modeList[ctrl.getControllerMode("模式")];
        info += "§a耗电倍率：§e" ~ addCommas(isNull(data.xj) ? 1 : (data.xj * data.xj)) as string ~ "x";
        info += "§a单次产出：§e" ~ addCommas(outputValue(data).toStringScale0()) ~ "mB";
    } else {
        info += "§c半径11格范围内未找到血之祭坛控制器";
    }
    event.extraInfo = info;
});

RecipeBuilder.newBuilder("fluid", "well_of_suffering", 20)
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val thread = event.factoryRecipeThread;
        var data = ctrl.customData;
        var xj = max(isNull(data.xj) ? 0 : data.xj as int, 1);
        val LE = ((outputValue(data) * IBigDecimal.create("0.25")).toStringScale0() as float);
        thread.addModifier("rf_input", RecipeModifierBuilder.create("modularmachinery:energy", "input", (xj * xj), 1, false).build());
        thread.addModifier("fluid_output", RecipeModifierBuilder.create("modularmachinery:fluid", "output", LE / 5000.0f, 1, false).build());
    })
    .addEnergyPerTickInput(1000)
    .addFluidOutput(<liquid:lifeessence> * 5000)
    .addRecipeTooltip("§9需要半径11格内存在模块化血之祭坛控制器")
    .addRecipeTooltip("§9耗电倍率：§e献祭符文数 ^ 2")
    .addRecipeTooltip("§9产出倍率：§e5,000 * 1.05 ^ 献祭符文数§9(最高200)")
    .addRecipeTooltip("§9超出§e200§9个献祭符文时，每个超出的符文改为§e+4,000,000§9产出")
    .addRecipeTooltip("§9输出至输出仓模式仅有§e25%§9产出")
    .addRecipeTooltip("§9在控制器内切换模式")
    .addModeSelect("模式", 0)
    .setThreadName("苦难之井模块")
    .build();

RecipeBuilder.newBuilder("ctrl", "well_of_suffering", 20)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        if (isNull(event.controller.customData.pos) || event.controller.world.getBlock(event.controller.customData.pos[0], event.controller.customData.pos[1], event.controller.customData.pos[2]).definition.id != "modularmachinery:blood_altar_factory_controller") {
            event.setFailed("§c未绑定血之祭坛控制器");
        }
    })
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val thread = event.factoryRecipeThread;
        val ctrl = event.controller;
        val data = ctrl.customData;
        val xj = max((isNull(data.xj) ? 0 : data.xj as int), 1);
        thread.addModifier("rf_input", RecipeModifierBuilder.create("modularmachinery:energy", "input", (xj * xj), 1, false).build());
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val xj = (isNull(data.xj) ? 0 : data.xj as int);
        val altar = MachineController.getControllerAt(ctrl.world, data.pos[0], data.pos[1], data.pos[2]);
        val LE = IBigInteger.create(outputValue(data).toStringScale0());
        val newStoredLE = (getStoredAltarLP(altar) + LE).min(IBigInteger.create(altar.getAltarCapacity()));
        setStoredAltarLP(altar, newStoredLE);
    })
    .addEnergyPerTickInput(1000)
    .setThreadName("苦难之井模块")
    .addModeSelect("模式", 1)
    .setLoadJEI(false)
    .build();