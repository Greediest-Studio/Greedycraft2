/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#loader contenttweaker

#modloaded tconstruct

#priority 2602

import mods.ticlib.TicTool;
import crafttweaker.player.IPlayer;
import crafttweaker.entity.IEntityLivingBase;
import crafttweaker.damage.IDamageSource;
import crafttweaker.entity.IEntityMob;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IMutableItemStack;
import crafttweaker.data.IData;
import crafttweaker.world.IBlockPos;
import crafttweaker.world.IBiome;
import crafttweaker.item.WeightedItemStack;
import crafttweaker.world.IWorld;
import crafttweaker.world.IFacing;
import crafttweaker.block.IBlock;
import crafttweaker.entity.IEntity;
import crafttweaker.util.Position3f;
import crafttweaker.event.EntityLivingHealEvent;
import crafttweaker.potions.IPotionEffect;
import crafttweaker.entity.IEntityLiving;
import crafttweaker.text.ITextComponent;

import mods.ctutils.utils.Math;
import mods.contenttweaker.Color;
import mods.cc.tic.ToolTraitBuilder;
import mods.cc.CCTagUtil;
import mods.zenutils.DataUpdateOperation.OVERWRITE;
import mods.zenutils.DataUpdateOperation.APPEND;
import mods.zenutils.DataUpdateOperation.MERGE;
import mods.zenutils.DataUpdateOperation.REMOVE;
import mods.zenutils.DataUpdateOperation.BUMP;
import mods.modularmachinery.MachineController;
import mods.modularmachinery.IMachineController;
import mods.randomtweaker.botania.IManaItemHandler;

import native.slimeknights.tconstruct.library.utils.ToolHelper;
import native.sereneseasons.api.season.Season;
import native.sereneseasons.api.season.SeasonHelper;
import native.sereneseasons.config.SeasonsConfig;
import native.slimeknights.tconstruct.library.TinkerRegistry;
import native.slimeknights.tconstruct.library.materials.Material;
import native.slimeknights.tconstruct.library.traits.ITrait;
import native.slimeknights.tconstruct.library.utils.TinkerUtil;
import native.slimeknights.tconstruct.library.utils.TagUtil;
import native.thebetweenlands.common.world.storage.BetweenlandsWorldStorage;
import native.thebetweenlands.common.world.event.EventRift;
import native.thebetweenlands.api.capability.IDecayCapability;
import native.thebetweenlands.common.capability.decay.DecayStats;
import native.thebetweenlands.common.registries.CapabilityRegistry;
import native.com.smd.gctcore.common.integration.extrabotany.SubspaceHelper;
import native.com.smd.gctcore.api.NilfheimErosion;
import native.thaumcraft.api.capabilities.IPlayerKnowledge;
import native.thaumcraft.api.capabilities.IPlayerKnowledge.EnumKnowledgeType;
import native.thaumcraft.api.capabilities.ThaumcraftCapabilities;
import native.thaumcraft.api.research.ResearchCategory;
import native.thaumcraft.api.research.ResearchCategories;
import native.nc.radiation.RadiationHelper;
import native.nc.capability.radiation.source.IRadiationSource;

import native.java.util.Collection;
import native.net.minecraft.entity.EntityLiving;
import native.c4.champions.common.affix.Affix;
import native.c4.champions.common.affix.AffixCategory;
import native.c4.champions.common.affix.AffixCompatibility;
import native.c4.champions.common.affix.AffixRegistry;
import native.c4.champions.common.affix.filter.AffixFilterManager;
import native.c4.champions.common.champion.ChampionCapability;
import native.c4.champions.common.champion.ChampionService;
import native.c4.champions.common.config.ConfigHandler as ChampionsConfig;

import native.net.minecraft.server.MinecraftServer;
import native.net.minecraft.entity.EnumCreatureType;
import native.net.minecraft.util.math.BlockPos;
import native.net.minecraft.world.biome.Biome;
import native.net.minecraft.world.biome.BiomeDecorator;
import native.net.minecraftforge.fml.common.FMLCommonHandler;
import native.net.minecraftforge.common.BiomeDictionary;
import native.net.minecraftforge.common.BiomeDictionary.Type as BiomeType;
import native.biomesoplenty.api.biome.BOPBiomes;
import native.biomesoplenty.api.biome.IExtendedBiome;
import native.biomesoplenty.api.generation.GeneratorStage;
import native.biomesoplenty.common.biome.BOPBiome;

import native.java.math.BigDecimal;
import native.java.math.MathContext;
import native.java.math.RoundingMode;

$expand IItemStack$getOverslime() as int {
    if (!isNull(this.tag."moretcon.overslime") && !isNull(this.tag."moretcon.overslime".remaining)) {
        return this.tag."moretcon.overslime".remaining as int;
    } else {
        return 0;
    }
}
$expand IMutableItemStack$setOverslime(num as int) as void {
    if (!isNull(this.tag."moretcon.overslime") && !isNull(this.tag."moretcon.overslime".remaining)) {
        this.updateTag({"moretcon.overslime" : {remaining : num as int}});
    }
}
$expand IMutableItemStack$addOverslime(num as int) as void {
    this.setOverslime(this.getOverslime() + num);
}
$expand IMutableItemStack$removeOverslime(num as int) as void {
    if (num >= this.getOverslime()) {
        this.setOverslime(0);
    } else {
        this.setOverslime(this.getOverslime() - num);
    }
}
$expand IItemStack$hasOverslime() as bool {
    if (!isNull(this.tag."moretcon.overslime") && !isNull(this.tag."moretcon.overslime".remaining) && this.getOverslime() != 0) {
        return true;
    } else {
        return false;
    }
}
$expand IItemStack$hasEnergy() as bool {
    if ((!isNull(this.tag.EnergizedEnergy)) || (!isNull(this.tag.EvolvedEnergy)) || (!isNull(this.tag.FluxedEnergy)) || (!isNull(this.tag.Energy))) {
        return true;
    } else {
        return false;
    }
}
$expand IItemStack$getCustomEnergy() as int {
    if (this.hasEnergy()) {
        if (!isNull(this.tag.EvolvedEnergy)) {
            return this.tag.EvolvedEnergy as int;
        } else if (!isNull(this.tag.EnergizedEnergy)) {
            return this.tag.EnergizedEnergy as int;
        } else if (!isNull(this.tag.FluxedEnergy)) {
            return this.tag.FluxedEnergy as int;
        } else if (!isNull(this.tag.Energy)) {
            return this.tag.Energy as int;
        } else {
            return 0;
        }
    } else {
        return 0;
    }
}
$expand IMutableItemStack$setEnergy(num as int) as void {
    if (this.hasEnergy()) {
        if (!isNull(this.tag.EvolvedEnergy)) {
            this.updateTag({EvolvedEnergy : num});
        } else if (!isNull(this.tag.EnergizedEnergy)) {
            this.updateTag({EnergizedEnergy : num});
        } else if (!isNull(this.tag.FluxedEnergy)) {
            this.updateTag({FluxedEnergy : num});
        } else if (!isNull(this.tag.Energy)) {
            this.updateTag({Energy : num});
        }
    }
}
$expand IMutableItemStack$addEnergy(num as int) as void {
    if (this.hasEnergy()) {
        this.setEnergy(this.getCustomEnergy() + num);
    }
}
$expand IMutableItemStack$removeEnergy(num as int) as void {
    if (this.hasEnergy()) {
        this.setEnergy(this.getCustomEnergy() - num);
    }
}

$expand IMutableItemStack$attemptDamageItemWithEnergy(num as int, player as IPlayer) as void {
    var slime as int = this.getOverslime();
    if (this.hasEnergy()) {
        var energyDura as int = this.getCustomEnergy() / 640;
        if (energyDura >= num) {
            this.removeEnergy(num * 640);
        } else {
            var remainDura as int = num - energyDura;
            this.setEnergy(0);
            if (remainDura >= (this.maxDamage - this.damage+ slime)) {
                ToolHelper.breakTool(this.native, player.native);
            } else {
                if (this.hasOverslime()) {
                    if (slime >= num) {
                        this.removeOverslime(num);
                    } else {
                        var needDamage as int = num - slime;
                        if (needDamage > (this.maxDamage - this.damage)) {
                            ToolHelper.breakTool(this.native, player.native);
                        } else {
                            this.attemptDamageItem(needDamage, player);
                        }
                    }
                } else {
                    if (num >= (this.maxDamage - this.damage)) {
                        ToolHelper.breakTool(this.native, player.native);
                    } else {
                        this.attemptDamageItem(num, player);
                    }
                }
            }
        }
    } else {
        if (num >= ((this.maxDamage - this.damage) + slime)) {
            ToolHelper.breakTool(this.native, player.native);
        } else {
            if (this.hasOverslime()) {
                if (slime >= num) {
                    this.removeOverslime(num);
                } else {
                    var needDamage as int = num - slime;
                    if (needDamage > (this.maxDamage - this.damage)) {
                        ToolHelper.breakTool(this.native, player.native);
                    } else {
                        this.attemptDamageItem(needDamage, player);
                    }
                }
            }
            else {
                if (num >= (this.maxDamage - this.damage)) {
                    ToolHelper.breakTool(this.native, player.native);
                } else {
                    this.attemptDamageItem(num, player);
                }
            }
        }
    }
}

$expand IItemStack$getLevel() as int {
    if (!(isNull(this.ores) || this.ores.length == 0)) {
        if (this.ores has <ore:controllerLevel1>) {
            return 1;
        } else if (this.ores has <ore:controllerLevel2>) {
            return 2;
        } else if (this.ores has <ore:controllerLevel3>) {
            return 3;
        } else if (this.ores has <ore:controllerLevel4>) {
            return 4;
        } else if (this.ores has <ore:controllerLevel5>) {
            return 5;
        } else if (this.ores has <ore:controllerLevel6>) {
            return 6;
        } else {
            return 0;
        }
    } else {
        return 0;
    }
}

function checkFlops(tool as IItemStack, world as IWorld) as void {
    if (!isNull(tool.tag.flopMachines)) {
        var machineDataList as IData = tool.tag.flopMachines;
        for machineData in machineDataList.asList() {
            var posData as int[] = machineData.machinePos as int[];
            var levelData as int = machineData.level as int;
            var isWorkingData as bool = machineData.isWorking as bool;
            if (isNull(MachineController.getControllerAt(world, posData[0], posData[1], posData[2]))) {
                tool.mutable().updateTag({flopMachines : machineDataList.deepUpdate([machineData], REMOVE)});
            } else {
                var controller as IMachineController = MachineController.getControllerAt(world, posData[0], posData[1], posData[2]);
                var pos as IBlockPos = Position3f.create(posData[0] as float, posData[1] as float, posData[2] as float) as IBlockPos;
                var controllerBlock as IItemStack = world.getBlock(posData[0], posData[1], posData[2]).getItem(world, pos, world.getBlockState(pos));
                var newToUpdate as IData = {};
                if (controllerBlock.getLevel() != levelData) {
                    newToUpdate = newToUpdate.update({level : controllerBlock.getLevel() as int});
                }
                if (controller.isWorking != isWorkingData) {
                    newToUpdate = newToUpdate.update({isWorking : controller.isWorking as bool});
                }
                if (newToUpdate.asString() != "{}") {
                    tool.mutable().updateTag({flopMachines : machineDataList.deepUpdate([machineData], REMOVE)});
                    tool.mutable().updateTag({flopMachines : machineDataList.deepUpdate([machineData.update(newToUpdate)], MERGE)});
                }
            }
        }
    }
}

function getManaBaublesAndItems(player as IPlayer) as IItemStack[] {
    var outputList as IItemStack[] = [];
    if (!(isNull(IManaItemHandler.getManaItems(player)) || IManaItemHandler.getManaItems(player).length == 0)) {
        for manaItem in IManaItemHandler.getManaItems(player) {
            outputList += manaItem;
        }
    }
    if (!(isNull(IManaItemHandler.getManaBaubles(player)) || IManaItemHandler.getManaBaubles(player).length == 0)) {
        for manaBauble in IManaItemHandler.getManaBaubles(player).values {
            outputList += manaBauble;
        }
    }
    return outputList;
}

function lognum(a as double, b as double) as float {
    return (Math.log(b) / Math.log(a)) as float;
}

val poopTrait = ToolTraitBuilder.create("poopy");
poopTrait.color = Color.fromHex("5d4037").getIntColor(); 
poopTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.poopTrait.name");
poopTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.poopTrait.desc");
poopTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        if (Math.random() < 0.005) {
            val player as IPlayer = attacker;
            player.give(itemUtils.getItem("additions:poop"));
        }
    }
};
poopTrait.register();

val pinkyTrait = ToolTraitBuilder.create("pinky");
pinkyTrait.color = Color.fromHex("ff80ab").getIntColor(); 
pinkyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.pinkyTrait.name");
pinkyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.pinkyTrait.desc");
pinkyTrait.onBlockHarvestDrops = function(trait, tool, event) {
    if (!event.silkTouch && event.block.definition.id == "minecraft:diamond_ore") {
        if (Math.random() < 0.2) {
            event.addItem(<item:sakura:sakura_diamond>);
        }
    }
};
pinkyTrait.register();

val cotlifestealTrait = ToolTraitBuilder.create("cotlifesteal");
cotlifestealTrait.color = Color.fromHex("ff5252").getIntColor(); 
cotlifestealTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.cotlifestealTrait.name");
cotlifestealTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.cotlifestealTrait.desc");
cotlifestealTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit && target instanceof IEntityMob && !target.isUndead) {
        if (Math.random() < 0.33) {
            var heal as float = damageDealt * 0.05f;
            if (heal > 5.0f) {
                heal = 5.0f;
            }
            attacker.heal(heal);
        }
    }
};
cotlifestealTrait.register();

val cotlifesteal2Trait = ToolTraitBuilder.create("cotlifesteal2");
cotlifesteal2Trait.color = Color.fromHex("ff5252").getIntColor();
cotlifesteal2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.cotlifesteal2Trait.name");
cotlifesteal2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.cotlifestealTrait.desc");
cotlifesteal2Trait.lowerTrait = ["cotlifesteal"];
cotlifesteal2Trait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit && target instanceof IEntityMob && !target.isUndead) {
        if (Math.random() < 0.5) {
            var heal as float = damageDealt * 0.1f;
            if (heal > 10.0f) {
                heal = 10.0f;
            }
            attacker.heal(heal);
        }
    }
};
cotlifesteal2Trait.register();

val superknockpackTrait = ToolTraitBuilder.create("superknockback");
superknockpackTrait.color = Color.fromHex("7e57c2").getIntColor(); 
superknockpackTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.superknockpackTrait.name");
superknockpackTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.superknockpackTrait.desc");
superknockpackTrait.calcCrit = function(trait, tool, attacker, target) {
    if (Math.random() < 0.25) {
        return true;
    }
    return false;
};
superknockpackTrait.calcKnockBack = function(trait, tool, attacker, target, damage, originalKnockBack, newKnockBack, isCritical) {
    if (isCritical) {
        return (newKnockBack * 10.0 + 20.0) as float; 
    }
    return newKnockBack;
};
superknockpackTrait.register();

val gambleTrait = ToolTraitBuilder.create("gamble");
gambleTrait.color = Color.fromHex("ffa000").getIntColor(); 
gambleTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.gambleTrait.name");
gambleTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.gambleTrait.desc");
gambleTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var dmg = newDamage;
    var rand as double = Math.random();
    if (rand < 0.15) {
        dmg = newDamage * 2 as float; 
    } else if (rand < 0.45) {
        dmg = newDamage / 2 as float; 
    }
    return dmg;
};
gambleTrait.register();

val gamble2Trait = ToolTraitBuilder.create("gamble2");
gamble2Trait.color = Color.fromHex("ffa000").getIntColor(); 
gamble2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.gamble2Trait.name");
gamble2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.gamble2Trait.desc");
gamble2Trait.lowerTrait = ["gamble"];
gamble2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var dmg = newDamage;
    var rand as double = Math.random();
    if (rand < 0.15) {
        dmg = newDamage * 3 as float; 
    } else if (rand < 0.45) {
        dmg = newDamage / 3 as float; 
    }
    return dmg;
};
gamble2Trait.register();


val ragingTrait = ToolTraitBuilder.create("raging");
ragingTrait.color = Color.fromHex("e040fb").getIntColor(); 
ragingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ragingTrait.name");
ragingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ragingTrait.desc");
ragingTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (!isCritical) {
        return newDamage * 1.2f;
    }
    return newDamage * 0.75f;
};
ragingTrait.register();

val thunderingTrait = ToolTraitBuilder.create("lightning");
thunderingTrait.color = Color.fromHex("ffee58").getIntColor(); 
thunderingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.thunderingTrait.name");
thunderingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.thunderingTrait.desc");
thunderingTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit && target instanceof IEntityMob) {
        if (Math.random() < 0.04) {
            target.world.addWeatherEffect(target.world.createLightningBolt(target.x, target.y, target.z, false));
        }
    }
};
thunderingTrait.register();

val visionTrait = ToolTraitBuilder.create("vision");
visionTrait.color = Color.fromHex("ffeb3b").getIntColor(); 
visionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.visionTrait.name");
visionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.visionTrait.desc");
visionTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IEntityLivingBase) {
        var ownerBase as IEntityLivingBase = owner;
        if (isSelected) {
            if (ownerBase.getDimension() != 20) ownerBase.addPotionEffect(<potion:minecraft:night_vision>.makePotionEffect(330, 0, false, false));
        } 
    }
};
visionTrait.register();

val fortifiedTrait = ToolTraitBuilder.create("fortified");
fortifiedTrait.color = Color.fromHex("bdbdbd").getIntColor(); 
fortifiedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fortifiedTrait.name");
fortifiedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fortifiedTrait.desc");
fortifiedTrait.onBlock = function(trait, tool, player, event) {
    if (!isNull(player)) {
        player.addPotionEffect(<potion:minecraft:resistance>.makePotionEffect(99, 1, false, false));
    }
};
fortifiedTrait.register();

val reliableTrait = ToolTraitBuilder.create("reliable");
reliableTrait.color = Color.fromHex("78909c").getIntColor(); 
reliableTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.reliableTrait.name");
reliableTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.reliableTrait.desc");
reliableTrait.onToolDamage = function(trait, tool, unmodifiedAmount, newAmount, holder) {
    if (holder.health > (holder.maxHealth * 0.9f)) {
        if (Math.random() < 0.25) {
            return newAmount;
        } else {
            return 0;
        }
    } else {
        return newAmount * 2;
    }
};
reliableTrait.register();

val sacrificialTrait = ToolTraitBuilder.create("sacrificial");
sacrificialTrait.color = Color.fromHex("c62828").getIntColor(); 
sacrificialTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.sacrificialTrait.name");
sacrificialTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.sacrificialTrait.desc");
sacrificialTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (isCritical) {
        var sacrifice as float = attacker.maxHealth * 0.2f;
        var source as IDamageSource = crafttweaker.damage.IDamageSource.OUT_OF_WORLD();
        source.setDamageIsAbsolute();
        attacker.attackEntityFrom(source, sacrifice);
        return newDamage + sacrifice * 3 as float; 
    }
    return newDamage;
};
sacrificialTrait.register();

val halloweenTrait = ToolTraitBuilder.create("halloween");
halloweenTrait.color = Color.fromHex("fb8c00").getIntColor(); 
halloweenTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.halloweenTrait.name");
halloweenTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.halloweenTrait.desc");
halloweenTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (!isNull(attacker) && !isNull(target) && attacker instanceof IPlayer && target instanceof IEntityMob) {
        if (Math.random() < 0.01) {
            val player as IPlayer = attacker;
            player.give(<item:extrabotany:candybag>);
        }
    }
};
halloweenTrait.register();

val milkyTrait = ToolTraitBuilder.create("milky");
milkyTrait.color = Color.fromHex("ffffff").getIntColor(); 
milkyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.milkyTrait.name");
milkyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.milkyTrait.desc");
milkyTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (!isNull(owner) && owner instanceof IEntityLivingBase) {
        var ownerBase as IEntityLivingBase = owner;
        if (world.getWorldTime() as long % 12000 == 0) {
            ownerBase.clearActivePotions();
        }
    }
};
milkyTrait.register();

val giantslayerTrait = ToolTraitBuilder.create("giantslayer");
giantslayerTrait.color = Color.fromHex("ffb74d").getIntColor(); 
giantslayerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.giantslayerTrait.name");
giantslayerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.giantslayerTrait.desc");
giantslayerTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var multiplier = 0.05f * (target.health / attacker.maxHealth) as float;
    if (multiplier < 1.0f) {
        multiplier = 1.0f;
    }
    if (multiplier > 2.5f) { 
        multiplier = 2.5f;
    }
    return newDamage * multiplier as float;
};
giantslayerTrait.register();

val crystalTrait = ToolTraitBuilder.create("crystal_force");
crystalTrait.color = Color.fromHex("18ffff").getIntColor(); 
crystalTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.crystalTrait.name");
crystalTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.crystalTrait.desc");
crystalTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (tool.maxDamage != 0) {
        var dmg as float = 0.0f + tool.damage as float;
        var maxDmg as float = 0.0f + tool.maxDamage as float;
        var durabilityPercent as float = 1.0f - (dmg as float / maxDmg as float) as float;
        var multiplier as float = 0.8f + (durabilityPercent as float * 0.5f) as float;
        return newDamage as float * multiplier as float;
    }
    return newDamage;
};
crystalTrait.register();

val spartanTrait = ToolTraitBuilder.create("spartan");
spartanTrait.color = Color.fromHex("e53935").getIntColor(); 
spartanTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.spartanTrait.name");
spartanTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.spartanTrait.desc");
spartanTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if ((attacker.health as float / attacker.maxHealth as float) as float < 0.33f) {
        var multiplier as float = 1.5f + (1.0f - (attacker.health as float / (attacker.maxHealth as float * 0.33) as float)) * 1.0f;
        return newDamage as float * multiplier as float;
    }
    return newDamage;
};
spartanTrait.register();

val knowledgefulTrait = ToolTraitBuilder.create("knowledgeful");
knowledgefulTrait.color = Color.fromHex("76ff03").getIntColor(); 
knowledgefulTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.knowledgefulTrait.name");
knowledgefulTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.knowledgefulTrait.desc");
knowledgefulTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        var xpLevel = player.xp;
        if (xpLevel > 1000) {
            xpLevel = 1000;
        }
        return newDamage as float * (1.0f + xpLevel as float * 0.0008f) as float;
    }
    return newDamage;
};
knowledgefulTrait.register();

val matterTrait1 = ToolTraitBuilder.create("matter_condensing1");
matterTrait1.color = Color.fromHex("691b9a").getIntColor(); 
matterTrait1.localizedName = game.localize("greedycraft.tconstruct.tool_trait.matterTrait1.name");
matterTrait1.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.matterTrait1.desc");
matterTrait1.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        val player as IPlayer = attacker;
        player.personalEMC = (player.personalEMC as long + (Math.floor(damageDealt * 0.1) as long)) as long;
    }
};
matterTrait1.register();

val matterTrait2 = ToolTraitBuilder.create("matter_condensing2");
matterTrait2.color = Color.fromHex("691b9a").getIntColor(); 
matterTrait2.localizedName = game.localize("greedycraft.tconstruct.tool_trait.matterTrait2.name");
matterTrait2.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.matterTrait2.desc");
matterTrait2.lowerTrait = ["matter_condensing1"];
matterTrait2.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        val player as IPlayer = attacker;
        player.personalEMC = (player.personalEMC as long + (Math.floor(damageDealt * 0.25) as long)) as long;
    }
};
matterTrait2.register();

val perfectionist = ToolTraitBuilder.create("perfectionist");
perfectionist.color = Color.fromHex("4caf50").getIntColor(); 
perfectionist.localizedName = game.localize("greedycraft.tconstruct.tool_trait.perfectionist.name");
perfectionist.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.perfectionist.desc");
perfectionist.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    return (Math.round(newDamage as float / 10 as float) as float * 10 as float) as float;
};
perfectionist.register();

val tidal_force = ToolTraitBuilder.create("tidal_force");
tidal_force.color = Color.fromHex("64ffda").getIntColor(); 
tidal_force.localizedName = game.localize("greedycraft.tconstruct.tool_trait.tidal_force.name");
tidal_force.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.tidal_force.desc");
tidal_force.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IEntityLivingBase) {
        var ownerBase as IEntityLivingBase = owner;
        if (isSelected) {
            ownerBase.addPotionEffect(<potion:minecraft:water_breathing>.makePotionEffect(50, 0, false, false));
        }
    }
};
tidal_force.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.isInWater || (attacker.wet)) {
        return newDamage * 1.33;
    } else {
        return newDamage;
    }
};
tidal_force.register();

val holdGroundTrait = ToolTraitBuilder.create("hold_ground");
holdGroundTrait.color = Color.fromHex("f44336").getIntColor(); 
holdGroundTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.holdGroundTrait.name");
holdGroundTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.holdGroundTrait.desc");
holdGroundTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.isSneaking) {
        return newDamage * 1.25;
    } else {
        return newDamage;
    }
};
holdGroundTrait.onBlock = function(trait, tool, player, event) {
    if (!isNull(player) && player.isSneaking) {
        player.addPotionEffect(<potion:minecraft:strength>.makePotionEffect(125, 1, false, false));
    }
};
holdGroundTrait.register();

val motionTrait = ToolTraitBuilder.create("motion");
motionTrait.color = Color.fromHex("ffee58").getIntColor(); 
motionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.motionTrait.name");
motionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.motionTrait.desc");
motionTrait.onPlayerHurt = function(trait, tool, player, attacker, event) {
    if (!isNull(player) && player.isSprinting) {
        event.amount = event.amount * 1.5f;
    }
};
motionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.isSprinting) {
        return newDamage * 1.33;
    } else {
        return newDamage;
    }
};
motionTrait.calcKnockBack = function(trait, tool, attacker, target, damage, originalKnockBack, newKnockBack, isCritical) {
    if (attacker.isSprinting) {
        return (newKnockBack * 2.5) as float; 
    }
    return newKnockBack;
};
motionTrait.register();

val executionerTrait = ToolTraitBuilder.create("executioner");
executionerTrait.color = Color.fromHex("e53935").getIntColor(); 
executionerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.executionerTrait.name");
executionerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.executionerTrait.desc");
executionerTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (isNull(target) || isNull(target.definition) || !(target instanceof IEntityLivingBase) || !(attacker instanceof IPlayer) || damage < 0.1 || (target.definition.id == "witherstormmod:command_block")) {
        return;
    }
    val player as IPlayer = attacker;
    var threshold as float = 0.2f;
    if (target.isBoss) {
        threshold = 0.1f;
    }
    if (!player.world.remote) {
        if ((target.health as float / target.maxHealth as float) as float < threshold) {
            var source as IDamageSource = IDamageSource.createPlayerDamage(player);
            source.setDamageIsAbsolute();
            target.health = 1.0f;
            target.world.catenation().sleep(1).then(function(world as IWorld, context) {target.attackEntityFrom(source, 100.0f);}).start();
        }
    }
};
executionerTrait.register();

val penetrationTrait = ToolTraitBuilder.create("penetration");
penetrationTrait.color = Color.fromHex("2979ff").getIntColor(); 
penetrationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.penetrationTrait.name");
penetrationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.penetrationTrait.desc");
penetrationTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (target.totalArmorValue > 0) {
        var multiplier as float = (target.totalArmorValue as float * 0.02f) as float;
        if (multiplier > 1.0f) {
            multiplier = 1.0f;
        }
        return (newDamage * (1.0f + multiplier) as float) as float;
    } else {
        return newDamage;
    }
};
penetrationTrait.register();

val thronyTrait = ToolTraitBuilder.create("throny");
thronyTrait.color = Color.fromHex("4caf50").getIntColor(); 
thronyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.thronyTrait.name");
thronyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.thronyTrait.desc");
thronyTrait.onBlock = function(trait, tool, player, event) {
    if (!isNull(player)) {
        var source as IDamageSource = event.damageSource;
        if (!isNull(source.getTrueSource()) && source.getTrueSource() instanceof IEntityLivingBase) {
            var attacker as IEntityLivingBase = source.getTrueSource();
            var source as IDamageSource = IDamageSource.createThornsDamage(player);
            var dmg as float = player.maxHealth * 0.2;
            attacker.attackEntityFrom(source, dmg);
        }
    }
};
thronyTrait.register();

val nightBaneTrait = ToolTraitBuilder.create("bane_of_night");
nightBaneTrait.color = Color.fromHex("fff176").getIntColor(); 
nightBaneTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.nightBaneTrait.name");
nightBaneTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.nightBaneTrait.desc");
nightBaneTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var lightLevel as int = attacker.world.getBlockLight(attacker.position3f as IBlockPos);
    lightLevel -= 7;
    if (lightLevel < 0) {
        lightLevel = 0;
    }
    return newDamage * (1.0f + 0.025f * lightLevel) as float;
};
nightBaneTrait.register();

val bloodlustTrait = ToolTraitBuilder.create("bloodlust");
bloodlustTrait.color = Color.fromHex("f44336").getIntColor(); 
bloodlustTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.bloodlustTrait.name");
bloodlustTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.bloodlustTrait.desc");
bloodlustTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var ratio as float = target.health as float / target.maxHealth as float;
    return newDamage * (1.0f + (1.0f - ratio) * 0.5f) as float;
};
bloodlustTrait.register();

val assassinTrait = ToolTraitBuilder.create("assassin");
assassinTrait.color = Color.fromHex("fff176").getIntColor(); 
assassinTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.assassinTrait.name");
assassinTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.assassinTrait.desc");
assassinTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val enemyLooking = target.lookingDirection;
    val playerLooking = attacker.lookingDirection;
    if(!isNull(enemyLooking) && !(isNull(playerLooking))) {
        if(enemyLooking.dotProduct(playerLooking) > 0.0) {
            return newDamage * 1.4f;
        }
    }
    return newDamage;
};
assassinTrait.register();


