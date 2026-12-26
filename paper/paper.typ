// Build from the repository root: typst compile --root . paper/paper.typ
// Tables 1 to 5 are read from results/published_tables.json.
#set document(title: "Factors affecting cryptocurrency adoption in Vietnam", author: ("Khúc Thế Anh", "Nguyễn Mạnh Trường", "Nguyễn Tiến Anh", "Lê Minh Hằng", "Nguyễn Thu Hoài"))
#set page(paper: "a4", margin: (x: 1.9cm, top: 1.9cm, bottom: 1.8cm), columns: 2, numbering: "1")
#set text(font: "Libertinus Serif", size: 10pt, lang: "en", region: "GB")
#set par(justify: true, leading: 0.56em, spacing: 0.75em)
#show heading.where(level: 1): it => block(above: 1.1em, below: 0.55em, text(size: 11pt, weight: "bold", it.body))
#show heading.where(level: 2): it => block(above: 1em, below: 0.5em, text(size: 10pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 0.9em, below: 0.45em, text(size: 10pt, weight: "regular", style: "italic", it.body))
#show figure.caption: set text(size: 8.8pt)
#show figure.caption: set align(left)
#show figure.where(kind: table): set figure.caption(position: top)
#show link: set text(fill: rgb("#1f5fae"))
#set table(stroke: none, inset: (x: 4pt, y: 2.6pt))
#show table: set par(justify: false)
#set footnote.entry(separator: line(length: 25%, stroke: 0.4pt))
#show footnote.entry: set text(size: 8.3pt)
#let rule = table.hline(stroke: 0.6pt)
#let thin = table.hline(stroke: 0.3pt)

#let d = json("../results/published_tables.json")
#let num(x, digits: 3) = {
  let s = str(calc.round(calc.abs(x), digits: digits))
  if not s.contains(".") { s += "." }
  while s.split(".").at(1).len() < digits { s += "0" }
  if x < 0 { "−" + s } else { s }
}
#let share(x) = { let s = str(x); s + "%" }
// page of the original where the text that follows begins
#let pg(n) = box(text(size: 7pt, fill: rgb("#8a8a8a"))[\[#n\]])
#let note(body) = footnote[_Translator’s note._ #body]
#let source(body) = align(right, text(size: 8.3pt, style: "italic")[Source: #body])
#let hyp(n, body) = block(inset: (left: 1em), above: 0.65em, below: 0.65em)[*#n:* #body]

#place(top + center, scope: "parent", float: true, clearance: 1.2em)[
  #align(center)[
    #text(size: 17pt, weight: "bold")[Factors affecting cryptocurrency adoption in Vietnam] \
    #v(0.1em)
    #text(size: 12pt)[English translation of a paper published in Vietnamese in 2022] \
    #v(0.3em)
    Khúc Thế Anh, Nguyễn Mạnh Trường, Nguyễn Tiến Anh, Lê Minh Hằng, Nguyễn Thu Hoài \
    #text(size: 9.5pt)[National Economics University, Hanoi] \
    #text(size: 9pt, fill: rgb("#a33"))[Unofficial translation, shared by the second author, 26 December 2026. The Vietnamese text is the version of record.]
  ]
  #v(0.4em)
  #pad(x: 1.2cm)[
    #set text(size: 9.5pt)
    #set align(left)
    #pg(450) *Abstract.* The field of cryptocurrency is developing rapidly in the world in general and in Vietnam in particular. However, there are still many issues concerning individual users of cryptocurrency that the State has not been able to manage. By combining the Technology Acceptance Model (TAM) and the Theory of Planned Behaviour (TPB), the authors show that attitude, risk and awareness affect the intention to use cryptocurrency. Attitude, in turn, is affected by trust, ease of use and usefulness, and is not affected by risk. Social influence does not affect the intention to use either. Based on the results, the authors make several policy recommendations to the State on managing communication and on investing in development. The authors also point out the current weaknesses of financial intermediaries.

    *Keywords:* TAM, TPB, cryptocurrency
    #v(0.2em)
    #block(fill: rgb("#f4f4f1"), inset: 7pt, radius: 2pt, width: 100%)[
      #set text(size: 8.6pt)
      *About this translation.* The original, “Các nhân tố ảnh hưởng đến sự chấp nhận tiền mã hóa tại Việt Nam”, is paper 36 in the national conference proceedings _Vietnam’s economy in 2021 and outlook for 2022: Macroeconomic stability and financial soundness in the context of the COVID-19 pandemic_, pp. 450–465, National Economics University Press, Hanoi, 2022, ISBN 978-604-330-227-1. The same study is also printed as paper 24 in the proceedings _Reshaping the financial market for economic recovery and development_, pp. 316–333, Information and Communications Publishing House, 2022, ISBN 978-604-80-6802-8. The first printing is translated here in full, with Claude (Anthropic). Grey numbers in brackets show the page of that printing. Figures and tables may stand out of order, and the references carry no page numbers. Misspelt names were corrected without comment. Other words in square brackets, the key to the codes in Figures 2 to 5 and the numbered notes were added. The notes mark unclear wording and places where the printed text seems to disagree with itself, its tables or its figures; the text itself is translated as printed.
    ]
  ]
]

