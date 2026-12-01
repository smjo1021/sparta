// partner_radeq.cpp — C++ twin of partners/partner_radeq.py (Phase 9 partner-swap drill).
// Usage: partner_radeq config.xml Name centroids.txt [twall emis threshold heatfluxName temperatureName logfile]
// Same law as SPARTA's fix surf/temp: T = pow(q/(emis*sigma),0.25) if q > threshold else twall.
#include <precice/precice.hpp>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

int main(int argc, char **argv)
{
  if (argc < 4) {
    std::fprintf(stderr,"usage: %s config.xml Name centroids.txt [twall emis threshold qName TName logfile]\n",argv[0]);
    return 1;
  }
  std::string config = argv[1], name = argv[2], centfile = argv[3];
  double twall     = argc > 4 ? std::atof(argv[4]) : 100.0;
  double emis      = argc > 5 ? std::atof(argv[5]) : 0.9;
  double threshold = argc > 6 ? std::atof(argv[6]) : 1.0e-6;
  std::string qname = argc > 7 ? argv[7] : "HeatFlux";
  std::string tname = argc > 8 ? argv[8] : "Temperature";
  std::string logname = argc > 9 ? argv[9] : "partner_log.txt";
  const std::string mesh = "MR-Mesh";
  const double SB_SI = 5.670374419e-8;
  const double prefactor = 1.0 / (emis * SB_SI);

  precice::Participant p(name, config, 0, 1);
  int dim = p.getMeshDimensions(mesh);

  std::vector<int> sids;
  std::vector<double> coords;
  std::ifstream in(centfile);
  std::string line;
  while (std::getline(in,line)) {
    if (line.empty() || line[0] == '#') continue;
    std::istringstream ss(line);
    int id; ss >> id; sids.push_back(id);
    for (int d = 0; d < dim; d++) { double x; ss >> x; coords.push_back(x); }
  }
  int n = (int) sids.size();
  std::vector<precice::VertexID> vids(n);
  p.setMeshVertices(mesh, coords, vids);
  if (p.requiresInitialData()) { std::fprintf(stderr,"PARTNER: initial data not supported\n"); return 1; }
  p.initialize();

  std::FILE *log = std::fopen(logname.c_str(),"w");
  std::fprintf(log,"# window id q T\n");
  std::vector<double> q(n), T(n);
  int k = 0;
  while (p.isCouplingOngoing()) {
    k++;
    p.readData(mesh, qname, vids, 0.0, q);
    for (int i = 0; i < n; i++)
      T[i] = (q[i] > threshold) ? std::pow(prefactor * q[i], 0.25) : twall;
    p.writeData(mesh, tname, vids, T);
    for (int i = 0; i < n; i++) std::fprintf(log,"%d %d %.17g %.17g\n",k,sids[i],q[i],T[i]);
    p.advance(p.getMaxTimeStepSize());
  }
  p.finalize();
  std::fclose(log);
  std::printf("PARTNER: finished after %d windows\n",k);
  return 0;
}
