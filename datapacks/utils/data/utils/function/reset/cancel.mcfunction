# 公共重置 API：立即中止当前重置
# 与 finish 不同：不执行 setup / on_finish，按当前阶段清理临时 forceload
execute unless score utils.reset.active state matches 1 run return 0
scoreboard players set utils.reset.active state 0
scoreboard players set utils.reset.cd state 0
execute if score utils.reset.fl_stage state matches 1 run function utils:reset/forceload_remove_game
execute if score utils.reset.fl_stage state matches 2 run function utils:reset/copy_group_remove
execute if score utils.reset.fl_stage state matches 3 run function utils:reset/forceload_copy_remove_dest
# 兼容旧状态/异常：没有阶段标记时按旧逻辑移除全部临时 forceload
execute unless score utils.reset.fl_stage state matches 1..3 if data storage utils:reset current run function utils:reset/forceload_remove_all
scoreboard players set utils.reset.fl_stage state 0
data remove storage utils:reset current
