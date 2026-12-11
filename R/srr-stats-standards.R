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
#' @srrstatsNA {NW3.0, NW3,1} Users may input sparse matrices, but as 0-value edges are
#' meaningful for fuzzy cognitive maps, sparse matrix inputs are converted throughout
#' the package.
#' @srrstatsNA {NW4.1, NW4.a} No re-implementations of network-specific routines introduced
#' @srrstatsNA {NW4.4a} No routines use an internally fixed number of maximal iterations.
#' @srrstatsNA {NW4.5} Multi-dimensional loops coded in R to maintain package context
#' parameters
#' @srrstatsNA {NW4.7, NW4.7a, NW4.8, NW5.6, NW6.5, NW6.6} No network "grouping" algorithms used
#' @srrstatsNA {NW5.1} Empty return objects not used
#' @srrstatsNA {NW6.12} Undirected networks not used
#' @noRd
NULL


#' @srrstatsTODO {NW2.4} *Network software which accepts generic input structures should document, and where input permits should assert, expectations on whether networks are directed, and whether they may contain self-loops or multiple edges. In particular, adjacency matrices intended to represent undirected networks should be confirmed to be symmetric.*
#' @srrstatsTODO {NW5.8} *Network software which returns networks as outputs should either return them in the same form as the corresponding inputs, or follow the guidance of **NW2.0** in using, or demonstrating conversion to, a common representation.*
#' @srrstatsTODO {NW6.0} *Software which accepts multiple network classes should demonstrate that equivalent networks submitted in each class yield equivalent results, and that classes which are not accepted yield the expected error messages* (**NW2.0**--**NW2.2**).
#' @srrstatsTODO {NW6.2} *Software which uses sparse representations should demonstrate that results from sparse input are identical to those from equivalent full representations, and that return objects retain sparse structure where documented* (**NW3.0**, **NW3.1**).
#' @srrstatsTODO {NW6.10} **Network edge condition tests** *to demonstrate expected behaviour for extreme networks, including as a minimum: the empty network (no edges); networks with a single vertex; networks with isolated vertices or multiple disconnected components; networks with self-loops or multiple edges (where these are not prohibited); and complete networks* (extending **G5.8**).
#' @srrstatsTODO {NW6.14} *Demonstrate that results are invariant, or change only in the expected manner, when the order of vertices or edges in input data is permuted* (extending **G5.9**).
#' @noRd
NULL





