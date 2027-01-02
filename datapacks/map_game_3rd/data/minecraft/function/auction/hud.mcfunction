##
## 盲盒拍卖会：Actionbar HUD（所有成员可见）
##
# 准备阶段
execute if score auction.state state matches 2 as @a[team=auction,gamemode=adventure] run title @s actionbar [{"text":"§e准备中 ","color":"yellow"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":"s §7| §6金币 ","color":"gray"},{"score":{"name":"@s","objective":"auction.gold"},"color":"yellow"}]
execute if score auction.state state matches 2 as @a[team=auction,gamemode=spectator] run title @s actionbar [{"text":"§e准备中 ","color":"yellow"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":"s §7| 观战中","color":"gray"}]

# 竞价阶段（上场，自由竞价）
execute if score auction.state state matches 3 as @a[team=auction,gamemode=adventure] run title @s actionbar [{"text":"§6当前价 ","color":"gold"},{"score":{"name":"auction.price","objective":"board"},"color":"yellow"},{"text":" §7| §e最高 ","color":"gray"},{"selector":"@a[team=auction,tag=auction.high,limit=1]","color":"gold"},{"text":" §7| §b倒计时 ","color":"gray"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":"s §7| §6金币 ","color":"gray"},{"score":{"name":"@s","objective":"auction.gold"},"color":"yellow"},{"text":" §6拍得 ","color":"gold"},{"score":{"name":"@s","objective":"auction.wins"},"color":"aqua"},{"text":" 件","color":"gray"}]
# 竞价阶段（旁观）
execute if score auction.state state matches 3 as @a[team=auction,gamemode=spectator] run title @s actionbar [{"text":"§7观战中 §6当前价 ","color":"gray"},{"score":{"name":"auction.price","objective":"board"},"color":"yellow"},{"text":" §7| §e最高 ","color":"gray"},{"selector":"@a[team=auction,tag=auction.high,limit=1]","color":"gold"},{"text":" §7| §b倒计时 ","color":"gray"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":"s","color":"gray"}]

# 揭晓阶段
execute if score auction.state state matches 4 as @a[team=auction,gamemode=adventure] run title @s actionbar [{"text":"§e本轮揭晓中…… §7| §6金币 ","color":"yellow"},{"score":{"name":"@s","objective":"auction.gold"},"color":"yellow"},{"text":" §6拍得 ","color":"gold"},{"score":{"name":"@s","objective":"auction.wins"},"color":"aqua"},{"text":" 件","color":"gray"}]
execute if score auction.state state matches 4 as @a[team=auction,gamemode=spectator] run title @s actionbar [{"text":"§e本轮揭晓中……","color":"yellow"}]
