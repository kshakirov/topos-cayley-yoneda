

type automaton_state =
  |ChooseMorphism
  |ApplyMorphism
  |Transit
  |End

type automaton_data =  {obj_addr : int; morphism_addr :int }


let rec run_automaton  (space : Space.t)  (data : automaton_data)  (state : automaton_state) func_table =
  match state with
  |ChooseMorphism ->
    let obj = Cat_object.read_obj space data.obj_addr  in 
    let m_addr = obj.next_morphism_addr in
    ( match m_addr with
      | 0 ->     run_automaton space data End  func_table
      |_ -> 
            run_automaton space {obj_addr= data.obj_addr; morphism_addr= m_addr} ApplyMorphism func_table
    )
  |ApplyMorphism ->
    Morphism.apply_morphism space func_table data.obj_addr;
   
    run_automaton space data Transit func_table
  |Transit ->
    let dst_obj = Morphism.get_morphism_dst space data.morphism_addr in
    run_automaton space {obj_addr= dst_obj; morphism_addr = data.morphism_addr} ChooseMorphism func_table
    
  |End -> 1

    
let morphism_square space  src  dst =
  let a = Space.read_u32 space src in 
  let result =  a * a in
  Printf.printf "result is %d  a = %d\n" result a;
  Space.write_u32 space dst result


  


let () =
  let space = Space.create 4096 in 
  let func_table = Dynarray.create() in
  let a = Cat_object.create  space  in
  let b = Cat_object.create  space  in

  Cat_object.add_data  space a 3;
  
  Morphism.create_morphism space func_table morphism_square  a b ;
  Morphism.apply_morphism space func_table a;
  let r = run_automaton space {obj_addr = a;morphism_addr = 0} ChooseMorphism func_table in
  Printf.printf "%d" r
      
    
