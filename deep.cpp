int rejected;

__declspec(noinline) bool check(const volatile unsigned char* p)
{
#pragma clang loop unroll(full)
    for (int i = 0; i < 2048; ++i)
        if (p[i] != (unsigned char)i)
        {
            ++rejected;
            return false;
        }
    return true;
}

unsigned char table[2048];

int entry()
{
    return check(table);
}
