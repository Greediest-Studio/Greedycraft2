/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 1000

import crafttweaker.item.IItemStack;
import crafttweaker.oredict.IOreDict;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;

import mods.tconstruct.Melting;
import mods.tconstruct.Casting;
import mods.tconstruct.Alloy;
import mods.tconstruct.Fuel;
import mods.tcomplement.highoven.HighOven;
import mods.tcomplement.highoven.MixRecipeBuilder;
import mods.moretcon.MoreTCon;

val VOLUME_BLOCK = 1296;
val VOLUME_INGOT = 144;
val VOLUME_NUGGET = 16;

function addBasicTicMetalRecipe(od as string, liquid as ILiquidStack, temperature as int) {
    var ingotOd as IOreDictEntry = oreDict.get("ingot" + od);
    var blockOd as IOreDictEntry = oreDict.get("block" + od);
    var nuggetOd as IOreDictEntry = oreDict.get("nugget" + od);
    var dustOd as IOreDictEntry = oreDict.get("dust" + od);
    var gearOd as IOreDictEntry = oreDict.get("gear" + od);
    Melting.addRecipe(liquid * 144, ingotOd, temperature);
    Melting.addRecipe(liquid * 1296, blockOd, (temperature * 1.4f) as int);
    Melting.addRecipe(liquid * 16, nuggetOd, (temperature * 0.7f) as int);
    Melting.addRecipe(liquid * 144, dustOd, temperature);
    Melting.addRecipe(liquid * (144 * 4), gearOd, (temperature * 1.15f) as int);
    if (!isNull(ingotOd.firstItem)) addTableBasicRecipe(ingotOd.firstItem, <tconstruct:cast_custom>, liquid, 144, false, 200);
    if (!isNull(blockOd.firstItem)) Casting.addBasinRecipe(blockOd.firstItem, null, liquid, 1296, false, 300);
}

function addTableBasicRecipe(output as IItemStack, cast as IIngredient, fluid as ILiquidStack, amount as int, consumeCast as bool, time as int) as void {
    if (cast instanceof IItemStack) {
        var castStack as IItemStack = cast;
        if (castStack.definition.id == "tconstruct:cast_custom") {
            Casting.addTableRecipe(output, cast, fluid, amount, consumeCast, time);
            Casting.addTableRecipe(output, itemUtils.getItem("tinkertoolcasts:cast_advanced", castStack.metadata), fluid, amount, consumeCast, (0.8f * time as float) as int);
            Casting.addTableRecipe(output, itemUtils.getItem("tinkertoolcasts:cast_reinforced", castStack.metadata), fluid, amount, consumeCast, (0.6f * time as float) as int);
            Casting.addTableRecipe(output, itemUtils.getItem("tinkertoolcasts:cast_iridium", castStack.metadata), fluid, amount, consumeCast, (0.4f * time as float) as int);
            Casting.addTableRecipe(output, itemUtils.getItem("tinkertoolcasts:cast_ultimate", castStack.metadata), fluid, amount, consumeCast, (0.2f * time as float) as int);
            Casting.addTableRecipe(output, itemUtils.getItem("tinkertoolcasts:cast_creative", castStack.metadata), fluid, amount, consumeCast, 0);
        } else {
            Casting.addTableRecipe(output, cast, fluid, amount, consumeCast, time);
        }
    } else {
        Casting.addTableRecipe(output, cast, fluid, amount, consumeCast, time);
    }
    return;
}

addBasicTicMetalRecipe("Ignite", <liquid:ignite>, 850);
addBasicTicMetalRecipe("RoseGold", <liquid:rose_gold>, 600);
addBasicTicMetalRecipe("Aurorianite", <liquid:aurorianite>, 625);
addBasicTicMetalRecipe("Umbra", <liquid:umbra>, 680);
addBasicTicMetalRecipe("Crystalline", <liquid:crystalline>, 730);

Alloy.removeRecipe(<liquid:yrdeen_fluid>);
Alloy.removeRecipe(<liquid:decurrium>);
Alloy.removeRecipe(<liquid:liquidrotiron>);
Alloy.removeRecipe(<liquid:liquidrunesteel>);
Alloy.removeRecipe(<liquid:liquidrotiron>, [<liquid:rottensludge> * 1, <liquid:liquidsyrmorite> * 3]);
Alloy.removeRecipe(<liquid:solita>);
Alloy.removeRecipe(<liquid:steel>);
Alloy.removeRecipe(<liquid:iron>);

