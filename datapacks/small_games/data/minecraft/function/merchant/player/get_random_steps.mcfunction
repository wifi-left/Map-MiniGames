## 商贾传奇：展示已确定的步数并进入走步阶段
# merchant.jump.step 已在选择骰子时确定，保证与骰子动画最终显示一致
tellraw @s ["§6你可以走[",{score:{objective:"board",name:"merchant.jump.step"},color:aqua},"§6]步。"]
title @s title ["§6你抽到了[",{score:{objective:"board",name:"merchant.jump.step"},color:aqua},"§6]"]
title @s subtitle ["§f你可以走[",{score:{objective:"board",name:"merchant.jump.step"},color:aqua},"§f]步。"]
title @a[tag=play.total] actionbar [{bold:true,color:gold,text:"最终点数 "},{text:"[",color:gold,bold:true},{score:{name:"merchant.jump.step",objective:"board"},color:green,bold:true},{text:"]",color:gold,bold:true}]
tellraw @a[tag=play.total] [{selector:"@s"},"§6抽到了[",{score:{objective:"board",name:"merchant.jump.step"},color:aqua},"§6]步。"]
tellraw @s ["§e提示：§a使用空格键进行移动。"]
playsound minecraft:ui.button.click player @s ~ ~ ~ 1 1.2 1
scoreboard players set merchant.state state 4
scoreboard players set merchant.time board 31
