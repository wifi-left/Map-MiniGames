##
## 阳光守卫战：僵尸承受伤害（执行者 = 僵尸 @s 在僵尸位置；#sunward.dmg temp 为伤害值）
## 装甲僵尸减伤 30%；易伤僵尸按 zvuln% 增加伤害；护盾先吸收伤害；伤害转化防守方阳光；生命归零触发死亡逻辑
##
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute store result score #sunward.d.zvuln temp run data get entity @s data.sunward.zvuln
execute store result score #sunward.d.zshield temp run data get entity @s data.sunward.zshield
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
scoreboard players operation #sunward.dmg2 temp = #sunward.dmg temp
execute if score #sunward.d.ztype temp matches 3 run scoreboard players operation #sunward.dmg2 temp *= sunward.c.7 board
execute if score #sunward.d.ztype temp matches 3 run scoreboard players add #sunward.dmg2 temp 9
execute if score #sunward.d.ztype temp matches 3 run scoreboard players operation #sunward.dmg2 temp /= sunward.c.10 board
# 易伤：受到伤害提高 zvuln%
execute if score #sunward.d.zvuln temp matches 1.. run scoreboard players operation #sunward.vulnmod temp = #sunward.d.zvuln temp
execute if score #sunward.d.zvuln temp matches 1.. run scoreboard players add #sunward.vulnmod temp 100
execute if score #sunward.d.zvuln temp matches 1.. run scoreboard players operation #sunward.dmg2 temp *= #sunward.vulnmod temp
execute if score #sunward.d.zvuln temp matches 1.. run scoreboard players operation #sunward.dmg2 temp /= sunward.c.100 board
# 护盾优先吸收
scoreboard players operation #sunward.absorb temp = #sunward.d.zshield temp
execute if score #sunward.absorb temp > #sunward.dmg2 temp run scoreboard players operation #sunward.absorb temp = #sunward.dmg2 temp
scoreboard players operation #sunward.d.zshield temp -= #sunward.absorb temp
execute if score #sunward.absorb temp matches 1.. run execute store result entity @s data.sunward.zshield int 1 run scoreboard players get #sunward.d.zshield temp
execute if score #sunward.absorb temp matches 1.. run scoreboard players operation #sunward.dmg2 temp -= #sunward.absorb temp
execute if score #sunward.absorb temp matches 1.. at @s run particle minecraft:end_rod ~ ~1 ~ 0.2 0.2 0.2 0.02 4 normal
# 防守方伤害转化阳光：计入护盾吸收 + 实际扣除的怪物生命（不含溢出），每累计 5 点 +1 阳光
scoreboard players operation #sunward.zdeal temp = #sunward.dmg2 temp
execute if score #sunward.zdeal temp > #sunward.d.hp temp run scoreboard players operation #sunward.zdeal temp = #sunward.d.hp temp
execute if score #sunward.zdeal temp matches ..0 run scoreboard players set #sunward.zdeal temp 0
scoreboard players operation #sunward.zconvert temp = #sunward.absorb temp
scoreboard players operation #sunward.zconvert temp += #sunward.zdeal temp
scoreboard players operation sunward.def.acc board += #sunward.zconvert temp
scoreboard players operation #sunward.dq temp = sunward.def.acc board
scoreboard players operation #sunward.dq temp /= sunward.c.5 board
execute if score #sunward.dq temp matches 1.. run scoreboard players operation #sunward.sunreward temp = #sunward.dq temp
execute if score #sunward.dq temp matches 1.. run function minecraft:sunward/reward/sun
scoreboard players operation #sunward.dconsume temp = #sunward.dq temp
scoreboard players operation #sunward.dconsume temp *= sunward.c.5 board
scoreboard players operation sunward.def.acc board -= #sunward.dconsume temp

scoreboard players operation #sunward.d.hp temp -= #sunward.dmg2 temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.hp temp
execute if score #sunward.dmg2 temp matches 1.. at @s run particle minecraft:crit ~ ~0.5 ~ 0.3 0.3 0.3 0.02 6 normal
execute if score #sunward.dmg2 temp matches 1.. at @s run particle minecraft:damage_indicator ~ ~0.8 ~ 0.25 0.25 0.25 0.02 3 normal
execute if score #sunward.d.hp temp matches 1.. at @s run playsound entity.generic.hurt player @a[team=sunward] ~ ~ ~ 0.25 1.2 0
execute if score #sunward.d.hp temp matches 1.. run return run function minecraft:sunward/zombie/refresh_name
execute run function minecraft:sunward/zombie/death
