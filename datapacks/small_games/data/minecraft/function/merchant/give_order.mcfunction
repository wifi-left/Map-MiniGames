scoreboard players add merchant.order order 1
tag @r[tag=merchant.player,team=play.total,gamemode=adventure,tag=!GLOBAL.SPEC,scores={order=-1}] add merchant.pick
scoreboard players operation @a[tag=merchant.pick] order = merchant.order order
tag @a[tag=merchant.pick] remove merchant.pick
