#include "shuffle.h"

#include <stdlib.h>
#include <stdio.h>
#include <time.h>




int IDshuffle() {
    srand(time(NULL));      // rand seed to current time
    int genID;          // to add to the list
    genID = rand();
    return genID;
}
