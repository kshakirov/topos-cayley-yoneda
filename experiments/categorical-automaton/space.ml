open Bigarray

type t = {
  memory : (int, int8_unsigned_elt, c_layout) Array1.t;
  mutable next : int;
}

let create size =
  if size < 0 then invalid_arg "Space.create";
  { memory = Array1.create int8_unsigned c_layout size; next = 0 }

let alloc space size =
  if size < 0 || size > Array1.dim space.memory - space.next then
    invalid_arg "Space.alloc";
  let address = space.next in
  space.next <- address + size;
  address

let check space address size =
  if address < 0 || size < 0 || address > space.next ||
     size > space.next - address then invalid_arg "Space.bounds"

let write_u32 space address value =
  check space address 4;
  if value < 0 || Int64.of_int value > 0xffff_ffffL then
    invalid_arg "Space.write_u32";
  for i = 0 to 3 do
    Array1.set space.memory (address + i) ((value lsr (8 * i)) land 0xff)
  done

let read_u32 space address =
  check space address 4;
  let v = ref 0 in
  for i = 0 to 3 do
    v := !v lor (Array1.get space.memory (address + i) lsl (8 * i))
  done;
  !v
