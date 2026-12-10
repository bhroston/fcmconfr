#' srr_stats
#'
#' All of the following standards initially have `@srrstatsTODO` tags.
#' These may be moved at any time to any other locations in your code.
#' Once addressed, please modify the tag from `@srrstatsTODO` to `@srrstats`,
#' or `@srrstatsNA`, ensuring that references to every one of the following
#' standards remain somewhere within your code.
#' (These comments may be deleted at any time.)
#'
#' @srrstatsVerbose TRUE
#'
#' @noRd
NULL


#' NA_standards
#'
#' Any non-applicable standards can have their tags changed from `@srrstatsTODO`
#' to `@srrstatsNA`, and placed together in this block, along with explanations
#' for why each of these standards have been deemed not applicable.
#' (These comments may also be deleted at any time.)
#'
#' @srrstatsNA {G2.4d, G2.4e, G2.5} No use of factor type objects.
#' @srrstatsNA {G2.14b, G2.14c} Show error message for missing data.
#' @srrstatsNA {G3.1, G3.1a} Software does not use covariance calculations.
#' @srrstatsNA {G4.0} Software does not enables outputs to be written to local
#' files.
#' @srrstatsNA {G5.0} Tests require non-standard data sets.
#' @srrstatsNA {G5.4b, G5.4c} Outputs are not compared to values in published papers.
#' @srrstatsNA {G5.9a} Trivial noise not relevant to stochasticity use in package.
#' @srrstatsNA {BS1.0} No use of the term "hyperparameter".
#' @srrstatsNA {BS1.2, BS1.2a, BS1.2b, BS1.2c} No prior distributions used.
#' @srrstatsNA {BS1.3a, BS1.3b} Functionality not supported in this package.
#' @srrstatsNA {BS1.5} Only 1 convergence checker used.
#' @srrstatsNA {BS2.1a} No pre-processing routines applied.
#' @srrstatsNA {BS2.8} No subsequent runs used.
#' @srrstatsNA {BS2.9, BS2.10} No Markov Chains used.
#' @srrstatsNA {BS3.1, BS3.2} Collinearity not relevant to package calculations.
#' @srrstatsNA {BS5.4} Only one convergence checker used
#' @srrstatsNA {BS4.1, BS4.2, BS6.2, BS6.3, BS6.5, BS7.0, BS7.1, BS7.2} Prior and
#' Posterior sampling not used.
#' @srrstatsNA {BS7.4, BS7.4a} No predicted/fitted values.
#' @srrstatsNA {EA5.1} Graphing functions do not override default typeface values
#' @srrstatsNA {EA2.4, EA2.5} Multi-tabular inputs not accepted by package
#' @srrstatsNA {EA5.3} No column-based summary statistics used.
#' @srrstatsNA {NW2.5} Package does not accept edge-based inputs. Only adjacency matrices.
#' @noRd
NULL


