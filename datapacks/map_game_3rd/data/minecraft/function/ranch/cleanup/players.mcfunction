##
## 兽圈争霸：清理本游戏玩家的标签、计分项、武器与进度
## 仅清理仍在 ranch / ranch.red / ranch.blue 队伍的玩家，不触碰已移至 play.total 的玩家
##
execute as @a[team=ranch] run function minecraft:ranch/cleanup/one
execute as @a[team=ranch.red] run function minecraft:ranch/cleanup/one
execute as @a[team=ranch.blue] run function minecraft:ranch/cleanup/one