val madnessTrait = ToolTraitBuilder.create("madness");
madnessTrait.color = Color.fromHex("2979ff").getIntColor(); 
madnessTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.madnessTrait.name");
madnessTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.madnessTrait.desc");
madnessTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (!(owner instanceof IPlayer)) {
        return;
    }
    val player as IPlayer = owner;
    if(isSelected) {
        if(Math.random() < 1.0 / 900.0) {
            player.warpTemporary += 1;
        }
        if(Math.random() < 1.0 / 2400.0) {
            player.warpNormal += 1;
        }
    }
};
madnessTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    
    if (isNull(target) || !(attacker instanceof IPlayer)) {
        return newDamage;
    }
    val player as IPlayer = attacker;
    val warpTotal = player.warpNormal + player.warpTemporary + player.warpPermanent;
    val dmgBoost = Math.sqrt(warpTotal as double) / 40.0;
    return newDamage * (1.0f + dmgBoost as float);
};
madnessTrait.register();

val madness2Trait = ToolTraitBuilder.create("madness2");
madness2Trait.color = Color.fromHex("2979ff").getIntColor(); 
madness2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.madness2Trait.name");
madness2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.madnessTrait.desc");
madness2Trait.lowerTrait = ["madness"];
madness2Trait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (!(owner instanceof IPlayer)) {
        return;
    }
    val player as IPlayer = owner;
    if(isSelected) {
        if(Math.random() < 1.0 / 600.0) {
            player.warpTemporary += 1;
        }
        if(Math.random() < 1.0 / 1800.0) {
            player.warpNormal += 1;
        }
    }
};
madness2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    
    if (isNull(target) || !(attacker instanceof IPlayer)) {
        return newDamage;
    }
    val player as IPlayer = attacker;
    val warpTotal = player.warpNormal + player.warpTemporary + player.warpPermanent;
    val dmgBoost = Math.sqrt(warpTotal as double) / 25.0;
    return newDamage * (1.0f + dmgBoost as float);
};
madness2Trait.register();

val plasmafusionTrait = ToolTraitBuilder.create("plasmafusion");
plasmafusionTrait.color = Color.fromHex("ffffff").getIntColor(); 
plasmafusionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.plasmafusionTrait.name");
plasmafusionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.plasmafusionTrait.desc");
plasmafusionTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        if (Math.random() < 0.1) {
            mods.contenttweaker.Commands.call("give @p gct_additions:tinyplasmariumdust 1 0", player, player.world, false, true);
        }
    }   
};
plasmafusionTrait.register();

val abysscallingTrait = ToolTraitBuilder.create("abysscalling");
abysscallingTrait.color = Color.fromHex("ffffff").getIntColor(); 
abysscallingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.abysscallingTrait.name");
abysscallingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.abysscallingTrait.desc");
abysscallingTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 56 && player.getDimension() > 49) {
        return newDamage * 1.5f;
    }
    return newDamage;
};
abysscallingTrait.register();

val abysscalling2Trait = ToolTraitBuilder.create("abysscalling2");
abysscalling2Trait.color = Color.fromHex("ffffff").getIntColor(); 
abysscalling2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.abysscalling2Trait.name");
abysscalling2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.abysscallingTrait.desc");
abysscalling2Trait.lowerTrait = ["abyssalcalling"];
abysscalling2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 56 && player.getDimension() > 49) {
        return newDamage * 2.0f;
    }
    return newDamage;
};
abysscalling2Trait.register();

function applyElementfriendlyEffects(player as IPlayer, chance as double) as void {
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:strength>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:speed>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:haste>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:regeneration>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:jump_boost>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:potioncore:diamond_skin>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:absorption>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:resistance>.makePotionEffect(100, 2, false, false));
    }
    if (Math.random() <= chance) {
        player.addPotionEffect(<potion:minecraft:instant_health>.makePotionEffect(1, 4, false, false));
    }
}

val elementfriendlyTrait = ToolTraitBuilder.create("elementfriendly");
elementfriendlyTrait.color = Color.fromHex("ffffff").getIntColor(); 
elementfriendlyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.elementfriendlyTrait.name");
elementfriendlyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.elementfriendlyTrait.desc");
elementfriendlyTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    applyElementfriendlyEffects(player, 0.005d);
    return newDamage;
};
elementfriendlyTrait.register();

val elementfriendly2Trait = ToolTraitBuilder.create("elementfriendly2");
elementfriendly2Trait.color = Color.fromHex("ffffff").getIntColor();
elementfriendly2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.elementfriendlyTrait2.name");
elementfriendly2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.elementfriendlyTrait.desc");
elementfriendly2Trait.lowerTrait = ["elementfriendly"];
elementfriendly2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    applyElementfriendlyEffects(player, 0.015d);
    return newDamage;
};
elementfriendly2Trait.register();

val dnaengineeringTrait = ToolTraitBuilder.create("dnaengineering");
dnaengineeringTrait.color = Color.fromHex("ffffff").getIntColor();
dnaengineeringTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.dnaengineeringTrait.name");
dnaengineeringTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.dnaengineeringTrait.desc");
dnaengineeringTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical)  {
    var amp as float = 1.0f;
    if (target.isPotionActive(<potion:minecraft:speed>)) {
        amp = amp + 0.2f;
    }
    if (target.isPotionActive(<potion:minecraft:strength>)) {
        amp = amp + 0.2f;
    }
    if (target.isPotionActive(<potion:minecraft:regeneration>)) {
        amp = amp + 0.3f;
    }
    if (target.isPotionActive(<potion:minecraft:resistance>)) {
        amp = amp + 0.3f;
    }
    return newDamage * amp;
};
dnaengineeringTrait.register();

val starskyTrait = ToolTraitBuilder.create("starsky");
starskyTrait.color = Color.fromHex("ffffff").getIntColor();
starskyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.starskyTrait.name");
starskyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.starskyTrait.desc");
starskyTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical)  {
    var y as double = attacker.getY();
    if (y <= 300) {
        return newDamage * (1 + y / 200);
    } else {
        return newDamage * 2.5f;
    }
};
starskyTrait.register();

val disappearingTrait = ToolTraitBuilder.create("disappearing");
disappearingTrait.color = Color.fromHex("ffffff").getIntColor();
disappearingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.disappearingTrait.name");
disappearingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.disappearingTrait.desc");
disappearingTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IEntityLivingBase) {
        var ownerBase as IEntityLivingBase = owner;
        if (isSelected) {
            ownerBase.addPotionEffect(<potion:minecraft:invisibility>.makePotionEffect(20, 0, false, false));
        } 
    }
};
disappearingTrait.register();

val twilighthand1Trait = ToolTraitBuilder.create("twilight_hand1");
twilighthand1Trait.color = Color.fromHex("ffffff").getIntColor();
twilighthand1Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait1.name");
twilighthand1Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait.desc");
twilighthand1Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.getDimension() == 420||attacker.getDimension() == 421||attacker.getDimension() == 422||attacker.getDimension() == 423||attacker.getDimension() == 424) {
        return newDamage * 1.2f;
    }
    return newDamage;
};
twilighthand1Trait.register();

val twilighthand2Trait = ToolTraitBuilder.create("twilight_hand2");
twilighthand2Trait.color = Color.fromHex("ffffff").getIntColor();
twilighthand2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait2.name");
twilighthand2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait.desc");
twilighthand2Trait.lowerTrait = ["twilight_hand1"];
twilighthand2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.getDimension() == 420||attacker.getDimension() == 421||attacker.getDimension() == 422||attacker.getDimension() == 423||attacker.getDimension() == 424) {
        return newDamage * 1.4f;
    }
    return newDamage;
};
twilighthand2Trait.register();

val twilighthand3Trait = ToolTraitBuilder.create("twilight_hand3");
twilighthand3Trait.color = Color.fromHex("ffffff").getIntColor();
twilighthand3Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait3.name");
twilighthand3Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait.desc");
twilighthand3Trait.lowerTrait = ["twilight_hand1", "twilighthand2"];
twilighthand3Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.getDimension() == 420||attacker.getDimension() == 421||attacker.getDimension() == 422||attacker.getDimension() == 423||attacker.getDimension() == 424) {
        return newDamage * 1.6f;
    }
    return newDamage;
};
twilighthand3Trait.register();

val twilighthand4Trait = ToolTraitBuilder.create("twilight_hand4");
twilighthand4Trait.color = Color.fromHex("ffffff").getIntColor();
twilighthand4Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait4.name");
twilighthand4Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait.desc");
twilighthand4Trait.lowerTrait = ["twilight_hand1", "twilight_hand2", "twilight_hand3"];
twilighthand4Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.getDimension() == 420||attacker.getDimension() == 421||attacker.getDimension() == 422||attacker.getDimension() == 423||attacker.getDimension() == 424) {
        return newDamage * 1.8f;
    }
    return newDamage;
};
twilighthand4Trait.register();

val twilighthand5Trait = ToolTraitBuilder.create("twilight_hand5");
twilighthand5Trait.color = Color.fromHex("ffffff").getIntColor();
twilighthand5Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait5.name");
twilighthand5Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.twilighthandTrait.desc");
twilighthand5Trait.lowerTrait = ["twilight_hand1", "twilight_hand2", "twilight_hand3", "twilight_hand4"];
twilighthand5Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.getDimension() == 420||attacker.getDimension() == 421||attacker.getDimension() == 422||attacker.getDimension() == 423||attacker.getDimension() == 424) {
        return newDamage * 2.0f;
    }
    return newDamage;
};
twilighthand5Trait.register();

val worldendTrait = ToolTraitBuilder.create("world_end");
worldendTrait.color = Color.fromHex("ffffff").getIntColor();
worldendTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.worldendTrait.name");
worldendTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.worldendTrait.desc");
worldendTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    target.addPotionEffect(<potion:gct_additions:anti_anyposion>.makePotionEffect(20, 0, false, false));
    return newDamage;
};
worldendTrait.register();

val nightmareTrait = ToolTraitBuilder.create("nightmare");
nightmareTrait.color = Color.fromHex("ffffff").getIntColor();
nightmareTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.nightmareTrait.name");
nightmareTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.nightmareTrait.desc");
nightmareTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.getDimension() == 427) {
        return newDamage + (target.maxHealth * 0.03f);
    }
    return newDamage;
};
nightmareTrait.register();

val strongmoonTrait = ToolTraitBuilder.create("strong_moon");
strongmoonTrait.color = Color.fromHex("ffffff").getIntColor(); 
strongmoonTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.strongmoonTrait.name");
strongmoonTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.strongmoonTrait.desc");
strongmoonTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical){
        val player as IPlayer = attacker;
        if(player.world.isDayTime()==false){
                return newDamage * 2;
        }
                return newDamage / 2;
};
strongmoonTrait.register();

val aurorapowerTrait = ToolTraitBuilder.create("aurora_power");
aurorapowerTrait.color = Color.fromHex("ffffff").getIntColor(); 
aurorapowerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.aurorapowerTrait.name");
aurorapowerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.aurorapowerTrait.desc");
aurorapowerTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical){
        var nowMoonPhase as int = attacker.world.getMoonPhase();
        if (attacker.getDimension() == 645){
                return newDamage * 2;
        }else if (nowMoonPhase >= 3 & !attacker.world.isDayTime()){
                return newDamage *(nowMoonPhase /2);
        }
        return newDamage;

};
aurorapowerTrait.register();

val foglightTrait = ToolTraitBuilder.create("fog_light");
foglightTrait.color = Color.fromHex("ffffff").getIntColor();
foglightTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.foglightTrait.name");
foglightTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.foglightTrait.desc");
foglightTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected){
    if (owner instanceof IEntityLivingBase) {
        val player as IPlayer = owner;
        if (isSelected) {
            if (player.getY() < 60){
                player.addPotionEffect(<potion:minecraft:haste>.makePotionEffect(99, 2, false, false));
            }
        }
    }
};
foglightTrait.register();

val soul_absorbTrait = ToolTraitBuilder.create("soul_absorb");
soul_absorbTrait.color = Color.fromHex("76ff03").getIntColor(); 
soul_absorbTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_absorbTrait.name");
soul_absorbTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_absorbTrait.desc");
soul_absorbTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
        val player as IPlayer = attacker;
          if(!player.world.remote && Math.random() < 0.5 && player.xp >= 30){
            player.xp -= 1;
            return newDamage * 2.5f;
          }
    return newDamage;
};
soul_absorbTrait.register();

val time_turnTrait = ToolTraitBuilder.create("time_turn");
time_turnTrait.color = Color.fromHex("76ff03").getIntColor(); 
time_turnTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.time_turnTrait.name");
time_turnTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.time_turnTrait.desc");
time_turnTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
        val player as IPlayer = attacker;
        if(Math.random()< 0.02){
            mods.contenttweaker.Commands.call("time add 12000",player,player.world,false,true);
        }
    return newDamage;
};
time_turnTrait.register();

val ignitingTrait = ToolTraitBuilder.create("igniting");
ignitingTrait.color = Color.fromHex("76ff03").getIntColor(); 
ignitingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ignitingTrait.name");
ignitingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ignitingTrait.desc");
ignitingTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
        var entity as IEntityLivingBase = target;
        if(entity.isBurning){
            entity.setFire(15);
            return newDamage * 1.2f;
        }
    return newDamage;
};
ignitingTrait.register();

val freezedTrait = ToolTraitBuilder.create("freezed");
freezedTrait.color = Color.fromHex("76ff03").getIntColor(); 
freezedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.freezedTrait.name");
freezedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.freezedTrait.desc");
freezedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
        entity.addPotionEffect(<potion:minecraft:slowness>.makePotionEffect(60, 3, false, false));
    return newDamage;
};
freezedTrait.register();

val demon_hunterTrait = ToolTraitBuilder.create("demon_hunter");
demon_hunterTrait.color = Color.fromHex("76ff03").getIntColor(); 
demon_hunterTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.demon_hunterTrait.name");
demon_hunterTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.demon_hunterTrait.desc");
demon_hunterTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
        val player as IEntityLivingBase=target;
        if(player.isBoss){
            player.addPotionEffect(<potion:minecraft:slowness>.makePotionEffect(60, 2, false, false));
            return newDamage *1.5;
        }
    return newDamage;
};
demon_hunterTrait.register();

val self_poisonTrait = ToolTraitBuilder.create("self_poison");
self_poisonTrait.color = Color.fromHex("76ff03").getIntColor(); 
self_poisonTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.self_poisonTrait.name");
self_poisonTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.self_poisonTrait.desc");
self_poisonTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
    val player as IPlayer = attacker;
    if(Math.random() < 0.1){
        entity.addPotionEffect(<potion:minecraft:wither>.makePotionEffect(200, 1, false, false));
    }
    if(Math.random() < 0.04){
        player.addPotionEffect(<potion:minecraft:wither>.makePotionEffect(100, 1, false, false));
    }
    return newDamage;
};
self_poisonTrait.register();

val babTrait = ToolTraitBuilder.create("battle_and_braver");
babTrait.color = Color.fromHex("ffffff").getIntColor(); 
babTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.battle_and_braverTrait.name");
babTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.battle_and_braverTrait.desc");
babTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        var level = 1.0 as double;
        if (player.isPotionActive(<potion:minecraft:strength>)) {
            level += (player.getActivePotionEffect(<potion:minecraft:strength>).amplifier) + 1;
        }
        if (Math.random() < (1.0 / level)) {
            player.addPotionEffect(<potion:minecraft:strength>.makePotionEffect(60, level - 1, false, false));
        }
    }
};
babTrait.register();

val alkalinityTrait = ToolTraitBuilder.create("alkalinity");
alkalinityTrait.color = Color.fromHex("ffffff").getIntColor(); 
alkalinityTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.alkalinityTrait.name");
alkalinityTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.alkalinityTrait.desc");
alkalinityTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (Math.random() < 0.2) {
        target.addPotionEffect(<potion:contenttweaker:alkalinity>.makePotionEffect(200, 0, false, false));
    }
};
alkalinityTrait.register();

val acidityTrait = ToolTraitBuilder.create("acidity");
acidityTrait.color = Color.fromHex("ffffff").getIntColor(); 
acidityTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.acidityTrait.name");
acidityTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.acidityTrait.desc");
acidityTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (Math.random() < 0.2) {
        target.addPotionEffect(<potion:contenttweaker:acidity>.makePotionEffect(200, 0, false, false));
    }
};
acidityTrait.register();

val packlightTrait = ToolTraitBuilder.create("pack_light");
packlightTrait.color = Color.fromHex("ffffff").getIntColor(); 
packlightTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.packlightTrait.name");
packlightTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.packlightTrait.desc");
packlightTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        if (player.totalArmorValue <= 20) {
            return newDamage * 1.8f;
        }
        if (player.totalArmorValue >= 180) {
            return newDamage * 0.2f;
        }
        return newDamage * (1.0f + ((100.0f - player.totalArmorValue) / 100.0f));
    }
    return newDamage;
};
packlightTrait.register();

val luxuryTrait = ToolTraitBuilder.create("luxury");
luxuryTrait.color = Color.fromHex("ffffff").getIntColor(); 
luxuryTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.luxuryTrait.name");
luxuryTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.luxuryTrait.desc");
luxuryTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        if (Math.random() < 0.03) {
            mods.contenttweaker.Commands.call("give @p minecraft:gold_ingot 1 0", player, player.world, false, true);
        }
    }
};
luxuryTrait.onBlockHarvestDrops = function(trait, tool, event) {
    val player as IPlayer = event.player;
    if (Math.random() < 0.001) {
        event.addItem(<item:minecraft:gold_ingot>);
    }
};
luxuryTrait.register();

val spsTrait = ToolTraitBuilder.create("superposition_state");
spsTrait.color = Color.fromHex("ffffff").getIntColor(); 
spsTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.superposition_stateTrait.name");
spsTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.superposition_stateTrait.desc");
spsTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        if (player.isPotionActive(<potion:contenttweaker:superposition>)) {
            if (player.getActivePotionEffect(<potion:contenttweaker:superposition>).amplifier <= 3) {
                var level = player.getActivePotionEffect(<potion:contenttweaker:superposition>).amplifier;
                player.addPotionEffect(<potion:contenttweaker:superposition>.makePotionEffect(40, level + 1, false, false));
                return newDamage * (0.7f + 0.2f * level);
            } else if (player.getActivePotionEffect(<potion:contenttweaker:superposition>).amplifier >= 4) {
                player.addPotionEffect(<potion:contenttweaker:superposition>.makePotionEffect(40, 4, false, false));
                return newDamage * 1.5f;
            }
            return newDamage;
        } else {
            player.addPotionEffect(<potion:contenttweaker:superposition>.makePotionEffect(40, 0, false, false));
            return newDamage * 0.5f;
        }
        return newDamage;
    }
    return newDamage;
};
spsTrait.register();

val strong_shockTrait = ToolTraitBuilder.create("strong_shock");
strong_shockTrait.color = Color.fromHex("ffffff").getIntColor(); 
strong_shockTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.strong_shockTrait.name");
strong_shockTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.strong_shockTrait.desc");
strong_shockTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected){
    if (owner instanceof IEntityLivingBase) {
        val player as IPlayer = owner;
        if (isSelected) {
            if (!(player.isPotionActive(<potion:contenttweaker:shock>))) {
                if (Math.random() < 0.003) {
                    player.addPotionEffect(<potion:contenttweaker:shock>.makePotionEffect(200, 0, false, false));
                }
            } else {
                player.addPotionEffect(<potion:contenttweaker:shock>.makePotionEffect(200, 0, false, false));
            }
        }
    }
};
strong_shockTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        if (player.isPotionActive(<potion:contenttweaker:shock>)) {
            player.removePotionEffect(<potion:contenttweaker:shock>);
            return newDamage * 2.75f;
        }
        return newDamage;
    }
    return newDamage;
};
strong_shockTrait.onBlockHarvestDrops = function(trait, tool, event) {
    val player as IPlayer = event.player;
    if (player.isPotionActive(<potion:contenttweaker:shock>)) {
        player.removePotionEffect(<potion:contenttweaker:shock>);
        player.addPotionEffect(<potion:minecraft:haste>.makePotionEffect(100, 4, false, false));
    }
};
strong_shockTrait.register();

val lighting2Trait = ToolTraitBuilder.create("lighting2");
lighting2Trait.color = Color.fromHex("ffffff").getIntColor();
lighting2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait2.name");
lighting2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(2 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting2Trait.register();

val lighting3Trait = ToolTraitBuilder.create("lighting3");
lighting3Trait.color = Color.fromHex("ffffff").getIntColor();
lighting3Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait3.name");
lighting3Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting3Trait.lowerTrait = ["lighting2"];
lighting3Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(3 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting3Trait.register();

val lighting4Trait = ToolTraitBuilder.create("lighting4");
lighting4Trait.color = Color.fromHex("ffffff").getIntColor();
lighting4Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait4.name");
lighting4Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting4Trait.lowerTrait = ["lighting2", "lighting3"];
lighting4Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(4 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting4Trait.register();

val lighting5Trait = ToolTraitBuilder.create("lighting5");
lighting5Trait.color = Color.fromHex("ffffff").getIntColor();
lighting5Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait5.name");
lighting5Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting5Trait.lowerTrait = ["lighting2", "lighting3", "lighting4"];
lighting5Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(5 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting5Trait.register();

val lighting6Trait = ToolTraitBuilder.create("lighting6");
lighting6Trait.color = Color.fromHex("ffffff").getIntColor();
lighting6Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait6.name");
lighting6Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting6Trait.lowerTrait = ["lighting2", "lighting3", "lighting4", "lighting5"];
lighting6Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(6 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting6Trait.register();

val lighting7Trait = ToolTraitBuilder.create("lighting7");
lighting7Trait.color = Color.fromHex("ffffff").getIntColor();
lighting7Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait7.name");
lighting7Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting7Trait.lowerTrait = ["lighting2", "lighting3", "lighting4", "lighting5", "lighting6"];
lighting7Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(7 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting7Trait.register();

val lighting8Trait = ToolTraitBuilder.create("lighting8");
lighting8Trait.color = Color.fromHex("ffffff").getIntColor();
lighting8Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait8.name");
lighting8Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting8Trait.lowerTrait = ["lighting2", "lighting3", "lighting4", "lighting5", "lighting6", "lighting7"];
lighting8Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(8 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting8Trait.register();

val lighting9Trait = ToolTraitBuilder.create("lighting9");
lighting9Trait.color = Color.fromHex("ffffff").getIntColor();
lighting9Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait9.name");
lighting9Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting9Trait.lowerTrait = ["lighting2", "lighting3", "lighting4", "lighting5", "lighting6", "lighting7", "lighting8"];
lighting9Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(9 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting9Trait.register();

val lighting10Trait = ToolTraitBuilder.create("lighting10");
lighting10Trait.color = Color.fromHex("ffffff").getIntColor();
lighting10Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait10.name");
lighting10Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lightingTrait.desc");
lighting10Trait.lowerTrait = ["lighting2", "lighting3", "lighting4", "lighting5", "lighting6", "lighting7", "lighting8", "lighting9"];
lighting10Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if (player.getDimension() < 830 && player.getDimension() > 819) {
        var amp = (1 + 2 * (Math.log(10 as double) / Math.log(10 as double))) as float;
        return newDamage * amp;
    }
    return newDamage;
};
lighting10Trait.register();

val active_sourceTrait = ToolTraitBuilder.create("active_source");
active_sourceTrait.color = Color.fromHex("ffffff").getIntColor(); 
active_sourceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.name");
active_sourceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.desc");
active_sourceTrait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        var slowdown as float = 1.0f;
        if (TicTool.hasTrait(tool, "slowdown")) {
            slowdown = 0.5f;
        }
        player.addRadiation(0.00000012d * 1 * slowdown as double, true);
    }
};
active_sourceTrait.register();
val active_source2Trait = ToolTraitBuilder.create("active_source2");
active_source2Trait.color = Color.fromHex("ffffff").getIntColor(); 
active_source2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.active_source2Trait.name");
active_source2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.desc");
active_source2Trait.lowerTrait = ["active_source"];
active_source2Trait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        var slowdown as float = 1.0f;
        if (TicTool.hasTrait(tool, "slowdown")) {
            slowdown = 0.5f;
        }
        player.addRadiation(0.00000012d * 20 * slowdown as double, true);
    }
};
active_source2Trait.register();
val active_source3Trait = ToolTraitBuilder.create("active_source3");
active_source3Trait.color = Color.fromHex("ffffff").getIntColor(); 
active_source3Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.active_source3Trait.name");
active_source3Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.desc");
active_source3Trait.lowerTrait = ["active_source", "active_source2"];
active_source3Trait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        var slowdown as float = 1.0f;
        if (TicTool.hasTrait(tool, "slowdown")) {
            slowdown = 0.5f;
        }
        player.addRadiation(0.00000012d * 400 * slowdown as double, true);
    }
};
active_source3Trait.register();
val active_source4Trait = ToolTraitBuilder.create("active_source4");
active_source4Trait.color = Color.fromHex("ffffff").getIntColor(); 
active_source4Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.active_source4Trait.name");
active_source4Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.desc");
active_source4Trait.lowerTrait = ["active_source", "active_source2", "active_source3"];
active_source4Trait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        var slowdown as float = 1.0f;
        if (TicTool.hasTrait(tool, "slowdown")) {
            slowdown = 0.5f;
        }
        player.addRadiation(0.00000012d * 8000 * slowdown as double, true);
    }
};
active_source4Trait.register();
val active_source5Trait = ToolTraitBuilder.create("active_source5");
active_source5Trait.color = Color.fromHex("ffffff").getIntColor(); 
active_source5Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.active_source5Trait.name");
active_source5Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.desc");
active_source5Trait.lowerTrait = ["active_source", "active_source2", "active_source3", "active_source4"];
active_source5Trait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        var slowdown as float = 1.0f;
        if (TicTool.hasTrait(tool, "slowdown")) {
            slowdown = 0.5f;
        }
        player.addRadiation(0.00000012d * 160000 * slowdown as double, true);
    }
};
active_source5Trait.register();
val active_source6Trait = ToolTraitBuilder.create("active_source6");
active_source6Trait.color = Color.fromHex("ffffff").getIntColor(); 
active_source6Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.active_source6Trait.name");
active_source6Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.active_sourceTrait.desc");
active_source5Trait.lowerTrait = ["active_source", "active_source2", "active_source3", "active_source4", "active_source5"];
active_source6Trait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        var slowdown as float = 1.0f;
        if (TicTool.hasTrait(tool, "slowdown")) {
            slowdown = 0.5f;
        }
        player.addRadiation(0.00000012d * 3200000 * slowdown as double, true);
    }
};
active_source6Trait.register();

val moronismTrait = ToolTraitBuilder.create("moronism");
moronismTrait.color = Color.fromHex("ffffff").getIntColor(); 
moronismTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.moronismTrait.name");
moronismTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.moronismTrait.desc");
moronismTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        if (Math.random() < 0.2) {
            target.addPotionEffect(<potion:gct_additions:abyssplague>.makePotionEffect(40, 0, false, false));
            target.addPotionEffect(<potion:potioncore:spin>.makePotionEffect(80, 0, false, false));
        }
        if (Math.random() < 0.05) {
            player.addPotionEffect(<potion:gct_additions:abyssplague>.makePotionEffect(40, 0, false, false));
        }
    }
};
moronismTrait.register();

val thousandfaceTrait = ToolTraitBuilder.create("thousand_face");
thousandfaceTrait.color = Color.fromHex("ffffff").getIntColor(); 
thousandfaceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.thousandfaceTrait.name");
thousandfaceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.thousandfaceTrait.desc");
thousandfaceTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        return newDamage * (Math.random() + 0.5f);
    }
    return newDamage;
};
thousandfaceTrait.register();

val timeattackTrait = ToolTraitBuilder.create("time_attack");
timeattackTrait.color = Color.fromHex("ffffff").getIntColor(); 
timeattackTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.timeattackTrait.name");
timeattackTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.timeattackTrait.desc");
timeattackTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var mtp = (attacker.world.getWorldTime() % 240000) / 133333.0d;
        return newDamage * mtp;
    }
    return newDamage;
};
timeattackTrait.register();

val shubTrait = ToolTraitBuilder.create("shub");
shubTrait.color = Color.fromHex("ffffff").getIntColor(); 
shubTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.shubTrait.name");
shubTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.shubTrait.desc");
shubTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        if (!(target instanceof IPlayer)) {
            if (Math.random() < 0.2) {
                if (target.health <= (target.maxHealth * 0.2f)) {
                    if (target.isBoss == false) {
                        target.setDead();
                        val player as IPlayer = attacker;
                        mods.contenttweaker.Commands.call("give @p minecraft:wool 2 15", player, player.world, false, true);
                    }
                }
            }
        }
    }
};
shubTrait.register();

val IAmetalTrait = ToolTraitBuilder.create("ia_metals");
IAmetalTrait.color = Color.fromHex("ffffff").getIntColor(); 
IAmetalTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.IAmetalTrait.name");
IAmetalTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.IAmetalTrait.desc");
IAmetalTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (target.isInWater) {
            if (attacker.isInWater) {
                return newDamage * 0.8f;
            } else {
                return newDamage * 1.3f;
            }
            return newDamage;
        }
        return newDamage;
    }
    return newDamage;
};
IAmetalTrait.register();

val IAmetal2Trait = ToolTraitBuilder.create("ia_metals2");
IAmetal2Trait.color = Color.fromHex("ffffff").getIntColor(); 
IAmetal2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.IAmetalTrait2.name");
IAmetal2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.IAmetalTrait.desc");
IAmetal2Trait.lowerTrait = ["ia_metals"];
IAmetal2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (target.isInWater) {
            if (attacker.isInWater) {
                return newDamage * 0.6f;
            } else {
                return newDamage * 1.8f;
            }
            return newDamage;
        }
        return newDamage;
    }
    return newDamage;
};
IAmetal2Trait.register();

val naturalrefinerTrait = ToolTraitBuilder.create("natural_refiner");
naturalrefinerTrait.color = Color.fromHex("ffffff").getIntColor(); 
naturalrefinerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.naturalrefinerTrait.name");
naturalrefinerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.naturalrefinerTrait.desc");
naturalrefinerTrait.onBlockHarvestDrops = function(trait, tool, event) {
    if (!event.silkTouch && event.block.definition.id == "gct_additions:botanical_stone") {
        event.drops = [<item:gct_additions:botanical_soul>.weight(1.0f)];
    }
};
naturalrefinerTrait.register();

