/*
 * This script is created for the GreedyCraft Tweaks by mc_Edwin.
 */


#priority 50


import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.RecipeAdapterBuilder;

MMEvents.onControllerGUIRender("arcane_alchemical_pot", function(event as ControllerGUIRenderEvent) {
    var info as string[] = ["§a///奥术炼金釜控制面板///", "§a机器名称：§eLV3 - 奥术炼金釜"];
    event.extraInfo = info;
});

MachineModifier.setMaxThreads("arcane_alchemical_pot", 32);
MachineModifier.setMaxParallelism("arcane_alchemical_pot", 65536);
MachineModifier.setInternalParallelism("arcane_alchemical_pot", 1);

RecipeAdapterBuilder.create("arcane_alchemical_pot", "thaumcraft:whimcraft_crucible")
    .addEnergyPerTickInput(360)
    //.setMaxThreads(1)
    .build();

/*MMEvents.onMachinePreTick("arcane_alchemical_pot", function(event as MachineTickEvent) {
    if (!event.controller.hasModifier("arcane_alchemical_pot_speed")) {
        event.controller.addPermanentModifier("arcane_alchemical_pot_speed", RecipeModifierBuilder.create("modularmachinery:duration", "input", 0.04, 1, false).build());
    }
});*/