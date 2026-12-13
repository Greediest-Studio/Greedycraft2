#priority 3000

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import mods.avaritia.ExtremeCrafting;
import mods.avaritia.Compressor;
import mods.ctintegration.util.RecipePattern;
import mods.extendedcrafting.TableCrafting;

TableCrafting.addShaped(0, <denseneutroncollectors:double_compressed_neutron_collector>, [
	[null, null, <ore:ingotProtonium>, <ore:ingotProtonium>, <ore:ingotProtonium>, null, null], 
	[null, <ore:ingotIron>, <ore:nuggetCosmicNeutronium>, <ore:nuggetCosmicNeutronium>, <ore:nuggetCosmicNeutronium>, <ore:ingotIron>, null], 
	[<ore:ingotProtonium>, <ore:nuggetCosmicNeutronium>, <ore:ingotIron>, <ore:nuggetCosmicNeutronium>, <ore:ingotIron>, <ore:nuggetCosmicNeutronium>, <ore:ingotProtonium>], 
	[<ore:ingotProtonium>, <ore:nuggetCosmicNeutronium>, <ore:nuggetCosmicNeutronium>, <denseneutroncollectors:compressed_neutron_collector>, <ore:nuggetCosmicNeutronium>, <ore:nuggetCosmicNeutronium>, <ore:ingotProtonium>], 
	[<ore:ingotProtonium>, <ore:nuggetCosmicNeutronium>, <ore:ingotIron>, <ore:nuggetCosmicNeutronium>, <ore:ingotIron>, <ore:nuggetCosmicNeutronium>, <ore:ingotProtonium>], 
	[null, <ore:ingotIron>, <ore:nuggetCosmicNeutronium>, <ore:nuggetCosmicNeutronium>, <ore:nuggetCosmicNeutronium>, <ore:ingotIron>, null], 
	[null, null, <ore:ingotProtonium>, <ore:ingotProtonium>, <ore:ingotProtonium>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <extendedcrafting:storage:3>, [
	[<avaritia:resource>, <ore:ingotSignalum>, <ore:ingotSignalum>, <extendedcrafting:material:7>, <ore:ingotSignalum>, <ore:ingotSignalum>, <avaritia:resource>], 
	[<ore:ingotSignalum>, <avaritia:resource>, <ore:ingotLumium>, <ore:ingotLumium>, <ore:ingotLumium>, <avaritia:resource>, <ore:ingotSignalum>], 
	[<ore:ingotSignalum>, <ore:ingotLumium>, <avaritia:resource>, <avaritia:resource>, <avaritia:resource>, <ore:ingotLumium>, <ore:ingotSignalum>], 
	[<avaritia:resource>, <ore:ingotLumium>, <avaritia:resource>, <ore:blockFusionMatrix>, <avaritia:resource>, <ore:ingotLumium>, <avaritia:resource>], 
	[<ore:ingotSignalum>, <ore:ingotLumium>, <avaritia:resource>, <avaritia:resource>, <avaritia:resource>, <ore:ingotLumium>, <ore:ingotSignalum>], 
	[<ore:ingotSignalum>, <avaritia:resource>, <ore:ingotLumium>, <ore:ingotLumium>, <ore:ingotLumium>, <avaritia:resource>, <ore:ingotSignalum>], 
	[<avaritia:resource>, <ore:ingotSignalum>, <ore:ingotSignalum>, <extendedcrafting:material:7>, <ore:ingotSignalum>, <ore:ingotSignalum>, <avaritia:resource>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <twilightforest:giant_obsidian>, [
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[<ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, <ore:obsidian>, null], 
	[null, null, null, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <twilightforest:giant_cobblestone>, [
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[<ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, <ore:cobblestone>, null], 
	[null, null, null, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <twilightforest:giant_log>, [
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[<ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, <ore:plankWood>, null], 
	[null, null, null, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <twilightforest:giant_leaves>, [
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[<ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, <ore:treeLeaves>, null], 
	[null, null, null, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:scientificite_mirror>, [
	[null, null, null, <ore:ingotCreativeAlloy>, null, null, null], 
	[null, null, <ore:ingotCosmilite>, <ore:blockGlass>, <ore:ingotCosmilite>, null, null], 
	[null, <ore:ingotCrystalMatrix>, <ore:blockGlass>, <ore:ingotScientificite>, <ore:blockGlass>, <ore:ingotCrystalMatrix>, null], 
	[null, <ore:ingotCrystalMatrix>, <ore:ingotScientificite>, <ore:circuitArcane>, <ore:ingotScientificite>, <ore:ingotCrystalMatrix>, null], 
	[null, <ore:ingotCrystalMatrix>, <ore:blockGlass>, <ore:ingotScientificite>, <ore:blockGlass>, <ore:ingotCrystalMatrix>, null], 
	[null, null, <ore:ingotCosmilite>, <ore:blockGlass>, <ore:ingotCosmilite>, null, null], 
	[null, null, null, <ore:ingotCreativeAlloy>, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:balance_core> * 2, [
	[null, null, <ore:ingotDullium>, <thermalexpansion:florb>, <ore:ingotDullium>, null, null], 
	[null, <thermalexpansion:florb>, <ore:ingotDullium>, <ore:ingotGelidEnderium>, <ore:ingotDullium>, <thermalexpansion:florb>, null], 
	[<ore:ingotDullium>, <ore:ingotDullium>, <ore:ingotDecurrium>, <ore:ingotDecurrium>, <ore:ingotDecurrium>, <ore:ingotDullium>, <ore:ingotDullium>], 
	[<thermalexpansion:florb>, <ore:ingotGelidEnderium>, <ore:ingotDecurrium>, <ore:ingotBalancedMatrix>, <ore:ingotDecurrium>, <ore:ingotGelidEnderium>, <thermalexpansion:florb>], 
	[<ore:ingotDullium>, <ore:ingotDullium>, <ore:ingotDecurrium>, <ore:ingotDecurrium>, <ore:ingotDecurrium>, <ore:ingotDullium>, <ore:ingotDullium>], 
	[null, <thermalexpansion:florb>, <ore:ingotDullium>, <ore:ingotGelidEnderium>, <ore:ingotDullium>, <thermalexpansion:florb>, null], 
	[null, null, <ore:ingotDullium>, <thermalexpansion:florb>, <ore:ingotDullium>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:orichalcos_fusionplate>, [
	[null, null, null, <ore:nuggetEverite>, null, null, null], 
	[null, null, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, null, null], 
	[null, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, null], 
	[<ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:ingotOrichalcos>, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>], 
	[null, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, null], 
	[null, null, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, null, null], 
	[null, null, null, <ore:nuggetEverite>, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:elementium_fusionplate>, [
	[null, null, null, <ore:nuggetEverite>, null, null, null], 
	[null, null, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, null, null], 
	[null, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, null], 
	[<ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:ingotElementium>, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>], 
	[null, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, null], 
	[null, null, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, null, null], 
	[null, null, null, <ore:nuggetEverite>, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:manasteel_fusionplate>, [
	[null, null, null, <ore:nuggetEverite>, null, null, null], 
	[null, null, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, null, null], 
	[null, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, null], 
	[<ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:ingotManasteel>, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>], 
	[null, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, <ore:ingotGold>, <ore:nuggetEverite>, null], 
	[null, null, <ore:nuggetEverite>, <ore:nuggetEverite>, <ore:nuggetEverite>, null, null], 
	[null, null, null, <ore:nuggetEverite>, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:betweenland_rune>, [
	[null, null, null, null, <ore:ingotOrichalcos>, <ore:ingotBalancedMatrix>, null], 
	[<ore:ingotBalancedMatrix>, <ore:blockEugardite>, <ore:ingotOrichalcos>, <ore:ingotOrichalcos>, <ore:blockEugardite>, <ore:blockEugardite>, null], 
	[<ore:ingotOrichalcos>, <ore:blockEugardite>, <ore:blockCorbite>, <ore:blockEucite>, <ore:blockCorbite>, <ore:ingotOrichalcos>, null], 
	[null, <ore:ingotOrichalcos>, <ore:blockEucite>, <ore:blockCosmilite>, <ore:blockEucite>, <ore:ingotOrichalcos>, null], 
	[null, <ore:ingotOrichalcos>, <ore:blockCorbite>, <ore:blockEucite>, <ore:blockCorbite>, <ore:blockEugardite>, <ore:ingotOrichalcos>], 
	[null, <ore:blockEugardite>, <ore:blockEugardite>, <ore:ingotOrichalcos>, <ore:ingotOrichalcos>, <ore:blockEugardite>, <ore:ingotBalancedMatrix>], 
	[null, <ore:ingotBalancedMatrix>, <ore:ingotOrichalcos>, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:gloomy_passport>, [
	[null, null, <ore:ingotDullium>, <ore:ingotDullium>, <ore:ingotDullium>, null, null], 
	[<ore:ingotDullium>, <ore:ingotDullium>, <ore:ingotWigthium>, <ore:gemDark>, <ore:gemDark>, <ore:ingotDullium>, <ore:ingotDullium>], 
	[<ore:ingotDullium>, <ore:gemDark>, <ore:ingotWigthium>, <ore:ingotWigthium>, <ore:ingotCrimsonite>, <ore:gemDark>, <ore:ingotDullium>], 
	[<ore:ingotDullium>, <ore:gemDark>, <ore:ingotWigthium>, <additions:slate_7>, <ore:ingotWigthium>, <ore:gemDark>, <ore:ingotDullium>], 
	[null, <ore:ingotDullium>, <ore:ingotCrimsonite>, <ore:ingotWigthium>, <ore:ingotWigthium>, <ore:ingotDullium>, null], 
	[null, <ore:ingotDullium>, <ore:ingotDullium>, <ore:gemDark>, <ore:ingotWigthium>, <ore:ingotDullium>, null], 
	[null, null, null, <ore:ingotDullium>, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:soul_stealer_scroll>, [
	[null, null, null, null, null, null, null], 
	[<ore:ingotSanite>, null, null, null, null, null, <ore:ingotSanite>], 
	[<ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>], 
	[<ore:ingotAbyssalnite>, <ore:ingotCthulhurite>, <ore:gemValonite>, <gct_additions:essence_of_warped_ruin>, <ore:gemValonite>, <ore:ingotCthulhurite>, <ore:ingotAbyssalnite>], 
	[<ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>, <ore:ingotAbyssalnite>], 
	[<ore:ingotSanite>, null, null, null, null, null, <ore:ingotSanite>], 
	[null, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShapeless(0, <gct_additions:shalloite> * 48, [<ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:gemEnderBiotite>, <ore:nuggetFinallium>]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:abyss_wand>, [
	[null, null, null, null, <gct_additions:shoggoth_complex_crystal>, <ore:ingotAdaminite>, <abyssalcraft:oc>], 
	[null, null, null, null, <ore:ingotAdaminite>, <abyssalcraft:oc>, <ore:ingotAdaminite>], 
	[null, null, null, <gct_additions:shoggoth_complex_crystal>, <ore:ingotAbyssine>, <ore:ingotAdaminite>, <gct_additions:shoggoth_complex_crystal>], 
	[null, null, <gct_additions:shoggoth_complex_crystal>, <ore:ingotFinallium>, <gct_additions:shoggoth_complex_crystal>, null, null], 
	[null, <gct_additions:shoggoth_complex_crystal>, <thaumicrestoration:block_crystal>.withTag({aspect: "cthulhu"}), <gct_additions:shoggoth_complex_crystal>, null, null, null], 
	[<gct_additions:shoggoth_complex_crystal>, <thaumicrestoration:block_crystal>.withTag({aspect: "cthulhu"}), <gct_additions:shoggoth_complex_crystal>, null, null, null, null], 
	[<thaumicrestoration:block_crystal>.withTag({aspect: "cthulhu"}), <gct_additions:shoggoth_complex_crystal>, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:modular_dimensional_magnifier>, [
	[null, null, null, <ore:blockGlassOrange>, <ore:nuggetDimesium>, <ore:ingotDimesium>, <ore:nuggetDimesium>], 
	[null, null, null, <ore:blockGlassOrange>, <ore:ingotDimesium>, <ore:blockDimesium>, <ore:ingotDimesium>], 
	[null, null, null, <ore:blockGlassOrange>, <ore:nuggetDimesium>, <ore:ingotDimesium>, <ore:nuggetDimesium>], 
	[null, null, null, <ore:rodBninz>, <ore:blockGlassOrange>, <ore:blockGlassOrange>, <ore:blockGlassOrange>], 
	[null, null, <ore:rodBligtz>, null, null, null, null], 
	[null, <ore:rodBthdz>, null, null, null, null, null], 
	[<ore:rodBnatuz>, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:upgrade_output>, [
	[null, null, <ore:ingotNiobiumTitanium>, <ore:ingotNiobiumTitanium>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[null, <ore:modularUpgradeEnergy>, <ore:ingotPorpezite>, <ore:ingotPorpezite>, <ore:ingotPorpezite>, <ore:ingotCrystalMatrix>, <ore:plateZincargentum>], 
	[<ore:ingotNiobiumTitanium>, <ore:ingotPorpezite>, <ore:ingotCrystalMatrix>, <ore:ingotPorpezite>, <ore:ingotCrystalMatrix>, <ore:ingotPorpezite>, <ore:plateZincargentum>], 
	[<ore:ingotNiobiumTitanium>, <ore:ingotPorpezite>, <ore:ingotPorpezite>, <ore:blockFlux>, <ore:ingotPorpezite>, <ore:ingotPorpezite>, <ore:ingotNiobiumTitanium>], 
	[<ore:plateZincargentum>, <ore:ingotPorpezite>, <ore:ingotCrystalMatrix>, <ore:ingotPorpezite>, <ore:ingotCrystalMatrix>, <ore:ingotPorpezite>, <ore:ingotNiobiumTitanium>], 
	[<ore:plateZincargentum>, <ore:ingotCrystalMatrix>, <ore:ingotPorpezite>, <ore:ingotPorpezite>, <ore:ingotPorpezite>, <ore:modularUpgradeEnergy>, null], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:ingotNiobiumTitanium>, <ore:ingotNiobiumTitanium>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:brain_container>, [
	[<ore:ingotFinallium>, <ore:barsIron>, <ore:barsIron>, <ore:barsIron>, <ore:barsIron>, <ore:barsIron>, <ore:ingotFinallium>], 
	[<ore:barsIron>, <ore:blockGlassHardened>, <ore:circuitDreamic>, <ore:circuitArcane>, <ore:circuitDreamic>, <ore:blockGlassHardened>, <ore:barsIron>], 
	[<ore:barsIron>, <ore:blockSanite>, <ore:blockGlassHardened>, <ore:blockGlassHardened>, <ore:blockGlassHardened>, <ore:blockSanite>, <ore:barsIron>], 
	[<ore:barsIron>, <ore:blockSanite>, <ore:ingotAbyssine>, <additions:consciousness_brain_mk1>, <ore:ingotAbyssine>, <ore:blockSanite>, <ore:barsIron>], 
	[<ore:barsIron>, <ore:blockSanite>, <ore:blockGlassHardened>, <ore:blockGlassHardened>, <ore:blockGlassHardened>, <ore:blockSanite>, <ore:barsIron>], 
	[<ore:barsIron>, <ore:blockGlassHardened>, <ore:circuitDreamic>, <thermaldynamics:duct_16:7>, <ore:circuitDreamic>, <ore:blockGlassHardened>, <ore:barsIron>], 
	[<ore:ingotFinallium>, <ore:barsIron>, <ore:barsIron>, <thermaldynamics:duct_16:7>, <ore:barsIron>, <ore:barsIron>, <ore:ingotFinallium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:final_scythe>, [
	[null, null, <ore:ingotFinallium>, <ore:ingotFinallium>, <ore:ingotFinallium>, <ore:ingotUndead>, null], 
	[<ore:ingotEugardite>, <ore:ingotEugardite>, null, null, <ore:ingotUndead>, <ore:ingotGhostMetal>, <ore:ingotUndead>], 
	[null, null, null, null, <bloodarsenal:base_item:1>, <ore:ingotUndead>, null], 
	[null, null, null, <bloodarsenal:base_item:1>, null, null, null], 
	[null, null, <bloodarsenal:base_item:1>, null, null, null, null], 
	[null, <bloodarsenal:base_item:1>, null, null, null, null, null], 
	[<bloodarsenal:base_item:1>, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:finallium_container>, [
	[<gct_additions:shalloite_block>, <gct_additions:shalloite_block>, null, <ore:ingotOrderedMetal>, null, <gct_additions:shalloite_block>, <gct_additions:shalloite_block>], 
	[<gct_additions:shalloite_block>, <additions:dragonbone_block_mixed>, <additions:dragonbone_block_mixed>, <ore:ingotFinallium>, <additions:dragonbone_block_mixed>, <additions:dragonbone_block_mixed>, <gct_additions:shalloite_block>], 
	[null, <additions:dragonbone_block_mixed>, <gct_additions:shalloite_block>, <ore:stoneOrdered>, <gct_additions:shalloite_block>, <additions:dragonbone_block_mixed>, null], 
	[<ore:ingotOrderedMetal>, <ore:ingotFinallium>, <ore:stoneOrdered>, <additions:dragonbone_block_mixed>, <ore:stoneOrdered>, <ore:ingotFinallium>, <ore:ingotOrderedMetal>], 
	[null, <additions:dragonbone_block_mixed>, <gct_additions:shalloite_block>, <ore:stoneOrdered>, <gct_additions:shalloite_block>, <additions:dragonbone_block_mixed>, null], 
	[<gct_additions:shalloite_block>, <additions:dragonbone_block_mixed>, <additions:dragonbone_block_mixed>, <ore:ingotFinallium>, <additions:dragonbone_block_mixed>, <additions:dragonbone_block_mixed>, <gct_additions:shalloite_block>], 
	[<gct_additions:shalloite_block>, <gct_additions:shalloite_block>, null, <ore:ingotOrderedMetal>, null, <gct_additions:shalloite_block>, <gct_additions:shalloite_block>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:order_wand>, [
	[null, null, <ore:ingotStarAlloy>, <ore:ingotStarAlloy>, null, null, <ore:ingotStarAlloy>], 
	[null, null, null, null, <ore:coreEpic>, <ore:ingotPruified>, null], 
	[null, null, null, null, <ore:ingotArimite>, <ore:coreOrdered>, <ore:ingotStarAlloy>], 
	[null, null, <ore:blockPhotonium>, <ore:ingotStarAlloy>, null, null, <ore:ingotStarAlloy>], 
	[null, <additions:matter_block>, <ore:stoneOrdered>, <ore:blockShadowium>, null, <ore:ingotStarAlloy>, null], 
	[null, <ore:blockPhotonium>, <additions:matter_block>, null, null, null, null], 
	[<ore:blockPhotonium>, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:eye_of_rules>, [
	[null, null, <ore:ingotCosmilite>, <ore:ingotCosmilite>, <ore:ingotCosmilite>, null, null], 
	[null, <ore:ingotCosmilite>, <ore:ingotFinallium>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:ingotCosmilite>, null], 
	[<ore:ingotCosmilite>, <ore:ingotFinallium>, <abyssalcraft:eoa>, <ore:ingotFinallium>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:ingotCosmilite>], 
	[<ore:ingotCosmilite>, <ore:scaleDragonOrder>, <ore:ingotFinallium>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:ingotCosmilite>], 
	[<ore:ingotCosmilite>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:ingotCosmilite>], 
	[null, <ore:ingotCosmilite>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:scaleDragonOrder>, <ore:ingotCosmilite>, null], 
	[null, null, <ore:ingotCosmilite>, <ore:ingotCosmilite>, <ore:ingotCosmilite>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:decode_part>, [
	[null, <ore:blockModularium>, null, <ore:blockModularium>, null, <ore:blockModularium>, null], 
	[<ore:blockModularium>, <ore:blockLumium>, <ore:blockModularium>, <ore:blockScientificite>, <ore:blockModularium>, <ore:blockLumium>, <ore:blockModularium>], 
	[null, <ore:blockModularium>, null, <ore:blockModularium>, null, <ore:blockModularium>, null], 
	[<ore:blockModularium>, <ore:blockScientificite>, <ore:blockModularium>, <additions:logic_processor_3>, <ore:blockModularium>, <ore:blockScientificite>, <ore:blockModularium>], 
	[null, <ore:blockModularium>, null, <ore:blockModularium>, null, <ore:blockModularium>, null], 
	[<ore:blockModularium>, <ore:blockLumium>, <ore:blockModularium>, <ore:blockScientificite>, <ore:blockModularium>, <ore:blockLumium>, <ore:blockModularium>], 
	[null, <ore:blockModularium>, null, <ore:blockModularium>, null, <ore:blockModularium>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <teslacorelib:machine_case> * 4, [
	[<ore:ingotExtreme>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:ingotExtreme>], 
	[<ore:itemRubber>, <ore:ingotZirconiumMolybdenum>, <ore:ingotZirconiumMolybdenum>, <ore:ingotNiobiumTitanium>, <ore:ingotZirconiumMolybdenum>, <ore:ingotZirconiumMolybdenum>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:ingotZirconiumMolybdenum>, <ore:ingotExtreme>, <ore:ingotNiobiumTitanium>, <ore:ingotExtreme>, <ore:ingotZirconiumMolybdenum>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:ingotNiobiumTitanium>, <ore:ingotNiobiumTitanium>, <ore:ingotNiobiumTitanium>, <ore:ingotNiobiumTitanium>, <ore:ingotNiobiumTitanium>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:ingotZirconiumMolybdenum>, <ore:ingotExtreme>, <ore:ingotNiobiumTitanium>, <ore:ingotExtreme>, <ore:ingotZirconiumMolybdenum>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:ingotZirconiumMolybdenum>, <ore:ingotZirconiumMolybdenum>, <ore:ingotNiobiumTitanium>, <ore:ingotZirconiumMolybdenum>, <ore:ingotZirconiumMolybdenum>, <ore:itemRubber>], 
	[<ore:ingotExtreme>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:ingotExtreme>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <industrialforegoing:laser_drill>, [
	[<ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <industrialforegoing:laser_lens>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:gearCrystalMatrix>, <ore:blockBlueAlloy>, <tiths:block_consolidated_glass>, <ore:blockBlueAlloy>, <ore:gearCrystalMatrix>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:blockBlueAlloy>, <ore:gearCrystalMatrix>, null, <ore:gearCrystalMatrix>, <ore:blockBlueAlloy>, <ore:itemRubber>], 
	[<industrialforegoing:laser_lens>, <tiths:block_consolidated_glass>, null, <ore:circuitDreamic>, null, <tiths:block_consolidated_glass>, <industrialforegoing:laser_lens>], 
	[<ore:itemRubber>, <ore:blockBlueAlloy>, <ore:gearCrystalMatrix>, null, <ore:gearCrystalMatrix>, <ore:blockBlueAlloy>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:gearCrystalMatrix>, <ore:blockBlueAlloy>, <tiths:block_consolidated_glass>, <ore:blockBlueAlloy>, <ore:gearCrystalMatrix>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <industrialforegoing:laser_lens>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <industrialforegoing:laser_base>, [
	[<ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:blockRefinedGlowstone>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:gearExtreme>, <ore:gearExtreme>, <ore:blockRefinedGlowstone>, <ore:gearExtreme>, <ore:gearExtreme>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:gearExtreme>, <industrialforegoing:laser_lens:15>, <ore:circuitArcane>, <industrialforegoing:laser_lens:15>, <ore:gearExtreme>, <ore:itemRubber>], 
	[<ore:blockRefinedGlowstone>, <ore:blockRefinedGlowstone>, <ore:circuitArcane>, <industrialforegoing:laser_lens_inverted:15>, <ore:circuitArcane>, <ore:blockRefinedGlowstone>, <ore:blockRefinedGlowstone>], 
	[<ore:itemRubber>, <ore:gearExtreme>, <industrialforegoing:laser_lens:15>, <ore:circuitArcane>, <industrialforegoing:laser_lens:15>, <ore:gearExtreme>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:gearExtreme>, <ore:gearExtreme>, <ore:blockRefinedGlowstone>, <ore:gearExtreme>, <ore:gearExtreme>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>, <ore:blockRefinedGlowstone>, <ore:itemRubber>, <ore:itemRubber>, <ore:itemRubber>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <minecraft:bedrock> * 2, [
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>], 
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>], 
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>], 
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>], 
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>], 
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>], 
	[<ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>, <ore:gemBedrockBroken>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <embers:mixer>, [
	[null, <ore:ingotThermallite>, <embers:archaic_bricks>, <embers:mech_core>, <embers:archaic_bricks>, <ore:ingotThermallite>, null], 
	[<ore:ingotThermallite>, <embers:mech_core>, <ore:blockWolframium>, <ore:ingotMithminite>, <ore:blockWolframium>, <embers:mech_core>, <ore:ingotThermallite>], 
	[<embers:archaic_bricks>, <ore:blockWolframium>, <embers:mech_core>, <ore:blockWolframium>, <embers:mech_core>, <ore:blockWolframium>, <embers:archaic_bricks>], 
	[<embers:mech_core>, <ore:ingotMithminite>, <ore:blockWolframium>, <embers:ancient_motive_core>, <ore:blockWolframium>, <ore:ingotMithminite>, <embers:mech_core>], 
	[<embers:archaic_bricks>, <ore:blockWolframium>, <embers:mech_core>, <ore:blockWolframium>, <embers:mech_core>, <ore:blockWolframium>, <embers:archaic_bricks>], 
	[<ore:ingotThermallite>, <embers:mech_core>, <ore:blockWolframium>, <ore:ingotMithminite>, <ore:blockWolframium>, <embers:mech_core>, <ore:ingotThermallite>], 
	[null, <ore:ingotThermallite>, <embers:archaic_bricks>, <embers:mech_core>, <embers:archaic_bricks>, <ore:ingotThermallite>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <embers:ember_activator>, [
	[null, null, null, null, null, null, null], 
	[null, null, null, <embers:archaic_bricks>, null, null, null], 
	[null, <embers:archaic_bricks>, <embers:archaic_bricks>, <ore:ingotCursium>, <embers:archaic_bricks>, <embers:archaic_bricks>, null], 
	[null, <embers:archaic_bricks>, <minecraft:furnace>, <embers:archaic_bricks>, <minecraft:furnace>, <embers:archaic_bricks>, null], 
	[null, <embers:mech_accessor>, <minecraft:furnace>, <embers:mech_core>, <minecraft:furnace>, <embers:mech_accessor>, null], 
	[null, <embers:archaic_bricks>, <minecraft:furnace>, <ore:blockThermallite>, <minecraft:furnace>, <embers:archaic_bricks>, null], 
	[<ore:blockCaminite>, <ore:blockCaminite>, <ore:blockCaminite>, <ore:blockCaminite>, <ore:blockCaminite>, <ore:blockCaminite>, <ore:blockCaminite>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gctcore:crimson_anchor>, [
	[null, null, <ore:blockRubium>, null, null, <ore:ingotBloodySpironium>, null], 
	[null, <ore:blockRubium>, null, null, <ore:ingotBloodySpironium>, <ore:ingotHexacite>, <ore:ingotBloodySpironium>], 
	[null, <ore:blockRubium>, null, null, <ore:blockLosessium>, <ore:ingotBloodySpironium>, null], 
	[null, <ore:blockRubium>, null, <ore:blockLosessium>, null, null, null], 
	[null, <ore:blockLegendite>, <ore:blockLegendite>, null, null, null, <ore:blockRubium>], 
	[null, <ore:blockLegendite>, <ore:blockLegendite>, <ore:blockRubium>, <ore:blockRubium>, <ore:blockRubium>, null], 
	[<ore:blockRubium>, null, null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <endexpansion:key>, [
	[null, null, null, <ore:ingotBreedum>, null, null, null], 
	[null, null, <ore:ingotBreedum>, <ore:ingotEldritchSteel>, <ore:ingotBreedum>, null, null], 
	[null, null, <ore:ingotBreedum>, <ore:ingotEldritchSteel>, <ore:ingotBreedum>, null, null], 
	[null, null, null, <ore:ingotBreedum>, null, null, null], 
	[null, null, null, <ore:blockThallasium>, null, null, null], 
	[null, null, null, <ore:blockThallasium>, <moretcon:compositeenderexamite>, null, null], 
	[null, null, null, <ore:blockThallasium>, <moretcon:compositeenderexamite>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <endexpansion:ash_key>, [
	[null, <ore:ingotFinallium>, <ore:blockOctine>, <ore:blockOctine>, null, <ore:blockHarcadium>, null], 
	[null, <ore:blockOctine>, <ore:blockThallasium>, <ore:blockThallasium>, <ore:blockOctine>, null, null], 
	[null, <ore:blockOctine>, <ore:blockThallasium>, <ore:blockThallasium>, <ore:blockOctine>, null, null], 
	[null, null, <ore:blockOctine>, <ore:blockOctine>, null, <ore:blockHarcadium>, null], 
	[null, null, null, <ore:blockDraconiumAwakened>, null, null, null], 
	[null, null, null, <ore:blockDraconiumAwakened>, <moretcon:compositeenderexamite>, null, null], 
	[null, null, null, <ore:blockDraconiumAwakened>, <moretcon:compositeenderexamite>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gaiapro:cerlinite_calling>, [
	[<ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>], 
	[<ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:gemCerlinite>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>], 
	[null, <ore:ingotMithrillium>, <ore:ingotKianate>, <ore:ingotKianate>, <ore:ingotKianate>, <ore:ingotMithrillium>, null], 
	[null, <ore:gemCerlinite>, <ore:ingotKianate>, <extrabotany:material:6>, <ore:ingotKianate>, <ore:gemCerlinite>, null], 
	[null, <ore:ingotMithrillium>, <ore:ingotKianate>, <ore:ingotKianate>, <ore:ingotKianate>, <ore:ingotMithrillium>, null], 
	[<ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:gemCerlinite>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>], 
	[<ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>, <ore:blockManarium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:engineering_press_4>, [
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <additions:engineering_press_3>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>, null], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:logic_press_4>, [
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <additions:logic_press_3>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>, null], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:calculation_press_4>, [
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <additions:calculation_press_3>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>, null], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:cd_chalcogenite_press>, [
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <additions:ga_in_p2_press>, <ore:ingotPrimordialExtended>, <ore:ingotPrimordialExtended>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBreedum>, <ore:ingotBreedum>, <ore:ingotPrimordialExtended>, <ore:ingotBreedum>, <ore:ingotBoundlessAlloy>, null], 
	[<ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, <ore:ingotBoundlessAlloy>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <da:frost_locator>, [
	[null, null, null, <ore:ingotApathy>, null, null, null], 
	[null, null, null, <ore:ingotApathy>, null, null, null], 
	[null, null, <ore:ingotApathy>, <ore:gemSing>, <ore:ingotApathy>, null, null], 
	[<ore:ingotApathy>, <ore:ingotApathy>, <ore:gemSing>, <ore:netherStarWithered>, <ore:gemSing>, <ore:ingotApathy>, <ore:ingotApathy>], 
	[null, null, <ore:ingotApathy>, <ore:gemSing>, <ore:ingotApathy>, null, null], 
	[null, null, null, <ore:ingotApathy>, null, null, null], 
	[null, null, null, <ore:ingotApathy>, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:configurable_dimension_provider>, [
	[<ore:compressed2xModularium>, <ore:compressed1xModularium>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:compressed1xModularium>, <ore:compressed2xModularium>], 
	[<ore:compressed1xModularium>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:compressed1xModularium>], 
	[<ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>, <ore:ingotChloroplast>], 
	[<ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotChloroplast>, <modularmachineryaddons:blockdimensionproviderinput>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotChloroplast>], 
	[<ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>], 
	[<ore:compressed1xModularium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:ingotOceanium>, <ore:compressed1xModularium>], 
	[<ore:compressed2xModularium>, <ore:compressed1xModularium>, <ore:ingotOceanium>, <ore:ingotChloroplast>, <ore:ingotOceanium>, <ore:compressed1xModularium>, <ore:compressed2xModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:configurable_biome_provider>, [
	[<ore:compressed2xModularium>, <ore:compressed1xModularium>, <ore:ingotCrimsonite>, <ore:ingotCrimsonite>, <ore:ingotEarth>, <ore:compressed1xModularium>, <ore:compressed2xModularium>], 
	[<ore:compressed1xModularium>, <ore:ingotCrimsonite>, <ore:ingotCrimsonite>, <ore:ingotEarth>, <ore:ingotEarth>, <ore:ingotEarth>, <ore:compressed1xModularium>], 
	[<ore:ingotCrimsonite>, <ore:ingotCrimsonite>, <ore:ingotCrimsonite>, <ore:ingotCrimsonite>, <ore:ingotEarth>, <ore:ingotEarth>, <ore:ingotEarth>], 
	[<ore:ingotCompressite>, <ore:ingotCrimsonite>, <ore:ingotCompressite>, <modularmachineryaddons:blockbiomeproviderinput>, <ore:ingotEarth>, <ore:ingotTwilightCrystal>, <ore:ingotEarth>], 
	[<ore:ingotCompressite>, <ore:ingotCompressite>, <ore:ingotCompressite>, <ore:ingotTwilightCrystal>, <ore:ingotTwilightCrystal>, <ore:ingotTwilightCrystal>, <ore:ingotTwilightCrystal>], 
	[<ore:compressed1xModularium>, <ore:ingotCompressite>, <ore:ingotCompressite>, <ore:ingotCompressite>, <ore:ingotTwilightCrystal>, <ore:ingotTwilightCrystal>, <ore:compressed1xModularium>], 
	[<ore:compressed2xModularium>, <ore:compressed1xModularium>, <ore:ingotCompressite>, <ore:ingotTwilightCrystal>, <ore:ingotTwilightCrystal>, <ore:compressed1xModularium>, <ore:compressed2xModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:arcane_bomb>, [
	[<ore:ingotBotanicalAwakened>, <ore:ingotCursium>, null, null, null, <ore:ingotAbyssine>, <ore:ingotBotanicalAwakened>], 
	[<ore:ingotAbyssine>, <ore:ingotDawnstone>, <ore:blockUnstable>, <ore:blockUnstable>, <ore:blockUnstable>, <ore:ingotDawnstone>, <ore:ingotCursium>], 
	[null, <ore:blockUnstable>, <projecte:nova_cataclysm>, <gct_additions:further_soul>, <projecte:nova_cataclysm>, <ore:blockUnstable>, null], 
	[null, <ore:blockUnstable>, <gct_additions:further_soul>, <witherstormmod:formidibomb>, <gct_additions:further_soul>, <ore:blockUnstable>, null], 
	[null, <ore:blockUnstable>, <projecte:nova_cataclysm>, <gct_additions:further_soul>, <projecte:nova_cataclysm>, <ore:blockUnstable>, null], 
	[<ore:ingotCursium>, <ore:ingotDawnstone>, <ore:blockUnstable>, <ore:blockUnstable>, <ore:blockUnstable>, <ore:ingotDawnstone>, <ore:ingotAbyssine>], 
	[<ore:ingotBotanicalAwakened>, <ore:ingotAbyssine>, null, null, null, <ore:ingotCursium>, <ore:ingotBotanicalAwakened>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:far_realm_energy_extractor>, [
	[null, null, null, <gct_additions:plague_crystal_shard>, null, null, null], 
	[null, <ore:ingotBlackholeAlloy>, <ore:demonshard>, <gct_additions:plague_crystal_shard>, <ore:demonshard>, <ore:ingotBlackholeAlloy>, null], 
	[null, <ore:ingotBlackholeAlloy>, <ore:ingotAbyssine>, <ore:ingotAbyssine>, <ore:ingotAbyssine>, <ore:ingotBlackholeAlloy>, null], 
	[null, null, <ore:ingotMithminite>, <ore:ingotAbyssine>, <ore:ingotMithminite>, null, null], 
	[null, null, <ore:ingotMithminite>, <thaumicaugmentation:impetus_drainer>, <ore:ingotMithminite>, null, null], 
	[null, <ore:blockSanite>, <ore:blockSanite>, <gct_additions:warped_eye>, <ore:blockSanite>, <ore:blockSanite>, null], 
	[<gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:far_realm_converter>, [
	[null, <ore:blockPrimordialExtended>, <ore:blockPrimordialExtended>, <ore:ingotBloodySpironium>, <ore:blockPrimordialExtended>, <ore:blockPrimordialExtended>, null], 
	[<gct_additions:plagued_warprack>, <bloodmagic:arcane_ashes>, <bloodmagic:arcane_ashes>, <additions:energy_matter_core>, <bloodmagic:arcane_ashes>, <bloodmagic:arcane_ashes>, <gct_additions:plagued_warprack>], 
	[null, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <ore:ingotBloodySpironium>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, null], 
	[null, null, <ore:ingotMithminite>, <gct_additions:plague_crystal_shard>, <ore:ingotMithminite>, null, null], 
	[null, null, <ore:ingotMithminite>, <gct_additions:eye_of_abyss>, <ore:ingotMithminite>, null, null], 
	[null, <ore:blockSanite>, <ore:blockSanite>, <gct_additions:plague_crystal_shard>, <ore:blockSanite>, <ore:blockSanite>, null], 
	[<gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>, <gct_additions:plagued_warprack>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:far_realm_portal_diffuser>, [
	[null, null, null, <gct_additions:plague_crystal_shard>, null, null, null], 
	[null, null, <gct_additions:plague_crystal_shard>, <gct_additions:plague_crystal_shard>, <gct_additions:plague_crystal_shard>, null, null], 
	[<extendedcrafting:trimmed:4>, <ore:gemRemnant>, <ore:ingotAbyssine>, <gct_additions:plague_crystal_shard>, <ore:ingotAbyssine>, <ore:gemRemnant>, <extendedcrafting:trimmed:4>], 
	[<extendedcrafting:trimmed:4>, null, <ore:ingotAbyssine>, <astralsorcery:blockritualpedestal>, <ore:ingotAbyssine>, null, <extendedcrafting:trimmed:4>], 
	[<extendedcrafting:trimmed:4>, null, <ore:ingotAbyssine>, <ore:blockGlistenQuartzProcessed>, <ore:ingotAbyssine>, null, <extendedcrafting:trimmed:4>], 
	[null, <gct_additions:plagued_farstone>, <gct_additions:spellscarred_crystal>, <gct_additions:spellscarred_crystal>, <gct_additions:spellscarred_crystal>, <gct_additions:plagued_farstone>, null], 
	[<gct_additions:plagued_farstone>, <gct_additions:plagued_farstone>, <gct_additions:plagued_farstone>, <gct_additions:plagued_farstone>, <gct_additions:plagued_farstone>, <gct_additions:plagued_farstone>, <gct_additions:plagued_farstone>]
]);

