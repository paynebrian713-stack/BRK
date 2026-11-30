set_option warningAsError true

-- false represents pending. A committed write replaces the status.
theorem completionRequiresWrite (start : Bool) (writes : List Bool)
    (initial : start = false)
    (terminal : writes.foldl (fun _ next => next) start = true) :
    true ∈ writes := by
  induction writes generalizing start with
  | nil => exact Bool.noConfusion (initial.symm.trans terminal)
  | cons next rest ih =>
    cases next with
    | false =>
      exact List.Mem.tail false (ih false rfl terminal)
    | true => exact List.Mem.head rest

#print axioms completionRequiresWrite
