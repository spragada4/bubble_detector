let () =
  let dotcom = Bubble_detector.Bubble.{
    name          = "Dot-com Era Tech";
    prices        = [10.; 12.; 15.; 20.; 35.; 80.; 200.];
    pe_ratio      = Some 120.0;
    debt_funded   = true;
    retail_frenzy = true;
    narrative_hype= true;
  } in

  let boring = Bubble_detector.Bubble.{
    name          = "Stable Utility Co";
    prices        = [100.; 102.; 101.; 103.; 104.; 103.; 105.];
    pe_ratio      = Some 14.0;
    debt_funded   = false;
    retail_frenzy = false;
    narrative_hype= false;
  } in

  let ai = Bubble_detector.Bubble.{
    name          = "AI Infrastructure 2025";
    prices        = [50.; 55.; 60.; 72.; 95.; 140.; 210.];
    pe_ratio      = Some 80.0;
    debt_funded   = false;
    retail_frenzy = true;
    narrative_hype= true;
  } in

  List.iter (fun asset ->
    let result = Bubble_detector.Bubble.score_asset asset in
    Printf.printf "\nAsset: %s\n" result.asset_name;
    Printf.printf "Score: %d / %d — %s\n" result.total_score result.max_score result.verdict;
    List.iter (fun s ->
      Printf.printf "  [%s] %s\n" (if s.Bubble_detector.Bubble.fired then "FIRED" else "  ok ") s.Bubble_detector.Bubble.signal
    ) result.signals
  ) [dotcom; boring; ai]
