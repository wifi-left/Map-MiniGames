## 你宁愿 A 组跳过当前小游戏：清除本组等待重试排程，走本组结束回调并触发状态检测；不重置游戏状态
schedule clear minecraft:small_games/total/wur/startgame/a
function minecraft:small_games/total/wur/call_back/a
function minecraft:small_games/total/next_game_trigger
