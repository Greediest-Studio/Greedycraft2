/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 800

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;

import mods.nuclearcraft.Melter;
import mods.nuclearcraft.ChemicalReactor;
import mods.nuclearcraft.Supercooler;
import mods.nuclearcraft.Electrolyzer;
import mods.nuclearcraft.Pressurizer;
import mods.nuclearcraft.RadiationScrubber;
import mods.nuclearcraft.Radiation;
import mods.nuclearcraft.Crystallizer;
import mods.nuclearcraft.Separator;
import mods.nuclearcraft.Enricher;
import mods.nuclearcraft.Centrifuge;
import mods.nuclearcraft.SaltMixer;
import mods.nuclearcraft.IngotFormer;
import mods.nuclearcraft.Infuser;
import mods.nuclearcraft.Registration;
import mods.nuclearcraft.Extractor;
import mods.nuclearcraft.MultiblockInfiltrator;
import mods.nuclearcraft.InfiltratorPressureFluid;
import mods.nuclearcraft.DecayHastener;
import mods.nuclearcraft.Assembler;
import mods.nuclearcraft.AlloyFurnace;
import mods.tconstruct.Alloy;
import mods.jaopca.JAOPCA;

import native.thelm.jaopca.materials.MaterialHandler;
import native.thelm.jaopca.materials.Material;
import native.vazkii.botania.api.BotaniaAPI;

var allSpecialFlowers as IIngredient = <botania:specialflower> as IIngredient;
var allSpecialFlowerSet as [string] = BotaniaAPI.getAllSubTiles();
for flowerName in allSpecialFlowerSet {
    allSpecialFlowers = allSpecialFlowers | <botania:specialflower>.withTag({type : flowerName});
}

val m as string = "m";
val u as string = "u";
val n as string = "n";
val p as string = "p";
val f as string = "f";
val a as string = "a";
val z as string = "z";

function number(base as double, SI as string) as double {
    if (SI == "m") {
        return base * 1.0E-3;
    } else if (SI == "u") {
        return base * 1.0E-6;
    } else if (SI == "n") {
        return base * 1.0E-9;
    } else if (SI == "p") {
        return base * 1.0E-12;
    } else if (SI == "f") {
        return base * 1.0E-15;
    } else if (SI == "a") {
        return base * 1.0E-18;
    } else if (SI == "z") {
        return base * 1.0E-21;
    }
}

MultiblockInfiltrator.removeAllRecipes();
InfiltratorPressureFluid.removeAll();

var GEM as int = 666;

var NaCl as IItemStack = <additions:sodium_chloride>;
var KCl as IItemStack = <additions:potassium_chloride>;
var RbCl as IItemStack = <additions:rubidium_chloride>;
var CsCl as IItemStack = <additions:cesium_chloride>;
var PtCl4 as IItemStack = <additions:platinum_chloride>;
var CaCl2 as IItemStack = <additions:calcium_chloride>;
var SrCl2 as IItemStack = <additions:strontium_chloride>;
var BaCl2 as IItemStack = <additions:barium_chloride>;
var UN as IItemStack = <additions:uranyl_nitrate>;
var NpN as IItemStack = <additions:neptunyl_nitrate>;
var PuN as IItemStack = <additions:plutonyl_nitrate>;
var AmN as IItemStack = <additions:americium_nitrate>;
var CmN as IItemStack = <additions:curium_nitrate>;
var BkN as IItemStack = <additions:berkelium_nitrate>;
var CfN as IItemStack = <additions:californium_nitrate>;
var Es252N as IItemStack = <additions:einsteinium_252_nitrate>;
var UIngot as IItemStack = <mekanism:ingot:8>;
var NpIngot as IItemStack = <additions:neptunium_ingot>;
var PuIngot as IItemStack = <additions:plutonium_ingot>;
var AmIngot as IItemStack = <additions:americium_ingot>;
var CmIngot as IItemStack = <additions:curium_ingot>;
var BkIngot as IItemStack = <additions:berkelium_ingot>;
var CfIngot as IItemStack = <additions:californium_ingot>;

for entry in JAOPCA.getMaterialsForType("INGOTS") {
    var name as string = entry.name;
    var material as Material = MaterialHandler.getMaterial(name);
    var ingot as IItemStack = entry.getItemStack("ingot");
    var dust as IItemStack = entry.getItemStack("dust");
    var nugget as IItemStack = entry.getItemStack("nugget");
    var block as IItemStack = entry.getItemStack("block");
    var molten as ILiquidStack = entry.getLiquidStack("molten", 16);
    var isSmallBlock as bool = material.isSmallStorageBlock();
    Melter.addRecipe(ingot, molten * 9);
    Melter.addRecipe(dust, molten * 9);
    Melter.addRecipe(nugget, molten);
    Melter.addRecipe(block, molten * 9 * (isSmallBlock ? 4 : 9));
    IngotFormer.addRecipe(ingot, molten * 9);
}

function CreateElementMixer(inputIngot as IIngredient, inputDust as IIngredient, output1 as IItemStack, output2 as IItemStack, liquid as ILiquidStack, liquid1 as ILiquidStack, liquid2 as ILiquidStack, out1 as int, out2 as int) as void {
    var isotopeNum as int = out1 + out2;
    Separator.addRecipe(inputIngot * isotopeNum, output1 * out1, output2 * out2, isotopeNum as float / 2.0f);
    Separator.addRecipe(inputDust * isotopeNum, output1 * out1, output2 * out2, isotopeNum as float / 2.0f);
    Centrifuge.addRecipe(liquid * (16 * isotopeNum), liquid1 * (16 * out1), liquid2 * (16 * out2), null, null, null, null);
    Alloy.addRecipe(liquid * isotopeNum, [liquid1 * out1, liquid2 * out2]);
}

Alloy.addRecipe(<liquid:uranium> * 10, [<liquid:uranium_238> * 9, <liquid:uranium_235> * 1]);

CreateElementMixer(<ore:ingotNeptunium>, <ore:dustNeptunium>, <nuclearcraft:neptunium:5>, <nuclearcraft:neptunium>, <liquid:neptunium>, <liquid:neptunium_237>, <liquid:neptunium_236>, 5, 1);
CreateElementMixer(<ore:ingotPlutonium>, <ore:dustPlutonium>, <nuclearcraft:plutonium:15>, <nuclearcraft:plutonium:5>, <liquid:plutonium>, <liquid:plutonium_242>, <liquid:plutonium_239>, 5, 1);
CreateElementMixer(<ore:ingotAmericium>, <ore:dustAmericium>, <nuclearcraft:americium>, <nuclearcraft:americium:10>, <liquid:americium>, <liquid:americium_241>, <liquid:americium_243>, 3, 1);
CreateElementMixer(<ore:ingotCurium>, <ore:dustCurium>, <nuclearcraft:curium:15>, <nuclearcraft:curium:5>, <liquid:curium>, <liquid:curium_247>, <liquid:curium_245>, 5, 1);
CreateElementMixer(<ore:ingotBerkelium>, <ore:dustBerkelium>, <nuclearcraft:berkelium>, <nuclearcraft:berkelium:5>, <liquid:berkelium>, <liquid:berkelium_247>, <liquid:berkelium_248>, 4, 1);
CreateElementMixer(<ore:ingotCalifornium>, <ore:dustCalifornium>, <nuclearcraft:californium:10>, <nuclearcraft:californium>, <liquid:californium>, <liquid:californium_251>, <liquid:californium_249>, 3, 2);
CreateElementMixer(<ore:ingotEinsteinium>, <ore:dustEinsteinium>, <contenttweaker:einsteinium55>, <contenttweaker:einsteinium52>, <liquid:einsteinium>, <liquid:einsteinium_255>, <liquid:einsteinium_252>, 5, 1);

Melter.removeRecipeWithInput(<nuclearcraft:gem_dust:10>);
Melter.removeRecipeWithInput(<nuclearcraft:gem:6>);
Melter.removeRecipeWithInput(<embers:block_caminite_brick>);

Melter.removeRecipeWithOutput(<liquid:sulfur> * 666);

var removeMb as int[] = [16, 144, 1296];
for mb in removeMb {
    Melter.removeRecipeWithOutput(<liquid:hydrogen> * mb);
    Melter.removeRecipeWithOutput(<liquid:helium> * mb);
    Melter.removeRecipeWithOutput(<liquid:nitrogen> * mb);
    Melter.removeRecipeWithOutput(<liquid:oxygen> * mb);
    Melter.removeRecipeWithOutput(<liquid:fluorine> * mb);
    Melter.removeRecipeWithOutput(<liquid:neon> * mb);
    Melter.removeRecipeWithOutput(<liquid:argon> * mb);
    Melter.removeRecipeWithOutput(<liquid:krypton> * mb);
    Melter.removeRecipeWithOutput(<liquid:xenon> * mb);
    Melter.removeRecipeWithOutput(<liquid:radon> * mb);
}

Melter.addRecipe(<ore:ingotHydrogen>, <liquid:hydrogen> * 46080);
Melter.addRecipe(<ore:dustHydrogen>, <liquid:hydrogen> * 46080);
Melter.addRecipe(<ore:nuggetHydrogen>, <liquid:hydrogen> * 5120);
Melter.addRecipe(<ore:blockHydrogen>, <liquid:hydrogen> * 414720);
Melter.addRecipe(<ore:ingotHelium>, <liquid:helium> * 46080);
Melter.addRecipe(<ore:dustHelium>, <liquid:helium> * 46080);
Melter.addRecipe(<ore:nuggetHelium>, <liquid:helium> * 5120);
Melter.addRecipe(<ore:blockHelium>, <liquid:helium> * 414720);
Melter.addRecipe(<ore:ingotNitrogen>, <liquid:nitrogen> * 46080);
Melter.addRecipe(<ore:dustNitrogen>, <liquid:nitrogen> * 46080);
Melter.addRecipe(<ore:nuggetNitrogen>, <liquid:nitrogen> * 5120);
Melter.addRecipe(<ore:blockNitrogen>, <liquid:nitrogen> * 414720);
Melter.addRecipe(<ore:ingotOxygen>, <liquid:oxygen> * 46080);
Melter.addRecipe(<ore:dustOxygen>, <liquid:oxygen> * 46080);
Melter.addRecipe(<ore:nuggetOxygen>, <liquid:oxygen> * 5120);
Melter.addRecipe(<ore:blockOxygen>, <liquid:oxygen> * 414720);
Melter.addRecipe(<ore:ingotFluorine>, <liquid:fluorine> * 46080);
Melter.addRecipe(<ore:dustFluorine>, <liquid:fluorine> * 46080);
Melter.addRecipe(<ore:nuggetFluorine>, <liquid:fluorine> * 5120);
Melter.addRecipe(<ore:blockFluorine>, <liquid:fluorine> * 414720);
Melter.addRecipe(<ore:ingotNeon>, <liquid:neon> * 46080);
Melter.addRecipe(<ore:dustNeon>, <liquid:neon> * 46080);
Melter.addRecipe(<ore:nuggetNeon>, <liquid:neon> * 5120);
Melter.addRecipe(<ore:blockNeon>, <liquid:neon> * 414720);
Melter.addRecipe(<ore:ingotArgon>, <liquid:argon> * 46080);
Melter.addRecipe(<ore:dustArgon>, <liquid:argon> * 46080);
Melter.addRecipe(<ore:nuggetArgon>, <liquid:argon> * 5120);
Melter.addRecipe(<ore:blockArgon>, <liquid:argon> * 414720);
Melter.addRecipe(<ore:ingotKrypton>, <liquid:krypton> * 46080);
Melter.addRecipe(<ore:dustKrypton>, <liquid:krypton> * 46080);
Melter.addRecipe(<ore:nuggetKrypton>, <liquid:krypton> * 5120);
Melter.addRecipe(<ore:blockKrypton>, <liquid:krypton> * 414720);
Melter.addRecipe(<ore:ingotXenon>, <liquid:xenon> * 46080);
Melter.addRecipe(<ore:dustXenon>, <liquid:xenon> * 46080);
Melter.addRecipe(<ore:nuggetXenon>, <liquid:xenon> * 5120);
Melter.addRecipe(<ore:blockXenon>, <liquid:xenon> * 414720);
Melter.addRecipe(<ore:ingotRadon>, <liquid:radon> * 46080);
Melter.addRecipe(<ore:dustRadon>, <liquid:radon> * 46080);
Melter.addRecipe(<ore:nuggetRadon>, <liquid:radon> * 5120);
Melter.addRecipe(<ore:blockRadon>, <liquid:radon> * 414720);
Melter.addRecipe(<ore:ingotChlorine>, <liquid:liquidchlorine> * 46080);
Melter.addRecipe(<ore:dustChlorine>, <liquid:liquidchlorine> * 46080);
Melter.addRecipe(<ore:nuggetChlorine>, <liquid:liquidchlorine> * 5120);
Melter.addRecipe(<ore:blockChlorine>, <liquid:liquidchlorine> * 414720);

