import mods.ticlib.TicEvents;
import mods.ticlib.event.ToolBuildEvent;
import mods.ticlib.event.ArmorBuildEvent;

TicEvents.onToolBuild(function(event as ToolBuildEvent) {
    event.applyRegisteredTrait("leveling_durability", 0xff0000, 1);
});

TicEvents.onArmorBuild(function(event as ArmorBuildEvent) {
    event.applyRegisteredTrait("leveling_durability_armor", 0xff0000, 1);
});
