##
## 节奏回响：状态 2..6 每 tick 处理丢弃识别、掉落清理与音符物品补发
## 先检测缺失音符，再清理掉落物，最后补发，保证 8 件始终可用
##
execute unless score rhythm.state state matches 2..6 run return 0

# 逐音检测每个存活玩家缺失的音符物品（丢弃识别；是否判定由 input/judge 按状态决定）
execute as @a[team=rhythm,tag=rhythm.alive,gamemode=adventure] run function minecraft:rhythm/input/detect

# 清理音符物品掉落与场地内其他掉落物
function minecraft:rhythm/item/kill_drops

# 补发缺失音符物品
execute as @a[team=rhythm,tag=rhythm.alive,gamemode=adventure] run function minecraft:rhythm/item/ensure
