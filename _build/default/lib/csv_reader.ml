(* --- CSV Reader --- *)

let parse_bool = function
  | "true"  -> true
  | "false" -> false
  | s -> failwith ("Invalid bool: " ^ s)

let parse_prices s =
  String.split_on_char ',' s
  |> List.map String.trim
  |> List.map float_of_string

let parse_line line =
  match String.split_on_char ',' line with
  | name :: prices_raw :: pe :: debt :: retail :: narrative :: _ ->
    let prices_str = String.concat "," 
      (String.split_on_char '"' prices_raw |> List.filter (fun s -> s <> "")) in
    Bubble.{
      name          = String.trim name;
      prices        = parse_prices prices_str;
      pe_ratio      = Some (float_of_string (String.trim pe));
      debt_funded   = parse_bool (String.trim debt);
      retail_frenzy = parse_bool (String.trim retail);
      narrative_hype= parse_bool (String.trim narrative);
    }
  | _ -> failwith ("Could not parse line: " ^ line)

let load_csv filename =
  let ic = open_in filename in
  let _header = input_line ic in  (* skip header row *)
  let rec read_lines acc =
    match input_line ic with
    | line -> read_lines (parse_line line :: acc)
    | exception End_of_file -> close_in ic; List.rev acc
  in
  read_lines []