##
## 工坊大师：给同 idx 的所有上场队友打上已处理标记后点亮本队一格（玩家执行）
##
scoreboard players operation workshop.bingo.gidx board = @s workshop.idx
execute as @a[team=workshop,scores={workshop.slot=0..15}] if score @s workshop.idx = workshop.bingo.gidx board run tag @s add workshop.bingo.dbg
function workshop/bingo/force_next
