// The process environment, a data export of msvcrt.dll.
extern "C" __declspec(dllimport) char** _environ;

__declspec(noinline) int below_limit(const void* p)
{
    return p < _environ ? -38 : -37;
}

int entry()
{
    return below_limit(&_environ);
}
