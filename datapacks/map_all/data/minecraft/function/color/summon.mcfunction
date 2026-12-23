##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set color.state state 2
scoreboard players set color.tick tick 6
tellraw @a[team=wait.color] ["§c颜色已经开始变化！"]
tellraw @a[team=play.color] ["§c颜色已经开始变化！"]
# 轮数计数器：本回合是第几回合（>=10 同族换尺寸、>=15 允许形状变化，供形状阶段使用）
# 必须先 +1，让本轮（含本轮形状阶段）立刻使用当前轮数
scoreboard players add color.round tick 1
# 按当前实际检测秒数 color.tt tick 三档加权抽取地板类型（每回合 summon 只抽一次，不每秒重抽形状）
# 分档：简单 6/7/10/11/12/13/14/15/16/18（10 种）；中等 2/5/8/9/17（5 种）；困难 1/3/4（3 种）
# >=6s（普通）：简单 5 / 中等 3 / 困难 1，总权重 10*5 + 5*3 + 3*1 = 68
# =5s（过渡）：简单 3 / 中等 3 / 困难 2，总权重 10*3 + 5*3 + 3*2 = 51
# <=4s（高难）：简单 1 / 中等 3 / 困难 5，总权重 10*1 + 5*3 + 3*5 = 40（简单档保底权重 1）
execute if score color.tt tick matches 6.. store result score color.ran.roll board run random value 1..68
execute if score color.tt tick matches 5 store result score color.ran.roll board run random value 1..51
execute if score color.tt tick matches ..4 store result score color.ran.roll board run random value 1..40
# >=6s（普通）：阈值 1..68（简单5 / 中等3 / 困难1）
execute if score color.ran.roll board matches 1..5 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 6
execute if score color.ran.roll board matches 6..10 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 7
execute if score color.ran.roll board matches 11..15 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 10
execute if score color.ran.roll board matches 16..20 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 11
execute if score color.ran.roll board matches 21..25 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 12
execute if score color.ran.roll board matches 26..30 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 13
execute if score color.ran.roll board matches 31..35 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 14
execute if score color.ran.roll board matches 36..40 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 15
execute if score color.ran.roll board matches 41..45 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 16
execute if score color.ran.roll board matches 46..50 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 18
execute if score color.ran.roll board matches 51..53 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 2
execute if score color.ran.roll board matches 54..56 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 5
execute if score color.ran.roll board matches 57..59 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 8
execute if score color.ran.roll board matches 60..62 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 9
execute if score color.ran.roll board matches 63..65 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 17
execute if score color.ran.roll board matches 66..66 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 1
execute if score color.ran.roll board matches 67..67 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 3
execute if score color.ran.roll board matches 68..68 if score color.tt tick matches 6.. run scoreboard players set color.rantype board 4
# =5s（过渡）：阈值 1..51（简单3 / 中等3 / 困难2）
execute if score color.ran.roll board matches 1..3 if score color.tt tick matches 5 run scoreboard players set color.rantype board 6
execute if score color.ran.roll board matches 4..6 if score color.tt tick matches 5 run scoreboard players set color.rantype board 7
execute if score color.ran.roll board matches 7..9 if score color.tt tick matches 5 run scoreboard players set color.rantype board 10
execute if score color.ran.roll board matches 10..12 if score color.tt tick matches 5 run scoreboard players set color.rantype board 11
execute if score color.ran.roll board matches 13..15 if score color.tt tick matches 5 run scoreboard players set color.rantype board 12
execute if score color.ran.roll board matches 16..18 if score color.tt tick matches 5 run scoreboard players set color.rantype board 13
execute if score color.ran.roll board matches 19..21 if score color.tt tick matches 5 run scoreboard players set color.rantype board 14
execute if score color.ran.roll board matches 22..24 if score color.tt tick matches 5 run scoreboard players set color.rantype board 15
execute if score color.ran.roll board matches 25..27 if score color.tt tick matches 5 run scoreboard players set color.rantype board 16
execute if score color.ran.roll board matches 28..30 if score color.tt tick matches 5 run scoreboard players set color.rantype board 18
execute if score color.ran.roll board matches 31..33 if score color.tt tick matches 5 run scoreboard players set color.rantype board 2
execute if score color.ran.roll board matches 34..36 if score color.tt tick matches 5 run scoreboard players set color.rantype board 5
execute if score color.ran.roll board matches 37..39 if score color.tt tick matches 5 run scoreboard players set color.rantype board 8
execute if score color.ran.roll board matches 40..42 if score color.tt tick matches 5 run scoreboard players set color.rantype board 9
execute if score color.ran.roll board matches 43..45 if score color.tt tick matches 5 run scoreboard players set color.rantype board 17
execute if score color.ran.roll board matches 46..47 if score color.tt tick matches 5 run scoreboard players set color.rantype board 1
execute if score color.ran.roll board matches 48..49 if score color.tt tick matches 5 run scoreboard players set color.rantype board 3
execute if score color.ran.roll board matches 50..51 if score color.tt tick matches 5 run scoreboard players set color.rantype board 4
# <=4s（高难）：阈值 1..40（简单1 / 中等3 / 困难5）
execute if score color.ran.roll board matches 1..1 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 6
execute if score color.ran.roll board matches 2..2 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 7
execute if score color.ran.roll board matches 3..3 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 10
execute if score color.ran.roll board matches 4..4 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 11
execute if score color.ran.roll board matches 5..5 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 12
execute if score color.ran.roll board matches 6..6 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 13
execute if score color.ran.roll board matches 7..7 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 14
execute if score color.ran.roll board matches 8..8 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 15
execute if score color.ran.roll board matches 9..9 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 16
execute if score color.ran.roll board matches 10..10 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 18
execute if score color.ran.roll board matches 11..13 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 2
execute if score color.ran.roll board matches 14..16 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 5
execute if score color.ran.roll board matches 17..19 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 8
execute if score color.ran.roll board matches 20..22 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 9
execute if score color.ran.roll board matches 23..25 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 17
execute if score color.ran.roll board matches 26..30 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 1
execute if score color.ran.roll board matches 31..35 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 3
execute if score color.ran.roll board matches 36..40 if score color.tt tick matches ..4 run scoreboard players set color.rantype board 4
function minecraft:color/ran_fill/reroll
