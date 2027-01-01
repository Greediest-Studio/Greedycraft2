#reloadable
#priority 3000
#sideonly client

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;

import native.net.minecraftforge.event.entity.player.ItemTooltipEvent;
import native.net.minecraft.client.gui.GuiScreen;
import mods.ticlib.TicTool;
import mods.zenutils.NetworkHandler;
import mods.ctutils.utils.Math;

var EIOitemLevelList as string[string] = {
    "ometweaks:blackhole_capacitor": "§7全局等级： §f6.0",
    "ometweaks:creative_capacitor": "§7全局等级： §d7.0",
    "ometweaks:twilit_capacitor": "§7全局等级： §f6.3",
    "ometweaks:clock_capacitor": "§7全局等级： §b4.4",
    "ometweaks:curse_capacitor": "§7全局等级： §f6.2",
    "ometweaks:killer_capacitor": "§7全局等级： §f6.6",
    "ometweaks:mist_capacitor": "§7全局等级： §b4.7",
    "ometweaks:sharpen_capacitor": "§7全局等级： §f5.5",
    "ometweaks:boundless_capacitor": "§7全局等级： §d7.5",
    "avaritiaio:infinitecapacitor": "§7全局等级： §c1§e0§a.§b0"
};

// 璀璨祭坛中各星座水晶的基础产率和速度修正
global brightAltarTooltipYieldCoefficients as double[string] = {
    "astralsorcery.constellation.discidia" : 0.12d,
    "astralsorcery.constellation.armara" : 0.06d,
    "astralsorcery.constellation.vicio" : 0.03d,
    "astralsorcery.constellation.aevitas" : 0.20d,
    "astralsorcery.constellation.evorsio" : 0.08d,
    "astralsorcery.constellation.lucerna" : 0.10d,
    "astralsorcery.constellation.mineralis" : 0.16d,
    "astralsorcery.constellation.horologium" : 0.02d,
    "astralsorcery.constellation.octans" : 0.04d,
    "astralsorcery.constellation.bootes" : 0.12d,
    "astralsorcery.constellation.fornax" : 0.25d,
    "astralsorcery.constellation.pelotrio" : 0.30d
};

global brightAltarTooltipSpeedCoefficients as double[string] = {
    "astralsorcery.constellation.discidia" : 0.10d,
    "astralsorcery.constellation.armara" : 0.45d,
    "astralsorcery.constellation.vicio" : 0.85d,
    "astralsorcery.constellation.aevitas" : 0.05d,
    "astralsorcery.constellation.evorsio" : 0.25d,
    "astralsorcery.constellation.lucerna" : 0.15d,
    "astralsorcery.constellation.mineralis" : 0.10d,
    "astralsorcery.constellation.horologium" : 1.20d,
    "astralsorcery.constellation.octans" : 0.50d,
    "astralsorcery.constellation.bootes" : 0.30d,
    "astralsorcery.constellation.fornax" : -0.10d,
    "astralsorcery.constellation.pelotrio" : -0.20d
};

// 星座 ID 到中文名称的映射，用于水晶提示文本
global brightAltarTooltipConstellationNames as string[string] = {
    "astralsorcery.constellation.discidia" : "非攻座",
    "astralsorcery.constellation.armara" : "遁甲座",
    "astralsorcery.constellation.vicio" : "虚御座",
    "astralsorcery.constellation.aevitas" : "生息座",
    "astralsorcery.constellation.evorsio" : "解离座",
    "astralsorcery.constellation.lucerna" : "圣芒座",
    "astralsorcery.constellation.mineralis" : "晶金座",
    "astralsorcery.constellation.horologium" : "时钟座",
    "astralsorcery.constellation.octans" : "南极座",
    "astralsorcery.constellation.bootes" : "牧夫座",
    "astralsorcery.constellation.fornax" : "天炉座",
    "astralsorcery.constellation.pelotrio" : "唤生座"
};

// 将增幅格式化为带正负号和百分号的两位小数
function formatBrightAltarTooltipPercent(value as double) as string {
    val rounded as double = (Math.round(value * 100.0d) as double) / 100.0d;
    return (rounded >= 0.0d ? "+" : "") ~ rounded as string ~ "%";
}

