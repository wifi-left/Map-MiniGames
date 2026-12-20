##
## 蓝图筑造：新开一场前等待 forceload 区域区块加载完成（state=1）
##
execute if score blueprint.state state matches 1 unless entity @a[team=blueprint] run scoreboard players set blueprint.state state 0
execute unless entity @a[team=blueprint] run return run function blueprint/cleanup/all

execute unless loaded -693 -52 301 run return 0
execute unless loaded -562 -52 301 run return 0
execute unless loaded -693 -52 388 run return 0
execute unless loaded -562 -52 388 run return 0
execute unless loaded -627 -52 344 run return 0
return run function blueprint/start/begin
