## 1
$\pi_{color}(\sigma_{sname='Albert'}(sailors)\bowtie(reserves) \bowtie(boats))$
## 2
$\pi_{sid}(\sigma_{rating\ge8}(sailors))\cup\pi_{sid}(\sigma_{bid=103}(reserves))$
## 3
$\pi_{sname}(sailors)-\pi_{sname}(sailors\bowtie(reserves)\bowtie\sigma_{color='red'}(boats))$
## 4
$\pi_{sid}(\sigma_{age>20}(sailors))-\pi_{sid}(reserves\bowtie\sigma_{color='red'}(boats))$
## 5
$\pi_{s.sname}(\sigma_{r1.bid\neq r2.bid}(\rho_{s}(sailors)\bowtie_{s.sid=r1.sid}\rho_{r1}(reserves)\bowtie_{s.sid=r2.sid} \rho_{r2}(reserves)))$
## 6
$\pi_{sname}(sailors\bowtie(\pi_{sid,bid}(reserves)\div\pi_{bid}(boats)))$
## 7
$\pi_{sname}(sailors\bowtie(\pi_{sid,bid}(reserves)\div\pi_{bid}(\sigma_{bname='BigBoat'}(boats))))$
## 8
$\pi_{sname}(\sigma_{color='red'}(parts)\bowtie catalog\bowtie suppliers)$
## 9
$\pi_{sid}(\sigma_{color='red' \vee color='green'}(parts)\bowtie catalog)$
## 10
$\pi_{sid}(\sigma_{color='red'}(parts)\bowtie catalog)\cup\pi_{sid}(\sigma_{address='21 George Street'}(suppliers))$
## 11
$\pi_{sid}(\sigma_{color='red'}(parts)\bowtie catalog)\cap\pi_{sid}(\sigma_{color='green'}(parts)\bowtie catalog)$
## 12
$\pi_{c1.sid, c2.sid}(\rho_{c1}(catalog)\bowtie_{c1.pid=c2.pid\wedge c1.cost>c2.cost}\rho_{c2}(catalog))$
## 13
$\pi_{sid}(suppliers)-\pi_{sid}(catalog\bowtie\sigma_{color\neq'red'}(parts))$
## 14
$\pi_{sid,pid}(catalog)\div\pi_{pid}(parts)$
## 15
$\pi_{b.name, b.salary}(\sigma_{e.salary>100}(\rho_{b}(employees)\bowtie_{b.number=sv.boss}\rho_{sv}(supervises)\bowtie_{sv.employee=e.number}\rho_{e}(employees)))$
## 16
$\pi_{b.name, e.name}(\sigma_{e.salary>b.salary}(supervises\bowtie_{boss=b.number}\rho_{b}(employees)\bowtie_{employee=e.number}\rho_{e}(employees)))$
## 17
$\pi_{name}(employees\bowtie_{number=x}\rho_{x}(\pi_{number}(employees)-\pi_{employee}(supervises)))$
## 18
$\pi_{c.name, a.atime}(\sigma_{a.adate='2026-02-14'\wedge s.name='Giuliano'}(\rho_{a}(appointments)\bowtie_{a.sid=s.sid}\rho_{s}(staff)\bowtie_{a.cid=c.cid}\rho_{c}(clients)))$
## 19
$\pi_{service}(appointments)$
## 20
$\pi_{name, phone}(clients)-\pi_{name, phone}(clients\bowtie\sigma_{service='manicure'}(appointments))$