##
## 盲盒拍卖会：实时刷新展示台（当前价 / 最高出价者 / 倒计时）
##
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.price,limit=1] text set value [{"text":"当前价：","color":"gold"},{"score":{"name":"auction.price","objective":"board"},"color":"yellow"},{"text":" 金币","color":"gold"}]

execute if entity @a[team=auction,tag=auction.high] run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.high,limit=1] text set value [{"text":"最高出价者：","color":"gold"},{"selector":"@a[team=auction,tag=auction.high,limit=1]","color":"yellow"}]
execute unless entity @a[team=auction,tag=auction.high] run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.high,limit=1] text set value [{"text":"最高出价者：","color":"dark_gray"},{"text":"暂无","color":"gray"}]

execute if score auction.state state matches 2 run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.turn,limit=1] text set value [{"text":"准备中：","color":"yellow"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"yellow"}]
execute if score auction.state state matches 2 run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"准备中：","color":"yellow"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":" 秒后开始拍卖","color":"yellow"}]
execute if score auction.state state matches 3 run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.turn,limit=1] text set value [{"text":"无人加价倒计时：","color":"yellow"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":" 秒","color":"yellow"}]
execute if score auction.state state matches 4 if score auction.revealed board matches 0 run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.turn,limit=1] text set value [{"text":"等待开箱……","color":"yellow"}]
execute if score auction.state state matches 4 if score auction.revealed board matches 1 run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.turn,limit=1] text set value [{"text":"揭晓中……","color":"yellow"}]
execute if score auction.state state matches 100 run execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.turn,limit=1] text set value [{"text":"拍卖会已结束","color":"gray"}]
