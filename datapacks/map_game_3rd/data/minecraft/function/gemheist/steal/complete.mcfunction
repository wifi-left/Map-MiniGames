## 宏（当前 storage = 目标槽位，执行者 = 偷取者）：销毁原槽位实体，给予偷取者携带状态
$kill @e[type=item_display,tag=gemheist.slot.$(code)]
$kill @e[type=interaction,tag=gemheist.slot.$(code)]
$scoreboard players set @s gemheist.code $(code)
tag @s remove gemheist.channel
scoreboard players reset @s gemheist.t
tag @s add gemheist.carry
tag @s add gemheist.carry.stolen
tellraw @s [{"text":"§a已拿到宝石！","color":"green"}]
tellraw @a[team=gemheist.red] ["§e",{"selector":"@s"}," §e成功偷取了一颗宝石！"]
tellraw @a[team=gemheist.blue] ["§e",{"selector":"@s"}," §e成功偷取了一颗宝石！"]
tellraw @a[team=gemheist.yellow] ["§e",{"selector":"@s"}," §e成功偷取了一颗宝石！"]
tellraw @a[team=gemheist.green] ["§e",{"selector":"@s"}," §e成功偷取了一颗宝石！"]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
$tellraw @a[team=gemheist.$(team)] ["§c",{"selector":"@s"}," §c偷走了我方 1 颗宝石！"]
$execute as @a[team=gemheist.$(team)] at @s run playsound minecraft:entity.item.break player @s ~ ~ ~ 1 0.8 1
## 记录赃物追踪 marker，持有者离场/掉线时由对局 tick 自动归还
function minecraft:gemheist/gem/stolen_track