= 1. Introduction

Innovations in Internet technology such as the Internet of Things strengthen and improve the experience of smart transactions and may lead to a new economic model (Kshetri, 2017; Lee, 2019; Nadeem et al., 2020–2021; Shahzad et al., 2018). Together with the invention of blockchain, the creation of cryptocurrency has taken financial markets around the world into a new era (Zhao and Zhang, 2021). Cryptocurrency, a type of digital money, is attractive because of several technological and financial advantages. Specifically, cryptocurrency provides fast, real-time, peer-to-peer transactions. Although earlier researchers have not reached a consensus on whether cryptocurrency has value as a currency, most researchers believe that it has value as an investment (Zhao and Zhang, 2021).

#pg(451) In Vietnam, the use of cryptocurrency has been increasing in recent years. According to a survey by CoinMarketCap (2021), as of 11 November 2021 Vietnam ranked 20th out of 245 countries where cryptocurrency was predicted to become legal in the near future. Meanwhile, Vietnam ranked only 53rd in GDP (about 262 billion US dollars). Chainalysis considers Vietnam a typical example of a country whose level of participation in cryptocurrency transactions does not depend on the rank of its economy. From the way cryptocurrency is applied in practice in Vietnam, it can be seen that the use of cryptocurrency and its acceptance by Vietnamese people are still increasing and are at a very high level, despite the risks and the incomplete legal framework. Research is therefore needed on the current use of cryptocurrency, to clarify the factors that affect its acceptance by Vietnamese people and, finally, to offer practical proposals and solutions that help state agencies manage the application of cryptocurrency more effectively.

= 2. Literature review and research hypotheses

== 2.1. Behavioural intention to use cryptocurrency

Behavioural intention is usually defined as an individual’s subjective probability that he or she will perform a specific behaviour (Fishbein and Ajzen, 1975). Behavioural intention expresses a person’s readiness to perform a given behaviour. It is the main predictor and the immediate motivation for an actual behaviour (Ajzen, 2006; Fishbein and Ajzen, 2010). Behavioural intention helps users accept useful technologies or reject technologies that are not good. Within the scope of this study, behavioural intention means the intention of individuals in Vietnam to use cryptocurrency, and the research team considers that accepting cryptocurrency means having the intention to use it.

== 2.2. Research hypotheses

=== 2.2.1. Attitude

According to the TRA model [Theory of Reasoned Action], attitude is one of the main factors that determine behavioural intention. Attitude is defined as a positive or negative feeling related to achieving a goal (Fishbein and Ajzen, 1975). Attitude towards a behaviour can be positive, neutral or negative. The TRA model, and the TPB and TAM models developed from it, are often used to study behaviours related to change and to the acceptance of a new technology. The TAM model and the results of other studies have therefore accepted the correlation between attitude and behavioural intention, and the effects of these two factors on each other. The studies of Albayati et al. (2020) and Walton et al. (2018) in the field of cryptocurrency both found that attitude is an important factor affecting customers’ intention. The following hypothesis can therefore be proposed:

#hyp("H1")[Attitude towards cryptocurrency has a positive effect on the intention to use cryptocurrency.]

=== #pg(452) 2.2.2. Awareness

Awareness of a technology (its existence, its benefits and how to use it) is central to the diffusion of the technology (Hall and Khan, 2003). Full awareness of a technology makes it easier for people to make decisions about adopting it (Devanur and Fortnow, 2009; Shareef, Kumar, Kumar and Dwivedi, 2011). Awareness of a technology and of the benefits of using it is a core factor in the spread of the technology to users. Awareness is also a key factor in understanding the different aspects of a technology. Full awareness helps an individual move from the intention to adopt a technology to adopting it. The studies of Nicholls (2017) and Shahzad et al. (2018) showed that awareness is an important factor affecting an individual’s intention to use [cryptocurrency] for payment or investment. The research team therefore proposes the hypothesis:

#hyp("H2")[Awareness has a positive effect on the intention to use cryptocurrency.]

=== 2.2.3. Risk

Bauer was the first author to use the term “perceived risk”. He pointed out that consumer behaviour involves risk. In this sense, any action that is taken will have consequences that cannot be anticipated precisely, and some of the risks that occur may be unwanted (Bauer, 1967). In line with this view, Murray et al. (1990) held that perceived risk refers to the losses that may result from the decisions consumers have to make in uncertain circumstances. Shin Dong Hee (2008), in a study of transaction behaviour with cryptocurrency in Web 2.0 communities, concluded that perceived risk has only a small effect on purchase intention. The studies of Mendoza-Tello et al. (2018), Arias-Oliva et al. (2019) and Yashar et al. (2021) show that perceived risk is not significant in explaining the intention to use cryptocurrency. Walton et al. (2018) showed that, while perceived security risk did not seem to have a significant effect, perceived trust risk indirectly affected the intention to use Bitcoin by affecting both attitude and subjective norms.

Perceived risk can be a determining factor in the decision to trust one another (Hong et al., 2013). That is, if consumers associate a high level of risk with an online transaction, their trust in the seller will fall and their need to control the transaction will rise (Olivero et al., 2004). Gil-Cordero et al. (2020) concluded that perceived risk indirectly affects the intention to use cryptocurrency through trust. The study of Bitcoin by Walton et al. (2018) had a similar result. For these reasons, the research team sees risk and uncertainty as the main reasons why users limit their use of cryptocurrency, and therefore proposes the hypotheses:

#hyp("H3")[Risk has a negative effect on the intention to use cryptocurrency.]
#hyp("H4")[Risk has a negative effect on attitude towards cryptocurrency.]

=== #pg(453) 2.2.4. Trust

According to McCloskey (2006), trust is the comfort and safety that users have when they use a technology. Trust can also be understood as an individual’s willingness or intention to depend on another party with a feeling of relative security, despite the lack of control and the negative consequences that may occur. Keen (1997) held that customers’ trust directly affects purchases on the Internet and activities related to the use of the Internet. Trust is a main factor in the adoption of any new technology (Tandon et al., 2018). Trust that is successfully established in a transaction network can therefore be extended and applied to cryptocurrency.

The results of Shahzad et al. (2018) and Bakar et al. (2017) both show that trust is a factor with a positive effect on the intention to use cryptocurrency. In addition, the results of Alaeddin et al. (2018) and Albayati et al. (2020) show that trust directly affects attitude towards cryptocurrency and, through it, the intention to use cryptocurrency.

From the analysis above, the hypothesis is:

#hyp("H5")[Trust has a positive effect on attitude towards cryptocurrency.]

=== 2.2.5. Usefulness

Perceived usefulness refers to the degree to which users believe that using a new technology will improve their performance (Davis, 1989). Davis (1989) and Davis and Warshaw (1989) found that a partial intervening role of intention can affect the belief in attitude. Attitude has a weak relationship with perceived usefulness, and intention has a strong direct effect on perceived usefulness.#note[The previous sentence is unclear in the original. The order of the variables in both sentences is as printed.]