Melter.addRecipe(<ore:dustSulfur>, <liquid:burningsulfurflow> * 144, 1.0, 1.0, 0.0);
Melter.addRecipe(<ore:ingotSulfur>, <liquid:burningsulfurflow> * 144, 1.0, 1.0, 0.0);
Melter.addRecipe(NaCl, <liquid:sodium_chloride> * 666);
Melter.addRecipe(KCl, <liquid:potassium_chloride> * 666);
Melter.addRecipe(RbCl, <liquid:rubidium_chloride> * 666);
Melter.addRecipe(CsCl, <liquid:cesium_chloride> * 666);
Melter.addRecipe(PtCl4, <liquid:platinum_chloride> * 666);
Melter.addRecipe(CaCl2, <liquid:calcium_chloride> * 666);
Melter.addRecipe(SrCl2, <liquid:strontium_chloride> * 666);
Melter.addRecipe(BaCl2, <liquid:barium_chloride> * 666);
Melter.addRecipe(UN, <liquid:uranyl_nitrate> * 666);
Melter.addRecipe(NpN, <liquid:neptunyl_nitrate> * 666);
Melter.addRecipe(PuN, <liquid:plutonyl_nitrate> * 666);
Melter.addRecipe(AmN, <liquid:americium_nitrate> * 666);
Melter.addRecipe(CmN, <liquid:curium_nitrate> * 666);
Melter.addRecipe(BkN, <liquid:berkelium_nitrate> * 666);
Melter.addRecipe(CfN, <liquid:californium_nitrate> * 666);
Melter.addRecipe(Es252N, <liquid:einsteinium_252_nitrate> * 666, 8.0d, 40.0d, 0.004d);
Melter.addRecipe(<nuclearcraft:compound:3>, <liquid:sodium_fluoride> * 666);
Melter.addRecipe(<ore:dustZincChloride>, <liquid:zinc_chloride> * 666);
Melter.addRecipe(<ore:dustManganeseChloride>, <liquid:manganese_chloride> * 666);
Melter.addRecipe(<ore:dustPhosphorusPentaoxide>, <liquid:phosphorus_pentaoxide> * 666);
Melter.addRecipe(<ore:materialMethane>, <liquid:methane> * 200);
Melter.addRecipe(<additions:ancient_debris>, <liquid:ancient_debris> * 320);
Melter.addRecipe(<additions:netherite_scrap>, <liquid:ancient_debris> * 160);
Melter.addRecipe(<gct_additions:resonate_debris>, <liquid:resonant_debris> * 320);
Melter.addRecipe(<gct_additions:resonate_debris_cracked>, <liquid:resonant_debris> * 160);
Melter.addRecipe(<gct_additions:resonated_scrap>, <liquid:resonant_debris> * 160);
Melter.addRecipe(<gct_additions:gravity_debris>, <liquid:gravity_debris> * 320);
Melter.addRecipe(<gct_additions:gravity_scrap>, <liquid:gravity_debris> * 160);
Melter.addRecipe(<tcomplement:materials:1>, <liquid:scorched> * 144);
Melter.addRecipe(<ore:itemSilicon>, <liquid:silicon> * 144);
Melter.addRecipe(<twilightforest:mazebreaker_pickaxe>, <liquid:fracturite> * 432);
Melter.addRecipe(<ore:ingotArsenic>, <liquid:arsenic> * 144);
Melter.addRecipe(<ore:dustArsenic>, <liquid:arsenic> * 144);
Melter.addRecipe(<ore:blockArsenic>, <liquid:arsenic> * 1296);
Melter.addRecipe(<ore:nuggetArsenic>, <liquid:arsenic> * 16);
Melter.addRecipe(<gct_additions:sky_alloy_ingot>, <liquid:sky_alloy> * 144);
Melter.addRecipe(<gct_additions:sky_alloy_dust>, <liquid:sky_alloy> * 144);
Melter.addRecipe(<gct_additions:sky_alloy_block>, <liquid:sky_alloy> * 1296);
Melter.addRecipe(<gct_additions:sky_alloy_nugget>, <liquid:sky_alloy> * 16);
Melter.addRecipe(<gct_additions:fire_alloy_ingot>, <liquid:fire_alloy> * 144);
Melter.addRecipe(<gct_additions:fire_alloy_dust>, <liquid:fire_alloy> * 144);
Melter.addRecipe(<gct_additions:fire_alloy_block>, <liquid:fire_alloy> * 1296);
Melter.addRecipe(<gct_additions:fire_alloy_nugget>, <liquid:fire_alloy> * 16);
Melter.addRecipe(<gct_additions:ice_alloy_ingot>, <liquid:ice_alloy> * 144);
Melter.addRecipe(<gct_additions:ice_alloy_dust>, <liquid:ice_alloy> * 144);
Melter.addRecipe(<gct_additions:ice_alloy_block>, <liquid:ice_alloy> * 1296);
Melter.addRecipe(<gct_additions:ice_alloy_nugget>, <liquid:ice_alloy> * 16);
Melter.addRecipe(<gct_additions:everite_ingot>, <liquid:everite> * 144);
Melter.addRecipe(<gct_additions:everite_dust>, <liquid:everite> * 144);
Melter.addRecipe(<gct_additions:everite_block>, <liquid:everite> * 1296);
Melter.addRecipe(<gct_additions:everite_nugget>, <liquid:everite> * 16);
Melter.addRecipe(<draconicevolution:draconic_ingot>, <liquid:awakened_draconium> * 144);
Melter.addRecipe(<gct_additions:awakened_draconium_dust>, <liquid:awakened_draconium> * 144);
Melter.addRecipe(<draconicevolution:draconic_block>, <liquid:awakened_draconium> * 1296);
Melter.addRecipe(<draconicevolution:nugget:1>, <liquid:awakened_draconium> * 16);
Melter.addRecipe(<gct_additions:chaotic_draconium_ingot>, <liquid:chaotic_draconium> * 144);
Melter.addRecipe(<gct_additions:chaotic_draconium_dust>, <liquid:chaotic_draconium> * 144);
Melter.addRecipe(<gct_additions:chaotic_draconium_block>, <liquid:chaotic_draconium> * 1296);
Melter.addRecipe(<gct_additions:chaotic_draconium_nugget>, <liquid:chaotic_draconium> * 16);
Melter.addRecipe(<gct_additions:ruled_draconium_ingot>, <liquid:ruled_draconium> * 144);
Melter.addRecipe(<gct_additions:ruled_draconium_dust>, <liquid:ruled_draconium> * 144);
Melter.addRecipe(<gct_additions:ruled_draconium_block>, <liquid:ruled_draconium> * 1296);
Melter.addRecipe(<gct_additions:ruled_draconium_nugget>, <liquid:ruled_draconium> * 16);
Melter.addRecipe(<gct_additions:relifed_witherium_ingot>, <liquid:relifed_witherium> * 144);
Melter.addRecipe(<gct_additions:relifed_witherium_dust>, <liquid:relifed_witherium> * 144);
Melter.addRecipe(<gct_additions:relifed_witherium_block>, <liquid:relifed_witherium> * 1296);
Melter.addRecipe(<gct_additions:relifed_witherium_nugget>, <liquid:relifed_witherium> * 16);
Melter.addRecipe(<gct_additions:stormy_witherium_ingot>, <liquid:stormy_witherium> * 144);
Melter.addRecipe(<gct_additions:stormy_witherium_dust>, <liquid:stormy_witherium> * 144);
Melter.addRecipe(<gct_additions:stormy_witherium_block>, <liquid:stormy_witherium> * 1296);
Melter.addRecipe(<gct_additions:stormy_witherium_nugget>, <liquid:stormy_witherium> * 16);
Melter.addRecipe(<gct_additions:equipment_witherium_ingot>, <liquid:equipment_witherium> * 144);
Melter.addRecipe(<gct_additions:equipment_witherium_dust>, <liquid:equipment_witherium> * 144);
Melter.addRecipe(<gct_additions:equipment_witherium_block>, <liquid:equipment_witherium> * 1296);
Melter.addRecipe(<gct_additions:equipment_witherium_nugget>, <liquid:equipment_witherium> * 16);
Melter.addRecipe(<ore:ingotGalliumIndiumPhosphide>, <liquid:gallium_indium_phosphide> * 144);
Melter.addRecipe(<ore:dustGalliumIndiumPhosphide>, <liquid:gallium_indium_phosphide> * 144);
Melter.addRecipe(<ore:blockGalliumIndiumPhosphide>, <liquid:gallium_indium_phosphide> * 1296);
Melter.addRecipe(<ore:nuggetGalliumIndiumPhosphide>, <liquid:gallium_indium_phosphide> * 16);
Melter.addRecipe(<ore:ingotGallium>, <liquid:liquidgallium> * 144);
Melter.addRecipe(<ore:dustGallium>, <liquid:liquidgallium> * 144);
Melter.addRecipe(<ore:blockGallium>, <liquid:liquidgallium> * 1296);
Melter.addRecipe(<ore:nuggetGallium>, <liquid:liquidgallium> * 16);
Melter.addRecipe(<ore:ingotRoseGold>, <liquid:rose_gold> * 144);
Melter.addRecipe(<ore:dustRoseGold>, <liquid:rose_gold> * 144);
Melter.addRecipe(<ore:blockRoseGold>, <liquid:rose_gold> * 1296);
Melter.addRecipe(<ore:nuggetRoseGold>, <liquid:rose_gold> * 16);
Melter.addRecipe(<ore:ingotElectrumFlux>, <liquid:fluxed_electrum> * 144);
Melter.addRecipe(<ore:dustElectrumFlux>, <liquid:fluxed_electrum> * 144);
Melter.addRecipe(<ore:blockElectrumFlux>, <liquid:fluxed_electrum> * 1296);
Melter.addRecipe(<ore:nuggetElectrumFlux>, <liquid:fluxed_electrum> * 16);
Melter.addRecipe(<ore:gemGalliumPhosphide>, <liquid:gallium_phosphide> * GEM);
Melter.addRecipe(<ore:dustGalliumPhosphide>, <liquid:gallium_phosphide> * GEM);
Melter.addRecipe(<ore:blockGalliumPhosphide>, <liquid:gallium_phosphide> * (GEM * 9));
Melter.addRecipe(<ore:nuggetGalliumPhosphide>, <liquid:gallium_phosphide> * (GEM / 9));
Melter.addRecipe(<ore:gemIndiumPhosphide>, <liquid:indium_phosphide> * GEM);
Melter.addRecipe(<ore:dustIndiumPhosphide>, <liquid:indium_phosphide> * GEM);
Melter.addRecipe(<ore:blockIndiumPhosphide>, <liquid:indium_phosphide> * (GEM * 9));
Melter.addRecipe(<ore:nuggetIndiumPhosphide>, <liquid:indium_phosphide> * (GEM / 9));
Melter.addRecipe(<ore:ingotGlowingSignalum>, <liquid:glowing_signalum> * 144);
Melter.addRecipe(<ore:dustGlowingSignalum>, <liquid:glowing_signalum> * 144);
Melter.addRecipe(<ore:blockGlowingSignalum>, <liquid:glowing_signalum> * 1296);
Melter.addRecipe(<ore:nuggetGlowingSignalum>, <liquid:glowing_signalum> * 16);
Melter.addRecipe(<ore:ingotRoyalAlloy>, <liquid:royal_alloy> * 144);
Melter.addRecipe(<ore:dustRoyalAlloy>, <liquid:royal_alloy> * 144);
Melter.addRecipe(<ore:blockRoyalAlloy>, <liquid:royal_alloy> * 1296);
Melter.addRecipe(<ore:nuggetRoyalAlloy>, <liquid:royal_alloy> * 16);
Melter.addRecipe(<gct_additions:balanced_matrix_ingot>, <liquid:balanced_matrix> * 144);
Melter.addRecipe(<gct_additions:balanced_matrix_block>, <liquid:balanced_matrix> * 1296);
Melter.addRecipe(<ore:nuggetBalancedMatrix>, <liquid:balanced_matrix> * 16);
Melter.addRecipe(<ore:dustBalancedMatrix>, <liquid:balanced_matrix> * 144);
Melter.addRecipe(<abyssalcraft:cingot>, <liquid:liquified_coralium> * 144);
Melter.addRecipe(<abyssalcraft:ingotblock:1>, <liquid:liquified_coralium> * 1296);
Melter.addRecipe(<ore:nuggetLiquifiedCoralium>, <liquid:liquified_coralium> * 16);
Melter.addRecipe(<ore:dustLiquifiedCoralium>, <liquid:liquified_coralium> * 144);
Melter.addRecipe(<abyssalcraft:abylcorore>, <liquid:liquified_coralium> * 288);
Melter.addRecipe(<ore:ingotBasalt>, <liquid:basalt_fluid> * 144);
Melter.addRecipe(<ore:dustBasalt>, <liquid:basalt_fluid> * 144);
Melter.addRecipe(<ore:blockBasalt>, <liquid:basalt_fluid> * 1296);
Melter.addRecipe(<ore:nuggetBasalt>, <liquid:basalt_fluid> * 16);
Melter.addRecipe(<ore:ingotTiberium>, <liquid:tiberium_fluid> * 144);
Melter.addRecipe(<ore:dustTiberium>, <liquid:tiberium_fluid> * 144);
Melter.addRecipe(<ore:blockTiberium>, <liquid:tiberium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetTiberium>, <liquid:tiberium_fluid> * 16);
Melter.addRecipe(<ore:crystalTiberium>, <liquid:tiberium_fluid> * 72);
Melter.addRecipe(<ore:ingotAurorium>, <liquid:aurorium_fluid> * 144);
Melter.addRecipe(<ore:dustAurorium>, <liquid:aurorium_fluid> * 144);
Melter.addRecipe(<ore:blockAurorium>, <liquid:aurorium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetAurorium>, <liquid:aurorium_fluid> * 16);
Melter.addRecipe(<ore:ingotPrometheum>, <liquid:prometheum_fluid> * 144);
Melter.addRecipe(<ore:dustPrometheum>, <liquid:prometheum_fluid> * 144);
Melter.addRecipe(<ore:blockPrometheum>, <liquid:prometheum_fluid> * 1296);
Melter.addRecipe(<ore:nuggetPrometheum>, <liquid:prometheum_fluid> * 16);
Melter.addRecipe(<ore:ingotDuranite>, <liquid:duranite_fluid> * 144);
Melter.addRecipe(<ore:dustDuranite>, <liquid:duranite_fluid> * 144);
Melter.addRecipe(<ore:blockDuranite>, <liquid:duranite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetDuranite>, <liquid:duranite_fluid> * 16);
Melter.addRecipe(<ore:ingotValyrium>, <liquid:valyrium_fluid> * 144);
Melter.addRecipe(<ore:dustValyrium>, <liquid:valyrium_fluid> * 144);
Melter.addRecipe(<ore:blockValyrium>, <liquid:valyrium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetValyrium>, <liquid:valyrium_fluid> * 16);
Melter.addRecipe(<ore:ingotVibranium>, <liquid:vibranium_fluid> * 144);
Melter.addRecipe(<ore:dustVibranium>, <liquid:vibranium_fluid> * 144);
Melter.addRecipe(<ore:blockVibranium>, <liquid:vibranium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetVibranium>, <liquid:vibranium_fluid> * 16);
Melter.addRecipe(<ore:ingotKarmesine>, <liquid:karmesine_fluid> * 144);
Melter.addRecipe(<ore:dustKarmesine>, <liquid:karmesine_fluid> * 144);
Melter.addRecipe(<ore:blockKarmesine>, <liquid:karmesine_fluid> * 1296);
Melter.addRecipe(<ore:nuggetKarmesine>, <liquid:karmesine_fluid> * 16);
Melter.addRecipe(<ore:ingotJauxum>, <liquid:jauxum_fluid> * 144);
Melter.addRecipe(<ore:dustJauxum>, <liquid:jauxum_fluid> * 144);
Melter.addRecipe(<ore:blockJauxum>, <liquid:jauxum_fluid> * 1296);
Melter.addRecipe(<ore:nuggetJauxum>, <liquid:jauxum_fluid> * 16);
Melter.addRecipe(<ore:ingotOvium>, <liquid:ovium_fluid> * 144);
Melter.addRecipe(<ore:dustOvium>, <liquid:ovium_fluid> * 144);
Melter.addRecipe(<ore:blockOvium>, <liquid:ovium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetOvium>, <liquid:ovium_fluid> * 16);
Melter.addRecipe(<ore:ingotTerrax>, <liquid:terrax_fluid> * 144);
Melter.addRecipe(<ore:dustTerrax>, <liquid:terrax_fluid> * 144);
Melter.addRecipe(<ore:blockTerrax>, <liquid:terrax_fluid> * 1296);
Melter.addRecipe(<ore:nuggetTerrax>, <liquid:terrax_fluid> * 16);
Melter.addRecipe(<ore:ingotPalladium>, <liquid:palladium_fluid> * 144);
Melter.addRecipe(<ore:dustPalladium>, <liquid:palladium_fluid> * 144);
Melter.addRecipe(<ore:blockPalladium>, <liquid:palladium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetPalladium>, <liquid:palladium_fluid> * 16);
Melter.addRecipe(<ore:ingotUru>, <liquid:uru_fluid> * 144);
Melter.addRecipe(<ore:dustUru>, <liquid:uru_fluid> * 144);
Melter.addRecipe(<ore:blockUru>, <liquid:uru_fluid> * 1296);
Melter.addRecipe(<ore:nuggetUru>, <liquid:uru_fluid> * 16);
Melter.addRecipe(<ore:ingotOsram>, <liquid:osram_fluid> * 144);
Melter.addRecipe(<ore:dustOsram>, <liquid:osram_fluid> * 144);
Melter.addRecipe(<ore:blockOsram>, <liquid:osram_fluid> * 1296);
Melter.addRecipe(<ore:nuggetOsram>, <liquid:osram_fluid> * 16);
Melter.addRecipe(<ore:ingotAbyssum>, <liquid:abyssum_fluid> * 144);
Melter.addRecipe(<ore:dustAbyssum>, <liquid:abyssum_fluid> * 144);
Melter.addRecipe(<ore:blockAbyssum>, <liquid:abyssum_fluid> * 1296);
Melter.addRecipe(<ore:nuggetAbyssum>, <liquid:abyssum_fluid> * 16);
Melter.addRecipe(<ore:ingotEezo>, <liquid:eezo_fluid> * 144);
Melter.addRecipe(<ore:dustEezo>, <liquid:eezo_fluid> * 144);
Melter.addRecipe(<ore:blockEezo>, <liquid:eezo_fluid> * 1296);
Melter.addRecipe(<ore:nuggetEezo>, <liquid:eezo_fluid> * 16);
Melter.addRecipe(<ore:ingotTriberium>, <liquid:triberium_fluid> * 144);
Melter.addRecipe(<ore:dustTriberium>, <liquid:triberium_fluid> * 144);
Melter.addRecipe(<ore:blockTriberium>, <liquid:triberium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetTriberium>, <liquid:triberium_fluid> * 16);
Melter.addRecipe(<ore:ingotFractum>, <liquid:fractum_fluid> * 144);
Melter.addRecipe(<ore:dustFractum>, <liquid:fractum_fluid> * 144);
Melter.addRecipe(<ore:blockFractum>, <liquid:fractum_fluid> * 1296);
Melter.addRecipe(<ore:nuggetFractum>, <liquid:fractum_fluid> * 16);
Melter.addRecipe(<ore:ingotViolium>, <liquid:violium_fluid> * 144);
Melter.addRecipe(<ore:dustViolium>, <liquid:violium_fluid> * 144);
Melter.addRecipe(<ore:blockViolium>, <liquid:violium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetViolium>, <liquid:violium_fluid> * 16);
Melter.addRecipe(<ore:ingotProxii>, <liquid:proxii_fluid> * 144);
Melter.addRecipe(<ore:dustProxii>, <liquid:proxii_fluid> * 144);
Melter.addRecipe(<ore:blockProxii>, <liquid:proxii_fluid> * 1296);
Melter.addRecipe(<ore:nuggetProxii>, <liquid:proxii_fluid> * 16);
Melter.addRecipe(<ore:ingotTritonite>, <liquid:tritonite_fluid> * 144);
Melter.addRecipe(<ore:dustTritonite>, <liquid:tritonite_fluid> * 144);
Melter.addRecipe(<ore:blockTritonite>, <liquid:tritonite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetTritonite>, <liquid:tritonite_fluid> * 16);
Melter.addRecipe(<ore:ingotIgnitz>, <liquid:ignitz_fluid> * 144);
Melter.addRecipe(<ore:dustIgnitz>, <liquid:ignitz_fluid> * 144);
Melter.addRecipe(<ore:blockIgnitz>, <liquid:ignitz_fluid> * 1296);
Melter.addRecipe(<ore:nuggetIgnitz>, <liquid:ignitz_fluid> * 16);
Melter.addRecipe(<ore:ingotImperomite>, <liquid:imperomite_fluid> * 144);
Melter.addRecipe(<ore:dustImperomite>, <liquid:imperomite_fluid> * 144);
Melter.addRecipe(<ore:blockImperomite>, <liquid:imperomite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetImperomite>, <liquid:imperomite_fluid> * 16);
Melter.addRecipe(<ore:ingotSolarium>, <liquid:solarium_fluid> * 144);
Melter.addRecipe(<ore:dustSolarium>, <liquid:solarium_fluid> * 144);
Melter.addRecipe(<ore:blockSolarium>, <liquid:solarium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetSolarium>, <liquid:solarium_fluid> * 16);
Melter.addRecipe(<ore:ingotNihilite>, <liquid:nihilite_fluid> * 144);
Melter.addRecipe(<ore:dustNihilite>, <liquid:nihilite_fluid> * 144);
Melter.addRecipe(<ore:blockNihilite>, <liquid:nihilite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetNihilite>, <liquid:nihilite_fluid> * 16);
Melter.addRecipe(<ore:ingotAdamant>, <liquid:adamant_fluid> * 144);
Melter.addRecipe(<ore:dustAdamant>, <liquid:adamant_fluid> * 144);
Melter.addRecipe(<ore:blockAdamant>, <liquid:adamant_fluid> * 1296);
Melter.addRecipe(<ore:nuggetAdamant>, <liquid:adamant_fluid> * 16);
Melter.addRecipe(<ore:ingotDyonite>, <liquid:dyonite_fluid> * 144);
Melter.addRecipe(<ore:dustDyonite>, <liquid:dyonite_fluid> * 144);
Melter.addRecipe(<ore:blockDyonite>, <liquid:dyonite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetDyonite>, <liquid:dyonite_fluid> * 16);
Melter.addRecipe(<ore:ingotNucleum>, <liquid:nucleum_fluid> * 144);
Melter.addRecipe(<ore:dustNucleum>, <liquid:nucleum_fluid> * 144);
Melter.addRecipe(<ore:blockNucleum>, <liquid:nucleum_fluid> * 1296);
Melter.addRecipe(<ore:nuggetNucleum>, <liquid:nucleum_fluid> * 16);
Melter.addRecipe(<ore:ingotLumix>, <liquid:lumix_fluid> * 144);
Melter.addRecipe(<ore:dustLumix>, <liquid:lumix_fluid> * 144);
Melter.addRecipe(<ore:blockLumix>, <liquid:lumix_fluid> * 1296);
Melter.addRecipe(<ore:nuggetLumix>, <liquid:lumix_fluid> * 16);
Melter.addRecipe(<ore:ingotSeismum>, <liquid:seismum_fluid> * 144);
Melter.addRecipe(<ore:dustSeismum>, <liquid:seismum_fluid> * 144);
Melter.addRecipe(<ore:blockSeismum>, <liquid:seismum_fluid> * 1296);
Melter.addRecipe(<ore:nuggetSeismum>, <liquid:seismum_fluid> * 16);
Melter.addRecipe(<ore:ingotAstrium>, <liquid:astrium_fluid> * 144);
Melter.addRecipe(<ore:dustAstrium>, <liquid:astrium_fluid> * 144);
Melter.addRecipe(<ore:blockAstrium>, <liquid:astrium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetAstrium>, <liquid:astrium_fluid> * 16);
Melter.addRecipe(<ore:ingotNiob>, <liquid:niob_fluid> * 144);
Melter.addRecipe(<ore:dustNiob>, <liquid:niob_fluid> * 144);
Melter.addRecipe(<ore:blockNiob>, <liquid:niob_fluid> * 1296);
Melter.addRecipe(<ore:nuggetNiob>, <liquid:niob_fluid> * 16);
Melter.addRecipe(<ore:ingotYrdeen>, <liquid:yrdeen_fluid> * 144);
Melter.addRecipe(<ore:dustYrdeen>, <liquid:yrdeen_fluid> * 144);
Melter.addRecipe(<ore:blockYrdeen>, <liquid:yrdeen_fluid> * 1296);
Melter.addRecipe(<ore:nuggetYrdeen>, <liquid:yrdeen_fluid> * 16);
Melter.addRecipe(<ore:ingotIox>, <liquid:iox_fluid> * 144);
Melter.addRecipe(<ore:dustIox>, <liquid:iox_fluid> * 144);
Melter.addRecipe(<ore:blockIox>, <liquid:iox_fluid> * 1296);
Melter.addRecipe(<ore:nuggetIox>, <liquid:iox_fluid> * 16);
Melter.addRecipe(<ore:ingotMeteorite>, <liquid:meteorite_fluid> * 144);
Melter.addRecipe(<ore:dustMeteorite>, <liquid:meteorite_fluid> * 144);
Melter.addRecipe(<ore:blockMeteorite>, <liquid:meteorite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetMeteorite>, <liquid:meteorite_fluid> * 16);
Melter.addRecipe(<ore:ingotObsidiorite>, <liquid:obsidiorite_fluid> * 144);
Melter.addRecipe(<ore:dustObsidiorite>, <liquid:obsidiorite_fluid> * 144);
Melter.addRecipe(<ore:blockObsidiorite>, <liquid:obsidiorite_fluid> * 1296);
Melter.addRecipe(<ore:nuggetObsidiorite>, <liquid:obsidiorite_fluid> * 16);
Melter.addRecipe(<ore:ingotDilithium>, <liquid:dilithium_fluid> * 144);
Melter.addRecipe(<ore:dustDilithium>, <liquid:dilithium_fluid> * 144);
Melter.addRecipe(<ore:blockDilithium>, <liquid:dilithium_fluid> * 1296);
Melter.addRecipe(<ore:nuggetDilithium>, <liquid:dilithium_fluid> * 16);
Melter.addRecipe(<ore:crystalDilithium>, <liquid:dilithium_fluid> * 72);
Melter.addRecipe(<minecraft:magma>, <liquid:magma_fluid> * 288);
Melter.addRecipe(<theaurorian:auroriansteel>, <liquid:tamoltenauroriansteel> * 144);
Melter.addRecipe(<theaurorian:auroriansteelnugget>, <liquid:tamoltenauroriansteel> * 16);
Melter.addRecipe(<theaurorian:auroriansteelblock>, <liquid:tamoltenauroriansteel> * 1296);
Melter.addRecipe(<ore:dustAurorianSteel>, <liquid:tamoltenauroriansteel> * 144);
Melter.addRecipe(<theaurorian:moonstoneore>, <liquid:tamoltenmoonstone> * 288);
Melter.addRecipe(<theaurorian:moonstoneingot>, <liquid:tamoltenmoonstone> * 144);
Melter.addRecipe(<theaurorian:moonstonenugget>, <liquid:tamoltenmoonstone> * 16);
Melter.addRecipe(<theaurorian:moonstoneblock>, <liquid:tamoltenmoonstone> * 1296);
Melter.addRecipe(<ore:dustMoonstone>, <liquid:tamoltenmoonstone> * 144);
Melter.addRecipe(<theaurorian:ceruleanore>, <liquid:tamoltencerulean> * 288);
Melter.addRecipe(<theaurorian:ceruleaningot>, <liquid:tamoltencerulean> * 144);
Melter.addRecipe(<theaurorian:ceruleannugget>, <liquid:tamoltencerulean> * 16);
Melter.addRecipe(<theaurorian:ceruleanblock>, <liquid:tamoltencerulean> * 1296);
Melter.addRecipe(<ore:dustCerulean>, <liquid:tamoltencerulean> * 144);
Melter.addRecipe(<ore:ingotEcoBasicAlloy>, <liquid:eco_basic_alloy> * 144);
Melter.addRecipe(<ore:dustEcoBasicAlloy>, <liquid:eco_basic_alloy> * 144);
Melter.addRecipe(<ore:blockEcoBasicAlloy>, <liquid:eco_basic_alloy> * 1296);
Melter.addRecipe(<ore:nuggetEcoBasicAlloy>, <liquid:eco_basic_alloy> * 16);
Melter.addRecipe(<ore:ingotBlueAlloy>, <liquid:blue_alloy> * 144);
Melter.addRecipe(<ore:dustBlueAlloy>, <liquid:blue_alloy> * 144);
Melter.addRecipe(<ore:blockBlueAlloy>, <liquid:blue_alloy> * 1296);
Melter.addRecipe(<ore:nuggetBlueAlloy>, <liquid:blue_alloy> * 16);
Melter.addRecipe(<moretcon:ingottrichromadentium>, <liquid:liquidtrichromadentium> * 144);
Melter.addRecipe(<moretcon:dusttrichromadentium>, <liquid:liquidtrichromadentium> * 144);
Melter.addRecipe(<moretcon:blocktrichromadentium>, <liquid:liquidtrichromadentium> * 1296);
Melter.addRecipe(<moretcon:nuggettrichromadentium>, <liquid:liquidtrichromadentium> * 16);
Melter.addRecipe(<additions:ldpe_sheet>, <liquid:polyethylene_low_density> * 144);
Melter.addRecipe(<mekanism:hdpe_sheet>, <liquid:polyethylene_high_density> * 144);
Melter.addRecipe(<contenttweaker:einsteinium52>, <liquid:einsteinium_252> * 144);

