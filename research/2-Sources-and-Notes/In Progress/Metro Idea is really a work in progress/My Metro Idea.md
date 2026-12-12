---
tags:
  - CS
  - "#mathematics"
Author(s):
Date:
Status:
---

> [!IMPORTANT] REMEMBER YOUR GOAL
> ok i think the standing idea is to compare perfectly optimized networks and real networks and study: which lines are the most important, what is the minimum amount of change we need to do to get fairly close to the 'perfect' state?


# Original slime mold experiment summarised here: [[Summary OG Slime Mold Experiment]]

From the OG mold paper, types of networks:
![[Screenshot 2026-04-10 at 16.18.55.png]]

## **Things they measured in that original paper:**
1. TL = cost
2. MD = Transport efficiency
3. FT = Robustnes
*All of this was normalized to the corresponding value for the MST*

MST: Minimum spanning tree → "An _edge-weighted graph_ is a graph where we associate _weights_ or _costs_ with each edge. A _minimum spanning tree (MST)_ of an edge-weighted graph is a spanning tree whose weight (the sum of the weights of its edges) is no larger than the weight of any other spanning tree." [1]
- Trees have the following properties:
	- Adding an edge that connects two vertices in a tree creates a unique cycle.
	- Removing an edge from a tree breaks it into two separate subtrees.

## Models/Articles to look into now (plus their abstracts):
#### Tero et al., "A Biologically Inspired Network Design Model" (2015, _Scientific Reports_)
A network design problem is to select a subset of links in a transport network that satisfy passengers or cargo transportation demands while minimizing the overall costs of the transportation. We propose a mathematical model of the foraging behaviour of slime mould _P. polycephalum_ to solve the network design problem and construct optimal transport networks. In our algorithm, a traffic flow between any two cities is estimated using a gravity model. The flow is imitated by the model of the slime mould. The algorithm model converges to a steady state, which represents a solution of the problem. We ==validate our approach on examples of major transport networks in Mexico and China==. By comparing networks developed in our approach with the man-made highways, networks developed by the slime mould and a cellular automata model inspired by slime mould, we demonstrate the flexibility and efficiency of our approach.

#### Stepwise slime mould growth as a template for urban design
The true slime mould, _Physarum polycephalum,_ develops as a vascular network of protoplasm, connecting node-like sources of food in an effort to solve multi-objective transport problems. ==The organism first establishes a dense and continuous mesh, reinforcing optimal pathways over time through constructive feedbacks of protoplasmic streaming.== Resolved vascular morphologies are the result of an evolutionarily-refined mechanism of computation, which can serve as a versatile biological model for network design at the urban scale. Existing digital _Physarum_ models typically use positive reinforcement mechanisms to capture meshing and refinement behaviours simultaneously. While these automations generate accurate descriptions of sensory and constructive feedback, they limit stepwise design control, reducing flexibility and applicability. ==A model that decouples the two “phases” of _Physarum_ behaviour would enable multistage control over network growth.== Here we introduce such a system, first by producing a site-responsive mesh from a population of nutrient-attracted agents, and then by independently calculating from it a flexible, proximity-defined shortest-walk to produce a final network. We develop and map networks within existing urban environments that perform similarly to those biologically grown, establishing a versatile tool for bio-inspired urban network design.

#### Similarity and economy of scale in urban transportation networks and optimal transport-based infrastructures
Designing and optimizing the structure of urban transportation networks is a challenging task. ==In this study, we propose a method inspired by optimal transport theory and the principle of economy of scale that uses little information in input to generate structures that are similar to those of public transportation networks.== Contrarily to standard approaches, it does not assume any initial backbone network infrastructure but rather extracts this directly from a continuous space using only a few origin and destination points, generating networks from scratch. ==Analyzing a set of urban train, tram and subway networks, we find a noteworthy degree of similarity in several of the studied cases between simulated and real infrastructures.== By tuning one parameter, our method can simulate a range of different subway, tram and train networks that can be further used to suggest possible improvements in terms of relevant transportation properties. ==Outputs of our algorithm provide naturally a principled quantitative measure of similarity between two networks that can be used to automatize the selection of similar simulated networks.==

