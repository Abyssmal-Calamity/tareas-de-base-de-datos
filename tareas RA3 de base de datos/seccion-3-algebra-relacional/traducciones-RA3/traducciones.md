## 1
$\sigma_{dest='New Delhi'}(flight)$
## 2
$\pi_{p.pname}(\rho_{p}(passenger) \bowtie_{p.pid = b.pid} \rho_{b}(booking))$
## 3
$\sigma_{fdate='2020-12-01' ∧ time='16:00'}(flight)\cap \sigma_{fdate='2020-12-02' ∧ time='16:00'}(flight)$
## 4
$\pi_{p.pid, p.pname}(\rho_{p}(passenger) \bowtie_{p.pid = d.pid} \rho_{d}(\pi_{pid}(passenger) − \pi_{pid}(booking)))$
## 5
$\pi_{p.pid,p.pname,p.pcity}(\sigma_{p.gender='male'^a.aname='jet}(\rho_{p}(passanger)\bowtie_{p.pid=b.pid}\rho_{b}(booking)\bowtie_{b.aid}\rho_{a}(agency)))$