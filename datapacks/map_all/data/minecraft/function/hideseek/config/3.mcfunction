##
## 躲猫猫 · 雪山 配置（play_rect 已按扩图后的白色雪地区域 170..305 / -618..-478）
##
data modify storage hideseek:map name set value "雪山"
data modify storage hideseek:map cacheblock set value "chest"
data modify storage hideseek:map nodes set value [{x:204,y:-32,z:-604,id:1},{x:289,y:3,z:-551,id:2},{x:264,y:-32,z:-601,id:3},{x:238,y:-31,z:-544,id:4},{x:278,y:-18,z:-524,id:5},{x:240,y:-12,z:-485,id:6}]
data modify storage hideseek:map spawns set value [{x:179,y:-31,z:-581},{x:191,y:-31,z:-561},{x:195,y:-32,z:-606},{x:195,y:-24,z:-503},{x:196,y:-32,z:-526},{x:197,y:-28,z:-604},{x:199,y:-20,z:-502},{x:212,y:-30,z:-533},{x:214,y:-31,z:-599},{x:233,y:-24,z:-506},{x:236,y:-24,z:-506},{x:248,y:-11,z:-488},{x:250,y:-7,z:-488},{x:250,y:0,z:-488},{x:253,y:2,z:-513},{x:273,y:15,z:-550},{x:283,y:-19,z:-588},{x:290,y:-7,z:-601},{x:290,y:2,z:-563}]
data modify storage hideseek:map caches set value [{x:193,y:-32,z:-526},{x:215,y:-31,z:-599},{x:232,y:-23,z:-520},{x:258,y:3,z:-520},{x:276,y:-32,z:-609},{x:278,y:10,z:-541},{x:251,y:-16,z:-490}]
data modify storage hideseek:map hunter set value {x:279,y:-32,z:-606}
data modify storage hideseek:map safe set value {x:200,y:-32,z:-561}
data modify storage hideseek:map shrink set value {x:220,y:-28,z:-564,enabled:0b}
scoreboard players set hide.spawncnt board 19