#### Adamatzky & Jones, "Road Planning with Slime Mould: If Physarum Built Motorways…" (2010)
Plasmodium of Physarum polycephalum is a single cell visible by unaided eye. During its foraging behavior the cell spans spatially distributed sources of nutrients with a protoplasmic network. Geometrical structure of the protoplasmic networks allows the plasmodium to optimize transfer of nutrients between remote parts of its body, to distributively sense its environment, and make a decentralized decision about further routes of migration. We consider the ten most populated urban areas in United Kingdom and study what would be an optimal layout of transport links between these urban areas from the "plasmodium's point of view". We represent geographical locations of urban areas by oat flakes, inoculate the plasmodium in Greater London area and analyze the plasmodium's foraging behavior. We simulate the behavior of the plasmodium using a particle collective which responds to the environmental conditions to construct and minimize transport networks. ==Results of our scoping experiments show that during its colonization of the experimental space the plasmodium forms a protoplasmic network isomorphic to a network of major motorways except the motorway linking England with Scotland.== We also imitate the reaction of transport network to disastrous events and show how the transport network can be reconfigured during natural or artificial cataclysms. The results of the present research lay a basis for future science of bio-inspired urban and road planning.

#### Santambrogio, "Models and Applications of Optimal Transport in Economics, Traffic and Urban Planning"
These lecture notes will present the main issues and ideas of some variational problems that use or touch the theory of Optimal Transportation. They all come from economic-oriented applications. Problems will be presented through the main ideas, with almost no proofs. As I did during the class in Grenoble and for the other lecture notes ([26]), I will try to keep a very informal level of presentation.
The first topic I will present is a variant of the usual ==Monge problem==, which takes into account congestion effects in the transportation. It has a more dynamical taste since it asks for looking at the trajectories followed by the particles instead of simple pairs (x, T(x)). The starting point will be the equivalent formulation by Beckmann, modified in order to take into account non-uniform metrics and then traffic intensity. In this way one obtains a model which is linked to game theory and Nash equilibria and has a well-known discrete counterpart on networks. Moreover, the optimality conditions for the minimization let a classical transport problem appear (for a metric which is not known a priori). After this first section, two models for the distribution of some fundamental elements of the structure of urban regions (residents, jobs, industrial areas, services. . . ) are discussed. The first is purely variational: we suppose that these distribution optimize a total welfare functional, as if a benevolent planner could control the city; the functional let a transport cost (say, a Wasserstein distance) appear explicitly. The second deals with much more delicate equilibrium issues on the agents’ choices and it does not addresses explicitly any transport problem in its formulation; yet, the theory of Monge-Kantorovitch is very useful in its resolution. In both cases the Kantorovitch potential play an essential role. By the end of this third section, the reader who is not familiar with economic theories should have got more accustomed to the some typical concepts of the rational behavior of the consumers, and he will be ready for Section 4. This section presents two classical problems in economics (in situations of competition and of monopoly, respectively) and it shows how to translate them into problems involving transport costs and Kantorovitch potentials.

#### Next steps:
- [ ] Read these articles above
- [ ] Look for more gaps: I suspect some type of network that doesn't start from scratch.
	- [ ] Start building code

# Possible cities
![[Screenshot 2026-04-20 at 14.29.33.png]]
[[Fisher, Alan - Grid Cities are Fine, and OBF is a Copycat]] <<< The  Chicago metro apparently sucks, what would make it better???

## Resources:
1. https://algs4.cs.princeton.edu/43mst/
2. https://www.nature.com/articles/srep10794
3. https://www.nature.com/articles/s41598-022-05439-w
4. https://www.nature.com/articles/s41467-024-52313-6
5. https://www.researchgate.net/publication/45891298_ROAD_PLANNING_WITH_SLIME_MOULD_IF_PHYSARUM_BUILT_MOTORWAYS_IT_WOULD_ROUTE_M6M74_THROUGH_NEWCASTLE
6. https://cvgmt.sns.it/media/doc/paper/850/Grenoble@Models.pdf