Melter.addRecipe(<thermalfoundation:material:893>, <liquid:redstone> * 250);
Melter.addRecipe(<thermalfoundation:material:894>, <liquid:glowstone> * 250);
Melter.addRecipe(<thermalfoundation:material:895>, <liquid:ender> * 250);

Melter.addRecipe(<gct_additions:bnatuz_dust>, <liquid:naturaeum> * 100);
Melter.addRecipe(<gct_additions:bthdz_dust>, <liquid:tonitruium> * 100);
Melter.addRecipe(<gct_additions:bligtz_dust>, <liquid:lumixeium> * 100);
Melter.addRecipe(<gct_additions:bninz_dust>, <liquid:noxexeum> * 100);
Melter.addRecipe(<gct_additions:naturaeum_dust>, <liquid:naturaeum> * 250);
Melter.addRecipe(<gct_additions:tonitruium_dust>, <liquid:tonitruium> * 250);
Melter.addRecipe(<gct_additions:lumixeium_dust>, <liquid:lumixeium> * 250);
Melter.addRecipe(<gct_additions:noxexeum_dust>, <liquid:noxexeum> * 250);

Melter.addRecipe(<additions:pruified_matter>, <liquid:pruified> * 72);
Melter.addRecipe(<additions:evilblood_slime_block>, <liquid:evilblood_fluid> * 100);
Melter.addRecipe(<betterendforge:ancient_emerald_ice>, <liquid:darkice> * 8);
Melter.addRecipe(<additions:unshapable_matter>, <liquid:unshapable_liquid> * 1000);
Melter.addRecipe(<thebetweenlands:items_misc:45>, <liquid:liquidember> * 18);
Melter.addRecipe(<moretcon:itemancientscrap>, <liquid:liquidancientalloy> * 36);
Melter.addRecipe(<gct_additions:reditrite_cobblestone>, <liquid:reditrite> * 288);
Melter.addRecipe(<ore:blockObsidioritecobble>, <liquid:obsidiorite_fluid> * 288);
Melter.addRecipe(<ore:blockMeteoritecobble>, <liquid:meteorite_fluid> * 288);
Melter.addRecipe(<botania:livingrock>, <liquid:livingrock> * 144);
Melter.addRecipe(<ore:ingotRotiron>, <liquid:liquidrotiron> * 144);
Melter.addRecipe(<ore:itemBioblendRich>, <liquid:organic_fluid> * 115);
Melter.addRecipe(<mysticalagriculture:mystical_fertilizer>, <liquid:organic_fluid> * 150);
Melter.addRecipe(<ore:itemBiomass>, <liquid:organic_fluid> * 25);
Melter.addRecipe(<ore:itemBiomassRich>, <liquid:organic_fluid> * 45);
Melter.addRecipe(<ore:itemBioblend>, <liquid:organic_fluid> * 90);
Melter.addRecipe(<mysticalagriculture:fertilized_essence>, <liquid:organic_fluid> * 100);

