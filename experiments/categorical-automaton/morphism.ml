
type morphism = Space.t -> int -> int -> unit

let morphism_size = 12

type morphism_space =
  {
    source_addr : Int32.t ;
    target_addr : Int32.t;
    morphism_id : Int32.t;
  }


let create_morphism space func_table func obj_src addr_dst =
  let addr = Space.alloc space morphism_size in
  let func_id = Dynarray.length func_table in
  Dynarray.add_last func_table func;
  Space.write_u32 space addr obj_src;
  Space.write_u32 space (addr + 4) addr_dst;
  Space.write_u32 space (addr + 8) func_id;
  Space.write_u32 space (addr_dst + 4) addr;
  addr
  
  
    
  

  
