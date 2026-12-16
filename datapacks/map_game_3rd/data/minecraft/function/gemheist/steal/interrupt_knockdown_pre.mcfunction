## 执行者 = 被击倒且正在偷取的玩家
function minecraft:gemheist/lib/load_self_code
execute if data storage gemheist:temp current run function minecraft:gemheist/steal/interrupt_knockdown with storage gemheist:temp current
tag @s remove gemheist.channel
scoreboard players reset @s gemheist.code