Alloy.addRecipe(<liquid:yrdeen_fluid> * 3, [<liquid:uru_fluid> * 3, <liquid:valyrium_fluid> * 3, <liquid:signalum>]);
Alloy.addRecipe(<liquid:adamant_fluid> * 3, [<liquid:nihilite_fluid> * 1, <liquid:iox_fluid> * 3]);
Alloy.addRecipe(<liquid:emerald> * 2, [<liquid:experience> * 3, <liquid:redstone> * 2, <liquid:glowstone> * 2]);
Alloy.addRecipe(<liquid:end_steel> * (VOLUME_INGOT * 2), [<liquid:obsidian> * (VOLUME_INGOT * 2), <liquid:dark_steel> * (VOLUME_INGOT * 2), <liquid:ender> * 250]);
Alloy.addRecipe(<liquid:experience> * 16, [<liquid:blood> * 8, <liquid:emerald> * 1, <liquid:gold> * 1]);
Alloy.addRecipe(<liquid:fierymetal> * 2, [<liquid:iron> * 2, <liquid:pyrotheum> * 1, <liquid:lava> * 1]);
Alloy.addRecipe(<liquid:fluxed_electrum> * (VOLUME_INGOT * 2), [<liquid:electrum> * (VOLUME_INGOT * 2), <liquid:redstone> * 100]);
Alloy.addRecipe(<liquid:fusion_matrix> * 2, [<liquid:manyullyn> * 2, <liquid:adamant_fluid> * 1, <liquid:enderium> * 2]);
Alloy.addRecipe(<liquid:liquid_chocolate> * 2, [<liquid:chocolate_liquor> * 1, <liquid:milk> * 1]);
Alloy.addRecipe(<liquid:modularium> * (VOLUME_INGOT * 2), [<liquid:conductive_iron> * VOLUME_INGOT, <liquid:bronze> * VOLUME_INGOT]);
Alloy.addRecipe(<liquid:modularium> * (VOLUME_INGOT * 2), [<liquid:iron> * VOLUME_INGOT, <liquid:bronze> * VOLUME_INGOT, <liquid:redstone> * 100]);
Alloy.addRecipe(<liquid:netherite> * VOLUME_INGOT, [<liquid:gold> * (VOLUME_INGOT * 4), <liquid:ancient_debris> * (VOLUME_INGOT * 4)]);
Alloy.addRecipe(<liquid:scorched> * VOLUME_INGOT, [<liquid:lava> * VOLUME_INGOT, <liquid:stone> * VOLUME_INGOT]);
Alloy.addRecipe(<liquid:stainless_steel> * (VOLUME_INGOT * 4), [<liquid:manganese_steel> * (VOLUME_INGOT * 4), <liquid:nickel> * VOLUME_INGOT, <liquid:chromium> * VOLUME_INGOT]);
Alloy.addRecipe(<liquid:manganese_steel> * (VOLUME_INGOT * 2), [<liquid:steel> * (VOLUME_INGOT * 2), <liquid:manganese> * VOLUME_INGOT]);
Alloy.addRecipe(<liquid:terra_alloy> * 2, [<liquid:cytosinite> * 1, <liquid:cryonium> * 1, <liquid:infernium> * 1, <liquid:titanium> * 1]);
Alloy.addRecipe(<liquid:gelid_enderium> * 144, [<liquid:enderium> * 144, <liquid:cryotheum> * 1000]);
Alloy.addRecipe(<liquid:reditrite> * 4, [<liquid:obsidiorite_fluid> * 9, <liquid:osram_fluid> * 2]);
Alloy.addRecipe(<liquid:densite> * 1, [<liquid:osram_fluid> * 1, <liquid:seismum_fluid> * 1]); 
Alloy.addRecipe(<liquid:dyonite_fluid> * 3, [<liquid:triberium_fluid> * 3, <liquid:fractum_fluid> * 1, <liquid:densite> * 1]);
Alloy.addRecipe(<liquid:iox_fluid> * 1, [<liquid:eezo_fluid> * 2, <liquid:abyssum_fluid> * 2, <liquid:reditrite> * 4]);
Alloy.addRecipe(<liquid:sky_alloy> * 2, [<liquid:aetherium>, <liquid:mistium>, <liquid:canopium>, <liquid:thyminite>]);
Alloy.addRecipe(<liquid:fire_alloy> * 2, [<liquid:lavarite>, <liquid:plasmarite>, <liquid:bnightium>, <liquid:guaninite>]);
Alloy.addRecipe(<liquid:ice_alloy> * 2, [<liquid:snowingium>, <liquid:freezite>, <liquid:oceanium>, <liquid:adeninite>]);
Alloy.addRecipe(<liquid:everite> * 1, [<liquid:terra_alloy>, <liquid:sky_alloy>, <liquid:fire_alloy>, <liquid:ice_alloy>]);
Alloy.addRecipe(<liquid:blackiron> * 1, [<liquid:iron>, <liquid:neutronium>]);
Alloy.addRecipe(<liquid:heavenite> * 3, [<liquid:uru_fluid> * 3, <liquid:lighteum> * 2, <liquid:stripium> * 3]);
Alloy.addRecipe(<liquid:ghostite>, [<liquid:valyrium_fluid>, <liquid:manarium>]);
Alloy.addRecipe(<liquid:waringlium> * 3, [<liquid:swinium> * 2, <liquid:stripium> * 2, <liquid:obsidian> * 6]);
Alloy.addRecipe(<liquid:tierite> * 2, [<liquid:cloudite> * 3, <liquid:terrax_fluid> * 3, <liquid:vibranium_fluid> * 2]);
Alloy.addRecipe(<liquid:cheatieum> * 2, [<liquid:mangisite> * 2, <liquid:ghostite>, <liquid:manyullyn> * 3]);
Alloy.addRecipe(<liquid:idiessite>, [<liquid:soilium> * 3, <liquid:heavenite>, <liquid:adamant_fluid>]);
Alloy.addRecipe(<liquid:moltenium> * 2, [<liquid:osram_fluid> * 4, <liquid:heavenite> * 2, <liquid:dimesium>]);
Alloy.addRecipe(<liquid:ranglium>, [<liquid:idiessite>, <liquid:cheatieum>, <liquid:cloudite>]);
Alloy.addRecipe(<liquid:godiarite> * 3, [<liquid:adamant_fluid> * 3, <liquid:togrium> * 2, <liquid:yoggleseum> * 2]);
Alloy.addRecipe(<liquid:rainite> * 3, [<liquid:ranglium> * 2, <liquid:idiessite> * 2, <liquid:oneo> * 3]);
Alloy.addRecipe(<liquid:panloeseum> * 3, [<liquid:ghostite> * 4, <liquid:breakium>]);
Alloy.addRecipe(<liquid:typhoonite> * 2, [<liquid:moltenium> * 2, <liquid:godiarite> * 2, <liquid:xenidium>]);
Alloy.addRecipe(<liquid:fallenium> * 2, [<liquid:vanadium> * 2, <liquid:liquidgallium> * 3, <liquid:fenzium> * 2]);
Alloy.addRecipe(<liquid:phoenixite> * 2, [<liquid:fenzium> * 3, <liquid:dawnium> * 2]);
Alloy.addRecipe(<liquid:depthite> * 3, [<liquid:rainite> * 2, <liquid:breakium> * 4, <liquid:liquidgallium> * 2]);
Alloy.addRecipe(<liquid:lovaquite> * 2, [<liquid:fallenium> * 2, <liquid:molybdenum> * 2, <liquid:losessium>]);
Alloy.addRecipe(<liquid:rangolarite> * 2, [<liquid:phoenixite> * 3, <liquid:depthite>]);
Alloy.addRecipe(<liquid:clearite> * 3, [<liquid:indium> * 2, <liquid:sissidium> * 2, <liquid:typhoonite> * 2]);
Alloy.addRecipe(<liquid:wefenium> * 2, [<liquid:lovaquite> * 3, <liquid:ttwo> * 2, <liquid:tierite>]);
Alloy.addRecipe(<liquid:errorite> * 3, [<liquid:antimony> * 2, <liquid:circlium> * 3, <liquid:rangolarite> * 4]);
Alloy.addRecipe(<liquid:numbereum> * 2, [<liquid:rapesesium> * 2, <liquid:wefenium> * 3]);
Alloy.addRecipe(<liquid:treasurite> * 3, [<liquid:gold> * 7, <liquid:rubium> * 2, <liquid:clearite>]);
Alloy.addRecipe(<liquid:leadite> * 3, [<liquid:circlium> * 2, <liquid:technetium> * 1, <liquid:fallenium> * 6]);
Alloy.addRecipe(<liquid:martisite> * 3, [<liquid:cestium> * 4, <liquid:leadite> * 3, <liquid:numbereum> * 3]);
Alloy.addRecipe(<liquid:flashite> * 3, [<liquid:fraxinium> * 2, <liquid:treasurite> * 2, <liquid:errorite> * 2]);
Alloy.addRecipe(<liquid:overlaite>, [<liquid:martisite>, <liquid:clearite>]);
Alloy.addRecipe(<liquid:balancite> * 2, [<liquid:aqualite>, <liquid:aeroite>, <liquid:asgardium>, <liquid:ignite>]);
Alloy.addRecipe(<liquid:shadow_bar>, [<liquid:rupee>, <liquid:realmite>]);
Alloy.addRecipe(<liquid:glowing_signalum> * 144, [<liquid:signalum> * 144, <liquid:glowstone> * 1000]);
Alloy.addRecipe(<liquid:twilight_crystal>, [<liquid:eden>, <liquid:wildwood>, <liquid:apalachia>, <liquid:skythern>, <liquid:mortum>]);
Alloy.addRecipe(<liquid:cthulhurite> * 2, [<liquid:abyssalnite>, <liquid:liquified_coralium>, <liquid:dreadium>, <liquid:ethaxium>, <liquid:sanite>]);
Alloy.addRecipe(<liquid:steamium> * 2, [<liquid:steel> * 4, <liquid:tanatonium> * 3, <liquid:liquid_air> * 1]);
Alloy.addRecipe(<liquid:astronicium> * 2, [<liquid:oraclium>, <liquid:halleium>, <liquid:hothium>, <liquid:tonium>]);
Alloy.addRecipe(<liquid:raisium> * 3, [<liquid:steamium> * 3, <liquid:magiga> * 8, <liquid:imitatium> * 2]);
Alloy.addRecipe(<liquid:compressite> * 2, [<liquid:astronicium> * 2, <liquid:raisium> * 2, <liquid:stellarium>]);
Alloy.addRecipe(<liquid:porpezite> * 2, [<liquid:ruthenium>, <liquid:rhodium>, <liquid:palladium_fluid> * 3]);
Alloy.addRecipe(<liquid:decurrium> * 6, [<liquid:eucite> * 3, <liquid:corbite> * 2, <liquid:chloroplast> * 2, <liquid:irisia> * 3]);
Alloy.addRecipe(<liquid:irisia> * 3, [<liquid:shadium>, <liquid:lunium>, <liquid:shadow_bar> * 4]);
Alloy.addRecipe(<liquid:eucite> * 3, [<liquid:celestium>, <liquid:korite>, <liquid:mekyum> * 2, <liquid:storon> * 2]);
Alloy.addRecipe(<liquid:corbite> * 2, [<liquid:des> * 2, <liquid:flairium> * 2, <liquid:orbadite>]);
Alloy.addRecipe(<liquid:liquidrunesteel> * 5, [<liquid:flairium> * 1,<liquid:apocalypsium> * 4,<liquid:fusion_matrix> * 1]);
Alloy.addRecipe(<liquid:scientificite> * 432, [<liquid:hydrochloric_acid> * 1000, <liquid:sulfuric_acid> * 1000, <liquid:nitric_acid> * 1000, <liquid:porpezite> * 1296, <liquid:balanced_matrix> * 144]);
Alloy.addRecipe(<liquid:legendite> * 18, [<liquid:liquidlegend> * 125, <liquid:glass> * 250, <liquid:chromasteel> * 9]);
Alloy.addRecipe(<liquid:eugardite> * 4, [<liquid:decurrium> * 3, <liquid:photonium> * 2, <liquid:solita> * 1, <liquid:dullium> * 2]);
Alloy.addRecipe(<liquid:solita> * 3, [<liquid:reditrite> * 16, <liquid:soularium>, <liquid:adaminite>]);
Alloy.addRecipe(<liquid:shallowbreath> * 100, [<liquid:betweensludge> * 10, <liquid:stagnant_water> * 10000, <liquid:swamp_water> * 10000]);
Alloy.addRecipe(<liquid:zirconium_molybdenum> * 16, [<liquid:zirconium> * 1, <liquid:molybdenum> * 15]);
Alloy.addRecipe(<liquid:aetherite> * 144, [<liquid:asgardium> * 576, <liquid:gravity_debris> * 576]);
Alloy.addRecipe(<liquid:liquidirradium> * 2, [<liquid:iridium> * 1, <liquid:radium> * 1]);
Alloy.addRecipe(<liquid:ascensionite> * 2, [<liquid:limonite> * 4, <liquid:rosite> * 2, <liquid:emberstone> * 1]);
Alloy.addRecipe(<liquid:rose_gold> * 3, [<liquid:electrum> * 2, <liquid:copper> * 1]);
Alloy.addRecipe(<liquid:rose_gold> * 3, [<liquid:gold> * 1, <liquid:silver> * 1, <liquid:copper> * 1]);
Alloy.addRecipe(<liquid:heavyalloy> * 2, [<liquid:lead> * 9, <liquid:thallium> * 2, <liquid:bismuth> * 4]);
Alloy.addRecipe(<liquid:zincargentum> * 3, [<liquid:zinc> * 2, <liquid:silver>]);
Alloy.addRecipe(<liquid:niobium_titanium>, [<liquid:niobium>, <liquid:titanium>]);
Alloy.addRecipe(<liquid:decatine> * 144, [<liquid:liquidoctine> * 144, <liquid:blood> * 40, <liquid:mummysludge> * 72]);
Alloy.addRecipe(<liquid:blue_alloy> * 6, [<liquid:eco_basic_alloy>, <liquid:crystalline_alloy> * 8, <liquid:platinum> * 12]);
Alloy.addRecipe(<liquid:shibuichi> * 4, [<liquid:copper> * 3, <liquid:silver>]);
Alloy.addRecipe(<liquid:signalum> * 72, [<liquid:shibuichi> * 72, <liquid:redstone> * 125]);
Alloy.addRecipe(<liquid:tin_silver> * 4, [<liquid:tin> * 3, <liquid:silver>]);
Alloy.addRecipe(<liquid:zircaloy> * 8, [<liquid:zirconium> * 7, <liquid:tin>]);
Alloy.addRecipe(<liquid:hastelloy> * 4, [<liquid:nichrome> * 3, <liquid:molybdenum>]);
Alloy.addRecipe(<liquid:nichrome> * 2, [<liquid:nickel>, <liquid:chromium>]);
Alloy.addRecipe(<liquid:h_s_l_a_steel> * 16, [<liquid:steel> * 13, <liquid:niobium_titanium>, <liquid:vanadium>, <liquid:aluminum>]);
Alloy.addRecipe(<liquid:chroma_alloy> * 4, [<liquid:enderium> * 4, <liquid:signalum> * 4, <liquid:lumium> * 4, <liquid:fusion_matrix>]);

