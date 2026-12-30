#priority 90

import mods.zenutils.EventPriority;
import native.net.minecraftforge.event.entity.living.LivingExperienceDropEvent;

events.register(function(event as LivingExperienceDropEvent) {
    val victim = event.getEntityLiving();
    if (!victim.getEntityWorld().isRemote && !isNull(event.getAttackingPlayer())
        && victim.getEntityData().getBoolean("greedycraft.replayKill")) {
        val experience as int = event.getDroppedExperience();
        if (experience > 0) {
            event.setDroppedExperience(experience > 1073741823 ? 2147483647 : experience * 2);
        }
    }
}, EventPriority.lowest());
