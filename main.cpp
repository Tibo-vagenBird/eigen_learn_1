#include <iostream>
#include <Eigen/Core>

int main() {
    Eigen::Matrix3d m;
    m << 1, 2, 3,
         4, 5, 6,
         7, 8, 9;

    std::cout << "Matrix:\n" << m << "\n";
    std::cout << "Trace: " << m.trace() << "\n";
    return 0;
}