MoreTCon.removeCatalyzedAlloy(<moretcon:catalystrunic>, <liquid:liquidrunesteel>);

Casting.removeBasinRecipe(<tcomplement:scorched_block:10>);
Casting.removeBasinRecipe(<tcomplement:scorched_block:1>);
Casting.removeBasinRecipe(<tcomplement:scorched_block>);
Casting.removeBasinRecipe(<tiths:block_titanium>);
Casting.removeBasinRecipe(<moretcon:itemtrichromadentiumsponge:0>);
Casting.removeBasinRecipe(<moretcon:itemtrichromadentiumsponge:1>);
Casting.removeBasinRecipe(<moretcon:itemtrichromadentiumsponge:2>);
Casting.removeBasinRecipe(<moretcon:itemtrichromadentiumsponge:3>);
Casting.removeBasinRecipe(<moretcon:itemtrichromadentiumsponge:4>);
Casting.removeBasinRecipe(<moretcon:itemvalasiumsponge>);
Casting.removeBasinRecipe(<moretcon:itemvalasiumsponge:1>);
Casting.removeBasinRecipe(<moretcon:itemvalasiumsponge:2>);
Casting.removeBasinRecipe(<moretcon:itemvalasiumsponge:3>);
Casting.removeBasinRecipe(<moretcon:itemvalasiumsponge:4>);
Casting.removeBasinRecipe(<moretcon:itemvalasiumsponge:5>);
Casting.removeBasinRecipe(<journey:hellstoneblock>);
Casting.removeBasinRecipe(<jaopca:block.hydrogen>);
Casting.removeBasinRecipe(<jaopca:block.helium>);
Casting.removeBasinRecipe(<jaopca:block.nitrogen>);
Casting.removeBasinRecipe(<jaopca:block.oxygen>);
Casting.removeBasinRecipe(<jaopca:block.fluorine>);
Casting.removeBasinRecipe(<jaopca:block.neon>);
Casting.removeBasinRecipe(<jaopca:block.chlorine>);
Casting.removeBasinRecipe(<jaopca:block.argon>);
Casting.removeBasinRecipe(<jaopca:block.krypton>);
Casting.removeBasinRecipe(<jaopca:block.xenon>);
Casting.removeBasinRecipe(<jaopca:block.radon>);
Casting.removeBasinRecipe(<botania:quartztypedark:*>);

Casting.removeTableRecipe(<tcomplement:materials:1>);
Casting.removeTableRecipe(<tiths:ingot_titanium>);
Casting.removeTableRecipe(<tiths:nugget_titanium>);
Casting.removeTableRecipe(<journey:hellstoneingot>);
Casting.removeTableRecipe(<divinerpg:hellstone_ingot>);
Casting.removeTableRecipe(<moretcon:rawsteel>);
Casting.removeTableRecipe(<additions:hydrogen_ingot>);
Casting.removeTableRecipe(<additions:helium_ingot>);
Casting.removeTableRecipe(<additions:nitrogen_ingot>);
Casting.removeTableRecipe(<additions:oxygen_ingot>);
Casting.removeTableRecipe(<additions:fluorine_ingot>);
Casting.removeTableRecipe(<additions:neon_ingot>);
Casting.removeTableRecipe(<additions:chlorine_ingot>);
Casting.removeTableRecipe(<additions:argon_ingot>);
Casting.removeTableRecipe(<additions:krypton_ingot>);
Casting.removeBasinRecipe(<additions:xenon_ingot>);
Casting.removeTableRecipe(<additions:radon_ingot>);
Casting.removeTableRecipe(<jaopca:nugget.hydrogen>);
Casting.removeTableRecipe(<jaopca:nugget.helium>);
Casting.removeTableRecipe(<jaopca:nugget.nitrogen>);
Casting.removeTableRecipe(<jaopca:nugget.oxygen>);
Casting.removeTableRecipe(<jaopca:nugget.fluorine>);
Casting.removeTableRecipe(<jaopca:nugget.neon>);
Casting.removeTableRecipe(<jaopca:nugget.chlorine>);
Casting.removeTableRecipe(<jaopca:nugget.argon>);
Casting.removeTableRecipe(<jaopca:nugget.krypton>);
Casting.removeTableRecipe(<jaopca:nugget.xenon>);
Casting.removeTableRecipe(<jaopca:nugget.radon>);
Casting.removeTableRecipe(<jaopca:gear.hydrogen>);
Casting.removeTableRecipe(<jaopca:gear.helium>);
Casting.removeTableRecipe(<jaopca:gear.nitrogen>);
Casting.removeTableRecipe(<jaopca:gear.oxygen>);
Casting.removeTableRecipe(<jaopca:gear.fluorine>);
Casting.removeTableRecipe(<jaopca:gear.neon>);
Casting.removeTableRecipe(<jaopca:gear.chlorine>);
Casting.removeTableRecipe(<jaopca:gear.argon>);
Casting.removeTableRecipe(<jaopca:gear.krypton>);
Casting.removeTableRecipe(<jaopca:gear.xenon>);
Casting.removeTableRecipe(<jaopca:gear.radon>);
Casting.removeTableRecipe(<jaopca:plate.hydrogen>);
Casting.removeTableRecipe(<jaopca:plate.helium>);
Casting.removeTableRecipe(<jaopca:plate.nitrogen>);
Casting.removeTableRecipe(<jaopca:plate.oxygen>);
Casting.removeTableRecipe(<jaopca:plate.fluorine>);
Casting.removeTableRecipe(<jaopca:plate.neon>);
Casting.removeTableRecipe(<jaopca:plate.chlorine>);
Casting.removeTableRecipe(<jaopca:plate.argon>);
Casting.removeTableRecipe(<jaopca:plate.krypton>);
Casting.removeTableRecipe(<jaopca:plate.xenon>);
Casting.removeTableRecipe(<jaopca:plate.radon>);
Casting.removeTableRecipe(<thaumcraft:quicksilver>);
Casting.removeTableRecipe(<tiths:cinnabar>);
Casting.removeTableRecipe(<moretcon:compositeenderexamite>);
Casting.removeTableRecipe(<moretcon:compositeshadowglass>);
Casting.removeTableRecipe(<moretcon:compositeioximite>);
Casting.removeTableRecipe(<moretcon:compositeferroherb>);
Casting.removeTableRecipe(<moretcon:compositeemberlight>);

