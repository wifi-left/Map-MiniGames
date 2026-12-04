# 起床战争：生成各队伍的床标记与床方块（地图配置里没有的队伍会自动跳过）
execute if data storage bedwars:points current.beds.yellow run function bedwars/resets/points/bed with storage bedwars:points current.beds.yellow
execute if data storage bedwars:points current.beds.red run function bedwars/resets/points/bed with storage bedwars:points current.beds.red
execute if data storage bedwars:points current.beds.green run function bedwars/resets/points/bed with storage bedwars:points current.beds.green
execute if data storage bedwars:points current.beds.blue run function bedwars/resets/points/bed with storage bedwars:points current.beds.blue
execute if data storage bedwars:points current.beds.orange run function bedwars/resets/points/bed with storage bedwars:points current.beds.orange
execute if data storage bedwars:points current.beds.black run function bedwars/resets/points/bed with storage bedwars:points current.beds.black
execute if data storage bedwars:points current.beds.white run function bedwars/resets/points/bed with storage bedwars:points current.beds.white
execute if data storage bedwars:points current.beds.pink run function bedwars/resets/points/bed with storage bedwars:points current.beds.pink
