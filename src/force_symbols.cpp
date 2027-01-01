#include <Rcpp.h>

// Only allow the C++ functions to be called by their registered symbol.
// Without this, CRAN gives the NOTE
// 'Please ensure forceSymbols = TRUE in 'tracerer.so''
// [[Rcpp::init]]
void force_symbols(DllInfo *dll) {
  R_forceSymbols(dll, TRUE);
}
