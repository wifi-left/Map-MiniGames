## 执行者 = 被丢弃的宝石物品实体（@s，位置=掉落点）
execute unless data entity @s Thrower run kill @s
execute unless data entity @s Thrower run return 0
execute store result score UUID.target.0 temp run data get entity @s Thrower[0]
execute store result score UUID.target.1 temp run data get entity @s Thrower[1]
execute store result score UUID.target.2 temp run data get entity @s Thrower[2]
execute store result score UUID.target.3 temp run data get entity @s Thrower[3]

## 找到丢弃者（仍处于持宝状态）
tag @a[team=gemheist.red] remove gemheist.clicker
tag @a[team=gemheist.blue] remove gemheist.clicker
tag @a[team=gemheist.yellow] remove gemheist.clicker
tag @a[team=gemheist.green] remove gemheist.clicker
execute as @a[team=gemheist.red,tag=gemheist.carry,gamemode=adventure] run function minecraft:gemheist/interact/match_uuid
execute as @a[team=gemheist.blue,tag=gemheist.carry,gamemode=adventure] run function minecraft:gemheist/interact/match_uuid
execute as @a[team=gemheist.yellow,tag=gemheist.carry,gamemode=adventure] run function minecraft:gemheist/interact/match_uuid
execute as @a[team=gemheist.green,tag=gemheist.carry,gamemode=adventure] run function minecraft:gemheist/interact/match_uuid

## 在掉落物位置直接生成地面宝石（交互+展示）
execute if entity @a[tag=gemheist.clicker] run summon minecraft:interaction ~ ~ ~ {width:1,height:1,Tags:["gemheist.gem","gemheist.gem.ground","gemheist.gem.new"],response:true}
execute if entity @a[tag=gemheist.clicker] run summon minecraft:item_display ~ ~0.5 ~ {Tags:["gemheist.gem","gemheist.gem.ground","gemheist.gem.new"],item:{id:"minecraft:diamond",count:1},item_display:"fixed",billboard:"vertical",Glowing:1b,brightness:{sky:15,block:15}}

## 赃物保留来源槽位编号与标记
execute if entity @a[tag=gemheist.clicker,tag=gemheist.carry.stolen] run tag @e[tag=gemheist.gem.new] add gemheist.gem.stolen
execute if entity @a[tag=gemheist.clicker,tag=gemheist.carry.stolen] run scoreboard players operation @e[type=interaction,tag=gemheist.gem.new,limit=1] gemheist.code = @a[tag=gemheist.clicker,limit=1] gemheist.code
execute if entity @a[tag=gemheist.clicker] run scoreboard players set @e[type=interaction,tag=gemheist.gem.new,limit=1] board 0
execute if entity @a[tag=gemheist.clicker] run tag @e[tag=gemheist.gem.new] remove gemheist.gem.new

## 丢弃赃物时先移除玩家名下的追踪 marker（地面宝石已记录来源槽位）
execute as @a[tag=gemheist.clicker,tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/stolen_untrack

## 清除丢弃者携带状态并删除丢弃出的宝石物品
execute if entity @a[tag=gemheist.clicker] run tag @a[tag=gemheist.clicker] remove gemheist.carry
execute if entity @a[tag=gemheist.clicker] run tag @a[tag=gemheist.clicker] remove gemheist.carry.stolen
execute if entity @a[tag=gemheist.clicker] run scoreboard players reset @a[tag=gemheist.clicker] gemheist.code
tag @a[tag=gemheist.clicker] remove gemheist.clicker
kill @s