#' @srrstatsTODO {NW2.4} *Network software which accepts generic input structures should document, and where input permits should assert, expectations on whether networks are directed, and whether they may contain self-loops or multiple edges. In particular, adjacency matrices intended to represent undirected networks should be confirmed to be symmetric.*
#' @srrstatsTODO {NW3.0} *Network software which at any stage uses sparse matrix representations (or uses classes which are sparse in structure) should avoid converting to full matrix representations. In other words, sparse representations should be maintained throughout.*
#' @srrstatsTODO {NW3.1} *Where possible, adjacency matrices should be represented in sparse formats (such as from the `Matrix` package or other sparse classes), and not as full matrices.*
#' @srrstatsTODO {NW4.0} *Software which represents networks as matrices, and which implements algorithms in C++, should generally use widely available libraries for matrix representation and manipulation.*
#' @srrstatsTODO {NW4.1} *Re-implementation of network-specific routines which exist in other commonly-used packages should explain, at least in code comments, the reasons for re-implementation.*
#' @srrstatsTODO {NW4.1a} *Where the reason for re-implementation is an improved implementation, this must be demonstrated, at least in tests.*
#' @srrstatsTODO {NW4.2} *Loops intended to run until convergence should always implement a parameter controlling maximum number of iterations.*
#' @srrstatsTODO {NW4.3} *Where iterative fitting procedures are used, these should either:*
#' @srrstatsTODO {NW4.3a} *Include code comments which clearly explain why iteration always converges*; or
#' @srrstatsTODO {NW4.3b} *Include code to detect (potential) non-convergence, and terminate iteration. Where termination conditions are not user-controlled, code comments should also explain and justify parameter values.*
#' @srrstatsTODO {NW4.4} *Where iterative fitting procedures are used, code should explicitly count numbers of iterations, with resultant values able to be returned directly from function calls (although not necessarily by default).*
#' @srrstatsTODO {NW4.4a} *Routines which use an internally fixed number of maximal iterations should include a note justifying the value chosen.*
#' @srrstatsTODO {NW4.5} *Any exhaustive loops over multiple dimensions (> 1) of network matrices should generally be implemented in C/C++, or other efficient languages commonly placed in the `/src` sub-directory.*
#' @srrstatsTODO {NW4.6} *Network software which includes any stochastic component should document the nature of that component, and should enable users to control it, for example through a seed parameter or by respecting the state of the random number generator in the calling environment.*
#' @srrstatsTODO {NW4.7} *Network software should document how the ordering of groups is determined, and should explicitly state whether or not ordering is deterministic.*
#' @srrstatsTODO {NW4.7a} *Software in which ordering or labels are not deterministic should document how users can set seeds or other parameters in order to obtain stable groups and/or labels.*
#' @srrstatsTODO {NW4.8} *Network software which discerns groups should document whether groups are disjoint or may overlap, whether every vertex or edge must belong to a group, and how isolated vertices are assigned.*
#' @srrstatsTODO {NW5.0} *Return objects from network software should contain metadata on input networks, minimally including numbers of vertices and edges.*
#' @srrstatsTODO {NW5.1} *Network software may enable an ability to construct an empty return object (at no computational cost). This may be useful in controlling batch processing of computationally intensive network algorithms.*
#' @srrstatsTODO {NW5.2} *Network software should implement default `print` methods for return objects.*
#' @srrstatsTODO {NW5.3} *The default print method should always ensure only a restricted portion of the full results are printed to the screen.*
#' @srrstatsTODO {NW5.4} *Network software which returns some kind of models as outputs should also implement summary methods which should summarise the primary statistics used in generating the model (such as numbers of observations, parameters of methods applied). The summary method may also provide summary statistics from the resultant model.*
#' @srrstatsTODO {NW5.5} *Network software may also provide default `plot` methods for return objects.*
#' @srrstatsTODO {NW5.6} *Objects returned from network software which labels, categorise, or partitions data into discrete groups should include, or provide immediate access to, quantitative information on intra-group variances or equivalent, as well as on inter-group relationships where applicable.*
#' @srrstatsTODO {NW5.7} *The return object from network software should include, or otherwise enable immediate extraction of, all parameters used to control the algorithm used.*
#' @srrstatsTODO {NW5.8} *Network software which returns networks as outputs should either return them in the same form as the corresponding inputs, or follow the guidance of **NW2.0** in using, or demonstrating conversion to, a common representation.*
#' @srrstatsTODO {NW5.9} *Network software which includes plotting routines should document and demonstrate visualisation methods, such as through a dedicated vignette. Where possible, such demonstrations should also include generation of interactive visualisations.*
#' @srrstatsTODO {NW6.0} *Software which accepts multiple network classes should demonstrate that equivalent networks submitted in each class yield equivalent results, and that classes which are not accepted yield the expected error messages* (**NW2.0**--**NW2.2**).
#' @srrstatsTODO {NW6.1} *Software which accepts generic input structures should demonstrate that inputs violating each validation requirement are rejected with expected error messages; for example, non-binary or asymmetric adjacency matrices for undirected networks, or edges referencing vertices which do not exist* (**NW2.3**--**NW2.5**).
#' @srrstatsTODO {NW6.2} *Software which uses sparse representations should demonstrate that results from sparse input are identical to those from equivalent full representations, and that return objects retain sparse structure where documented* (**NW3.0**, **NW3.1**).
#' @srrstatsTODO {NW6.3} *Demonstrate that labels on input data are propagated to, or may be recovered from, output data* (**NW2.10**).
#' @srrstatsTODO {NW6.4} *Demonstrate that informative messages are issued where default labels are used for output data* (**NW2.11**).
#' @srrstatsTODO {NW6.5} *For grouping algorithms, demonstrate that the ordering of group labels follows the documented procedure, such as following decreasing group sizes* (**NW4.7**).
#' @srrstatsTODO {NW6.6} *For non-deterministic algorithms, demonstrate that results, including group labels, are stable when seeds are fixed* (**NW4.6**, **NW4.7a**).
#' @srrstatsTODO {NW6.7} *Demonstrate that iterative routines terminate at the specified maximal number of iterations, and that cases of non-convergence are detected and reported* (**NW4.2**, **NW4.3**).
#' @srrstatsTODO {NW6.8} *Demonstrate that numbers of iterations are returned, and agree with expected values for trivial cases* (**NW4.4**).
#' @srrstatsTODO {NW6.9} *Demonstrate that return objects contain the required metadata on input networks and all parameters used to control the algorithm* (**NW5.0**, **NW5.7**).
#' @srrstatsTODO {NW6.10} **Network edge condition tests** *to demonstrate expected behaviour for extreme networks, including as a minimum: the empty network (no edges); networks with a single vertex; networks with isolated vertices or multiple disconnected components; networks with self-loops or multiple edges (where these are not prohibited); and complete networks* (extending **G5.8**).
#' @srrstatsTODO {NW6.11} **Benchmark network tests** *using networks with known properties, such as standard data sets from the literature or networks constructed to have analytically known results (for example, paths, cycles, stars, and complete networks), or generated by algorithms with known statistical properties* (extending **G5.0** and **G5.4**).
#' @srrstatsTODO {NW6.12} *Where results are expected to be mathematically consistent between directed and undirected representations of the same network, demonstrate that this is the case.*
#' @srrstatsTODO {NW6.13} *Network software should include tests which demonstrate and confirm the scaling of algorithmic efficiency with network size* (**NW1.1**).
#' @srrstatsTODO {NW6.14} *Demonstrate that results are invariant, or change only in the expected manner, when the order of vertices or edges in input data is permuted* (extending **G5.9**).
#' @noRd
NULL




