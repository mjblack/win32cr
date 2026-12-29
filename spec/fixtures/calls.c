// Functions that take and return every kind of value, for spec/calls_spec.cr.
// Built without the C runtime.
#define EXPORT __declspec(dllexport)
int _fltused;

void *memcpy(void *to, const void *from, size_t size);
void *memset(void *to, int value, size_t size);
#pragma function(memcpy, memset)
void *memcpy(void *to, const void *from, size_t size) { for (size_t i = 0; i < size; i++) ((volatile char *)to)[i] = ((const char *)from)[i]; return to; }
void *memset(void *to, int value, size_t size) { for (size_t i = 0; i < size; i++) ((volatile char *)to)[i] = (char)value; return to; }

// Structs of N bytes: returned, and passed between and after other arguments.
#define BYTES(N) \
  typedef struct { unsigned char b[N]; } Bytes##N; \
  EXPORT Bytes##N returnBytes##N(Bytes##N a, int k, double d, Bytes##N z) { \
    for (int i = 0; i < N; i++) a.b[i] = (unsigned char)(a.b[i] * k + z.b[i] + (int)d); \
    return a; \
  } \
  EXPORT long long passBytes##N(int p, Bytes##N a, float f, Bytes##N b, long long q, Bytes##N c) { \
    long long r = p + q + (long long)f; \
    for (int i = 0; i < N; i++) r = r * 3 + a.b[i] + 2 * b.b[i] + 5 * c.b[i]; \
    return r; \
  }
BYTES(1) BYTES(2) BYTES(3) BYTES(4) BYTES(5) BYTES(6) BYTES(7) BYTES(8)
BYTES(9) BYTES(12) BYTES(15) BYTES(16) BYTES(17) BYTES(24) BYTES(32)

// The same for structs of N numbers, which ARM64 passes in other registers.
#define NUMBERS(NAME, TYPE, N) \
  typedef struct { TYPE v[N]; } NAME##N; \
  EXPORT NAME##N return##NAME##N(NAME##N a, TYPE k, int d, NAME##N z) { \
    for (int i = 0; i < N; i++) a.v[i] = a.v[i] * k + z.v[i] + d; \
    return a; \
  } \
  EXPORT double pass##NAME##N(int p, NAME##N a, TYPE f, NAME##N b, long long q, NAME##N c) { \
    double r = p + q + f; \
    for (int i = 0; i < N; i++) r = r * 3 + a.v[i] + 2 * b.v[i] + 5 * c.v[i]; \
    return r; \
  }
NUMBERS(Float, float, 1) NUMBERS(Float, float, 2) NUMBERS(Float, float, 3) NUMBERS(Float, float, 4) NUMBERS(Float, float, 5)
NUMBERS(Double, double, 1) NUMBERS(Double, double, 2) NUMBERS(Double, double, 3) NUMBERS(Double, double, 4)

typedef struct { double d; int i; } Mixed;
typedef Mixed (*Callback)(Mixed, int, double);
EXPORT Mixed callBack(int a, Callback callback, Mixed value, double d) { return callback(value, a, d); }

EXPORT float multiply(float a, float b) { return a * b; }
EXPORT double add(double a, float b, long long c, unsigned char d, short e, double f) { return a + b + c + d + e + f; }
EXPORT unsigned long long invert(unsigned long long a) { return ~a; }
EXPORT unsigned char toByte(int a) { return (unsigned char)a; }
EXPORT short toShort(int a) { return (short)a; }
static int stored;
EXPORT void store(int a) { stored = a; }
EXPORT int load(void) { return stored; }