Casting.addBasinRecipe(<additions:astral_metal_block>, null, <liquid:astral_metal>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:compressed_experience_block>, <ore:blockExperience>, <liquid:experience>, 10368, true, 300);
Casting.addBasinRecipe(<additions:cosmilite_block>, null, <liquid:cosmilite>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:crimsonite_block>, null, <liquid:crimsonite>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:electronium_block>, null, <liquid:electronium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:experience_block>, null, <liquid:experience>, VOLUME_BLOCK, false, 200);
Casting.addBasinRecipe(<additions:fusion_matrix_block>, null, <liquid:fusion_matrix>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:netherite_block>, null, <liquid:netherite>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:protonium_block>, null, <liquid:protonium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:stainless_steel_block>, null, <liquid:stainless_steel>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:terra_alloy_block>, null, <liquid:terra_alloy>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:manganese_steel_block>, null, <liquid:manganese_steel>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<candymod:chocolate_block>, null, <liquid:liquid_chocolate>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<extrabotany:blockorichalcos>, null, <liquid:orichalcos>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<tcomplement:scorched_block>, null, <liquid:scorched>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:durasteel_block>, null, <liquid:durasteel>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:aeonsteel_block>, null, <liquid:aeonsteel>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:chromasteel_block>, null, <liquid:chromasteel>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<botanicadds:gaiasteel_block>, null, <liquid:gaiasteel>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:modularium_block>, null, <liquid:modularium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<draconicevolution:draconic_block>, null, <liquid:awakened_draconium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<gct_additions:chaotic_draconium_block>, null, <liquid:chaotic_draconium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<gct_additions:genite_machine_frame>, <thermalexpansion:frame>, <liquid:genite>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:everite_machine_frame>, <thermalexpansion:frame>, <liquid:everite>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:manasteel_machine_frame>, <thermalexpansion:frame>, <liquid:manasteel>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:elemetiumsteel_machine_frame>, <thermalexpansion:frame>, <liquid:elementium>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:terrasteel_machine_frame>, <thermalexpansion:frame>, <liquid:terrasteel>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:gaia_spirit_machine_frame>, <thermalexpansion:frame>, <liquid:gaia>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:gaia_steel_machine_frame>, <thermalexpansion:frame>, <liquid:gaiasteel>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:orichalcos_machine_frame>, <thermalexpansion:frame>, <liquid:orichalcos>, 576, false, 100);
Casting.addBasinRecipe(<additions:trichromadentium_frame>, <thermalexpansion:frame>, <liquid:liquidtrichromadentium>, 576, false, 100);
Casting.addBasinRecipe(<additions:original_steel_frame>, <thermalexpansion:frame>, <liquid:original_steel>, 576, false, 100);
Casting.addBasinRecipe(<gct_additions:balanced_matrix_block>, null, <liquid:balanced_matrix>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<additions:titanium_block>, null, <liquid:titanium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<tiths:block_decurrium>, null, <liquid:decurrium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<tiths:block_oraclium>, null, <liquid:oraclium>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<journey:hellstoneblock>, null, <liquid:bloodcrust>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<mca:rose_gold_block>, null, <liquid:rose_gold>, VOLUME_BLOCK, false, 300);
Casting.addBasinRecipe(<actuallyadditions:block_misc:2>, null, <liquid:quartz_black>, 2664, false, 700);

addTableBasicRecipe(<abyssalcraft:ethaxiumingot>, <tconstruct:cast_custom>, <liquid:ethaxium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:astral_metal_ingot>, <tconstruct:cast_custom>, <liquid:astral_metal>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:cosmilite_ingot>, <tconstruct:cast_custom>, <liquid:cosmilite>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:crimsonite_ingot>, <tconstruct:cast_custom>, <liquid:crimsonite>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:electronium_ingot>, <tconstruct:cast_custom>, <liquid:electronium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:cryonic_artifact>, <minecraft:emerald>, <liquid:cryotheum>, 10000, true, 200);
addTableBasicRecipe(<additions:experience_ingot>, <tconstruct:cast_custom>, <liquid:experience>, VOLUME_INGOT, false, 80);
addTableBasicRecipe(<additions:experience_nugget>, <tconstruct:cast_custom:1>, <liquid:experience>, 16, false, 20);
addTableBasicRecipe(<additions:pearl_of_knowledge>, <minecraft:emerald>, <liquid:experience>, 944784, true, 600);
addTableBasicRecipe(<additions:stainless_steel_ball>, <tconstruct:cast_custom:2>, <liquid:stainless_steel>, 30, false, 60);
addTableBasicRecipe(<additions:netherite_ingot>, <tconstruct:cast_custom>, <liquid:netherite>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:netherite_scrap>, <tconstruct:cast_custom>, <liquid:ancient_debris>, 160, false, 200);
addTableBasicRecipe(<additions:protonium_ingot>, <tconstruct:cast_custom>, <liquid:protonium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:stainless_steel_ingot>, <tconstruct:cast_custom>, <liquid:stainless_steel>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:terra_alloy_ingot>, <tconstruct:cast_custom>, <liquid:terra_alloy>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:manganese_steel_ingot>, <tconstruct:cast_custom>, <liquid:manganese_steel>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<botania:manaresource:14>, <tconstruct:cast_custom>, <liquid:gaia>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<candymod:chocolate_bar>, <tconstruct:cast_custom>, <liquid:chocolate>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<defiledlands:ravaging_ingot>, <tconstruct:cast_custom>, <liquid:ravaging>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<extrabotany:material:1>, <tconstruct:cast_custom>, <liquid:orichalcos>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<harvestcraft:cheeseitem>, null, <liquid:milk>, 20, false, 200);
addTableBasicRecipe(<harvestcraft:cheeseitem>, null, <liquid:milk>, 200, false, 20);
addTableBasicRecipe(<minecraft:coal>, <tconstruct:cast_custom:2>, <liquid:coal>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<modularmachinery:itemmodularium>, <tconstruct:cast_custom>, <liquid:modularium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<tcomplement:materials:1>, <tconstruct:cast_custom>, <liquid:scorched>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<tconevo:material>, <tconstruct:cast_custom>, <liquid:fusion_matrix>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<thaumadditions:adaminite_ingot>, <tconstruct:cast_custom>, <liquid:adaminite>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<thaumadditions:mithminite_ingot>, <tconstruct:cast_custom>, <liquid:mithminite>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<thaumadditions:mithrillium_ingot>, <tconstruct:cast_custom>, <liquid:mithrillium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:durasteel_ingot>, <tconstruct:cast_custom>, <liquid:durasteel>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:aeonsteel_ingot>, <tconstruct:cast_custom>, <liquid:aeonsteel>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:chromasteel_ingot>, <tconstruct:cast_custom>, <liquid:chromasteel>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<randomthings:ingredient:3>, <tconstruct:cast_custom>, <liquid:spectre>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<botanicadds:gaiasteel_ingot>, <tconstruct:cast_custom>, <liquid:gaiasteel>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<draconicevolution:draconic_ingot>, <tconstruct:cast_custom>, <liquid:awakened_draconium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<gct_additions:chaotic_draconium_ingot>, <tconstruct:cast_custom>, <liquid:chaotic_draconium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<gct_additions:balanced_matrix_ingot>, <tconstruct:cast_custom>, <liquid:balanced_matrix>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:titanium_ingot>, <tconstruct:cast_custom>, <liquid:titanium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:titanium_nugget>, <tconstruct:cast_custom:1>, <liquid:titanium>, VOLUME_INGOT, false, 20);
addTableBasicRecipe(<thaumcraft:quicksilver>, <tconstruct:cast_custom:2>, <liquid:mercury>, VOLUME_INGOT, false, 20);
addTableBasicRecipe(<tiths:ingot_decurrium>, <tconstruct:cast_custom>, <liquid:decurrium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<tiths:ingot_oraclium>, <tconstruct:cast_custom>, <liquid:oraclium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<tiths:nugget_decurrium>, <tconstruct:cast_custom:1>, <liquid:decurrium>, VOLUME_NUGGET, false, 20);
addTableBasicRecipe(<tiths:nugget_oraclium>, <tconstruct:cast_custom:1>, <liquid:oraclium>, VOLUME_NUGGET, false, 20);
addTableBasicRecipe(<additions:moltenium_ingot>, <tconstruct:cast_custom>, <liquid:moltenium>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<gct_additions:resonated_scrap>, <tconstruct:cast_custom>, <liquid:resonant_debris>, 160, false, 200);
addTableBasicRecipe(<journey:hellstoneingot>, <tconstruct:cast_custom>, <liquid:bloodcrust>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<divinerpg:hellstone_ingot>, <tconstruct:cast_custom>, <liquid:hellstone>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<additions:betwnite_ingot>, <tconstruct:cast_custom>, <liquid:betwnite>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<endreborn:item_raw_endorium>, <ore:ingotTungsten>, <liquid:enderium>, 72, true, 80);
addTableBasicRecipe(<abyssalcraft:necronomicon>.withTag({PotEnergy: 5000.0 as float}), <ore:necronomiconOverworld>, <liquid:pe>, 72, true, 72);
addTableBasicRecipe(<abyssalcraft:necronomicon_cor>.withTag({PotEnergy: 10000.0 as float}), <ore:necronomiconWasteland>, <liquid:pe>, 144, true, 144);
addTableBasicRecipe(<abyssalcraft:necronomicon_dre>.withTag({PotEnergy: 20000.0 as float}), <ore:necronomiconDreadland>, <liquid:pe>, 288, true, 288);
addTableBasicRecipe(<abyssalcraft:necronomicon_omt>.withTag({PotEnergy: 40000.0 as float}), <ore:necronomiconOmothol>, <liquid:pe>, 576, true, 576);
addTableBasicRecipe(<abyssalcraft:abyssalnomicon>.withTag({PotEnergy: 100000.0 as float}), <ore:necronomiconAbyss>, <liquid:pe>, 1440, true, 1440);
addTableBasicRecipe(<mca:rose_gold_ingot>, <tconstruct:cast_custom>, <liquid:rose_gold>, VOLUME_INGOT, false, 200);
addTableBasicRecipe(<tconstruct:pick_head>.withTag({Material: "imitatium"}), <tconstruct:cast>.withTag({PartType: "tconstruct:pick_head"}), <liquid:imitatium>, 432, false, 200);
addTableBasicRecipe(<elementalend:order_eye>, <minecraft:ender_eye>, <liquid:balancite>, 1440, true, 200);
addTableBasicRecipe(<additions:evilblood_drop>, <additions:eldritch_slime>, <liquid:evilblood_fluid>, 250, true, 200);
addTableBasicRecipe(<additions:solid_culture_medium>, null, <liquid:molten_solid_culture_medium>, 2500, false, 1000);
addTableBasicRecipe(<additions:twilit_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:twilit_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:sharpen_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:sharpen_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:mist_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:mist_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:killer_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:killer_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:curse_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:curse_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:creative_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:creative_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:clock_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:clock_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:blackhole_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:blackhole_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:boundless_alloy_ball>, <tconstruct:cast_custom:2>, <liquid:boundless_alloy>, 30, false, 60);
addTableBasicRecipe(<additions:sulfonated_polystyrene_resin>, <erebus:materials:40>, <liquid:sulfonated_polystyrene>, 576, true, 100);
addTableBasicRecipe(<additions:chelated_cation_exchange_resin>, <erebus:materials:40>, <liquid:chelating_cation_resin_base_solution>, 576, true, 100);
addTableBasicRecipe(<additions:ultrafine_cation_exchange_resin>, <erebus:materials:40>, <liquid:ultrafine_cation_exchange_resin_base_solution>, 576, true, 100);

