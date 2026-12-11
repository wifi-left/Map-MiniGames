##
## 躲猫猫：冲刺飞行（以玩家为 @s 执行）
## 动物起飞后强制解除伪装并留下轨迹；双方都不能靠飞行无限拖延。
##
execute unless entity @s[team=hide.play.ani] unless entity @s[team=hide.play.hun] run return 0
# 猎人准备阶段在等待大厅，出动（state 1）前不可使用飞行
execute if entity @s[team=hide.play.hun] unless score hide.state state matches 1 run return run tellraw @s [{"text":"猎人出动前不能使用冲刺飞行。","color":"red"}]
execute if score @s hide.down matches 1.. run return run tellraw @s [{"text":"倒地时无法飞行。","color":"red"}]
execute if data entity @s RootVehicle run return 0
execute if score @s hide.cd.fly matches 1.. run return run title @s actionbar [{"text":"飞行冷却：","color":"red"},{"score":{"name":"@s","objective":"hide.cd.fly"},"color":"yellow"},{"text":"s","color":"red"}]
# 飞行期间取消隐身（冲刺是"暴露"的动作），伪装方块留在原地
execute if entity @s[team=hide.play.ani] run effect clear @s minecraft:invisibility
execute as @s[team=hide.play.ani] run tag @s add hide.flying
execute as @s[team=hide.play.hun] run tag @s add hide.flying
function hideseek/fly_arrow
execute if entity @s[team=hide.play.ani] run scoreboard players set @s hide.cd.fly 30
execute if entity @s[team=hide.play.hun] run scoreboard players set @s hide.cd.fly 18
tellraw @s [{"text":"[躲猫猫] 冲刺飞行！","color":"aqua"}]
# 成功反馈音效（仅自己可听）
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1 0
