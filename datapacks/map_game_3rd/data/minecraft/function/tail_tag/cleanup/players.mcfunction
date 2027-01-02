##
## 抢尾巴：清理本游戏队伍玩家的物品、效果、标签、计分与进度
## 注意：只作用于 team=tail_tag 的玩家，避免影响已移至派对下一局（play.total）的玩家
##
clear @a[team=tail_tag]
effect clear @a[team=tail_tag]
scoreboard players reset @a[team=tail_tag] number
scoreboard players reset @a[team=tail_tag] state
scoreboard players reset @a[team=tail_tag] board
advancement revoke @a[team=tail_tag] only tail_tag/hit_atk
advancement revoke @a[team=tail_tag] only tail_tag/hit_vic
tag @a[team=tail_tag] remove tail_tag.has
tag @a[team=tail_tag] remove tail_tag.prot
tag @a[team=tail_tag] remove tail_tag.hit.atk
tag @a[team=tail_tag] remove tail_tag.hit.vic
tag @a[team=tail_tag] remove tail_tag.hit.choose
tag @a[team=tail_tag] remove tail_tag.tmp.atk
tag @a[team=tail_tag] remove tail_tag.rank.cur
tag @a[team=tail_tag] remove tail_tag.disp.done
tag @a[team=tail_tag] remove tail_tag.disp.pick
tag @a[team=tail_tag] remove tail_tag.win
tag @a[team=tail_tag] remove tail_tag.tobecalc
