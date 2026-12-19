type t = { data : int ; next_morphism_addr : int }

let data_addr_size = 4
let next_morphism_size =4
let cat_object_size = 8
let create space =
  let d_a  = Space.alloc space cat_object_size  in
  d_a 

let add_morphism_addr space obj_addr morphism_addr =
  Space.write_u32 space (obj_addr + 4) morphism_addr

let add_data space  obj_addr data =
  Space.write_u32 space obj_addr data 

let read_obj space addr =
  let o_a = Space.read_u32 space addr in
  let m_a = Space.read_u32 space (addr + 4) in
  {data = o_a; next_morphism_addr = m_a}