AlloyFurnace.removeRecipeWithOutput(<ore:ingotBrass> * 4);
AlloyFurnace.removeRecipeWithOutput(<ore:blockBrass> * 4);
AlloyFurnace.removeRecipeWithOutput(<ore:nuggetBrass> * 4);
AlloyFurnace.removeRecipeWithOutput(<ore:ingotConstructionAlloy> * 3);
AlloyFurnace.removeRecipeWithOutput(<ore:ingotRedstoneAlloy>);
AlloyFurnace.removeRecipeWithOutput(<ore:ingotElectricalSteel>);
AlloyFurnace.removeRecipeWithOutput(<ore:ingotHSLASteel> * 16);
AlloyFurnace.removeRecipeWithOutput(<ore:ingotSiliconCarbide> * 2);

AlloyFurnace.addRecipe(<ore:ingotCopper>|<ore:dustCopper> * 2, <ore:ingotZinc>|<ore:dustZinc>, <ore:ingotBrass> * 3);
AlloyFurnace.addRecipe(<ore:blockCopper> * 2, <ore:blockZinc>, <ore:blockBrass> * 3, 9.0d);
AlloyFurnace.addRecipe(<ore:nuggetCopper> * 2, <ore:nuggetZinc>, <ore:nuggetBrass> * 3, (1.0d / 9.0d));
AlloyFurnace.addRecipe(<ore:dustRedstone>, <ore:gemSilicon>, <ore:ingotRedstoneAlloy>, 0.8d);
AlloyFurnace.addRecipe(<ore:ingotSteel>|<ore:dustSteel>, <ore:gemSilicon>, <ore:ingotElectricalSteel>, 1.5d);
AlloyFurnace.addRecipe(<ore:ingotSilicon>|<ore:dustSilicon>, <ore:ingotCarbon>|<ore:dustCarbon>, <ore:ingotSiliconCarbide> * 2, 3.0d);

IngotFormer.removeRecipeWithOutput(<additions:hydrogen_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:helium_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:nitrogen_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:oxygen_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:fluorine_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:neon_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:argon_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:krypton_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:xenon_ingot>);
IngotFormer.removeRecipeWithOutput(<additions:radon_ingot>);

IngotFormer.addRecipe(<liquid:livingrock> * 72, <additions:empty_rune>);
IngotFormer.addRecipe(<liquid:polyethylene_low_density> * 144, <additions:ldpe_sheet>);
IngotFormer.addRecipe(<liquid:polyethylene_high_density> * 144, <mekanism:hdpe_sheet>);
IngotFormer.addRecipe(<liquid:awakened_draconium> * 144, <draconicevolution:draconic_ingot>);
IngotFormer.addRecipe(<liquid:chaotic_draconium> * 144, <gct_additions:chaotic_draconium_ingot>);
IngotFormer.addRecipe(<liquid:ruled_draconium> * 144, <gct_additions:ruled_draconium_ingot>);
IngotFormer.addRecipe(<liquid:relifed_witherium> * 144, <gct_additions:relifed_witherium_ingot>);
IngotFormer.addRecipe(<liquid:stormy_witherium> * 144, <gct_additions:stormy_witherium_ingot>);
IngotFormer.addRecipe(<liquid:equipment_witherium> * 144, <gct_additions:equipment_witherium_ingot>);
IngotFormer.addRecipe(<liquid:gallium_indium_phosphide> * 144, <additions:gallium_indium_phosphide>);
IngotFormer.addRecipe(<liquid:gallium_phosphide> * GEM, <additions:gallium_phosphide>);
IngotFormer.addRecipe(<liquid:indium_phosphide> * GEM, <additions:indium_phosphide>);
IngotFormer.addRecipe(<liquid:liquidgallium> * 144, <moretcon:ingotgallium>);
IngotFormer.addRecipe(<liquid:rose_gold> * 144, <mca:rose_gold_ingot>);
IngotFormer.addRecipe(<liquid:fluxed_electrum> * 144, <redstonearsenal:material:32>);
IngotFormer.addRecipe(<liquid:glowing_signalum> * 144, <additions:glowing_signalum_ingot>);
IngotFormer.addRecipe(<liquid:royal_alloy> * 144, <tiths:ingot_royal_alloy>);
IngotFormer.addRecipe(<liquid:balanced_matrix> * 144, <gct_additions:balanced_matrix_ingot>);
IngotFormer.addRecipe(<liquid:liquified_coralium> * 144, <abyssalcraft:cingot>);
IngotFormer.addRecipe(<liquid:basalt_fluid> * 144, <taiga:basalt_ingot>);
IngotFormer.addRecipe(<liquid:tiberium_fluid> * 144, <taiga:tiberium_ingot>);
IngotFormer.addRecipe(<liquid:aurorium_fluid> * 144, <taiga:aurorium_ingot>);
IngotFormer.addRecipe(<liquid:prometheum_fluid> * 144, <taiga:prometheum_ingot>);
IngotFormer.addRecipe(<liquid:duranite_fluid> * 144, <taiga:duranite_ingot>);
IngotFormer.addRecipe(<liquid:valyrium_fluid> * 144, <taiga:valyrium_ingot>);
IngotFormer.addRecipe(<liquid:vibranium_fluid> * 144, <taiga:vibranium_ingot>);
IngotFormer.addRecipe(<liquid:karmesine_fluid> * 144, <taiga:karmesine_ingot>);
IngotFormer.addRecipe(<liquid:jauxum_fluid> * 144, <taiga:jauxum_ingot>);
IngotFormer.addRecipe(<liquid:ovium_fluid> * 144, <taiga:ovium_ingot>);
IngotFormer.addRecipe(<liquid:terrax_fluid> * 144, <taiga:terrax_ingot>);
IngotFormer.addRecipe(<liquid:palladium_fluid> * 144, <taiga:palladium_ingot>);
IngotFormer.addRecipe(<liquid:uru_fluid> * 144, <taiga:uru_ingot>);
IngotFormer.addRecipe(<liquid:osram_fluid> * 144, <taiga:osram_ingot>);
IngotFormer.addRecipe(<liquid:abyssum_fluid> * 144, <taiga:abyssum_ingot>);
IngotFormer.addRecipe(<liquid:eezo_fluid> * 144, <taiga:eezo_ingot>);
IngotFormer.addRecipe(<liquid:triberium_fluid> * 144, <taiga:triberium_ingot>);
IngotFormer.addRecipe(<liquid:fractum_fluid> * 144, <taiga:fractum_ingot>);
IngotFormer.addRecipe(<liquid:violium_fluid> * 144, <taiga:violium_ingot>);
IngotFormer.addRecipe(<liquid:proxii_fluid> * 144, <taiga:proxii_ingot>);
IngotFormer.addRecipe(<liquid:tritonite_fluid> * 144, <taiga:tritonite_ingot>);
IngotFormer.addRecipe(<liquid:ignitz_fluid> * 144, <taiga:ignitz_ingot>);
IngotFormer.addRecipe(<liquid:imperomite_fluid> * 144, <taiga:imperomite_ingot>);
IngotFormer.addRecipe(<liquid:solarium_fluid> * 144, <taiga:solarium_ingot>);
IngotFormer.addRecipe(<liquid:nihilite_fluid> * 144, <taiga:nihilite_ingot>);
IngotFormer.addRecipe(<liquid:adamant_fluid> * 144, <taiga:adamant_ingot>);
IngotFormer.addRecipe(<liquid:dyonite_fluid> * 144, <taiga:dyonite_ingot>);
IngotFormer.addRecipe(<liquid:nucleum_fluid> * 144, <taiga:nucleum_ingot>);
IngotFormer.addRecipe(<liquid:lumix_fluid> * 144, <taiga:lumix_ingot>);
IngotFormer.addRecipe(<liquid:seismum_fluid> * 144, <taiga:seismum_ingot>);
IngotFormer.addRecipe(<liquid:astrium_fluid> * 144, <taiga:astrium_ingot>);
IngotFormer.addRecipe(<liquid:niob_fluid> * 144, <taiga:niob_ingot>);
IngotFormer.addRecipe(<liquid:yrdeen_fluid> * 144, <taiga:yrdeen_ingot>);
IngotFormer.addRecipe(<liquid:iox_fluid> * 144, <taiga:iox_ingot>);
IngotFormer.addRecipe(<liquid:meteorite_fluid> * 144, <taiga:meteorite_ingot>);
IngotFormer.addRecipe(<liquid:obsidiorite_fluid> * 144, <taiga:obsidiorite_ingot>);
IngotFormer.addRecipe(<liquid:dilithium_fluid> * 144, <taiga:dilithium_ingot>);
IngotFormer.addRecipe(<liquid:eco_basic_alloy> * 144, <additions:eco_basic_alloy_ingot>);
IngotFormer.addRecipe(<liquid:blue_alloy> * 144, <additions:blue_alloy_ingot>);
IngotFormer.addRecipe(<liquid:sodium_fluoride> * 666, <nuclearcraft:compound:3>);
IngotFormer.addRecipe(<liquid:cadmium_oxide> * 666, <additions:cadmium_oxide>);
IngotFormer.addRecipe(<liquid:cadmium_sulfide> * 666, <additions:cadmium_sulfide>);
IngotFormer.addRecipe(<liquid:cadmium_selenide> * 666, <additions:cadmium_selenide>);
IngotFormer.addRecipe(<liquid:cadmium_telluride> * 666, <additions:cadmium_telluride>);
IngotFormer.addRecipe(<liquid:cadmium_polonide> * 666, <additions:cadmium_polonide>);
IngotFormer.addRecipe(<liquid:cadmium_chalcogenide> * 144, <additions:cadmium_chalcogenide_ingot>);
IngotFormer.addRecipe(<liquid:boundless_alloy> * 144, <additions:boundless_alloy_ingot>);
IngotFormer.addRecipe(<liquid:liquidpenguinite> * 144, <moretcon:ingotpenguinite>);
IngotFormer.addRecipe(<liquid:liquidtrichromadentium> * 144, <moretcon:ingottrichromadentium>);
IngotFormer.addRecipe(<liquid:everite> * 144, <gct_additions:everite_ingot>);

