##
## 洞洞墙：按当前墙格标记重建整面墙并重置到起点 z=252（不做 clone、不改真实方块）
##
function minecraft:hole/wall/clear
scoreboard players operation hole.wall.z board = hole.cfg.wall_start board
function minecraft:hole/wall/set_color
function minecraft:hole/wall/build with storage minecraft:hole wallcolor