Melting.removeRecipe(<liquid:gold>, <minecraft:golden_rail>);
Melting.removeRecipe(<liquid:iron>, <minecraft:activator_rail>);
Melting.removeRecipe(<liquid:iron>, <minecraft:bucket>);
Melting.removeRecipe(<liquid:iron>, <minecraft:detector_rail>);
Melting.removeRecipe(<liquid:iron>, <minecraft:rail>);
Melting.removeRecipe(<liquid:osmium>, <minecraft:rail>);
Melting.removeRecipe(<liquid:meteorite_fluid>, <taiga:obsidiorite_block>);
Melting.removeRecipe(<liquid:bloodcrust>, <divinerpg:hellstone_ingot>);
Melting.removeRecipe(<liquid:titanium>, <tiths:ingot_titanium>);
Melting.removeRecipe(<liquid:titanium>, <tiths:nugget_titanium>);
Melting.removeRecipe(<liquid:titanium>, <tiths:block_titanium>);
Melting.removeRecipe(<liquid:hydrogen>, <additions:hydrogen_ingot>);
Melting.removeRecipe(<liquid:helium>, <additions:helium_ingot>);
Melting.removeRecipe(<liquid:nitrogen>, <additions:nitrogen_ingot>);
Melting.removeRecipe(<liquid:oxygen>, <additions:oxygen_ingot>);
Melting.removeRecipe(<liquid:fluorine>, <additions:fluorine_ingot>);
Melting.removeRecipe(<liquid:neon>, <additions:neon_ingot>);
Melting.removeRecipe(<liquid:liquidchlorine>, <additions:chlorine_ingot>);
Melting.removeRecipe(<liquid:argon>, <additions:argon_ingot>);
Melting.removeRecipe(<liquid:krypton>, <additions:krypton_ingot>);
Melting.removeRecipe(<liquid:xenon>, <additions:xenon_ingot>);
Melting.removeRecipe(<liquid:radon>, <additions:radon_ingot>);
Melting.removeRecipe(<liquid:hydrogen>, <jaopca:gear.hydrogen>);
Melting.removeRecipe(<liquid:helium>, <jaopca:gear.helium>);
Melting.removeRecipe(<liquid:nitrogen>, <jaopca:gear.nitrogen>);
Melting.removeRecipe(<liquid:oxygen>, <jaopca:gear.oxygen>);
Melting.removeRecipe(<liquid:fluorine>, <jaopca:gear.fluorine>);
Melting.removeRecipe(<liquid:neon>, <jaopca:gear.neon>);
Melting.removeRecipe(<liquid:liquidchlorine>, <jaopca:gear.chlorine>);
Melting.removeRecipe(<liquid:argon>, <jaopca:gear.argon>);
Melting.removeRecipe(<liquid:krypton>, <jaopca:gear.krypton>);
Melting.removeRecipe(<liquid:xenon>, <jaopca:gear.xenon>);
Melting.removeRecipe(<liquid:radon>, <jaopca:gear.radon>);
Melting.removeRecipe(<liquid:hydrogen>, <jaopca:nugget.hydrogen>);
Melting.removeRecipe(<liquid:helium>, <jaopca:nugget.helium>);
Melting.removeRecipe(<liquid:nitrogen>, <jaopca:nugget.nitrogen>);
Melting.removeRecipe(<liquid:oxygen>, <jaopca:nugget.oxygen>);
Melting.removeRecipe(<liquid:fluorine>, <jaopca:nugget.fluorine>);
Melting.removeRecipe(<liquid:neon>, <jaopca:nugget.neon>);
Melting.removeRecipe(<liquid:liquidchlorine>, <jaopca:nugget.chlorine>);
Melting.removeRecipe(<liquid:argon>, <jaopca:nugget.argon>);
Melting.removeRecipe(<liquid:krypton>, <jaopca:nugget.krypton>);
Melting.removeRecipe(<liquid:xenon>, <jaopca:nugget.xenon>);
Melting.removeRecipe(<liquid:radon>, <jaopca:nugget.radon>);
Melting.removeRecipe(<liquid:hydrogen>, <jaopca:plate.hydrogen>);
Melting.removeRecipe(<liquid:helium>, <jaopca:plate.helium>);
Melting.removeRecipe(<liquid:nitrogen>, <jaopca:plate.nitrogen>);
Melting.removeRecipe(<liquid:oxygen>, <jaopca:plate.oxygen>);
Melting.removeRecipe(<liquid:fluorine>, <jaopca:plate.fluorine>);
Melting.removeRecipe(<liquid:neon>, <jaopca:plate.neon>);
Melting.removeRecipe(<liquid:liquidchlorine>, <jaopca:plate.chlorine>);
Melting.removeRecipe(<liquid:argon>, <jaopca:plate.argon>);
Melting.removeRecipe(<liquid:krypton>, <jaopca:plate.krypton>);
Melting.removeRecipe(<liquid:xenon>, <jaopca:plate.xenon>);
Melting.removeRecipe(<liquid:radon>, <jaopca:plate.radon>);
Melting.removeRecipe(<liquid:hydrogen>, <jaopca:block.hydrogen>);
Melting.removeRecipe(<liquid:helium>, <jaopca:block.helium>);
Melting.removeRecipe(<liquid:nitrogen>, <jaopca:block.nitrogen>);
Melting.removeRecipe(<liquid:oxygen>, <jaopca:block.oxygen>);
Melting.removeRecipe(<liquid:fluorine>, <jaopca:block.fluorine>);
Melting.removeRecipe(<liquid:neon>, <jaopca:block.neon>);
Melting.removeRecipe(<liquid:liquidchlorine>, <jaopca:block.chlorine>);
Melting.removeRecipe(<liquid:argon>, <jaopca:block.argon>);
Melting.removeRecipe(<liquid:krypton>, <jaopca:block.krypton>);
Melting.removeRecipe(<liquid:xenon>, <jaopca:block.xenon>);
Melting.removeRecipe(<liquid:radon>, <jaopca:block.radon>); 
Melting.removeRecipe(<liquid:hydrogen>, <jaopca:dust.hydrogen>);
Melting.removeRecipe(<liquid:helium>, <jaopca:dust.helium>);
Melting.removeRecipe(<liquid:nitrogen>, <jaopca:dust.nitrogen>);
Melting.removeRecipe(<liquid:oxygen>, <jaopca:dust.oxygen>);
Melting.removeRecipe(<liquid:fluorine>, <jaopca:dust.fluorine>);
Melting.removeRecipe(<liquid:neon>, <jaopca:dust.neon>);
Melting.removeRecipe(<liquid:liquidchlorine>, <jaopca:dust.chlorine>);
Melting.removeRecipe(<liquid:argon>, <jaopca:dust.argon>);
Melting.removeRecipe(<liquid:krypton>, <jaopca:dust.krypton>);
Melting.removeRecipe(<liquid:xenon>, <jaopca:dust.xenon>);
Melting.removeRecipe(<liquid:radon>, <jaopca:dust.radon>);
Melting.removeRecipe(<liquid:iridium>, <journey:iridium>);

Melting.addEntityMelting(<entity:minecraft:cow>, <liquid:milk>);
Melting.addEntityMelting(<entity:minecraft:enderman>, <liquid:ender>);
Melting.addEntityMelting(<entity:minecraft:snowman>, <liquid:water>);
Melting.addEntityMelting(<entity:minecraft:villager_golem>, <liquid:iron>);
Melting.addEntityMelting(<entity:minecraft:zombie_pigman>, <liquid:gold>);
Melting.addEntityMelting(<entity:thaumcraft:cultistcleric>, <liquid:concentrated_soul_liquid>);
Melting.addEntityMelting(<entity:thaumcraft:cultistleader>, <liquid:concentrated_soul_liquid>);
Melting.addEntityMelting(<entity:thaumcraft:cultistknight>, <liquid:concentrated_soul_liquid>);

