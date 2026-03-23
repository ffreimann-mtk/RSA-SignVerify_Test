#include <stdlib.h>

#include "rsa_sign_verify.h"

int main (int     argc,
          char**  argv)
{
    int loop_cnt = 1;


    if (argc > 1)
    {
        loop_cnt = (int) strtoul (argv [1], NULL, 10);
    }

    return (rsa_sign_verify_test (loop_cnt));
}