val light_discoveryTrait = ToolTraitBuilder.create("light_discovery");
light_discoveryTrait.color = Color.fromHex("ffffff").getIntColor(); 
light_discoveryTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.light_discoveryTrait.name");
light_discoveryTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.light_discoveryTrait.desc");
light_discoveryTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    val player as IPlayer = attacker;
    if(Math.random() < 0.15){
        for entity in player.world.getEntitiesInArea(crafttweaker.util.Position3f.create(((player.x)- 32),((player.y)- 32),((player.z)- 32)),crafttweaker.util.Position3f.create(((player.x)+ 32),((player.y)+ 32),((player.z)+ 32))){
    if(entity instanceof IEntityLivingBase && !entity instanceof IPlayer){
        val en as IEntityLivingBase = entity;
        en.addPotionEffect(<potion:minecraft:glowing>.makePotionEffect(600, 0, false, false));
        }
    }
    }
};
light_discoveryTrait.register();

val curseflameTrait = ToolTraitBuilder.create("curseflame");
curseflameTrait.color = Color.fromHex("ffffff").getIntColor(); 
curseflameTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.curseflameTrait.name");
curseflameTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.curseflameTrait.desc");
curseflameTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if(Math.random() < 0.1){
        target.addPotionEffect(<potion:biomesoplenty:curse>.makePotionEffect(100, 0, false, false));
    }
};
curseflameTrait.register();

val swallow_soulTrait = ToolTraitBuilder.create("swallow_soul");
swallow_soulTrait.color = Color.fromHex("ffffff").getIntColor(); 
swallow_soulTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.swallow_soulTrait.name");
swallow_soulTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.swallow_soulTrait.desc");
swallow_soulTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    val player as IPlayer = attacker;
    player.world.drainVis(player.position,5,false);
};
swallow_soulTrait.register();

val below_heavenTrait = ToolTraitBuilder.create("below_heaven");
below_heavenTrait.color = Color.fromHex("ffffff").getIntColor(); 
below_heavenTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.below_heavenTrait.name");
below_heavenTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.below_heavenTrait.desc");
below_heavenTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    if(player.world.getDimensionType() != "cave"){
        if(player.getY() > 64){
            if (isCritical) {
        return newDamage * 3.0f;
    }
        }else if(player.getY() < 24 ){
            player.addPotionEffect(<potion:minecraft:mining_fatigue>.makePotionEffect(100, 1, false, false));
            return newDamage;
        }
    }else if(player.world.getDimensionType() == "cave"){
        if(player.getY() > 128){
            if (isCritical) {
        return newDamage * 3.0f;
    }
        }else if(player.getY() < 64 ){
            player.addPotionEffect(<potion:minecraft:mining_fatigue>.makePotionEffect(100, 1, false, false));
            return newDamage;
        }
    }
    return newDamage;
};
below_heavenTrait.register();

val antidropTrait = ToolTraitBuilder.create("antidrop");
antidropTrait.color = Color.fromHex("ffffff").getIntColor(); 
antidropTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.antidropTrait.name");
antidropTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.antidropTrait.desc");
antidropTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if(Math.random() < 0.8){
        event.dropChance = 0;
    }
};
antidropTrait.register();

val ghostyTrait = ToolTraitBuilder.create("ghosty");
ghostyTrait.color = Color.fromHex("ffffff").getIntColor(); 
ghostyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ghostyTrait.name");
ghostyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ghostyTrait.desc");
ghostyTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    val entity as IEntityLivingBase = target;
    entity.addPotionEffect(<potion:minecraft:wither>.makePotionEffect(100, 4, false, false));
};
ghostyTrait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if(!isSelected){
        if(Math.random() < 0.05){
            val player as IPlayer = entity;
            player.health= player.health-player.health*0.02f;
        }
    }
};
ghostyTrait.register();

val woundedTrait = ToolTraitBuilder.create("wounded");
woundedTrait.color = Color.fromHex("ffffff").getIntColor(); 
woundedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.woundedTrait.name");
woundedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.woundedTrait.desc");
woundedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if(isCritical){
        val entity as IEntityLivingBase = target;
        entity.addPotionEffect(<potion:minecraft:slowness>.makePotionEffect(60, 126, false, false));
        return newDamage * 0.6f;
    }
    return newDamage;
};
woundedTrait.register();

val cutawayTrait = ToolTraitBuilder.create("cutaway");
cutawayTrait.color = Color.fromHex("ffffff").getIntColor(); 
cutawayTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.cutawayTrait.name");
cutawayTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.cutawayTrait.desc");
cutawayTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if(Math.random() < 0.01){
        if (Math.random() < 0.01) {
            val player as IPlayer = attacker;
            player.setDimension(426);
        }
    }
};
cutawayTrait.register();

val artTrait = ToolTraitBuilder.create("arty");
artTrait.color = Color.fromHex("5d4037").getIntColor(); 
artTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.artTrait.name");
artTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.artTrait.desc");
artTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        if (Math.random() < 0.1) {
            val player as IPlayer = attacker;
            if(Math.random() < 0.0625){
            player.give(itemUtils.getItem("botania:petal"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:1"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:2"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:3"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:4"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:5"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:6"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:7"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:8"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:9"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:10"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:11"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:12"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:13"));
            }else if(Math.random() < 0.0625){
                player.give(itemUtils.getItem("botania:petal:14"));
            }else{
                player.give(itemUtils.getItem("botania:petal:15"));
            }
        }
    }
};
artTrait.register();

val cooperationTrait = ToolTraitBuilder.create("cooperation");
cooperationTrait.color = Color.fromHex("5d4037").getIntColor(); 
cooperationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.cooperationTrait.name");
cooperationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.cooperationTrait.desc");
cooperationTrait.onUpdate = function(thisTrait, tool, world, entity, itemSlot, isSelected) {
    if (entity instanceof IPlayer) {
        val player as IPlayer = entity;
        if (isSelected) {
            player.addPotionEffect(<potion:contenttweaker:cooperation_1>.makePotionEffect(20, 0, false, false));
        }
        if (player.isPotionActive(<potion:contenttweaker:cooperation_1>) && player.isPotionActive(<potion:contenttweaker:cooperation_2>)) {
            player.addPotionEffect(<potion:minecraft:strength>.makePotionEffect(20, 4, false, false));
        }
    }
};
cooperationTrait.register();

val lucklessTrait = ToolTraitBuilder.create("luckless");
lucklessTrait.color = Color.fromHex("5d4037").getIntColor(); 
lucklessTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lucklessTrait.name");
lucklessTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lucklessTrait.desc");
lucklessTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        if (Math.random() < 0.05) {
            val player as IPlayer = attacker;
            player.addPotionEffect(<potion:potioncore:chance>.makePotionEffect(1, 0, false, false));
        }
    }
};
lucklessTrait.register();

val trapTrait = ToolTraitBuilder.create("trap");
trapTrait.color = Color.fromHex("ffffff").getIntColor(); 
trapTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.trapTrait.name");
trapTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.trapTrait.desc");
trapTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit)  {
        val entity as IEntityLivingBase = target;
        if(Math.random() < 0.02){
        entity.addPotionEffect(<potion:gct_additions:stop>.makePotionEffect(100, 0, false, false));
        }
};
trapTrait.register();

val make_believeTrait = ToolTraitBuilder.create("make_believe");
make_believeTrait.color = Color.fromHex("ffffff").getIntColor(); 
make_believeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.make_believeTrait.name");
make_believeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.make_believeTrait.desc");
make_believeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if(Math.random() < 0.3){
        return newDamage * 0.1f;
    }
    return newDamage;
};
make_believeTrait.register();

val pain_hitTrait = ToolTraitBuilder.create("pain_hit");
pain_hitTrait.color = Color.fromHex("ffffff").getIntColor(); 
pain_hitTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.pain_hitTrait.name");
pain_hitTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.pain_hitTrait.desc");
pain_hitTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    attacker.health -= (originalDamage * 0.15f);
    return newDamage + originalDamage * 1.0f;
};
pain_hitTrait.register();

val extinctionTrait = ToolTraitBuilder.create("extinction");
extinctionTrait.color = Color.fromHex("ffffff").getIntColor(); 
extinctionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.extinctionTrait.name");
extinctionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.extinctionTrait.desc");
extinctionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
    var x = entity.health * (0.03f + Math.random() * 0.02f) as float;
    return newDamage + x;
};
extinctionTrait.register();

val cutdownTrait = ToolTraitBuilder.create("cutdown");
cutdownTrait.color = Color.fromHex("ffffff").getIntColor(); 
cutdownTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.cutdownTrait.name");
cutdownTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.cutdownTrait.desc");
cutdownTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    val entity as IEntityLivingBase = target;
    if(Math.random() < 0.03){
        entity.addPotionEffect(<potion:minecraft:slowness>.makePotionEffect(60, 29, false, false));
        entity.addPotionEffect(<potion:minecraft:weakness>.makePotionEffect(60, 29, false, false));
    }
};
cutdownTrait.register();

val choice_of_godsTrait = ToolTraitBuilder.create("choice_of_gods");
choice_of_godsTrait.color = Color.fromHex("ffffff").getIntColor(); 
choice_of_godsTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.choice_of_godsTrait.name");
choice_of_godsTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.choice_of_godsTrait.desc");
choice_of_godsTrait.getMiningSpeed = function(thisTrait, tool, event) {
    val player as IPlayer = event.player;
    if(event.block.definition.id == "chancecubes:chance_cube"){
        player.addPotionEffect(<potion:minecraft:resistance>.makePotionEffect(100, 3, false, false));
        player.addPotionEffect(<potion:minecraft:absorption>.makePotionEffect(100, 5, false, false));

    }
};
choice_of_godsTrait.register();

val weatherturnTrait = ToolTraitBuilder.create("weatherturn");
weatherturnTrait.color = Color.fromHex("ffffff").getIntColor(); 
weatherturnTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.weatherturnTrait.name");
weatherturnTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.weatherturnTrait.desc");
weatherturnTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    val player as IPlayer = attacker;
    if(Math.random() < 0.03){
        mods.contenttweaker.Commands.call("toggledownfall", player, player.world, false, true);
    }
};
weatherturnTrait.register();

val meteor_fallTrait = ToolTraitBuilder.create("meteor_fall");
meteor_fallTrait.color = Color.fromHex("5d4037").getIntColor(); 
meteor_fallTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.meteor_fallTrait.name");
meteor_fallTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.meteor_fallTrait.desc");
meteor_fallTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        if (Math.random() < 0.02) {
            val player as IPlayer = attacker;
            player.give(itemUtils.getItem("additions:ignite_ingot"));
        }
    }
};
meteor_fallTrait.register();

val inserveTrait = ToolTraitBuilder.create("inserve");
inserveTrait.color = Color.fromHex("5d4037").getIntColor(); 
inserveTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.inserveTrait.name");
inserveTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.inserveTrait.desc");
inserveTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IEntityLivingBase) {
        val player as IPlayer = owner;
    if(Math.random() < 0.0005){
        player.addPotionEffect(<potion:potioncore:invert>.makePotionEffect(20, 0, false, false));
    }
    }
};
inserveTrait.register();

val relifeTrait = ToolTraitBuilder.create("relife");
relifeTrait.color = Color.fromHex("5d4037").getIntColor(); 
relifeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.relifeTrait.name");
relifeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.relifeTrait.desc");
relifeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val player as IPlayer = attacker;
    val entity as IEntityMob = target;
    if(player.health < player.maxHealth * 0.15f){
        player.addPotionEffect(<potion:minecraft:fire_resistance>.makePotionEffect(20, 0, false, false));
        entity.setFire(10);
        if(entity.isBurning){
            return newDamage * 2.5f;
        }
    }
    return newDamage;
};
relifeTrait.register();

val depth_abyssTrait = ToolTraitBuilder.create("depth_abyss");
depth_abyssTrait.color = Color.fromHex("5d4037").getIntColor(); 
depth_abyssTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.depth_abyssTrait.name");
depth_abyssTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.depth_abyssTrait.desc");
depth_abyssTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    val entity as IEntityLivingBase = target;
    val x = damage * 0.5f;
    if(Math.random() < 0.03){
       entity.health -= x;
    }
};
depth_abyssTrait.register();

val disorientedTrait = ToolTraitBuilder.create("disoriented");
disorientedTrait.color = Color.fromHex("5d4037").getIntColor(); 
disorientedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.disorientedTrait.name");
disorientedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.disorientedTrait.desc");
disorientedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
    entity.addPotionEffect(<potion:potioncore:spin>.makePotionEffect(100, 2, false, false));
    return newDamage;
};
disorientedTrait.register();

val killallTrait = ToolTraitBuilder.create("killall");
killallTrait.color = Color.fromHex("5d4037").getIntColor(); 
killallTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.killallTrait.name");
killallTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.killallTrait.desc");
killallTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (!(target instanceof IEntityLivingBase)) {
        return newDamage;
    }
    val entity as IEntityLivingBase = target;
    if (entity.health > entity.maxHealth * 0.9f) {
        entity.attackEntityFrom(crafttweaker.damage.IDamageSource.OUT_OF_WORLD().setDamageIsAbsolute(), entity.maxHealth * 0.1f);
    }
    return newDamage;
};
killallTrait.register();

val true_damageTrait = ToolTraitBuilder.create("true_damage");
true_damageTrait.color = Color.fromHex("5d4037").getIntColor(); 
true_damageTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.true_damageTrait.name");
true_damageTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.true_damageTrait.desc");
true_damageTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (!(isCritical)) {
        return newDamage * 0.1f;
    } else {
        if (!(target.isBoss)) {
            target.health -= 150.0f;
            return newDamage * 0.0f;
        }
        return newDamage * 0.1f;
    }
};
true_damageTrait.register();

val blue_screenTrait = ToolTraitBuilder.create("blue_screen");
blue_screenTrait.color = Color.fromHex("5d4037").getIntColor(); 
blue_screenTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.blue_screenTrait.name");
blue_screenTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.blue_screenTrait.desc");
blue_screenTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (Math.random() < 0.3f) {
            target.addPotionEffect(<potion:gct_additions:blue_screen>.makePotionEffect(100, 0, false, false));
        }
    }
};
blue_screenTrait.register();

val vigorousTrait = ToolTraitBuilder.create("vigorous");
vigorousTrait.color = Color.fromHex("5d4037").getIntColor(); 
vigorousTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.vigorousTrait.name");
vigorousTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.vigorousTrait.desc");
vigorousTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
    entity.addPotionEffect(<potion:minecraft:speed>.makePotionEffect(100, 1, false, false));
    return newDamage * 1.2f;
};
vigorousTrait.register();

val sky_shockingTrait = ToolTraitBuilder.create("sky_shocking");
sky_shockingTrait.color = Color.fromHex("ffee58").getIntColor(); 
sky_shockingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.sky_shockingTrait.name");
sky_shockingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.sky_shockingTrait.desc");
sky_shockingTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit && target instanceof IEntityMob) {
        target.world.addWeatherEffect(target.world.createLightningBolt(target.x, target.y, target.z, false));
    }
};
sky_shockingTrait.register();

val peakTrait = ToolTraitBuilder.create("peak");
peakTrait.color = Color.fromHex("ffee58").getIntColor(); 
peakTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.peakTrait.name");
peakTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.peakTrait.desc");
peakTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var mtp = target.world.getBiome(attacker.getPosition3f()).heightVariation as float;
        return newDamage * mtp;
    }
    return newDamage;
};
peakTrait.register();

val fihTrait = ToolTraitBuilder.create("fire_in_heart");
fihTrait.color = Color.fromHex("ffee58").getIntColor(); 
fihTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fihTrait.name");
fihTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fihTrait.desc");
fihTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!(player.isPotionActive(<potion:contenttweaker:angry_accumulation>))) {
            player.addPotionEffect(<potion:contenttweaker:angry_accumulation>.makePotionEffect(60, 0, false, false));
            if (player.isPotionActive(<potion:contenttweaker:angry>)) {
                return newDamage * (1.0f + 0.03f * (player.getActivePotionEffect(<potion:contenttweaker:angry>).amplifier + 1));
            } else {
                return newDamage;
            }
        } else if (player.getActivePotionEffect(<potion:contenttweaker:angry_accumulation>).amplifier < 7) {
            player.addPotionEffect(<potion:contenttweaker:angry_accumulation>.makePotionEffect(60, player.getActivePotionEffect(<potion:contenttweaker:angry_accumulation>).amplifier + 1, false, false));
            if (player.isPotionActive(<potion:contenttweaker:angry>)) {
                return newDamage * (1.0f + 0.03f * (player.getActivePotionEffect(<potion:contenttweaker:angry>).amplifier + 1));
            } else {
                return newDamage;
            }
        } else {
            player.removePotionEffect(<potion:contenttweaker:angry_accumulation>);
            if (!(player.isPotionActive(<potion:contenttweaker:angry>))) {
                player.addPotionEffect(<potion:contenttweaker:angry>.makePotionEffect(200, 0, false, false));
                return newDamage * 1.03f;
            } else if (player.getActivePotionEffect(<potion:contenttweaker:angry>).amplifier < 7) {
                player.addPotionEffect(<potion:contenttweaker:angry>.makePotionEffect(200, player.getActivePotionEffect(<potion:contenttweaker:angry>).amplifier + 1, false, false));
                return newDamage * (1.0f + 0.03f * (player.getActivePotionEffect(<potion:contenttweaker:angry>).amplifier + 1));
            } else {
                player.addPotionEffect(<potion:contenttweaker:angry>.makePotionEffect(200, 7, false, false));
                return newDamage * 1.24f;
            }
        }
    }
    return newDamage;
};
fihTrait.register();

val vowelTrait = ToolTraitBuilder.create("vowel");
vowelTrait.color = Color.fromHex("ffee58").getIntColor(); 
vowelTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.vowelTrait.name");
vowelTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.vowelTrait.desc");
vowelTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var name as string = player.name;
        if ((name has "a") || (name has "e") || (name has "i") || (name has "o") || (name has "u") || (name has "A") || (name has "E") || (name has "I") || (name has "O") || (name has "U")) {
            return newDamage * 1.1f;
        }
        return newDamage;
    }
    return newDamage;
};
vowelTrait.register();

val sacrificeTrait = ToolTraitBuilder.create("sacrifice");
sacrificeTrait.color = Color.fromHex("ffee58").getIntColor(); 
sacrificeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.sacrificeTrait.name");
sacrificeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.sacrificeTrait.desc");
sacrificeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        player.health -= (player.maxHealth * 0.05f);
        return newDamage * 1.8f;
    }
    return newDamage;
};
sacrificeTrait.register();

val transmigrationTrait = ToolTraitBuilder.create("transmigration");
transmigrationTrait.color = Color.fromHex("ffee58").getIntColor(); 
transmigrationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.transmigrationTrait.name");
transmigrationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.transmigrationTrait.desc");
transmigrationTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        var player as IPlayer = attacker;
        if (!(target.isBoss) && (target.health <= (target.maxHealth * 0.2f))) {
            if (Math.random() < 0.15) {
                target.posY = -10;
                target.setDead();
            }
        }
    }
};
transmigrationTrait.register();

val blood_reaperTrait = ToolTraitBuilder.create("blood_reaper");
blood_reaperTrait.color = Color.fromHex("ffee58").getIntColor(); 
blood_reaperTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.blood_reaperTrait.name");
blood_reaperTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.blood_reaperTrait.desc");
blood_reaperTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
    if (entity.isPotionActive(<potion:moretcon:bleeding>)) {
        return newDamage * 1.3f;
    }
    return newDamage;
};
blood_reaperTrait.register();

val blood_reaper2Trait = ToolTraitBuilder.create("blood_reaper2");
blood_reaper2Trait.color = Color.fromHex("ffee58").getIntColor(); 
blood_reaper2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.blood_reaper2Trait.name");
blood_reaper2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.blood_reaperTrait.desc");
blood_reaper2Trait.lowerTrait = ["blood_reaper"];
blood_reaper2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val entity as IEntityLivingBase = target;
    if (entity.isPotionActive(<potion:moretcon:bleeding>)) {
        return newDamage * 1.8f;
    }
    return newDamage;
};
blood_reaper2Trait.register();

val crystalystTrait = ToolTraitBuilder.create("crystalyst");
crystalystTrait.color = Color.fromHex("ffee58").getIntColor(); 
crystalystTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.crystalystTrait.name");
crystalystTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.crystalystTrait.desc");
crystalystTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityMob) {
        if (Math.random() < 0.01) {
            val player as IPlayer = attacker;
            player.give(itemUtils.getItem("additions:catalyst_star_shard"));
        }
    }
};
crystalystTrait.register();

val thadTrait = ToolTraitBuilder.create("tinkers_heartwork");
thadTrait.color = Color.fromHex("ffee58").getIntColor();
thadTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.thadTrait.name");
thadTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.thadTrait.desc");
thadTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var multiplier as int = TicTool.getTraits(tool).length - 2 as int;
            if (multiplier <= 28) {
                return newDamage * (pow(1.05, multiplier) - 1) as float;
            } else {
                return newDamage * 2.0f;
            }
    }
    return newDamage;
};
thadTrait.register();

val aura_infusedTrait = ToolTraitBuilder.create("aura_infused");
aura_infusedTrait.color = Color.fromHex("ffee58").getIntColor();
aura_infusedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.aura_infusedTrait.name");
aura_infusedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.aura_infusedTrait.desc");
aura_infusedTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (!isNull(tool.tag.aura)) {
            var auraBefore as int = tool.tag.aura.asInt();
            if (!(player.isPotionActive(<potion:naturesaura:breathless>))) {
                if (auraBefore <= 1000000) {
                    mods.contenttweaker.Commands.call("naaura drain 1000", player, player.world, false, true);
                    tool.mutable().updateTag({aura : (auraBefore + 1000) as int});
                }
            }
            if (auraBefore >= 10000) {
                if (tool.damage != 0) {
                    tool.mutable().updateTag({aura : (auraBefore - 10000) as int});
                    ToolHelper.healTool(tool.mutable().native, 1, player.native);
                }
            }
        } else {
            tool.mutable().updateTag({aura : 0 as int});
        }
    }
};
aura_infusedTrait.register();

val full_of_auraTrait = ToolTraitBuilder.create("full_of_aura");
full_of_auraTrait.color = Color.fromHex("ffee58").getIntColor(); 
full_of_auraTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.full_of_auraTrait.name");
full_of_auraTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.full_of_auraTrait.desc");
full_of_auraTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            var mtpstr = (Math.random() * 45000 + 5000) as string;
            mods.contenttweaker.Commands.call("naaura store " + mtpstr, player, player.world, false, true);
        }
    }
};
full_of_auraTrait.register();

val manipulateTrait = ToolTraitBuilder.create("manipulate");
manipulateTrait.color = Color.fromHex("ffee58").getIntColor(); 
manipulateTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.manipulateTrait.name");
manipulateTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.manipulateTrait.desc");
manipulateTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            if (isNull(tool.tag.manipulate)) {
                tool.mutable().updateTag({manipulate : {a : "null", b : "null", c : "null", d : "null", e : "null"}});
            } else {
                var newa as string = target.definition.name;
                print(target.definition.name);
                print(target.definition.id);
                var newb as string = tool.tag.manipulate.a as string;
                var newc as string = tool.tag.manipulate.b as string;
                var newd as string = tool.tag.manipulate.c as string;
                var newe as string = tool.tag.manipulate.d as string;
                tool.mutable().updateTag({manipulate : {a : newa, b : newb, c : newc, d : newd, e : newe}});
            }
        }
    }
};
manipulateTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (!isNull(tool.tag.manipulate)) {
            var id as string = target.definition.name;
            var a as string = tool.tag.manipulate.a as string;
            var b as string = tool.tag.manipulate.b as string;
            var c as string = tool.tag.manipulate.c as string;
            var d as string = tool.tag.manipulate.d as string;
            var e as string = tool.tag.manipulate.e as string;
            if (id == a||id == b||id == c||id == d||id == e) {
                return newDamage * 2.0f;
            }
        }
    }
    return newDamage;
};
manipulateTrait.register();

val disarmTrait = ToolTraitBuilder.create("disarm");
disarmTrait.color = Color.fromHex("ffee58").getIntColor(); 
disarmTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.disarmTrait.name");
disarmTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.disarmTrait.desc");
disarmTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.05f) {
            if (!isNull(target.heldEquipment) && !(target instanceof IPlayer)) {
                for item in target.heldEquipment {
                    item.mutable().shrink(1);
                }
            }
        }
    }
};
disarmTrait.register();

val test_damageTrait = ToolTraitBuilder.create("test_damage");
test_damageTrait.color = Color.fromHex("ffffff").getIntColor(); 
test_damageTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.test_damageTrait.name");
test_damageTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.test_damageTrait.desc");
test_damageTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        player.sendChat("\u00A7b\u4F60\u9020\u6210\u4E86" + damageDealt as string + "\u70B9\u4F24\u5BB3");
    }
};
test_damageTrait.register();

val aura_effectTrait = ToolTraitBuilder.create("aura_effect");
aura_effectTrait.color = Color.fromHex("ffffff").getIntColor(); 
aura_effectTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.aura_effectTrait.name");
aura_effectTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.aura_effectTrait.desc");
aura_effectTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.isPotionActive(<potion:naturesaura:breathless>)) {
            return newDamage * 1.3f;
        }
    }
    return newDamage;
};
aura_effectTrait.register();

val soul_eaterTrait = ToolTraitBuilder.create("soul_eater_refined");
soul_eaterTrait.color = Color.fromHex("ffffff").getIntColor(); 
soul_eaterTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_eaterTrait.name");
soul_eaterTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_eaterTrait.desc");
soul_eaterTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            if (isNull(tool.tag.killcount)) {
                tool.mutable().updateTag({killcount : 1 as int});
            } else {
                if (!(tool.tag.killcount as int >= 200)) {
                    tool.mutable().updateTag({killcount : (tool.tag.killcount + 1) as int});
                }
            }
            if (!isNull(tool.tag.killcount)) {
                var mtp as float = 0.1f * tool.tag.killcount as float;
                tool.mutable().updateTag({display : {Lore : ["\u00A7f\u51FB\u6740\u6570\uFF1A" + tool.tag.killcount as string, "\u00A7f\u4F24\u5BB3\u52A0\u6210\uFF1A" + mtp as string]}});
            }
        }
    }
};
soul_eaterTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.killcount)) {
            return newDamage + tool.tag.killcount as float * 0.1f;
        }
    }
    return newDamage;
};
soul_eaterTrait.register();

val soul_eater2Trait = ToolTraitBuilder.create("soul_eater_refined2");
soul_eater2Trait.color = Color.fromHex("ffffff").getIntColor(); 
soul_eater2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_eater2Trait.name");
soul_eater2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_eaterTrait.desc");
soul_eater2Trait.lowerTrait = ["soul_eater_refined"];
soul_eater2Trait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            if (isNull(tool.tag.killcount)) {
                tool.mutable().updateTag({killcount : 1 as int});
            } else {
                if (!(tool.tag.killcount as int >= 400)) {
                    tool.mutable().updateTag({killcount : (tool.tag.killcount + 1) as int});
                }
            }
            if (!isNull(tool.tag.killcount)) {
                var mtp as float = 0.1f * tool.tag.killcount as float;
                tool.mutable().updateTag({display : {Lore : ["\u00A7f\u51FB\u6740\u6570\uFF1A" + tool.tag.killcount as string, "\u00A7f\u4F24\u5BB3\u52A0\u6210\uFF1A" + mtp as string]}});
            }
        }
    }
};
soul_eater2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.killcount)) {
            return newDamage + tool.tag.killcount as float * 0.1f;
        }
    }
    return newDamage;
};
soul_eater2Trait.register();

val soul_eater3Trait = ToolTraitBuilder.create("soul_eater_refined3");
soul_eater3Trait.color = Color.fromHex("ffffff").getIntColor(); 
soul_eater3Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_eater3Trait.name");
soul_eater3Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_eaterTrait.desc");
soul_eater3Trait.lowerTrait = ["soul_eater_refined", "soul_eater_refined2"];
soul_eater3Trait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            if (isNull(tool.tag.killcount)) {
                tool.mutable().updateTag({killcount : 1 as int});
            } else {
                if (!(tool.tag.killcount as int >= 800)) {
                    tool.mutable().updateTag({killcount : (tool.tag.killcount + 1) as int});
                }
            }
            if (!isNull(tool.tag.killcount)) {
                var mtp as float = 0.1f * tool.tag.killcount as float;
                tool.mutable().updateTag({display : {Lore : ["\u00A7f\u51FB\u6740\u6570\uFF1A" + tool.tag.killcount as string, "\u00A7f\u4F24\u5BB3\u52A0\u6210\uFF1A" + mtp as string]}});
            }
        }
    }
};
soul_eater3Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.killcount)) {
            return newDamage + tool.tag.killcount as float * 0.1f;
        }
    }
    return newDamage;
};
soul_eater3Trait.register();

val soul_eater4Trait = ToolTraitBuilder.create("soul_eater_refined4");
soul_eater4Trait.color = Color.fromHex("ffffff").getIntColor(); 
soul_eater4Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_eater4Trait.name");
soul_eater4Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_eaterTrait.desc");
soul_eater4Trait.lowerTrait = ["soul_eater_refined1", "soul_eater_refined2", "soul_eater_refined3"];
soul_eater4Trait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            if (isNull(tool.tag.killcount)) {
                tool.mutable().updateTag({killcount : 1 as int});
            } else {
                if (!(tool.tag.killcount as int >= 1600)) {
                    tool.mutable().updateTag({killcount : (tool.tag.killcount + 1) as int});
                }
            }
            if (!isNull(tool.tag.killcount)) {
                var mtp as float = 0.1f * tool.tag.killcount as float;
                tool.mutable().updateTag({display : {Lore : ["\u00A7f\u51FB\u6740\u6570\uFF1A" + tool.tag.killcount as string, "\u00A7f\u4F24\u5BB3\u52A0\u6210\uFF1A" + mtp as string]}});
            }
        }
    }
};
soul_eater4Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.killcount)) {
            return newDamage + tool.tag.killcount as float * 0.1f;
        }
    }
    return newDamage;
};
soul_eater4Trait.register();

