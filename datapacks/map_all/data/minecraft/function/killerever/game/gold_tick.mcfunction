##
## 密室杀手：金锭刷新间隔（按存活人数动态，0.25s 粒度）
## 12–16 人约 2s/个；更少最多 4s/个；32 人起 1s/个
##
scoreboard players add killer.gold tick 1
# 默认 12–16 人：2 秒
scoreboard players set #gold.interval tick 8
execute if score play.killer.player tick matches ..4 run scoreboard players set #gold.interval tick 16
execute if score play.killer.player tick matches 5 run scoreboard players set #gold.interval tick 15
execute if score play.killer.player tick matches 6 run scoreboard players set #gold.interval tick 14
execute if score play.killer.player tick matches 7 run scoreboard players set #gold.interval tick 13
execute if score play.killer.player tick matches 8 run scoreboard players set #gold.interval tick 12
execute if score play.killer.player tick matches 9 run scoreboard players set #gold.interval tick 11
execute if score play.killer.player tick matches 10 run scoreboard players set #gold.interval tick 10
execute if score play.killer.player tick matches 11 run scoreboard players set #gold.interval tick 9
execute if score play.killer.player tick matches 17..21 run scoreboard players set #gold.interval tick 7
execute if score play.killer.player tick matches 22..26 run scoreboard players set #gold.interval tick 6
execute if score play.killer.player tick matches 27..31 run scoreboard players set #gold.interval tick 5
execute if score play.killer.player tick matches 32.. run scoreboard players set #gold.interval tick 4
execute if score killer.gold tick >= #gold.interval tick run function minecraft:killerever/game/gold_spawn
