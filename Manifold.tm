<TeXmacs|2.1.5>

<project|FullBook.tm>

<style|<tuple|book|preview-ref>>

<\body>
  <chapter|Differentiable Manifolds>

  Consider the space of <math|\<bbb-R\><rsup|n>> of <math|n>-tuples of real
  numbers. Using [theorem: <reference|vector space F^n>] there exist a
  canonical way to make this a <math|n>-dimensional vector space
  <math|<around*|\<langle\>|\<bbb-R\><rsup|n>,+,\<cdot\>|\<rangle\>>>.
  Further we can use [example: <reference|normed maximum norm R^n>] to define
  a norm <math|<around*|\<\|\|\>||\<\|\|\>><rsub|n>> making
  <math|<around*|\<langle\>|\<bbb-R\><rsup|n>,<around*|\<\|\|\>||\<\|\|\>><rsub|n>|\<rangle\>>>
  a normed space and <math|<around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|\<rangle\>>>
  a topological space. This allows use to build a rich framework of theorems,
  propositions, lemmas for <math|\<bbb-R\><rsup|n>> including linear algebra,
  differentiation, continuity, etc.. The idea of a manifold is that we have a
  abstract space of points that is locally homeomorphic with a open subset of
  <math|\<bbb-R\><rsup|n>> allowing us to use this rich framework on
  <math|M>, even if <math|M> is not a vector space or normed space.\ 

  <section|Topological Manifolds>

  As we have to deal a lot with homeomorphisms between subsets of topological
  spaces the following theorem will be usefully.

  <\theorem>
    <label|continuity homeomorphism and restriction (1)>Let
    <math|<around*|\<langle\>|X,\<cal-T\><rsub|X>|\<rangle\>>> and
    <math|<around*|\<langle\>|Y,\<cal-T\><rsub|Y>|\<rangle\>>> be topologies
    and <math|B\<subseteq\>A\<subseteq\>X>, <math|C\<subseteq\>Y> and

    <\equation*>
      f:A\<rightarrow\>C<text| a homeomorphism using the topologies
      ><around*|(|\<cal-T\><rsub|X>|)><rsub|\|A><text| and
      ><around*|(|\<cal-T\><rsub|Y>|)><rsub|\|C>
    </equation*>

    then\ 

    <\equation*>
      f<rsub|\|B>:B\<rightarrow\>f<around*|(|B|)><text| is a homeomorphism
      using the topologies ><around*|(|\<cal-T\><rsub|X>|)><rsub|\|B><text|
      and ><around*|(|\<cal-T\><rsub|Y>|)><rsub|\|f<around*|(|B|)>>
    </equation*>
  </theorem>

  <\proof>
    Using [theorem: <reference|continuity homeomorphism and restriction>] it
    follows that\ 

    <\equation*>
      f<rsub|\|B>:B\<rightarrow\>f<around*|(|B|)><text| is a homeomorphism
      using the topologies ><around*|(|<around*|(|\<cal-T\><rsub|X>|)><rsub|\|A>|)><rsub|\|B><text|
      and ><around*|(|<around*|(|\<cal-T\><rsub|Y>|)><rsub|\|C>|)><rsub|\|f<around*|(|B|)>>
    </equation*>

    As <math|B\<subseteq\>A> we have <math|f<around*|(|B|)>\<subseteq\>f<around*|(|A|)>=C>
    hence using [theorem: <reference|topology subsubspace topology>] it
    follows that <math|<around*|(|<around*|(|\<cal-T\><rsub|X>|)><rsub|\|A>|)><rsub|\|B>=<around*|(|\<cal-T\><rsub|X>|)><rsub|\|B>>
    and <math|<around*|(|<around*|(|\<cal-T\><rsub|Y>|)><rsub|\|C>|)><rsub|\|f<around*|(|B|)>>=<around*|(|\<cal-T\><rsub|Y>|)><rsub|f<around*|(|B|)>>>
    from which it follows that\ 

    <\equation*>
      f<rsub|\|B>:B\<rightarrow\>f<around*|(|B|)><text| is a homeomorphism
      using the topologies ><around*|(|\<cal-T\><rsub|X>|)><rsub|\|B><text|
      and ><around*|(|\<cal-T\><rsub|Y>|)><rsub|\|f<around*|(|B|)>>
    </equation*>
  </proof>

  <subsection|Definitions >

  In this section we are interresed only in the topology on
  <math|\<bbb-R\><rsup|n>> and not in the norm that defines this topology.
  Luckely, using \ [see \ theorem: <reference|normed equivalent norms in
  R^n>], all norms on <math|\<bbb-R\><rsup|n>> are equivalent [meaning that
  they generate the same topology]. We use the following notation convention
  for the topology on <math|\<bbb-R\><rsup|n>>.

  <\notation>
    <label|msnifolf topology>Let <math|n\<in\>\<bbb-N\>> then
    <math|\<cal-T\><rsub|\<bbb-R\><rsup|n>>> is defined by
    <math|\<cal-T\><rsub|\<bbb-R\><rsup|n>>=\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|m>>>
    [see example: <reference|normed maximum norm R^n>]. Hence if
    <math|<around*|\<\|\|\>||\<\|\|\>>> is any norm on
    <math|\<bbb-R\><rsup|n>> then by [theorem: <reference|normed equivalent
    norms in R^n>] <math|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>=\<cal-T\><rsub|\<bbb-R\><rsup|n>>>.
  </notation>

  <\definition>
    <label|manifold topological><dueto|Topological Manifold>Let
    <math|n\<in\>\<bbb-N\>> then <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    is a <math|n>-dimensional topological manifold iif\ 

    <\enumerate>
      <item><math|\<cal-T\>> is a second countable Hausdorff topology

      <item><math|\<forall\>p\<in\>M> <math|\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>
      such that\ 

      <\enumerate>
        <item><math|p\<in\>U>

        <item><math|\<varphi\><around*|(|U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>

        <item><math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
        homeomorphism using the subspace topologies
        <math|\<cal-T\><rsub|\|U>> and <math|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>>
        [see definition: <reference|topology subspace topology>].
      </enumerate>
    </enumerate>

    <\enumerate>
      <item><math|\<cal-T\>> is a second countable Hausdorff topology on
      <math|M> [see definitions: <reference|separation Hausdorff>,
      <reference|separation second countable topological space>].

      <item><math|\<forall\>p\<in\>M> there exists a <math|n>-coordinate
      chart <math|<around*|(|U,\<varphi\>|)>> such that <math|p\<in\>U>.
    </enumerate>

    <\note>
      The Hausdorff and second countable requirement will be used later to
      prove the existence of countable atlasses, partitions of unity and
      Riemann metrics.
    </note>
  </definition>

  <\definition>
    <label|manifold cooridinate chart><index|coordinate
    chart><dueto|Coordinate Chart>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold then

    <\equation*>
      <around*|(|U,\<varphi\>|)>\<in\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M><text|
      [see [definition: <reference|function B^A>] for the definition of
      <math|<around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>]>
    </equation*>

    is a <with|font-series|bold|<math|>coordinate chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>> iff\ 

    <\enumerate>
      <item><math|\<varphi\><around*|(|U|)>\<in\>\<cal-T\><rsub|\<bbb-E\><rsup|n>>>

      <item><math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
      homeomorphism using the subspace topologies <math|\<cal-T\><rsub|\|U>>
      and <math|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>>
      [see definition: <reference|topology subspace topology>].
    </enumerate>

    Let <math|p\<in\>M> then we say that <with|font-series|bold|<math|<around*|(|U,\<varphi\>|)>>
    is centered at <math|p>> iff <math|\<varphi\><around*|(|p|)>=0>.

    \;

    In essence a <math|n>-coordinate chart is a pair
    <math|<around*|(|U,\<varphi\>|)>> of a a open set in <math|M> and a
    homeomorphism <math|<rigid|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>>>
    between the open sets <math|U> and <math|\<varphi\><around*|(|U|)>>.
  </definition>

  The following easy lemma concerning coordinate charts will be usefull in
  proofs later.

  <\lemma>
    <label|lemma 23.5.10>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold and <math|<around*|(|U,\<varphi\>|)>> a
    <math|n>-coordinate chart on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    then we have:

    <\enumerate>
      <item><math|\<forall\>V\<in\>\<cal-T\><rsub|\|U>> we have
      <math|\<varphi\><around*|(|V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>.

      <item><math|\<forall\>V\<in\>\<cal-T\>> we have that
      <math|\<varphi\><around*|(|V<big|cap>U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>.
      <math|>

      <item><math|\<forall\>V\<in\>\<cal-T\>> with <math|V\<subseteq\>U> we
      have <math|\<varphi\><around*|(|V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>.
    </enumerate>
  </lemma>

  <\proof>
    First note that by [theorem: <reference|topology subspace topology>]

    <\equation>
      <label|eq 23.1.1000>\<cal-T\><rsub|\|U>=<around*|{|U<big|cap>W\|W\<in\>\<cal-T\>|}><text|
      and ><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>=<around*|{|\<varphi\><around*|(|U|)><big|cap>W\|W\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>|}>
    </equation>

    As <math|U\<in\>\<cal-T\>> and <math|\<varphi\><around*|(|U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>
    [by the definition of a <math|n>-coordinate chart] we can use [theorem:
    <reference|topology subspace topology open subset>] giving\ 

    <\equation>
      <label|eq 23.2.1000>\<cal-T\><rsub|\|U>\<subseteq\>\<cal-T\><text| and
      ><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>\<subseteq\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation>

    Now we have:\ 

    <\enumerate>
      <item>Let <math|V\<in\>\<cal-T\><rsub|\|U>> then as
      <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
      homeomorphism [using <math|\<cal-T\><rsub|\|U>> and
      <math|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>>]
      it follows that <math|\<varphi\><around*|(|U|)>\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>>.
      Combining this result with [eq: <reference|eq 23.2.1000>] proves that\ 

      <\equation*>
        \<varphi\><around*|(|V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
      </equation*>

      <item>Let <math|V\<in\>\<cal-T\>> then by [eq: <reference|eq
      23.1.1000>] <math|V<big|cap>U\<in\>\<cal-T\><rsub|\|U>> so that by
      <math|<around*|(|1|)>>\ 

      <\equation*>
        \<varphi\><around*|(|V<big|cap>U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
      </equation*>

      <item>Let <math|V\<in\>\<cal-T\>> with <math|V\<subseteq\>U> then we
      have\ 

      <\equation*>
        \<varphi\><around*|(|V|)><below|=|V\<subseteq\>U>\<varphi\><around*|(|V<big|cap>U|)><below|\<in\>|<around*|(|2|)>>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
      </equation*>
    </enumerate>
  </proof>

  <\theorem>
    <label|manifold restriction of a chart is a chart>Let
    <math|n\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological space,
    <math|<around*|(|U,\<varphi\>|)>> a chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|V\<in\>\<cal-T\>> with <math|V\<subseteq\>U> then
    <math|<around*|(|V,\<varphi\><rsub|\|V>|)>> is a coordinate chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
  </theorem>

  <\proof>
    As <math|<around*|(|U,\<varphi\>|)>> is a chart we have that\ 

    <\equation*>
      U\<in\>\<cal-T\><text|, >\<varphi\><around*|(|U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>><text|
      and >\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)><text| is a
      homeomorphism [using topologies> \<cal-T\><rsub|\|U><text|,
      ><around*|(|\<cal-T\><rsub|\|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>><text|].>
    </equation*>

    Using [theorem: <reference|continuity homeomorphism and restriction (1)>]
    it follows then that\ 

    <\equation*>
      \<varphi\><rsub|\|V>:V\<rightarrow\>\<varphi\><around*|(|V|)><below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>\<varphi\><rsub|\|V><around*|(|V|)><text| is a
      homeomorphism> <text|[using >topologies \<cal-T\><rsub|\|V><text|,
      ><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><rsub|\|V><around*|(|U|)>><text|]>
    </equation*>

    As <math|V=U<big|cap>V> it follows from [lemma: <reference|lemma
    23.5.10>] also that\ 

    <\equation*>
      \<varphi\><rsub|\|V><around*|(|V|)><below|=|<text|[theorem:
      <reference|function restricted function
      properties>(3)]>>\<varphi\><around*|(|V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation*>

    To summarize we have that <math|V\<in\>\<cal-T\>>,
    <math|\<varphi\><rsub|\|V><around*|(|V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>
    and <math|\<varphi\><rsub|\|V>:V\<rightarrow\>\<varphi\><rsub|\|V><around*|(|V|)>>
    is a homeomorphism so that by definition
    <math|<around*|(|V,\<varphi\><rsub|\|V>|)>> is a <math|n>-chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>.
  </proof>

  <\definition>
    <label|manifold atlas><index|atlas><dueto|Atlas>Let
    <math|n\<in\>\<bbb-N\>> and <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold then
    <math|<rigid|\<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>>
    is a <with|font-series|bold|<math|>atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>> iff

    <\enumerate>
      <item><math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> we
      have that <math|<around*|(|U,\<varphi\>|)>> is a coordinate
      <math|>chart on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>

      <item><math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U>
    </enumerate>
  </definition>

  Using the previous definitions we have the following equivalent definitian
  of a topological manifold.

  <\theorem>
    <label|manifold topological (1)>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a Hausdorff second
    countable topological space then we have:

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>><text|
      is a topological manifold>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|\<exists\>\<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M><text|
      such that >\<cal-A\><text| is a ><text|atlas on
      ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    <space|1em>

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
      is a topological manifold we have <math|\<forall\>p\<in\>M>
      <math|\<exists\><around*|(|U<rsub|p>,\<varphi\><rsub|p>|)>\<in\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>
      such that <math|p\<in\>U<rsub|p>> and
      <math|<around*|(|U<rsub|p>,\<varphi\><rsub|p>|)>> is a
      <math|n>-coordinate chart. Define <math|\<cal-A\>=<around*|{|<around*|(|U<rsub|p>,\<varphi\><rsub|p>|)>\<in\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>\|p\<in\>M|}>>
      then we have\ 

      <\enumerate>
        <item><math|\<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>

        <item><math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>
        <math|<around*|(|U,\<varphi\>|)>> is a <math|n>-coordinate chart on
        <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>

        <item>Let <math|p\<in\>M> then <math|<around*|(|U<rsub|p>,\<varphi\><rsub|p>|)>\<in\>\<cal-T\>>
        and <math|p\<in\>U> so that <math|p\<in\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U>
        which proves that <math|M\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>>U>.
        As <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> we have
        <math|U\<in\>\<cal-T\>\<Rightarrow\>U\<subseteq\>M> we have\ 

        <\equation*>
          M\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U\<subseteq\>M<text|
          so that >M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U
        </equation*>
      </enumerate>

      Hence\ 

      <\equation*>
        \<cal-A\><text| is a >n<text|-atlas on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation*>

      <item*|<math|\<Leftarrow\>>>By the hypothesis there exist a
      <math|n>-atlas <math|\<cal-A\>> on <math|M>. Let <math|p\<in\>M> then
      as <math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U>
      there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> such
      that <math|p\<in\>\<cal-A\>>. As <math|\<cal-A\>> is a <math|n>-atlas
      on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
      <math|<around*|(|U,\<varphi\>|)>> is a <math|n>-coordinate chart on
      <math|<around*|\<langle\>|M,\<varphi\>|\<rangle\>>>. So it follows from
      [definition: <reference|manifold topological>] that\ 

      <\equation*>
        <around*|\<langle\>|M,\<cal-T\>|\<rangle\>><text| is a
        >n<text|-dimensional topological manifold>
      </equation*>
    </description>
  </proof>

  <\definition>
    <label|manifold coordinate domain><index|coordinate
    domain><dueto|Coordinate Domain>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold then <math|U\<in\>\<cal-T\>> is a
    <with|font-series|bold|<math|>coordinate <math|n>-domain> if there exist
    a <math|\<varphi\>\<in\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>> such
    that <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>.
  </definition>

  <\definition>
    <label|manifold coordinate ball and cube><index|coordinate
    ball><index|coordinate cube><dueto|Coordinate Ball or Cube>Let
    <math|n\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold and <math|U\<in\>\<cal-T\>>
    then we say that:

    <\enumerate>
      <item><math|U> is a <with|font-series|bold|coordinate <math|n>-ball> if
      there exists a <math|\<varphi\>\<in\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>,
      a <math|x\<in\>\<bbb-R\><rsup|n>> and a
      <math|\<delta\>\<in\>\<bbb-R\><rsup|+>> such that
      <math|<around*|(|U,\<varphi\>|)>> is a <math|n>-coordinate chart with
      <math|\<varphi\><around*|(|U|)>=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>>
      where <math|<around*|\<\|\|\>||\<\|\|\>><rsub|e>> is defined by
      <math|<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>=<sqrt|<big|sum><rsub|i=1><rsup|n>x<rsub|i><rsup|2>>>
      is the Euclidean norm [see definition: <reference|inner euclidean norm
      real numbers>]].

      <item><math|U> is a <with|font-series|bold|coordinate <math|n>-cube> if
      there exists a <math|\<varphi\>\<in\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>,
      a <math|x\<in\>\<bbb-R\><rsup|n>> and a
      <math|\<delta\>\<in\>\<bbb-R\><rsup|+>> such that
      <math|<around*|(|U,\<varphi\>|)>> is a <math|n>-coordinate chart with
      <math|\<varphi\><around*|(|U|)>=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n>><around*|(|x,\<delta\>|)>>
      where <math|<around*|\<\|\|\>||\<\|\|\>><rsub|n>> is defined by
      <math|<rigid|<around*|\<\|\|\>|x|\<\|\|\>><rsub|n>=max<around*|(|<around*|{|<around*|\||x<rsub|i>|\|>\|i\<in\><around*|{|1,\<ldots\>,n|}>|}>|)>>>
      is the maximum norm [see example: <reference|normed maximum norm R^n>.
    </enumerate>
  </definition>

  <subsection|Examples of topological manifolds>

  A trivial example of a topological manifold is a second countable Hausdorff
  topological space that is homeomorphic to a open subset of
  <math|\<bbb-R\><rsup|n>>.

  <\example>
    <label|manifold trivial example>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a second countable
    Hausdorff topological space such that there exists a homeomorphism
    <math|\<varphi\>:M\<rightarrow\>V> where
    <math|V\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>> then
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is a
    <math|n>-dimensional topological space with atlas
    <math|<around*|{|<around*|(|M,\<varphi\>|)>|}>>.
  </example>

  <\proof>
    As <math|M\<in\>\<cal-T\>>, <math|\<varphi\><around*|(|M|)>=V\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>
    it follows that <math|<around*|(|M,\<varphi\>|)>> is a
    <math|n>-coordinate chart on <math|<around*|\<langle\>|M,\<varphi\>|\<rangle\>>>.
    Further <math|\<forall\>p\<in\>M> we have trivially that <math|p\<in\>M>
    which proves that\ 

    <\equation*>
      <around*|\<langle\>|M,\<cal-T\>|\<rangle\>><text| is a
      >n<text|-dimensional topological manifold with atlas
      ><around*|{|<around*|(|M,\<varphi\>|)>|}>
    </equation*>
  </proof>

  <\example>
    <label|manifold real numbers form a topological
    manifold><math|<around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>|)>>
    is a <math|1>-dimensional topological manifold and
    <math|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>> is a atlas on
    <math|<around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>|\<rangle\>>>
    where\ 

    <\equation*>
      \<varphi\>:\<bbb-R\>\<rightarrow\>\<bbb-R\><rsup|1><text| is defined by
      >\<varphi\><around*|(|x|)>=<around*|(|x|)><text| [here
      ><around*|(|x|)><text| is a tuple of one element where
      ><around*|(|x|)><rsub|1>=x<text|]>
    </equation*>
  </example>

  <\proof>
    First using [theorem: <reference|separation metric spaces are Hausdorff>]

    <\equation*>
      <around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>|\<rangle\>><text|
      is a Hausdorff topological space>
    </equation*>

    and using [example: <reference|separation R^n is second countable>]

    <\equation*>
      <around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>|\<rangle\>><text|
      is second countable>
    </equation*>

    Define\ 

    <\equation*>
      \<varphi\>:\<bbb-R\>\<rightarrow\>\<bbb-R\><rsup|1><text| by
      >\<varphi\><around*|(|x|)>=<around*|(|x|)><text| [here
      ><around*|(|x|)><text| is a tuple of one element where
      ><around*|(|x|)><rsub|1>=x<text|]>
    </equation*>

    then by [example: <reference|continuity R and R^1 are homeomorphism>]
    <math|\<varphi\>> is a homeomorphism. Using then [theorem:
    <reference|manifold trivial example>] completes the proof.
  </proof>

  <\example>
    <label|manifold canonical example>Let <math|n\<in\>\<bbb-N\>> then
    <math|<around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|\<bbb-R\><rsup|n>>|\<rangle\>>>
    is a <math|n>-dimensional topological manifold with atlas
    <math|<around*|{|<around*|(|\<bbb-R\><rsup|n>,Id<rsub|\<bbb-R\><rsup|n>>|)>|}>>.
  </example>

  <\proof>
    By [example: <reference|separation R^n is second countable>] and
    [theorem: <reference|separation metric spaces are Hausdorff>] we have
    that\ 

    <\equation*>
      <around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n>>|\<rangle\>><text|
      is second countable><infix-and>Hausdorff
    </equation*>

    Further by [example: <reference|continuity Id is a homeomorphism>]
    <math|Id<rsub|\<bbb-R\><rsup|n>>:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\><rsup|n>>
    is a homeomorphism between the open sets <math|\<bbb-R\><rsup|n>> and
    <math|\<bbb-R\><rsup|n>>. Using [example: <reference|manifold trivial
    example>] finishes the proof.
  </proof>

  <\example>
    <label|manifold open subset of R^n is a topological manifold>Let
    <math|n\<in\>\<bbb-N\>>, <math|U\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>
    be a open subset of <math|\<bbb-R\><rsup|n>> then
    <math|<around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>|\<rangle\>>>
    is a <math|n>-dimensional toological manifold with atlas
    <math|<around*|{|<around*|(|U,Id<rsub|U>|)>|}>> where
    <math|Id<rsub|U>:U\<rightarrow\>U> is defined by
    <math|Id<rsub|U><around*|(|x|)>=x>.
  </example>

  <\proof>
    First using [example: <reference|separation R^n is second countable>] and
    [theorem: <reference|separation metric spaces are Hausdorff>] we have
    that\ 

    <\equation*>
      <around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n>>|\<rangle\>><text|
      is second countable><infix-and>Hausdorff
    </equation*>

    so that by [theorem: <reference|separation and subspaces>]

    <\equation*>
      <around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>|\<rangle\>><text|
      is Hausdorff and Second Countable>
    </equation*>

    Further [example: <reference|separation R^n is second countable>] it
    follows that\ 

    <\equation*>
      Id<rsub|U>:U\<rightarrow\>U<text| is a homeomorphism using the
      topologies ><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U><text|,
      ><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>
    </equation*>

    Using [example: <reference|manifold trivial example>] complets the proof.
  </proof>

  Every open subset of a <math|n>-dimensional topological manifold is a
  <math|n>-dimensional topological manifold.

  <\example>
    <label|manifold open set is a sub manifold>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> be a
    <math|n>-dimensional topological manifold and <math|U\<in\>\<cal-T\>> a
    open subset of <math|M> then <math|<around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>>>
    is a <math|n>-dimensional topological manifold. Further if
    <math|<around*|\<langle\>|V,\<varphi\>|\<rangle\>>> is a coordinate chart
    on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then
    <math|<around*|\<langle\>|V<big|cap>U,\<varphi\><rsub|\|U<big|cap>V>|\<rangle\>>>
    is a coordinate chart on <math|<around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>>>.
  </example>

  <\proof>
    Using [theorem: <reference|separation and subspaces>] it follows that

    <\equation>
      <label|eq 23.1.4><around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>><text|
      is Hausdorff and Second Countable>
    </equation>

    Let <math|u\<in\>U> then, as <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    is a topological manifold, there exists a <math|n>-coordinate chart
    <math|<around*|(|V,\<varphi\>|)>> with <math|x\<in\>V>. As
    <math|u\<in\>U> and <math|u\<in\>V> it follows\ 

    <\equation>
      <label|eq 23.1.3>u\<in\>V<big|cap>U\<in\>\<cal-T\><rsub|\|U>
    </equation>

    Using [lemma: <reference|lemma 23.5.10>] it follows that

    <\equation>
      <label|eq 23.2.3>\<psi\><around*|(|V<big|cap>U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation>

    Further by [theorem: <reference|continuity homeomorphism and
    restriction>] we have as <math|\<psi\>:V\<rightarrow\>\<psi\><around*|(|V|)>>
    is a homeomorphism and <math|V<big|cap>U\<subseteq\>V> that\ 

    <\equation*>
      \<psi\><rsub|\|V<big|cap>U>:V<big|cap>U\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a homeomorphism using ><around*|(|\<cal-T\><rsub|\|V>|)><rsub|\|V<big|cap>U><text|,
      ><around*|(|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<psi\><around*|(|V|)>>|)><rsub|\|\<varphi\><around*|(|V<big|cap>U|)>>
    </equation*>

    As <math|\<varphi\><around*|(|V<big|cap>U|)>\<subseteq\>\<varphi\><around*|(|V|)>>
    it follows from [theorem: <reference|topology subsubspace topology>] that

    <\equation*>
      <around*|(|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<psi\><around*|(|V|)>>|)><rsub|\|\<varphi\><around*|(|V<big|cap>U|)>>=<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|V<big|cap>U|)>>
    </equation*>

    Further as <math|V<big|cap>U\<subseteq\>U> and
    <math|V<big|cap>U\<subseteq\>V> it follows from [theorem:
    <reference|topology subsubspace topology>] that\ 

    <\equation*>
      <around*|(|\<cal-T\><rsub|\|U>|)><rsub|\|V<big|cap>U>=\<cal-T\><rsub|\|V<big|cap>U>=<around*|(|\<cal-T\><rsub|\|V>|)><rsub|\|V<big|cap>U>
    </equation*>

    Hence\ 

    <\equation>
      <label|eq 23.3.3>\<varphi\><rsub|\|V<big|cap>U>:V<big|cap>U\<rightarrow\>\<varphi\><around*|(|V<big|cap>U|)><text|
      is a homeomorphism using \ ><around*|(|\<cal-T\><rsub|\|U>|)><rsub|\|V<big|cap>U>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>
    </equation>

    Using the fact that <math|u\<in\>U> has been chosen arbitrary together
    with [eqs: <reference|eq 23.1.4>,<reference|eq 23.1.3>, <reference|eq
    23.2.3>, <reference|eq 23.3.3>] proves by [definition:
    <reference|manifold topological>] that\ 

    <\equation*>
      <around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>><text| is a
      topological manifold>
    </equation*>
  </proof>

  A less trivial example is the <math|n>-dimensional unit sphere
  <math|S<rsup|n>> embedded in <math|\<bbb-R\><rsup|n+1>>. For this example
  we need the following lemma.

  <\lemma>
    <label|lemma 23.13.8>Let <math|n\<in\>\<bbb-N\>> then\ 

    <\equation*>
      <around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i><rsup|2>\<less\>1|}><below|=|<text|[example:
      <reference|inner euclidean norm real
      numbers>]>><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsub|e><rsup|2>\<less\>1|}><text|
      is a open set in >\<bbb-R\><rsup|n>
    </equation*>

    and\ 

    <\equation*>
      \<zeta\>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|i=1><rsup|n>x<rsub|i><rsup|2>\<less\>1|}>\<rightarrow\>\<bbb-R\><text|
      defined by >\<zeta\><around*|(|x|)>=<sqrt|1-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsup|2><rsub|i>>
    </equation*>

    is of class <math|C<rsup|\<infty\>>>. In particular it follows that
    <math|\<zeta\>> is a continuous function.
  </lemma>

  <\proof>
    Let <math|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsub|e><rsup|2>\<less\>1|}>>
    then <math|<around*|\<\|\|\>|x|\<\|\|\>><rsub|e><rsup|2>\<less\>1> so
    that by the monotonicity of <math|<sqrt|>> [see theorem:
    <reference|complex square root properties (1)>]
    <math|<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>\<less\>1>. Let
    <math|\<delta\><rsub|x>=1-<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>\<in\>\<bbb-R\><rsup|+>>
    then we have for <math|y\<in\>\<bbb-B\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\><rsub|x>|)>>
    that

    <\equation*>
      <around*|\<\|\|\>|y|\<\|\|\>><rsub|e>=<around*|\<\|\|\>|y-x+x|\<\|\|\>><rsub|e>\<leqslant\><around*|\<\|\|\>|x-y|\<\|\|\>><rsub|e>+<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>\<less\>\<delta\><rsub|x>+<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>=1-<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>+<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>=1
    </equation*>

    so that

    <\equation*>
      <around*|\<\|\|\>|y|\<\|\|\>><rsub|e>\<less\>1
    </equation*>

    For <math|<around*|\<\|\|\>|y|\<\|\|\>><rsub|e>> we have either

    <\description>
      <item*|<math|<around*|\<\|\|\>|y|\<\|\|\>><rsub|e>=0>>Then
      <math|<around*|\<\|\|\>|y|\<\|\|\>><rsub|e><rsup|2>=0\<less\>1>\ 

      <item*|<math|0\<less\><around*|\<\|\|\>|y|\<\|\|\>><rsub|e>>>Then we
      have by [theorem:<reference|complex RC order properties>(15)] that
      <math|<around*|\<\|\|\>|y|\<\|\|\>><rsup|2><rsub|e>\<less\>1<rsup|2>=1>
    </description>

    hence we have in all cases that <math|<around*|\<\|\|\>|y|\<\|\|\>><rsub|e><rsup|2>\<less\>1>
    or <math|y\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>>.
    So it follows that <math|<rigid|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\><rsub|x>|)>\<subseteq\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>>>
    which, as this is valid for every <math|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>,>
    proves that\ 

    <\equation*>
      <around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>\<in\>\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>=\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation*>

    Let <math|i\<in\><around*|{|1,\<ldots\>,n|}>> then by [theorem:
    <reference|diff projection functon is infinite times differentiable>]
    <math|\<pi\><rsub|i>:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\>> is of
    class <math|C<rsup|\<infty\>>> so that by [theorem: <reference|diff
    higher order power function>] <math|<around*|(|\<pi\><rsub|i>|)><rsup|2>>
    is also of class <math|C<rsup|\<infty\>>>. Further using [theorem:
    <reference|diff higher order differential is linear>] and [example:
    <reference|diff constant function is infinitely times differentiable>] it
    follows that\ 

    <\equation*>
      C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Applying then [corollary: <reference|diff class C^n sub-sets>] it follows
    that\ 

    <\equation*>
      <around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><rsub|\|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Let <math|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>>
    then <math|<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i><rsup|2>=<around*|\<\|\|\>|x|\<\|\|\>><rsub|e><rsup|2>\<less\>1>
    so that

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><rsub|\|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>><around*|(|x|)>>|<cell|=>|<cell|1-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i><around*|(|x|)>|)><rsup|2>>>|<row|<cell|>|<cell|=>|<cell|1-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i><rsup|2>>>|<row|<cell|>|<cell|\<in\>>|<cell|<around*|]|0,\<infty\>|[>>>>>
    </eqnarray*>

    hence\ 

    <\equation*>
      <around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><rsub|\|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>><around*|(|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>|)>\<subseteq\><around*|]|0,\<infty\>|[>
    </equation*>

    As by [corollary:y <reference|exp square root derivates>]
    <math|<sqrt|\<ast\>>:<around*|]|0,\<infty\>|[>\<rightarrow\>\<bbb-R\>> is
    of class <math|C<rsup|\<infty\>>> it follows from the chain rule [see
    theorem: <reference|diff chain rule higher order class>] that\ 

    <\equation*>
      <sqrt|\<ast\>>\<circ\><around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><rsub|\|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Finally as <math|\<forall\>x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>>\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<sqrt|\<ast\>>\<circ\><around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><rsub|\|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>>|)><around*|(|x|)>>|<cell|=>|<cell|>>|<row|<cell|<sqrt|<around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><rsub|\|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<around*|\<\|\|\>|x|\<\|\|\>><rsup|2><rsub|e>\<less\>1|}>><around*|(|x|)>>>|<cell|=>|<cell|>>|<row|<cell|<sqrt|<around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)><around*|(|x|)>>>|<cell|=>|<cell|>>|<row|<cell|<sqrt|1-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i><rsup|2>>>|<cell|=>|<cell|>>|<row|<cell|\<zeta\><around*|(|x|)>>|<cell|>|<cell|>>>>
    </eqnarray*>

    it follows that

    <\equation*>
      \<zeta\>=<sqrt|\<ast\>>\<circ\><around*|(|C<rsub|1>-<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<pi\><rsub|i>|)><rsup|2>|)>
    </equation*>

    which proves that\ 

    <\equation*>
      \<zeta\><text| is of class >C<rsup|\<infty\>>
    </equation*>
  </proof>

  <\example>
    <label|manifold sphere is a topological manifold>Let
    <math|n\<in\>\<bbb-N\>>, <math|S<rsup|n>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|<sqrt|<big|sum><rsub|i=1><rsup|n+1>x<rsub|i><rsup|2>>=<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>=1|}>>
    the unit sphere in <math|\<bbb-R\><rsup|n+1>> then\ 

    <\equation*>
      <around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|S<rsub|n>>|\<rangle\>><text|
      is a >n<text|-dimensional topological manifold>
    </equation*>

    Further if we define <math|\<forall\>i\<in\><around*|{|1,\<ldots\>,n+1|}>>\ 

    <\equation*>
      V<rsub|i><rsup|+>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|0\<less\>x<rsub|i>|}><text|
      and >V<rsup|-><rsub|i>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|x<rsub|i>\<less\>0|}>
    </equation*>

    <\equation*>
      \<psi\><rsup|+><rsub|i>:S<rsup|n><big|cap>V<rsup|+><rsub|i>\<rightarrow\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}><text|
      where ><around*|(|\<psi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|j><below|=|def><choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1><text|
      if >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>
    </equation*>

    <\equation*>
      \<psi\><rsup|-><rsub|i>:S<rsup|n><big|cap>V<rsup|-><rsub|i>\<rightarrow\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}><text|
      where ><around*|(|\<psi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|j><below|=|def><choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1><text|
      if >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>
    </equation*>

    then\ 

    <\equation>
      <label|eq 23.7.1000>S<rsup|n><big|cap>V<rsup|+><rsub|i>\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|)><rsub|\|S<rsup|n>><text|
      and >S<rsup|n><big|cap>V<rsup|-><rsub|i>\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|)><rsub|\|S<rsup|n>>
    </equation>

    <\equation*>
      \<psi\><rsup|+><rsub|i>,\<psi\><rsup|-><rsub|i><text| are
      homeomorphisms>
    </equation*>

    with inverses defined by\ 

    <\equation*>
      <around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>\<rightarrow\>S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      \ ><around*|(|<around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1><around*|(|x|)>|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation*>

    <\equation*>
      <around*|(|\<psi\><rsup|-><rsub|i>|)><rsup|-1>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>\<rightarrow\>S<rsup|n><big|cap>V<rsup|-><rsub|i><text|
      ><around*|(|<around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1><around*|(|x|)>|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation*>

    so that <math|<around*|{|<around*|(|U<rsub|i>,\<beta\><rsub|i>|)>\|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>|}>>
    where

    <\equation*>
      U<rsub|i>=<choice|<tformat|<table|<row|<cell|S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}><rsup|>>>|<row|<cell|S<rsup|n><big|cap>V<rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if >i\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>>>>>><below|\<in\>|<text|[eq:
      <reference|eq 23.7.1000>]>><around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>>|)><rsub|\|S<rsub|n>>
    </equation*>

    and

    <\equation*>
      \<beta\><rsub|i>=<choice|<tformat|<table|<row|<cell|\<psi\><rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}>>>|<row|<cell|\<psi\><rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if ><around*|{|i\<in\>n+2,\<ldots\>,2\<cdot\>n+1|}>>>>>>
    </equation*>

    is a atlas on <math|<around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n>>|)><rsub|\|S<rsub|n>>|\<rangle\>>>
  </example>

  <\proof>
    By [example: <reference|separation R^n is second countable>] and
    [theorem: <reference|separation metric spaces are Hausdorff>] we have
    that\ 

    <\equation*>
      <around*|\<langle\>|\<bbb-R\><rsup|n+1>,\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|\<rangle\>><text|
      is second countable><infix-and>Hausdorff
    </equation*>

    Applying now [theorem: <reference|separation and subspaces>] it follows
    that

    <\equation>
      <label|eq 23.1.1><around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|)><rsub|\|S<rsup|n>>|\<rangle\>><text|
      is second countable and Hausdorff>
    </equation>

    Given <math|i\<in\><around*|{|1,\<ldots\>,n+1|}>> define\ 

    <\equation>
      <label|eq 23.9.1000>V<rsup|+><rsub|i>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|0\<less\>x<rsub|i>|}><text|
      and >V<rsup|-><rsub|i>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|x<rsub|i>\<less\>0|}>
    </equation>

    We prove now that <math|V<rsup|+><rsub|i>>, <math|V<rsup|-><rsub|i>> are
    open sets in <math|\<bbb-R\><rsup|n+1>>. Let
    <math|x\<in\>V<rsup|+><rsub|i>> then <math|0\<less\>x<rsub|i>>. Define
    <math|\<delta\>=<frac|x<rsub|i>|2>\<in\>\<bbb-R\><rsup|+>> then we have
    for <math|y\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>><around*|(|x,\<delta\>|)>>
    that\ 

    <\equation*>
      x<rsub|i>-y<rsub|i>\<leqslant\><around*|\||x<rsub|i>-y<rsub|i>|\|>\<leqslant\>max<around*|(|<around*|{|<around*|\||x<rsub|i>-y<rsub|i>|\|>\|i\<in\><around*|{|1,\<ldots\>,n+1|}>|}>|)>=<around*|\<\|\|\>|x-y|\<\|\|\>><rsub|n+1>\<less\>\<delta\>=<frac|x<rsub|i>|2>
    </equation*>

    so that <math|x<rsub|i>-y<rsub|i>\<less\><frac|x<rsub|i>|2>\<Rightarrow\>0\<less\><frac|x<rsub|i>|2>\<less\>y<rsub|i>>
    from which it follows that <math|y\<in\>V<rsup|+><rsub|i>>. Hence we have
    <math|<rigid|x\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>><around*|(|x,\<delta\>|)>\<subseteq\>V<rsup|+><rsub|i>>>
    which proves that\ 

    <\equation>
      <label|eq 23.2.1>V<rsup|+><rsub|i>\<in\>T<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>><text|
      or >V<rsup|+><rsub|i><text| is open> in \<bbb-R\><rsup|n+1>
    </equation>

    Likewise, let <math|x\<in\>V<rsup|-><rsub|i>> then
    <math|x<rsub|i>\<less\>0>. Define <math|\<delta\>=<frac|-x<rsub|i>|2>\<in\>\<bbb-R\><rsup|+>>
    then we have for <math|y\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>><around*|(|x,\<delta\>|)>>
    that\ 

    <\equation*>
      y<rsub|i>-x<rsub|i>\<leqslant\><around*|\||x<rsub|i>-y<rsub|i>|\|>\<leqslant\>max<around*|(|<around*|{|<around*|\||x<rsub|i>-y<rsub|i>|\|>\|i\<in\><around*|{|1,\<ldots\>,n+1|}>|}>|)>=<around*|\<\|\|\>|x-y|\<\|\|\>><rsub|n+1>\<less\>\<delta\>=<frac|-x<rsub|i>|2>
    </equation*>

    so that <math|y<rsub|i>-x<rsub|i>\<less\><frac|-x<rsub|i>|2>\<Rightarrow\>y<rsub|i>\<less\><frac|x<rsub|i>|2>\<less\>0>
    from which it follows that <math|y\<in\>V<rsup|-><rsub|i>>. Hence we have
    that <math|<rigid|x\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>><around*|(|x,\<delta\>|)>\<subseteq\>V<rsup|-><rsub|i>>>
    which proves that\ 

    <\equation>
      <label|eq 23.3.1>V<rsup|-><rsub|i>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n+1>><text|
      or >V<rsup|-><rsub|i><text| is open in >\<bbb-R\><rsup|n+1>
    </equation>

    Using now the definition of a subspace topology [see definition:
    <reference|topology subspace topology>] on [eqs: <reference|eq 23.2.1>,
    <reference|eq 23.3.1>] proves that\ 

    <\equation>
      <label|eq 23.4.1>S<rsup|n><big|cap>V<rsup|+><rsub|i>\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|)><rsub|\|S<rsup|n>><text|
      and >S<rsup|n><big|cap>V<rsup|-><rsub|i>\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|)><rsub|\|S<rsup|n>>
    </equation>

    Define now\ 

    <\equation>
      <label|eq 23.13.1000>\<psi\><rsub|i>:\<bbb-R\><rsup|n+1>\<rightarrow\>\<bbb-R\><rsup|n><text|
      by ><around*|(|\<psi\><rsub|i><around*|(|x<rsub|1>,\<ldots\>,x<rsub|n+1>|)>|)><rsub|j><below|=|def><choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1><text|
      if >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>
    </equation>

    Then we have <math|\<forall\>x,y\<in\>\<bbb-R\><rsup|n+1>,\<alpha\>\<in\>\<bbb-R\>>
    that <math|\<forall\>j\<in\><around*|{|1,\<ldots\>,n|}>>

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\><rsub|i><around*|(|x+\<alpha\>\<cdot\>y|)>|)><rsub|j>>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|x+\<alpha\>\<cdot\>y|)><rsub|j><text|
      if >i\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<around*|(|x+\<alpha\>\<cdot\>y|)><rsub|j+1><text|
      if >i\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j>+\<alpha\>\<cdot\>y<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1>+\<alpha\>\<cdot\>y<rsub|j+1><text|
      is >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1><text|
      is >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>+\<alpha\>\<cdot\><choice|<tformat|<table|<row|<cell|y<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|y<rsub|j+1><text|
      is >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<psi\><rsub|i><around*|(|x|)>+\<alpha\>\<cdot\>\<psi\><rsub|i><around*|(|y|)>|)><rsub|j>>>>>
    </eqnarray*>

    so that\ 

    <\equation*>
      \<psi\><rsub|i>\<in\>Hom<around*|(|\<bbb-R\><rsup|n+1>,\<bbb-R\><rsup|n>|)>
    </equation*>

    Further we have <math|\<forall\>x\<in\>\<bbb-R\><rsup|n+1>> that\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\<\|\|\>|\<psi\><rsub|i><around*|(|x|)>|\<\|\|\>><rsub|n>>|<cell|=>|<cell|sup<around*|(|<around*|{|<around*|\||<around*|(|\<psi\><rsub|i><around*|(|x|)>|)><rsub|j>|\|>:j\<in\><around*|{|1,\<ldots\>,n|}>|}>|)>>>|<row|<cell|>|<cell|=>|<cell|sup<around*|(|<around*|{|<tabular*|<tformat|<table|<row|<cell|<around*|\||x<rsub|j>|\|><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<around*|\||x<rsub|j+1>|\|><text|
      if >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>\|j\<in\><around*|{|1,\<ldots\>,n|}>|}>|)>>>|<row|<cell|>|<cell|=>|<cell|sup<around*|(|<around*|{|<around*|\||x<rsub|1>|\|>,\<ldots\>,<around*|\||x<rsub|i-1>|\|>,<around*|\||x<rsub|i+1>|\|>,\<ldots\><around*|\||x<rsub|n+1>|\|>|}>|)>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|sup<around*|(|<around*|{|<around*|\||x<rsub|i>|\|>\|i\<in\><around*|{|1,\<ldots\>,n+1|}>|}>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|\<\|\|\>|x|\<\|\|\>><rsub|n+1>>>>>
    </eqnarray*>

    so that by [theorem: <reference|continuity linear mapping (1)>]\ 

    <\equation>
      <label|eq 23.5.1>\<psi\><rsub|i><text| is a continuous mapping>
    </equation>

    Next we examine the images of <math|S<rsup|n><big|cap>V<rsup|+><rsub|i>,S<rsup|n><big|cap>V<rsup|-><rsub|i>>
    by <math|\<psi\><rsub|i>>. Let <math|x\<in\>S<rsup|n><big|cap>V<rsub|i><rsup|+>>
    [or <math|x\<in\>S<rsup|n><big|cap>V<rsub|i><rsup|->>] then
    <math|0\<less\>x<rsub|i>\<Rightarrow\>0\<less\><around*|\||x<rsub|i>|\|><rsup|2>>
    [or <math|x<rsub|i>\<less\>0\<Rightarrow\>0\<less\><around*|\||x<rsub|i>|\|><rsup|2>>]
    so that\ 

    <\equation*>
      0\<less\><big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n+1|}>\\<around*|{|i|}>><rsup|>x<rsub|j><rsub|><rsup|2>\<less\><big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n+1|}>>x<rsub|j><rsup|2>
    </equation*>

    As <math|<sqrt|>> is monotone [see theorem: <reference|complex root is
    strictly increasing>] we have that\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<sqrt|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>><around*|(|\<psi\><rsub|i><around*|(|x|)><rsub|j>|)><rsup|2>>>|<cell|=>|<cell|<sqrt|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>\\<around*|{|i|}>>x<rsub|j><rsup|2>>>>|<row|<cell|>|<cell|\<less\>>|<cell|<sqrt|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n+1|}>>x<rsub|j><rsup|2>>>>|<row|<cell|>|<cell|<below|=|x\<in\>S<rsup|n>>>|<cell|1>>>>
    </eqnarray*>

    So that

    <\equation*>
      <big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>><around*|\<nobracket\>|<around*|(|\<psi\><rsub|i><around*|(|x|)><rsub|j>|\<nobracket\>>|\|><rsup|2>\<less\>1<rsup|2>=1
    </equation*>

    from which it follows that

    <\equation*>
      \<psi\><rsub|i><around*|(|S<rsup|n><big|cap>V<rsup|+><rsub|i>|)>\<subseteq\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>
    </equation*>

    and\ 

    <\equation*>
      \<psi\><rsub|i><around*|(|S<rsup|n><big|cap>V<rsup|-><rsub|i>|)>\<subseteq\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>
    </equation*>

    The above allows us to define the restriction mappings\ 

    <\equation>
      <label|eq 23.15.1000>\<psi\><rsup|+><rsub|i>=<around*|(|\<psi\><rsub|i>|)><rsub|\|S<rsup|n><big|cap>V<rsup|+><rsub|i>>:S<rsup|n><big|cap>V<rsup|+><rsub|i>\<rightarrow\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>
    </equation>

    <\equation>
      <label|eq 23.16.1000>\<psi\><rsup|-><rsub|i>=<around*|(|\<psi\><rsub|i>|)><rsub|\|S<rsup|n><big|cap>V<rsup|+><rsub|i>>:S<rsup|n><big|cap>V<rsup|-><rsub|i>\<rightarrow\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>
    </equation>

    As <math|\<psi\><rsub|i>> is continuous it follows from [theorems:
    <reference|continuity and subspace topology (2)>, <reference|continuity
    and subspace topology (4)>] that\ 

    <\equation>
      <label|eq 23.6.3>\<psi\><rsup|+><rsub|i>,\<psi\><rsup|-><rsub|i><text|
      are continuous [using the subspace topologies]>
    </equation>

    We find now the inverse of <math|\<psi\><rsup|+>>,
    <math|\<psi\><rsup|->>. Let <math|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>><around*|\||x<rsub|j>|\|><rsup|2>\<less\>1|}>>
    then we have for\ 

    <\equation*>
      \<varphi\><rsub|i><rsup|+>*<around*|(|x|)><text| defined by
      >\<varphi\><rsup|+><rsub|i><around*|(|x|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation*>

    <\equation*>
      \;
    </equation*>

    <\equation*>
      \<varphi\><rsub|i><rsup|->*<around*|(|x|)><text| defined by
      >\<varphi\><rsup|+><rsub|i><around*|(|x|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation*>

    that <math|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|i>=<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>>\<gtr\>0>
    and \ <math|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|i>=-<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>>>
    so that by [eq: <reference|eq 23.9.1000>]

    <\equation>
      <label|eq 23.6.1>\<varphi\><rsup|+><rsub|i><around*|(|x|)>\<in\>V<rsup|+><rsub|i><text|
      and >\<varphi\><rsup|-><rsub|i><around*|(|x|)>\<in\>V<rsup|-><rsub|i>
    </equation>

    Further we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<sqrt|<big|sum><rsub|k=1><rsup|n+1><around*|(|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>>>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|i-1><around*|(|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>+<big|sum><rsub|k=i><rsup|i><around*|(|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>+<big|sum><rsub|k=i+1><rsup|n+1><around*|(|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|i-1>x<rsub|i><rsup|2>+<around*|(|<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>>|)><rsup|2>+<big|sum><rsub|k=i+1><rsup|n+1>x<rsub|k-1><rsup|2>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|i-1>x<rsub|i><rsup|2>+<around*|(|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>|)>+<big|sum><rsub|k=i><rsup|n>x<rsub|k><rsup|2>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>+<around*|(|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>|)>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|1>>>|<row|<cell|>|<cell|=>|<cell|1>>|<row|<cell|<sqrt|<big|sum><rsub|k=1><rsup|n+1><around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)><rsub|k>|)><rsup|2>>>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|i-1><around*|(|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>+<big|sum><rsub|k=i><rsup|i><around*|(|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>+<big|sum><rsub|k=i+1><rsup|n+1><around*|(|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k>|)><rsup|2>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|i-1>x<rsub|i><rsup|2>+<around*|(|-<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsub|k><rsup|2>>|)><rsup|2>+<big|sum><rsub|k=i+1><rsup|n+1>x<rsub|k-1><rsup|2>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|i-1>x<rsub|i><rsup|2>+<around*|(|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>|)>+<big|sum><rsub|k=i><rsup|n>x<rsub|k><rsup|2>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>+<around*|(|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>|)>>>>|<row|<cell|>|<cell|=>|<cell|<sqrt|1>>>|<row|<cell|>|<cell|=>|<cell|1>>>>
    </eqnarray*>

    so that <math|\<varphi\><rsup|+><rsub|i><around*|(|x|)>\<in\>S<rsup|n>>
    and <math|\<varphi\><rsup|-><rsub|i><around*|(|x|)>\<in\>S<rsup|n>>.
    Combining this with [eq: <reference|eq 23.6.1>] proves that\ 

    <\equation*>
      \<forall\>x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}><text|
      we have >\<varphi\><rsup|+><rsub|i><around*|(|x|)>\<in\>S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      and >\<varphi\><rsup|-><rsub|i><around*|(|x|)>\<in\>S<rsup|n><big|cap>V<rsup|-><rsub|i>
    </equation*>

    The above allows us to define the following functions\ 

    <\equation>
      <label|eq 23.7.2>\<varphi\><rsup|+><rsub|i>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j=1><rsup|n>x<rsub|j><rsup|2>\<less\>1|}>\<rightarrow\>S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      where >\<varphi\><rsup|+><rsub|i><around*|(|x|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsub|k><rsup|2>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation>

    <\equation>
      <label|eq 23.8.2>\<varphi\><rsup|-><rsub|i>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j=1><rsup|n>x<rsub|j><rsup|2>\<less\>1|}>\<rightarrow\>S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      where >\<varphi\><rsup|-><rsub|i><around*|(|x|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsub|k><rsup|2>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation>

    Next we prove that <math|\<varphi\><rsup|+><rsub|i>> is the inverse of
    <math|\<psi\><rsup|+><rsub|i>> and <math|\<varphi\><rsup|-><rsub|i>> is
    the inverse of <math|\<psi\><rsup|-><rsub|i>>. Let
    <math|<rigid|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j=1><rsup|n>x<rsub|j><rsup|2>\<less\>1|}>>>
    then we have for <math|k\<in\><around*|{|1,\<ldots\>,n|}>>

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\><rsup|+><rsub|i>\<circ\>\<varphi\><rsup|+><rsub|i>|)><around*|(|x|)>|)><rsub|k>>|<cell|=>|<cell|<around*|(|\<psi\><rsup|+><rsub|i><around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)>|)><rsub|k>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k+1><text|
      if >k\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|<below|=|k\<in\><around*|{|i,\<ldots\>,n|}>\<Rightarrow\>k+1\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|<around*|(|k+1|)>-1><text|
      if >k\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|x<rsub|k>>>|<row|<cell|<around*|(|<around*|(|\<psi\><rsup|-><rsub|i>\<circ\>\<varphi\><rsup|-><rsub|i>|)><around*|(|x|)>|)><rsub|k>>|<cell|=>|<cell|<around*|(|\<psi\><rsup|-><rsub|i><around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)>|)><rsub|k>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k+1><text|
      if >k\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|<below|=|k\<in\><around*|{|i,\<ldots\>,n|}>\<Rightarrow\>k+1\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|<around*|(|k+1|)>-1><text|
      if >k\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|i,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|x<rsub|k>>>>>
    </eqnarray*>

    Hence we have that\ 

    <\equation>
      <label|eq 23.7.1>\<psi\><rsup|+><rsub|i>\<circ\>\<varphi\><rsup|+><rsub|i>=Id<rsub|<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j=1><rsup|n>x<rsub|j><rsup|2>\<less\>1|}>><rsub|>=\<psi\><rsup|-><rsub|i>\<circ\>\<varphi\><rsup|-><rsub|i>
    </equation>

    Let <math|x\<in\>S<rsup|n>> then we have
    <math|<sqrt|<big|sum><rsub|k=1><rsup|n+1>x<rsub|k><rsup|2>>=1> so that
    <math|<big|sum><rsup|n><rsub|k=1>x<rsup|2><rsub|k>=1> hence

    <\equation*>
      x<rsup|2><rsub|i>=1-<big|sum><rsub|k\<in\><around*|{|1,\<ldots\>,n|}>\\<around*|{|i|}>>x<rsup|2><rsub|k>
    </equation*>

    If additional <math|x\<in\>V<rsup|+><rsub|i>> then
    <math|0\<less\>x<rsub|i>> so that <math|x<rsub|i>=<sqrt|1-<big|sum><rsub|k\<in\><around*|{|1,\<ldots\>,n|}>\\<around*|{|i|}>>x<rsup|2><rsub|k>>>
    and if <math|x\<in\>V<rsup|-><rsub|i>> then <math|x<rsub|i>\<less\>0> so
    that <math|x<rsub|i>=-<sqrt|1-<big|sum><rsub|k\<in\><around*|{|1,\<ldots\>,n|}>\\<around*|{|i|}>>x<rsup|2><rsub|k>>>.
    Summarized we have\ 

    <\equation>
      <label|eq 23.8.1>\<forall\>x\<in\>S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      >x<rsub|i>=<sqrt|1-<big|sum><rsub|k\<in\><around*|{|1,\<ldots\>,n|}>\\<around*|{|i|}>>x<rsup|2><rsub|k>>\<wedge\>\<forall\>x\<in\>S<rsup|n><big|cap>V<rsup|-><rsub|i><text|
      ><text| >x<rsub|i>=-<sqrt|1-<big|sum><rsub|k\<in\><around*|{|1,\<ldots\>,n|}>\\<around*|{|i|}>>x<rsup|2><rsub|k>>
    </equation>

    Let <math|x\<in\>S<rsup|n><big|cap>V<rsup|n><rsub|i>> then <math|>we have
    for <math|k\<in\><around*|{|1\<ldots\>,n+1|}>> that

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|\<varphi\><rsup|+><rsub|i>\<circ\>\<psi\><rsup|+><rsub|i>|)><around*|(|x|)>|)><rsub|k>>|<cell|=>|<cell|<around*|(|\<varphi\><rsup|+><rsub|i><around*|(|\<psi\><rsup|+><rsub|i><around*|(|x|)>|)>|)><rsub|k>>>|<row|<cell|>|<cell|<below|=|<text|[eq:
      <reference|eq 23.7.2>]>>>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|\<psi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n><around*|(|\<psi\><rsup|+><rsub|k><around*|(|x|)>|)><rsup|2>><text|
      if >k=i>>|<row|<cell|<around*|(|\<psi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|k-1><text|
      if >k\<in\><around*|{|i+1,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|<below|=|<text|[eqs:
      <reference|eq 23.13.1000>, <reference|eq
      23.15.1000>]>>>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n><around*|(|\<psi\><rsup|+><rsub|k><around*|(|x|)>|)><rsup|2>><text|
      if >k=i>>|<row|<cell|x<rsub|<around*|(|k-1|)>+1><text| if
      >k\<in\><around*|{|i+1,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n><around*|(|\<psi\><rsup|+><rsub|k><around*|(|x|)>|)><rsup|2>><text|
      if >k=i>>|<row|<cell|x<rsub|k><text| if
      >k\<in\><around*|{|i+1,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|<below|=|<text|[eq:
      <reference|eq 23.8.1>]>>>|<cell|x<rsub|k>>>>>
    </eqnarray*>

    Likewise we have for <math|x\<in\>S<rsup|n><big|cap>V<rsup|-><rsub|i>>
    and <math|k\<in\><around*|{|1,\<ldots\>,n+1|}>> that\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|\<varphi\><rsup|-><rsub|i>\<circ\>\<psi\><rsup|-><rsub|i>|)><around*|(|x|)>|)><rsub|k>>|<cell|=>|<cell|<around*|(|\<varphi\><rsup|-><rsub|i><around*|(|\<psi\><rsup|-><rsub|i><around*|(|x|)>|)>|)><rsub|k>>>|<row|<cell|>|<cell|<below|=|<text|[eq:
      <reference|eq 23.8.2>]>>>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|\<psi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n><around*|(|\<psi\><rsup|-><rsub|k><around*|(|x|)>|)><rsup|2>><text|
      if k=i>>>|<row|<cell|<around*|(|\<psi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|k-1><text|
      if >k\<in\><around*|{|i+1,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|<below|=|<text|[eqs:
      <reference|eq 23.13.1000>, <reference|eq
      23.16.1000>]>>>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n><around*|(|\<psi\><rsup|-><rsub|k><around*|(|x|)>|)><rsup|2>><text|
      if >k=i>>|<row|<cell|x<rsub|<around*|(|k-1|)>+1><text| if
      >k\<in\><around*|{|i+1,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|k><text|
      if >k\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n><around*|(|\<psi\><rsup|-><rsub|k><around*|(|x|)>|)><rsup|2>><text|
      if >k=i>>|<row|<cell|x<rsub|k><text| if
      >k\<in\><around*|{|i+1,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|<below|=|<text|[eq:
      <reference|eq 23.8.1>]>>>|<cell|x<rsub|k>>>>>
    </eqnarray*>

    The above proves that\ 

    <\equation*>
      \<varphi\><rsup|+><rsub|i>\<circ\>\<psi\><rsup|+><rsub|i>=Id<rsub|S<rsup|n><big|cap>V<rsup|+><rsub|i>><text|
      and >\<varphi\><rsup|-><rsub|i>\<circ\>\<psi\><rsup|-><rsub|i>=Id<rsub|S<rsup|n><big|cap>V<rsup|-><rsub|i>>
    </equation*>

    which combined with [eq: <reference|eq 23.7.1>] proves that\ 

    <\equation>
      <label|eq 23.9.1>\<psi\><rsup|+><rsub|i><text| and
      >\<psi\><rsup|-><rsub|i><text| are bijections with
      ><around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1>=\<varphi\><rsup|+><rsub|i><text|
      and ><around*|(|\<psi\><rsup|-><rsub|i>|)><rsup|-1>=\<varphi\><rsup|-><rsub|i>
    </equation>

    Next we prove that <math|\<varphi\><rsub|i><rsup|+<rsub|>>>and
    <math|\<varphi\><rsub|i><rsup|->> are continuous. Let
    <math|k\<in\><around*|{|1,\<ldots\>,n+1|}>> then we have for <math|k>
    either

    <\description>
      <item*|<math|k=i>>By [lemma: <reference|lemma 23.13.8>] it follows that\ 

      <\equation*>
        \<zeta\>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsup|2><rsub|j>|}>\<rightarrow\>\<bbb-R\><text|
        defined by >\<zeta\><around*|(|x|)>=<sqrt|1-<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>>
      </equation*>

      is continuous. Further we have <math|\<forall\>x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsup|2><rsub|j>=1|}>>

      <\equation*>
        <around*|(|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i>|)><around*|(|x|)>=\<pi\><rsub|k><around*|(|\<varphi\><rsub|i><rsup|+><around*|(|x|)>|)><below|=|k=1\<wedge\><text|[eq:
        <reference|eq 23.7.2>]>><sqrt|1-<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>>=\<zeta\><around*|(|x|)>
      </equation*>

      <\equation*>
        <around*|(|\<pi\><rsub|k>\<circ\>\<varphi\><rsub|i><rsup|->|)><around*|(|x|)>=\<pi\><rsub|k><around*|(|\<varphi\><rsub|i><rsup|-><around*|(|x|)>|)><below|=|k=1\<wedge\><text|[eq:
        <reference|eq 23.8.2>]>>-<sqrt|1-<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>>=-\<zeta\><around*|(|x|)>
      </equation*>

      which proves that <math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i>=\<zeta\>>
      and <math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i>=-\<zeta\>>
      from which it follows that\ 

      <\equation*>
        \<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i><text| and
        >\<pi\><rsub|k>\<circ\>\<varphi\><rsup|-><rsub|i><text| are
        continuous>
      </equation*>

      <item*|<math|k\<in\><around*|{|1,\<ldots\>,i-1|}>>>Then by [eq:
      <reference|eq 23.7.2>, <reference|eq 23.8.2>] we have that
      <math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i>=\<pi\><rsub|k>>
      and <math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|-><rsub|k>=\<pi\><rsub|k>>
      so that by [theorem: <reference|continuity projection map is open and
      continuous>]\ 

      <\equation*>
        \<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i><text| and
        >\<pi\><rsub|k>\<circ\>\<varphi\><rsup|-><rsub|i><text| are
        continuous>
      </equation*>

      <item*|<math|k\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>Then by [eq:
      <reference|eq 23.7.2>, <reference|eq 23.8.2>] we have that
      <math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i>=\<pi\><rsub|k-1>>
      and <rigid|<math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|-><rsub|k>=\<pi\><rsub|k-1>>>
      so that by [theorem: <reference|continuity projection map is open and
      continuous>]\ 

      <\equation*>
        \<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i><text| and
        >\<pi\><rsub|k>\<circ\>\<varphi\><rsup|-><rsub|i><text| are
        continuous>
      </equation*>
    </description>

    Hence <math|\<forall\>k\<in\><around*|{|1,\<ldots\>,n+1|}>> we have that
    <math|\<pi\><rsub|k>\<circ\>\<varphi\><rsup|+><rsub|i><text| and
    >\<pi\><rsub|k>\<circ\>\<varphi\><rsup|-><rsub|i><text|>> are continuous,
    so that, using [theorem: <reference|continuity product and continuous
    functions>], it follows that\ 

    <\equation>
      <label|eq 23.13.3>\<varphi\><rsup|+><rsub|i><text| and
      >\<varphi\><rsup|-><rsub|i><text| are continuous>
    </equation>

    Combining [eqs: <reference|eq 23.6.3>,<reference|eq 23.9.1>,
    <reference|eq 23.13.3>] it follows that\ 

    <\equation>
      <label|eq 23.14.3>\<forall\>i\<in\><around*|{|1,\<ldots\>,n+1|}><text|
      >\<psi\><rsup|+><rsub|i><text| and >\<psi\><rsup|-><rsub|i><text| are
      homeomorphisms>
    </equation>

    Define now <math|<around*|{|<around*|(|U<rsub|i>,\<beta\><rsub|i>|)>|}><rsub|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>>>
    by [see eq: <reference|eq 23.4.1>]

    <\equation*>
      U<rsub|i>=<choice|<tformat|<table|<row|<cell|S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}><rsup|>>>|<row|<cell|S<rsup|n><big|cap>V<rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if >i\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>>>>>><below|\<in\>|<text|[eq:
      <reference|eq 23.4.1>]>><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n+1>>|)><rsub|\|S<rsub|n>>
    </equation*>

    and

    <\equation*>
      \<beta\><rsub|i>=<choice|<tformat|<table|<row|<cell|\<psi\><rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}>>>|<row|<cell|\<psi\><rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if ><around*|{|i\<in\>n+2,\<ldots\>,2\<cdot\>n+2|}>>>>>><text| which is
      a homeomorphism>
    </equation*>

    Finally if <math|x\<in\>S<rsup|n>> then we have that
    <math|1=<big|sum><rsub|i=1><rsup|n+1>x<rsup|2><rsub|i>> so that
    <math|\<exists\>k\<in\><around*|{|1,\<ldots\>,n+1|}>> such that
    <math|x<rsub|k>\<neq\>0>. For <math|x<rsub|k>> we have either:

    <\description>
      <item*|<math|0\<less\>x<rsub|k>>>Then
      <math|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|0\<less\>x<rsub|k>|}>=V<rsub|k><rsup|+>=U<rsub|k>\<subseteq\><big|cup><rsub|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>>U<rsub|i>>

      <item*|<math|x<rsub|k>\<less\>0>>Then
      <math|x\<in\><around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|x<rsub|k>\<less\>0|}>=V<rsub|k><rsup|->=U<rsub|k+<around*|(|n+1|)>>\<subseteq\><big|cup><rsub|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>>U<rsub|i>>
    </description>

    Hence we have that <math|S<rsup|n>\<subseteq\><big|cup><rsub|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>>U<rsub|i>>.
    As <math|\<forall\>i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>>

    <\equation*>
      U<rsub|i>=<choice|<tformat|<table|<row|<cell|S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}><rsup|>>>|<row|<cell|S<rsup|n><big|cap>V<rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if >i\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>>>>>>\<subseteq\>S<rsup|n>
    </equation*>

    we conclude that\ 

    <\equation*>
      S<rsup|n>=<big|cup><rsub|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>>U<rsub|i>
    </equation*>

    Hence we have by [theorem: <reference|manifold topological (1)>] that

    <\equation*>
      <around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n>>|)><rsub|\|S<rsub|n>>|\<rangle\>><text|
      is a >n<text|-dimensional topological manifold>
    </equation*>

    where\ 

    <\equation*>
      <around*|{|<around*|(|U<rsub|i>,\<beta\><rsub|i>|)>\|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>|}><text|
      is a atlas on >S<rsup|n>
    </equation*>
  </proof>

  Another example of topological manifolds are finite dimensional vector
  spaces.

  <\example>
    <label|manifold normed space>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|X,<around*|\<\|\|\>||\<\|\|\>>|\<rangle\>>> be
    a <math|n>-dimensional vector space then
    <math|<around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>>>
    is a topological manifold. Further if
    <math|E=<around*|{|e<rsub|1>,\<ldots\>,e<rsub|n>|}>> is a basis of
    <math|X> then <math|\<varphi\>:\<bbb-R\><rsup|n>\<rightarrow\>X> defined
    by

    <\equation*>
      \<varphi\><around*|(|x|)>=<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i>\<cdot\>e<rsub|i>
    </equation*>

    is a linear homeomorphism. Hence <math|<around*|{|<around*|(|X,\<varphi\><rsup|-1>|)>|}>>
    is a atlas on <math|<around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|X>>|\<rangle\>>>.
  </example>

  <\proof>
    Using [theorem: <reference|continuity homeomorphism between K^n and
    finite dimensional space>] we have that\ 

    <\equation*>
      <around*|\<\|\|\>||\<\|\|\>><rsub|<around*|(|E|)>>:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\><text|
      defined by ><around*|\<\|\|\>|<around*|(|x<rsub|1>,\<ldots\>,x<rsub|n>|)>|\<\|\|\>><rsub|<around*|(|E|)>>=<around*|\<\|\|\>|<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i>\<cdot\>e<rsub|i>|\<\|\|\>><text|
      is a norm>
    </equation*>

    and\ 

    <\equation*>
      \<varphi\>:\<bbb-R\><rsup|n>\<rightarrow\>X<text| is a homeomorphism
      using the topologies ><around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|<around*|(|E|)>>>|\<rangle\>><text|,
      ><around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>><text|>
    </equation*>

    As all norms on <math|\<bbb-R\><rsup|n>> are equivalent [see theorem:
    <reference|normed equivalent norms in R^n>]
    <math|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|<around*|(|R|)>>>=\<cal-T\><rsub|\<bbb-R\><rsup|n>>>,
    it follows that

    <\equation*>
      \<varphi\>:\<bbb-R\><rsup|n>\<rightarrow\>X<text| is a homeomorphism
      using >\<cal-T\><rsub|\<bbb-R\><rsup|n><text|>><text|,
      >\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>
    </equation*>

    so that by [theorem: <reference|continuity inverse of a homeomorphism>]\ 

    <\equation*>
      \<varphi\><rsup|-1>:X\<rightarrow\>\<bbb-R\><rsup|n><text| is a
      homeomorphism using >\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>><text|,
      >\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation*>

    so that\ 

    <\equation*>
      <around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>><text|
      is homeomorphic with ><around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>>
    </equation*>

    As by [theorems: <reference|separation metric spaces are Hausdorff>,
    <reference|separation R^n is second countable>]
    <math|\<cal-T\><rsub|\<bbb-R\><rsup|n>>> is Hausdorff and second
    countable, it follows from [theorem: <reference|continuity homeomorphisms
    preserves topological properties>] and the above that

    <\equation*>
      <around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>><text|
      is Hausdorff and second countable>
    </equation*>
  </proof>

  <subsection|Topological properties of a Topological Manifold>

  As a topological manifold is locally like
  <math|<around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|\<bbb-R\><rsup|n>>|\<rangle\>>>
  it follows that some of the topological properties of
  <math|\<bbb-R\><rsup|n>> are translated in topological properties of the
  topological manifold. In proving these properties it will turn out that the
  requirements for a topological manifold to be Hausdorff and second
  countable are necessary. In this section we will cover topological
  properties like compactness, connectedness and paracompactness. First
  remember that <math|\<bbb-Q\><rsup|n>> is dense in <math|\<bbb-R\><rsup|n>>
  using the norm <math|<around*|\<\|\|\>||\<\|\|\>><rsub|e>> as the next
  lemma shows.

  <\lemma>
    <label|lemma 23.10.2>Let <math|n\<in\>\<bbb-N\>> then
    <math|\<forall\>x\<in\>\<bbb-R\><rsup|n>> and
    <math|\<forall\>\<varepsilon\>\<in\>\<bbb-R\><rsup|+>> there exist a
    <math|q\<in\>\<bbb-Q\><rsup|n>> such that
    <math|<around*|\<\|\|\>|x-q|\<\|\|\>><rsub|e>\<less\>\<varepsilon\>>.\ 
  </lemma>

  <\proof>
    Let <math|x\<in\>\<bbb-R\><rsup|n>> and
    <math|\<varepsilon\>\<in\>\<bbb-R\><rsup|+>>. Let
    <math|i\<in\><around*|{|1,\<ldots\>,n|}>> then as
    <math|x<rsub|i>-<frac|\<varepsilon\>|<sqrt|n>>\<less\>x<rsub|i>+<frac|\<varepsilon\>|<sqrt|n>>>
    there exist by the density of <math|\<bbb-Q\>> in <math|\<bbb-R\>> [see
    theorem: <reference|complex densitiy theorem>] a
    <math|q<rsub|i>\<in\>\<bbb-Q\>> such that
    <math|><math|x<rsub|i>-<frac|\<varepsilon\>|<sqrt|n>>\<less\>q<rsub|i>\<less\>x<rsub|i>+<frac|\<varepsilon\>|<sqrt|n>>>.
    Hence we have <math|x<rsub|i>-q<rsub|i>\<less\><frac|\<varepsilon\>|<sqrt|n>>\<wedge\>q<rsub|i>-x<rsub|i>\<less\><frac|\<varepsilon\>|<sqrt|n>>>
    so that\ 

    <\equation*>
      0\<leqslant\><around*|\||x<rsub|i>-q<rsub|i>|\|>\<less\><frac|\<varepsilon\>|<sqrt|n>>
    </equation*>

    Hence we have

    <\equation*>
      <around*|\||x<rsub|i>-q<rsub|i>|\|><rsup|2><below|\<leqslant\>|0\<leqslant\><around*|\||x<rsub|y>-q<rsub|i>|\|>><frac|\<varepsilon\>|<sqrt|n>>\<cdot\><around*|\||x<rsub|i>-q<rsub|i>|\|><below|\<less\>|0\<less\><frac|\<varepsilon\>|2\<cdot\><sqrt|n>>><around*|(|<frac|\<varepsilon\>|<sqrt|n>>|)><rsup|2>=<frac|\<varepsilon\><rsup|2>|n>
    </equation*>

    so that for <math|q=<around*|(|q<rsub|1>,\<ldots\>,q<rsub|n>|)>\<in\>\<bbb-Q\><rsup|n>>
    we have

    <\eqnarray*>
      <tformat|<table|<row|<cell|<big|sum><rsub|i=1><rsup|n><around*|(|x<rsub|i>-q<rsub|i>|)><rsup|2>>|<cell|=>|<cell|<big|sum><rsub|i=1><rsup|n><around*|\||x<rsub|i>-q<rsub|i>|\|><rsup|2>>>|<row|<cell|>|<cell|\<less\>>|<cell|<big|sum><rsub|i=1><rsup|n><frac|\<varepsilon\><rsup|2>|n>>>|<row|<cell|>|<cell|=>|<cell|\<varepsilon\><rsup|2>>>>>
    </eqnarray*>

    As <math|<sqrt|\<cdot\>>> is strictly increasing [see theorem:
    <reference|complex root is strictly increasing>] it follows from the
    above that\ 

    <\equation*>
      <around*|\<\|\|\>|x<rsub|i>-q<rsub|i>|\<\|\|\>><rsub|e>=<sqrt|<big|sum><rsub|i=1><rsup|n><around*|(|x<rsub|I>-q<rsub|i>|)><rsup|2>>\<less\><sqrt|\<varepsilon\><rsup|2>>=\<varepsilon\>
    </equation*>

    \ 
  </proof>

  <\lemma>
    <label|lemma 23.11.2>Let <math|n\<in\>\<bbb-N\>> and
    <math|U\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>> a open set then\ 

    <\equation*>
      \<cal-B\>=<around*|{|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,r|)>\|<around*|(|x,r|)>\<in\>\<bbb-Q\><rsup|n>\<times\>\<bbb-Q\><text|
      such that >0\<less\>r\<wedge\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,2\<cdot\>r|)>\<subseteq\>U|}><text|>
    </equation*>

    is a countable basis of <math|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>>.
  </lemma>

  <\proof>
    Let <math|I=<around*|{|<around*|(|q,r|)>\<in\>\<bbb-Q\><rsup|n>\<times\>\<bbb-Q\>\|0\<less\>r\<wedge\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,2\<cdot\>r|)><rsub|>\<subseteq\>U|}>\<subseteq\>\<bbb-Q\><rsup|n>\<times\>\<bbb-Q\>>
    then by [theorems: <reference|complex embedding>, <reference|countable
    AUB and AxB>, <reference|countable subset of countable set is countable>]
    <math|I> is countable. So that by [corollary: <reference|set of countable
    family is countable>]\ 

    <\equation>
      <label|eq 23.15.2>\<cal-B\>=<around*|{|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>\|<around*|(|q,r|)>\<in\>\<bbb-Q\><rsup|n>\<times\>\<bbb-Q\><text|
      such that >0\<less\>r\<wedge\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,2\<cdot\>\<rho\>|)>\<subseteq\>U|}><text|
      is countable>
    </equation>

    Using [theorem: <reference|topology subspace topology open subset>] we
    have, as <math|U> is open, that\ 

    <\equation*>
      <around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>\<subseteq\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation*>

    Let <math|V\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>>
    then by the above it follows that <math|V\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>=\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>>.
    So if we take <math|x\<in\>V> there exist a
    <math|\<delta\>\<in\>\<bbb-R\><rsup|+>> such that\ 

    <\equation*>
      x\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>\<subseteq\>V
    </equation*>

    As <math|0\<less\>\<delta\>> there exist by the density of
    <math|\<bbb-Q\>> in <math|\<bbb-R\>> [see theorem: <reference|complex
    densitiy theorem>] a <math|r<rprime|'>\<in\>\<bbb-Q\>> such that
    <math|0\<less\>r<rprime|'>\<less\>\<delta\>> so that\ 

    <\equation>
      <label|eq 23.16.2>x\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,r<rprime|'>|)>\<subseteq\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>\<subseteq\>V
    </equation>

    Using the density of <math|\<bbb-Q\><rsup|n>> in <math|\<bbb-R\><rsup|n>>
    [see lemma: <reference|lemma 23.10.2>] there exist a
    <math|q\<in\>\<bbb-Q\><rsup|n>> such that
    <math|<around*|\<\|\|\>|x-q|\<\|\|\>><rsub|e>\<less\><frac|r<rprime|'>|4>>.
    Consider now <math|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|4>|)>>
    then we have, as <math|<around*|\<\|\|\>|x-q|\<\|\|\>><rsub|e>\<less\><frac|r<rprime|'>|4>>,
    that\ 

    <\equation>
      <label|eq 23.21.6>x\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|4>|)>
    </equation>

    Further if <math|y\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|2>|)>>
    then <math|<around*|\<\|\|\>|y-q|\<\|\|\>><rsub|e>\<less\><frac|r<rprime|'>|2>>
    so that\ 

    <\equation*>
      <around*|\<\|\|\>|y-x|\<\|\|\>><rsub|e>=<around*|\<\|\|\>|y-q+q-x|\<\|\|\>><rsub|e>\<leqslant\><around*|\<\|\|\>|y-q|\<\|\|\>><rsub|e>+<around*|\<\|\|\>|q-x|\<\|\|\>><rsub|e>\<less\><frac|r<rprime|'>|2>+<frac|r<rprime|'>|4>\<less\><frac|r<rprime|'>|2>+<frac|r<rprime|'>|2>\<less\>r<rprime|'>
    </equation*>

    which proves that <math|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|2>|)>\<subseteq\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,r<rprime|'>|)>>.
    Summarized we have that

    <\equation>
      <label|eq 23.17.2>x<below|\<in\>|<text|[eq: <reference|eq
      23.21.6>]>>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|4>|)>\<subseteq\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|2>|)>\<subseteq\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,r<rprime|'>|)><below|\<subseteq\>|<text|[eq:
      <reference|eq 23.16.2>]>>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>\<subseteq\>V
    </equation>

    Take <math|r=<frac|r<rprime|'>|4>> then <math|0\<less\>r\<in\>\<bbb-Q\>>,
    <math|q\<in\>\<bbb-Q\><rsup|n>> and <math|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,2\<cdot\>r|)>=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|2>|)><below|\<subseteq\>|<text|[eq:
    <reference|eq 23.17.2>]>>V\<subseteq\>U> so that\ 

    <\equation*>
      B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>\<in\>\<cal-B\>
    </equation*>

    Further we have also <math|x\<in\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|4>|)>=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,<frac|r<rprime|'>|4>|)><below|\<subseteq\>|<text|[eq:
    <reference|eq 23.17.2>]>>V> which as <math|V\<in\><around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|U>>
    and <math|x\<in\>V> was chosen arbitrary proves by [theorem:
    <reference|topology basis alternative definition>] that\ 

    <\equation*>
      \<cal-B\><text| is a basis for ><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>
    </equation*>
  </proof>

  <\lemma>
    <label|lemma 23.13.2>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold and <math|<around*|(|U,\<varphi\>|)>> a coordinate
    chart on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then there
    exist a countable basis <math|\<cal-B\>\<subseteq\>\<cal-T\><rsub|\|U>>
    of <math|\<cal-T\><rsub|\|U>> such that <math|\<forall\>B\<in\>\<cal-B\>>
    <math|B> is a pre-compact [using the topology <math|\<cal-T\>>]
    coordinate ball.

    <\note>
      Remember that by [definition: <reference|compact precompact set>]
      <math|A\<subseteq\>M> is pre-compact if <math|<wide|A|\<wide-bar\>>> is
      compact.
    </note>
  </lemma>

  <\proof>
    As <math|<around*|(|U,\<varphi\>|)>> is a coordinate <math|n>-chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> we have that
    <math|U\<in\>\<cal-T\>>, <math|\<varphi\><around*|(|U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>=\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>>
    and <math|<rigid|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>>> is
    a homeomorphism using the topologies <math|\<cal-T\><rsub|\|U>> and
    <math|<around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|\<varphi\><around*|(|U|)>>>.
    Using the previous lemma [see lemma: <reference|lemma 23.11.2>] we have
    that\ 

    <\equation*>
      \<cal-A\>=<around*|{|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,r|)>\|<around*|(|x,r|)>\<in\>\<bbb-Q\><rsup|n>\<times\>\<bbb-Q\><text|
      such that >0\<less\>r\<wedge\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,2\<cdot\>r|)>\<subseteq\>U|}>
    </equation*>

    is a countable basis for <math|><math|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>=<around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|\<varphi\><around*|(|U|)>>>.
    Let <math|B\<in\>\<cal-A\>> then there exist a
    <math|q\<in\>\<bbb-Q\><rsup|n>>, <math|0\<less\>r\<in\>\<bbb-Q\>> such
    that <math|B=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>>.
    Further <math|B=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>\<subseteq\><wide|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>|\<wide-bar\>>\<subseteq\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,2\<cdot\>r|)>\<subseteq\>U>.
    Hence we have that

    <\equation*>
      <wide|B|\<wide-bar\>>\<subseteq\><wide|<wide|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>|\<wide-bar\>>|\<wide-bar\>><below|=|<text|[theorems:
      <reference|topology closed set and closure>, <reference|metric closed
      balls are closed>]>><wide|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>|\<wide-bar\>>\<subseteq\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,2\<cdot\>r|)>\<subseteq\>U
    </equation*>

    As <math|<wide|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)>|\<wide-bar\>>>
    is compact using the topology <math|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>>
    [see theorem: <reference|compact ball in R^n>] it follows from [theorem:
    <reference|compact every closed subset of a compact set is compact>] and
    the fact that <math|<wide|B|\<wide-bar\>>> is closed that
    <math|<wide|B|\<wide-bar\>>> is compact in
    <math|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>>. Hence using
    [theorem: <reference|compact subspace equivalences>] it follows that\ 

    <\equation*>
      <wide|B|\<wide-bar\>><text| is compact using the topology
      ><around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|\<varphi\><around*|(|U|)>>
    </equation*>

    As <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
    homeomorphism <math|\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>U>
    is continuous, hence it follows from [theorem: <reference|compact and
    continuous functions>] that\ 

    <\equation*>
      \<varphi\><rsup|-1><around*|(|<wide|B|\<wide-bar\>>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>><around*|(|\<varphi\><rsup|-1>|)><around*|(|<wide|B|\<wide-bar\>>|)><text|
      is compact using the topology >\<cal-T\><rsub|\|U>
    </equation*>

    Further using [theorem: <reference|continuity homeomorphism and closure>]
    we have that\ 

    <\equation*>
      \<varphi\><rsup|-1><around*|(|<wide|B|\<wide-bar\>>|)>=<wide|\<varphi\><rsup|-1><around*|(|B|)>|\<wide-bar\>>
    </equation*>

    Hence we have by [definition: <reference|compact precompact set>] that
    <math|\<varphi\><rsup|-1><around*|(|B|)>> is pre-compact using the
    topology <math|\<cal-T\><rsub|\|U>>. Using now [theorem:
    <reference|topology precompact and subspace topology>] it follows that

    <\equation*>
      \<varphi\><rsup|-1><around*|(|B|)><text| is pre-compact using the
      topology >\<cal-T\>
    </equation*>

    Using [theorems: <reference|topology subsubspace
    topology>,<reference|continuity homeomorphism and restriction>] we have
    that

    <\equation*>
      \<varphi\><rsub|\|\<varphi\><rsup|-1><around*|(|B|)>>:\<varphi\><rsup|-1><around*|(|B|)>\<rightarrow\>\<varphi\><around*|(|\<varphi\><rsup|-1><around*|(|B|)>|)><below|=|\<varphi\><text|
      is bijective>>B=B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|q,r|)><text|>
    </equation*>

    is a homeomorphism using the topologies
    <math|\<cal-T\><rsub|\|\<varphi\><rsup|-1><around*|(|B|)>>>,
    <math|<around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|B>>
    \ so that by [definition: <reference|manifold coordinate ball and cube>]\ 

    <\equation*>
      \<varphi\><rsup|-1><around*|(|B|)><text| is a coordinate >n<text|-ball>
    </equation*>

    Further as <math|\<cal-A\>> is countable we have by [theorem:
    <reference|set of countable family is countable>] that\ 

    <\equation*>
      \<cal-B\>=<around*|{|\<varphi\><rsup|-1><around*|(|B|)>\|B\<in\>\<cal-B\>|}><text|
      is countable >
    </equation*>

    To summarize we have that\ 

    <\equation*>
      \<cal-B\>=<around*|{|\<varphi\><rsup|-1><around*|(|B|)>\|B\<in\>\<cal-B\>|}><text|
      is a countable set of pre-compact [using the topology <math|\<cal-T\>>]
      coordinate balls>
    </equation*>

    It remains to prove that <math|\<cal-B\>> is a basis for
    <math|\<cal-T\><rsub|\|U>>. So let <math|V\<in\>\<cal-T\><rsub|\|U>> be a
    open set then, as <math|\<varphi\>> is a homeomorphism hence open,
    <math|\<varphi\><around*|(|V|)>\<in\><around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|\<varphi\><around*|(|U|)>>>.
    As <math|\<cal-A\>> is a basis for <math|><math|<around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|)><rsub|\|\<varphi\><around*|(|U|)>>>
    there exists a <math|<around*|{|B<rsub|i>|}><rsub|i\<in\>I>\<subseteq\>\<cal-B\>>
    such that <math|\<varphi\><around*|(|V|)>=<big|cup><rsub|i\<in\>I>B<rsub|i>>.
    Hence we have\ 

    <\equation*>
      V<below|=|<text|[theorem: <reference|function preimage of
      image>]>>\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|V|)>|)>=\<varphi\><rsup|-1><around*|(|<big|cup><rsub|i\<in\>I>B<rsub|i>|)><below|=|<text|[theorem:
      <reference|family image and preimage>]>><big|cup><rsub|i\<in\>I>\<varphi\><rsup|-1><around*|(|B<rsub|i>|)>
    </equation*>

    which as <math|<around*|{|\<varphi\><rsup|-1><around*|(|B<rsub|i>|)>|}><rsub|i\<in\>I>\<subseteq\>\<cal-B\>>
    proves that\ 

    <\equation*>
      \<cal-B\><text| is a basis for >\<cal-T\><rsub|\|U>
    </equation*>
  </proof>

  <\theorem>
    <label|manifold countable basis of precompact sets>Let
    <math|n\<in\>\<bbb-N\>> and <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold then <math|\<cal-T\>> has a
    countable basis <math|\<cal-B\>\<subseteq\>\<cal-T\>> of pre-compact
    coordinate balls.

    <\note>
      As <math|\<cal-B\>> is countable there exist a bijection
      <math|\<beta\>:\<bbb-N\>\<rightarrow\>\<cal-B\>> allowing us to define
      a family\ 

      <\equation*>
        <around*|{|B<rsub|i>|}><rsub|i\<in\>\<bbb-N\>>\<subseteq\>\<cal-T\><text|
        where >B<rsub|i>=\<beta\><around*|(|i|)>
      </equation*>

      Using this family we have then that\ 

      <\equation*>
        \<forall\>i\<in\>\<bbb-N\><text| >B<rsub|i>\<in\>\<cal-T\><text| and
        >B<rsub|i><text| is pre-compact or
        ><wide|B<rsub|i>|\<wide-bar\>><text| is compact>
      </equation*>

      Further for every <math|x\<in\>M> there exist a <math|W\<in\>\<cal-B\>>
      such that <math|x\<in\>W\<subseteq\>M> [because <math|\<cal-B\>> is a
      basis]. Hence there exist a <math|i\<in\>\<bbb-N\>> such that
      <math|W=\<beta\><around*|(|i|)>=B<rsub|i>\<subseteq\><big|cup><rsub|i\<in\>\<bbb-N\>>B<rsub|i>\<subseteq\>M>
      which proves that\ 

      <\equation*>
        M=<big|cup><rsub|i\<in\>\<bbb-N\>>B<rsub|i>
      </equation*>
    </note>
  </theorem>

  <\proof>
    As <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is a topological
    manifold <math|\<cal-T\>> is a Hausdorff second countable topology and
    there exist <math|\<forall\>x\<in\>M> a coordinate chart
    <math|<around*|\<langle\>|\<varphi\><rsub|x>,U<rsub|x>|\<rangle\>>> with
    <math|x\<in\>U<rsub|x>\<in\>\<cal-T\>>. Hence we have that\ 

    <\equation*>
      M=<big|cup><rsub|x\<in\>M>U<rsub|x>
    </equation*>

    As <math|\<cal-T\>> is second countable it follows from [theorem:
    <reference|separation second countable and covering>] and the above that
    there exist a countable <math|\<cal-C\>\<subseteq\>M> such that\ 

    <\equation*>
      M=<big|cup><rsub|x\<in\>\<cal-C\>>U<rsub|x>
    </equation*>

    By the previous lemma [lemma: <reference|lemma 23.13.2>] we have
    <math|\<forall\>x\<in\>\<cal-C\>> a countable basis
    <math|\<cal-B\><rsub|x>> [in the topology
    <math|\<cal-T\><rsub|\|U<rsub|x>>>] of pre-compact [using the topology
    <math|\<cal-T\>>] coordinate balls. Take\ 

    <\equation*>
      \<cal-B\>=<big|cup><rsub|x\<in\>\<cal-C\>>\<cal-B\><rsub|x>
    </equation*>

    Then using [theorem: <reference|countable union of a countable family of
    countable sets is countable>] it follows that\ 

    <\equation*>
      \<cal-B\><text| is countable>
    </equation*>

    Further <math|\<forall\>B\<in\>\<cal-B\>> we have that
    <math|\<exists\>x\<in\>\<cal-C\>> such that
    <math|B\<in\>\<cal-B\><rsub|x>>. As <math|\<cal-B\><rsub|x>> is a basis
    for <math|\<cal-T\><rsub|\|U<rsub|x>>> we have
    <math|\<cal-B\><rsub|x>\<subseteq\>\<cal-T\><rsub|\|U<rsub|x>>> which, as
    <math|\<cal-T\><rsub|\|U<rsub|x>>\<subseteq\>\<cal-T\>> [using [theorem:
    <reference|topology subspace topology open subset>] and
    <math|U<rsub|x>\<in\>\<cal-T\>>], proves that <math|B\<in\>\<cal-T\>>.
    Hence we have\ 

    <\equation*>
      \<cal-B\>\<subseteq\>\<cal-T\>
    </equation*>

    Finally let <math|V\<in\>\<cal-T\>> be a open set then if <math|y\<in\>V>
    there exist a <math|x\<in\>\<cal-C\>> such that <math|y\<in\>U<rsub|x>>.
    As <math|y\<in\>V<big|cap>U<rsub|x>> a open set in the subspace topology
    <math|\<cal-T\><rsub|\|U<rsub|x>>> and <math|\<cal-B\><rsub|x>> is a
    basis for <math|\<cal-T\><rsub|\|U<rsub|x>>> there exist a
    <math|B\<in\>\<cal-B\><rsub|x>\<subseteq\><big|cup><rsub|x\<in\>\<cal-C\>>\<cal-B\><rsub|x>>
    such that <math|y\<in\>B\<subseteq\>V<big|cap>U<rsub|x>\<subseteq\>V>. To
    summarize <math|\<forall\>V\<in\>\<cal-T\>>, <math|\<forall\>y\<in\>V>
    there exist a <math|B\<in\>\<cal-B\>\<subseteq\>T> such that
    <math|y\<in\>B\<subseteq\>V> which using [theorem: <reference|topology
    basis alternative definition>] proves that\ 

    <\equation*>
      \<cal-B\><text| is a basis for >\<cal-T\>
    </equation*>
  </proof>

  We use the above theorem to prove the connection properties of a
  topological manifold.\ 

  <\theorem>
    <label|manifold connectivity properties>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> be a
    <with|font-series|bold|non empty> <math|n>-dimensional topological
    manifold then we have that

    <\enumerate>
      <item><math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is locally
      path connected [see definition: <reference|connected local path
      connected>].

      <item><math|M> is connected <math|\<Leftrightarrow\><text| >M> is
      locally connected.

      <item>The components of <math|M> are the same as its path components.
      More specifically <math|\<forall\>x\<in\>X> we have that
      <math|\<sim\><around*|[|x|]>=\<sim\><rsub|p><around*|[|x|]>>. See
      [definitions: <reference|connected component>, <reference|connected
      path connected component>].

      <item>Every component of <math|M> is open.

      <item>If <math|C> is a component of <math|M> then
      <math|<around*|\<langle\>|C,\<cal-T\><rsub|\|C>|\<rangle\>>> is a
      topological manifold.

      <item>The collection <math|X/\<sim\>> of components of <math|X> is
      countable.
    </enumerate>
  </theorem>

  <\proof>
    \ 

    <\enumerate>
      <item>Using [theorem: <reference|lemma 23.13.2>] there exist a basis
      <math|\<cal-B\>\<subseteq\>\<cal-T\>> such that
      <math|\<forall\>B\<in\>\<cal-B\>> <math|\<cal-B\>> is a coordinate
      ball. Hence if <math|B\<in\>\<cal-B\>> we have by [definition:
      <reference|manifold coordinate ball and cube>] that there exist a
      <math|\<delta\>\<in\>\<bbb-R\><rsup|+>,x\<in\>\<bbb-R\><rsup|n>> and a
      homeomorphism <math|\<varphi\>:B\<rightarrow\>B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>>.
      As <math|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,y|)>>
      is convex [see theorem: <reference|diff balls are convex>] it follows
      from [theorem: <reference|connected convex set are path connected>]
      that <math|B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>>
      is path connected. As <math|\<varphi\><rsup|-1>:B<rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>><around*|(|x,\<delta\>|)>\<rightarrow\>B>
      is continuous it follows from [theorem: <reference|connected image of a
      path connected set by a continuous function is path connected>] that
      <math|B> is path connected. So we have proved that <math|\<cal-T\>> has
      a basis of path connected sets which by [definition:
      <reference|connected local path connected>] proves that\ 

      <\equation*>
        <around*|\<langle\>|M,\<cal-T\>|\<rangle\>><text| is locally path
        connected>
      </equation*>

      <item>As <math|M> is non empty and by (1) locally path connected this
      follows from [theorem: <reference|connected properties of locally
      connected spaces>(4)].\ 

      <item>As <math|M> is locally path connected this follows from [theorem:
      <reference|connected properties of locally connected spaces>(2)].

      <item>As <math|M> is locally path connected this follows from [theorem:
      <reference|connected properties of locally connected spaces>(3)].

      <item>If <math|C> is a component then by (4) <math|C> is open so that
      by [example: <reference|manifold open set is a sub manifold>]
      <math|<around*|\<langle\>|C,\<cal-T\><rsub|\|C>|\<rangle\>>> is a
      topological manifold.\ 

      <item>Using [definition: <reference|connected component>]

      <\equation*>
        M=<big|sqcup><rsub|C\<in\>M/\<sim\>>C<text| [union of pairwise
        disjoint set]>
      </equation*>

      where <math|M/\<sim\>> is the set of components. As by (4)
      <math|\<forall\>\<in\>C\<in\>M/\<sim\>> <math|C> is open and
      <math|<around*|\<langle\>|M,\<b-cal-T\>|\<rangle\>>> is second
      countable [see definition: <reference|manifold topological>] it follows
      from [theorem: <reference|separation second countable and covering>]
      that-there exist a countable <math|\<cal-A\>\<subseteq\>M/\<sim\>> such
      that\ 

      <\equation*>
        M=<big|sqcup><rsub|B\<in\>\<cal-A\>>B<rsub|>
      </equation*>

      Let <math|C\<in\>M/\<sim\>> then by [definition: <reference|connected
      component>] there exist a <math|x\<in\>M> such that
      <math|C=\<sim\><around*|[|x|]>> from which it follows that
      <math|x\<in\>C>. Assume that <math|C\<nin\>\<cal-A\>> then
      <math|\<forall\>B\<in\>\<cal-A\>\<subseteq\>M/\<sim\>> we have that
      <math|B\<neq\>C> which as <math|M/\<sim\>> is pairwise disjoint means
      that <math|B<big|cap>C=\<varnothing\>> so that <math|x\<nin\>B>. Hence
      <math|x\<nin\><big|cup><rsub|B\<in\>\<cal-A\>><rsub|>B=M> contradicting
      <math|x\<in\>M>. So the assumption <math|C\<nin\>\<cal-A\>> is false
      and we must have that <math|C\<in\>\<cal-A\>>. Hence we have
      <math|M/\<sim\>\<subseteq\>\<cal-A\>\<subseteq\>M/\<sim\>> so that
      <math|M/\<sim\>=\<cal-A\>> which as <math|\<cal-A\>> is countable
      proves that\ 

      <\equation*>
        M/\<sim\><text| is countable>
      </equation*>
    </enumerate>
  </proof>

  <\theorem>
    <label|manifold a topological manifold is locally compact>Every
    topological manifold <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    is locally compact [see definition: <reference|compact locally compact>]
  </theorem>

  <\proof>
    As <math|\<cal-T\>> is Hausdorff and by [theorem: <reference|lemma
    23.13.2>] <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> has
    pre-compact base, it follows from [theorem: <reference|compact locally
    compact (1)>] that <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is
    locally compact.
  </proof>

  Next we define the concept of a para-compact spaces.

  <\definition>
    <label|compact refinement><dueto|refinement>Let <math|\<cal-U\>> be a
    collection of sets then a collection of sets <math|\<cal-V\>> is a
    <with|font-series|bold|refinement> of <math|\<cal-U\>> if
    <math|\<forall\>V\<in\>\<cal-V\>> there exist a <math|U\<in\>\<cal-U\>>
    such that <math|V\<subseteq\>U>.
  </definition>

  <\definition>
    <label|compact locally finite><dueto|locally finite>Let
    <math|<around*|\<langle\>|X,\<cal-T\>|\<rangle\>>> be a topological space
    then a collection <math|<rigid|\<cal-U\>\<subseteq\>\<cal-P\><around*|(|X|)>>>
    of subsets of <math|X> is called <with|font-series|bold|locally finite>
    if <math|\<forall\>x\<in\>X> there exist a <math|V\<in\>\<cal-T\>> with
    <math|x\<in\>V> such that <math|<rigid|<around*|{|U\<in\>\<cal-U\>\|U<big|cap>V\<neq\>\<varnothing\>|}>>>
    is finite.
  </definition>

  <\definition>
    <label|compact paracompactness><dueto|Para-compact Spaces>A topological
    space <math|<around*|\<langle\>|X,\<cal-T\>|\<rangle\>>> is para-compact
    if <math|\<forall\>\<cal-U\>\<subseteq\>\<cal-T\>> with
    <math|X=<big|cup><rsub|U\<in\>\<cal-U\>>U> there exist a locally finite
    refinement <math|\<cal-V\>\<subseteq\>\<cal-T\>> of <math|\<cal-U\>> such
    that <math|X=<big|cup><rsub|V\<in\>\<cal-V\>>V>. In other words every
    open cover of <math|X> admits a open locally finite covering refinement.
  </definition>

  <\theorem>
    <label|manifold topological manifold is paracompact><dueto|Topological
    Manifolds are Para-compact>Let <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    be a topological manifold, let <math|\<cal-U\>\<subseteq\>\<cal-T\>> be
    such that <math|M=<big|cup><rsub|U\<in\>\<cal-U\>>U> and <math|\<cal-B\>>
    a basis for <math|\<cal-T\>> then there exist a countable locally finite
    open refinement <math|\<cal-V\>> of <math|\<cal-U\>> with
    <math|\<cal-U\>\<subseteq\>\<cal-B\>>.\ 

    <\note>
      As by [example: <reference|topology basis topology is a basis>]
      <math|\<cal-T\>> is a basis of itself it follows from the previous
      definition [see definition: <reference|compact paracompactness>] that
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is para-compact.
    </note>
  </theorem>

  <\proof>
    As <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is second
    countable, Hausdorff and locally compact [see theorem:
    <reference|manifold a topological manifold is locally compact>] it
    follows from [theorem: <reference|compact a second countable locally
    compact Hausdorff space has a exhausting>] that there exist a exhausting
    of <math|X> by compact sets <math|<around*|{|C<rsub|i>|}><rsub|i\<in\>\<bbb-N\>>>.
    So using the definition of exhausting [see definition: <reference|compact
    exhausting by compact sets>] we have that\ 

    <\equation>
      <label|eq 23.22.3>M=<big|cup><rsub|i\<in\>\<bbb-N\>>C<rsub|i><text| and
      >\<forall\>i\<in\>\<bbb-N\><text| >C<rsub|i><text| is compact and
      >C<rsub|i>\<subseteq\><around*|(|C<rsub|i+1>|)><rsup|\<circ\>>
    </equation>

    As <math|\<forall\>i\<in\>\<bbb-N\>> <math|C<rsub|i>\<subseteq\><around*|(|C<rsub|i+1>|)><rsup|\<circ\>>\<subseteq\>C<rsub|i+1>>
    it follows by [theorem: <reference|topology interior of a set and
    inclusion>] <math|<around*|(|C<rsub|i>|)><rsup|\<circ\>>\<subseteq\><around*|(|C<rsub|i+1>|)><rsup|0>>.
    Hence we have that\ 

    <\equation>
      <label|eq 23.23.4>\<forall\>i,j\<in\>\<bbb-N\><text| with
      >i\<leqslant\>j<text| we have >C<rsub|i>\<subseteq\>C<rsub|j><text| and
      ><around*|(|C<rsub|i>|)><rsup|\<circ\>>\<subseteq\><around*|(|C<rsub|j>|)><rsup|\<circ\>>
    </equation>

    Define now\ 

    <\equation*>
      <around*|{|V<rsub|i>|}><rsub|i\<in\>\<bbb-N\><rsub|0>><text| by
      >V<rsub|i>=<choice|<tformat|<table|<row|<cell|C<rsub|1><text| if
      >i=0>>|<row|<cell|C<rsub|i+1>\\<around*|(|C<rsub|i>|)><rsup|\<circ\>>>>>>>
    </equation*>

    Let <math|i\<in\>\<bbb-N\><rsub|0>> then we have either:\ 

    <\description>
      <item*|<math|i=0>>Then <math|V<rsub|i>=C<rsub|1>> a compact set.

      <item*|<math|i\<in\>\<bbb-N\>>>Then as
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is Hausdorff and
      <math|C<rsub|i>> is compact it follows from [theorem:
      <reference|compact set is closed in a Hausdorff space>] that
      <math|C<rsub|i>> is closed. As <math|<around*|(|C<rsub|i>|)><rsup|\<circ\>>>
      is open it follows from [theorem: <reference|closed set properties>]
      that <math|C<rsub|i+1>\\<around*|(|C<rsub|i>|)><rsup|\<circ\>>> is
      closed, hence by [theorem: <reference|compact every closed subset of a
      compact set is compact>] <math|V<rsub|i>=C<rsub|i+1>\\<around*|(|C<rsub|i>|)><rsup|\<circ\>>>
      is compact.
    </description>

    Hence\ 

    <\equation>
      <label|eq 23.23.402>\<forall\>i\<in\>\<bbb-N\><rsub|0><text|
      >V<rsub|i><text| is compact>
    </equation>

    Let <math|x\<in\>M> then, as <math|M=<big|cup><rsub|i\<in\>\<bbb-N\>>C<rsub|i>>,
    there exist a <math|n\<in\>\<bbb-N\>> such that <math|x\<in\>C<rsub|n>>.
    Hence <math|<rigid|<around*|{|i\<in\><around*|{|1,\<ldots\>,n|}>\|x\<in\>C<rsub|i>|}>\<neq\>\<varnothing\>>>
    so that by [theorem: <reference|finite ordered sets have a maximum and
    minimum>] <math|m=min<around*|(|<around*|{|i\<in\><around*|{|1,\<ldots\>,n|}>\|x\<in\>C<rsub|i>|}>|)>>
    exist. For <math|m\<in\><around*|{|1,\<ldots\>,n|}>> we have either:\ 

    <\description>
      <item*|<math|m=1>>Then <math|x\<in\>C<rsub|1>=V<rsub|0>\<subseteq\><big|cup><rsub|i\<in\>\<bbb-N\><rsub|0>>V<rsub|i>>

      <item*|<math|i\<in\><around*|{|2,\<ldots\>,n|}>>>Then
      <math|x\<nin\>C<rsub|m-1>\<Rightarrow\>x\<nin\><around*|(|C<rsub|m-1>|)><rsup|\<circ\>>>
      and <math|x\<in\>C<rsub|m>> so that

      <\equation*>
        x\<in\>C<rsub|m>\\<around*|(|C<rsub|m-1>|)><rsup|\<circ\>>=V<rsub|m-1>\<subseteq\><big|cup><rsub|i\<in\>\<bbb-N\><rsub|0>>V<rsub|i>
      </equation*>
    </description>

    so in all cases we have <math|x\<in\><big|cup><rsub|i\<in\>\<bbb-N\><rsub|0>>V<rsub|i>>.
    Hence, as <math|\<forall\>i\<in\>\<bbb-N\><rsub|0>>,
    <math|V<rsub|i>\<subseteq\>M> it follows that

    <\equation>
      <label|eq 23.24.402>M=<big|cup><rsub|i\<in\>\<bbb-N\><rsub|0>>V<rsub|i>
    </equation>

    Define now\ 

    <\equation*>
      <around*|{|W<rsub|i>|}><rsub|i\<in\>\<bbb-N\><rsub|0>><text| by
      >W<rsub|i>=<choice|<tformat|<table|<row|<cell|<around*|(|C<rsub|2>|)><rsup|\<circ\>><text|
      if >i=0>>|<row|<cell|<around*|(|C<rsub|3>|)><rsup|\<circ\>><text| if
      >i=1>>|<row|<cell|<around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1><text|
      if >i\<in\><around*|{|2,\<ldots\>,\<infty\>|}>>>>>>
    </equation*>

    Let <math|i\<in\>\<bbb-N\><rsub|0>> then we have either:\ 

    <\description>
      <item*|<math|i=0>>Then <math|W<rsub|i>=<around*|(|C<rsub|2>|)><rsup|\<circ\>>\<in\>\<cal-T\>>
      and <math|V<rsub|i>=C<rsub|1><below|\<subseteq\>|<text|[eq:
      <reference|eq 23.22.3>]>><around*|(|C<rsub|2>|)><rsup|\<circ\>>=W<rsub|i>.>

      <item*|<math|i=1>>Then <math|W<rsub|i>=<around*|(|C<rsub|3>|)><rsup|\<circ\>>\<in\>T>
      and <math|V<rsub|i>=V<rsub|1>=C<rsub|2>\\<around*|(|C<rsub|1>|)><rsup|\<circ\>>\<subseteq\>C<rsub|2><below|\<subseteq\>|<text|[eq:
      <reference|eq 23.22.3>]>><around*|(|C<rsub|3>|)><rsup|\<circ\>>=W<rsub|i>>

      <item*|<math|i\<in\><around*|{|2,\<ldots\>,\<infty\>|}>>>As
      <math|\<cal-T\>> is Hausdorff and <math|C<rsub|i-1>> is compact it
      follows from \ [theorem: <reference|compact set is closed in a
      Hausdorff space>] that <math|C<rsub|i-1>> is closed so that by
      [theorem: <reference|closed set properties>]
      <math|W<rsub|i>=<around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1>\<in\>\<cal-T\>>.
      Further we have\ 

      <\equation*>
        V<rsub|i>=C<rsub|i+1>\\<around*|(|C<rsub|i>|)><rsup|\<circ\>><below|\<subseteq\>|<text|[eq:
        <reference|eq 23.22.3>]>>C<rsub|i+1>\\C<rsub|i-1><below|\<subseteq\>|<text|[eq:
        <reference|eq 23.22.3>]>><around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1>=W<rsub|i>
      </equation*>
    </description>

    To summarize the above we have\ 

    <\equation>
      <label|eq 23.25.3>\<forall\>i\<in\>\<bbb-N\><rsub|0><text|
      >W<rsub|i>\<in\>\<cal-T\><text| and >V<rsub|i>\<subseteq\>W<rsub|i>
    </equation>

    Let <math|i,j\<in\>\<bbb-N\><rsub|0>> and consider the following two
    special cases for <math|j\<in\>\<bbb-N\><rsub|0>>\ 

    <\description>
      <item*|<math|0\<leqslant\>j\<less\>i-2>>Now for <math|j> we have
      either:

      <\description>
        <item*|<math|j=0>>Then <math|2\<less\>i\<Rightarrow\>2\<leqslant\>i-1>
        so that <math|W<rsub|j>=W<rsub|0>=<around*|(|C<rsub|2>|)><rsup|\<circ\>>\<subseteq\>C<rsub|2><below|\<subseteq\>|<text|[eq:
        <reference|eq 23.23.4>]>>C<rsub|i-1>> and
        <math|<rigid|W<rsub|i>=<around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1>>>
        so that <math|W<rsub|j><big|cap>W<rsub|i>=\<varnothing\>>.

        <item*|<math|j=1>>Then <math|3\<less\>i\<Rightarrow\>3\<leqslant\>i-1>
        so that <math|W<rsub|j>=W<rsub|1>=<around*|(|C<rsub|3>|)><rsup|\<circ\>>\<subseteq\>C<rsub|3><below|\<subseteq\>|<text|[eq:
        <reference|eq 23.23.4>]>>C<rsub|i-1>> and
        <math|<rigid|W<rsub|i>=<around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1>>>
        so that <math|W<rsub|j><big|cap>W<rsub|i>=\<varnothing\>>.

        <item*|<math|j\<in\><around*|{|2,\<ldots\>,\<infty\>|}>>>Then
        <math|j\<less\>i-2\<Rightarrow\>j+2\<less\>i-1> so that

        <\equation*>
          W<rsub|j>=<around*|(|C<rsub|j+2>|)><rsup|\<circ\>>\\C<rsub|j-1>\<subseteq\><around*|(|C<rsub|j+2>|)><rsup|\<circ\>>\<subseteq\>C<rsub|j+2><below|\<subseteq\>|<text|[eq:
          <reference|eq 23.23.4>]>>C<rsub|i-1>
        </equation*>

        and <math|W<rsub|i>=<around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1>>
        from which it follows that <math|W<rsub|j><big|cap>W<rsub|i>=\<varnothing\>>.
      </description>

      <item*|<math|i+2\<less\>j>>Then for <math|i> we have either:

      <\description>
        <item*|<math|i=0>>Then <math|2\<less\>j\<Rightarrow\>2\<leqslant\>j-1>
        so that <math|W<rsub|i>=W<rsub|0>=<around*|(|C<rsub|2>|)><rsup|\<circ\>>\<subseteq\>C<rsub|2><below|\<subseteq\>|<text|[eq:
        <reference|eq 23.23.4>]>>C<rsub|j-1>> and
        <rigid|<math|W<rsub|j>=<around*|(|C<rsub|j+2>|)><rsup|\<circ\>>\\C<rsub|j-1>>>
        so that <math|W<rsub|j><big|cap>W<rsub|i>=\<varnothing\>>.

        <item*|<math|i=1>>Then <math|3\<less\>j\<Rightarrow\>3\<leqslant\>j-1>
        so that <math|W<rsub|i>=W<rsub|1>=<around*|(|C<rsub|3>|)><rsup|\<circ\>>\<subseteq\>C<rsub|3><below|\<subseteq\>|<text|[eq:
        <reference|eq 23.23.4>]>>C<rsub|j-1>> and
        <math|<rigid|W<rsub|j>=<around*|(|C<rsub|j+2>|)><rsup|\<circ\>>\\C<rsub|j-1>>>
        so that <math|W<rsub|j><big|cap>W<rsub|i>=\<varnothing\>>.

        <item*|<math|i\<in\><around*|{|2,\<ldots\>\<infty\>|}>>>Then
        <math|i\<less\>j-2\<Rightarrow\>i+2\<leqslant\>j-1> so that

        <\equation*>
          W<rsub|i>=<around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\\C<rsub|i-1>\<subseteq\><around*|(|C<rsub|i+2>|)><rsup|\<circ\>>\<subseteq\>C<rsub|i+2><below|\<subseteq\>|<text|[eq:
          <reference|eq 23.23.4>]>>C<rsub|j-1>
        </equation*>

        and <math|W<rsub|j>=<around*|(|C<rsub|j+2>|)><rsup|\<circ\>>\\C<rsub|j-1>>
        so that <math|W<rsub|j><big|cap>W<rsub|i>=\<varnothing\>>.
      </description>
    </description>

    Hence we have that\ 

    <\equation>
      <label|eq 23.27.4>\<forall\>i,j\<in\>\<bbb-N\><rsub|0><text| we have
      >W<rsub|i><big|cap>W<rsub|j>=\<varnothing\><text| except maybe for
      <math|j\<in\><around*|{|i-2,\<ldots\>,i+2|}>> a finite set>
    </equation>

    Let <math|i\<in\>\<bbb-N\><rsub|0>> and
    <math|x\<in\>V<rsub|i><below|\<subseteq\>|<text|[eq: <reference|eq
    23.25.3>]>>W<rsub|i>\<in\>\<cal-T\>> then, as by the hypothesis,
    <math|M=<big|cup><rsub|U\<in\>\<cal-U\>>U> there exist a
    <math|U<rsub|x>\<in\>\<cal-U\>\<subseteq\>\<cal-T\>> such that
    <math|x\<in\>U<rsub|x>>, hence <math|x\<in\>U<rsub|x><big|cap>W<rsub|i>\<in\>\<cal-T\>>.
    As <math|\<cal-B\>> is a basis for <math|\<cal-T\>> there exist a
    <math|B<rsub|x,i>\<in\>\<cal-B\>> such that
    <math|x\<in\>B<rsub|x,i>\<subseteq\>U<rsub|x><big|cap>W<rsub|i>>. Define

    <\equation>
      <label|eq 23.28.5>\<cal-B\><rsub|i>=<around*|{|B<rsub|x,i>\|x\<in\>V<rsub|i>|}>\<subseteq\>\<cal-B\><text|
      where >x\<in\>B<rsub|x,i>\<subseteq\>U<rsub|x><big|cap>W<rsub|i>
    </equation>

    Let <math|x\<in\>V<rsub|i>> then as <math|x\<in\>B<rsub|x,i>\<in\>\<cal-B\><rsub|i>>
    it follows that <math|V<rsub|i>\<subseteq\><big|cup><rsub|B\<in\>\<cal-B\><rsub|i>>B>
    which as <math|V<rsub|i>> is compact [see eq: <reference|eq 23.23.402>]
    means that there exist a finite <math|\<cal-V\><rsub|i>\<subseteq\>\<cal-B\><rsub|i>>
    such that

    <\equation>
      <label|eq 23.26.3>V<rsub|i>\<subseteq\><big|cup><rsub|B\<in\>\<cal-V\><rsub|i>>B<text|
      where >\<cal-V\><rsub|i>\<subseteq\>\<cal-B\><rsub|i>\<subseteq\>\<cal-B\>
    </equation>

    By [theorem: <reference|countable union of a countable family of
    countable sets is countable>] it follows that\ 

    <\equation>
      <label|eq 23.27.3>\<cal-V\>=<big|cup><rsub|i\<in\>\<bbb-N\><rsub|0>>\<cal-V\><rsub|i><text|
      is countable >and \<cal-V\>\<subseteq\>\<cal-B\>
    </equation>

    Let <math|x\<in\>M> then by [eq: <reference|eq 23.24.402>] there exist a
    <math|i\<in\>\<bbb-N\><rsub|0>> such that <math|x\<in\>V<rsub|i>>, hence
    by [eq: <reference|eq 23.26.3>] there exist a
    <math|B\<in\>\<cal-V\><rsub|i>\<subseteq\><big|cup><rsub|i\<in\>\<bbb-N\><rsub|0>>\<cal-V\><rsub|i>=\<cal-V\>>
    such that <math|x\<in\>B>. Hence <math|x\<in\><big|cup><rsub|B\<in\>\<cal-V\>>B<rsub|>
    >which proves that <math|M\<subseteq\><big|cup><rsub|B\<in\>\<cal-V\>>B>.
    As <math|\<cal-V\>\<subseteq\>\<cal-B\>\<subseteq\>\<cal-T\>\<subseteq\>\<cal-P\><around*|(|M|)>>
    we have also <math|<big|cup><rsub|B\<in\>\<cal-V\>>B\<subseteq\>M>. So we
    have\ 

    <\equation>
      <label|eq 23.28.3>M=<big|cup><rsub|B\<in\>\<cal-V\>>B
    </equation>

    Let <math|B\<in\>\<cal-V\>> then there exist a
    <math|i\<in\>\<bbb-N\><rsub|0>> such that
    <math|B\<in\>\<cal-V\><rsub|i>\<subseteq\>\<cal-B\><rsub|i>> hence there
    exist by [eq: <reference|eq 23.28.5>] a <math|x\<in\>V<rsub|i>> such that

    <\equation*>
      B=B<rsub|x,i>\<subseteq\>U<rsub|x><big|cap>W<rsub|i>\<subseteq\>U<rsub|x>\<in\>\<cal-U\>
    </equation*>

    which by [definition: <reference|compact refinement>] proves that\ 

    <\equation>
      <label|eq 23.31.4>\<cal-V\><text| is a refinement of >\<cal-U\>
    </equation>

    Let <math|x\<in\>M> then by [eq: <reference|eq 23.28.3>] there exist a
    <math|B\<in\>\<cal-V\>> such that <math|x\<in\>B>. As
    <math|B\<in\>\<cal-V\>> there exist by [eq: <reference|eq 23.27.3>] a
    <math|i\<in\>\<bbb-N\><rsub|0>> so that
    <math|B\<in\>\<cal-V\><rsub|i>\<subseteq\>\<cal-B\><rsub|i>>. By [eq:
    <reference|eq 23.28.5>] it follows then that
    <math|x\<in\>B=B<rsub|x,i>\<subseteq\>U<rsub|x><big|cap>W<rsub|i>\<subseteq\>W<rsub|i>>.
    Hence we have that\ 

    <\equation*>
      x\<in\>W<rsub|i>\<in\>\<cal-T\>
    </equation*>

    Let <math|B\<in\><around*|{|B\<in\>\<cal-V\>\|B<big|cap>W<rsub|i>\<neq\>\<varnothing\>|}>>
    then by [eqs: <reference|eq 23.26.3>,<reference|eq 23.27.3>] there exist
    a <math|j\<in\>\<bbb-N\><rsub|0>> such that
    <math|B\<in\>\<cal-V\><rsub|j>\<subseteq\>\<cal-B\><rsub|j>>. Hence by
    [eq: <reference|eq 23.28.5>] there exist a <math|y\<in\>V<rsub|j>> such
    that <math|B=B<rsub|y,j>\<subseteq\>U<rsub|y><big|cap>W<rsub|j>\<subseteq\>W<rsub|j>>.
    As <math|B<big|cap>W<rsub|i>\<neq\>\<varnothing\>> we have that
    <math|W<rsub|i><big|cap>W<rsub|j>\<neq\>\<varnothing\>>. Using [eq:
    <reference|eq 23.27.4>] it follows then that
    <math|B\<in\><around*|{|B<rsub|j>\|j\<in\><around*|{|i-2,\<ldots\>,i+2|}>|}>>,
    Hence <math|<around*|{|B\<in\>\<cal-V\>\|B<big|cap>W<rsub|i>\<neq\>\<varnothing\>|}>\<subseteq\><around*|{|B<rsub|j>\|j\<in\><around*|{|i-2,\<ldots\>,i+2|}>|}>>
    which is finite so that

    <\equation*>
      <around*|{|B\<in\>\<cal-V\>\|B<big|cap>W<rsub|i>\<neq\>\<varnothing\>|}><text|
      is finite>
    </equation*>

    Using [definition: <reference|compact locally finite>] and the fact that
    <math|x\<in\>M> has been chosen arbitrary it follows that

    <\equation>
      <label|eq 23.33.5>\<cal-V\><text| is locally finite.>
    </equation>

    To summarize [eqs: <reference|eq 23.27.3>, <reference|eq 23.31.4> and
    <reference|eq 23.33.5>] we have constructed a countable locally finite
    refinement <math|\<cal-V\>> of <math|\<cal-U\>> where <math|\<cal-V\>>
    covers <math|M> and <math|\<cal-V\>\<subseteq\>\<cal-B\>>.
  </proof>

  <section|Differentiable manifolds>

  <subsection|Smooth atlasses on a topological manifold>

  As <math|<around*|\<langle\>|\<bbb-R\><rsup|n>,<around*|\<\|\|\>||\<\|\|\>><rsub|\<bbb-R\><rsup|n>>|\<rangle\>>>
  and <math|<around*|\<langle\>|\<bbb-R\>,\<\|\|\>|\<rangle\>>> are normed
  spaces we can have the concept of for functions of class
  <math|C<rsup|\<infty\>>> between <math|\<bbb-R\><rsup|n>> and
  <math|\<bbb-R\><rsup|m>> and between <math|\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\>>.
  We can use this fact to define functions of class <math|C<rsup|\<infty\>>>
  between manifolds <math|M> and <math|N> or between a manifold <math|M> and
  <math|\<bbb-R\>> as follows:

  <\enumerate>
    <item>If <math|f:M\<rightarrow\>\<bbb-R\>> is a function then
    <math|\<forall\>x\<in\>M> there exist a chart
    <math|<around*|(|U,\<varphi\>|)>> with <math|x\<in\>U> so that we can
    consider the function\ 

    <\equation*>
      f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<subseteq\>\<bbb-R\><rsup|m>\<rightarrow\>\<bbb-R\>
    </equation*>

    If this function is of class <math|C<rsup|\<infty\>>> then we say that
    <math|f> is of class <math|C<rsup|\<infty\>>>.

    <item>If <math|f:M\<rightarrow\>N> is a function then
    <math|\<forall\>p\<in\>M> there exist a chart
    <math|<around*|(|U,\<varphi\>|)>> with <math|p\<in\>U> and a chart
    <math|<around*|(|V,\<psi\>|)>> with <math|f<around*|(|p|)>\<in\>V> so
    that we can consider the function\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<subseteq\>\<bbb-R\><rsup|m>\<rightarrow\>\<psi\><around*|(|Y|)>\<subseteq\>\<bbb-R\><rsup|n>
    </equation*>

    If this function is of class <math|C<rsup|\<infty\>>> then we say that
    <math|f> is of class <math|C<rsup|\<infty\>>>.
  </enumerate>

  However such definition relies heavenly on the existence of charts
  <math|<around*|(|U,\<varphi\>|)>> and <math|<around*|(|V,\<psi\>|)>>, for
  other charts <math|<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>> with
  <math|p\<in\>U<rprime|'>> and <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>>
  with <math|f<around*|(|p|)>\<in\>V<rprime|'>> it could be that
  <math|f\<circ\>\<varphi\><rsup|-1>> is not of class
  <math|C<rsup|\<infty\>>> or <math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>>
  is not of class <math|C<rsup|\<infty\>>>. To solve this we need extra
  conditions on the charts that we use for these definitions. This leads to
  the concept of 'compatble' charts and smooth atlasses.

  <\definition>
    <label|manifold transition mapping><index|transition
    mapping><index|coordiinate transformation>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold and <math|<around*|(|U,\<varphi\>|)>>,
    <math|<around*|(|V,\<psi\>|)>> two coordinate charts then

    <\equation*>
      \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>
    </equation*>

    is called a <with|font-series|bold|transition mapping from
    <math|\<varphi\><text| to <math|\<psi\>>>>> or a
    <with|font-series|bold|coordinate transform between <math|\<varphi\>> and
    <math|\<psi\>>.>

    <\note>
      As by [definition: <reference|manifold cooridinate chart>]
      <math|\<varphi\>:U\<rightarrow\>\<bbb-R\><rsup|n>> and
      <math|\<psi\>:V\<rightarrow\>\<bbb-R\><rsup|n>> are injective functions
      [being homeomorphisms] it follows from [theorem: <reference|function
      composition of function and inverse function>] that
      <math|\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>>
      is a well defined bijection. <math|>
    </note>

    <\note>
      <label|note 23.35>If <math|U<big|cap>V=\<varnothing\>> we have, as the
      graph <math|\<psi\>\<circ\>\<varphi\><rsup|-1>\<subseteq\>\<varphi\><around*|(|U<big|cap>V|)>\<times\>\<psi\><around*|(|U<big|cap>V|)>=\<varnothing\>\<times\>\<varnothing\>=\<varnothing\>>,
      \ that <math|\<psi\>\<circ\>\<varphi\><rsup|-1>=\<varnothing\>>. Hence
      in this case

      <\equation*>
        \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>
      </equation*>

      is the empty function\ 

      <\equation*>
        \<varnothing\>:\<varnothing\>\<rightarrow\>\<varnothing\>
      </equation*>
    </note>
  </definition>

  We show now that coordinate transforms are actually homeomorphisms.

  <\theorem>
    <label|manifold coordinate transforms are a homeomorphism>Let
    <math|n\<in\>\<bbb-N\>> and <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold and
    <math|<around*|(|\<varphi\>,U|)>>, <math|<around*|(|\<psi\>,V|)>>
    coordinate charts such that <math|U<big|cap>V\<neq\>\<varnothing\>> then
    <math|\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>>
    is a homeomorphism.
  </theorem>

  <\proof>
    As by [definition: <reference|manifold cooridinate chart>]
    <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
    homeomorphism it follows from [theorem: <reference|continuity inverse of
    a homeomorphism>] that <math|\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>U>
    is a homeomorphism. Using then [theorem: <reference|continuity
    homeomorphism and restriction (1)>] it follows that\ 

    <\equation*>
      <around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\><around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>V|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>U<big|cap>V<text| is a
      homeomorphism>
    </equation*>

    As <math|\<psi\>:V\<rightarrow\>\<psi\><around*|(|V|)>> is a
    homeomorphism it follows from [theorem: <reference|continuity
    homeomorphism and restriction (1)>] that\ 

    <\equation*>
      \<psi\><rsub|\|U<big|cap>V>:U<big|cap>V\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a homeomorphism>
    </equation*>

    Using [theorem: <reference|continuity homeomorphism composition>] it
    follows that\ 

    <\equation*>
      \<psi\><rsub|\|U<big|cap>V>\<circ\><around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a homeomorphism>
    </equation*>

    As further by [theorem: <reference|function composition of function and
    inverse function>] <math|\<psi\>\<circ\>\<varphi\><rsup|-1>=\<psi\><rsub|\|U<big|cap>V>\<circ\><around*|(|\<varphi\><rsup|-1>|)><rsub|\<varphi\><around*|(|U<big|cap>V|)>>>
    it follows that\ 

    <\equation*>
      \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a homeomorphism>
    </equation*>
  </proof>

  <\definition>
    <label|manifold compatible charts>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a topological manifold
    then two coordinate charts <math|<around*|(|U,\<varphi\>|)>> and
    <math|<around*|(|V,\<psi\>|)>> are <with|font-series|bold|compatible> iff

    <\equation*>
      \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>><text| [see definition:
      <reference|diff diffeomorphism>]>
    </equation*>

    <\note>
      <label|note 23.38>If <math|U<big|cap>V=\<varnothing\>> then by [note :
      <reference|note 23.35>] <math|\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>>
      is the empty function <math|\<varnothing\>:\<varnothing\>\<rightarrow\>\<varnothing\>>
      so that by [example: <reference|diff empty function is a
      diffeomorphism>] <math|\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>>
      is automatically a diffeomorphism of class <math|C<rsup|\<infty\>>>. In
      other words if <math|U<big|cap>V=\<varnothing\>> then
      <math|<around*|(|U,\<varphi\>|)>> and <math|<around*|(|V,\<psi\>|)>>
      are automatically compatible.
    </note>

    <\note>
      <label|note 23.31.6>As for <math|<around*|(|U,\<varphi\>|)>> we have
      that <math|\<varphi\><around*|(|U<big|cap>U|)>=\<varphi\><around*|(|U|)>>
      and <math|\<varphi\>\<circ\>\<varphi\><rsup|-1>=Id<rsub|\<varphi\><around*|(|U|)>>>
      it follows from [example: <reference|diff diffeomorphism identity>]
      that <math|\<varphi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<varphi\><around*|(|U|)>>
      is a diffeomorphism of class <math|C<rsup|\<infty\>>. > Hence
      <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|U,\<varphi\>|)>> proving that the relation
      <with|font-series|bold|<math|<rprime|'>is> compatible'> is
      <with|font-series|bold|reflexive>. Further using [theorem:
      <reference|diff diffeomorphism inverse>] and [theorem:
      <reference|function composition injectivity, surjectivity and
      bijectivity>] it follows that

      <\equation*>
        \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
        is a diffeomorphism of class >C<rsup|m>
      </equation*>

      <\equation*>
        \<Updownarrow\>
      </equation*>

      <\equation*>
        \<varphi\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<varphi\><around*|(|U<big|cap>V|)><text|
        is a diffeomorphism of class >C<rsup|m>
      </equation*>

      so that the relation <with|font-series|bold|<math|<rprime|'>is>
      compatible'> is <with|font-series|bold|symmetric>. As for
      <with|font-series|bold|transitiviy> assume that
      <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|V,\<psi\>|)>> and <math|<around*|(|V,\<psi\>|)>> is
      compatible with <math|<around*|(|W,\<gamma\>|)>> then
      <math|\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)>>
      and <math|\<gamma\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V<big|cap>W|)>\<rightarrow\>\<gamma\><around*|(|V<big|cap>W|)>>
      are diffeomorphisms of class <math|C<rsup|\<infty\>>>. From this we can
      conclude that

      <\equation*>
        <around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V<big|cap>W|)>>:\<varphi\><around*|(|U<big|cap>V<big|cap>W|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V<big|cap>W|)>
      </equation*>

      and

      <\equation*>
        <around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|U<big|cap>V<big|cap>W|)>>:\<psi\><around*|(|U<big|cap>V<big|cap>W|)>\<rightarrow\>\<gamma\><around*|(|U<big|cap>V<big|cap>W|)>
      </equation*>

      are diffeomorphisms of class <math|C<rsup|\<infty\>>>. Hence we deduce
      that\ 

      <\equation*>
        <around*|(|\<gamma\>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V<big|cap>W|)>>=<around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|U<big|cap>V<big|cap>W|)>>\<circ\><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V<big|cap>W|)>>
      </equation*>

      between <math|\<varphi\><around*|(|U<big|cap>V<big|cap>W|)>> and
      <math|\<gamma\><around*|(|U<big|cap>V<big|cap>W|)>> is of class
      <math|C<rsup|\<infty\>>>. Unfortunately this does not mean that\ 

      <\equation*>
        \<gamma\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>W|)>\<rightarrow\>\<gamma\><around*|(|U<big|cap>W|)>
      </equation*>

      is a diffeomorphism of class <math|C<rsup|\<infty\>>> because in
      general <math|\<varphi\><around*|(|U<big|cap>W|)>\<neq\>\<varphi\><around*|(|U<big|cap>V<big|cap>W|)>>
      and <math|<rigid|\<gamma\><around*|(|U<big|cap>W|)>\<neq\>\<gamma\><around*|(|U<big|cap>V<big|cap>W|)>>>.
      In other words the relation <with|font-series|bold|'is compatible'> is
      not <with|font-series|bold|transitive> from which it follows that this
      relation is not a equivalence relation. \ 
    </note>
  </definition>

  The relation 'is compatible' is invariant under restriction as the
  followiing theorem shows.

  <\theorem>
    <label|manifold compatibility and restriction>Let
    <math|n\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a topological manifold, <math|<around*|(|U,\<varphi\>|)>>,
    <math|<around*|(|V,\<psi\>|)>> two charts that are compatible and
    <math|W\<in\>\<cal-T\>> with <math|W\<subseteq\>U> then
    <math|<around*|(|W,\<varphi\><rsub|\|W>|)>> is a coordinate chart that is
    compatible with <math|<around*|(|V,\<psi\>|)>>.
  </theorem>

  <\proof>
    Using [theorem: <reference|manifold restriction of a chart is a chart>]
    it follows that\ 

    <\equation*>
      <around*|(|W,\<varphi\><rsub|\|W>|)><text| is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>>
    </equation*>

    Given that <math|<around*|(|U,\<varphi\>|)>> and
    <math|<around*|(|V,\<psi\>|)>> are compatible it follows that

    <\equation>
      <label|eq 23.42>\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation>

    As <math|<around*|(|W,\<varphi\><rsub|\|W>|)>> is a coordinate chart on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|V\<in\>\<cal-T\>> it follows from [lemma: <reference|lemma
    23.5.10>] that <math|<rigid|\<varphi\><rsub|\|W><around*|(|V<big|cap>W|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>>.
    Further using [theorem: <reference|function restricted function
    properties>(3)] we have, as <math|V<big|cap>W\<subseteq\>W> that
    <math|<rigid|\<varphi\><rsub|\|W><around*|(|V<big|cap>W|)>=\<varphi\><around*|(|V<big|cap>W|)>>>.
    Hence we have that

    <\equation*>
      <rigid|\<varphi\><around*|(|V<big|cap>W|)>=\<varphi\><rsub|\|W><around*|(|V<big|cap>W|)>>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation*>

    Using the above, [eq: <reference|eq 23.42>] and [theorem: <reference|diff
    restriction of a diffeomorphism is a diffeomorphism>] it follows that\ 

    <\equation>
      <label|eq 23.43><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|V<big|cap>W|)>><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation>

    Using the homeomorphisms

    <\equation*>
      \<psi\>:V\<rightarrow\>\<psi\><around*|(|V|)><text| and
      >\<varphi\><rsub|\|W>:W\<rightarrow\>\<varphi\><rsub|\|W><around*|(|W|)>
    </equation*>

    [defined by the coordinate charts <math|<around*|(|W,\<varphi\><rsub|\|W>|)>>
    and <math|<around*|(|V,\<psi\>|)>>] we have the coordinate transformation\ 

    <\equation>
      <label|eq 23.44>\<psi\>\<circ\><around*|(|\<varphi\><rsub|\|W>|)><rsup|-1>:\<varphi\><rsub|\|W><around*|(|V<big|cap>W|)>=\<varphi\><around*|(|V<big|cap>W|)>\<rightarrow\>\<psi\><around*|(|V<big|cap>W|)>
    </equation>

    Now <math|\<forall\>x\<in\>\<varphi\><around*|(|V<big|cap>W|)>> we have
    that\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<varphi\><rsub|\|W>|)><rsup|-1>|)><around*|(|x|)>>|<cell|=>|<cell|\<psi\><around*|(|<around*|(|\<varphi\><rsub|\|W>|)><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|\<psi\><around*|(|<around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>><around*|(|x|)>|)>>>|<row|<cell|>|<cell|<below|=|x\<in\>\<varphi\><around*|(|U<big|cap>W|)>\<subseteq\>\<varphi\><around*|(|W|)>>>|<cell|\<psi\><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>|<row|<cell|>|<cell|<below|=|x\<in\>\<varphi\><around*|(|V<big|cap>W|)>>>|<cell|<around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\>V<big|cap>W><around*|(|x|)>>>>>
    </eqnarray*>

    which proves that\ 

    <\equation*>
      \<psi\>\<circ\><around*|(|\<varphi\><rsub|\|W>|)><rsup|-1>=<around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|V<big|cap>W|)>>
    </equation*>

    Substituting the above in [eq: <reference|eq 23.43>] proves that\ 

    <\equation*>
      \<psi\>\<circ\><around*|(|\<varphi\><rsub|\|W>|)><rsup|-1><text| is a
      diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    from which it follows that <math|<around*|(|W,\<varphi\><rsub|\|W>|)>>
    and <math|<around*|(|V,\<psi\>|)>> are compatible.
  </proof>

  Using the concept of compatible charts we can define smooth atlasses on a
  topological manifold.\ 

  <\definition>
    <label|manifold smooth atlas><index|smooth
    atlas><index|<math|\<Delta\><rsup|m><around*|[|M,\<cal-T\>|]>>>Let
    <math|n\<in\>\<bbb-N\>>, <math|m\<in\>\<bbb-N\><rsub|0><big|cup><around*|{|\<infty\>|}>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold then

    <\equation*>
      \<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>
    </equation*>

    is a <with|font-series|bold|smooth atlas on <math|\<cal-A\>>> iff\ 

    <\enumerate>
      <item><math|\<cal-A\>> is a atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>.

      <item><math|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
      we have that <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|V,\<psi\>|)>>.
    </enumerate>

    Using [definitions: <reference|manifold atlas>, <reference|manifold
    compatible charts>] the above definition is equivalent with

    <\enumerate>
      <item><math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> is a
      chart on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>.

      <item><math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U>.

      <item><math|><math|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
      we have that <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|V,\<psi\>|)>>.
    </enumerate>

    The set of all smooth atlasses on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    is noted a <math|\<Delta\><around*|[|M,\<cal-T\>|]>> in other words\ 

    <\equation*>
      \<Delta\><rsup|><around*|[|M,\<cal-T\>|]>=<around*|{|\<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>\|\<cal-A\><text|
      is a >smooth atlas|}>
    </equation*>
  </definition>

  The following theorem shows a alternative definition of a smooth atlas.

  <\theorem>
    <label|manifold smooth atlas (1)>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold and <math|\<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>
    then we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|\<cal-A\><text| is a smooth
      atlas>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|\<cal-A\><text|
      is a atlas> on <around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|<text|and>>|<cell|>>|<row|<cell|>|<cell|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><text|
      we have that >\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \;

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|\<cal-A\>> is a smooth atlas it
      follows from [definition: <reference|manifold smooth atlas>] that\ 

      <\equation>
        <label|eq 23.45.1>\<cal-A\><text| is a atlas on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation>

      and <math|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>>
      we have that\ 

      <\equation*>
        \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      so that by [definition: <reference|diff diffeomorphism>]\ 

      <\equation*>
        \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|m>
      </equation*>

      <item*|<math|\<Leftarrow\>>>By the hypothesis we have that\ 

      <\equation>
        <label|eq 23.45>\<cal-A\><text| is a atlas on
        <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>>
      </equation>

      Also by the hypothesis we have that
      <math|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
      [as also <math|<around*|(|V,\<psi\>|)>,<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>]
      that

      <\equation>
        <label|eq 23.46>\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|m>
      </equation>

      and

      <\equation>
        <label|eq 23.47>\<varphi\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|m>
      </equation>

      Further, using [theorem: <reference|function composition of function
      and inverse function>], we have that\ 

      <\equation>
        <label|eq 23.48>\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
        is a bijection>
      </equation>

      Let <math|x\<in\>\<psi\><around*|(|U<big|cap>V|)>> then

      <\equation*>
        <around*|(|<around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>|)><around*|(|x|)>=\<psi\><around*|(|\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|\<psi\><rsup|-1><around*|(|x|)>|)>|)>|)>=\<psi\><around*|(|\<psi\><rsup|-1><around*|(|x|)>|)>=x=Id<rsub|\<psi\><around*|(|U<big|cap>V|)>><around*|(|x|)>
      </equation*>

      so that\ 

      <\equation>
        <label|eq 23.49><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>=Id<rsub|\<psi\><around*|(|U<big|cap>V|)>>
      </equation>

      Let <math|x\<in\>\<varphi\><around*|(|U<big|cap>V|)>> then\ 

      <\equation*>
        <around*|(|<around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|x|)>=\<varphi\><around*|(|\<psi\><rsup|-1><around*|(|\<psi\><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>|)>=\<varphi\><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>=x=Id<rsub|\<varphi\><around*|(|U<big|cap>V|)>><around*|(|x|)>
      </equation*>

      so that\ 

      <\equation*>
        <around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>=Id<rsub|\<varphi\><around*|(|U<big|cap>V|)>>
      </equation*>

      Combining the above with [eq: <reference|eq 23.49>] proves that
      <math|<around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>\<psi\><rsup|-1>>,
      substituting this result in [eq: <reference|eq 23.47>] it follows that\ 

      <\equation*>
        <around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>:\<psi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      From the above and [eqs: <reference|eq 23.48>, <reference|eq 23.46>] it
      follows by [definition: <reference|diff diffeomorphism>] that\ 

      <\equation>
        <label|eq 23.50>\<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation>

      To summarize we have

      <\equation*>
        \<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><text|<space|1em>>\<psi\>\<circ\>\<varphi\><rsup|-1><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      hence we have <math|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
      that <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|V,\<psi\>|)>>. Using this \ together with [eq:
      <reference|eq 23.45.1>] proves that\ 

      <\equation*>
        \<cal-A\><text| is a smooth atlas on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation*>
    </description>
  </proof>

  A smooth atlas defines the set of smooth functions defined on a manifold.
  It is however possible that different atlasses defines the same set of
  smooth functions. To avoid this complication we introduce the concept of
  maximal atlasses which are atlasses that cannot extended further. First we
  show how we can extend a smooth atlas with a chart.

  <\definition>
    <label|manifold chart that is compatible with a atlas>Let
    <math|n\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold, <math|\<cal-A\>> a smooth
    atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then a
    coordinate chart <math|<around*|(|U,\<varphi\>|)>> on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is compatible with
    <math|\<cal-A\>> iff\ 

    <\equation*>
      \<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><text|
      ><around*|(|V,\<psi\>|)><text| is compatible with
      ><around*|(|U,\<varphi\>|)>
    </equation*>
  </definition>

  <\theorem>
    <label|manifold extend a atlas by a chart>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold, <math|\<cal-A\><rigid|\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>>>
    a smooth atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|<around*|(|U,\<varphi\>|)>> a coordinate chart that is compatible
    with <math|\<cal-A\>> then we have that

    <\equation*>
      \<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}><text| is a
      smooth atlas on><text| ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
    </equation*>
  </theorem>

  <\proof>
    Let <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>>
    then we have either:\ 

    <\description>
      <item*|<math|<around*|(|V,\<psi\>|)>=<around*|(|U,\<varphi\>|)>>>As
      <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
      <math|<around*|(|V,\<psi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>

      <item*|<math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>>Then as
      <math|\<cal-A\>> is a atlas <math|<around*|(|V,\<psi\>|)>> is a
      coordinate chart on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    </description>

    In other words\ 

    <\equation>
      <label|eq 23.52>\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}><text|
      ><around*|(|V,\<psi\>|)><text| is a coordinate chart on
      ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
    </equation>

    As <math|\<cal-A\>> is a smooth atlas we have that
    <math|M=<big|cup><rsub|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>V\<subseteq\><big|cup><rsub|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>>V<below|\<subseteq\>|\<cal-T\>\<subseteq\>\<cal-P\><around*|(|M|)>>M>
    so that\ 

    <\equation>
      <label|eq 23.53>M=<big|cup><rsub|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>>V
    </equation>

    Let <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>>,
    <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>>
    then we have either:

    <\description>
      <item*|<math|<around*|(|V,\<psi\>|)>=<around*|(|U,\<varphi\>|)>\<wedge\><around*|(|W,\<gamma\>|)>=<around*|(|U,\<varphi\>|)>>>Then
      by reflectivity [see note: <reference|note 23.31.6>] it follows that
      <math|<around*|(|V,\<psi\>|)>=<around*|(|U,\<varphi\>|)>> and
      <math|<around*|(|W,\<gamma\>|)>=<around*|(|U,\<varphi\>|)>> are
      compatible.\ 

      <item*|<math|<around*|(|V,\<psi\>|)>\<neq\><around*|(|U,\<varphi\>|)>\<wedge\><around*|(|W,\<gamma\>|)>=<around*|(|U,\<varphi\>|)>>>Then
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> so that by the hypotheses
      <math|<rigid|<around*|(|W,\<gamma\>|)>=<around*|(|U,\<varphi\>|)>>> and
      <math|<around*|(|V,\<psi\>|)>> are compatible so that by symmetry [see
      note: <reference|note 23.31.6>] <math|<rigid|<around*|(|V,\<psi\>|)>>>
      and <math|<around*|(|W,\<gamma\>|)>> are compatible.

      <item*|<math|<around*|(|V,\<psi\>|)>=<around*|(|U,\<varphi\>|)>\<wedge\><around*|(|W,\<gamma\>|)>\<neq\><around*|(|U,\<varphi\>|)>>>Then
      <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\>> so that by the
      hypothesis <math|<rigid|<around*|(|V,\<psi\>|)>=<around*|(|U,\<varphi\>|)>>>
      and <math|<around*|(|W,\<gamma\>|)>> are compatible.

      <item*|<math|<around*|(|V,\<psi\>|)>\<neq\><around*|(|U,\<varphi\>|)>\<wedge\><around*|(|W,\<gamma\>|)>\<neq\><around*|(|U,\<varphi\>|)>>>Then
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> and
      <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\>> which, as
      <math|\<cal-A\>> is a smooth atlas, proves that
      <math|<around*|(|V,\<psi\>|)>> and <math|<around*|(|W,\<gamma\>|)>> are
      compatible.
    </description>

    To summarize we have that

    <\equation>
      <label|eq 23.54>\<forall\><around*|(|V,\<psi\>|)>\<in\>U<big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}><text|,
      >\<forall\><around*|(|W,\<gamma\>|)>\<in\>U<big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}><text|
      ><around*|(|V,\<psi\>|)><text| and ><around*|(|W,\<gamma\>|)><text| are
      >C<rsup|m><text| compatible>
    </equation>

    Using now [definitian: <reference|manifold smooth atlas>] together with
    [eqs: <reference|eq 23.52>, <reference|eq 23.53> and <reference|eq
    23.54>] proves that\ 

    <\equation*>
      \<cal-A\><big|cup><around*|{|<around*|(|U,f|)>|}><text| is a smooth
      atlas on ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
    </equation*>
  </proof>

  We can now define a maximum atlas.

  <\definition>
    <label|manifold maximal atlas><index|maximal atlas><dueto|maximal
    atlas>Let <math|n\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold then a smooth atlas
    <math|\<cal-A\>> on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is
    <with|font-series|bold|maximal> if for every coordinate chart
    <math|<around*|(|U,\<varphi\>|)>> on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    that is compatible with <math|\<cal-A\>> we have that
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>.\ 
  </definition>

  One benefit of maximal atlasses is that it contains all the sub coordinate
  charts.\ 

  <\theorem>
    <label|manifold maximum atlas and sub charts>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold, <math|\<cal-A\>> a maximal smooth atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> then <math|\<forall\>W>
    open in <math|M> with <math|W\<subseteq\>U> we have that
    <math|<around*|(|W,\<varphi\><rsub|\|W>|)>\<in\>\<cal-A\>>.

    <\note>
      In particular if <math|V> is a open set in <math|M> then
      <math|U<big|cap>V> is open and <math|U<big|cap>V\<subseteq\>U> so that
      <math|<around*|(|V<big|cap>U,\<varphi\><rsub|\|V<big|cap>U>|)>\<in\>\<cal-A\>>
    </note>
  </theorem>

  <\proof>
    As <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> we have
    <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> that
    <math|<around*|(|U,\<varphi\>|)>> is compatible with
    <math|<around*|(|V,\<psi\>|)>>, or using [theorem: <reference|manifold
    compatibility and restriction>] <math|<around*|(|W,\<varphi\><rsub|\|W>|)>>
    is compatible with <math|<around*|(|V,\<psi\>|)>>. As <math|\<cal-A\>> is
    maximal it follows then that <math|<around*|(|W,\<varphi\><rsub|\|W>|)>\<in\>\<cal-A\>>.
  </proof>

  Another benefit of a maximal atlas is that compatibility is preserver by
  composition with a <math|C<rsup|\<infty\>>> diffeomorphism as is shown in
  the next theorem.

  <\theorem>
    <label|manifold maximal atlas composition with a diffeomorphism>Let
    <math|m\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|m>-dimensional topological manifold, <math|\<cal-A\>> a maximal
    smooth atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> then for every
    diffeomorphism <math|f:\<bbb-R\><rsup|m>\<rightarrow\>\<bbb-R\><rsup|m>>
    of class <math|C<rsup|\<infty\>>> we have that
    <math|<around*|(|U,f\<circ\>\<varphi\>|)>\<in\>\<cal-A\>>.
  </theorem>

  <\proof>
    As <math|f> is a diffeomorphism of class <math|C<rsup|\<infty\>>> it
    follows from [theorem: <reference|diff diffeomorphism is a
    homeomorphism>] that <math|f> is a homeomorphism, hence, using [theorem:
    <reference|continuity homeomorphism and restriction>] it follows that
    <math|f<rsub|\|\<varphi\><around*|(|U|)>>:U\<rightarrow\>f<around*|(|\<varphi\><around*|(|U|)>|)>>
    is a homeomorphism. By [theorem: <reference|continuity homeomorphism
    composition>] it follows that\ 

    <\equation*>
      f<rsub|\|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>:U\<rightarrow\><around*|(|f<rsub|\|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>|)><around*|(|U|)><text|
      is a homeomorphism>
    </equation*>

    Further we have <math|\<forall\>x\<in\>U> that
    <math|<around*|(|f\<circ\>\<varphi\>|)><around*|(|x|)>=f<around*|(|\<varphi\><around*|(|x|)>|)><below|=|\<varphi\><around*|(|x|)>\<in\>\<varphi\><around*|(|U|)>>f<rsub|\|\<varphi\><around*|(|U|)>><around*|(|\<varphi\><around*|(|x|)>|)>=<around*|(|f<rsub|\|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>|)><around*|(|x|)>>
    so that <math|f\<circ\>\<varphi\>=f<rsub|\|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>>
    hence

    <\equation*>
      f\<circ\>\<varphi\>:U\<rightarrow\><around*|(|f\<circ\>\<varphi\>|)><around*|(|U|)><text|
      is a homeomorphism>
    </equation*>

    As <math|\<varphi\><around*|(|U|)>> is open and <math|f> is a open
    function <math|f<around*|(|\<varphi\><around*|(|U|)>|)>> is open so that\ 

    <\equation*>
      <around*|(|f\<circ\>\<varphi\>|)><around*|(|U|)><text| is open>
    </equation*>

    The above proves that\ 

    <\equation*>
      <around*|(|U,f\<circ\>\<varphi\>|)><text| is a a chart on
      ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
    </equation*>

    Let <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> then as
    <math|\<cal-A\>> is a smooth atlas and
    <math|<around*|(|U.\<varphi\>|)>\<in\>\<cal-A\>> it follows that\ 

    <\equation*>
      \<varphi\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<varphi\><around*|(|U<big|cap>V|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    As <math|f:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\><rsup|n>>
    is<space|1em>diffeomorphism of class <math|C<rsup|\<infty\>>> and
    <math|\<varphi\><around*|(|U<big|cap>V|)>> is open it follows from
    [theorem: <reference|diff restriction of a diffeomorphism is a
    diffeomorphism>] that\ 

    <\equation*>
      f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>><around*|(|\<varphi\><around*|(|U<big|cap>V|)>|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    Hence using the chain rule [theorem: <reference|diff diffeomorphism
    composition>] it follows that\ 

    <\equation>
      <label|eq 23.55.1>f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>:\<psi\><around*|(|U<big|cap>V|)>\<rightarrow\><around*|(|f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>|)><around*|(|\<psi\><around*|(|U<big|cap>V|)>|)>
    </equation>

    is a diffeomorphisms of class <math|C<rsup|\<infty\>>>. Let
    <math|x\<in\>\<psi\><around*|(|U<big|cap>V|)>> then\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|f\<circ\>\<varphi\>|)>\<circ\>\<psi\><rsup|-1>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|f\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>|)><around*|(|x|)>>>|<row|<cell|>|<cell|=>|<cell|f<around*|(|<around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><around*|(|x|)>|)>>>|<row|<cell|>|<cell|<below|=|<around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><around*|(|x|)>\<in\>\<varphi\><around*|(|U<big|cap>V|)>>>|<cell|f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>><around*|(|<around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>|)><around*|(|x|)>>>>>
    </eqnarray*>

    so that

    <\equation>
      <label|eq 23.56.1><around*|(|f\<circ\>\<varphi\>|)>\<circ\>\<psi\><rsup|-1>=f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>
    </equation>

    Further

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|f<rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>\<circ\><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)>|)><around*|(|\<psi\><around*|(|U<big|cap>V|)>|)>>|<cell|<below|=|<text|[eq:
      <reference|eq 23.56.1>]>>>|<cell|<around*|(|<around*|(|f\<circ\>\<varphi\>|)>\<circ\>\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|U<big|cap>V|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f\<circ\>\<varphi\>|)><around*|(|\<psi\><rsup|-1><around*|(|\<psi\><around*|(|U<big|cap>V|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f\<circ\>\<varphi\>|)><around*|(|U<big|cap>V|)>>>>>
    </eqnarray*>

    Substituting the above and [eq: <reference|eq 23.56.1>] in [eq:
    <reference|eq 23.55.1>] proves that\ 

    <\equation*>
      <around*|(|f\<circ\>\<varphi\>|)>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|U<big|cap>V|)>\<rightarrow\><around*|(|f\<circ\>\<varphi\>|)><around*|(|V<big|cap>V|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    hence by definition\ 

    <\equation*>
      <around*|(|V,\<psi\>|)><text| and ><around*|(|U,f\<circ\>\<varphi\>|)><text|
      are compatible>
    </equation*>

    As this is true for every <math|<around*|(|V,\<psi\>|)>> it follows that
    <math|<around*|(|U,f\<circ\>\<varphi\>|)>> is compatible with
    <math|\<cal-A\>>. As <math|\<cal-A\>> is a maximal smooth atlas it
    follows that\ 

    <\equation*>
      <around*|(|U,f\<circ\>\<varphi\>|)>\<in\>\<cal-A\>
    </equation*>
  </proof>

  <\corollary>
    <label|manifold chart centered at a point>Let <math|n\<in\>\<bbb-N\>>,
    <math|m\<in\>\<bbb-N\><rsub|0><big|cup><around*|{|\<infty\>|}>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold, <math|\<cal-A\>> a maximal <math|C<rsup|m>> atlas
    on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>. Let
    <math|p\<in\>M> then there exist a chart
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> such that
    <math|p\<in\>U> and <math|\<varphi\><around*|(|p|)>=0>. In other words
    <math|\<forall\>p\<in\>M> there exist a chart
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> that is centered at
    <math|p> [see definition: <reference|manifold cooridinate chart>].
  </corollary>

  <\proof>
    As <math|p\<in\>M> and <math|\<cal-A\>> a atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> there exist a
    <math|<around*|(|U,\<psi\>|)>\<in\>\<cal-A\>> such that <math|p\<in\>U>.
    Define\ 

    <\equation*>
      f:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\><rsup|n><text| by
      >f<around*|(|x|)>=x-\<psi\><around*|(|p|)>
    </equation*>

    then by [theorem: <reference|diff f(x)=x-a is a diffeomorphism>] <math|f>
    is a diffeomorphism of class <math|C<rsup|m>>. Hence using the previous
    theorem [see theorem: <reference|manifold maximal atlas composition with
    a diffeomorphism>] we have that <math|<around*|(|U,f\<circ\>\<psi\>|)>\<in\>\<cal-A\>>,
    so if we take <math|\<varphi\>=f\<circ\>\<psi\>> then we have\ 

    <\equation*>
      <around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>
    </equation*>

    Further we have that

    <\equation*>
      \<varphi\><around*|(|p|)>=<around*|(|f\<circ\>\<psi\>|)><around*|(|p|)>=f<around*|(|\<psi\><around*|(|p|)>|)>=\<psi\><around*|(|p|)>-\<psi\><around*|(|p|)>=0
    </equation*>
  </proof>

  Given a smooth atlas on a topological manifold we can create a unique
  maximal atlas that contains this atlas. To do this we define a equivalence
  relation between atlasess and show that a maximal atlas is a equivalence
  class containing this smooth atlas.

  <\definition>
    <label|manifold compatible atlas>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold then two smooth atlasses
    <math|\<cal-A\>\<in\>\<Delta\><rsup|m><around*|[|M,\<cal-T\>|]>> and
    <math|\<cal-B\>\<in\>\<Delta\><rsup|m><around*|[|M,\<cal-T\>|]>> on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> are
    <with|font-series|bold|compatible >iff <math|\<cal-A\><big|cup>\<cal-B\>>
    is a smooth atlas.\ 
  </definition>

  We have the following equivalent of compatible atlasses.

  <\theorem>
    <label|manifold compatible atlas (1)>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold and <math|\<cal-A\>\<in\>\<Delta\><rsup|><around*|[|M,\<cal-T\>|]>>,
    <math|\<cal-B\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>> two smooth
    atlasses on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then we
    have:\ 

    <\equation*>
      \<cal-A\><text| and >\<cal-B\><text| are compatible>
    </equation*>

    <\equation*>
      \<Updownarrow\>
    </equation*>

    <\equation*>
      \<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><text| and
      >\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\><text| we have that
      <math|<around*|(|U,\<varphi\>|)><text| and
      ><around*|(|V,\<psi\>|)><text| are compatible>>>
    </equation*>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|\<cal-A\>,\<cal-B\>> are
      compatible <math|\<cal-A\><big|cup>\<cal-B\>> is a smooth atlas, hence
      we have <math|<rigid|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<subseteq\>\<cal-A\><big|cup>\<cal-B\>>>
      and <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\>\<subseteq\>\<cal-A\><big|cup>\<cal-B\>>
      that <math|<around*|(|U,\<varphi\>|)>> and
      <math|<around*|(|V,\<psi\>|)>> are compatible.

      <item*|<math|\<Leftarrow\>>>We have to prove that
      <math|\<cal-A\><big|cup>\<cal-B\>> is a smooth atlas. Let
      <math|m\<in\>M> then as <math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U>
      there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<subseteq\>\<cal-A\><big|cup>\<cal-B\>>
      so that <math|m\<in\>U\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>U>
      which proves that <rigid|<math|M\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>U<below|\<subseteq\>|U\<in\>\<cal-T\>\<subseteq\>\<cal-P\><around*|(|M|)>>M>>
      so that

      <\equation*>
        M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>U<below||>
      </equation*>

      If <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>
      we have either <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> so that
      <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> or
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\>> so that
      <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>, in other words

      <\equation*>
        \<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\><text|
        <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation*>

      Further if <math|<around*|(|U,\<varphi\>|)>>,
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>> then we
      have either:\ 

      <\description>
        <item*|<math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<wedge\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\>>>Then
        by the hypothesis <math|<around*|(|U,\<varphi\>|)>> and
        <math|<around*|(|V,\<psi\>|)>> are compatible.

        <item*|<math|<around*|(|U,\<varphi\>|)>\<nin\>\<cal-A\>\<wedge\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\>>>Then
        <math|<around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-B\>>
        and we have, as <math|\<cal-B\>> is a atlas, \ that
        <math|<around*|(|U,\<varphi\>|)>> and <math|<around*|(|V,\<psi\>|)>>
        are compatible.

        <item*|<math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<wedge\><around*|(|V,\<psi\>|)>\<nin\>\<cal-B\>>>Then
        <math|<around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
        and we have, as <math|\<cal-A\>> is a atlas, \ that
        <math|<around*|(|U,\<varphi\>|)>> and <math|<around*|(|V,\<psi\>|)>>
        are compatible.
      </description>

      So

      <\equation*>
        \<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>,\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\><text|
        we have that ><around*|(|U,\<varphi\>|)><text| and
        ><around*|(|V,\<psi\>|)><text| are compatible.>
      </equation*>

      Hence if follows that\ 

      <\equation*>
        \<cal-A\><big|cup>\<cal-B\><text| is a smooth atlas>
      </equation*>
    </description>
  </proof>

  We prove now that the relation 'is compatible' is actually a equivalence
  relation.

  <\theorem>
    <label|manifold equivalence relation between atlasses>Let
    <math|n\<in\>\<bbb-N\>> and <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold then the re
    <math|<rigid|\<approx\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>\<times\>\<Delta\><around*|[|M,\<cal-T\>|]>>>,
    defined by <math|\<cal-A\>\<approx\>\<cal-B\>> iff <math|\<cal-A\>> is
    compatible with <math|\<cal-B\>>, is a equivalence relation.
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|reflectivity>Let <math|\<cal-A\>> be a smooth atlas, as
      <math|\<cal-A\>=\<cal-A\><big|cup>\<cal-A\>>,
      <math|\<cal-A\><big|cup>\<cal-A\>> is a smooth atlas which proves that
      <math|\<cal-A\>\<approx\>\<cal-A\>>.

      <item*|symmetry>If <math|\<cal-A\>\<approx\>\<cal-B\>> then
      <math|\<cal-A\><big|cup>\<cal-B\>> is a smooth atlas, which as
      <math|\<cal-A\><big|cup>\<cal-B\>=\<cal-B\><big|cup>\<cal-A\>>, proves
      that <math|\<cal-B\><big|cup>\<cal-A\>> is a smooth atlas. Hence
      <math|\<cal-B\>\<approx\>\<cal-A\>>.

      <item*|transitivity>If <math|\<cal-A\>\<approx\>\<cal-B\>> and
      <math|\<cal-B\>\<approx\>\<cal-C\>> then\ 

      <\equation>
        <label|eq 23.55>\<cal-A\><big|cup>\<cal-B\><text| is a smooth atlas
        and >\<cal-B\><big|cup>\<cal-C\><text| is a smooth atlas>
      </equation>

      Then we have\ 

      <\equation*>
        M<below|=|\<cal-A\><text| is a smooth
        atlas>><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-C\>>U<below|\<subseteq\>|\<cal-T\>\<subseteq\>\<cal-P\><around*|(|M|)>>M
      </equation*>

      so that\ 

      <\equation>
        <label|eq 23.56>M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-C\>>U
      </equation>

      Further, if <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-C\>>
      then either <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> so that
      <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> or
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-C\>> so that
      <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>. Hence we have that

      <\equation>
        <label|eq 23.57>\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-C\><text|
        ><around*|(|U,\<varphi\>|)><text| is a coordinate chart on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation>

      Let <math|<around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup>\<cal-C\>>
      then we have either:\ 

      <\description>
        <item*|<math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<wedge\><around*|(|V,\<psi\>|)>\<in\>\<cal-C\>>>We
        want now to use [theorem: <reference|diff diffeomorphism local
        condition>] to prove that

        <\equation*>
          \<varphi\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V<big|cap>U|)>\<rightarrow\>\<varphi\><around*|(|V<big|cap>U|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation*>

        Let <math|x\<in\>\<psi\><around*|(|V<big|cap>U|)>> then there exist a
        <math|p\<in\>V<big|cap>U> such thst <math|x=\<psi\><around*|(|p|)>>.
        As <math|\<cal-B\>> is a smooth atlas we have
        <math|M=<big|cup><rsub|<around*|(|W,\<gamma\>|)>\<in\>\<cal-B\>>W>,
        from which it follows that there exist a
        <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-B\>> such that
        <math|p\<in\>W>. Hence\ 

        <\equation>
          <label|eq 23.58>p\<in\>V<big|cap>U<big|cap>W
        </equation>

        As <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<subseteq\>\<cal-A\><big|cup>\<cal-B\>>,
        <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-B\>\<subseteq\>\<cal-A\><big|cup>\<cal-B\>>
        and <math|\<cal-A\>\<approx\>\<cal-B\>> it follows from [theorem:
        <reference|manifold compatible atlas (1)>] that\ 

        <\equation>
          <label|eq 23.59>\<varphi\>\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|U<big|cap>W|)>\<rightarrow\>\<varphi\><around*|(|U<big|cap>W|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation>

        Likewise. as <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-C\>\<subseteq\>\<cal-B\><big|cup>\<cal-C\>>,
        <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-B\>\<subseteq\>\<cal-B\><big|cup>\<cal-C\>>
        and <math|\<cal-B\>\<approx\>\<cal-C\>> it follows from [theorem:
        <reference|manifold compatible atlas (1)>] that\ 

        <\equation>
          <label|eq 23.60>\<gamma\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|W<big|cap>V|)>\<rightarrow\>\<gamma\><around*|(|W<big|cap>V|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation>

        Take <math|Z=V<big|cap>U<big|cap>W > then\ 

        <\equation>
          <label|eq 23.61>x=\<psi\><around*|(|p|)><below|\<in\>|<text|[eq:
          <reference|eq 23.58>]>>\<psi\><around*|(|Z|)>\<subseteq\>\<psi\><around*|(|V<big|cap>U|)><text|>
        </equation>

        Further as <math|U,V,W> are open if follows that
        <math|Z=V<big|cap>U<big|cap>W> is open so that by [lemma:
        <reference|lemma 23.5.10>]

        <\equation>
          <label|eq 23.62>\<gamma\><around*|(|Z|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>><text|,
          >\<psi\><around*|(|Z|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>><text|,
          >\<varphi\><around*|(|Z|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
        </equation>

        Using \ [theorems: <reference|partial function image preimage of
        compositions>, <reference|function preimage of image>] it it follows
        that

        <\equation>
          <label|eq 23.63><around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><around*|(|\<gamma\><around*|(|Z|)>|)>=\<varphi\><around*|(|<around*|(|\<gamma\><rsup|-1>|)><around*|(|\<gamma\><around*|(|Z|)>|)>|)>=\<varphi\><around*|(|Z|)>
        </equation>

        and

        <\equation>
          <label|eq 23.64><around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|Z|)>|)>=\<gamma\><around*|(|<around*|(|\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|Z|)>|)>|)>=\<gamma\><around*|(|Z|)>
        </equation>

        and\ 

        <\equation>
          <label|eq 23.65><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|Z|)>|)>=\<varphi\><around*|(|\<psi\><rsup|-1><around*|(|\<psi\><around*|(|Z|)>|)>|)>=\<varphi\><around*|(|Z|)>
        </equation>

        Using now [theorem: <reference|diff restriction of a diffeomorphism
        is a diffeomorphism>] on [eqs: <reference|eq 23.59>, <reference|eq
        23.60>, <reference|eq 23.62>, <reference|eq 23.63> and <reference|eq
        23.64>]\ 

        <\equation*>
          <around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><rsub|\|\<gamma\><around*|(|Z|)>>:\<gamma\><around*|(|Z|)>\<rightarrow\>\<varphi\><around*|(|Z|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation*>

        <\equation*>
          <around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>>:\<psi\><around*|(|Z|)>\<rightarrow\>\<gamma\><around*|(|Z|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation*>

        Using the chain rule [see theorem: <reference|diff diffeomorphism
        composition>] on the above it follows that\ 

        <\equation>
          <label|eq 23.66><around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><rsub|\|\<gamma\><around*|(|Z|)>>\<circ\><around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>><text|
          is a diffeomorphism of class >C<rsup|m>
        </equation>

        Further we have <math|\<forall\>y\<in\>\<psi\><around*|(|Z|)>> that

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|<around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><rsub|\|\<gamma\><around*|(|Z|)>>\<circ\><around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>>|)><around*|(|y|)>>|<cell|=>|<cell|<around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><rsub|\|\<gamma\><around*|(|Z|)>><around*|(|<around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>><around*|(|y|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><around*|(|<around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><around*|(|y|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<varphi\><around*|(|\<gamma\><rsup|-1><around*|(|\<gamma\><around*|(|\<psi\><rsup|-1><around*|(|y|)>|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<varphi\><around*|(|\<psi\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><around*|(|y|)>>>|<row|<cell|>|<cell|<below|=|y\<in\>\<psi\><around*|(|Z|)>>>|<cell|<around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>><around*|(|y|)>>>>>
        </eqnarray*>

        from which it follows that\ 

        <\equation*>
          <around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>>=<around*|(|\<varphi\>\<circ\>\<gamma\><rsup|-1>|)><rsub|\|\<gamma\><around*|(|Z|)>>\<circ\><around*|(|\<gamma\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>>
        </equation*>

        substituting the above in [eq: <reference|eq 23.66>] it follows that

        <\equation>
          <label|eq 23.67><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|Z|)>>:\<psi\><around*|(|Z|)>\<rightarrow\>\<varphi\><around*|(|Z|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation>

        Further we have by [eq: <reference|eq 23.61>, <reference|eq 23.62>,
        <reference|eq 23.65>]\ 

        <\equation>
          <label|eq 23.68>x\<in\>\<psi\><around*|(|Z|)>\<subseteq\>\<psi\><around*|(|V<big|cap>U|)><text|
          and ><around*|(|\<varphi\>\<circ\>\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|Z|)>|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>
        </equation>

        As <math|x\<in\>\<psi\><around*|(|V<big|cap>U|)>> is chosen arbitrary
        it follows from [eqs: <reference|eq 23.67>, <reference|eq 23.68>]
        that\ 

        <\equation*>
          \<varphi\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V<big|cap>U|)>\<rightarrow\>\<varphi\><around*|(|V<big|cap>U|)><text|
          is a diffeomorphism of class >C<rsup|\<infty\>>
        </equation*>

        which proves that <math|\<varphi\>> and <math|\<psi\>> are
        comaptible.

        <item*|<math|<around*|(|U,\<varphi\>|)>\<nin\>\<cal-A\>\<wedge\><around*|(|V,\<psi\>|)>\<in\>\<cal-C\>>>Then
        <math|<around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-C\>>
        so that <math|<around*|(|U,\<varphi\>|)>> and
        <math|<around*|(|V,\<psi\>|)>> are compatible.

        <item*|<math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>\<wedge\><around*|(|V,\<psi\>|)>\<nin\>\<cal-C\>>>Then
        <math|<around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
        so that <math|<around*|(|U,\<varphi\>|)>> and
        <math|<around*|(|V,\<psi\>|)>> are compatible.
      </description>

      So in all cases we have that <math|<around*|(|U,\<varphi\>|)>> and
      <math|<around*|(|V,\<psi\>|)>> are compatible which proves that\ 

      <\equation*>
        \<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup>\<cal-C\><text|
        ><around*|(|U,\<varphi\>|)><text| and ><around*|(|V,\<psi\>|)><text|
        are compatible>
      </equation*>

      This together with [eqs: <reference|eq 23.56>, <reference|eq 23.57>]
      proves that\ 

      <\equation*>
        \<cal-A\><big|cup>\<cal-C\><text| is a smooth atlas on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation*>

      hence\ 

      <\equation*>
        \<cal-A\>\<approx\>\<cal-C\>
      </equation*>
    </description>
  </proof>

  <\definition>
    <label|manifold differentiable structure based on a smooth atlas>Let
    <math|n\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|n>-dimensional topological manifold and
    <math|\<cal-A\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>> a smooth atlas
    on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then a
    <with|font-series|bold|smooth differentiable structure determined by
    <math|\<cal-A\>>> noted as <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>>
    is defined to be\ 

    <\equation*>
      <around*|\<langle\>|\<cal-A\>|\<rangle\>>=<big|cup><rsub|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-B\>
    </equation*>

    where\ 

    <\equation*>
      \;
    </equation*>

    <\equation*>
      \<approx\><around*|[|\<cal-A\>|]>\<in\>\<Delta\><rsup|m><around*|[|M,\<cal-T\>|]>/\<approx\>
    </equation*>

    is the equivalence class [see definitions: <reference|equivalence
    relation class>,<reference|equivalence relation A/R>] defined by the
    equivalence relation <math|\<approx\>> [see lemma: <reference|manifold
    equivalence relation between atlasses>], in other words we have that

    <\equation*>
      \<approx\><around*|[|\<cal-A\>|]><below|=|def><around*|{|\<cal-B\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>\|\<cal-A\>\<approx\>\<cal-B\>|}>=<around*|{|\<cal-B\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>\|\<cal-A\><text|
      is compatible with >\<cal-A\>|}>
    </equation*>
  </definition>

  The following theorem shows how given a smooth atlas on a topological
  manifold we can find a unique maximal smooth atlas containg the given
  smooth atlas.

  <\theorem>
    <label|manifold existence of a maximal atlas>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold and <math|\<cal-A\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>>
    a smooth atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then
    we have:

    <\enumerate>
      <item><math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>> is a maximal
      smooth atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> such
      that <math|\<cal-A\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>.

      <item>If <math|\<cal-B\>> is a maximal smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> such that
      <math|\<cal-A\>\<subseteq\>\<cal-B\>> then
      <math|\<cal-B\>=<around*|\<langle\>|\<cal-A\>|\<rangle\>>>. In other
      words <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>> is the unique
      maximal smooth atlas that contains <math|\<cal-A\>>.

      <item>If <math|\<cal-B\>\<in\>\<Delta\><around*|[|M,\<cal-T\>|]>> then\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|>|<cell|<around*|\<langle\>|\<cal-A\>|\<rangle\>>=<around*|\<langle\>|\<cal-B\>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|\<cal-A\><big|cup>\<cal-B\><text|
        is a smoooth><text| atlas on ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|<below|\<Updownarrow\>|<text|[definition:
        <reference|manifold compatible atlas>]>>>|<cell|>>|<row|<cell|>|<cell|\<cal-A\>\<approx\>\<cal-B\>>|<cell|>>>>
      </eqnarray*>

      <item>If <math|\<cal-B\>> is a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> with
      <math|\<cal-B\>\<subseteq\>\<cal-A\>> then
      <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>=<around*|\<langle\>|\<cal-B\>|\<rangle\>>>.
    </enumerate>
  </theorem>

  <\proof>
    \ 

    <\enumerate>
      <item>Let <math|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\><rsup|>|\<rangle\>>=<big|cup><rsub|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-B\>>
      then there exist a <math|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>
      such that <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\>>. As
      <math|\<cal-B\>> is a smooth atlas it follows that
      <math|<around*|(|U,\<varphi\>|)>> is a coordinate chart on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>. Hence we have that

      <\equation>
        <label|eq 23.47.6>\<forall\><around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>><text|
        ><around*|(|U,\<varphi\>|)><text| is a coordinate chart on
        <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>>
      </equation>

      Further, as <math|\<cal-A\>\<in\>\<approx\><around*|[|A|]>> [see
      theorem: <reference|equivalence relation R[x]=R[y]>], it follows that

      <\equation>
        <label|eq 23.48.7>\<cal-A\>\<subseteq\><big|cup><rsub|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-B\>=<around*|\<langle\>|\<cal-A\>|\<rangle\>>
      </equation>

      so that

      <\equation*>
        <big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>U<below|\<subseteq\>|\<cal-T\>\<subseteq\>\<cal-P\><around*|(|M|)>>M
      </equation*>

      Given that <math|\<cal-A\>> is a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> it follows that
      <math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U>
      which combined with the above proves that\ 

      <\equation>
        <label|eq 23.48.6>M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>U
      </equation>

      Let <math|<around*|(|U,\<varphi\>|)>>,<math|<around*|(|V,\<psi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>=<big|cup><rsub|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-B\>>
      then there exist a <math|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>
      and a <math|\<cal-R\>\<in\>\<approx\><around*|[|\<cal-A\>|]>> such that
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\>> and
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-R\>> which proves that\ 

      <\equation>
        <label|eq 23.49.6><around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><big|cup>\<cal-R\><text|
        and ><around*|(|V,\<psi\>|)>\<in\>\<cal-B\><big|cup>\<cal-R\>
      </equation>

      From <math|><math|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>> and
      <math|\<cal-R\>\<in\>\<approx\><around*|[|\<cal-A\>|]>> it follows that
      <math|\<cal-B\>\<approx\>\<cal-A\>\<wedge\>\<cal-A\>\<approx\>\<cal-R\>>
      so that <math|>by transitivity <math|\<cal-B\>\<approx\>\<cal-R\>>
      which by [definition: <reference|manifold compatible atlas>] means that
      <math|\<cal-B\><big|cup>\<cal-R\>> is a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>. Combining this fact
      with [eq: <reference|eq 23.49.6>] proves that
      <math|<around*|(|U,\<varphi\>|)>> and <math|<around*|(|V,\<psi\>|)>>
      are compatible. To summarize we have proved that\ 

      <\equation>
        <label|eq 23.50.6>\<forall\><around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>><text|,
        >\<forall\><around*|(|V,\<psi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>><rsup|><text|
        we have ><around*|(|U,\<varphi\>|)><text| and
        ><around*|(|V,\<psi\>|)><text| are compatible>
      </equation>

      From [eq: <reference|eq 23.48.7>, <reference|eq 23.47.6>, <reference|eq
      23.48.6> and <reference|eq 23.50.6>] it follows that\ 

      <\equation>
        <label|eq 23.74><around*|\<langle\>|\<cal-A\>|\<rangle\>><text| is a
        smooth ><text|atlas on ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>><text|
        and >\<cal-A\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>
      </equation>

      Next we prove that <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>> is
      a maximal atlas using [definition: <reference|manifold maximal atlas>].
      Let <math|<around*|(|U,\<varphi\>|)>> be a coordinate chart such that
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      we have that <math|<around*|(|U,\<varphi\>|)>> and
      <math|<around*|(|V,\<psi\>|)>> are compatible. Then, as
      <math|\<cal-A\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      [see eq: <reference|eq 23.74>], we have
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> that
      <math|<around*|(|U,\<varphi\>|)>> and <math|<around*|(|V,\<psi\>|)>>
      are compatible so that <math|<around*|(|U,\<varphi\>|)>> is compatible
      with <math|\<cal-A\>>. Using now [theorem: <reference|manifold extend a
      atlas by a chart>] it follows that\ 

      <\equation*>
        \<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}><text| is a
        smooth atlas on ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation*>

      As <math|\<cal-A\><big|cup><around*|(|\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>|)>=\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>>
      it follows from the above that <math|\<cal-A\>\<approx\><around*|(|\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>|)>>
      so that <math|\<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>\<in\>\<approx\><around*|[|\<cal-A\>|]>>
      from which it follows that

      <\equation*>
        \<cal-A\><big|cup><around*|{|<around*|(|U,\<varphi\>|)>|}>\<subseteq\><big|cup><rsub|\<cal-R\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-R\>=<around*|\<langle\>|\<cal-A\>|\<rangle\>>
      </equation*>

      so that <math|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\><rsup|>|\<rangle\>>>.
      Hence by [definition: <reference|manifold maximal atlas>] it follows
      that\ 

      <\equation*>
        \<cal-A\><rsup|<around*|{|m|}>><text| is a maximal smooth atlas on
        ><around*|\<langle\>|M,\<cal-T\>|\<rangle\>>
      </equation*>

      \ <item>Assume that <math|\<cal-B\>> is another maximal smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> such that
      <math|\<cal-A\>\<subseteq\>\<cal-B\>>. Then
      <math|<rigid|\<cal-A\><big|cup>\<cal-B\>=>\<cal-B\>> a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> so that
      <math|\<cal-A\>\<approx\>\<cal-B\>> from which it follows that
      <math|\<cal-B\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>. Hence
      <math|<rigid|\<cal-B\>\<subseteq\><big|cup><rsub|\<cal-R\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-R\>=<around*|\<langle\>|\<cal-A\>|\<rangle\>>>>
      which proves that\ 

      <\equation>
        <label|eq 23.52.7>\<cal-B\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>
      </equation>

      Let <math|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      then, as by (1) <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>> is a
      smooth atlas, we have <math|\<forall\><around*|(|V,\<psi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      that <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|V,\<psi\>|)>>. As <math|\<cal-B\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      we have also that <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\>>
      <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|V,\<psi\>|)>> [as <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      is a smooth atlas], hence as <math|\<cal-B\>> is maximal it follows
      that <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\>>. This proves that
      <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>\<subseteq\>\<cal-B\>>
      which combined with [eq: <reference|eq 23.52.7>] proves that

      <\equation*>
        \<cal-B\>=<around*|\<langle\>|\<cal-A\>|\<rangle\>>
      </equation*>

      <item> Let <math|\<cal-A\>,\<cal-B\>> be two smooth atlasses on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>

      <\description>
        <item*|<math|\<Rightarrow\>>>As <math|\<cal-A\>> and <math|\<cal-B\>>
        are atlases, hence collections of coordinate charts, it follows that\ 

        <\equation>
          <label|eq 23.53.7>\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\><text|
          \ ><around*|(|U,\<varphi\>|)><text| is a coordinate chart>
        </equation>

        Further we have, as <math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U\<subseteq\><big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>U<below|\<subseteq\>|\<cal-T\>\<subseteq\>\<cal-P\><around*|(|M|)>>M>,
        that\ 

        <\equation>
          <label|eq 23.54.7>M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>U
        </equation>

        By (1) we have that <math|\<cal-A\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
        and <math|\<cal-B\>\<subseteq\><around*|\<langle\>|\<cal-B\>|\<rangle\>><rsup|>>
        which as by the hypothesis <math|<rigid|\<cal-A\><rsup|<around*|{|m|}>>=\<cal-B\><rsup|<around*|{|m|}>>>>
        proves that\ 

        <\equation*>
          \<cal-A\><big|cup>\<cal-B\>\<subseteq\><around*|\<langle\>|\<cal-B\>|\<rangle\>>
        </equation*>

        Let <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>
        and <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\>>
        then it follows from the above that
        <rigid|<math|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-B\>|\<rangle\>>>>
        and <math|<around*|(|V,\<psi\>|)>\<in\><around*|\<langle\>|\<cal-B\>|\<rangle\>>>
        which, as <math|<around*|\<langle\>|\<cal-B\>|\<rangle\>>> is a
        smooth atlas [using (1)], proves that
        <math|<rigid|<around*|(|U,\<varphi\>|)>>> is \ compatible to
        <math|<around*|(|V,\<psi\>|)>>. Hence\ 

        <\equation*>
          \<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\><text|,
          >\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><big|cup>\<cal-B\><text|
          we have ><around*|(|U,\<varphi\>|)><text| is compatible with
          ><around*|(|V,\<psi\>|)>
        </equation*>

        Combining the above with [eqs: <reference|eq 23.53.7> and
        <reference|eq 23.54.7>] proves that\ 

        <\equation*>
          \<cal-A\><big|cup>\<cal-B\><text| is a smooth atlas on
          ><around*|\<langle\>|M.\<cal-T\>|\<rangle\>>
        </equation*>

        <item*|<math|\<Leftarrow\>>>Assume that
        <math|\<cal-A\><big|cup>\<cal-B\>> is a smooth atlas on
        <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then by definition
        <math|\<cal-A\>\<approx\>\<cal-B\>> so that by [theorem:
        <reference|equivalence relation R[x]=R[y]>]
        <math|\<approx\><around*|[|\<cal-A\>|]>=\<approx\><around*|[|\<cal-B\>|]>>.
        Hence we have

        <\equation*>
          <around*|\<langle\>|\<cal-A\>|\<rangle\>>=<big|cup><rsub|\<cal-R\>\<in\>\<approx\><around*|[|\<cal-A\>|]>>\<cal-R\>=<big|cup><rsub|\<cal-R\>\<in\>\<approx\><around*|[|\<cal-B\>|]>>\<cal-R\>=<around*|\<langle\>|\<cal-B\>|\<rangle\>>
        </equation*>
      </description>

      <item>Let <math|\<cal-B\>> be a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> with
      <math|\<cal-B\>\<subseteq\>\<cal-A\>>. Then
      <math|\<cal-A\><big|cup>\<cal-B\>=\<cal-A\>> so that
      <math|\<cal-A\><big|cup>\<cal-B\>> is a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>. Using then
      <math|<around*|(|3|)>> it follows that\ 

      <\equation*>
        <around*|\<langle\>|\<cal-A\><rsup|>|\<rangle\>>=<around*|\<langle\>|\<cal-B\>|\<rangle\>>
      </equation*>
    </enumerate>
  </proof>

  We are now ready to define differentiable manifolds.

  <\definition>
    <label|manifold differentiable manifold><index|differentiable
    manifold><index|<math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>><dueto|Differentiable
    Manifold>Let <math|m\<in\>\<bbb-N\>> then
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    is a <with|font-series|bold|<math|m>-dimensional differentiable manifold>
    iff\ 

    <\enumerate>
      <item><math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is a
      <math|n>-dimensional topological space.

      <item><math|\<cal-A\>> is a maximal atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>\ 
    </enumerate>

    <\note>
      If we want to construct a differentiable manifold we start usually with
      a <math|n>-dimensional topological manifold
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>, construct a smooth
      atlas <math|\<cal-A\>> based on the coordinate charts of the
      topological manifold and use [theorem: <reference|manifold existence of
      a maximal atlas> (1)] to define the <math|n>-dimensional differentiable
      manifold

      <\equation*>
        \<cal-M\><rsup|n><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|\<cal-A\>|\<rangle\>>|\<rangle\>>
      </equation*>
    </note>
  </definition>

  <subsection|Examples of differentiable manifolds>

  <\example>
    <label|manifold singleton chart>Let <math|n\<in\>\<bbb-N\>> and
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|n>-dimensional
    topological manifold with a singleton atlas
    <math|<rigid|\<cal-A\>=<around*|{|<around*|(|U,\<varphi\>|)>|}>>> then
    <math|<around*|{|<around*|(|U,\<varphi\>|)>|}>> is a smooth atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> making
    \ <math|\<cal-M\><rsup|n><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|<around*|{|<around*|(|U,\<varphi\>|)>|}>|\<rangle\>>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold.

    <\note>
      If <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> is a second
      countable Hausdorff topological space such that there exist a
      homeomorphism <math|\<varphi\>:M\<rightarrow\>U> where
      <math|U\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>> then by [example:
      <reference|manifold trivial example>]
      <math|<around*|{|<around*|(|M,\<varphi\>|)>|}>> is a smooth atlas on
      <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> so that
      <math|\<cal-M\><rsup|n><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|<around*|{|<around*|(|U,\<varphi\>|)>|}>|\<rangle\>>|\<rangle\>>>
      is a <math|n>-dimensional topological manifold.\ 
    </note>
  </example>

  <\proof>
    Take <math|<around*|(|V,\<psi\>|)>,<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\>>
    then <math|V=W=U> and <math|\<psi\>=\<gamma\>=\<varphi\>> so that the
    function <math|<rigid|\<gamma\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V<big|cap>W|)>\<rightarrow\>\<gamma\><around*|(|V<big|cap>W|)>>>
    is equal to <math|\<varphi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<varphi\><around*|(|U|)>>
    or, as <math|\<varphi\>\<circ\>\<varphi\><rsup|-1>=Id<rsub|\<varphi\><around*|(|U|)>>>,
    is equal to the function <math|Id<rsub|\<varphi\><around*|(|U|)>>:\<varphi\><around*|(|U|)>\<rightarrow\>\<varphi\><around*|(|U|)>>.
    As <math|\<varphi\><around*|(|U|)>> is open [because
    <math|<around*|{|<around*|(|U,\<varphi\>|)>|}>> is a atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>] it follows from
    [example: <reference|diff diffeomorphism identity>] that
    <math|Id<rsub|\<varphi\><around*|(|U|)>>> is a diffeomorphism of class
    <math|C<rsup|\<infty\>>>, which proves that
    <math|<around*|{|<around*|(|U,\<varphi\>|)>|}>> is a smooth atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>. Using [theorem:
    <reference|manifold existence of a maximal atlas>] it follows that
    <math|<around*|\<langle\>|<around*|{|<around*|(|U,\<varphi\>|)>|}>|\<rangle\>>>
    is a maximal atlas, so that\ 

    <\equation*>
      \<cal-M\><rsup|n><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|<around*|{|<around*|(|U,\<varphi\>|)>|}>|\<rangle\>>|\<rangle\>><text|
      is a \ n-dimensional >C<rsup|m><text| differentiable manifold>
    </equation*>
  </proof>

  <\example>
    <label|manifold normed space differentiable>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|X,<around*|\<\|\|\>||\<\|\|\>>|\<rangle\>>> be
    a <math|n>-dimensional vector space, <math|E=<around*|{|e<rsub|1>,\<ldots\>,e<rsub|n>|}>>
    a basis on <math|X> then

    <\enumerate>
      <item><math|<around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>>>
      is a topological manifold with a singleton atlas
      <math|\<cal-A\>=<around*|{|*<around*|(|X,\<psi\>|)>|}>> where
      <math|\<psi\>:X\<rightarrow\>\<bbb-R\><rsup|n>> is defined by
      <math|\<varphi\><around*|(|x|)>=<big|sum><rsub|i\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|i>\<cdot\>e<rsub|i>>.

      <item><math|<around*|{|<around*|(|X,\<psi\>|)>|}>> is a smooth atlas on
      <math|<around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>>>
      making\ 

      <\equation*>
        \<cal-M\><rsup|n><around*|\<langle\>|X,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>,<around*|\<langle\>|<around*|{|<around*|(|Z,\<psi\>|)>|}>|\<rangle\>>|\<rangle\>><text|
        a <math|n>-dimensional >C<rsup|\<infty\>><text| manifold>
      </equation*>
    </enumerate>
  </example>

  <\proof>
    \ 

    <\enumerate>
      <item>This follows of [example: <reference|manifold normed space>]

      <item>This follows of [example: <reference|manifold singleton chart>]
    </enumerate>
  </proof>

  <\example>
    <label|manifold real numbers are a differentiable
    manifold><math|\<cal-M\><rsup|1><around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>,<around*|\<langle\>|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>|\<rangle\>>|)>>
    is a <math|1>-dimensional differentiable manifold where\ 

    <\equation*>
      \<varphi\>:\<bbb-R\>\<rightarrow\>\<bbb-R\><rsup|1><text| by
      >\<varphi\><around*|(|x|)>=<around*|(|x|)><text| [here
      ><around*|(|x|)><text| is a tuple of one element where
      ><around*|(|x|)><rsub|1>=x<text|]>
    </equation*>
  </example>

  <\proof>
    This follows from [examples: <reference|manifold real numbers form a
    topological manifold> and <reference|manifold singleton chart>].\ 
  </proof>

  <\example>
    <label|manifold R^n is a differentiable manifold>Let
    <math|n\<in\>\<bbb-N\>> then <math|\<cal-M\><rsup|n><around*|\<langle\>|\<bbb-R\><rsup|n>,\<cal-T\><rsub|\<bbb-R\><rsup|n>>,<around*|\<langle\>|<around*|{|<around*|(|\<bbb-R\>,Id<rsub|\<bbb-R\><rsup|n>>|)>|}>|\<rangle\>>|\<rangle\>>>
    is a <math|n>-dimensional differentiable manifold.
  </example>

  <\proof>
    This follows from [examples: <reference|manifold canonical example> and
    <reference|manifold singleton chart>].
  </proof>

  <\example>
    <label|manifold open subset of R^n is a differentiable manifold>Let
    <math|n\<in\>\<bbb-N\>>, <math|U\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>
    a open subset of <math|\<bbb-R\><rsup|n>> then
    <math|\<cal-M\><rsup|n><around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|U>,<around*|\<langle\>|<around*|{|<around*|(|U,Id<rsub|U>|)>|}>|\<rangle\>>|\<rangle\>>>
    is a <math|n>-dimensional differentiable manifold. \ 
  </example>

  <\proof>
    This follows from [examples: <reference|manifold open subset of R^n is a
    topological manifold> and <reference|manifold singleton chart>]
  </proof>

  Every open subset of a <math|n>-dimensional differentiable manifold is a
  <math|n>-dimensional differentiable manifold.

  <\example>
    <label|manifold open subset of a differentiable manifold>Let
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    be a <math|n>-dimensional differentiable manifold and
    <math|U\<in\>\<cal-T\>> a open set in <math|M> then
    <math|\<cal-A\><rsub|\|U>=<around*|{|<around*|(|U<big|cap>V,\<psi\><rsub|\|U<big|cap>V>|)>\|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>|}>>
    is a smooth atlas making <math|\<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold. Further we have that
    <math|\<cal-A\><rsub|\|U><below|\<subseteq\>|<text|[theorem:
    <reference|manifold existence of a maximal
    atlas>]>><around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>\<subseteq\>\<cal-A\>>.
  </example>

  <\proof>
    Using [example: <reference|manifold open set is a sub manifold>] it
    follows that\ 

    <\equation*>
      <around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>> is a
      n<text|-dimensional topological manifold >
    </equation*>

    and\ 

    <\equation*>
      \<cal-A\><rsub|\|U><text| is a atlas on
      ><around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>>
    </equation*>

    So we only have to prove that <math|\<cal-A\><rsub|\|U>> is a smooth
    atlas. Let <math|<around*|\<langle\>|V,\<psi\>|\<rangle\>>,<around*|\<langle\>|W,\<gamma\>|\<rangle\>>\<in\>\<cal-A\><rsub|\|U>>
    then there exists <math|<around*|\<langle\>|V<rprime|'>,\<psi\><rprime|'>|\<rangle\>>,<around*|\<langle\>|W<rprime|'>,\<gamma\><rprime|'>|\<rangle\>>\<in\>\<cal-A\>>
    such that\ 

    <\equation*>
      V=U<big|cap>V<rprime|'><text|, >W=U<big|cap>W<rprime|'><text|,
      >\<psi\>=*<around*|(|\<psi\><rprime|'>|)><rsub|\|U<big|cap>V<rprime|'>>=<around*|(|\<psi\><rprime|'>|)><rsub|\|V><text|
      and >\<gamma\>=<around*|(|\<gamma\><rprime|'>|)><rsub|\|U<big|cap>W<rprime|'>>=<around*|(|\<gamma\><rprime|'>|)><rsub|\|W>
    </equation*>

    Hence <math|V<big|cap>W=U<big|cap>V<rprime|'><big|cap>W<rprime|'>\<subseteq\>V<rprime|'><big|cap>W<rprime|'>>
    or\ 

    <\equation>
      <label|eq 23.63.12>V<big|cap>W\<subseteq\>V<rprime|'><big|cap>W<rprime|'>\<subseteq\>V<rprime|'>,W<rprime|'>
    </equation>

    As <math|\<cal-A\>> is a smooth atlas on <math|M> it follows that\ 

    <\equation*>
      \<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>:\<psi\><rprime|'><around*|(|V<rprime|'><big|cap>W<rprime|'>|)>\<rightarrow\>\<gamma\><rprime|'><around*|(|V<rprime|'><big|cap>W<rprime|'>|)><text|
      is a >C<rsup|\<infty\>><text| diffeomorphism>
    </equation*>

    As <math|\<cal-A\><rsub|\|U>> is a atlas it follows that
    <math|W\<in\>\<cal-T\><rsub|\|U>> so that
    <math|V<big|cap>W\<in\><around*|(|\<cal-T\><rsub|\|U>|)><rsub|\|V>>. As
    further <math|\<psi\>:V\<rightarrow\>\<psi\><around*|(|V|)>> is a
    homeomorphism [because <math|\<cal-A\><rsub|\|U>> is a atlas on
    <math|<around*|\<langle\>|U,\<cal-T\><rsub|\|U>|\<rangle\>>>] it follows
    that

    <\equation*>
      \<psi\><around*|(|V<big|cap>W|)>\<in\><around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<psi\><around*|(|V|)>><below|\<subseteq\>|\<psi\><around*|(|V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>\<wedge\><text|[theorem:
      <reference|topology subspace topology open
      subset>]>>\<cal-T\><rsub|\<bbb-R\><rsup|n>>.
    </equation*>

    In other words\ 

    <\equation*>
      \<psi\><around*|(|V<big|cap>W|)><text| is open in
      >\<cal-T\><rsub|\<bbb-R\><rsup|n>>
    </equation*>

    Hence using [theorem: <reference|diff restriction of a diffeomorphism is
    a diffeomorphism>] it follows that\ 

    <\equation>
      <label|eq 23.61.10><around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<psi\><around*|(|V<big|cap>W|)>>:\<psi\><around*|(|V<big|cap>W|)>\<rightarrow\><around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|\<psi\><around*|(|V<big|cap>W|)>|)><text|
      is a >C<rsup|\<infty\>><text| diffeomorphism>
    </equation>

    Further\ 

    <\equation>
      <label|eq 23.62.10>\<psi\><around*|(|V<big|cap>W|)>=<around*|(|\<psi\><rprime|'>|)><rsub|\|V><around*|(|V<big|cap>W|)><below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>\<psi\><rprime|'><around*|(|V<big|cap>W|)>
    </equation>

    <\equation>
      <label|eq 23.63.10>\<gamma\><around*|(|V<big|cap>W|)>=<around*|(|\<gamma\><rprime|'>|)><rsub|\|W><around*|(|V<big|cap>W|)><below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>\<gamma\><rprime|'><around*|(|V<big|cap>W|)>
    </equation>

    Further we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<psi\><around*|(|V<big|cap>W|)>>>|<cell|<below|=|<text|[eq:
      <reference|eq 23.62.10>]>>>|<cell|<around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<psi\><rprime|'><around*|(|V<big|cap>W|)>>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function composition and
      restriction>]>>>|<cell|\<gamma\><rprime|'><rsub|\|<around*|(|\<psi\><rprime|'>|)><rsup|-1><around*|(|\<psi\><rprime|'><around*|(|V<big|cap>W|)>|)>>\<circ\><around*|(|<around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<psi\><rprime|'><around*|(|V<big|cap>W|)>>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<gamma\><rprime|'>|)><rsub|\|V<big|cap>W>\<circ\><around*|(|<around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<psi\><rprime|'><around*|(|V<big|cap>W|)>>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse function and
      bijection>]>>>|<cell|<around*|(|\<gamma\><rprime|'>|)><rsub|\|V<big|cap>W>\<circ\><around*|(|<around*|(|\<psi\><rprime|'>|)><rsub|\|V<big|cap>W>|)><rsup|-1>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>>|<cell|<around*|(|<around*|(|\<gamma\><rprime|'>|)><rsub|\|V>|)><rsub|\|V<big|cap>W>\<circ\><around*|(|<around*|(|<around*|(|\<psi\><rprime|'>|)><rsub|\|V>|)><rsub|\|V<big|cap>W>|)><rsup|-1>>>|<row|<cell|>|<cell|=>|<cell|\<gamma\><rsub|\|V<big|cap>W>\<circ\><around*|(|\<psi\><rsub|\|V<big|cap>W>|)><rsup|-1>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function composition of function and inverse
      function>]>>>|<cell|\<gamma\>\<circ\>\<psi\><rsup|-1>>>>>
    </eqnarray*>

    which proves that\ 

    <\equation>
      <label|eq 23.64.10><around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<psi\><around*|(|V<big|cap>W|)>>=\<gamma\>\<circ\>\<psi\><rsup|-1>
    </equation>

    Also

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|\<psi\><around*|(|V<big|cap>W|)>|)>>|<cell|<below|=|<text|[eq:
      <reference|eq 23.62.10>]>>>|<cell|<around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|\<psi\><rprime|'><around*|(|V<big|cap>W|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<gamma\><rprime|'><around*|(|<around*|(|\<psi\><rprime|'>|)><rsup|-1><around*|(|\<psi\><rprime|'><around*|(|V<big|cap>W|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<gamma\><rprime|'><around*|(|V<big|cap>W|)>>>|<row|<cell|>|<cell|<below|=|<text|[eq:
      <reference|eq 23.63.10>]>>>|<cell|\<gamma\><around*|(|V<big|cap>W|)>>>>>
    </eqnarray*>

    proving that\ 

    <\equation>
      <label|eq 23.65\<point\>10><around*|(|\<gamma\><rprime|'>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|\<psi\><around*|(|V<big|cap>W|)>|)>=\<gamma\><around*|(|V<big|cap>W|)>
    </equation>

    Substituting [eqs: <reference|eq 23.64.10>, <reference|eq
    23.65\<point\>10>] in [eq: <reference|eq 23.61.10>] it follows that\ 

    <\equation*>
      \<gamma\>\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V<big|cap>W|)>\<rightarrow\>\<gamma\><around*|(|V<big|cap>W|)><text|
      is diffeomorphisms of class >C<rsup|\<infty\>>
    </equation*>

    so that\ 

    <\equation*>
      <around*|(|V,\<psi\>|)><text| is compatible with
      ><around*|(|W,\<gamma\>|)>
    </equation*>

    As this is true for every <math|<around*|(|V,\<psi\>|)>,<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|\|U>>
    it follows that\ 

    <\equation*>
      \<cal-A\><rsub|\|U><text| is a smooth atlas on
      ><text|<math|<around*|\<langle\>|U,\<cal-T\><rsub|\|U>|)>>>
    </equation*>

    Using [theorem: <reference|manifold existence of a maximal atlas>] it
    follows that <math|<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>>
    is a maximal atlas so that\ 

    <\equation*>
      \<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>><text|
      is a \ n-dimensional differentiable manifold>
    </equation*>

    \;

    Next we prove that <math|<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>\<subseteq\>\<cal-A\>>.\ 

    \;

    Fix <math|<around*|(|W,\<gamma\>|)>\<in\><around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>>
    then <math|>for every <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> we
    have that <math|<around*|(|U<big|cap>V,\<psi\><rsub|\|U<big|cap>V>|)>\<in\>\<cal-A\><rsub|\|U>>
    so that <math|<around*|(|W,\<gamma\>|)>> and
    \ <math|<around*|(|U<big|cap>V,\<psi\><rsub|\|U<big|cap>V>|)>> are
    compatible. Hence we have that\ 

    <\equation>
      <label|eq 23.78.29><around*|(|\<psi\><rsub|\|U<big|cap>V>|)>\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W<big|cap><around*|(|U<big|cap>V|)>|)>\<rightarrow\>\<psi\><rsub|\|U<big|cap>V><around*|(|W<big|cap><around*|(|U<big|cap>V|)>|)><text|
      is a >C<rsup|\<infty\>><text| diffeomorphism>
    </equation>

    As <math|W\<subseteq\>U> we have that\ 

    <\equation>
      <label|eq 23.79.29>W<big|cap><around*|(|V<big|cap>U|)>=W<big|cap>V
    </equation>

    Further <math|\<psi\><rsub|\|U<big|cap>V><around*|(|W<big|cap><around*|(|U<big|cap>V|)>|)>=\<psi\><rsub|\|U<big|cap>V><around*|(|W<big|cap>V|)><below|=|W<big|cap>V\<subseteq\>U<big|cap>V\<wedge\><text|[theorem:
    <reference|function restricted function
    properties>]>>\<psi\><around*|(|W<big|cap>V|)>> or\ 

    <\equation>
      <label|eq 23.80.29>\<psi\><rsub|\|U<big|cap>V><around*|(|W<big|cap><around*|(|U<big|cap>V|)>|)>=\<psi\><around*|(|W<big|cap>V|)>
    </equation>

    Also <math|\<forall\>x\<in\>\<gamma\><around*|(|W<big|cap><around*|(|U<big|cap>V|)>|)>\<Rightarrow\>\<gamma\><rsup|-1><around*|(|x|)>\<in\>W<big|cap><around*|(|U<big|cap>V|)>\<subseteq\>U<big|cap>V>
    we have that

    <\equation*>
      <around*|(|\<psi\><rsub|\|U<big|cap>V>\<circ\>\<gamma\><rsup|-1>|)><around*|(|x|)>=\<psi\><rsub|\|U<big|cap>V><around*|(|\<gamma\><rsup|-1><around*|(|x|)>|)>=\<psi\><around*|(|\<gamma\><rsup|-1><around*|(|x|)>|)>=<around*|(|\<psi\>\<circ\>\<gamma\><rsup|-1>|)><around*|(|x|)>
    </equation*>

    proving that\ 

    <\equation>
      <label|eq 23.81.29>\<psi\><rsub|\|U<big|cap>V>\<circ\>\<gamma\><rsup|-1>=\<psi\>\<circ\>\<gamma\><rsup|-1>
    </equation>

    Substituting [eqs: <reference|eq 23.79.29>, <reference|eq 23.80.29>,
    <reference|eq 23.81.29>] in [eq: <reference|eq 23.78.29>] results in\ 

    <\equation*>
      \<psi\>\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|W<big|cap>V|)><text|
      is >C<rsup|\<infty\>><text| diffeomorphism>
    </equation*>

    proving that\ 

    <\equation*>
      <around*|(|W,\<gamma\>|)><text| and ><around*|(|V,\<psi\>|)><text| are
      compatible>
    </equation*>

    As this is true for every <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
    it follows from the maximality of <math|\<cal-A\>> that
    <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\>>. Hence we have proved
    that\ 

    <\equation*>
      <around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>\<subseteq\>\<cal-A\>
    </equation*>
  </proof>

  <\example>
    <label|manifold sphere is a differentiable manifold>Let
    <math|n\<in\>\<bbb-N\>> then for the topological manifold [see example:
    <reference|manifold sphere is a topological manifold>]
    <math|<around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|S<rsup|n>>|\<rangle\>>>
    where\ 

    <\equation*>
      S<rsup|n>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|<sqrt|<big|sum><rsub|i=1><rsup|n+1>x<rsup|2><rsub|i>>=<around*|\<\|\|\>|x|\<\|\|\>><rsub|e>=1|}><text|
      is the unit sphere>
    </equation*>

    we have that\ 

    <\equation*>
      <around*|{|<around*|(|U<rsub|i>,\<beta\><rsub|i>|)><rsub|>\|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>|}><text|
      is a smooth atlas on ><around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|S<rsub|n>>|\<rangle\>>
    </equation*>

    making

    <\equation*>
      \<cal-M\><rsup|n><around*|\<langle\>|S<rsup|n>,<around*|\<langle\>|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|S<rsup|n>>|\<rangle\>>|\<rangle\>><text|
      a >n<text|-dimensional differentiable manifold>
    </equation*>

    where\ 

    <\equation*>
      U<rsub|i>=<choice|<tformat|<table|<row|<cell|S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}><rsup|>>>|<row|<cell|S<rsup|n><big|cap>V<rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if >i\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>>>>>><below|\<in\>|<text|[eq:
      <reference|eq 23.4.1>]>><around*|(|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|n+1>>|)><rsub|\|S<rsub|n>>
    </equation*>

    and

    <\equation*>
      \<beta\><rsub|i>=<choice|<tformat|<table|<row|<cell|\<psi\><rsup|+><rsub|i><text|
      if >i\<in\><around*|{|1,\<ldots\>,n+1|}>>>|<row|<cell|\<psi\><rsup|-><rsub|i-<around*|(|n+1|)>><text|
      if ><around*|{|i\<in\>n+2,\<ldots\>,2\<cdot\>n+1|}>>>>>>
    </equation*>

    and \ <math|\<forall\>i\<in\><around*|{|1,\<ldots\>,n+1|}>>\ 

    <\equation*>
      V<rsub|i><rsup|+>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|0\<less\>x<rsub|i>|}><text|
      and >V<rsup|-><rsub|i>=<around*|{|x\<in\>\<bbb-R\><rsup|n+1>\|x<rsub|i>\<less\>0|}>
    </equation*>

    <\equation*>
      \<psi\><rsup|+><rsub|i>:S<rsup|n><big|cap>V<rsup|+><rsub|i>\<rightarrow\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}><text|
      where ><around*|(|\<psi\><rsup|+><rsub|i><around*|(|x|)>|)><rsub|j><below|=|def><choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1><text|
      if >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>
    </equation*>

    <\equation*>
      \<psi\><rsup|-><rsub|i>:S<rsup|n><big|cap>V<rsup|-><rsub|i>\<rightarrow\><around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}><text|
      where ><around*|(|\<psi\><rsup|-><rsub|i><around*|(|x|)>|)><rsub|j><below|=|def><choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|x<rsub|j+1><text|
      if >j\<in\><around*|{|i,\<ldots\>,n|}>>>>>>
    </equation*>

    with inverses defined by\ 

    <\equation*>
      <around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>\<rightarrow\>S<rsup|n><big|cap>V<rsup|+><rsub|i><text|
      \ ><around*|(|<around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1><around*|(|x|)>|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation*>

    <\equation*>
      <around*|(|\<psi\><rsup|-><rsub|i>|)><rsup|-1>:<around*|{|x\<in\>\<bbb-R\><rsup|n>\|<big|sum><rsub|j\<in\><around*|{|1,\<ldots\>,n|}>>x<rsub|j><rsup|2>\<less\>1|}>\<rightarrow\>S<rsup|n><big|cap>V<rsup|-><rsub|i><text|
      ><around*|(|<around*|(|\<psi\><rsup|+><rsub|i>|)><rsup|-1><around*|(|x|)>|)><rsub|j>=<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
      if >j\<in\><around*|{|1,\<ldots\>,i-1|}>>>|<row|<cell|-<sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
      if >j=i>>|<row|<cell|x<rsub|j-1><text| if
      >j\<in\><around*|{|i+1,\<ldots\>,n+1|}>>>>>>
    </equation*>
  </example>

  <\proof>
    Let <math|k,l\<in\><around*|{|1,\<ldots\>,n+1|}>>. For simplicity we will
    just the notation <math|\<psi\><rsup|\<pm\>><rsub|k>> and
    <math|\<psi\><rsub|l><rsup|\<pm\>>> to represent the combinations
    <math|\<psi\><rsup|+><rsub|k>,\<psi\><rsup|+><rsub|l>> /
    <math|\<psi\><rsup|-><rsub|k>,\<psi\><rsub|l><rsup|+>> /
    <math|\<psi\><rsup|+><rsub|k>,\<psi\><rsup|-><rsub|l>> /
    <math|\<psi\><rsub|k><rsup|->,\<psi\><rsup|-><rsub|l>>\ 

    <\description>
      <item*|<math|j\<in\><around*|{|1,\<ldots\>,l-1|}>>>Then we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|\<psi\><rsup|\<pm\>><rsub|l><around*|(|<around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1><around*|(|x|)>|)>|)><rsub|j>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j><text|
        if >j\<in\><around*|{|1,\<ldots\>,l-1|}>>>|<row|<cell|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)><rsub|j+1><text|
        if >j\<in\><around*|{|l,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j>>>>>
      </eqnarray*>

      For <math|j> we have to consider the following cases

      <\description>
        <item*|<math|j\<in\><around*|{|1,\<ldots\>,k-1|}>>>The we have\ 

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
          if >j\<in\><around*|{|1,\<ldots\>,k-1|}>>>|<row|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
          if >j=k>>|<row|<cell|x<rsub|j-1><text| if
          >j\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|x<rsub|j>>>|<row|<cell|>|<cell|=>|<cell|\<pi\><rsub|j><around*|(|x|)>>>>>
        </eqnarray*>

        which proves that <math|><math|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>=\<pi\><rsub|j>>
        so that by [example: <reference|diff projection functon is infinite
        times differentiable>]\ 

        <\equation*>
          \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)><text|
          is of class >C<rsup|\<infty\>>
        </equation*>

        <item*|<math|j=k>>The we have\ 

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
          if >j\<in\><around*|{|1,\<ldots\>,k-1|}>>>|<row|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
          if >j=k>>|<row|<cell|x<rsub|j-1><text| if
          >j\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|l>>>>|<row|<cell|>|<cell|=>|<cell|\<pm\><around*|(|<sqrt|C<rsub|1>-<big|sum><rsub|k=1><rsup|n><around*|(|\<cdot\>|)><rsup|2><rsub|k>>|)><around*|(|x|)>>>>>
        </eqnarray*>

        which proves that <math|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>=\<pm\><around*|(|<sqrt|C<rsub|1>-<big|sum><rsub|k=1><rsup|n><around*|(|\<cdot\>|)><rsup|2><rsub|k>>|)>>
        so that by [lemma: <reference|lemma 23.13.8>]\ 

        <\equation*>
          \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)><text|
          is of class >C<rsup|\<infty\>>
        </equation*>

        <item*|<math|j\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>The we have\ 

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j><text|
          if >j\<in\><around*|{|1,\<ldots\>,k-1|}>>>|<row|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
          if >j=k>>|<row|<cell|x<rsub|j-1><text| if
          >j\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|x<rsub|j-1>>>|<row|<cell|>|<cell|=>|<cell|\<pi\><rsub|j-1><around*|(|x|)>>>>>
        </eqnarray*>

        which proves that <math|><math|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>=\<pi\><rsub|j-1>>
        so that by [example: <reference|diff projection functon is infinite
        times differentiable>]\ 

        <\equation*>
          \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)><text|
          is of class >C<rsup|\<infty\>>
        </equation*>
      </description>

      <item*|<math|j\<in\><around*|{|l,\<ldots\>,n|}>>>Then we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|\<psi\><rsup|\<pm\>><rsub|l><around*|(|<around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1><around*|(|x|)>|)>|)><rsub|j>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j><text|
        if >j\<in\><around*|{|1,\<ldots\>,l-1|}>>>|<row|<cell|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)><rsub|j+1><text|
        if >j\<in\><around*|{|l,\<ldots\>,n|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j+1>>>>>
      </eqnarray*>

      For <math|j> we have to consider the following cases

      <\description>
        <item*|<math|j+1\<in\><around*|{|1,\<ldots\>,k-1|}>>>The we have\ 

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j+1>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j+1><text|
          if >j+1\<in\><around*|{|1,\<ldots\>,k-1|}>>>|<row|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
          if >j+1=k>>|<row|<cell|x<rsub|J><text| if
          >j+1\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|x<rsub|j+1>>>|<row|<cell|>|<cell|=>|<cell|\<pi\><rsub|j+1><around*|(|x|)>>>>>
        </eqnarray*>

        which proves that <math|><math|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>=\<pi\><rsub|j+1>>
        so that by [example: <reference|diff projection functon is infinite
        times differentiable>]\ 

        <\equation*>
          \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)><text|
          is of class >C<rsup|\<infty\>>
        </equation*>

        <item*|<math|j+1=k>>The we have\ 

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j+1>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j+1><text|
          if >j+1\<in\><around*|{|1,\<ldots\>,k-1|}>>>|<row|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
          if >j+1=k>>|<row|<cell|x<rsub|j><text| if
          >j+1\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|l>>>>|<row|<cell|>|<cell|=>|<cell|\<pm\><around*|(|<sqrt|C<rsub|1>-<big|sum><rsub|k=1><rsup|n><around*|(|\<cdot\>|)><rsup|2><rsub|k>>|)><around*|(|x|)>>>>>
        </eqnarray*>

        which proves that <math|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>=\<pm\><around*|(|<sqrt|C<rsub|1>-<big|sum><rsub|k=1><rsup|n><around*|(|\<cdot\>|)><rsup|2><rsub|k>>|)>>
        so that by [lemma: <reference|lemma 23.13.8>]\ 

        <\equation*>
          \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)><text|
          is of class >C<rsup|\<infty\>>
        </equation*>

        <item*|<math|j\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>The we have\ 

        <\eqnarray*>
          <tformat|<table|<row|<cell|<around*|(|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|\<psi\><rsup|\<pm\><rsub|k>>|)><rsup|-1><around*|(|x|)>|)><rsub|j+1>>>|<row|<cell|>|<cell|=>|<cell|<choice|<tformat|<table|<row|<cell|x<rsub|j+1><text|
          if >j+1\<in\><around*|{|1,\<ldots\>,k-1|}>>>|<row|<cell|\<pm\><sqrt|1-<big|sum><rsub|k=1><rsup|n>x<rsup|2><rsub|k>><text|
          if >j+1=k>>|<row|<cell|x<rsub|j><text| if
          >j+1\<in\><around*|{|k+1,\<ldots\>,n+1|}>>>>>>>>|<row|<cell|>|<cell|=>|<cell|x<rsub|J>>>|<row|<cell|>|<cell|=>|<cell|\<pi\><rsub|j><around*|(|x|)>>>>>
        </eqnarray*>

        which proves that <math|><math|\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)>=\<pi\><rsub|j>>
        so that by [example: <reference|diff projection functon is infinite
        times differentiable>]\ 

        <\equation*>
          \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|l>\<circ\><around*|(|\<psi\><rsup|\<pm\>><rsub|k>|)><rsup|-1>|)><text|
          is of class >C<rsup|\<infty\>>
        </equation*>
      </description>
    </description>

    From the above we conclude that <math|\<forall\>k,l\<in\><around*|{|1,\<ldots\>,n+1|}>>
    and <math|\<forall\>j\<in\><around*|{|1,\<ldots\>,n|}>> that\ 

    <\equation*>
      \<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|+><rsub|l>\<circ\>\<psi\><rsup|+><rsub|k>|)>,\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|-><rsub|l>\<circ\>\<psi\><rsup|+><rsub|k>|)>,\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|+><rsub|l>\<circ\>\<psi\><rsup|-><rsub|k>|)>,\<pi\><rsub|j>\<circ\><around*|(|\<psi\><rsup|-><rsub|l>\<circ\>\<psi\><rsup|-><rsub|k>|)><text|
      are of class >C<rsup|\<infty\>>
    </equation*>

    Using then [theorem: <reference|diff higher order differentiation
    classes>] it follows that\ 

    <\equation>
      <label|eq 23.76.17>\<forall\>k.l\<in\><around*|{|1,\<ldots\>,n+1|}><text|
      >\<psi\><rsup|+><rsub|l>\<circ\><around*|(|\<psi\><rsup|+><rsub|k>|)><rsup|-1>,\<psi\><rsup|-><rsub|l>\<circ\><around*|(|\<psi\><rsup|+><rsub|k>|)><rsup|-1>,\<psi\><rsup|+><rsub|l>\<circ\><around*|(|\<psi\><rsup|-><rsub|k>|)><rsup|-1>,\<psi\><rsup|-><rsub|l>\<circ\><around*|(|\<psi\><rsup|-><rsub|k>|)><rsup|-1><text|
      are of class >C<rsup|\<infty\>>
    </equation>

    Let <math|k,l\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>> then we have
    either\ 

    <\description>
      <item*|<math|k,l\<in\><around*|{|1,\<ldots\>,n+1|}>>>Then
      <math|\<beta\><rsub|k>\<circ\><around*|(|\<beta\><rsub|l>|)><rsup|-1>=\<psi\><rsup|+><rsub|k>\<circ\><around*|(|\<psi\><rsup|+><rsub|l>|)><rsup|-1>>
      is of class <math|C<rsup|\<infty\>>>.

      <item*|<math|k\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>\<wedge\>l\<in\><around*|{|1,\<ldots\>,n+1|}>>>Then
      <math|\<beta\><rsub|k>\<circ\><around*|(|\<beta\><rsub|l>|)><rsup|-1>=\<psi\><rsup|-><rsub|k-<around*|(|n+1|)>>\<circ\><around*|(|\<psi\><rsup|+><rsub|l>|)><rsup|-1>>
      is of class <math|C<rsup|\<infty\>>>.

      <item*|<math|k\<in\><around*|{|1,\<ldots\>,n+1|}>\<wedge\>l\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>>><math|\<beta\><rsub|k>\<circ\><around*|(|\<beta\><rsub|l>|)><rsup|-1>=\<psi\><rsup|+><rsub|k>\<circ\><around*|(|\<psi\><rsup|-><rsub|l-<around*|(|n+1|)>>|)><rsup|-1>>
      is of class <math|C<rsup|\<infty\>>>.

      <item*|<math|k\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>\<wedge\>l\<in\><around*|{|n+2,\<ldots\>,2\<cdot\>n+2|}>>><math|\<beta\><rsub|k>\<circ\><around*|(|\<beta\><rsub|l>|)><rsup|-1>=\<psi\><rsup|-><rsub|k-<around*|(|n+1|)>>\<circ\><around*|(|\<psi\><rsup|-><rsub|l-<around*|(|n+1|)>>|)><rsup|-1>>
      is of class <math|C<rsup|\<infty\>>>.
    </description>

    Hence we have that <math|\<forall\><around*|(|U,\<varphi\>|)>,<around*|(|V,\<psi\>|)>\<in\><around*|{|<around*|(|U<rsub|i>,\<beta\><rsub|i>|)><rsub|>\|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>|}>>
    that <math|\<varphi\>\<circ\>\<psi\><rsup|-1>> is of class
    <math|C<rsup|\<infty\>>>, so by [theorem: <reference|manifold smooth
    atlas (1)>] it follows that\ 

    <\equation*>
      <around*|{|<around*|(|U<rsub|i>,\<beta\><rsub|i>|)><rsub|>\|i\<in\><around*|{|1,\<ldots\>,2\<cdot\>n+2|}>|}><text|
      is a smooth atlas on ><around*|\<langle\>|S<rsup|n>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|S<rsub|n>>|\<rangle\>>
    </equation*>
  </proof>

  <\example>
    <label|manifold a finite dimensional vector space is a differentiable
    manifold>Let <math|<around*|\<langle\>|V,+,\<cdot\>|\<rangle\>>> be a
    finite dimensional vector space with <math|dim<around*|(|V|)>=n\<in\>\<bbb-N\>>.
    Let <math|<rigid|E=<around*|{|e<rsub|1>,\<ldots\>,e<rsub|n>|}>>> be a
    basis on <math|V> then by [example: <reference|inner euclidean norm on
    finite dimensional spaces (real)>]\ 

    <\equation*>
      <around*|\<\|\|\>||\<\|\|\>><rsub|e>:V\<rightarrow\>\<bbb-R\><text|
      defined by ><around*|\<\|\|\>|x|\<\|\|\>><rsub|e>=<sqrt|<big|sum><rsub|i=1><rsup|n>x<rsup|2><rsub|i>><text|
      where >x=<big|sum><rsub|i=1><rsup|n>x<rsub|i>\<cdot\>e<rsub|i>
    </equation*>

    is a norm on <math|V>. Define

    <\equation*>
      \<varphi\>:\<bbb-R\><rsup|n>\<rightarrow\>V<text| where
      >\<varphi\><around*|(|x|)>=<big|sum><rsub|i=1><rsup|n>x<rsub|i>\<cdot\>e<rsub|i><text|>
    </equation*>

    then <math|<around*|{|<around*|(|V,\<varphi\><rsup|-1>|)>|}>> is a smooth
    atlas on <math|<around*|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|\<rangle\>>>
    making <math|\<cal-M\><around*|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>,<around*|\<langle\>|<around*|{|<around*|(|V,\<varphi\><rsup|-1>|)>|}>|\<rangle\>>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold.

    <\note>
      Using [corollary: <reference|normed norm on finite dimensional spaces
      are equivalent>] all norms on <math|V> are equivalent, hence if
      <math|<around*|\<\|\|\>||\<\|\|\>>> is a norm on <math|V> then
      <math|\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>=\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>>.
    </note>
  </example>

  <\proof>
    First we have by [theorem: <reference|separation metric spaces are
    Hausdorff>] that\ 

    <\equation*>
      <around*|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|\<rangle\>><text|
      is Hausdorff>
    </equation*>

    Second using [theorem: <reference|continuity homeomorphism between K^n
    and finite dimensional space>]\ 

    <\equation*>
      \<varphi\>:\<bbb-R\><rsup|n>\<rightarrow\>V<text| is a homeomorphism>
    </equation*>

    so that by [example: <reference|separation R^n is second countable>] and
    [theorem: <reference|continuity homeomorphisms preserves topological
    properties>]\ 

    <\equation*>
      <around|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|\<rangle\>><text|
      is second countable>
    </equation*>

    As <math|\<varphi\>> is a homeomorphism it follows that\ 

    <\equation*>
      \<varphi\><rsup|-1>:V\<rightarrow\>\<bbb-R\><rsup|n><text| is a
      homeomorphism>
    </equation*>

    from which it follows that <math|<around*|(|V,\<varphi\><rsup|-1>|)>> is
    a chart on <math|<around*|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|\<rangle\>>>
    so that, as <math|V=<big|cup><rsub|<around*|(|U,\<psi\>|)>\<in\><around*|{|<around*|(|V,\<varphi\><rsup|-1>|)>|}>>U>,

    <\equation*>
      <around*|{|<around*|(|V,\<varphi\><rsup|-1>|)>|}><text| is a atlas on
      ><around*|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>><rsub|e>>|\<rangle\>>
    </equation*>

    Finally using [example: <reference|manifold singleton chart>] it follows
    that\ 

    <\equation*>
      <around*|{|<around*|(|V,\<varphi\><rsup|-1>|)>|}><text| is a
      >C<rsup|\<infty\>><text| atlas on ><around*|\<langle\>|V,\<cal-T\><rsub|<around*|\<\|\|\>||\<\|\|\>>>|\<rangle\>>
    </equation*>
  </proof>

  <subsection|Smooth functions>

  We are now ready to define the concept of smooth functions.

  <\definition>
    <label|manifold smooth function using a atlas>Let
    <math|m\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|m>-dimensional topological manifold and <math|\<cal-A\>> a smooth
    atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> then\ 

    <\equation*>
      f:M\<rightarrow\>\<bbb-R\>
    </equation*>

    is a <with|font-series|bold|smooth function using <math|\<cal-A\>>> iff\ 

    <\equation*>
      \<forall\>p\<in\>M<text| >\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><text|
      with >p\<in\>U<text| such that >f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    <\note>
      Here we see the reason why for a chart
      <math|<around*|(|U,\<varphi\>|)>> we require that
      <math|\<varphi\><around*|(|U|)>> is a open set in
      <math|\<bbb-R\><rsup|m>> as this is a required by the definition of
      functions of class <math|C<rsup|\<infty\>>>.
    </note>
  </definition>

  The benefit of using smooth atlasses is that smootness of a function is
  independent of the choice of coordinate chart. First we need a little
  lemma.

  <\lemma>
    <label|lemma 23.65>Let <math|m\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a <math|m>-dimensional
    topological manifld, <math|\<cal-A\>> a smooth atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|f:M\<rightarrow\>\<bbb-R\>> a smooth function using
    <math|\<cal-A\>> then for every coordinate chart
    <math|<around*|(|U,\<varphi\>|)>> on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    that is compatible with <math|\<cal-A\>> we have that\ 

    <\equation*>
      f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation*>
  </lemma>

  <\proof>
    Let <math|<around*|(|U,\<varphi\>|)>> be a coordinate chart that is
    compatible with <math|\<cal-A\>> and consider the function

    <\equation*>
      f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\>
    </equation*>

    Let <math|x\<in\>\<varphi\><around*|(|U|)>> then as
    <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
    homeomorphism hence bijective there exist a <math|p\<in\>M> such that
    <math|x=\<varphi\><around*|(|p|)>>. As <math|f> is smooth using
    <math|\<cal-A\>> there exist a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
    with <math|p\<in\>V> such that\ 

    <\equation>
      <label|eq 23.91.1>f\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    As <math|p\<in\>U> and <math|p\<in\>V> it follows that
    <math|p\<in\>U<big|cap>V> so that\ 

    <\equation>
      <label|eq 23.92>x=\<varphi\><around*|(|p|)>\<in\>\<varphi\><around*|(|U<big|cap>V|)>
    </equation>

    Using \ [theorem: <reference|diff higher order class condition>] we hsve
    that\ 

    <\equation>
      <label|eq 23.93>\<varphi\><around*|(|U<big|cap>V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|m>><text|
      and >\<psi\><around*|(|U<big|cap>V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|m>>
    </equation>

    \ 

    As <math|<around*|(|U,\<varphi\>|)>> is compatible with <math|\<cal-A\>>
    and <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>>
    <math|<around*|(|U,\<varphi\>|)>> is compatible with
    <math|<around*|(|V,\<psi\>|)>> so that\ 

    <\equation*>
      \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<psi\><around*|(|U<big|cap>V|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    hence we have that\ 

    <\equation*>
      \<psi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    and\ 

    <\equation*>
      <around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>V|)>|)>=\<psi\><around*|(|\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|U<big|cap>V|)>|)>|)>=\<psi\><around*|(|U<big|cap>V|)>\<subseteq\>\<psi\><around*|(|V|)>
    </equation*>

    Using the chain rule [see \ theorem: <reference|diff chain rule higher
    order class>] on the above and [eq: <reference|eq 23.91.1>] proves that\ 

    <\equation>
      <label|eq 23.94><around*|(|f\<circ\>\<psi\><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>><rsup|>
    </equation>

    Let <math|y\<in\>\<varphi\><around*|(|U<big|cap>V|)>> then we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|f\<circ\>\<psi\><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|y|)>>|<cell|=>|<cell|f<around*|(|\<varphi\><rsup|-1><around*|(|\<psi\><around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|f<around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|y|)>>>|<row|<cell|>|<cell|<below|=|y\<in\>\<varphi\><around*|(|U<big|cap>V|)>>>|<cell|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>><around*|(|y|)>>>>>
    </eqnarray*>

    which proves that\ 

    <\equation*>
      <around*|(|f\<circ\>\<psi\><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>\<varphi\><rsup|-1>|)>=<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>
    </equation*>

    Substituting this in [eq: <reference|eq 23.94>] proves that\ 

    <\equation>
      <label|eq 23.95><around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    To summarize [eqs: <reference|eq 23.92>, <reference|eq 23.93> and
    <reference|eq 23.95>] we have for arbitrary
    <math|x\<in\>\<varphi\><around*|(|U|)>> a
    <math|\<varphi\><around*|(|U<big|cap>V|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|m>>>
    with <math|x\<in\>\<varphi\><around*|(|U<big|cap>V|)>\<in\>\<varphi\><around*|(|U|)>>
    such that <math|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>V|)>>:\<varphi\><around*|(|U<big|cap>V|)>\<rightarrow\>\<bbb-R\>>
    is of class <math|C<rsup|\<infty\>>>. Hence we can use [theorem:
    <reference|diff higher order class condition>] to prove that\ 

    <\equation*>
      f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation*>
  </proof>

  <\theorem>
    <label|manifold smooth function using a atlas (1)>Let
    <math|m\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|m>-dimensional topological manifld, <math|\<cal-A\>> a smooth
    atlas on <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> and
    <math|f:M\<rightarrow\>\<bbb-R\>>\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|f<text| is a smooth function> using
      \<cal-A\>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><text|
      we have that >f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|\<Rightarrow\>>>If <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>
      then, as <math|\<cal-A\>> is a smooth atlas, we have using
      [definitions: <reference|manifold smooth atlas> and <reference|manifold
      chart that is compatible with a atlas>]
      <math|<around*|(|U,\<varphi\>|)>> is compatible with <math|\<cal-A\>>.
      As <math|f> is smooth using <math|\<cal-A\>> it follows from [lemma:
      <reference|lemma 23.65>] it follows that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      <item*|<math|\<Leftarrow\>>>Let <math|p\<in\>M> then as
      <math|M=<big|cup><rsub|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>U> it
      follow that there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>
      such that <math|p\<in\>M>. By the hypotheses we have that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of of class >C<rsup|\<infty\>>
      </equation*>

      so that by [definition: <reference|manifold smooth function using a
      atlas>]\ 

      <\equation*>
        f:M\<rightarrow\>\<bbb-R\><text| is a smooth function>
      </equation*>
    </description>
  </proof>

  We are now ready to define smooth functions on s manifold.

  <\definition>
    <label|manifold smooth function>Let <math|m\<in\>\<bbb-N\>> and
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold then
    <math|f:M\<rightarrow\>\<bbb-R\>> is a <with|font-series|bold|smooth
    function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    >iff <math|f> is a <with|font-series|bold|smooth function using
    <math|\<cal-A\>>>.

    <\note>
      Using [definition: <reference|manifold smooth function using a atlas>]
      and [theorem: <reference|manifold smooth function using a atlas (1)>]
      we have following equivalences:

      <\eqnarray*>
        <tformat|<table|<row|<cell|>|<cell|f<text| is a smooth function on
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|\<forall\>p\<in\>M<text|
        >\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><text| with
        >p\<in\>M<text| such that >f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><text|
        we have >f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>>|<cell|>>>>
      </eqnarray*>
    </note>
  </definition>

  For most differemtiable manifolds we start with a smooth atlas and
  construct a maximal atlas from it to be used in the definition \ The
  following shows that it's enough to check smootness using the original
  atlas to prove smootness.

  <\theorem>
    <label|manifold smooth function using a maximal atlas>Let
    <math|m\<in\>\<bbb-N\>>, <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a <math|m>-dimensional atlas, <math|\<cal-A\>> a smooth atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|\<cal-A\>|\<rangle\>>|\<rangle\>>>
    and <math|f:M\<rightarrow\>\<bbb-R\>> a function then we have

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|f<text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|\<cal-A\>|\<rangle\>>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|f<text|
      is a smooth function using >\<cal-A\>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|f> is a smooth function on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|\<cal-A\>|\<rangle\>>|\<rangle\>>>
      we have by [definition: <reference|manifold smooth function>] we have
      that\ 

      <\equation*>
        \<forall\><around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>><text|
        that >f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Given that <math|\<cal-A\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      [see theorem: <reference|manifold existence of a maximal atlas>] it
      follows that\ 

      <\equation*>
        \<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><text| that
        >f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      so that by [theorem: <reference|manifold smooth function using a atlas
      (1)>]\ 

      <\equation*>
        f:M\<rightarrow\>\<bbb-R\><text| is a smooth function using
        >\<cal-A\>
      </equation*>

      <item*|<math|\<Leftarrow\>>>Let <math|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      then, as <math|\<cal-A\>\<subseteq\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      and <math|<around*|\<langle\>|\<cal-A\>|\<rangle\>>> is a smooth atlas,
      we have <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> that
      <math|<around*|(|U,\<varphi\>|)>> is compatibke with
      <math|<around*|(|V,\<psi\>|)>> so that
      <math|<around*|(|U,\<varphi\>|)>> is compatible with <math|\<cal-A\>>.
      As <math|f> is smooth using <math|\<cal-A\>> we have by [lemma:
      <reference|lemma 23.65>] that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As the above is true for every <math|<around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\>|\<rangle\>>>
      we have by [theorem: <reference|manifold smooth function using a atlas
      (1)>] that\ 

      <\equation*>
        f:M\<rightarrow\>\<bbb-R\><text| is smooth using
        ><around*|\<langle\>|\<cal-A\>|\<rangle\>>
      </equation*>

      Hence we have using [definition: <reference|manifold smooth function>]
      that\ 

      <\equation*>
        f:M\<rightarrow\>\<bbb-R\><text| is a smooth function on
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,<around*|\<langle\>|\<cal-A\>|\<rangle\>>|\<rangle\>>
      </equation*>
    </description>
  </proof>

  We show now that smootness is a local property.

  <\theorem>
    <label|manifold smootness is local>Let <math|m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold and
    <rigid|<math|f:M\<rightarrow\>\<bbb-R\>>> a function such that
    <math|\<forall\>p\<in\>M> there exist a <math|U> with <math|p\<in\>U>
    such that <math|>

    <\equation*>
      f<rsub|\|U>:U\<rightarrow\>\<bbb-R\><text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>><text|
      [see example: <reference|manifold open subset of a differentiable
      manifold>]>
    </equation*>

    then\ 

    <\equation*>
      f:M\<rightarrow\>\<bbb-R\><text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
    </equation*>
  </theorem>

  <\proof>
    Let <math|p\<in\>M> then by the hypothesis there exist a
    <math|U\<in\>\<cal-T\>> with <math|p\<in\>U> such that
    <math|f<rsub|\|U>:U\<rightarrow\>\<bbb-R\>> is a smooth function on
    <math|\<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>>>.
    Hence there exist a <math|<around*|(|W,\<gamma\>|)>\<in\><around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>>
    with <math|p\<in\>W> such that\ 

    <\equation>
      <label|eq 23.96>f<rsub|\|U>\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    As <math|<around*|(|W,\<gamma\>|)>\<in\><around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>>
    a atlas on <math|U> we have

    <\equation*>
      W\<subseteq\>U
    </equation*>

    Let <math|x\<in\>\<gamma\><around*|(|W|)>> then we have that
    <math|\<gamma\><rsup|-1><around*|(|x|)>\<in\><around*|(|\<gamma\><rsup|-1>|)><around*|(|\<gamma\><around*|(|W|)>|)><below|=|<text|[theorem:
    <reference|function inverse image preimage>]>>W\<subseteq\>U> so that

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|f<rsub|U>\<circ\>\<gamma\><rsup|-1>|)><around*|(|x|)>>|<cell|=>|<cell|f<rsub|\|U><around*|(|\<gamma\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|<below|=|\<gamma\><rsup|-1><around*|(|x|)>\<in\>U>>|<cell|f<around*|(|\<gamma\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f\<circ\>\<gamma\><rsup|-1>|)><around*|(|x|)>>>>>
    </eqnarray*>

    which proves that\ 

    <\equation*>
      f<rsub|\|U>\<circ\>\<gamma\><rsup|-1>=f\<circ\>\<gamma\><rsup|-1>
    </equation*>

    Substituting the above in [eq: <reference|eq 23.96>] proves that\ 

    <\equation*>
      f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Further by [example: <reference|manifold open subset of a differentiable
    manifold>] we have that <math|<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>\<subseteq\>\<cal-A\>>
    so that we have\ 

    <\equation*>
      p\<in\>W\<in\>\<cal-A\>
    </equation*>

    As this is true for every <math|p\<in\>M> it follows that from
    [definition: <reference|manifold smooth function>] that\ 

    <\equation*>
      f:M\<rightarrow\>\<bbb-R\><text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
    </equation*>
  </proof>

  <\theorem>
    <label|manifold smootness is local (1)>Let <math|m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>\<bbb-R\>> a smooth function on
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    then <math|\<forall\>U\<in\>\<cal-T\>> we have that
    <math|f<rsub|\|U>:U\<rightarrow\>\<bbb-R\>> is a smooth function on
    <math|\<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>>>
  </theorem>

  <\proof>
    Fix <math|U\<in\>\<cal-T\>> and let <math|p\<in\>U>. As <math|f> is a
    smooth function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    and <math|U\<subseteq\>M\<Rightarrow\>p\<in\>U> there exist a
    <math|<around*|(|W,\<varphi\>|)>\<in\>\<cal-A\>> with <math|p\<in\>W>
    such that\ 

    <\equation*>
      f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    By [lemma: <reference|lemma 23.5.10>]
    <math|\<varphi\><around*|(|U<big|cap>W|)>> is open in
    <math|\<bbb-R\><rsup|m>>, hence it follows from [theorem: <reference|diff
    class C^n sub-sets>] that\ 

    <\equation>
      <label|eq 23.97><around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>:\<varphi\><around*|(|U<big|cap>W|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    Now\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>>|<cell|<below|=|[theorem:
      <reference|function composition and
      restriction>]\<wedge\>\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|U<big|cap>W|)>|)>\<subseteq\>U>>|<cell|f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>W>|)><rsup|-1>>>>>
    </eqnarray*>

    and\ 

    <\equation*>
      \<psi\><rsub|\|U<big|cap>V><around*|(|U<big|cap>V|)><below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>\<psi\><around*|(|W<big|cap>V|)>
    </equation*>

    Substituting the above in [eq: <reference|eq 23.97>] gives \ 

    <\equation*>
      f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>W>|)><rsup|-1>:\<varphi\><rsub|\|U<big|cap>W><around*|(|U<big|cap>W|)>\<rightarrow\>\<bbb-R\><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Further\ 

    <\equation*>
      <around*|(|U<big|cap>W,\<varphi\><rsub|\|U<big|cap>W>|)>\<in\>\<cal-A\><rsub|\|U><below|\<subseteq\>|<text|[theorem:
      <reference|manifold existence of a maximal
      atlas>]>><around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>><text|>
    </equation*>

    and as <math|p\<in\>U> and <math|p\<in\>W> we have\ 

    <\equation*>
      p\<in\>U<big|cap>W
    </equation*>

    As this is true for every <math|p\<in\>U> it follows from [definition:
    <reference|manifold smooth function>] that\ 

    <\equation*>
      f<rsub|\|U>:U\<rightarrow\>\<bbb-R\><text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,|\<rangle\>>
    </equation*>
  </proof>

  Smooth functions on a differentiable manifold share some of functions of
  class <math|C<rsup|\<infty\>>> on a normed space.

  <\theorem>
    <label|manifold smooth functions properties>Let <math|m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold then we have:

    <\enumerate>
      <item>If <math|f:M\<rightarrow\>\<bbb-R\>> and
      <math|g:M\<rightarrow\>\<bbb-R\>> are smooth functions on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      then\ 

      <\equation*>
        f+g:M\<rightarrow\>\<bbb-R\><text| defined by
        ><around*|(|f+g|)><around*|(|p|)>=f<around*|(|p|)>+g<around*|(|p|)>
      </equation*>

      is a smooth functions on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>.

      <item>If <math|k\<in\>\<bbb-N\><text| and
      ><around*|{|f<rsub|i>|}><rsub|i\<in\><around*|{|1,\<ldots\>,k|}>>\<subseteq\>\<bbb-R\><rsup|M>>
      such that <math|\<forall\>i\<in\><around*|{|1,\<ldots\>,k|}>>
      <math|f<rsub|i>:M\<rightarrow\>\<bbb-R\>> is a smooth function on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      then\ 

      <\equation*>
        <big|sum><rsub|i=1><rsup|k>f<rsub|i>:M\<rightarrow\>\<bbb-R\><text|
        defined by ><around*|(|<big|sum><rsub|i=1><rsup|k>f<rsub|i>|)><around*|(|q|)>=<big|sum><rsub|i=1><rsup|k>f<rsub|i><around*|(|q|)>
      </equation*>

      is a smooth function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>.

      <item>If <math|\<alpha\>\<in\>\<bbb-R\>> and
      <math|f:M\<rightarrow\>\<bbb-R\>> is smooth function on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<b-T\>,\<cal-A\>|\<rangle\>>>
      then\ 

      <\equation*>
        \<alpha\>\<cdot\>f:M\<rightarrow\>\<bbb-R\><text| defined by
        ><around*|(|\<alpha\>\<cdot\>f|)><around*|(|p|)>=\<alpha\>\<cdot\>f<around*|(|p|)>
      </equation*>

      is a smooth function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<b-T\>,\<cal-A\>|\<rangle\>>>.

      <item>If <math|f:M\<rightarrow\>\<bbb-R\>> and
      <math|g:M\<rightarrow\>\<bbb-R\>> are smooth functions on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      then\ 

      <\equation*>
        f\<cdot\>g:M\<rightarrow\>\<bbb-R\><text| defined by
        ><around*|(|f\<cdot\>g|)><around*|(|p|)>=f<around*|(|p|)>\<cdot\>g<around*|(|p|)>
      </equation*>

      is a smooth function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>.

      <item><math|If:M\<rightarrow\>\<bbb-R\>> and
      <math|g:M\<rightarrow\>\<bbb-R\>> are smooth functions on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      and <math|g<around*|(|M|)>\<subseteq\>\<bbb-R\>\\<around*|{|0|}>> then

      <\equation*>
        <frac|f|g>:M\<rightarrow\>\<bbb-R\><text| defined by
        ><frac|f|g><around*|(|p|)>=<frac|f<around*|(|p|)>|g<around*|(|p|)>>
      </equation*>

      is a smooth function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>.
    </enumerate>
  </theorem>

  <\proof>
    \ \ 

    <\enumerate>
      <item>Let <math|p\<in\>M> then, as <math|f> is a smooth function on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>,
      there exists by [definition: <reference|manifold smooth function>] a
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> with <math|p\<in\>U>
      such that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As <math|g> is a smooth function on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      it follows from [definition: <reference|manifold smooth function>] that\ 

      <\equation*>
        g\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Using the properties of functions of class <math|C<rsup|\<infty\>>>
      [see theorem: <reference|diff higher order differential is linear>]
      proves then that

      <\equation>
        <label|eq 23.83.29>f\<circ\>\<varphi\><rsup|-1>+g\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Now <math|\<forall\>x\<in\>\<varphi\><around*|(|U|)>> we have

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|f\<circ\>\<varphi\><rsup|-1>+g\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>+<around*|(|g\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>|<row|<cell|>|<cell|=>|<cell|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>+<around*|(|g<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f+g|)><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|<around*|(|f+g|)>\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>>>
      </eqnarray*>

      which proves that <math|f\<circ\>\<varphi\><rsup|-1>+g\<circ\>\<varphi\><rsup|-1>=<around*|(|f+g|)>\<circ\>\<varphi\><rsup|-1>>.
      Substituting this in [eq: <reference|eq 23.83.29>] proves that\ 

      <\equation*>
        <around*|(|f+g|)>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is true for every <math|p\<in\>M> it follows from [definition:
      <reference|manifold smooth function>] that\ 

      <\equation*>
        f+g:M\<rightarrow\>\<bbb-R\><text| is a smooth function on
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
      </equation*>

      <item>This is easily proved by mathematical induction. So let\ 

      <\equation*>
        S=<around*|{|k\<in\>\<bbb-N\>\|<text|If
        ><around*|{|f<rsub|i>|}><rsub|i\<in\><around*|{|1,\<ldots\>,k|}>><text|
        is such that >\<forall\>i\<in\><around*|{|1,\<ldots\>,k|}><text|
        >f<rsub|i>:M\<rightarrow\>\<bbb-R\><text| is a smooth function on
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>><text|
        then <math|<big|sum><rsub|i=1><rsup|k>f<rsub|i>> is a smooth function
        on >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>|}>
      </equation*>

      then we have that:

      <\description>
        <item*|<math|1\<in\>S>>Let <math|<around*|{|f<rsub|i>|}><rsub|i\<in\><around*|{|1|}>>>
        be such that <math|f<rsub|1>:M\<rightarrow\>\<bbb-R\>> is a smooth
        function on <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>>
        then, as <math|<big|sum><rsub|i=1><rsup|1>f<rsub|i>=f<rsub|1>>, it
        follows that <math|<big|sum><rsub|i=1><rsup|k>f<rsub|i>:M\<rightarrow\>\<bbb-R\>>
        is a smooth function on <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>>
        which proves that <math|1\<in\>S>.

        <item*|<math|k\<in\>S\<Rightarrow\>k+1\<in\>S>>Let
        <math|<around*|{|f<rsub|i>|}><rsub|i\<in\><around*|{|1,\<ldots\>,k+1|}>>>
        be such that <math|\<forall\>i\<in\><around*|{|1,\<ldots\>,k+1|}>>
        <math|f<rsub|i>:M\<rightarrow\>\<bbb-R\>> is a smooth function on
        <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>.
        As <math|k\<in\>S> <math|<big|sum><rsub|i=1><rsup|k>f<rsub|i>> is a
        smooth function on <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>>
        so that by (1) <math|f<rsub|k+1>+<big|sum><rsub|i=1><rsup|k>f<rsub|i>>
        is a smooth function on <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>>.
        As <math|<big|sum><rsub|i=1><rsup|k+1>f<rsub|i>=f<rsub|k+1>+<big|sum><rsub|i=1><rsup|k>f<rsub|i>>
        it follows that <math|<big|sum><rsub|i=1><rsup|k+1>f<rsub|i>> is a
        smooth function on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
        which proves that <math|k+1\<in\>S>.
      </description>

      <item>Let <math|p\<in\>M>. As <math|f:M\<rightarrow\>\<bbb-R\>> is of
      class it follows from [definition: <reference|manifold smooth
      function>] that there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>
      with <math|p\<in\>U> such that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Using [theorem: <reference|diff higher order differential is linear>]
      it follows that\ 

      <\equation*>
        \<alpha\>\<cdot\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Now <math|\<forall\>x\<in\>\<varphi\><around*|(|U|)>>

      <\equation*>
        <around*|(|\<alpha\>\<cdot\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|x|)>=\<alpha\>\<cdot\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>=\<alpha\>\<cdot\>f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>=<around*|(|\<alpha\>\<cdot\>f|)><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>=<around*|(|<around*|(|\<alpha\>\<cdot\>f|)>\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>
      </equation*>

      from which it follows that <math|\<alpha\>\<cdot\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>=<around*|(|\<alpha\>\<cdot\>f|)>\<circ\>\<varphi\><rsup|-1>>.
      Hence we must conclude that

      <\equation*>
        <around*|(|\<alpha\>\<cdot\>f|)>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is true for every <math|p\<in\>M> it follows from [definition:
      <reference|manifold smooth function>] that\ 

      <\equation*>
        \<alpha\>\<cdot\>f:M\<rightarrow\>\<bbb-R\><text| is a smooth
        function on >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
      </equation*>

      <item>Let <math|p\<in\>M> then, as <math|f> <text| is a smooth function
      on >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>,
      there exists by [definition: <reference|manifold smooth function>] a
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> with <math|p\<in\>U>
      such that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As <math|g><math|<text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      it follows from [definition: <reference|manifold smooth function>] that\ 

      <\equation*>
        g\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Using [theorem: <reference|diff higher order differential of a product
      (1)>] it follows then that\ 

      <\equation>
        <label|eq 23.84.29><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>\<cdot\><around*|(|g\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Now we have <math|\<forall\>x\<in\>\<varphi\><around*|(|U|)>> that\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)>\<cdot\><around*|(|g\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|<around*|(|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>|)>\<cdot\><around*|(|<around*|(|g\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>\<cdot\><around*|(|g<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f\<cdot\>g|)><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|<around*|(|f\<cdot\>g|)>\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>>>
      </eqnarray*>

      which proves that <math|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)>\<cdot\><around*|(|g\<circ\>\<varphi\><rsup|-1>|)>=<around*|(|f\<cdot\>g|)>\<circ\>\<varphi\><rsup|-1>>.
      Substituting this result in [eq: <reference|eq 23.84.29>] produces\ 

      <\equation*>
        <around*|(|f\<cdot\>g|)>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is valid for every <math|p\<in\>M> it follows from [definition:
      <reference|manifold smooth function>] that\ 

      <\equation*>
        f\<cdot\>g:M\<rightarrow\>\<bbb-R\><text| is of class
        >C<rsup|\<circ\>>
      </equation*>

      <item>Let <math|p\<in\>M> then, as <math|f><math|<text| is a smooth
      function on >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>,
      there exists by [definition: <reference|manifold smooth function>] a
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> with <math|p\<in\>U>
      such that\ 

      <\equation*>
        f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As <math|g><math|<text| is a smooth function on
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
      it follows from [definition: <reference|manifold smooth function>] that\ 

      <\equation*>
        g\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Further we have

      <\equation*>
        <around*|(|g\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>=g<around*|(|\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|U|)>|)>|)>=g<around*|(|U|)>\<subseteq\>g<around*|(|M|)>\<subseteq\>\<bbb-R\>\\<around*|{|0|}>
      </equation*>

      Using [theorem: <reference|diff higher order differential of quotient>]
      it follows then that\ 

      <\equation>
        <label|eq 23.85.29><frac|f\<circ\>\<varphi\><rsup|-1>|g\<circ\>\<varphi\><rsup|-1>>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Now we have <math|\<forall\>x\<in\>\<varphi\><around*|(|U|)>> that\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<frac|f\<circ\>\<varphi\><rsup|-1>|g\<circ\>\<varphi\><rsup|-1>><around*|(|x|)>>|<cell|=>|<cell|<frac|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>|<around*|(|g\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>>|<row|<cell|>|<cell|=>|<cell|<frac|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|g<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>>>>|<row|<cell|>|<cell|=>|<cell|<frac|f|g><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|<frac|f|g>\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>>>
      </eqnarray*>

      which proves that <math|<frac|f\<circ\>\<varphi\><rsup|-1>|g\<circ\>\<varphi\><rsup|-1>>=<frac|f|g>\<circ\>\<varphi\><rsup|-1>>.
      Substituting this result in [eq: <reference|eq 23.85.29>] gives\ 

      <\equation*>
        <frac|f|g>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is valid for every <math|p\<in\>M> it follows from [definition:
      <reference|manifold smooth function>] that\ 

      <\equation*>
        <frac|f|g>:M\<rightarrow\>\<bbb-R\><text| is of class
        >C<rsup|\<infty\>>
      </equation*>
    </enumerate>
  </proof>

  <subsection|Smooth mappings between differentiable manifolds>

  We extend now the definition of smooth functions
  <math|f:M\<rightarrow\>\<bbb-R\>> on a manifold to smooth mappings
  <math|f:M\<rightarrow\>N> between two mappings.

  <\definition>
    <label|manifold smooth mapping>Let <math|n,m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold then a mapping
    <math|f:M\<rightarrow\>N> is a smooth mapping between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    iff\ 

    <\equation*>
      \<forall\>p\<in\>M<text| >\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M><text|
      with >p\<in\>U<infix-and>\<exists\><around*|(|V,\<psi\>|)>\<in\>\<cal-T\><rsub|N><text|
      with >f<around*|(|p|)>\<in\>V<text| and >f<around*|(|U|)>\<subseteq\>V
    </equation*>

    such that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    <\note>
      As <math|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>U\<subseteq\>M> it
      follows from [theorem: <reference|function composition of functions is
      a fucntion (1)>] that <math|<rigid|f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>N>>
      is a well defined function. Further as

      <\equation*>
        <around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>=f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>|)><below|=|<text|[theorem:
        <reference|function inverse image
        preimage>]>>f<around*|(|U|)>\<subseteq\>V
      </equation*>

      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] that <math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>=\<psi\>\<circ\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n>>
      is a well defined function.

      <\note>
        Here we see the reason why for a chart
        <math|<around*|(|U,\<varphi\>|)>> we require that
        <math|\<varphi\><around*|(|U|)>> is a open set in
        <math|\<bbb-R\><rsup|m>> as this is a required by the definition of
        functions of class <math|C<rsup|\<infty\>>>.
      </note>

      <\convention>
        Up to now in this book function and mappings are synonyms. From here
        on we use the conventions that is used in most books about
        differentiable manifolds. The term <with|font-series|bold|smooth
        function> is reserved for functions <math|f:M\<rightarrow\>\<bbb-R\>>
        that are smooth functions on <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
        and <with|font-series|bold|smooth mapping> is reserverd for mappings
        <math|f:M\<rightarrow\>N> which are a smooth mapping between
        <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
        and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.
      </convention>
    </note>
  </definition>

  <\example>
    <label|manifold identity is a smooth mapping>Let <math|m\<in\>M>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold then the identity mapping

    <\equation*>
      Id<rsub|M>:M\<rightarrow\>M
    </equation*>

    is a smooth mapping between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>.
  </example>

  <\proof>
    Let <math|p\<in\>M> then there exist a
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> with
    <math|p\<in\>M>. Trivially we have then also
    <math|<rigid|Id<rsub|M><around*|(|p|)>=p\<in\>U>> and
    <math|Id<rsub|M><around*|(|U|)>=U>. Further consider the function\ 

    <\equation*>
      \<varphi\>\<circ\>Id<rsub|M>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|m>
    </equation*>

    Let <math|x\<in\>\<varphi\><around*|(|U|)>> then we have\ 

    <\equation*>
      <around*|(|\<varphi\>\<circ\>Id<rsub|M>\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>=\<varphi\><around*|(|Id<rsub|M><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>=\<varphi\><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>=Id<rsub|\<varphi\><around*|(|U|)>><around*|(|x|)>
    </equation*>

    so that <math|\<varphi\>\<circ\>Id<rsub|M>\<circ\>\<varphi\><rsup|-1>=Id<rsub|\<varphi\><around*|(|U|)>>>.
    Using [theorem: <reference|diff identity function is infinite times
    differentiable>] <math|Id<rsub|\<varphi\><around*|(|U|)>>> is of class
    <math|C<rsup|\<infty\>>> so that\ 

    <\equation*>
      \<varphi\>\<circ\>Id<rsub|M>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    hence\ 

    <\equation*>
      Id<rsub|M>:M\<rightarrow\>M<text| is a >C<rsup|\<infty\>><text|
      mapping>
    </equation*>
  </proof>

  Every smooth mapping is automatically a continuous mapping.

  <\theorem>
    <label|manifold smooth mappings are continuous>Let
    <math|n,m\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold then if\ 

    <\equation*>
      f:M\<rightarrow\>N<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>
    </equation*>

    then\ 

    <\equation*>
      f:M\<rightarrow\>N<text| is continuous>
    </equation*>
  </theorem>

  <\proof>
    Let <math|p\<in\>M> then there exists a
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> with
    <math|p\<in\>U> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
    with <math|f<around*|(|p|)>\<in\>V> and
    <math|f<around*|(|U|)>\<subseteq\>V> such that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    hence by [theorem: <reference|diff C^n and C^m>]
    <math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>> is of class
    <math|C<rsup|0>> or\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is continuous>
    </equation*>

    As <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> and
    <math|\<psi\>:\<psi\><around*|(|V|)>\<rightarrow\>\<psi\><around*|(|V|)>>
    are homeomorphism it follows that <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>>
    is continuous and <math|\<psi\><rsup|-1>:\<psi\><around*|(|V|)>\<rightarrow\>V>
    is continuous. Further\ 

    <\equation*>
      <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>=\<psi\><around*|(|f<around*|(|\<varphi\><around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|U|)>|)>|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>\<psi\><around*|(|f<around*|(|U|)>|)>\<subseteq\>\<psi\><around*|(|V|)>
    </equation*>

    so that by [theorem: <reference|continuity composition>]\ 

    <\equation*>
      \<psi\><rsup|-1>\<circ\><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>\<circ\>\<varphi\>:U\<rightarrow\>V<text|
      is continuous>
    </equation*>

    As <math|\<forall\>q\<in\>U> we have that\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\><rsup|-1>\<circ\><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>\<circ\>\<varphi\>|)><around*|(|q|)>>|<cell|=>|<cell|\<psi\><rsup|-1><around*|(|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|q|)>|)>|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<psi\><rsup|-1><around*|(|\<psi\><around*|(|f<around*|(|q|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|f<around*|(|q|)>>>|<row|<cell|>|<cell|<below|=|x\<in\>U>>|<cell|f<rsub|\|U><around*|(|q|)>>>>>
    </eqnarray*>

    it follows that <math|f<rsub|\|U>=\<psi\><rsup|-1>\<circ\><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>\<circ\>\<varphi\>>
    so that <math|f<rsub|\|U>:U\<rightarrow\>V<text| is continuous.>> As
    <math|p\<in\>U> it follows that <math|f<rsub|\|U>> is continuous at
    <math|p>. Hence, as <math|U> is open, it follows from [theorem:
    <reference|continuity and subspace topology (3)>] that <math|f> is
    continuous at <math|p>. As this is true for every <math|p\<in\>M> it
    follows that\ 

    <\equation*>
      f:M\<rightarrow\>N<text| is continuous>
    </equation*>
  </proof>

  We can now proof the following equivalent definition of smooth mappings
  between manifolds.

  <\theorem>
    <label|manifold smooth mappings equivalences>Let
    <math|n,m\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|<rsup|>M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|)>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a mapping then we have the following
    equivalences:\ 

    <\enumerate>
      <item><math|f:M\<rightarrow\>N> is a smooth mapping between
      <math|\<cal-M\><rsup|m><around*|\<langle\>|<rsup|>M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      and <math|\<cal-M\><rsup|n><around*|\<langle\>|<rsup|>N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.

      <item><math|f> is continuous and <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> with
      <math|f<around*|(|U|)>\<subseteq\>V> we have that

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      <item><math|f> is continuous and there exist a smooth atlas
      <math|\<cal-B\><rsub|M>\<subseteq\>\<cal-A\><rsub|M>> on
      <math|<around*|\<langle\>|M,\<cal-T\><rsub|M>|\<rangle\>>> and a smooth
      atlas <math|\<cal-B\><rsub|N>\<subseteq\>\<cal-A\><rsub|N>> such that
      <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><rsub|M>>,
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\><rsub|N>> with
      <math|f<around*|(|U|)>\<subseteq\>V> we have that

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>
    </enumerate>

    <\note>
      As <math|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>U\<subseteq\>M>
      <math|f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|Y|)>\<rightarrow\>N>
      is a valid function [see theorem: <reference|function composition of
      functions is a fucntion (1)>]. Further
      <math|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>=f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>f<around*|(|U|)>\<subseteq\>V>
      so that \ <rigid|<math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n>>>
      is a well defined function.
    </note>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|1\<Rightarrow\>2>>Let <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> with
      <math|f<around*|(|U|)>\<subseteq\>V> and consider the function

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n>
      </equation*>

      Let <math|x\<in\>\<varphi\><around*|(|U|)>> then there exist a
      <math|p\<in\>U> such that <math|x=\<varphi\><around*|(|p|)>>. As
      <math|f:M\<rightarrow\>N> is a smooth mapping there exist a
      <math|<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>\<in\>\<cal-A\><rsub|M>>
      with <math|p\<in\>U<rprime|'>> and a
      <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V<rprime|'>> and
      <math|f<around*|(|U<rprime|'>|)>\<subseteq\>V<rprime|'>> such that\ 

      <\equation>
        <label|eq 23.69.14>\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>:\<varphi\><rprime|'><around*|(|U<rprime|'>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Take <math|W=U<big|cap>U<rprime|'>> and <math|X=V<rprime|'><big|cap>V>
      then we have <math|p\<in\>U<big|cap>U<rprime|'>=W>,
      <math|f<around*|(|W|)>\<subseteq\>f<around*|(|U|)>\<subseteq\>V> and
      <math|f<around*|(|W|)>\<subseteq\>f<around*|(|U<rprime|'>|)>\<subseteq\>V<rprime|'>>
      so that\ 

      <\equation>
        <label|eq 23.70.14>p\<in\>W<text|,
        >f<around*|(|p|)>\<in\>f<around*|(|W|)><text|,
        >f<around*|(|W|)>\<subseteq\>X<text| and, as
        >x=\<varphi\><around*|(|p|)><text|, >x\<in\>\<varphi\><around*|(|W|)>
      </equation>

      Further, as <math|U,U<rprime|'>\<in\>\<cal-T\><rsub|M>\<Rightarrow\>W=U<big|cap>U<rprime|'>\<in\>\<cal-T\><rsub|M>>,
      it follows from [lemma: <reference|lemma 23.5.10>] that

      <\equation>
        <label|eq 23.71.14>\<varphi\><rprime|'><around*|(|W|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|m>>
      </equation>

      From [corollary: <reference|diff class C^n sub-sets>] together with
      [eq: <reference|eq 23.69.14>] it follows that

      <\equation>
        <label|eq 23.72.14><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>:\<varphi\><rprime|'><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      As <math|<around*|(|U,\<varphi\>|)>,<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>\<in\>\<cal-A\><rsub|M>>
      a smooth atlas on <math|<around*|\<langle\>|M,\<cal-T\><rsub|M>|\<rangle\>>>
      it follows that <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>> so that

      <\equation*>
        \<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>U<rprime|'>|)>=\<varphi\><around*|(|W|)>\<rightarrow\>\<varphi\><rprime|'><around*|(|W|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      so that\ 

      <\equation>
        <label|eq 23.73.14>\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>U<rprime|'>|)>=\<varphi\><around*|(|W|)>\<rightarrow\>\<varphi\><rprime|'><around*|(|W|)><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Using the chain rule [see theorem: <reference|diff chain rule higher
      order class>] on [eqs: <reference|eq 23.72.14>, <reference|eq
      23.73.14>] it follows that\ 

      <\equation>
        <label|eq 23.74.14><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>\<circ\><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Given that <math|<around*|(|V,\<psi\>|)>>,
      <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>\<in\>\<cal-A\><rsub|N>>
      a smooth atlas on <math|<around*|\<langle\>|N,\<cal-T\><rsub|N>|\<rangle\>>>
      it follows that <math|<around*|(|V,\<psi\>|)>> is compatible with
      <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>>. Hence we have that\ 

      <\equation*>
        \<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>:\<psi\><rprime|'><around*|(|V<big|cap>V<rprime|'>|)>=\<psi\><rprime|'><around*|(|X|)>\<rightarrow\>\<psi\><around*|(|V<big|cap>V<rprime|'>|)>=\<psi\><around*|(|X|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      hence\ 

      <\equation>
        <label|eq 23.75.14>\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>:\<psi\><rprime|'><around*|(|X|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Now\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>\<circ\><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|\<varphi\><around*|(|W|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|W|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>><around*|(|\<varphi\><rprime|'><around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|W|)>|)>|)>|)>>|<cell|<below|=|<text|[theorem:
        <reference|function inverse image
        preimage>]>>>|<cell|>>|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>><around*|(|\<varphi\><rprime|'><around*|(|W|)>|)>>|<cell|<below|=|<text|[theorem:
        <reference|function restricted function
        properties>]>>>|<cell|>>|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><around*|(|\<varphi\><rprime|'><around*|(|W|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|f<around*|(|<around*|(|\<varphi\><rprime|'>|)><rsup|-1><around*|(|\<varphi\><rprime|'><around*|(|W|)>|)>|)>|)>>|<cell|<below|=|<text|[theorem:
        <reference|function inverse image
        preimage>]>>>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|f<around*|(|W|)>|)>>|<cell|<below|\<subseteq\>|<text|[eq:
        <reference|eq 23.70.14>]>>>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|X|)>>|<cell|>|<cell|>>>>
      </eqnarray*>

      which proves that

      <\equation*>
        <around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>\<circ\><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|\<varphi\><around*|(|W|)>|)>\<subseteq\>\<psi\><rprime|'><around*|(|X|)>
      </equation*>

      Using the above together with [eqs: <reference|eq 23.74.14>,
      <reference|eq 23.75.14>] allows us to use the chain rule [see theorem:
      <reference|diff chain rule higher order class>] to prove that\ 

      <\equation>
        <label|eq 23.76.14><around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>\<circ\><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>|)>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Let <math|y\<in\>\<varphi\><around*|(|W|)>> then we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>\<circ\><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>|)>|)><around*|(|y|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><around*|(|y|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><around*|(|y|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|><around*|(|\<varphi\><rprime|'><around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|\<psi\><rprime|'><around*|(|f<around*|(|<around*|(|\<varphi\><rprime|'>|)><rsup|-1><around*|(|\<varphi\><rprime|'><around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|\<psi\><rprime|'><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|<around*|(|\<psi\><rprime|'>|)><rsup|-1><around*|(|\<psi\><rprime|'><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><around*|(|y|)>>|<cell|<below|=|y\<in\>\<varphi\><around*|(|W|)>>>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>>|<cell|>|<cell|>>>>
      </eqnarray*>

      which proves that

      <\equation*>
        <around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><rsub|\|\<varphi\><rprime|'><around*|(|W|)>>\<circ\><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>|)>=<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>
      </equation*>

      hence using [eq: <reference|eq 23.76.14>] it follows that\ 

      <\equation>
        <label|eq 23.77.14><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      To summarize [eqs: <reference|eq 23.71.14>, <reference|eq 23.77.14>] we
      found for every <math|x\<in\>\<varphi\><around*|(|U|)>> a open set
      <math|\<varphi\><around*|(|W|)>\<subseteq\>\<varphi\><around*|(|U|)>>
      such that\ 

      <\equation*>
        <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Hence using [theorem: <reference|diff higher order class condition>] it
      follows that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is true <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>,\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|U|)>\<subseteq\>V> and <math|f> is continuous by
      [theorem: <reference|manifold smooth mappings are continuous>] (2)
      follows.

      <item*|<math|2\<Rightarrow\>3>>Take
      <math|\<cal-B\><rsub|M>=\<cal-A\><rsub|M>> and
      <math|\<cal-B\><rsub|N>=\<cal-A\><rsub|N>> then (3) follows from (2)

      <item*|<math|3\<Rightarrow\>1>>Assume that there exist a smooth atlas
      <math|\<cal-B\><rsub|M>> on <math|<around*|\<langle\>|M,\<cal-T\><rsub|M>|\<rangle\>>>
      and a smooth atlas <math|\<cal-B\><rsub|N>> on
      <math|<around*|\<langle\>|N,\<cal-T\><rsub|N>|\<rangle\>>> with
      <math|\<cal-B\><rsub|M>\<subseteq\>\<cal-A\><rsub|M>> and
      <math|\<cal-B\><rsub|N>\<subseteq\>\<cal-A\><rsub|N>> such that

      <\equation>
        <label|eq 23.78.14>\<forall\>*<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><rsub|M>,\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\><rsub|N><text|
        with >f<around*|(|U|)>\<subseteq\>V<text|
        >\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Let <math|p\<in\>M> then as <math|\<cal-B\><rsub|M>> is a smooth atlas
      there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><rsub|M>\<subseteq\>\<cal-A\><rsub|M>>
      such that <math|p\<in\>U>, likewise, as <math|f<around*|(|p|)>\<in\>N>,
      there exist a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-B\><rsub|N>\<subseteq\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V>. As <math|f> is continuous
      <math|f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>> so that
      <math|U<big|cap>f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>>.
      Using [theorem: <reference|manifold maximum atlas and sub charts>] it
      follows

      <\equation*>
        <around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>,\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)>\<in\>\<cal-A\><rsub|M>.
      </equation*>

      Take <math|<rigid|<around*|(|W,\<gamma\>|)>=<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>,\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)>>>
      then <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|p\<in\>W> [as <math|p\<in\>U>,
      <math|f<around*|(|p|)>\<in\>V\<Rightarrow\><rigid|p\<in\>f<rsup|-1><around*|(|V|)>>>]
      and <math|f<around*|(|W|)>=f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<subseteq\>f<around*|(|f<rsup|-1><around*|(|V|)>|)>\<subseteq\>V>.
      Hence using [eq: <reference|eq 23.78.14>]\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is true for every <math|p\<in\>M> we have by definition that\ 

      <\equation*>
        f<text| is a smooth mspping >
      </equation*>
    </description>
  </proof>

  <\theorem>
    <label|manifold smooth mappings equivalences (1)>Let
    <math|n,m\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|<rsup|>M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|)>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a mapping then we have that the following are
    equivalent:\ 

    <\enumerate>
      <item><math|f:M\<rightarrow\>N> is a smooth mapping between
      \ <math|\<cal-M\><rsup|m><around*|\<langle\>|<rsup|>M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      and \ <math|\<cal-M\><rsup|m><around*|\<langle\>|<rsup|>N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.

      <item><math|\<forall\>p\<in\>M> <math|\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>
      with <math|p\<in\>U>, <math|\<exists\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V> such that
      <with|font-series|bold|<math|U<big|cap>f<rsup|-1><around*|(|V|)>> is
      open> in <math|M> and <math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n>>
      is of class <math|C<rsup|\<infty\>>>.

      <item><math|f> is <with|font-series|bold|continuous> and
      <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> and
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> we have
      that

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      <item><math|f> is <with|font-series|bold|continuous> and there exist a
      smooth atlas <math|\<cal-B\><rsub|M>\<subseteq\>\<cal-A\><rsub|M>> on
      <math|<around*|\<langle\>|M,\<cal-T\><rsub|M>|\<rangle\>>>and a smooth
      atlas <math|B<rsub|N>\<subseteq\>\<cal-A\><rsub|N>> on
      <math|<around*|\<langle\>|N,\<cal-T\><rsub|N>|\<rangle\>>> such that
      <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><rsub|M>> and
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\><rsub|N>> we have
      that

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>
    </enumerate>

    <\note>
      As <math|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>U<big|cap>f<rsup|-1><around*|(|V|)>\<subseteq\>M>
      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] that <math|f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>N>
      is a well defined function. Further as

      <\equation*>
        <around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)>=f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|<around*|\<nobracket\>|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|\<nobracket\>>|)>|)>|)>=f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<subseteq\>f<around*|(|f<rsup|-1><around*|(|V|)>|)>\<subseteq\>V
      </equation*>

      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] that <math|><math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>=\<psi\>\<circ\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n>>
      is a well defined function. Further the concept of class
      <math|C<rsup|\<infty\>>> in (2) and (3) is feasible because
      <math|U<big|cap>f<rsup|-1>> is open in <math|M> [assumed in (2) and
      true for (3,4) because <math|f> is continuous].
    </note>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|1\<Rightarrow\>2>>Let <math|p\<in\>M> then as <math|f> is
      a smooth mapping there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>
      with <math|p\<in\>U> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V> and
      <math|f<around*|(|U|)>\<subseteq\>V> such that

      <\equation>
        <label|eq 23.66.10>\<psi\>\<circ\>f<rsup|>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      By [theorem: <reference|manifold smooth mappings are continuous>]
      <math|f> is a continuous mapping so that, as
      <math|V\<in\>\<cal-T\><rsub|N>> [because <math|<around*|(|V,\<psi\>|)>>
      is a chart], it follows that <math|f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>>.
      Hence, as <math|U\<in\>\<cal-T\><rsub|M>>. it follows that

      <\equation*>
        U<big|cap>f<rsup|-1><around*|(|V|)><text| is open in >M
      </equation*>

      So using [lemma: <reference|lemma 23.5.10>] it follows that
      <math|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>> is a
      open set in <math|\<bbb-R\><rsup|m>>. Hence using [corollary:
      <reference|diff class C^n sub-sets>], it follows that\ 

      <\equation>
        <label|eq 23.71.12><around*|(|\<psi\>\<circ\>f<rsup|>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      As <math|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)><below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>U<big|cap>f<rsup|-1><around*|(|V|)>\<subseteq\>M>
      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] that <math|<rigid|f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>N>>
      is a well defined function. Further as

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)>>|<cell|=>|<cell|f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
        <reference|function inverse image
        preimage>]>>>|<cell|f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>>|<row|<cell|>|<cell|\<subseteq\>>|<cell|f<around*|(|f<rsup|-1><around*|(|V|)>|)>>>|<row|<cell|>|<cell|\<subseteq\>>|<cell|V>>>>
      </eqnarray*>

      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] again that <math|>

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>=\<psi\>\<circ\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n>
      </equation*>

      is a well defined function. Hence, using [theorem: <reference|function
      restriction and domain>] it follows that

      <\equation*>
        <around*|(|\<psi\>\<circ\>f<rsup|>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>=\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>
      </equation*>

      so that by [eq: <reference|eq 23.71.12>]

      <\equation*>
        <around*|(|\<psi\>\<circ\>f<rsup|>\<circ\>\<varphi\><rsup|-1>|)>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      <item*|<math|2\<Rightarrow\>1>>Assume that <math|\<forall\>p\<in\>M>
      there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>
      with <math|p\<in\>U> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V> such that
      <math|U<big|cap>f<rsup|-1><around*|(|V|)>> is open in <math|M> and\ 

      <\equation>
        <label|eq 23.69.10>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      As <math|f<around*|(|p|)>\<in\>V> <math|p\<in\>f<rsup|-1><around*|(|V|)>>
      so that\ 

      <\equation>
        <label|eq 23.70.10>p\<in\>U<big|cap>f<rsup|-1><around*|(|V|)>\<wedge\>f<around*|(|p|)>\<in\>V
      </equation>

      Further we have that <math|f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<subseteq\>f<around*|(|f<rsup|-1><around*|(|V|)>|)>\<subseteq\>V>
      so that\ 

      <\equation>
        <label|eq 23.71.10>f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<subseteq\>V
      </equation>

      As <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> [a maximum
      smooth atlas] and <math|U<big|cap>f<rsup|-1><around*|(|V|)>> is open it
      follows from [theorem: <reference|manifold maximum atlas and sub
      charts>] that

      <\equation>
        <label|eq 23.72.10><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>,\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)>\<in\>\<cal-A\><rsub|M>
      </equation>

      As <math|<around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)>=U<big|cap>f<rsup|-1><around*|(|V|)>\<subseteq\>M>
      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] that <math|f\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1>:\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>N>
      is a well defined function. Further as\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|f\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|f<around*|(|<around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>|<cell|\<subseteq\>>|<cell|>>|<row|<cell|f<around*|(|f<rsup|-1><around*|(|V|)>|)>>|<cell|\<subseteq\>>|<cell|>>|<row|<cell|V>|<cell|>|<cell|>>>>
      </eqnarray*>

      it follows from [theorem: <reference|function composition of functions
      is a fucntion (1)>] that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1>:\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)><below|=|<text|[theorem:
        <reference|function restricted function
        properties>]>>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n>
      </equation*>

      is a well defined function. Further
      <math|\<forall\>x\<in\>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>
      we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|\<psi\>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1>|)><around*|(|x|)>>|<cell|=>|<cell|\<psi\><around*|(|f<around*|(|<around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
        <reference|function inverse and restriction>]>>>|<cell|\<psi\><around*|(|f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|x\<in\>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>>|<cell|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><around*|(|x|)>>>>>
      </eqnarray*>

      which proves that <math|\<psi\>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1>=\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>>.
      So using [eq: <reference|eq 23.69.10>] it follows that

      <\equation>
        <label|eq 23.73.10>\<psi\>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)><rsup|-1>:\<varphi\><rsub|><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      \ 

      Let <math|W=U<big|cap>f<rsup|-1><around*|(|V|)>> and
      <math|\<gamma\>=\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>>
      then we have by [eqs: <reference|eq 23.70.10>, <reference|eq 23.71.10>
      and <reference|eq 23.73.10>] that we found
      <math|<rigid|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|M>>,<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      such that\ 

      <\equation*>
        <text|>p\<in\>W\<wedge\>f<around*|(|p|)>\<in\>V\<wedge\>f<around*|(|W|)>\<subseteq\>V\<wedge\>\<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      which proves that <math|f> is a smooth mapping.

      <item*|<math|2\<Rightarrow\>3>>By <math|<around*|(|2\<Rightarrow\>1|)>>
      we have that <math|f> is a smooth mapping so that by [theorem:
      <reference|manifold smooth mappings are continuous>]\ 

      <\equation>
        <label|eq 23.74.10>f<text| is continuous>
      </equation>

      Take <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> and consider the
      function

      <\equation>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n>
      </equation>

      Let <math|x\<in\>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>
      then there exist a <math|p\<in\>U<big|cap>f<rsup|-1><around*|(|V|)>\<subseteq\>f<rsup|-1><around*|(|V|)>>
      such that <math|x=\<varphi\><around*|(|p|)>> so that

      <\equation>
        <label|eq 23.75.10>x=\<varphi\><around*|(|p|)>\<wedge\>p\<in\>U<big|cap>f<rsup|-1><around*|(|V|)>\<wedge\>f<around*|(|p|)>\<in\>V
      </equation>

      Using (2) there exist a <math|<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>\<in\>\<cal-A\><rsub|M>>
      and a <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>\<in\>\<cal-A\><rsub|N>>
      such that

      <\equation>
        <label|eq 23.76.10>p\<in\>U<rprime|'>\<wedge\>f<around*|(|p|)>\<in\>V<rprime|'>\<wedge\>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<rprime|'>|)>\<in\>\<cal-T\><rsub|M>
      </equation>

      and\ 

      <\equation>
        <label|eq 23.77.10>\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>:\<varphi\><rprime|'><around*|(|U<rprime|'><big|cap>f<rsup|-1><around*|(|V<rprime|'>|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      As by [eq: <reference|eq 23.75.10>, <reference|eq 23.76.10>]
      <math|p\<in\>U> , <math|p\<in\>U<rprime|'>>,
      <math|f<around*|(|p|)>\<in\>V>, <math|f<around*|(|p|)>\<in\>V<rprime|'>>
      we have <math|p\<in\>U<big|cap>U<rprime|'>\<wedge\>f<around*|(|p|)>\<in\>V<big|cap>V<rprime|'>>
      from which it follows that <math|p\<in\>U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>>
      so that\ 

      <\equation>
        <label|eq 23.78.10>x=\<varphi\><around*|(|p|)>\<in\>\<varphi\><around*|(|U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>|)>
      </equation>

      As <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> we have, as
      <math|*<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>\<in\>\<cal-A\><rsub|N>>,
      that <math|<around*|(|U,\<varphi\>|)>> is compatible with
      <math|<around*|(|U<rprime|'>,\<varphi\><rprime|'>|)>> and
      <math|<around*|(|V,\<psi\>|)>> is compatible with
      <math|<around*|(|V<rprime|'>,\<psi\><rprime|'>|)>> so that we have\ 

      <\equation*>
        \<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>U<rprime|'>|)>\<rightarrow\>\<varphi\><rprime|'><around*|(|U<big|cap>U<rprime|'>|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      <\equation*>
        \<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>:\<psi\><rprime|'><around*|(|V<big|cap>V<rprime|'>|)>\<rightarrow\>\<psi\><around*|(|V<big|cap>V<rprime|'>|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      so that \ 

      <\equation>
        <label|eq 23.79.10>\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>U<rprime|'>|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>><text|>
      </equation>

      <\equation>
        <label|eq 23.80.10>\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>:\<psi\><rprime|'><around*|(|V<big|cap>V<rprime|'>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>><text|>
      </equation>

      As <math|V,V<rprime|'>\<in\>\<cal-T\><rsub|N>> and <math|f> is
      continuous, <math|f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>\<in\>\<cal-T\><rsub|M>>,
      so that \ <math|<rigid|U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>\<in\>\<cal-T\><rsub|M>>>
      , hence we hsve by [lemma: <reference|lemma 23.5.10>] that

      <\equation>
        <label|eq 23.81.10>\<varphi\><around*|(|U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|m>>
      </equation>

      Hence if we define <math|W=U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>>
      then\ 

      <\equation>
        <label|eq 23.82.10>\<varphi\><around*|(|W|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>><text|,
        >\<varphi\><around*|(|W|)>\<subseteq\>\<varphi\><around*|(|U<big|cap>U<rprime|'>|)><text|,
        >\<varphi\><around*|(|W|)>\<subseteq\>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)><text|
        and >x<below|\<in\>|<text|[eq: <reference|eq
        23.78.10>]>>\<varphi\><around*|(|W|)>
      </equation>

      So applying [corollary: <reference|diff class C^n sub-sets>] on [eqs:
      <reference|eq 23.79.10>, <reference|eq 23.82.10>] it follows that

      <\equation>
        <label|eq 23.83.10><around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Further we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>><around*|(|\<varphi\><around*|(|W|)>|)>>|<cell|=>|<cell|\<varphi\><rprime|'><around*|(|<around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>><around*|(|\<varphi\><around*|(|W|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<varphi\><rprime|'><around*|(|W|)><eq-number><label|eq
        23.84.10>>>|<row|<cell|>|<cell|=>|<cell|\<varphi\><rprime|'><around*|(|U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>|)>>>|<row|<cell|>|<cell|\<subseteq\>>|<cell|\<varphi\><rprime|'><around*|(|U<rprime|'><big|cap>f<rsup|-1><around*|(|V<rprime|'>|)>|)>>>>>
      </eqnarray*>

      Using then the chain rule [see theorem: <reference|diff chain rule
      higher order class>] it follows from the above and [eqs: <reference|eq
      23.77.10>, <reference|eq 23.83.10>] that\ 

      <\equation>
        <label|eq 23.85.10><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>|)>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Now\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>|)><around*|(|\<varphi\><around*|(|W|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>><around*|(|\<varphi\><around*|(|W|)>|)>|)>>|<cell|<below|=|<around*|[|eq:<reference|eq
        23.84.10>|]>>>|<cell|>>|<row|<cell|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><around*|(|\<varphi\><rprime|'><around*|(|W|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|f<around*|(|<around*|(|\<varphi\><rprime|'>|)><rsup|-1><around*|(|\<varphi\><rprime|'><around*|(|W|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|f<around*|(|W|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|f<around*|(|U<big|cap>U<rprime|'><big|cap>f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>|)>|)>>|<cell|\<subseteq\>>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|f<around*|(|f<rsup|-1><around*|(|V<big|cap>V<rprime|'>|)>|)>|)>>|<cell|\<subseteq\>>|<cell|>>|<row|<cell|\<psi\><rprime|'><around*|(|V<big|cap>V<rprime|'>|)>>|<cell|>|<cell|>>>>
      </eqnarray*>

      proving that\ 

      <\equation*>
        <around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>|)><around*|(|\<varphi\><around*|(|W|)>|)>\<subseteq\>\<psi\><rprime|'><around*|(|V<big|cap>V<rprime|'>|)>
      </equation*>

      Using again the \ chain rule [see theorem: <reference|diff chain rule
      higher order class>] it follows from the above and [eqs: <reference|eq
      23.80.10>, <reference|eq 23.85.10>] that\ 

      <\equation>
        <label|eq 23.86.10><around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>|)>:\<varphi\>*<around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>r>
      </equation>

      Let <math|y\<in\>\<varphi\><around*|(|W|)>> then we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|\<nobracket\>|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>|\<nobracket\>>|)><around*|(|y|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|\<nobracket\>|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)>|\<nobracket\>>|)><around*|(|y|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)><around*|(|<around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><around*|(|y|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|<around*|(|\<psi\><rprime|'>|)><rsup|-1><around*|(|\<psi\><rprime|'><around*|(|f<around*|(|<around*|(|\<varphi\><rprime|'>|)><rsup|-1><around*|(|\<varphi\><rprime|'><around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|y|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><around*|(|y|)>>|<cell|<below|=|y\<in\>\<varphi\><around*|(|W|)>>>|<cell|>>|<row|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>>|<cell|>|<cell|>>>>
      </eqnarray*>

      proving that\ 

      <\equation*>
        <around*|(|\<psi\>\<circ\><around*|(|\<psi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rprime|'>\<circ\>f\<circ\><around*|(|\<varphi\><rprime|'>|)><rsup|-1>|)>\<circ\><around*|(|<around*|(|\<varphi\><rprime|'>\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>|)>=<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>
      </equation*>

      Substituting the above in [eq: <reference|eq 23.86.10>] gives\ 

      <\equation>
        <label|eq 23.87.10><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      To summarize [eqs: <reference|eq 23.82.10>, <reference|eq 23.87.10>] we
      have <math|\<forall\>x\<in\>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>>
      a <math|\<varphi\><around*|(|W|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|m>>>
      with <math|<rigid|x\<in\>\<varphi\>*<around*|(|W|)>\<subseteq\>\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|U|)>|)>>>
      such that <math|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|W|)>>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n>>
      is of class <math|C<rsup|\<infty\>>>. Hence using [theorem:
      <reference|diff higher order class condition>] it follows that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class <math|C<rsup|\<infty\>>>>
      </equation*>

      As this is true <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>
      and <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> and
      <math|f> is continuous [see eq: <reference|eq 23.74.10>] (3) follows.

      <item*|<math|3\<Rightarrow\>4>>Take
      <math|\<cal-B\><rsub|M>=\<cal-A\><rsub|M>> and
      <math|\<cal-B\><rsub|N>=\<cal-A\><rsub|N>> then (4) follows from (3)

      <item*|<math|4\<Rightarrow\>2>>Assume that <math|f> is continuous and
      thst there exist a smooth atlas <math|\<cal-B\><rsub|N>\<subseteq\>\<cal-A\><rsub|N>>
      and a smooth atlas <math|\<cal-B\><rsub|M>\<subseteq\>\<cal-A\><rsub|N>>
      such that <math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><rsub|M>>,
      <math|\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-B\><rsub|N>> we have
      that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As <math|V\<in\>\<cal-T\><rsub|N>> amd <math|f> is continuous it
      follows that <math|f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>> so
      that

      <\equation*>
        U<big|cap>f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>
      </equation*>

      Let <math|p\<in\>M> then as <math|\<cal-B\><rsub|M>> is a atlas on
      <math|<around*|\<langle\>|M,\<cal-T\><rsub|M>|\<rangle\>>> there exist
      a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-B\><rsub|M>> such that
      <math|p\<in\>U>. likewise, as <math|f<around*|(|p|)>\<in\>N>, there
      exist a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-B\><rsub|N>> such that
      <math|f<around*|(|p|)>\<in\>V>. Hence by the hypothesis we have that

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is true for every <math|p\<in\>M> (2) follows.
    </description>
  </proof>

  Given a differentiable manifold <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
  we can consider a function <math|f:M\<rightarrow\>\<bbb-R\>>. Then we have
  two types of smootness possible:\ 

  <\enumerate>
    <item><math|f> is a smooth function on
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    [see definition: <reference|manifold smooth function>]

    <item><math|f> is a smooth mapping between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    and <math|\<cal-M\><rsup|1><around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>,<around*|\<langle\>|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>|\<rangle\>>|\<rangle\>>>
    [see example: <reference|manifold real numbers are a differentiable
    manifold>] and [definition: <reference|manifold smooth mapping>] \ 
  </enumerate>

  Luckily it turnces out that the two types are equivalent in this case.

  <\theorem>
    <label|manifold C^r functions are C^r mappings>Let
    <math|m\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|1><around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>,<around*|\<langle\>|<around*|(|\<bbb-R\>,\<varphi\>|)>|\<rangle\>>|)>>>
    where <math|\<varphi\>:\<bbb-R\>\<rightarrow\>\<bbb-R\><rsup|1>> is
    defined by <math|\<varphi\><around*|(|x|)>=<around*|(|x|)>> [The
    <math|1>-dimensional differentiable manifold of the real numbers [see
    example: <reference|manifold real numbers are a differentiable
    manifold>]] and <math|f:M\<rightarrow\>\<bbb-R\>> a real valued function
    . Then we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|f:M\<rightarrow\>\<bbb-R\><text| is
      a smooth function on><text| >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>><text|
      [see definition: <reference|manifold smooth
      function>]>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|f:M\<rightarrow\>\<bbb-R\><text|
      is a smooth mapping between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>><text|
      and >>>\<cal-M\><rsup|1><around*|\<langle\>|\<bbb-R\>,\<cal-T\><rsub|<around*|\|||\|>>,<around*|\<langle\>|<around*|(|\<bbb-R\>,\<varphi\>|)>|\<rangle\>>|)><text|
      >>|<cell|>>|<row|<cell|>|<cell|<text| [see definition:
      <reference|manifold smooth mapping>]>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|\<Rightarrow\>>>Let <math|p\<in\>M> then by [definition:
      <reference|manifold smooth function>] there exist a
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\>> with <math|p\<in\>V> such
      that\ 

      <\equation*>
        f\<circ\>\<psi\><rsup|-1>:\<psi\><around*|(|V|)>\<rightarrow\>\<bbb-R\><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Take <math|<around*|(|\<bbb-R\>,\<varphi\>|)>\<in\><around*|\<langle\>|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>|\<rangle\>>>
      then <math|>we have by [example: <reference|diff diffeomorphism between
      R and R^1>] that\ 

      <\equation*>
        \<varphi\>:\<bbb-R\>\<rightarrow\>\<bbb-R\><rsup|1><text| is of class
        >C<rsup|\<infty\>>
      </equation*>

      Further <math|<around*|(|f\<circ\>\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|V|)>|)>=f<around*|(|\<psi\><rsup|-1><around*|(|\<psi\><around*|(|V|)>|)>|)>=f<around*|(|V|)>\<subseteq\>\<bbb-R\>>
      hence we have\ 

      so that by the chain rule [see theorem: <reference|diff chain rule
      higher order class>] we have\ 

      <\equation*>
        \<varphi\>\<circ\>f\<circ\>\<psi\><rsup|-1>:\<varphi\><around*|(|V|)>\<rightarrow\>\<bbb-R\><rsup|1><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Also we have\ 

      <\equation*>
        p\<in\>V<text|, >f<around*|(|p|)>\<in\>\<bbb-R\><text| and
        >f<around*|(|V|)>\<subseteq\>\<bbb-R\>
      </equation*>

      so that by [definition: <reference|manifold smooth mapping>]\ 

      <\equation*>
        f<text| is a smooth mapping between
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>><text|
        and >\<cal-M\><rsup|1><around*|\<langle\>|R,\<cal-T\><rsub|<around*|\|||\|>>,<around*|\<langle\>|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>|\<rangle\>>|\<rangle\>>
      </equation*>

      <item*|<math|\<Leftarrow\>>>As <math|f> is a smooth \ mapping and
      <math|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>> is a smooth
      atlas with <math|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>\<subseteq\><around*|\<langle\>|<around*|{|<around*|(|\<bbb-R\>,\<varphi\>|)>|}>|\<rangle\>>>
      \ we \ we have by [theorem: <reference|manifold smooth mappings
      equivalences (1)>] that\ 

      <\equation*>
        f<text| is continuous>
      </equation*>

      and <math|\<forall\><around*|(|W,\<gamma\>|)>\<in\>\<cal-A\>>

      <\equation*>
        \<varphi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W<big|cap>f<rsup|-1><around*|(|\<bbb-R\>|)>|)>\<rightarrow\>\<bbb-R\><rsup|1><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As <math|f<rsup|-1><around*|(|\<bbb-R\>|)>=M> and <math|W\<subseteq\>M>
      we have that <math|\<gamma\><around*|(|W<big|cap>f<rsup|-1><around*|(|\<bbb-R\>|)>|)>=\<gamma\><around*|(|W|)>>
      which, after substituting this in the above, gives\ 

      <\equation*>
        \<varphi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|1><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      By [example: <reference|diff diffeomorphism between R and R^1>]
      <math|\<varphi\>:\<bbb-R\>\<rightarrow\>\<bbb-R\><rsup|1>> is a
      diffeomorphism of class <math|C<rsup|\<infty\>>> hence
      <math|\<varphi\><rsup|-1>:\<bbb-R\><rsup|1>\<rightarrow\>\<bbb-R\>> is
      of class <math|C<rsup|\<infty\>>>. Using then the chain rule [see
      theorem: <reference|diff chain rule higher order class>] it follows
      that\ 

      <\equation*>
        f\<circ\>\<gamma\><rsup|-1>=\<varphi\><rsup|-1>\<circ\>\<varphi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|1><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As this is true for every <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\>>
      it follows from [theorem: <reference|manifold smooth function>] that\ 

      <\equation*>
        f:M\<rightarrow\>\<bbb-R\><text| is a smooth function on
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
      </equation*>
    </description>
  </proof>

  Smooth mappings between manifolds have similar properties as class
  <math|C<rsup|\<infty\>>> mappings between normed spaces. A first example of
  this is that smootness is a local property.

  <\theorem>
    <label|manifold smooth mappings are local>Let <math|m,n\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N.\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a functions such that

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|\<forall\>p\<in\>M<text|
      >\<exists\>U\<in\>\<cal-T\><rsub|M><text| with >p\<in\>U<text| such
      that >f<rsub|\|U>:U\<rightarrow\>N<text| is a smooth mapping
      >>|<cell|>>|<row|<cell|>|<cell|between
      \<cal-M\><rsup|m><around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|\|M>|)><rsub|\|U>,<around*|\<langle\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|\<rangle\>>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>|<cell|>>>>
    </eqnarray*>

    then\ 

    <\equation*>
      f:M\<rightarrow\>N<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>
    </equation*>
  </theorem>

  <\proof>
    Let <math|p\<in\>M> then by the hypothesis there exist a
    <math|U\<in\>\<cal-T\><rsub|U>> with <math|p\<in\>U> such that
    <math|f<rsub|\|U>:U\<rightarrow\>N> is a smooth mapping between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|M>|)><rsub|\|U>,<around*|\<langle\>|<around*|(|\<cal-A\><rsub|\|M>|)><rsub|\|U>|\<rangle\>>|\<rangle\>>>
    and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.
    Hence by [definition: <reference|manifold smooth mapping>] there exist a
    <math|<around*|(|W,\<gamma\>|)>\<in\><around*|\<langle\>|<around*|\<nobracket\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|)>|\<rangle\>>>
    with <math|p\<in\>W> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
    with <math|f<rsub|\|U><around*|(|p|)>\<in\>V> and
    <math|<rigid|f<rsub|\|U><around*|(|W|)>\<subseteq\>V>> such that

    <\equation>
      <label|eq 23.133>\<psi\>\<circ\>f<rsub|\|U>\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    As <math|<around*|(|W,\<gamma\>|)>\<in\><around*|\<langle\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|\<rangle\>>>
    is a atlas on <math|U> we have that

    <\equation*>
      W\<subseteq\>U
    </equation*>

    Let <math|x\<in\>\<gamma\><around*|(|W|)>> then
    <math|\<gamma\><rsup|-1><around*|(|x|)>\<in\><around*|(|\<gamma\><rsup|-1>|)><around*|(|\<gamma\><around*|(|W|)>|)><below|=|<text|[theorem:
    <reference|function inverse image preimage>]>>W\<subseteq\>U> so that

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\>\<circ\>f<rsub|\|U>\<circ\>\<gamma\><rsup|-1>|)><around*|(|x|)>>|<cell|=>|<cell|\<psi\><around*|(|f<rsub|\|U><around*|(|\<gamma\><rsup|-1><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|\<gamma\><rsup|-1><around*|(|x|)>\<in\>U>>|<cell|\<psi\><around*|(|f<around*|(|\<gamma\><rsup|-1><around*|(|x|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>|)><around*|(|x|)>>>>>
    </eqnarray*>

    which proves that <math|\<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>=\<psi\>\<circ\>f<rsub|\|U>\<circ\>\<gamma\><rsup|-1>>.
    Substituting this result in [eq: <reference|eq 23.133>] proves that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    By [example: <reference|manifold open subset of a differentiable
    manifold>] <math|<around*|\<langle\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|\<rangle\>>\<subseteq\>\<cal-A\><rsub|M>>
    so that <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|M>>, further
    we have as <math|p\<in\>U> that <rigid|<math|f<around*|(|p|)>=f<rsub|\|U><around*|(|p|)>\<in\>V>>
    and <math|f<around*|(|W|)><below|=|W\<subseteq\>U\<wedge\><text|[theorem:
    <reference|function restricted function
    properties>(3)]>>f<rsub|\|U><around*|(|W|)>\<subseteq\>V>. To summarize
    for every <math|p\<in\>M> we found a <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|M>>
    with <math|p\<in\>W>, a <math|<around*|(|V,\<psi\>|)>> with
    <math|f<around*|(|p|)>\<in\>V> and <math|f<around*|(|W|)>\<subseteq\>V>
    such that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Hence, using [definition: <reference|manifold smooth mapping>] it follows
    that\ 

    <\equation*>
      f<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>|\<rangle\>>
    </equation*>
  </proof>

  <\theorem>
    <label|manifold smooth mappings are local (1)>Let
    <math|m,n\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N.\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a smooth mapping between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|\<cal-M\><rsup|m><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    then we have <math|\<forall\>U\<in\>\<cal-T\><rsub|M>> that\ 

    <\equation*>
      f<rsub|\|U>:U\<rightarrow\>N<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|M>|)><rsub|\|U>,<around*|\<langle\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|\<rangle\>>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>
    </equation*>
  </theorem>

  <\proof>
    Let <math|p\<in\>U\<subseteq\>M> then as <math|f> is a smooth mapping
    between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    there exist by [definition: <reference|manifold smooth mapping> a
    <math|<around*|(|W,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> with
    <math|p\<in\>W> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
    with <math|f<around*|(|p|)>\<in\>V> and
    <math|f<around*|(|W|)>\<subseteq\>V> such that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    As <math|U<big|cap>W\<in\>\<cal-T\><rsub|M>> it follows from [lemma:
    <reference|lemma 23.5.10>] that <math|\<varphi\><around*|(|U<big|cap>W|)>>
    is open in <math|\<bbb-R\><rsup|m>>, hence it follows from [corollary:
    <reference|diff class C^n sub-sets>] that\ 

    <\equation>
      <label|eq 23.88.10><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>:\<varphi\><around*|(|U<big|cap>W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    Now <math|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>W|)>|)>=f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>W|)>|)>|)>=f<around*|(|U<big|cap>W|)>\<subseteq\>f<around*|(|W|)>\<subseteq\>V>
    so that

    <\equation*>
      <around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>W|)>|)>\<subseteq\>V
    </equation*>

    Hence we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>>|<cell|=>|<cell|<around*|(|\<psi\>\<circ\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function composition and
      restriction>]>\<wedge\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U<big|cap>W|)>|)>\<subseteq\>V>>|<cell|\<psi\>\<circ\><around*|(|f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function composition and
      restriction>]>\<wedge\>\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|U<big|cap>W|)>|)>\<subseteq\>U>>|<cell|\<psi\>\<circ\><around*|(|f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|\<psi\>\<circ\><around*|(|f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>W>|)><rsup|-1>|)>>>>>
    </eqnarray*>

    which proves that\ 

    <\equation*>
      <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsub|\|\<varphi\><around*|(|U<big|cap>W|)>>=\<psi\>\<circ\>f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>W>|)><rsup|-1>
    </equation*>

    Substituting the above in [eq: <reference|eq 23.88.10>] gives then\ 

    <\equation*>
      \<psi\>\<circ\>f<rsub|\|U>\<circ\><around*|(|\<varphi\><rsub|\|U<big|cap>W>|)><rsup|-1>:\<varphi\><around*|(|U<big|cap>W|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Further we have <math|p\<in\>U,p\<in\>W\<Rightarrow\>p\<in\>U<big|cap>W>,
    <math|f<around*|(|W<big|cap>U|)>\<subseteq\>f<around*|(|U|)>> and by
    [example: <reference|manifold open subset of a differentiable manifold>]
    that <math|<around*|(|U<big|cap>W,\<varphi\><rsub|\|U<big|cap>W>|)>\<in\><around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>\<subseteq\><around*|\<langle\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|\<rangle\>>>.
    As this is true for every <math|p\<in\>U> it follows by [definition:
    <reference|manifold smooth mapping>] that

    <\equation*>
      f<rsub|\|U>:U\<rightarrow\>N<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|U,<around*|(|\<cal-T\><rsub|M>|)><rsub|\|U>,<around*|\<langle\>|<around*|(|\<cal-A\><rsub|M>|)><rsub|\|U>|\<rangle\>>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>
    </equation*>
  </proof>

  We have also a variant of the chain rule for smooth mappings.

  <\theorem>
    <label|manifold smooth mappings chain rule>Let
    <math|m,n,r\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|r><around*|\<langle\>|R,\<cal-T\><rsub|R>,\<cal-A\><rsub|R>|\<rangle\>>>
    a <math|r>-dimensional differentiable manifold, <math|f:M\<rightarrow\>N>
    a smooth mapping between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|\<cal-M\><rsup|m><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    and <math|g:N\<rightarrow\>R> a smooth mapping between
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    and <math|\<cal-M\><rsup|r><around*|\<langle\>|R,\<cal-T\><rsub|R>,\<cal-A\><rsub|R>|\<rangle\>>>
    then\ 

    <\equation*>
      g\<circ\>f:M\<rightarrow\>R<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|r><around*|\<langle\>|R,\<cal-T\><rsub|R>,\<cal-A\><rsub|R>|\<rangle\>>
    </equation*>
  </theorem>

  <\proof>
    Let <math|p\<in\>M>. As <math|f> is a smooth mapping between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|n>|\<rangle\>>>
    there exist by [definition: <reference|manifold smooth mapping>] a
    <math|<around*|(|U<rsub|1>,\<varphi\><rsub|1>|)>\<in\>\<cal-A\><rsub|M>>
    with <math|p\<in\>U<rsub|1>> and a <math|<around*|(|V<rsub|1>,\<psi\><rsub|1>|)>\<in\>\<cal-A\><rsub|N>>
    with <math|f<around*|(|p|)>\<in\>V<rsub|1>> and
    <math|f<around*|(|U<rsub|1>|)>\<subseteq\>V<rsub|1>> such that\ 

    <\equation>
      <label|eq 23.92.12>\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>:\<varphi\><rsub|1><around*|(|U<rsub|1>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class <math|C<rsup|\<infty\>>>>
    </equation>

    As <math|g> is a smooth mapping between
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    and <math|\<cal-M\><rsup|r><around*|\<langle\>|R,\<cal-T\><rsub|R>,\<cal-A\><rsub|R>|\<rangle\>>>there
    exist by [definition: <reference|manifold smooth mapping>] a
    <math|<around*|(|V<rsub|2>,\<psi\><rsub|2>|)>\<in\>\<cal-A\><rsub|N>>
    with <math|f<around*|(|p|)>\<in\>V<rsub|2>> and a
    <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|R>> with
    <math|g<around*|(|f<around*|(|p|)>|)>\<in\>W> and
    <math|g<around*|(|V<rsub|2>|)>\<subseteq\>W> such that\ 

    <\equation>
      <label|eq 23.93.12>\<gamma\>\<circ\>g\<circ\><around*|(|\<psi\><rsub|2>|)><rsup|-1>:\<psi\><rsub|2><around*|(|V<rsub|2>|)>\<rightarrow\>\<bbb-R\><rsup|r><text|
      is of class <math|C<rsup|\<infty\>>>><rsup|>
    </equation>

    Let <math|V=V<rsub|1><big|cap>V<rsub|2>\<in\>\<cal-T\><rsub|N>> and
    <math|U=U<rsub|1><big|cap>f<rsup|-1><around*|(|V|)>>. As <math|f> is a
    smooth mapping it follows from [theorem: <reference|manifold smooth
    mappings are continuous>] that <math|f> is continuous so that
    <math|f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>>. Hence using
    [lemma: <reference|lemma 23.5.10>] it follows that
    <math|<rigid|\<varphi\><rsub|1><around*|(|U|)>\<in\>\<cal-T\><rsub|M>>>
    so that by [corollary: <reference|diff class C^n sub-sets>] together with
    [eq: <reference|eq 23.92.12>]\ 

    <\equation>
      <label|eq 23.94.12><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>:\<varphi\><rsub|1><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    Further we have \ <math|>

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>>|<cell|<below|=|<text|[theorem:
      <reference|function restricted function
      properties>(3)]>>>|<cell|<around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<psi\><rsub|1><around*|(|f<around*|(|<around*|(|\<varphi\><rsub|1>|)><rsup|-1><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<psi\><rsub|1><around*|(|f<around*|(|U|)>|)>>>|<row|<cell|>|<cell|=>|<cell|\<psi\><rsub|1><around*|(|f<around*|(|U<rsub|1><big|cap>f<rsup|-1><around*|(|V|)>|)>|)>>>|<row|<cell|>|<cell|\<subseteq\>>|<cell|\<psi\><rsub|1><around*|(|f<around*|(|f<rsup|-1><around*|(|V|)>|)>|)>>>|<row|<cell|>|<cell|\<subseteq\>>|<cell|\<psi\><rsub|1><around*|(|V|)>>>|<row|<cell|>|<cell|\<subseteq\>>|<cell|\<psi\><rsub|1><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>>>>>
    </eqnarray*>

    so that\ 

    <\equation>
      <label|eq 23.96.12><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>\<subseteq\>\<psi\><rsub|1><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>
    </equation>

    As <math|\<cal-A\><rsub|N>> is a smooth atlas and
    <math|<around*|(|V<rsub|1>,\<psi\><rsub|1>|)>,<around*|(|V<rsub|2>,\<psi\><rsub|2>|)>\<in\>\<cal-A\><rsub|N>>
    <math|<around*|(|V<rsub|1>,\<psi\><rsub|1>|)>> it follows that
    <math|<around*|(|V<rsub|1>,\<psi\><rsub|1>|)>> is compatible with
    <math|<around*|(|V<rsub|2>,\<psi\><rsub|2>|)>>. Hence we have that
    <math|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>:\<psi\><rsub|1><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>\<rightarrow\>\<psi\><rsub|2><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>=\<varphi\><rsub|2><around*|(|V|)>>
    is a diffeomorphism of class <math|C<rsup|\<infty\>>>. Hence we have that

    <\equation>
      <label|eq 23.97.12>\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>:\<psi\><rsub|1><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class >C<rsup|\<infty\>><text| and
      ><around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)><around*|(|\<psi\><rsub|1><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>|)>=\<psi\><rsub|2><around*|(|V|)>
    </equation>

    Using now the chain rule [see theorem: <reference|diff chain rule higher
    order class>] on [eqs: <reference|eq 23.94.12>, <reference|eq 23.96.12>
    and <reference|eq 23.97.12>] gives

    <\equation>
      <label|eq 23.98.12>\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>\<circ\><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>:\<varphi\><rsub|1><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
      is of class <math|C<rsup|\<infty\>>>>
    </equation>

    Now\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>>|<cell|=>|<cell|>>|<row|<cell|<around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)><around*|(|<around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>|)>>|<cell|<below|\<subseteq\>|<text|[eq:
      <reference|eq 23.96.12>]>>>|<cell|>>|<row|<cell|<around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)><around*|(|\<psi\><rsub|1><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>|)>>|<cell|<below|=|<text|[eq:
      <reference|eq 23.97.12>]>>>|<cell|>>|<row|<cell|\<psi\><rsub|2><around*|(|V|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><rsub|2><around*|(|V<rsub|1><big|cap>V<rsub|2>|)>>|<cell|\<subseteq\>>|<cell|>>|<row|<cell|\<psi\><rsub|2><around*|(|V<rsub|2>|)>>|<cell|>|<cell|>>>>
    </eqnarray*>

    so that\ 

    <\equation>
      <label|eq 23.99.12>\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>\<circ\><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>\<subseteq\>\<psi\><rsub|2><around*|(|V<rsub|2>|)>
    </equation>

    Using [eqs: <reference|eq 23.93.12>, <reference|eq 23.98.12> and
    <reference|eq 23.99.12>] allows use to apply the chain rule [see theorem:
    <reference|diff chain rule higher order class>] proving that\ 

    <\equation>
      <label|eq 23.100.12><around*|(|\<gamma\>\<circ\>g\<circ\><around*|(|\<psi\><rsub|2>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>:\<varphi\><rsub|1><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|r><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    Consider now <math|<around*|(|U,<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)>>
    then by [theorem: <reference|manifold maximum atlas and sub charts>]

    <\equation>
      <label|eq 23.101.12><around*|(|U,<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)>\<in\>\<cal-A\><rsub|m>
    </equation>

    Further we have

    <\equation*>
      <around*|(|f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>=f<around*|(|<around*|(|<around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>|)>=f<around*|(|U|)>=f<around*|(|U<rsub|1><big|cap>f<rsup|-1><around*|(|V|)>|)>\<subseteq\>f<around*|(|f<rsup|-1><around*|(|V|)>|)>\<subseteq\>V\<subseteq\>V<rsub|1>
    </equation*>

    so that\ 

    <\equation>
      <label|eq 23.102.12><around*|(|f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>\<subseteq\>V<rsub|1>=dom<around*|(|\<psi\><rsub|1>|)>
    </equation>

    Hence

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>>|<cell|=>|<cell|<around*|(|\<psi\><rsub|1>\<circ\><around*|(|f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function composition and restriction>]>\<wedge\><text|[eq:
      <reference|eq 23.102.12>]>>>|<cell|\<psi\><rsub|1>\<circ\><around*|(|f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>>>|<row|<cell|>|<cell|<below|<below|=|<around*|(|<around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><around*|(|\<varphi\><rsub|1><around*|(|U|)>|)>\<subseteq\>M=dom<around*|(|f|)>\<wedge\><text|[eq:
      <reference|eq 23.102.12>]>>|>>|<cell|\<psi\><rsub|1>\<circ\><around*|(|f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>>>>>
    </eqnarray*>

    proving that\ 

    <\equation>
      <label|eq 23.103.12><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>=\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>
    </equation>

    Hence we have that

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|\<gamma\>\<circ\>g\<circ\><around*|(|\<psi\><rsub|2>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|\<varphi\><rsub|1>|)><rsup|-1>|)><rsub|\|\<varphi\><rsub|1><around*|(|U|)>>>|<cell|<below|=|<text|[eq:
      <reference|eq 23.103.12>]>>>|<cell|>>|<row|<cell|<around*|(|\<gamma\>\<circ\>g\<circ\><around*|(|\<psi\><rsub|2>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|2>\<circ\><around*|(|\<psi\><rsub|1>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\><rsub|1>\<circ\>f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>|)>>|<cell|=>|<cell|>>|<row|<cell|\<gamma\>\<circ\>g\<circ\><around*|(|<around*|(|\<psi\><rsub|2>|)><rsup|-1>\<circ\>\<psi\><rsub|2>|)>\<circ\><around*|(|<around*|(|\<psi\><rsub|1>|)><rsup|-1>\<circ\>\<psi\><rsub|1>|)>\<circ\>f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>>|<cell|=>|<cell|>>|<row|<cell|\<gamma\>\<circ\>g\<circ\>f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>>|<cell|>|<cell|>>>>
    </eqnarray*>

    Substituting the above in [eq: <reference|eq 23.100.12>] proves that

    <\equation>
      <label|eq 23.104.12>\<gamma\>\<circ\>g\<circ\>f\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>:\<varphi\><rsub|1><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|r<text|>><text|
      is of class >C<rsup|\<infty\>>
    </equation>

    Further we have <math|f<around*|(|p|)>\<in\>V<rsub|1>\<wedge\>f<around*|(|p|)>\<in\>V<rsub|2>\<Rightarrow\>f<around*|(|p|)>\<in\>V<rsub|1><big|cap>V<rsub|2>=V>
    so that <math|p\<in\>f<rsup|-1><around*|(|V|)>>, hence, as
    <math|p\<in\>U<rsub|1>>, it follows that

    <\equation>
      <label|eq 23.104.13>p\<in\>U<rsub|1><big|cap>f<rsup|-1><around*|(|V|)>=U
    </equation>

    also we have

    <\equation>
      <label|eq 23.105.13><around*|(|g\<circ\>f|)><around*|(|p|)>=g<around*|(|f<around*|(|p|)>|)>\<in\>W
    </equation>

    finally <math|<around*|(|g\<circ\>f|)><around*|(|U|)>=g<around*|(|f<around*|(|U|)>|)>=g<around*|(|f<around*|(|U<rsub|1><big|cap>f<rsup|-1><around*|(|V|)>|)>|)>\<subseteq\>g<around*|(|f<around*|(|f<rsup|-1><around*|(|V|)>|)>|)>\<subseteq\>g<around*|(|V|)>\<subseteq\>g<around*|(|V<rsub|2>|)>\<subseteq\>W>
    which proves that\ 

    <\equation>
      <label|eq 23.106.13><around*|(|g\<circ\>f|)><around*|(|U|)>\<subseteq\>W
    </equation>

    To summarize [eqs: <reference|eq 23.101.12>, <reference|eq 23.104.12>,
    <reference|eq 23.104.13>, <reference|eq 23.105.13>, <reference|eq
    23.106.13>] we have found for every <math|p\<in\>M> a
    <math|<rigid|<around*|(|U,<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)>\<in\>\<cal-A\><rsub|M>>>
    and a <math|<around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|R>> with
    <math|p\<in\>U>, <math|<around*|(|g\<circ\>f|)><around*|(|p|)>\<in\>W>
    and <math|<around*|(|g\<circ\>f|)><around*|(|U|)>\<subseteq\>W> such that\ 

    <\equation*>
      \<gamma\>\<circ\><around*|(|g\<circ\>f|)>\<circ\><around*|(|<around*|(|\<varphi\><rsub|1>|)><rsub|\|U>|)><rsup|-1>:\<varphi\><rsub|1><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|r<text|>><text|
      is of class >C<rsup|\<infty\>>
    </equation*>

    Hence we have by [definition: <reference|manifold smooth mapping>] that\ 

    <\equation*>
      g\<circ\>f<text| is a smooth mapping between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|r><around*|\<langle\>|R,\<cal-T\><rsub|R>,\<cal-A\><rsub|R>|\<rangle\>>
    </equation*>
  </proof>

  <subsection|Smooth diffeomorphism between manifolds>

  We extend now the concept of diffeomorphisms between normed spaces to
  diffeomorphisms between manifolds.

  <\definition>
    <label|manifold diffeomorphism><index|<math|C<rsup|q>> diffeomorphism>Let
    <math|m,n\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    a <math|n>-dimensional differentiable manifold then a mapping
    <math|<rigid|f:M\<rightarrow\>N>> is a smooth diffeomorphism between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
    iff\ 

    <\enumerate>
      <item><math|f:M\<rightarrow\>N> is a bijection.

      <item><math|f:M\<rightarrow\>N> is a smooth mapping betweem
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.

      <item><math|f<rsup|-1>:N\<rightarrow\>M> is a smooth mapping between
      <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
      and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>.
    </enumerate>
  </definition>

  <\definition>
    <label|manifold diffeomorphic manifolds>Let <math|m,n\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    a <math|n>-dimensional differentiable manifold then
    <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>>
    and <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    are diffeomorphic if there exist a smooth diffeomorphism
    <math|f:M\<rightarrow\>N> between <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>>
    and <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>.
  </definition>

  We have now the following equivalences\ 

  <\theorem>
    <label|manifold diffeomorphism equivalences>Let
    <math|m,n\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> s function then we have the following
    equivalences:\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|f:M\<rightarrow\>N<text| is a smooth
      diffeomorphism between >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|f<rsup|-1>:N\<rightarrow\>M<text|
      is a smooth diffeomorphism between >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>><text|
      and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \;

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|f> is a smooth diffeomorphism
      between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
      we have that:\ 

      <\enumerate>
        <item><math|f:M\<rightarrow\>N> is a bijection so that by [theorem:
        <reference|function bijection and inverse>]
        <math|f<rsup|-1>:N\<rightarrow\>M> is a bijection.

        <item><math|f<rsup|-1>:N\<rightarrow\>M> is a smooth mapping between
        <math|\<cal-M\><rsup|n><around*|\<langle\>|M,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
        and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>.

        <item><math|<around*|(|f<rsup|-1>|)><rsup|-1><below|=|<text|[theorem:
        <reference|function inverse of a bijection is
        unique>]>>f:M\<rightarrow\>N> is a \ smooth mapping between
        <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
        and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.
      </enumerate>

      so that by definition <math|f<rsup|-1>> is a smooth diffeomorphism
      between <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
      and <math|<rigid|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>>.

      <item*|<math|\<Leftarrow\>>>As <math|f<rsup|-1>> is a smooth
      diffeomorphism between <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
      and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      we have that:

      <\enumerate>
        <item><math|f<rsup|-1>:N\<rightarrow\>M> is a bijection so that by
        [theorem: <reference|function bijection and inverse>]

        <\equation*>
          f<below|=|<text|[theorem: <reference|function inverse of a
          bijection is unique>]>><around*|(|f<rsup|-1>|)><rsup|-1>:M\<rightarrow\>N
        </equation*>

        is a bijection.

        <item>Then <math|f<below|=|<text|[theorem: <reference|function
        inverse of a bijection is unique>]>><around*|(|f<rsup|-1>|)><rsup|-1>:M\<rightarrow\>N>
        is a \ smooth mapping between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
        and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>.

        <item>Then <math|f<rsup|-1>:V\<rightarrow\>X> is a \ smooth mapping
        between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
        and <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>.
      </enumerate>

      so that definition <math|f> is a smooth diffeomorphism between
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      and <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>.
    </description>
  </proof>

  Just as a diffeomorphism between normed spaces is a homeomorphism [see
  theorem: <reference|diff diffeomorphism is a homeomorphism>] a
  diffeomorphism between differentiable manifolds is also a homeomorphism.

  <\theorem>
    <label|manifold diffeomorphism is a homeomorphism>Let
    <math|m,n\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a smooth diffeomorphism between
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    then <math|f:M\<rightarrow\>N> is a homeomorphism.
  </theorem>

  <\proof>
    As <math|f:M\<rightarrow\>N> is a diffeomorphism we have by definition
    that <math|f:M\<rightarrow\>N> is a bijection and
    <math|<rigid|f:M\<rightarrow\>N>> and <math|f<rsup|-1>:N\<rightarrow\>M>
    are smooth mappings. By [theorem: <reference|manifold smooth mappings are
    continuous>] it follows then that <math|<rigid|f:M\<rightarrow\>N>> and
    <math|f<rsup|-1>:N\<rightarrow\>M> are continuous. So by [definition:
    <reference|continuity homeomorphism>] <math|f> is a homeomorphism.
  </proof>

  We construct now a equivalent definition of smooth diffeomorphisms between
  differentiable manifolds. First we need a lemma about bijections and
  injections

  <\lemma>
    <label|lemma 23.91>Let <math|X,Y,M,N> be sets, <math|U\<subseteq\>M>,
    <math|V\<subseteq\>N>, <math|f:M\<rightarrow\>N> a bijection with
    <math|f<around*|(|U|)>\<subseteq\>V>,
    <rigid|<math|\<varphi\>:U\<rightarrow\>X>> a injection and
    <math|\<psi\>:V\<rightarrow\>Y> a injection then

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|>
    </equation*>

    is a bijection with inverse\ 

    <\equation*>
      <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<varphi\><around*|(|U|)>
    </equation*>
  </lemma>

  <\proof>
    As <math|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)><below|=|<text|[theorem:
    <reference|function inverse image preimage>]>>U\<subseteq\>M>,
    <math|\<varphi\>> is a injection and <math|f> is a injection [because
    <math|f> is a bijection], it follows from [theorem: <reference|function
    composition injectivity, surjectivity and bijectivity>(1)] that
    <math|f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>N>
    is a injection. Further we have that <math|<around*|(|f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>=f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>|)>=f<around*|(|U|)>\<subseteq\>V>
    so that, as <math|\<psi\>> is a injection, it follows from [theorem:
    <reference|function composition injectivity, surjectivity and
    bijectivity>(1)] again that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>Y<text|
      is a injection>
    </equation*>

    Further we have that\ 

    <\equation*>
      <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>=\<psi\><around*|(|f<around*|(|<around*|(|\<varphi\><rsup|-1>|)><around*|(|\<varphi\><around*|(|U|)>|)>|)>|)>=\<psi\><around*|(|f<around*|(|U|)>|)>
    </equation*>

    so that\ 

    <\equation>
      <label|eq 23.117.14>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
      is a bijection>
    </equation>

    As <math|\<psi\>> is injective and <math|f<around*|(|U|)>\<subseteq\>V>
    we have that

    <\equation*>
      \<psi\><rsub|\|f<around*|(|U|)>>:f<around*|(|U|)>\<rightarrow\>\<psi\><rsub|\|f<around*|(|U|)>><around*|(|f<around*|(|U|)>|)><below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>\<psi\><around*|(|f<around*|(|U|)>|)><text| is a
      bijection>
    </equation*>

    with inverse

    <\equation*>
      <around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>f<around*|(|U|)>
    </equation*>

    Given that <math|f<rsup|-1>:N\<rightarrow\>M> is a bijection hence
    injective and <math|f<around*|(|U|)>\<subseteq\>N> it follows from the
    above by \ [theorem: <reference|function composition injectivity,
    surjectivity and bijectivity>] that

    <\equation>
      <label|eq 23.151>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>M<text|
      is a injection>
    </equation>

    Now

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>|)><around*|(|\<psi\><around*|(|f<around*|(|U|)>|)>|)>>|<cell|=>|<cell|<around*|(|f<rsup|-1>|)><around*|(|<around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1><around*|(|\<psi\><around*|(|f<around*|(|U|)>|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|<around*|(|f<rsup|-1>|)><around*|(|\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|f<around*|(|U|)>|)>><around*|(|\<psi\><around*|(|f<around*|(|U|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function restricted function
      properties>]>>>|<cell|<around*|(|f<rsup|-1>|)><around*|(|<around*|(|\<psi\><rsup|-1>|)><around*|(|\<psi\><around*|(|f<around*|(|U|)>|)>|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>>|<cell|<around*|(|f<rsup|-1>|)><around*|(|f<around*|(|U|)>|)>>>|<row|<cell|>|<cell|<below|=|<text|[theorem:
      <reference|function inverse image preimage>]>>>|<cell|U<eq-number><label|eq
      23.118.14>>>>>
    </eqnarray*>

    As <math|\<varphi\>:U\<rightarrow\>X> is injective it follows from [eqs:
    <reference|eq 23.151>, <reference|eq 23.118.14>] by [theorem:
    <reference|function composition injectivity, surjectivity and
    bijectivity>] that

    <\equation*>
      \<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>X<text|
      is a injection>
    </equation*>

    Further\ 

    <\equation*>
      <around*|(|\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>|)><around*|(|\<psi\><around*|(|f<around*|(|U|)>|)>|)>=\<varphi\><around*|(|<around*|(|f<rsup|-1>|)><around*|(|<around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1><around*|(|\<psi\><around*|(|f<around*|(|U|)>|)>|)>|)>|)><below|=|<text|[eq:
      <reference|eq 23.118.14>]>>\<varphi\><around*|(|U|)>
    </equation*>

    so that\ 

    <\equation*>
      \<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>*|)>\<rightarrow\>\<varphi\><around*|(|U|)><text|
      is a bijection>
    </equation*>

    Let <math|x\<in\>\<varphi\><around*|(|U|)>> then

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|>>|<row|<cell|\<varphi\><around*|(|f<rsup|-1><around*|(|<around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1><around*|(|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>|)>|)>|)>>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|>>|<row|<cell|\<varphi\><around*|(|f<rsup|-1><around*|(|<around*|(|\<psi\><rsup|-1>|)><rsup|><rsub|\|\<psi\><around*|(|f<around*|(|U|)>|)>><around*|(|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<varphi\><around*|(|f<rsup|-1><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<varphi\><around*|(|\<varphi\><rsup|-1><around*|(|x|)>|)>>|<cell|=>|<cell|>>|<row|<cell|x>|<cell|<below|=|x\<in\>\<varphi\><around*|(|U|)>>>|<cell|>>|<row|<cell|Id<rsub|\<varphi\><around*|(|U|)>>>|<cell|>|<cell|>>>>
    </eqnarray*>

    which proves that\ 

    <\equation>
      <label|eq 23.119.14><around*|(|\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>|)>\<circ\><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>=Id<rsub|\<varphi\><around*|(|U|)>>
    </equation>

    Likewise for <math|x\<in\>\<psi\><around*|(|f<around*|(|U|)>|)>> we have
    that\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|(|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>\<circ\><around*|(|\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>|)>|)><around*|(|x|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|f<rsup|-1><around*|(|<around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1><around*|(|x|)>|)>|)>|)>|)>|)>>|<cell|<below|=|<text|[theorem:
      <reference|function inverse and restriction>]>>>|<cell|>>|<row|<cell|\<psi\><around*|(|f<around*|(|\<varphi\><rsup|-1><around*|(|\<varphi\><around*|(|f<rsup|-1><around*|(|<around*|(|\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|f<around*|(|U|)>|)>><around*|(|x|)>|)>|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|f<around*|(|f<rsup|-1><around*|(|<around*|(|\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|f<around*|(|U|)>|)>><around*|(|x|)>|)>|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|<around*|(|\<psi\><rsup|-1>|)><rsub|\|\<psi\><around*|(|f<around*|(|U|)>|)>><around*|(|x|)>|)>>|<cell|=>|<cell|>>|<row|<cell|\<psi\><around*|(|\<psi\><rsup|-1><around*|(|x|)>|)>>|<cell|=>|<cell|>>|<row|<cell|x>|<cell|=>|<cell|>>|<row|<cell|Id<rsub|\<psi\><around*|(|f<around*|(|U|)>|)>><around*|(|x|)>>|<cell|>|<cell|>>>>
    </eqnarray*>

    Which proves that\ 

    <\equation>
      <label|eq 23.120.14><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)>\<circ\><around*|(|\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>|)>=Id<rsub|\<psi\><around*|(|f<around*|(|U|)>|)>>
    </equation>

    Combining [eqs: <reference|eq 23.119.14>,<reference|eq 23.120.14>] proves
    that\ 

    <\equation*>
      <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>
    </equation*>
  </proof>

  <\theorem>
    <label|manifold diffeomorphism equivalence>Let <math|n,m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a mapping then we have\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|>|<cell|f:M\<rightarrow\>N<text| is a smooth
      diffeomorphism between >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|f<text|
      is a homeomorphism>>|<cell|>>|<row|<cell|>|<cell|and>|<cell|>>|<row|<cell|>|<cell|<text|<math|\<forall\>p\<in\>M>
      >\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M> with
      p\<in\>U,\<exists\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N><text|
      with >f<around*|(|p|)>\<in\>V<text| and
      >f<around*|(|U|)>\<subseteq\>V>|<cell|>>|<row|<cell|>|<cell|such
      that>|<cell|>>|<row|<cell|>|<cell|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|f:M\<rightarrow\>N> is a smooth
      diffeomorphism between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
      and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
      it follows from [theorem: <reference|manifold diffeomorphism is a
      homeomorphism>] that\ 

      <\equation>
        <label|eq 23.121.16>f:M\<rightarrow\>N<text| is a homeomorphism>
      </equation>

      and by [definition: <reference|manifold diffeomorphism>] that\ 

      <\equation>
        <label|eq 23.122.16>f:M\<rightarrow\>N<text| is a bijection >
      </equation>

      and

      <\equation>
        <label|eq 23.132.14>f:M\<rightarrow\>N<text| is a smooth mapping
        and><text|>f<rsup|-1>:N\<rightarrow\>M<text| is a smooth mapping >
      </equation>

      Let <math|p\<in\>M> then as <math|f:M\<rightarrow\>N> is a smooth
      mapping we have by [definition: <reference|manifold smooth mapping>]
      that there exist a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>
      with <math|p\<in\>U> and a <math|<around*|(|V,\<psi\>|)>> with
      <math|f<around*|(|p|)>\<in\>V> and <math|f<around*|(|U|)>\<subseteq\>V>
      such that

      <\equation>
        <label|eq 23.133.14>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Using [lemma: <reference|lemma 23.91>] we have that

      <\equation>
        <label|eq 23.134.14>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f*<around*|(|U|)>|)><text|
        is a bijection >
      </equation>

      with inverse\ 

      <\equation>
        <label|eq 23.135.14><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<varphi\><around*|(|U|)>
      </equation>

      As <math|f> is a homeomorphism [see eq: <reference|eq 23.121.16>]
      <math|f<around*|(|U|)>\<in\>\<cal-T\><rsub|N>> so that by [theorem:
      <reference|manifold maximum atlas and sub charts>]

      <\equation*>
        <rigid|<around*|(|f<around*|(|U|)>,\<psi\><rsub|\|f<around*|(|U|)>>|)><below|=|f<around*|(|U|)>\<subseteq\>V><around*|(|V<big|cap>f<around*|(|U|)>,\<psi\><rsub|V<big|cap>f<around*|(|U|)>>|)>\<in\>\<cal-A\><rsub|N>>
      </equation*>

      Now <math|f<rsup|-1>:N\<rightarrow\>M> is a smooth mapping [see eq:
      <reference|eq 23.132.14>], <math|<around*|(|f<rsup|-1>|)><around*|(|f<around*|(|U|)>|)><below|=|<text|[eq:
      <reference|function inverse image preimage>]>>U>, <math|f<rsup|-1>> is
      continuous [see eq: <reference|eq 23.121.16>],
      <math|<around*|(|f<around*|(|U|)>,\<psi\><rsub|\|f<around*|(|U|)>>|)>\<in\>\<cal-A\><rsub|N>>
      \ and <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|N>> so that
      it follows from [theorem: <reference|manifold smooth mappings
      equivalences>] that\ 

      <\equation*>
        \<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      After substituting [eq: <reference|eq 23.135.14>] in the above it
      follows that\ 

      <\equation>
        <label|eq 23.136.14><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<varphi\><around*|(|U|)><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Finally we have by [definition: <reference|diff diffeomorphism>] and
      [eq: <reference|eq 23.133.14>, <reference|eq 23.134.14>, <reference|eq
      23.136.14>] that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      <item*|<math|\<Leftarrow\>>>By the hypothesis\ 

      <\equation*>
        f:M\<rightarrow\>N<text| is a homeomorphism>
      </equation*>

      so that

      <\equation>
        <label|eq 23.128.15>f:M\<rightarrow\>N<text| is a bijection>
      </equation>

      Let <math|p\<in\>M> then by the hypothesis there exist a
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> with
      <math|p\<in\>U> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V> and
      <math|f<around*|(|U|)>\<subseteq\>V> such that\ 

      <\equation*>
        f<around*|(|U|)>\<subseteq\>V<text| and
        >\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      Hence we have by [definition: <reference|diff diffeomorphism>] that\ 

      <\equation>
        <text| ><label|eq 23.128.14>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      and\ 

      <\equation>
        <label|eq 23.129.14><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      So for every <math|p\<in\>M> we found a
      <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> and a
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> such that
      <math|p\<in\>U>, <math|f<around*|(|p|)>\<in\>V>,
      <math|f<around*|(|U|)>\<subseteq\>V> and
      <math|><math|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>> is of class
      <math|C<rsup|\<infty\>>> [see eq: <reference|eq 23.128.14>]. Hence it
      follows from [definition: <reference|manifold smooth mapping>] that\ 

      <\equation>
        <label|eq 23.130.14>f:M\<rightarrow\>N<text| is a smooth mapping>
      </equation>

      Using [lemma: <reference|lemma 23.91>] we have that
      <math|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>>
      which combined with [eq: <reference|eq 23.129.14>] proves that

      <\equation>
        <label|eq 23.132.17>\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      As <math|f> is a homeomorphism <math|f<around*|(|U|)>\<in\>\<cal-T\><rsub|N>>
      and <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> is follows
      from [theorem: <reference|manifold maximum atlas and sub charts>] that

      <\equation*>
        <around*|(|f<around*|(|U|)>,\<psi\><rsub|\|f<around*|(|U|)>>|)><below|=|f<around*|(|U|)>\<subseteq\>V><around*|(|V<big|cap>f<around*|(|U|)>,\<psi\><rsub|\|V<big|cap>f<rsup|-1><around*|(|U|)>>|)>\<in\>\<cal-A\><rsub|N>
      </equation*>

      further we have <math|f<around*|(|p|)><below|\<in\>|p\<in\>U>f<around*|(|U|)>>,
      <math|f<rsup|-1><around*|(|f<around*|(|p|)>|)>=p\<in\>U>,
      <math|<around*|(|f<rsup|-1>|)><around*|(|f<around*|(|U|)>|)><below|=|<text|[function:
      <reference|function inverse image preimage>]>>U> and
      <math|<rigid|\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>>>
      is of class <math|C<rsup|\<infty\>>> [see: eq: <reference|eq
      23.132.17>]. As this is true for every <math|p\<in\>M> we have by
      [definition: <reference|manifold smooth mapping>] that

      <\equation>
        <label|eq 23.133.15>f<rsup|-1>:N\<rightarrow\>M<text| is a
        >C<rsup|\<infty\>><text| mapping>
      </equation>

      Finally using [eqs: <reference|eq 23.128.15>, <reference|eq 23.130.14>,
      <reference|eq 23.133.15>] it follows by [definition:
      <reference|manifold diffeomorphism>] that\ 

      <\equation*>
        f:M\<rightarrow\>N<text| is a smooth manifold between
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
        and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>
      </equation*>
    </description>
  </proof>

  <\theorem>
    <label|manifold diffeomorphism equivalence (1)>Let
    <math|n,m\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold,
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    a <math|n>-dimensional differentiable manifold and
    <math|f:M\<rightarrow\>N> a mapping then we have

    <\eqnarray*>
      <tformat|<twith|table-hmode|auto>|<table|<row|<cell|>|<cell|f:M\<rightarrow\>N<text|
      is a smooth diffeomorphism between >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>|<cell|>>|<row|<cell|>|<cell|\<Updownarrow\>>|<cell|>>|<row|<cell|>|<cell|f<text|
      is a homeomorphism>>|<cell|>>|<row|<cell|>|<cell|and>|<cell|>>|<row|<cell|>|<cell|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>,\<forall\><around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N><text|
      with <math|f<around*|(|U|)>\<subseteq\>V>>>|<cell|>>|<row|<cell|>|<cell|<text|we
      have that>>|<cell|>>|<row|<cell|>|<cell|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>>|<cell|>>>>
    </eqnarray*>
  </theorem>

  <\proof>
    \ 

    <\description>
      <item*|<math|\<Rightarrow\>>>As <math|f:M\<rightarrow\>N> is a smooth
      diffeomorphism between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|)>>
      and <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>
      we have that\ 

      <\equation>
        <label|eq 23.134.16>f:M\<rightarrow\>N<text| is a bijection >
      </equation>

      <\equation>
        <label|eq 23.135.16>f:M\<rightarrow\>N<text| is a smooth mapping and
        >f<rsup|-1>:N\<rightarrow\>M<text| is a smooth mapping>
      </equation>

      Further using [theorem: <reference|manifold diffeomorphism is a
      homeomorphism>] it follows that\ 

      <\equation>
        <label|eq 23.136.16>f:M\<rightarrow\>N<text| is a homeomorphism>
      </equation>

      Let <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>> with
      <math|f<around*|(|U|)>\<subseteq\>V> then using [theorem:
      <reference|manifold smooth mappings equivalences>] on [eq:
      <reference|eq 23.135.16>] it follows that\ 

      <\equation>
        <label|eq 23.137.16>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<bbb-R\><rsup|n><text|
        is of class >C<rsup|\<infty\>>
      </equation>

      Further using [lemma: <reference|lemma 23.91>] it follows that\ 

      <\equation>
        <label|eq 23.138.16>\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
        is a bijection >
      </equation>

      with inverse\ 

      <\equation>
        <label|eq 23.139.16><around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<varphi\><around*|(|U|)>
      </equation>

      As <math|f> is a homeomorphism [see eq: <reference|eq 23.136.16>]
      <math|f<around*|(|U|)>\<in\>\<cal-T\><rsub|N>> so that by [theorem:
      <reference|manifold maximum atlas and sub charts>]\ 

      <\equation*>
        <around*|(|f<around*|(|U|)>,\<psi\><rsub|\|f<around*|(|U|)>>|)><below|=|f<around*|(|U|)>\<subseteq\>V><around*|(|V<big|cap>f<around*|(|U|)>,\<varphi\><rsub|\|V<big|cap>f<around*|(|U|)>>|)>\<in\>\<cal-A\><rsub|N>
      </equation*>

      Using the fact that <math|f<rsup|-1>:N\<rightarrow\>M> is a smooth
      mapping [see eq: <reference|eq 23.135.16>],
      <math|<around*|(|U.\<varphi\>|)>\<in\>\<cal-A\><rsub|M>>,
      <math|<rigid|<around*|(|f<around*|(|U|)>,\<psi\><rsub|\|f<around*|(|U|)>>|)>\<in\>\<cal-A\><rsub|N>>>
      and <math|<around*|(|f<rsup|-1>|)><around*|(|f<around*|(|U|)>|)>=U> it
      follows from [theorem: <reference|manifold smooth mappings
      equivalences>] that

      <\equation*>
        \<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      As by [eq: <reference|eq 23.139.16>]
      <math|<around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>=\<varphi\>\<circ\>f<rsup|-1>\<circ\><around*|(|\<psi\><rsub|\|f<around*|(|U|)>>|)><rsup|-1>>
      it follows that\ 

      <\equation*>
        <around*|(|\<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>|)><rsup|-1>:\<psi\><around*|(|f<around*|(|U|)>|)>\<rightarrow\>\<bbb-R\><rsup|m><text|
        is of class >C<rsup|\<infty\>>
      </equation*>

      Combining the above with [eqs: <reference|eq 23.137.16>, <reference|eq
      23.138.16>] proves by [definition: <reference|diff diffeomorphism>]
      that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      <item*|<math|\<Leftarrow\>>>Let <math|p\<in\>M> then
      <math|f<around*|(|p|)>\<in\>N> so that, as <math|\<cal-A\><rsub|M>> is
      a smooth atlas on <math|<around*|\<langle\>|M,\<cal-T\><rsub|M>|\<rangle\>>>
      and <math|\<cal-A\><rsub|N>> is a smooth atlas on
      <math|<around*|\<langle\>|N,\<cal-T\><rsub|N>|\<rangle\>>> there exist
      a <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> with
      <math|p\<in\>U> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
      with <math|f<around*|(|p|)>\<in\>V>. As <math|f> is assumed to be a
      homeomorphism <math|f<rsup|-1><around*|(|V|)>\<in\>\<cal-T\><rsub|M>>
      so that by [theorem: <reference|manifold maximum atlas and sub charts>]

      <\equation*>
        <around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>,\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)>\<in\>\<cal-A\><rsub|M>
      </equation*>

      Let <math|<around*|(|W,\<gamma\>|)>=<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>,\<varphi\><rsub|\|U<big|cap>f<rsup|-1><around*|(|V|)>>|)>>
      then as <math|f<around*|(|p|)>\<in\>V\<Rightarrow\>p\<in\>f<rsup|-1><around*|(|V|)><below|\<Rightarrow\>|p\<in\>U>p\<in\>U<big|cap>f<rsup|-1><around*|(|V|)>>
      and <math|f<around*|(|U<big|cap>f<rsup|-1><around*|(|V|)>|)>\<subseteq\>f<around*|(|f<rsup|-1><around*|(|V|)>|)>\<subseteq\>V>
      so that

      <\equation*>
        <around*|(|W,\<gamma\>|)>\<in\>\<cal-A\><rsub|M><text|,
        >p\<in\>W<text| and >f<around*|(|W|)>\<subseteq\>V
      </equation*>

      Further we have by the hypothesis that\ 

      <\equation*>
        \<psi\>\<circ\>f\<circ\>\<gamma\><rsup|-1>:\<gamma\><around*|(|W|)>\<rightarrow\>\<psi\><around*|(|f<around*|(|W|)>|)><text|
        is a diffeomorphism of class >C<rsup|\<infty\>>
      </equation*>

      As this is true for every <math|p\<in\>M> it follows from [theorem:
      <reference|manifold diffeomorphism equivalence>] that

      <\equation*>
        f:M\<rightarrow\>N<text| is a smooth diffeomorphism between
        >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
        and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>
      </equation*>
    </description>
  </proof>

  We have now the following examples of smooth diffeomorphisms between
  differentiable manifolds.

  <\example>
    <label|manifold identity is a diffeomorphism>Let <math|m\<in\>\<bbb-N\>>
    and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold then the identity mapping\ 

    <\equation*>
      Id<rsub|M>:M\<rightarrow\>M
    </equation*>

    is a smooth diffeomorphism between <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    and\ 
  </example>

  <\proof>
    First we have that trivially\ 

    <\equation*>
      Id<rsub|M>:M\<rightarrow\>M<text| is a bijection with
      >Id<rsub|M>=<around*|(|Id<rsub|M>|)><rsup|-1>
    </equation*>

    and by [example: <reference|manifold identity is a smooth mapping>] we
    have that\ 

    <\equation*>
      <around*|(|Id<rsub|M>|)><rsup|-1>=Id<rsub|M>:M\<rightarrow\>M<text| is
      a smooth mapping between >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>><text|
      and >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
    </equation*>

    Which proves by [definition: <reference|manifold diffeomorphism>]\ 

    <\equation*>
      Id<rsub|M>:M\<rightarrow\>M<text| is a smooth diffeomorphism between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>><text|
      and >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>
    </equation*>
  </proof>

  TODO

  <\example>
    <label|manifold chart and diffeomorphism>Let <math|m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|(|M,\<cal-T\>,\<cal-A\>|)>> a
    <math|m>-dimensional differentiable manifold and
    <math|<rigid|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>> then\ 

    <\equation*>
      \<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>
    </equation*>

    is a smooth diffeomorphism between

    <\equation*>
      \<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>><text|
      and >\<cal-M\><rsup|m><around*|\<langle\>|\<varphi\><around*|(|U|)>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|m>>|)><rsub|\|\<varphi\><around*|(|U|)>>,<around*|\<langle\>|<around*|{|<around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>>|)>|}>|\<rangle\>>|\<rangle\>>
    </equation*>

    [see examples: <reference|manifold open subset of R^n is a differentiable
    manifold>, <reference|manifold open subset of a differentiable manifold>
    for the definitions of <math|\<cal-M\><rsup|m><around*|\<langle\>|\<varphi\><around*|(|U|)>,<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|m>>|)><rsub|\|\<varphi\><around*|(|U|)>>,<around*|\<langle\>|<around*|{|<around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>>|)>|}>|\<rangle\>>|\<rangle\>>>
    and <math|\<cal-M\><rsup|m><around*|\<langle\>|U,\<cal-T\><rsub|\|U>,<around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>|\<rangle\>>>].
  </example>

  <\proof>
    Let <math|p\<in\>U>. Then as <math|U=U<big|cap>U> and
    <math|\<varphi\>=\<varphi\><rsub|\|U>=\<varphi\><rsub|\|U<big|cap>U>> it
    follows that

    <\equation*>
      <around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|\|U><below|\<subseteq\>|<text|[theorem:
      <reference|manifold existence of a maximal
      atlas>]>><around*|\<langle\>|\<cal-A\><rsub|\|U>|\<rangle\>>
    </equation*>

    Further we have\ 

    <\equation*>
      <around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>>|)>\<in\><around*|{|<around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>><rsub|>|)>|}><below|\<subseteq\>|<text|[theorem:
      <reference|manifold existence of a maximal
      atlas>]>><around*|\<langle\>|<around*|{|<around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>><rsub|>|)>|}>|\<rangle\>>
    </equation*>

    To summarize we have:

    <\equation*>
      <around*|(|U,\<varphi\>|)>\<in\><around*|\<langle\>|\<cal-A\><rsub|\|U><rsup|>|\<rangle\>><text|,
      >p\<in\>U<text|, >\<varphi\><around*|(|p|)>\<in\>\<varphi\><around*|(|U|)>,\<varphi\><around*|(|U|)>\<subseteq\>\<varphi\><around*|(|U|)><text|
      and ><around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>>|)>\<in\><around*|\<langle\>|<around*|{|<around*|(|\<varphi\><around*|(|U|)>,Id<rsub|\<varphi\><around*|(|U|)>><rsub|>|)>|}>|\<rangle\>>
    </equation*>

    Now consider the mapping

    <\equation*>
      Id<rsub|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>Id<rsub|\<varphi\><around*|(|U|)>><around*|(|\<varphi\><around*|(|U|)>|)>
    </equation*>

    then, as <math|Id<rsub|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>\<circ\>\<varphi\><rsup|-1>=<around*|(|Id<rsub|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>|)>\<circ\>\<varphi\><rsup|-1>=\<varphi\>\<circ\>\<varphi\><rsup|-1>=Id<rsub|\<varphi\><around*|(|U|)>>>
    and <math|Id<rsub|\<varphi\><around*|(|U|)>><around*|(|\<varphi\><around*|(|U|)>|)>=\<varphi\><around*|(|U|)>>,
    the above mapping is equal to the mapping\ 

    <\equation*>
      Id<rsub|\<varphi\><around*|(|U|)>>:\<varphi\><around*|(|U|)>\<rightarrow\>\<varphi\><around*|(|U|)>
    </equation*>

    which by [theorem: <reference|diff diffeomorphism identity>] is a
    diffeomorphism of class <math|C<rsup|\<infty\>>>. Hence\ 

    <\equation*>
      Id<rsub|\<varphi\><around*|(|U|)>>\<circ\>\<varphi\>\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<rightarrow\>Id<rsub|\<varphi\><around*|(|U|)>><around*|(|\<varphi\><around*|(|U|)>|)><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    As <math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is a
    homeomorphism [because <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>>]
    the conditions for [theorem: <reference|manifold diffeomorphism
    equivalence (1)>] are satified, which proves that

    <\equation*>
      \<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)><text| is a
      diffeomorphism>
    </equation*>
  </proof>

  If two differentiable manifolds are diffeomorphic then they have the same
  dimension.

  <\theorem>
    <label|manifold diffeomorphic manifolds have the same dimension>Let
    <math|n,m\<in\>\<bbb-N\>> and <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>
    with <math|M\<neq\>\<varnothing\>> a <with|font-series|bold|non empty>
    <math|m>-dimensional differentiable manifold that is diffeomorphic with a
    <math|n>-dimensional differentiable manifold
    <math|<rigid|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|\<rangle\>>>>
    then <math|n=m>. In other words diffeomorphic manifolds have the same
    dimension.
  </theorem>

  <\proof>
    As <math|M\<neq\>\<varnothing\>> there exist a <math|p\<in\>M> so that by
    [theorem: <reference|manifold diffeomorphism equivalence>] there exist a
    <math|<around*|(|U,\<varphi\>|)>\<in\>\<cal-A\><rsub|M>> with
    <math|x\<in\>U> and a <math|<around*|(|V,\<psi\>|)>\<in\>\<cal-A\><rsub|N>>
    with <math|f<around*|(|p|)>\<in\>V> and
    <math|f<around*|(|U|)>\<subseteq\>V> such that\ 

    <\equation*>
      \<psi\>\<circ\>f\<circ\>\<varphi\><rsup|-1>:\<varphi\><around*|(|U|)>\<subseteq\>\<bbb-R\><rsup|m>\<rightarrow\>\<psi\><around*|(|f<around*|(|U|)>|)>\<subseteq\>\<bbb-R\><rsup|n><text|
      is a diffeomorphism of class >C<rsup|\<infty\>>
    </equation*>

    Using now [theorem: <reference|diff diffeomorphism and dimension>] it
    follows that <math|m=dim<around*|(|\<bbb-R\><rsup|m>|)>=dim<around*|(|\<bbb-R\><rsup|n>|)>=n>
  </proof>

  Just as the composition of diffeomorphisms between normed spaces is a
  diffeomorphism the composition of diffeomorphisms between differentiable
  manifolds is again a diffeomorphism.

  <\theorem>
    <label|manifold diffeomorphism composition>Let
    <math|n,m,q\<in\>\<bbb-N\>>, <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>>>,
    <math|\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|)>>,
    <math|\<cal-M\><rsup|q><around*|\<langle\>|Q,\<cal-T\><rsub|Q>,\<cal-A\><rsub|Q>|\<rangle\>>>
    be differentiable manifolds,

    <\equation*>
      f:M\<rightarrow\>N<text| a smooth diffeomorphism between
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|)>
    </equation*>

    and\ 

    <\equation*>
      g:N\<rightarrow\>Q<text| a smooth diffeomorphism between
      >\<cal-M\><rsup|n><around*|\<langle\>|N,\<cal-T\><rsub|N>,\<cal-A\><rsub|N>|)><text|
      and >\<cal-M\><rsup|q><around*|\<langle\>|Q,\<cal-T\><rsub|Q>,\<cal-A\><rsub|Q>|\<rangle\>>
    </equation*>

    then

    <\equation*>
      g\<circ\>f:M\<rightarrow\>Q<text| is a smooth diffeomorphism betwen
      >\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\><rsub|M>,\<cal-A\><rsub|M>|\<rangle\>><text|
      and >\<cal-M\><rsup|q><around*|\<langle\>|Q,\<cal-T\><rsub|Q>,\<cal-A\><rsub|Q>|\<rangle\>>
    </equation*>

    <\note>
      If <math|M\<neq\>\<varnothing\>> then there exist a <math|p\<in\>M> so
      that <math|f<around*|(|p|)>\<in\>N\<Rightarrow\>N\<neq\>\<varnothing\>>
      and <math|g<around*|(|f<around*|(|p|)>|)>\<in\>Q\<Rightarrow\>Q\<neq\>\<varnothing\>>.
      Hence by the previous theorem [see theorem: <reference|manifold
      diffeomorphic manifolds have the same dimension>] we have that
      <math|n=m=p>.
    </note>
  </theorem>

  <\proof>
    As <math|f:M\<rightarrow\>N> and <math|g:N\<rightarrow\>Q> are smooth
    diffeomorphism it follows that

    <\equation*>
      f<text| and >g<text| are bijections>
    </equation*>

    <\equation*>
      f:M\<rightarrow\>N<text| is a smooth mapping and
      >f<rsup|-1>:N\<rightarrow\>M<text| is a smooth mapping.>
    </equation*>

    <\equation*>
      g:N\<rightarrow\>P<text| is a smooth mapping ><text|
      >g<rsup|-1>:P\<rightarrow\>N<text| is a smooth mapping>
    </equation*>

    Using [theorem: <reference|function composition injectivity, surjectivity
    and bijectivity>] it follows that\ 

    <\equation*>
      g\<circ\>f:M\<rightarrow\>N<text| is a bijection>
    </equation*>

    further we have by [theorem: <reference|manifold smooth mappings chain
    rule>] that\ 

    <\equation*>
      g\<circ\>f:M\<rightarrow\>P<text| is a smooth mapping>
    </equation*>

    and

    <\equation*>
      <around*|(|g\<circ\>f|)><rsup|-1><below|=|<text|[theorem:
      <reference|function composition injectivity, surjectivity and
      bijectivity>]>>f<rsup|-1>\<circ\>g<rsup|-1>:P\<rightarrow\>M<text| is a
      smooth mapping>
    </equation*>

    which proves that\ 

    <\equation*>
      g\<circ\>f:M\<rightarrow\>P<text| is a smooth diffeomorphism>
    </equation*>
  </proof>

  <section|Bump functions and Partitions of Unity>

  This section will essential prove the existance of bump functions and
  partitions of unity. A bump function on a differentiable manifold is
  essential a non negative smooth function that has a value of <math|1> on a
  open neighborhood of a point of the manifold and is zero outside this
  neighborhood. Bump functions can be used to 'extend' smooth functions
  defined on a open set of a manifold to a smooth function on the manifold. A
  partition of unity is a familly <math|<around*|{|\<varphi\><rsub|i>|}><rsub|i\<in\>I>>
  of smooth functions such that the 'sum'
  <math|<big|sum><rsub|i\<in\>I>\<varphi\><rsub|i>> is a well defined smooth
  function, even if <math|I> is not finite. Partitions of unity can be use to
  decompose a function on a manifold in a sum of local smooth functions or
  given local smooth functions create a global smooth function as a sum if
  the local smooth functions. In essence partitions of unity allows us to
  bridge local behavior on a manifold (which is homeomorphic with
  <math|\<bbb-R\><rsup|n>>) amd global behavior. Proving the existence of
  bump functions and partitions turns out to be quite complicated, so it is
  split over many lemma's. First we construct bump functions and use this to
  proof the existence of partitions of unity.

  \;

  <\definition>
    <label|manifold support><index|support of a function><index|<math|sup
    f>>Let <math|<around*|\<langle\>|X,\<cal-T\>|\<rangle\>>> be a
    topological space and <math|f:X\<rightarrow\>\<bbb-R\>> a function then
    the support of <math|f> noted as <math|supp f> is the closure of the set
    of points where <math|f> is nonzero. In other words

    <\equation*>
      supp f=<wide|<around*|{|x\<in\>X\|f<around*|(|x|)>\<neq\>0|}>|\<wide-bar\>>=<wide|X\\f<rsup|-1><around*|(|<around*|{|0|}>|)>|\<wide-bar\>>
    </equation*>
  </definition>

  <\definition>
    <label|manifold supported in a set>Let
    <math|<around*|\<langle\>|X,\<cal-T\>|\<rangle\>>> be a topological
    space, <math|A\<subseteq\>X> and <math|f:X\<rightarrow\>\<bbb-R\>> a
    function then <math|f> is supported in <math|A> iff <math|supp
    f\<subseteq\>A>.
  </definition>

  <\definition>
    <label|manifold compact support><index|compact support>Let
    <math|<around*|\<langle\>|X,\<cal-T\>|\<rangle\>>> be a topological space
    then <math|f:X\<rightarrow\>\<bbb-R\>> has compact support if <math|supp
    f> is a compact set.
  </definition>

  <\definition>
    <label|manifold bump function on manifold>Let <math|m\<in\>\<bbb-N\>>,
    <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>
    a <math|m>-dimensional differentiable manifold, <math|p\<in\>M>,
    <math|U\<in\>\<cal-T\>> with <math|p\<in\>U> then
    <math|f:M\<rightarrow\>\<bbb-R\>> is a <with|font-series|bold|smooth bump
    function at <math|p> supported in <math|U>> iff

    <\enumerate>
      <item><math|f> is a smooth function on
      <math|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>

      <item><math|f<around*|(|M|)>\<subseteq\><around*|[|0,\<infty\>|[>>

      <item><math|\<exists\>V\<in\>\<cal-T\>> with <math|p\<in\>V> such that
      <math|\<forall\>y\<in\>V> <math|f<around*|(|y|)>=1>

      <item><math|supp f\<subseteq\>U>
    </enumerate>
  </definition>

  \;

  \;

  \;

  \;

  \;

  \;

  \;

  \;

  \;
</body>

<\initial>
  <\collection>
    <associate|chapter-nr|22>
    <associate|page-first|1935>
    <associate|par-first|0>
    <associate|section-nr|2>
    <associate|subsection-nr|0>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|auto-1|<tuple|23|?>>
    <associate|auto-10|<tuple|23.1.3|?>>
    <associate|auto-11|<tuple|23.2|?>>
    <associate|auto-12|<tuple|23.2.1|?>>
    <associate|auto-13|<tuple|transition mapping|?>>
    <associate|auto-14|<tuple|coordiinate transformation|?>>
    <associate|auto-15|<tuple|smooth atlas|?>>
    <associate|auto-16|<tuple|<with|mode|<quote|math>|\<Delta\><rsup|m><around*|[|M,\<cal-T\>|]>>|?>>
    <associate|auto-17|<tuple|maximal atlas|?>>
    <associate|auto-18|<tuple|differentiable manifold|?>>
    <associate|auto-19|<tuple|<with|mode|<quote|math>|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>|?>>
    <associate|auto-2|<tuple|23.1|?>>
    <associate|auto-20|<tuple|23.2.2|?>>
    <associate|auto-21|<tuple|23.2.3|?>>
    <associate|auto-22|<tuple|23.2.4|?>>
    <associate|auto-23|<tuple|23.2.5|?>>
    <associate|auto-24|<tuple|<with|mode|<quote|math>|C<rsup|q>>
    diffeomorphism|?>>
    <associate|auto-25|<tuple|23.3|?>>
    <associate|auto-26|<tuple|support of a function|?>>
    <associate|auto-27|<tuple|<with|mode|<quote|math>|sup f>|?>>
    <associate|auto-28|<tuple|compact support|?>>
    <associate|auto-3|<tuple|23.1.1|?>>
    <associate|auto-4|<tuple|coordinate chart|?>>
    <associate|auto-5|<tuple|atlas|?>>
    <associate|auto-6|<tuple|coordinate domain|?>>
    <associate|auto-7|<tuple|coordinate ball|?>>
    <associate|auto-8|<tuple|coordinate cube|?>>
    <associate|auto-9|<tuple|23.1.2|?>>
    <associate|compact locally finite|<tuple|23.29|?>>
    <associate|compact paracompactness|<tuple|23.30|?>>
    <associate|compact refinement|<tuple|23.28|?>>
    <associate|continuity homeomorphism and restriction (1)|<tuple|23.1|?>>
    <associate|eq 23.1.1|<tuple|23.8|?>>
    <associate|eq 23.1.1000|<tuple|23.1|?>>
    <associate|eq 23.1.3|<tuple|23.4|?>>
    <associate|eq 23.1.4|<tuple|23.3|?>>
    <associate|eq 23.100.12|<tuple|23.142|?>>
    <associate|eq 23.101.12|<tuple|23.143|?>>
    <associate|eq 23.102.12|<tuple|23.144|?>>
    <associate|eq 23.103.12|<tuple|23.145|?>>
    <associate|eq 23.104.12|<tuple|23.146|?>>
    <associate|eq 23.104.13|<tuple|23.147|?>>
    <associate|eq 23.105.13|<tuple|23.148|?>>
    <associate|eq 23.106.13|<tuple|23.149|?>>
    <associate|eq 23.117.14|<tuple|23.150|?>>
    <associate|eq 23.118.14|<tuple|23.152|?>>
    <associate|eq 23.119.14|<tuple|23.153|?>>
    <associate|eq 23.120.14|<tuple|23.154|?>>
    <associate|eq 23.121.16|<tuple|23.155|?>>
    <associate|eq 23.122.16|<tuple|23.156|?>>
    <associate|eq 23.128.14|<tuple|23.163|?>>
    <associate|eq 23.128.15|<tuple|23.162|?>>
    <associate|eq 23.129.14|<tuple|23.164|?>>
    <associate|eq 23.13.1000|<tuple|23.13|?>>
    <associate|eq 23.13.3|<tuple|23.24|?>>
    <associate|eq 23.130.14|<tuple|23.165|?>>
    <associate|eq 23.132.14|<tuple|23.157|?>>
    <associate|eq 23.132.17|<tuple|23.166|?>>
    <associate|eq 23.133|<tuple|23.133|?>>
    <associate|eq 23.133.14|<tuple|23.158|?>>
    <associate|eq 23.133.15|<tuple|23.167|?>>
    <associate|eq 23.134.14|<tuple|23.159|?>>
    <associate|eq 23.134.16|<tuple|23.168|?>>
    <associate|eq 23.135.14|<tuple|23.160|?>>
    <associate|eq 23.135.16|<tuple|23.169|?>>
    <associate|eq 23.136.14|<tuple|23.161|?>>
    <associate|eq 23.136.16|<tuple|23.170|?>>
    <associate|eq 23.137.16|<tuple|23.171|?>>
    <associate|eq 23.138.16|<tuple|23.172|?>>
    <associate|eq 23.139.16|<tuple|23.173|?>>
    <associate|eq 23.14.3|<tuple|23.25|?>>
    <associate|eq 23.15.1000|<tuple|23.15|?>>
    <associate|eq 23.15.2|<tuple|23.26|?>>
    <associate|eq 23.151|<tuple|23.151|?>>
    <associate|eq 23.16.1000|<tuple|23.16|?>>
    <associate|eq 23.16.2|<tuple|23.27|?>>
    <associate|eq 23.17.2|<tuple|23.29|?>>
    <associate|eq 23.2.1|<tuple|23.10|?>>
    <associate|eq 23.2.1000|<tuple|23.2|?>>
    <associate|eq 23.2.3|<tuple|23.5|?>>
    <associate|eq 23.21.6|<tuple|23.28|?>>
    <associate|eq 23.22.3|<tuple|23.30|?>>
    <associate|eq 23.23.4|<tuple|23.31|?>>
    <associate|eq 23.23.402|<tuple|23.32|?>>
    <associate|eq 23.24.402|<tuple|23.33|?>>
    <associate|eq 23.25.3|<tuple|23.34|?>>
    <associate|eq 23.26.3|<tuple|23.37|?>>
    <associate|eq 23.27.3|<tuple|23.38|?>>
    <associate|eq 23.27.4|<tuple|23.35|?>>
    <associate|eq 23.28.3|<tuple|23.39|?>>
    <associate|eq 23.28.5|<tuple|23.36|?>>
    <associate|eq 23.3.1|<tuple|23.11|?>>
    <associate|eq 23.3.3|<tuple|23.6|?>>
    <associate|eq 23.31.4|<tuple|23.40|?>>
    <associate|eq 23.33.5|<tuple|23.41|?>>
    <associate|eq 23.4.1|<tuple|23.12|?>>
    <associate|eq 23.42|<tuple|23.42|?>>
    <associate|eq 23.43|<tuple|23.43|?>>
    <associate|eq 23.44|<tuple|23.44|?>>
    <associate|eq 23.45|<tuple|23.46|?>>
    <associate|eq 23.45.1|<tuple|23.45|?>>
    <associate|eq 23.46|<tuple|23.47|?>>
    <associate|eq 23.47|<tuple|23.48|?>>
    <associate|eq 23.47.6|<tuple|23.71|?>>
    <associate|eq 23.48|<tuple|23.49|?>>
    <associate|eq 23.48.6|<tuple|23.73|?>>
    <associate|eq 23.48.7|<tuple|23.72|?>>
    <associate|eq 23.49|<tuple|23.50|?>>
    <associate|eq 23.49.6|<tuple|23.74|?>>
    <associate|eq 23.5.1|<tuple|23.14|?>>
    <associate|eq 23.50|<tuple|23.51|?>>
    <associate|eq 23.50.6|<tuple|23.75|?>>
    <associate|eq 23.52|<tuple|23.52|?>>
    <associate|eq 23.52.7|<tuple|23.77|?>>
    <associate|eq 23.53|<tuple|23.53|?>>
    <associate|eq 23.53.7|<tuple|23.78|?>>
    <associate|eq 23.54|<tuple|23.54|?>>
    <associate|eq 23.54.7|<tuple|23.79|?>>
    <associate|eq 23.55|<tuple|23.57|?>>
    <associate|eq 23.55.1|<tuple|23.55|?>>
    <associate|eq 23.56|<tuple|23.58|?>>
    <associate|eq 23.56.1|<tuple|23.56|?>>
    <associate|eq 23.57|<tuple|23.59|?>>
    <associate|eq 23.58|<tuple|23.60|?>>
    <associate|eq 23.59|<tuple|23.61|?>>
    <associate|eq 23.6.1|<tuple|23.18|?>>
    <associate|eq 23.6.3|<tuple|23.17|?>>
    <associate|eq 23.60|<tuple|23.62|?>>
    <associate|eq 23.61|<tuple|23.63|?>>
    <associate|eq 23.61.10|<tuple|23.81|?>>
    <associate|eq 23.62|<tuple|23.64|?>>
    <associate|eq 23.62.10|<tuple|23.82|?>>
    <associate|eq 23.63|<tuple|23.65|?>>
    <associate|eq 23.63.10|<tuple|23.83|?>>
    <associate|eq 23.63.12|<tuple|23.80|?>>
    <associate|eq 23.64|<tuple|23.66|?>>
    <associate|eq 23.64.10|<tuple|23.84|?>>
    <associate|eq 23.65|<tuple|23.67|?>>
    <associate|eq 23.65\<point\>10|<tuple|23.85|?>>
    <associate|eq 23.66|<tuple|23.68|?>>
    <associate|eq 23.66.10|<tuple|23.111|?>>
    <associate|eq 23.67|<tuple|23.69|?>>
    <associate|eq 23.68|<tuple|23.70|?>>
    <associate|eq 23.69.10|<tuple|23.113|?>>
    <associate|eq 23.69.14|<tuple|23.101|?>>
    <associate|eq 23.7.1|<tuple|23.21|?>>
    <associate|eq 23.7.1000|<tuple|23.7|?>>
    <associate|eq 23.7.2|<tuple|23.19|?>>
    <associate|eq 23.70.10|<tuple|23.114|?>>
    <associate|eq 23.70.14|<tuple|23.102|?>>
    <associate|eq 23.71.10|<tuple|23.115|?>>
    <associate|eq 23.71.12|<tuple|23.112|?>>
    <associate|eq 23.71.14|<tuple|23.103|?>>
    <associate|eq 23.72.10|<tuple|23.116|?>>
    <associate|eq 23.72.14|<tuple|23.104|?>>
    <associate|eq 23.73.10|<tuple|23.117|?>>
    <associate|eq 23.73.14|<tuple|23.105|?>>
    <associate|eq 23.74|<tuple|23.76|?>>
    <associate|eq 23.74.10|<tuple|23.118|?>>
    <associate|eq 23.74.14|<tuple|23.106|?>>
    <associate|eq 23.75.10|<tuple|23.120|?>>
    <associate|eq 23.75.14|<tuple|23.107|?>>
    <associate|eq 23.76.10|<tuple|23.121|?>>
    <associate|eq 23.76.14|<tuple|23.108|?>>
    <associate|eq 23.76.17|<tuple|23.90|?>>
    <associate|eq 23.77.10|<tuple|23.122|?>>
    <associate|eq 23.77.14|<tuple|23.109|?>>
    <associate|eq 23.78.10|<tuple|23.123|?>>
    <associate|eq 23.78.14|<tuple|23.110|?>>
    <associate|eq 23.78.29|<tuple|23.86|?>>
    <associate|eq 23.79.10|<tuple|23.124|?>>
    <associate|eq 23.79.29|<tuple|23.87|?>>
    <associate|eq 23.8.1|<tuple|23.22|?>>
    <associate|eq 23.8.2|<tuple|23.20|?>>
    <associate|eq 23.80.10|<tuple|23.125|?>>
    <associate|eq 23.80.29|<tuple|23.88|?>>
    <associate|eq 23.81.10|<tuple|23.126|?>>
    <associate|eq 23.81.29|<tuple|23.89|?>>
    <associate|eq 23.82.10|<tuple|23.127|?>>
    <associate|eq 23.83.10|<tuple|23.128|?>>
    <associate|eq 23.83.29|<tuple|23.98|?>>
    <associate|eq 23.84.10|<tuple|23.129|?>>
    <associate|eq 23.84.29|<tuple|23.99|?>>
    <associate|eq 23.85.10|<tuple|23.130|?>>
    <associate|eq 23.85.29|<tuple|23.100|?>>
    <associate|eq 23.86.10|<tuple|23.131|?>>
    <associate|eq 23.87.10|<tuple|23.132|?>>
    <associate|eq 23.88.10|<tuple|23.134|?>>
    <associate|eq 23.9.1|<tuple|23.23|?>>
    <associate|eq 23.9.1000|<tuple|23.9|?>>
    <associate|eq 23.91.1|<tuple|23.91|?>>
    <associate|eq 23.92|<tuple|23.92|?>>
    <associate|eq 23.92.12|<tuple|23.135|?>>
    <associate|eq 23.93|<tuple|23.93|?>>
    <associate|eq 23.93.12|<tuple|23.136|?>>
    <associate|eq 23.94|<tuple|23.94|?>>
    <associate|eq 23.94.12|<tuple|23.137|?>>
    <associate|eq 23.95|<tuple|23.95|?>>
    <associate|eq 23.96|<tuple|23.96|?>>
    <associate|eq 23.96.12|<tuple|23.138|?>>
    <associate|eq 23.97|<tuple|23.97|?>>
    <associate|eq 23.97.12|<tuple|23.139|?>>
    <associate|eq 23.98.12|<tuple|23.140|?>>
    <associate|eq 23.99.12|<tuple|23.141|?>>
    <associate|lemma 23.10.2|<tuple|23.20|?>>
    <associate|lemma 23.11.2|<tuple|23.21|?>>
    <associate|lemma 23.13.2|<tuple|23.22|?>>
    <associate|lemma 23.13.8|<tuple|23.17|?>>
    <associate|lemma 23.5.10|<tuple|23.6|?>>
    <associate|lemma 23.65|<tuple|23.69|?>>
    <associate|lemma 23.91|<tuple|23.95|?>>
    <associate|manifold C^r functions are C^r mappings|<tuple|23.87|?>>
    <associate|manifold R^n is a differentiable manifold|<tuple|23.61|?>>
    <associate|manifold a finite dimensional vector space is a differentiable
    manifold|<tuple|23.65|?>>
    <associate|manifold a topological manifold is locally
    compact|<tuple|23.27|?>>
    <associate|manifold atlas|<tuple|23.8|?>>
    <associate|manifold bump function on manifold|<tuple|23.106|?>>
    <associate|manifold canonical example|<tuple|23.14|?>>
    <associate|manifold chart and diffeomorphism|<tuple|23.99|?>>
    <associate|manifold chart centered at a point|<tuple|23.49|?>>
    <associate|manifold chart that is compatible with a
    atlas|<tuple|23.43|?>>
    <associate|manifold compact support|<tuple|23.105|?>>
    <associate|manifold compatibility and restriction|<tuple|23.40|?>>
    <associate|manifold compatible atlas|<tuple|23.50|?>>
    <associate|manifold compatible atlas (1)|<tuple|23.51|?>>
    <associate|manifold compatible charts|<tuple|23.37|?>>
    <associate|manifold connectivity properties|<tuple|23.26|?>>
    <associate|manifold coordinate ball and cube|<tuple|23.11|?>>
    <associate|manifold coordinate domain|<tuple|23.10|?>>
    <associate|manifold coordinate transforms are a
    homeomorphism|<tuple|23.36|?>>
    <associate|manifold cooridinate chart|<tuple|23.5|?>>
    <associate|manifold countable basis of precompact sets|<tuple|23.24|?>>
    <associate|manifold diffeomorphic manifolds|<tuple|23.92|?>>
    <associate|manifold diffeomorphic manifolds have the same
    dimension|<tuple|23.100|?>>
    <associate|manifold diffeomorphism|<tuple|23.91|?>>
    <associate|manifold diffeomorphism composition|<tuple|23.101|?>>
    <associate|manifold diffeomorphism equivalence|<tuple|23.96|?>>
    <associate|manifold diffeomorphism equivalence (1)|<tuple|23.97|?>>
    <associate|manifold diffeomorphism equivalences|<tuple|23.93|?>>
    <associate|manifold diffeomorphism is a homeomorphism|<tuple|23.94|?>>
    <associate|manifold differentiable manifold|<tuple|23.55|?>>
    <associate|manifold differentiable structure based on a smooth
    atlas|<tuple|23.53|?>>
    <associate|manifold equivalence relation between
    atlasses|<tuple|23.52|?>>
    <associate|manifold existence of a maximal atlas|<tuple|23.54|?>>
    <associate|manifold extend a atlas by a chart|<tuple|23.44|?>>
    <associate|manifold identity is a diffeomorphism|<tuple|23.98|?>>
    <associate|manifold identity is a smooth mapping|<tuple|23.81|?>>
    <associate|manifold maximal atlas|<tuple|23.45|?>>
    <associate|manifold maximal atlas composition with a
    diffeomorphism|<tuple|23.48|?>>
    <associate|manifold maximum atlas and sub charts|<tuple|23.46|?>>
    <associate|manifold normed space|<tuple|23.19|?>>
    <associate|manifold normed space differentiable|<tuple|23.59|?>>
    <associate|manifold open set is a sub manifold|<tuple|23.16|?>>
    <associate|manifold open subset of R^n is a differentiable
    manifold|<tuple|23.62|?>>
    <associate|manifold open subset of R^n is a topological
    manifold|<tuple|23.15|?>>
    <associate|manifold open subset of a differentiable
    manifold|<tuple|23.63|?>>
    <associate|manifold real numbers are a differentiable
    manifold|<tuple|23.60|?>>
    <associate|manifold real numbers form a topological
    manifold|<tuple|23.13|?>>
    <associate|manifold restriction of a chart is a chart|<tuple|23.7|?>>
    <associate|manifold singleton chart|<tuple|23.57|?>>
    <associate|manifold smooth atlas|<tuple|23.41|?>>
    <associate|manifold smooth atlas (1)|<tuple|23.42|?>>
    <associate|manifold smooth function|<tuple|23.71|?>>
    <associate|manifold smooth function using a atlas|<tuple|23.67|?>>
    <associate|manifold smooth function using a atlas (1)|<tuple|23.70|?>>
    <associate|manifold smooth function using a maximal
    atlas|<tuple|23.73|?>>
    <associate|manifold smooth functions properties|<tuple|23.76|?>>
    <associate|manifold smooth mapping|<tuple|23.77|?>>
    <associate|manifold smooth mappings are continuous|<tuple|23.82|?>>
    <associate|manifold smooth mappings are local|<tuple|23.88|?>>
    <associate|manifold smooth mappings are local (1)|<tuple|23.89|?>>
    <associate|manifold smooth mappings chain rule|<tuple|23.90|?>>
    <associate|manifold smooth mappings equivalences|<tuple|23.83|?>>
    <associate|manifold smooth mappings equivalences (1)|<tuple|23.85|?>>
    <associate|manifold smootness is local|<tuple|23.74|?>>
    <associate|manifold smootness is local (1)|<tuple|23.75|?>>
    <associate|manifold sphere is a differentiable manifold|<tuple|23.64|?>>
    <associate|manifold sphere is a topological manifold|<tuple|23.18|?>>
    <associate|manifold support|<tuple|23.103|?>>
    <associate|manifold supported in a set|<tuple|23.104|?>>
    <associate|manifold topological|<tuple|23.3|?>>
    <associate|manifold topological (1)|<tuple|23.9|?>>
    <associate|manifold topological manifold is paracompact|<tuple|23.31|?>>
    <associate|manifold transition mapping|<tuple|23.33|?>>
    <associate|manifold trivial example|<tuple|23.12|?>>
    <associate|msnifolf topology|<tuple|23.2|?>>
    <associate|note 23.31.6|<tuple|23.39|?>>
    <associate|note 23.35|<tuple|23.35|?>>
    <associate|note 23.38|<tuple|23.38|?>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|idx>
      <tuple|<tuple|coordinate chart>|<pageref|auto-4>>

      <tuple|<tuple|atlas>|<pageref|auto-5>>

      <tuple|<tuple|coordinate domain>|<pageref|auto-6>>

      <tuple|<tuple|coordinate ball>|<pageref|auto-7>>

      <tuple|<tuple|coordinate cube>|<pageref|auto-8>>

      <tuple|<tuple|transition mapping>|<pageref|auto-13>>

      <tuple|<tuple|coordiinate transformation>|<pageref|auto-14>>

      <tuple|<tuple|smooth atlas>|<pageref|auto-15>>

      <tuple|<tuple|<with|mode|<quote|math>|\<Delta\><rsup|m><around*|[|M,\<cal-T\>|]>>>|<pageref|auto-16>>

      <tuple|<tuple|maximal atlas>|<pageref|auto-17>>

      <tuple|<tuple|differentiable manifold>|<pageref|auto-18>>

      <tuple|<tuple|<with|mode|<quote|math>|\<cal-M\><rsup|m><around*|\<langle\>|M,\<cal-T\>,\<cal-A\>|\<rangle\>>>>|<pageref|auto-19>>

      <tuple|<tuple|<with|mode|<quote|math>|C<rsup|q>>
      diffeomorphism>|<pageref|auto-24>>
    </associate>
    <\associate|toc>
      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|23<space|2spc>Differentiable
      Manifolds> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|0.5fn>

      23.1<space|2spc>Topological Manifolds
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2>

      <with|par-left|<quote|1tab>|23.1.1<space|2spc>Definitions
      \ <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3>>

      <with|par-left|<quote|1tab>|23.1.2<space|2spc>Examples of topological
      manifolds <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-9>>

      <with|par-left|<quote|1tab>|23.1.3<space|2spc>Topological properties of
      a Topological Manifold <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-10>>

      23.2<space|2spc>Differentiable manifolds
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-11>

      <with|par-left|<quote|1tab>|23.2.1<space|2spc>Smooth atlasses on a
      topological manifold <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-12>>

      <with|par-left|<quote|1tab>|23.2.2<space|2spc>Examples of
      differentiable manifolds <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-20>>

      <with|par-left|<quote|1tab>|23.2.3<space|2spc>Smooth functions
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-21>>

      <with|par-left|<quote|1tab>|23.2.4<space|2spc>Smooth mappings between
      differentiable manifolds <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-22>>

      <with|par-left|<quote|1tab>|23.2.5<space|2spc>Smooth diffeomorphism
      between manifolds <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-23>>
    </associate>
  </collection>
</auxiliary>