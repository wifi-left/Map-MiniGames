##
## 节奏回响：共享配置数据（由 map_main/setup 每次 reload 调用）
## 初始值集中在此维护；只补默认值，避免 /reload 覆盖进行中的对局或手动配置。
##

# 状态计分项确保存在（不重置已进行中的状态）
scoreboard players add rhythm.state state 0

# 对局参数配置（board 计分项，仅缺失时写默认值）
execute unless score rhythm.cfg.min_len board matches 1.. run scoreboard players set rhythm.cfg.min_len board 2
execute unless score rhythm.cfg.max_len board matches 1.. run scoreboard players set rhythm.cfg.max_len board 10
execute unless score rhythm.cfg.beat board matches 1.. run scoreboard players set rhythm.cfg.beat board 15
execute unless score rhythm.cfg.beat_step board matches 0.. run scoreboard players set rhythm.cfg.beat_step board 2
execute unless score rhythm.cfg.title_wait board matches 0.. run scoreboard players set rhythm.cfg.title_wait board 40
execute unless score rhythm.cfg.prep board matches 1.. run scoreboard players set rhythm.cfg.prep board 20
execute unless score rhythm.cfg.prepare board matches 1.. run scoreboard players set rhythm.cfg.prepare board 100
# 配置版本迁移：
# v2：旧世界默认复现限时 60/24 升级为 100/40（5 秒 / 2 秒每音）
# v3：旧世界默认播放间隔 10 升级为 15（0.75 秒/音）
execute unless score rhythm.cfg.ver board matches 2.. run scoreboard players set rhythm.cfg.min_input board 100
execute unless score rhythm.cfg.ver board matches 2.. run scoreboard players set rhythm.cfg.input_per_note board 40
execute unless score rhythm.cfg.ver board matches 3.. run scoreboard players set rhythm.cfg.beat board 15
execute unless score rhythm.cfg.ver board matches 3.. run scoreboard players set rhythm.cfg.ver board 3
execute unless score rhythm.cfg.min_input board matches 1.. run scoreboard players set rhythm.cfg.min_input board 100
execute unless score rhythm.cfg.input_per_note board matches 1.. run scoreboard players set rhythm.cfg.input_per_note board 40
execute unless score rhythm.cfg.result_hold board matches 1.. run scoreboard players set rhythm.cfg.result_hold board 40
execute unless score rhythm.cfg.over_hold board matches 1.. run scoreboard players set rhythm.cfg.over_hold board 100

# 8 个音符方块配置（下标 0..7 对应编号 1..8）
# y 为音符盒上方一格（音符盒在 y=-59，粒子生成在 y=-58）
data modify storage rhythm:config notes set value []
data modify storage rhythm:config notes append value {id:1,x:-448,y:-58,z:345,note:0,pitch:0.5,sound:"minecraft:block.note_block.harp",color:"red_concrete"}
data modify storage rhythm:config notes append value {id:2,x:-449,y:-58,z:345,note:2,pitch:0.561231,sound:"minecraft:block.note_block.harp",color:"orange_concrete"}
data modify storage rhythm:config notes append value {id:3,x:-450,y:-58,z:345,note:4,pitch:0.629961,sound:"minecraft:block.note_block.harp",color:"yellow_concrete"}
data modify storage rhythm:config notes append value {id:4,x:-451,y:-58,z:345,note:5,pitch:0.667420,sound:"minecraft:block.note_block.harp",color:"lime_concrete"}
data modify storage rhythm:config notes append value {id:5,x:-453,y:-58,z:345,note:7,pitch:0.749154,sound:"minecraft:block.note_block.harp",color:"cyan_concrete"}
data modify storage rhythm:config notes append value {id:6,x:-454,y:-58,z:345,note:9,pitch:0.840896,sound:"minecraft:block.note_block.harp",color:"blue_concrete"}
data modify storage rhythm:config notes append value {id:7,x:-455,y:-58,z:345,note:11,pitch:0.943874,sound:"minecraft:block.note_block.harp",color:"purple_concrete"}
data modify storage rhythm:config notes append value {id:8,x:-456,y:-58,z:345,note:12,pitch:1.0,sound:"minecraft:block.note_block.harp",color:"magenta_concrete"}

