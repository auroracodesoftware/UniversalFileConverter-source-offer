/*
 * Minimal config.h for building LAME libmp3lame on Android via CMake.
 *
 * Upstream LAME normally generates this via autotools. For this app we
 * compile libmp3lame directly with the Android NDK, so we provide a small
 * hand-written config that matches typical Android targets.
 */

#ifndef LAME_CONFIG_H
#define LAME_CONFIG_H

#define PACKAGE "lame"
#define VERSION "3.100"

/* Android/NDK provides ANSI C / POSIX headers. */
#define STDC_HEADERS 1

#define HAVE_STDINT_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_STRINGS_H 1
#define HAVE_MEMORY_H 1
#define HAVE_LIMITS_H 1
#define HAVE_ERRNO_H 1
#define HAVE_FCNTL_H 1
#define HAVE_UNISTD_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TIME_H 1
#define TIME_WITH_SYS_TIME 1
#define HAVE_GETTIMEOFDAY 1
#define HAVE_STRTOL 1

/*
 * LAME's autotools normally provides these IEEE754 typedefs if the system
 * headers don't. Android's bionic headers do not define ieee754_float32_t
 * (or the related types) by default, but libmp3lame expects them.
 */
#undef HAVE_IEEE754_FLOAT32_T
typedef float ieee754_float32_t;

#undef HAVE_IEEE754_FLOAT64_T
typedef double ieee754_float64_t;

#undef HAVE_IEEE854_FLOAT80_T
typedef long double ieee854_float80_t;

/* Used by libmp3lame sources */
#define HAVE_MEMCPY 1
#define HAVE_STRCHR 1

/* Optional accel backends are disabled for portability. */
#undef HAVE_NASM
#undef HAVE_MPGLIB
#undef HAVE_XMMINTRIN_H

/* IEEE754 compatible machine (arm/x86). */
#define TAKEHIRO_IEEE754_HACK 1

/* Big endian is not expected for our supported Android ABIs. */
#undef WORDS_BIGENDIAN

/* Keep consistent behavior for non-C++ compilation units. */
#ifndef __cplusplus
# ifndef inline
#  define inline __inline__
# endif
#endif

#endif /* LAME_CONFIG_H */
