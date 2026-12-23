## 商贾传奇：摇动阶段（40 tick）每 tick 推进
# 到达刷新时刻：更换随机点数并重排下一次刷新间隔（1→2→4→6→8 tick 递增）
execute if score merchant.roll.time board >= merchant.roll.next board run function minecraft:merchant/animation/dice_refresh
# actionbar 每 tick 更新，利用奇偶刻切换颜色形成脉冲强调
scoreboard players operation merchant.roll.rot board = merchant.roll.time board
scoreboard players operation merchant.roll.rot board %= merchant.roll.m2 board
execute if score merchant.roll.rot board matches 0 run title @a[tag=play.total] actionbar [{text:"摇骰中 ",color:gray},{text:"[",color:gold,bold:true},{score:{name:"merchant.roll.show",objective:"board"},color:yellow,bold:true},{text:"]",color:gold,bold:true}]
execute if score merchant.roll.rot board matches 1 run title @a[tag=play.total] actionbar [{text:"摇骰中 ",color:gray},{text:"[",color:aqua,bold:true},{score:{name:"merchant.roll.show",objective:"board"},color:white,bold:true},{text:"]",color:aqua,bold:true}]
