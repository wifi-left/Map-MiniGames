# 公共重置 API：按当前阶段等待对应区域加载完成
# 阶段 1（清场）：只检查游戏区域角点
# 阶段 2（复制）：检查当前分组条带的源/目标角点
# 阶段 3（收尾）：只检查完整目标粘贴盒角点
execute if score utils.reset.fl_stage state matches 1 run function utils:reset/check_loaded_game
execute if score utils.reset.fl_stage state matches 2 run function utils:reset/check_loaded_copy
execute if score utils.reset.fl_stage state matches 3 run function utils:reset/check_loaded_dest
