##
## 兽圈争霸：强制进入阶段二（准备阶段会先跳过准备倒计时）
##
execute if score ranch.state state matches 2 run function minecraft:ranch/true_start
execute if score ranch.state state matches 3 run function minecraft:ranch/phase2/start
execute if score ranch.state state matches 4 run tellraw @s ["§e[兽圈争霸] 已处于阶段二。"]
execute if score ranch.state state matches 100 run tellraw @s ["§e[兽圈争霸] 正在结算中。"]
execute unless score ranch.state state matches 2..4 unless score ranch.state state matches 100 run tellraw @s ["§c[兽圈争霸] 当前不在准备或阶段一，无法强制进入阶段二。"]
