execute if score stables_guarantee_good_gap bastion.settings matches 0 run function practice:_start/stables_gap_restore
execute if score stables_guarantee_triple bastion.settings matches 1 run function practice:_start/stables_rampart_restore
execute if score bridge_guarantee_triple bastion.settings matches 1 run function practice:_start/bridge_restore
execute if score orig_treasure_center bastion.temp matches 0..4 run scoreboard players operation treasure_center bastion.settings = orig_treasure_center bastion.temp
execute if score orig_treasure_center bastion.temp matches 0..4 run scoreboard players reset orig_treasure_center bastion.temp
execute if score orig_treasure_wall bastion.temp matches 0..3 run scoreboard players operation treasure_wall bastion.settings = orig_treasure_wall bastion.temp
execute if score orig_treasure_wall bastion.temp matches 0..3 run scoreboard players reset orig_treasure_wall bastion.temp
execute if score orig_left_rampart bastion.temp matches 0..3 run scoreboard players operation units_left_rampart bastion.settings = orig_left_rampart bastion.temp
execute if score orig_left_rampart bastion.temp matches 0..3 run scoreboard players reset orig_left_rampart bastion.temp
execute if score orig_c_stables_left_rampart bastion.temp matches 0..3 run scoreboard players operation stables_left_rampart bastion.settings = orig_c_stables_left_rampart bastion.temp
execute if score orig_c_stables_left_rampart bastion.temp matches 0..3 run scoreboard players operation s_s_left_rampart bastion.temp = orig_c_stables_left_rampart bastion.temp
execute if score orig_c_stables_left_rampart bastion.temp matches 0..3 run scoreboard players reset orig_c_stables_left_rampart bastion.temp
execute if score orig_c_stables_middle_rampart bastion.temp matches 0..3 run scoreboard players operation stables_middle_rampart bastion.settings = orig_c_stables_middle_rampart bastion.temp
execute if score orig_c_stables_middle_rampart bastion.temp matches 0..3 run scoreboard players operation s_s_middle_rampart bastion.temp = orig_c_stables_middle_rampart bastion.temp
execute if score orig_c_stables_middle_rampart bastion.temp matches 0..3 run scoreboard players reset orig_c_stables_middle_rampart bastion.temp
execute if score orig_c_stables_right_rampart bastion.temp matches 0..3 run scoreboard players operation stables_right_rampart bastion.settings = orig_c_stables_right_rampart bastion.temp
execute if score orig_c_stables_right_rampart bastion.temp matches 0..3 run scoreboard players operation s_s_right_rampart bastion.temp = orig_c_stables_right_rampart bastion.temp
execute if score orig_c_stables_right_rampart bastion.temp matches 0..3 run scoreboard players reset orig_c_stables_right_rampart bastion.temp

execute if score terrain settings matches 1 run scoreboard players operation cur_bastion_no_t practice = bastion_type bastion.temp
execute if score terrain settings matches 1 run scoreboard players operation cur_rotation_no_t practice = bastion_rotation bastion.temp
execute if score terrain settings matches 1 run scoreboard players operation cur_floor_no_t practice = practice_floor settings

execute as @e[tag=chunk_aligned, limit=1] store result score #is_centered practice run data get entity @s Pos[0] 2
scoreboard players set #two practice 2
scoreboard players operation #is_centered practice %= #two practice
execute unless score #is_centered practice matches 0 run execute positioned ~ ~0.5 ~ run function practice:_start/place_spawnpoints
execute if score #is_centered practice matches 0 run execute positioned ~0.5 ~0.5 ~0.5 run function practice:_start/place_spawnpoints

execute if score units_lava settings matches 0..1 run function practice:_start/terrain/flood_bastion
execute as @a at @s run function practice:_start/teleport_to_spawnpoint
execute if score terrain settings matches 0 if score piedar settings matches 1.. run function practice:piedar/place

scoreboard players set #save_step practice 7
scoreboard players set #need_gloot practice 0
execute if score rerun_terrain settings matches 0 run scoreboard players set #save_step practice -1
execute if score rerun_terrain settings matches 0 if score guarantee_loot bastion.settings matches 1 run scoreboard players set #need_gloot practice 1
execute unless score rerun_terrain settings matches 0 if score guarantee_loot bastion.settings matches 1 run function lbp_ext:guarantee_loot/run

execute as @a run function practice:_start/movement_detection/set_home
scoreboard players reset @a jumps
execute if score id_piglins bastion.settings matches 1.. run function practice:_start/id_piglins

execute if score has_carpet practice matches 0 run function practice:_start/wait_for_movement/standard
execute if score has_carpet practice matches 1 run function practice:_start/wait_for_movement/warp
