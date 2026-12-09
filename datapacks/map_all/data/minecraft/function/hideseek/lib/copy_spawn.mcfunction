##
## 躲猫猫：按 storage hideseek:tmp.i 把对应出生点复制到 hideseek:tmp.pos
## 供 ani_spawn 的宏调用
##
$data modify storage hideseek:tmp pos set from storage hideseek:map spawns[$(i)]
