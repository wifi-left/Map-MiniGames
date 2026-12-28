##
## 阳光守卫战：按装置等级计算效果数值（执行者 = 装置 marker @s，位置 = 装置）
## 输入 #sunward.base temp（基础值）→ 输出 #sunward.dmg temp
## Lv1=基础；Lv2=ceil(基础×1.5)；Lv3=基础×2
## 附近 8 格有增幅塔（dtype=14）时按其等级提高伤害/效果：每级 +15%
##
execute store result score #sunward.d.lvl temp run data get entity @s data.sunward.lvl
execute store result score #sunward.d.dtype temp run data get entity @s data.sunward.dtype
scoreboard players operation #sunward.dmg temp = #sunward.base temp
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.dmg temp *= sunward.c.3 board
execute if score #sunward.d.lvl temp matches 2 run scoreboard players add #sunward.dmg temp 1
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.dmg temp /= sunward.c.2 board
execute if score #sunward.d.lvl temp matches 3 run scoreboard players operation #sunward.dmg temp *= sunward.c.2 board

# 增幅塔光环：最近一座 8 格内增幅塔，每级 +15%（最多一座生效）
scoreboard players set #sunward.amp temp 0
execute unless score #sunward.d.dtype temp matches 14 at @s as @e[tag=sunward.device,nbt={data:{sunward:{dtype:14}}},distance=..8,sort=nearest,limit=1] store result score #sunward.amp temp run data get entity @s data.sunward.lvl
execute if score #sunward.amp temp matches 1.. run scoreboard players operation #sunward.amp temp *= sunward.dcfg.dmg.14 board
execute if score #sunward.amp temp matches 1.. run scoreboard players add #sunward.amp temp 100
execute if score #sunward.amp temp matches 101.. run scoreboard players operation #sunward.dmg temp *= #sunward.amp temp
execute if score #sunward.amp temp matches 101.. run scoreboard players operation #sunward.dmg temp /= sunward.c.100 board
