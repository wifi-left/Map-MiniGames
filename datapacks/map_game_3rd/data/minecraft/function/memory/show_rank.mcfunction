##
## 记忆配对：聊天栏公告当前前 3 名（排名 + 分数 + 玩家；fishing 式取最高分，同分并列）
##
tag @a[team=memory] remove memory.tobecalc
tag @a[team=memory] remove memory.win
tag @a[team=memory] add memory.tobecalc
tellraw @a[team=memory] ["\n§6§l当前排行榜"]

# 第一名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§6§l第 1 名§r §e",{"score":{"name":"memory.rank.max","objective":"board"},"color":"gold"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
tag @a[team=memory] remove memory.win

# 第二名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§e第 2 名§r §e",{"score":{"name":"memory.rank.max","objective":"board"},"color":"gold"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
tag @a[team=memory] remove memory.win

# 第三名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§b第 3 名§r §e",{"score":{"name":"memory.rank.max","objective":"board"},"color":"gold"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
tag @a[team=memory] remove memory.win

tag @a[team=memory] remove memory.tobecalc
tag @a[team=memory] remove memory.win
