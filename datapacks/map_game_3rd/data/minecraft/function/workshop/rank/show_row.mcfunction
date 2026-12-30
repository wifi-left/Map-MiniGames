##
## 工坊大师：输出当前名次的一个上榜档案（由 rank/show 调用；按 Bingo 开关分流）
##
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/rank/show_row_bingo
function workshop/rank/show_row_normal
