/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission. 
 */ 

#priority 100

import crafttweaker.item.IIngredient;

val disabled = game.localize("greedycraft.tooltip.constant.disabled");
val flight_disabled = game.localize("greedycraft.tooltip.constant.flight_disabled");
val dont_place = game.localize("greedycraft.tooltip.constant.dont_place");
val de_disabled_wyvern = game.localize("greedycraft.tooltip.constant.de_disabled_wyvern");
val de_disabled_awakened = game.localize("greedycraft.tooltip.constant.de_disabled_awakened");
val dont_put_into_ae = game.localize("greedycraft.tooltip.constant.dont_put_into_ae");
val ae_lag = game.localize("greedycraft.tooltip.constant.ae_lag");
val refer_to_guide = game.localize("greedycraft.tooltip.constant.refer_to_guide");
val blueprint_required = game.localize("greedycraft.tooltip.constant.blueprint_required");
val shadow_mob_1 = game.localize("greedycraft.tooltip.constant.shadow_mob_1");
val shadow_mob_2 = game.localize("greedycraft.tooltip.constant.shadow_mob_2");
val hardmode_tinkers = game.localize("greedycraft.tooltip.constant.hardmode_tinkers");
val dont_eat_twice = game.localize("greedycraft.tooltip.constant.dont_eat_twice");
val bow_speed = game.localize("greedycraft.tooltip.constant.bow_speed");
val tc_book_incorrect = game.localize("greedycraft.tooltip.constant.tc_book_incorrect");
val sentient_disabled = game.localize("greedycraft.tooltip.constant.sentient_disabled");
val bound_disabled = game.localize("greedycraft.tooltip.constant.bound_disabled");
val how_to_repair = game.localize("greedycraft.tooltip.constant.how_to_repair");
val cant_set_spawn = game.localize("greedycraft.tooltip.constant.cant_set_spawn");
val machinery_upgrade_guide = game.localize("greedycraft.tooltip.constant.machinery_upgrade_guide");
val machinery_upgrade_warning = game.localize("greedycraft.tooltip.constant.machinery_upgrade_warning");
val odch = game.localize("greedycraft.tooltip.odct");
val universal_item_generation = game.localize("greedycraft.tooltip.universal_item_generation");
val craftable_spawn_egg = game.localize("greedycraft.tooltip.constant.craftable_spawn_egg"); 
val craftable_spawn_egg_material = game.localize("greedycraft.tooltip.constant.craftable_spawn_egg_material");

