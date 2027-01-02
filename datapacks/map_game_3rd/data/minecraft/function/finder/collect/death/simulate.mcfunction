##
## 采蜜大作战：模拟死亡（掉蜂蜜、转旁观并在 3 秒后回起点满血复活）
## 执行者为被击倒的玩家
##
execute if entity @s[tag=finder.dead] run return 0

# 掉落全部携带蜂蜜到地面（任何人可捡）
function minecraft:finder/collect/death/drop_honey

# 转旁观进入复活倒计时（工具保留，仅掉落已携带蜂蜜）
effect clear @s
tag @s add finder.dead
scoreboard players set @s finder.respawn 60
gamemode spectator @s
title @s title {text:"你已倒下",color:red,bold:true}
title @s subtitle {text:"3 秒后在起点复活",color:yellow}
tellraw @a[team=finder,scores={finder.score=-2147483648..}] [{"selector":"@s"}," §c被击倒了，掉落了全部携带蜂蜜！"]
execute at @s run playsound minecraft:entity.player.hurt player @s ~ ~ ~ 1 1 1
