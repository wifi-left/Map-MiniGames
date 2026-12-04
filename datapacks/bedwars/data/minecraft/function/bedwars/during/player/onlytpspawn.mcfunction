# 起床战争：根据当前地图配置传送队伍出生点
# 配置由 resets/start 写入 bedwars:points current.spawns.<队>
execute if entity @s[team=bw.yellow] if data storage bedwars:points current.spawns.yellow run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.yellow
execute if entity @s[team=bw.yellow] if data storage bedwars:points current.spawns.yellow run return 1
execute if entity @s[team=bw.blue] if data storage bedwars:points current.spawns.blue run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.blue
execute if entity @s[team=bw.blue] if data storage bedwars:points current.spawns.blue run return 1
execute if entity @s[team=bw.green] if data storage bedwars:points current.spawns.green run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.green
execute if entity @s[team=bw.green] if data storage bedwars:points current.spawns.green run return 1
execute if entity @s[team=bw.red] if data storage bedwars:points current.spawns.red run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.red
execute if entity @s[team=bw.red] if data storage bedwars:points current.spawns.red run return 1
execute if entity @s[team=bw.orange] if data storage bedwars:points current.spawns.orange run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.orange
execute if entity @s[team=bw.orange] if data storage bedwars:points current.spawns.orange run return 1
execute if entity @s[team=bw.black] if data storage bedwars:points current.spawns.black run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.black
execute if entity @s[team=bw.black] if data storage bedwars:points current.spawns.black run return 1
execute if entity @s[team=bw.white] if data storage bedwars:points current.spawns.white run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.white
execute if entity @s[team=bw.white] if data storage bedwars:points current.spawns.white run return 1
execute if entity @s[team=bw.pink] if data storage bedwars:points current.spawns.pink run function bedwars/resets/points/tp_spawn with storage bedwars:points current.spawns.pink
execute if entity @s[team=bw.pink] if data storage bedwars:points current.spawns.pink run return 1
