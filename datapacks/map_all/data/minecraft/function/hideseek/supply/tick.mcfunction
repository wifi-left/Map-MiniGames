##
## 躲猫猫：补给点每秒钟探测（玩家靠近补给箱 2 格内且本阶段还没领过 → 领取）
## 每个点位对每个玩家每阶段可独立领取 1 件，支持 64 人。
##
execute if data storage hideseek:map caches[0] run function hideseek/supply/probe_one with storage hideseek:map caches[0]
execute if data storage hideseek:map caches[1] run function hideseek/supply/probe_one with storage hideseek:map caches[1]
execute if data storage hideseek:map caches[2] run function hideseek/supply/probe_one with storage hideseek:map caches[2]
execute if data storage hideseek:map caches[3] run function hideseek/supply/probe_one with storage hideseek:map caches[3]
execute if data storage hideseek:map caches[4] run function hideseek/supply/probe_one with storage hideseek:map caches[4]
execute if data storage hideseek:map caches[5] run function hideseek/supply/probe_one with storage hideseek:map caches[5]
execute if data storage hideseek:map caches[6] run function hideseek/supply/probe_one with storage hideseek:map caches[6]
execute if data storage hideseek:map caches[7] run function hideseek/supply/probe_one with storage hideseek:map caches[7]
