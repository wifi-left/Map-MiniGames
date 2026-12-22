# 蹴鞠：召唤固定无敌球门铁傀儡
execute in overworld run kill @e[type=iron_golem,tag=cuju.goal]
# 红队球门（z=-222，由队伍B/红队防守）
execute in overworld run summon iron_golem 975 -55 -222 {Tags:["cuju.goal","cuju.goal.red"],NoAI:1b,Invulnerable:1b,Glowing:1b,Silent:1b,PersistenceRequired:1b,PlayerCreated:1b,DeathLootTable:"minecraft:empty"}
execute in overworld run summon iron_golem 985 -56 -222 {Tags:["cuju.goal","cuju.goal.red"],NoAI:1b,Invulnerable:1b,Glowing:1b,Silent:1b,PersistenceRequired:1b,PlayerCreated:1b,DeathLootTable:"minecraft:empty"}
execute in overworld run summon iron_golem 995 -55 -222 {Tags:["cuju.goal","cuju.goal.red"],NoAI:1b,Invulnerable:1b,Glowing:1b,Silent:1b,PersistenceRequired:1b,PlayerCreated:1b,DeathLootTable:"minecraft:empty"}
# 蓝队球门（z=-124，由队伍A/蓝队防守）
execute in overworld run summon iron_golem 995 -55 -124 {Tags:["cuju.goal","cuju.goal.blue"],NoAI:1b,Invulnerable:1b,Glowing:1b,Silent:1b,PersistenceRequired:1b,PlayerCreated:1b,DeathLootTable:"minecraft:empty"}
execute in overworld run summon iron_golem 985 -56 -124 {Tags:["cuju.goal","cuju.goal.blue"],NoAI:1b,Invulnerable:1b,Glowing:1b,Silent:1b,PersistenceRequired:1b,PlayerCreated:1b,DeathLootTable:"minecraft:empty"}
execute in overworld run summon iron_golem 975 -55 -124 {Tags:["cuju.goal","cuju.goal.blue"],NoAI:1b,Invulnerable:1b,Glowing:1b,Silent:1b,PersistenceRequired:1b,PlayerCreated:1b,DeathLootTable:"minecraft:empty"}