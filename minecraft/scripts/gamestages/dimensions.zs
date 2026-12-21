/*
 * This script is created for the GreedyCraft modpack by TCreopargh.
 * You may NOT use this script in any other publicly distributed modpack without my permission. 
 */ 

/*小小的注释：维度ID
-11325 漆黑世界
-1 下界
0 主世界
1 末地
7 暮色森林
17 阿图姆
20 交错次元
23 糖果世界
41 裂隙彼端
42 亚尔夫海姆
50 深渊荒原
51 恐惧之地
52 奥穆索
53 黑暗领域
54 深暗领域
55 扭曲遗址
56 豆腐世界
66 腐朽之地
76 永昼之地
77 恒晓之地
78 深空之域
100 虚空之地
101 无名之地
102 秩序之地
103 终序之岛
111 失落的城市
144 压缩空间内部
173 天境
420 伊甸
421 原始
422 阿帕拉契亚
423 冰刺
424 黑金
425 冰晶雪原
426 秘界
427 梦魇
645 极光幽境
820 桉域
821 噬渊
822 怒焰石林
823 遗忘冰川
824 尘泥沼泽
826 苍穹之城
827 迷雾丛林
829 黑岩迷宫
14676 虚域
*/

#priority 910

import mods.DimensionStages;
import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import crafttweaker.item.IIngredient;

import mods.ItemStages;

import scripts.util.gamestages as GameStagesUtil;

DimensionStages.addDimensionStage(GameStagesUtil.stageTwilightShield, -1);
DimensionStages.addDimensionStage(GameStagesUtil.stageEnderCharm, 1);
DimensionStages.addDimensionStage(GameStagesUtil.stageFearlessMan, 51);
DimensionStages.addDimensionStage(GameStagesUtil.stageHardmode, 52);
DimensionStages.addDimensionStages(GameStagesUtil.stageNether, [4, 425, 645] as int[]);
DimensionStages.addDimensionStage(GameStagesUtil.stageHardmode, -11325);
DimensionStages.addDimensionStages(GameStagesUtil.stageWitherSlayer, [822, 823, 426] as int[]);
DimensionStages.addDimensionStages(GameStagesUtil.stageHardmode, [420, 421, 422, 423, 424] as int[]);
DimensionStages.addDimensionStages(GameStagesUtil.stageFusionMatrix, [76, 77, 820, 821, 824, 69] as int[]);
DimensionStages.addDimensionStages(GameStagesUtil.stageWyvern, [827, 826, 829] as int[]);
DimensionStages.addDimensionStages(GameStagesUtil.stageChaotic, [78, 100, 101, 54, 324987] as int[]);
DimensionStages.addDimensionStage(GameStagesUtil.stageGaiaDeleter, 42);
DimensionStages.addDimensionStage(GameStagesUtil.stageBetweenlandTraveller, 20);
DimensionStages.addDimensionStages(GameStagesUtil.stageWarped, [55, 102] as int[]);
DimensionStages.addDimensionStage(GameStagesUtil.stageFinal, 2);
DimensionStages.addDimensionStages(GameStagesUtil.stageDeepDream, [66, 17] as int[]);
