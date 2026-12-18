##
## 节奏回响：每秒逻辑（由 map_main/second 在 rhythm.state 1.. 时调用）
##
# 非战斗安全保护（参考拍卖会，持续刷新）
effect give @a[team=rhythm] minecraft:resistance 2 125 true
# 游戏中玩家每秒刷新 2 秒隐身，避免其他人的干扰
effect give @a[team=rhythm,gamemode=adventure] minecraft:invisibility 2 0 true

# 各阶段剩余时间换算为秒数（向上取整）
scoreboard players operation rhythm.hud.sec board = rhythm.phase board
scoreboard players add rhythm.hud.sec board 19
scoreboard players set rhythm.tmp.20 temp 20
scoreboard players operation rhythm.hud.sec board /= rhythm.tmp.20 temp

# 状态 2：准备倒计时
execute if score rhythm.state state matches 2 as @a[team=rhythm,gamemode=adventure] run title @s actionbar [{"text":"§e准备中 ","color":"yellow"},{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"red"},{"text":"s §7| 准备迎接回响序列","color":"gray"}]
execute if score rhythm.state state matches 2 as @a[team=rhythm,gamemode=spectator] run title @s actionbar [{"text":"§e准备中 ","color":"yellow"},{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"red"},{"text":"s §7| 观战中","color":"gray"}]

# 状态 3：回响播放
execute if score rhythm.state state matches 3 as @a[team=rhythm,gamemode=adventure] run title @s actionbar [{"text":"§6第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮 §7| §e回响播放中 ","color":"yellow"},{"score":{"name":"rhythm.playidx","objective":"board"},"color":"aqua"},{"text":"/","color":"gray"},{"score":{"name":"rhythm.len","objective":"board"},"color":"yellow"},{"text":" 音","color":"gray"}]

# 状态 4：播放后准备
execute if score rhythm.state state matches 4 as @a[team=rhythm,gamemode=adventure] run title @s actionbar [{"text":"§6第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮 §7| 长度 ","color":"gray"},{"score":{"name":"rhythm.len","objective":"board"},"color":"yellow"},{"text":" 音 §7| §e准备复现 ","color":"yellow"},{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"red"},{"text":"s","color":"gray"}]

# 状态 5：复现输入
execute if score rhythm.state state matches 5 as @a[team=rhythm,gamemode=adventure] run title @s actionbar [{"text":"§6第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮 §7| 长度 ","color":"gray"},{"score":{"name":"rhythm.len","objective":"board"},"color":"yellow"},{"text":" 音 §7| §c剩余 ","color":"red"},{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"red"},{"text":"s §7| §e进度 ","color":"yellow"},{"score":{"name":"@s","objective":"rhythm.progress"},"color":"aqua"},{"text":"/","color":"gray"},{"score":{"name":"rhythm.len","objective":"board"},"color":"yellow"}]

# 状态 6：本轮结果展示
execute if score rhythm.state state matches 6 if score rhythm.next board matches 1 as @a[team=rhythm,gamemode=adventure] run title @s actionbar [{"text":"§6第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮 §7| §e本轮结束 §7| 下一轮 ","color":"yellow"},{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"red"},{"text":"s 后开始","color":"gray"}]
execute if score rhythm.state state matches 6 if score rhythm.next board matches 0 as @a[team=rhythm,gamemode=adventure] run title @s actionbar [{"text":"§6第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮 §7| §e本轮结束 §7| ","color":"yellow"},{"score":{"name":"rhythm.hud.sec","objective":"board"},"color":"red"},{"text":"s 后结算","color":"gray"}]

# Actionbar 基础提示：对局进行中/结算时的旁观者
execute if score rhythm.state state matches 3..99 as @a[team=rhythm,gamemode=spectator] run title @s actionbar "§7观战中 §e节奏回响进行中……"
execute if score rhythm.state state matches 100 as @a[team=rhythm,gamemode=spectator] run title @s actionbar "§7结算展示中……"
