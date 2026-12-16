## 中央场上最多 3 颗宝石
scoreboard players set gemheist.center.count board 0
execute as @e[type=interaction,tag=gemheist.gem.center] run scoreboard players add gemheist.center.count board 1
execute if score gemheist.center.count board matches 3.. run return 0
function minecraft:gemheist/gem/spawn_center
