execute unless entity @a[tag=pillar.swap.pending] run return 0

tag @a[tag=pillar.swap.pending] remove pillar.swap.a
tag @a[tag=pillar.swap.pending] remove pillar.swap.b
tag @a[tag=pillar.swap.pending,limit=1,sort=random] add pillar.swap.a
tag @a[tag=pillar.swap.a] remove pillar.swap.pending

# 只剩 1 人时留在原地
execute unless entity @a[tag=pillar.swap.pending] run return 0
tag @a[tag=pillar.swap.pending,limit=1,sort=random] add pillar.swap.b
tag @a[tag=pillar.swap.b] remove pillar.swap.pending

# 用临时 marker 记录 A 的旧位置，然后交换 A、B 的位置
execute as @a[tag=pillar.swap.a,limit=1] at @s run summon marker ~ ~ ~ {Tags:["pillar.swap.tmp"]}
tp @a[tag=pillar.swap.a,limit=1] @a[tag=pillar.swap.b,limit=1]
tp @a[tag=pillar.swap.b,limit=1] @e[type=marker,tag=pillar.swap.tmp,limit=1]
kill @e[type=marker,tag=pillar.swap.tmp]
tag @a[tag=pillar.swap.a] remove pillar.swap.a
tag @a[tag=pillar.swap.b] remove pillar.swap.b
function minecraft:pillar/event/swap/loop
