##
## 节奏回响：逐个为尚未分配下标的参与者分配唯一 rhythm.idx（0..pcount-1）
##
tag @a[team=rhythm,tag=rhythm.alive] remove rhythm.ordered
scoreboard players set rhythm.alloc board 0
function minecraft:rhythm/state/assign_loop
tag @a[team=rhythm,tag=rhythm.alive] remove rhythm.ordered
