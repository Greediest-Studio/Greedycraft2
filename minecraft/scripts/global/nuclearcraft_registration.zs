#loader preinit

import mods.nuclearcraft.Registration;
import mods.nuclearcraft.NCOFissionChecker;
import mods.nuclearcraft.IFissionSink;

Registration.registerFissionSink("sodium", 160, "two axial lithium sinks");
Registration.registerFissionSink("potassium", 200, "exactly one sodium sink");
Registration.registerFissionSink("rubidium", 240, "exactly one potassium sink");
Registration.registerFissionSink("cesium", 280, "exactly one rubidium sink");
Registration.registerFissionSink("everite", 40, function(world, position, sink) {
    var hasOtherSink = false;
    for neighbor in sink.neighbor {
        if (neighbor.isSink) {
            var neighborSink as IFissionSink = neighbor as IFissionSink;
            if (neighborSink.type == "everite") {
                return false;
            }
            hasOtherSink = true;
        }
    }
    return hasOtherSink;
}, "必须接触至少一个有效的任意散热器，且不能接触任何其他的万化散热器");