val soul_eater5Trait = ToolTraitBuilder.create("soul_eater_refined5");
soul_eater5Trait.color = Color.fromHex("ffffff").getIntColor(); 
soul_eater5Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_eater5Trait.name");
soul_eater5Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_eaterTrait.desc");
soul_eater5Trait.lowerTrait = ["soul_eater_refined1", "soul_eater_refined2", "soul_eater_refined3", "soul_eater_refined4"];
soul_eater5Trait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            if (isNull(tool.tag.killcount)) {
                tool.mutable().updateTag({killcount : 1 as int});
            } else {
                if (!(tool.tag.killcount as int >= 3200)) {
                    tool.mutable().updateTag({killcount : (tool.tag.killcount + 1) as int});
                }
            }
            if (!isNull(tool.tag.killcount)) {
                var mtp as float = 0.1f * tool.tag.killcount as float;
                tool.mutable().updateTag({display : {Lore : ["\u00A7f\u51FB\u6740\u6570\uFF1A" + tool.tag.killcount as string, "\u00A7f\u4F24\u5BB3\u52A0\u6210\uFF1A" + mtp as string]}});
            }
        }
    }
};
soul_eater5Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.killcount)) {
            return newDamage + tool.tag.killcount as float * 0.1f;
        }
    }
    return newDamage;
};
soul_eater5Trait.register();

val burntTrait = ToolTraitBuilder.create("burnt");
burntTrait.color = Color.fromHex("ffffff").getIntColor(); 
burntTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.burntTrait.name");
burntTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.burntTrait.desc");
burntTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase && target.health <= 0) {
            var x as int = target.getX() as int;
            var y as int = target.getY() as int;
            var z as int = target.getZ() as int;
            mods.contenttweaker.Commands.call("setblock " + x as string + " " + y as string + " " + z as string + " fire", player, player.world, false, true);
        }
    }
};
burntTrait.register();

val imagineTrait = ToolTraitBuilder.create("imagine");
imagineTrait.color = Color.fromHex("ffffff").getIntColor(); 
imagineTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.imagineTrait.name");
imagineTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.imagineTrait.desc");
imagineTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.8f) {
            return newDamage * 1.4f;
        } else {
            target.health = target.health * 1.1f;
            return newDamage;
        }
    }
    return newDamage;
};
imagineTrait.register();

val state_additionTrait = ToolTraitBuilder.create("state_addition");
state_additionTrait.color = Color.fromHex("ffffff").getIntColor(); 
state_additionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.state_additionTrait.name");
state_additionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.state_additionTrait.desc");
state_additionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if ((target.health / player.health) as int != 0) {
            var num as int = (target.health / player.health) as int;
            if (num >= 16) {
                return newDamage * 1.25f;
            } else if (num >= 8) {
                return newDamage * 1.2f;
            } else if (num >= 4) {
                return newDamage * 1.15f;
            } else if (num >= 2) {
                return newDamage * 1.1f;
            } else if (num >= 1) {
                return newDamage * 1.05f;
            }
        }
    }
    return newDamage;
};
state_additionTrait.register();

val overrunTrait = ToolTraitBuilder.create("overrun");
overrunTrait.color = Color.fromHex("ffffff").getIntColor(); 
overrunTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overrunTrait.name");
overrunTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overrunTrait.desc");
overrunTrait.getMiningSpeed = function(trait, tool, event) {
    if (event.block.definition.hardness >= 3 * event.originalSpeed) {
        event.newSpeed = event.originalSpeed * 3.0f;
    }
};
overrunTrait.register();

val sweepTrait = ToolTraitBuilder.create("sweep");
sweepTrait.color = Color.fromHex("ffffff").getIntColor(); 
sweepTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.sweepTrait.name");
sweepTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.sweepTrait.desc");
sweepTrait.beforeBlockBreak = function(trait, tool, event) {
    if (isNull(tool.tag.sweep)) {
        tool.mutable().updateTag({
            sweep : {
                id : event.block.definition.id as string,
                times : 1 as int
            }
        });
    } else if (tool.tag.sweep.id as string == event.block.definition.id as string) {
        tool.mutable().updateTag({
            sweep : {
                times : tool.tag.sweep.times + 1 as int
            }
        });
    } else {
        tool.mutable().updateTag({
            sweep : {
                id : event.block.definition.id as string,
                times : 1 as int
            }
        });
    }
};
sweepTrait.getMiningSpeed = function(trait, tool, event) {
    if (!isNull(tool.tag.sweep)) {
        if (event.block.definition.id as string == tool.tag.sweep.id as string) {
            event.newSpeed = event.originalSpeed * (1.0f + (0.001f * tool.tag.sweep.times as int) as float);
        }
    }
};
sweepTrait.register();

val air_controlTrait = ToolTraitBuilder.create("air_control");
air_controlTrait.color = Color.fromHex("ffffff").getIntColor(); 
air_controlTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.air_controlTrait.name");
air_controlTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.air_controlTrait.desc");
air_controlTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target.y >= (player.y + 3.0d)) {
            return newDamage * 1.05f;
        }
    }
    return newDamage;
};
air_controlTrait.register();

val air_control2Trait = ToolTraitBuilder.create("air_control2");
air_control2Trait.color = Color.fromHex("ffffff").getIntColor(); 
air_control2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.air_control2Trait.name");
air_control2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.air_controlTrait.desc");
air_control2Trait.lowerTrait = ["air_control"];
air_control2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target.y >= (player.y + 1.5d)) {
            return newDamage * 1.3f;
        }
    }
    return newDamage;
};
air_control2Trait.register();

val transitionTrait = ToolTraitBuilder.create("transition");
transitionTrait.color = Color.fromHex("ffffff").getIntColor(); 
transitionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.transitionTrait.name");
transitionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.transitionTrait.desc");
transitionTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (isSelected) {
            if (!(player.isPotionActive(<potion:contenttweaker:excited_state>))) {
                player.addPotionEffect(<potion:contenttweaker:ground_state>.makePotionEffect(1, 0, false, false));
            } else {
                player.addPotionEffect(<potion:contenttweaker:excited_state>.makePotionEffect(1, 0, false, false));
            }
        }
    }
};
transitionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.isPotionActive(<potion:contenttweaker:excited_state>)) {
            if (Math.random() < 0.0625f) {
                player.removePotionEffect(<potion:contenttweaker:excited_state>);
                player.addPotionEffect(<potion:contenttweaker:ground_state>.makePotionEffect(1, 0, false, false));
                return newDamage * 1.4f;
            } else {
                return newDamage * 1.4f;
            }
        } else {
            if (Math.random() < 0.142857f) {
                player.removePotionEffect(<potion:contenttweaker:ground_state>);
                player.addPotionEffect(<potion:contenttweaker:excited_state>.makePotionEffect(1, 0, false, false));
                return newDamage * 0.85f;
            } else {
                return newDamage * 0.85f;
            }
        }
    }
    return newDamage;
};
transitionTrait.register();

val transition2Trait = ToolTraitBuilder.create("transition2");
transition2Trait.color = Color.fromHex("ffffff").getIntColor(); 
transition2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.transition2Trait.name");
transition2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.transitionTrait.desc");
transition2Trait.lowerTrait = ["transition"];
transition2Trait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (isSelected) {
            if (!(player.isPotionActive(<potion:contenttweaker:excited_state>))) {
                player.addPotionEffect(<potion:contenttweaker:ground_state>.makePotionEffect(1, 0, false, false));
            } else {
                player.addPotionEffect(<potion:contenttweaker:excited_state>.makePotionEffect(1, 0, false, false));
            }
        }
    }
};
transition2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.isPotionActive(<potion:contenttweaker:excited_state>)) {
            if (Math.random() < 0.0375f) {
                player.removePotionEffect(<potion:contenttweaker:excited_state>);
                player.addPotionEffect(<potion:contenttweaker:ground_state>.makePotionEffect(1, 0, false, false));
                return newDamage * 1.4f;
            } else {
                return newDamage * 1.4f;
            }
        } else {
            if (Math.random() < 0.285714f) {
                player.removePotionEffect(<potion:contenttweaker:ground_state>);
                player.addPotionEffect(<potion:contenttweaker:excited_state>.makePotionEffect(1, 0, false, false));
                return newDamage * 0.85f;
            } else {
                return newDamage * 0.85f;
            }
        }
    }
    return newDamage;
};
transition2Trait.register();

val tiredTrait = ToolTraitBuilder.create("tired");
tiredTrait.color = Color.fromHex("ffffff").getIntColor(); 
tiredTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.tiredTrait.name");
tiredTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.tiredTrait.desc");
tiredTrait.beforeBlockBreak = function(trait, tool, event) {
    if (isNull(tool.tag.tired)) {
        tool.mutable().updateTag({
            tired : {
                id : event.block.definition.id as string,
                times : 1 as int
            }
        });
    } else if (tool.tag.tired.id as string == event.block.definition.id as string) {
        tool.mutable().updateTag({
            tired : {
                times : tool.tag.tired.times + 1 as int
            }
        });
    } else {
        tool.mutable().updateTag({
            tired : {
                id : event.block.definition.id as string,
                times : 1 as int
            }
        });
    }
};
tiredTrait.getMiningSpeed = function(trait, tool, event) {
    if (!isNull(tool.tag.tired)) {
        if (event.block.definition.id as string == tool.tag.tired.id as string) {
            if (tool.tag.tired.times as int >= 10) {
                event.newSpeed = event.originalSpeed * 0.01f;
            }
        }
    }
};
tiredTrait.register();

val easier_brokenTrait = ToolTraitBuilder.create("harder_and_easier_broken");
easier_brokenTrait.color = Color.fromHex("ffffff").getIntColor(); 
easier_brokenTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.easier_brokenTrait.name");
easier_brokenTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.easier_brokenTrait.desc");
easier_brokenTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var durablility as int = tool.maxDamage as int;
        if (durablility != 0) {
            var mtp as float = lognum(10, durablility) * 0.1f;
            return newDamage * (1.0f - mtp);
        }
    }
    return newDamage;
};
easier_brokenTrait.register();

val criticalityTrait = ToolTraitBuilder.create("criticality");
criticalityTrait.color = Color.fromHex("ffffff").getIntColor(); 
criticalityTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.criticalityTrait.name");
criticalityTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.criticalityTrait.desc");
criticalityTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        target.addRadiation(originalDamage as double / 100000.0d, true);
    }
    return newDamage;
};
criticalityTrait.register();

val dragon_roaringTrait = ToolTraitBuilder.create("dragon_roaring");
dragon_roaringTrait.color = Color.fromHex("ffffff").getIntColor(); 
dragon_roaringTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.dragon_roaringTrait.name");
dragon_roaringTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.dragon_roaringTrait.desc");
dragon_roaringTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && !target.isBoss) {
        var player as IPlayer = attacker;
        if (target.health > target.maxHealth * 0.5f) {
            target.health -= target.maxHealth * 0.01f;
            mods.contenttweaker.Commands.call("playsound minecraft:entity.enderdragon.ambient player @p ~ ~ ~ 0.1", player, player.world, false, true);
        }
    }
};
dragon_roaringTrait.register();

val final_woundTrait = ToolTraitBuilder.create("final_wound");
final_woundTrait.color = Color.fromHex("ffffff").getIntColor(); 
final_woundTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.final_woundTrait.name");
final_woundTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.final_woundTrait.desc");
final_woundTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase && !(target instanceof IPlayer) && !target.isBoss && Math.random() < 0.1f) {
        var player as IPlayer = attacker;
        var maxHealthBase as double = target.getAttribute("generic.maxHealth").getBaseValue();
        target.getAttribute("generic.maxHealth").setBaseValue(maxHealthBase * 0.95d);
    }
};
final_woundTrait.register();

val adjustment_of_placesTrait = ToolTraitBuilder.create("adjustment_of_places");
adjustment_of_placesTrait.color = Color.fromHex("ffffff").getIntColor(); 
adjustment_of_placesTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.adjustment_of_placesTrait.name");
adjustment_of_placesTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.adjustment_of_placesTrait.desc");
adjustment_of_placesTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var vanila as int[] = [-1, 0, 1];
        if (vanila has player.getDimension()) {
            return newDamage * 1.3f;
        }
    }
    return newDamage;
};
adjustment_of_placesTrait.register();

val charitableTrait = ToolTraitBuilder.create("charitable");
charitableTrait.color = Color.fromHex("ffffff").getIntColor(); 
charitableTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.charitableTrait.name");
charitableTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.charitableTrait.desc");
charitableTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && !(target instanceof IPlayer)) {
        var player as IPlayer = attacker;
        var ids as string = target.definition.id as string;
        if (isNull(tool.tag.charitable)) {
            tool.mutable().updateTag(
                {
                    charitable : {
                        name : ids as string,
                        times : 1 as int
                    }
                }
            );
        } else {
            if (tool.tag.charitable.name as string == ids) {
                var time as int = tool.tag.charitable.times as int + 1;
                tool.mutable().updateTag(
                    {
                        charitable : {
                            times : time as int
                        }
                    }
                );
            } else {
                tool.mutable().updateTag(
                    {
                        charitable : {
                            name : ids as string,
                            times : 1 as int
                        }
                    }
                );
            }
        }
    }
};
charitableTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && !(target instanceof IPlayer)) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.charitable) && !isNull(target.definition)) {
            if (target.definition.id == tool.tag.charitable.name as string && tool.tag.charitable.times as int >= 7) {
                return newDamage * 0.3f;
            }
        }
    }
    return newDamage;
};
charitableTrait.register();

val murderTrait = ToolTraitBuilder.create("murder");
murderTrait.color = Color.fromHex("ffffff").getIntColor(); 
murderTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.murderTrait.name");
murderTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.murderTrait.desc");
murderTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(target.definition)) {
            if (target.definition.id == "headcrumbs:human") {
                return newDamage * 1.5f;
            }
        }
    }
    return newDamage;
};
murderTrait.register();

val suicideTrait = ToolTraitBuilder.create("suicide");
suicideTrait.color = Color.fromHex("ffffff").getIntColor(); 
suicideTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.suicideTrait.name");
suicideTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.suicideTrait.desc");
suicideTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.02) {
            player.health = 0.0f;
        }
        return newDamage * 2.0f;
    }
    return newDamage;
};
suicideTrait.register();

val compressionTrait = ToolTraitBuilder.create("compression");
compressionTrait.color = Color.fromHex("ffffff").getIntColor(); 
compressionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.compressionTrait.name");
compressionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.compressionTrait.desc");
compressionTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if (!event.silkTouch && event.block.definition.id == "minecraft:coal_ore") {
        event.drops = [<item:minecraft:diamond>.weight(1.0f)];
    }
};
compressionTrait.register();

val radiatedTrait = ToolTraitBuilder.create("radiated");
radiatedTrait.color = Color.fromHex("ffffff").getIntColor(); 
radiatedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.radiatedTrait.name");
radiatedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.radiatedTrait.desc");
radiatedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var radiation as double = player.getRadiation() as double;
        var mtp as float = radiation as float / 5000.0f;
        return newDamage * (1.0f + mtp as float);
    }
    return newDamage;
};
radiatedTrait.register();

val levitatedTrait = ToolTraitBuilder.create("levitated");
levitatedTrait.color = Color.fromHex("ffffff").getIntColor(); 
levitatedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.levitatedTrait.name");
levitatedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.levitatedTrait.desc");
levitatedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target.isPotionActive(<potion:potioncore:slow_fall>)) {
            return newDamage * 1.1f;
        } else {
            target.addPotionEffect(<potion:potioncore:slow_fall>.makePotionEffect(200, 0, false, false));
        }
    }
    return newDamage;
};
levitatedTrait.register();

val amaratsuTrait = ToolTraitBuilder.create("amaratsu");
amaratsuTrait.color = Color.fromHex("ffffff").getIntColor(); 
amaratsuTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.amaratsuTrait.name");
amaratsuTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.amaratsuTrait.desc");
amaratsuTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var mtp as int = ((attacker.world.time + 6000 as long) % 24000 as long) as int;
        if (Math.abs(mtp - 12000) < 5000) {
            return newDamage * (((5000.0f - Math.abs(mtp as float - 12000.0f)) / 20000.0f) + 1.0f) as float;
        }
    }
    return newDamage;
};
amaratsuTrait.register();

val taintedTrait = ToolTraitBuilder.create("tainted");
taintedTrait.color = Color.fromHex("ffffff").getIntColor(); 
taintedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.taintedTrait.name");
taintedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.taintedTrait.desc");
taintedTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var dmg as float = player.maxHealth * 0.13f;
        var source as IDamageSource = IDamageSource.createEntityDamage("chaos", player).setDamageIsAbsolute();
        target.attackEntityFrom(source, dmg);
    }
};
taintedTrait.register();

val erosionTrait = ToolTraitBuilder.create("erosion");
erosionTrait.color = Color.fromHex("ffffff").getIntColor(); 
erosionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.erosionTrait.name");
erosionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.erosionTrait.desc");
erosionTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && isSelected) {
        var player as IPlayer = owner;
        if (Math.random() < 0.01) {
            if (Math.random() < 0.01) {
                if (Math.random() < 0.05) {
                    ToolHelper.breakTool(tool.mutable().native, player.native);
                }
            }
        }
        if (Math.random() < 0.01) {
            if (Math.random() < 0.07) {
                if (Math.random() < 0.333) {
                    player.warpTemporary += 1; 
                } else if (Math.random() < 0.5) {
                    player.warpTemporary += 2;
                } else {
                    player.warpTemporary += 3;
                }
            }
        }
        if (Math.random() < 0.01) {
            if (Math.random() < 0.002) {
                player.health -= 80.0f;
            }
        }
        if (Math.random() < 0.01) {
            if (Math.random() < 0.01) {
                player.addPotionEffect(<potion:champions:injured>.makePotionEffect(200, 0, false, false));
            }
        }
    }
};
erosionTrait.register();

val tdotblTrait = ToolTraitBuilder.create("the_devour_of_the_betweenlands");
tdotblTrait.color = Color.fromHex("ffffff").getIntColor(); 
tdotblTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.tdotblTrait.name");
tdotblTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.tdotblTrait.desc");
tdotblTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.getDimension() == 20) {
            return newDamage * 1.3f;
        }
    }
    return newDamage;
};
tdotblTrait.register();

val tdotbl2Trait = ToolTraitBuilder.create("the_devour_of_the_betweenlands2");
tdotbl2Trait.color = Color.fromHex("ffffff").getIntColor(); 
tdotbl2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.tdotblTrait2.name");
tdotbl2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.tdotblTrait2.desc");
tdotbl2Trait.lowerTrait = ["the_devour_of_the_betweenlands"];
tdotbl2Trait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.getDimension() == 20) {
            return newDamage * 1.4f;
        }
    }
    return newDamage;
};
tdotbl2Trait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && isSelected) {
        var player as IPlayer = owner;
        player.addPotionEffect(<potion:minecraft:speed>.makePotionEffect(1, 3, false, false));
        player.addPotionEffect(<potion:minecraft:water_breathing>.makePotionEffect(1, 0, false, false));
    }
};
tdotbl2Trait.register();

val astralingTrait = ToolTraitBuilder.create("astraling");
astralingTrait.color = Color.fromHex("3cffff").getIntColor(); 
astralingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.astralingTrait.name");
astralingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.astralingTrait.desc");
astralingTrait.register();

val starlight_refinedTrait = ToolTraitBuilder.create("starlight_refined");
starlight_refinedTrait.color = Color.fromHex("ffffff").getIntColor(); 
starlight_refinedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.starlight_refinedTrait.name");
starlight_refinedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.starlight_refinedTrait.desc");
starlight_refinedTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if (!event.silkTouch && event.block.definition.id == "minecraft:iron_ore") {
        event.drops = [<item:additions:star_metal_ore>.weight(1.0f)];
    }
};
starlight_refinedTrait.register();

val ethernalTrait = ToolTraitBuilder.create("ethernal");
ethernalTrait.color = Color.fromHex("ffffff").getIntColor(); 
ethernalTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ethernalTrait.name");
ethernalTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ethernalTrait.desc");
ethernalTrait.register();

val fascicledTrait = ToolTraitBuilder.create("fascicled");
fascicledTrait.color = Color.fromHex("ffffff").getIntColor(); 
fascicledTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fascicledTrait.name");
fascicledTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fascicledTrait.desc");
fascicledTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(player.getItemInSlot(offhand))) {
            if (player.getItemInSlot(offhand).definition.id == "additions:valonitedruse") {
                if (isNull(tool.tag.fascicled)) {
                    player.getItemInSlot(offhand).mutable().shrink(1);
                    tool.mutable().updateTag({fascicled : 1 as int}); 
                    player.sendChat("\u00A7f\u4F60\u7684\u5DE5\u5177\u5DF2\u7ECF\u9644\u7740\u4E86 1 \u679A\u6CD5\u7F57\u94A0\u6676\u7C07\uFF01");  
                } else {
                    var new as int = tool.tag.fascicled as int + 1;
                    var pass as bool = true;
                    if (new > 250) pass = false;
                    if (pass) {
                        player.getItemInSlot(offhand).mutable().shrink(1);
                        tool.mutable().updateTag({fascicled : new as int});
                        player.sendChat("\u00A7f\u4F60\u7684\u5DE5\u5177\u5DF2\u7ECF\u9644\u7740\u4E86 " + new as string + " \u679A\u6CD5\u7F57\u94A0\u6676\u7C07\uFF01");
                    } else {
                        player.sendChat("\u00A7f\u4F60\u7684\u5DE5\u5177\u9644\u7740\u7684\u6CD5\u7F57\u94A0\u6676\u7C07\u6570\u91CF\u5DF2\u8FBE\u5230\u4E0A\u9650\uFF01");
                    }
                }
            }
        }
        if (!isNull(tool.tag.fascicled)) {
            var level as int = tool.tag.fascicled as int;
            var mtp as float = 0.18f * (level as float);
            return newDamage + mtp;
        }
    }
    return newDamage;
};
fascicledTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (!isNull(tool.tag.fascicled)) {
        var level as int = tool.tag.fascicled as int;
        tool.mutable().updateTag({display : {Lore : ["\u7C07\u751F\uFF1A" + level as string + "\u679A"]}});
    }
};
fascicledTrait.register();

val fragmentationTrait = ToolTraitBuilder.create("fragmentation");
fragmentationTrait.color = Color.fromHex("ffffff").getIntColor(); 
fragmentationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fragmentationTrait.name");
fragmentationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fragmentationTrait.desc");
fragmentationTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.05) {
            var random as double = Math.random() as double;
            if (random <= 0.45) {
                player.give(itemUtils.getItem("thebetweenlands:sap_spit"));
            } else if (random <= 0.75) {
                player.give(itemUtils.getItem("mysticalagriculture:valonite_essence"));
            } else if (random <= 0.95) {
                player.give(itemUtils.getItem("thebetweenlands:items_misc:19"));
            } else {
                player.give(itemUtils.getItem("additions:valonitedruse"));
            }
            return newDamage * 0.3f;
        }
    }
    return newDamage;
};
fragmentationTrait.register();

val betweenland_controllerTrait = ToolTraitBuilder.create("betweenland_controller");
betweenland_controllerTrait.color = Color.fromHex("ffffff").getIntColor(); 
betweenland_controllerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.betweenland_controllerTrait.name");
betweenland_controllerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.betweenland_controllerTrait.desc");
betweenland_controllerTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target.definition.id has "betweenland") {
            if (target.isBoss) return newDamage;
            return newDamage * 2.5f;
        }
    }
    return newDamage;
};
betweenland_controllerTrait.register();

val malevolenceTrait = ToolTraitBuilder.create("malevolence");
malevolenceTrait.color = Color.fromHex("ffffff").getIntColor(); 
malevolenceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.malevolenceTrait.name");
malevolenceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.malevolenceTrait.desc");
malevolenceTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.05) {
            player.health -= player.maxHealth * 0.13d;
        }
    }
};
malevolenceTrait.register();

val stackedTrait = ToolTraitBuilder.create("stacked");
stackedTrait.color = Color.fromHex("ffffff").getIntColor(); 
stackedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.stackedTrait.name");
stackedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.stackedTrait.desc");
stackedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var armor as float = player.totalArmorValue as float;
        var mtp as float = 1.0f + armor * 0.005f as float;
        return newDamage * mtp;
    }
    return newDamage;
};
stackedTrait.register();

val extra_healthTrait = ToolTraitBuilder.create("extra_health");
extra_healthTrait.color = Color.fromHex("ffffff").getIntColor(); 
extra_healthTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.extra_healthTrait.name");
extra_healthTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.extra_healthTrait.desc");
extra_healthTrait.onToolDamage = function(trait, tool, unmodifiedAmount, newAmount, holder) {
    if (Math.random() < 0.01) {
        return -1200 as int;
    } else {
        return newAmount;
    }
    return newAmount;
};
extra_healthTrait.register();

val radianceTrait = ToolTraitBuilder.create("radiance");
radianceTrait.color = Color.fromHex("ffffff").getIntColor(); 
radianceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.radianceTrait.name");
radianceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.radianceTrait.desc");
radianceTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var world as IWorld = attacker.world;
        for entity in world.getEntitiesInArea(crafttweaker.util.Position3f.create(((target.x)- 3),((target.y)- 3),((target.z)- 3)),crafttweaker.util.Position3f.create(((target.x)+ 3),((target.y)+ 3),((target.z)+ 3))){
            if (entity instanceof IEntityLivingBase && !entity instanceof IPlayer) {
                var en as IEntityLivingBase = entity;
                if (en.id != target.id) en.attackEntityFrom(<damageSource:MAGIC>, damageDealt * 0.7f);
            }
        }
    }
};
radianceTrait.register();

val ender_lordTrait = ToolTraitBuilder.create("ender_lord");
ender_lordTrait.color = Color.fromHex("ffffff").getIntColor(); 
ender_lordTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ender_lordTrait.name");
ender_lordTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ender_lordTrait.desc");
ender_lordTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase) {
            var entity as IEntityLivingBase = target;
            if ((entity.definition.name has "ender")||(target.definition.name has "Ender")) return newDamage * 2.5f;
        }
    }
    return newDamage;
};
ender_lordTrait.register();

val parasitismTrait = ToolTraitBuilder.create("parasitism");
parasitismTrait.color = Color.fromHex("ffffff").getIntColor(); 
parasitismTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.parasitismTrait.name");
parasitismTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.parasitismTrait.desc");
parasitismTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (isNull(tool.tag.parasitism)) {
            tool.mutable().updateTag({parasitism : 0 as int});
        }
        if (Math.random() < 0.001) {
            var traits as string[] = TicTool.getTraits(tool);
            var traitcounts as int = traits.length as int;
            var count as int = Math.floor((Math.random() as float * traitcounts as float)) as int;
            var choice as string = traits[count];
            if ((TicTool.getTraitColor(tool, "parasitism") != TicTool.getTraitColor(tool, choice)) && (choice != "tool_leveling") && (choice != "parasitism") && (choice != "leveling_durability") && !(choice has "draconic_") && !(choice has "evolved")) {
                var pass as bool = true;
                if (!isNull(tool.tag.parasitismTraits)) {
                    for i in 0 to tool.tag.parasitismTraits.length {
                        if (tool.tag.parasitismTraits[i].name as string == choice) pass = false;
                    }
                }
                if (pass) {
                    TicTool.removeRegisteredTrait(tool, choice);
                    var time as int = tool.tag.parasitism as int + 1;
                    var data as IData = [{name : choice as string}];
                    tool.mutable().updateTag({parasitism : time, parasitismTraits : tool.tag.parasitismTraits.deepUpdate(data, MERGE)});
                }
            }
        }
        if (!isNull(tool.tag.parasitism)) {
            if (tool.tag.parasitism as int >= 20) {
                tool.mutable().updateTag({parasitism : 20});
            }
            var level as int = tool.tag.parasitism as int;
            tool.mutable().updateTag({display : {Lore : ["\u00A7f\u5BC4\u751F\uFF1A" + level as string + "\u7EA7"]}});
        }
        if (!isNull(tool.tag.parasitismTraits)) {
            for i in 0 to tool.tag.parasitismTraits.length {
                for traitid in TicTool.getTraits(tool) {
                    if (tool.tag.parasitismTraits[i].name as string == traitid) {
                        TicTool.removeRegisteredTrait(tool, traitid);
                    }
                }
            }
        }
        var materials as IData = tool.tag.TinkerData.Materials;
        if (isNull(tool.tag.parasitismMats)) {
            tool.mutable().updateTag({parasitismMats : materials});
        }
    }
};
parasitismTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (!isNull(tool.tag.parasitism)) {
        var level as int = tool.tag.parasitism as int;
        var mtp as float = 0.2f * level as float;
        if (!isNull(tool.tag.parasitismMats)) {
            if (tool.tag.TinkerData.Materials as string != tool.tag.parasitismMats as string) {
                return 0.0f;
            }
        }
        return newDamage * (1.0f + mtp);
    }
    return newDamage;
};
parasitismTrait.register();

val sharper_harvestingTrait = ToolTraitBuilder.create("sharper_harvesting");
sharper_harvestingTrait.color = Color.fromHex("ffffff").getIntColor(); 
sharper_harvestingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.sharper_harvestingTrait.name");
sharper_harvestingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.sharper_harvestingTrait.desc");
sharper_harvestingTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var listTools as IItemStack[] = [
            <item:tconstruct:hammer>,
            <item:tconstruct:pickaxe>,
            <item:tconstruct:shovel>,
            <item:tconstruct:excavator>,
        ];
        for listTool in listTools {
            if (listTool.definition.id == tool.definition.id) {
                return newDamage * 1.6f;
            }
        }
    }
    return newDamage;
};
sharper_harvestingTrait.register();

val solemnlamentTrait = ToolTraitBuilder.create("solemnlament");
solemnlamentTrait.color = Color.fromHex("ffffff").getIntColor(); 
solemnlamentTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.solemnlamentTrait.name");
solemnlamentTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.solemnlamentTrait.desc");
solemnlamentTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target instanceof IEntityLivingBase) {
            var entity as IEntityLivingBase = target;
            if (entity.tags has "solemnlament") {
                entity.removeTag("solemnlament");
                entity.attackEntityFrom(<damageSource:MAGIC>, originalDamage * 0.65f);
                return newDamage;
            } else {
                entity.addTag("solemnlament");
                return newDamage * 0.5f;
            }
        }
    }
    return newDamage;
};
solemnlamentTrait.register();

