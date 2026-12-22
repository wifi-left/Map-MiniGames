# 蹴鞠：移除场上所有自由球相关实体
execute in overworld run kill @e[type=armor_stand,tag=cuju.ball]
execute in overworld run kill @e[type=interaction,tag=cuju.ball.interact]
execute in overworld run kill @e[type=block_display,tag=cuju.ball.display]