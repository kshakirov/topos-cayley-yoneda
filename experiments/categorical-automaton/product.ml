(* All offsets are byte offsets into Space; integers are encoded as u32 LE. *)
type projection = { parent : int; target : int; morphism_id : int; next_morphism_addr: int }

let pair_size = 8
let projection_size = 16

let create space ~left_target ~right_target ~left_morphism ~right_morphism =
  let pair = Space.alloc space pair_size in
  let left = Space.alloc space projection_size in
  let right = Space.alloc space projection_size in
  Space.write_u32 space pair left;
  Space.write_u32 space (pair + 4) right;
  let write_projection address target morphism =
    Space.write_u32 space address pair;
    Space.write_u32 space (address + 4) target;
    Space.write_u32 space (address + 8) morphism
  in
  write_projection left left_target left_morphism;
  write_projection right right_target right_morphism;
  pair

let projection_addresses space pair =
  (Space.read_u32 space pair, Space.read_u32 space (pair + 4))

let read_projection space address =
  { parent = Space.read_u32 space address;
    target = Space.read_u32 space (address + 4);
    morphism_id = Space.read_u32 space (address + 8);
    next_morphism_addr = Space.read_u32 space (address + 12)
                  }
