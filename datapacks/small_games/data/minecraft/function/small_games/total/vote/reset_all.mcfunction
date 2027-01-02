## 重置全部跳过投票状态（每轮切换/派对结束调用）
function minecraft:small_games/total/vote/reset_single
function minecraft:small_games/total/vote/reset_a
function minecraft:small_games/total/vote/reset_b
scoreboard players reset @a total.skip
data modify storage minecraft:temp total_skip set value {}
