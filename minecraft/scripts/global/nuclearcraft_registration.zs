#loader preinit

import mods.nuclearcraft.Registration;
import mods.nuclearcraft.NCOFissionChecker;
import mods.nuclearcraft.IFissionSink;
import mods.nuclearcraft.CoolerRegistration;
import mods.nuclearcraft.IFissionCooler;
import mods.nuclearcraft.IFissionGroup;
import mods.nuclearcraft.IFissionPattern;

Registration.registerFissionSink("sodium", 160, "two axial lithium sinks");
Registration.registerFissionSink("potassium", 200, "exactly one sodium sink");
Registration.registerFissionSink("rubidium", 240, "exactly one potassium sink");
Registration.registerFissionSink("cesium", 280, "exactly one rubidium sink");
Registration.registerFissionSink("everite", 40, function(world, position, sink) {
    var hasOtherSink = false;
    for neighbor in sink.neighbor {
        if (neighbor.isSink) {
            if (neighbor.coolerType == "everite") {
                return false;
            }
            hasOtherSink = true;
        }
    }
    return hasOtherSink;
}, "必须接触至少一个有效的任意散热器，且不能接触任何其他的万化散热器");

val copperCooler = "copper";
val obsidianCooler = "obsidian";
val netherBrickCooler = "nether_brick";
val osmiumCooler = "osmium";
val everiteCooler = "everite";

val durasteelCooler = "durasteel";
val aeonsteelCooler = "aeonsteel";
val chromasteelCooler = "chromasteel";
val cosmiliteCooler = "cosmilite";
val finalliumCooler = "finallium";
val manyullynCooler = "manyullyn";
val cobaltCooler = "cobalt";
val arditeCooler = "ardite";
val flashiteCooler = "flashite";
val overlaiteCooler = "overlaite";

CoolerRegistration.requireCooler(copperCooler);
CoolerRegistration.requireCooler(obsidianCooler);
CoolerRegistration.requireCooler(netherBrickCooler);
CoolerRegistration.requireCooler(osmiumCooler);
CoolerRegistration.requireCooler(everiteCooler);

function hasEffectiveCoolerNeighbor(cooler as IFissionCooler, id as string) as bool {
    for neighbor in cooler.neighbor {
        if (neighbor.isSink && neighbor.activated) {
            if (neighbor.coolerType == id) {
                return true;
            }
        }
    }
    return false;
}

function countEffectiveCoolerNeighbors(cooler as IFissionCooler, id as string) as int {
    var count = 0;
    for neighbor in cooler.neighbor {
        if (neighbor.isSink && neighbor.activated) {
            if (neighbor.coolerType == id) {
                count += 1;
            }
        }
    }
    return count;
}

function hasPassiveModerator(cooler as IFissionCooler) as bool {
    for neighbor in cooler.neighbor {
        if (neighbor.isModerator && neighbor.isPassiveModerator) {
            return true;
        }
    }
    return false;
}

function hasActiveModerator(cooler as IFissionCooler) as bool {
    for neighbor in cooler.neighbor {
        if (neighbor.isActiveModerator) {
            return true;
        }
    }
    return false;
}

function countReactorCasings(cooler as IFissionCooler) as int {
    var count = 0;
    for neighbor in cooler.neighbor {
        if (neighbor.isCasing) {
            count += 1;
        }
    }
    return count;
}

function countFunctionalFuelNeighbors(cooler as IFissionCooler) as int {
    var count = 0;
    for neighbor in cooler.neighbor {
        if (neighbor.isCell && neighbor.activated) {
            count += 1;
        }
    }
    return count;
}

function hasCasingEligibleGroupCooler(cooler as IFissionCooler, id as string) as bool {
    val group as IFissionGroup = cooler.group;
    if (isNull(group)) {
        return false;
    }
    for other in group.getCoolers(id) {
        if (countReactorCasings(other) == 2) {
            return true;
        }
    }
    return false;
}

function tierRule(cooler as IFissionCooler, cells as int, previous as string) as bool {
    val group as IFissionGroup = cooler.group;
    if (!hasPassiveModerator(cooler) || isNull(group) || group.getFunctionalCellCount() < cells) {
        return false;
    }
    return group.getCoolerCount(previous) >= 1;
}

function balanceCooling(cooler as IFissionCooler) as int {
    val group as IFissionGroup = cooler.group;
    if (isNull(group)) {
        return 0;
    }
    val flashes = group.getCoolerCount("flashite");
    val overlays = group.getCoolerCount("overlaite");
    return 50 + (flashes + overlays) * 5;
}

CoolerRegistration.register("chalcocite", 125, function(world, position, cooler) {
    return countEffectiveCoolerNeighbors(cooler, copperCooler) >= 2;
}, "相邻至少两个有效铜散热器");

