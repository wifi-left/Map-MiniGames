# 重置一轮的场地：清空硫方怪球、目标球、掉落物并在固定点 1 (680,-58,-181) 生成目标球
execute in overworld run kill @e[type=sulfur_cube,tag=bowl.ball]
execute in overworld run kill @e[type=sulfur_cube,tag=bowl.target]
execute in overworld run kill @e[type=text_display,tag=bowl.label]
execute in overworld run kill @e[type=item,x=665,y=-60,z=-238,dx=36,dy=12,dz=83]
function minecraft:ballgame/bowls/target/summon
