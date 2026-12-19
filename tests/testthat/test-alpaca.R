context("test ALPACA result")

test_that("ALPACA works", {
  
  netzoo_download("unittest_datasets/alpaca/alpaca.RData")
  load("./alpaca.RData")
  
  simp.alp <- alpaca(simp.mat,NULL,verbose=F)
  
  expect_equal(as.vector(simp.alp[[1]]),simp.memb)
  
  
})


