/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 3000

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import mods.mekanism.infuser;
import mods.mekanism.enrichment;
import mods.mekanism.purification;
import mods.mekanism.separator;
import mods.mekanism.GasConversion;
import mods.mekanism.reaction;
import mods.mekanism.combiner;
import mods.mekanism.chemical.oxidizer as chemicalOxidizer;
import mods.mekanism.chemical.infuser as chemicalInfuser;
import mods.mekanism.chemical.dissolution as chemicalDissolution;

GasConversion.register(<liquid:nitrogen>, <gas:nitrogen>);
GasConversion.register(<liquid:helium>, <gas:helium>);
GasConversion.register(<liquid:neon>, <gas:neon>);
GasConversion.register(<liquid:argon>, <gas:argon>);
GasConversion.register(<liquid:krypton>, <gas:krypton>);
GasConversion.register(<liquid:xenon>, <gas:xenon>);
GasConversion.register(<liquid:radon>, <gas:radon>);
GasConversion.register(<liquid:nitrogen_oxide>, <gas:nitrogenoxide>);
GasConversion.register(<liquid:nitrogen_dioxide>, <gas:nitrogendioxide>);
GasConversion.register(<liquid:nitric_acid>, <gas:nitricacid>);
GasConversion.register(<liquid:carbon_monoxide>, <gas:carbonoxide>);
GasConversion.register(<liquid:carbon_dioxide>, <gas:carbondioxide>);
GasConversion.register(<liquid:hydrochloric_acid>, <gas:hydrochloricacid>);
GasConversion.register(<liquid:bromine_gas>, <gas:bromine>);
GasConversion.register(<liquid:fluorine>, <gas:fluorine>);
GasConversion.register(<liquid:hydrogen_fluoride>, <gas:hydrogenfluoride>);
GasConversion.register(<liquid:ammonia>, <gas:ammonia>);
GasConversion.register(<liquid:sodium_hydroxide_solution>, <gas:sodiumhydroxide>);

separator.removeRecipe(<liquid:brine>);

infuser.removeRecipe(<mekanism:otherdust:1>);

infuser.addRecipe("OSGLOGLAS", 10, <mekanism:atomicalloy>, <additions:imaginative_alloy>);
infuser.addRecipe("PORPEZITE", 10, <additions:imaginative_alloy>, <additions:shadowing_alloy>);
infuser.addRecipe("SCIENTIFICITE", 10, <additions:shadowing_alloy>, <additions:imitate_alloy>);
infuser.addRecipe("CARBON", 160, <jaopca:dust.calcium>, <additions:calcium_carbide>);

enrichment.addRecipe(<jaopca:dust.osgloglas>, <additions:compressed_osgloglas>);
enrichment.addRecipe(<jaopca:dust.porpezite>, <additions:compressed_porpezite>);
enrichment.addRecipe(<jaopca:dust.scientificite>, <additions:scientificite_compressed>);

purification.addRecipe(<thermalfoundation:material>, <gas:oxygen>, <additions:iron_oxide_dust>);
purification.addRecipe(<ore:dustSalt>, <gas:oxygen>, <additions:sodium_chloride>);
purification.addRecipe(<ore:dustCelestium>, <gas:oxygen>, <additions:strontium_sulfate>);
purification.addRecipe(<ore:dustBarite>, <gas:oxygen>, <additions:barium_sulfate>);

separator.addRecipe(<liquid:brine> * 4, 640, <gas:chlorine> * 1, <gas:sodiumhydroxide> * 2);

chemicalOxidizer.addRecipe(<minecraft:coal>, <gas:carbonoxide> * 50);
chemicalOxidizer.addRecipe(<minecraft:coal_block>, <gas:carbonoxide> * 450);
chemicalOxidizer.addRecipe(<minecraft:coal:1>, <gas:carbonoxide> * 50);
chemicalOxidizer.addRecipe(<actuallyadditions:block_misc:5>, <gas:carbonoxide> * 450);
chemicalOxidizer.addRecipe(<thermalfoundation:material:802>, <gas:carbonoxide> * 80);
chemicalOxidizer.addRecipe(<thermalfoundation:storage_resource:1>, <gas:carbonoxide> * 720);

chemicalInfuser.addRecipe(<gas:oxygen>, <gas:carbonoxide> * 2, <gas:carbondioxide> * 2);
chemicalInfuser.addRecipe(<gas:hydrogenchloride> * 1, <gas:water> * 1, <gas:hydrochloricacid> * 1);
chemicalInfuser.addRecipe(<gas:nitrogenoxide> * 2, <gas:oxygen> * 1, <gas:nitrogendioxide> * 2);
chemicalInfuser.addRecipe(<gas:hydrogen> * 3, <gas:nitrogen>, <gas:ammonia> * 2);
chemicalInfuser.addRecipe(<gas:hydrogenfluoride> * 1, <gas:water> * 1, <gas:hydrofluoricacid> * 1);
chemicalInfuser.addRecipe(<gas:hydrogen> * 1, <gas:fluorine> * 1, <gas:hydrogenfluoride> * 2);

chemicalDissolution.addRecipe(<ore:gemCalciumCarbide>, <gas:ethyne> * 1000);

reaction.removeRecipe(<mekanism:hdpe_pellet>, <gas:oxygen> * 5, <mekanism:substrate>, <liquid:liquidethene> * 50, <gas:oxygen> * 10);

reaction.addRecipe(<mekanism:biofuel> * 8, <liquid:lava> * 50, <gas:hydrogen> * 100, <mekanism:scrap>, <gas:water> * 10, 1000, 100);
reaction.addRecipe(<mekanism:substrate>, <liquid:liquidethene> * 125, <gas:oxygen> * 10, <mekanism:hdpe_pellet>, <gas:oxygen> * 5, 50000, 200);

combiner.removeAllRecipes();