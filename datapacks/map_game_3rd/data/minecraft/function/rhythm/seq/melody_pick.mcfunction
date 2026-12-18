##
## 节奏回响：在 0..max 范围内随机挑选一条预制旋律（宏，参数 max 来自 storage rhythm:temp melody_pick）
##
$execute store result score rhythm.gen.mpick board run random value 0..$(max)
