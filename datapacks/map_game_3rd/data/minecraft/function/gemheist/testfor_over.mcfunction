## 统计仍至少有一名在线玩家的队伍数（某队全员离线时保留其分数）
scoreboard players set gemheist.active board 0
execute if entity @a[team=gemheist.red] run scoreboard players add gemheist.active board 1
execute if entity @a[team=gemheist.blue] run scoreboard players add gemheist.active board 1
execute if entity @a[team=gemheist.yellow] run scoreboard players add gemheist.active board 1
execute if entity @a[team=gemheist.green] run scoreboard players add gemheist.active board 1

## 时间到或场上不足 2 队时按当前仓库数结算
execute if score gemheist.state state matches 3..99 if score gemheist.active board matches ..1 run function minecraft:gemheist/over/over
execute if score gemheist.state state matches 3..99 if score gemheist.time board matches ..0 run function minecraft:gemheist/over/over
