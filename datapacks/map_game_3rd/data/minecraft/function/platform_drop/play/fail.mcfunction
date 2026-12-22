##
## 掉落：落入方块/已有羊毛/池外，失败不加分并立即传回顶部
##
title @s actionbar {"color":"red","text":"未落入水格，本次不计分！"}
playsound block.note_block.bass player @s ~ ~ ~ 1 0.8 1
function minecraft:platform_drop/play/return
