# 公共重置 API：当前复制组完成，移除本组条带 forceload 并加载下一组
function utils:reset/copy_group_remove
scoreboard players add utils.reset.copy_g state 1
execute if score utils.reset.copy_g state >= utils.reset.cg_n state run return 0
function utils:reset/copy_group_begin
