## 商贾传奇：事件飘字上浮与寿命管理
scoreboard players add @s merchant.fx.age 1
execute at @s run tp @s ~ ~0.04 ~
execute if score @s merchant.fx.age matches 20.. run function minecraft:merchant/animation/fx_die
