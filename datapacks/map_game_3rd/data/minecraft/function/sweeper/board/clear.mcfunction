
##
## 方块扫雷：清理棋盘方块、数字展示、格子实体、交互 marker 与掉落物
## 清理全部 15×15 棋盘区域为 air，再按当前档位恢复对应大小的棋盘（pale_oak_log）。
## 5×5: x -454..-450 z 286..290；9×9: x -456..-448 z 284..292；15×15: x -459..-445 z 281..295
##
execute in minecraft:overworld run fill -459 -62 281 -445 -62 295 air
execute in minecraft:overworld if score sweeper.level board matches 1 run fill -454 -62 286 -450 -62 290 pale_oak_log
execute in minecraft:overworld if score sweeper.level board matches 2 run fill -456 -62 284 -448 -62 292 pale_oak_log
execute in minecraft:overworld if score sweeper.level board matches 3 run fill -459 -62 281 -445 -62 295 pale_oak_log
execute in minecraft:overworld run kill @e[tag=sweeper.num]
execute in minecraft:overworld run kill @e[tag=sweeper.cell]
execute in minecraft:overworld run kill @e[tag=sweeper.op.reveal]
execute in minecraft:overworld run kill @e[tag=sweeper.op.flag]
execute in minecraft:overworld positioned -452 -62 288 run kill @e[type=item,distance=..25]
function minecraft:sweeper/item/kill_drops
