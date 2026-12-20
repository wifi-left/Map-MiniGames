##
## 兽圈争霸：共享配置数据（由 map_main/setup 每次 reload 调用）
## 坐标、生成点、怪物池与数值初始值集中在此维护；只补默认值，避免 /reload 覆盖进行中的对局或告示牌设置。
##
scoreboard players add ranch.state state 0

# 告示牌可循环的阶段时长（秒）：阶段一 60/90/120/180（默认90）；阶段二 60/120/180/240（默认120）
execute unless score ranch.p1.limit board matches 60 unless score ranch.p1.limit board matches 90 unless score ranch.p1.limit board matches 120 unless score ranch.p1.limit board matches 180 run scoreboard players set ranch.p1.limit board 90
execute unless score ranch.p2.limit board matches 60 unless score ranch.p2.limit board matches 120 unless score ranch.p2.limit board matches 180 unless score ranch.p2.limit board matches 240 run scoreboard players set ranch.p2.limit board 120

# 玩法数值配置（默认值；只补缺失，保留手动修改）
execute unless score ranch.cfg.min_players board matches 2.. run scoreboard players set ranch.cfg.min_players board 2
execute unless score ranch.cfg.prep_seconds board matches 1.. run scoreboard players set ranch.cfg.prep_seconds board 5
execute unless score ranch.cfg.min_mobs board matches 1.. run scoreboard players set ranch.cfg.min_mobs board 10
execute unless score ranch.cfg.max_mobs board matches 1.. run scoreboard players set ranch.cfg.max_mobs board 20
execute unless score ranch.cfg.spawn_interval board matches 1.. run scoreboard players set ranch.cfg.spawn_interval board 20
execute unless score ranch.cfg.provoke_interval board matches 1.. run scoreboard players set ranch.cfg.provoke_interval board 40
execute unless score ranch.cfg.knockdown_ticks board matches 1.. run scoreboard players set ranch.cfg.knockdown_ticks board 60
execute unless score ranch.cfg.protect_ticks board matches 0.. run scoreboard players set ranch.cfg.protect_ticks board 20
# 玩家被怪物命中固定扣 2 点（1 颗心）：Health 按 ×100 存入临时计分，200 = 2.0 点；Health ≤ 2.0 时先转击倒避免真死
execute unless score ranch.cfg.hit_hp board matches 1.. run scoreboard players set ranch.cfg.hit_hp board 200

# 坐标集中配置（overworld）
data modify storage ranch:config lobby set value {x:-503,y:-45,z:541,yaw:0,pitch:0}
data modify storage ranch:config p1_spawn.red set value {x:-557,y:-58,z:621,yaw:-90,pitch:0}
data modify storage ranch:config p1_spawn.blue set value {x:-520,y:-58,z:621,yaw:90,pitch:0}
data modify storage ranch:config p1_spec set value {x:-538.5d,y:-46,z:615,yaw:0,pitch:0}
data modify storage ranch:config p2_spawn.red set value {x:-509,y:-56,z:555,yaw:90,pitch:0}
data modify storage ranch:config p2_spawn.blue set value {x:-553,y:-56,z:555,yaw:-90,pitch:0}
data modify storage ranch:config p2_spec set value {x:-530.5d,y:-49,z:555.5d,yaw:0,pitch:0}
data modify storage ranch:config p2_release.red set value {x:-516,y:-62,z:555}
data modify storage ranch:config p2_release.blue set value {x:-546,y:-62,z:555}

# 捕获区：中心半径 r=3，脚下 ~ ~-1 ~ 与 ~ ~-2 ~ 为对应矿物块
data modify storage ranch:config capture.red set value {x:-557,y:-62,z:615,r:3,block:"minecraft:gold_block"}
data modify storage ranch:config capture.blue set value {x:-520,y:-62,z:615,r:3,block:"minecraft:emerald_block"}

