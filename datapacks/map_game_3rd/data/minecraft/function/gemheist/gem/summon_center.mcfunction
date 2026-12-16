$execute positioned $(x) $(y) $(z) run summon minecraft:item_display ~ ~0.5 ~ {Tags:["gemheist.gem","gemheist.gem.center"],item:{id:"minecraft:diamond",count:1},item_display:"fixed",billboard:"vertical",Glowing:1b,brightness:{sky:15,block:15}}
$summon minecraft:interaction $(x) $(y) $(z) {width:1,height:1,Tags:["gemheist.gem","gemheist.gem.center"],response:true}
