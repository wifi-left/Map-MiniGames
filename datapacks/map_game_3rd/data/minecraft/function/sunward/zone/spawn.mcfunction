##
## 阳光守卫战：生成进攻方 3 个绿宝石召唤区交互锚点（对应路线 1/2/3）
## 路线编号以召唤区为准：1=西侧（x -671..-667）、2=中间（x -650..-646）、3=东侧（x -629..-625）
##
execute in minecraft:overworld run kill @e[type=interaction,tag=sunward.zone]
execute in minecraft:overworld run summon minecraft:interaction -668.5 -48 123.5 {width:5.0f,height:2.4f,response:true,Tags:["sunward.zone","sunward.zone.r1"]}
execute in minecraft:overworld run summon minecraft:interaction -647.5 -48 123.5 {width:5.0f,height:2.4f,response:true,Tags:["sunward.zone","sunward.zone.r2"]}
execute in minecraft:overworld run summon minecraft:interaction -626.5 -48 123.5 {width:5.0f,height:2.4f,response:true,Tags:["sunward.zone","sunward.zone.r3"]}
