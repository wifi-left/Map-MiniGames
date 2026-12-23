## 商贾传奇：达标获胜（只标记当前最高金币者，并列全部）
execute if score merchant.win.best board < merchant.target board run return 0
tag @a remove merchant.win
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC] if score @s merchant.coin = merchant.win.best board run tag @s add merchant.win
execute if entity @a[tag=merchant.win,tag=!GLOBAL.SPEC] run return run function minecraft:merchant/over/score
return 0
