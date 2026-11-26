scoreboard players set #inpl practice 0
execute if score terrain settings matches 1 if score cur_bastion_no_t practice = bastion_type bastion.temp if score cur_rotation_no_t practice = bastion_rotation bastion.temp if score cur_floor_no_t practice = practice_floor settings run scoreboard players set #inpl practice 1
execute if score terrain settings matches 1 if score #inpl practice matches 0 positioned 0 128 0 run function practice:_start/terrain/clear_bastion
execute if score terrain settings matches 1 if score #inpl practice matches 1 positioned 0 128 0 run function lbp_ext:fast/inpl/clean
execute if score terrain settings matches 1 if score #inpl practice matches 0 positioned 0 127 0 run function practice:_start/terrain/place_floor

execute if score terrain settings matches 0 run function practice:_start/terrain/remove_lava

execute if score units_left_rampart bastion.settings matches 3 run function practice:_start/units_left_rampart_override
execute if score treasure_center bastion.settings matches 4 run function practice:_start/treasure_center_override
execute if score treasure_wall bastion.settings matches 3 run function practice:_start/treasure_wall_override
execute if score stables_left_rampart bastion.settings matches 3 run function practice:_start/stables_left_rampart_override
execute if score stables_middle_rampart bastion.settings matches 3 run function practice:_start/stables_middle_rampart_override
execute if score stables_right_rampart bastion.settings matches 3 run function practice:_start/stables_right_rampart_override
execute if score stables_guarantee_good_gap bastion.settings matches 0 run function practice:_start/stables_gap_override
execute if score stables_guarantee_triple bastion.settings matches 1 run function practice:_start/stables_rampart_override
execute if score bridge_guarantee_triple bastion.settings matches 1 run function practice:_start/bridge_override

scoreboard players set #t2_pend practice 0
execute if score terrain settings matches 0 if score bastion_type bastion.temp matches 3 run scoreboard players set #t2_pend practice 1
execute if score terrain settings matches 0 if score bastion_type bastion.temp matches 3 run function bastionbuilder:internal/pre_place
execute if score terrain settings matches 0 if score bastion_type bastion.temp matches 3 positioned ~ 32 ~ align xyz positioned ~0.5 ~ ~0.5 run function lbp_ext:fast/treasure/gen_p1
execute if score terrain settings matches 0 if score bastion_type bastion.temp matches 3 run schedule function practice:_start/post_load_t2 1t

execute if score terrain settings matches 0 unless score bastion_type bastion.temp matches 3 positioned ~ 32 ~ run function bastionbuilder:generate
execute if score terrain settings matches 1 positioned 0 128 0 run function bastionbuilder:generate
scoreboard players set #inpl practice 0

execute unless score #t2_pend practice matches 1 run function practice:_start/post_load_finish
