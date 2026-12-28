# 公共重置 API：判断是否到达区块段边界或组末尾，是则执行一批 fillbiome
scoreboard players operation utils.reset.fb_next state = utils.reset.cy0 state
scoreboard players operation utils.reset.fb_next state += utils.reset.copy_layer state
scoreboard players operation utils.reset.fb_tmp state = utils.reset.fb_next state
scoreboard players operation utils.reset.fb_tmp state %= utils.reset.fb16 state
execute if score utils.reset.copy_layer state < utils.reset.copy_dy state if score utils.reset.fb_tmp state matches 1.. run return 0
function utils:reset/fillbiome_slab
