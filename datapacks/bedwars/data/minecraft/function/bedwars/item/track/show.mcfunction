# 追踪指南针：更新持有者的行动栏（参数 team / label，例：{team:"red",label:"§c红队"}）
# 由 second_game 每秒调用一次；只在执行者（持有者）位置执行
# 找该队最近的存活玩家（排除自己），显示：队伍 / 名称 / 距离
tag @e[tag=bw.track.target] remove bw.track.target
tag @e[tag=bw.track.holder] remove bw.track.holder
tag @s add bw.track.holder

$tag @a[team=bw.$(team),tag=bw.play,tag=!bw.track.holder,sort=nearest,limit=1] add bw.track.target
$execute unless entity @e[tag=bw.track.target,limit=1] run title @s actionbar ["$(label) §7- §f无人在线"]
execute if entity @e[tag=bw.track.target,limit=1] run function minecraft:bedwars/item/track/distance
$execute if entity @e[tag=bw.track.target,limit=1] run title @s actionbar ["$(label) §f",{"selector":"@e[tag=bw.track.target,limit=1]"},{"text":" §a"},{"score":{"name":"bw.track.dist","objective":"board"}},{"text":"m"}]

tag @e[tag=bw.track.target] remove bw.track.target
tag @s remove bw.track.holder
