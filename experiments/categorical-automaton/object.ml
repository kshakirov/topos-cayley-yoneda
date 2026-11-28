type cat_object = { data_addr : int ; next_morphism_addr : int }

let data_addr_size = 4
let next_morphism_size =4

let create space data_addr next_morphism_addr =
  let d_a  = Space.alloc space data_addr_size  in
  let n_m_a = Space.alloc space next_morphism_size in 
  Space.write_u32  space d_a data_addr;
  Space.write_u32 space n_m_a next_morphism_addr;
  d_a 

    
