import crafttweaker.player.IPlayer;

import native.erebus.events.PlayerMudWalkEvent;

events.register(function(event as PlayerMudWalkEvent) {
    var player as IPlayer = event.getPlayer().wrapper;
    if (player.hasArmorTrait("erebus_walker_armor")) {
        event.setApplyMud(false);
    }else {
        event.setApplyMud(true);
    }
});