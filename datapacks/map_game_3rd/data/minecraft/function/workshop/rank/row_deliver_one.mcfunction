##
## 工坊大师：向单个在线接收者发送当前 Bingo 榜单行（执行者为接收玩家）
## 本组成员（workshop.idx 与队伍 marker 一致且为本场成员）显示“（你的小组）”版本
##
execute if entity @s[tag=workshop.session] if score @s workshop.idx = workshop.row.midx board run return run function workshop/rank/row_send_mine
function workshop/rank/row_send_other
