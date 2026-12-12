
let morphism_square space  src  dst =
  let a = Space.read_u32 space src in 
  let result =  a * a in
  Printf.printf "result is %d  a = %d\n" result a;
  Space.write_u32 space dst result

(* let apply_morphism space func_table cat_object = *)
(*   let morphism_addr = Space.read_u32  space (cat_object + 4) in *)
(*   let dst_addr = Space.read_u32 space (morphism_addr + 4) in *)
(*   let func_id = Space.read_u32 space (morphism_addr + 8) in *)
(*   let func = Dynarray.get  func_table func_id in *)
(*   func space cat_object dst_addr  *)
  


let () =
  let space = Space.create 4096 in 
  let func_table = Dynarray.create() in 
  (* Reserve two addressable example objects, each 4 bytes. *)

  let a = Cat_object.create  space  in
  let b = Cat_object.create  space  in

  Cat_object.add_data  space a 3;
  
  Morphism.create_morphism space func_table morphism_square  a b ;
  Morphism.apply_morphism  space func_table a;

  Printf.printf "%d \n" (Space.read_u32 space b)

  
