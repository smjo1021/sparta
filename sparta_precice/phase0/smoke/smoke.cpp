// T0.1 smoke test: link against libprecice and print its version. No coupling is set up.
#include <precice/precice.hpp>
#include <precice/Tooling.hpp>
#include <precice/Version.h>
#include <iostream>
int main() {
  std::cout << "precice version info: " << precice::getVersionInformation() << std::endl;
  std::cout << "PRECICE_VERSION macro: " << PRECICE_VERSION << std::endl;
  return 0;
}
