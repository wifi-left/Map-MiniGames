##
## 节奏回响：本轮结束，广播结果并进入状态 6 展示
##
execute unless score rhythm.state state matches 5 run return 0

# 广播本轮结果（本轮长度、通过者、本轮新淘汰者）
title @a[team=rhythm] clear
title @a[team=rhythm] title [{"text":"第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮结束","color":"gold"}]
title @a[team=rhythm] subtitle [{"text":"序列长度 ","color":"yellow"},{"score":{"name":"rhythm.len","objective":"board"},"color":"yellow"},{"text":" 音","color":"yellow"}]
tellraw @a[team=rhythm] ["\n§6§l[节奏回响]§r §e第 ",{"score":{"name":"rhythm.round_no","objective":"board"}},{"text":" 轮结束（序列长度 "},{"score":{"name":"rhythm.len","objective":"board"}},{"text":" 音）"}]
execute if entity @a[team=rhythm,tag=rhythm.alive,tag=rhythm.passed] run tellraw @a[team=rhythm] ["§a通过：",{"selector":"@a[team=rhythm,tag=rhythm.alive,tag=rhythm.passed]"}]
execute if entity @a[team=rhythm,tag=rhythm.failed] run tellraw @a[team=rhythm] ["§c本轮淘汰：",{"selector":"@a[team=rhythm,tag=rhythm.failed]"}]

# 仍有存活（已通过本轮）则继续下一轮，否则整场结算
scoreboard players set rhythm.next board 0
execute if entity @a[team=rhythm,tag=rhythm.alive] run scoreboard players set rhythm.next board 1
scoreboard players set rhythm.state state 6
scoreboard players operation rhythm.phase board = rhythm.cfg.result_hold board
