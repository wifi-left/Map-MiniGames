## 商贾传奇：超时自动走步
execute unless score merchant.state state matches 4 run return fail
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] at @s run function minecraft:merchant/jump
execute if score merchant.jump.step board matches 1.. run return run function minecraft:merchant/player/auto_jump
