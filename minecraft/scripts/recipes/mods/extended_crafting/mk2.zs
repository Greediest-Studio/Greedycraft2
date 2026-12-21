#priority 3000

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import mods.avaritia.ExtremeCrafting;
import mods.avaritia.Compressor;
import mods.ctintegration.util.RecipePattern;
import mods.extendedcrafting.TableCrafting;

var orbs as IIngredient = 
	<bloodmagic:blood_orb>.withTag({orb: "bloodmagic:transcendent"}) | 
	<bloodmagic:blood_orb>.withTag({orb: "gctcore:eldritch"}) | 
	<bloodmagic:blood_orb>.withTag({orb: "gctcore:murder"}) |
	<bloodmagic:blood_orb>.withTag({orb: "gctcore:truth"}) |
	<bloodmagic:blood_orb>.withTag({orb: "gctcore:endless"}) |
	<bloodmagic:blood_orb>.withTag({orb: "gctcore:origin"}) |
	<bloodmagic:blood_orb>.withTag({orb: "gctcore:the_end"}) |
	<avaritia:armok_orb>;

mods.extendedcrafting.TableCrafting.addShapeless(0, <gct_additions:rainboquartz> * 24, [<ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:gemQuartz>, <ore:nuggetChromasteel>]);

mods.extendedcrafting.TableCrafting.addShaped(0, <denseneutroncollectors:compressed_neutron_collector>, [
	[null, null, <ore:ingotCoalescenceMatrix>, null, null], 
	[null, <ore:ingotIron>, <avaritia:resource:2>, <ore:ingotIron>, null], 
	[<ore:ingotCoalescenceMatrix>, <avaritia:resource:2>, <avaritia:neutron_collector>, <avaritia:resource:2>, <ore:ingotCoalescenceMatrix>], 
	[null, <ore:ingotIron>, <avaritia:resource:2>, <ore:ingotIron>, null], 
	[null, null, <ore:ingotCoalescenceMatrix>, null, null]
]);
recipes.remove(<cyclicmagic:tool_mount_inverse>);
mods.extendedcrafting.TableCrafting.addShaped(0, <cyclicmagic:tool_mount_inverse>, [
	[<ore:ingotIron>, <ore:ingotIron>, <ore:ingotIron>, <minecraft:lead>, null], 
	[<ore:ingotIron>, <ore:ingotIron>, null, null, <minecraft:lead>], 
	[null, null, null, <minecraft:lead>, null], 
	[null, null, <ore:itemLeather>, <minecraft:lead>, <ore:itemLeather>], 
	[null, null, <ore:itemLeather>, <ore:itemLeather>, null]
]);
mods.extendedcrafting.TableCrafting.addShapeless(0, <gct_additions:primordial_stone> * 24, [<thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <ore:nuggetPrimordial>]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:primordial_vis_receiver>, [
	[null, null, <ore:nuggetAdaminite>, null, null], 
	[null, <ore:nuggetAdaminite>, <ore:ingotPrimordial>, <ore:nuggetAdaminite>, null], 
	[<gct_additions:primordial_stone>, null, <ore:nuggetAdaminite>, null, <gct_additions:primordial_stone>], 
	[<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>], 
	[<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:arcane_vis_receiver>, [
	[null, null, <ore:nuggetMithrillium>, null, null], 
	[null, <ore:nuggetMithrillium>, <ore:ingotVoid>, <ore:nuggetMithrillium>, null], 
	[<thaumcraft:stone_arcane>, null, <ore:nuggetMithrillium>, null, <thaumcraft:stone_arcane>], 
	[<thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>], 
	[<thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>, <thaumcraft:stone_arcane>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:primordial_portal_holder_down>, [
	[<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>], 
	[<gct_additions:primordial_stone>, <ore:ingotPrimordial>, null, <ore:ingotPrimordial>, <gct_additions:primordial_stone>], 
	[<ore:ingotPrimordial>, null, null, null, <ore:ingotPrimordial>], 
	[null, null, null, null, null], 
	[null, null, null, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:primordial_portal_holder_up>, [
	[null, null, null, null, null], 
	[null, null, null, null, null], 
	[<ore:ingotPrimordial>, null, null, null, <ore:ingotPrimordial>], 
	[<gct_additions:primordial_stone>, <ore:ingotPrimordial>, null, <ore:ingotPrimordial>, <gct_additions:primordial_stone>], 
	[<gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>, <gct_additions:primordial_stone>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:essenceofdarkerrealm>, [
	[null, <ore:ingotSanite>, <gct_additions:shoggothtancale>, <ore:ingotSanite>, null], 
	[<ore:ingotSanite>, <gct_additions:shoggothtancale>, <ore:nuclearShadow>, <gct_additions:shoggothtancale>, <ore:ingotSanite>], 
	[<gct_additions:shoggothtancale>, <ore:nuclearShadow>, <ore:stoneDarkDense>, <ore:nuclearShadow>, <gct_additions:shoggothtancale>], 
	[<ore:ingotSanite>, <gct_additions:shoggothtancale>, <ore:nuclearShadow>, <gct_additions:shoggothtancale>, <ore:ingotSanite>], 
	[null, <ore:ingotSanite>, <gct_additions:shoggothtancale>, <ore:ingotSanite>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:keyofdark>, [
	[<gct_additions:essenceofdarkrealm>, null, null, <abyssalcraft:oc>, null], 
	[null, <gct_additions:essenceofdarkrealm>, <abyssalcraft:oc>, <abyssalcraft:soulreaper>, <abyssalcraft:oc>], 
	[null, null, <gct_additions:essenceofdarkrealm>, <abyssalcraft:oc>, null], 
	[null, <ore:blockEthaxium>, null, <gct_additions:essenceofdarkrealm>, null], 
	[<ore:blockEthaxium>, null, null, null, <gct_additions:essenceofdarkrealm>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:essenceofdarkrealm>, [
	[null, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, null], 
	[<ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>], 
	[<ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>], 
	[<ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>], 
	[null, <ore:gemShadow>, <ore:gemShadow>, <ore:gemShadow>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:sanity_altar>, [
	[<ore:ingotSanite>, null, null, null, <ore:ingotSanite>], 
	[<abyssalcraft:darkstone_brick>, <ore:ingotSanite>, <ore:ingotCthulhurite>, <ore:ingotSanite>, <abyssalcraft:darkstone_brick>], 
	[null, <ore:gemShadow>, <ore:blockSanite>, <ore:gemShadow>, null], 
	[null, null, <abyssalcraft:darkstone_brick>, null, null], 
	[null, null, <ore:gemShadow>, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <journey:heartlrg>, [
	[<scalinghealth:heartcontainer>, null, null, null, <scalinghealth:heartcontainer>], 
	[<scalinghealth:heartcontainer>, <scalinghealth:heartcontainer>, <scalinghealth:heartcontainer>, <scalinghealth:heartcontainer>, <scalinghealth:heartcontainer>], 
	[<scalinghealth:heartcontainer>, <ore:ingotBoundMetal>, <journey:heartmed>, <ore:ingotBoundMetal>, <scalinghealth:heartcontainer>], 
	[null, <scalinghealth:heartcontainer>, <ore:ingotBoundMetal>, <scalinghealth:heartcontainer>, null], 
	[null, null, <scalinghealth:heartcontainer>, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <journey:heartult>, [
	[<cyclicmagic:heart_food>, null, null, null, <cyclicmagic:heart_food>], 
	[<cyclicmagic:heart_food>, <cyclicmagic:heart_food>, <cyclicmagic:heart_food>, <cyclicmagic:heart_food>, <cyclicmagic:heart_food>], 
	[<cyclicmagic:heart_food>, <ore:ingotCrimsonite>, <journey:heartlrg>, <ore:ingotCrimsonite>, <cyclicmagic:heart_food>], 
	[null, <cyclicmagic:heart_food>, <ore:ingotCrimsonite>, <cyclicmagic:heart_food>, null], 
	[null, null, <cyclicmagic:heart_food>, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <journey:heartsen>, [
	[null, null, <ore:ingotDullium>, null, null], 
	[null, <ore:ingotDullium>, <ore:ingotDullium>, <ore:ingotDullium>, null], 
	[<ore:ingotDullium>, <ore:ingotDullium>, <journey:heartult>, <ore:ingotDullium>, <ore:ingotDullium>], 
	[null, <ore:ingotDullium>, <ore:ingotDullium>, <ore:ingotDullium>, null], 
	[null, null, <ore:ingotDullium>, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <additions:heaven_gem>, [
	[null, null, <ore:ingotPhotonium>, null, null], 
	[null, null, <ore:ingotDaynight>, null, null], 
	[null, <ore:ingotDaynight>, <ore:coreEpic>, <ore:ingotDaynight>, null], 
	[null, null, <ore:ingotDaynight>, null, null], 
	[null, null, <ore:ingotShadowium>, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:everheaven>, [
	[<extendedcrafting:material:48>, <ore:ingotUmbrium>, <extendedcrafting:material:48>, <ore:ingotUmbrium>, <extendedcrafting:material:48>], 
	[<ore:ingotUmbrium>, <ore:ingotDaynight>, <ore:ingotDaynight>, <ore:ingotDaynight>, <ore:ingotUmbrium>], 
	[<extendedcrafting:material:48>, <ore:ingotDaynight>, <ore:gemHeaven>, <ore:ingotDaynight>, <extendedcrafting:material:48>], 
	[<ore:ingotUmbrium>, <ore:ingotDaynight>, <ore:ingotDaynight>, <ore:ingotDaynight>, <ore:ingotUmbrium>], 
	[<extendedcrafting:material:48>, <ore:ingotUmbrium>, <extendedcrafting:material:48>, <ore:ingotUmbrium>, <extendedcrafting:material:48>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_1>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeMetatronB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_2>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeRatzielB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_3>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeZaphkielB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_4>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeZadkielB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_5>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeChamaelB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_6>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeMichaelB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_7>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeHanielB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_8>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeRaphaelB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_9>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeGabrielB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:rune_active_10>, [
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[<ore:dustShadowium>, <ore:dustElfsteel>, <ore:runeSandalphonB>, <ore:dustElfsteel>, <ore:dustShadowium>], 
	[<ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustElfsteel>, <ore:dustShadowium>, <ore:dustPhotonium>], 
	[null, <ore:dustPhotonium>, <ore:dustShadowium>, <ore:dustPhotonium>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:naturalline>, [
	[null, null, null, null, null], 
	[null, <gct_additions:naturalline_scrap>, <gct_additions:naturalline_scrap>, <gct_additions:naturalline_scrap>, null], 
	[null, <gct_additions:naturalline_scrap>, <gct_additions:naturalline_scrap>, <gct_additions:naturalline_scrap>, null], 
	[null, <gct_additions:naturalline_scrap>, <gct_additions:naturalline_scrap>, <gct_additions:naturalline_scrap>, null], 
	[null, null, null, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <additions:sanite_ethaxium_capsule> * 16, [
	[null, null, null, null, null], 
	[null, <ore:ingotSanite>, <ore:ingotEthaxium>, <ore:ingotEthaxium>, null], 
	[<ore:ingotSanite>, <ore:ingotEthaxium>, <ore:ingotEthaxium>, <ore:ingotEthaxium>, <ore:ingotEthaxium>], 
	[null, <ore:ingotSanite>, <ore:ingotEthaxium>, <ore:ingotEthaxium>, null], 
	[null, null, null, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:essence_of_warped_ruin>, [
	[null, <gct_additions:warped_soul>, <gct_additions:warped_soul>, <gct_additions:warped_soul>, null], 
	[<gct_additions:warped_soul>, <ore:ingotAzathothium>, <ore:stoneAbyssExtended>, <ore:ingotNyarlathotepium>, <gct_additions:warped_soul>], 
	[<gct_additions:warped_soul>, <ore:stoneAbyssExtended>, <ore:stoneAbyssExtended>, <ore:stoneAbyssExtended>, <gct_additions:warped_soul>], 
	[<gct_additions:warped_soul>, <ore:ingotYogsothothium>, <ore:stoneAbyssExtended>, <ore:ingotShubniggurathium>, <gct_additions:warped_soul>], 
	[null, <gct_additions:warped_soul>, <gct_additions:warped_soul>, <gct_additions:warped_soul>, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockparallelcontroller:2>, [
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>], 
	[<ore:blockModularium>, <modularmachinery:blockparallelcontroller:6>, <ore:ingotChromasteel>, <modularmachinery:blockparallelcontroller:6>, <ore:blockModularium>], 
	[<ore:blockRedstone>, <ore:ingotChromasteel>, <modularmachinery:blockcontroller>, <ore:ingotChromasteel>, <ore:blockRedstone>], 
	[<ore:blockModularium>, <modularmachinery:blockcontroller>, <ore:ingotChromasteel>, <modularmachinery:blockcontroller>, <ore:blockModularium>], 
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockparallelcontroller:7>, [
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>], 
	[<ore:blockModularium>, <modularmachinery:blockparallelcontroller:2>, <ore:ingotCosmilite>, <modularmachinery:blockparallelcontroller:2>, <ore:blockModularium>], 
	[<ore:blockRedstone>, <ore:ingotCosmilite>, <modularmachinery:blockcontroller>, <ore:ingotCosmilite>, <ore:blockRedstone>], 
	[<ore:blockModularium>, <modularmachinery:blockcontroller>, <ore:ingotCosmilite>, <modularmachinery:blockcontroller>, <ore:blockModularium>], 
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockparallelcontroller:3>, [
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>], 
	[<ore:blockModularium>, <modularmachinery:blockparallelcontroller:7>, <ore:ingotFinallium>, <modularmachinery:blockparallelcontroller:7>, <ore:blockModularium>], 
	[<ore:blockRedstone>, <ore:ingotFinallium>, <modularmachinery:blockcontroller>, <ore:ingotFinallium>, <ore:blockRedstone>], 
	[<ore:blockModularium>, <modularmachinery:blockcontroller>, <ore:ingotFinallium>, <modularmachinery:blockcontroller>, <ore:blockModularium>], 
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockparallelcontroller:8>, [
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>], 
	[<ore:blockModularium>, <modularmachinery:blockparallelcontroller:3>, <ore:ingotWavite>, <modularmachinery:blockparallelcontroller:3>, <ore:blockModularium>], 
	[<ore:blockRedstone>, <ore:ingotWavite>, <modularmachinery:blockcontroller>, <ore:ingotWavite>, <ore:blockRedstone>], 
	[<ore:blockModularium>, <modularmachinery:blockcontroller>, <ore:ingotWavite>, <modularmachinery:blockcontroller>, <ore:blockModularium>], 
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockparallelcontroller:4>, [
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>], 
	[<ore:blockModularium>, <modularmachinery:blockparallelcontroller:8>, <ore:ingotElementine>, <modularmachinery:blockparallelcontroller:8>, <ore:blockModularium>], 
	[<ore:blockRedstone>, <ore:ingotElementine>, <modularmachinery:blockcontroller>, <ore:ingotElementine>, <ore:blockRedstone>], 
	[<ore:blockModularium>, <modularmachinery:blockcontroller>, <ore:ingotElementine>, <modularmachinery:blockcontroller>, <ore:blockModularium>], 
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockparallelcontroller:9>, [
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>], 
	[<ore:blockModularium>, <modularmachinery:blockparallelcontroller:4>, <ore:ingotGreed>, <modularmachinery:blockparallelcontroller:4>, <ore:blockModularium>], 
	[<ore:blockRedstone>, <ore:ingotGreed>, <modularmachinery:blockcontroller>, <ore:ingotGreed>, <ore:blockRedstone>], 
	[<ore:blockModularium>, <modularmachinery:blockcontroller>, <ore:ingotGreed>, <modularmachinery:blockcontroller>, <ore:blockModularium>], 
	[<ore:blockModularium>, <ore:blockModularium>, <ore:blockRedstone>, <ore:blockModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:consciousness_brain_mk1>, [
	[null, <ore:rottenFlesh>, <ore:ingotScientificite>, <ore:rottenFlesh>, null], 
	[<ore:listAllmeatraw>, <gct_additions:ancient_shoggoth_mud>, <ore:heartContainer>, <gct_additions:ancient_shoggoth_mud>, <ore:listAllmeatraw>], 
	[<ore:listAllmeatraw>, <gct_additions:ancient_shoggoth_mud>, <thaumcraft:brain>, <gct_additions:ancient_shoggoth_mud>, <ore:listAllmeatraw>], 
	[<ore:listAllmeatraw>, <gct_additions:ancient_shoggoth_mud>, <ore:ingotFinallium>, <gct_additions:ancient_shoggoth_mud>, <ore:listAllmeatraw>], 
	[null, <ore:rottenFlesh>, <ore:ingotScientificite>, <ore:rottenFlesh>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:ga_in_p2_press>, [
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotEugardite>, <additions:germanium_press>, <ore:ingotEugardite>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:logic_press_3>, [
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotEugardite>, <additions:logic_press_2>, <ore:ingotEugardite>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:engineering_press_3>, [
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotEugardite>, <additions:engineering_press_2>, <ore:ingotEugardite>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:calculation_press_3>, [
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotEugardite>, <additions:calculation_press_2>, <ore:ingotEugardite>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <crazyae:material:35>, <ore:ingotEugardite>, <crazyae:material:35>, <ore:ingotOsgloglas>], 
	[<ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, <ore:ingotOsgloglas>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:blood_rune_economy>, [
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotGhostMetal>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotDullium>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<ore:ingotGhostMetal>, <ore:ingotDullium>, <additions:slate_7>, <ore:ingotDullium>, <ore:ingotGhostMetal>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotDullium>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, orbs.reuse(), <bloodmagic:blood_rune>, <bloodmagic:blood_rune>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:blood_rune_personal>, [
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotOraclium>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <additions:city_defender_medal>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<ore:ingotOraclium>, <crazyae:material:35>, <additions:slate_7>, <crazyae:material:35>, <ore:ingotOraclium>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <appliedenergistics2:material:41>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, orbs.reuse(), <bloodmagic:blood_rune>, <bloodmagic:blood_rune>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:blood_rune_purify>, [
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotMana>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotCosmicNeutronium>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<ore:ingotMana>, <ore:ingotEthaxium>, <additions:slate_6>, <ore:ingotEthaxium>, <ore:ingotMana>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotEthaxium>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, orbs.reuse(), <bloodmagic:blood_rune>, <bloodmagic:blood_rune>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:blood_rune_thread>, [
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:ingotDraconiumAwakened>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <modularmachinery:blockparallelcontroller:1>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<ore:ingotDraconiumAwakened>, <ore:blockModularium>, <additions:slate_6>, <ore:blockModularium>, <ore:ingotDraconiumAwakened>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, <ore:blockModularium>, <bloodmagic:blood_rune>, <bloodmagic:blood_rune>], 
	[<bloodmagic:blood_rune>, <bloodmagic:blood_rune>, orbs.reuse(), <bloodmagic:blood_rune>, <bloodmagic:blood_rune>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:upgrade_efficiency>, [
	[null, <ore:plateZincargentum>, <ore:ingotNiobiumTitanium>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:ingotNiobiumTitanium>, <ore:plateZincargentum>, <ore:ingotNiobiumTitanium>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:ingotNiobiumTitanium>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:ingotNiobiumTitanium>, <ore:modularUpgradeBlank>, <ore:ingotNiobiumTitanium>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:upgrade_energy>, [
	[null, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:ingotFlux>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:modularUpgradeBlank>, <ore:plateZincargentum>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:upgrade_expand>, [
	[null, <ore:plateZincargentum>, <ore:ingotElfsteel>, <ore:plateZincargentum>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:ingotCrimsonite>, <ore:plateZincargentum>, <ore:ingotTwilightCrystal>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:plateZincargentum>, <ore:ingotAscensionite>], 
	[<ore:plateZincargentum>, <ironchest:iron_chest:5>, <ore:plateZincargentum>, <ore:ingotRefinedObsidian>, <ore:plateZincargentum>], 
	[<ore:plateZincargentum>, <ore:plateZincargentum>, <ore:modularUpgradeBlank>, <ore:plateZincargentum>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:breedum_core>, [
	[<ore:ingotBreedum>, <ore:ingotUracilite>, null, <ore:ingotUracilite>, <ore:ingotBreedum>], 
	[<ore:ingotUracilite>, null, <ore:ingotBalancedMatrix>, null, <ore:ingotUracilite>], 
	[null, <ore:ingotBalancedMatrix>, <ore:blockBreedum>, <ore:ingotBalancedMatrix>, null], 
	[<ore:ingotUracilite>, null, <ore:ingotBalancedMatrix>, null, <ore:ingotUracilite>], 
	[<ore:ingotBreedum>, <ore:ingotUracilite>, null, <ore:ingotUracilite>, <ore:ingotBreedum>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:senterian_builder_lab>, [
	[<ore:ingotMortum>, <ore:gemGorbite>, <ore:ingotMortum>, <ore:gemGorbite>, <ore:ingotMortum>], 
	[<ore:gemGorbite>, <ore:ingotDullium>, <ore:gemEnderillium>, <ore:ingotDullium>, <ore:gemGorbite>], 
	[<ore:ingotMortum>, <ore:gemEnderillium>, <ore:ingotChromasteel>, <ore:gemEnderillium>, <ore:ingotMortum>], 
	[<ore:gemGorbite>, <ore:ingotDullium>, <ore:gemEnderillium>, <ore:ingotDullium>, <ore:gemGorbite>], 
	[<ore:ingotMortum>, <ore:gemGorbite>, <ore:ingotMortum>, <ore:gemGorbite>, <ore:ingotMortum>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:valasium_decode_panel>, [
	[null, <ore:ingotValasium>, null, <ore:ingotValasium>, null], 
	[<ore:ingotValasium>, <ore:ingotValasium>, <ore:ingotTrichromadentium>, <ore:ingotValasium>, <ore:ingotValasium>], 
	[null, <ore:ingotTrichromadentium>, null, <ore:ingotTrichromadentium>, null], 
	[<ore:ingotValasium>, <ore:ingotValasium>, <ore:ingotTrichromadentium>, <ore:ingotValasium>, <ore:ingotValasium>], 
	[null, <ore:ingotValasium>, null, <ore:ingotValasium>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <contenttweaker:bauble_source_of_swamp>, [
	[<ore:ingotIzumium>, null, <ore:demonshard>, null, <ore:ingotIzumium>], 
	[null, <ore:ingotIzumium>, <ore:demonshard>, <ore:ingotIzumium>, null], 
	[<ore:demonshard>, <ore:demonshard>, <additions:source_of_swamp>, <ore:demonshard>, <ore:demonshard>], 
	[null, <ore:ingotIzumium>, <ore:demonshard>, <ore:ingotIzumium>, null], 
	[<ore:ingotIzumium>, null, <ore:demonshard>, null, <ore:ingotIzumium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <enderutilities:handybag:1>, [
	[null, <ore:itemLeather>, <ore:ingotEnderium>, <ore:itemLeather>, null], 
	[<ore:itemLeather>, <ore:chest>, <enderutilities:enderpart:21>, <ore:chest>, <ore:itemLeather>], 
	[<ore:ingotEnderium>, <enderutilities:enderpart:21>, <ore:ingotEnderite>, <enderutilities:enderpart:21>, <ore:ingotEnderium>], 
	[<ore:itemLeather>, <ore:chest>, <enderutilities:enderpart:21>, <ore:chest>, <ore:itemLeather>], 
	[null, <ore:itemLeather>, <ore:ingotEnderium>, <ore:itemLeather>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:eco_basic_alloy_ingot> * 2, [
	[null, null, null, null, null], 
	[<ore:ingotCrystallineAlloy>, <ore:ingotManasteel>, <ore:ingotCrystallineAlloy>, <ore:ingotManasteel>, <ore:ingotCrystallineAlloy>], 
	[<ore:ingotIron>, <ore:ingotGold>, <ore:ingotCopper>, <ore:ingotTin>, <ore:ingotOsmium>], 
	[<ore:ingotCrystallineAlloy>, <ore:ingotDraconium>, <ore:ingotCrystallineAlloy>, <ore:ingotDraconium>, <ore:ingotCrystallineAlloy>], 
	[null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <industrialforegoing:mob_slaughter_factory>, [
	[<ore:itemRubber>, <ore:itemRubber>, <ore:gearPorpezite>, <ore:itemRubber>, <ore:itemRubber>], 
	[<ore:itemRubber>, <erebus:jade_sword>, <ore:ingotBreedum>, <erebus:jade_sword>, <ore:itemRubber>], 
	[<ore:gearPorpezite>, <ore:ingotBreedum>, <teslacorelib:machine_case>, <ore:ingotBreedum>, <ore:gearPorpezite>], 
	[<ore:itemRubber>, <erebus:jade_sword>, <ore:ingotBreedum>, <erebus:jade_sword>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:itemRubber>, <ore:gearPorpezite>, <ore:itemRubber>, <ore:itemRubber>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <industrialforegoing:ore_sieve>, [
	[<ore:itemRubber>, <ore:itemRubber>, <ore:barsIron>, <ore:itemRubber>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:blockCrystallinePinkSlime>, <teslacorelib:machine_case>, <ore:blockCrystallinePinkSlime>, <ore:itemRubber>], 
	[<ore:barsIron>, <teslacorelib:machine_case>, <ore:circuitDreamic>, <teslacorelib:machine_case>, <ore:barsIron>], 
	[<ore:itemRubber>, <ore:blockCrystallinePinkSlime>, <ore:gearThermallite>, <ore:blockCrystallinePinkSlime>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:itemRubber>, <ore:barsIron>, <ore:itemRubber>, <ore:itemRubber>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <industrialforegoing:ore_washer>, [
	[<ore:itemRubber>, <ore:itemRubber>, <industrialforegoing:meat_feeder>, <ore:itemRubber>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:circuitArcane>, <teslacorelib:machine_case>, <ore:circuitArcane>, <ore:itemRubber>], 
	[<industrialforegoing:conveyor:*>, <industrialforegoing:conveyor:*>, <industrialforegoing:conveyor:*>, <industrialforegoing:conveyor:*>, <industrialforegoing:conveyor:*>], 
	[<ore:itemRubber>, <ore:circuitArcane>, <teslacorelib:machine_case>, <ore:circuitArcane>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:itemRubber>, <ore:gearTwilit>, <ore:itemRubber>, <ore:itemRubber>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <industrialforegoing:ore_fermenter>, [
	[<ore:itemRubber>, <ore:itemRubber>, <ore:barsIron>, <ore:itemRubber>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:logWood>, <ore:circuitArcane>, <ore:logWood>, <ore:itemRubber>], 
	[<ore:barsIron>, <ore:circuitArcane>, <ore:gearCreativeAlloy>, <ore:circuitArcane>, <ore:barsIron>], 
	[<ore:itemRubber>, <ore:logWood>, <ore:circuitArcane>, <ore:logWood>, <ore:itemRubber>], 
	[<ore:itemRubber>, <ore:itemRubber>, <ore:barsIron>, <ore:itemRubber>, <ore:itemRubber>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <embers:tinker_hammer>, [
	[<ore:blockBlackiron>, <ore:blockHeavyalloy>, <ore:blockHeavyalloy>, <ore:blockHeavyalloy>, <ore:blockBlackiron>], 
	[<ore:blockBlackiron>, <ore:blockHeavyalloy>, <mekanism:hdpe_stick>, <ore:blockHeavyalloy>, <ore:blockBlackiron>], 
	[null, null, <mekanism:hdpe_stick>, null, null], 
	[null, null, <mekanism:hdpe_stick>, null, null], 
	[null, null, <mekanism:hdpe_stick>, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <embers:geo_separator>, [
	[null, null, null, null, null], 
	[null, <embers:archaic_bricks>, <embers:archaic_bricks>, <embers:archaic_bricks>, null], 
	[<embers:archaic_bricks>, <ore:blockEarth>, <ore:blockDawnstone>, <ore:blockEarth>, <embers:archaic_bricks>], 
	[<ore:gearDawnstone>, <ore:blockDawnstone>, <embers:block_tank>, <ore:blockDawnstone>, <ore:gearDawnstone>], 
	[<ore:blockCaminite>, <ore:blockCaminite>, <ore:latticeDiamond>, <ore:blockCaminite>, <ore:blockCaminite>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <additions:lumerunine>, [
	[<ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>], 
	[<ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>], 
	[<ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>], 
	[<ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>], 
	[<ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>, <ore:scrapLumerunine>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <emosupertemplate:emo_pattern_terminal>, [
	[null, null, null, null, null], 
	[<crazyae:fluixilized_block>, <additions:engineering_processor_2>, <ore:blockEcoBasicAlloy>, <additions:engineering_processor_2>, <crazyae:fluixilized_block>], 
	[<ae2fc:fluid_pattern_encoder>, <crazyae:fluixilized_block>, <ae2fc:ultimate_encoder>, <crazyae:fluixilized_block>, <ae2fc:fluid_pattern_encoder>], 
	[<crazyae:fluixilized_block>, <ae2fc:ultimate_encoder>, <additions:logic_processor_2>, <ae2fc:ultimate_encoder>, <crazyae:fluixilized_block>], 
	[<crazyae:fluixilized_block>, <crazyae:fluixilized_block>, <crazyae:fluixilized_block>, <crazyae:fluixilized_block>, <crazyae:fluixilized_block>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <eco_expand:estorage_cell_universal_16m>, [
	[<ore:ingotEcoEnhancedAlloy>, <ore:ingotEcoEnhancedAlloy>, <ore:ingotEcoEnhancedAlloy>, <ore:ingotEcoEnhancedAlloy>, <ore:ingotGermanium>], 
	[<additions:calculation_processor_2>, <crazyae:material:2>, <ore:ingotEcoEnhancedAlloy>, <crazyae:material:10>, <ore:ingotGermanium>], 
	[<additions:logic_processor_2>, <crazyae:material:24>, <ore:ingotEcoEnhancedAlloy>, <crazyae:material:42>, <ore:ingotGermanium>], 
	[<additions:calculation_processor_2>, <mekeng:gas_core_4m>, <ore:ingotEcoEnhancedAlloy>, <thaumicenergistics:essentia_component_4m>, null], 
	[<ore:ingotEcoEnhancedAlloy>, <ore:ingotEcoEnhancedAlloy>, <ore:ingotEcoEnhancedAlloy>, <ore:ingotEcoEnhancedAlloy>, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gctcore:nilfheim_portal_core>, [
	[<botaniverse:morewood>, <botaniverse:morewood:4>, <ore:ingotOriginalSteel>, <botaniverse:morewood:4>, <botaniverse:morewood>], 
	[<botaniverse:morewood>, <ore:ingotOriginalSteel>, <ore:blockIceAlloy>, <ore:ingotOriginalSteel>, <botaniverse:morewood>], 
	[<botaniverse:morewood>, <botaniverse:morewood:4>, <ore:ingotBotanicalAwakened>, <botaniverse:morewood:4>, <botaniverse:morewood>], 
	[<botaniverse:morewood>, <ore:ingotOriginalSteel>, <ore:blockIceAlloy>, <ore:ingotOriginalSteel>, <botaniverse:morewood>], 
	[<botaniverse:morewood>, <botaniverse:morewood:4>, <ore:ingotOriginalSteel>, <botaniverse:morewood:4>, <botaniverse:morewood>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gctcore:jotunheim_portal_core>, [
	[<gctcore:gct_mana_wood>, <gctcore:gct_mana_wood:3>, <ore:ingotOriginalSteel>, <gctcore:gct_mana_wood:3>, <gctcore:gct_mana_wood>], 
	[<gctcore:gct_mana_wood>, <ore:ingotOriginalSteel>, <ore:blockTerraAlloy>, <ore:ingotOriginalSteel>, <gctcore:gct_mana_wood>], 
	[<gctcore:gct_mana_wood>, <gctcore:gct_mana_wood:3>, <ore:ingotBotanicalAwakened>, <gctcore:gct_mana_wood:3>, <gctcore:gct_mana_wood>], 
	[<gctcore:gct_mana_wood>, <ore:ingotOriginalSteel>, <ore:blockTerraAlloy>, <ore:ingotOriginalSteel>, <gctcore:gct_mana_wood>], 
	[<gctcore:gct_mana_wood>, <gctcore:gct_mana_wood:3>, <ore:ingotOriginalSteel>, <gctcore:gct_mana_wood:3>, <gctcore:gct_mana_wood>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:blockmepatternprovider>, [
	[<ore:ingotModularium>, <ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <ore:plateBlueAlloy>, <appliedenergistics2:controller>, <ore:plateBlueAlloy>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ae2fc:trio_interface>, <modularmachinery:blockinputbus:5>, <ae2fc:trio_interface>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:plateBlueAlloy>, <appliedenergistics2:controller>, <ore:plateBlueAlloy>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <ore:ingotModularium>, <ore:blockModularium>, <ore:ingotModularium>, <ore:ingotModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:me_item_inventory_input_bus>, [
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <ore:ingotModularium>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:part:220>, <actuallyadditions:block_giant_chest_large>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <modularmachinery:blockmeiteminputbus>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:me_fluid_inventory_input_bus>, [
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <ore:ingotModularium>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:part:221>, <actuallyadditions:block_giant_chest_large>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <modularmachinery:blockmefluidinputbus>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:me_gas_inventory_input_bus>, [
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <ore:ingotModularium>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <actuallyadditions:block_giant_chest_large>, <mekeng:gas_storage_bus>, <actuallyadditions:block_giant_chest_large>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <actuallyadditions:block_giant_chest_large>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <modularmachinery:blockmefluidinputbus>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:me_ore_dict_input_bus>, [
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <ore:ingotModularium>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <crazyae:part>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <crazyae:part>, <appliedenergistics2:part:222>, <crazyae:part>, <ore:ingotModularium>], 
	[<ore:ingotModularium>, <appliedenergistics2:material:43>, <crazyae:part>, <appliedenergistics2:material:43>, <ore:ingotModularium>], 
	[<modularmachinery:blockcasing:4>, <ore:ingotModularium>, <modularmachinery:blockmeiteminputbus>, <ore:ingotModularium>, <modularmachinery:blockcasing:4>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:self_cycle_assembly_hatch>, [
	[<ore:ingotEcoBasicAlloy>, null, null, <ore:blockModularium>, <ore:blockModularium>], 
	[null, <ore:ingotIridium>, <ore:ingotIridium>, <ore:ingotPorpezite>, <ore:blockModularium>], 
	[null, <ore:ingotIridium>, <mmce_complement:input_assembly_hatch:3>, <ore:ingotIridium>, null], 
	[<ore:blockModularium>, <ore:ingotPorpezite>, <ore:ingotIridium>, <ore:ingotIridium>, null], 
	[<ore:blockModularium>, <ore:blockModularium>, null, null, <ore:ingotEcoBasicAlloy>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:overclock_hatch>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:ingotBoundMetal>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:plateLumix>, <ore:ingotAeonsteel>, <ore:plateCorbite>, <ore:ingotModularium>], 
	[<ore:ingotSolarium>, <ore:ingotAeonsteel>, <ore:frameGenite>, <ore:ingotAeonsteel>, <ore:ingotSolarium>], 
	[<ore:ingotModularium>, <ore:plateWildwood>, <ore:ingotAeonsteel>, <ore:plateIox>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:ingotBoundMetal>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:overclock_hatch:1>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:ingotPrimordial>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:plateRelifedMetal>, <ore:ingotChromasteel>, <ore:plateDullium>, <ore:ingotModularium>], 
	[<ore:ingotStellarium>, <ore:ingotChromasteel>, <ore:frameEverite>, <ore:ingotChromasteel>, <ore:ingotStellarium>], 
	[<ore:ingotModularium>, <ore:plateChaoticMetal>, <ore:ingotChromasteel>, <ore:plateDraconicMetal>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:ingotPrimordial>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:overclock_hatch:2>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:ingotGhostMetal>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:platePorpezite>, <ore:ingotCosmilite>, <ore:plateOverlaite>, <ore:ingotModularium>], 
	[<ore:ingotEldritchSteel>, <ore:ingotCosmilite>, <ore:frameTrichromadentium>, <ore:ingotCosmilite>, <ore:ingotEldritchSteel>], 
	[<ore:ingotModularium>, <ore:plateFlashite>, <ore:ingotCosmilite>, <ore:plateWitheriumEquipment>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:ingotGhostMetal>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:thread_hatch>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel1>, <ore:ingotAeonsteel>, <ore:controllerLevel1>, <ore:ingotModularium>], 
	[<ore:compressed2xModularium>, <ore:ingotAeonsteel>, <ore:frameTerrasteel>, <ore:ingotAeonsteel>, <ore:compressed2xModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel1>, <ore:ingotAeonsteel>, <ore:controllerLevel1>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:thread_hatch:1>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel2>, <ore:ingotChromasteel>, <ore:controllerLevel2>, <ore:ingotModularium>], 
	[<ore:compressed2xModularium>, <ore:ingotChromasteel>, <ore:frameGaiasteel>, <ore:ingotChromasteel>, <ore:compressed2xModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel2>, <ore:ingotChromasteel>, <ore:controllerLevel2>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:thread_hatch:2>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel3>, <ore:ingotCosmilite>, <ore:controllerLevel3>, <ore:ingotModularium>], 
	[<ore:compressed2xModularium>, <ore:ingotCosmilite>, <ore:frameOrichalcos>, <ore:ingotCosmilite>, <ore:compressed2xModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel3>, <ore:ingotCosmilite>, <ore:controllerLevel3>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:thread_hatch:3>, [
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel4>, <ore:ingotFinallium>, <ore:controllerLevel4>, <ore:ingotModularium>], 
	[<ore:compressed2xModularium>, <ore:ingotFinallium>, <ore:frameOriginalSteel>, <ore:ingotFinallium>, <ore:compressed2xModularium>], 
	[<ore:ingotModularium>, <ore:controllerLevel4>, <ore:ingotFinallium>, <ore:controllerLevel4>, <ore:ingotModularium>], 
	[<ore:blockModularium>, <ore:ingotModularium>, <ore:compressed1xModularium>, <ore:ingotModularium>, <ore:blockModularium>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <mmce_complement:me_pattern_provider_ii>, [
	[<ore:ingotEcoBasicAlloy>, <ore:ingotEcoBasicAlloy>, <ore:compressed1xModularium>, <ore:ingotEcoBasicAlloy>, <ore:ingotEcoBasicAlloy>], 
	[<ore:ingotEcoBasicAlloy>, <ore:plateEcoEnhancedAlloy>, <ore:circuitFinal>, <ore:plateEcoEnhancedAlloy>, <ore:ingotEcoBasicAlloy>], 
	[<ore:compressed1xModularium>, <ore:circuitFinal>, <modularmachinery:blockmepatternprovider>, <ore:circuitFinal>, <ore:compressed1xModularium>], 
	[<ore:ingotEcoBasicAlloy>, <ore:plateEcoEnhancedAlloy>, <ore:circuitFinal>, <ore:plateEcoEnhancedAlloy>, <ore:ingotEcoBasicAlloy>], 
	[<ore:ingotEcoBasicAlloy>, <ore:ingotEcoBasicAlloy>, <ore:compressed1xModularium>, <ore:ingotEcoBasicAlloy>, <ore:ingotEcoBasicAlloy>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:far_realm_relay>, [
	[<gct_additions:plagued_warprack>, <gct_additions:plague_spine_rock>, <ore:ingotNefrathite>, <gct_additions:plague_spine_rock>, <gct_additions:plagued_warprack>], 
	[<gct_additions:plague_spine_rock>, null, <gct_additions:plague_crystal_shard>, null, <gct_additions:plague_spine_rock>], 
	[<ore:ingotNefrathite>, <gct_additions:plague_crystal_shard>, <gct_additions:plague_crystal_shard>, <gct_additions:plague_crystal_shard>, <ore:ingotNefrathite>], 
	[<gct_additions:plague_spine_rock>, null, <gct_additions:plague_crystal_shard>, null, <gct_additions:plague_spine_rock>], 
	[<gct_additions:plagued_warprack>, <gct_additions:plague_spine_rock>, <ore:ingotNefrathite>, <gct_additions:plague_spine_rock>, <gct_additions:plagued_warprack>]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:far_realm_energy_receiver> * 2, [
	[null, null, null, null, null], 
	[<gct_additions:plagued_warprack>, <ore:ingotSanite>, <gct_additions:plague_crystal_shard>, <ore:ingotSanite>, <gct_additions:plagued_warprack>], 
	[<ore:ingotSanite>, <gct_additions:plagued_warprack>, <ore:gemRemnant>, <gct_additions:plagued_warprack>, <ore:ingotSanite>], 
	[<gct_additions:plagued_warprack>, <ore:ingotSanite>, <gct_additions:plague_crystal_shard>, <ore:ingotSanite>, <gct_additions:plagued_warprack>], 
	[null, null, null, null, null]
]);

mods.extendedcrafting.TableCrafting.addShaped(0, <gct_additions:far_realm_energy_transmitter> * 2, [
	[null, null, null, null, null], 
	[<gct_additions:plagued_warprack>, <ore:ingotSanite>, <gct_additions:plagued_warprack>, <ore:ingotSanite>, <gct_additions:plagued_warprack>], 
	[<ore:ingotSanite>, <gct_additions:plague_crystal_shard>, <ore:blockAdaminite>, <gct_additions:plague_crystal_shard>, <ore:ingotSanite>], 
	[<gct_additions:plagued_warprack>, <ore:ingotSanite>, <gct_additions:plagued_warprack>, <ore:ingotSanite>, <gct_additions:plagued_warprack>], 
	[null, null, null, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <enderio:block_powered_spawner>, [
	[<additions:creative_shard>, <enderio:block_alloy:7>, <enderio:block_alloy:7>, <enderio:block_alloy:7>, <additions:creative_shard>], 
	[<actuallyadditions:item_misc:20>, <ore:coreChaotic>, <additions:creative_shard>, <ore:coreChaotic>, <actuallyadditions:item_misc:20>], 
	[<actuallyadditions:item_misc:20>, <ore:coreChaotic>, <enderio:item_material:55>, <ore:coreChaotic>, <actuallyadditions:item_misc:20>], 
	[<actuallyadditions:item_misc:20>, <ore:coreChaotic>, <additions:creative_shard>, <ore:coreChaotic>, <actuallyadditions:item_misc:20>], 
	[<additions:creative_shard>, <enderio:block_alloy:7>, <enderio:block_alloy:7>, <enderio:block_alloy:7>, <additions:creative_shard>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <gctcore:rainbow_generator_voucher>, [
	[<botania:bifrostperm>, <divinerpg:rainbow_wool>, <extrautils2:ingredients:16>, <divinerpg:rainbow_wool>, <botania:bifrostperm>], 
	[<divinerpg:rainbow_wool>, <additions:aurora_heart>, <extrautils2:rainbowgenerator:2>, <additions:aurora_heart>, <divinerpg:rainbow_wool>], 
	[<extrautils2:ingredients:16>, <ore:shardCreative>, <ore:blockWyvernMetal>, <ore:shardCreative>, <extrautils2:ingredients:16>], 
	[<divinerpg:rainbow_wool>, <mysticalagriculture:crafting:10>, <extrautils2:rainbowgenerator:1>, <mysticalagriculture:crafting:10>, <divinerpg:rainbow_wool>], 
	[<botania:bifrostperm>, <divinerpg:rainbow_wool>, <extrautils2:ingredients:16>, <divinerpg:rainbow_wool>, <botania:bifrostperm>]
]);
