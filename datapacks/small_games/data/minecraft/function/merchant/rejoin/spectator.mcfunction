## 商贾传奇：旁观玩家（或全局旁观者）断线重连
gamemode spectator @s
execute in lobby run tp @s 60 50 -65 0 90
tellraw @s ["\u00a77你已重新连接到游戏（旁观）。"]
