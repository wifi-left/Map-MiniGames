## 商贾传奇：计算存活玩家（排除全局旁观者）中的最高金币
scoreboard players add @a[tag=merchant.alive,tag=!GLOBAL.SPEC] merchant.coin 0
scoreboard players set merchant.win.best board -999999
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC] run scoreboard players operation merchant.win.best board > @s merchant.coin
