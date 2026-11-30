/*
 * This script is created for the GreedyCraft modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission. 
 */

import mods.naturesaura.Altar;
import mods.naturesaura.TreeRitual;

TreeRitual.addRecipe("fabric_of_nature", <minecraft:sapling>, <additions:fabric_of_nature>, 200, [
    <naturesaura:sky_ingot>,
    <naturesaura:infused_iron_block>,
    <additions:daynight_ingot>,
    <additions:twilight_crystal_ingot>,
    <naturesaura:sky_ingot>,
    <naturesaura:infused_iron_block>,
    <additions:daynight_ingot>,
    <additions:twilight_crystal_ingot>
]);

TreeRitual.addRecipe("token_emotion", <minecraft:sapling>, <additions:token_emotion>, 60, [
    <naturesaura:token_joy>,
    <naturesaura:token_fear>,
    <naturesaura:token_anger>,
    <naturesaura:token_sorrow>,
    <naturesaura:token_euphoria>,
    <naturesaura:token_terror>,
    <naturesaura:token_rage>,
    <naturesaura:token_grief>
]);

TreeRitual.addRecipe("eb_altar", <minecraft:sapling>, <gct_additions:earthbound_altar>, 200, [
    <additions:fusion_matrix_block>,
    <botania:manaresource:3>,
    <botania:manaresource:3>,
    <additions:token_emotion>,
    <additions:terra_alloy_block>,
    <botania:manaresource:3>,
    <botania:manaresource:3>,
    <additions:token_emotion>,
]);

TreeRitual.addRecipe("daynight_ingot", <minecraft:sapling>, <additions:daynight_ingot> * 4, 150, [
    <additions:apollonium_ingot>,
    <journey:gorbitegem>,
    <theaurorian:auroriansteel>,
    <journey:gorbitegem>,
    <gct_additions:fallen_metal_nugget>,
    <journey:gorbitegem>,
    <tconevo:metal:2>,
    <journey:gorbitegem>
]);

TreeRitual.addRecipe("seasonite_ingot", <minecraft:sapling>, <additions:seasonite_ingot> * 2, 500, [
    <additions:springium_ingot>,
    <additions:summerium_ingot>,
    <additions:autumnium_ingot>,
    <additions:winterium_ingot>
]);