val flyingbutterflyTrait = ToolTraitBuilder.create("flying_butterfly");
flyingbutterflyTrait.color = Color.fromHex("ffffff").getIntColor(); 
flyingbutterflyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.flyingbutterflyTrait.name");
flyingbutterflyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.flyingbutterflyTrait.desc");
flyingbutterflyTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        TicTool.addStat(tool, "MiningSpeed", 15, "butterfly_harvest");
        TicTool.addStat(tool, "AttackSpeedMultiplier", 0.5, "butterfly_attackspeed");
    }
};
flyingbutterflyTrait.register();

function harvestBlock(blockpos as IBlockPos, tool as IItemStack, player as IPlayer) {
    var block as IBlock = player.world.getBlock(blockpos);
    if (!(blockpos.getY() <= 0 || blockpos.getY() >= 256 || player.world.isAirBlock(blockpos))) {
        if (!isNull(tool.tag.Stats.HarvestLevel)) {
            if (tool.tag.Stats.HarvestLevel >= block.definition.harvestLevel) {
                if (block.definition.hardness != -1) {
                    player.world.destroyBlock(blockpos, true);
                }
            }   
        }
    }
}

val fractureTrait = ToolTraitBuilder.create("fracture_refined");
fractureTrait.color = Color.fromHex("ffffff").getIntColor(); 
fractureTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fractureTrait.name");
fractureTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fractureTrait.desc");
fractureTrait.afterBlockBreak = function(trait, tool, world, blockstate, blockPos, miner, wasEffective) {
    if (miner instanceof IPlayer) {
        var player as IPlayer = miner;
        var facing as IFacing = IFacing.getDirectionFromEntityLiving(blockPos, player).opposite();
        for i in 1 to Math.floor(Math.random() * 6) as int {
            if (!(world.isRemote())) {
                harvestBlock(blockPos.getOffset(facing, i), tool, player);
            }
        }
    }
};
fractureTrait.register();

val fracture2Trait = ToolTraitBuilder.create("fracture2");
fracture2Trait.color = Color.fromHex("ffffff").getIntColor(); 
fracture2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fracture2Trait.name");
fracture2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fracture2Trait.desc");
fracture2Trait.lowerTrait = ["fracture_refined"];
fracture2Trait.afterBlockBreak = function(trait, tool, world, blockstate, blockPos, miner, wasEffective) {
    if (miner instanceof IPlayer) {
        var player as IPlayer = miner;
        var facing as IFacing = IFacing.getDirectionFromEntityLiving(blockPos, player).opposite();
        for i in 1 to 6 {
            if (!(world.isRemote())) {
                harvestBlock(blockPos.getOffset(facing, i), tool, player);
            }
        }
    }
};
fracture2Trait.register();

val maze_breakerTrait = ToolTraitBuilder.create("maze_breaker");
maze_breakerTrait.color = Color.fromHex("ffffff").getIntColor(); 
maze_breakerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.maze_breakerTrait.name");
maze_breakerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.maze_breakerTrait.desc");
maze_breakerTrait.getMiningSpeed = function(trait, tool, event) {
    if (event.block.definition.id has "maze_stone") {
        event.newSpeed = event.originalSpeed * 1000.0f;
    }
};
maze_breakerTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if (event.block.definition.id has "maze_stone") {
        ToolHelper.healTool(tool.mutable().native, 17, event.player.native);
    }
};
maze_breakerTrait.register();

val slowdownTrait = ToolTraitBuilder.create("slowdown");
slowdownTrait.color = Color.fromHex("ffffff").getIntColor(); 
slowdownTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.slowdownTrait.name");
slowdownTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.slowdownTrait.desc");
slowdownTrait.register();


function getOverslime(tool as IItemStack) as int {
    if (!isNull(tool.tag."moretcon.overslime".remaining)) {
        return tool.tag."moretcon.overslime".remaining as int;
    }
    return 0;
}

val overdominateTrait = ToolTraitBuilder.create("overdominate");
overdominateTrait.color = Color.fromHex("ffa000").getIntColor(); 
overdominateTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overdominateTrait.name");
overdominateTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overdominateTrait.desc");
overdominateTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var overslime as int = getOverslime(tool) as int;
        if (overslime <= 10000) {
            var mutiplier as float = (Math.sqrt(overslime) / 100) as float;
            return newDamage * (1.0f + mutiplier) as float;
        } else {
            return newDamage * 2.0f;
        }
    }
    return newDamage;
};
overdominateTrait.register();

val wyvernTrait = ToolTraitBuilder.create("wyvern");
wyvernTrait.color = Color.fromHex("ffa000").getIntColor(); 
wyvernTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.wyvernTrait.name");
wyvernTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.wyvernTrait.desc");
wyvernTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (!isNull(entity.definition) && entity.definition.id has "ender_dragon") {
            return newDamage * 2.0f;
        }
    }
    return newDamage;
};
wyvernTrait.register();

val fallenTrait = ToolTraitBuilder.create("fallen");
fallenTrait.color = Color.fromHex("ffa000").getIntColor(); 
fallenTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fallenTrait.name");
fallenTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fallenTrait.desc");
fallenTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (!isNull(entity.definition) && entity.definition.id has "minecraft:wither") {
            return newDamage * 2.0f;
        }
    }
    return newDamage;
};
fallenTrait.register();

val draconicTrait = ToolTraitBuilder.create("draconic");
draconicTrait.color = Color.fromHex("ffa000").getIntColor(); 
draconicTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.draconicTrait.name");
draconicTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.draconicTrait.desc");
draconicTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (!isNull(entity.definition) && entity.definition.id has "ender_dragon") {
            return newDamage * 3.0f;
        }
    }
    return newDamage;
};
draconicTrait.register();

val relifedTrait = ToolTraitBuilder.create("relifed");
relifedTrait.color = Color.fromHex("ffa000").getIntColor(); 
relifedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.relifedTrait.name");
relifedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.relifedTrait.desc");
relifedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (!isNull(entity.definition) && entity.definition.id has "minecraft:wither") {
            return newDamage * 3.0f;
        }
    }
    return newDamage;
};
relifedTrait.register();

val chaoticTrait = ToolTraitBuilder.create("chaotic");
chaoticTrait.color = Color.fromHex("ffa000").getIntColor(); 
chaoticTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.chaoticTrait.name");
chaoticTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.chaoticTrait.desc");
chaoticTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (!isNull(entity.definition) && entity.definition.id has "minecraft:ender_dragon") {
            return newDamage * 4.0f;
        } else if (!isNull(entity.definition) && (entity.definition.id has "draconicevolution" || entity.definition.id == "gct_additions:order_guardian")) {
            return newDamage * 2.0f;
        }
    }
    return newDamage;
};
chaoticTrait.register();

val stormyTrait = ToolTraitBuilder.create("stormy");
stormyTrait.color = Color.fromHex("ffa000").getIntColor(); 
stormyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.stormyTrait.name");
stormyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.stormyTrait.desc");
stormyTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (!isNull(entity.definition) && (entity.definition.id == "minecraft:wither" || entity.definition.id has "witherstormmod")) {
            return newDamage * 4.0f;
        }
    }
    return newDamage;
};
stormyTrait.register();

val orderedTrait = ToolTraitBuilder.create("ordered");
orderedTrait.color = Color.fromHex("ffa000").getIntColor(); 
orderedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.orderedTrait.name");
orderedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.orderedTrait.desc");
orderedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (entity.isBoss) {
            return newDamage * 1.5f;
        }
    }
    return newDamage;
};
orderedTrait.register();

function getEntityBiome(entity as IEntity) as IBiome {
    return entity.world.getBiome(entity.getPosition3f()) as IBiome;
}

//寰球
//§o探索的时光proooooo\n§r你走过的生物群系将强化你的工具！
val globiomeTrait = ToolTraitBuilder.create("globiome");
globiomeTrait.color = Color.fromHex("ffffff").getIntColor(); 
globiomeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.globiomeTrait.name");
globiomeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.globiomeTrait.desc");
globiomeTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        var biome as IBiome = getEntityBiome(player);
        if (isNull(tool.tag.globiome)) {
            var newBiomeSet as IData = [biome.name as string] as IData;
            tool.mutable().updateTag(
                {globiome : newBiomeSet}
            );
        } else {
            var biomesTag as IData = tool.tag.globiome as IData;
            var isNewBiome as bool = true;
            for i in 0 to (biomesTag.length as int) {
                if (biomesTag[i] as string == biome.name) isNewBiome = false;             
            }
            if (isNewBiome) {
                var newBiomeSet as IData = [biome.name as string];
                biomesTag = biomesTag.deepUpdate(newBiomeSet, MERGE);
                tool.mutable().updateTag(
                    {globiome: biomesTag}
                );
            }
        }
    }
};
globiomeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && !isNull(tool.tag.globiome)) {
        var length as int = (tool.tag.globiome as IData).length as int;
        return newDamage * (1.0f + lognum(10, length)) as float;
    }
    return newDamage;
};
globiomeTrait.register();

//游戏难度
//§o快说：谢谢ED！\n§r工具耐久损耗将受到游戏难度加成。
val leveling_durabilityTrait = ToolTraitBuilder.create("leveling_durability");
leveling_durabilityTrait.color = Color.fromHex("ffffff").getIntColor(); 
leveling_durabilityTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.leveling_durabilityTrait.name");
leveling_durabilityTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.leveling_durabilityTrait.desc");
leveling_durabilityTrait.hidden = true;
leveling_durabilityTrait.onToolDamage = function(trait, tool, unmodifiedAmount, newAmount, holder) {
    if (unmodifiedAmount == 0) {
        return 0;
    }
    if (holder instanceof IPlayer && !holder.world.isRemote()) {

        var player as IPlayer = holder;
        var extradamage as int = 0;

        if (!isNull(tool.tag.Energy)) {extradamage = tool.tag.Energy.asInt();}
        if (!isNull(tool.tag.EnergizedEnergy)) {extradamage = tool.tag.EnergizedEnergy.asInt();}
        if (!isNull(tool.tag.FluxedEnergy)) {extradamage = tool.tag.FluxedEnergy.asInt();}
        if (!isNull(tool.tag.EvolvedEnergy)) {extradamage = tool.tag.EvolvedEnergy.asInt();}
        extradamage = (extradamage / 640);

        var difficulty as float = player.shDiff as float;
        var needDamage as int = 1 * Math.max(Math.ceil(Math.sqrt(unmodifiedAmount)), Math.ceil(pow((difficulty / 256), 1.5)));
        
        if (TicTool.hasTrait(tool, "seasonal") && getSeasonalToolSeason(holder.world) == Season.SPRING) {
            return 0;
        }

        if (TicTool.hasTrait(tool, "bedrock")) {
            if (Math.random() < 0.85f) {
                return 0;
            }
            return needDamage;
        }

        if (TicTool.hasTrait(tool, "imitation")) {
            if (!isNull(tool.tag.imitationCount)) {
                var count as int = tool.tag.imitationCount as int;
                if (count > 0) {
                    tool.mutable().updateTag({imitationCount : count - 1});
                    return 0;
                }
            }
        }

        if (TicTool.hasTrait(tool, "ethernal")) {
            return 0;
        }

        if (needDamage > (tool.maxDamage - tool.damage + extradamage)) {
            ToolHelper.breakTool(tool.mutable().native, player.native);
        } else {
            tool.mutable().attemptDamageItemWithEnergy(needDamage, player);
        }
    }
    return 0;
};
leveling_durabilityTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    //Fix the Durablity of Energy Tools
    var newenergy as IData = {};
    var energy = 0;
    if (!isNull(tool.tag.EnergizedEnergy)) {
        energy = tool.tag.EnergizedEnergy.asInt();
        newenergy = {EnergizedEnergy: (energy - 320)};
        if (energy > 320 && tool.damage > 0) {
            tool.mutable().tag.update(tool.tag.deepUpdate(newenergy, {EnergizedEnergy: OVERWRITE}));
            tool.mutable().damageItem(-1,owner);
        }
    }
    if (!isNull(tool.tag.FluxedEnergy)) {
        energy = tool.tag.FluxedEnergy.asInt();
        newenergy = {FluxedEnergy: (energy - 320)};
        if (energy > 320 && tool.damage > 0) {
            tool.mutable().tag.update(tool.tag.deepUpdate(newenergy, {FluxedEnergy: OVERWRITE}));
            tool.mutable().damageItem(-1,owner);
        }
    }
    if (!isNull(tool.tag.EvolvedEnergy)) {
        energy = tool.tag.EvolvedEnergy.asInt();
        newenergy = {EvolvedEnergy: (energy - 320)};
        if (energy > 320 && tool.damage > 0) {
            tool.mutable().tag.update(tool.tag.deepUpdate(newenergy, {EvolvedEnergy: OVERWRITE}));
            tool.mutable().damageItem(-1,owner);
        }
    }
};
leveling_durabilityTrait.register();

//倒置
//§o啊？彩蛋！\n§r攻击时使敌人翻转，对翻转的目标造成更高伤害！
val turning_downTrait = ToolTraitBuilder.create("turning_down");
turning_downTrait.color = Color.fromHex("ffffff").getIntColor(); 
turning_downTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.turning_downTrait.name");
turning_downTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.turning_downTrait.desc");
turning_downTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && !(target instanceof IPlayer)) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.1f && !target.hasCustomName) {
            target.setCustomName("Dinnerbone");
        }
        if (Math.random() < 0.05f && target.hasCustomName) {
            if (target.customName as string == "Dinnerbone") target.setCustomName("");
        }
    }
};
turning_downTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && !(target instanceof IPlayer) && target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        var player as IPlayer = attacker;
        if (target.hasCustomName) {
            if (target.customName as string == "Dinnerbone") {
                return newDamage * 1.65f;
            }
        }
    }
    return newDamage;
};
turning_downTrait.register();

//终了结束
//§o都停下来！\n§r削减对手的护甲！
val finiteTrait = ToolTraitBuilder.create("finite");
finiteTrait.color = Color.fromHex("ffffff").getIntColor(); 
finiteTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.finiteTrait.name");
finiteTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.finiteTrait.desc");
finiteTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && !(target instanceof IPlayer)) {
        var player as IPlayer = attacker;
        var maxArmorBase as int = target.getAttribute("generic.armor").getBaseValue() as int;
        if (maxArmorBase >= 10) {
            target.getAttribute("generic.armor").setBaseValue(0.85d * maxArmorBase as double);
        }
    }
};
finiteTrait.register();

function harvestBlockIfSame(blockposHarvest as IBlockPos, blockposCompare as IBlockPos, tool as IItemStack, player as IPlayer) {
    var block1 as IBlock = player.world.getBlock(blockposHarvest);
    var block2 as IBlock = player.world.getBlock(blockposCompare);
    if (block1.definition.id == block2.definition.id) {
        harvestBlock(blockposHarvest, tool, player);
    }
}

//并联
//§o啥？你故意的吧？\n§r挖掘方块时，可以挖掉其周围的同种方块。
val parallelingTrait = ToolTraitBuilder.create("paralleling");
parallelingTrait.color = Color.fromHex("ffffff").getIntColor(); 
parallelingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.parallelingTrait.name");
parallelingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.parallelingTrait.desc");
parallelingTrait.afterBlockBreak = function(trait, tool, world, blockstate, blockPos, miner, wasEffective) {
    if (miner instanceof IPlayer) {
        var player as IPlayer = miner;
        if (!(world.isRemote())) {
            harvestBlockIfSame(blockPos.getOffset(IFacing.north(), 1), blockPos, tool, player);
            harvestBlockIfSame(blockPos.getOffset(IFacing.south(), 1), blockPos, tool, player);
            harvestBlockIfSame(blockPos.getOffset(IFacing.east(), 1), blockPos, tool, player);
            harvestBlockIfSame(blockPos.getOffset(IFacing.west(), 1), blockPos, tool, player);
            harvestBlockIfSame(blockPos.getOffset(IFacing.up(), 1), blockPos, tool, player);
            harvestBlockIfSame(blockPos.getOffset(IFacing.down(), 1), blockPos, tool, player);            
        }
    }
};
parallelingTrait.register();

//万象
//§o兼收并蓄。\n§r对于非原版的生物和方块作用效果更好。
val panoramaTrait = ToolTraitBuilder.create("panorama");
panoramaTrait.color = Color.fromHex("ffffff").getIntColor(); 
panoramaTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.panoramaTrait.name");
panoramaTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.panoramaTrait.desc");
panoramaTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(target.definition)) {
            if (target.definition.id.split(":")[0] != "minecraft") {
                return newDamage * 1.3f;
            }
        }
    }
    return newDamage;
};
panoramaTrait.getMiningSpeed = function(trait, tool, event) {
    val player as IPlayer = event.player;
    if (event.block.definition.id.split(":")[0] != "minecraft") {
        event.newSpeed = event.originalSpeed * 1.5f;
    }
};
panoramaTrait.register();

//基石
//§o它如基岩一般！\n§r你的工具仅会有20%几率消耗耐久。
val bedrockTrait = ToolTraitBuilder.create("bedrock");
bedrockTrait.color = Color.fromHex("ffffff").getIntColor(); 
bedrockTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.bedrockTrait.name");
bedrockTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.bedrockTrait.desc");
bedrockTrait.register();

val pureTrait = ToolTraitBuilder.create("pure");
pureTrait.color = Color.fromHex("ffffff").getIntColor();
pureTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.pureTrait.name");
pureTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.pureTrait.desc");
pureTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.health <= 1.2f) return newDamage * 3.0f;
    }
    return newDamage;
};
pureTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && isSelected) {
        var player as IPlayer = owner;
        if (player.health > 1.0f) player.health = 1.0f;
    }
};
pureTrait.register();
events.onEntityLivingHeal(function(event as EntityLivingHealEvent) {
    if (event.entityLivingBase instanceof IPlayer) {
        var player as IPlayer = event.entityLivingBase;
        if (!isNull(player.currentItem)) {
            if (TicTool.hasTrait(player.currentItem, "pure") || TicTool.hasTrait(player.offHandHeldItem, "pure")) {
                event.cancel();
            }
        }
    }
});

val unshapedTrait = ToolTraitBuilder.create("unshaped");
unshapedTrait.color = Color.fromHex("ffffff").getIntColor(); 
unshapedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.unshapedTrait.name");
unshapedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.unshapedTrait.desc");
unshapedTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (player.getDimension() == 20) {
            ToolHelper.healTool(tool.mutable().native, 1, player.native);
        }
    }
};
unshapedTrait.register();


val overattackTrait = ToolTraitBuilder.create("overattack");
overattackTrait.color = Color.fromHex("ffffff").getIntColor(); 
overattackTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overattackTrait.name");
overattackTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overattackTrait.desc");
overattackTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && tool.hasOverslime()) {
        var player as IPlayer = attacker;
        if (tool.getOverslime() >= 15 && Math.random() < 0.2f && !target.isBoss) {
            tool.mutable().removeOverslime(15);
            var dmg as float = originalDamage * 0.1f;
            var source as IDamageSource = IDamageSource.createIndirectMagicDamage(player);
            target.attackEntityFrom(source, dmg);
            return newDamage * 0.9f;
        }
    }
    return newDamage;
};
overattackTrait.register();

val overarmyTrait = ToolTraitBuilder.create("overarmy");
overarmyTrait.color = Color.fromHex("ffffff").getIntColor(); 
overarmyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overarmyTrait.name");
overarmyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overarmyTrait.desc");
overarmyTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && tool.hasOverslime()) {
        var player as IPlayer = attacker;
        var count as int = 0;
        for counter in TicTool.getArmorTraits(player) {
            if (counter == "moretcon.overslime") count += 1;
        }
        return newDamage * (1.0f + 0.3f * count as float) as float;
    }
    return newDamage;
};
overarmyTrait.register();

val overbreakTrait = ToolTraitBuilder.create("overbreak");
overbreakTrait.color = Color.fromHex("ffffff").getIntColor(); 
overbreakTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overbreakTrait.name");
overbreakTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overbreakTrait.desc");
overbreakTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && tool.hasOverslime()) {
        var player as IPlayer = owner;
        if (!isNull(tool.tag.Stats.Broken) && isNull(tool.tag.overbreak)) {
            if (tool.tag.Stats.Broken as byte == 0 as byte) {
                tool.mutable().updateTag({overbreak : 1 as byte});
                TicTool.addStat(tool, "FreeModifiers", 2, "overbreak");
            }
        }
    }
};
overbreakTrait.register();

val overmeltTrait = ToolTraitBuilder.create("overmelt");
overmeltTrait.color = Color.fromHex("ffffff").getIntColor(); 
overmeltTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overmeltTrait.name");
overmeltTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overmeltTrait.desc");
overmeltTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && tool.hasOverslime()) {
        var player as IPlayer = attacker;
        if (target.definition.id.toLowerCase() has "slime") {
            tool.mutable().removeOverslime(2);
            return newDamage * 2.5f;
        }
    }
    return newDamage;
};
overmeltTrait.register();

val overglueTrait = ToolTraitBuilder.create("overglue");
overglueTrait.color = Color.fromHex("ffffff").getIntColor(); 
overglueTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.overglueTrait.name");
overglueTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.overglueTrait.desc");
overglueTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && tool.hasOverslime()) {
        var player as IPlayer = attacker;
        tool.mutable().removeOverslime(8);
        target.addPotionEffect(<potion:potioncore:weight>.makePotionEffect(100, 4, false, false));
    }
};
overglueTrait.register();

val enhancedTrait = ToolTraitBuilder.create("enhanced");
enhancedTrait.color = Color.fromHex("ffffff").getIntColor(); 
enhancedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.enhancedTrait.name");
enhancedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.enhancedTrait.desc");
enhancedTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    TicTool.addStat(tool, "FreeModifiers", 2, "enhanced");
};
enhancedTrait.register();

val loveTrait = ToolTraitBuilder.create("love");
loveTrait.color = Color.fromHex("ffffff").getIntColor(); 
loveTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.loveTrait.name");
loveTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.loveTrait.desc");
loveTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && isSelected) {
        var player as IPlayer = owner;
        player.addPotionEffect(<potion:potioncore:love>.makePotionEffect(5, 0, false, false));
    }
};
loveTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        target.addPotionEffect(<potion:potioncore:love>.makePotionEffect(200, 0, false, false));
    }
};
loveTrait.register();

val wavecrestTrait = ToolTraitBuilder.create("wavecrest");
wavecrestTrait.color = Color.fromHex("ffffff").getIntColor(); 
wavecrestTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.wavecrestTrait.name");
wavecrestTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.wavecrestTrait.desc");
wavecrestTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var traits as string[] = [];
        var materialList = TinkerUtil.getMaterialsFromTagList(TagUtil.getBaseMaterialsTagList(tool.native));
        for material in materialList {
            for trait in material.getAllTraitsForStats("head") {
                traits += trait.getIdentifier();
            }
        }
        if (traits.length == 0) return newDamage;
        var maxCounter as int = 0;
        for id in traits {
            var counter as int = 0;
            for checker in traits {
                if (id == checker) counter += 1;
            }
            if (counter > maxCounter) maxCounter = counter;
        }
        if (maxCounter == 1) maxCounter = 0;
        return newDamage * (pow(1.7, maxCounter) as float) as float;
    }
    return newDamage;
};
wavecrestTrait.register();

val wavetroughTrait = ToolTraitBuilder.create("wavetrough");
wavetroughTrait.color = Color.fromHex("ffffff").getIntColor(); 
wavetroughTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.wavetroughTrait.name");
wavetroughTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.wavetroughTrait.desc");
wavetroughTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var player as IPlayer = attacker;
        var entity as IEntityLivingBase = target;
        if (target.health >= target.maxHealth * 0.5f) {
            return newDamage * 1.5f;
        }
    }
    return newDamage;
};
wavetroughTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var player as IPlayer = attacker;
        var entity as IEntityLivingBase = target;
        if (target.health <= 0 && player.health <= target.maxHealth * 0.5f) {
            player.heal(8.0f);
        }
    }
};
wavetroughTrait.register();

val polarizationTrait = ToolTraitBuilder.create("polarization");
polarizationTrait.color = Color.fromHex("ffffff").getIntColor(); 
polarizationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.polarizationTrait.name");
polarizationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.polarizationTrait.desc");
polarizationTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var mtp as float = 1.0f;
        if (Math.random() < 0.05f) {
            mtp -= 0.15f;
            target.attackEntityFrom(crafttweaker.damage.IDamageSource.FALL().setDamageIsAbsolute(), originalDamage * 0.15f);
        }
        if (Math.random() < 0.05f) {
            mtp -= 0.15f;
            target.attackEntityFrom(crafttweaker.damage.IDamageSource.IN_FIRE().setDamageIsAbsolute(), originalDamage * 0.15f);
        }
        if (Math.random() < 0.05f) {
            mtp -= 0.15f;
            target.attackEntityFrom(crafttweaker.damage.IDamageSource.MAGIC().setDamageIsAbsolute(), originalDamage * 0.15f);
        }
        if (Math.random() < 0.05f) {
            mtp -= 0.15f;
            target.attackEntityFrom(crafttweaker.damage.IDamageSource.OUT_OF_WORLD().setDamageIsAbsolute(), originalDamage * 0.15f);
        }
        if (Math.random() < 0.05f) {
            mtp -= 0.15f;
            target.attackEntityFrom(crafttweaker.damage.IDamageSource.FIREWORKS().setDamageIsAbsolute(), originalDamage * 0.15f);
        }
        return newDamage * mtp as float;
    }
    return newDamage;
};
polarizationTrait.register();

val emberTrait = ToolTraitBuilder.create("ember");
emberTrait.color = Color.fromHex("ffffff").getIntColor(); 
emberTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.emberTrait.name");
emberTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.emberTrait.desc");
emberTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var mtp as float = (tool.damage as float / tool.maxDamage as float) as float / 2.0f;
        return newDamage * (1.0f + mtp);
    }
    return newDamage;
};
emberTrait.register();

val rekindledTrait = ToolTraitBuilder.create("rekindled");
rekindledTrait.color = Color.fromHex("ffffff").getIntColor(); 
rekindledTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.rekindledTrait.name");
rekindledTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.rekindledTrait.desc");
rekindledTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && isSelected) {
        var player as IPlayer = owner;
        if (player.isBurning) {
            var dura as int = tool.maxDamage / 100 as int;
            ToolHelper.healTool(tool.mutable().native, dura, player.native);
        }
    }
};
rekindledTrait.register();

val burn_bridgesTrait = ToolTraitBuilder.create("burn_bridges");
burn_bridgesTrait.color = Color.fromHex("ffffff").getIntColor(); 
burn_bridgesTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.burn_bridgesTrait.name");
burn_bridgesTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.burn_bridgesTrait.desc");
burn_bridgesTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if ((player.health / player.maxHealth) <= (target.health / target.maxHealth)) {
            return newDamage * 1.4f;
        }
    }
    return newDamage;
};
burn_bridgesTrait.register();

val world_beginningTrait = ToolTraitBuilder.create("world_beginning");
world_beginningTrait.color = Color.fromHex("ffffff").getIntColor(); 
world_beginningTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.world_beginningTrait.name");
world_beginningTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.world_beginningTrait.desc");
world_beginningTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (player.isPotionActive(<potion:contenttweaker:worldguard>)) {
            return newDamage * 1.35f;
        }
    }
    return newDamage;
};
world_beginningTrait.register();

