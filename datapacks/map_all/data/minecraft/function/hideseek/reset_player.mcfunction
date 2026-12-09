##
## 躲猫猫：重置单个玩家的本局计分与状态 tag（以玩家为 @s 执行）
##
scoreboard players set @s hide.cp 0
scoreboard players set @s hide.surv 0
scoreboard players set @s hide.survtime 0
scoreboard players set @s hide.down 0
scoreboard players set @s hide.rescue 0
scoreboard players set @s hide.sup -1
scoreboard players set @s hide.taunt 0
scoreboard players set @s hide.tauntwin 0
scoreboard players set @s hide.breath 0
scoreboard players set @s hide.smoke 0
scoreboard players set @s hide.once 0
scoreboard players set @s hide.cd.disguise 0
scoreboard players set @s hide.cd.decoy 0
scoreboard players set @s hide.cd.fly 0
scoreboard players set @s hide.cd.gun 0
scoreboard players set @s hide.award 0
clear @s carved_pumpkin[custom_data~{hide_down:1}]
tag @s remove hide.selfrevive
tag @s remove hide.flying
tag @s remove hide.cosplay
tag @s remove hide.completer
tag @s remove hide.seel
tag @s remove hide.converted
tag @s remove hide.rank.cand
tag @s remove hide.rank.top
tag @s remove hide.rank.viewer
tag @s remove hide.rank.team.ani
tag @s remove hide.rank.team.hun