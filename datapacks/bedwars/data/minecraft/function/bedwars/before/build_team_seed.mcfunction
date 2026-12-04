# 统计已入队人数，写成统一分队 API 的 seed（下标顺序与 cmds 一致：红/蓝/黄/绿/橙/黑/白/粉）
function minecraft:bedwars/before/count_team_players
data modify storage bedwars:temp team_seed set value {"0":0,"1":0,"2":0,"3":0,"4":0,"5":0,"6":0,"7":0}
execute store result storage bedwars:temp team_seed."0" int 1 run scoreboard players get bw.red tick
execute store result storage bedwars:temp team_seed."1" int 1 run scoreboard players get bw.blue tick
execute store result storage bedwars:temp team_seed."2" int 1 run scoreboard players get bw.yellow tick
execute store result storage bedwars:temp team_seed."3" int 1 run scoreboard players get bw.green tick
execute store result storage bedwars:temp team_seed."4" int 1 run scoreboard players get bw.orange tick
execute store result storage bedwars:temp team_seed."5" int 1 run scoreboard players get bw.black tick
execute store result storage bedwars:temp team_seed."6" int 1 run scoreboard players get bw.white tick
execute store result storage bedwars:temp team_seed."7" int 1 run scoreboard players get bw.pink tick
