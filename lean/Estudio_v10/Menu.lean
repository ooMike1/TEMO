import Estudio_v10.Regimenes

/- Estudio v0.10 · Elegir cuando la comparación forma un ciclo. -/
namespace Estudio10

-- Tres opciones en ciclo: b supera a a, c supera a b y a supera a c. `deTodo z`: z se
-- elige del menú con las tres. `dePar x y z`: z se elige del menú {x, y}.
-- Binaria: de un par no se elige la opción superada. Alfa (Sen): lo elegido de un menú
-- se elige también de cualquier menú menor que lo contenga. Con un ciclo, ninguna de
-- las tres puede elegirse del menú completo.
theorem ciclo_sin_eleccion_consistente {O : Type} (supera : O → O → Prop) (a b c : O)
    (hba : supera b a) (hcb : supera c b) (hac : supera a c)
    (deTodo : O → Prop) (dePar : O → O → O → Prop)
    (binaria : ∀ x y, supera y x → ¬ dePar x y x)
    (alfa : ∀ x y z, deTodo z → (z = x ∨ z = y) → dePar x y z) :
    ¬ deTodo a ∧ ¬ deTodo b ∧ ¬ deTodo c :=
  ⟨fun h => binaria a b hba (alfa a b a h (.inl rfl)),
   fun h => binaria b c hcb (alfa b c b h (.inl rfl)),
   fun h => binaria c a hac (alfa c a c h (.inl rfl))⟩

-- Ejemplo: salvar de la muerte a una persona (1, 3), de un daño serio a tres (3, 2) o de
-- uno leve a siete (7, 1). Se prefiere salvar al grupo cuya carga sería peor. Con las
-- pretensiones relevantes, las tres opciones forman un ciclo.
theorem rescate_en_ciclo (deTodo : Carga → Prop) (dePar : Carga → Carga → Carga → Prop)
    (binaria : ∀ x y, relevantes y x → ¬ dePar x y x)
    (alfa : ∀ x y z, deTodo z → (z = x ∨ z = y) → dePar x y z) :
    ¬ deTodo (1, 3) ∧ ¬ deTodo (3, 2) ∧ ¬ deTodo (7, 1) :=
  ciclo_sin_eleccion_consistente relevantes (1, 3) (3, 2) (7, 1) (by decide) (by decide)
    (by decide) deTodo dePar binaria alfa

end Estudio10
