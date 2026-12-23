## 商贾传奇：定格阶段（41..50 tick）持续显示最终点数
scoreboard players operation merchant.roll.rot board = merchant.roll.time board
scoreboard players operation merchant.roll.rot board %= merchant.roll.m2 board
execute if score merchant.roll.rot board matches 0 run title @a[tag=play.total] actionbar [{text:"最终点数 ",color:gold,bold:true},{text:"[",color:gold,bold:true},{score:{name:"merchant.jump.step",objective:"board"},color:yellow,bold:true},{text:"]",color:gold,bold:true}]
execute if score merchant.roll.rot board matches 1 run title @a[tag=play.total] actionbar [{text:"最终点数 ",color:gold,bold:true},{text:"[",color:gold,bold:true},{score:{name:"merchant.jump.step",objective:"board"},color:green,bold:true},{text:"]",color:gold,bold:true}]
