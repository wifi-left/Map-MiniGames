##
## 工坊大师：新开一场前等待 forceload 区域区块加载完成（state=1）
##
execute if score workshop.state state matches 1 unless entity @a[team=workshop] run scoreboard players set workshop.state state 0
execute unless entity @a[team=workshop] run return run function workshop/cleanup/all

execute unless loaded -622 -52 405 run return 0
execute unless loaded -535 -52 405 run return 0
execute unless loaded -622 -52 492 run return 0
execute unless loaded -535 -52 492 run return 0
execute unless loaded -578 -30 448 run return 0
return run function workshop/start/begin