val tooltipMap as string[][IIngredient] = {
    <mysticalagriculture:supremium_helmet> : [flight_disabled],
    <mysticalagriculture:supremium_chestplate> : [flight_disabled],
    <mysticalagriculture:supremium_leggings> : [flight_disabled],
    <mysticalagriculture:supremium_boots> : [flight_disabled],
    <minecraft:diamond_pickaxe> : [game.localize("greedycraft.tooltip.minecraft.diamond_pickaxe.1")],
    <minecraft:bedrock> : [dont_place],
    <minecraft:barrier> : [dont_place],
    <projecte:collector_mk1> : [disabled],
    <projecte:collector_mk2> : [disabled],
    <projecte:collector_mk3> : [disabled],
    <projectex:collector:*> : [game.localize("greedycraft.tooltip.projectex.collector.1")],
    <projectex:relay:*> : [disabled],
    <projectex:compressed_collector:*> : [disabled],
    <projectex:power_flower:*> : [disabled],
    <draconicevolution:wyvern_helm> : [de_disabled_wyvern],
    <draconicevolution:wyvern_legs> : [de_disabled_wyvern],
    <draconicevolution:wyvern_chest> : [de_disabled_wyvern],
    <draconicevolution:wyvern_boots> : [de_disabled_wyvern],
    <draconicevolution:wyvern_axe> : [de_disabled_wyvern],
    <draconicevolution:wyvern_bow> : [de_disabled_wyvern],
    <draconicevolution:wyvern_pick> : [de_disabled_wyvern],
    <draconicevolution:wyvern_shovel> : [de_disabled_wyvern],
    <draconicevolution:wyvern_sword> : [de_disabled_wyvern],
    <draconicevolution:draconic_helm> : [de_disabled_awakened],
    <draconicevolution:draconic_legs> : [de_disabled_awakened],
    <draconicevolution:draconic_chest> : [de_disabled_awakened],
    <draconicevolution:draconic_boots> : [de_disabled_awakened],
    <draconicevolution:draconic_axe> : [de_disabled_awakened],
    <draconicevolution:draconic_bow> : [de_disabled_awakened],
    <draconicevolution:draconic_pick> : [de_disabled_awakened],
    <draconicevolution:draconic_shovel> : [de_disabled_awakened],
    <draconicevolution:draconic_sword> : [de_disabled_awakened],
    <draconicevolution:draconic_hoe> : [de_disabled_awakened],
    <astralsorcery:blockaltar> : [game.localize("greedycraft.tooltip.astralsorcery.blockaltar.1"), game.localize("greedycraft.tooltip.astralsorcery.blockaltar.2")],
    <akashictome:tome> : [game.localize("greedycraft.tooltip.akashictome.tome.1")],
    <bountifulbaubles:trinketbrokenheart> : [disabled],
    <cyclicmagic:cyclic_wand_build> : [disabled],
    <minecraft:diamond> : [game.localize("greedycraft.tooltip.minecraft.diamond.1")],
    <minecraft:stick> : [game.localize("greedycraft.tooltip.minecraft.stick.1")],
    <aether_legacy:golden_amber> : [game.localize("greedycraft.tooltip.aether_legacy.golden_amber.1")],
    <abyssalcraft:gatewaykeydl> : [game.localize("greedycraft.tooltip.abyssalcraft.gatewaykeydl.1")],
    <abyssalcraft:gatewaykeyjzh> : [game.localize("greedycraft.tooltip.abyssalcraft.gatewaykeyjzh.1")],
    <tinkersaether:valkyrie_block> : [game.localize("greedycraft.tooltip.tinkersaether.valkyrie_block.1")],
    <minecraft:obsidian> : [game.localize("greedycraft.tooltip.minecraft.obsidian.1")],
    <extrautils2:chunkloader> : [game.localize("greedycraft.tooltip.extrautils2.chunkloader.1"), game.localize("greedycraft.tooltip.extrautils2.chunkloader.2")],
    <hooked:hook:*> : [game.localize("greedycraft.tooltip.hooked.hook.1")],
    <gctcore:void_hook> : [game.localize("greedycraft.tooltip.hooked.hook.1")],
    <tconstruct:seared:*> : [game.localize("greedycraft.tooltip.tconstruct.seared.1"), game.localize("greedycraft.tooltip.tconstruct.seared.2")],
    <tconstruct:cleaver> : [blueprint_required],
    <plustic:katana> : [blueprint_required],
    <tconstruct:longsword> : [blueprint_required],
    <tconstruct:shuriken> : [blueprint_required],
    <tconstruct:rapier> : [blueprint_required],
    <plustic:laser_gun> : [blueprint_required],
    <tconevo:tool_sceptre> : [blueprint_required],
    <thermaldynamics:duct_32:*> : [game.localize("greedycraft.tooltip.thermaldynamics.duct_32.1")],
    <tconstruct:materials:0> : [game.localize("greedycraft.tooltip.tconstruct.materials.2")],
    <abyssalcraft:shadowgem> : [shadow_mob_1, shadow_mob_2],
    <abyssalcraft:shadowshard> : [shadow_mob_1, shadow_mob_2],
    <abyssalcraft:shadowfragment> : [shadow_mob_1, shadow_mob_2],
    <astralsorcery:itemexchangewand> : [disabled],
    <mekanism:transmitter:*> : [game.localize("greedycraft.tooltip.mekanism.transmitter.1")],
    <cyclicmagic:tool_swap> : [disabled],
    <cyclicmagic:tool_swap_match> : [disabled],
    <ore:ingotInsanium> : [hardmode_tinkers],
    <ore:ingotSupremium> : [hardmode_tinkers],
    <ore:ingotExtremium> : [hardmode_tinkers],
    <ore:ingotGodlikeum> : [hardmode_tinkers],
    <ore:ingotNonenium> : [hardmode_tinkers],
    <tconstruct:arrow_shaft> : [game.localize("greedycraft.tooltip.tconstruct.arrow_shaft.1")],
    <ore:ingotSteel> : [game.localize("greedycraft.tooltip.ore.ingotSteel.1"), game.localize("greedycraft.tooltip.ore.ingotSteel.2")],
    <ore:skullPlayer> : [ae_lag],
    <mca:book_death> : [ae_lag],
    <mca:book_romance> : [ae_lag],
    <mca:book_family> : [ae_lag],
    <mca:book_rose_gold> : [ae_lag],
    <mca:book_infection> : [ae_lag],
    <minecraft:written_book> : [ae_lag],
    <ore:ingotNetherite> : [game.localize("greedycraft.tooltip.ore.ingotNetherite.1")],
    <cyclicmagic:crafting_food> : [dont_eat_twice],
    <cyclicmagic:inventory_food> : [dont_eat_twice],
    <tconstruct:shortbow> : [bow_speed],
    <tconstruct:longbow> : [bow_speed],
    <tconstruct:crossbow> : [bow_speed],
    <tconstruct:bow_limb> : [bow_speed],
    <modularmachinery:itemblueprint> : [game.localize("greedycraft.tooltip.modularmachinery.itemblueprint.1"), game.localize("greedycraft.tooltip.modularmachinery.itemblueprint.2")],
    <thaumadditions:mithminite_plate> : [tc_book_incorrect],
    <thaumadditions:adaminite_plate> : [tc_book_incorrect],
    <thaumadditions:mithrillium_plate> : [tc_book_incorrect],
    <projectex:collector:5> : [game.localize("greedycraft.tooltip.projectex.collector.2")],
    <additions:aeroite_ore> : [game.localize("greedycraft.tooltip.additions.aeroite_ore.1")],
    <tofucraft:ore_tofudiamond> : [game.localize("greedycraft.tooltip.tofucraft.ore_tofudiamond.1")],
    <minecraft:enchanting_table> : [game.localize("greedycraft.tooltip.minecraft.enchanting_table.1")],
    <twilightforest:uncrafting_table> : [game.localize("greedycraft.tooltip.twilightforest.uncrafting_table.1")],
    <oeintegration:excavatemodifier> : [game.localize("greedycraft.tooltip.oeintegration.excavatemodifier.1"), game.localize("greedycraft.tooltip.oeintegration.excavatemodifier.2")],
    <bloodmagic:sentient_sword> : [sentient_disabled],
    <bloodmagic:sentient_bow> : [sentient_disabled],
    <bloodmagic:sentient_axe> : [sentient_disabled],
    <bloodmagic:sentient_pickaxe> : [sentient_disabled],
    <bloodmagic:sentient_shovel> : [sentient_disabled],
    <bloodmagic:sentient_shovel> : [sentient_disabled],
    <comforts:sleeping_bag:*> : [cant_set_spawn],
    <comforts:hammock:*> : [cant_set_spawn],
    <theoneprobe:probenote> : [game.localize("greedycraft.tooltip.theoneprobe.probenote.1")],
    <scalinghealth:heartcontainer> : [game.localize("greedycraft.tooltip.scalinghealth.heartcontainer.1"), game.localize("greedycraft.tooltip.scalinghealth.heartcontainer.2")],
    <redstonerepository:util.ring_mining> : [game.localize("greedycraft.tooltip.redstonerepository.ring_mining.1")],
    <tconstruct:materials:19> : [game.localize("greedycraft.tooltip.tconstruct.materials.1")],
    <harvestcraft:hamandpineapplepizzaitem> : [game.localize("greedycraft.tooltip.harvestcraft.hamandpineapplepizzaitem.1")],
    <bloodmagic:bound_sword> : [bound_disabled],
    <bloodmagic:bound_pickaxe> : [bound_disabled],
    <bloodmagic:bound_axe> : [bound_disabled],
    <bloodmagic:bound_shovel> : [bound_disabled],
    <animus:kama_bound> : [disabled],
    <tconstruct:tooltables:3> : [how_to_repair],
    <tconstruct:toolforge> : [how_to_repair],
	<extrautils2:snowglobe:*> : [game.localize("greedycraft.tooltip.extrautils2.snowglobe.1")],
	<modularmachinery:blockcasing:1> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.1"), machinery_upgrade_guide, machinery_upgrade_warning],
	<modularmachinery:blockcasing:2> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.2"), machinery_upgrade_guide, machinery_upgrade_warning],
	<modularmachinery:blockcasing:3> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.3"), machinery_upgrade_guide, machinery_upgrade_warning],
	<modularmachinery:blockcasing:5> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.5"), machinery_upgrade_guide, machinery_upgrade_warning],
    <mmce_complement:blockcasing:0> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.complement.0"), machinery_upgrade_guide, machinery_upgrade_warning],
    <mmce_complement:blockcasing:1> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.complement.1"), machinery_upgrade_guide, machinery_upgrade_warning],
    <mmce_complement:blockcasing:2> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.complement.2"), machinery_upgrade_guide, machinery_upgrade_warning],
    <mmce_complement:blockcasing:3> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.complement.3"), machinery_upgrade_guide, machinery_upgrade_warning],
    <mmce_complement:blockcasing:4> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.complement.4"), machinery_upgrade_guide, machinery_upgrade_warning],
    <mmce_complement:blockcasing:5> : [game.localize("greedycraft.tooltip.modularmachinery.blockcasing.complement.5"), machinery_upgrade_guide, machinery_upgrade_warning],
	<enderio:item_material:9> : [game.localize("greedycraft.tooltip.enderio.item_material.1")],
	<enderio:item_material:10> : [game.localize("greedycraft.tooltip.enderio.item_material.1")],
    <thaumadditions:vis_scribing_tools:*> : [game.localize("greedycraft.tooltip.thaumadditions.vis_scribing_tools.1")],
    <torchmaster:feral_flare_lantern> : [game.localize("greedycraft.tooltip.torchmaster.feral_flare_lantern.1"), game.localize("greedycraft.tooltip.torchmaster.feral_flare_lantern.2")],
    <snad:snad:*> : [game.localize("greedycraft.tooltip.snad.snad.1")],
    <defiledlands:conjuring_altar> : [game.localize("greedycraft.tooltip.defiledlands.conjuring_altar.1")],
    <forestry:forester_bag_t2> : [ae_lag],
    <cyclicmagic:storage_bag> : [ae_lag],
    <forestry:apiarist_bag> : [ae_lag],
    <botany:botanist_bag> : [ae_lag],
    <forestry:lepidopterist_bag> : [ae_lag],
    <forestry:miner_bag> : [ae_lag],
    <forestry:miner_bag_t2> : [ae_lag],
    <forestry:digger_bag> : [ae_lag],
    <forestry:forester_bag> : [ae_lag],
    <forestry:digger_bag_t2> : [ae_lag],
    <magicbees:backpack_thaumaturge_t1> : [ae_lag],
    <forestry:adventurer_bag> : [ae_lag],
    <forestry:builder_bag> : [ae_lag],
    <forestry:hunter_bag> : [ae_lag],
    <extrautils2:bagofholding> : [ae_lag],
    <extrabotany:masterhandbag> : [ae_lag],
    <magicbees:backpack_thaumaturge_t2> : [ae_lag],
    <forestry:adventurer_bag_t2> : [ae_lag],
    <forestry:builder_bag_t2> : [ae_lag],
    <forestry:hunter_bag_t2> : [ae_lag],
    <pouchofunknown:pouch> : [ae_lag],
    <lootbags:itemlootbag:*> : [game.localize("greedycraft.tooltip.lootbags.itemlootbag.1")],
    <tconevo:material:2> : [game.localize("greedycraft.tooltip.tconevo.plate_of_unsealing.1")],
    <minecraft:command_block> : [game.localize("greedycraft.tooltip.command_block")],
    <minecraft:repeating_command_block> : [game.localize("greedycraft.tooltip.command_block")],
    <minecraft:chain_command_block> : [game.localize("greedycraft.tooltip.command_block")],
    <minecraft:structure_block> : [game.localize("greedycraft.tooltip.command_block")],
    <contenttweaker:tablet_of_enlightenment>: [game.localize("greedycraft.tooltip.contenttweaker.tablet_of_enlightenment.1"), game.localize("greedycraft.tooltip.contenttweaker.tablet_of_enlightenment.2"), game.localize("greedycraft.tooltip.contenttweaker.tablet_of_enlightenment.3"), game.localize("greedycraft.tooltip.contenttweaker.tablet_of_enlightenment.4"), game.localize("greedycraft.tooltip.contenttweaker.tablet_of_enlightenment.5")],
    <modularmachinery:itemmodularium> : [game.localize("greedycraft.tooltip.contenttweaker.modularblock")],
    <modularmachinery:blockcasing:0> : [game.localize("greedycraft.tooltip.contenttweaker.modularblock")],
    <divinerpg:teaker_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:amthirmis_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:darven_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:cermile_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:pardimal_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:quadrotic_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:karos_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:heliosis_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <divinerpg:arksiane_lump> : [game.localize("greedycraft.tooltip.lumps")],
    <additions:manadiamond> : [odch],
    <additions:mana_lapis> : [odch],
    <additions:mana_quartz> : [odch],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "abyssalcraft:dragonminion"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "abyssalcraft:shadowmonster"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "abyssalcraft:shadowboss"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "abyssalcraft:chagaroth"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "divinerpg:cyclops"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "divinerpg:enthralled_dramcryx"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "divinerpg:scorcher"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "divinerpg:the_grue"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:frozenfrostbiter"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:minighast"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:overseer"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:overseerelder"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:purplian"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:reaper"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:screamer"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:stonewalker"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:turducken"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "journey:witherspine"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:blaze"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:enderman"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:ghast"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:slime"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:stray"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "minecraft:villager"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "thaumcraft:cultistportallesser"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "thebetweenlands:olm"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "thebetweenlands:peat_mummy"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "thermalfoundation:basalz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "thermalfoundation:blitz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "thermalfoundation:blizz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bnatuz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bthdz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bligtz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "gct_additions:bninz"}}) : [craftable_spawn_egg],
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "twilightforest:hydra"}}) : [craftable_spawn_egg],
    <divinerpg:corrupted_shards> : [craftable_spawn_egg_material],
    <divinerpg:purple_blaze> : [craftable_spawn_egg_material],
    <journey:balmy_teardrop> : [craftable_spawn_egg_material],
    <journey:boilpowder> : [craftable_spawn_egg_material],
    <journey:collectorrock> : [craftable_spawn_egg_material],
    <journey:frostflake> : [craftable_spawn_egg_material],
    <journey:hellcrustingot> : [craftable_spawn_egg_material],
    <journey:overseeingeye> : [craftable_spawn_egg_material],
    <journey:overseeingtablet> : [craftable_spawn_egg_material],
    <journey:purplepowder> : [craftable_spawn_egg_material],
    <journey:rocfeather> : [craftable_spawn_egg_material],
    <journey:sizzlingeye> : [craftable_spawn_egg_material],
    <journey:terrastar> : [craftable_spawn_egg_material],
    <journey:withicdust> : [craftable_spawn_egg_material],
    <journey:withicsoul> : [craftable_spawn_egg_material],
    <journey:withicspine> : [craftable_spawn_egg_material],
    <thermalfoundation:material:2048> : [craftable_spawn_egg_material],
    <thermalfoundation:material:2050> : [craftable_spawn_egg_material],
    <thermalfoundation:material:2052> : [craftable_spawn_egg_material],
    <gct_additions:bligtz_rod> : [craftable_spawn_egg_material],
    <gct_additions:bnatuz_rod> : [craftable_spawn_egg_material],
    <gct_additions:bninz_rod> : [craftable_spawn_egg_material],
    <gct_additions:bthdz_rod> : [craftable_spawn_egg_material],
    <minecraft:blaze_rod> : [craftable_spawn_egg_material],
    <contenttweaker:malevolent_fruit> : [game.localize("greedycraft.tooltip.contenttweaker.malevolent_fruit.1"), game.localize("greedycraft.tooltip.contenttweaker.malevolent_fruit.2")],
    <thebetweenlands:empty_amate_map> : [game.localize("greedycraft.tooltip.amatemap.tps")],
    <thebetweenlands:amate_map> : [game.localize("greedycraft.tooltip.amatemap.tps")],
    <contenttweaker:dubhe_key> : [game.localize("greedycraft.tooltip.dubhe_key.1"), game.localize("greedycraft.tooltip.dubhe_key.2"), game.localize("greedycraft.tooltip.dubhe_key.3")],
    <endexpansion:key> : [game.localize("greedycraft.tooltip.endexpansion.key")],
    <endexpansion:ash_key> : [game.localize("greedycraft.tooltip.endexpansion.key")],
    <contenttweaker:bauble_source_of_swamp> : [game.localize("greedycraft.tooltip.bauble_duplication")],
    <moretcon:ring> : [game.localize("greedycraft.tooltip.bauble_duplication")],
    <gct_additions:earth_ingot> : [game.localize("greedycraft.tooltip.gct_additions.earth_ingot")],
    <gct_additions:sanity_altar> : [game.localize("greedycraft.tooltip.gct_additions.sanity_altar.1"), game.localize("greedycraft.tooltip.gct_additions.sanity_altar.2")],
    <gct_additions:ancientmud> : [game.localize("greedycraft.tooltip.gct_additions.sanity_altar.1"), game.localize("greedycraft.tooltip.gct_additions.sanity_altar.2")],
    <ore:dustDiamond> : [game.localize("greedycraft.tooltip.ore.dustDiamond")],
    <thaumcraft:salis_mundus> : [game.localize("greedycraft.tooltip.thaumcraft.salis_mundus")],
    <modularmachinery:blockparallelcontroller> :[game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:1> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:2> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:3> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:4> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:5> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:6> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:7> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:8> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <modularmachinery:blockparallelcontroller:9> : [game.localize("greedycraft.tooltip.modularmachinery.blockparallelcontroller")],
    <nuclearcraft:ingot:8> : [game.localize("greedycraft.tooltip.nuclearcraft.ingot.8")],
    <contenttweaker:dim_item> : [game.localize("greedycraft.tooltip.contenttweaker.dim_item.1"), game.localize("greedycraft.tooltip.contenttweaker.dim_item.2")],
    <gct_additions:resonate_debris> : [game.localize("greedycraft.tooltip.gct_additions.resonate_debris")],
    <mekanism:machineblock:4> : [game.localize("greedycraft.tooltip.mekanism.miner")],
    <appliedenergistics2:part:300> : [game.localize("greedycraft.tooltip.ae2.blockbreaker")],
    <additions:astral_projector> : [game.localize("greedycraft.tooltip.additions.astral_projector")],
    <functionalstoragelegacy:universal_item_generation_t1> : [universal_item_generation],
    <functionalstoragelegacy:universal_item_generation_t2> : [universal_item_generation],
    <functionalstoragelegacy:universal_item_generation_t3> : [universal_item_generation],
    <functionalstoragelegacy:universal_item_generation_t4> : [universal_item_generation],
    <botania:pool:2> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.diluted")],
    <botania:pool> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.basic")],
    <botanicadds:pool_dreaming> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.dream")],
    <botania:pool:3> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.gaia")],
    <botaniverse:morepool> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.niflheim")],
    <gctcore:gct_mana_pool> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.joetunheim")],
    <gctcore:gct_mana_pool:1> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.nidavellir")],
    <botaniverse:morepool:1> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.muspelheim")],
    <gctcore:gct_mana_pool:2> : [game.localize("greedycraft.tooltip.botania.manapool_capacity.vanaheim")],
    <botaniverse:morepool:2>: [game.localize("greedycraft.tooltip.botania.manapool_capacity.helheim")],
    <botaniverse:morepool:3>: [game.localize("greedycraft.tooltip.botania.manapool_capacity.asgard")],
    <botania:spreader> : [game.localize("greedycraft.tooltip.botania.manaspreader.basic")],
    <botania:spreader:1> : [game.localize("greedycraft.tooltip.botania.manaspreader.basic")],
    <botania:spreader:2> : [game.localize("greedycraft.tooltip.botania.manaspreader.dream")],
    <botania:spreader:3> : [game.localize("greedycraft.tooltip.botania.manaspreader.gaia")],
    <botaniverse:morespreader> : [game.localize("greedycraft.tooltip.botania.manaspreader.niflheim")],
    <gctcore:gct_mana_spreader> : [game.localize("greedycraft.tooltip.botania.manaspreader.joetunheim")],
    <gctcore:gct_mana_spreader:1> : [game.localize("greedycraft.tooltip.botania.manaspreader.nidavellir")],
    <botaniverse:morespreader:1> : [game.localize("greedycraft.tooltip.botania.manaspreader.muspelheim")],
    <gctcore:gct_mana_spreader:2> : [game.localize("greedycraft.tooltip.botania.manaspreader.vanaheim")],
    <botaniverse:morespreader:2> : [game.localize("greedycraft.tooltip.botania.manaspreader.helheim")],
    <botaniverse:morespreader:3> : [game.localize("greedycraft.tooltip.botania.manaspreader.asgard")]
} as string[][IIngredient];

