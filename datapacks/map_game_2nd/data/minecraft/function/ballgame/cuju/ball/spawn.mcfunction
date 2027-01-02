# 蹴鞠：在当前位置生成一个自由球（盔甲架 + 方块展示 + 交互实体）
function minecraft:ballgame/cuju/ball/clear
tag @a[team=ballgame] remove cuju.shooter
summon armor_stand ~ ~ ~ {Invisible:true,Invulnerable:true,NoBasePlate:true,DisabledSlots:-1,Small:true,Tags:["cuju.ball","ballgame.ball"],Passengers:[{id:"block_display",Glowing:1b,block_state:{id:"sea_lantern"},transformation:{translation:[-0.25f,-1f,-0.25f],left_rotation:[0f,0f,0f,1f],scale:[0.5f,0.5f,0.5f],right_rotation:[0f,0f,0f,1f]},Tags:["cuju.ball.display","ballgame.ball.display"]}],CustomName:{text:"自由球",bold:true,color:white},CustomNameVisible:true}
summon interaction ~ ~ ~ {width:1,height:1,response:true,NoGravity:true,Tags:["cuju.ball.interact","ballgame.ball.interact"]}
execute as @e[type=armor_stand,tag=cuju.ball] at @s run function minecraft:ballgame/cuju/ball/inward_motion