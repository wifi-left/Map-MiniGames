# 公共重置 API：按配置 id 启动一次区域复位
# 用法：function utils:reset/start {map:"mogu"}
# 配置表在 storage utils:reset maps.<id>，由调用方写入（起床战争见 bedwars/resets/config.mcfunction）
$data modify storage utils:reset current set from storage utils:reset maps.$(map)
# 地图没有单独写 game 时，使用公共游戏区域
execute unless data storage utils:reset current.game run data modify storage utils:reset current.game set from storage utils:reset game
function utils:reset/begin
