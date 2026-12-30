##
## 工坊大师：按队伍去重遍历当前 wave 玩家并点亮一格
##
execute unless entity @a[tag=workshop.wave,tag=!workshop.bingo.dbg] run return 0
execute as @a[tag=workshop.wave,tag=!workshop.bingo.dbg,limit=1] run function workshop/bingo/dbg_all_pick
return run function workshop/bingo/dbg_all_loop
