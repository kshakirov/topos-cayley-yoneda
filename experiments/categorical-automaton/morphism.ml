
type morphism = Space.t -> int -> int -> unit

let morphism_size = 12

type morphism_space =
  {
    source_addr : Int32.t ;
    target_addr : Int32.t;
    morphism_id : Int32.t;
  }


let create_morphism space func_table func addr_src addr_dst =
  let addr = Space.alloc space morphism_size in
  let func_id = Dynarray.length func_table in
  Dynarray.add_last func_table func;
  Space.write_u32 space addr addr_src;
  Space.write_u32 space (addr + 4) addr_dst;
  Space.write_u32 space (addr + 8) func_id;
  Space.write_u32 space (addr_src + 4) addr
  
  
let apply_morphism space func_table cat_object =
  let morphism_addr = Space.read_u32  space (cat_object + 4) in
  let dst_addr = Space.read_u32 space (morphism_addr + 4) in
  let func_id = Space.read_u32 space (morphism_addr + 8) in
  let func = Dynarray.get  func_table func_id in
  func space cat_object dst_addr

let get_morphism_dst space morph_addr =
  Space.read_u32 space (morph_addr + 4)


  
