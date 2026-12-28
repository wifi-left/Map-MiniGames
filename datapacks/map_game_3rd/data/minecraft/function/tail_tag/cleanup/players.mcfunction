##
## 抢尾巴：清理全部玩家的本游戏物品、效果、标签、计分与进度
## 注意：先清理计分（此时 play 标签仍在），再移除标签
##
clear @a[tag=tail_tag.play]
clear @a[team=tail_tag]
effect clear @a[tag=tail_tag.play]
effect clear @a[team=tail_tag]
scoreboard players reset @a[tag=tail_tag.play] number
scoreboard players reset @a[team=tail_tag] number
scoreboard players reset @a[tag=tail_tag.play] state
scoreboard players reset @a[team=tail_tag] state
scoreboard players reset @a[tag=tail_tag.play] board
scoreboard players reset @a[team=tail_tag] board
advancement revoke @a only tail_tag/hit_atk
advancement revoke @a only tail_tag/hit_vic
tag @a remove tail_tag.play
tag @a remove tail_tag.has
tag @a remove tail_tag.prot
tag @a remove tail_tag.hit.atk
tag @a remove tail_tag.hit.vic
tag @a remove tail_tag.hit.choose
tag @a remove tail_tag.tmp.atk
tag @a remove tail_tag.rank.cur
tag @a remove tail_tag.disp.done
tag @a remove tail_tag.disp.pick
tag @a remove tail_tag.win
tag @a remove tail_tag.tobecalc
