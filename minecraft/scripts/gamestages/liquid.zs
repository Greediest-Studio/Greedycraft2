/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission.
 */

#priority 900

import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import crafttweaker.liquid.ILiquidStack;
import mods.ItemStages;

import scripts.util.gamestages as GameStagesUtil;

ItemStages.stageLiquid(GameStagesUtil.stageInfinity, <liquid:infinity_metal>);
ItemStages.stageLiquids(GameStagesUtil.stageHardmode, [<liquid:osmiridium>, <liquid:osgloglas>] as ILiquidStack[]);
ItemStages.stageLiquids(GameStagesUtil.stageAwakened, [<liquid:terra_alloy>, <liquid:fire_alloy>, <liquid:sky_alloy>, <liquid:ice_alloy>] as ILiquidStack[]);
ItemStages.stageLiquid(GameStagesUtil.stageFusionMatrix, <liquid:draconium>);
ItemStages.stageLiquid(GameStagesUtil.stageDisabled, <liquid:sakura.hot_spring_water>);
