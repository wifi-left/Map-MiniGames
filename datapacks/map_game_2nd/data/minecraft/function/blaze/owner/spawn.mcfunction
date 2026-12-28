# 为玩家生成追踪 marker（持久记录其 blaze.dm.owner 编号，用于离场/掉线后清理遗留实体）
# 执行者=已分配 blaze.dm.uid 的玩家 @s
execute in killerworld positioned 61 -18 369 run summon marker ~ ~ ~ {Tags:["blaze.owner.track","blaze.owner.new"]}
execute in killerworld run scoreboard players operation @e[type=marker,tag=blaze.owner.new,limit=1] blaze.dm.owner = @s blaze.dm.uid
execute in killerworld run tag @e[type=marker,tag=blaze.owner.new] remove blaze.owner.new
