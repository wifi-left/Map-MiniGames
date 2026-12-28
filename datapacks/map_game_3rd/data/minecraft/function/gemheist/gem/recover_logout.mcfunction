## 执行者 = 携带赃物的玩家；join/调试直接回收路径（正常离场/掉线由赃物追踪 marker 在 tick 回收）
execute unless entity @s[tag=gemheist.carry.stolen] run return 0
execute unless score @s gemheist.code matches 0..35 run return 0
## join/调试走直接回收路径时同步移除追踪 marker
function minecraft:gemheist/gem/stolen_untrack
function minecraft:gemheist/lib/load_self_code
execute if data storage gemheist:temp current run function minecraft:gemheist/vault/return_stolen with storage gemheist:temp current
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
scoreboard players reset @s gemheist.code
item replace entity @s weapon.offhand with air
