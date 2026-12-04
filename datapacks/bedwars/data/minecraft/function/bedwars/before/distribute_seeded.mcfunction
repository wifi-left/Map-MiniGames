# 用统一分队 API 分配剩余玩家（宏：players / seed / total）
# 队伍数量 = cmds 列表长度；seed 里已经手动入队的人数会被 API 计入最少人数判断
$execute if score bw.team.n board matches 2 run function utils:team/distribute_cmd_seeded {players:"$(players)",cmds:["team join bw.red @s","team join bw.blue @s"],seed:$(seed),total:$(total)}
$execute if score bw.team.n board matches 4 run function utils:team/distribute_cmd_seeded {players:"$(players)",cmds:["team join bw.red @s","team join bw.blue @s","team join bw.yellow @s","team join bw.green @s"],seed:$(seed),total:$(total)}
$execute if score bw.team.n board matches 8 run function utils:team/distribute_cmd_seeded {players:"$(players)",cmds:["team join bw.red @s","team join bw.blue @s","team join bw.yellow @s","team join bw.green @s","team join bw.orange @s","team join bw.black @s","team join bw.white @s","team join bw.pink @s"],seed:$(seed),total:$(total)}
