import mods.ticlib.TicEvents;
import mods.ticlib.event.ArmorCacheUpdateEvent;

TicEvents.onArmorCacheUpdate(function(event as ArmorCacheUpdateEvent) {
    
    //Dragon Body Trait
    val attrs = event.player.persistentAttributes;
    if (isNull(attrs)) return;

    val amount = event.countActiveTrait("dragon_body_armor");
    val speed = "generic.movementSpeed";
    val id as uuid = "abcdefab-1234-5678-9abc-defabcdefabc";

    if (amount >= 2) {
        attrs.set(speed, "dragon_body_armor", 0.7 + 0.3 * amount, 1, id);
    } else {
        attrs.remove(speed, id);
    }
});