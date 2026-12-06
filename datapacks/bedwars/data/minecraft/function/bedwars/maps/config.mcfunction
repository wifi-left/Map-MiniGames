# 起床战争：地图注册表（由 debug/scripts/bedwars/build_points.py 从 points.yaml 生成）
# 顺序 = 大厅地图选择器的顺序；teams = 该地图支持的最大队伍数（2 / 4 / 8）
# id 必须同时存在于 resets/config.mcfunction（区域复制）
# 不要直接修改本文件；改 debug/scripts/bedwars/points.yaml 后重新运行脚本

data modify storage bedwars:maps list set value [ {id:"mogu",name:"§c蘑菇岛",teams:4}, {id:"unnamed",name:"§b混乱纪元",teams:4}, {id:"space",name:"§2奇怪的环保太空船",teams:4}, {id:"special1",name:"§d迷途岛",teams:4}, {id:"glassworld",name:"§f玻璃世界",teams:4}, {id:"siheyuan",name:"§a四合院",teams:4}, {id:"shenjing",name:"§d樱花木船",teams:4}, {id:"dappled_forest",name:"§a斑驳森林",teams:8} ]

function bedwars/maps/rebuild