function getBrightAltarCrystalTooltip(itemStack as IItemStack) as string {
    if (isNull(itemStack.tag) || !(itemStack.tag has "astralsorcery")) {
        return "";
    }
    val astralData as IData = itemStack.tag.memberGet("astralsorcery") as IData;
    if (!(astralData has "constellationName")) {
        return "";
    }
    val constellationId as string = astralData.memberGet("constellationName") as string;
    if (!(brightAltarTooltipYieldCoefficients.keys has constellationId)) {
        return "§7璀璨祭坛增幅：该星座暂未配置效果";
    }
    val yieldBonus as double = brightAltarTooltipYieldCoefficients[constellationId] * 100.0d;
    val speedBonus as double = brightAltarTooltipSpeedCoefficients[constellationId] * 100.0d;
    val constellationName as string = brightAltarTooltipConstellationNames[constellationId];
    return "§7璀璨祭坛增幅: §b" ~ constellationName ~ "\n§7产率: §6" ~ formatBrightAltarTooltipPercent(yieldBonus) ~ "\n§7速度: §6" ~ formatBrightAltarTooltipPercent(speedBonus);
}

NetworkHandler.registerServer2ClientMessage("greedycraftBigDipperLevels", function(player, byteBuf) {
    player.native.getEntityData().setInteger("greedycraft.bigDipperMask", byteBuf.readInt());
    player.native.getEntityData().setInteger("greedycraft.bigDipperLevels", byteBuf.readInt());
});

