/-!
# Study v0.61 · The dictionary in Lean

The senses each word joins, copied from the register of `versiones/study_v61.md`. The Python
checks compare this table with the register, row by row.
-/

namespace Estudio61

/-- The seven languages of the study. -/
inductive Lengua | en | es | ca | fr | de | zh | ja
  deriving DecidableEq, Repr

/-- The words whose meaning changes from one language to another. `can` is the word of «ought
implies can» and `able` the word of «being able to do something does not give a right»: English,
Chinese and Japanese use different words in the two sentences. -/
inductive Concepto
  | consciousness | can | able | right | duty | consent | force | authority | state | justice | harm
  deriving DecidableEq, Repr

/-- The senses of the register (see `## Senses` in the study). -/
inductive Sentido
  | awareness | conscience | able | permitted | qualified | command | coercion | correct | claim
  | law | obligation | debt | unpaid | accept | tolerate | yield | prestige | polity
  | country | nation | fairness | courts | enforced | loss | suffering
  deriving DecidableEq, Repr

/-- The senses each language's word joins. -/
def junta : Concepto → Lengua → List Sentido
  | .consciousness, .en => [.awareness]
  | .consciousness, .es => [.awareness, .conscience]
  | .consciousness, .ca => [.awareness, .conscience]
  | .consciousness, .fr => [.awareness, .conscience]
  | .consciousness, .de => [.awareness]
  | .consciousness, .zh => [.awareness]
  | .consciousness, .ja => [.awareness]
  | .can, .en => [.able, .permitted]
  | .can, .es => [.able]
  | .can, .ca => [.able, .permitted]
  | .can, .fr => [.able, .permitted, .command]
  | .can, .de => [.able, .permitted]
  | .can, .zh => [.able]
  | .can, .ja => [.able, .permitted]
  | .able, .en => [.able, .permitted]
  | .able, .es => [.able]
  | .able, .ca => [.able, .permitted]
  | .able, .fr => [.able, .permitted, .command]
  | .able, .de => [.able, .permitted]
  | .able, .zh => [.able, .qualified]
  | .able, .ja => [.able, .command, .coercion]
  | .right, .en => [.permitted, .correct, .claim]
  | .right, .es => [.permitted, .correct, .claim, .law]
  | .right, .ca => [.permitted, .claim, .law]
  | .right, .fr => [.permitted, .correct, .claim, .law]
  | .right, .de => [.permitted, .claim, .law]
  | .right, .zh => [.command, .claim]
  | .right, .ja => [.permitted, .command, .claim]
  | .duty, .en => [.obligation]
  | .duty, .es => [.obligation, .debt]
  | .duty, .ca => [.obligation, .debt]
  | .duty, .fr => [.obligation, .debt]
  | .duty, .de => [.obligation]
  | .duty, .zh => [.obligation, .unpaid]
  | .duty, .ja => [.obligation]
  | .consent, .en => [.accept]
  | .consent, .es => [.accept]
  | .consent, .ca => [.accept, .tolerate, .yield]
  | .consent, .fr => [.accept, .tolerate]
  | .consent, .de => [.accept]
  | .consent, .zh => [.accept]
  | .consent, .ja => [.accept]
  | .force, .en => [.able, .coercion]
  | .force, .es => [.able, .coercion]
  | .force, .ca => [.able, .coercion]
  | .force, .fr => [.able, .command, .coercion]
  | .force, .de => [.command, .coercion]
  | .force, .zh => [.able, .coercion]
  | .force, .ja => [.able, .command, .coercion]
  | .authority, .en => [.permitted, .command, .prestige]
  | .authority, .es => [.command, .prestige]
  | .authority, .ca => [.command, .prestige]
  | .authority, .fr => [.command, .prestige]
  | .authority, .de => [.prestige]
  | .authority, .zh => [.command, .prestige]
  | .authority, .ja => [.command, .prestige]
  | .state, .en => [.polity, .country]
  | .state, .es => [.polity, .country]
  | .state, .ca => [.polity]
  | .state, .fr => [.polity, .country, .nation]
  | .state, .de => [.polity, .country]
  | .state, .zh => [.polity, .nation]
  | .state, .ja => [.polity, .country]
  | .justice, .en => [.fairness, .courts]
  | .justice, .es => [.fairness, .courts]
  | .justice, .ca => [.fairness, .courts]
  | .justice, .fr => [.fairness, .courts]
  | .justice, .de => [.fairness, .courts]
  | .justice, .zh => [.fairness]
  | .justice, .ja => [.fairness, .enforced]
  | .harm, .en => [.loss, .suffering]
  | .harm, .es => [.loss, .suffering]
  | .harm, .ca => [.loss]
  | .harm, .fr => [.loss]
  | .harm, .de => [.loss, .suffering]
  | .harm, .zh => [.suffering]
  | .harm, .ja => [.loss]

/-- The word of concept `k` in language `l` covers sense `s`. -/
def Cubre (k : Concepto) (l : Lengua) (s : Sentido) : Prop := s ∈ junta k l

instance (k : Concepto) (l : Lengua) (s : Sentido) : Decidable (Cubre k l s) :=
  inferInstanceAs (Decidable (s ∈ junta k l))

end Estudio61
