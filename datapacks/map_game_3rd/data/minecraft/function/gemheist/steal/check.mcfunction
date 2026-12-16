## 宏：校验目标槽位仍存在且距玩家 ≤3 格，否则打断
$execute unless entity @e[type=interaction,tag=gemheist.slot.$(code)] run return run function minecraft:gemheist/steal/interrupt_noslot
$execute unless entity @e[type=interaction,tag=gemheist.slot.$(code),distance=..3] run return run function minecraft:gemheist/steal/interrupt_far
scoreboard players add @s gemheist.t 1
title @s actionbar ["§e偷取中... ",{"score":{"name":"@s","objective":"gemheist.t"}},"§7/40"]
execute if score @s gemheist.t matches 40.. run return run function minecraft:gemheist/steal/complete with storage gemheist:temp current
