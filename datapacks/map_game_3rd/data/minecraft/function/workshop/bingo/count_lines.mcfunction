##
## 工坊大师：统计队伍档案 marker 当前已连成的线数（12 条：5 横 + 5 竖 + 2 斜对角）
## 输出 workshop.bingo.lines board
##
scoreboard players set workshop.bingo.lines board 0
data modify storage workshop:tmp lns set value {a:0,b:1,c:2,d:3,e:4}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:5,b:6,c:7,d:8,e:9}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:10,b:11,c:12,d:13,e:14}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:15,b:16,c:17,d:18,e:19}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:20,b:21,c:22,d:23,e:24}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:0,b:5,c:10,d:15,e:20}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:1,b:6,c:11,d:16,e:21}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:2,b:7,c:12,d:17,e:22}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:3,b:8,c:13,d:18,e:23}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:4,b:9,c:14,d:19,e:24}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:0,b:6,c:12,d:18,e:24}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
data modify storage workshop:tmp lns set value {a:4,b:8,c:12,d:16,e:20}
function workshop/bingo/line_sum with storage workshop:tmp lns
execute if score workshop.bingo.linesum board matches 5 run scoreboard players add workshop.bingo.lines board 1
