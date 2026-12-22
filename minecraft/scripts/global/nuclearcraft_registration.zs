#loader preinit

import mods.nuclearcraft.CoolerRegistration;
import mods.nuclearcraft.IFissionCooler;
import mods.nuclearcraft.IFissionGroup;

CoolerRegistration.requireCooler("copper");
CoolerRegistration.requireCooler("obsidian");
CoolerRegistration.requireCooler("nether_brick");
CoolerRegistration.requireCooler("osmium");
CoolerRegistration.requireCooler("everite");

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

function hasAxialEffectiveCoolerNeighbors(cooler as IFissionCooler, id as string) as bool {
    val neighbors = cooler.neighbor;
    for first in neighbors {
        if (first.isSink && first.activated && first.coolerType == id) {
            val direction = cooler.getOffset(first);
            for second in neighbors {
                if (second.isSink && second.activated && second.coolerType == id
                    && cooler.getOffset(second) == !direction) {
                    return true;
                }
            }
        }
    }
    return false;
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

CoolerRegistration.register("sodium", 160, function(world, position, cooler) {
    return hasAxialEffectiveCoolerNeighbors(cooler, "lithium") && !hasEffectiveCoolerNeighbor(cooler, "water");
}, "必须接触在同一条线上的至少两个有效锂散热器，且不能接触任何有效水散热器");

CoolerRegistration.register("potassium", 240, function(world, position, cooler) {
    return countEffectiveCoolerNeighbors(cooler, "sodium") == 1 && !hasEffectiveCoolerNeighbor(cooler, "water");
}, "必须接触恰好一个有效钠散热器，且不能接触任何有效水散热器");

CoolerRegistration.register("rubidium", 320, function(world, position, cooler) {
    return countEffectiveCoolerNeighbors(cooler, "potassium") == 1 && !hasEffectiveCoolerNeighbor(cooler, "water");
}, "必须接触恰好一个有效钾散热器，且不能接触任何有效水散热器");

CoolerRegistration.register("cesium", 360, function(world, position, cooler) {
    return countEffectiveCoolerNeighbors(cooler, "rubidium") == 1 && !hasEffectiveCoolerNeighbor(cooler, "water");
}, "必须接触恰好一个有效铷散热器，且不能接触任何有效水散热器");

CoolerRegistration.register("everite", 40, function(world, position, cooler) {
    var hasOtherCooler = false;
    for neighbor in cooler.neighbor {
        if (neighbor.isSink) {
            if (neighbor.coolerType == "everite") {
                return false;
            }
            hasOtherCooler = true;
        }
    }
    return hasOtherCooler;
}, "必须接触至少一个有效的任意散热器，且不能接触任何有效的万化散热器");

CoolerRegistration.register("swinium", 125, function(world, position, cooler) {
    return countEffectiveCoolerNeighbors(cooler, "copper") >= 2;
}, "必须接触至少两个有效铜散热器");

CoolerRegistration.register("durasteel", 100, function(world, position, cooler) {
    val group as IFissionGroup = cooler.group;
    return hasPassiveModerator(cooler) && !isNull(group) && group.getFunctionalCellCount() >= 8;
}, "必须接触至少一个运行的减速剂，且集群中存在至少8个有效燃料单元");

CoolerRegistration.register("aeonsteel", 200, function(world, position, cooler) {
    return tierRule(cooler, 27, "durasteel");
}, "必须接触至少一个运行的减速剂，集群中存在至少27个有效燃料单元和至少8个有效耐钢散热器");

CoolerRegistration.register("chromasteel", 300, function(world, position, cooler) {
    return tierRule(cooler, 64, "aeonsteel");
}, "必须接触至少一个运行的减速剂，集群中存在至少64个有效燃料单元和至少27个有效恒钢散热器");

CoolerRegistration.register("cosmilite", 400, function(world, position, cooler) {
    return tierRule(cooler, 125, "chromasteel");
}, "必须接触至少一个运行的减速剂，集群中存在至少125个有效燃料单元和至少64个有效炫钢散热器");

CoolerRegistration.register("finallium", 500, function(world, position, cooler) {
    return tierRule(cooler, 216, "cosmilite");
}, "必须接触至少一个运行的减速剂，集群中存在至少216个有效燃料单元和至少125个有效寰宇散热器");

CoolerRegistration.register("neutronium", -20, function(world, position, cooler) {
    return countFunctionalFuelNeighbors(cooler) >= 2;
}, "必须接触至少两个有效燃料单元；独立作为六向中子源工作", true);

CoolerRegistration.register("reactor_conductor", 1, function(world, position, cooler) {
    var hasOtherCooler = false;
    for neighbor in cooler.neighbor {
        if (neighbor.isSink && neighbor.activated) {
            if (neighbor.coolerType == "everite") {
                return false;
            }
            hasOtherCooler = true;
        }
    }
    return hasOtherCooler;
}, "必须接触至少一个其他有效散热器，且不能接触任何万化散热器");

CoolerRegistration.register("manyullyn", 180, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, "cobalt")
        && hasEffectiveCoolerNeighbor(cooler, "ardite");
}, "必须接触至少一个有效钴散热器和一个有效阿迪特散热器");

CoolerRegistration.register("draconium", 200, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, "manyullyn") && hasActiveModerator(cooler);
}, "必须接触至少一个有效玛玉灵散热器和一个已激活减速剂");

CoolerRegistration.register("osmium", 40, function(world, position, cooler) {
    return hasActiveModerator(cooler);
}, "必须接触至少一个运行的减速剂");

CoolerRegistration.register("osgloglas", 120, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, "osmium")
        && hasEffectiveCoolerNeighbor(cooler, "obsidian");
}, "必须接触至少一个有效锇散热器和一个有效黑曜石散热器");

CoolerRegistration.register("cobalt", 55, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, "nether_brick");
}, "必须接触至少一个有效地狱砖散热器");

CoolerRegistration.register("ardite", 55, function(world, position, cooler) {
    return hasEffectiveCoolerNeighbor(cooler, "nether_brick");
}, "必须接触至少一个有效地狱砖散热器");

CoolerRegistration.register("flashite", 20, function(world, position, cooler) {
    return countReactorCasings(cooler) == 2 && hasCasingEligibleGroupCooler(cooler, "overlaite");
}, "必须接触恰好两个裂变反应堆外壳，且集群中存在至少一个有效叠金散热器");

CoolerRegistration.register("overlaite", 20, function(world, position, cooler) {
    return countReactorCasings(cooler) == 2 && hasCasingEligibleGroupCooler(cooler, "flashite");
}, "必须接触恰好两个裂变反应堆外壳，且集群中存在至少一个有效闪金散热器");

CoolerRegistration.register("balanced_matrix", function(cooler) {
    return balanceCooling(cooler);
}, function(world, position, cooler) {
    val group as IFissionGroup = cooler.group;
    if (isNull(group)) {
        return false;
    }
    return countEffectiveCoolerNeighbors(cooler, "flashite") == 1
        && countEffectiveCoolerNeighbors(cooler, "overlaite") == 1
        && countReactorCasings(cooler) == 2
        && group.getCoolerCount("flashite") == group.getCoolerCount("overlaite");
}, "必须接触恰好一个闪金和一个叠金散热器、恰好两个反应堆外壳，且集群内有效闪金与叠金数量相等；散热速率=50+(N1+N2)×5 H/t");