SaltMixer.removeRecipeWithInput(<liquid:arsenic> * 1332, <liquid:nak> * 144);

SaltMixer.addRecipe(<liquid:arsenic> * 288, <liquid:nak> * 144, <liquid:arsenic_nak> * 144);
SaltMixer.addRecipe(<liquid:cryotheum> * 250, <liquid:liquid_helium> * 1000, <liquid:hecryo_liquid> * 1000);
SaltMixer.addRecipe(<liquid:meat> * 150, <liquid:culture_medium> * 50, <liquid:molten_solid_culture_medium> * 200);
SaltMixer.addRecipe(<liquid:concentrated_plant_essence> * 100, <liquid:mysterious_soul> * 400, <liquid:diluted_plant_essence> * 500);

ChemicalReactor.removeRecipeWithInput(<liquid:boron> * 72, <liquid:arsenic> * 333);
ChemicalReactor.removeRecipeWithInput(<liquid:liquidhydrogen> * 250, <liquid:fluorine> * 250);
ChemicalReactor.removeRecipeWithInput(<liquid:sulfur> * 333, <liquid:hydrogen> * 500);
ChemicalReactor.removeRecipeWithInput(<liquid:sodium> * 144, <liquid:sulfur> * 333);
ChemicalReactor.removeRecipeWithInput(<liquid:potassium> * 144, <liquid:sulfur> * 333);
ChemicalReactor.removeRecipeWithInput(<liquid:sulfur> * 333, <liquid:oxygen> * 500);
ChemicalReactor.removeRecipeWithInput(<liquid:witherite_water> * 1000, <liquid:nitric_acid> * 2000);
ChemicalReactor.removeRecipeWithInput(<liquid:oxygen> * 250, <liquid:fluorine> * 500);
ChemicalReactor.removeRecipeWithInput(<liquid:water> * 250, <liquid:fso_vapor> * 250);

