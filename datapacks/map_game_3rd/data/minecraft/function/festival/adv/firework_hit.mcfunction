##
## 节日游戏：进度触发——玩家被烟花命中（执行者 = 受害者）
## 进度 JSON 已过滤：damage.type=fireworks、source_entity 为其他 party 玩家（distance 排除自伤）
## 先撤销进度保证每次命中都可再次触发
##
advancement revoke @s only festival/firework_hit
function minecraft:festival/firework/hit
