##
## 记忆配对：清理玩家离场后残留的"已选第一张牌"锁定（每名在线参与者仍持有该第一张牌才保留）
##
execute in minecraft:overworld if score memory.card.1.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=1}] run setblock -458 -61 239 minecraft:gray_concrete replace
execute if score memory.card.1.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=1}] run scoreboard players set memory.card.1.st board 0
execute in minecraft:overworld if score memory.card.2.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=2}] run setblock -454 -61 239 minecraft:gray_concrete replace
execute if score memory.card.2.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=2}] run scoreboard players set memory.card.2.st board 0
execute in minecraft:overworld if score memory.card.3.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=3}] run setblock -450 -61 239 minecraft:gray_concrete replace
execute if score memory.card.3.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=3}] run scoreboard players set memory.card.3.st board 0
execute in minecraft:overworld if score memory.card.4.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=4}] run setblock -446 -61 239 minecraft:gray_concrete replace
execute if score memory.card.4.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=4}] run scoreboard players set memory.card.4.st board 0
execute in minecraft:overworld if score memory.card.5.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=5}] run setblock -458 -61 243 minecraft:gray_concrete replace
execute if score memory.card.5.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=5}] run scoreboard players set memory.card.5.st board 0
execute in minecraft:overworld if score memory.card.6.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=6}] run setblock -454 -61 243 minecraft:gray_concrete replace
execute if score memory.card.6.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=6}] run scoreboard players set memory.card.6.st board 0
execute in minecraft:overworld if score memory.card.7.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=7}] run setblock -450 -61 243 minecraft:gray_concrete replace
execute if score memory.card.7.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=7}] run scoreboard players set memory.card.7.st board 0
execute in minecraft:overworld if score memory.card.8.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=8}] run setblock -446 -61 243 minecraft:gray_concrete replace
execute if score memory.card.8.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=8}] run scoreboard players set memory.card.8.st board 0
execute in minecraft:overworld if score memory.card.9.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=9}] run setblock -458 -61 247 minecraft:gray_concrete replace
execute if score memory.card.9.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=9}] run scoreboard players set memory.card.9.st board 0
execute in minecraft:overworld if score memory.card.10.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=10}] run setblock -454 -61 247 minecraft:gray_concrete replace
execute if score memory.card.10.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=10}] run scoreboard players set memory.card.10.st board 0
execute in minecraft:overworld if score memory.card.11.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=11}] run setblock -450 -61 247 minecraft:gray_concrete replace
execute if score memory.card.11.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=11}] run scoreboard players set memory.card.11.st board 0
execute in minecraft:overworld if score memory.card.12.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=12}] run setblock -446 -61 247 minecraft:gray_concrete replace
execute if score memory.card.12.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=12}] run scoreboard players set memory.card.12.st board 0
execute in minecraft:overworld if score memory.card.13.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=13}] run setblock -458 -61 251 minecraft:gray_concrete replace
execute if score memory.card.13.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=13}] run scoreboard players set memory.card.13.st board 0
execute in minecraft:overworld if score memory.card.14.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=14}] run setblock -454 -61 251 minecraft:gray_concrete replace
execute if score memory.card.14.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=14}] run scoreboard players set memory.card.14.st board 0
execute in minecraft:overworld if score memory.card.15.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=15}] run setblock -450 -61 251 minecraft:gray_concrete replace
execute if score memory.card.15.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=15}] run scoreboard players set memory.card.15.st board 0
execute in minecraft:overworld if score memory.card.16.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=16}] run setblock -446 -61 251 minecraft:gray_concrete replace
execute if score memory.card.16.st board matches 1 unless entity @a[tag=memory.play,scores={memory.sel=16}] run scoreboard players set memory.card.16.st board 0
