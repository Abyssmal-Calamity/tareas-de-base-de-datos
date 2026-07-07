# soluciones
## 1.1
$\pi_{color}(\sigma_{sname='albert'}(sailors)\bowtie_{reserve}\bowtie_{boats})$
## 1.2
$\pi_{sid}(\sigma_{rating>=8}(sailors))\cup\pi_{sid}(\sigma_{bid=103}(reserves))$
## 2.1
$\pi_{sname}(\pi_{sid}(sailors)-\pi_{sid}(\sigma_{color='red'}(boats) \bowtie_{reserves}))$
## 2.2
$\pi_{sid}(\sigma_{age>20}(sailors))-\pi_{sid}(\sigma_{color='red'}(boats)\bowtie_{reserves})$
## 3.1
$\pi_{sname} (\sigma_{r1.bid \neq r2.bid} (Sailors \bowtie (\rho_{r1}(Reserves) \bowtie_{r1.sid=r2.sid} \rho_{r2}(Reserves)))) $
## 3.2
$\pi_{s.sid} (\sigma_{s.rating > b.rating} (\rho_{s}(Sailors) \times \rho_{b}(\sigma_{sname='Bob'}(Sailors))))$
## 3.3
$\pi_{sid}(Sailors) - \pi_{s.sid} (\sigma_{s.rating \leq b.rating} (\rho_{s}(Sailors) \times \rho_{b}(\sigma_{sname='Bob'}(Sailors))))$
## 4.1
$\pi_{sname} (Sailors \bowtie (\pi_{sid, bid}(Reserves) \div \pi_{bid}(Boats)))$
## 4.2
$\pi_{sname} (Sailors \bowtie (\pi_{sid, bid}(Reserves) \div \pi_{bid}(\sigma_{bname='BigBoat'}(Boats))))$
## 4.3
$\pi_{s1.sid, r2.bid} (\sigma_{s2.rating < s1.rating} (\rho_{s1}(Sailors) \times (\rho_{s2}(Sailors) \bowtie \rho_{r2}(Reserves))))$
## 4.3-2
$\pi_{sname} (Sailors \bowtie (\pi_{sid}(Sailors) - \pi_{s1.sid}(Faltantes)))$
## 5.1
$\pi_{sid}(Sailors) - \pi_{s1.sid}(\sigma_{s1.age < s2.age} (\rho_{s1}(Sailors) \times \rho_{s2}(Sailors)))$
## 5.2
$\pi_{sname, age} (Sailors \bowtie (\pi_{sid}(Sailors) - \pi_{s1.sid}(\sigma_{s1.age < s2.age} (\rho_{s1}(Sailors) \times \rho_{s2}(Sailors)))))$

