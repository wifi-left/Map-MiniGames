# 清理场上所有滚球相关实体与掉落物（不改玩家状态与 forceload）
execute in overworld run kill @e[type=sulfur_cube,tag=bowl.ball]
execute in overworld run kill @e[type=sulfur_cube,tag=bowl.target]
execute in overworld run kill @e[type=text_display,tag=bowl.label]
execute in overworld run kill @e[type=item,x=665,y=-60,z=-238,dx=36,dy=12,dz=83]
execute in overworld run kill @e[type=text_display,tag=bowl.targetpoint]
