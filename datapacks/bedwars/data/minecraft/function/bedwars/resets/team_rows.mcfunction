# 侧边栏队伍行：只显示本局实际启用的队伍（bw.team.n = 2/4/8）
# 行号按显示顺序：红 17 / 蓝 16 / 绿 15 / 黄 14 / 橙 13 / 黑 12 / 白 11 / 粉 10
# （侧边栏最多 15 行，这里 8 队 + 日期/事件/信息栏刚好放得下）

scoreboard players reset bw.red bw.info
scoreboard players reset bw.blue bw.info
scoreboard players reset bw.green bw.info
scoreboard players reset bw.yellow bw.info
scoreboard players reset bw.orange bw.info
scoreboard players reset bw.black bw.info
scoreboard players reset bw.white bw.info
scoreboard players reset bw.pink bw.info

execute if score bw.team.n board matches 1.. run scoreboard players set bw.red bw.info 16
execute if score bw.team.n board matches 1.. run scoreboard players display name bw.red bw.info "§c红§8 §r红队: §a§l✓"

execute if score bw.team.n board matches 2.. run scoreboard players set bw.blue bw.info 15
execute if score bw.team.n board matches 2.. run scoreboard players display name bw.blue bw.info "§9蓝§8 §r蓝队: §a§l✓"

execute if score bw.team.n board matches 4.. run scoreboard players set bw.green bw.info 14
execute if score bw.team.n board matches 4.. run scoreboard players display name bw.green bw.info "§a绿§8 §r绿队: §a§l✓"

execute if score bw.team.n board matches 3.. run scoreboard players set bw.yellow bw.info 13
execute if score bw.team.n board matches 3.. run scoreboard players display name bw.yellow bw.info "§e黄§8 §r黄队: §a§l✓"

execute if score bw.team.n board matches 5.. run scoreboard players set bw.orange bw.info 12
execute if score bw.team.n board matches 5.. run scoreboard players display name bw.orange bw.info "§6橙§8 §r橙队: §a§l✓"

execute if score bw.team.n board matches 6.. run scoreboard players set bw.black bw.info 11
execute if score bw.team.n board matches 6.. run scoreboard players display name bw.black bw.info "§0黑§8 §r黑队: §a§l✓"

execute if score bw.team.n board matches 7.. run scoreboard players set bw.white bw.info 10
execute if score bw.team.n board matches 7.. run scoreboard players display name bw.white bw.info "§f白§8 §r白队: §a§l✓"

execute if score bw.team.n board matches 8.. run scoreboard players set bw.pink bw.info 9
execute if score bw.team.n board matches 8.. run scoreboard players display name bw.pink bw.info "§d粉§8 §r粉队: §a§l✓"

# 8 队时侧边栏很满：隐藏两行“没有任何信息：0”
# （保留 info1「游戏模式：xxx」和事件行 bw.event）
execute if score bw.team.n board matches 5.. run scoreboard players reset bw.info2 bw.info
execute if score bw.team.n board matches 5.. run scoreboard players reset bw.info3 bw.info
execute if score bw.team.n board matches 7.. run scoreboard players reset bw.air4

