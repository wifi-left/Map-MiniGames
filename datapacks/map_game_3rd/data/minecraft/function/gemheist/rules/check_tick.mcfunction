## 每 tick 更新仓库计数，并检查 9 颗立即获胜
function minecraft:gemheist/rules/update_counts
execute if score gemheist.state state matches 3..99 if score gemheist.count.red board matches 9.. run function minecraft:gemheist/over/over
execute if score gemheist.state state matches 3..99 if score gemheist.count.blue board matches 9.. run function minecraft:gemheist/over/over
execute if score gemheist.state state matches 3..99 if score gemheist.count.yellow board matches 9.. run function minecraft:gemheist/over/over
execute if score gemheist.state state matches 3..99 if score gemheist.count.green board matches 9.. run function minecraft:gemheist/over/over
