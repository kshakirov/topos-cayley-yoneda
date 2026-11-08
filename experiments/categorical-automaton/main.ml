let () =
  let space = Space.create 4096 in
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
  print_endline "Address links verified."
