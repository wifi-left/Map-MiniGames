##
## 阳光守卫战：对核心结算伤害（输入 #sunward.dmg temp，无执行者要求）
## - 实际伤害不超过核心剩余生命
## - 计入本轮进攻方累计伤害
## - 进攻方每累计造成 5 点基地伤害 +3 腐化能量
##
execute if score sunward.core.hp state matches ..0 run return 0
scoreboard players operation #sunward.real temp = #sunward.dmg temp
execute if score #sunward.real temp > sunward.core.hp state run scoreboard players operation #sunward.real temp = sunward.core.hp state
execute if score #sunward.real temp matches ..0 run return 0

# 扣核心血量
scoreboard players operation sunward.core.hp state -= #sunward.real temp
function minecraft:sunward/core/refresh_text

# 计入本轮进攻方累计伤害
execute if score sunward.round board matches 1 run scoreboard players operation sunward.r1.dmg board += #sunward.real temp
execute if score sunward.round board matches 2 run scoreboard players operation sunward.r2.dmg board += #sunward.real temp

# 进攻方：对基地累计每造成 5 点伤害 +5 腐化能量
scoreboard players operation sunward.atk.acc board += #sunward.real temp
scoreboard players operation #sunward.q temp = sunward.atk.acc board
scoreboard players operation #sunward.q temp /= sunward.c.5 board
execute if score #sunward.q temp matches 1.. run scoreboard players operation #sunward.bonus temp = #sunward.q temp
execute if score #sunward.q temp matches 1.. run scoreboard players operation #sunward.bonus temp *= sunward.c.3 board
execute if score #sunward.q temp matches 1.. run scoreboard players operation sunward.corrupt state += #sunward.bonus temp
# 扣除已结算伤害（每满 5 点一组）
scoreboard players operation #sunward.dconsume temp = #sunward.q temp
scoreboard players operation #sunward.dconsume temp *= sunward.c.5 board
scoreboard players operation sunward.atk.acc board -= #sunward.dconsume temp

# 受击表现
execute in minecraft:overworld run particle minecraft:crit -647.5 -45 34.5 0.3 0.3 0.3 0.02 8 normal
execute in minecraft:overworld run playsound minecraft:block.anvil.land player @a[team=sunward] -647.5 -45 34.5 0.8 1 1
