namespace Estudio17

-- Juego limpio (Hart 1955, Rawls 1964) con la condición de Simmons (1979): la regla de una
-- empresa común obliga a quien aceptó sus beneficios, no a quien sólo los recibió, si los
-- demás la cumplen. «JuegoLimpio prohibe acepta cumple a x»: a debe abstenerse de x.
abbrev JuegoLimpio {A X : Type} (prohibe : X → Prop) (acepta cumple : A → Prop) (a : A)
    (x : X) : Prop :=
  prohibe x ∧ acepta a ∧ ∀ b, b ≠ a → cumple b

inductive Acto where
  | pactar   -- acordar un precio con los demás vendedores
  | rebajar  -- vender por debajo del precio de los demás

-- La ley prohíbe pactar precios; el gremio prohíbe rebajarlos.
abbrev ley (x : Acto) : Prop := x = .pactar
abbrev gremio (x : Acto) : Prop := x = .rebajar

-- Para quien aceptó los beneficios, si los demás cumplen, el juego limpio prohíbe
-- exactamente lo que prohíbe la regla. A quien sólo los recibió no le prohíbe nada.
-- Con la ley condena el cártel; con la regla del gremio, a quien baja el precio.
theorem el_juego_limpio_depende_de_la_regla {A : Type} (acepta cumple : A → Prop) (a : A)
    (h : acepta a) (otros : ∀ b, b ≠ a → cumple b) :
    (∀ (X : Type) (prohibe : X → Prop) x, JuegoLimpio prohibe acepta cumple a x ↔ prohibe x) ∧
    (∀ (X : Type) (prohibe : X → Prop) x b, ¬ acepta b → ¬ JuegoLimpio prohibe acepta cumple b x) ∧
    JuegoLimpio ley acepta cumple a .pactar ∧ ¬ JuegoLimpio ley acepta cumple a .rebajar ∧
    JuegoLimpio gremio acepta cumple a .rebajar ∧ ¬ JuegoLimpio gremio acepta cumple a .pactar :=
  ⟨fun _ _ _ => ⟨fun j => j.1, fun x => ⟨x, h, otros⟩⟩, fun _ _ _ _ n j => n j.2.1,
    ⟨rfl, h, otros⟩, (fun j => nomatch j.1), ⟨rfl, h, otros⟩, (fun j => nomatch j.1)⟩

inductive Caso where
  | competidor          -- un vendedor nuevo entra y el precio baja
  | barUnico            -- el único bar de un pueblo sube el precio
  | cartelSinLey        -- los vendedores pactan un precio fuera del margen; ninguna regla lo prohíbe
  | cartelConLey        -- el mismo pacto donde una regla común prohíbe pactar precios
  | gremio              -- un miembro baja el precio que el gremio prohíbe bajar
  | sindicato           -- los trabajadores pactan un salario fuera del margen ante empresas que compiten
  | sindicatoAnteUnico  -- los trabajadores llevan el salario al margen ante un único empleador
  | invento             -- quien inventa un medicamento, y es el único que sabe hacerlo, cobra más que fabricarlo
  | garantia            -- el pacto sube un precio que los vendedores habían garantizado mantener
  deriving DecidableEq

structure Rasgos where
  pacto : Bool  -- lo hacen varios de común acuerdo
  fuera : Bool  -- saca el precio del margen del mercado
  regla : Bool  -- lo prohíbe una regla común que los demás cumplen, de cuyos beneficios el agente participó
  viola : Bool  -- usa fuerza, engaño o privilegio, o rompe una garantía
  dana : Bool   -- deja peor que antes a alguien ajeno
  deriving DecidableEq

def rasgos : Caso → Rasgos
  | .competidor => ⟨false, false, false, false, true⟩
  | .barUnico => ⟨false, true, false, false, true⟩
  | .cartelSinLey => ⟨true, true, false, false, true⟩
  | .cartelConLey => ⟨true, true, true, false, true⟩
  | .gremio => ⟨false, false, true, false, true⟩
  | .sindicato => ⟨true, true, false, false, true⟩
  | .sindicatoAnteUnico => ⟨true, false, false, false, true⟩
  | .invento => ⟨false, true, false, false, false⟩
  | .garantia => ⟨true, true, false, true, true⟩

-- Lo que hace por su cuenta cada miembro de un pacto mientras los demás compiten: no mueve
-- el precio ni perjudica a nadie, salvo que rompa por sí solo una garantía.
def parte (c : Caso) : Rasgos := ⟨false, false, false, c == .garantia, false⟩

def casos : List Caso := [.competidor, .barUnico, .cartelSinLey, .cartelConLey, .gremio,
  .sindicato, .sindicatoAnteUnico, .invento, .garantia]

-- Cinco criterios de lo injusto. Todos condenan la fuerza, el engaño, el privilegio y la
-- garantía rota, y difieren en lo que añaden.
def consentimiento (r : Rasgos) : Bool := r.viola
def noDanar (r : Rasgos) : Bool := r.viola || r.dana
def precioJusto (r : Rasgos) : Bool := r.viola || r.fuera
def juegoLimpio (r : Rasgos) : Bool := r.viola || r.regla
def pactoFuera (r : Rasgos) : Bool := r.viola || (r.pacto && r.fuera)

def criterios : List (Rasgos → Bool) :=
  [consentimiento, noDanar, precioJusto, juegoLimpio, pactoFuera]

-- Composición: si cada parte de un pacto es lícita por separado, el pacto es lícito.
def Compone (k : Rasgos → Bool) : Bool :=
  casos.all fun c => !(rasgos c).pacto || k (parte c) || !k (rasgos c)

def veredictos (k : Rasgos → Bool) : List Bool := casos.map (k ∘ rasgos)

-- Ningún criterio que sólo mire estos rasgos distingue el sindicato ante empresas que
-- compiten del cártel sin ley. Veredictos («true»: injusto) en el orden de «casos», y qué
-- criterios cumplen la composición, distinguen el cártel sin ley del bar único, condenan
-- los dos cárteles sin condenar al competidor y dejan libres al bar único y al invento.
theorem los_casos :
    (∀ k : Rasgos → Bool, k (rasgos .sindicato) = k (rasgos .cartelSinLey)) ∧
    veredictos consentimiento = [false, false, false, false, false, false, false, false, true] ∧
    veredictos noDanar = [true, true, true, true, true, true, true, false, true] ∧
    veredictos precioJusto = [false, true, true, true, false, true, false, true, true] ∧
    veredictos juegoLimpio = [false, false, false, true, true, false, false, false, true] ∧
    veredictos pactoFuera = [false, false, true, true, false, true, false, false, true] ∧
    criterios.map Compone = [true, false, false, false, false] ∧
    criterios.map (fun k => k (rasgos .cartelSinLey) != k (rasgos .barUnico)) =
      [false, false, false, false, true] ∧
    criterios.map (fun k => k (rasgos .cartelSinLey) && k (rasgos .cartelConLey) &&
      !k (rasgos .competidor)) = [false, false, true, false, true] ∧
    criterios.map (fun k => !k (rasgos .barUnico) && !k (rasgos .invento)) =
      [true, false, false, true, true] :=
  ⟨fun _ => rfl, by decide⟩

end Estudio17