ChemicalReactor.addRecipe(<liquid:nitric_acid> * 250, <liquid:hydrofluoric_acid> * 750, <liquid:aqua_fluoride> * 1000, null);
ChemicalReactor.addRecipe(<liquid:nitric_acid> * 250, <liquid:liquidhydrofluricacid> * 750, <liquid:aqua_fluoride> * 1000, null);
ChemicalReactor.addRecipe(<liquid:gallium_phosphide> * 333, <liquid:indium_phosphide> * 333, <liquid:gallium_indium_phosphide> * 72, null);
ChemicalReactor.addRecipe(<liquid:hydrogen_fluoride> * 250, <liquid:water> * 250, <liquid:hydrofluoric_acid> * 250, null);
ChemicalReactor.addRecipe(<liquid:liquidhydrogenchloride> * 250, <liquid:water> * 250, <liquid:hydrochloric_acid> * 250, null);
ChemicalReactor.addRecipe(<liquid:sulfur> * 36, <liquid:hydrogen> * 250, <liquid:hydrogen_sulfide> * 250, null);
ChemicalReactor.addRecipe(<liquid:sodium> * 144, <liquid:sulfur> * 72, <liquid:sodium_sulfide> * 72, null);
ChemicalReactor.addRecipe(<liquid:potassium> * 144, <liquid:sulfur> * 72, <liquid:potassium_sulfide> * 72, null);
ChemicalReactor.addRecipe(<liquid:hydrogen> * 250, <liquid:liquidchlorine> * 250, <liquid:liquidhydrogenchloride> * 500, null);
ChemicalReactor.addRecipe(<liquid:hydrogen> * 250, <liquid:fluorine> * 250, <liquid:hydrogen_fluoride> * 500, null);
ChemicalReactor.addRecipe(<liquid:boron> * 72, <liquid:arsenic> * 72, <liquid:bas> * 333, null);
ChemicalReactor.addRecipe(<liquid:burningsulfurflow> * 36, <liquid:oxygen> * 250, <liquid:sulfur_dioxide> * 250, null);
ChemicalReactor.addRecipe(<liquid:ammonia> * 400, <liquid:oxygen> * 500, <liquid:nitrogen_oxide> * 400, <liquid:water> * 600);
ChemicalReactor.addRecipe(<liquid:nitrogen_dioxide> * 750, <liquid:water> * 250, <liquid:nitric_acid> * 500, <liquid:nitrogen_oxide> * 250);
ChemicalReactor.addRecipe(<liquid:methane> * 250, <liquid:fluorine> * 250, <liquid:fluoromethane> * 250, <liquid:hydrogen_fluoride> * 250);
ChemicalReactor.addRecipe(<liquid:methane> * 250, <liquid:liquidchlorine> * 250, <liquid:chloromethane> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:chloromethane> * 250, <liquid:liquidchlorine> * 250, <liquid:dichloromethane> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:dichloromethane> * 250, <liquid:liquidchlorine> * 250, <liquid:trichloromethane> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:trichloromethane> * 250, <liquid:liquidchlorine> * 250, <liquid:carbon_tetrachloride> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:trichloromethane> * 250, <liquid:hydrogen_fluoride> * 250, <liquid:dichlorofluoromethane> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:dichlorofluoromethane> * 250, <liquid:hydrogen_fluoride> * 250, <liquid:chlorodifluoromethane> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:rich_brine> * 1000, <liquid:liquidchlorine> * 500, <liquid:poor_brine> * 750, <liquid:halogen_brine> * 250);
ChemicalReactor.addRecipe(<liquid:iodine_solution> * 1000, <liquid:carbon_tetrachloride> * 200, <liquid:water> * 1000, <liquid:iodine_carbon_tetrachloride_solution> * 200);
ChemicalReactor.addRecipe(<liquid:halogen_brine> * 100, <liquid:sulfur_dioxide> * 100, <liquid:bromine_gas> * 800, <liquid:iodine_solution> * 100);
ChemicalReactor.addRecipe(<liquid:platinum> * 72, <liquid:liquidchlorine> * 1000, <liquid:platinum_chloride> * 333, null);
ChemicalReactor.addRecipe(<liquid:platinum_chloride> * 333, <liquid:hydrochloric_acid> * 1000, <liquid:chloroplatinic_acid_solution> * 333, null);
ChemicalReactor.addRecipe(<liquid:chloroplatinic_acid_solution> * 333, <liquid:sodium_hydroxide_solution> * 666, <liquid:sodium_chloroplatinate_solution> * 333, null);
ChemicalReactor.addRecipe(<liquid:calcium_hydroxide_solution> * 333, <liquid:hydrochloric_acid> * 1000, <liquid:calcium_chloride_solution> * 333, null);
ChemicalReactor.addRecipe(<liquid:strontium_sulfide_solution> * 333, <liquid:hydrochloric_acid> * 1000, <liquid:strontium_chloride_solution> * 333, <liquid:hydrogen_sulfide> * 500);
ChemicalReactor.addRecipe(<liquid:barium_sulfide_solution> * 333, <liquid:hydrochloric_acid> * 1000, <liquid:barium_chloride_solution> * 333, <liquid:hydrogen_sulfide> * 500);
ChemicalReactor.addRecipe(<liquid:hydrogen_sulfide> * 250, <liquid:oxygen> * 375, <liquid:water> * 250, <liquid:sulfur_dioxide> * 250);
ChemicalReactor.addRecipe(<liquid:liquidgallium> * 72, <liquid:phosphorus> * 72, <liquid:gallium_phosphide> * 333, null);
ChemicalReactor.addRecipe(<liquid:indium> * 72, <liquid:phosphorus> * 72, <liquid:indium_phosphide> * 333, null);
ChemicalReactor.addRecipe(<liquid:phosphine> * 1000, <liquid:oxygen> * 750, <liquid:phosphorus_pentaoxide> * 333, <liquid:water> * 1500);
ChemicalReactor.addRecipe(<liquid:phosphorus> * 144, <liquid:oxygen> * 1250, <liquid:phosphorus_pentaoxide> * 333, null);
ChemicalReactor.addRecipe(<liquid:phosphorus_pentaoxide> * 333, <liquid:water> * 1500, <liquid:phosphoric_acid> * 1000, null);
ChemicalReactor.addRecipe(<liquid:phosphorus> * 144, <liquid:liquidchlorine> * 1500, <liquid:phosphorus_trichloride> * 1000, null);
ChemicalReactor.addRecipe(<liquid:phosphoric_acid> * 500, <liquid:sodium_hydroxide_solution> * 333, <liquid:sodium_dihydrogen_phosphate_solution> * 333, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:sodium_dihydrogen_phosphate_solution> * 333, <liquid:sodium_hydroxide_solution> * 333, <liquid:sodium_hydrogen_phosphate_solution> * 333, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:sodium_hydrogen_phosphate_solution> * 333, <liquid:sodium_hydroxide_solution> * 333, <liquid:sodium_phosphate_solution> * 333, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:magnesium> * 72, <liquid:sulfuric_acid> * 500, <liquid:magnesium_sulfate_solution> * 333, <liquid:hydrogen> * 500);
ChemicalReactor.addRecipe(<liquid:zinc> * 72, <liquid:liquidchlorine> * 500, <liquid:zinc_chloride> * 333, null);
ChemicalReactor.addRecipe(<liquid:manganese> * 72, <liquid:liquidchlorine> * 500, <liquid:manganese_chloride> * 333, null);
ChemicalReactor.addRecipe(<liquid:iron> * 72, <liquid:sulfuric_acid> * 500, <liquid:iron_2_sulfate_solution> * 333, <liquid:hydrogen> * 500);
ChemicalReactor.addRecipe(<liquid:zinc_chloride> * 333, <liquid:water> * 500, <liquid:zinc_chloride_solution> * 333, null);
ChemicalReactor.addRecipe(<liquid:manganese_chloride> * 333, <liquid:water> * 500, <liquid:manganese_chloride_solution> * 333, null);
ChemicalReactor.addRecipe(<liquid:molybdenum> * 72, <liquid:oxygen> * 750, <liquid:molybdenum_trioxide> * 333, null);
ChemicalReactor.addRecipe(<liquid:molybdenum_trioxide> * 333, <liquid:sodium_hydroxide_solution> * 666, <liquid:sodium_molybdate_solution> * 333, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:cadmium> * 144, <liquid:oxygen> * 500, <liquid:cadmium_oxide> * 666, null);
ChemicalReactor.addRecipe(<liquid:cadmium> * 144, <liquid:sulfur> * 144, <liquid:cadmium_sulfide> * 666, null);
ChemicalReactor.addRecipe(<liquid:cadmium> * 144, <liquid:selenium> * 144, <liquid:cadmium_selenide> * 666, null);
ChemicalReactor.addRecipe(<liquid:cadmium> * 144, <liquid:tellurium> * 144, <liquid:cadmium_telluride> * 666, null);
ChemicalReactor.addRecipe(<liquid:cadmium> * 144, <liquid:polonium> * 144, <liquid:cadmium_polonide> * 666, null);
ChemicalReactor.addRecipe(<liquid:selenium_dioxide> * 144, <liquid:water> * 1000, <liquid:selenous_acid_solution> * 1000, null);
ChemicalReactor.addRecipe(<liquid:sodium_tellurite_solution> * 666, <liquid:sulfuric_acid> * 1000, <liquid:tellurous_acid_solution> * 666, <liquid:sodium_sulfate_solution> * 666);
ChemicalReactor.addRecipe(<liquid:tellurous_acid_solution> * 666, <liquid:hydrogen> * 1000, <liquid:tellurium> * 144, <liquid:water> * 1000);
ChemicalReactor.addRecipe(<liquid:rich_brine> * 500, <liquid:ammonia> * 500, <liquid:ammonia_brine> * 500, null);
ChemicalReactor.addRecipe(<liquid:c4_i4_difluorodiphenylmethanone> * 250, <liquid:hydroquinone_solution> * 250, <liquid:polyetheretherketone> * 36, <liquid:hydrofluoric_acid> * 500);
ChemicalReactor.addRecipe(<liquid:uranyl_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:uranium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:neptunyl_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:neptunium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:plutonyl_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:plutonium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:americium_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:americium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:curium_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:curium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:berkelium_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:berkelium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:californium_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:californium> * 144, <liquid:nitrogen_dioxide> * 250, 2.0d, 4.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:einsteinium_252_nitrate> * 666, <liquid:hydrogen> * 1500, <liquid:einsteinium_252> * 144, <liquid:nitrogen_dioxide> * 250, 8.0d, 40.0d, 0.004d);
ChemicalReactor.addRecipe(<liquid:methanol> * 500, <liquid:oxygen> * 250, <liquid:formaldehyde> * 500, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:formaldehyde> * 500, <liquid:oxygen> * 250, <liquid:formic_acid> * 500, null);
ChemicalReactor.addRecipe(<liquid:formic_acid> * 250, <liquid:hydrogen> * 500, <liquid:methanol> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:ethanol> * 500, <liquid:oxygen> * 250, <liquid:acetaldehyde> * 500, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:acetaldehyde> * 500, <liquid:oxygen> * 250, <liquid:acetic_acid> * 500, null);
ChemicalReactor.addRecipe(<liquid:carbon_monoxide> * 250, <liquid:ammonia> * 250, <liquid:formamide> * 250, null);
ChemicalReactor.addRecipe(<liquid:formamide> * 1500, <liquid:phosphorus_pentaoxide> * 333, <liquid:hydrogen_cyanide> * 1500, <liquid:phosphoric_acid> * 1000);
ChemicalReactor.addRecipe(<liquid:ethene> * 250, <liquid:hydrogen_peroxide> * 250, <liquid:ethylene_glycol> * 250, null);
ChemicalReactor.addRecipe(<liquid:acetone> * 250, <liquid:hydrogen_cyanide> * 250, <liquid:2_hydroxy_2_methylpropanenitrile> * 250, null);
ChemicalReactor.addRecipe(<liquid:2_hydroxy_2_methylpropanenitrile> * 500, <liquid:water> * 1000, <liquid:alpha_hydroxyisobutyric_acid_solution> * 333, <liquid:ammonia> * 500);
ChemicalReactor.addRecipe(<liquid:ethene> * 250, <liquid:liquidchlorine> * 250, <liquid:1_2_dichloroethane> * 250, null);
ChemicalReactor.addRecipe(<liquid:2_chloroethylamine> * 500, <liquid:ammonia> * 1000, <liquid:ethylenediamine> * 500, <liquid:ammonium_chloride_solution> * 333);
ChemicalReactor.addRecipe(<liquid:1_2_dichloroethane> * 500, <liquid:ammonia> * 1000, <liquid:2_chloroethylamine> * 500, <liquid:ammonium_chloride_solution> * 333);
ChemicalReactor.addRecipe(<liquid:ethylenediamine> * 250, <liquid:2_chloroethylamine> * 250, <liquid:diethylenetriamine> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:acetic_acid> * 250, <liquid:liquidchlorine> * 250, <liquid:chloroacetic_acid> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:diethylenetriaminepentaacetic_acid_pentasodium_salt_solution> * 500, <liquid:hydrochloric_acid> * 2500, <liquid:diethylenetriaminepentaacetic_acid_solution> * 333, <liquid:sodium_chloride> * 1665, 2.0d, 6.0d, 0.0d);
ChemicalReactor.addRecipe(<liquid:benzene> * 250, <liquid:methanol> * 250, <liquid:toluene> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:toluene> * 250, <liquid:methanol> * 250, <liquid:paraxylene> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:liquidhydrogenchloride> * 250, <liquid:sulfur_trioxide> * 250, <liquid:chlorosulfonic_acid> * 250, null);
ChemicalReactor.addRecipe(<liquid:benzene> * 250, <liquid:ethene> * 250, <liquid:ethylbenzene> * 250, null);
ChemicalReactor.addRecipe(<liquid:ethylbenzene> * 250, <liquid:ethene> * 250, <liquid:p_diethylbenzene> * 250, null);
ChemicalReactor.addRecipe(<liquid:paraxylene> * 250, <liquid:methanol> * 250, <liquid:1_2_4_trimethylbenzene> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:1_2_4_trimethylbenzene> * 250, <liquid:methanol> * 250, <liquid:durene> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:durene> * 250, <liquid:oxygen> * 1500, <liquid:pyromellitic_acid> * 250, <liquid:water> * 1000);
ChemicalReactor.addRecipe(<liquid:pyromellitic_acid> * 750, <liquid:phosphorus_pentaoxide> * 333, <liquid:pyromellitic_dianhydride> * 750, <liquid:phosphoric_acid> * 1000);
ChemicalReactor.addRecipe(<liquid:benzene> * 250, <liquid:liquidchlorine> * 250, <liquid:chlorobenzene> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:chlorobenzene> * 250, <liquid:nitric_acid> * 250, <liquid:p_chloronitrobenzene> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:phenol> * 1000, <liquid:ammonium_persulfate_solution> * 1000, <liquid:catechol> * 1000, <liquid:ammonium_bisulfate_solution> * 666);
ChemicalReactor.addRecipe(<liquid:catechol> * 1000, <liquid:nitric_acid> * 1000, <liquid:4_nitrocatechol> * 1000, <liquid:water> * 1000);
ChemicalReactor.addRecipe(<liquid:phenol> * 250, <liquid:sulfuric_acid> * 500, <liquid:2_hydroxy_1_3_benzenedisulfonic_acid> * 250, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:2_hydroxy_1_3_benzenedisulfonic_acid> * 250, <liquid:nitric_acid> * 250, <liquid:2_hydroxy_5_nitro_1_3_benzenedisulfonic_acid> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:2_hydroxy_5_nitro_1_3_benzenedisulfonic_acid> * 250, <liquid:water> * 500, <liquid:p_nitrophenol> * 250, <liquid:sulfuric_acid> * 500);
ChemicalReactor.addRecipe(<liquid:p_nitrophenol> * 250, <liquid:p_chloronitrobenzene> * 250, <liquid:bis_4_nitrophenyl_ether> * 250, <liquid:liquidhydrogenchloride> * 250);
ChemicalReactor.addRecipe(<liquid:bis_4_nitrophenyl_ether> * 250, <liquid:hydrogen> * 1500, <liquid:c4_i4_diaminodiphenyl_ether> * 250, <liquid:water> * 1000);
ChemicalReactor.addRecipe(<liquid:pyromellitic_dianhydride> * 250, <liquid:c4_i4_diaminodiphenyl_ether> * 250, <liquid:pyroxene> * 36, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:benzene> * 250, <liquid:hydrogen> * 750, <liquid:cyclohexane> * 250, null);
ChemicalReactor.addRecipe(<liquid:cyclohexane> * 250, <liquid:oxygen> * 250, <liquid:cyclohexanone> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:ammonia> * 250, <liquid:hydrogen_peroxide> * 250, <liquid:hydroxylamine> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:cyclohexanone> * 250, <liquid:hydroxylamine> * 250, <liquid:cyclohexanone_oxime> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:cyclohexanone_oxime> * 250, <liquid:sulfuric_acid> * 100, <liquid:caprolactam> * 250, <liquid:sulfuric_acid> * 100);
ChemicalReactor.addRecipe(<liquid:witherite_water> * 333, <liquid:hydrochloric_acid> * 1000, <liquid:barium_chloride_solution> * 333, <liquid:carbon_dioxide> * 500);
ChemicalReactor.addRecipe(<liquid:witherite_water> * 333, <liquid:nitric_acid> * 1000, <liquid:barium_nitrate_solution> * 333, <liquid:carbon_dioxide> * 500);
ChemicalReactor.addRecipe(<liquid:silicon_tetrafluoride> * 250, <liquid:sodium> * 144, <liquid:sodium_fluoride> * 666, <liquid:silicon> * 36);
ChemicalReactor.addRecipe(<liquid:carbon> * 144, <liquid:silicon> * 144, <liquid:sic> * 144, null);
ChemicalReactor.addRecipe(<liquid:polystyrene> * 144, <liquid:chlorosulfonic_acid> * 1000, <liquid:sulfonated_polystyrene> * 144, <liquid:liquidhydrogenchloride> * 1000);
ChemicalReactor.addRecipe(<liquid:phosphorus_trichloride> * 1000, <liquid:water> * 3000, <liquid:phosphorous_acid> * 1000, <liquid:liquidhydrogenchloride> * 3000);
ChemicalReactor.addRecipe(<liquid:ethylene_glycol> * 1875, <liquid:phosphorus_pentaoxide> * 333, <liquid:pentaethylene_glycol> * 375, <liquid:phosphoric_acid> * 1000);
ChemicalReactor.addRecipe(<liquid:pentaethylene_glycol> * 1000, <liquid:liquidhydrogenchloride> * 2000, <liquid:dichloropentaethylene_glycol> * 1000, <liquid:water> * 2000);
ChemicalReactor.addRecipe(<liquid:nitrobenzo_18_crown_6_solution> * 666, <liquid:hydrogen> * 1500, <liquid:aminobenzo_18_crown_6_solution> * 666, <liquid:water> * 1000);
ChemicalReactor.addRecipe(<liquid:crown_ether_phosphonated_styrene_divinylbenzene_copolymer> * 144, <liquid:chlorosulfonic_acid> * 1000, <liquid:crown_ether_phosphonic_sulfonated_styrene_divinylbenzene_copolymer> * 144, <liquid:liquidhydrogenchloride> * 1000);
ChemicalReactor.addRecipe(<liquid:calcium_lactate_solution> * 1000, <liquid:sulfuric_acid> * 1000, <liquid:lactic_acid> * 1332, <liquid:calcium_sulfate_solution> * 666);
ChemicalReactor.addRecipe(<liquid:sodium_nitrite_solution> * 666, <liquid:sulfuric_acid> * 500, <liquid:nitrous_acid_solution> * 1000, <liquid:sodium_sulfate_solution> * 333);
ChemicalReactor.addRecipe(<liquid:boron> * 72, <liquid:fluorine> * 750, <liquid:boron_trifluoride> * 500, null);
ChemicalReactor.addRecipe(<liquid:boron_trifluoride> * 250, <liquid:hydrofluoric_acid> * 250, <liquid:fluoroboric_acid> * 250, null);
ChemicalReactor.addRecipe(<liquid:nitrobenzene> * 250, <liquid:hydrogen> * 750, <liquid:aniline> * 250, <liquid:water> * 500);
ChemicalReactor.addRecipe(<liquid:benzene> * 250, <liquid:nitric_acid> * 250, <liquid:nitrobenzene> * 250, <liquid:water> * 250);
ChemicalReactor.addRecipe(<liquid:sodium_hydroxide_solution> * 333, <liquid:fluorine> * 500, <liquid:sodium_fluoride_solution> * 333, <liquid:oxygen_difluoride> * 250);