events.register(function(event as ItemTooltipEvent) {

    var itemStack as IItemStack = event.getItemStack().wrapper;

    if (!isNull(itemStack) && !isNull(itemStack.definition)){
        // 天体共鸣水晶的璀璨祭坛增幅仅在按住 Shift 时显示
        if (itemStack.definition.id == "astralsorcery:blockcelestialcollectorcrystal" || itemStack.definition.id == "gctcore:eternal_collector_crystal") {
            if (GuiScreen.isShiftKeyDown()) {
                val crystalTooltip as string = getBrightAltarCrystalTooltip(itemStack);
                if (crystalTooltip != "" && event.getToolTip().length >= 2) {
                    var constellationLine as int = -1;
                    var tooltipIndex as int = 0;
                    while (tooltipIndex < event.getToolTip().length) {
                        if (event.getToolTip()[tooltipIndex] has "收集星能") {
                            constellationLine = tooltipIndex;
                            break;
                        }
                        tooltipIndex += 1;
                    }
                    if (constellationLine >= 0) {
                        event.getToolTip()[0 .. constellationLine].add(crystalTooltip);
                    } else {
                        event.getToolTip()[0 .. 1].add(crystalTooltip);
                    }
                }
            }
        }

        //EIO Capacitor Tooltip
        if (EIOitemLevelList.keys has itemStack.definition.id) {
            if (GuiScreen.isShiftKeyDown() && event.getToolTip().length >= 2) {
                event.getToolTip()[0 .. 1].add("§7机器升级\n增加储能和速率/工作范围");
            } else {
                event.getToolTip()[0 .. 1].add("§7机器升级\n§f§o<按住Shift>");
            }
            if (event.getToolTip().length >= 4) {
                event.getToolTip()[0 .. 3].add(EIOitemLevelList[itemStack.definition.id]);
            }
        }

        //Crimson Ring Tooltip
        if (itemStack.definition.id == <contenttweaker:bauble_crimson_ring>.definition.id) {
            if (!isNull(itemStack.tag.crimsonPower) && event.getToolTip().length >= 4) {
                var crimsonPower as int = itemStack.tag.crimsonPower as int;
                event.getToolTip()[0 .. 3].add("§7血腥意志：" + crimsonPower as string);
            }
        }

        //Botania Reward Bag Tooltip
        if (itemStack.definition.id == <additions:reward_bag_funf>.definition.id) {
            if (GuiScreen.isShiftKeyDown() && event.getToolTip().length >= 2) {
                event.getToolTip()[0 .. 1].add("§7开启后有概率获得以下物品§r\n" +
                    "§f英雄勋章 x3 12.20%§r\n" +
                    "§f神话钢锭 x4 12.20%§r\n" +
                    "§f植物之魂 x5 9.76%§r\n" +
                    "§f奥利哈刚锭 x3 8.13%§r\n" +
                    "§f植物魂锭 x3 8.13%§r\n" +
                    "§f蒲公英锭 x5 6.50%§r\n" +
                    "§f金雏菊锭 x5 6.50%§r\n" +
                    "§f勿忘我锭 x5 6.50%§r\n" +
                    "§f血玫瑰锭 x5 6.50%§r\n" +
                    "§f秋海棠锭 x5 6.50%§r\n" +
                    "§f康乃馨锭 x5 6.50%§r\n" +
                    "§f盖亚之心 x2 4.88%§r\n" +
                    "§f挑战券 x2 4.88%§r\n" +
                    "§6二十二径源泉(Ain Soph Aur) x1 0.81%§r"
                );
            } else {
                event.getToolTip()[0 .. 1].add("§7按住§bSHIFT§7显示更多§r");
            }
        }

        //Hexable Basement Trait Tooltip
        if (TicTool.hasTrait(itemStack, "hexable_basement") || TicTool.hasTrait(itemStack, "hexable_basement_armor")) {
            var tooltips = event.getToolTip();
            var location as int = -1;
            var str as string = "";
            for i in 0 to tooltips.length {
                var tooltip as string = tooltips[i];
                if (tooltip has "六元轮转") {
                    location = i;
                    str = tooltip;
                    break;
                }
            }
            if (!isNull(itemStack.tag.hexableBasement)) {
                var aqua as int = itemStack.tag.hexableBasement.aqua as int;
                var ignis as int = itemStack.tag.hexableBasement.ignis as int;
                var terra as int = itemStack.tag.hexableBasement.terra as int;
                var aer as int = itemStack.tag.hexableBasement.aer as int;
                var ordo as int = itemStack.tag.hexableBasement.ordo as int;
                var perditio as int = itemStack.tag.hexableBasement.perditio as int;
                if (location != -1 && event.getToolTip().length >= location + 2) {
                    event.getToolTip()[0 .. location + 1].add("§3六元-水: " + aqua as string + "/4000§r\n§c六元-火: " + ignis as string + "/4000§r\n§2六元-地: " + terra as string + "/4000§r\n§b六元-风: " + aer as string + "/4000§r\n§f六元-序: " + ordo as string + "/4000§r\n§8六元-熵: " + perditio as string + "/4000§r");
                }
            }
        }

        //寰球词条计数
        if (TicTool.hasTrait(itemStack, "globiome") || TicTool.hasTrait(itemStack, "globiome_armor")) {
            if (!isNull(itemStack.tag.globiome)) {
                val list = itemStack.tag.globiome;
                val toolTipListLength = event.getToolTip().length;
                if (event.getToolTip().length >= toolTipListLength - 2) {
                    event.getToolTip()[0 .. (toolTipListLength - 3)].add("已走过生物群系数量：" + list.length);
                }
            }
        }

        // Big Dipper Radiance
        var starTraitNames as string[] = [];
        for star in bigDipperStars {
            val traitId = star + "_radiance";
            if (TicTool.hasTrait(itemStack, traitId)) {
                starTraitNames += game.localize("greedycraft.tconstruct.tool_trait." + star + "RadianceTrait.name");
            }
            if (TicTool.hasTrait(itemStack, traitId + "_armor")) {
                starTraitNames += game.localize("greedycraft.tconstruct.armor_trait." + star + "RadianceTrait.name");
            }
        }
        if (starTraitNames.length > 0) {
            val tooltips = event.getToolTip();
            var starLine as int = -1;
            for line in 1 to tooltips.length {
                for traitName in starTraitNames {
                    if (traitName != "" && tooltips[line] has traitName) {
                        starLine = line;
                        break;
                    }
                }
                if (starLine >= 0) {
                    break;
                }
            }
            if (starLine >= 0) {
                val viewer = event.getEntityPlayer();
                var mask as int = isNull(viewer) ? 0 : viewer.getEntityData().getInteger("greedycraft.bigDipperMask");
                var packedLevels as int = isNull(viewer) ? 0 : viewer.getEntityData().getInteger("greedycraft.bigDipperLevels");
                var lit as bool[] = [];
                var levels as int[] = [];
                var colors as string[] = [];
                val levelColors as string[] = ["white", "%2399E68A", "%2356A8FF", "%23B77AFF", "%23FFA74D"];
                for star in bigDipperStars {
                    val active = mask % 2 == 1;
                    val level = packedLevels % 16;
                    lit += active;
                    levels += level;
                    val band as int = level > 0 ? (level - 1) / 3 : 0;
                    colors += active ? levelColors[band] : "%23555555";
                    mask = mask / 2;
                    packedLevels = packedLevels / 16;
                }

                // Draw the numerals as SVG strokes so they do not depend on a font.
                val roman as string[] = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI", "XII", "XIII", "XIV", "XV"];
                val x as int[] = [150, 143, 104, 108, 77, 47, 13];
                val y as int[] = [17, 45, 41, 24, 20, 12, 23];
                var svg as string = "%3Csvg xmlns='http://www.w3.org/2000/svg' width='160' height='52' viewBox='0 0 160 52'%3E";
                for starIndex in 0 to 6 {
                    val next = starIndex + 1;
                    val color = lit[starIndex] && lit[next] ? "white" : "%23555555";
                    svg += "%3Cpath d='M" + x[starIndex] + " " + y[starIndex] + "L" + x[next] + " " + y[next]
                        + "' stroke='" + color + "' stroke-width='1.8'/%3E";
                }
                for starIndex in 0 to 7 {
                    val color = colors[starIndex];
                    svg += "%3Ccircle cx='" + x[starIndex] + "' cy='" + y[starIndex] + "' r='3' fill='" + color + "'/%3E";
                    if (lit[starIndex] && levels[starIndex] > 0) {
                        val numeral = roman[levels[starIndex]];
                        val top = y[starIndex] - 11;
                        var left as int = x[starIndex] - (numeral.length * 4 - 1) / 2;
                        var strokes as string = "";
                        for letter in 0 to numeral.length {
                            val glyph = numeral.substring(letter, letter + 1);
                            if (glyph == "I") {
                                strokes += "M" + (left + 1) + " " + top + "v5";
                            } else if (glyph == "V") {
                                strokes += "M" + left + " " + top + "l1.5 5 1.5-5";
                            } else {
                                strokes += "M" + left + " " + top + "l3 5m0-5l-3 5";
                            }
                            left += 4;
                        }
                        svg += "%3Cpath d='" + strokes + "' fill='none' stroke='" + color + "'/%3E";
                    }
                }
                svg += "%3C/svg%3E";
                event.getToolTip()[0 .. (starLine + 1)].add("<svg:data:image/svg+xml," + svg + ">[height=34]");
            }
        }

        //Imitation Trait Tooltip
        if (TicTool.hasTrait(itemStack, "imitation")) {
            var tooltips = event.getToolTip();
            var location as int = -1;
            var str as string = "";
            var count as int = -1;
            for i in 0 to tooltips.length {
                var tooltip as string = tooltips[i];
                if (tooltip has "模拟") {
                    location = i;
                    str = tooltip;
                    break;
                }
            }
            if (!isNull(itemStack.tag.imitationCount)) {
                count = itemStack.tag.imitationCount as int;
            }
            if (location != -1 && count != -1 && event.getToolTip().length >= location + 2) {
                event.getToolTip()[0 .. location].add(str + ": " + count + "/10");
                event.getToolTip().remove(location + 1);
            }
        }
        if (TicTool.hasTrait(itemStack, "imitation_armor") && !TicTool.hasTrait(itemStack, "imitation")) {
            var tooltips = event.getToolTip();
            var location as int = -1;
            var str as string = "";
            var count as int = -1;
            for i in 0 to tooltips.length {
                var tooltip as string = tooltips[i];
                if (tooltip has "模拟") {
                    location = i;
                    str = tooltip;
                    break;
                }
            }
            if (!isNull(itemStack.tag.imitationCount)) {
                count = itemStack.tag.imitationCount as int;
            }
            if (location != -1 && count != -1 && event.getToolTip().length >= location + 2) {
                event.getToolTip()[0 .. location].add(str + ": " + count + "/4");
                event.getToolTip().remove(location + 1);
            }
        }

        //Radiation Trait Tooltip
        if (event.getToolTip().length >= 2) {
            if (TicTool.hasTrait(itemStack, "active_source6")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§c辐射： 192 mRad/t" : "§c辐射： 384 mRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source6_armor")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown_armor");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§6辐射： 96 mRad/t" : "§c辐射： 192 mRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source5")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§6辐射： 9.6 mRad/t" : "§6辐射： 19.2 mRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source5_armor")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown_armor");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§6辐射： 4.8 mRad/t" : "§6辐射： 9.6 mRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source4")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§e辐射： 480 uRad/t" : "§e辐射： 960 uRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source4_armor")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown_armor");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§e辐射： 240 uRad/t" : "§e辐射： 480 uRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source3")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§e辐射： 24 uRad/t" : "§e辐射： 48 uRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source3_armor")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown_armor");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§e辐射： 12 uRad/t" : "§e辐射： 24 uRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source2")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§e辐射： 1.2 uRad/t" : "§e辐射： 2.4 uRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source2_armor")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown_armor");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§f辐射： 600 nRad/t" : "§e辐射： 1.2 uRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§f辐射： 60 nRad/t" : "§f辐射： 120 nRad/t");
            } else if (TicTool.hasTrait(itemStack, "active_source_armor")) {
                var hasSlowdown as bool = TicTool.hasTrait(itemStack, "slowdown_armor");
                event.getToolTip()[0 .. 1].add(hasSlowdown ? "§f辐射： 30 nRad/t" : "§f辐射： 60 nRad/t");
            }
        }
    }
});

