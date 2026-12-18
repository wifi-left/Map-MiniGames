##
## 节奏回响：达到最大序列长度时检查完成玩家，通关并立即结算
##
scoreboard players set rhythm.fin_count board 0
execute as @a[team=rhythm,tag=rhythm.alive] if score @s rhythm.progress >= rhythm.len board run function minecraft:rhythm/round/finish_player
execute if score rhythm.fin_count board matches 1.. run function minecraft:rhythm/over/over
