# 公共重置 API：复制组全部完成 → 移除最后组条带 forceload，加载完整目标粘贴区给 setup
function utils:reset/copy_group_remove
function utils:reset/forceload_copy_dest_add
scoreboard players set utils.reset.ready state 0
scoreboard players set utils.reset.fl_stage state 3
scoreboard players set utils.reset.phase state 7
scoreboard players add utils.reset.big_now state 1
execute if data storage utils:reset current.on_step run function utils:reset/call_on_step with storage utils:reset current