val six_art_internetTrait = ToolTraitBuilder.create("six_art_internet");
six_art_internetTrait.color = Color.fromHex("ffffff").getIntColor(); 
six_art_internetTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.six_art_internetTrait.name");
six_art_internetTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.six_art_internetTrait.desc");
six_art_internetTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer && !owner.world.isRemote()) {
        var player as IPlayer = owner;
        if (isNull(tool.tag.sixArt)) {
            tool.mutable().updateTag({sixArt : {
                classic : 0 as int,
                simp : 0 as int,
                triggered : 0 as int,
                schadenfreude : 0 as int,
                numb : 0 as int,
                cracked : 0 as int,
                win : 0 as byte
            }});
        } else if (
            tool.tag.sixArt.classic as int > 0 &&
            tool.tag.sixArt.simp as int > 0 &&
            tool.tag.sixArt.triggered as int > 0 &&
            tool.tag.sixArt.schadenfreude as int > 0 &&
            tool.tag.sixArt.numb as int > 0 &&
            tool.tag.sixArt.cracked as int > 0
        ) {
            tool.mutable().updateTag({sixArt : {win : 1 as byte}});
        } else {
            tool.mutable().updateTag({sixArt : {win : 0 as byte}});
        }
        if (isSelected && !isNull(tool.tag.sixArt)) {
            var artTag as IData = tool.tag.sixArt;
            var displayString as string = (
                (artTag.classic as int > 0 ? "§a" : "§c") + "[典] " +
                (artTag.simp as int > 0 ? "§a" : "§c") + "[孝] " +
                (artTag.triggered as int > 0 ? "§a" : "§c") + "[急] " +
                (artTag.schadenfreude as int > 0 ? "§a" : "§c") + "[乐] " +
                (artTag.numb as int > 0 ? "§a" : "§c") + "[麻] " +
                (artTag.cracked as int > 0 ? "§a" : "§c") + "[蚌] " +
                (artTag.win as byte == 1 as byte ? "§a✔" : "§c✖")
            ) as string;
            player.sendStatusMessage(displayString);
        }
    }
};
six_art_internetTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && !attacker.world.isRemote()) {
        var player as IPlayer = attacker;
        var amplifier as float = 1.0f;
        if (!isNull(tool.tag.sixArt)) {
            var artTag as IData = tool.tag.sixArt;
            //赢---------------------------------
            if (artTag.win as byte == 1 as byte) {
                amplifier *= 3.0f;
                player.sendChat("§a赢！");
            }
            //典---------------------------------
            if (artTag.classic as int > 0) {
                tool.mutable().updateTag({sixArt : {classic : artTag.classic as int - 1}});
                if (target.isPotionActive(<potion:minecraft:weakness>)) {
                    var amp as int = target.getActivePotionEffect(<potion:minecraft:weakness>).amplifier;
                    if (Math.random() < 0.2f) {
                        target.addPotionEffect(<potion:minecraft:weakness>.makePotionEffect(60, amp + 1, false, false));
                    } else {
                        target.addPotionEffect(<potion:minecraft:weakness>.makePotionEffect(60, amp, false, false));
                    }
                } else {
                    target.addPotionEffect(<potion:minecraft:weakness>.makePotionEffect(60, 0, false, false));
                }
            } else if (Math.random() < 0.15f) {
                tool.mutable().updateTag({sixArt : {classic : 8 as int}});
            }
            //孝---------------------------------
            if (artTag.simp as int > 0) {
                tool.mutable().updateTag({sixArt : {simp : artTag.simp as int - 1}});
                var pass as bool = false;
                for potionActive in target.activePotionEffects {
                    if (potionActive.potion.isBeneficial) {
                        pass = true;
                        target.removePotionEffect(potionActive.potion);
                        break;
                    }
                }
                if (!pass) {
                    amplifier *= 1.2f;
                }
            } else if (Math.random() < 0.15f) {
                tool.mutable().updateTag({sixArt : {simp : 8 as int}});
            }
            //急---------------------------------
            if (artTag.triggered as int > 0) {
                tool.mutable().updateTag({sixArt : {triggered : artTag.triggered as int - 1}});
                if (target.isPotionActive(<potion:potioncore:vulnerable>)) {
                    var amp as int = target.getActivePotionEffect(<potion:potioncore:vulnerable>).amplifier;
                    if (Math.random() < 0.2f) {
                        target.addPotionEffect(<potion:potioncore:vulnerable>.makePotionEffect(60, amp + 1, false, false));
                    } else {
                        target.addPotionEffect(<potion:potioncore:vulnerable>.makePotionEffect(60, amp, false, false));
                    }
                } else {
                    target.addPotionEffect(<potion:potioncore:vulnerable>.makePotionEffect(60, 0, false, false));
                }
            } else if (Math.random() < 0.15f) {
                tool.mutable().updateTag({sixArt : {triggered : 8 as int}});
            }
            //乐---------------------------------
            if (artTag.schadenfreude as int > 0) {
                tool.mutable().updateTag({sixArt : {schadenfreude : artTag.schadenfreude as int - 1}});
                if (player.isPotionActive(<potion:minecraft:regeneration>)) {
                    var amp as int = player.getActivePotionEffect(<potion:minecraft:regeneration>).amplifier;
                    if (Math.random() < 0.2f && amp <= 3) {
                        player.addPotionEffect(<potion:minecraft:regeneration>.makePotionEffect(60, amp + 1, false, false));
                    } else {
                        player.addPotionEffect(<potion:minecraft:regeneration>.makePotionEffect(60, amp, false, false));
                    }
                } else {
                    player.addPotionEffect(<potion:minecraft:regeneration>.makePotionEffect(60, 0, false, false));
                }
            } else if (Math.random() < 0.15f) {
                tool.mutable().updateTag({sixArt : {schadenfreude : 8 as int}});
            }
            //麻---------------------------------
            if (artTag.numb as int > 0) {
                tool.mutable().updateTag({sixArt : {numb : artTag.numb as int - 1}});
                if (target.isPotionActive(<potion:tiths:paralysed>)) {
                    amplifier *= 1.2f;
                } else {
                    target.addPotionEffect(<potion:tiths:paralysed>.makePotionEffect(60, 0, false, false));
                }
            } else if (Math.random() < 0.15f) {
                tool.mutable().updateTag({sixArt : {numb : 8 as int}});
            }
            //蚌---------------------------------
            if (artTag.cracked as int > 0) {
                tool.mutable().updateTag({sixArt : {cracked : artTag.cracked as int - 1}});
                amplifier *= 1.5f;
            } else if (Math.random() < 0.15f) {
                tool.mutable().updateTag({sixArt : {cracked : 8 as int}});
            }
            return newDamage * amplifier as float;
        }
        return newDamage;
    }
    return newDamage;
};
six_art_internetTrait.register();

val abstractTrait = ToolTraitBuilder.create("abstract");
abstractTrait.color = Color.fromHex("ffffff").getIntColor(); 
abstractTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.abstractTrait.name");
abstractTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.abstractTrait.desc");
abstractTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if ([1, 4, 7] as int[] has ((originalDamage * 10.0f) as int % 10)) {
            return newDamage * 0.5f;
        } else {
            return newDamage;
        }
    }
    return newDamage;
};
abstractTrait.register();

val chomperTrait = ToolTraitBuilder.create("chomper");
chomperTrait.color = Color.fromHex("ffffff").getIntColor();
chomperTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.chomperTrait.name");
chomperTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.chomperTrait.desc");
chomperTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        var pos as IBlockPos = player.position;
        if (world.getWorldTime() % 100 == 0) {
            var counter as int = 0;
            for i in -3 to 4 {
                for j in -3 to 4 {
                    for k in -1 to 2 {
                        if (world.getBlock(pos.north(i).east(j).up(k)).definition.id has "minecraft:red_flower") counter += 1;
                    }
                }
            }
            tool.mutable().updateTag({chomper : counter as int});
        }
    }
};
chomperTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.chomper)) {
            var flower as int = tool.tag.chomper as int;
            if (flower >= 30) flower = 30;
            return newDamage * (1.0f + (Math.sqrt(flower as float) as float / Math.sqrt(30.0f) as float) as float);
        }
        return newDamage;
    }
    return newDamage;
};
chomperTrait.register();

val wight_rejectionTrait = ToolTraitBuilder.create("wight_rejection");
wight_rejectionTrait.color = Color.fromHex("ffffff").getIntColor(); 
wight_rejectionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.wight_rejectionTrait.name");
wight_rejectionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.wight_rejectionTrait.desc");
wight_rejectionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && !(target instanceof IPlayer) && !attacker.world.isRemote()) {
        var player as IPlayer = attacker;
        var world as IWorld = player.world;
        var counter as int = 0;
        for entity in world.getEntitiesInArea(player.position.north(7).east(7).up(7), player.position.south(7).west(7).down(7)) {
            if (!isNull(entity.definition)) {
                if (entity.definition.id has "wight") {
                    var entityLivingBase as IEntityLivingBase = entity;
                    entityLivingBase.revengeTarget = target;
                    counter += 1;
                }
            }
        }
        if (counter == 0) {
            return newDamage * 1.1f;
        }
    }
    return newDamage;
};
wight_rejectionTrait.register();

val calamityTrait = ToolTraitBuilder.create("calamity");
calamityTrait.color = Color.fromHex("ffffff").getIntColor(); 
calamityTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.calamityTrait.name");
calamityTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.calamityTrait.desc");
calamityTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (Math.random() < 0.3f) {
            target.addPotionEffect(<potion:potioncore:curse>.makePotionEffect(1, 0, false, false));
        }
    }
    return newDamage;
};
calamityTrait.register();

val rift_recoveryTrait = ToolTraitBuilder.create("rift_recovery");
rift_recoveryTrait.color = Color.fromHex("ffffff").getIntColor(); 
rift_recoveryTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.rift_recoveryTrait.name");
rift_recoveryTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.rift_recoveryTrait.desc");
rift_recoveryTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var world as IWorld = player.world;
        if (world.dimension == 20 && BetweenlandsWorldStorage.forWorld(world.native).getEnvironmentEventRegistry().rift.isActive()) {
            if (!isNull(player.native.getCapability(CapabilityRegistry.CAPABILITY_DECAY, null))) {
                var cap as IDecayCapability = player.native.getCapability(CapabilityRegistry.CAPABILITY_DECAY, null);
                var decayLevel as int = cap.getDecayStats().getDecayLevel() as int;
                if (decayLevel >= 15) {
                    var addition as int = (Math.random() * 3.0f + 1.0f) as int;
                    if (!isNull(tool.tag.riftRecovery)) {
                        var currentPoint as int = tool.tag.riftRecovery as int;
                        tool.mutable().updateTag({riftRecovery : currentPoint + addition as int});
                    } else {
                        tool.mutable().updateTag({riftRecovery : addition as int});
                    }
                }
            }
        }
    }
    return newDamage;
};
rift_recoveryTrait.extraInfo = function(trait, tool, data) {
    if (!isNull(tool.tag.riftRecovery)) {
        var point as int = tool.tag.riftRecovery as int;
        return ["裂痕能量: " + point as string] as string[];
    }
    return [] as string[];
};
rift_recoveryTrait.register();

val octibladeTrait = ToolTraitBuilder.create("octiblade");
octibladeTrait.color = Color.fromHex("ffffff").getIntColor(); 
octibladeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.octibladeTrait.name");
octibladeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.octibladeTrait.desc");
octibladeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        var player as IPlayer = attacker;
        var entity as IEntityLivingBase = target;
        if (!isNull(player.native.getCapability(CapabilityRegistry.CAPABILITY_DECAY, null))) {
            var cap as IDecayCapability = player.native.getCapability(CapabilityRegistry.CAPABILITY_DECAY, null);
            var decayLevel as int = cap.getDecayStats().getDecayLevel() as int;
            entity.attackEntityFrom(IDamageSource.createEntityDamage("FIRE", player).setDamageIsAbsolute(), newDamage * (decayLevel as float / 100.0f) as float * 3.0f);
            return newDamage * (1.0f - (decayLevel as float / 100.0f) as float) as float;
        }
    }
    return newDamage;
};
octibladeTrait.register();

val spikyTrait = ToolTraitBuilder.create("spiky");
spikyTrait.color = Color.fromHex("ffffff").getIntColor(); 
spikyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.spikyTrait.name");
spikyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.spikyTrait.desc");
spikyTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var position as IBlockPos = target.position;
        var world as IWorld = player.world;
        if (Math.random() < 0.15f) {
            <entity:db:hiero_spike>.spawnEntity(world, position.down(1));
        }
    }   
};
spikyTrait.register();

var machineLevelMap as float[int] = {
    1 : 0.02f,
    2 : 0.05f,
    3 : 0.12f,
    4 : 0.3f,
    5 : 0.65f,
    6 : 1.5f,
    0 : 0.0f
};

var machineFlopMap as int[int] = {
    1 : 1,
    2 : 2,
    3 : 4,
    4 : 8,
    5 : 16,
    6 : 32,
    0 : 0
};

val flops_coreTrait = ToolTraitBuilder.create("flops_core");
flops_coreTrait.color = Color.fromHex("ffffff").getIntColor(); 
flops_coreTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.flops_coreTrait.name");
flops_coreTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.flops_coreTrait.desc");
flops_coreTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var durability as int = ToolHelper.getMaxDurability(tool.native);
        var flops as int = (Math.log10(durability as double) * 10.0d) as int;
        tool.mutable().updateTag({flopsMax : flops as int});
        if (world.time % 200 == 0 && world.dimension == 0) {
            checkFlops(tool, world);
        } else if (world.time % 200 == 100) {
            if (!isNull(tool.tag.flopMachines)) {
                var MachineDataList as IData = tool.tag.flopMachines;
                var modifier as float = 1.0f;
                var flop as int = 0;
                for MachineData in MachineDataList.asList() {
                    var machineLevel as int = MachineData.level as int;
                    var isWorking as bool = MachineData.isWorking as bool;
                    if (isWorking) {
                        modifier += (machineLevelMap[machineLevel] as float * 2.0f) as float;
                    } else {
                        modifier += (machineLevelMap[machineLevel] as float) as float;
                    }
                    flop += machineFlopMap[machineLevel] as int;
                }
                tool.mutable().updateTag({flopsCurrent : flop as int, flopsModifier : modifier as float});
            }
        }
    }
};
flops_coreTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.flopsCurrent) && !isNull(tool.tag.flopsMax) && !isNull(tool.tag.flopsModifier)) {
            var currentFlops as int = tool.tag.flopsCurrent as int;
            var maxFlops as int = tool.tag.flopsMax as int;
            var modifier as float = tool.tag.flopsModifier as float;
            if (currentFlops <= maxFlops) {
                return newDamage * (modifier * 0.75f) as float;
            } else {
                player.sendStatusMessage("§c算力溢出！");
                return 0.0f;
            }
        }
    }
    return newDamage;
};
flops_coreTrait.extraInfo = function(trait, tool, data) {
    var result as string[] = [];
    if (!isNull(tool.tag.flopsCurrent) && !isNull(tool.tag.flopsMax) && !isNull(tool.tag.flopsModifier)) {
        var currentFlops as int = tool.tag.flopsCurrent as int;
        var maxFlops as int = tool.tag.flopsMax as int;
        var modifier as float = tool.tag.flopsModifier as float;
        result += "算力已用: §" + (currentFlops <= maxFlops ? "a" : "c") + currentFlops + " §3TFlops";
        result += "算力总量: §a" + maxFlops + " §3TFlops";
        result += "当前倍率: §a" + (modifier * 0.75f);
    } else {
        result += "算力已用: §a0 §3TFlops";
        result += "算力总量: §a0 §3TFlops";
        result += "当前倍率: §a0.5";
    }
    return result;
};
flops_coreTrait.register();

val alcrystryTrait = ToolTraitBuilder.create("alcrystry");
alcrystryTrait.color = Color.fromHex("ffffff").getIntColor(); 
alcrystryTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.alcrystryTrait.name");
alcrystryTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.alcrystryTrait.desc");
alcrystryTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if (!event.silkTouch) {
        var block as IBlock = event.block;
        if (!isNull(itemUtils.getItem(block.definition.id, block.meta))) {
            var blockItemmed as IItemStack = itemUtils.getItem(block.definition.id, block.meta);
            if (!isNull(furnace.getSmeltingResult(blockItemmed))) {
                var smeltedItem as IItemStack = furnace.getSmeltingResult(blockItemmed);
                if (!(isNull(smeltedItem.ores) || smeltedItem.ores.length == 0)) {
                    var pass as bool = false;
                    for od in smeltedItem.ores {
                        if (od.name has "ingot" && !(od.name has "Draconium")) {
                            pass = true;
                            break;
                        }
                    }
                    if (pass) {
                        event.drops = [smeltedItem * 3];
                    }
                }
            }
        }
    }
};
alcrystryTrait.register();

val alcrystry_weakTrait = ToolTraitBuilder.create("alcrystry_weak");
alcrystry_weakTrait.color = Color.fromHex("ffffff").getIntColor(); 
alcrystry_weakTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.alcrystry_weakTrait.name");
alcrystry_weakTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.alcrystry_weakTrait.desc");
alcrystry_weakTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if (!event.silkTouch) {
        var block as IBlock = event.block;
        if (!isNull(itemUtils.getItem(block.definition.id, block.meta))) {
            var blockItemmed as IItemStack = itemUtils.getItem(block.definition.id, block.meta);
            if (!isNull(furnace.getSmeltingResult(blockItemmed))) {
                var smeltedItem as IItemStack = furnace.getSmeltingResult(blockItemmed);
                if (!(isNull(smeltedItem.ores) || smeltedItem.ores.length == 0)) {
                    var pass as bool = false;
                    for od in smeltedItem.ores {
                        if (od.name has "ingot" && !(od.name has "Draconium")) {
                            pass = true;
                            break;
                        }
                    }
                    if (pass) {
                        event.drops = [smeltedItem * (1 + (Math.random() < 0.5f ? 1 : 0) as int)];
                    }
                }
            }
        }
    }
};
alcrystry_weakTrait.register();

val subspaceTrait = ToolTraitBuilder.create("subspace");
subspaceTrait.color = Color.fromHex("ffffff").getIntColor(); 
subspaceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.subspaceTrait.name");
subspaceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.subspaceTrait.desc");
subspaceTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var world as IWorld = attacker.world;
        for manaItem in getManaBaublesAndItems(player) {
            if (IManaItemHandler.requestManaExactForTool(manaItem, player, 600, true)) {
                var damage as float = ToolHelper.getActualAttack(tool.native);
                SubspaceHelper.summonSubspaceFromPlayerWithEffect(player.world.native, player.native, damage);
                if (Math.random() < 0.2f && TicTool.hasTrait(tool, "power_of_herrscher") && !world.remote) {
                    var centerPos as IBlockPos = target.position;
                    var targetX as float = centerPos.x as float;
                    var targetY as float = centerPos.y as float;
                    var targetZ as float = centerPos.z as float;
                    val root3 as float = Math.sqrt(3.0f) as float;
                    world.catenation().run(function(world, context) {
                        SubspaceHelper.summonSubspaceWithEffect(world.native, player.native, targetX + 2.0f, targetY + 2.0f, targetZ, targetX, targetY, targetZ, damage * 2.0f);
                    }).sleep(4).then(function(world, context) {
                        SubspaceHelper.summonSubspaceWithEffect(world.native, player.native, targetX + 1.0f, targetY + 2.0f, targetZ + root3, targetX, targetY, targetZ, damage * 2.0f);
                    }).sleep(4).then(function(world, context) {
                        SubspaceHelper.summonSubspaceWithEffect(world.native, player.native, targetX - 1.0f, targetY + 2.0f, targetZ + root3, targetX, targetY, targetZ, damage * 2.0f);
                    }).sleep(4).then(function(world, context) {
                        SubspaceHelper.summonSubspaceWithEffect(world.native, player.native, targetX - 2.0f, targetY + 2.0f, targetZ, targetX, targetY, targetZ, damage * 2.0f);
                    }).sleep(4).then(function(world, context) {
                        SubspaceHelper.summonSubspaceWithEffect(world.native, player.native, targetX - 1.0f, targetY + 2.0f, targetZ - root3, targetX, targetY, targetZ, damage * 2.0f);
                    }).sleep(4).then(function(world, context) {
                        SubspaceHelper.summonSubspaceWithEffect(world.native, player.native, targetX + 1.0f, targetY + 2.0f, targetZ - root3, targetX, targetY, targetZ, damage * 2.0f);
                    }).start();
                }
                break;
            }
        }        
    }
};
subspaceTrait.register();

val spaceshockTrait = ToolTraitBuilder.create("spaceshock");
spaceshockTrait.color = Color.fromHex("ffffff").getIntColor(); 
spaceshockTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.spaceshockTrait.name");
spaceshockTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.spaceshockTrait.desc");
spaceshockTrait.register();

val power_of_herrscherTrait = ToolTraitBuilder.create("power_of_herrscher");
power_of_herrscherTrait.color = Color.fromHex("ffffff").getIntColor(); 
power_of_herrscherTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.power_of_herrscherTrait.name");
power_of_herrscherTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.power_of_herrscherTrait.desc");
power_of_herrscherTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        return newDamage * 1.05f;
    }
    return newDamage;
};
power_of_herrscherTrait.register();

val shoggyTrait = ToolTraitBuilder.create("shoggy");
shoggyTrait.color = Color.fromHex("ffffff").getIntColor(); 
shoggyTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.shoggyTrait.name");
shoggyTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.shoggyTrait.desc");
shoggyTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.005f) {
            <entity:abyssalcraft:lessershoggoth>.spawnEntity(player.world, player.position);
        }
    }   
};
shoggyTrait.onBlockHarvestDrops = function(thisTrait, tool, event) {
    if (Math.random() < 0.001f) {
        <entity:abyssalcraft:lessershoggoth>.spawnEntity(event.world, event.position);
    }
};
shoggyTrait.register();

val chorusTrait = ToolTraitBuilder.create("chorus");
chorusTrait.color = Color.fromHex("ffffff").getIntColor(); 
chorusTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.chorusTrait.name");
chorusTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.chorusTrait.desc");
chorusTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        var totalNum as int = 0;
        for i in 0 to 9 {
            if (!isNull(player.getHotbarStack(i))) {
                var item as IItemStack = player.getHotbarStack(i);
                if (item.definition.id == "minecraft:chorus_fruit") {
                    totalNum += item.amount;
                }
            }
        }
        if (Math.random() < 0.00125f * totalNum) {
            ToolHelper.healTool(tool.mutable().native, 1, player.native);
        }
    }
};
chorusTrait.register();

val nitrationTrait = ToolTraitBuilder.create("nitration");
nitrationTrait.color = Color.fromHex("ffffff").getIntColor(); 
nitrationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.nitrationTrait.name");
nitrationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.nitrationTrait.desc");
nitrationTrait.register();

val fake_goldTrait = ToolTraitBuilder.create("fake_gold");
fake_goldTrait.color = Color.fromHex("ffffff").getIntColor(); 
fake_goldTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fake_goldTrait.name");
fake_goldTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fake_goldTrait.desc");
fake_goldTrait.onBlockHarvestDrops = function(trait, tool, event) {
    var newDrops as WeightedItemStack[] = [];
    for drop in event.drops {
        var item as IItemStack = drop.stack;
        if (!(isNull(item.ores) || item.ores.length == 0)) {
            var pass as bool = false;
            for ore in item.ores {
                if (ore.name == "oreCopper") {
                    pass = true;
                }
            }
            if (pass && Math.random() < 0.5f) {
                newDrops += <item:minecraft:gold_ore>;
                continue;
            }
        }
        newDrops += drop;
    }
    event.drops = newDrops;
};
fake_goldTrait.register();

val igneousTrait = ToolTraitBuilder.create("igneous");
igneousTrait.color = Color.fromHex("ffffff").getIntColor(); 
igneousTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.igneousTrait.name");
igneousTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.igneousTrait.desc");
igneousTrait.calcCrit = function(trait, tool, attacker, target) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var pass as bool = false;
        for i in 0 to 9 {
            if (!isNull(player.getHotbarStack(i))) {
                var item as IItemStack = player.getHotbarStack(i);
                if (item.definition.id == "minecraft:stone" && item.metadata == 5) {
                    item.mutable().shrink(1);
                    pass = true;
                    break;
                }
            }
        }
        if (pass) {
            return true;
        }
    }
    return false;
};
igneousTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && isCritical) {
        var player as IPlayer = attacker;
        var pass as bool = false;
        for i in 0 to 9 {
            if (!isNull(player.getHotbarStack(i))) {
                var item as IItemStack = player.getHotbarStack(i);
                if (item.definition.id == "minecraft:stone" && item.metadata == 1) {
                    item.mutable().shrink(1);
                    pass = true;
                    break;
                }
            }
        }
        if (pass) {
            return newDamage * 1.5f;
        }
    }
    return newDamage;
};
igneousTrait.calcKnockBack = function(trait, tool, attacker, target, damage, originalKnockBack, newKnockBack, isCritical) {
    if (attacker instanceof IPlayer && isCritical) {
        var player as IPlayer = attacker;
        var pass as bool = false;
        for i in 0 to 9 {
            if (!isNull(player.getHotbarStack(i))) {
                var item as IItemStack = player.getHotbarStack(i);
                if (item.definition.id == "minecraft:stone" && item.metadata == 3) {
                    item.mutable().shrink(1);
                    pass = true;
                    break;
                }
            }
        }
        if (pass) {
            return newKnockBack * 2.5f;
        }
    }
    return newKnockBack;
};
igneousTrait.register();

val earthcrashTrait = ToolTraitBuilder.create("earthcrash");
earthcrashTrait.color = Color.fromHex("ffffff").getIntColor(); 
earthcrashTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.earthcrashTrait.name");
earthcrashTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.earthcrashTrait.desc");
earthcrashTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var world as IWorld = player.world;
        var pos as IBlockPos = target.position;
        if (Math.random() < 0.05f) {
            if (world.getBlockState(pos.down(1)) != <blockstate:minecraft:air>) {
                var block as IBlock = world.getBlock(pos.down(1));
                if (block.definition.harvestLevel <= 0 && block.definition.hardness >= 0.0f) {
                    world.destroyBlock(pos.down(1), true);
                    player.addPotionEffect(<potion:minecraft:strength>.makePotionEffect(100, 2, false, false));
                    player.addPotionEffect(<potion:minecraft:mining_fatigue>.makePotionEffect(100, 1, false, false));
                }
            }
        }
    }
};
earthcrashTrait.register();

val earthessenceTrait = ToolTraitBuilder.create("earthessence");
earthessenceTrait.color = Color.fromHex("ffffff").getIntColor(); 
earthessenceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.earthessenceTrait.name");
earthessenceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.earthessenceTrait.desc");
earthessenceTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var world as IWorld = player.world;
        var pos as IBlockPos = player.position;
        var mutiplier as int = 0;
        for i in 1 to pos.y {
            if (!isNull(world.getBlock(pos.down(i)))) {
            var block as IBlock = world.getBlock(pos.down(i));
            if (!isNull(block.getItem(world, pos.down(i), world.getBlockState(pos.down(i))))) {
            if (!(isNull(block.getItem(world, pos.down(i), world.getBlockState(pos.down(i))).ores) || block.getItem(world, pos.down(i), world.getBlockState(pos.down(i))).ores.length == 0)) {
                var pass as bool = false;
                for od in block.getItem(world, pos.down(i), world.getBlockState(pos.down(i))).ores {
                    if (od.name.startsWith("ore")) {
                        pass = true;
                        break;
                    }
                }
                if (pass) {
                    mutiplier += 1;
                }
            }
            }
            }
        }
        return newDamage * (1.0f + ((mutiplier as float * 0.02f) > 0.3f ? 0.3f : (mutiplier as float * 0.02f)) as float) as float;
    }
    return newDamage;
};
earthessenceTrait.register();

val earthspiritTrait = ToolTraitBuilder.create("earthspirit");
earthspiritTrait.color = Color.fromHex("ffffff").getIntColor(); 
earthspiritTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.earthspiritTrait.name");
earthspiritTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.earthspiritTrait.desc");
earthspiritTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && damageDealt >= 0.0f && wasHit) {
        var player as IPlayer = attacker;
        var name as string = player.name;
        if (target.health <= 0.0f) {
            server.commandManager.executeCommandSilent(server, "summon twilightforest:loyal_zombie " + target.x + " " + target.y + " " + target.z + " {Tamed:1b,Owner:\"" + name + "\",ActiveEffects:[{Id:12b,Amplifier:0b,Duration:400,ShowParticles:1b}]}");
        }
    }
};
earthspiritTrait.register();

val lifelinkTrait = ToolTraitBuilder.create("life_link");
lifelinkTrait.color = Color.fromHex("ffffff").getIntColor(); 
lifelinkTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.lifelinkTrait.name");
lifelinkTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.lifelinkTrait.desc");
lifelinkTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!player.world.isRemote()){    
            if (Math.random() < 0.1f) {
                var playerHealthPercent = player.health / player.maxHealth;
                var enemyHealthPercent = target.health / target.maxHealth;
                if (playerHealthPercent < enemyHealthPercent) {
                    var newHealth = player.maxHealth * enemyHealthPercent;
                    player.health = newHealth;
                    return 0.0f;
                }
            }
        }
    }
    return newDamage;
};
lifelinkTrait.register();

val demon_decayTrait = ToolTraitBuilder.create("demon_decay");
demon_decayTrait.color = Color.fromHex("ffffff").getIntColor(); 
demon_decayTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.demon_decayTrait.name");
demon_decayTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.demon_decayTrait.desc");
demon_decayTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (target.isPotionActive(<potion:contenttweaker:demon_decay>)) {
            return newDamage * 1.15f;
        }
    }
    return newDamage;
};
demon_decayTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && target instanceof IEntityLiving) {
        var player as IPlayer = attacker;
        if (wasHit) {
            if (!player.world.isRemote()) {
                if (Math.random() < 0.05f) {
                    if (!target.isPotionActive(<potion:contenttweaker:demon_decay>)) {
                        target.addPotionEffect(<potion:contenttweaker:demon_decay>.makePotionEffect(100, 0, false, false));
                    }
                }
            }
        }
    }
};
demon_decayTrait.register();

val soul_flagTrait = ToolTraitBuilder.create("soul_flag");
soul_flagTrait.color = Color.fromHex("ffffff").getIntColor(); 
soul_flagTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_flagTrait.name");
soul_flagTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_flagTrait.desc");
soul_flagTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (wasHit && !target.isAlive()) {
            if (!isNull(tool.tag.soulFlagCount)) {
                var count as int = tool.tag.soulFlagCount as int;
                tool.mutable().updateTag({soulFlagCount : count + 1 as int});
            } else {
                tool.mutable().updateTag({soulFlagCount : 1 as int});
            }
        }
    }
};
soul_flagTrait.onToolDamage = function(trait, tool, unmodifiedAmount, newAmount, holder) {
    if (holder instanceof IPlayer) {
        var player as IPlayer = holder;
        if (!isNull(tool.tag.soulFlagCount)) {
            var count as int = tool.tag.soulFlagCount as int;
            return newAmount + count;
        }
    }
    return newAmount;
};
soul_flagTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.soulFlagCount)) {
            var count as int = tool.tag.soulFlagCount as int;
            target.addPotionEffect(<potion:contenttweaker:blood>.makePotionEffect(10 * count, 1, false, false));
        }
    }
};
soul_flagTrait.extraInfo = function(trait, tool, data) {
    var result as string[] = [];
    if (!isNull(tool.tag.soulFlagCount)) {
        var count as int = tool.tag.soulFlagCount as int;
        result += "魂幡收集: §a" + count as string;
    } else {
        result += "魂幡收集: §a0";
    }
    return result;
};
soul_flagTrait.register();


val order_attackMap as float[int] = {
    1 : 0.02f,
    2 : 0.05f,
    3 : 0.1f,
    4 : 0.2f,
    5 : 0.35f,
    6 : 0.5f,
    0 : 0.0f
};
val order_attackTrait = ToolTraitBuilder.create("order_attack");
order_attackTrait.color = Color.fromHex("ffffff").getIntColor(); 
order_attackTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.order_attackTrait.name");
order_attackTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.order_attackTrait.desc");
order_attackTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.orderCount)) {
            var count as int = tool.tag.orderCount as int;
            var modifier as float = order_attackMap[count % 7] as float;
            tool.mutable().updateTag({orderCount : (count + 1) as int});
            return newDamage * (0.95f + modifier) as float;
        } else {
            tool.mutable().updateTag({orderCount : 1 as int});
            return newDamage * 0.95f;
        }
    }
    return newDamage;
};
order_attackTrait.register();

val imitationTrait = ToolTraitBuilder.create("imitation");
imitationTrait.color = Color.fromHex("ffffff").getIntColor(); 
imitationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.imitationTrait.name");
imitationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.imitationTrait.desc");
imitationTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (!isNull(tool.tag.imitationCount)) {
            var count as int = tool.tag.imitationCount as int;
            if (count >= 9) count = 9;
            if (world.time % 200 == 0) {
                tool.mutable().updateTag({imitationCount : (count + 1) as int});
            }
        } else {
            tool.mutable().updateTag({imitationCount : 10 as int});
        }
    }
};
imitationTrait.register();

