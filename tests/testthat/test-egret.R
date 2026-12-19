context("test EGRET result")

test_that("EGRET function works", {
  for (f in c("toy_qbic.txt", "toy_genotype.vcf", "toy_motif_prior.txt", "toy_expr.txt",
              "toy_ppi_prior.txt", "toy_eQTL.txt", "toy_map.txt", "EgretGT.RData")) {
    netzoo_download(file.path("unittest_datasets", "egret", f))
  }
  
  qbic <- read.table(file = "toy_qbic.txt", header = FALSE)
  vcf <- read.table("toy_genotype.vcf", header = FALSE, sep = "\t", stringsAsFactors = FALSE, colClasses = c("character", "numeric", "character", "character", "character", "character", "character", "character", "character", "character"))
  motif <- read.table("toy_motif_prior.txt", sep = "\t", header = FALSE)
  expr <- read.table("toy_expr.txt", header = FALSE, sep = "\t", row.names = 1)
  ppi <- read.table("toy_ppi_prior.txt", header = FALSE, sep = "\t")
  qtl <- read.table("toy_eQTL.txt", header = FALSE)
  nameGeneMap <- read.table("toy_map.txt", header = FALSE)
  tag <- "my_toy_egret_run"

  runEgret(qtl,vcf,qbic,motif,expr,ppi,nameGeneMap,tag)
  load("EgretGT.RData")
  load("my_toy_egret_run_egret.RData")
  load("my_toy_egret_run_panda.RData")
  expect_equal(regnetE,regnetEServer,tolerance=1e-5)
  expect_equal(regnetP,regnetPServer,tolerance=1e-5)
})