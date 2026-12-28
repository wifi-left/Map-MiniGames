##
## 盲盒拍卖会：为执行者玩家建立档案 marker（执行者为玩家，在 overworld 上下文调用）
## 档案 marker 保存名字、编号与金币/拍得件数，供中途离场/掉线后仍参与最终排名
##
execute at @s run function minecraft:team/lib/probe_name
execute in minecraft:overworld run summon minecraft:marker -452 -44 376 {Tags:["auction.marker","auction.marker.new"],data:{name:"未知玩家"}}
execute in minecraft:overworld if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=auction.marker.new,limit=1] data.name set from storage minecraft:team_tmp probe.name
execute in minecraft:overworld run scoreboard players operation @e[tag=auction.marker.new,limit=1] auction.idx = @s auction.idx
execute in minecraft:overworld run scoreboard players operation @e[tag=auction.marker.new,limit=1] auction.gold = @s auction.gold
execute in minecraft:overworld run scoreboard players operation @e[tag=auction.marker.new,limit=1] auction.wins = @s auction.wins
execute in minecraft:overworld run scoreboard players set @e[tag=auction.marker.new,limit=1] auction.rank 0
execute in minecraft:overworld run tag @e[tag=auction.marker.new] remove auction.marker.new
