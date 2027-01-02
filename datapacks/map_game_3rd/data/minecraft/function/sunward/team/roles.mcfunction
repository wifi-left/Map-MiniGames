##
## 阳光守卫战：按当前轮次给参与者打防守方/进攻方标签（第 1 轮红守蓝攻；第 2 轮蓝守红攻）
##
tag @a[team=sunward] remove sunward.def
tag @a[team=sunward] remove sunward.atk
execute if score sunward.round board matches 1 as @a[team=sunward,tag=sunward.red] run tag @s add sunward.def
execute if score sunward.round board matches 1 as @a[team=sunward,tag=sunward.blue] run tag @s add sunward.atk
execute if score sunward.round board matches 2 as @a[team=sunward,tag=sunward.blue] run tag @s add sunward.def
execute if score sunward.round board matches 2 as @a[team=sunward,tag=sunward.red] run tag @s add sunward.atk
