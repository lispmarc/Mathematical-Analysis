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
  <math|M>, even if <math|M> is not a vector space or normed space.

  <section|Topological Manifolds>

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
    <label|manifold cooridinate chart><index|coordinate
    chart><dueto|Coordinate Chart>Let <math|n\<in\>\<bbb-N\>>,
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>> a topological space
    then

    <\equation*>
      <around*|(|U,\<varphi\>|)>\<in\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M><text|
      [see [definition: <reference|function B^A>] for the definition of
      <math|<around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>]>
    </equation*>

    is a <with|font-series|bold|<math|n>-coordinate chart on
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

  <\definition>
    <label|manifold topological><dueto|Topological Manifold>Let
    <math|n\<in\>\<bbb-N\>> then <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    is a <math|n>-dimensional topological manifold iif\ 

    <\enumerate>
      <item><math|\<cal-T\>> is a second countable Hausdorff topology on
      <math|M> [see definitions: <reference|separation Hausdorff>,
      <reference|separation second countable topological space>].

      <item><math|\<forall\>p\<in\>M> there exists a <math|n>-coordinate
      chart <math|<around*|(|U,\<varphi\>|)>> such that <math|p\<in\>U>.
    </enumerate>

    <\note>
      This definition is equal with\ 

      <\enumerate>
        <item><math|\<cal-T\>> is a second countable Hausdorff topology

        <item><math|\<forall\>p\<in\>M> <math|\<exists\><around*|(|U,\<varphi\>|)>\<in\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>
        such that\ 

        <\enumerate>
          <item><math|p\<in\>U>

          <item><math|\<varphi\><around*|(|U|)>\<in\>\<cal-T\><rsub|\<bbb-R\><rsup|n>>>

          <item><math|\<varphi\>:U\<rightarrow\>\<varphi\><around*|(|U|)>> is
          a homeomorphism using the subspace topologies
          <math|\<cal-T\><rsub|\|U>> and <math|<around*|(|\<cal-T\><rsub|\<bbb-R\><rsup|n>>|)><rsub|\|\<varphi\><around*|(|U|)>>>
          [see definition: <reference|topology subspace topology>].
        </enumerate>
      </enumerate>
    </note>

    <\note>
      The Hausdorff and second countable requirement will be used later to
      prove the existence of countable atlasses, partitions of unity and
      Riemann metrics.
    </note>
  </definition>

  The above definition allows us to define atlasses, coordinate domains,
  coordinate balls and coordinate cubes.\ 

  <\definition>
    <label|manifold atlas><index|atlas><dueto|Atlas>Let
    <math|n\<in\>\<bbb-N\>> and <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>
    a topology then <math|<rigid|\<cal-A\>\<subseteq\>\<cal-T\>\<times\><around*|(|\<bbb-R\><rsup|n>|)><rsup|M>>>
    is a <with|font-series|bold|<math|n>-atlas on
    <math|<around*|\<langle\>|M,\<cal-T\>|\<rangle\>>>> iff

    <\enumerate>
      <item><math|\<forall\><around*|(|U,\<varphi\>|)>\<in\>\<cal-A\>> we
      have that <math|<around*|(|U,\<varphi\>|)>> is a <math|n>-coordinate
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
      such that >\<cal-A\><text| is a >n<text|-atlas on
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

  \;
</body>

<\initial>
  <\collection>
    <associate|chapter-nr|22>
    <associate|page-first|1927>
    <associate|par-first|0>
    <associate|section-nr|2>
    <associate|subsection-nr|0>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|auto-1|<tuple|23|?>>
    <associate|auto-2|<tuple|23.1|?>>
    <associate|auto-3|<tuple|23.1.1|?>>
    <associate|auto-4|<tuple|coordinate chart|?>>
    <associate|auto-5|<tuple|atlas|?>>
    <associate|auto-6|<tuple|coordinate domain|?>>
    <associate|auto-7|<tuple|coordinate ball|?>>
    <associate|auto-8|<tuple|coordinate cube|?>>
    <associate|auto-9|<tuple|23.1.2|?>>
    <associate|eq 23.1.1|<tuple|23.8|?>>
    <associate|eq 23.1.1000|<tuple|23.1|?>>
    <associate|eq 23.1.3|<tuple|23.4|?>>
    <associate|eq 23.1.4|<tuple|23.3|?>>
    <associate|eq 23.13.1000|<tuple|23.13|?>>
    <associate|eq 23.13.3|<tuple|23.24|?>>
    <associate|eq 23.14.3|<tuple|23.25|?>>
    <associate|eq 23.15.1000|<tuple|23.15|?>>
    <associate|eq 23.16.1000|<tuple|23.16|?>>
    <associate|eq 23.2.1|<tuple|23.10|?>>
    <associate|eq 23.2.1000|<tuple|23.2|?>>
    <associate|eq 23.2.3|<tuple|23.5|?>>
    <associate|eq 23.3.1|<tuple|23.11|?>>
    <associate|eq 23.3.3|<tuple|23.6|?>>
    <associate|eq 23.4.1|<tuple|23.12|?>>
    <associate|eq 23.5.1|<tuple|23.14|?>>
    <associate|eq 23.6.1|<tuple|23.18|?>>
    <associate|eq 23.6.3|<tuple|23.17|?>>
    <associate|eq 23.7.1|<tuple|23.21|?>>
    <associate|eq 23.7.1000|<tuple|23.7|?>>
    <associate|eq 23.7.2|<tuple|23.19|?>>
    <associate|eq 23.8.1|<tuple|23.22|?>>
    <associate|eq 23.8.2|<tuple|23.20|?>>
    <associate|eq 23.9.1|<tuple|23.23|?>>
    <associate|eq 23.9.1000|<tuple|23.9|?>>
    <associate|lemma 23.13.8|<tuple|23.15|?>>
    <associate|lemma 23.5.10|<tuple|23.3|?>>
    <associate|manifold atlas|<tuple|23.7|?>>
    <associate|manifold canonical example|<tuple|23.13|?>>
    <associate|manifold coordinate ball and cube|<tuple|23.10|?>>
    <associate|manifold coordinate domain|<tuple|23.9|?>>
    <associate|manifold cooridinate chart|<tuple|23.2|?>>
    <associate|manifold normed space|<tuple|23.17|?>>
    <associate|manifold open set is a sub manifold|<tuple|23.14|?>>
    <associate|manifold real numbers form a topological
    manifold|<tuple|23.12|?>>
    <associate|manifold sphere is a topological manifold|<tuple|23.16|?>>
    <associate|manifold topological|<tuple|23.4|?>>
    <associate|manifold topological (1)|<tuple|23.8|?>>
    <associate|manifold trivial example|<tuple|23.11|?>>
    <associate|msnifolf topology|<tuple|23.1|?>>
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
    </associate>
  </collection>
</auxiliary>