val stellar_fusionTrait = ToolTraitBuilder.create("stellar_fusion");
stellar_fusionTrait.color = Color.fromHex("ffffff").getIntColor(); 
stellar_fusionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.stellar_fusionTrait.name");
stellar_fusionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.stellar_fusionTrait.desc");
stellar_fusionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var traits as string[] = [];
        var materialList = TinkerUtil.getMaterialsFromTagList(TagUtil.getBaseMaterialsTagList(tool.native));
        for material in materialList {
            for trait in material.getAllTraitsForStats("head") {
                traits += trait.getIdentifier();
            }
        }
        var counter as int = 0;
        for str in traits {
            if (str == "stellar_fusion") {
                counter += 1;
            }
        }
        if (counter >= 4) {
            return newDamage * (4.5f + Math.random());
        }
    }
    return newDamage;
};
stellar_fusionTrait.register();

val solarys_refinedTrait = ToolTraitBuilder.create("solarys_refined");
solarys_refinedTrait.color = Color.fromHex("ffffff").getIntColor(); 
solarys_refinedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.solarys_refinedTrait.name");
solarys_refinedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.solarys_refinedTrait.desc");
solarys_refinedTrait.register();

val ingeniousTrait = ToolTraitBuilder.create("ingenious");
ingeniousTrait.color = Color.fromHex("ffffff").getIntColor(); 
ingeniousTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ingeniousTrait.name");
ingeniousTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ingeniousTrait.desc");
ingeniousTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        var time as int = 120;
        var duraPerTime as int = 50;
        if (world.time % time == 0 && tool.damage > 0) {
            var pass as bool = false;
            for i in 0 to 36 {
                if (!isNull(player.getInventoryStack(i))) {
                    var item as IItemStack = player.getInventoryStack(i);
                    if (item.definition.id == "minecraft:dirt") {
                        item.mutable().shrink(1);
                        pass = true;
                        break;
                    }
                }
            }
            if (pass) {
                ToolHelper.healTool(tool.mutable().native, duraPerTime, player.native);
            }
        }
    }
};
ingeniousTrait.register();

val bane_of_erebusTrait = ToolTraitBuilder.create("bane_of_erebus");
bane_of_erebusTrait.color = Color.fromHex("ffffff").getIntColor(); 
bane_of_erebusTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.bane_of_erebusTrait.name");
bane_of_erebusTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.bane_of_erebusTrait.desc");
bane_of_erebusTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(target.definition)) {
            if (target.definition.id has "erebus:erebus") {
                return newDamage * 2.5f;
            }
        }
    }
    return newDamage * 0.9f;
};
bane_of_erebusTrait.register();

val ecological2Trait = ToolTraitBuilder.create("ecological2");
ecological2Trait.color = Color.fromHex("ffffff").getIntColor(); 
ecological2Trait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ecological2Trait.name");
ecological2Trait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ecological2Trait.desc");
ecological2Trait.lowerTrait = ["ecological"];
ecological2Trait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (!isSelected) {
            if (Math.random() < 0.005f) {
                ToolHelper.healTool(tool.mutable().native, 1, player.native);
            }
        }
    }
};
ecological2Trait.register();

val hydrogenationTrait = ToolTraitBuilder.create("hydrogenation");
hydrogenationTrait.color = Color.fromHex("ffffff").getIntColor(); 
hydrogenationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.hydrogenationTrait.name");
hydrogenationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.hydrogenationTrait.desc");
hydrogenationTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (isCritical && Math.random() < 0.2f) {
            target.addPotionEffect(<potion:potioncore:broken_armor>.makePotionEffect(200, 15, false, true));
        }
    }
};
hydrogenationTrait.register();

val warpTrait = ToolTraitBuilder.create("warp");
warpTrait.color = Color.fromHex("ffffff").getIntColor(); 
warpTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.warpTrait.name");
warpTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.warpTrait.desc");
warpTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (!target instanceof IPlayer) {
            if (target.getBoundingBox().maxX - target.getBoundingBox().minX < 2.0f) {
                target.boundingBox = target.getBoundingBox().expand(0.05f, 0.0f, 0.0f);
            }
            if (target.getBoundingBox().maxY - target.getBoundingBox().minY < 2.0f) {
                target.boundingBox = target.getBoundingBox().expand(0.0f, 0.05f, 0.0f);
            }
            if (target.getBoundingBox().maxZ - target.getBoundingBox().minZ < 2.0f) {
                target.boundingBox = target.getBoundingBox().expand(0.0f, 0.0f, 0.05f);
            }
        }
    }
    return newDamage;
};
warpTrait.register();

val thallium_poisonTrait = ToolTraitBuilder.create("thallium_poison");
thallium_poisonTrait.color = Color.fromHex("ffffff").getIntColor(); 
thallium_poisonTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.thallium_poisonTrait.name");
thallium_poisonTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.thallium_poisonTrait.desc");
thallium_poisonTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (wasHit && attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.15f) {
            target.addPotionEffect(<potion:minecraft:poison>.makePotionEffect(200, 11, false, true));
            for potion in target.activePotionEffects {
                if (Math.random() < 0.2f) {
                    if (potion.potion.isBeneficial) target.removePotionEffect(potion.potion);
                }
            }
        }
    }
};
thallium_poisonTrait.register();

val archaeologistTrait = ToolTraitBuilder.create("archaeologist");
archaeologistTrait.color = Color.fromHex("ffffff").getIntColor(); 
archaeologistTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.archaeologistTrait.name");
archaeologistTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.archaeologistTrait.desc");
archaeologistTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var y as float = player.position3f.y;
        var multiplier as float = 0.0f - (Math.tanh(Math.log(1.5 as double) * (y - 128.0f) / 128.0f));
        return newDamage * (1.0f + multiplier) as float;
    }
    return newDamage;
};
archaeologistTrait.register();

val bloodcurseTrait = ToolTraitBuilder.create("bloodcurse");
bloodcurseTrait.color = Color.fromHex("ffffff").getIntColor(); 
bloodcurseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.bloodcurseTrait.name");
bloodcurseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.bloodcurseTrait.desc");
bloodcurseTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(player.soulNetwork)) {
            var totalLP as int = player.soulNetwork.currentEssence;
            var costLP as int = totalLP / 10;
            if (costLP <= 0) return newDamage;
            var multiplier as float = Math.log10(costLP) as float * 0.2f;
            player.soulNetwork.syphon(ITextComponent.fromString("bloodcurse"), costLP);
            return newDamage * (1.0f + multiplier) as float;
        }
    }
    return newDamage;
};
bloodcurseTrait.register();

val orbCapacityList as int[int] = {
    1 : 5000,
    2 : 25000,
    3 : 150000,
    4 : 1000000,
    5 : 10000000,
    6 : 30000000,
    7 : 80000000,
    8 : 200000000,
    9 : 600000000,
    10 : 1500000000,
    11 : 2147483647
};
val bloodriseTrait = ToolTraitBuilder.create("bloodrise");
bloodriseTrait.color = Color.fromHex("ffffff").getIntColor(); 
bloodriseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.bloodriseTrait.name");
bloodriseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.bloodriseTrait.desc");
bloodriseTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (wasHit && attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.5f && !(isNull(player.soulNetwork.orbTier) || isNull(player.soulNetwork))) {
            var tier as int = player.soulNetwork.orbTier as int;
            var capacity as int = orbCapacityList[tier] as int;
            var now as int = player.soulNetwork.currentEssence;
            var gainLP as int = Math.min(capacity - now, (damageDealt * 0.5f) as int);
            player.soulNetwork.add(gainLP, capacity);
        }
    }
};
bloodriseTrait.register();

val insect_eaterTrait = ToolTraitBuilder.create("insect_eater");
insect_eaterTrait.color = Color.fromHex("ffffff").getIntColor(); 
insect_eaterTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.insect_eaterTrait.name");
insect_eaterTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.insect_eaterTrait.desc");
insect_eaterTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (wasHit && target instanceof IEntityLiving && target.health <= 0.0f) {
            if (player.dimension == 66) {
                player.foodStats.foodLevel = Math.min(player.foodStats.foodLevel + 2, 20);
            }
        }
    }
};
insect_eaterTrait.register();

val craven_survivalismTrait = ToolTraitBuilder.create("craven_survivalism");
craven_survivalismTrait.color = Color.fromHex("ffffff").getIntColor(); 
craven_survivalismTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.craven_survivalismTrait.name");
craven_survivalismTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.craven_survivalismTrait.desc");
craven_survivalismTrait.register();

val heatstrokeTrait = ToolTraitBuilder.create("heatstroke");
heatstrokeTrait.color = Color.fromHex("ffffff").getIntColor(); 
heatstrokeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.heatstrokeTrait.name");
heatstrokeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.heatstrokeTrait.desc");
heatstrokeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var biome as IBiome = player.world.getBiome(player.position);
        if (biome.rainfall == 0.0f) {
            return newDamage * 2.5f;
        }
    }
    return newDamage;
};
heatstrokeTrait.register();

val collisionTrait = ToolTraitBuilder.create("collision");
collisionTrait.color = Color.fromHex("ffffff").getIntColor(); 
collisionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.collisionTrait.name");
collisionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.collisionTrait.desc");
collisionTrait.calcKnockBack = function(trait, tool, attacker, target, damage, originalKnockBack, newKnockBack, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        player.addPotionEffect(<potion:minecraft:weakness>.makePotionEffect(300, 15, false, true));
        return newKnockBack * 2.5f;
    }
    return newKnockBack;
};
collisionTrait.register();

val jadeitizationTrait = ToolTraitBuilder.create("jadeitization");
jadeitizationTrait.color = Color.fromHex("ffffff").getIntColor(); 
jadeitizationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.jadeitizationTrait.name");
jadeitizationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.jadeitizationTrait.desc");
jadeitizationTrait.register();

val poison_smogTrait = ToolTraitBuilder.create("poison_smog");
poison_smogTrait.color = Color.fromHex("76ff03").getIntColor(); 
poison_smogTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.poison_smogTrait.name");
poison_smogTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.poison_smogTrait.desc");
poison_smogTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (target instanceof IEntityLivingBase) {
        var entity as IEntityLivingBase = target;
        if (entity.isPotionActive(<potion:minecraft:poison>)) {
            var multiplier as float = (1.2f + (Math.random() * 0.2f) as float) as float;
            return newDamage * multiplier;
        } else {
            entity.addPotionEffect(<potion:minecraft:poison>.makePotionEffect(100, 7, false, false));
        }
    }
    return newDamage;
};
poison_smogTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (wasHit && attacker instanceof IPlayer && target instanceof IEntityLivingBase) {
        if (target.health <= 0.0f) {
            server.commandManager.executeCommandSilent(server, "summon minecraft:area_effect_cloud " + target.x + " " + target.y + " " + target.z + " {Radius:3.0f,Duration:200,RadiusOnUse:0.0f,RadiusPerTick:0.0f,ReapplicationDelay:10,Effects:[{Id:19b,Amplifier:9b,Duration:200,ShowParticles:1b}]}");
        }
    }
};
poison_smogTrait.register();

val ant_summoningTrait = ToolTraitBuilder.create("ant_summoning");
ant_summoningTrait.color = Color.fromHex("ffffff").getIntColor(); 
ant_summoningTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ant_summoningTrait.name");
ant_summoningTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ant_summoningTrait.desc");
ant_summoningTrait.onHit = function(trait, tool, attacker, target, damage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (Math.random() < 0.01f) {
            for i in 0 to Math.ceil((Math.random() * 3.0f) as double) {
                <entity:erebus:erebus.summoned_ant>.spawnEntity(target.world, target.position);
            }
            tool.mutable().updateTag({antSummoning : true});
        }
    }
};
ant_summoningTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.antSummoning)) {
            var pass as bool = tool.tag.antSummoning as bool;
            if (pass) {
                if (Math.random() < 0.4f) tool.mutable().updateTag({antSummoning : false});
                return newDamage * 1.2f;
            } else {
                return newDamage;
            }
        }
    }
    return newDamage;
};
ant_summoningTrait.register();

val strong_liftTrait = ToolTraitBuilder.create("strong_lift");
strong_liftTrait.color = Color.fromHex("ffffff").getIntColor(); 
strong_liftTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.strong_liftTrait.name");
strong_liftTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.strong_liftTrait.desc");
strong_liftTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (wasHit && target.y <= player.y) {
            target.motionY += 1.0f;
        }
    }
};
strong_liftTrait.register();

val calculusTrait = ToolTraitBuilder.create("calculus");
calculusTrait.color = Color.fromHex("6495ED").getIntColor(); 
calculusTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.calculusTrait.name");
calculusTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.calculusTrait.desc");
calculusTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    var dmgTick as IData = {"DmgTick": 0} as IData;
    var currentDps as IData = {"CurrentDps": 0.0 as float} as IData;
    var sumDmg as IData = {"SumDmg": 0.0 as float} as IData;
    var dmgTimes as IData = {"DmgTimes": 0} as IData;
    if ((!isNull(tool.tag.memberGet("DmgTimes")) && tool.tag.memberGet("DmgTimes") != 0)) {
        if (!isNull(tool.tag.memberGet("DmgTick"))) {
            dmgTick = dmgTick.update({"DmgTick": tool.tag.memberGet("DmgTick")+1});
        }
    }
    if (!isNull(tool.tag.memberGet("DmgTick")) && tool.tag.memberGet("DmgTick") >= 1200) {
        dmgTick = dmgTick.update({"DmgTick": 0});
        tool.mutable().updateTag(sumDmg);
        tool.mutable().updateTag(dmgTimes);
    }
    tool.mutable().updateTag(dmgTick);
};
calculusTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var dmgTick as IData = {"DmgTick": 0} as IData;
    var sumDmg as IData = {"SumDmg": 0.0 as float} as IData;
    var dmgTimes as IData = {"DmgTimes": 0} as IData;
    if (!isNull(tool.tag.memberGet("DmgTimes")) && !isNull(tool.tag.memberGet("CurrentDps")) && tool.tag.memberGet("DmgTimes") == 10) {
        var trueDamage as float = (newDamage + tool.tag.memberGet("CurrentDps").asFloat()) as float;
        if (target instanceof IEntityLivingBase && attacker instanceof IPlayer && !attacker.world.isRemote()) {
            var livingNative as native.net.minecraft.entity.EntityLivingBase = (target as IEntityLivingBase).native;
            var currentHealth as float = livingNative.func_110143_aJ() as float;
            var maxHealth as float = livingNative.func_110138_aP() as float;
            var nextHealth as float = Math.max(0.0f, Math.min(maxHealth, currentHealth - trueDamage));
            var manager as native.net.minecraft.network.datasync.EntityDataManager = livingNative.func_184212_Q();
            manager.func_187227_b(native.net.minecraft.entity.EntityLivingBase.field_184632_c, nextHealth as float);
            if (nextHealth <= 0.0f) {
                livingNative.func_70645_a(IDamageSource.createEntityDamage("gct.calculus.absolute", attacker).native);
            }
        }
        tool.mutable().updateTag(dmgTick);
        tool.mutable().updateTag(sumDmg);
        tool.mutable().updateTag(dmgTimes);
        return 0.0f;
    }
    return newDamage as float;
};
calculusTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    var sumDmg as IData = {"SumDmg": 0.0 as float} as IData;
    var dmgTimes as IData = {"DmgTimes": 0} as IData;

    if (!isNull(tool.tag.memberGet("DmgTimes"))) {
        if (tool.tag.memberGet("DmgTimes") <= 9) {
            dmgTimes = dmgTimes.update({"DmgTimes": tool.tag.memberGet("DmgTimes")+1});
        }
    
        if (tool.tag.memberGet("DmgTimes") == 9) {
            if (!isNull(tool.tag.memberGet("SumDmg"))) {
                var currentDps as IData = {"CurrentDps": (tool.tag.memberGet("SumDmg")+damageDealt)/(tool.tag.memberGet("DmgTick")/20) as float} as IData;
                tool.mutable().updateTag(currentDps);
            }
        }

        if (tool.tag.memberGet("DmgTimes") <= 8) {
            if (!isNull(tool.tag.memberGet("SumDmg"))) {
                sumDmg = sumDmg.update({"SumDmg": tool.tag.memberGet("SumDmg")+damageDealt as float});
            }
        }
    } else {
        dmgTimes = dmgTimes.update({"DmgTimes": 1});
        sumDmg = sumDmg.update({"SumDmg": damageDealt as float});
    }

    tool.mutable().updateTag(sumDmg);
    tool.mutable().updateTag(dmgTimes);
};
calculusTrait.register();

val rationalityTrait = ToolTraitBuilder.create("rationality");
rationalityTrait.color = Color.fromHex("6495ED").getIntColor(); 
rationalityTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.rationalityTrait.name");
rationalityTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.rationalityTrait.desc");
rationalityTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (isNull(target) || !(attacker instanceof IPlayer)) {
        return newDamage;
    }
    val player as IPlayer = attacker;
    var warpTotal = player.warpNormal + player.warpTemporary + player.warpPermanent;
    if (warpTotal == 0) {
        return newDamage * 1.1f;
    }
    if (warpTotal > 500) {
        warpTotal = 500;
    }
    val amp = 1.0 - (warpTotal as double)/1000.0;
    return newDamage * (amp as float);
};
rationalityTrait.register();

val coulomb_explosionTrait = ToolTraitBuilder.create("coulomb_explosion");
coulomb_explosionTrait.color = Color.fromHex("ffffff").getIntColor(); 
coulomb_explosionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.coulomb_explosionTrait.name");
coulomb_explosionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.coulomb_explosionTrait.desc");
coulomb_explosionTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit) {
        if (Math.random() < 0.3f) {
            var player as IPlayer = attacker;
            player.world.performExplosion(player, target.x, target.y, target.z, 2.0f, false, false);
        }
    }
};
coulomb_explosionTrait.register();

$expand int$nextBase(a as int) as int {
    return (this + a) % 6;
}

val hexable_basementTrait = ToolTraitBuilder.create("hexable_basement");
hexable_basementTrait.color = Color.fromHex("ffffff").getIntColor(); 
hexable_basementTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.hexable_basementTrait.name");
hexable_basementTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.hexable_basementTrait.desc");
hexable_basementTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 40 == 0) {
            var aquaNew as int = 0;
            var ignisNew as int = 0;
            var terraNew as int = 0;
            var aerNew as int = 0;
            var ordoNew as int = 0;
            var perditioNew as int = 0;
            for i in 0 to player.inventorySize {
                if (!isNull(player.getInventoryStack(i))) {
                    var item as IItemStack = player.getInventoryStack(i);
                    if (item.definition.id == "thaumcraft:crystal_essence") {
                        var pass as bool = false;
                        if (!isNull(item.tag.Aspects)) {
                            var Aspects as IData = item.tag.Aspects as IData;
                            for Aspect in Aspects.asList() {
                                if (Aspect.key as string == "aqua") {
                                    aquaNew += Aspect.amount as int * item.amount as int;
                                    pass = true;
                                }
                                if (Aspect.key as string == "ignis") {
                                    ignisNew += Aspect.amount as int * item.amount as int;
                                    pass = true;
                                }
                                if (Aspect.key as string == "terra") {
                                    terraNew += Aspect.amount as int * item.amount as int;
                                    pass = true;
                                }
                                if (Aspect.key as string == "aer") {
                                    aerNew += Aspect.amount as int * item.amount as int;
                                    pass = true;
                                }
                                if (Aspect.key as string == "ordo") {
                                    ordoNew += Aspect.amount as int * item.amount as int;
                                    pass = true;
                                }
                                if (Aspect.key as string == "perditio") {
                                    perditioNew += Aspect.amount as int * item.amount as int;
                                    pass = true;
                                }
                            }
                        }
                        if (pass) {
                            item.mutable().shrink(item.amount);
                        }
                    }
                }
            }
            if (!isNull(tool.tag.hexableBasement)) {
                var aquaOld as int = tool.tag.hexableBasement.aqua as int;
                var ignisOld as int = tool.tag.hexableBasement.ignis as int;
                var terraOld as int = tool.tag.hexableBasement.terra as int;
                var aerOld as int = tool.tag.hexableBasement.aer as int;
                var ordoOld as int = tool.tag.hexableBasement.ordo as int;
                var perditioOld as int = tool.tag.hexableBasement.perditio as int;
                tool.mutable().updateTag({hexableBasement : {
                    aqua : Math.min(aquaOld + aquaNew, 4000) as int,
                    ignis : Math.min(ignisOld + ignisNew, 4000) as int,
                    terra : Math.min(terraOld + terraNew, 4000) as int,
                    aer : Math.min(aerOld + aerNew, 4000) as int,
                    ordo : Math.min(ordoOld + ordoNew, 4000) as int,
                    perditio : Math.min(perditioOld + perditioNew, 4000) as int
                }});
            } else {
                tool.mutable().updateTag({hexableBasement : {
                    aqua : Math.min(aquaNew, 4000) as int,
                    ignis : Math.min(ignisNew, 4000) as int,
                    terra : Math.min(terraNew, 4000) as int,
                    aer : Math.min(aerNew, 4000) as int,
                    ordo : Math.min(ordoNew, 4000) as int,
                    perditio : Math.min(perditioNew, 4000) as int
                }, hexableTurn : 0 as int});
            }
        }
        if (!isNull(tool.tag.hexableBasement) && tool.damage > 0) {
            var aqua as int = tool.tag.hexableBasement.aqua as int;
            var ignis as int = tool.tag.hexableBasement.ignis as int;
            var terra as int = tool.tag.hexableBasement.terra as int;
            var aer as int = tool.tag.hexableBasement.aer as int;
            var ordo as int = tool.tag.hexableBasement.ordo as int;
            var perditio as int = tool.tag.hexableBasement.perditio as int;
            var max as int = Math.max(Math.max(Math.max(Math.max(Math.max(aqua, ignis), terra), aer), ordo), perditio) as int;
            if (aqua == max && max > 0) {
                tool.mutable().updateTag({hexableBasement : {aqua : aqua - 1 as int}});
                ToolHelper.healTool(tool.mutable().native, 3, player.native);
            } else if (ignis == max && max > 0) {
                tool.mutable().updateTag({hexableBasement : {ignis : ignis - 1 as int}});
                ToolHelper.healTool(tool.mutable().native, 3, player.native);
            } else if (terra == max && max > 0) {
                tool.mutable().updateTag({hexableBasement : {terra : terra - 1 as int}});
                ToolHelper.healTool(tool.mutable().native, 3, player.native);
            } else if (aer == max && max > 0) {
                tool.mutable().updateTag({hexableBasement : {aer : aer - 1 as int}});
                ToolHelper.healTool(tool.mutable().native, 3, player.native);
            } else if (ordo == max && max > 0) {
                tool.mutable().updateTag({hexableBasement : {ordo : ordo - 1 as int}});
                ToolHelper.healTool(tool.mutable().native, 3, player.native);
            } else if (perditio == max && max > 0) {
                tool.mutable().updateTag({hexableBasement : {perditio : perditio - 1 as int}});
                ToolHelper.healTool(tool.mutable().native, 3, player.native);
            }
        }
    }
};
hexable_basementTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        if (!isNull(tool.tag.hexableBasement)) {
            if (!isNull(tool.tag.hexableTurn)) {
                var turn as int = tool.tag.hexableTurn as int;
                var pass as bool = false;
                if (turn == 0) {
                    var aqua as int = tool.tag.hexableBasement.aqua as int;
                    if (aqua >= 10 && Math.random() < 0.5f) {
                        pass = true;
                        tool.mutable().updateTag({hexableBasement : {aqua : aqua - 10 as int}});
                    }
                } else if (turn == 1) {
                    var ignis as int = tool.tag.hexableBasement.ignis as int;
                    if (ignis >= 10 && Math.random() < 0.5f) {
                        pass = true;
                        tool.mutable().updateTag({hexableBasement : {ignis : ignis - 10 as int}});
                    }
                } else if (turn == 2) {
                    var terra as int = tool.tag.hexableBasement.terra as int;
                    if (terra >= 10 && Math.random() < 0.5f) {
                        pass = true;
                        tool.mutable().updateTag({hexableBasement : {terra : terra - 10 as int}});
                    }
                } else if (turn == 3) {
                    var aer as int = tool.tag.hexableBasement.aer as int;
                    if (aer >= 10 && Math.random() < 0.5f) {
                        pass = true;
                        tool.mutable().updateTag({hexableBasement : {aer : aer - 10 as int}});
                    }
                } else if (turn == 4) {
                    var ordo as int = tool.tag.hexableBasement.ordo as int;
                    if (ordo >= 10 && Math.random() < 0.5f) {
                        pass = true;
                        tool.mutable().updateTag({hexableBasement : {ordo : ordo - 10 as int}});
                    }
                } else if (turn == 5) {
                    var perditio as int = tool.tag.hexableBasement.perditio as int;
                    if (perditio >= 10 && Math.random() < 0.5f) {
                        pass = true;
                        tool.mutable().updateTag({hexableBasement : {perditio : perditio - 10 as int}});
                    }
                }
                turn = turn.nextBase(1);
                tool.mutable().updateTag({hexableTurn : turn as int});
                if (pass) {
                    return newDamage * 2.5f;
                }
            }
        }
    }
    return newDamage;
};
hexable_basementTrait.register();

val hexaelementalTrait = ToolTraitBuilder.create("hexaelemental");
hexaelementalTrait.color = Color.fromHex("ffffff").getIntColor(); 
hexaelementalTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.hexaelementalTrait.name");
hexaelementalTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.hexaelementalTrait.desc");
hexaelementalTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && !isNull(tool.tag.hexableTurn) && wasHit) {
        var player as IPlayer = attacker;
        var turn as int = tool.tag.hexableTurn as int;
        var x as double = target.x;
        var y as double = target.y;
        var z as double = target.z;
        if (turn == 1) {
            server.commandManager.executeCommandSilent(player, "particle lava " + x as string + " " + y as string + " " + z as string + " 0.5 0.5 0.5 0 10 force");
            target.setFire(10);
        } else if (turn == 2) {
            server.commandManager.executeCommandSilent(player, "particle smoke " + x as string + " " + y as string + " " + z as string + " 0.5 0.5 0.5 0 10 force");
            target.addPotionEffect(<potion:gct_additions:stop>.makePotionEffect(60, 0, false, false));
        } else if (turn == 3) {
            server.commandManager.executeCommandSilent(player, "particle cloud " + x as string + " " + y as string + " " + z as string + " 0.5 0.5 0.5 0 10 force");
            target.motionY += 0.5d;
        } else if (turn == 4) {
            server.commandManager.executeCommandSilent(player, "particle spell " + x as string + " " + y as string + " " + z as string + " 0.5 0.5 0.5 0 10 force");
            target.addPotionEffect(<potion:minecraft:weakness>.makePotionEffect(100, 4, false, false));
        } else if (turn == 5) {
            server.commandManager.executeCommandSilent(player, "particle magicCrit " + x as string + " " + y as string + " " + z as string + " 0.5 0.5 0.5 0 10 force");
            player.world.performExplosion(player, x, y, z, 1.0f, false, false);
        }
    }
};
hexaelementalTrait.calcKnockBack = function(trait, tool, attacker, target, damage, originalKnockBack, newKnockBack, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.hexableTurn)) {
            var turn as int = tool.tag.hexableTurn as int;
            var x as double = target.x;
            var y as double = target.y;
            var z as double = target.z;
            if (turn == 0) {
                server.commandManager.executeCommandSilent(player, "particle dripWater " + x as string + " " + y as string + " " + z as string + " 0.5 0.5 0.5 0 10 force");
                return newKnockBack * 2.5f;
            }
        }
    }
    return newKnockBack;
};
hexaelementalTrait.register();

val return_to_earthTrait = ToolTraitBuilder.create("return_to_earth");
return_to_earthTrait.color = Color.fromHex("ffffff").getIntColor(); 
return_to_earthTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.return_to_earthTrait.name");
return_to_earthTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.return_to_earthTrait.desc");
return_to_earthTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit) {
        if (target.health <= 0.0f) {
            var maxHealth as float = target.maxHealth;
            var vis as float = (Math.log10(maxHealth) * (1.0d + Math.random() * 3.0d)) as float;
            target.world.addVis(target.position, vis);
        }
    }
};
return_to_earthTrait.register();

val spirit_powerTrait = ToolTraitBuilder.create("spirit_power");
spirit_powerTrait.color = Color.fromHex("ffffff").getIntColor(); 
spirit_powerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.spirit_powerTrait.name");
spirit_powerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.spirit_powerTrait.desc");
spirit_powerTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var mtp as float = 1.0f;
        for i in 0 to 9 {
            if (!isNull(player.getHotbarStack(i))) {
                var item as IItemStack = player.getHotbarStack(i);
                if (item.definition.id.split(":")[0] has "thaum") {
                    mtp += 0.1f;
                }
            }
        }
        return newDamage * mtp;
    }
    return newDamage;
};
spirit_powerTrait.register();

val aquabaseTrait = ToolTraitBuilder.create("aquabase");
aquabaseTrait.color = Color.fromHex("ffffff").getIntColor(); 
aquabaseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.aquabaseTrait.name");
aquabaseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.aquabaseTrait.desc");
aquabaseTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 6 == 0) {
            tool.mutable().updateTag({hexableTurn : 0 as int});
        }
    }
};
aquabaseTrait.register();

val ignisbaseTrait = ToolTraitBuilder.create("ignisbase");
ignisbaseTrait.color = Color.fromHex("ffffff").getIntColor(); 
ignisbaseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ignisbaseTrait.name");
ignisbaseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ignisbaseTrait.desc");
ignisbaseTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 6 == 1) {
            tool.mutable().updateTag({hexableTurn : 1 as int});
        }
    }
};
ignisbaseTrait.register();

val terrabaseTrait = ToolTraitBuilder.create("terrabase");
terrabaseTrait.color = Color.fromHex("ffffff").getIntColor(); 
terrabaseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.terrabaseTrait.name");
terrabaseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.terrabaseTrait.desc");
terrabaseTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 6 == 2) {
            tool.mutable().updateTag({hexableTurn : 2 as int});
        }
    }
};
terrabaseTrait.register();

