##
## 宝石大劫案：重置本局状态与实体（静态场地，不 clone 方块）
##
schedule clear minecraft:gemheist/try_reset
## 每局开局兜底刷新一次共享配置（防止 reload 未执行到 setup）
function minecraft:gemheist/setup

## 清理本模块实体与掉落物
execute in minecraft:overworld run kill @e[tag=gemheist.gem]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]
execute in minecraft:overworld run kill @e[type=marker,tag=gemheist.stolen.track]

## 清理本模块队伍玩家的标签、属性与计分（team=wait 与 4 个 play 队伍，不含 play.total 等外部队伍）
execute as @a[team=gemheist.wait] run function minecraft:gemheist/cleanup/one
execute as @a[team=gemheist.red] run function minecraft:gemheist/cleanup/one
execute as @a[team=gemheist.blue] run function minecraft:gemheist/cleanup/one
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/cleanup/one
execute as @a[team=gemheist.green] run function minecraft:gemheist/cleanup/one

## 清理等待区玩家副手的宝石/物品
item replace entity @a[team=gemheist.wait] weapon.offhand with air
item replace entity @a[team=gemheist.red] weapon.offhand with air
item replace entity @a[team=gemheist.blue] weapon.offhand with air
item replace entity @a[team=gemheist.yellow] weapon.offhand with air
item replace entity @a[team=gemheist.green] weapon.offhand with air

## 重置共享数据
scoreboard players set gemheist.time board 0
scoreboard players set gemheist.spawn.t board 0
scoreboard players set gemheist.wait.count board 0
scoreboard players set gemheist.player_count board 0
scoreboard players set gemheist.teams board 0
scoreboard players set gemheist.active board 0
scoreboard players set gemheist.max board 0
scoreboard players set gemheist.tmp board 0
scoreboard players set gemheist.count.red board 0
scoreboard players set gemheist.count.blue board 0
scoreboard players set gemheist.count.yellow board 0
scoreboard players set gemheist.count.green board 0
scoreboard players set gemheist.enabled.red board 0
scoreboard players set gemheist.enabled.blue board 0
scoreboard players set gemheist.enabled.yellow board 0
scoreboard players set gemheist.enabled.green board 0
scoreboard players set gemheist.win.count board 0
scoreboard players set gemheist.win.red board 0
scoreboard players set gemheist.win.blue board 0
scoreboard players set gemheist.win.yellow board 0
scoreboard players set gemheist.win.green board 0

function minecraft:gemheist/resetover
