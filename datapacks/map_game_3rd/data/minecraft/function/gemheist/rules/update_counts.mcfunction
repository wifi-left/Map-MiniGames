## 统计中央当前宝石数与各队仓库当前宝石数（以 interaction 实体为准）
scoreboard players set gemheist.center.count board 0
execute as @e[type=interaction,tag=gemheist.gem.center] run scoreboard players add gemheist.center.count board 1
scoreboard players set gemheist.count.red board 0
execute as @e[type=interaction,tag=gemheist.vault.red] run scoreboard players add gemheist.count.red board 1
scoreboard players set gemheist.count.blue board 0
execute as @e[type=interaction,tag=gemheist.vault.blue] run scoreboard players add gemheist.count.blue board 1
scoreboard players set gemheist.count.yellow board 0
execute as @e[type=interaction,tag=gemheist.vault.yellow] run scoreboard players add gemheist.count.yellow board 1
scoreboard players set gemheist.count.green board 0
execute as @e[type=interaction,tag=gemheist.vault.green] run scoreboard players add gemheist.count.green board 1
