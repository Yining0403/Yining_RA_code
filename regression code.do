gen lnpop = ln(population)
gen lnage = ln(ageover65)
gen lnexp = ln(export)
gen lngdp = ln(gdp)
gen lnhf = ln(healthfee)
gen lndis = ln(distence)
gen lnage = ln(ageover65)
gen lncgdp = ln(chinagdp)
reg lnexp lngdp lncgdp lnpop lnhf lnage lndis lan ta ca cb
