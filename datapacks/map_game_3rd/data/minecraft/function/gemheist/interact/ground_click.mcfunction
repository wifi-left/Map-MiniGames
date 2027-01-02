## 执行者 = 地面掉落宝石交互实体（@s）
execute unless data entity @s interaction.player run return 0
function minecraft:gemheist/interact/parse_clicker
execute unless entity @a[tag=gemheist.clicker] run return 0

execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.red,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.blue,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.yellow,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.green,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok

tag @a[tag=gemheist.clicker] remove gemheist.clicker
execute unless entity @a[tag=gemheist.pick.ok] run return 0

## 赃物：把来源槽位编号带到玩家身上；普通宝石：清空来源
execute if entity @s[tag=gemheist.gem.stolen] run scoreboard players operation @a[tag=gemheist.pick.ok] gemheist.code = @s gemheist.code
execute if entity @s[tag=gemheist.gem.stolen] run tag @a[tag=gemheist.pick.ok] add gemheist.carry.stolen
execute unless entity @s[tag=gemheist.gem.stolen] run scoreboard players reset @a[tag=gemheist.pick.ok] gemheist.code
execute unless entity @s[tag=gemheist.gem.stolen] run tag @a[tag=gemheist.pick.ok] remove gemheist.carry.stolen

## 玩家进入持宝状态
tag @a[tag=gemheist.pick.ok] add gemheist.carry
item replace entity @a[tag=gemheist.pick.ok] weapon.offhand with minecraft:diamond[item_name="宝石",custom_data={gemheist_gem:1},attribute_modifiers=[{id:"gemheist.carry",type:"attack_damage",amount:-10.0d,operation:"add_value",slot:"offhand"}]] 1
## 赃物拾取：记录新的持有者追踪 marker
execute if entity @s[tag=gemheist.gem.stolen] as @a[tag=gemheist.pick.ok] run function minecraft:gemheist/gem/stolen_track
tellraw @a[tag=gemheist.pick.ok] ["§a已拾取宝石！"]
tellraw @a[team=gemheist.red] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e拾取了掉落的宝石！"]
tellraw @a[team=gemheist.blue] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e拾取了掉落的宝石！"]
tellraw @a[team=gemheist.yellow] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e拾取了掉落的宝石！"]
tellraw @a[team=gemheist.green] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e拾取了掉落的宝石！"]
execute if entity @a[tag=gemheist.pick.ok] at @s run playsound minecraft:entity.item.pickup player @a[tag=gemheist.pick.ok] ~ ~ ~ 1 1.2 1

## 清除地面宝石实体（展示+交互）
kill @e[type=item_display,tag=gemheist.gem.ground,distance=..1,limit=1,sort=nearest]
scoreboard players reset @s board
scoreboard players reset @s gemheist.code
tag @a[tag=gemheist.pick.ok] remove gemheist.pick.ok
kill @s
