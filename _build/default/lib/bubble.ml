(* --- Types --- *)

type asset = {
  name         : string;
  prices       : float list;
  pe_ratio     : float option;
  debt_funded  : bool;
  retail_frenzy: bool;
  narrative_hype: bool;
}

type signal_result = {
  signal : string;
  fired  : bool;
  weight : int;
  reason : string;
}

type bubble_score = {
  asset_name  : string;
  total_score : int;
  max_score   : int;
  signals     : signal_result list;
  verdict     : string;
}

(* --- Helpers --- *)

let mean lst =
  let n = List.length lst in
  if n = 0 then 0.0
  else List.fold_left (+.) 0.0 lst /. float_of_int n

let std_dev lst =
  let m = mean lst in
  let variance =
    List.fold_left (fun acc x -> acc +. (x -. m) ** 2.0) 0.0 lst
    /. float_of_int (List.length lst)
  in
  sqrt variance

  (* --- Signals --- *)

let check_parabolic_move asset =
  let prices = asset.prices in
  if List.length prices < 5 then
    { signal = "Parabolic Price Move"; fired = false; weight = 3;
      reason = "Not enough price history." }
  else
    let m       = mean prices in
    let sd      = std_dev prices in
    let current = List.nth prices (List.length prices - 1) in
    let z_score = (current -. m) /. sd in
    let fired   = z_score > 2.0 in
    { signal = "Parabolic Price Move"; fired; weight = 3;
      reason = Printf.sprintf
        "Current price %.2f is %.2f std devs above mean (%.2f)." current z_score m }

        let check_valuation asset =
  match asset.pe_ratio with
  | None ->
    { signal = "Extreme Valuation (P/E)"; fired = false; weight = 3;
      reason = "No P/E ratio provided." }
  | Some pe ->
    let fired = pe > 35.0 in
    { signal = "Extreme Valuation (P/E)"; fired; weight = 3;
      reason = Printf.sprintf "P/E ratio is %.1f (danger threshold: >35)." pe }

let check_debt_fuel asset =
  { signal = "Debt-Fuelled Speculation"; fired = asset.debt_funded; weight = 3;
    reason =
      if asset.debt_funded then
        "Speculation is debt-fuelled — historically very dangerous."
      else
        "No signs of debt-fuelled speculation." }

let check_retail_frenzy asset =
  { signal = "Retail Investor Frenzy"; fired = asset.retail_frenzy; weight = 2;
    reason =
      if asset.retail_frenzy then
        "Major retail surge — often marks late-stage euphoria."
      else
        "No unusual retail frenzy." }

let check_narrative asset =
  { signal = "Narrative Hype"; fired = asset.narrative_hype; weight = 1;
    reason =
      if asset.narrative_hype then
        "'This time is different' narrative is widespread."
      else
        "No dominant speculative narrative." }

        (* --- Scoring --- *)

let score_asset asset =
  let signals = [
    check_parabolic_move asset;
    check_valuation asset;
    check_debt_fuel asset;
    check_retail_frenzy asset;
    check_narrative asset;
  ] in
  let total_score =
    List.fold_left (fun acc s -> if s.fired then acc + s.weight else acc) 0 signals
  in
  let max_score =
    List.fold_left (fun acc s -> acc + s.weight) 0 signals
  in
  let verdict =
    let pct = float_of_int total_score /. float_of_int max_score in
    if pct >= 0.75 then      "HIGH BUBBLE RISK"
    else if pct >= 0.45 then "ELEVATED RISK — watch closely"
    else                     "LOW RISK"
  in
  { asset_name = asset.name; total_score; max_score; signals; verdict }