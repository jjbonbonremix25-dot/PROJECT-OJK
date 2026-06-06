cd "D:\dokumen\SEC"
global data "D:\dokumen\SEC"
global output "D:\dokumen\SEC"
global log "D:\dokumen\SEC"

log using "SEC"
set obs 41
gen n = _n - 1
gen QUATERLY = tq(2025q1) - n
format QUATERLY %tq
tsset QUATERLY


*uji augmented dickey-fuller
dfuller GDP
dfuller d.GDP
dfuller GUI
dfuller d.GUI
dfuller BIRATE
dfuller d.BIRATE
dfuller IHSG
dfuller d.IHSG
dfuller INF
dfuller d.INF
dfuller VOLTECH
dfuller d.VOLTECH

tsline d.GDP d.IHSG d.GUI d.BIRATE d.INF d.VOLTECH

varsoc d.GDP d.IHSG d.GUI d.BIRATE d.INF d.VOLTECH

var d.GDP d.IHSG d.GUI d.BIRATE d.INF d.VOLTECH, lags(4/6)

**# Bookmark #3
vargranger
varstable, graph
tsline gdp ihsg gepui birate inf
vecrank gdp ihsg gepui birate inf
vec gdp ihsg gepui birate inf, lags(1) rank(1)
estat ect

irf create wita11, step(5) set(wita11)
irf graph irf
irf table irf

*forecast error 
irf graph fevd
irf table fevd


log close 