Lee (2009) showed that perceived usefulness positively affects attitude towards a technology. Walton et al. (2018) reached a similar conclusion for the specific case of Bitcoin, and added that this factor indirectly affects the intention to use Bitcoin through attitude. A study two years later by Albayati et al. (2020) gave a similar result for cryptocurrency in general. The research team therefore proposes the hypothesis:

#hyp("H6")[Usefulness has a positive effect on attitude towards cryptocurrency.]

=== 2.2.6. Ease of use

According to Davis (1989), ease of use is defined as “the degree to which a person believes that using a particular system would be free of effort”. In the TAM model, perceived ease of use is one of the two factors that affect attitude towards a given behaviour, and it affects perceived usefulness.

Ease of use is a very important factor because Bitcoin uses blockchain technology, an innovation in computer science that many users do not find easy to understand and operate (Meera, 2018). According to Albayati et al. (2020), ease of use is one of three factors #pg(454) with a positive effect on customers’ attitude towards applications that use blockchain technology. In the study of Walton and Johnston (2018), ease of use indirectly affected the intention to use Bitcoin by also affecting attitude. This finding agrees with Wan and Hoblitzell (2014): Bitcoin will need to address its ease of use to gain wider acceptance. Older people in particular do not want to use Bitcoin because it is complex and hard to understand. From the results of these earlier studies, the research team puts forward the hypothesis:

#hyp("H7")[Ease of use has a positive effect on attitude towards cryptocurrency.]

=== 2.2.7. Social influence

According to Venkatesh et al. (2003), social influence is defined as the degree to which a person perceives that other people believe he or she should use a new technology. It is a direct determinant of behavioural intention (Venkatesh et al., 2003). It can also be understood that social influence refers to the norms, roles and values of an individual that affect another individual’s perception of what they are doing. Social influence has a profound effect on the behaviour of users of new technology.

In the case of using cryptocurrency, social influence can affect whether an individual accepts, trusts and uses it. A study by Baur et al. (2015) on the adoption of Bitcoin pointed out the importance of social influence for the acceptance of cryptocurrency (Bitcoin) as a currency. A positive effect of social influence on the intention to use and accept cryptocurrency is also consistent with the results of Almuraqab (2019), Albayati et al. (2020), Gupta et al. (2020), Arias-Oliva et al. (2020), Tamphakdiphanit and Laokulrach (2020), and others. Based on the analysis above, the research team proposes the hypothesis:

#hyp("H8")[Social influence has a positive effect on the intention to use cryptocurrency.]

= 3. Research method and research model

== 3.1. Research method

The research team used both qualitative and quantitative research in this paper.

For the qualitative research, all interviews were conducted online by the research team through electronic devices such as phones or computers (with the support of platforms such as Zoom and Zalo). Fourteen experts took part in the interviews. They included experts with extensive experience in the field of cryptocurrency, namely experts with experience of using it and long experience of investing in it (one year or more). Experts with experience in research on cryptocurrency and experts in econometrics also took part, to ensure that the topic was practical and the model was suitable. The authors also made appointments with the participants in advance, so that the meeting could take place somewhere quiet and without interruption. Each interview lasted 30–45 minutes on average and covered content prepared in advance. All participants in the in-depth interviews were keen to discuss #pg(455) their own views. The results of the qualitative research show that the experts essentially supported the authors’ proposal. The experts also suggested changing and adding some observed variables, so that the study would be more complete and better suited to the actual situation in Vietnam.

Survey and data collection: after revising the questionnaire following the qualitative research, the authors conducted a large-scale survey both in person and online. The research team obtained 572 suitable observations.

Data processing: the research team used basic techniques of analysis (statistics, Cronbach’s alpha, EFA, CFA, SEM) with the software SPSS 22 and AMOS 24.

== 3.2. Research model

The research team proposes a research model to investigate the intention of Vietnamese people to use cryptocurrency:

#let node(x, y, body) = place(dx: x - 27pt, dy: y - 12pt, box(width: 54pt, height: 24pt, stroke: 0.5pt, radius: 12pt, fill: white, inset: 1pt, align(center + horizon, text(size: 7.4pt, body))))
#let edge(x1, y1, x2, y2, label, at: 0.5) = {
  let (dx, dy) = (x2 - x1, y2 - y1)
  let len = calc.sqrt(calc.pow(dx, 2) + calc.pow(dy, 2))
  let (ux, uy) = (dx / len, dy / len)
  place(line(start: (x1 * 1pt, y1 * 1pt), end: ((x2 - 4 * ux) * 1pt, (y2 - 4 * uy) * 1pt), stroke: 0.55pt))
  place(polygon(fill: black, (x2 * 1pt, y2 * 1pt), ((x2 - 6 * ux + 2.2 * uy) * 1pt, (y2 - 6 * uy - 2.2 * ux) * 1pt), ((x2 - 6 * ux - 2.2 * uy) * 1pt, (y2 - 6 * uy + 2.2 * ux) * 1pt)))
  place(dx: (x1 + dx * at - 8) * 1pt, dy: (y1 + dy * at - 5) * 1pt, box(width: 16pt, height: 10pt, fill: white, align(center + horizon, text(size: 7pt, label))))
}
#figure(
  box(width: 238pt, height: 214pt, {
    edge(54, 14, 186, 104, [H2+], at: 0.5)
    edge(54, 51, 186, 107, [H3−], at: 0.36)
    edge(54, 53, 101, 104, [H4−], at: 0.42)
    edge(54, 88, 101, 107, [H5+], at: 0.45)
    edge(54, 125, 101, 110, [H6+], at: 0.45)
    edge(54, 162, 101, 113, [H7+], at: 0.42)
    edge(155, 109, 184, 109, [H1+], at: 0.4)
    edge(54, 200, 186, 114, [H8+], at: 0.5)
    node(27pt, 14pt)[Awareness]
    node(27pt, 51pt)[Risk]
    node(27pt, 88pt)[Trust]
    node(27pt, 125pt)[Usefulness]
    node(27pt, 162pt)[Ease of use]
    node(27pt, 200pt)[Social influence]
    node(128pt, 109pt)[Attitude]
    node(211pt, 109pt)[Intention to use]
  }),
  caption: [Proposed research model (redrawn in English). _Source: proposed by the authors._],
)

The model consists of the variables “perceived usefulness” and “perceived ease of use”, based on the technology acceptance model of Davis (1989), combined with 4 other factors, “awareness”, “perceived risk”, “perceived trust” and “social influence”, which are taken from earlier studies. All the scales that the research team used were taken from earlier work and adjusted after the qualitative research. The factors “trust”, “awareness” and “risk” each have 5 observed variables; the factors “ease of use”, “social influence” and “attitude” each have 4 observed variables; “usefulness” has 9 observed variables and “intention to use cryptocurrency” has 8 observed variables.#note[Figures 2 and 4 show three observed variables for “ease of use”, not four.]

= #pg(456) 4. Results and discussion

== 4.1. Descriptive statistics of the study sample

For the #d.n valid observations that the research team received, the descriptive statistics are presented in Table 1.

