# 公共重置 API：全部完成（此时目标粘贴区临时 forceload 仍在）
scoreboard players set utils.reset.active state 0
scoreboard players set utils.reset.cd state 0
execute if data storage utils:reset current.setup run function utils:reset/call_setup with storage utils:reset current
# 移除剩余临时 forceload（目标粘贴区）；游玩区域由调用方在 on_finish 里重新 forceload
function utils:reset/forceload_copy_remove_dest
scoreboard players set utils.reset.fl_stage state 0
# 再跑整局收尾
execute if data storage utils:reset current.on_finish run function utils:reset/call_finish with storage utils:reset current
data remove storage utils:reset current
