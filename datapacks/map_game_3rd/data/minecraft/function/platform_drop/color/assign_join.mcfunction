##
## 掉落：加入时按顺序分配 1..16 循环颜色并戴上绑定诅咒羊毛头饰
##
scoreboard players operation @s platform_drop.color = platform_drop.next_color board
scoreboard players add platform_drop.next_color board 1
execute if score platform_drop.next_color board matches 17.. run scoreboard players set platform_drop.next_color board 1
function minecraft:platform_drop/color/apply_head