for ingredient in tooltipMap {
    var tooltips as string[] = tooltipMap[ingredient] as string[];
    for item in ingredient.items {
        for tooltip in tooltips {
            item.addTooltip(tooltip);
        }
    }
}

/*
<ore:toolTic>.addAdvancedTooltip(function(item) {
    var str as string = "";

    //噬魂者
    if (!isNull(item.tag.killcount)) {
        var count as int = item.tag.killcount as int;
        var damage as float = count as float * 0.1f;
        if (str == "") {
            str += "[噬魂者]杀敌数：" + count as string;
            str += "\n[噬魂者]伤害增幅：+" + damage as string;
        } else {
            str += "\n[噬魂者]杀敌数：" + count as string;
            str += "\n[噬魂者]伤害增幅：+" + damage as string;
        }
    }

    //寄生之眼
    if (!isNull(item.tag.parasitism)) {
        var level as int = item.tag.parasitism as int;
        if (str == "") {
            str += "[寄生之眼]等级：" + level as string;
        } else {
            str += "\n[寄生之眼]等级：" + level as string;
        }
    }

    //簇生
    if (!isNull(item.tag.fascicled)) {
        var level as int = item.tag.parasitism as int;
        if (str == "") {
            str += "[簇生]等级：" + level as string;
        } else {
            str += "\n[簇生]等级：" + level as string;
        }
    }

    return str;
});

<ore:armorTic>.addAdvancedTooltip(function(item) {
    var str as string = "";

    //寄生之眼
    if (!isNull(item.tag.parasitism)) {
        var level as int = item.tag.parasitism as int;
        if (str == "") {
            str += "[寄生之眼]等级：" + level as string;
        } else {
            str += "\n[寄生之眼]等级：" + level as string;
        }
    }

    //簇生
    if (!isNull(item.tag.fascicled)) {
        var level as int = item.tag.parasitism as int;
        if (str == "") {
            str += "[簇生]等级：" + level as string;
        } else {
            str += "\n[簇生]等级：" + level as string;
        }
    }

    //厌氧
    if (!isNull(item.tag.oxide)) {
        var level as int = item.tag.oxide as int;
        if (str == "") {
            str += "[厌氧]等级：" + level as string;
        } else {
            str += "\n[厌氧]等级：" + level as string;
        }
    }

    return str;
});
*/