CoolerRegistration.register(durasteelCooler, 100, function(world, position, cooler) {
    val group as IFissionGroup = cooler.group;
    return hasPassiveModerator(cooler) && !isNull(group) && group.getFunctionalCellCount() >= 8;
}, "相邻至少一个被动减速剂，集群中存在至少8个有效燃料单元");

CoolerRegistration.register(aeonsteelCooler, 200, function(world, position, cooler) {
    return tierRule(cooler, 27, durasteelCooler);
}, "相邻至少一个被动减速剂，集群中存在至少27个有效燃料单元和至少8个有效耐钢散热器");

CoolerRegistration.register(chromasteelCooler, 300, function(world, position, cooler) {
    return tierRule(cooler, 64, aeonsteelCooler);
}, "相邻至少一个被动减速剂，集群中存在至少64个有效燃料单元和至少27个有效恒钢散热器");

CoolerRegistration.register(cosmiliteCooler, 400, function(world, position, cooler) {
    return tierRule(cooler, 125, chromasteelCooler);
}, "相邻至少一个被动减速剂，集群中存在至少125个有效燃料单元和至少64个有效炫钢散热器");

CoolerRegistration.register(finalliumCooler, 500, function(world, position, cooler) {
    return tierRule(cooler, 216, cosmiliteCooler);
}, "相邻至少一个被动减速剂，集群中存在至少216个有效燃料单元和至少125个有效寰宇散热器");

CoolerRegistration.register("neutronium", -20, function(world, position, cooler) {
    return countFunctionalFuelNeighbors(cooler) >= 2;
}, "相邻至少两个有效燃料单元；独立作为六向中子源工作", true);

CoolerRegistration.register("reactor_conductor", 1, function(world, position, cooler) {
    var hasOtherCooler = false;
    for neighbor in cooler.neighbor {
        if (neighbor.isSink && neighbor.activated) {
            if (neighbor.coolerType == everiteCooler) {
                return false;
            }
            hasOtherCooler = true;
        }
    }
    return hasOtherCooler;
}, "相邻至少一个其他有效散热器，且不能相邻任何万化散热器");

CoolerRegistration.register(manyullynCooler, 180, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, cobaltCooler)
        && hasEffectiveCoolerNeighbor(cooler, arditeCooler);
}, "相邻至少一个有效钴散热器和一个有效阿迪特散热器");

CoolerRegistration.register("draconium", 200, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, manyullynCooler) && hasActiveModerator(cooler);
}, "相邻至少一个有效玛玉灵散热器和一个已激活减速剂");

CoolerRegistration.register(osmiumCooler, 40, function(world, position, cooler) {
    return hasActiveModerator(cooler);
}, "相邻至少一个已激活减速剂");

CoolerRegistration.register("osmium_glowstone_obsidian", 120, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, osmiumCooler)
        && hasEffectiveCoolerNeighbor(cooler, obsidianCooler);
}, "相邻至少一个有效锇散热器和一个有效黑曜石散热器");

CoolerRegistration.register(cobaltCooler, 55, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, netherBrickCooler);
}, "相邻至少一个有效地狱砖散热器");

CoolerRegistration.register(arditeCooler, 55, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, netherBrickCooler);
}, "相邻至少一个有效地狱砖散热器");

CoolerRegistration.register(flashiteCooler, 20, function(world, position, cooler) {
    return countReactorCasings(cooler) == 2 && hasCasingEligibleGroupCooler(cooler, overlaiteCooler);
}, "相邻恰好两个裂变反应堆外壳，且集群中存在至少一个有效叠金散热器");

CoolerRegistration.register(overlaiteCooler, 20, function(world, position, cooler) {
    return countReactorCasings(cooler) == 2 && hasCasingEligibleGroupCooler(cooler, flashiteCooler);
}, "相邻恰好两个裂变反应堆外壳，且集群中存在至少一个有效闪金散热器");

CoolerRegistration.register("balance_matrix", function(cooler) {
    return balanceCooling(cooler);
}, function(world, position, cooler) {
    val group as IFissionGroup = cooler.group;
    if (isNull(group)) {
        return false;
    }
    return countEffectiveCoolerNeighbors(cooler, flashiteCooler) == 1
        && countEffectiveCoolerNeighbors(cooler, overlaiteCooler) == 1
        && countReactorCasings(cooler) == 2
        && group.getCoolerCount(flashiteCooler) == group.getCoolerCount(overlaiteCooler);
}, "相邻恰好一个闪金和一个叠金散热器、恰好两个反应堆外壳，且集群内有效闪金与叠金数量相等；散热速率=50+(N1+N2)×5 H/t");
