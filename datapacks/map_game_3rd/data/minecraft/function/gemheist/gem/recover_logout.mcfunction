## 执行者 = 携带赃物离开/掉线的玩家；把赃物退回被偷方原槽位（占用则任意空槽）
execute unless entity @s[tag=gemheist.carry.stolen] run return 0
execute unless score @s gemheist.code matches 0..35 run return 0
function minecraft:gemheist/lib/load_self_code
execute if data storage gemheist:temp current run function minecraft:gemheist/vault/return_stolen with storage gemheist:temp current
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
scoreboard players reset @s gemheist.code
item replace entity @s weapon.offhand with air
