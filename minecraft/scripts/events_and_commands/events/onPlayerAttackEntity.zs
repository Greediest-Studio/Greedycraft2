/*
 * This script is created for the GreedyCraft II modpack by mc_Edwin.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */


#priority 90

import crafttweaker.event.PlayerAttackEntityEvent;
import crafttweaker.player.IPlayer;
import crafttweaker.entity.IEntityLivingBase;
import crafttweaker.item.IItemStack;
import crafttweaker.text.ITextComponent;
import crafttweaker.damage.IDamageSource;

import mods.contenttweaker.Commands;

events.onPlayerAttackEntity(function(event as PlayerAttackEntityEvent) {
    if (!isNull(event.target.definition)) {
        var player as IPlayer = event.player;
        var entity as IEntityLivingBase = event.target;
        val item = player.mainHandHeldItem;

        if (event.target.isType(<entity:minecraft:ender_dragon>)) {
            if (entity.health <= 0.0f) {
                player.world.catenation()
                    .run(function(world, context) {})
                    .sleep(5)
                    .then(function(world, context) {
                        Commands.call("kill @e[type=minecraft:ender_dragon]", player, world, false, true);
                    })
                    .start();
            }
        }

        //dummy fix
        if (isNull(player.mainHandHeldItem) && isNull(player.offHandHeldItem) && player.isSneaking && entity.definition.id == "testdummy:dummy") {
            if (!player.world.remote) {
                if !(player.tags has "dummy") {
                    player.addTag("dummy");
                    var itemList = player.creative ? [] as IItemStack[] : ((isNull(entity.equipmentAndArmor) ? [] as IItemStack[] : entity.equipmentAndArmor) + <testdummy:dummy>);
                    for item in itemList {
                        player.give(item);
                    }
                    entity.removeFromWorld();
                }
                player.world.catenation().run(function(world, context) {}).sleep(5).then(function(world, context) {player.removeTag("dummy");}).start();
            }
            event.cancel();
        }
        //dummy fix +
        if (!isNull(player.mainHandHeldItem) && entity.isType(<entity:testdummy:dummy>) && (item.isType(<bloodmagic:dagger_of_sacrifice>) || item.isType(<bloodarsenal:glass_dagger_of_sacrifice>))) {
            if (!player.world.remote) {
                player.sendRichTextStatusMessage(ITextComponent.fromString("§d显然，试炼假人不喜欢献祭刀"));
                player.attackEntityFrom(IDamageSource.OUT_OF_WORLD(), 10.0);
            }
            event.cancel();
        }

        //vethea
        if (!player.world.remote && player.getDimension() == 427 && !isNull(player.mainHandHeldItem) && !player.hasGameStage("vethea_breaker")) {
            if (isNull(item.tag.vetheaBreaker) || item.tag.vetheaBreaker == 0) {
                player.sendRichTextStatusMessage(ITextComponent.fromString("§d梦魇世界尚未认可你，你还不能使用外来装备！"));
                event.cancel();
            }
        }
    }
});
