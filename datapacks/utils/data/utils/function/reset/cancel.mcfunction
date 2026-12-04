# 公共重置 API：立即中止当前重置
# 与 finish 不同：不执行 setup / on_finish，只停止复制并清理源区域
execute unless score utils.reset.active state matches 1 run return 0
scoreboard players set utils.reset.active state 0
scoreboard players set utils.reset.cd state 0
execute if data storage utils:reset current run function utils:reset/forceload_remove_all
data remove storage utils:reset current
