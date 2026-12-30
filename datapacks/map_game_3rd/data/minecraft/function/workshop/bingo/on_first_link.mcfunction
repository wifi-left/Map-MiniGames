##
## 工坊大师：Bingo 队伍首次达成连线时的通知与公告（执行者为队伍档案 marker）
## 排名只比较首次连线用时，因此仅在首次连线触发一次（后续再连线不重复公告）
##
scoreboard players operation workshop.disp.teamno board = @s workshop.slot
scoreboard players add workshop.disp.teamno board 1

# 换算首次连线用时为 秒.十分秒（workshop.time 为首次连线时的 elapsed tick）
scoreboard players operation workshop.disp.s10 board = @s workshop.time
scoreboard players set workshop.tmp.2 temp 2
scoreboard players operation workshop.disp.s10 board /= workshop.tmp.2 temp
scoreboard players set workshop.tmp.10 temp 10
scoreboard players operation workshop.disp.sec board = workshop.disp.s10 board
scoreboard players operation workshop.disp.sec board /= workshop.tmp.10 temp
scoreboard players operation workshop.disp.tenth board = workshop.disp.s10 board
scoreboard players operation workshop.disp.tenth board %= workshop.tmp.10 temp

# 向 workshop 全队公告：第 X 队完成了连线！用时：...
tellraw @a[team=workshop] ["",{text:"[Bingo] ",color:"gold",bold:true},{text:"第 ",color:"yellow"},{score:{name:"workshop.disp.teamno",objective:"board"},color:"yellow",bold:true},{text:" 队完成了连线！用时：",color:"yellow"},{score:{name:"workshop.disp.sec",objective:"board"},color:"aqua",bold:true},{text:".",color:"aqua",bold:true},{score:{name:"workshop.disp.tenth",objective:"board"},color:"aqua",bold:true},{text:" 秒",color:"aqua"}]

# 向本队在线成员发送排名规则提示（按共享队伍 idx 匹配）
scoreboard players operation workshop.sync.idx board = @s workshop.idx
execute as @a[tag=workshop.session] if score @s workshop.idx = workshop.sync.idx board run function workshop/bingo/fl_team_msg