#figure(
  table(
    columns: (1fr, auto), align: (left, right),
    rule, [*Characteristic*], [*Share*], thin,
    ..d.table1_sample.map(g => (table.cell(colspan: 2)[_#g.group _], ..g.rows.map(r => (pad(left: 8pt, r.at(0)), share(r.at(1)))).flatten())).flatten(),
    rule,
  ),
  caption: [Statistics of the study sample. _Source: calculations by the research team._], placement: auto,
)

Women made up 62.69% of all respondents,#note[Table 1 prints 62.59%. The three shares for gender add up to 100% with 62.59%.] more than men. Most of the people who took part in the survey had a college or university education, corresponding to 88.11%; 6.64% of them had a postgraduate education and only 5.25% had an upper secondary or vocational secondary education or below. Most respondents lived in the North (77.27%), while 15.74% lived in the South and 6.99% in the Centre. Almost all respondents were unmarried, with a share of 95.8%.

== 4.2. Results of the model

The KMO values from the results of the model were 0.901 and 0.874 respectively, which shows that factor analysis is suitable for the study data. Bartlett’s test is statistically significant (sig = 0.000 < 0.05), which shows that the observed variables in the factors are correlated with each other.

#let kmo(t) = table(
  columns: (1.35fr, 1.2fr, auto), align: (left, left, right),
  rule,
  table.cell(colspan: 2)[Kaiser-Meyer-Olkin measure of sampling adequacy], num(t.kmo),
  thin,
  [Bartlett’s test of sphericity], [Approx. chi-sq.], num(t.chi_square),
  [], [df], str(t.df),
  [], [Sig.], num(t.sig),
  rule,
)
#figure(kmo(d.table2_kmo_attitude), caption: [KMO measure and Bartlett’s test for the independent factors of the dependent variable “attitude”.], placement: auto)
#figure(kmo(d.table3_kmo_intention), placement: auto, caption: [#pg(457) KMO measure and Bartlett’s test for the independent factors of the dependent variable “intention”. _Source: results from SPSS 22._])

Regarding the test of the variance extracted by the factors, the eigenvalues (initial eigenvalues) of the factors in the 2 models are all greater than 1. In addition, the total variance explained by the 4 factors in each model is 64.560% > 50% and 69.369% > 50% respectively, which shows that the EFA model is suitable and that the data are divided into groups according to the research team’s initial hypotheses.

The CFA results for the measures of model fit show that Chi-square/df = < 5, CFI > 0.9, TLI > 0.9, GFI > 0.8 and RMSEA < 0.08, so both research models fit the market [data]. The P-values of the observed variables that represent the factors are all \*\*\* (that is, 0.000), so the observed variables are confirmed as able to represent the factors in the CFA model well.

#place(top + center, scope: "parent", float: true, clearance: 1.2em)[
  #grid(
    columns: (1fr, 1fr), column-gutter: 0.8cm,
    [#figure(image("figures/figure2_cfa_attitude.png", height: 10.4cm), caption: [Results of the confirmatory factor analysis (CFA) for the model of the factors affecting “attitude”. _Source: results from SPSS 22 and AMOS 24._ Codes in Figures 2 to 5: THI usefulness, NT trust, RR risk, TDSD ease of use, TD attitude, NhTh awareness, AHXH social influence, YD intention.])],
    [#figure(image("figures/figure3_cfa_intention.png", height: 10.4cm), caption: [#pg(458) Results of the confirmatory factor analysis (CFA) for the model of the factors affecting “intention”. _Source: results from SPSS 22 and AMOS 24._])],
  )
]
#place(top + center, scope: "parent", float: true, clearance: 1.2em)[
  #grid(
    columns: (1fr, 1fr), column-gutter: 0.5cm,
    [#figure(image("figures/figure4_sem_attitude.png", width: 100%), caption: [SEM results for the model of the factors affecting “attitude”. _Source: results from SPSS 22 and AMOS 24._])],
    [#figure(image("figures/figure5_sem_intention.png", width: 100%), caption: [#pg(459) SEM results for the model of the factors affecting “intention”. _Source: results from SPSS 22 and AMOS 24._])],
  )
]

#pg(459) The measures of model fit show that Chi-square/df = 3.530 < 5, CFI = 0.955 > 0.9 and RMSEA = 0.071 < 0.08. The model therefore fits the market data.#note[These three values do not match the figures. Figure 4 (attitude) prints Chi-square/df = 3.492, CFI = 0.919 and RMSEA = 0.06620; Figure 5 (intention) prints 4.105, 0.917 and 0.074. All of them meet the thresholds named in the text.] The P-values of the independent variables are all below 0.05 (at the 95% confidence level), so the independent variables all show an influence on the dependent variable.#note[Table 4 shows two exceptions: social influence on intention (P = 0.269) and risk on attitude (P = 0.178).]

#let paths(outcome, rows) = (
  table.cell(colspan: 5)[_Dependent variable: #outcome _],
  ..rows.map(r => (pad(left: 8pt)[#r.from (#r.code)], num(r.estimate), num(r.se), num(r.cr), [#r.p])).flatten(),
)
#figure(
  table(
    columns: (1fr, auto, auto, auto, auto), align: (left, right, right, right, right),
    rule, [], [*Estimate*], [*S.E.*], [*C.R.*], [*P*], thin,
    ..paths("intention (YD)", d.table4_unstandardised_paths.intention), thin,
    ..paths("attitude (TD)", d.table4_unstandardised_paths.attitude), rule,
  ),
  caption: [Results of the SEM model: regression weights (group number 1, default model). The authors report \*\*\* as 0.000. _Source: results from SPSS 22 and AMOS 24._], placement: auto,
)

#pg(460) From the results in Table 4, we see that the factors “awareness”, “risk” and “social influence” have P-values below 0.05 (at the 95% confidence level), so these variables all show an influence on the dependent variable “attitude”. Similarly, the factors “usefulness”, “trust” and “ease of use” have P-values below 0.05 (at the 95% confidence level), so these independent variables all show an influence on the dependent variable “intention”.#note[The two dependent variables are the other way round in Tables 4 and 5: awareness, risk and social influence are tested on intention, and usefulness, trust, ease of use and also risk on attitude. Two P-values are not below 0.05: social influence on intention (0.269, H8 rejected) and risk on attitude (0.178, H4 rejected).]

#figure(
  table(
    columns: (1.5fr, auto, auto, auto, auto), align: (left, left, right, right, left),
    rule, [*Dependent variable*], [*Hyp.*], [*Std. coef.*], [*Sig.*], [*Result*], thin,
    ..d.table5_hypotheses.enumerate().map(((i, r)) => (..if i == 4 { (thin,) }, ..if i == 0 or i == 4 { (table.cell(rowspan: 4, r.outcome),) }, r.h, num(r.beta), num(r.p), r.result)).flatten(),
    rule,
  ),
  caption: [Results of the hypothesis tests. “Std. coef.” is the standardised regression coefficient. _Source: results from SPSS 22 and AMOS 24._], placement: auto,
)

== 4.3. Discussion of the results and some policy implications

Based on the results of the model, these are some points that we note from studying the factors that affect the acceptance of cryptocurrency in Vietnam:

Hypothesis H2 is accepted and has a fairly high coefficient of 0.325. An individual’s awareness thus has a fairly substantial effect on their intention to use cryptocurrency. This is similar to the results of Shahzad et al. (2018) and Ayedh et al. (2020), but contrary to the results of Almuraqab (2019). On the other hand, hypothesis H8 is not accepted, which means that the views of relatives, friends, supervisors, superiors and so on do not affect the decision to use it. This is completely contrary to most previous studies.#note[As printed. The text describes the next three studies as finding no significant effect of social influence either. Section 2.2.7 cites Arias-Oliva et al. (2020) for a positive effect; the reference list has one paper by these authors, dated 2019.] Specifically, Arias-Oliva et al. (2018) showed that social influence has an insignificant effect on the intention to use cryptocurrency. A similar result was confirmed by Walton et al. (2018) and Ayedh et al. (2020). On the other hand, Almuraqab (2019) showed that social influence has a significant effect on the intention to use cryptocurrency. And in the context of Thailand, social influence has the largest effect on the intention to use cryptocurrency (Tamphakdiphanit and Laokulrach, 2020). From the results, the authors point out that the characteristics of Vietnamese people affect their decisions: they are rather complacent and confident in their own understanding in a field that still has many risks.

The results show that “attitude” is the factor with the strongest effect on intention, with a standardised coefficient of 0.582. This is entirely reasonable, since the study takes its research model largely from the Technology Acceptance Model (TAM), and the result also agrees #pg(461) with most previous studies in the same field. Hypotheses H5, H6 and H7 are accepted, so we conclude that “usefulness”, “ease of use” and “trust” are factors with a positive effect on people’s attitude towards cryptocurrency. This is similar to the results of some previous studies by Alaeddin et al. (2018), Walton et al. (2018) and Albayati et al. (2020). Regarding usefulness, a notable point from the results is that the participants paid more attention to the characteristics of cryptocurrency as a safe means of storage and a fast and economical means of payment than to the profits it brings. Specifically, the technological basis of cryptocurrency allows users to have full control of their assets instead of depending entirely on financial intermediaries. Still on the role of today’s financial intermediaries, the fact that individuals increasingly see cryptocurrency as a convenient means of payment with a low cost has highlighted some weaknesses of financial intermediaries, namely limits of space and time and transaction costs that are too high. In addition, ease of use and individuals’ trust in cryptocurrency are also factors that help to promote the use of cryptocurrency for different purposes. Indeed, the results show that cryptocurrency brings trust because it guarantees privacy, its modern technology is highly secure, and there is trust in the other parties to a transaction, such as users, exchange owners and related platforms. The State should therefore pay attention to these benefits of the technologies related to cryptocurrency, and continue to invest in developing the country’s digital fiat currency, similar to those that some countries such as China are testing. This would give an opportunity to reduce transactions and payments through cryptocurrency, which are extremely difficult to control at present. Financial intermediaries should pay special attention to the information that they are collecting and controlling right now, and also to the cost of each transaction. It seems that all of the above exceed the limits of individual customers.

In contrast, hypothesis H4 is not accepted. That is, the risks related to cryptocurrency are not yet great enough to make attitude towards cryptocurrency less favourable. This is contrary to the results of Walton et al. (2018). But regarding the effect on the intention to accept and use cryptocurrency, they have an insignificant negative effect, with an effect coefficient [no value given]; in other words, hypothesis H3 is accepted.#note[The sentence gives no value after “hệ số ảnh hưởng” (effect coefficient). It is unclear whether “không đáng kể” (insignificant) means a small effect or one that is not statistically significant. Table 5 gives a coefficient of −0.176 with P = 0.000.] This agrees with most previous studies. Specifically, Mendoza-Tello et al. (2018) and Arias-Oliva et al. (2019) show that perceived risk is not significant in explaining the intention to use cryptocurrency. From another angle, Walton and Johnston (2018) show that perceived security risk does not affect attitude or the intention to use Bitcoin. The authors point out that risk does not affect attitude because an individual’s attitude towards a behaviour is determined by their beliefs about the outcomes of the behaviour and their evaluation of the potential of those outcomes. Meanwhile, cryptocurrency holds out a great deal of promise of superior profits, as well as the superior applications in payment and asset management mentioned above, and this raises many expectations among users. Some aspects of risk that the participants were concerned about include the evaporation of value (depreciation), illegal activities, hackers and device failures. It can be seen that the promised benefits and potential of cryptocurrency are #pg(462) greater than the risks that people can perceive. The consequence is that in Vietnam there are now very many cases of people being deceived into investing in fake exchanges and being lured into buying fraudulent cryptocurrencies that have no intrinsic value. Therefore, to better control the acceptance and use of cryptocurrency in the community, authorities at all levels need methods that help the community become more aware of the risks they may face, through information campaigns. At the same time, false information and advertising about cryptocurrency, and about the exchanges of companies and their partners, need to be managed better.

= 5. Conclusion

This study builds on the Technology Acceptance Model (TAM) and the Theory of Planned Behaviour (TPB). The results add new perspectives on the intention to use cryptocurrency in the context of Vietnam, where studies in the same field are still limited. The authors also point out that, to better manage the acceptance and use of cryptocurrency in the community, the State and financial intermediaries need to have separate tasks. Specifically, the State needs measures to better manage the spread of false information, and should continue to increase investment in developing a digital fiat currency. As for financial centres,#note[The Vietnamese text has “trung tâm tài chính” (financial centres) here. The rest of the paper speaks of financial intermediaries, “trung gian tài chính”.] they need to reconsider issues such as transaction costs and privacy, and from there set new directions and tactics to compete with cryptocurrency technology and continue to develop in the future.

In this study, we also acknowledge the following limitations: (1) we have not yet offered specific management policies for the State or specific solutions for financial intermediaries. In the near future, we will continue to investigate in order to resolve the issues raised by the results; (2) limitations in the sample. We recognise that the participants did not yet cover all groups comprehensively, and we will try to increase the number of survey participants in other age groups in the future.

= References

#block[
  #set text(size: 8.3pt)
  #set par(spacing: 0.42em, justify: false, leading: 0.5em)
  _The list is as printed, including entries that appear twice. Some works cited in the text are not in it, and some years in the text differ from those in the list._
  #for (i, r) in read("references_as_printed.txt").split("\n").enumerate() [
    #grid(columns: (1.6em, 1fr), [#(i + 1).], r)
  ]
]
