## 以正在读条的玩家执行：直接完成当前偷取
execute unless entity @s[tag=gemheist.channel] run return 0
function minecraft:gemheist/lib/load_self_code
execute if data storage gemheist:temp current run function minecraft:gemheist/steal/complete with storage gemheist:temp current
