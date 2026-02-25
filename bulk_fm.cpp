/*  -------------------------------
            bulk_fm.cpp
    -------------------------------

    Magnetisation of bulk p-spin FM

    ------------------------------- 
    Last updated: Feb 25, 2026
    -------------------------------
*/

# include <iostream>
# include <fstream>
# include <cstdio>
# include <cmath>
# include <string>
# include <omp.h>

using namespace std;

const double dT = 0.0001;
const double gam = 0.5;

int p, n;
double T, T_min, T_max;
double m, lambda;

void do_iterations(void);

int main(int argc, char* argv[]) {

    clock_t cpu_start = clock();
    time_t wall_start = omp_get_wtime();

    p           = atoi(argv[1]);
    T_min       = atof(argv[2]);
    T_max       = atof(argv[3]);
    n           = atoi(argv[4]);
    string id   = argv[5];

    cout << "# p=" << p << endl;
    cout << "# omp_get_max_threads()=" << omp_get_max_threads() << endl;

    string filename = "m-"+id+".file";
    ofstream fout(filename);
    fout << " # T, m, lambda" << endl; 
     
    m = 1.0;

    for ( T=T_min; T<T_max; T+=dT) {

        cout << "# T=" << T << endl;

        do_iterations();
       
        lambda = 1.0/(1.0 - m) - p*(p-1)*gam*pow(m, p-2)/T; 
        fout << T << " " << m << " " << lambda << endl; 
    }

    clock_t cpu_end = clock();
    time_t wall_end = omp_get_wtime();
    double cpu_time = double(cpu_end - cpu_start)/CLOCKS_PER_SEC;
    double wall_time= wall_end - wall_start;
    cout << "CPU time: " << cpu_time << "s " << cpu_time/60.0 << "m " << endl;
    cout << "Wall time: " << wall_time << "s " << wall_time/60.0 << "m " << endl;
    
    return 0;
}

void do_iterations() {

    int n_itr = 0;
    while(n_itr++ < n) m = tanh((gam/T)*p*pow(m, p-1));


}

//double f0 = -log(2); 
        //double f  = ms*atanh(ms) - log(2*cosh(atanh(ms))) - (gamma/T)*pow(ms, p);
        //mt = (f0<f)? 0.0: ms; 