Crystallizer.addRecipe(<liquid:iodine_carbon_tetrachloride_solution> * 200, <jaopca:dust.iodine>);
Crystallizer.addRecipe(<liquid:chloroplatinic_acid_solution> * 666, <additions:chloroplatinic_acid>);
Crystallizer.addRecipe(<liquid:sodium_chloroplatinate_solution> * 666, <additions:sodium_chloroplatinate>);
Crystallizer.addRecipe(<liquid:calcium_hydroxide_solution> * 666, <additions:calcium_hydroxide>);
Crystallizer.addRecipe(<liquid:strontium_sulfide_solution> * 666, <additions:strontium_sulfide>);
Crystallizer.addRecipe(<liquid:barium_sulfide_solution> * 666, <additions:barium_sulfide>);
Crystallizer.addRecipe(<liquid:calcium_chloride_solution> * 666, CaCl2);
Crystallizer.addRecipe(<liquid:strontium_chloride_solution> * 666, SrCl2);
Crystallizer.addRecipe(<liquid:barium_chloride_solution> * 666, BaCl2);
Crystallizer.addRecipe(<liquid:sodium_phosphate_solution> * 666, <additions:sodium_phosphate>);
Crystallizer.addRecipe(<liquid:sodium_dihydrogen_phosphate_solution> * 666, <additions:sodium_dihydrogen_phosphate>);
Crystallizer.addRecipe(<liquid:sodium_hydrogen_phosphate_solution> * 666, <additions:sodium_hydrogen_phosphate>);
Crystallizer.addRecipe(<liquid:ammonium_chloride_solution> * 666, <additions:ammonium_chloride>);
Crystallizer.addRecipe(<liquid:magnesium_sulfate_solution> * 666, <additions:magnesium_sulfate>);
Crystallizer.addRecipe(<liquid:iron_2_sulfate_solution> * 666, <additions:iron_2_sulfate>);
Crystallizer.addRecipe(<liquid:zinc_chloride_solution> * 666, <additions:zinc_chloride>);
Crystallizer.addRecipe(<liquid:manganese_chloride_solution> * 666, <additions:manganese_chloride>);
Crystallizer.addRecipe(<liquid:sodium_hydrogen_carbonate_solution> * 666, <additions:sodium_hydrogen_carbonate>);
Crystallizer.addRecipe(<liquid:sodium_molybdate_solution> * 666, <additions:sodium_molybdate>);
Crystallizer.addRecipe(<liquid:erebus_organic_fluid> * 500, <additions:erebus_complex>);
Crystallizer.addRecipe(<liquid:sodium_sulfate_solution> * 666, <additions:sodium_sulfate>);
Crystallizer.addRecipe(<liquid:calcium_acetate_solution> * 666, <additions:calcium_acetate>);
Crystallizer.addRecipe(<liquid:lactic_acid> * 666, <additions:lactic_acid_powder>, 1.0d, 2.0d, 0.0d);
Crystallizer.addRecipe(<liquid:alpha_hydroxyisobutyric_acid_solution> * 666, <additions:alpha_hydroxyisobutyric_acid>, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:diethylenetriaminepentaacetic_acid_solution> * 666, <additions:dtpa>, 2.0d, 6.0d, 0.0d);
Crystallizer.addRecipe(<liquid:uranyl_nitrate_solution> * 666, UN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:neptunyl_nitrate_solution> * 666, NpN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:plutonyl_nitrate_solution> * 666, PuN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:americium_nitrate_solution> * 666, AmN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:curium_nitrate_solution> * 666, CmN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:berkelium_nitrate_solution> * 666, BkN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:californium_nitrate_solution> * 666, CfN, 2.0d, 4.0d, 0.0d);
Crystallizer.addRecipe(<liquid:einsteinium_252_nitrate_solution> * 666, Es252N, 8.0d, 40.0d, 0.004d);

IngotFormer.addRecipe(<liquid:uranium> * 144, UIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:neptunium> * 144, NpIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:plutonium> * 144, PuIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:americium> * 144, AmIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:curium> * 144, CmIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:berkelium> * 144, BkIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:californium> * 144, CfIngot, 1.0d, 1.0d, 0.0d);
IngotFormer.addRecipe(<liquid:einsteinium_252> * 144, <contenttweaker:einsteinium52>, 8.0d, 40.0d, 0.004d);

Enricher.removeRecipeWithOutput(<liquid:barium_nitrate_solution> * 1332);

