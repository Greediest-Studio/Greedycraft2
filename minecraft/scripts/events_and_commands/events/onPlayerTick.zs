/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 90

import mods.ticlib.TicTool;
import mods.zenutils.NetworkHandler;
import crafttweaker.event.PlayerTickEvent;
import crafttweaker.data.IData;
import crafttweaker.damage.IDamageSource;
import crafttweaker.player.IPlayer;
import crafttweaker.util.Position3f;
import crafttweaker.block.IBlock;
import crafttweaker.world.IBlockPos;
import crafttweaker.potions.IPotionEffect;
import crafttweaker.world.IFacing;
import crafttweaker.text.ITextComponent;
import crafttweaker.world.IBiome;
import crafttweaker.world.IWorld;
import crafttweaker.item.IItemStack;
import crafttweaker.entity.AttributeModifier;
import mods.zenutils.DataUpdateOperation.OVERWRITE;
import mods.zenutils.DataUpdateOperation.APPEND;
import mods.zenutils.DataUpdateOperation.MERGE;
import mods.zenutils.DataUpdateOperation.REMOVE;
import mods.zenutils.DataUpdateOperation.BUMP;

import mods.ctintegration.advancement.AdvancementHelper;
import mods.ctintegration.advancement.IAdvancement;
import mods.ctintegration.advancement.IAdvancementProgress;

import native.net.minecraft.util.ResourceLocation;
import native.net.minecraft.entity.player.EntityPlayerMP;
import native.net.minecraft.inventory.Container;
import native.net.minecraft.world.WorldProvider;
import native.net.minecraft.item.ItemStack;
import native.baubles.api.BaublesApi;
import native.baubles.api.inv.SlotDefinition;
import native.baubles.common.init.SlotDefinitions;
import native.c4.conarm.lib.tinkering.TinkersArmor;
import native.slimeknights.tconstruct.library.materials.Material;
import native.slimeknights.tconstruct.library.tinkering.PartMaterialType;
import native.slimeknights.tconstruct.library.tinkering.TinkersItem;
import native.slimeknights.tconstruct.library.traits.ITrait;
import native.slimeknights.tconstruct.library.utils.TagUtil;
import native.slimeknights.tconstruct.library.utils.TinkerUtil;
import native.slimeknights.tconstruct.library.utils.ToolHelper;

val advancementMap as string[string] = {
    twilight_forest: "greedycraft:elysia/log1",
    nether: "greedycraft:elysia/log2",
    wither_slayer: "greedycraft:elysia/log3",
    ender_charm: "greedycraft:elysia/log4",
    hardmode: "greedycraft:elysia/log5",
    wyvern: "greedycraft:elysia/log6",
    awakened: "greedycraft:elysia/log7",
    chaotic: "greedycraft:elysia/log8"
} as string[string];

function isOcean(biome as IBiome, world as IWorld) as bool {
    if(world.dimension != 0) {
        return false;
    }
    for oceanBiome in <biomeTypes:OCEAN>.biomes {
        if (biome.name == oceanBiome.name) {
            return true;
        }
    }
    return false;
}

function getHeadBlockPos(player as IPlayer) as IBlockPos {
    var pos as IBlockPos = player.position as IBlockPos;
    return pos.getOffset(IFacing.up(), player.eyeHeight) as IBlockPos;
}

function getBottomBlockPos(player as IPlayer) as IBlockPos {
    var pos as IBlockPos = player.position as IBlockPos;
    return pos.getOffset(IFacing.down(), 1) as IBlockPos;
}

function grantAdvancement(player as IPlayer, advancementId as string) {
    var adv as IAdvancement = AdvancementHelper.getAdvancementById(player.server, advancementId);
    if(!isNull(adv)) {
        var progress as IAdvancementProgress = player.getAdvancementProgress(adv);
        if(!isNull(progress) && !progress.isDone()) {
            // progress.setCompleted();
            server.commandManager.executeCommand(server, "/advancement grant " + player.name + " only " + advancementId);
        }
    } 
}

