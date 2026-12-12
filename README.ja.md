# 道徳における客観と主観 · コンピュータ検証研究（TEMO）

**v0.44** · [Español](README.md) · [Català](README.ca.md) · [English](README.en.md) · [中文](README.zh.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · **日本語**

本プロジェクトは**コンピュータ検証による形式倫理学研究**です。**どの原則が自己矛盾に陥るか**、**明確な前提を置いたときどの行動規範が成り立つか**、そして**道徳における客観と主観の境界がどこにあり、どこで重なり合うか**を調べます。研究は改訂可能なバージョン単位で進み、すべての証明は Lean 4 で機械検証され、すべての有限モデルは Python で全例検証されています。*（略称 TEMO は当初の名称「客観道徳の実存的理論（スペイン語：Teoría Existencial de la Moral Objetiva）」を引き継いでおり、ファイル名も継続性のため「Tratado」を残しています。）* 詳細は[総合まとめ](TEMO_Tratado.md)に整理され、各版の記録は[バージョン一覧](versiones/README.md)に保存されています（本文はスペイン語）。

## TEMO が調べること

出発点は意識ある経験です。感じること、無駄な苦痛なしに生きること、自分の人生を自分で選ぶこと、そして心身の尊厳を保つこと。ここでは人や善を単一の数値に還元しません。多数派に利益があること、誰かが必要としていること、より多く知っていることは、それだけでは他人を支配する権利になりません。

この土台の上に、見直し可能な五つの規範（N1〜N5）を提案します。

- 苦痛と幸福を考慮に入れること；
- 名前や立場による特権を置かず、同じ事例を同じように扱うこと；
- 独立した正当化なしに誰も従属させないこと；
- 自由で十分な情報に基づき、第三者を害さない合意を求めること；
- 限度のある防衛を認めること。

これらは証明済みの真理ではなく、検証にかける前提として置かれます。[v0.33](versiones/TEMO_Tratado_v33.md) と [v0.34](versiones/TEMO_Tratado_v34.md) では、否定すると自己矛盾する部分（権威の基本的な限界）と、なお明示的な提案にとどまる部分を切り分けています。

全体として見ると——そして [v0.42](versiones/TEMO_Tratado_v42.md) で一つの統一体系として検証されたとおり——道徳の地図は次の三つの領域に分かれます。

- **客観領域：** 誰の好みにも左右されない領域。論理、矛盾した命令や不可能な命令を退ける限界（[v0.33](versiones/TEMO_Tratado_v33.md)・[v0.34](versiones/TEMO_Tratado_v34.md)）、そして協力、分権、リスク共有、権力監視、私的領域と公職の分離、変化する希少性のもとでの価格利用がもたらす避けられない構造的帰結（[v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)）。
- **重複領域：** 主体の経験や人間の合意から生まれながら、現実の事実や拘束力をもつ領域。苦痛と幸福、約束、信頼、自由な受諾や自ら生み出した依存から生じる特別な結びつき、各人の知識に基づく慎重な判断、共同活動の分担基金、当事者による監視（[v0.22](versiones/TEMO_Tratado_v22.md)・[v0.24](versiones/TEMO_Tratado_v24.md)・[v0.25](versiones/TEMO_Tratado_v25.md)・[v0.32](versiones/TEMO_Tratado_v32.md)・[v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)）。
- **主観領域：** 論理が決定せず、介入すべきでもない領域。個人の人生計画、第三者を害さず自分の時間と資源で誰を愛し優先して支えるか、義務を超えた寛大さ、そして内容をもつ規範を最初に受け入れる決断（[v0.22](versiones/TEMO_Tratado_v22.md)・[v0.36](versiones/TEMO_Tratado_v36.md)・[v0.41](versiones/TEMO_Tratado_v41.md)）。

この手法は理論を無理に正当化するためではなく、どの条件で成り立ち、どの前提を外すとどこで崩れるかを確かめるためのものです。

## 主な結果

- **論理だけで決まること、そこで止まること。** 他者の苦しみに気づくだけでは、それを止める義務は生じません。自分の理由から他者のための理由へ進むには、必ず追加の前提が要ります（[v0.6](versiones/TEMO_Tratado_v06.md)・[v0.7](versiones/TEMO_Tratado_v07.md)・[v0.9](versiones/TEMO_Tratado_v09.md)）。首尾一貫した道徳は、ある行為とその正反対を同時に命じることも、不可能なことや二人が同時には果たせないこと（細い橋を同時に渡るなど）を命じることもできません。そのため、力、必要、より多い知識、より小さい悪という理由だけでは権威になりません。しかし論理だけでは、義務が一つもない空の道徳も常に成り立ちます。強制を禁じたり善を定めたりするには明示的な前提が必要です（[v0.33](versiones/TEMO_Tratado_v33.md)・[v0.34](versiones/TEMO_Tratado_v34.md)）。神や究極的価値も同様で、神の存在も不可能性も証明されておらず、最初の前提は演繹からは生まれません（[v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)）。
- **知識・直観・害の比較・不確実な状況での援助。** 命を単なる数字に還元せずに「どれほど多くの軽い不快も一人の死を上回らない」と保つには、重大さの段差を認めるか、選択肢の組み合わせによって結論が変わることを受け入れる必要があります（[v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)）。他の存在が感じるかどうかを証明する実験はないため、予防原則が最も狭い安全規則になります（[v0.18](versiones/TEMO_Tratado_v18.md)）。また直観が手がかりになるのは、単なる習慣ではなく真理が成り立つ場面でよく当たる場合だけです（[v0.26](versiones/TEMO_Tratado_v26.md)）。判断する本人にとって完全な真実は嘘より悪くありませんが、誤った思い込みに混ざった断片的な事実は選択を悪化させ得ます（[v0.20](versiones/TEMO_Tratado_v20.md)・[v0.29](versiones/TEMO_Tratado_v29.md)）。さらに客観的な最善が常に義務とは限りません。二つの坑道のどちらかに閉じ込められた十人の炭鉱夫を救う場面では、最善ではないと分かっていても安全な選択が義務となり、池の子どもを助ける義務を認めつつ手榴弾に飛び込む義務を避けるには明確な負担のしきい値が必要です（[v0.19](versiones/TEMO_Tratado_v19.md)・[v0.22](versiones/TEMO_Tratado_v22.md)・[v0.23](versiones/TEMO_Tratado_v23.md)）。
- **自由・合意・配慮・身近な絆。** 二人が互いの私生活に干渉し合うと、私的領域の保護と無駄の回避が衝突しますが、どちらか一方が寛容であるか、拘束力ある自由な合意があれば循環を抜けられます（[v0.35](versiones/TEMO_Tratado_v35.md)）。強制も詐欺もない合意でも、カルテルのように第三者を害するなら不正になり得ます（[v0.17](versiones/TEMO_Tratado_v17.md)）。自分だけにした約束は自分で解けますが、他者に対して結んだ約束や自らの行為で生じた依存関係は実際に拘束力をもちます（[v0.24](versiones/TEMO_Tratado_v24.md)・[v0.25](versiones/TEMO_Tratado_v25.md)）。互いの思いやりは強制なしに協力を安定させますが、愛を理由に「本人のため」を押しつけたり、意に反する感情を義務づけたりはできません（[v0.36](versiones/TEMO_Tratado_v36.md)）。第三者を害さずに自分の時間と資源で身内を優先することは全員に平等な規則と両立しますが、公職や共有資金の場でより優れた候補より身内を優遇するのは不公正な縁故主義（ネポティズム）であり、関与から身を引くべきです（[v0.41](versiones/TEMO_Tratado_v41.md)）。
- **損害・過失・賠償・過失なき事故。** 市場価格は代替可能な物の損害を測る客観的な目安になりますが、**精神的・道徳的損害**（お金だけでなく誠実な承認が必要）を無視したり、収入で身体被害に差をつけたり、死に有限の値段をつけたりすると破綻します。取り戻せない死に対して不可能な原状回復は命じられませんが、軽減と誠実な謝罪・承認は求められます。本人が制御できたことと偶然の被害を一つの尺度に混ぜると矛盾するため、**過失**（予見可能性で重くなる）と**賠償義務**（実際の損害に基づく）を切り分けることで解決します。害を手段に使うことは禁じられ、予見された副次的被害も他に道がなく釣り合う場合に限られ、なお賠償を要します（[v0.38](versiones/TEMO_Tratado_v38.md)）。予見不能な大事故では双方が無過失であり、当事者二人だけで負担を分けると少なくとも一方が破綻します。同じ活動に参加する人々でつくる共同基金なら、無関係な人から徴収せず誰も破綻させずに賠償できます。ただし基金は予見不能な不運だけを対象とすべきで（不注意まで補償すると無謀を助長する）、加害者に支払い能力がない場合は被害者を先に支えつつ、債務や個人的な謝罪責任を消さない形が必要です（[v0.39](versiones/TEMO_Tratado_v39.md)）。
- **集団決定と裁定者の監視。** 全会一致がないとき、拒否権は現状維持に偏り、単純多数決は議題の順番を決める人が結果を操れる循環に陥り得ます。地域のことは地域で決める方が現場の知識を生かせますが、隣人への害（川の汚染など）や逃げ場のない少数派には地方だけでは対応できません。地方自治と最小限の共通ルールを組み合わせる方が両極端に勝ります（[v0.37](versiones/TEMO_Tratado_v37.md)）。上からの監視だけでは必ず監視されない頂点が残るため、相互監視と裁定者自身も同じ規則に従う仕組みが必要です。相互牽制は単独の濫用を防ぎますが、監視役同士の密約を防ぐには透明性と市民による解任権が不可欠です——同時に、官僚機構の費用が防ぐ腐敗を上回らない歯止めも要ります（[v0.40](versiones/TEMO_Tratado_v40.md)）。
- **すべてをまとめて検証。** 以上七つの柱は、集団合計のために誰も犠牲にすることなく、一つの空でないモデルの中で矛盾なく両立します。どの柱も余分ではなく（一つでも外すと具体的な検証が破れる）、しきい値や合意の異なる複数の正当な社会が並び立つため、客観領域・重複領域・主観領域の区別が明確に保たれます（[v0.42](versiones/TEMO_Tratado_v42.md)）。
- **初期の依存・相互依存・非西洋の哲学伝統。** 中国・仏教・アフリカの倫理伝統からの批判に照らすと、純粋な契約論だけでは足りない点が浮かび上がります。人は契約書に署名して生まれるわけではないため、世代をまたぐ時間差の互恵が不可欠です（ただし第三者を害する盲従は除く）。契約も協力もできない感覚ある存在には、不可能な義務を課さずに苦痛に基づく受動的保護が必要です。相互依存する共有資源では、単独では「無害」な小さな行為が集まって系を崩壊させるため、持続可能な共通上限が要ります。そして正義で区切られた段階的な配慮は、2500年前の墨子（兼愛）と孟子（家族に根ざす愛）の論争とも合流します（[v0.43](versiones/TEMO_Tratado_v43.md)）。
- **経済計算・貨幣とその道徳的限界。** 公正なルールのもとで物質的な財を扱う場合、経済計算の力を失うと不確実性と無駄が増え、無用な欠乏と苦しみを避けたい人々にとって世界は悪化します。希少性が変化する代替可能な財では、価格の方が固定計画より確実に無駄を減らしますが（希少性が変わらなければ利点は消えます）、貨幣のない世界を「より悪い」と言うにはその価値前提（N1）を明示する必要があります。さらに価格単独には三つの盲点——共有資源の崩壊、善意だけでなく搾取の増幅、お金をもたない感覚ある存在の不可視化——があり、公職・法的免責・人命を売買の対象にすれば公平性・法・尊厳が損なわれます（[v0.44](versiones/TEMO_Tratado_v44.md)）。

## 主張しないこと

- **TEMO は絶対的真理として証明されたわけではありません。** すべての定理はその前提のもとで成り立ち、各監査に前提とそれを外した結果が記されています。
- **個々の着想の独創性は主張しません。** 大半は著名な哲学者に由来します。本プロジェクトの貢献は、すべての前提を見える形でコンピュータにより一体検証した点にあります。
- **多くのモデルは小さく図式化されています**（一般定理を除き、個別の緊張関係を明確に切り出すためのものです）。
- **文献の地域的偏り。** 大半の版（v0.4〜v0.42）は主に欧州および英語圏の文献に依拠しています。[v0.43](versiones/TEMO_Tratado_v43.md) 以降、中国・仏教・アフリカ伝統からの直接的な形式検証を取り入れましたが、他の文化からの批判にも引き続き開かれています。

## 検証状況

- **Lean 4：** Lean 4.19.0（特定コミットに固定した Mathlib を使用）で 524 件の定理を証明。`sorry` や独自公理はなく、最大でも Lean 標準の論理公理（`propext`・`Classical.choice`・`Quot.sound`）のみに依存します。[`lean/TEMO.lean`](lean/TEMO.lean) に主要結果 115 件を集約しています。
- **Python：** 標準ライブラリのみを使う 41 本のプログラムで有限モデルを全例確認。
- **検証ログ：** 直近の一括検証では 88 件のコマンドすべてがエラー 0 件で完了しました（[ログ](versiones/TEMO_resultados_v44.txt)）。

[elan](https://lean-lang.org/install/manual/) が入っていれば、次の手順で再現できます。

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## 構成

- [`TEMO_Tratado.md`](TEMO_Tratado.md)：平易な言葉による総合まとめ（スペイン語）。
- [`versiones/`](versiones/README.md)：各版（v0.4〜v0.44）の本編・監査・テスト・実行ログおよび履歴。
- [`lean/`](lean/TEMO.lean)：版ごとのモジュールと共通入口 `TEMO.lean`。
- [`verificar.sh`](verificar.sh)：全体をビルド・検証するスクリプト。

## ライセンスと著者

テキストは [CC BY 4.0](LICENSE-CC-BY-4.0.txt)、コード（Lean・Python・スクリプト）は [Apache 2.0](LICENSE) のもとで公開されています。他著者の引用文はこれらライセンスの対象外です。

Miquel Rodríguez Gámez（`ooMike1`）による研究であり、引用した各著者の業績を土台に、AI アシスタントとの対話を通じて進めています。Lean が検証するのは論理証明であり、前提の妥当性や各文献の解釈は読者の判断に委ねられます。

## 主要文献

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/markets/)
- Arrow, K. J. (1959). "Rational Choice Functions and Orderings." *Economica*, New Series, 26: 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [オープンアクセス](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). "Baron de Montesquieu, Charles-Louis de Secondat." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). "The Fundamental Value Universal." *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). "The Decision for Accidents: An Approach to Nonfault Allocation of Costs." *Harvard Law Review* 78 (4): 713–745. Ripstein (2026), "Theories of the Common Law of Torts," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M., & Sosa, E. (1966). "On the Logic of 'Intrinsically Better'." *American Philosophical Quarterly* 3: 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Ripstein (2026), "Theories of the Common Law of Torts," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. Paris. List (2022), "Social Choice Theory," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). "Pain and Pleasure: An Evidential Problem for Theists." *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. Lippert-Rasmussen (2023), "Justice and Bad Luck," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). "Federalism." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). "Autonomy, Necessity, and Love." *Necessity, Volition, and Love*, pp. 129–141. Cambridge University Press. Helm (2021), "Love," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/love/)
- Fraser, C. (2024 [2002]). "Mohism." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). "A Pareto-Consistent Libertarian Claim." *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). "On the Principle of Total Evidence." *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). "Ethics in Indian and Tibetan Buddhism." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). "African Ethics." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O., & Grüne-Yanoff, T. (2022). "Preferences." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. London: Routledge.
- Hart, H. L. A., & Honoré, T. (1985 [1959]). *Causation in the Law*, 2nd ed. Oxford University Press. Moore (2024), "Causation in the Law," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). "The Use of Knowledge in Society." *American Economic Review* 35 (4): 519–530. Schmidtz & Boettke (2025), "Friedrich Hayek," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). "Markets." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/markets/)
- Hobbes, T. (1651). *Leviathan*, chs. 14 & 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). "Model Theory." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). "Egoism, Partiality, and Impartiality." R. Crisp (ed.), *The Oxford Handbook of the History of Ethics*, pp. 719–728. Oxford University Press. Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, Part XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). "Special Obligations." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). "Impartiality." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, Section I. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, Part I. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N., & MacFarlane, J. (2010). "Ifs and Oughts." *The Journal of Philosophy* 107: 115–143.
- Leibniz, G. W. (1710). *Theodicy*, Part I, § 8. Trans. E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). "Justice and Bad Luck." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, ch. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trans. B. Rabjerg & R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, No. 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). "Moral Dilemmas and Consistency." *The Journal of Philosophy* 77: 121–136.
- McIntyre, A. (2023). "Doctrine of Double Effect." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, ch. 3. Dworkin (2020), "Paternalism," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, ch. 1. 7th ed., London, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). "Value Judgments and Value Neutrality in Economics." *Economica* 73: 257–286. Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/markets/)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, Book XI, ch. 4. Bok (2014), "Baron de Montesquieu, Charles-Louis de Secondat," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). "Causation in the Law." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). "Moral Luck." *Mortal Questions*. Cambridge University Press. Nelkin (2025), "Moral Luck," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). "Moral Luck." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). "Comparing Harms: Headaches and Human Lives." *Philosophy & Public Affairs* 26 (2): 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. New York: Basic Books. Wenar (2025), "Rights," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press.
- Plantinga & Mackie、*Internet Encyclopedia of Philosophy* より引用：["The Logical Problem of Evil"](https://iep.utm.edu/evil-log/)。
- Rawls, J. (1993). *Political Liberalism*. New York: Columbia University Press. Wenar (2025), "John Rawls," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). "Theories of the Common Law of Torts." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). "The Rule of Law." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/rule-of-law/)
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. New York: Farrar Straus Giroux. Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/markets/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). "Relationships and Responsibilities." *Philosophy & Public Affairs* 26: 189–209. Jeske (2026), "Special Obligations," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). "The Impossibility of a Paretian Liberal." *Journal of Political Economy* 78 (1): 152–157. List (2022), "Social Choice Theory," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). "Choice Functions and Revealed Preference." *Review of Economic Studies* 38: 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7th ed., Book III, ch. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). "Famine, Affluence, and Morality." *Philosophy & Public Affairs* 1: 229–243.
- Smiley, M. (2022). "Collective Responsibility." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Wenar (2025), "Rights," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). "A Darwinian Dilemma for Realist Theories of Value." *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). "A Continuum Argument for Intransitivity." *Philosophy & Public Affairs* 25: 175–210.
- Urmson, J. O. (1958). "Saints and Heroes." A. I. Melden (ed.), *Essays in Moral Philosophy*. University of Washington Press.
- Van Norden, B. (2024 [2004]). "Mencius." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). "How Should We Aggregate Competing Claims?" *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). "John Rawls." *Stanford Encyclopedia of Philosophy*. [項目](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). "Ethical Consistency." *Proceedings of the Aristotelian Society*, suppl. vol. 39: 103–124. McConnell (2022), "Moral Dilemmas," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). "Moral Luck." *Proceedings of the Aristotelian Society*, suppl. vol. 50: 115–135. Nelkin (2025), "Moral Luck," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). "Persons, Character and Morality." *Moral Luck*. Cambridge University Press. Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy* より引用。[項目](https://plato.stanford.edu/entries/impartiality/)

その他の文献は [`versiones/`](versiones/README.md) の各版に収録されており、すべての直接引用は原典と照合済みです。
