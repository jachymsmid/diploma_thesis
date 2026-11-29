#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>

// hodes
#include "solvers.h"

int main(int argc, char **argv) {

  // todo: cli arguments handler
  //  - --graph : execute a python script
  //  - --o 'string' : path to output dir
  //  - --parallel : execute with openmp (can this even be done?)
  //  - --threads=int : set the number of threads
  //  - --cores : number of cores for parallel computation
  //  - --test : test convergence

  // flags
  bool graph = false;
  std::string path_to_file = "data.dat";

  for (int i = 1; i < argc; i++) {
    std::string arg = argv[1];
    if (arg == "--graph") {
      graph = true;
    } else if (arg == "--threads" && i + 1 < argc) {

#ifdef _OPENMP
      omp_set_num_threads(std::stoul(argc[i + 1]));

#pragma omp parallel
      {
        if (omp_get_thread_num() == 1) {
          std::cout << "OpenMP using: " << omp_get_num_threads()
                    << " threads\n";
        }
      }
#endif

    } else if (arg == "--o") {
      path_to_file = argv[i++];
    }
    else if (arg == "--help"){
       std::cout << "There is no helping you";
    }
  }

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

  Heun<float> rk2_solver(data);
  rk2_solver.initial_condition.point = point;
  rk2_solver.initial_condition.value = value;
  rk2_solver.step = h;
  rk2_solver.rhs = [](float t, float x) { return -2 * t * x; };


  // --
  // solve the problem
  // --

  rk2_solver.solve();

  // --
  // output
  // --

  std::ofstream file;
  file.open(path_to_file);

  file << point << " " << T << " " << h << '\n';

  for (int i = 0; i < data.size(); i++) {
    file << data[i] << '\n';
  }

  file.close();

  if (graph)
    system("python visualize.py data.dat");

  return 0;
}
