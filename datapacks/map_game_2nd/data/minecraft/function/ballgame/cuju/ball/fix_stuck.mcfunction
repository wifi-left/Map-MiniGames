# 蹴鞠：通用卡墙检测——球体碰撞盒与墙体相交（含中心格为空气的贴墙情况）时弹出，失败则回初始点
execute as @e[tag=cuju.ball] at @s if function minecraft:ballgame/cuju/ball/in_wall run function minecraft:ballgame/cuju/ball/unstick
execute as @e[tag=cuju.ball] at @s if function minecraft:ballgame/cuju/ball/in_wall run tp @s 985 -54 -173
execute as @e[tag=cuju.ball.interact] at @s if function minecraft:ballgame/cuju/ball/in_wall run function minecraft:ballgame/cuju/ball/unstick
execute as @e[tag=cuju.ball.interact] at @s if function minecraft:ballgame/cuju/ball/in_wall run tp @s 985 -54 -173