Enricher.addRecipe(<ore:dustIodine>, <liquid:carbon_tetrachloride> * 200, <liquid:iodine_carbon_tetrachloride_solution> * 200);
Enricher.addRecipe(<ore:ingotIodine>, <liquid:carbon_tetrachloride> * 200, <liquid:iodine_carbon_tetrachloride_solution> * 200);
Enricher.addRecipe(<ore:dustChloroplatinicAcid>, <liquid:water> * 1000, <liquid:chloroplatinic_acid_solution> * 666);
Enricher.addRecipe(<ore:dustSodiumChloroplatinate>, <liquid:water> * 1000, <liquid:sodium_chloroplatinate_solution> * 666);
Enricher.addRecipe(<ore:dustCalciumOxide>, <liquid:water> * 1500, <liquid:calcium_hydroxide_solution> * 666);
Enricher.addRecipe(<ore:dustCalciumHydroxide>, <liquid:water> * 1000, <liquid:calcium_hydroxide_solution> * 666);
Enricher.addRecipe(<ore:dustCalciumChloride>, <liquid:water> * 1000, <liquid:calcium_chloride_solution> * 666);
Enricher.addRecipe(<ore:dustStrontiumChloride>, <liquid:water> * 1000, <liquid:strontium_chloride_solution> * 666);
Enricher.addRecipe(<ore:dustBariumChloride>, <liquid:water> * 1000, <liquid:barium_chloride_solution> * 666);
Enricher.addRecipe(<ore:dustStrontiumSulfide>, <liquid:water> * 1000, <liquid:strontium_sulfide_solution> * 666);
Enricher.addRecipe(<ore:dustBariumSulfide>, <liquid:water> * 1000, <liquid:barium_sulfide_solution> * 666);
Enricher.addRecipe(<ore:dustSodiumPhosphate>, <liquid:water> * 1000, <liquid:sodium_phosphate_solution> * 666);
Enricher.addRecipe(<ore:dustSodiumDihydrogenPhosphate>, <liquid:water> * 1000, <liquid:sodium_dihydrogen_phosphate_solution> * 666);
Enricher.addRecipe(<ore:dustSodiumHydrogenPhosphate>, <liquid:water> * 1000, <liquid:sodium_hydrogen_phosphate_solution> * 666);
Enricher.addRecipe(<ore:dustPhosphorusPentaoxide>, <liquid:water> * 3000, <liquid:phosphoric_acid> * 2000);
Enricher.addRecipe(<ore:dustAmmoniumChloride>, <liquid:water> * 1000, <liquid:ammoniu m_chloride_solution> * 666);
Enricher.addRecipe(<ore:dustMagnesiumSulfate>, <liquid:water> * 1000, <liquid:magnesium_sulfate_solution> * 666);
Enricher.addRecipe(<ore:dustIron(II)Sulfate>, <liquid:water> * 1000, <liquid:iron_2_sulfate_solution> * 666);
Enricher.addRecipe(<ore:dustZincChloride>, <liquid:water> * 1000, <liquid:zinc_chloride_solution> * 666);
Enricher.addRecipe(<ore:dustManganeseChloride>, <liquid:water> * 1000, <liquid:manganese_chloride_solution> * 666);
Enricher.addRecipe(<ore:dustSodiumHydrogenCarbonate>, <liquid:water> * 1000, <liquid:sodium_hydrogen_carbonate_solution> * 666);
Enricher.addRecipe(<ore:dustCryotheum>, <liquid:liquid_helium> * 1000, <liquid:hecryo_liquid> * 1000);
Enricher.addRecipe(<ore:dustSodiumMolybdate>, <liquid:water> * 1000, <liquid:sodium_molybdate_solution> * 666);
Enricher.addRecipe(<ore:dustSodiumSulfate>, <liquid:water> * 1000, <liquid:sodium_sulfate_solution> * 666);
Enricher.addRecipe(UN, <liquid:water> * 1000, <liquid:uranyl_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(NpN, <liquid:water> * 1000, <liquid:neptunyl_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(PuN, <liquid:water> * 1000, <liquid:plutonyl_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(AmN, <liquid:water> * 1000, <liquid:americium_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(CmN, <liquid:water> * 1000, <liquid:curium_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(BkN, <liquid:water> * 1000, <liquid:berkelium_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(CfN, <liquid:water> * 1000, <liquid:californium_nitrate_solution> * 666, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(Es252N, <liquid:water> * 1000, <liquid:einsteinium_252_nitrate_solution> * 666, 8.0d, 40.0d, 0.004d);
Enricher.addRecipe(<ore:dustBariumOxide>, <liquid:nitric_acid> * 2000, <liquid:barium_nitrate_solution> * 666);
Enricher.addRecipe(<ore:dustBariumOxide>, <liquid:hydrochloric_acid> * 2000, <liquid:barium_chloride_solution> * 666);
Enricher.addRecipe(<ore:gemCalciumCarbide>, <liquid:water> * 2000, <liquid:ethyne> * 1000, 0.05d);
Enricher.addRecipe(<additions:calcium_oxide>, <liquid:acetic_acid> * 2000, <liquid:calcium_acetate_solution> * 666);
Enricher.addRecipe(<additions:calcium_carbonate> * 2, <liquid:sugar> * 144, <liquid:calcium_lactate_solution> * 2000, 5.0d);
Enricher.addRecipe(<trinity:trinitite_shard>, <liquid:hydrofluoric_acid> * 1000, <liquid:trinitite_leachate> * 1000, 2.5d);
Enricher.addRecipe(<additions:alpha_hydroxyisobutyric_acid>, <liquid:ammonia> * 1000, <liquid:ammonium_alpha_hydroxyisobutyrate_solution> * 1000, 2.0d, 4.0d, 0.0d);
Enricher.addRecipe(<additions:lactic_acid_powder>, <liquid:water> * 1000, <liquid:lactic_acid> * 666, 1.0d, 2.0d, 0.0d);
Enricher.addRecipe(<additions:dtpa>, <liquid:lactic_acid> * 1000, <liquid:diethylenetriaminepentaacetic_acid_lactic_acid_eluent> * 1000, 2.0d, 6.0d, 0.0d);
Enricher.addRecipe(<additions:dtpa>, <liquid:water> * 1000, <liquid:diethylenetriaminepentaacetic_acid_solution> * 1000, 2.0d, 6.0d, 0.0d);
Enricher.addRecipe(<additions:alpha_hydroxyisobutyric_acid>, <liquid:water> * 1000, <liquid:alpha_hydroxyisobutyric_acid_solution> * 666);
Enricher.addRecipe(<additions:calcium_acetate>, <liquid:water> * 1000, <liquid:calcium_acetate_solution> * 666);
Enricher.addRecipe(allSpecialFlowers, <liquid:diluted_plant_essence> * 100, <liquid:concentrated_plant_essence_precursor> * 100);

Infuser.addRecipe(<botania:manaresource:5>, <liquid:concentrated_plant_essence> * 250, <gct_additions:botanical_soul>, 2.0d, 8.0d);
Infuser.addRecipe(<ore:blockIronwood>, <liquid:tarantula_poison> * 250, <additions:petrified_ironwood_block>);
Infuser.addRecipe(<tconstruct:slime:3>, <liquid:tarantula_poison> * 250, <additions:evilblood_slime_block>);
Infuser.addRecipe(<ore:blockTerrasteel>, <liquid:tarantula_poison> * 250, <jaopca:block.terrasteel_poisonous>);

Electrolyzer.addRecipe(<liquid:brine> * 1000, <liquid:sodium_hydroxide_solution> * 666, <liquid:hydrogen> * 500, <liquid:liquidchlorine> * 500, null, 1.0d, 1.0d, 0.0d);
Electrolyzer.addRecipe(<liquid:sodium_chloride> * 333, <liquid:sodium> * 72, <liquid:liquidchlorine> * 250, null, null);
Electrolyzer.addRecipe(<liquid:potassium_chloride> * 333, <liquid:potassium> * 72, <liquid:liquidchlorine> * 250, null, null, 1.5d, 2.0d);
Electrolyzer.addRecipe(<liquid:rubidium_chloride> * 333, <liquid:rubidium> * 72, <liquid:liquidchlorine> * 250, null, null, 5.0d, 15.0d);
Electrolyzer.addRecipe(<liquid:cesium_chloride> * 333, <liquid:caesium> * 72, <liquid:liquidchlorine> * 250, null, null, 7.0d, 20.0d);
Electrolyzer.addRecipe(<liquid:platinum_chloride> * 333, <liquid:platinum> * 72, <liquid:liquidchlorine> * 1000, null, null);
Electrolyzer.addRecipe(<liquid:hydrochloric_acid> * 500, <liquid:hydrogen> * 250, <liquid:liquidchlorine> * 250, null, null);
Electrolyzer.addRecipe(<liquid:calcium_chloride> * 333, <liquid:calcium> * 72, <liquid:liquidchlorine> * 500, null, null, 1.5d, 2.0d);
Electrolyzer.addRecipe(<liquid:strontium_chloride> * 333, <liquid:strontium> * 72, <liquid:liquidchlorine> * 500, null, null, 3.0d, 6.0d);
Electrolyzer.addRecipe(<liquid:barium_chloride> * 333, <liquid:barium> * 72, <liquid:liquidchlorine> * 500, null, null, 4.5d, 10.0d);

Centrifuge.removeRecipeWithInput(<liquid:arsenic_nak> * 144);

Centrifuge.addRecipe(<liquid:arsenic_nak> * 144, <liquid:arsenic> * 288, <liquid:nak> * 144, null, null, null, null);
Centrifuge.addRecipe(<liquid:trinitite_leachate> * 500, <liquid:fluorosilicic_acid_solution> * 450, <liquid:actinide_solution> * 50, null, null, null, null, 3.0d, 20.0d, number(20.0d, p));
Centrifuge.addRecipe(<liquid:fso_vapor> * 250, <liquid:fluorine> * 250, <liquid:sulfur_trioxide> * 250, null, null, null, null);

Supercooler.addRecipe(<liquid:bromine_gas> * 8000, <liquid:bromine> * 25, 0.9d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:hydrogen> * 8000, <liquid:liquid_hydrogen> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:nitrogen> * 8000, <liquid:liquid_nitrogen> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:oxygen> * 8000, <liquid:liquid_oxygen> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:fluorine> * 8000, <liquid:liquid_fluorine> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:neon> * 8000, <liquid:liquid_neon> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:liquidchlorine> * 8000, <liquid:liquid_chlorine> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:argon> * 8000, <liquid:liquid_argon> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:krypton> * 8000, <liquid:liquid_krypton> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:xenon> * 8000, <liquid:liquid_xenon> * 25, 1.0d, 1.0d, 0.0d);
Supercooler.addRecipe(<liquid:radon> * 8000, <liquid:liquid_radon> * 25, 1.0d, 1.0d, 0.000004d);

Separator.addRecipe(<ore:dustSodiumChloroplatinate>, PtCl4, NaCl * 2);
Separator.addRecipe(<ore:dustPotassiumChloroplatinate>, PtCl4, KCl * 2);
Separator.addRecipe(<ore:dustRubidiumChloroplatinate>, PtCl4, RbCl * 2);
Separator.addRecipe(<ore:dustCesiumChloroplatinate>, PtCl4, CsCl * 2);

val Sgl as IItemStack = <appliedenergistics2:material:47>;

Assembler.addRecipe(<modularmachinery:blockinputbus>, Sgl * 2, null, null, <modularmachineryaddons:blocksingularityiteminputbus>);
Assembler.addRecipe(<modularmachinery:blockinputbus:1>, Sgl * 4, null, null, <modularmachineryaddons:blocksingularityiteminputbus:1>);
Assembler.addRecipe(<modularmachinery:blockinputbus:2>, Sgl * 8, null, null, <modularmachineryaddons:blocksingularityiteminputbus:2>);
Assembler.addRecipe(<modularmachinery:blockinputbus:3>, Sgl * 16, null, null, <modularmachineryaddons:blocksingularityiteminputbus:3>);
Assembler.addRecipe(<modularmachinery:blockinputbus:4>, Sgl * 32, null, null, <modularmachineryaddons:blocksingularityiteminputbus:4>);
Assembler.addRecipe(<modularmachinery:blockinputbus:5>, Sgl * 64, null, null, <modularmachineryaddons:blocksingularityiteminputbus:5>);
Assembler.addRecipe(<modularmachinery:blockinputbus:6>, Sgl * 64, Sgl * 64, null, <modularmachineryaddons:blocksingularityiteminputbus:6>);
Assembler.addRecipe(<modularmachinery:blockoutputbus>, Sgl * 2, null, null, <modularmachineryaddons:blocksingularityitemoutputbus>);
Assembler.addRecipe(<modularmachinery:blockoutputbus:1>, Sgl * 4, null, null, <modularmachineryaddons:blocksingularityitemoutputbus:1>);
Assembler.addRecipe(<modularmachinery:blockoutputbus:2>, Sgl * 8, null, null, <modularmachineryaddons:blocksingularityitemoutputbus:2>);
Assembler.addRecipe(<modularmachinery:blockoutputbus:3>, Sgl * 16, null, null, <modularmachineryaddons:blocksingularityitemoutputbus:3>);
Assembler.addRecipe(<modularmachinery:blockoutputbus:4>, Sgl * 32, null, null, <modularmachineryaddons:blocksingularityitemoutputbus:4>);
Assembler.addRecipe(<modularmachinery:blockoutputbus:5>, Sgl * 64, null, null, <modularmachineryaddons:blocksingularityitemoutputbus:5>);
Assembler.addRecipe(<modularmachinery:blockoutputbus:6>, Sgl * 64, Sgl * 64, null, <modularmachineryaddons:blocksingularityitemoutputbus:6>);
Assembler.addRecipe(<mmce_complement:input_assembly_hatch>, <modularmachinery:blocksmartinterface>, <ore:circuitFinal>, null, <mmce_complement:data_input_assembly_hatch>);
Assembler.addRecipe(<mmce_complement:input_assembly_hatch:1>, <modularmachinery:blocksmartinterface>, <ore:circuitFinal>, null, <mmce_complement:data_input_assembly_hatch:1>);
Assembler.addRecipe(<mmce_complement:input_assembly_hatch:2>, <modularmachinery:blocksmartinterface>, <ore:circuitFinal>, null, <mmce_complement:data_input_assembly_hatch:2>);
Assembler.addRecipe(<mmce_complement:input_assembly_hatch:3>, <modularmachinery:blocksmartinterface>, <ore:circuitFinal>, null, <mmce_complement:data_input_assembly_hatch:3>);
Assembler.addRecipe(<mmce_complement:input_assembly_hatch:4>, <modularmachinery:blocksmartinterface>, <ore:circuitFinal>, null, <mmce_complement:data_input_assembly_hatch:4>);
Assembler.addRecipe(<modularmachinery:blockmepatternprovider>, <modularmachinery:blocksmartinterface>, <ore:circuitArcane> * 2, null, <mmce_complement:me_data_pattern_provider>);
Assembler.addRecipe(<mmce_complement:me_pattern_provider_ii>, <modularmachinery:blocksmartinterface>, <ore:circuitArcane> * 8, null, <mmce_complement:me_data_pattern_provider_ii>);

Pressurizer.addRecipe(<ore:compressed1xCobblestone> * 3, <compactmachines3:wallbreakable> * 32, 0.25d, 0.25d);

val ErebusPlants as IItemStack[] = [
    <erebus:planted_flower>,
    <erebus:planted_flower:1>,
    <erebus:planted_flower:2>,
    <erebus:planted_flower:3>,
    <erebus:planted_flower:4>,
    <erebus:planted_flower:5>,
    <erebus:planted_flower:6>,
    <erebus:planted_flower:7>,
    <erebus:planted_flower:8>,
    <erebus:planted_flower:9>,
    <erebus:planted_flower:10>,
    <erebus:planted_flower:11>,
    <erebus:planted_flower:12>,
    <erebus:planted_flower:13>,
    <erebus:planted_flower:14>,
    <erebus:small_plant>,
    <erebus:small_plant:1>,
    <erebus:small_plant:2>,
    <erebus:small_plant:3>,
    <erebus:small_plant:4>,
    <erebus:small_plant:5>,
    <erebus:small_plant:6>,
    <erebus:double_plant>,
    <erebus:double_plant:1>,
    <erebus:double_plant:2>,
    <erebus:double_plant:3>,
    <erebus:double_plant:4>,
    <erebus:double_plant:5>,
    <erebus:double_plant:6>,
    <erebus:double_plant:7>,
    <erebus:dark_capped_mushroom>,
    <erebus:sarcastic_czech_mushroom>,
    <erebus:grandmas_shoes_mushroom>,
    <erebus:dutch_cap_mushroom>,
    <erebus:kaizers_fingers_mushroom>
];

for plant in ErebusPlants {
    Extractor.addRecipe(plant, null, <liquid:erebus_organic_fluid> * 20);
}

Extractor.addRecipe(<gct_additions:botanical_soul>, <botania:manaresource:5>, <liquid:concentrated_plant_essence> * 200, 10.0d, 8.0d);
Extractor.addRecipe(<gct_additions:botanical_stone>, <gct_additions:alf_stone>, <liquid:concentrated_plant_essence> * 50, 1.5d, 4.0d);
Extractor.addRecipe(<additions:tarantula_poison_bottle>, <minecraft:glass_bottle>, <liquid:tarantula_poison> * 250, 0.05d, 0.1d);

DecayHastener.addRecipe(<ore:dustIridium192>, <mekanism:dust:2>, 0.12d, 1.0d, number(850.0d, u));
DecayHastener.addRecipe(<ore:dustGold198>, <thaumcraft:quicksilver>, 0.059d, 1.0d, 20.5d);
DecayHastener.addRecipe(<ore:ingotAstatine>, <nuclearcraft:fission_dust>, 0.025d, 1.0d, 2.5d);
DecayHastener.addRecipe(<ore:ingotRadon>, <thermalfoundation:material:67>, 0.06d, 1.0d, number(24.5d, m));
DecayHastener.addRecipe(<ore:ingotFrancium>, <thermalfoundation:material:67>, 0.0175d, 1.0d, 1.3d);
DecayHastener.addRecipe(<ore:ingotActinium>, <thermalfoundation:material:67>, 1.0d, 1.0d, number(26.0d, n));
DecayHastener.addRecipe(<ore:ingotProtactinium>, <jaopca:dust.actinium>, 5.2d, 1.0d, number(32.0d, n));

Radiation.setRadiationLevel(<additions:pit_cf253>, 2.65d);
Radiation.setRadiationLevel(<additions:pit_es254>, 1.36d);
Radiation.setRadiationLevel(<trinity:core_cf253>, number(2.65d, m));
Radiation.setRadiationLevel(<trinity:core_es254>, number(1.36d, m));
Radiation.setRadiationLevel(<trinity:salted_core_cf253>, number(2.65d, m));
Radiation.setRadiationLevel(<trinity:salted_core_es254>, number(1.36d, m));
Radiation.setRadiationLevel(<trinity:bomb_cf253>, number(26.5d, u));
Radiation.setRadiationLevel(<trinity:bomb_es254>, number(13.6d, u));
Radiation.setRadiationLevel(<trinity:salted_bomb_cf253>, number(26.5d, u));
Radiation.setRadiationLevel(<trinity:salted_bomb_es254>, number(13.6d, u));

Radiation.setMaterialRadiationLevel("Technetium", 0.000000000985d);
Radiation.setMaterialRadiationLevel("Promethium", 0.064d);
Radiation.setMaterialRadiationLevel("Astatine", 1.28d);
Radiation.setMaterialRadiationLevel("Radon", 0.032d);
Radiation.setMaterialRadiationLevel("Francium", 0.144d);
Radiation.setMaterialRadiationLevel("Actinium", 0.00054d);
Radiation.setMaterialRadiationLevel("Protactinium", 0.0000014d);
Radiation.setMaterialRadiationLevel("Neptunium", 0.00000075d);
Radiation.setMaterialRadiationLevel("Americium", 0.00122d);
Radiation.setMaterialRadiationLevel("Curium", 0.0000405d);
Radiation.setMaterialRadiationLevel("Berkelium", 0.00095d);
Radiation.setMaterialRadiationLevel("Californium", 0.0016d);
Radiation.setMaterialRadiationLevel("Einsteinium", 0.006d);
Radiation.setMaterialRadiationLevel("Fermium", 0.0085d);
Radiation.setMaterialRadiationLevel("Mendelevium", 0.009d);
Radiation.setMaterialRadiationLevel("Nobelium", 0.015d);
Radiation.setMaterialRadiationLevel("Lawrencium", 0.06d);
Radiation.setMaterialRadiationLevel("Rutherfordium", 0.15d);
Radiation.setMaterialRadiationLevel("Dubnium", 0.48d);
Radiation.setMaterialRadiationLevel("Seaborgium", 0.6d);
Radiation.setMaterialRadiationLevel("Bohrium", 0.72d);
Radiation.setMaterialRadiationLevel("Hassium", 1.85d);
Radiation.setMaterialRadiationLevel("Meitnerium", 2.11d);
Radiation.setMaterialRadiationLevel("Darmstadtium", 3.16d);
Radiation.setMaterialRadiationLevel("Roentgenium", 5.2d);
Radiation.setMaterialRadiationLevel("Copernicium", 6.0d);
Radiation.setMaterialRadiationLevel("Nihonium", 10.5d);
Radiation.setMaterialRadiationLevel("Flerovium", 1.8d);
Radiation.setMaterialRadiationLevel("Moscovium", 15.6d);
Radiation.setMaterialRadiationLevel("Livermorium", 20.5d);
Radiation.setMaterialRadiationLevel("Tennessine", 30.0d);
Radiation.setMaterialRadiationLevel("Oganesson", 42.0d);

Radiation.setMaterialRadiationLevel("Iridium192", 0.00018d);
Radiation.setMaterialRadiationLevel("Irradium", 0.00085d);
Radiation.setMaterialRadiationLevel("Nucleum", 0.000012d);
Radiation.setMaterialRadiationLevel("CadmiumPolonide", number(191.0d, m));
Radiation.setMaterialRadiationLevel("UranylNitrate", number(2.2d, n));
Radiation.setMaterialRadiationLevel("NeptunylNitrate", number(750.0d, n));
Radiation.setMaterialRadiationLevel("PlutonylNitrate", number(42.0d, u));
Radiation.setMaterialRadiationLevel("AmericiumNitrate", number(1.22d, m));
Radiation.setMaterialRadiationLevel("CuriumNitrate", number(40.5d, u));
Radiation.setMaterialRadiationLevel("BerkeliumNitrate", number(950.0d, u));
Radiation.setMaterialRadiationLevel("CaliforniumNitrate", number(1.6d, m));
Radiation.setMaterialRadiationLevel("Einsteinium252All", 0.012d);
Radiation.setMaterialRadiationLevel("Einsteinium252Nitrate", 0.006d);

Radiation.setMaterialPrefixRadiationMultiplier("gem", 1.0d);
Radiation.setMaterialPrefixRadiationMultiplier("brewed", 0.8d);
Radiation.setMaterialPrefixRadiationMultiplier("compound", 0.8d);
Radiation.setMaterialPrefixRadiationMultiplier("infused", 0.8d);
Radiation.setMaterialPrefixRadiationMultiplier("pured", 0.8d);
Radiation.setMaterialPrefixRadiationMultiplier("radiation", 1.5d);
Radiation.setMaterialPrefixRadiationMultiplier("reduced", 0.8d);
Radiation.setMaterialPrefixRadiationMultiplier("starlight", 0.8d);
Radiation.setMaterialPrefixRadiationMultiplier("cluster", 0.8d);
