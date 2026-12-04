/*
 * This script is created for the GreedyCraft modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 1750

import mods.jaopca.JAOPCA;
import mods.mekanism.chemical.dissolution;
import mods.jei.JEI;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

MMEvents.onControllerGUIRender("factory_atomic_vibrator", function(event as ControllerGUIRenderEvent) {
    var info as string[] = ["§a///原子振荡工厂控制面板///", "§a机器名称：§eELYSIA工厂 - 原子振荡工厂"];
    info += ("§a附属模块：" ~ (event.controller.hasModule("advanced") ? "§e升级模块" : "§c无"));
    event.extraInfo = info;
});

MMEvents.onControllerGUIRender("factory_atomic_decayer", function(event as ControllerGUIRenderEvent) {
    var info as string[] = ["§a///原子衰变工厂控制面板///", "§a机器名称：§eELYSIA工厂 - 原子衰变工厂"];
    info += ("§a附属模块：" ~ (event.controller.hasModule("advanced") ? "§e升级模块" : "§c无"));
    event.extraInfo = info;
});

MMEvents.onControllerGUIRender("factory_atomic_acider", function(event as ControllerGUIRenderEvent) {
    var info as string[] = ["§a///原子酸腐工厂控制面板///", "§a机器名称：§eELYSIA工厂 - 原子酸腐工厂"];
    info += ("§a附属模块：" ~ (event.controller.hasModule("advanced") ? "§e升级模块" : "§c无"));
    event.extraInfo = info;
});

MachineModifier.setMaxThreads("factory_atomic_vibrator", 32);
MachineModifier.setMaxParallelism("factory_atomic_vibrator", 65536);

MachineModifier.setMaxThreads("factory_atomic_decayer", 32);
MachineModifier.setMaxParallelism("factory_atomic_decayer", 65536);

MachineModifier.setMaxThreads("factory_atomic_acider", 32);
MachineModifier.setMaxParallelism("factory_atomic_acider", 65536);

var Entries = JAOPCA.getMaterialsForType("INGOT");

function lowerCase(str as string) as string {
    var output as string = "";
    for letter in str.split("") {
        if ("ABCDEFGHIJKLMNOPQRSTUVWXYZ" has letter && output != "") {
            output = output + "_" + letter.toLowerCase();
        } else if ("ABCDEFGHIJKLMNOPQRSTUVWXYZ" has letter && output == "") {
            output = output + letter.toLowerCase();
        } else {
            output = output + letter;
        }
    }
    return output;
}

for EntryItem in Entries {
    if (banList has EntryItem.name) {
        continue;
    }
    if (EntryItem.getOreDictEntry("ingot").name != JAOPCA.getMaterial("CosmicNeutronium").getOreDictEntry("ingot").name) {
        var compoundStack = EntryItem.getItemStack("compound");

        if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Gold").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:gold>)) {
                dissolution.addRecipe(compoundStack, <gas:gold> * 200);
            }
        } else if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Iron").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:iron>)) {
                dissolution.addRecipe(compoundStack, <gas:iron> * 200);
            }
        } else if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Copper").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:copper>)) {
                dissolution.addRecipe(compoundStack, <gas:copper> * 200);
            }
        } else if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Silver").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:silver>)) {
                dissolution.addRecipe(compoundStack, <gas:silver> * 200);
            }
        } else if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Osmium").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:osmium>)) {
                dissolution.addRecipe(compoundStack, <gas:osmium> * 200);
            }
        } else if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Tin").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:tin>)) {
                dissolution.addRecipe(compoundStack, <gas:tin> * 200);
            }
        } else if (EntryItem.getOreDictEntry("ingot").name == JAOPCA.getMaterial("Lead").getOreDictEntry("ingot").name) {
            if (!isNull(compoundStack) && !isNull(<gas:lead>)) {
                dissolution.addRecipe(compoundStack, <gas:lead> * 200);
            }
        } else {
            var slurryGas = mods.mekanism.MekanismHelper.getGas("slurry_" + lowerCase(EntryItem.name));
            if (!isNull(compoundStack) && !isNull(slurryGas)) {
                dissolution.addRecipe(compoundStack, slurryGas * 200);
            }
        }

        var radiationStack = EntryItem.getItemStack("radiation");
        var puredStack = EntryItem.getItemStack("pured");

        if (!isNull(radiationStack) && !isNull(puredStack) && !isNull(compoundStack)) {
            RecipeBuilder.newBuilder("vib_" ~ lowerCase(EntryItem.name), "factory_atomic_vibrator", 40)
                .addFluidInput(<liquid:neutronium> * 576)
                .addItemInput(EntryItem.getOreDictEntry("ore"))
                .addEnergyPerTickInput(10000)
                .addItemOutput(radiationStack * 6)
                .setMaxThreads(1)
                .build();

            RecipeBuilder.newBuilder("vib2_" ~ lowerCase(EntryItem.name), "factory_atomic_vibrator", 8)
                .addFluidInput(<liquid:neutronium> * 96)
                .addItemInput(EntryItem.getOreDictEntry("starlight"))
                .addEnergyPerTickInput(10000)
                .addItemOutput(radiationStack)
                .setMaxThreads(1)
                .build();

            RecipeBuilder.newBuilder("dec_" ~ lowerCase(EntryItem.name), "factory_atomic_decayer", 10)
                .addItemInput(radiationStack)
                .addEnergyPerTickInput(40000)
                .addItemOutput(puredStack)
                .setMaxThreads(1)
                .build();

            RecipeBuilder.newBuilder("aci_" ~ lowerCase(EntryItem.name), "factory_atomic_acider", 15)
                .addFluidInput(<liquid:aqua_fluoride> * 100)
                .addItemInput(puredStack)
                .addEnergyPerTickInput(20000)
                .addItemOutput(compoundStack)
                .setMaxThreads(1)
                .build();
        }
    }
}

