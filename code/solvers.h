#pragma once

//    _   _  ___  ____  _____ ____
//   | | | |/ _ \|  _ \| ____/ ___|
//   | |_| | | | | | | |  _| \___ \
//   |  _  | |_| | |_| | |___ ___) |
//   |_| |_|\___/|____/|_____|____/
//
//   Header only Ordinary Differential Equation Solver
//
//   Developed by: Jachym Smid
//   !! No generative AI was used to make this library !!
//   Spreading the library is permitted
//

#include "omp.h"
#include <functional>
#include <iostream>
#include <vector>

/**
 * @struct InitialCondition
 * @brief  Simple tuple holding the initial condition data.
 */
struct InitialCondition {
  float point;
  float value;
};

template <class RealNumber = float> struct Euler {

  // todo: initializer
  Euler(std::vector<RealNumber> &data_) : data(data_) {}

  // integration step
  RealNumber step;

  // data object
  std::vector<RealNumber> &data;

  // initial condition
  InitialCondition initial_condition;

  // rhs function
  std::function<RealNumber(RealNumber, RealNumber)> rhs;

  void solve() {

#if DEBUG
    std::cout << "Initialized the Euler solver with:\n\t"
                 "step: "
              << step
              << "\n\t"
                 "initial condition: "
              << initial_condition.value
              << "\n\t"
                 "start time: "
              << initial_condition.point
              << "\n\t"
                 "final time: "
              << initial_condition.point + step * data.size() << '\n';
#endif

    data[0] = initial_condition.value;
    float t = 0;

#ifdef _OPENMP
#pragma omp parallel for
#endif
    for (int i = 1; i < data.size(); i++) {
      data[i] = data[i - 1] + step * rhs(t, data[i - 1]);
      t += step;
    }
  }
};

template <class RealNumber = float> struct Heun {

  // constructor
  Heun(std::vector<RealNumber> &data_) : data(data_) {}

  // integration step
  RealNumber step;

  // data object
  std::vector<RealNumber> &data;

  // initial condition
  InitialCondition initial_condition;

  // rhs function
  std::function<RealNumber(RealNumber, RealNumber)> rhs;

  void solve() {

#if DEBUG
    std::cout << "Initialized the Runge-Kutta 2 solver with:\n\t"
                 "step: "
              << step
              << "\n\t"
                 "initial condition: "
              << initial_condition.value
              << "\n\t"
                 "start time: "
              << initial_condition.point
              << "\n\t"
                 "final time: "
              << initial_condition.point + step * data.size() << '\n';
#endif

    data[0] = initial_condition.value;
    float t = 0.0F;
    float k1 = 0.0F;
    float k2 = 0.0F;

#ifdef _OPENMP
#pragma omp parallel for
#endif
    for (int i = 1; i < data.size(); i++) {
      k1 = rhs(t, data[i - 1]);
      k2 = rhs(t + step, data[i - 1] + k1 * step);
      data[i] = data[i - 1] + step * (0.5 * k1 + 0.5 * k2);
      t += step;
    }
  }
};
