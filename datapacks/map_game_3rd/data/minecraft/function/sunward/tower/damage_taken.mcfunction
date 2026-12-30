##
## 阳光守卫战：装置承受伤害（执行者 = 装置 marker @s 在装置处；#sunward.dmg temp 为伤害值）
## - 实际伤害不超过装置剩余生命
## - 进攻方对装置累计每造成 10 点伤害 +3 腐化能量
## - 受击粒子与低音量音效
## - 生命归零触发摧毁逻辑
##
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
execute if score #sunward.d.hp temp matches ..0 run return 0
scoreboard players operation #sunward.deal temp = #sunward.dmg temp
execute if score #sunward.deal temp > #sunward.d.hp temp run scoreboard players operation #sunward.deal temp = #sunward.d.hp temp
execute if score #sunward.deal temp matches ..0 run return 0
scoreboard players operation #sunward.d.hp temp -= #sunward.deal temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.hp temp

# 进攻方：对装置累计伤害每满 10 点 +5 腐化能量
scoreboard players operation sunward.atk.devacc board += #sunward.deal temp
scoreboard players operation #sunward.dq temp = sunward.atk.devacc board
scoreboard players operation #sunward.dq temp /= sunward.c.10 board
execute if score #sunward.dq temp matches 1.. run scoreboard players operation #sunward.dbonus temp = #sunward.dq temp
execute if score #sunward.dq temp matches 1.. run scoreboard players operation #sunward.dbonus temp *= sunward.c.3 board
execute if score #sunward.dq temp matches 1.. run scoreboard players operation sunward.corrupt state += #sunward.dbonus temp
# 扣除已结算伤害（每满 10 点一组），避免把奖励数值当成伤害扣除
scoreboard players operation #sunward.dconsume temp = #sunward.dq temp
scoreboard players operation #sunward.dconsume temp *= sunward.c.10 board
scoreboard players operation sunward.atk.devacc board -= #sunward.dconsume temp

# 受击表现（低音量）
execute at @s run particle minecraft:crit ~ ~1.2 ~ 0.3 0.3 0.3 0.02 8 normal
execute at @s run particle minecraft:damage_indicator ~ ~1.2 ~ 0.25 0.25 0.25 0.02 3 normal
execute at @s run particle minecraft:explosion ~ ~1.2 ~ 0.1 0.1 0.1 0.02 2 normal
execute at @s run playsound entity.generic.hurt player @a[team=sunward] ~ ~ ~ 0.3 0.8 0
execute if score #sunward.d.hp temp matches 1.. run return run function minecraft:sunward/tower/refresh_text
function minecraft:sunward/tower/destroy_impl