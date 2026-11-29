#include "solvers.h"
#include <cstdlib>
#include <fstream>
#include <iostream>

int main() {

  // todo: cli arguments handler
  //  - --graph : execute a python script
  //  - --o 'string' : path to output dir
  //  - --parallel : execute with openmp (can this even be done?)
  //  - --threads=int : set the number of threads
  //  - --cores : number of cores for parallel computation
  //  - --test : test convergence

#ifdef _OPENMP
   omp_set_num_threads(4);

#pragma omp parallel
  {
     if (omp_get_thread_num() == 1)
     {
       std::cout << "OpenMP using: " << omp_get_num_threads() << " threads\n";
     }
  }
#endif
  // --
  // define parameters
  // --

  constexpr float value = 1.0F;
  constexpr float point = 0.0F;

  // do I need end time? the data vector is supplied, so I know its size
  // but what if the supplied data object doesnt implement .size()?
  constexpr float T = 1.0F;
  constexpr float h = 0.01;

  constexpr int data_size = (int)(T - point) / h;
  std::vector<float> data(data_size);

  // --
  // define the solver
  // --

  Euler<float> euler_solver(data);
  euler_solver.initial_condition.point = point;
  euler_solver.initial_condition.value = value;
  euler_solver.step = h;
  euler_solver.rhs = [](float t, float x) { return -2 * t * x; };

  // --
  // solve the problem
  // --

  euler_solver.solve();

  // --
  // output
  // --

  std::ofstream file;
  file.open("data.dat");

  file << point << " " << T << " " << h << '\n';

  for (int i = 0; i < data.size(); i++) {
    file << data[i] << '\n';
  }

  file.close();

  return 0;
}
