execute if score bastion settings matches 0 run scoreboard players set max bastion.rng 4
execute if score bastion settings matches 0 run function bastionbuilder:internal/utils/rng/new_int
execute if score bastion settings matches 0 run scoreboard players operation bastion_type bastion.temp = out bastion.rng
execute if score bastion settings matches 1..4 run scoreboard players operation bastion_type bastion.temp = bastion settings
execute if score bastion settings matches 5 run function practice:_start/custom_pools_override

function practice:_start/get_rotation
function practice:_start/set_chunk_aligned_rotation

execute if score terrain settings matches 1 in the_nether run forceload remove all
execute if score terrain settings matches 1 run forceload add -64 -64 64 64
execute if score terrain settings matches 1 run function practice:_start/post_load_gen
execute if score terrain settings matches 0 run scoreboard players set #wc_ticks lbp_info 0
execute if score terrain settings matches 0 run function lbp_ext:fast/wait_chunks
