##
## 阳光守卫战：升级装置逻辑（执行者 = 装置 marker @s，位置在装置处）
## 最高 Lv3；Lv2 费用 = 造价；Lv3 费用 = 造价×2
## 每升 1 级生命与效果 +50%（Lv2=ceil(基础×1.5)，Lv3=基础×2），施法间隔 Lv2 ×3/4、Lv3 ×1/2，升级后回满生命
##
execute store result score #sunward.d.lvl temp run data get entity @s data.sunward.lvl
execute if score #sunward.d.lvl temp matches 3 run return run tellraw @a[team=sunward,tag=sunward.def] ["§c该装置已满级（Lv3）。"]

# 按装置类型取基础造价与基础生命
execute store result score #sunward.d.dtype temp run data get entity @s data.sunward.dtype
scoreboard players set #sunward.basecost temp 0
scoreboard players set #sunward.basehp temp 0
execute if score #sunward.d.dtype temp matches 1 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.1 board
execute if score #sunward.d.dtype temp matches 1 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.1 board
execute if score #sunward.d.dtype temp matches 2 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.2 board
execute if score #sunward.d.dtype temp matches 2 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.2 board
execute if score #sunward.d.dtype temp matches 3 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.3 board
execute if score #sunward.d.dtype temp matches 3 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.3 board
execute if score #sunward.d.dtype temp matches 4 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.4 board
execute if score #sunward.d.dtype temp matches 4 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.4 board
execute if score #sunward.d.dtype temp matches 5 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.5 board
execute if score #sunward.d.dtype temp matches 5 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.5 board
execute if score #sunward.d.dtype temp matches 6 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.6 board
execute if score #sunward.d.dtype temp matches 6 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.6 board
execute if score #sunward.d.dtype temp matches 7 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.7 board
execute if score #sunward.d.dtype temp matches 7 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.7 board
execute if score #sunward.d.dtype temp matches 8 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.8 board
execute if score #sunward.d.dtype temp matches 9 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.9 board
execute if score #sunward.d.dtype temp matches 10 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.10 board
execute if score #sunward.d.dtype temp matches 11 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.11 board
execute if score #sunward.d.dtype temp matches 12 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.12 board
execute if score #sunward.d.dtype temp matches 13 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.13 board
execute if score #sunward.d.dtype temp matches 14 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.14 board
execute if score #sunward.d.dtype temp matches 15 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.15 board
execute if score #sunward.d.dtype temp matches 16 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.16 board
execute if score #sunward.d.dtype temp matches 17 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.17 board
execute if score #sunward.d.dtype temp matches 18 run scoreboard players operation #sunward.basecost temp = sunward.dcfg.cost.18 board
execute if score #sunward.d.dtype temp matches 8 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.8 board
execute if score #sunward.d.dtype temp matches 9 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.9 board
execute if score #sunward.d.dtype temp matches 10 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.10 board
execute if score #sunward.d.dtype temp matches 11 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.11 board
execute if score #sunward.d.dtype temp matches 12 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.12 board
execute if score #sunward.d.dtype temp matches 13 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.13 board
execute if score #sunward.d.dtype temp matches 14 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.14 board
execute if score #sunward.d.dtype temp matches 15 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.15 board
execute if score #sunward.d.dtype temp matches 16 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.16 board
execute if score #sunward.d.dtype temp matches 17 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.17 board
execute if score #sunward.d.dtype temp matches 18 run scoreboard players operation #sunward.basehp temp = sunward.dcfg.hp.18 board

# 升级费用：Lv1→Lv2 = 造价；Lv2→Lv3 = 造价×2
scoreboard players operation #sunward.upcost temp = #sunward.basecost temp
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.upcost temp *= sunward.c.2 board

execute if score sunward.sun state < #sunward.upcost temp run return run tellraw @a[team=sunward,tag=sunward.def] ["§c阳光不足，无法升级装置。"]
scoreboard players operation sunward.sun state -= #sunward.upcost temp

# 提升等级
scoreboard players add #sunward.d.lvl temp 1
execute store result entity @s data.sunward.lvl int 1 run scoreboard players get #sunward.d.lvl temp

# 新最大生命：Lv2 = ceil(基础×1.5)，Lv3 = 基础×2
scoreboard players operation #sunward.newmax temp = #sunward.basehp temp
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.newmax temp *= sunward.c.3 board
execute if score #sunward.d.lvl temp matches 2 run scoreboard players add #sunward.newmax temp 1
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.newmax temp /= sunward.c.2 board
execute if score #sunward.d.lvl temp matches 3 run scoreboard players operation #sunward.newmax temp *= sunward.c.2 board
execute store result entity @s data.sunward.maxhp int 1 run scoreboard players get #sunward.newmax temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.newmax temp

# 外观缩放区分等级（名称/等级/生命由 text_display 同步刷新）
execute if score #sunward.d.lvl temp matches 1 run data modify entity @e[type=item_display,tag=sunward.device.disp,distance=..3,sort=nearest,limit=1] transformation.scale set value [1.35f,1.35f,1.35f]
execute if score #sunward.d.lvl temp matches 2 run data modify entity @e[type=item_display,tag=sunward.device.disp,distance=..3,sort=nearest,limit=1] transformation.scale set value [1.65f,1.65f,1.65f]
execute if score #sunward.d.lvl temp matches 3 run data modify entity @e[type=item_display,tag=sunward.device.disp,distance=..3,sort=nearest,limit=1] transformation.scale set value [1.95f,1.95f,1.95f]
function minecraft:sunward/tower/refresh_text
tellraw @a[team=sunward,tag=sunward.def] ["§a已升级一座装置！"]
execute at @s run playsound block.anvil.use player @a[team=sunward,tag=sunward.def] ~ ~ ~ 1 1.2 0