Melting.addRecipe(<liquid:adaminite> * VOLUME_INGOT, <ore:ingotAdaminite>, 1300);
Melting.addRecipe(<liquid:aerotheum> * 100, <ore:dustBlitz>, 200);
Melting.addRecipe(<liquid:aerotheum> * 250, <ore:dustAerotheum>, 200);
Melting.addRecipe(<liquid:ancient_debris> * 160, <ore:gemAncientDebris>, 1320);
Melting.addRecipe(<liquid:ancient_debris> * 320, <ore:oreAncientDebris>, 1320);
Melting.addRecipe(<liquid:astral_metal> * VOLUME_BLOCK, <ore:blockAstralMetal>, 1500);
Melting.addRecipe(<liquid:astral_metal> * VOLUME_INGOT, <ore:ingotAstralMetal>, 1500);
Melting.addRecipe(<liquid:blood> * 200, <ore:listAllmeatraw>, 200);
Melting.addRecipe(<liquid:coal> * VOLUME_INGOT, <ore:coal>, 600);
Melting.addRecipe(<liquid:cosmilite> * VOLUME_BLOCK, <ore:blockCosmilite>, 1500);
Melting.addRecipe(<liquid:cosmilite> * VOLUME_INGOT, <ore:ingotCosmilite>, 1500);
Melting.addRecipe(<liquid:crimsonite> * VOLUME_BLOCK, <ore:blockCrimsonite>, 1200);
Melting.addRecipe(<liquid:crimsonite> * VOLUME_INGOT, <ore:ingotCrimsonite>, 1200);
Melting.addRecipe(<liquid:cryotheum> * 100, <ore:dustBlizz>, 50);
Melting.addRecipe(<liquid:cryotheum> * 250, <ore:dustCryotheum>, 50);
Melting.addRecipe(<liquid:electronium> * VOLUME_BLOCK, <ore:blockElectronium>, 1200);
Melting.addRecipe(<liquid:electronium> * VOLUME_INGOT, <ore:ingotElectronium>, 1200);
Melting.addRecipe(<liquid:ethaxium> * VOLUME_INGOT, <ore:ingotEthaxium>, 1300);
Melting.addRecipe(<liquid:experience> * 11664, <ore:blockCompressedExperience>, 300);
Melting.addRecipe(<liquid:experience> * VOLUME_BLOCK, <ore:blockExperience>, 300);
Melting.addRecipe(<liquid:experience> * VOLUME_INGOT, <ore:ingotExperience>, 300);
Melting.addRecipe(<liquid:experience> * 16, <ore:nuggetExperience>, 300);
Melting.addRecipe(<liquid:experience> * 160, <actuallyadditions:item_solidified_experience>, 300);
Melting.addRecipe(<liquid:experience> * (VOLUME_INGOT * 2), <additions:experience_ore>, 100);
Melting.addRecipe(<liquid:experience> * 944784, <additions:pearl_of_knowledge>, 1200);
Melting.addRecipe(<liquid:fusion_matrix> * VOLUME_BLOCK, <ore:blockFusionMatrix>, 1300);
Melting.addRecipe(<liquid:fusion_matrix> * VOLUME_INGOT, <tconevo:material>, 1300);
Melting.addRecipe(<liquid:gaia> * VOLUME_INGOT, <ore:ingotGaia>, 700);
Melting.addRecipe(<liquid:insanium> * VOLUME_INGOT, <ore:ingotInsanium>, 1400);
Melting.addRecipe(<liquid:iron> * (VOLUME_INGOT * 2), <actuallyadditions:item_misc:20>, 1100);
Melting.addRecipe(<liquid:lava> * 200, <ore:netherrack>, 800);
Melting.addRecipe(<liquid:liquid_chocolate> * VOLUME_BLOCK, <ore:blockChocolate>, 300);
Melting.addRecipe(<liquid:liquid_chocolate> * VOLUME_INGOT, <ore:foodChocolate>, 300);
Melting.addRecipe(<liquid:mithminite> * VOLUME_INGOT, <ore:ingotMithminite>, 1100);
Melting.addRecipe(<liquid:mithrillium> * VOLUME_INGOT, <ore:ingotMithrillium>, 1500);
Melting.addRecipe(<liquid:modularium> * VOLUME_INGOT, <ore:ingotModularium>, 900);
Melting.addRecipe(<liquid:netherite> * VOLUME_BLOCK, <ore:blockNetherite>, 1500);
Melting.addRecipe(<liquid:netherite> * VOLUME_INGOT, <ore:ingotNetherite>, 1500);
Melting.addRecipe(<liquid:organic_fluid> * 100, <mysticalagriculture:fertilized_essence>, 400);
Melting.addRecipe(<liquid:organic_fluid> * 115, <ore:itemBioblendRich>, 400);
Melting.addRecipe(<liquid:organic_fluid> * 150, <mysticalagriculture:mystical_fertilizer>, 400);
Melting.addRecipe(<liquid:organic_fluid> * 25, <ore:itemBiomass>, 400);
Melting.addRecipe(<liquid:organic_fluid> * 45, <ore:itemBiomassRich>, 400);
Melting.addRecipe(<liquid:organic_fluid> * 90, <ore:itemBioblend>, 400);
Melting.addRecipe(<liquid:orichalcos> * VOLUME_BLOCK, <ore:blockOrichalcos>, 1400);
Melting.addRecipe(<liquid:orichalcos> * VOLUME_INGOT, <ore:ingotOrichalcos>, 1400);
Melting.addRecipe(<liquid:petrotheum> * 100, <ore:dustBasalz>, 900);
Melting.addRecipe(<liquid:petrotheum> * 250, <ore:dustPetrotheum>, 900);
Melting.addRecipe(<liquid:protonium> * VOLUME_BLOCK, <ore:blockProtonium>, 1200);
Melting.addRecipe(<liquid:protonium> * VOLUME_INGOT, <ore:ingotProtonium>, 1200);
Melting.addRecipe(<liquid:pyrotheum> * 100, <ore:dustBlaze>, 1300);
Melting.addRecipe(<liquid:pyrotheum> * 250, <ore:dustPyrotheum>, 1300);
Melting.addRecipe(<liquid:ravaging> * VOLUME_INGOT, <ore:ingotRavaging>, 900);
Melting.addRecipe(<liquid:sakura.food_oil> * 100, <ore:tallow>, 200);
Melting.addRecipe(<liquid:scorched> * VOLUME_INGOT, <ore:ingotBrickScorched>, 900);
Melting.addRecipe(<liquid:scorched> * (VOLUME_INGOT * 2), <ore:slabScorched>, 900);
Melting.addRecipe(<liquid:scorched> * 432, <ore:stairScorched>, 900);
Melting.addRecipe(<liquid:scorched> * (VOLUME_INGOT * 4), <ore:blockScorched>, 900);
Melting.addRecipe(<liquid:stainless_steel> * VOLUME_BLOCK, <ore:blockStainlessSteel>, 1200);
Melting.addRecipe(<liquid:stainless_steel> * VOLUME_INGOT, <ore:ingotStainlessSteel>, 1200);
Melting.addRecipe(<liquid:terra_alloy> * VOLUME_BLOCK, <ore:blockTerraAlloy>, 1500);
Melting.addRecipe(<liquid:terra_alloy> * VOLUME_INGOT, <ore:ingotTerraAlloy>, 1500);
Melting.addRecipe(<liquid:iron> * (VOLUME_INGOT * 2), <sakura:iron_sand>, 534);
Melting.addRecipe(<liquid:manganese_steel> * VOLUME_INGOT, <ore:ingotManganeseSteel>, 734);
Melting.addRecipe(<liquid:manganese_steel> * VOLUME_BLOCK, <ore:blockManganeseSteel>, 734);
Melting.addRecipe(<liquid:durasteel> * VOLUME_INGOT, <ore:ingotDurasteel>, 777);
Melting.addRecipe(<liquid:aeonsteel> * VOLUME_INGOT, <ore:ingotAeonsteel>, 1150);
Melting.addRecipe(<liquid:chromasteel> * VOLUME_INGOT, <ore:ingotChromasteel>, 1337);
Melting.addRecipe(<liquid:durasteel> * VOLUME_BLOCK, <ore:blockDurasteel>, 777);
Melting.addRecipe(<liquid:aeonsteel> * VOLUME_BLOCK, <ore:blockAeonsteel>, 1150);
Melting.addRecipe(<liquid:chromasteel> * VOLUME_BLOCK, <ore:blockChromasteel>, 1337);
Melting.addRecipe(<liquid:spectre> * VOLUME_INGOT, <ore:ingotSpectre>, 1111);
Melting.addRecipe(<liquid:gaiasteel> * VOLUME_INGOT, <ore:ingotGaiasteel>, 1024);
Melting.addRecipe(<liquid:gaiasteel> * VOLUME_BLOCK, <ore:blockGaiasteel>, 1024);
Melting.addRecipe(<liquid:modularium> * VOLUME_BLOCK, <ore:blockModularium>, 900);
Melting.addRecipe(<liquid:awakened_draconium> * VOLUME_INGOT, <ore:ingotDraconiumAwakened>, 775);
Melting.addRecipe(<liquid:awakened_draconium> * VOLUME_BLOCK, <ore:blockDraconiumAwakened>, 921);
Melting.addRecipe(<liquid:awakened_draconium> * VOLUME_INGOT, <ore:dustDraconiumAwakened>, 775);
Melting.addRecipe(<liquid:awakened_draconium> * VOLUME_NUGGET, <ore:nuggetDraconiumAwakened>, 627);
Melting.addRecipe(<liquid:chaotic_draconium> * VOLUME_INGOT, <ore:ingotDraconiumChaotic>, 960);
Melting.addRecipe(<liquid:chaotic_draconium> * VOLUME_BLOCK, <ore:blockDraconiumChaotic>, 1065);
Melting.addRecipe(<liquid:chaotic_draconium> * VOLUME_INGOT, <ore:dustDraconiumChaotic>, 960);
Melting.addRecipe(<liquid:chaotic_draconium> * VOLUME_NUGGET, <ore:nuggetDraconiumChaotic>, 898);
Melting.addRecipe(<liquid:balanced_matrix> * VOLUME_INGOT, <ore:ingotBalancedMatrix>, 1125);
Melting.addRecipe(<liquid:balanced_matrix> * VOLUME_BLOCK, <ore:blockBalancedMatrix>, 1350);
Melting.addRecipe(<liquid:lumixeium> * 100, <ore:dustBligtz>, 800);
Melting.addRecipe(<liquid:lumixeium> * 250, <ore:dustLumixeium>, 800);
Melting.addRecipe(<liquid:noxexeum> * 100, <ore:dustBninz>, 400);
Melting.addRecipe(<liquid:noxexeum> * 250, <ore:dustNoxexeum>, 400);
Melting.addRecipe(<liquid:tonitruium> * 100, <ore:dustBthdz>, 1000);
Melting.addRecipe(<liquid:tonitruium> * 250, <ore:dustTonitruium>, 1000);
Melting.addRecipe(<liquid:naturaeum> * 100, <ore:dustBnatuz>, 500);
Melting.addRecipe(<liquid:naturaeum> * 250, <ore:dustNaturaeum>, 500);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:0>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:1>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:2>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:3>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:4>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:5>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:6>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:7>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <twilightforest:trophy:8>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophysoul>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophyblaze>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophyeudor>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophycor>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophyscale>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophyroc>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophysentry>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophylogger>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophyterra>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophystalk>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophynetherbeast>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 100, <journey:trophywitherbeast>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 200, <theaurorian:trophykeeper>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 200, <theaurorian:trophymoonqueen>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 200, <theaurorian:trophyspider>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:ayeraco_statue_blue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:ayeraco_statue_red>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:ayeraco_statue_yellow>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:ayeraco_statue_green>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:ayeraco_statue_purple>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:densos_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:dramix_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:eternal_archer_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:karot_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:king_of_scorchers_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:parasecta_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:reyvor_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:soul_fiend_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:the_watcher_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:twilight_demon_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:vamacheron_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:termasect_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:sunstorm_statue>, 800);
Melting.addRecipe(<liquid:liquidlegend> * 75, <divinerpg:ancient_entity_statue>, 800);
Melting.addRecipe(<liquid:mercury> * VOLUME_INGOT, <ore:gemMercury>, 300);
Melting.addRecipe(<liquid:mercury> * VOLUME_NUGGET, <ore:nuggetMercury>, 260);
Melting.addRecipe(<liquid:mercury> * VOLUME_INGOT, <ore:quicksilver>, 300);
Melting.addRecipe(<liquid:mercury> * VOLUME_INGOT, <ore:gemQuicksilver>, 300);
Melting.addRecipe(<liquid:mercury> * VOLUME_NUGGET, <ore:nuggetQuicksilver>, 260);
Melting.addRecipe(<liquid:mercury> * VOLUME_INGOT, <ore:ingotMercury>, 300);
Melting.addRecipe(<liquid:mercury> * VOLUME_BLOCK, <ore:blockMercury>, 350);
Melting.addRecipe(<liquid:mercury> * VOLUME_INGOT, <ore:dustMercury>, 300);
Melting.addRecipe(<liquid:mercury> * VOLUME_INGOT, <ore:plateMercury>, 300);
Melting.addRecipe(<liquid:mercury> * 72, <ore:rodMercury>, 280);
Melting.addRecipe(<liquid:mercury> * (VOLUME_INGOT * 4), <ore:gearMercury>, 320);
Melting.addRecipe(<liquid:silicon> * VOLUME_INGOT, <ore:itemSilicon>, 1280);
Melting.addRecipe(<liquid:decurrium> * VOLUME_NUGGET, <ore:nuggetDecurrium>, 450);
Melting.addRecipe(<liquid:decurrium> * VOLUME_INGOT, <ore:ingotDecurrium>, 600);
Melting.addRecipe(<liquid:decurrium> * VOLUME_BLOCK, <ore:blockDecurrium>, 850);
Melting.addRecipe(<liquid:decurrium> * (VOLUME_INGOT * 4), <ore:gearDecurrium>, 750);
Melting.addRecipe(<liquid:decurrium> * VOLUME_INGOT, <ore:plateDecurrium>, 600);
Melting.addRecipe(<liquid:decurrium> * VOLUME_INGOT, <ore:dustDecurrium>, 600);
Melting.addRecipe(<liquid:oraclium> * VOLUME_NUGGET, <ore:nuggetOraclium>, 450);
Melting.addRecipe(<liquid:oraclium> * VOLUME_INGOT, <ore:ingotOraclium>, 600);
Melting.addRecipe(<liquid:oraclium> * VOLUME_BLOCK, <ore:blockOraclium>, 850);
Melting.addRecipe(<liquid:oraclium> * (VOLUME_INGOT * 4), <ore:gearOraclium>, 750);
Melting.addRecipe(<liquid:oraclium> * VOLUME_INGOT, <ore:plateOraclium>, 600);
Melting.addRecipe(<liquid:oraclium> * VOLUME_INGOT, <ore:dustOraclium>, 600);
Melting.addRecipe(<liquid:bloodcrust> * VOLUME_INGOT, <ore:ingotBloodcrust>, 500);
Melting.addRecipe(<liquid:bloodcrust> * 288, <ore:oreBloodcrust>, 611);
Melting.addRecipe(<liquid:titanium> * VOLUME_INGOT, <ore:ingotTitanium>, 1250);
Melting.addRecipe(<liquid:titanium> * VOLUME_BLOCK, <ore:blockTitanium>, 1980);
Melting.addRecipe(<liquid:titanium> * VOLUME_NUGGET, <ore:nuggetTitanium>, 1020);
Melting.addRecipe(<liquid:resonant_debris> * 160, <ore:gemResonantDebris>, 3540);
Melting.addRecipe(<liquid:resonant_debris> * 320, <ore:oreResonantDebris>, 3540);
Melting.addRecipe(<liquid:resonant_debris> * 160, <gct_additions:resonate_debris_cracked>, 3540);
Melting.addRecipe(<liquid:gravity_debris> * 160, <ore:gemGravityDebris>, 4430);
Melting.addRecipe(<liquid:gravity_debris> * 320, <ore:oreGravityDebris>, 4430);
Melting.addRecipe(<liquid:unshapable_liquid> * 1000, <additions:unshapable_matter>, 200);
Melting.addRecipe(<liquid:pruified> * 72, <additions:pruified_matter>, 1250);
Melting.addRecipe(<liquid:fracturite> * 432, <twilightforest:mazebreaker_pickaxe>, 2500);
Melting.addRecipe(<liquid:imitatium> * VOLUME_INGOT, <tiths:ingot_imitatium>, 1250);
Melting.addRecipe(<liquid:evilblood_fluid> * 100, <additions:evilblood_slime_block>, 800);
Melting.addRecipe(<liquid:caminite> * 288, <embers:plate_caminite>, 900);
Melting.addRecipe(<liquid:caminite> * 288, <embers:plate_caminite_raw>, 900);
Melting.addRecipe(<liquid:caminite> * 288, <embers:block_caminite_brick_slab>, 900);
Melting.addRecipe(<liquid:caminite> * 576, <embers:block_caminite_large_brick>, 1100);
Melting.addRecipe(<liquid:caminite> * 432, <embers:stairs_caminite_brick>, 1000);
Melting.addRecipe(<liquid:caminite> * 576, <embers:wall_caminite_brick>, 1100);
Melting.addRecipe(<liquid:caminite> * 576, <soot:caminite_clay>, 1100);
Melting.addRecipe(<liquid:caminite> * 576, <soot:caminite_tiles>, 1100);
Melting.addRecipe(<liquid:caminite> * 288, <soot:caminite_tiles_slab>, 900);
Melting.addRecipe(<liquid:caminite> * 432, <soot:caminite_tiles_stairs>, 1000);
Melting.addRecipe(<liquid:caminite> * 576, <soot:caminite_large_tile>, 1100);
Melting.addRecipe(<liquid:caminite> * 288, <soot:caminite_large_tile_slab>, 900);
Melting.addRecipe(<liquid:caminite> * 432, <soot:caminite_large_tile_stairs>, 1000);
Melting.addRecipe(<liquid:twilit_alloy> * 30, <ore:ballTwilitAlloy>, 450);
Melting.addRecipe(<liquid:sharpen_alloy> * 30, <ore:ballSharpenAlloy>, 450);
Melting.addRecipe(<liquid:mist_alloy> * 30, <ore:ballMistAlloy>, 450);
Melting.addRecipe(<liquid:killer_alloy> * 30, <ore:ballKillerAlloy>, 450);
Melting.addRecipe(<liquid:curse_alloy> * 30, <ore:ballCurseAlloy>, 450);
Melting.addRecipe(<liquid:creative_alloy> * 30, <ore:ballCreativeAlloy>, 450);
Melting.addRecipe(<liquid:clock_alloy> * 30, <ore:ballClockAlloy>, 450);
Melting.addRecipe(<liquid:blackhole_alloy> * 30, <ore:ballBlackholeAlloy>, 450);
Melting.addRecipe(<liquid:polonium> * 16, <ore:PoloniumPellet>, 620);
Melting.addRecipe(<liquid:plutonium> * 16, <ore:PlutoniumPellet>, 1080);
Melting.addRecipe(<liquid:darkice> * 8, <betterendforge:ancient_emerald_ice>, 500);
Melting.addRecipe(<liquid:obsidiorite_fluid> * 288, <taiga:obsidioritecobble_block>, 1050);
Melting.addRecipe(<liquid:resin> * 1296, <ore:blockResinClump>, 150);

