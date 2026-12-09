##
## 躲猫猫 · 庄园之歌 配置
## 节点按空间分散排序：先启用前 K 个即可保证 3 个节点不会全挤在一侧
##
data modify storage hideseek:map name set value "庄园之歌"
data modify storage hideseek:map cacheblock set value "copper_chest"
data modify storage hideseek:map nodes set value [{x:409,y:-1,z:-355,id:1},{x:524,y:0,z:-383,id:2},{x:443,y:3,z:-371,id:3},{x:425,y:6,z:-334,id:4},{x:519,y:30,z:-328,id:5},{x:470,y:0,z:-393,id:6}]
data modify storage hideseek:map spawns set value [{x:399,y:0,z:-373},{x:398,y:0,z:-360},{x:399,y:6,z:-320},{x:407,y:0,z:-409},{x:400,y:2,z:-394},{x:402,y:3,z:-339},{x:412,y:8,z:-307},{x:424,y:0,z:-410},{x:425,y:2,z:-315},{x:440,y:0,z:-409},{x:437,y:0,z:-358},{x:442,y:0,z:-346},{x:460,y:0,z:-408},{x:458,y:1,z:-373},{x:456,y:11,z:-375},{x:455,y:1,z:-364},{x:463,y:11,z:-365},{x:462,y:11,z:-347},{x:458,y:0,z:-334},{x:461,y:6,z:-313},{x:474,y:1,z:-377},{x:470,y:11,z:-339},{x:481,y:0,z:-412},{x:484,y:1,z:-373},{x:486,y:11,z:-360},{x:484,y:0,z:-335},{x:484,y:5,z:-314},{x:497,y:2,z:-412},{x:500,y:0,z:-373},{x:501,y:0,z:-360},{x:501,y:0,z:-347},{x:500,y:0,z:-339},{x:522,y:0,z:-409},{x:524,y:0,z:-397},{x:524,y:0,z:-373},{x:523,y:0,z:-351},{x:532,y:0,z:-407},{x:536,y:0,z:-391},{x:539,y:0,z:-371},{x:539,y:0,z:-350},{x:540,y:0,z:-329},{x:528,y:4,z:-313}]
data modify storage hideseek:map caches set value [{x:406,y:0,z:-362},{x:406,y:0,z:-359},{x:431,y:0,z:-334},{x:446,y:1,z:-386},{x:465,y:3,z:-426},{x:487,y:6,z:-313}]
data modify storage hideseek:map hunter set value {x:470,y:2,z:-362}
data modify storage hideseek:map safe set value {x:470,y:2,z:-348}
data modify storage hideseek:map shrink set value {x:470,y:2,z:-362,enabled:0b}
scoreboard players set hide.spawncnt board 42
