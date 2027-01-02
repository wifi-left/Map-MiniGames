## 执行者 = 中央宝石交互实体（@s）
execute unless data entity @s interaction.player run return 0
function minecraft:gemheist/interact/parse_clicker
execute unless entity @a[tag=gemheist.clicker] run return 0

execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.red,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..4] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.blue,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..4] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.yellow,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..4] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.green,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.dead,distance=..4] run tag @a[tag=gemheist.clicker] add gemheist.pick.ok

tag @a[tag=gemheist.clicker] remove gemheist.clicker
execute unless entity @a[tag=gemheist.pick.ok] run return 0

## 玩家进入持宝状态
tag @a[tag=gemheist.pick.ok] add gemheist.carry
tag @a[tag=gemheist.pick.ok] remove gemheist.carry.stolen
tag @a[tag=gemheist.pick.ok] remove gemheist.channel
scoreboard players reset @a[tag=gemheist.pick.ok] gemheist.code
item replace entity @a[tag=gemheist.pick.ok] weapon.offhand with minecraft:diamond[item_name="宝石",custom_data={gemheist_gem:1},attribute_modifiers=[{id:"gemheist.carry",type:"attack_damage",amount:-10.0d,operation:"add_value",slot:"offhand"}]] 1
tellraw @a[tag=gemheist.pick.ok] ["§a已拾取宝石！"]
tellraw @a[team=gemheist.red] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e抢到了中央宝石！"]
tellraw @a[team=gemheist.blue] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e抢到了中央宝石！"]
tellraw @a[team=gemheist.yellow] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e抢到了中央宝石！"]
tellraw @a[team=gemheist.green] ["§e",{"selector":"@a[tag=gemheist.pick.ok,limit=1]"}," §e抢到了中央宝石！"]
execute if entity @a[tag=gemheist.pick.ok] at @s run playsound minecraft:entity.item.pickup player @a[tag=gemheist.pick.ok] ~ ~ ~ 1 1.2 1

## 清除中央宝石实体（展示+交互）
kill @e[type=item_display,tag=gemheist.gem.center,distance=..1,limit=1,sort=nearest]
scoreboard players reset @s board
scoreboard players reset @s gemheist.code
tag @a[tag=gemheist.pick.ok] remove gemheist.pick.ok
kill @s
