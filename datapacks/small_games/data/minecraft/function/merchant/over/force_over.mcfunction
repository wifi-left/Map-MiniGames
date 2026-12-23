## 商贾传奇：完成两轮后的强制结算（最高金币者获胜，并列全部）
function minecraft:merchant/over/highest_coin
tag @a remove merchant.win
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC] if score @s merchant.coin = merchant.win.best board run tag @s add merchant.win
execute if entity @a[tag=merchant.win,tag=!GLOBAL.SPEC] run function minecraft:merchant/over/score
execute unless entity @a[tag=merchant.win,tag=!GLOBAL.SPEC] run function minecraft:merchant/over/all
