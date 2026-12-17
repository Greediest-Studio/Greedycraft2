/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission. 
 */ 

#priority 299

import crafttweaker.item.IItemStack;
import mods.TinkerStages;

val materialStages as string[string] = {
    "ma.supremium": "hardmode",
    "insanium": "hardmode",
    "extremium": "hardmode",
    "godlikeum": "hardmode",
    "nonenium": "hardmode",
    "mirion": "abyssal_conquerer",
    "bedrock": "awakened",
    "everite": "awakened",
    "mistium": "awakened",
    "oceanium": "awakened",
    "bnightium": "awakened",
    "eugardite": "balanced_matrix",
    "octine": "betweenland_traveller",
    "syrmorite": "betweenland_traveller",
    "valonite": "betweenland_traveller",
    "sanite": "chaotic",
    "stellarium": "chaotic",
    "adamantium": "chaotic",
    "void_essence": "chaotic",
    "harcadium": "chaotic",
    "blackhole_alloy": "chaotic_dominator",
    "fusion_matrix": "fusion_matrix",
    "witherium": "fusion_matrix",
    "draconium": "fusion_matrix",
    "crystal_matrix": "hardmode",
    "neutronium": "hardmode",
    "red_matter": "hardmode",
    "adamant": "hardmode",
    "nihilite": "hardmode",
    "ethaxium": "hardmode",
    "infernium": "quardstate",
    "iridium": "skilled_engineer",
    "enderium": "skilled_engineer",
    "stellar_alloy_gc": "wither_slayer",
    "enderironex": "wyvern"
} as string[string];

val toolTypeStages as string[string] = {
    "tconevo:tool_sceptre": "wand_blueprint",
    "tconstruct:rapier": "tactic_blueprint",
    "tconstruct:longsword": "tactic_blueprint",
    "plustic:katana": "tactic_blueprint",
    "plustic:laser_gun": "laser_gun_blueprint",
    "tconstruct:cleaver": "tactic_blueprint",
    "tconstruct:shuriken": "shuriken_blueprint",
    "tcongreedyaddon:battleaxe": "tinkering_blueprint",
    "tcongreedyaddon:trident": "trident_blueprint",
    "moretcon:ring": "ring_blueprint",
    "tcongreedyaddon:greatblade": "awakened",
    "tcongreedyaddon:allinonetool": "awakened",
    "moretcon:bomb": "awakened",
    "tcongreedyaddon:arcane_necklace": "novice_wizard",
    "tcongreedyaddon:arcane_gloves": "skilled_wizard",
    "tcongreedyaddon:arcane_cape": "master_wizard",
    "tcongreedyaddon:arcane_shield": "epic_wizard",
} as string[string];

TinkerStages.addModifierStage("hardmode", "mending_moss");

for toolType in toolTypeStages {
    var stage as string = toolTypeStages[toolType] as string;
    TinkerStages.addToolTypeStage(stage, toolType);
}

for material in materialStages {
    var stage as string = materialStages[material] as string;
    TinkerStages.addMaterialStage(stage, material);
}
