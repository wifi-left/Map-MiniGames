## 普通/桌游模式跳过当前小游戏：清除未执行的派对排程后触发 next_game_trigger；不重置游戏状态
schedule clear minecraft:small_games/total/next_game
schedule clear minecraft:small_games/total/get_random_game
schedule clear minecraft:small_games/total/ready_next_game
schedule clear minecraft:small_games/total/start_next_game
function minecraft:small_games/total/next_game_trigger
