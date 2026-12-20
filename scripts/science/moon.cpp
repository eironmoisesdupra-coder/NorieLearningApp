#include <algorithm>
#include <cmath>
#include <fstream>
#include <random>
#include <vector>

struct Point { double x, y, z; };
struct Crater { Point center; double radius; };

Point sphere(double longitude, double height) {
    const double radius = std::sqrt(std::max(0., 1 - height * height));
    return {radius * std::cos(longitude), height, radius * std::sin(longitude)};
}

int main(int argc, char** argv) {
    if (argc != 2) return 1;
    std::ofstream mesh(argv[1]);
    std::mt19937 engine(146);
    std::uniform_real_distribution<double> unit(0., 1.);
    constexpr double pi = 3.141592653589793;
    std::vector<Crater> craters;
    for (int index = 0; index < 460; ++index) {
        const double longitude = 2 * pi * unit(engine);
        craters.push_back({sphere(longitude, 2 * unit(engine) - 1),
                           .019 + .113 * std::pow(unit(engine), 4)});
    }
    constexpr int rows = 192, columns = 2 * rows;
    mesh << "v 0 -1 0\n";
    for (int row = 1; row < rows; ++row) {
        for (int col = 0; col < columns; ++col) {
            const auto point = sphere(2 * pi * col / columns, -std::cos(pi * row / rows));
            double scale = 1 + .0018 * (unit(engine) - .5);
            for (const auto& crater : craters) {
                const auto& center = crater.center;
                const double dot = point.x * center.x + point.y * center.y + point.z * center.z;
                const double squared = std::max(0., 2 - 2 * dot) / (crater.radius * crater.radius);
                if (squared > 2) continue;
                const double rim = (std::sqrt(squared) - 1) / .17;
                scale += crater.radius * (.06 * std::exp(-rim * rim) - .16 * std::max(0., 1 - squared));
            }
            mesh << "v " << point.x * scale << ' ' << point.y * scale << ' ' << point.z * scale << '\n';
        }
    }
    mesh << "v 0 1 0\n";
    const int north = 2 + (rows - 1) * columns;
    for (int col = 0; col < columns; ++col) {
        int left = 2 + col, right = 2 + (col + 1) % columns;
        mesh << "f 1 " << left << ' ' << right << '\n';
        for (int row = 1; row < rows - 1; ++row) {
            mesh << "f " << left << ' ' << left + columns << ' ' << right + columns << ' ' << right << '\n';
            left += columns;
            right += columns;
        }
        mesh << "f " << north << ' ' << right << ' ' << left << '\n';
    }
    mesh.close();
    return mesh.fail() ? 1 : 0;
}