# 区域边界（最小值 + dx/dy/dz；兽圈 x -575..-502、y -64..-48、z 597..633；竞技场 x -557..-504、y -64..-51、z 529..582）
data modify storage ranch:config p1_bounds set value {min_x:-575,min_y:-64,min_z:597,dx:73,dy:16,dz:36}
data modify storage ranch:config p2_bounds set value {min_x:-557,min_y:-64,min_z:529,dx:53,dy:13,dz:53}

# 40 个怪物生成点（全部 y=-58）
data modify storage ranch:config spawn_points set value []
data modify storage ranch:config spawn_points append value {x:-538,y:-58,z:609}
data modify storage ranch:config spawn_points append value {x:-538,y:-58,z:605}
data modify storage ranch:config spawn_points append value {x:-538,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-540,y:-58,z:606}
data modify storage ranch:config spawn_points append value {x:-540,y:-58,z:613}
data modify storage ranch:config spawn_points append value {x:-540,y:-58,z:618}
data modify storage ranch:config spawn_points append value {x:-539,y:-58,z:624}
data modify storage ranch:config spawn_points append value {x:-540,y:-58,z:629}
data modify storage ranch:config spawn_points append value {x:-547,y:-58,z:631}
data modify storage ranch:config spawn_points append value {x:-553,y:-58,z:631}
data modify storage ranch:config spawn_points append value {x:-556,y:-58,z:631}
data modify storage ranch:config spawn_points append value {x:-563,y:-58,z:630}
data modify storage ranch:config spawn_points append value {x:-569,y:-58,z:625}
data modify storage ranch:config spawn_points append value {x:-572,y:-58,z:621}
data modify storage ranch:config spawn_points append value {x:-572,y:-58,z:615}
data modify storage ranch:config spawn_points append value {x:-572,y:-58,z:610}
data modify storage ranch:config spawn_points append value {x:-572,y:-58,z:605}
data modify storage ranch:config spawn_points append value {x:-570,y:-58,z:601}
data modify storage ranch:config spawn_points append value {x:-564,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-559,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-552,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-546,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-540,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-533,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-527,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-521,y:-58,z:599}
data modify storage ranch:config spawn_points append value {x:-515,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-510,y:-58,z:600}
data modify storage ranch:config spawn_points append value {x:-505,y:-58,z:604}
data modify storage ranch:config spawn_points append value {x:-505,y:-58,z:610}
data modify storage ranch:config spawn_points append value {x:-505,y:-58,z:616}
data modify storage ranch:config spawn_points append value {x:-505,y:-58,z:622}
data modify storage ranch:config spawn_points append value {x:-505,y:-58,z:627}
data modify storage ranch:config spawn_points append value {x:-510,y:-58,z:629}
data modify storage ranch:config spawn_points append value {x:-515,y:-58,z:630}
data modify storage ranch:config spawn_points append value {x:-522,y:-58,z:630}
data modify storage ranch:config spawn_points append value {x:-527,y:-58,z:629}
data modify storage ranch:config spawn_points append value {x:-532,y:-58,z:629}
data modify storage ranch:config spawn_points append value {x:-538,y:-58,z:629}
data modify storage ranch:config spawn_points append value {x:-541,y:-58,z:629}

# 怪物池（敌对 + 中立；不含末影人；与 ranch/spawn/one 的随机分支保持一致）
data modify storage ranch:config mobs set value ["minecraft:zombie","minecraft:skeleton","minecraft:spider","minecraft:creeper","minecraft:witch","minecraft:hoglin","minecraft:drowned","minecraft:stray","minecraft:wolf","minecraft:polar_bear","minecraft:wither_skeleton","minecraft:zombified_piglin","minecraft:husk","minecraft:bogged","minecraft:cave_spider","minecraft:zoglin","minecraft:ravager","minecraft:pillager","minecraft:vindicator","minecraft:iron_golem","minecraft:llama","minecraft:goat","minecraft:zombie_villager","minecraft:parched","minecraft:frostbite","minecraft:endermite","minecraft:illusioner"]
