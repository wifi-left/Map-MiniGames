# 右键「追溯指针」→ 弹出队伍选择 dialog
# 由进度 minecraft:bedwars/track_select 触发（consumable 完成时物品已经被吃掉）
advancement revoke @s only minecraft:bedwars/track_select
execute unless entity @s[tag=bw.player] run return 0
execute if entity @s[gamemode=spectator] run return 0

# 先把选择器补回来：玩家可能关掉 dialog 不选，那样手里必须还留着这个道具
function minecraft:bedwars/item/give_track_select

dialog show @s minecraft:bedwars/track