Fuel.registerFuel(<liquid:infernium> * 1, 600);
Fuel.registerFuel(<liquid:cosmilite> * 1, 2400);
Fuel.registerFuel(<liquid:finallium> * 1, 3600);
Fuel.registerFuel(<liquid:protonium> * 1, 100);
Fuel.registerFuel(<liquid:electronium> * 1, 200);
Fuel.registerFuel(<liquid:experience> * 1, 200);
Fuel.registerFuel(<liquid:ancient_debris> * 1, 200);
Fuel.registerFuel(<liquid:scorched> * 1, 200);
Fuel.registerFuel(<liquid:orichalcos> * 1, 200);
Fuel.registerFuel(<liquid:gaia> * 1, 200);
Fuel.registerFuel(<liquid:ravaging> * 1, 200);
Fuel.registerFuel(<liquid:mithminite> * 1, 200);
Fuel.registerFuel(<liquid:mithrillium> * 1, 200);
Fuel.registerFuel(<liquid:adaminite> * 1, 200);
Fuel.registerFuel(<liquid:netherite> * 1, 200);
Fuel.registerFuel(<liquid:terra_alloy> * 1, 200);
Fuel.registerFuel(<liquid:fierymetal> * 1, 200);
Fuel.registerFuel(<liquid:insanium> * 1, 200);
Fuel.registerFuel(<liquid:fusion_matrix> * 1, 200);
Fuel.registerFuel(<liquid:crimsonite> * 1, 200);
Fuel.registerFuel(<liquid:reditrite> * 1, 200);
Fuel.registerFuel(<liquid:lavarite> * 1, 200);
Fuel.registerFuel(<liquid:plasmarite> * 1, 200);
Fuel.registerFuel(<liquid:bnightium> * 1, 200);
Fuel.registerFuel(<liquid:fire_alloy> * 1, 200);
Fuel.registerFuel(<liquid:everite> * 1, 200);
Fuel.registerFuel(<liquid:balanced_matrix> * 1, 200);
Fuel.registerFuel(<liquid:moltenium> * 1, 1600);
Fuel.registerFuel(<liquid:thermallite> * 1, 2400);
Fuel.registerFuel(<liquid:photonium> * 1, 1200);
Fuel.registerFuel(<liquid:methane> * 1, 350);
Fuel.registerFuel(<liquid:undead> * 1, 200);
Fuel.registerFuel(<liquid:apollonium> * 1, 200);
Fuel.registerFuel(<liquid:flamium> * 1, 200);

