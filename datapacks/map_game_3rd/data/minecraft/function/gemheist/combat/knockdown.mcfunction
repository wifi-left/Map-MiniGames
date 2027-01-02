## 执行者 = 被击倒玩家（@s）
## 读条被击倒打断：通知被偷队
execute if entity @s[tag=gemheist.channel] run function minecraft:gemheist/steal/interrupt_knockdown_pre

## 掉落携带的宝石（先移除赃物追踪 marker，地面宝石由自身记录来源槽位）
execute if entity @s[tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/stolen_untrack
execute if entity @s[tag=gemheist.carry] run function minecraft:gemheist/gem/drop_token

## 击杀提示（击杀者与全场）
execute if entity @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1] run tellraw @a[team=gemheist.red] ["§c",{"selector":"@a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1]"}," §c击倒了 ",{"selector":"@s"},"§c！"]
execute if entity @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1] run tellraw @a[team=gemheist.blue] ["§c",{"selector":"@a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1]"}," §c击倒了 ",{"selector":"@s"},"§c！"]
execute if entity @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1] run tellraw @a[team=gemheist.yellow] ["§c",{"selector":"@a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1]"}," §c击倒了 ",{"selector":"@s"},"§c！"]
execute if entity @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1] run tellraw @a[team=gemheist.green] ["§c",{"selector":"@a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1]"}," §c击倒了 ",{"selector":"@s"},"§c！"]
execute as @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1] run tellraw @s ["§a成功击倒一名敌人！"]
execute as @a[tag=gemheist.hit.atk,distance=..4.5,sort=nearest,limit=1] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1

## 清理状态，进入 3 秒重生倒计时
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.protect
tag @s remove gemheist.hit.vic
scoreboard players reset @s gemheist.code
scoreboard players set @s gemheist.t 60
tag @s add gemheist.dead
gamemode spectator @s
clear @s
effect clear @s
title @s title {text:"你被击倒了",color:"red",bold:true}
title @s subtitle {text:"3 秒后在基地重生",color:"yellow"}
execute at @s run playsound minecraft:entity.player.hurt player @s ~ ~ ~ 1 1 1