val aerbaseTrait = ToolTraitBuilder.create("aerbase");
aerbaseTrait.color = Color.fromHex("ffffff").getIntColor(); 
aerbaseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.aerbaseTrait.name");
aerbaseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.aerbaseTrait.desc");
aerbaseTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 6 == 3) {
            tool.mutable().updateTag({hexableTurn : 3 as int});
        }
    }
};
aerbaseTrait.register();

val ordobaseTrait = ToolTraitBuilder.create("ordobase");
ordobaseTrait.color = Color.fromHex("ffffff").getIntColor(); 
ordobaseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ordobaseTrait.name");
ordobaseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ordobaseTrait.desc");
ordobaseTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 6 == 4) {
            tool.mutable().updateTag({hexableTurn : 4 as int});
        }
    }
};
ordobaseTrait.register();

val perditiobaseTrait = ToolTraitBuilder.create("perditiobase");
perditiobaseTrait.color = Color.fromHex("ffffff").getIntColor(); 
perditiobaseTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.perditiobaseTrait.name");
perditiobaseTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.perditiobaseTrait.desc");
perditiobaseTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var player as IPlayer = owner;
        if (world.time % 6 == 5) {
            tool.mutable().updateTag({hexableTurn : 5 as int});
        }
    }
};
perditiobaseTrait.register();

val brightestTrait = ToolTraitBuilder.create("brightest");
brightestTrait.color = Color.fromHex("ffffff").getIntColor(); 
brightestTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.brightestTrait.name");
brightestTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.brightestTrait.desc");
brightestTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var mtps as int = 0;
        for trait in TicTool.getTraits(tool) {
            if (trait != "toolleveling" && trait != "leveling_durability") {
                var color as int = TicTool.getTraitColor(tool, trait);
                var r as int = (color / 65536) % 256;
                var g as int = (color / 256) % 256;
                var b as int = color % 256;
                if (r >= 200 && g >= 200 && b >= 200) {
                    mtps += 1;
                }
            }
        }
        return newDamage * pow(1.15d, mtps as double) as float;
    }
    return newDamage;
};
brightestTrait.register();

val breedTrait = ToolTraitBuilder.create("breed");
breedTrait.color = Color.fromHex("ffffff").getIntColor(); 
breedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.breedTrait.name");
breedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.breedTrait.desc");
breedTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit) {
        var player as IPlayer = attacker;
        if (distance3DCot(player.x, player.y, player.z, target.x, target.y, target.z) <= 6.0d && Math.random() < 0.8f) {
            player.world.catenation().sleep(20).run(function(world, context) {
                if (!isNull(target)) {
                    player.native.attackTargetEntityWithCurrentItem(target.native);
                }
            }).start();
        }
    }
};
breedTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        return newDamage * 0.3f;
    }
    return newDamage;
};
breedTrait.register();

val discountedTrait = ToolTraitBuilder.create("discounted");
discountedTrait.color = Color.fromHex("ffffff").getIntColor(); 
discountedTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.discountedTrait.name");
discountedTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.discountedTrait.desc");
discountedTrait.onToolRepair = function(trait, tool, amount) {
    ToolHelper.healTool(tool.mutable().native, amount / 5, null);
};
discountedTrait.register();

val ascension_swearingTrait = ToolTraitBuilder.create("ascension_swearing");
ascension_swearingTrait.color = Color.fromHex("ffffff").getIntColor(); 
ascension_swearingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ascension_swearingTrait.name");
ascension_swearingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ascension_swearingTrait.desc");
ascension_swearingTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(target.definition)) {
            if (target.definition.id.split(":")[0] == "minecraft") {
                return newDamage * 1.8f;
            }
        }
    }
    return newDamage;
};
ascension_swearingTrait.register();

function getTheoryKnowledge(player as IPlayer) as int {
    if (!isNull(ThaumcraftCapabilities.getKnowledge(player.native))) {
        var knowledge as IPlayerKnowledge = ThaumcraftCapabilities.getKnowledge(player.native);
        var total as int = 0;
        var categories = ResearchCategories.researchCategories;
        for name, category in categories {
            total += knowledge.getKnowledge(EnumKnowledgeType.THEORY, category);
        }
        return total;
    }
    return 0;
}

val eruditeTrait = ToolTraitBuilder.create("erudite");
eruditeTrait.color = Color.fromHex("ffffff").getIntColor(); 
eruditeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.eruditeTrait.name");
eruditeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.eruditeTrait.desc");
eruditeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var mtp as float = Math.log10(getTheoryKnowledge(player) as double) as float;
        return newDamage * Math.min(mtp, 3.0f);
    }
    return newDamage;
};
eruditeTrait.register();

val bouncy_stringTrait = ToolTraitBuilder.create("bouncy_string");
bouncy_stringTrait.color = Color.fromHex("ffffff").getIntColor(); 
bouncy_stringTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.bouncy_stringTrait.name");
bouncy_stringTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.bouncy_stringTrait.desc");
bouncy_stringTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    TicTool.addStat(tool, "DrawSpeed", 2.0f, "bouncy_string");
};
bouncy_stringTrait.register();

function TPS() as double {
    if (!isNull(FMLCommonHandler.instance().getMinecraftServerInstance())) {
        var serverNt as MinecraftServer = FMLCommonHandler.instance().getMinecraftServerInstance();
        var tickTimes as long[] = serverNt.tickTimeArray;
        if (tickTimes.length == 0) return 20.0d;
        var totalTickTime as long = 0l;
        for time in tickTimes {
            totalTickTime += time;
        }
        var averageTickTimeNs as double = totalTickTime as double / tickTimes.length as double;
        var averageTickTimeMs as double = averageTickTimeNs / 1000000.0d as double;
        return Math.min(20.0d, 1000.0d / averageTickTimeMs);
    } else {
        return 20.0d;
    }
}

val dimensional_strikeTrait = ToolTraitBuilder.create("dimensional_strike");
dimensional_strikeTrait.color = Color.fromHex("ffffff").getIntColor(); 
dimensional_strikeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.dimensional_strikeTrait.name");
dimensional_strikeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.dimensional_strikeTrait.desc");
dimensional_strikeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var tps as double = TPS();
        return newDamage * (1.0f + ((20.0d - tps) / 6.0d) as float);
    }
    return newDamage;
};
dimensional_strikeTrait.register();

val punishment_of_tcTrait = ToolTraitBuilder.create("punishment_of_tc");
punishment_of_tcTrait.color = Color.fromHex("ffffff").getIntColor(); 
punishment_of_tcTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.punishment_of_tcTrait.name");
punishment_of_tcTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.punishment_of_tcTrait.desc");
punishment_of_tcTrait.applyEffect = function(trait, rootTag, modTag) {
    if (!isNull(CCTagUtil.getDataByNBT(rootTag).Stats)) {
        var statsTag as IData = CCTagUtil.getDataByNBT(rootTag).Stats;
        if (!isNull(statsTag.Attack)) {
            var oldAttack as float = statsTag.Attack as float;
            CCTagUtil.setFloat(rootTag, oldAttack - 50.0f, "Attack");
        }
        if (!isNull(statsTag.MiningSpeed)) {
            var oldMiningSpeed as float = statsTag.MiningSpeed as float;
            CCTagUtil.setFloat(rootTag, oldMiningSpeed - 20.0f, "MiningSpeed");
        }
        if (!isNull(statsTag.Durability)) {
            var oldDurability as int = statsTag.Durability as int;
            if (!isNull(statsTag.Defense)) {
                CCTagUtil.setInt(rootTag, oldDurability - 50000, "Durability");
            } else {
                CCTagUtil.setInt(rootTag, oldDurability - 10000, "Durability");
            }
        }
        if (!isNull(statsTag.Defense)) {
            var oldDefense as float = statsTag.Defense as float;
            CCTagUtil.setFloat(rootTag, oldDefense - 50.0f, "Defense");
        }
        if (!isNull(statsTag.Toughness)) {
            var oldToughness as float = statsTag.Toughness as float;
            CCTagUtil.setFloat(rootTag, oldToughness - 10.0f, "Toughness");
        }
    }
};
punishment_of_tcTrait.register();

val additionsTrait = ToolTraitBuilder.create("additions");
additionsTrait.color = Color.fromHex("ffffff").getIntColor(); 
additionsTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.additionsTrait.name");
additionsTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.additionsTrait.desc");
additionsTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        var uuid as string = player.uuid;
        if (SponsorListTC has uuid) {
            return newDamage * 1.25f;
        }
    }
    return newDamage;
};
additionsTrait.register();

val ichorTrait = ToolTraitBuilder.create("ichor");
ichorTrait.color = Color.fromHex("ffffff").getIntColor(); 
ichorTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.ichorTrait.name");
ichorTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.ichorTrait.desc");
ichorTrait.applyEffect = function(trait, rootTag, modTag) {
    CCTagUtil.setInt(rootTag, 4, "HarvestLevel");
};
ichorTrait.register();

val backTrait = ToolTraitBuilder.create("back");
backTrait.color = Color.fromHex("ffffff").getIntColor(); 
backTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.backTrait.name");
backTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.backTrait.desc");
backTrait.register();

val smoke_checkerTrait = ToolTraitBuilder.create("smoke_checker");
smoke_checkerTrait.color = Color.fromHex("ffffff").getIntColor(); 
smoke_checkerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.smoke_checkerTrait.name");
smoke_checkerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.smoke_checkerTrait.desc");
smoke_checkerTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (isNull(attacker) || !(attacker instanceof IPlayer)) {
        return newDamage;
    }
    var player as IPlayer = attacker;
    var world as IWorld = player.world;
    var radiationSource as IRadiationSource = RadiationHelper.getRadiationSource(world.native.getChunk(BlockPos(player.x as int, player.y as int, player.z as int)));
    if (isNull(radiationSource)) {
        return newDamage;
    }
    var radiation as double = radiationSource.getRadiationLevel();
    if (radiation <= 0.00000001d) {
        return newDamage;
    }
    var mtp as float = 0.14f * (Math.log10(radiation / 0.00000001d) as float);
    return newDamage * (1.0f + Math.max(mtp, 0.0f));
};
smoke_checkerTrait.register();

val pioneerTrait = ToolTraitBuilder.create("pioneer");
pioneerTrait.color = Color.fromHex("ffffff").getIntColor(); 
pioneerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.pioneerTrait.name");
pioneerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.pioneerTrait.desc");
pioneerTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (attacker instanceof IPlayer && wasHit && target instanceof IEntityLiving) {
        var player as IPlayer = attacker;
        if (target.health <= 0.0f) {
            var killCount as int = isNull(tool.tag.pioneer) ? 0 : tool.tag.pioneer.asInt();
            tool.mutable().updateTag({pioneer : killCount + 1 as int});
            if (killCount + 1 >= 3) player.sendChat("§e[先驱]§a绑定方块条件已达成！§r");
        }
    }
};
pioneerTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var player as IPlayer = attacker;
        if (!isNull(tool.tag.pioneerPos)) {
            var x as double = tool.tag.pioneerPos.x as int as double;
            var z as double = tool.tag.pioneerPos.z as int as double;
            var playerX as double = player.x;
            var playerZ as double = player.z;
            var distance as double = distance2DCot(playerX, playerZ, x, z);
            distance = Math.max(Math.min(distance, 20.0d), 1.0d);
            var distanceFl as float = distance as float;
            var mtp as float = 0.00424f * pow(distanceFl as double, 2.0d) as float - 0.146f * distanceFl + 2.14176f;
            return newDamage * mtp;
        }
    }
    return newDamage;
};
pioneerTrait.register();

function roundUpToSignificant(value as float) as float {
    if (value == 0.0f) return 0.0f;
    var bd as BigDecimal = BigDecimal(value as string);
    bd = bd.round(MathContext(2, RoundingMode.CEILING));
    return bd.floatValue();
}

val fault_tolerantTrait = ToolTraitBuilder.create("fault_tolerant");
fault_tolerantTrait.color = Color.fromHex("ffffff").getIntColor(); 
fault_tolerantTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.fault_tolerantTrait.name");
fault_tolerantTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.fault_tolerantTrait.desc");
fault_tolerantTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        return roundUpToSignificant(newDamage);
    }
    return newDamage;
};
fault_tolerantTrait.register();

val energy_overstockTrait = ToolTraitBuilder.create("energy_overstock");
energy_overstockTrait.color = Color.fromHex("ffffff").getIntColor();
energy_overstockTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.energy_overstockTrait.name");
energy_overstockTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.energy_overstockTrait.desc");
energy_overstockTrait.onUpdate = function(trait, tool, world, owner, itemSlot, isSelected) {
    if (owner instanceof IPlayer) {
        var overstockStorage as int = isNull(tool.tag.overstock) ? 0 : tool.tag.overstock.asInt();
        tool.mutable().updateTag({overstock : Math.min(overstockStorage + 1, 10000) as int});
    }
};
energy_overstockTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        var overstockStorage as int = isNull(tool.tag.overstock) ? 0 : tool.tag.overstock.asInt();
        if (overstockStorage >= 150) {
            tool.mutable().updateTag({overstock : overstockStorage - 150 as int});
            return newDamage * 1.5f;
        }
    }
    return newDamage;
};
energy_overstockTrait.register();

val venge_attractionTrait = ToolTraitBuilder.create("venge_attraction");
venge_attractionTrait.color = Color.fromHex("ffffff").getIntColor();
venge_attractionTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.venge_attractionTrait.name");
venge_attractionTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.venge_attractionTrait.desc");
venge_attractionTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && target instanceof IEntityLiving) {
        var player as IPlayer = attacker;
        var entity as IEntityLiving = target;
        if (!isNull(entity.revengeTarget)) {
            var revengeTarget as IEntityLivingBase = entity.revengeTarget;
            var pass as bool = false;
            if (!(revengeTarget instanceof IPlayer)) {
                pass = true;
            } else {
                var revengePlayer as IPlayer = revengeTarget;
                if (revengePlayer.uuid != player.uuid) {
                    pass = true;
                }
            }
            if (pass) {
                return newDamage * 2.0f;
            }
        }
    }
    return newDamage;
};
venge_attractionTrait.register();

val soul_sharingTrait = ToolTraitBuilder.create("soul_sharing");
soul_sharingTrait.color = Color.fromHex("ffffff").getIntColor();
soul_sharingTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.soul_sharingTrait.name");
soul_sharingTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.soul_sharingTrait.desc");
soul_sharingTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (!target.world.remote && Math.random() < 0.5f) {
        for effect in attacker.activePotionEffects {
            val copy as IPotionEffect = effect.potion.makePotionEffect(effect.duration, effect.amplifier, effect.isAmbient, effect.doesShowParticles);
            copy.isPotionDurationMax = effect.isPotionDurationMax;
            target.addPotionEffect(copy);
        }
        return newDamage * 1.4f;
    }
    return newDamage;
};
soul_sharingTrait.register();

function botanistHasSurfacePlants(biome as Biome) as bool {
    val extendedBiome as IExtendedBiome = BOPBiomes.REG_INSTANCE.getExtendedBiome(biome);
    if (!isNull(extendedBiome)) {
        val manager = extendedBiome.getGenerationManager();
        val plantStages as GeneratorStage[] = [GeneratorStage.TREE, GeneratorStage.FLOWERS, GeneratorStage.GRASS,
            GeneratorStage.CACTUS, GeneratorStage.DEAD_BUSH, GeneratorStage.REED, GeneratorStage.LILYPAD, GeneratorStage.PUMPKIN];
        for stage in plantStages {
            if (manager.getGeneratorsForStage(stage).toArray().length > 0) {
                return true;
            }
        }
    }

    if (biome instanceof BOPBiome) {
        return false;
    }

    val biomeId as string = biome.getRegistryName().toString();
    if (biomeId == "minecraft:hell" || biomeId == "minecraft:sky" || biomeId == "minecraft:void") {
        return false;
    }

    val decorator as BiomeDecorator = biome.decorator;
    return decorator.treesPerChunk > 0 || (decorator.treesPerChunk == 0 && decorator.extraTreeChance > 0.0f)
        || decorator.flowersPerChunk > 0 || decorator.grassPerChunk > 0 || decorator.deadBushPerChunk > 0
        || decorator.cactiPerChunk > 0 || decorator.reedsPerChunk > 0 || decorator.waterlilyPerChunk > 0;
}

val botanistTrait = ToolTraitBuilder.create("botanist");
botanistTrait.color = Color.fromHex("ffffff").getIntColor();
botanistTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.botanistTrait.name");
botanistTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.botanistTrait.desc");
botanistTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        val biome as Biome = player.world.native.getBiome(player.position.native);
        if (botanistHasSurfacePlants(biome)) {
            return newDamage * 1.3f;
        }
    }
    return newDamage;
};
botanistTrait.register();

val burnoutTrait = ToolTraitBuilder.create("burnout");
burnoutTrait.color = Color.fromHex("ffffff").getIntColor();
burnoutTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.burnoutTrait.name");
burnoutTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.burnoutTrait.desc");
burnoutTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (isCritical && !target.world.remote && target.isBurning) {
        val remainingFireTicks as int = target.nbt.Fire as int;
        target.extinguish();
        val remainingFireSeconds as float = (remainingFireTicks as float) / 20.0f;
        val bonusPercent as float = Math.min(remainingFireSeconds * 5.0f, 500.0f) as float;
        return newDamage * (1.0f + bonusPercent / 100.0f);
    }
    return newDamage;
};
burnoutTrait.register();

val vicious_bladeTrait = ToolTraitBuilder.create("vicious_blade");
vicious_bladeTrait.color = Color.fromHex("ffffff").getIntColor();
vicious_bladeTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.vicious_bladeTrait.name");
vicious_bladeTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.vicious_bladeTrait.desc");
vicious_bladeTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker.world.remote) {
        return newDamage;
    }
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        for slot in 0 to player.inventorySize {
            val book as IItemStack = player.getInventoryStack(slot);
            if (isNull(book)) {
                continue;
            }
            val id as string = book.definition.id;
            if (id != "abyssalcraft:necronomicon" && id != "abyssalcraft:necronomicon_cor"
                && id != "abyssalcraft:necronomicon_dre" && id != "abyssalcraft:necronomicon_omt"
                && id != "abyssalcraft:abyssalnomicon") {
                continue;
            }
            if (isNull(book.tag) || isNull(book.tag.PotEnergy)) {
                continue;
            }
            val energy as float = book.tag.PotEnergy as float;
            if (energy >= 2500.0f) {
                val remaining as float = energy - 2500.0f;
                book.mutable().updateTag({PotEnergy : remaining});
                if ((player.getInventoryStack(slot).tag.PotEnergy as float) == remaining) {
                    return newDamage * 1.9f;
                }
                return newDamage * 0.8f;
            }
        }
    }
    return newDamage * 0.8f;
};
vicious_bladeTrait.register();

val plague_retreatTrait = ToolTraitBuilder.create("plague_retreat");
plague_retreatTrait.color = Color.fromHex("ffffff").getIntColor();
plague_retreatTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.plague_retreatTrait.name");
plague_retreatTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.plague_retreatTrait.desc");
plague_retreatTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    var multiplier as float = 1.0f;
    if (target.isPotionActive(<potion:abyssalcraft:cplague>)) {
        multiplier *= 1.4f;
    }
    if (target.isPotionActive(<potion:abyssalcraft:dplague>) || target.isPotionActive(<potion:abyssalcraft:dplague_long>)) {
        multiplier *= 1.4f;
    }
    if (target.isPotionActive(<potion:gct_additions:abyssplague>)) {
        multiplier *= 1.4f;
    }
    return newDamage * multiplier;
};
plague_retreatTrait.register();

val insensibleTrait = ToolTraitBuilder.create("insensible");
insensibleTrait.color = Color.fromHex("91a8bb").getIntColor();
insensibleTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.insensibleTrait.name");
insensibleTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.insensibleTrait.desc");
insensibleTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer && !isNull(target)
        && target.motionX == 0.0d && target.motionY == 0.0d && target.motionZ == 0.0d) {
        return newDamage * 1.9f;
    }
    return newDamage;
};
insensibleTrait.register();

val cold_avoidanceTrait = ToolTraitBuilder.create("cold_avoidance");
cold_avoidanceTrait.color = Color.fromHex("6cd5e7").getIntColor();
cold_avoidanceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.cold_avoidanceTrait.name");
cold_avoidanceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.cold_avoidanceTrait.desc");
cold_avoidanceTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (wasHit && damageDealt > 0.0f && attacker instanceof IPlayer && !attacker.world.remote
        && attacker.dimension == 43 && !isNull(target) && target.health <= 0.0f) {
        val player as IPlayer = attacker;
        val reduction as int = 200 + (Math.floor(Math.random() * 801.0d) as int);
        NilfheimErosion.addValue(player.native, -(reduction as double));
    }
};
cold_avoidanceTrait.register();

val qi_deviationTrait = ToolTraitBuilder.create("qi_deviation");
qi_deviationTrait.color = Color.fromHex("952a52").getIntColor();
qi_deviationTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.qi_deviationTrait.name");
qi_deviationTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.qi_deviationTrait.desc");
qi_deviationTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    return newDamage * 2.0f;
};
qi_deviationTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (!wasHit || damageDealt <= 0.0f || !(attacker instanceof IPlayer) || attacker.world.remote
        || isNull(target) || target instanceof IPlayer || target.health > 0.0f) {
        return;
    }
    val player as IPlayer = attacker;
    val sanityLoss as float = target.native.isCreatureType(EnumCreatureType.MONSTER, false) ? 10.0f : 20.0f;
    val data = player.native.getEntityData();
    data.setFloat("sanityAbyss", Math.max(-100.0f, data.getFloat("sanityAbyss") - sanityLoss) as float);
};
qi_deviationTrait.register();

function getSeasonalToolSeason(world as IWorld) as Season {
    if (!SeasonsConfig.isDimensionWhitelisted(world.dimension)) {
        return null;
    }
    return SeasonHelper.getSeasonState(world.native).getSeason();
}

val seasonalTrait = ToolTraitBuilder.create("seasonal");
seasonalTrait.color = Color.fromHex("79b85a").getIntColor();
seasonalTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.seasonalTrait.name");
seasonalTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.seasonalTrait.desc");
seasonalTrait.getMiningSpeed = function(trait, tool, event) {
    if (!event.canceled && !ToolHelper.isBroken(tool.native)
        && getSeasonalToolSeason(event.player.world) == Season.SPRING) {
        event.newSpeed = event.newSpeed * 2.0f;
    }
};
seasonalTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    val season = getSeasonalToolSeason(attacker.world);
    if (season == Season.SUMMER && (target.immuneToFire || target.isPotionActive(<potion:minecraft:fire_resistance>))) {
        return newDamage * 2.0f;
    }
    if (season == Season.AUTUMN && target.health < target.maxHealth * 0.5f) {
        return newDamage * 2.0f;
    }
    if (season == Season.WINTER && attacker.world.isRaining()) {
        return newDamage * 2.0f;
    }
    return newDamage;
};
seasonalTrait.calcKnockBack = function(trait, tool, attacker, target, damage, originalKnockBack, newKnockBack, isCritical) {
    if (getSeasonalToolSeason(attacker.world) == Season.AUTUMN) {
        return newKnockBack + 4.0f;
    }
    return newKnockBack;
};
seasonalTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (!wasHit || attacker.world.remote) {
        return;
    }
    val season = getSeasonalToolSeason(attacker.world);
    if (season == Season.SUMMER) {
        target.setFire(5);
    } else if (season == Season.WINTER && target.isBurning) {
        target.extinguish();
    }
};
seasonalTrait.register();

val springTrait = ToolTraitBuilder.create("spring");
springTrait.color = Color.fromHex("79b85a").getIntColor();
springTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.springTrait.name");
springTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.springTrait.desc");
springTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (!wasHit || !(attacker instanceof IPlayer) || attacker.world.remote) {
        return;
    }
    val player as IPlayer = attacker;
    val maxHealth as float = player.maxHealth;
    val health as float = player.health;
    if (health >= maxHealth * 0.60f) {
        return;
    }

    val data = player.native.getEntityData();
    val now as long = FMLCommonHandler.instance().getMinecraftServerInstance().getWorld(0).getTotalWorldTime();
    val nextHeal as long = data.getLong("greedycraft.springNextHeal");
    if (now < nextHeal) {
        return;
    }

    val healFraction as float = getSeasonalToolSeason(player.world) == Season.SPRING ? 0.03f : 0.01f;
    val healAmount as float = Math.min(maxHealth * healFraction, maxHealth * 0.80f - health);
    if (healAmount > 0.0f) {
        data.setLong("greedycraft.springNextHeal", now + 15 as long);
        player.heal(healAmount);
    }
};
springTrait.register();

val summerTrait = ToolTraitBuilder.create("summer");
summerTrait.color = Color.fromHex("f6bb42").getIntColor();
summerTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.summerTrait.name");
summerTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.summerTrait.desc");
summerTrait.onBlockHarvestDrops = function(trait, tool, event) {
    if (event.world.remote || isNull(event.player) || Math.random() >= 0.5) {
        return;
    }

    val block as IBlock = event.block;
    val blockItem as IItemStack = itemUtils.getItem(block.definition.id, block.meta);
    if (isNull(blockItem) || isNull(blockItem.ores)) {
        return;
    }
    var isOre as bool = false;
    for ore in blockItem.ores {
        if (ore.name.startsWith("ore")) {
            isOre = true;
            break;
        }
    }
    if (!isOre) {
        return;
    }

    val smelted as IItemStack = furnace.getSmeltingResult(blockItem);
    if (isNull(smelted)) {
        return;
    }

    val amount as int = getSeasonalToolSeason(event.world) == Season.SUMMER ? 3 : 1;
    event.addItem(smelted.withAmount(amount).weight(1.0f));
};
summerTrait.register();

val autumnTrait = ToolTraitBuilder.create("autumn");
autumnTrait.color = Color.fromHex("cc7439").getIntColor();
autumnTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.autumnTrait.name");
autumnTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.autumnTrait.desc");
autumnTrait.afterHit = function(trait, tool, attacker, target, damageDealt, wasCritical, wasHit) {
    if (wasHit && attacker instanceof IPlayer && !attacker.world.remote) {
        val player as IPlayer = attacker;
        player.addExperience(getSeasonalToolSeason(player.world) == Season.AUTUMN ? 45 : 15);
    }
};
autumnTrait.register();

val winterTrait = ToolTraitBuilder.create("winter");
winterTrait.color = Color.fromHex("9bd3f1").getIntColor();
winterTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.winterTrait.name");
winterTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.winterTrait.desc");
winterTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (attacker instanceof IPlayer) {
        val player as IPlayer = attacker;
        val biome as Biome = player.world.native.getBiome(player.position.native);
        if (BiomeDictionary.hasType(biome, BiomeType.COLD)) {
            return newDamage * (getSeasonalToolSeason(player.world) == Season.WINTER ? 2.4f : 1.7f);
        }
    }
    return newDamage;
};
winterTrait.register();

function championAffixCategoryLimit(category as AffixCategory) as int {
    val config = ChampionsConfig.affix;
    if (!config.useCategories) {
        return 0;
    }
    val limits = config.categoryLimits;
    if (category == AffixCategory.CC) {
        return limits.cc;
    }
    if (category == AffixCategory.OFFENSE) {
        return limits.offense;
    }
    if (category == AffixCategory.DEFENSE) {
        return limits.defense;
    }
    return 0;
}

function replaceChampionAffix(target as EntityLiving) as bool {
    val champion = ChampionCapability.getElite(target);
    if (isNull(champion) || Math.random() >= 0.8d) {
        return false;
    }

    val current = champion.getAffixIds();
    val currentIds = current.toArray();
    val tier as int = champion.getRank().getTier();
    var removedId as string = null;
    var addedId as string = null;
    var validPairs as int = 0;
    for candidate in AffixRegistry.getAllAffixes() {
        val candidateId as string = candidate.getIdentifier();
        if (champion.hasAffix(candidateId) || !candidate.canApply(target) || !AffixFilterManager.isValidAffix(candidate, target, tier)) {
            continue;
        }

        val category = candidate.getCategory();
        val limit as int = championAffixCategoryLimit(category);
        for oldAffix in currentIds {
            val oldId as string = oldAffix as string;
            val remaining = champion.getAffixIds();
            (remaining as Collection).remove(oldId);
            if (!isNull(AffixCompatibility.firstConflict(candidate, remaining))) {
                continue;
            }

            if (limit > 0) {
                var count as int = 0;
                for remainingId in remaining.toArray() {
                    val existing as Affix = AffixRegistry.getAffix(remainingId as string);
                    if (existing.getCategory() == category) {
                        count += 1;
                    }
                }
                if (count >= limit) {
                    continue;
                }
            }

            validPairs += 1;
            if (Math.random() * validPairs < 1.0d) {
                removedId = oldId;
                addedId = candidateId;
            }
        }
    }
    if (validPairs == 0) {
        return false;
    }

    (current as Collection).remove(removedId);
    current.add(addedId);
    return ChampionService.setAffixes(target, current);
}

val metamorphosisTrait = ToolTraitBuilder.create("metamorphosis");
metamorphosisTrait.color = Color.fromHex("a087d0").getIntColor();
metamorphosisTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.metamorphosisTrait.name");
metamorphosisTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.metamorphosisTrait.desc");
metamorphosisTrait.calcDamage = function(trait, tool, attacker, target, originalDamage, newDamage, isCritical) {
    if (!target.world.remote) {
        val nativeTarget = target.native;
        if (nativeTarget instanceof EntityLiving && replaceChampionAffix(nativeTarget as EntityLiving)) {
            return newDamage * 1.5f;
        }
    }
    return newDamage;
};
metamorphosisTrait.register();

val replayTrait = ToolTraitBuilder.create("replay");
replayTrait.color = Color.fromHex("a95dbe").getIntColor();
replayTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.replayTrait.name");
replayTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.replayTrait.desc");
replayTrait.register();

val dubheRadianceTrait = ToolTraitBuilder.create("dubhe_radiance");
dubheRadianceTrait.color = Color.fromHex("e0e7ff").getIntColor();
dubheRadianceTrait.localizedName = game.localize("greedycraft.tconstruct.tool_trait.dubheRadianceTrait.name");
dubheRadianceTrait.localizedDescription = game.localize("greedycraft.tconstruct.tool_trait.dubheRadianceTrait.desc");
dubheRadianceTrait.register();
