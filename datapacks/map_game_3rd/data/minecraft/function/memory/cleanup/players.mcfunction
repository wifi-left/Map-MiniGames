##
## 记忆配对：清理全部玩家的本游戏物品、效果、标签与计分
## 注意：先清理计分（此时 play 标签仍在），再移除标签
##
clear @a[tag=memory.play]
clear @a[team=memory]
effect clear @a[tag=memory.play]
effect clear @a[team=memory]
scoreboard players reset @a[tag=memory.play] number
scoreboard players reset @a[team=memory] number
tag @a remove memory.play
tag @a remove memory.clicker
tag @a remove memory.tobecalc
tag @a remove memory.win
tag @a remove memory.current
tag @a remove memory.cycle
tag @a remove memory.hasleft
tag @a remove memory.left.1
tag @a remove memory.left.2
tag @a remove memory.left.3
