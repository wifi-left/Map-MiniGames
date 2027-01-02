##
## 盲盒拍卖会：成交播报（开箱前）
##
tellraw @a[team=auction] [{"text":"\n\n","color":"white"},{"nbt":"host_prefix","storage":"auction:config","interpret":true},{"text":"成交！","color":"green","bold":true},{"text":"\n","color":"white"},{"selector":"@a[team=auction,tag=auction.high,limit=1]","color":"yellow"},{"text":" 以 ","color":"white"},{"score":{"name":"auction.price","objective":"board"},"color":"gold"},{"text":" 金币拍下本轮盲盒！\n","color":"white"},{"text":"稍等片刻，马上开箱……\n\n","color":"gray"}]
execute in minecraft:overworld run playsound minecraft:entity.player.levelup player @a[team=auction] -452 -59 389 1 1.4 1
