## 商贾传奇：旁观玩家（或全局旁观者）断线重连
gamemode spectator @s
execute in lobby at @s run function minecraft:merchant/player/restore_pos
tellraw @s ["§7你已重新连接到游戏（旁观）。"]
return 1