events.onPlayerTick(function(event as crafttweaker.event.PlayerTickEvent) {

    if (event.phase != "END" || event.side != "SERVER") {
        return;
    }

    var player = event.player;

    // Prevent Night Vision flash
    if (player.isPotionActive(<potion:minecraft:night_vision>) && player.getActivePotionEffect(<potion:minecraft:night_vision>).duration <= 200) {
        player.removePotionEffect(<potion:minecraft:night_vision>);
    }

    // Prevent Resistance Level 5+
    if (player.isPotionActive(<potion:minecraft:resistance>) && player.getActivePotionEffect(<potion:minecraft:resistance>).amplifier >= 4) {
        var time as int = player.getActivePotionEffect(<potion:minecraft:resistance>).duration;
        var particle as bool = player.getActivePotionEffect(<potion:minecraft:resistance>).doesShowParticles;
        var ambient as bool = player.getActivePotionEffect(<potion:minecraft:resistance>).isAmbient;
        player.removePotionEffect(<potion:minecraft:resistance>);
        player.addPotionEffect(<potion:minecraft:resistance>.makePotionEffect(time, 3, ambient, particle));
    }

    // Hint while trying to go to disallowed dimensions
    if (player.world.getWorldTime() as long % 20 == 0) {
        if (player.world.getBlock(player.position).definition.id == "minecraft:portal" && !player.hasGameStage("twilight_shield")) {
            player.sendRichTextStatusMessage(ITextComponent.fromData(["", {translate: "greedycraft.event.nether.reject.message", color: "dark_purple"}]), true);
        }
        if (player.world.getBlock(player.position).definition.id == "minecraft:end_portal" && !player.hasGameStage("ender_charm")) {
            player.sendRichTextStatusMessage(ITextComponent.fromData(["", {translate: "greedycraft.event.end.reject.message", color: "dark_purple"}]), true);
        }
    }
  
    // Hot spring water is banned
    if (player.world.getWorldTime() as long % 10 == 0) {
        if (player.world.getBlock(player.position).definition.id == "biomesoplenty:hot_spring_water" || player.world.getBlock(player.position).definition.id == "sakura:hot_spring_water" || player.world.getBlock(player.position.getOffset(IFacing.up(), player.eyeHeight)).definition.id == "biomesoplenty:hot_spring_water" || player.world.getBlock(player.position.getOffset(IFacing.up(), player.eyeHeight)).definition.id == "sakura:hot_spring_water") {
            player.attackEntityFrom(IDamageSource.GENERIC(), 10.0);
        }
    }

    // Prevent walking on dark wood leaves in twilight forest
    if (!player.creative && player.world.getWorldTime() as long % 20 == 0) {
        var pos as IBlockPos = player.position as IBlockPos;
        if (player.world.getBlock(getBottomBlockPos(player)).definition.id == "twilightforest:dark_leaves") {
            player.attackEntityFrom(IDamageSource.HOT_FLOOR(), 2.0);
        }
    }

    // Fix sticky potion effects
    if (!player.creative && player.world.getWorldTime() as long % 4 == 0) {
        var effects as IPotionEffect[] = player.activePotionEffects as IPotionEffect[];
        for effect in effects {
            if (effect.duration < 5) {
                player.removePotionEffect(effect.potion);
            }
        }
    }

    // Prevent breathing in ocean with a door
    if (!player.creative && isOcean(player.world.getBiome(player.position), player.world) && player.y < 40.0) {
        var checkPoints as Position3f[] = [player.position, player.position, player.position, player.position] as Position3f[];
        var isInOcean = true;
        checkPoints[0].x = checkPoints[0].x + 5.0;
        checkPoints[1].z = checkPoints[1].z + 5.0;
        checkPoints[2].x = checkPoints[2].x - 5.0;
        checkPoints[3].z = checkPoints[3].z - 5.0;
        for checkPoint in checkPoints {
            if (!isOcean(player.world.getBiome(checkPoint), player.world)) {
                isInOcean = false;
                break;
            }
        }
        var baublesList = [<botania:odinring>] as IItemStack[];
        for bauble in baublesList {
            if (player.isBaubleEquipped(bauble) != -1) {
                isInOcean = false;
            }
        }
        if (TicTool.getArmorSlotTraits(player, "helmet") has "amphibious_armor") {
            var i = 1;
            while (i <= player.armorInventory[3].tag.Modifiers.length - 1) {
                if (player.armorInventory[3].tag.Modifiers[i].identifier == "amphibious_armor") {
                    if (player.armorInventory[3].tag.Modifiers[i].oxygen >= 1) {
                        isInOcean = false;
                        if (player.world.getBlock(getHeadBlockPos(player)).definition.id != "minecraft:water") {
                            var armorData = player.armorInventory[3].tag;
                            var ModifiersData = player.armorInventory[3].tag.Modifiers.deepUpdate(player.armorInventory[3].tag.Modifiers[i], REMOVE) as IData;
                            ModifiersData = ModifiersData.deepUpdate({identifier: "amphibious_armor",color: 52479,level: 1,oxygen: (player.armorInventory[3].tag.Modifiers[i].oxygen - 1)}, APPEND);
                            player.armorInventory[3].mutable().updateTag(armorData.deepUpdate(ModifiersData, OVERWRITE));
                            if (!player.world.remote) {
                                player.world.catenation().sleep(1).then(function(world as IWorld, context) {
                                    if (!isNull(player.armorInventory[3])) {
                                        player.armorInventory[3].mutable().updateTag(armorData.deepUpdate(ModifiersData, OVERWRITE));
                                    }
                                }).start();
                            }
                        }
                    }
                    break;
                }
                i += 1;
            }
        }
        if (isInOcean && !(player.isPotionActive(<potion:minecraft:water_breathing>) || player.isPotionActive(<potion:potioncore:drown>)) && player.world.getBlock(getHeadBlockPos(player)).definition.id != "minecraft:water") {
            player.air = 0;
            if (player.world.getBlock(getHeadBlockPos(player)).definition.id != "minecraft:air") {
                if (!player.isPotionActive(<potion:minecraft:wither>)) {
                    player.addPotionEffect(<potion:minecraft:wither>.makePotionEffect(100, 1, false, false));
                }
            }
            if (player.world.getWorldTime() as long % 20 == 0) {
                player.addPotionEffect(<potion:minecraft:blindness>.makePotionEffect(50, 0, false, false));
                player.attackEntityFrom(IDamageSource.DROWN(), 10.0);
                player.sendRichTextStatusMessage(ITextComponent.fromData(["", {translate: "greedycraft.event.deep_sea.warning", color: "red"}, {"text": " "}, {translate: "greedycraft.event.deep_sea.message", color: "yellow"}]), true);
            }
        }
    }

    // Vethea
    if (!isNull(player.currentItem)) {
        val item = player.currentItem;
        if (TicTool.isTool(item) || TicTool.isArmor(item)) {
            if (!player.hasGameStage("vethea_breaker") && player.getDimension() != 427 && isNull(item.tag.vetheaBreaker)) {
                item.mutable().updateTag({vetheaBreaker: 0 as byte});
            }
            if (player.getDimension() == 427 && isNull(item.tag.vetheaBreaker)) {
            item.mutable().updateTag({vetheaBreaker: 1 as byte});
            }
            if (player.hasGameStage("vethea_breaker") && (isNull(item.tag.vetheaBreaker) || item.tag.vetheaBreaker == 0)) {
                item.mutable().updateTag({vetheaBreaker: 1 as byte});
            }
        }
    }
    if (!isNull(player.armorInventory)) {
        for armor in player.armorInventory {
            if (TicTool.isArmor(armor)) {
                if (!player.hasGameStage("vethea_breaker") && player.getDimension() != 427 && isNull(armor.tag.vetheaBreaker)) {
                    armor.mutable().updateTag({vetheaBreaker: 0 as byte});
                }
                if (player.getDimension() == 427 && isNull(armor.tag.vetheaBreaker)) {
                    armor.mutable().updateTag({vetheaBreaker: 1 as byte});
                }
                if (player.hasGameStage("vethea_breaker") && (isNull(armor.tag.vetheaBreaker) || armor.tag.vetheaBreaker == 0)) {
                    armor.mutable().updateTag({vetheaBreaker: 1 as byte});
                }
            }
        }
    }
    if (player.getDimension() == 427 && !isNull(player.armorInventory) && player.world.getWorldTime() as long % 20 == 0) {
        for armor in player.armorInventory {
            if (!isNull(armor) && !isNull(armor.tag) && !isNull(armor.tag.vetheaBreaker) && armor.tag.vetheaBreaker == 0) {
                player.health = 1;
                player.addPotionEffect(<potion:minecraft:blindness>.makePotionEffect(50, 0, false, false));
                player.sendRichTextStatusMessage(ITextComponent.fromString("§d梦魇世界尚未认可你，你还不能使用外来装备！"));
            }
        }
    }

    // Remove radiation if the stage is locked
    if (!(player.hasGameStage("epic_engineer"))) {
        player.setRadiation(0.0d);
    }

    // Remove the nightvision effect if in betweenlands
    if (player.dimension == 20 && player.isPotionActive(<potion:minecraft:night_vision>)) {
        player.removePotionEffect(<potion:minecraft:night_vision>);
    }

    //Astral fix
    if (player.world.getWorldTime() as long % 20 == 0 && !isNull(player.armorInventory)) {
        for armor in player.armorInventory {
            if (!isNull(armor)) {
                if !(TicTool.hasTrait(armor, "astraling_armor") || TicTool.hasTrait(armor, "tconevo.astral_armor")) {
                    var str as string = "";
                    for trait in TicTool.getTraits(armor) {
                        if (trait has "tconevo.attuned_") {
                            str = trait;
                            break;
                        }
                    }
                    TicTool.removeRegisteredTrait(armor, str);
                }
            }
        }
    }
    if (player.world.getWorldTime() as long % 20 == 0 && !isNull(player.currentItem)) {
        var item = player.currentItem;
        if (TicTool.isTool(item)) {
            if !(TicTool.hasTrait(item, "astraling") || TicTool.hasTrait(item, "tconevo.astral")) {
                var str as string = "";
                for trait in TicTool.getTraits(item) {
                    if (trait has "tconevo.attuned_") {
                        str = trait;
                        break;
                    }
                }
                TicTool.removeRegisteredTrait(item, str);
            }
        }
    }
    //Astral perk(StarAbility) fix
    if (!isNull(player.getPerkLevel()) && player.getPerkLevel() > 25 && player.world.getWorldTime() as long % 20 == 0) {
        player.sendRichTextStatusMessage(ITextComponent.fromString("§d你知道自己干了什么喵，改回去重进游戏喵"));
        player.addPotionEffect(<potion:minecraft:blindness>.makePotionEffect(50, 0, false, false));
        player.addPotionEffect(<potion:astralsorcery:potiontimefreeze>.makePotionEffect(50, 0, false, false));
    }

    //Laser Gun Mode Lock
    if (!isNull(player.currentItem)) {
        var item = player.currentItem;
        if ((item.definition.id == "plustic:laser_gun") && !isNull(item.tag.Mode) && item.tag.Mode == 1) {
            item.mutable().updateTag(item.tag.deepUpdate({Mode: 0}, {Mode: OVERWRITE}));
        }
    }
    if (!isNull(player.offHandHeldItem)) {
        var item = player.offHandHeldItem;
        if ((item.definition.id == "plustic:laser_gun") && !isNull(item.tag.Mode) && item.tag.Mode == 1) {
            item.mutable().updateTag(item.tag.deepUpdate({Mode: 0}, {Mode: OVERWRITE}));
        }
    }

    //Unforgiving Void
    if (player.posY as int < -16) {
        val specialDim as int[int] = {
            -1 : 0
        };
        var x = 1 * (player.posX / 8.0d);
        var y = 64 as int;
        var z = 1 * (player.posZ / 8.0d);
        var tp = true;

        val destination = isNull(specialDim[player.dimension]) ? IWorld.getFromID(-1) : IWorld.getFromID(specialDim[player.dimension]);
        if ((destination.getBlock(x,y,z).definition.id == "minecraft:air") && (destination.getBlock(x,y + 1,z).definition.id == "minecraft:air") && (destination.getBlock(x,y - 1,z).definition.id != "minecraft:air") && destination.getBlock(x,y - 1,z).definition.id != "minecraft:lava") {
            server.commandManager.executeCommand(server, "/forge setdimension " ~ player.name ~ " -1 " ~ (x as string) ~ " " ~ (y as string) ~ " " ~ (z as string));
            tp = false;
        }
        if (tp) {
            var i as int = -16;
            var j as int = -16;
            var k as int = -16;
            while ((i <= 16) && tp) {
                while ((j <= 16) && tp) {
                    while ((k <= 16) && tp) {
                        if ((destination.getBlock(x + i,y + j,z + k).definition.id == "minecraft:air") && (destination.getBlock(x + i,y + j + 1,z + k).definition.id == "minecraft:air") && (destination.getBlock(x + i,y + j - 1,z + k).definition.id != "minecraft:air") && destination.getBlock(x + i,y + j - 1,z + k).definition.id != "minecraft:lava") {
                            player.attackEntityFrom(IDamageSource.FALL(), 10.0);
                            server.commandManager.executeCommand(server, "/forge setdimension " ~ player.name ~ " -1 " ~ (x + i) as string ~ " " ~ (y + j) as string ~ " " ~ (z + k) as string);
                            tp = false;
                        }
                        k += 1;
                    }
                    k = -16;
                    j += 1;
                }
                j = -16;
                i += 1;
            }
        }
        if (tp) {
            var i as int = -64;
            var j as int = -63;
            var k as int = -64;
            while ((i <= 64) && tp) {
                while ((j <= 128) && tp) {
                    while ((k <= 64) && tp) {
                        if ((destination.getBlock(x + i,y + j,z + k).definition.id == "minecraft:air") && (destination.getBlock(x + i,y + j + 1,z + k).definition.id == "minecraft:air") && (destination.getBlock(x + i,y + j - 1,z + k).definition.id != "minecraft:air") && destination.getBlock(x + i,y + j - 1,z + k).definition.id != "minecraft:lava") {
                            player.attackEntityFrom(IDamageSource.FALL(), 10.0);
                            server.commandManager.executeCommand(server, "/forge setdimension " ~ player.name ~ " -1 " ~ (x + i) as string ~ " " ~ (y + j) as string ~ " " ~ (z + k) as string);
                            tp = false;
                        }
                        k += 1;
                    }
                    k = -64;
                    j += 1;
                }
                j = -64;
                i += 1;
            }
        }
        if (tp) {
            var i as int = -128;
            var j as int = -63;
            var k as int = -128;
            while ((i <= 128) && tp) {
                while ((j <= 256) && tp) {
                    while ((k <= 128) && tp) {
                        if ((destination.getBlock(x + i,y + j,z + k).definition.id == "minecraft:air") && (destination.getBlock(x + i,y + j + 1,z + k).definition.id == "minecraft:air") && (destination.getBlock(x + i,y + j - 1,z + k).definition.id != "minecraft:air") && destination.getBlock(x + i,y + j - 1,z + k).definition.id != "minecraft:lava") {
                            player.attackEntityFrom(IDamageSource.FALL(), 10.0);
                            server.commandManager.executeCommand(server, "/forge setdimension " ~ player.name ~ " -1 " ~ (x + i) as string ~ " " ~ (y + j) as string ~ " " ~ (z + k) as string);
                            tp = false;
                        }
                        k += 1;
                    }
                    k = -128;
                    j += 1;
                }
                j = -128;
                i += 1;
            }
        }
        player.addPotionEffect(<potion:minecraft:blindness>.makePotionEffect(50, 2, false, false));
    }

    //Alfheim Portal
    if (player.dimension == 0 && player.hasGameStage("gaia_deleter")) {
        var pos as IBlockPos = player.position.down(1);
        var world as IWorld = player.world;
        if (pos.y >= 1 && pos.y <= 255) {
            if (!isNull(player.world.getBlock(pos))) {
                var block as IBlock = player.world.getBlock(pos);
                if (block.definition.id == "botania:alfheimportal") {
                    if (!(isNull(block.data) || isNull(block.data.ForgeData))) {
                        if (!isNull(block.data.ForgeData.isPortable) && !isNull(block.data.ticksOpen)) {
                            var portable as byte = block.data.ForgeData.isPortable as byte;
                            if (portable == 1 && block.data.ticksOpen as int != 0) {
                                if (world.dimension != 42) {
                                    var x = player.x as int;
                                    var y = 255 as int;
                                    var z = player.z as int;
                                    val dim = IWorld.getFromID(42);
                                    while (y > 0) {
                                        if (dim.getBlock(x,(y - 1),z).definition.id != "minecraft:air") {
                                            if (dim.getBlock(x,(y - 1),z).definition.id == "erebus:formic_acid") {
                                                dim.setBlockState(<blockstate:minecraft:grass>,IBlockPos.create(x,(y - 1),z));
                                            }
                                            server.commandManager.executeCommand(server, "/forge setdimension " ~ player.name ~ " 42 " ~ (x as string) ~ " " ~ (y as string) ~ " " ~ (z as string));
                                            break;
                                        } else {
                                            y -= 1;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    //Erebus Curse
    if (player.dimension == 66 && !player.creative) {
        if (!player.isPotionActive(<potion:contenttweaker:erebus_protection>)) {
            if (player.world.time % 20 == 0 && player.health / player.maxHealth > 0.05f) {
                player.health -= player.maxHealth * 0.05f;
            } else {
                player.attackEntityFrom(IDamageSource.createOfType("erebus_curse"), player.maxHealth);
            }
        }
    }

    //Heatstroke Trait
    var heatstrokeModifier = AttributeModifier.createModifier("generic.maxHealth", 0.5f, 1, "19584374-3cb5-4f6d-8f2d-1a2b3c4d5e6f");
    var isHeatstroke as bool = false;
    if (!isNull(player.mainHandHeldItem)) {
        if (TicTool.hasTrait(player.mainHandHeldItem, "heatstroke")) isHeatstroke = true;
    }
    if (!isNull(player.offHandHeldItem) && !isHeatstroke) {
        if (TicTool.hasTrait(player.offHandHeldItem, "heatstroke")) isHeatstroke = true;
    }
    if (isHeatstroke && player.world.getBiome(player.position).rainfall == 0.0f) {
        if (!player.getAttribute("generic.maxHealth").hasModifier(heatstrokeModifier)) {
            player.getAttribute("generic.maxHealth").applyModifier(heatstrokeModifier);
        }
    } else {
        if (player.getAttribute("generic.maxHealth").hasModifier(heatstrokeModifier)) {
            player.getAttribute("generic.maxHealth").removeModifier("19584374-3cb5-4f6d-8f2d-1a2b3c4d5e6f");
        }
    }

    if (player.health > 0.0f) {
        var gracePieces as int = 0;
        var vigorPieces as int = 0;
        for armor in player.armorInventory {
            if (isNull(armor) || ToolHelper.isBroken(armor.native)) {
                continue;
            }
            if (TicTool.hasTrait(armor, "divine_grace2_armor")) {
                gracePieces += 1;
            }
            if (TicTool.hasTrait(armor, "invigorating2_armor")) {
                vigorPieces += 1;
            }
        }

        // Divine Grace II
        val healingAttribute = player.getAttribute("tconevo.healingReceived");
        if (!isNull(healingAttribute)) {
            val graceModifierId = "6e06a63c-31bf-4e77-990d-193cfc9b3206";
            val graceAmount = gracePieces * 0.20d;
            val previousGrace = healingAttribute.getModifier(graceModifierId);
            if (isNull(previousGrace) || previousGrace.amount != graceAmount) {
                if (!isNull(previousGrace)) {
                    healingAttribute.removeModifier(graceModifierId);
                }
                if (graceAmount > 0.0d) {
                    healingAttribute.applyModifier(AttributeModifier.createModifier("tconevo.healingReceived", graceAmount, 1, graceModifierId));
                }
            }
        }

        // Invigorating II
        val healthAttribute = player.getAttribute("generic.maxHealth");
        if (!isNull(healthAttribute)) {
            val vigorModifierId = "49fda357-9652-4f13-a76a-b990700d4fd1";
            val vigorAmount = vigorPieces * 8.0d;
            val previousVigor = healthAttribute.getModifier(vigorModifierId);
            if (isNull(previousVigor) || previousVigor.amount != vigorAmount) {
                if (!isNull(previousVigor)) {
                    healthAttribute.removeModifier(vigorModifierId);
                }
                if (vigorAmount > 0.0d) {
                    healthAttribute.applyModifier(AttributeModifier.createModifier("generic.maxHealth", vigorAmount, 0, vigorModifierId));
                }
            }
        }
        if (player.health > player.maxHealth) {
            player.health = player.maxHealth;
        }
    }

    // Dubhe Radiance
    var hasDubhe as bool = false;
    var dubheLevel as int = 0;
    if (player.health > 0.0f) {
        var equipment as IItemStack[] = [player.mainHandHeldItem, player.offHandHeldItem];
        for piece in player.armorInventory {
            equipment += piece;
        }
        for slot in 0 to equipment.length {
            val piece = equipment[slot];
            val traitId = slot < 2 ? "dubhe_radiance" : "dubhe_radiance_armor";
            if (isNull(piece) || !TicTool.hasTrait(piece, traitId) || (slot >= 2 && ToolHelper.isBroken(piece.native))) {
                continue;
            }
            hasDubhe = true;
            if (dubheLevel == 15) {
                break;
            }
            val item = piece.native.getItem();
            var parts as PartMaterialType[] = [];
            if (item instanceof TinkersItem) {
                for part in (item as TinkersItem).getRequiredComponents().toArray() {
                    parts += part as PartMaterialType;
                }
            } else if (item instanceof TinkersArmor) {
                for part in (item as TinkersArmor).getRequiredComponents().toArray() {
                    parts += part as PartMaterialType;
                }
            }
            val materials = TinkerUtil.getMaterialsFromTagList(TagUtil.getBaseMaterialsTagList(piece.native)).toArray();
            for partIndex in 0 to parts.length {
                if (partIndex >= materials.length || dubheLevel == 15) {
                    break;
                }
                val material as Material = materials[partIndex] as Material;
                for entry in parts[partIndex].getApplicableTraitsForMaterial(material).toArray() {
                    val trait as ITrait = entry as ITrait;
                    if (trait.getIdentifier() == traitId) {
                        dubheLevel += 1;
                        break;
                    }
                }
            }
        }
    }
    val dubheTag = "greedycraft.bigdipper.dubhe";
    if (hasDubhe && !(player.tags has dubheTag)) {
        player.addTag(dubheTag);
    } else if (!hasDubhe && player.tags has dubheTag) {
        player.removeTag(dubheTag);
    }

    val starTags = player.tags;
    val starData = player.native.getEntityData();
    var activeStars as int = 0;
    var starMask as int = 0;
    var starLevels as int = 0;
    var starBit as int = 1;
    var levelPlace as int = 1;
    for star in bigDipperStars {
        if (starTags has ("greedycraft.bigdipper." + star)) {
            activeStars += 1;
            starMask += starBit;
            var level as int = dubheLevel;
            if (star != "dubhe") {
                level = starData.getInteger("greedycraft.bigdipper.level." + star);
                level = level < 1 ? 1 : (level > 15 ? 15 : level);
            }
            starLevels += level * levelPlace;
        }
        starBit *= 2;
        levelPlace *= 16;
    }

    val dubheHealth = player.getAttribute("generic.maxHealth");
    if (!isNull(dubheHealth)) {
        val healthScale as double[] = [0.0d, 0.05d, 0.10d, 0.16d, 0.22d, 0.29d, 0.36d, 0.45d];
        val bonus as double = starTags has dubheTag ? healthScale[activeStars] : 0.0d;
        val modifierId = "64c78b43-24e4-4720-a31f-f6d89bca81c2";
        val previousModifier = dubheHealth.getModifier(modifierId);
        if (isNull(previousModifier) || previousModifier.amount != bonus) {
            if (!isNull(previousModifier)) {
                dubheHealth.removeModifier(modifierId);
            }
            if (bonus > 0.0d) {
                dubheHealth.applyModifier(AttributeModifier.createModifier("generic.maxHealth", bonus, 2, modifierId));
            }
            if (player.health > player.maxHealth) {
                player.health = player.maxHealth;
            }
        }
    }

    // Dubhe uses the same healing attribute and stacking operation as Divine Grace.
    val dubheHealing = player.getAttribute("tconevo.healingReceived");
    if (!isNull(dubheHealing)) {
        val healingBonus = dubheLevel * 0.08d;
        val modifierId = "857a8bf8-21a4-4bae-afc3-bc4d0f022bcd";
        val previousModifier = dubheHealing.getModifier(modifierId);
        if (isNull(previousModifier) || previousModifier.amount != healingBonus) {
            if (!isNull(previousModifier)) {
                dubheHealing.removeModifier(modifierId);
            }
            if (healingBonus > 0.0d) {
                dubheHealing.applyModifier(AttributeModifier.createModifier("tconevo.healingReceived", healingBonus, 1, modifierId));
            }
        }
    }

    if (starData.getInteger("greedycraft.bigDipperLastSent") != starMask + 1
        || starData.getInteger("greedycraft.bigDipperLastLevels") != starLevels
        || player.world.native.getTotalWorldTime() % 40 == 0) {
        starData.setInteger("greedycraft.bigDipperLastSent", starMask + 1);
        starData.setInteger("greedycraft.bigDipperLastLevels", starLevels);
        val activeMask = starMask;
        val activeLevels = starLevels;
        NetworkHandler.sendTo("greedycraftBigDipperLevels", player, function(byteBuf) {
            byteBuf.writeInt(activeMask);
            byteBuf.writeInt(activeLevels);
        });
    }

    //Exskeletal Trait
    var count as int = player.hasTraitAmount("exskeletal_armor") + 8;
    var maxSlot as int = BaublesApi.getBaublesHandler(player.native).getRealBaubleSlots();
    var ringSlot as int = 0;
    for i in 0 to maxSlot {
        var slotDef as SlotDefinition = BaublesApi.getBaublesHandler(player.native).getSlot(i);
        if (slotDef.getRegistryName().toString() == "baubles:ring") ringSlot += 1;
    }
    if (count > ringSlot) {
        for i in 1 to (count - ringSlot + 1) {
            var newRingSlot as SlotDefinition = SlotDefinitions.get(ResourceLocation("baubles:ring"));
            BaublesApi.getBaublesHandler(player.native).addSlot(newRingSlot);
        }
    } else if (ringSlot > count) {
        for i in 1 to (ringSlot - count + 1) {
            var deleteRingSlot as SlotDefinition = SlotDefinitions.get(ResourceLocation("baubles:ring"));
            BaublesApi.getBaublesHandler(player.native).removeSlot(deleteRingSlot);
        }
    }

    //Dragon Body Trait
    var hasDragonBody as int = player.hasTraitAmount("dragon_body_armor");
    var dragonBodyModifier = AttributeModifier.createModifier("generic.movementSpeed", 0.7f + 0.3f * hasDragonBody as float, 1, "abcdefab-1234-5678-9abc-defabcdefabc");
    if (hasDragonBody >= 2) {
        if (!player.getAttribute("generic.movementSpeed").hasModifier(dragonBodyModifier)) {
            player.getAttribute("generic.movementSpeed").applyModifier(dragonBodyModifier);
        }
    } else {
        if (player.getAttribute("generic.movementSpeed").hasModifier(dragonBodyModifier)) {
            player.getAttribute("generic.movementSpeed").removeModifier("abcdefab-1234-5678-9abc-defabcdefabc");
        }
    }
});