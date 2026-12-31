---------------------- MODULE DispatchPath ----------------------
VARIABLES stage, matchesFilter, checked
vars == <<stage, matchesFilter, checked>>
Init == /\ stage = "start" /\ matchesFilter \in BOOLEAN /\ checked = FALSE
Gate == /\ stage = "start"
        /\ stage' = IF matchesFilter THEN "yes" ELSE "no"
        /\ UNCHANGED <<matchesFilter, checked>>
Work == /\ stage = "yes" /\ stage' = "work"
        /\ UNCHANGED <<matchesFilter, checked>>
Check == /\ stage = "work" /\ stage' = "check"
         /\ checked' \in BOOLEAN /\ UNCHANGED matchesFilter
Finish == /\ stage = "check"
          /\ stage' = IF checked THEN "done" ELSE "failed"
          /\ UNCHANGED <<matchesFilter, checked>>
Stop == /\ stage \in {"done", "no", "failed"} /\ UNCHANGED vars
Superseded == /\ stage = "work" /\ stage' = "failed"
        /\ checked' = FALSE /\ UNCHANGED matchesFilter
Next == Superseded \/ Gate \/ Work \/ Check \/ Finish \/ Stop
Prerequisite == stage \in {"yes", "work", "check", "done"} => matchesFilter
Completion == stage = "done" => (matchesFilter /\ checked)
NoFalseSuccess == stage = "failed" => ~checked
========================================================================