HighOven.addFuel(<ore:ingotInfernium>, 600, 32);
HighOven.addFuel(<ore:blockInfernium>, 6000, 48);

var betwnite = HighOven.newMixRecipe(<liquid:betwnite> * 144, <liquid:liquidtrichromadentium> * 288, 2680);
betwnite.addOxidizer(<additions:valonitedruse>, 100);
betwnite.addReducer(<additions:gemundyingember>, 100);
betwnite.addPurifier(<ore:dustSwampsteel>, 100);
betwnite.register();

var queenslime = HighOven.newMixRecipe(<liquid:queenslime> * 72, <liquid:cobalt> * 144, 850);
queenslime.addOxidizer(<ore:dustGold>, 80);
queenslime.addOxidizer(<ore:dustRoseGold>, 50);
queenslime.addReducer(<ore:blockMagma>, 100);
queenslime.addReducer(<minecraft:magma_cream>, 50);
queenslime.addPurifier(<ore:slimecrystal>, 60);
queenslime.register();

var emperorslime = HighOven.newMixRecipe(<liquid:emperorslime> * 72, <liquid:ardite> * 144, 910);
emperorslime.addOxidizer(<additions:royal_gel>, 80);
emperorslime.addReducer(<ore:dustDiamond>, 90);
emperorslime.addReducer(<ore:dustManaDiamond>, 60);
emperorslime.addReducer(<actuallyadditions:item_crystal:2>, 70);
emperorslime.addReducer(<actuallyadditions:item_crystal_empowered:2>, 40);
emperorslime.addPurifier(<ore:dustAsgardium>, 90);
emperorslime.register();

var godslime = HighOven.newMixRecipe(<liquid:godslime> * 72, <liquid:knightslime> * 144, 1980);
godslime.addOxidizer(<ore:dustQueenslime>, 100);
godslime.addReducer(<ore:dustEmperorslime>, 100);
godslime.addPurifier(<ore:slimecrystalGod>, 100);
godslime.register();

val removeToolPartCrafting as IItemStack[] = [
    <plustic:pipe_piece>.withTag({Material: "moretcon.ferroherb"}),
    <tcomplement:chisel_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:shard>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:sharpening_kit>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:pick_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:shovel_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:knife_blade>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:helmet_core>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:armor_trim>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:armor_plate>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:chest_core>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:leggings_core>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:boots_core>.withTag({Material: "moretcon.ferroherb"}),
    <conarm:polishing_kit>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:axe_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:broad_axe_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:sword_blade>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:large_sword_blade>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:hammer_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:excavator_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:kama_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:scythe_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:pan_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:sign_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:tool_rod>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:tough_tool_rod>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:binding>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:tough_binding>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:wide_guard>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:hand_guard>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:cross_guard>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:large_plate>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:arrow_head>.withTag({Material: "moretcon.ferroherb"}),
    <tconstruct:arrow_shaft>.withTag({Material: "moretcon.ferroherb"}),
    <plustic:pipe_piece>.withTag({Material: "moretcon.enderexamite"}),
    <tcomplement:chisel_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:shard>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:sharpening_kit>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:pick_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:shovel_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:knife_blade>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:helmet_core>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:armor_trim>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:armor_plate>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:chest_core>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:leggings_core>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:boots_core>.withTag({Material: "moretcon.enderexamite"}),
    <conarm:polishing_kit>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:axe_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:broad_axe_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:sword_blade>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:large_sword_blade>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:hammer_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:excavator_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:kama_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:scythe_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:pan_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:sign_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:tool_rod>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:tough_tool_rod>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:binding>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:tough_binding>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:wide_guard>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:hand_guard>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:cross_guard>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:large_plate>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:arrow_head>.withTag({Material: "moretcon.enderexamite"}),
    <tconstruct:arrow_shaft>.withTag({Material: "moretcon.enderexamite"})
];
for removeItem in removeToolPartCrafting {
    Casting.removeTableRecipe(removeItem);
}

Alloy.addRecipe(<liquid:deusiotium> * 36000,[
       <liquid:bronze> * 3600,
       <liquid:constantan> * 3600,
       <liquid:brass> * 3600,
       <liquid:lumium> * 3600,
       <liquid:glowing_signalum> * 3600,
       <liquid:modularium> * 3600,
       <liquid:fluxed_electrum> * 3600,
       <liquid:rose_gold> * 3600,
       <liquid:vibrant_alloy> * 3600,
       <liquid:vivid_alloy> * 3600,
       <liquid:alumite> * 3600,
       <liquid:mirion> * 3600,
       <liquid:knightslime> * 3600,
       <liquid:pigiron> * 3600,
       <liquid:dark_steel> * 3600,
       <liquid:royal_alloy> * 3600,
       <liquid:magiga> * 3600,
       <liquid:hard_carbon> * 3600
]);