# 预制旋律池（8 音模板，音符编号 1..8 对应 F# 大调 do~高音 do；每轮 50% 概率随机选一条，按当前长度循环补齐）
data modify storage rhythm:config melodies set value []
data modify storage rhythm:config melodies append value {name:"小星星",notes:[1,1,5,5,6,6,5,4]}
data modify storage rhythm:config melodies append value {name:"两只老虎",notes:[1,2,3,1,1,2,3,1]}
data modify storage rhythm:config melodies append value {name:"欢乐颂",notes:[3,3,4,5,5,4,3,2]}
data modify storage rhythm:config melodies append value {name:"生日快乐",notes:[5,5,6,5,8,7,5,5]}
data modify storage rhythm:config melodies append value {name:"铃儿响叮当",notes:[3,3,3,3,3,3,5,1]}
data modify storage rhythm:config melodies append value {name:"茉莉花",notes:[3,5,6,1,1,6,5,6]}
data modify storage rhythm:config melodies append value {name:"U.N.オーエンは彼女なのか？",notes:[5,5,4,5,8,7,5,4]}
data modify storage rhythm:config melodies append value {name:"亡き王女の為のセプテット",notes:[5,5,4,5,6,5,4,3]}
data modify storage rhythm:config melodies append value {name:"Bad Apple!!",notes:[5,5,6,5,4,5,3,5]}
data modify storage rhythm:config melodies append value {name:"少女綺想曲 ～ Dream Battle",notes:[1,3,4,5,7,5,4,3]}
data modify storage rhythm:config melodies append value {name:"おてんば恋娘",notes:[1,1,2,3,2,1,7,1]}
data modify storage rhythm:config melodies append value {name:"恋色マスタースパーク",notes:[1,3,5,6,8,6,5,3]}
data modify storage rhythm:config melodies append value {name:"ネクロファンタジア",notes:[6,7,8,7,6,5,4,5]}
data modify storage rhythm:config melodies append value {name:"新年好",notes:[1,1,1,5,3,3,3,1]}
data modify storage rhythm:config melodies append value {name:"小蜜蜂",notes:[5,3,3,4,2,2,1,1]}
data modify storage rhythm:config melodies append value {name:"划小船",notes:[1,1,1,2,3,3,2,3]}
data modify storage rhythm:config melodies append value {name:"玛丽有只小羊羔",notes:[3,2,1,2,3,3,3,2]}
data modify storage rhythm:config melodies append value {name:"伦敦桥",notes:[5,6,5,4,3,3,4,5]}
data modify storage rhythm:config melodies append value {name:"摇篮曲",notes:[3,3,5,3,3,5,3,1]}
data modify storage rhythm:config melodies append value {name:"平安夜",notes:[5,6,5,3,2,3,5,6]}
data modify storage rhythm:config melodies append value {name:"卡农",notes:[1,5,6,4,3,2,1,5]}
data modify storage rhythm:config melodies append value {name:"致爱丽丝",notes:[3,2,3,2,3,7,5,4]}
data modify storage rhythm:config melodies append value {name:"土耳其进行曲",notes:[1,2,3,1,5,4,3,1]}
data modify storage rhythm:config melodies append value {name:"天鹅湖",notes:[6,8,7,6,5,4,3,4]}
data modify storage rhythm:config melodies append value {name:"千与千寻",notes:[1,2,3,5,3,2,1,7]}
data modify storage rhythm:config melodies append value {name:"天空之城",notes:[6,7,8,6,5,6,7,5]}
data modify storage rhythm:config melodies append value {name:"菊次郎的夏天",notes:[5,3,4,5,5,3,4,5]}
data modify storage rhythm:config melodies append value {name:"龙猫",notes:[2,3,5,3,2,1,2,3]}
data modify storage rhythm:config melodies append value {name:"哆啦A梦",notes:[5,5,3,5,6,5,3,2]}
data modify storage rhythm:config melodies append value {name:"蜡笔小新",notes:[1,3,5,1,5,3,2,1]}
data modify storage rhythm:config melodies append value {name:"西游记",notes:[5,5,6,5,3,1,2,3]}
data modify storage rhythm:config melodies append value {name:"葫芦娃",notes:[1,3,5,5,3,1,5,6]}
data modify storage rhythm:config melodies append value {name:"丢手绢",notes:[5,5,3,3,2,2,1,2]}
data modify storage rhythm:config melodies append value {name:"小螺号",notes:[1,3,5,3,2,1,2,3]}
data modify storage rhythm:config melodies append value {name:"卖报歌",notes:[5,3,5,3,5,5,6,5]}
data modify storage rhythm:config melodies append value {name:"让我们荡起双桨",notes:[5,3,2,1,2,3,5,3]}
data modify storage rhythm:config melodies append value {name:"小兔子乖乖",notes:[5,3,5,3,2,2,1,1]}
data modify storage rhythm:config melodies append value {name:"拔萝卜",notes:[5,5,6,5,5,3,2,1]}
data modify storage rhythm:config melodies append value {name:"读书郎",notes:[5,3,5,3,5,6,5,3]}
data modify storage rhythm:config melodies append value {name:"友谊地久天长",notes:[5,1,3,2,1,3,5,6]}
data modify storage rhythm:config melodies append value {name:"雪绒花",notes:[3,5,8,6,5,3,2,3]}
data modify storage rhythm:config melodies append value {name:"红河谷",notes:[1,2,3,1,1,6,5,1]}
data modify storage rhythm:config melodies append value {name:"竹取飛翔 ～ Lunatic Princess",notes:[1,2,3,5,6,8,6,5]}
data modify storage rhythm:config melodies append value {name:"幽雅に咲かせ、墨染の桜 ～ Border of Life",notes:[6,5,4,3,4,5,6,8]}
data modify storage rhythm:config melodies append value {name:"上海紅茶館 ～ Chinese Tea",notes:[1,2,3,5,3,2,1,6]}
data modify storage rhythm:config melodies append value {name:"月時計 ～ ルナ・ダイアル",notes:[5,4,5,6,8,6,5,4]}
data modify storage rhythm:config melodies append value {name:"彼岸帰航 ～ Riverside View",notes:[6,5,6,8,7,5,3,5]}
data modify storage rhythm:config melodies append value {name:"風神少女",notes:[1,3,4,5,6,5,4,3]}
data modify storage rhythm:config melodies append value {name:"神々が恋した幻想郷",notes:[5,6,8,7,6,5,3,2]}
data modify storage rhythm:config melodies append value {name:"神さびた古戦場 ～ Suwa Foughten Field",notes:[3,5,6,8,6,5,3,2]}
data modify storage rhythm:config melodies append value {name:"東方妖々夢 ～ Ancient Temple",notes:[5,6,8,6,5,3,2,3]}
data modify storage rhythm:config melodies append value {name:"広有射怪鳥事 ～ Till When?",notes:[1,3,4,5,6,5,3,2]}
data modify storage rhythm:config melodies append value {name:"アルティメットトゥルース",notes:[6,8,7,6,5,6,8,6]}
data modify storage rhythm:config melodies append value {name:"妖々跋扈",notes:[3,5,6,5,3,2,3,5]}
data modify storage rhythm:config melodies append value {name:"東方緋想天",notes:[1,3,5,7,8,7,5,3]}
data modify storage rhythm:config melodies append value {name:"有頂天変 ～ Wonderful Heaven",notes:[5,6,8,7,6,8,6,5]}
data modify storage rhythm:config melodies append value {name:"暮色蒼然",notes:[5,4,3,4,5,6,5,4]}
data modify storage rhythm:config melodies append value {name:"明日ハレの日、ケの昨日",notes:[3,4,5,6,8,6,5,4]}
data modify storage rhythm:config melodies append value {name:"稲田姫様に叱られるから",notes:[2,3,5,3,2,1,3,2]}
data modify storage rhythm:config melodies append value {name:"信仰は儚き人間の為に",notes:[5,6,8,6,5,3,2,5]}
data modify storage rhythm:config melodies append value {name:"御柱の墓場 ～ Grave of Being",notes:[6,5,4,5,6,8,6,5]}
data modify storage rhythm:config melodies append value {name:"少女が見た日本の原風景",notes:[1,5,6,8,6,5,3,1]}
data modify storage rhythm:config melodies append value {name:"月まで届け、不死の煙",notes:[5,6,8,7,6,5,3,5]}
data modify storage rhythm:config melodies append value {name:"ほおずきみたいに紅い魂",notes:[6,5,6,8,7,6,5,3]}
data modify storage rhythm:config melodies append value {name:"魔法少女達の百年祭",notes:[1,5,6,5,3,5,6,8]}
