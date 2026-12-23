##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# tag @e[tag=color.test] add color.Nadd
function minecraft:color/setcolor

# 5 号的图案是 clone 地图 x36..75 的预建渐变源行（y=2..18 共 17 行），
# 不参与形状锁定、也不受轮数限制 —— 每次生成都可以换行（其他类型形状由 reroll 每回合掷出）
execute if score color.rantype board matches 5 store result storage minecraft:temp random_value int 1 run random value 2..18

execute if score color.rantype board matches 1 run function minecraft:color/ran_fill/1_init
execute if score color.rantype board matches 2 run function minecraft:color/ran_fill/2_init
execute if score color.rantype board matches 3 run function minecraft:color/ran_fill/3_init
execute if score color.rantype board matches 4 run function minecraft:color/ran_fill/4_init
execute if score color.rantype board matches 5 run function minecraft:color/ran_fill/5_init
execute if score color.rantype board matches 6 run function minecraft:color/ran_fill/6_init
execute if score color.rantype board matches 7 run function minecraft:color/ran_fill/7_init
execute if score color.rantype board matches 8 run function minecraft:color/ran_fill/8_init
execute if score color.rantype board matches 9 run function minecraft:color/ran_fill/9_init
execute if score color.rantype board matches 10 run function minecraft:color/ran_fill/10_init
execute if score color.rantype board matches 11 run function minecraft:color/ran_fill/11_init
execute if score color.rantype board matches 12 run function minecraft:color/ran_fill/12_init
execute if score color.rantype board matches 13 run function minecraft:color/ran_fill/13_init
execute if score color.rantype board matches 14 run function minecraft:color/ran_fill/14_init
execute if score color.rantype board matches 15 run function minecraft:color/ran_fill/15_init
execute if score color.rantype board matches 16 run function minecraft:color/ran_fill/16_init
execute if score color.rantype board matches 17 run function minecraft:color/ran_fill/17_init
execute if score color.rantype board matches 18 run function minecraft:color/ran_fill/18_init
# 难度分档（类型每回合 summon 抽一次，权重按本回合检测秒数三档，见 summon.mcfunction）：
#   简单档（10 种）：6 7 10 11 12 13 14 15 16 18
#   中等档（5 种）：2 5 8 9 17
#   困难档（3 种）：1 3 4
#   >=6s 简单5/中等3/困难1（总68）；=5s 简单3/中等3/困难2（总51）；<=4s 简单1/中等3/困难5（总40）
# 1: Block - color.ran.blockwidth (Block Width)（手工实现，不参与难度阶段）
# 2: 规则网格随机拼格（中等档）  3: 星射线（困难档）  4: 固定区块（困难档）
# 5: 渐变原版纯 clone 地图 x36..75 预建源行（中等档，无形状变体）  6: 三色循环棋盘（简单档）
# 7: 细线网格（简单档）  8: 靶心/放射扇/多箭头（中等档）
# 9: 散点噪点（中等档）  10: 斜条纹45°（简单档）  11: 横竖条纹（简单档）  12: 同心圆环（简单档）
# 13: 螺旋（简单档）  14: 放射扇形（简单档）
# 15: 沟壑/裂缝（简单档）  16: 波点阵列（简单档）  17: 随机矩形拼块（中等档）
# 18: 纯随机颜色正方形环（简单档，18 层 1 格宽同心方环，无形状变体）
# 2-18 由 ../tools/color_floor_gen.py 生成（5 号的 init 也由工具生成，clone 宏 5_place 固定）：先铺满底色再覆盖，判定前恒为整平面
# 形状参数（网格宽高/条数/圈数/扇数/布局/方向）由 ran_fill/reroll 每回合掷一次，回合内固定；只有颜色每秒重掷
# 形状阶段由轮数计数器 color.round 判定（summon 每回合 +1，start 清零）：
#   轮数 10-14：形状锁定，单形状族类型只允许在同族变体内换尺寸（2/3/4/6/7/8/11/12/13/14/16；散点 9 换印章大小）
#   轮数 >= 15：形状也允许变化（有多个形状族的类型整表重掷：8/11/13/17 等）
# 1 号手工实现不参与难度变化；5 号仅 clone 源行每次生成可换行且不参与形状阶段；18 号无形状变体
# -5 17 77 30 17 112

# 色卡 -52 35 61
execute as @a[team=play.color] at @s run playsound minecraft:ui.button.click player @s
