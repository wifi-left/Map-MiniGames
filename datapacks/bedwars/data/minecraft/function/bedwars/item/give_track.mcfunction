# 参数 team / name / color（例：{team:"red",name:"红队",color:"red"}）
# 发对应队伍的追踪指南针；显示名为「追踪指南针 - 追踪<队伍>中」
$give @s compass[max_stack_size=1,custom_name=[{text:"追踪指南针",color:"aqua",italic:false},{text:" - 追踪",color:"gray",italic:false},{text:"$(name)",color:"$(color)",italic:false},{text:"中",color:"gray",italic:false}],lore=["§7拿在手上时，行动栏显示最近的$(name)玩家的距离、名称与队伍"],custom_data={bw_track:"$(team)",bw_track_item:1b}] 1
