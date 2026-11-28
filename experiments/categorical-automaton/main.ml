
let morphism_add_pair space  p  y =
  let l,r = Product.projection_addresses space p in
  let pl =  Product.read_projection space l in
  let pr =  Product.read_projection space r in
  let result = Space.read_u32 space pl.target  + Space.read_u32 space pr.target in
  Space.write_u32 space y result


let apply_morphism space func_table cat_object =
  let morphism_addr = Space.read_u32  space (cat_object + 4) in
  let src_data = Space.read_u32 space cat_object in
  let dst_addr = Space.read_u32 space (morphism_addr + 4) in
  let func_id = Space.read_u32 space (morphism_addr + 8) in
  let func = Dynarray.get  func_table func_id in
  let result = func src_data in
  Space.write_u32 space dst_addr result
  
  
                           



let () =
  let space = Space.create 4096 in
  let func_table = Dynarray.create() in 
  (* Reserve two addressable example objects, each 4 bytes. *)
  let a = Space.alloc space 4 in
  let b = Space.alloc space 4 in
  Space.write_u32 space a 3;
  Space.write_u32 space b 5;
  let p = Product.create space
    ~left_target:a ~right_target:b ~left_morphism:10 ~right_morphism:11 in
  let l, r = Product.projection_addresses space p in
  let pl = Product.read_projection space l in
  let pr = Product.read_projection space r in
  assert (pl.parent = p && pr.parent = p);
  assert (pl.target = a && pr.target = b);
  assert (pl.morphism_id = 10 && pr.morphism_id = 11);
  assert (Space.read_u32 space pl.target = 3);
  assert (Space.read_u32 space pr.target = 5);
  Printf.printf "PAIR @%d; projections @%d, @%d; targets @%d, @%d\n" p l r a b;
  print_endline "Address links verified.";
  let result = Cat_object.create  space  in
  let morphism_add_pair_node =  Morphism.create_morphism space func_table morphism_add_pair p result in
  apply_morphism  space func_table result;

  Printf.printf "%d \n" morphism_add_pair_node
    

  
  
