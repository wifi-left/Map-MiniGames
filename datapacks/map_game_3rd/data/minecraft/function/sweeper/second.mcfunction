
##
## 方块扫雷：每秒逻辑（由 map_main/second 在 sweeper.state 1.. 时调用）
##
# 非战斗安全保护
effect give @a[team=sweeper] minecraft:resistance 2 125 true
function minecraft:sweeper/item/kill_drops
execute in minecraft:overworld positioned -452 -62 288 run kill @e[type=item,distance=..25]

# 统一换算显示秒数（向上取整）
scoreboard players operation sweeper.hud.raw board = sweeper.phase board
execute if score sweeper.state state matches 4 run scoreboard players operation sweeper.hud.raw board = sweeper.time board
scoreboard players add sweeper.hud.raw board 19
scoreboard players set sweeper.tmp.20 temp 20
scoreboard players operation sweeper.hud.sec board = sweeper.hud.raw board
scoreboard players operation sweeper.hud.sec board /= sweeper.tmp.20 temp

# 状态 2：准备倒计时
execute if score sweeper.state state matches 2 run title @a[team=sweeper] actionbar [{"text":"\u00a7e准备中 ","color":"yellow"},{"score":{"name":"sweeper.hud.sec","objective":"board"},"color":"red"},{"text":" s \u00a77| 档位 \u00a7e","color":"gray"},{"score":{"name":"sweeper.size","objective":"board"},"color":"yellow"},{"text":"×","color":"gray"},{"score":{"name":"sweeper.size","objective":"board"},"color":"yellow"},{"text":" \u00a77雷数 \u00a7c","color":"gray"},{"score":{"name":"sweeper.mines","objective":"board"},"color":"red"},{"text":" \u00a77限时 \u00a7b","color":"gray"},{"score":{"name":"sweeper.limit","objective":"board"},"color":"aqua"},{"text":" 秒","color":"gray"}]

# 状态 3：回合过渡
execute if score sweeper.state state matches 3 run title @a[team=sweeper] actionbar [{"text":"\u00a7e下一位：","color":"yellow"},{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]","color":"yellow"},{"text":" \u00a77| ","color":"gray"},{"score":{"name":"sweeper.hud.sec","objective":"board"},"color":"red"},{"text":"s 后开始","color":"gray"}]

# 状态 4：回合进行
execute if score sweeper.state state matches 4 run title @a[team=sweeper] actionbar [{"text":"\u00a76轮到 ","color":"gold"},{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]","color":"yellow"},{"text":" \u00a77| 剩余 \u00a7c","color":"gray"},{"score":{"name":"sweeper.hud.sec","objective":"board"},"color":"red"},{"text":"s \u00a77| 已揭开 \u00a7b","color":"gray"},{"score":{"name":"sweeper.revealed","objective":"board"},"color":"aqua"},{"text":"/","color":"gray"},{"score":{"name":"sweeper.safe_total","objective":"board"},"color":"aqua"},{"text":" \u00a77| 本回合 \u00a7a","color":"gray"},{"score":{"name":"sweeper.cur.round","objective":"board"},"color":"green"},{"text":" 分 \u00a77| 累计 \u00a76","color":"gray"},{"score":{"name":"sweeper.cur.total","objective":"board"},"color":"gold"},{"text":" 分","color":"gray"}]

# 状态 100：结算展示
execute if score sweeper.state state matches 100 run title @a[team=sweeper] actionbar "\u00a77结算展示中……"
