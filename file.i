# 1 "file.c"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "file.c"


# 1 "C:\\src\\Flipper\\Defender.h" 1

       
# 13 "C:\\src\\Flipper\\Defender.h"
 static int count = 0;







 __asm__("dc.b 0x4e, 0xF9");
 __asm__("dc.l 0x400 + _start");


 __asm__("dc.b 0x55, 0xAA, 0x01, 0x80");
 __asm__("dc.b 'D', 'E', 'F', 'E', 'N', 'D', 'E', 'R' ");
 __asm__("dc.l _start");
 __asm__("dc.l _bss_end");
 __asm__("dc.b 0x01");
 __asm__("dc.b 0x01");
 __asm__("dc.b 0x00, 0x00");
 __asm__("dc.l 0x00");

 void static GDP_CLS();
 void static GDP_SYNC_POS();
 void static GDP_SYNC_NEG();
 void static WAIT_MS();






# 1 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h" 1



# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 1 3
# 10 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\_ansi.h" 1 3
# 10 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\_ansi.h" 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\newlib.h" 1 3
# 14 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\newlib.h" 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\_newlib_version.h" 1 3
# 15 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\newlib.h" 2 3
# 11 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\_ansi.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\config.h" 1 3



# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\ieeefp.h" 1 3
# 5 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\config.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\features.h" 1 3
# 6 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\config.h" 2 3
# 12 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\_ansi.h" 2 3
# 11 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 1 3
# 13 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\_ansi.h" 1 3
# 14 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 1 3 4
# 149 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4

# 149 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4
typedef long int ptrdiff_t;
# 216 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4
typedef long unsigned int size_t;
# 328 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4
typedef long int wchar_t;
# 426 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4
typedef struct {
  long long __max_align_ll __attribute__((__aligned__(__alignof__(long long))));
  long double __max_align_ld __attribute__((__aligned__(__alignof__(long double))));
# 437 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4
} max_align_t;
# 15 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 1 3
# 24 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_types.h" 1 3






# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 1 3
# 41 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef signed char __int8_t;

typedef unsigned char __uint8_t;
# 55 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef short int __int16_t;

typedef short unsigned int __uint16_t;
# 77 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef long int __int32_t;

typedef long unsigned int __uint32_t;
# 103 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef long long int __int64_t;

typedef long long unsigned int __uint64_t;
# 134 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef signed char __int_least8_t;

typedef unsigned char __uint_least8_t;
# 160 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef short int __int_least16_t;

typedef short unsigned int __uint_least16_t;
# 182 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef long int __int_least32_t;

typedef long unsigned int __uint_least32_t;
# 200 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef long long int __int_least64_t;

typedef long long unsigned int __uint_least64_t;
# 214 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_default_types.h" 3
typedef long long int __intmax_t;







typedef long long unsigned int __uintmax_t;







typedef long int __intptr_t;

typedef long unsigned int __uintptr_t;
# 8 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\_types.h" 2 3
# 25 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\lock.h" 1 3
# 11 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\lock.h" 3
typedef int _LOCK_T;
typedef int _LOCK_RECURSIVE_T;
# 26 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 2 3


typedef long __blkcnt_t;



typedef long __blksize_t;



typedef __uint64_t __fsblkcnt_t;



typedef __uint32_t __fsfilcnt_t;



typedef long _off_t;





typedef int __pid_t;



typedef short __dev_t;



typedef unsigned short __uid_t;


typedef unsigned short __gid_t;



typedef __uint32_t __id_t;







typedef unsigned short __ino_t;
# 88 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 3
typedef __uint32_t __mode_t;





__extension__ typedef long long _off64_t;





typedef _off_t __off_t;


typedef _off64_t __loff_t;


typedef long __key_t;







typedef long _fpos_t;
# 129 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 3
typedef long unsigned int __size_t;
# 145 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 3
typedef long signed int _ssize_t;
# 156 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 3
typedef _ssize_t __ssize_t;


# 1 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 1 3 4
# 357 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 3 4
typedef unsigned int wint_t;
# 160 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\_types.h" 2 3



typedef struct
{
  int __count;
  union
  {
    wint_t __wch;
    unsigned char __wchb[4];
  } __value;
} _mbstate_t;



typedef _LOCK_RECURSIVE_T _flock_t;




typedef void *_iconv_t;






typedef unsigned long __clock_t;






typedef __int_least64_t __time_t;





typedef unsigned long __clockid_t;


typedef unsigned long __timer_t;


typedef __uint8_t __sa_family_t;



typedef __uint32_t __socklen_t;


typedef int __nl_item;
typedef unsigned short __nlink_t;
typedef long __suseconds_t;
typedef unsigned long __useconds_t;




typedef char * __va_list;
# 16 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 2 3






typedef unsigned long __ULong;
# 38 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
struct _reent;

struct __locale_t;






struct _Bigint
{
  struct _Bigint *_next;
  int _k, _maxwds, _sign, _wds;
  __ULong _x[1];
};


struct __tm
{
  int __tm_sec;
  int __tm_min;
  int __tm_hour;
  int __tm_mday;
  int __tm_mon;
  int __tm_year;
  int __tm_wday;
  int __tm_yday;
  int __tm_isdst;
};







struct _on_exit_args {
 void * _fnargs[32];
 void * _dso_handle[32];

 __ULong _fntypes;


 __ULong _is_cxa;
};
# 93 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
struct _atexit {
 struct _atexit *_next;
 int _ind;

 void (*_fns[32])(void);
        struct _on_exit_args _on_exit_args;
};
# 117 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
struct __sbuf {
 unsigned char *_base;
 int _size;
};
# 181 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
struct __sFILE {
  unsigned char *_p;
  int _r;
  int _w;
  short _flags;
  short _file;
  struct __sbuf _bf;
  int _lbfsize;






  void * _cookie;

  _ssize_t (*_read) (struct _reent *, void *,
        char *, int);
  _ssize_t (*_write) (struct _reent *, void *,
         const char *,
         int);
  _fpos_t (*_seek) (struct _reent *, void *, _fpos_t, int);
  int (*_close) (struct _reent *, void *);


  struct __sbuf _ub;
  unsigned char *_up;
  int _ur;


  unsigned char _ubuf[3];
  unsigned char _nbuf[1];


  struct __sbuf _lb;


  int _blksize;
  _off_t _offset;


  struct _reent *_data;



  _flock_t _lock;

  _mbstate_t _mbstate;
  int _flags2;
};
# 287 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
typedef struct __sFILE __FILE;



struct _glue
{
  struct _glue *_next;
  int _niobs;
  __FILE *_iobs;
};
# 319 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
struct _rand48 {
  unsigned short _seed[3];
  unsigned short _mult[3];
  unsigned short _add;




};
# 608 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
struct _reent
{
  int _errno;




  __FILE *_stdin, *_stdout, *_stderr;

  int _inc;
  char _emergency[25];


  int _unspecified_locale_info;
  struct __locale_t *_locale;

  int __sdidinit;

  void (*__cleanup) (struct _reent *);


  struct _Bigint *_result;
  int _result_k;
  struct _Bigint *_p5s;
  struct _Bigint **_freelist;


  int _cvtlen;
  char *_cvtbuf;

  union
    {
      struct
        {
          unsigned int _unused_rand;
          char * _strtok_last;
          char _asctime_buf[26];
          struct __tm _localtime_buf;
          int _gamma_signgam;
          __extension__ unsigned long long _rand_next;
          struct _rand48 _r48;
          _mbstate_t _mblen_state;
          _mbstate_t _mbtowc_state;
          _mbstate_t _wctomb_state;
          char _l64a_buf[8];
          char _signal_buf[24];
          int _getdate_err;
          _mbstate_t _mbrlen_state;
          _mbstate_t _mbrtowc_state;
          _mbstate_t _mbsrtowcs_state;
          _mbstate_t _wcrtomb_state;
          _mbstate_t _wcsrtombs_state;
   int _h_errno;
        } _reent;



      struct
        {

          unsigned char * _nextf[30];
          unsigned int _nmalloc[30];
        } _unused;
    } _new;



  struct _atexit *_atexit;
  struct _atexit _atexit0;



  void (**(_sig_func))(int);




  struct _glue __sglue;

  __FILE __sf[3];

};
# 814 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\reent.h" 3
extern struct _reent *_impure_ptr ;
extern struct _reent *const _global_impure_ptr ;

void _reclaim_reent (struct _reent *);
# 12 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\cdefs.h" 1 3
# 47 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\cdefs.h" 3
# 1 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 1 3 4
# 48 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\cdefs.h" 2 3
# 13 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3




# 1 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 1 3 4
# 18 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3


# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\xlocale.h" 1 3
# 9 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\xlocale.h" 3
struct __locale_t;
typedef struct __locale_t *locale_t;
# 21 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3



# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\strings.h" 1 3
# 44 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\strings.h" 3


int bcmp(const void *, const void *, size_t) __attribute__((__pure__));
void bcopy(const void *, void *, size_t);
void bzero(void *, size_t);


void explicit_bzero(void *, size_t);


int ffs(int) __attribute__((__const__));


int ffsl(long) __attribute__((__const__));
int ffsll(long long) __attribute__((__const__));
int fls(int) __attribute__((__const__));
int flsl(long) __attribute__((__const__));
int flsll(long long) __attribute__((__const__));


char *index(const char *, int) __attribute__((__pure__));
char *rindex(const char *, int) __attribute__((__pure__));

int strcasecmp(const char *, const char *) __attribute__((__pure__));
int strncasecmp(const char *, const char *, size_t) __attribute__((__pure__));


int strcasecmp_l (const char *, const char *, locale_t);
int strncasecmp_l (const char *, const char *, size_t, locale_t);


# 25 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3




void * memchr (const void *, int, size_t);
int memcmp (const void *, const void *, size_t);
void * memcpy (void *restrict, const void *restrict, size_t);
void * memmove (void *, const void *, size_t);
void * memset (void *, int, size_t);
char *strcat (char *restrict, const char *restrict);
char *strchr (const char *, int);
int strcmp (const char *, const char *);
int strcoll (const char *, const char *);
char *strcpy (char *restrict, const char *restrict);
size_t strcspn (const char *, const char *);
char *strerror (int);
size_t strlen (const char *);
char *strncat (char *restrict, const char *restrict, size_t);
int strncmp (const char *, const char *, size_t);
char *strncpy (char *restrict, const char *restrict, size_t);
char *strpbrk (const char *, const char *);
char *strrchr (const char *, int);
size_t strspn (const char *, const char *);
char *strstr (const char *, const char *);

char *strtok (char *restrict, const char *restrict);

size_t strxfrm (char *restrict, const char *restrict, size_t);


int strcoll_l (const char *, const char *, locale_t);
char *strerror_l (int, locale_t);
size_t strxfrm_l (char *restrict, const char *restrict, size_t, locale_t);


char *strtok_r (char *restrict, const char *restrict, char **restrict);


int timingsafe_bcmp (const void *, const void *, size_t);
int timingsafe_memcmp (const void *, const void *, size_t);


void * memccpy (void *restrict, const void *restrict, int, size_t);
# 76 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 3
char *stpcpy (char *restrict, const char *restrict);
char *stpncpy (char *restrict, const char *restrict, size_t);






char *strdup (const char *) __attribute__((__malloc__)) __attribute__((__warn_unused_result__));

char *_strdup_r (struct _reent *, const char *);

char *strndup (const char *, size_t) __attribute__((__malloc__)) __attribute__((__warn_unused_result__));

char *_strndup_r (struct _reent *, const char *, size_t);
# 100 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 3
int strerror_r (int, char *, size_t)

             __asm__ ("" "__xpg_strerror_r")

  ;







char * _strerror_r (struct _reent *, int, int, int *);


size_t strlcat (char *, const char *, size_t);
size_t strlcpy (char *, const char *, size_t);


size_t strnlen (const char *, size_t);


char *strsep (char **, const char *);


char *strnstr(const char *, const char *, size_t) __attribute__((__pure__));



char *strlwr (char *);
char *strupr (char *);



char *strsignal (int __signo);
# 175 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 3
# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\sys\\string.h" 1 3
# 176 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\string.h" 2 3


# 5 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h" 2
# 1 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include-fixed\\limits.h" 1 3 4
# 6 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h" 2
# 66 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"

# 66 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
typedef unsigned char byte;
typedef signed short word;


int ticks = 0;
char flic = 0;

static int CRITICAL_ADR;
static int CRITICAL_VAL;






 extern int _bss_sta, _bss_end;
 extern int _text_sta, _text_end;
 extern int _data_sta, _data_end;
 extern int _int_handler_sta;



typedef enum {DEC=0, HEX=1, NONE=2, SMALL=3, SLOWTEXT=4} DATA_TYPE;

typedef enum { UNDEF = 999, NE = 0, NW = 1, SW = 2, SE = 3 } Quadrant;



typedef struct ConsoleArgs
{
 int x;
 int y;
 int fontSize;
} ConsoleArgs;

ConsoleArgs consoleArgs;
# 119 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
static void interrupt_OFF() {

 asm("move #0b0010011100000000,%SR");

}

static void interrupt_ON() {

 asm("move #0b0010000000000000,%SR");

}
# 148 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
 int __attribute__ ((noinline)) get_pc() {
  asm("lea get_pc,%a0");
  asm("movel %a0,%d0");
 }
# 166 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
static void initMemory() {



 int* text_sta = &_text_sta;
 int* bss_start = &_bss_sta;
 int* bss_end = &_bss_end;

 int size = bss_end - bss_start;
 memset(bss_start, 0x00, size);

}


static byte toASCII(byte val) {

   byte res = val;

 if (res < 0x0a) {
  res += '0';
 } else {
  res -= 0x0a;
  res += 'A';
 }
 return res;
}
# 205 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
static byte readKey() {


 byte keys;
 byte keyd = (*(unsigned char volatile *) 0xFFFFFED0);

 if (keyd <= 0b10000000) {
  keys = (*(unsigned char volatile *) 0xFFFFFED2);


 }

 return keyd;



}

static word readIOEports() {





 word w = 0;


 byte portA = (*(unsigned char volatile *) 0xFFFFFE60);
 byte portB = (*(unsigned char volatile *) 0xFFFFFE62);

 w = portA + (portB << 8);


 return w;
}

static int NKClib_abs(int x) {
 int mask = (x >> (sizeof(int) * 8 - 1));
 return (x + mask) ^ mask;
}

static int NKClib_sign(int v) {
 return (v > 0) ? 1 : ((v < 0) ? -1 : 0);
}


static int NKClib_divRoundClosest(const int n, const int d)
{
 return ((n < 0) == (d < 0)) ? ((n + d / 2) / d) : ((n - d / 2) / d);
}


static int NKClib_divAndRoundUpShort(int x, int y)
{

 return (x / y) + (x % y) ? 1 : 0;
}


                    int result = 0;
                    int prev = 42;
  int static_result = 0;
  int static_prev = 42;
# 277 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
static int rnd() {

 int a = static_prev;


 static_result = (29 * a) % 5003;

 static_prev = static_result;


 static_result = (static_result % 100) - 1;

 return static_result + 1;
}


static int getRandom() {






 result = (29 * prev) % 5003;

 prev = result;


 result = (result % 100) - 1;

 return result+1;

}


int gArray[500];

void initRandomSeedCache() {

 for (int i = 0; i < 500; i++) {
  result = (29 * (i+8000)) % 5003;
  result = (result % 100) - 1;
  gArray[i] = result + 1;
 }
}

int getRandomSeedCached(int seed) {
# 345 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
 seed = seed % 500;

 return gArray[seed];


}

int getRandomS(int seed) {
# 380 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
 result = (29 * seed) % 5003;






 result = (result % 100) - 1;

 return result + 1;


}
# 407 "C:\\src\\NKC-SMEDLIBS-master\\NKC_UTIL.h"
static int map(int value, int minA, int maxA, int minB, int maxB) {

 return (value - minA) * (maxB - minB) / (maxA - minA) + minB;
}

static Quadrant getQuadrant(int xDiff, int yDiff) {

 if (yDiff > 0) {
  if (xDiff > 0) {
   return NE;
  } else {
   return NW;
  }
 } else {
  if (xDiff > 0) {
   return SE;
  } else {
   return SW;
  }
 }

 return UNDEF;
}

static void bigFunc() {

 volatile int array[1024];

 for (int i=0; i < 1024; i++) {
  array[i] = i;
 }

}
# 45 "C:\\src\\Flipper\\Defender.h" 2

# 1 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h" 1



# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 1 3
# 16 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3
# 1 "c:\\gnu\\sysgcc_f\\lib\\gcc\\m68k-elf\\8.2.0\\include\\stddef.h" 1 3 4
# 17 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 2 3



# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\machine\\stdlib.h" 1 3
# 21 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 2 3

# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\alloca.h" 1 3
# 23 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 2 3
# 33 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3



# 35 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3
typedef struct
{
  int quot;
  int rem;
} div_t;

typedef struct
{
  long quot;
  long rem;
} ldiv_t;


typedef struct
{
  long long int quot;
  long long int rem;
} lldiv_t;




typedef int (*__compar_fn_t) (const void *, const void *);







int __locale_mb_cur_max (void);



void abort (void) __attribute__ ((__noreturn__));
int abs (int);

__uint32_t arc4random (void);
__uint32_t arc4random_uniform (__uint32_t);
void arc4random_buf (void *, size_t);

int atexit (void (*__func)(void));
double atof (const char *__nptr);

float atoff (const char *__nptr);

int atoi (const char *__nptr);
int _atoi_r (struct _reent *, const char *__nptr);
long atol (const char *__nptr);
long _atol_r (struct _reent *, const char *__nptr);
void * bsearch (const void *__key,
         const void *__base,
         size_t __nmemb,
         size_t __size,
         __compar_fn_t _compar);
void *calloc(size_t, size_t) __attribute__((__malloc__)) __attribute__((__warn_unused_result__))
      __attribute__((__alloc_size__(1, 2))) ;
div_t div (int __numer, int __denom);
void exit (int __status) __attribute__ ((__noreturn__));
void free (void *) ;
char * getenv (const char *__string);
char * _getenv_r (struct _reent *, const char *__string);
char * _findenv (const char *, int *);
char * _findenv_r (struct _reent *, const char *, int *);

extern char *suboptarg;
int getsubopt (char **, char * const *, char **);

long labs (long);
ldiv_t ldiv (long __numer, long __denom);
void *malloc(size_t) __attribute__((__malloc__)) __attribute__((__warn_unused_result__)) __attribute__((__alloc_size__(1))) ;
int mblen (const char *, size_t);
int _mblen_r (struct _reent *, const char *, size_t, _mbstate_t *);
int mbtowc (wchar_t *restrict, const char *restrict, size_t);
int _mbtowc_r (struct _reent *, wchar_t *restrict, const char *restrict, size_t, _mbstate_t *);
int wctomb (char *, wchar_t);
int _wctomb_r (struct _reent *, char *, wchar_t, _mbstate_t *);
size_t mbstowcs (wchar_t *restrict, const char *restrict, size_t);
size_t _mbstowcs_r (struct _reent *, wchar_t *restrict, const char *restrict, size_t, _mbstate_t *);
size_t wcstombs (char *restrict, const wchar_t *restrict, size_t);
size_t _wcstombs_r (struct _reent *, char *restrict, const wchar_t *restrict, size_t, _mbstate_t *);


char * mkdtemp (char *);






int mkstemp (char *);


int mkstemps (char *, int);


char * mktemp (char *) __attribute__ ((__deprecated__("the use of `mktemp' is dangerous; use `mkstemp' instead")));


char * _mkdtemp_r (struct _reent *, char *);
int _mkostemp_r (struct _reent *, char *, int);
int _mkostemps_r (struct _reent *, char *, int, int);
int _mkstemp_r (struct _reent *, char *);
int _mkstemps_r (struct _reent *, char *, int);
char * _mktemp_r (struct _reent *, char *) __attribute__ ((__deprecated__("the use of `mktemp' is dangerous; use `mkstemp' instead")));
void qsort (void *__base, size_t __nmemb, size_t __size, __compar_fn_t _compar);
int rand (void);
void *realloc(void *, size_t) __attribute__((__warn_unused_result__)) __attribute__((__alloc_size__(2))) ;

void *reallocarray(void *, size_t, size_t) __attribute__((__warn_unused_result__)) __attribute__((__alloc_size__(2, 3)));
void *reallocf(void *, size_t) __attribute__((__warn_unused_result__)) __attribute__((__alloc_size__(2)));


char * realpath (const char *restrict path, char *restrict resolved_path);


int rpmatch (const char *response);




void srand (unsigned __seed);
double strtod (const char *restrict __n, char **restrict __end_PTR);
double _strtod_r (struct _reent *,const char *restrict __n, char **restrict __end_PTR);

float strtof (const char *restrict __n, char **restrict __end_PTR);







long strtol (const char *restrict __n, char **restrict __end_PTR, int __base);
long _strtol_r (struct _reent *,const char *restrict __n, char **restrict __end_PTR, int __base);
unsigned long strtoul (const char *restrict __n, char **restrict __end_PTR, int __base);
unsigned long _strtoul_r (struct _reent *,const char *restrict __n, char **restrict __end_PTR, int __base);
# 188 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3
int system (const char *__string);


long a64l (const char *__input);
char * l64a (long __input);
char * _l64a_r (struct _reent *,long __input);


int on_exit (void (*__func)(int, void *),void *__arg);


void _Exit (int __status) __attribute__ ((__noreturn__));


int putenv (char *__string);

int _putenv_r (struct _reent *, char *__string);
void * _reallocf_r (struct _reent *, void *, size_t);

int setenv (const char *__string, const char *__value, int __overwrite);

int _setenv_r (struct _reent *, const char *__string, const char *__value, int __overwrite);
# 221 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3
char * __itoa (int, char *, int);
char * __utoa (unsigned, char *, int);

char * itoa (int, char *, int);
char * utoa (unsigned, char *, int);


int rand_r (unsigned *__seed);



double drand48 (void);
double _drand48_r (struct _reent *);
double erand48 (unsigned short [3]);
double _erand48_r (struct _reent *, unsigned short [3]);
long jrand48 (unsigned short [3]);
long _jrand48_r (struct _reent *, unsigned short [3]);
void lcong48 (unsigned short [7]);
void _lcong48_r (struct _reent *, unsigned short [7]);
long lrand48 (void);
long _lrand48_r (struct _reent *);
long mrand48 (void);
long _mrand48_r (struct _reent *);
long nrand48 (unsigned short [3]);
long _nrand48_r (struct _reent *, unsigned short [3]);
unsigned short *
       seed48 (unsigned short [3]);
unsigned short *
       _seed48_r (struct _reent *, unsigned short [3]);
void srand48 (long);
void _srand48_r (struct _reent *, long);


char * initstate (unsigned, char *, size_t);
long random (void);
char * setstate (char *);
void srandom (unsigned);


long long atoll (const char *__nptr);

long long _atoll_r (struct _reent *, const char *__nptr);

long long llabs (long long);
lldiv_t lldiv (long long __numer, long long __denom);
long long strtoll (const char *restrict __n, char **restrict __end_PTR, int __base);

long long _strtoll_r (struct _reent *, const char *restrict __n, char **restrict __end_PTR, int __base);

unsigned long long strtoull (const char *restrict __n, char **restrict __end_PTR, int __base);

unsigned long long _strtoull_r (struct _reent *, const char *restrict __n, char **restrict __end_PTR, int __base);



void cfree (void *);


int unsetenv (const char *__string);

int _unsetenv_r (struct _reent *, const char *__string);



int posix_memalign (void **, size_t, size_t) __attribute__((__nonnull__ (1)))
     __attribute__((__warn_unused_result__));


char * _dtoa_r (struct _reent *, double, int, int, int *, int*, char**);

void * _malloc_r (struct _reent *, size_t) ;
void * _calloc_r (struct _reent *, size_t, size_t) ;
void _free_r (struct _reent *, void *) ;
void * _realloc_r (struct _reent *, void *, size_t) ;
void _mstats_r (struct _reent *, char *);

int _system_r (struct _reent *, const char *);

void __eprintf (const char *, const char *, unsigned int, const char *);
# 309 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3
void qsort_r (void *__base, size_t __nmemb, size_t __size, void *__thunk, int (*_compar)(void *, const void *, const void *))
             __asm__ ("" "__bsd_qsort_r");
# 319 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\stdlib.h" 3
extern long double _strtold_r (struct _reent *, const char *restrict, char **restrict);

extern long double strtold (const char *restrict, char **restrict);







void * aligned_alloc(size_t, size_t) __attribute__((__malloc__)) __attribute__((__alloc_align__(1)))
     __attribute__((__alloc_size__(2))) __attribute__((__warn_unused_result__));
int at_quick_exit(void (*)(void));
_Noreturn void
 quick_exit(int);



# 5 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h" 2

# 1 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 1 3
# 10 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3

# 86 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
extern double atan (double);
extern double cos (double);
extern double sin (double);
extern double tan (double);
extern double tanh (double);
extern double frexp (double, int *);
extern double modf (double, double *);
extern double ceil (double);
extern double fabs (double);
extern double floor (double);






extern double acos (double);
extern double asin (double);
extern double atan2 (double, double);
extern double cosh (double);
extern double sinh (double);
extern double exp (double);
extern double ldexp (double, int);
extern double log (double);
extern double log10 (double);
extern double pow (double, double);
extern double sqrt (double);
extern double fmod (double, double);




extern int finite (double);
extern int finitef (float);
extern int finitel (long double);
extern int isinff (float);
extern int isnanf (float);





extern int isinf (double);




extern int isnan (double);
# 150 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
    typedef float float_t;
    typedef double double_t;
# 194 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
extern int __isinff (float x);
extern int __isinfd (double x);
extern int __isnanf (float x);
extern int __isnand (double x);
extern int __fpclassifyf (float x);
extern int __fpclassifyd (double x);
extern int __signbitf (float x);
extern int __signbitd (double x);
# 290 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
extern double infinity (void);
extern double nan (const char *);
extern double copysign (double, double);
extern double logb (double);
extern int ilogb (double);

extern double asinh (double);
extern double cbrt (double);
extern double nextafter (double, double);
extern double rint (double);
extern double scalbn (double, int);

extern double exp2 (double);
extern double scalbln (double, long int);
extern double tgamma (double);
extern double nearbyint (double);
extern long int lrint (double);
extern long long int llrint (double);
extern double round (double);
extern long int lround (double);
extern long long int llround (double);
extern double trunc (double);
extern double remquo (double, double, int *);
extern double fdim (double, double);
extern double fmax (double, double);
extern double fmin (double, double);
extern double fma (double, double, double);


extern double log1p (double);
extern double expm1 (double);



extern double acosh (double);
extern double atanh (double);
extern double remainder (double, double);
extern double gamma (double);
extern double lgamma (double);
extern double erf (double);
extern double erfc (double);
extern double log2 (double);





extern double hypot (double, double);






extern float atanf (float);
extern float cosf (float);
extern float sinf (float);
extern float tanf (float);
extern float tanhf (float);
extern float frexpf (float, int *);
extern float modff (float, float *);
extern float ceilf (float);
extern float fabsf (float);
extern float floorf (float);


extern float acosf (float);
extern float asinf (float);
extern float atan2f (float, float);
extern float coshf (float);
extern float sinhf (float);
extern float expf (float);
extern float ldexpf (float, int);
extern float logf (float);
extern float log10f (float);
extern float powf (float, float);
extern float sqrtf (float);
extern float fmodf (float, float);




extern float exp2f (float);
extern float scalblnf (float, long int);
extern float tgammaf (float);
extern float nearbyintf (float);
extern long int lrintf (float);
extern long long int llrintf (float);
extern float roundf (float);
extern long int lroundf (float);
extern long long int llroundf (float);
extern float truncf (float);
extern float remquof (float, float, int *);
extern float fdimf (float, float);
extern float fmaxf (float, float);
extern float fminf (float, float);
extern float fmaf (float, float, float);

extern float infinityf (void);
extern float nanf (const char *);
extern float copysignf (float, float);
extern float logbf (float);
extern int ilogbf (float);

extern float asinhf (float);
extern float cbrtf (float);
extern float nextafterf (float, float);
extern float rintf (float);
extern float scalbnf (float, int);
extern float log1pf (float);
extern float expm1f (float);


extern float acoshf (float);
extern float atanhf (float);
extern float remainderf (float, float);
extern float gammaf (float);
extern float lgammaf (float);
extern float erff (float);
extern float erfcf (float);
extern float log2f (float);
extern float hypotf (float, float);
# 490 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
extern long double hypotl (long double, long double);
extern long double sqrtl (long double);
# 503 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
extern double drem (double, double);
extern float dremf (float, float);



extern double gamma_r (double, int *);
extern double lgamma_r (double, int *);
extern float gammaf_r (float, int *);
extern float lgammaf_r (float, int *);



extern double y0 (double);
extern double y1 (double);
extern double yn (int, double);
extern double j0 (double);
extern double j1 (double);
extern double jn (int, double);



extern float y0f (float);
extern float y1f (float);
extern float ynf (int, float);
extern float j0f (float);
extern float j1f (float);
extern float jnf (int, float);
# 565 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
extern int *__signgam (void);
# 578 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
struct exception

{
  int type;
  char *name;
  double arg1;
  double arg2;
  double retval;
  int err;
};




extern int matherr (struct exception *e);
# 642 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3
enum __fdlibm_version
{
  __fdlibm_ieee = -1,
  __fdlibm_svid,
  __fdlibm_xopen,
  __fdlibm_posix
};




extern enum __fdlibm_version __fdlib_version;
# 662 "c:\\gnu\\sysgcc_f\\m68k-elf\\include\\math.h" 3

# 7 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h" 2
# 140 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"

# 140 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
enum { BLACK = 0x00, WHITE = 0x01, YELLOW = 0x02, LIME = 0x03, RED = 0x04,
        BLUE = 0x05, FUCHSIA = 0x06, CYAN = 0x07, GRAY = 0x08, SILVER = 0x09,
        OLIVE = 0x0A, GREEN = 0x0B, MAROON = 0x0C, NAVY = 0x0D, PURPLE = 0x0E, TEAL = 0x0F
} COLOR;
# 159 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
int static NKClib_page = 1;

int NKClib_frame = 0;

int syncCounter = 0;

int syncIsUp = 0;

const char digits[] = "0123456789ABCDEF";



static void DebugPrint(char *text, int value, DATA_TYPE t);

inline static void GDP_SYNC_POS();


inline static void __attribute__ ((always_inline)) CMD(byte val) {
    __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
    (*(unsigned char volatile *) 0xFFFFFEE0) = val;

}
# 199 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
static void myFunc() {

    NKClib_frame++;
}

inline static void __attribute__ ((always_inline)) WAIT_MS(int count) {

  for (int i = 0; i < count; i++) {
    GDP_SYNC_POS();
  }
}

inline static byte getSyncSample() {

  if (((*(unsigned char volatile *) 0xFFFFFEE0) & 0b00000010) == 0b00000010) {
    return 1;
  } else {
    return 0;
    return 0;
  }
}

inline static void __attribute__ ((always_inline)) GDP_CSIZE(byte val) {
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEE6) = val;
}

inline static void __attribute__ ((always_inline)) GDP_CLS() {
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  CMD(0x06);
}

inline static void __attribute__ ((always_inline)) GDP_MOVETO(word x, word y) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEF2) = x;
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEF0) = (x >> 8);
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEF6) = y;


}

inline static void __attribute__ ((always_inline)) GDP_DRAWTO_SHORT_RIGHT(word x, word y) {

  word xpos = (*(unsigned char volatile *) 0xFFFFFEF2) + ((*(unsigned char volatile *) 0xFFFFFEF0) << 8);

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  word dy = y - (*(unsigned char volatile *) 0xFFFFFEF6);

  if (dy>0) {
    (*(unsigned char volatile *) 0xFFFFFEEE) = dy;
    (*(unsigned char volatile *) 0xFFFFFEEA) = x - xpos;
    CMD(0b00010001);
  } else {
    (*(unsigned char volatile *) 0xFFFFFEEE) = -dy;
    (*(unsigned char volatile *) 0xFFFFFEEA) = x - xpos;
    CMD(0b00010101);
  }
}


static void GDP_DRAWTO(int x, int y) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  int xpos = (*(unsigned char volatile *) 0xFFFFFEF2) + ((*(unsigned char volatile *) 0xFFFFFEF0) << 8);

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  int ypos = (*(unsigned char volatile *) 0xFFFFFEF6);

  int dx = x - xpos;
  int dy = y - ypos;

  int segmente = 1;
  if ((dx>255) || (dy>255)) {
      dx=dx/2; dy=dy/2;segmente++;
  }

  while (segmente) {
    if (dx>0) {
      if (dy>0) {
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEA) = dx;
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEE) = dy;
        CMD(0b00010001);
      } else {
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEA) = dx;
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEE) = -dy;
        CMD(0b00010101);
      }
    } else {
      if (dy>0) {
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEA) = -dx;
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEE) = dy;
        CMD(0b00010011);
      } else {
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEA) = -dx;
        __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
        (*(unsigned char volatile *) 0xFFFFFEEE) = -dy;
        CMD(0b00010111);
      }
    }
    segmente--;
  }
}


inline static void __attribute__ ((always_inline)) GDP_BLANK(word x, word y) {

  GDP_MOVETO(x, y);
  CMD(0x0a);
}
# 432 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
inline static void __attribute__ ((always_inline)) GDP_SET_COLOR(byte col) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFF40) = col;
}

inline static void __attribute__ ((always_inline)) GDP_SET_BACKGROUND_COLOR(byte col) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFF42) = col;
}

static void CMDPRINT3(word x, word y, const byte *arrayPtr) {

  int i=0;

  GDP_MOVETO(x, y);

  while (arrayPtr[i] != 0x00) {

    if (arrayPtr[i] == 0b10000000) {GDP_SET_COLOR(WHITE);}
    if (arrayPtr[i] == 0b10000001) {GDP_SET_COLOR(RED);}

    if (arrayPtr[i] == 0b10000101) {GDP_SET_COLOR(getRandom()%16);}

    CMD(arrayPtr[i]);
    i++;
  }
}

static void CMDPRINT3SLOW(word x, word y, const byte *arrayPtr, int ms) {

  volatile int i=0;

  GDP_MOVETO(x, y);

  while (arrayPtr[i] != 0x00) {
    CMD(arrayPtr[i++]);
    WAIT_MS(ms);
  }
}

inline static void __attribute__ ((always_inline)) GDP_HLINE(byte dx) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEEA) = dx;
  CMD(0b00010000);
}

inline static void __attribute__ ((always_inline)) GDP_VLINE(byte dy) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEEE) = dy;
  CMD(0b00010100);
}
# 503 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
inline static int __attribute__ ((always_inline)) GDP_SYNC_IT() {



   int count = 0;

    __asm__ __volatile__(
    "move.w #0, %d0\n\t"
    "1:addi #1, %d0\n\t"



    "btst.b #1, 0xFFFFFEE0\n\t"

    "bne.s 1b\n\t"
# 528 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
    : "=m"(count)
    :
    : "%d0"
  );
}

inline static void __attribute__ ((always_inline)) GDP_SET_VECTOR_TYPE(byte type) {
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEE4) = type;
}

inline static void __attribute__ ((always_inline)) GDP_BEAM_ON() {

  (*(unsigned char volatile *) 0xFFFFFEE2) = 0b00000011;

}

inline static void __attribute__ ((always_inline)) GDP_BEAM_OFF() {

  (*(unsigned char volatile *) 0xFFFFFEE2) = 0b00000111;
}

inline static void __attribute__ ((always_inline)) GDP_FONT_KURSIV(byte status) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  if (status == 1) {
    (*(unsigned char volatile *) 0xFFFFFEE4) |= 0b00000100;
  } else {
    (*(unsigned char volatile *) 0xFFFFFEE4) &= 0b11111011;
  }
}

inline static void __attribute__ ((always_inline)) GDP_FONT_TRANSPARENT(byte status) {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  if (status == 1) {
    (*(unsigned char volatile *) 0xFFFFFEE4) |= 0b00100000;
  } else {
    (*(unsigned char volatile *) 0xFFFFFEE4) &= 0b11011111;
  }
}

inline static void __attribute__ ((always_inline)) GDP_HSCROLL(byte ylines) {


  (*(unsigned char volatile *) 0xFFFFFEC2) = ylines;

}

inline static void __attribute__ ((always_inline)) GDP_FONT_UP() {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEE4) = 0b00001000;
}

inline static void __attribute__ ((always_inline)) GDP_FONT_NORMAL() {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
  (*(unsigned char volatile *) 0xFFFFFEE4) = 0b00000000;
}
# 609 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
inline static void __attribute__ ((always_inline)) pageFlip_4() {

  NKClib_frame++;
  NKClib_page++;
  if (NKClib_page >= 4) NKClib_page = 0;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
       if (NKClib_page==0) (*(unsigned char volatile *) 0xFFFFFEC0) = 0b01000000;
  else if (NKClib_page==1) (*(unsigned char volatile *) 0xFFFFFEC0) = 0b00100000;
  else if (NKClib_page==2) (*(unsigned char volatile *) 0xFFFFFEC0) = 0b10110000;
  else if (NKClib_page==3) (*(unsigned char volatile *) 0xFFFFFEC0) = 0b11010000;
# 631 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
}


inline static void __attribute__ ((always_inline)) pageFlip_2() {





  if (NKClib_page == 1) {

    __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
    (*(unsigned char volatile *) 0xFFFFFEC0) = 0b01000000;


    NKClib_page = 0;



  } else {

    __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;
    (*(unsigned char volatile *) 0xFFFFFEC0) = 0b00010000;
    NKClib_page = 1;


  }


}

static void initCULT() {

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF48) = 0x00;
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00000000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x01; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11111111;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x01; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11111000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00111000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x01; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11000000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00000111;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x01; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11000111;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00111111;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b10010010;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x01; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00100100;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11011000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00011000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11000000;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00000011;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b11000011;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4A) = 0x00; __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF4C) = 0b00011011;

  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF42) = BLACK;
  __asm__ volatile ("dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6");;(*(unsigned char volatile *) 0xFFFFFF40) = WHITE;
}

static void initGraphics() {


  NKClib_page = 0;

  (*(unsigned char volatile *) 0xFFFFFEE6) = 0x11;

  GDP_SET_VECTOR_TYPE(0x00);
  GDP_FONT_KURSIV(0);
  GDP_FONT_TRANSPARENT(0);
  GDP_HSCROLL(0);
  initCULT();






}

inline static void __attribute__ ((always_inline)) GDP_SYNC_POS() {

   int count = 0;
   register word c = 0;

  __asm__ __volatile__(
    "1:addi #1, %1\n\t"



    "btst.b #1, 0xFFFFFEE0\n\t"

    "bne.s 1b\n\t"

    "2:addi #1, %1\n\t"



    "btst.b #1, 0xFFFFFEE0\n\t"

    "beq.s 2b\n\t"

    "3:addi #1, %1\n\t"



    "btst.b #1, 0xFFFFFEE0\n\t"

    "bne.s 3b\n\t"

    "movel %1, %0\n\t"
    : "=m"(count)
    : "r"(c)
    :
  );
}

inline static void __attribute__ ((always_inline)) catchSync() {
# 767 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
  byte status = getSyncSample();

  if (syncIsUp == 1) {
    if (status == 0) {

      syncCounter++;
      syncIsUp = 0;




    }
  } else {
    if (status == 1) {

      syncIsUp = 1;

    }
  }
}


inline static int __attribute__ ((always_inline)) countToVSYNC() {

  int count = 0;

  while (((*(unsigned char volatile *) 0xFFFFFEE0) & 0b00000010) != 0b00000010) {
    count++;
  }

  return count;
}

inline static int __attribute__ ((always_inline)) getMaxCountsToVSYNC() {

  GDP_SYNC_POS();
  return countToVSYNC();
}

inline static void __attribute__ ((always_inline)) WAIT(int count) {

  for(word i=0; i<count; i++) {
    GDP_SYNC_POS();
  }
}

static void PRINTSTRING(ConsoleArgs *consoleArgs, char *string1, char *string2) {

  int csize = (*(unsigned char volatile *) 0xFFFFFEE6);





  void (*CMDfunc)(int);

  if (consoleArgs->fontSize == 0) {
    CMDfunc = (void*)&CMD;
  } else {

  }


  GDP_MOVETO(consoleArgs->x, consoleArgs->y);
  CMD(0x01);
  for (int x=0; x < strlen(string1); x++) {
    CMD(0x0a);
  }
  CMD(0x0a);
  for (int x=0; x < strlen(string1); x++) {
    CMD(0x0a);
  }
  CMD(0x00);

  GDP_MOVETO(consoleArgs->x, consoleArgs->y);
  for (int x=0; x < strlen(string1); x++) {

    byte val = string1[x];

    if ((val >= 0x20) && (val <= 0x7F)) {
      CMDfunc(val);
    } else {
      CMD(0x08);
    }
  }

  CMD(0x20);

  for (int x=0; x < strlen(string2); x++) {

    byte val = string2[x];

    if ((val >= 0x20) && (val <= 0x7F)) {
      CMDfunc(val);
    } else {
      CMD(0x08);
    }
  }
  GDP_CSIZE(csize);


  consoleArgs->y -= 8;
  if (consoleArgs->y <= -1) {
    consoleArgs->y = 254-6;
    consoleArgs->x += 6 * 6;
  }
}

static void DebugPrint(char *text, int value, DATA_TYPE t) {

  unsigned char base = 10;

  char str[100];

  consoleArgs.fontSize = 0;

  if (t == SMALL) {
    consoleArgs.fontSize = 1;
    t = DEC;
  }


  for (int i=0; i<10; i++) {
    str[i]=0x00;
  }

  if (t==HEX) base = 16;

  if (t != NONE) {




    int i, j;
    char c;

    i=0;

    if (value < 0) {
      str[i++] = '-';
      value = abs(value);
    }

    do {
      unsigned char remainder = value % base;
      str[i++] = digits[remainder];
      value = value / base;
    } while (value != 0);
    str[i] = 0x00;


    for (j = 0, i--; j < i; j++, i--)
    {
        c = str[j];
        str[j] = str[i];
        str[i] = c;
    }
  }
# 933 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
    PRINTSTRING(&consoleArgs, text, str);


}

static void DebugPrintPos(int x, int y, char *text, int value, DATA_TYPE t) {

    consoleArgs.x = x;
    consoleArgs.y = y;
    consoleArgs.fontSize = 0;

    if (t == SMALL) {
      consoleArgs.fontSize = 1;
      t = DEC;
    }

    DebugPrint(text, value, t);
}
# 965 "C:\\src\\NKC-SMEDLIBS-master\\NKC_GDP64.h"
static inline __attribute__((always_inline)) byte gp_get_mouse(int* p_x, int* p_y){
  register byte keys __asm__("%d0") =0;
  asm volatile(
    "# asm" "\n\t"
    "moveq %3,%%d7" "\n\t"
    "moveq #0,%%d0" "\n\t"
    "movem.l %%a5-%%a6,-(%%sp)" "\n\t"
    "trap #1" "\n\t"
    "movem.l (%%sp)+, %%a5-%%a6" "\n\t"
    "moveb %%d0,%2" "\n\t"
    "movew %%d1,%0" "\n\t"
    "movew %%d2,%1" "\n\t"
    : "=g"(*p_x),"=g"(*p_y),"=g"(keys)
    : "g"(125)
    : "%d1", "%d2", "%d7"
  );
  return (keys^(0x80u | 0x40u)) & (0x80u | 0x40u);
}
# 47 "C:\\src\\Flipper\\Defender.h" 2


# 1 "C:\\src\\NKC-SMEDLIBS-master\\libc\\divsi3.h" 1
void __divsi3() {


  __asm__("movel %d2,%sp@-");
  __asm__("moveq #1,%d2");
  __asm__("movel %sp@(12),%d1");
  __asm__("bpls L1");
  __asm__("negl %d1");
  __asm__("negb %d2");


  __asm__("L1:movel %sp@(8),%d0");
  __asm__("bpls L2");
  __asm__("negl %d0");
  __asm__("negb %d2");


  __asm__("L2:movel %d1,%sp@-");
  __asm__("movel %d0,%sp@-");


  __asm__("jsr __udivsi3");

  __asm__("addql #8,%sp");
  __asm__("tstb %d2");
  __asm__("bpls L3");
  __asm__("negl %d0");


  __asm__("L3:movel %sp@+,%d2");
  __asm__("rts");



  __asm__("__udivsi3:movel %d2,%sp@-");
  __asm__("movel %sp@(12),%d1");
  __asm__("movel %sp@(8),%d0");
  __asm__("cmpil #65536,%d1");
  __asm__("bccs L3u");
  __asm__("movel %d0,%d2");
  __asm__("clrw %d2");
  __asm__("swap %d2");
  __asm__("divuw %d1,%d2");
  __asm__("movew %d2,%d0");
  __asm__("swap %d0");
  __asm__("movew %sp@(10),%d2");
  __asm__("divuw %d1,%d2");
  __asm__("movew %d2,%d0");
  __asm__("bras L6u");


  __asm__("L3u:movel %d1,%d2");


  __asm__("L4u:lsrl #1,%d1");
  __asm__("lsrl #1,%d0");
  __asm__("cmpil #65536,%d1");
  __asm__("bccs L4u");
  __asm__("divuw %d1,%d0");
  __asm__("andil #65535,%d0");
  __asm__("movel %d2,%d1");
  __asm__("muluw %d0,%d1");
  __asm__("swap %d2");
  __asm__("muluw %d0,%d2");
  __asm__("swap %d2");
  __asm__("tstw %d2");
  __asm__("bnes L5u");
  __asm__("addl %d2,%d1");
  __asm__("bcss L5u");
  __asm__("cmpl %sp@(8),%d1");
  __asm__("blss L6u");


  __asm__("L5u:subql #1,%d0");


  __asm__("L6u:movel %sp@+,%d2");


}
# 50 "C:\\src\\Flipper\\Defender.h" 2
# 1 "C:\\src\\NKC-SMEDLIBS-master\\libc\\umodsi3.h" 1
void __umodsi3() {


  __asm__("movel %sp@(8),%d1");
  __asm__("movel %sp@(4),%d0");
  __asm__("movel %d1,%sp@-");
  __asm__("movel %d0,%sp@-");
  __asm__("jsr __udivsi3");
  __asm__("addql #8,%sp");
  __asm__("movel %sp@(8),%d1");
  __asm__("movel %d1,%sp@-");
  __asm__("movel %d0,%sp@-");
  __asm__("jsr __mulsi3");
  __asm__("addql #8,%sp");
  __asm__("movel %sp@(4),%d1");
  __asm__("subl %d0,%d1");
  __asm__("movel %d1,%d0");

}

void __modsi3() {


  __asm__("movel %sp@(8),%d1");
  __asm__("movel %sp@(4),%d0");
  __asm__("movel %d1,%sp@-");
  __asm__("movel %d0,%sp@-");
  __asm__("jsr __divsi3");
  __asm__("addql #8,%sp");
  __asm__("movel %sp@(8),%d1");
  __asm__("movel %d1,%sp@-");
  __asm__("movel %d0,%sp@-");
  __asm__("jsr __mulsi3");
  __asm__("addql #8,%sp");
  __asm__("movel %sp@(4),%d1");
  __asm__("subl %d0,%d1");
  __asm__("movel %d1,%d0");

}
# 51 "C:\\src\\Flipper\\Defender.h" 2
# 1 "C:\\src\\NKC-SMEDLIBS-master\\libc\\mulsi3.h" 1
void __mulsi3() {


 __asm__("movew %sp@(4),%d0");
 __asm__("muluw %sp@(10),%d0");
 __asm__("movew %sp@(6),%d1");
 __asm__("muluw %sp@(8),%d1");
 __asm__("addw %d1,%d0");
 __asm__("swap %d0");
 __asm__("clrw %d0");
 __asm__("movew %sp@(6),%d1");
 __asm__("muluw %sp@(10),%d1");
 __asm__("addl %d1,%d0");

}
# 52 "C:\\src\\Flipper\\Defender.h" 2
# 67 "C:\\src\\Flipper\\Defender.h"
# 1 "C:\\src\\NKC-SMEDLIBS-master\\NKC_FPGA_TIMER.h" 1





typedef unsigned char byte;
typedef signed short word;
# 70 "C:\\src\\NKC-SMEDLIBS-master\\NKC_FPGA_TIMER.h"
void Timer_run() {

 (((*(unsigned char volatile *) 0xFFFFFFE8)) &= ~(1 << (6)));
 (((*(unsigned char volatile *) 0xFFFFFFE8)) |= (1 << (0)));
}

void Timer_stop() {

 (((*(unsigned char volatile *) 0xFFFFFFE8)) &= ~(1 << (0)));
}

void Timer_enable_interrupt(unsigned char status) {

 if (status) {
  (((*(unsigned char volatile *) 0xFFFFFFE8)) |= (1 << (7)));
 } else {
  (((*(unsigned char volatile *) 0xFFFFFFE8)) &= ~(1 << (7)));
 }
}

void Timer_load(word value) {

 (*(unsigned char volatile *) 0xFFFFFFEA) = (byte)(value >> 8);
 (*(unsigned char volatile *) 0xFFFFFFEC) = (byte)(value);
 (*(unsigned char volatile *) 0xFFFFFFE8) = (unsigned char)0b00000010;
}

int Timer_read() {

 return ((*(unsigned char volatile *) 0xFFFFFFEA) << 8) + (*(unsigned char volatile *) 0xFFFFFFEC);
}


void Timer_clear_overrun() {
 (((*(unsigned char volatile *) 0xFFFFFFE8)) &= ~(1 << (6)));
}


byte Timer_read_ctrl() {

 return (*(unsigned char volatile *) 0xFFFFFFE8);
}

int Timer_lap() {

 int result = 0;
 int value = ((*(unsigned char volatile *) 0xFFFFFFEA) << 8) + (*(unsigned char volatile *) 0xFFFFFFEC);

 result = 0xFFFF - value;

 if (((((*(unsigned char volatile *) 0xFFFFFFE8)) >> (6)) & 1)) {
  result += 0xFFFF;
 }

 Timer_load((word)0xFFFF);
 Timer_run();

 return result;
}


void Timer_test_interrupt() {

 Timer_load((word)0xFFFF);
 Timer_enable_interrupt(1);
 Timer_run();


 while (1) {
  Timer_clear_overrun();
 }
}
# 68 "C:\\src\\Flipper\\Defender.h" 2
# 96 "C:\\src\\Flipper\\Defender.h"
word FPMM = 10;


typedef enum { INTRO = 0, LEVELCHANGE = 1, PLAY = 2, MOURN = 3, PAUSE = 4, EXIT = 5 } __attribute__ ((__packed__)) GAMESTATE;
typedef enum { RIGHT = 0, LEFT = 1, UP = 2, DOWN = 3 } __attribute__ ((__packed__)) DIRECTION;

typedef enum {

 UNDEFF = 0x00,
 SPACESHIP = 0x01,
 THRUST = 0x02,
 LASERBEAM = 0x03,
 ENEMYSHIP = 0x04,
 DEBRIS = 0x05,
 PEOPLE = 0x06,
 FIRE = 0x07

} __attribute__ ((__packed__)) OBJECT_TYPE_DEFENDER;

typedef enum {

 NO_PATH = 0x00,
 DIAGONAL_PATH = 0x01,
 VERTICAL_DOWN_PATH = 0x02,
 VERTICAL_UP_PATH = 0x03,
 PATH_COMPLETED = 0x04,
 FALLING = 0x05,
 CARRIED = 0x06

} __attribute__ ((__packed__)) PATH_TYPE;

typedef struct GameStats
{
 int noOfLives;
 int level;
 int score;
 int highScore;
 int noOfEnemies;
 byte isDirty;

} __attribute__ ((__packed__)) GameStats;


 typedef struct DynVisObjDefender DynVisObjDefender;


typedef struct DynVisObjDefender
{
 OBJECT_TYPE_DEFENDER type;

 int ID;
 byte score;
 byte isDirty[2];
 byte alive[2];
 word xPos;
 word yPos;

 word dXPos;
 word dYPos;

 byte sizeY;

 byte direction;

 byte isMothership;
 byte isSelfRemoving;

 byte noOfHits;

 byte isCyclic;
 word cyclicCounter;
 word cyclicCounterThreshold;
 byte actCmdListNo;
 byte* cmdList[6];

 PATH_TYPE onPath;
 word targetXPos;
 word targetYPos;

 word xPosPage[2];
 word yPosPage[2];
 byte* cmdListPage[2];

 DynVisObjDefender* childObject;

} __attribute__ ((__packed__)) DynVisObjDefender;

DynVisObjDefender listDynDefender[150];




int sum_us = 0;
int sum_c = 0;
int benchmark_i = 0;
int benchmark_count[10];
int benchmark_us[10];
int benchmark_p[10];
char benchmark_txt[10][25];


int gGameState = INTRO;

int gXPosPlayer = 0;
int gYPosPlayer = 0;

int gMouseX = 1000;
int gMouseY = 1000;

int gDirection = RIGHT;

int gSpaceshipSpeed = 1;
int gMaxSlideFrames = 30;

int gMaxSpaceshipSpeed = 10;
int gMaxGravity = 5;

int gMinSpaceShipSpeed = 2;

int gLaserbeamSpeed = 50;

int gUpSpeed = 1;
int gFallSpeed = -1;

int gTick = 0;
int gFrame = 1;
int gLastMoveFrame = 0;

int gNoOfDynObj = 0;
int gNoOfDynUNDEFObj = 0;

int gNoOfMournFrames = 10;
int gLevel = 1;
int gNoOfLivesSpaceshipXPos = 140;

int gHooverDistance = 80;

int gNoOfEnemiesOnAbduction = 0;
int gMaxEnemiesOnAbduction = 1;
int gLastAbductionFrame = 0;
int gNoOfAbductionFramePause = 100;

int gNoOfMonstersForLevelChange = 2;

int gFireFrequencyFrame = 20;






 static GameStats gGameStats;



 void laser();
 void prep();


const int gXWorldSize = 4000;

int gXPosWorld = 10000;
int gXPosWorldPrev[2] = { 10000, 10000};

const int gXPosWorldMin = 10000 - (gXWorldSize / 2);
const int gXPosWorldMax = 10000 + (gXWorldSize / 2);

word gTerrainOffsetY = 50;

int gRadarScreenPosX = 512 / 3;
int gRadarScreenPosY = 255-20;

int gRadarScreenSizeX = 512 / 3;
int gRadarScreenSizeY = 20;

int gTerrainIsDirty = 1;

byte text_score[6] = { 0x30, 0x30, 0x30, 0x30, 0x30, 0x00 };
byte text_highScore[6] = { 0x30, 0x30, 0x30, 0x30, 0x30, 0x00 };
byte text_score_blanks[6] = { 0x0a, 0x0a, 0x0a, 0x0a, 0x0a, 0x00 };

byte numbers[22] = { 0x30, 0x00, 0x31, 0x00, 0x32, 0x00, 0x33, 0x00, 0x34, 0x00, 0x35, 0x00, 0x36, 0x00, 0x37, 0x00, 0x38, 0x00, 0x39, 0x00, 0x40, 0x00 };
byte numbers2[22] = { 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x40, 0x00 };



 byte SPRITE_SPACESHIP_RIGHT[80] = { 0b11111110, 0b11111110, 0b11111110, 0b11111110, 0b11010110, 0b10101001, 0b10101011, 0b10101001, 0b10101100, 0b10101001, 0b11010100, 0b10101000, 0b11111010, 0b10101000, 0b11111100, 0b10101000, 0b11111010, 0b10101000,
          0b11111100, 0b10101000, 0b11010010, 0b10101000, 0b11010100, 0b10101000, 0b10101010, 0b10101000, 0b10101100, 0b11111000, 0b11111000, 0b11010000, 0x03, 0b10101000, 0x02, 0b10101000, 0x03, 0b10101000,
          0x02, 0b11010000, 0b10101101, 0x03, 0b10101000, 0x02, 0b10101000, 0x03, 0b10101000, 0x02, 0b11010000, 0b11010110, 0x03, 0b10101110, 0x02, 0b10101110, 0x03, 0b10101110,
          0x02, 0b11111110, 0b11111110, 0b11111110, 0b10101110, 0x00 };

 byte SPRITE_SPACESHIP_LEFT[80] = { 0b11111000, 0b11111000, 0b11111000, 0b11111000, 0b11111000, 0b10101011, 0b10101001, 0b10101110, 0b10101010, 0b10101110, 0b11010100, 0b10101110, 0b11111010, 0b10101110, 0b11111100, 0b10101110, 0b11111010, 0b10101110,
            0b11111100, 0b10101110, 0b11010010, 0b10101110, 0b11010100, 0b10101110, 0b10101010, 0b10101110, 0b10101100, 0b11111110, 0b11111110, 0b11010110, 0b10101111, 0b10101011, 0b10101111, 0b10101011, 0b10101110, 0b10101111,
            0b10101110, 0b10101011, 0b10101110, 0b10101011, 0b10101110, 0x03, 0b11111000, 0b11111000, 0x02, 0b11111000, 0b11111000, 0b11111000, 0x00 };


 byte SPRITE_THRUST_RIGHT[8] = { 0b11111110, 0b11111110, 0b11111110, 0b11111001, 0x00 };
 byte SPRITE_THRUST_LEFT[8] = { 0b11111000, 0b11111000, 0b11111000, 0b11111011, 0x00 };


 byte SPRITE_DEBRIS_SMALL[4] = { 0b10101000, 0x00 };

 byte SPRITE_FIRE[2] = { 0b11111000, 0x00 };

 byte SPRITE_EMPTY[2] = { 0x00, 0xFF };

 byte emptyList[2] = { 0x00, 0x00 };


 byte SPRITE_ENEMYSHIP_FINAL2[60] = { 0b11111010, 0b10101010, 0b10101110, 0b11111100, 0b11111100, 0b11010100, 0b10101000, 0b11111010, 0b10101000, 0b10101101, 0b10101000, 0b10101101, 0b10101000, 0b10101101, 0b10101000, 0x03,
           0b11111110, 0b11111110, 0b11111110, 0b11111110, 0b11010110, 0x02, 0b10101110, 0b11010000, 0b10101010, 0b10101000, 0b10101001, 0b10101000, 0b10101011, 0b11010000, 0b10101010, 0b11111110,
           0b10101011, 0b11010000, 0b10101011, 0b10101000, 0b10101010, 0b11010000, 0b10101011, 0b11111000, 0b11010000, 0b10101111, 0b11010000, 0b10101100, 0b10101000, 0b10101111, 0b11010000, 0b10101111,
           0b11111110, 0b10101101, 0b10101000, 0x00 };

 byte SPRITE_ENEMYSHIP_FINAL[60] = { 0b11111100, 0b10101000, 0b11111010, 0b11111010, 0b11111000, 0b10101000, 0b10101100, 0b11010000, 0b10101111, 0b10101110, 0b11111000, 0b10101111, 0b11111110, 0b11010110, 0b10101100, 0b11111000,
          0b10101111, 0b10101110, 0b10101000, 0b10101101, 0b10101000, 0b10101101, 0b10101000, 0x03, 0b11111110, 0b11111110, 0b11111110, 0b11111110, 0b11010110, 0x02, 0b10101110, 0b10101000,
          0b10101001, 0b10101000, 0b10101001, 0b10101000, 0b10101001, 0b11111110, 0b10101110, 0b10101011, 0b11111000, 0b11010000, 0b10101001, 0b11010010, 0b11111110, 0b10101110, 0b11010100, 0b11111110,
          0b10101001, 0b10101000, 0x00 };
# 332 "C:\\src\\Flipper\\Defender.h"
 byte SPRITE_ENEMYSHIP_3[60] = { 0b10000001, 0x02, 0b11111010, 0b11111010, 0b11111000, 0b11111000, 0b11111000, 0b11111000, 0b11111100, 0b11111100, 0b11111110, 0b11111110, 0b11111110, 0b11111110,
               0b11111100, 0b11111100, 0b11111000, 0b11111000, 0b11111000, 0b11111000, 0b11111010, 0b11111010, 0b11111110, 0b11111110, 0b11111110, 0b11111110,
               0b11111010, 0b11111010, 0b11111110, 0b11111110, 0b11111110, 0b11111110, 0b11111100, 0b11111100, 0b11111000, 0b11111000, 0b11111000, 0b11111000,
               0b11111100, 0b11111100, 0b11111110, 0b11111110, 0b11111110, 0b11111110, 0b11111010, 0b11111010, 0b10000000, 0x00 };

 byte SPRITE_ENEMYSHIP_1[60] = { 0b10000001, 0x03, 0b11010100, 0b11111110, 0b11111110, 0x02,
         0b11111010, 0b11111010, 0b11111000, 0b11111000, 0b11111000, 0b11111000, 0b10101000, 0b11111100, 0b11111100, 0b10101110, 0b11111110, 0b11111110, 0b11111110, 0b11111110, 0b10000000,
         0x00 };

 byte SPRITE_ENEMYSHIP_2[60] = { 0b10000001, 0x03, 0b11010010, 0b11010010, 0x02,
         0b10101000, 0b10101101, 0b10101000, 0b10101101, 0b10101000, 0b10101101, 0b10101000, 0b10101101, 0b10101000,
         0b10101110, 0b10101111, 0b10101110, 0b10101111, 0b10101110, 0b10101111, 0b10101110, 0b10101111, 0b10101110,
         0b10101011, 0b10101110, 0b10101011, 0b10101110, 0b10101011, 0b10101110, 0b10101011, 0b10101110,
         0b10101000, 0b10101001, 0b10101000, 0b10101001, 0b10101000, 0b10101001, 0b10101000, 0b10000000, 0x00 };

 byte SPRITE_PEOPLE[10] = { 0b11111010, 0b11111000, 0b11111100, 0b11111100, 0b11111110, 0b11111010, 0x00 };




DynVisObjDefender* gPlayer;
DynVisObjDefender* gPlayerThrustRight;
DynVisObjDefender* gPlayerThrustLeft;


void printDebug() {
# 390 "C:\\src\\Flipper\\Defender.h"
}

void debugCheck() {
# 415 "C:\\src\\Flipper\\Defender.h"
 return;
}


int pointInDynOby(int x, int y, DynVisObjDefender* o) {

 int result = 0;

 int xsize = 8 * 2;
 int ysize = 10;

 if ((x >= (o->xPos - xsize)) && (x <= (o->xPos + xsize))) {
  if ((y >= (o->yPos - ysize)) && (y <= (o->yPos + ysize))) {
   result = 1;
  }
 }
 return result;
}

void movePlayer(signed char x, signed char y) {


 if (x < 0) {
  if ((gXPosWorld - x) <= (gXPosWorldMin + 32)) {
   x = 0;
  }
 } else {
  if ((gXPosWorld + x) >= (gXPosWorldMax - 512)) {
   x = 0;
  }
 }

 gXPosWorld += x;

 if (x != 0) {
  gTerrainIsDirty = 1;
 }

 gXPosPlayer -= x;
 gYPosPlayer += y;


 if (gDirection == RIGHT) {
  gPlayer->actCmdListNo = 0;

  gPlayerThrustRight->actCmdListNo = 0;
  gPlayerThrustRight->isDirty[NKClib_page] = 1;
  gPlayerThrustLeft->actCmdListNo = 1;
  gPlayerThrustLeft->isDirty[NKClib_page] = 1;
 }
 else {
  gPlayer->actCmdListNo = 1;

  gPlayerThrustRight->actCmdListNo = 1;
  gPlayerThrustRight->isDirty[NKClib_page] = 1;
  gPlayerThrustLeft->actCmdListNo = 0;
  gPlayerThrustLeft->isDirty[NKClib_page] = 1;
 }


 if (gXPosPlayer <= 150) gXPosPlayer = 150;
 if (gXPosPlayer >= 512 - 150) gXPosPlayer = 512 - 150;

 if (gYPosPlayer <= 20) gYPosPlayer = 20;
 if (gYPosPlayer >= 256 - 40) gYPosPlayer = 256 - 40;

 gPlayerThrustLeft->xPos = gXPosPlayer + 18;
 gPlayerThrustRight->xPos = gXPosPlayer - 18;

 gPlayerThrustRight->yPos = gYPosPlayer;
 gPlayerThrustLeft->yPos = gYPosPlayer;

 if ((gTick % 10) == 0) {
  if (gSpaceshipSpeed < gMaxSpaceshipSpeed) {




    gSpaceshipSpeed += 2;

  }
 }
}

int gLastTickFired = -1;

int joystickAccel = 0;
int joystickAccelInc = 1;

int minJoystickAccel = 1;
int maxJoystickAccel = 1;
int joystickFireAllowed = 1;
int joystickRamp = 0;
int withFire = 0;


int dauerfeuerprevent = 5;




void doJoystickFire() { laser(); }

void doJoystickUp() { movePlayer(0, gSpaceshipSpeed * 1); }

void doJoystickDown() { movePlayer(0, gSpaceshipSpeed * -1); }

void doJoystickRight() { gDirection = RIGHT; movePlayer( gSpaceshipSpeed * 2, 0); }

void doJoystickLeft() { gDirection = LEFT; movePlayer(-gSpaceshipSpeed * 2, 0); }

void doJoystickUpLeft() { gDirection = LEFT; movePlayer(-gSpaceshipSpeed * 2, gSpaceshipSpeed * 1); }

void doJoystickUpRight() { gDirection = RIGHT; movePlayer( gSpaceshipSpeed * 2, gSpaceshipSpeed * 1); }

void doJoystickDownLeft() { gDirection = LEFT; movePlayer(-gSpaceshipSpeed * 2, gSpaceshipSpeed * -1); }

void doJoystickDownRight() { gDirection = RIGHT; movePlayer( gSpaceshipSpeed * 2, gSpaceshipSpeed * -1); }

void doJoystickNothing() {

 if ((gTick % 5) == 0) {
  if (gSpaceshipSpeed > 2) {
   gSpaceshipSpeed--;
  }
 }

 gPlayerThrustRight->actCmdListNo = 1;
 gPlayerThrustRight->isDirty[NKClib_page] = 1;

 gPlayerThrustLeft->actCmdListNo = 1;
 gPlayerThrustLeft->isDirty[NKClib_page] = 1;






}

# 1 "C:\\src\\NKC-SMEDLIBS-master\\NKC_JOYSTICK.h" 1
# 36 "C:\\src\\NKC-SMEDLIBS-master\\NKC_JOYSTICK.h"
void processJoystick() {

 word IOEports = readIOEports();



 byte joystick = (byte)IOEports;
 byte joystickDIR = (byte)IOEports | 0b00010000;

 withFire = 0;

 if (joystick == 0xFF) {

  joystickRamp = 0,
  joystickAccel = minJoystickAccel;
  joystickFireAllowed = 1;

  doJoystickNothing();

 } else {
# 67 "C:\\src\\NKC-SMEDLIBS-master\\NKC_JOYSTICK.h"
  if ((~joystick & ~0xEF) == ~0xEF) {

   if (joystickFireAllowed == 1) {


     doJoystickFire();
     gLastTickFired = gTick;

    joystickFireAllowed = 0;

   } else {

   }
  } else {
   joystickFireAllowed = 1;
  }

  if (joystickDIR == 0xFE) { doJoystickLeft(); gLastMoveFrame = gFrame;}
  if (joystickDIR == 0xFD) { doJoystickRight(); gLastMoveFrame = gFrame;}
  if (joystickDIR == 0xFB) { doJoystickUp(); gLastMoveFrame = gFrame;}
  if (joystickDIR == 0xF7) { doJoystickDown(); gLastMoveFrame = gFrame;}

  if (joystickDIR == 0xFA) { doJoystickUpLeft(); gLastMoveFrame = gFrame;}
  if (joystickDIR == 0xF9) { doJoystickUpRight(); gLastMoveFrame = gFrame;}
  if (joystickDIR == 0xF6) { doJoystickDownLeft(); gLastMoveFrame = gFrame;}
  if (joystickDIR == 0xF5) { doJoystickDownRight(); gLastMoveFrame = gFrame;}

 }
}

void waitForJoystickOrKeyboardFire() {



 word IOEports;
 byte joystick;
 byte key = 'x';;

 do {

  IOEports = readIOEports();
  joystick = (byte)IOEports;

  key = readKey();
  key = readKey();
  key = key - 128;
  if (key == ' ') {joystick = 0xEF;}



 } while ((~joystick & ~0xEF) != ~0xEF);
# 132 "C:\\src\\NKC-SMEDLIBS-master\\NKC_JOYSTICK.h"
}
# 556 "C:\\src\\Flipper\\Defender.h" 2

void processKeyboard() {




 byte theKey = 0x00;
 byte done = 0;



 byte keyd = (*(unsigned char volatile *) 0xFFFFFED0);
 byte keys = (*(unsigned char volatile *) 0xFFFFFED2);

 pageFlip_2(); DebugPrintPos(10, 200, "   ", 0, NONE);
 pageFlip_2(); DebugPrintPos(10, 200, "   ", 0, NONE);

 pageFlip_2(); DebugPrintPos(10, 200, "", keyd, HEX);
 pageFlip_2(); DebugPrintPos(10, 200, "", keyd, HEX);
# 583 "C:\\src\\Flipper\\Defender.h"
 if (keyd == 'p') {exit(0);}
 if (keyd == 0x9b) {exit(0);}

 theKey = keyd;


 if (theKey == 0) {
  theKey = readKey();
  theKey = theKey - 128;
# 616 "C:\\src\\Flipper\\Defender.h"
  if ((theKey == 'd') || (theKey == 0x84)) { doJoystickRight(); done = 1; }
  if (theKey == 's') { doJoystickLeft(); done = 1; }
  if (theKey == 's') { doJoystickLeft(); done = 1; }
  if (theKey == 'e') { doJoystickUp(); done = 1; }
  if (theKey == 'x') { doJoystickDown(); done = 1; }

  if (theKey == ' ') { doJoystickFire(); done = 0; }
  if (theKey == 'q') { gGameState = EXIT; done = 1; }

  if (theKey == 'p') {

   printDebug();




  }

  if (done) {
   gLastMoveFrame = gFrame;
  } else {
   doJoystickNothing();
  }
 }
# 662 "C:\\src\\Flipper\\Defender.h"
}

void initMemory2() {




 int* text_sta_i = &_text_sta;
 int* bss_start_i = &_bss_sta;
 int* bss_end_i = &_bss_end;

 int size = bss_end_i - bss_start_i;
 memset(bss_start_i, 0x00, size);


 GDP_CSIZE(0x11);

 int sta, end, siz;

 sta = (int)&_text_sta;
 end = (int)&_text_end;
 siz = end - sta;
 DebugPrintPos(0, 8 * 2, "text sta : $", sta , HEX);
 DebugPrintPos(0, 8 * 1, "text end : $", end , HEX);
 DebugPrintPos(0, 8 * 0, "text size:", siz, DEC);

 sta = (int)&_data_sta;
 end = (int)&_data_end;
 siz = end - sta;
 DebugPrintPos(0, 8 * 6, "data sta : $", sta , HEX);
 DebugPrintPos(0, 8 * 5, "data end : $", end , HEX);
 DebugPrintPos(0, 8 * 4, "data size:", siz, DEC);

 sta = (int)&_bss_sta;
 end = (int)&_bss_end;
 siz = end - sta;
 DebugPrintPos(0, 8 * 10, "bss sta : $", sta , HEX);
 DebugPrintPos(0, 8 * 9, "bss end : $", end , HEX);
 DebugPrintPos(0, 8 * 8, "bss size:", siz, DEC);

 WAIT_MS(50 * 4);



}

void drawStaticGraphics() {


 for (int i = 0; i < 2; i++) {

  pageFlip_2();



  GDP_SET_COLOR(BLUE);


  GDP_MOVETO(1, gRadarScreenPosY - 1); GDP_DRAWTO(512, gRadarScreenPosY - 1);


  GDP_MOVETO(gRadarScreenPosX - 1, gRadarScreenPosY + gRadarScreenSizeY - 0); GDP_DRAWTO(gRadarScreenPosX + gRadarScreenSizeX + 1, gRadarScreenPosY + gRadarScreenSizeY - 0);


  GDP_MOVETO(gRadarScreenPosX - 1, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX - 1, gRadarScreenPosY + gRadarScreenSizeY);
  GDP_MOVETO(gRadarScreenPosX - 2, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX - 2, gRadarScreenPosY + gRadarScreenSizeY);


  GDP_MOVETO(gRadarScreenPosX + gRadarScreenSizeX + 1, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX + gRadarScreenSizeX + 1, gRadarScreenPosY + gRadarScreenSizeY);
  GDP_MOVETO(gRadarScreenPosX + gRadarScreenSizeX + 2, gRadarScreenPosY); GDP_DRAWTO(gRadarScreenPosX + gRadarScreenSizeX + 2, gRadarScreenPosY + gRadarScreenSizeY);

  GDP_SET_COLOR(WHITE);
# 742 "C:\\src\\Flipper\\Defender.h"
  int step = 512 / 8;

  int x_scr = map(gXPosWorldMin, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
  int number = getRandomS(x_scr);
  int y_scr = map((number>>2)+15, 0, 100, gRadarScreenPosY, gRadarScreenPosY + gRadarScreenSizeY);
  GDP_MOVETO(x_scr, y_scr);

  GDP_SET_COLOR(YELLOW);

  for (int x = gXPosWorldMin; x <= gXPosWorldMax; x = x + step) {

   number = getRandomS(x);

   x_scr = map(x, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
   y_scr = map((number>>2)+15, 0, 100, gRadarScreenPosY, gRadarScreenPosY + gRadarScreenSizeY);

   GDP_DRAWTO(x_scr, y_scr);
  }
  GDP_SET_COLOR(WHITE);


  CMD(0x01);
  for (int i = 0; i < 2; i++) {

   pageFlip_2();

   GDP_MOVETO(gNoOfLivesSpaceshipXPos - 14, gRadarScreenPosY + 1);
   GDP_CSIZE(0x63);
   CMD(0x0a);

   GDP_MOVETO(430 + (6 * 6), gRadarScreenPosY + 8);
   GDP_CSIZE(0x31);
   CMD(0x0a);
  }
  GDP_CSIZE(0x11); CMD(0x00);


  for (int i = 0; i < 2; i++) {

   pageFlip_2();


   for (int i = 0; i < gGameStats.noOfLives; i++) {
    CMDPRINT3(gNoOfLivesSpaceshipXPos, gRadarScreenPosY + 2 + (6 * i), SPRITE_SPACESHIP_RIGHT);
   }


   DebugPrintPos(430, gRadarScreenPosY + 8, (char*)"Level", gGameStats.level, DEC);
  }

  CMD(0x00); GDP_CSIZE(0x11);
 }
}

void initObj() {

 int size = sizeof(listDynDefender[0]);


 for (int i = 0; i < 150; i++) {

  listDynDefender[i].type = UNDEFF;
  listDynDefender[i].score = 0;
  listDynDefender[i].isDirty[0] = 0;
  listDynDefender[i].isDirty[1] = 0;
  listDynDefender[i].alive[0] = 0;
  listDynDefender[i].alive[1] = 0;
  listDynDefender[i].xPos = 0;
  listDynDefender[i].yPos = 0;
  listDynDefender[i].xPosPage[0] = 0;
  listDynDefender[i].yPosPage[0] = 0;
  listDynDefender[i].xPosPage[1] = 0;
  listDynDefender[i].yPosPage[1] = 0;

  listDynDefender[i].dXPos = 0;
  listDynDefender[i].dYPos = 0;

  listDynDefender[i].isCyclic = 0;
  listDynDefender[i].cyclicCounter = 0;
  listDynDefender[i].cyclicCounterThreshold = 0;
  listDynDefender[i].isSelfRemoving = 0;

  listDynDefender[i].actCmdListNo = 0;
  for (int i = 0; i < 2; i++) {
   listDynDefender[i].cmdList[i] = (byte*)(&emptyList);
  }
  listDynDefender[i].cmdListPage[0] = (byte*)(&emptyList);
  listDynDefender[i].cmdListPage[1] = (byte*)(&emptyList);
 }
 gNoOfDynObj = 0;
}

int getNoOfEnemies() {

 int count = 0;

 for (int i = 0; i < gNoOfDynObj; i++) {
  if (listDynDefender[i].type == ENEMYSHIP) {
   count++;
  }
 }
 return count;
}

void consolidateDynObj() {

 int noOfListEntries = gNoOfDynObj;
 int listPos = 0;
 while (listPos < gNoOfDynObj-1) {
  if (listDynDefender[listPos].type == UNDEFF) {

   int nextEntry = listPos + 1;
   while ((listDynDefender[nextEntry].type == UNDEFF) && (nextEntry <= gNoOfDynObj)) {
    nextEntry++;
   }

   if (nextEntry >= gNoOfDynObj) {
    break;
   } else {

    memcpy(&listDynDefender[listPos], &listDynDefender[nextEntry], sizeof(listDynDefender[0]));
    memset(&listDynDefender[nextEntry], 0x00, sizeof(listDynDefender[0]));
   }
  }
  listPos++;
 }


 listPos = 150;
 while (listDynDefender[listPos--].type == UNDEFF) {
  gNoOfDynObj = listPos + 1;
 }


}

DynVisObjDefender* addDynObj(OBJECT_TYPE_DEFENDER _type, word _xpos, word _ypos, word _dX, word _dY, byte* _cmd) {



 int pos = 0;
 while (pos < 150) {
  if (listDynDefender[pos].type == UNDEFF) { break; }
  pos++;
 }


 if (pos+1 > gNoOfDynObj) {
  gNoOfDynObj = pos+1;
 }


 if (gNoOfDynObj == 150) { DebugPrintPos(200, 100, (char*)"ERROR: MAX", 0, NONE);};


 memset(&listDynDefender[pos], 0x00, sizeof(listDynDefender[0]));
 listDynDefender[pos].type = _type;
 listDynDefender[pos].xPos = _xpos;
 listDynDefender[pos].yPos = _ypos;
 listDynDefender[pos].cmdList[0] = _cmd;

 listDynDefender[pos].dXPos = _dX;
 listDynDefender[pos].dYPos = _dY;

 listDynDefender[pos].ID = gTick;


 listDynDefender[pos].isSelfRemoving = 0;
 listDynDefender[pos].isCyclic = 0;



 listDynDefender[pos].cmdListPage[0] = listDynDefender[pos].cmdListPage[1] = SPRITE_EMPTY;
 listDynDefender[pos].isDirty[0] = listDynDefender[pos].isDirty[1] = 1;
 listDynDefender[pos].alive[0] = listDynDefender[pos].alive[1] = 1;
# 926 "C:\\src\\Flipper\\Defender.h"
 return &listDynDefender[pos];
}

int getTerrainY(int xPos) {

 int step = 64;

 int yPos = 0;



    int distToVertexL = xPos & (64 - 1);

 int vertexPosL = xPos - distToVertexL;
 int leftY = getRandomSeedCached(vertexPosL);


 int rightY = getRandomSeedCached(vertexPosL + step);


 int x_dist = step;
 int y_dist = leftY - rightY;

 int slopeFFPM = (y_dist << FPMM) / x_dist;
 int ysFFPM = (distToVertexL * slopeFFPM) >> FPMM;
 int intersec_y = leftY - ysFFPM;

 return intersec_y;
}

void doMovements() {






 int sign = 1;


 if ((gDirection == RIGHT) || (gDirection == LEFT)) {

  if (gDirection == LEFT) { sign = -1; };

  if ((gLastMoveFrame < gFrame) && ((gLastMoveFrame + gMaxSlideFrames) > gFrame)) {
   movePlayer(gSpaceshipSpeed * 3 * sign, 0);


   gPlayerThrustRight->actCmdListNo = 1;
   gPlayerThrustRight->isDirty[NKClib_page] = 1;
   gPlayerThrustLeft->actCmdListNo = 1;
   gPlayerThrustLeft->isDirty[NKClib_page] = 1;


   if (gSpaceshipSpeed > gMinSpaceShipSpeed) { gSpaceshipSpeed--; }
  }
 }


 for (int i = 0; i < gNoOfDynObj; i++) {

  DynVisObjDefender* e = &listDynDefender[i];


  if (e->isSelfRemoving > 0) {
   e->isSelfRemoving--;
   if (e->isSelfRemoving == 0) {
    e->alive[NKClib_page] = 0;
    e->isDirty[0] = 1;
    e->isDirty[1] = 1;
   }
  }


  if (e->isCyclic == 1) {
   e->cyclicCounter++;
   if (e->cyclicCounter > e->cyclicCounterThreshold) {
    e->cyclicCounter = 0;
    e->actCmdListNo++;
    if (e->actCmdListNo >= 2) {
     e->actCmdListNo = 0;
    }
    e->isDirty[NKClib_page] = 1;
   }
  }

  switch (e->type) {

   case SPACESHIP:
    e->xPos = gXPosPlayer;
    e->yPos = gYPosPlayer;
    e->isDirty[NKClib_page] = 1;
    break;







   case LASERBEAM:
    e->xPos += e->dXPos;
    e->isDirty[NKClib_page] = 1;
    break;

   case PEOPLE:

    if (e->onPath == CARRIED) {
     e->xPos = (gXPosPlayer + gXPosWorld) + 5;
     e->yPos = gYPosPlayer - 2;
    } else {
     e->yPos += e->dYPos;
    }

    e->isDirty[NKClib_page] = 1;
    break;

   case ENEMYSHIP: {


    if ((gFrame % gFireFrequencyFrame) == 0) {


     int p = map(getRandom(), 0, 100, 0, gNoOfDynObj);

     if (listDynDefender[p].type == ENEMYSHIP) {


      DynVisObjDefender* o = &listDynDefender[p];

      int dX = map(getRandom(), 0, 100, -20, 20);
      int dY = map(getRandom(), 0, 100, -10, 10);

      if (dX == 0) {dX = 1;}
      if (dY == 0) {dY = -1;}

      DynVisObjDefender* ptr = addDynObj(FIRE, o->xPos, o->yPos, dX, dY, SPRITE_FIRE);
     }
    }

    if (e->onPath != NO_PATH) {


     e->xPos += e->dXPos;
     e->yPos += e->dYPos;
     e->isDirty[NKClib_page] = 1;






    } else {


     int step = 2;

     if ((gXPosPlayer + gXPosWorld) > e->xPos) {
      if (getRandom() > 95) {
       e->xPos += step;
      }
     }
     else {
      if (getRandom() > 95) {
       e->xPos -= step;
      }
     }

     if (gYPosPlayer > e->yPos) {
      if (getRandom() > 95) {
       e->yPos += step;
      }
     }
     else {
      if (getRandom() > 95) {
       e->yPos -= step;
      }
     }
    }

    e->isDirty[NKClib_page] = 1;
    break;
# 1144 "C:\\src\\Flipper\\Defender.h"
   }

   case DEBRIS:
    e->xPos += e->dXPos;
    e->yPos += e->dYPos;
    e->isDirty[NKClib_page] = 1;
    break;

   case FIRE:
    e->xPos += e->dXPos;
    e->yPos += e->dYPos;
    e->isDirty[NKClib_page] = 1;
    break;
  }
 }
}

void drawDynObj() {

 for (int i = 0; i < gNoOfDynObj; i++) {



  DynVisObjDefender* e = &listDynDefender[i];

  if (e->type != UNDEFF) {
   if (e->alive[NKClib_page] == 1) {
    if ((e->isDirty[NKClib_page] == 1)) {
     if (e->type != LASERBEAM) {


      if ((e->type == ENEMYSHIP) || (e->type == PEOPLE) || (e->type == FIRE)) {
       if ((e->xPos > gXPosWorld - 60) && (e->xPos < gXPosWorld + 512 + 60)) {

        CMDPRINT3(e->xPos - gXPosWorld, e->yPos, e->cmdList[e->actCmdListNo]);
        e->xPosPage[NKClib_page] = e->xPos - gXPosWorld;
        e->yPosPage[NKClib_page] = e->yPos;


       }
      }
      else {

       if (e->type == DEBRIS) {
        int debug = 1;
       }


       if (e->type == THRUST) {



       }

       CMDPRINT3(e->xPos, e->yPos, e->cmdList[e->actCmdListNo]);
       e->xPosPage[NKClib_page] = e->xPos;
       e->yPosPage[NKClib_page] = e->yPos;
      }

      if (e->cmdList[e->actCmdListNo] == 
# 1203 "C:\\src\\Flipper\\Defender.h" 3 4
                                        ((void *)0)
# 1203 "C:\\src\\Flipper\\Defender.h"
                                            ) {
       int debug = 0;
      }

      e->cmdListPage[NKClib_page] = e->cmdList[e->actCmdListNo];
      e->isDirty[NKClib_page] = 0;

     } else {


      int sign = 1;
      if (e->direction == LEFT) { sign = -1; }

      GDP_MOVETO(e->xPos - (15 * sign), e->yPos);
      GDP_SET_VECTOR_TYPE(0x01);
      GDP_DRAWTO(e->xPos + (15 * sign), e->yPos);
      GDP_SET_VECTOR_TYPE(0x03);
      GDP_DRAWTO(e->xPos + (45 * sign), e->yPos);
      GDP_SET_VECTOR_TYPE(0x02);
      GDP_DRAWTO(e->xPos + (65 * sign), e->yPos);
      GDP_SET_VECTOR_TYPE(0x00);
      GDP_DRAWTO(e->xPos + (85 * sign), e->yPos);

      e->xPosPage[NKClib_page] = e->xPos;
      e->yPosPage[NKClib_page] = e->yPos;
      e->isDirty[NKClib_page] = 0;

     }
    }
   }
  }
 }
}

void clearDynObj() {

 CMD(0x01);
 GDP_CSIZE(0x61);

 for (int i = 0; i < gNoOfDynObj; i++) {



  DynVisObjDefender* e = &listDynDefender[i];

  if (e->type != UNDEFF) {

    if (e->isDirty[NKClib_page] == 1) {


     if (e->type != LASERBEAM) {
      if ((e->type != ENEMYSHIP) && (e->type != PEOPLE) && (e->type != FIRE)) {


       GDP_MOVETO(e->xPosPage[NKClib_page]-14, e->yPosPage[NKClib_page]);
       CMD(0x0a);

       if ((e->alive[NKClib_page] == 0) && (e->alive[!NKClib_page] == 0)) {
        memset(&listDynDefender[i], 0x00, sizeof(listDynDefender[0]));

       }
      } else {


       if ((e->alive[NKClib_page] == 0) && (e->alive[!NKClib_page] == 0)) {
        CMDPRINT3(e->xPosPage[NKClib_page], e->yPosPage[NKClib_page], e->cmdListPage[NKClib_page]);
        memset(&listDynDefender[i], 0x00, sizeof(listDynDefender[0]));
       } else {
        if ((e->xPos > gXPosWorld - 100) && (e->xPos < gXPosWorld + (512 + 100))) {
         CMDPRINT3(e->xPosPage[NKClib_page], e->yPosPage[NKClib_page], e->cmdListPage[NKClib_page]);
        }
       }
      }

     } else {




       int sign = 1;
       if (e->direction == LEFT) { sign = -1; }
       GDP_MOVETO(e->xPosPage[NKClib_page] - (15 * sign), e->yPosPage[NKClib_page]);
       GDP_DRAWTO(e->xPosPage[NKClib_page] + (100 * sign), e->yPosPage[NKClib_page]);
       if ((e->alive[NKClib_page] == 0) && (e->alive[!NKClib_page] == 0)) {
        memset(&listDynDefender[i], 0x00, sizeof(listDynDefender[0]));

       }

     }
    }
    if (e->alive[NKClib_page] == 0) { e->alive[!NKClib_page] = 0; }
  }
 }
 GDP_CSIZE(0x11);
 CMD(0x00);
}

void laser() {


 if (gDirection == RIGHT) {
  DynVisObjDefender* ptr = addDynObj(LASERBEAM, gXPosPlayer, gYPosPlayer, gLaserbeamSpeed, 0, 
# 1304 "C:\\src\\Flipper\\Defender.h" 3 4
                                                                                              ((void *)0)
# 1304 "C:\\src\\Flipper\\Defender.h"
                                                                                                  );
  ptr->direction = RIGHT;
 } else {
  DynVisObjDefender* ptr = addDynObj(LASERBEAM, gXPosPlayer, gYPosPlayer, -gLaserbeamSpeed, 0, 
# 1307 "C:\\src\\Flipper\\Defender.h" 3 4
                                                                                              ((void *)0)
# 1307 "C:\\src\\Flipper\\Defender.h"
                                                                                                  );
  ptr->direction = LEFT;
 }
# 1332 "C:\\src\\Flipper\\Defender.h"
}

void destroySpaceship() {


 for (int i = 0; i < gNoOfDynObj; i++) {

  DynVisObjDefender* e = &listDynDefender[i];
  e->alive[NKClib_page] = 0;
  e->isDirty[NKClib_page] = 1;
 }


 for (int i = 0; i < 50; i++) {

  int veloX = map(getRandom(), 0, 100, -10, 10);
  int veloY = map(getRandom(), 0, 100, -5, 5);

  DynVisObjDefender* ptr = addDynObj(DEBRIS, gXPosPlayer, gYPosPlayer, veloX, veloY, SPRITE_DEBRIS_SMALL);
  ptr->isSelfRemoving = map(getRandom(), 0, 100, 10, 40);
 }

 gNoOfMournFrames = 40;
 gGameState = MOURN;

 gGameStats.noOfLives--;
 gGameStats.isDirty = 1;
}

void doCollisionsShort() {

 for (int i = 0; i < gNoOfDynObj; i++) {

  DynVisObjDefender* e = &listDynDefender[i];

  if (e->type == DEBRIS) {


   if ((e->xPos >= 512) || (e->xPos <= 0) || (e->yPos >= (256 - gRadarScreenSizeY - 15)) ) {
    e->alive[NKClib_page] = 0;
   }

  }
 }
}


void doCollisions() {

 static int done = 0;
 static int lastTick = 0;
 static int lastID = 0;

 for (int i = 0; i < gNoOfDynObj; i++) {

  DynVisObjDefender* e = &listDynDefender[i];

  if (e->type == FIRE) {


   if (e->yPos >= (256 - gRadarScreenSizeY - 10) || (e->yPos <= 20) || (e->xPos >= 12000) || (e->xPos <= 8000)) {
    e->alive[NKClib_page] = 0;
   } else {


    if (pointInDynOby(listDynDefender[0].xPos + gXPosWorld, listDynDefender[0].yPos, e)) {

     destroySpaceship();
     return;
    }
   }
  }

  if (e->type == DEBRIS) {


   if ((e->xPos >= 512) || (e->xPos <= 0) || (e->yPos >= (256 - gRadarScreenSizeY - 25)) || (e->yPos <= 20)) {
    e->alive[NKClib_page] = 0;
   }

  }

  if (e->type == PEOPLE) {

   switch (e->onPath) {

   case FALLING:

    if (e->yPos <= e->targetYPos) {
     e->alive[NKClib_page] = 0;
     e->onPath = NO_PATH;
     gNoOfEnemiesOnAbduction--;
     gLastAbductionFrame = gFrame;
    }
    break;

   case CARRIED:

    if (e->yPos <= gTerrainOffsetY + (getTerrainY(e->yPos) / 2)) {
     e->onPath = NO_PATH;
     gNoOfEnemiesOnAbduction--;

     gLastAbductionFrame = gFrame;
    }
    break;
   }

  }

  if (e->type == ENEMYSHIP) {






   if (pointInDynOby(listDynDefender[0].xPos + gXPosWorld, listDynDefender[0].yPos, e)) {


    return;
   }

   switch (e->onPath) {

    case DIAGONAL_PATH:


     if (e->yPos <= (e->targetYPos-(e->dYPos/2))) {


      e->targetYPos = gTerrainOffsetY + (getTerrainY(e->targetXPos) / 2);
      e->dXPos = 0;
      e->dYPos = -1;
      e->onPath = VERTICAL_DOWN_PATH;
     }
     break;

    case VERTICAL_DOWN_PATH:


     if ((e->yPos <= e->targetYPos)) {



      e->targetYPos = gRadarScreenPosY - e->sizeY;
      e->dXPos = 0;
      e->dYPos = gUpSpeed;
      e->onPath = VERTICAL_UP_PATH;
      e->childObject->onPath = VERTICAL_UP_PATH;


      e->childObject->dYPos = gUpSpeed;

     }
     break;

    case VERTICAL_UP_PATH:

     if ((e->yPos >= e->targetYPos)) {


      e->onPath = PATH_COMPLETED;
      e->alive[NKClib_page] = 0;

      e->childObject->onPath = PATH_COMPLETED;
      e->childObject->alive[NKClib_page] = 0;

      gNoOfEnemiesOnAbduction--;
      gLastAbductionFrame = gFrame;
      gGameStats.noOfEnemies--;





      GDP_MOVETO(400, 245);





     }
     break;
   }
  }

  if (e->type == SPACESHIP) {





   if (e->childObject == 
# 1524 "C:\\src\\Flipper\\Defender.h" 3 4
                        ((void *)0)
# 1524 "C:\\src\\Flipper\\Defender.h"
                            ) {


    for (int i = 0; i < gNoOfDynObj; i++) {

     DynVisObjDefender* o = &listDynDefender[i];

     if (o->type == PEOPLE) {

      if (o->onPath == FALLING) {


       if (pointInDynOby(e->xPos + gXPosWorld, e->yPos, o)) {

        e->childObject = o;
        o->dYPos = 0;
        e->onPath = CARRIED;
        o->onPath = CARRIED;

        gNoOfEnemiesOnAbduction--;
       }
      }
     }
    }
   }
  }

  if (e->type == LASERBEAM) {


   if (e->direction == RIGHT) {
    if (e->xPos > 500) {
     e->alive[NKClib_page] = 0;
    }
   } else {
    if (e->xPos < 90) {
     e->alive[NKClib_page] = 0;
    }
   }


   for (int p = 0; p < gNoOfDynObj; p++) {

    DynVisObjDefender* o = &listDynDefender[p];

    if (o->type == ENEMYSHIP) {

     int result = 0;
     int ysize = o->sizeY;


     if ((o->xPos - gXPosWorld >= e->xPos) && (o->xPos - gXPosWorld <= e->xPos + 100)) {
      if ((e->yPos >= o->yPos - ysize) && (e->yPos <= o->yPos + ysize)) {
       result = 1;
      }
     }

     if (result == 1) {

      e->alive[NKClib_page] = 0;
      e->isDirty[NKClib_page] = 1;
      o->noOfHits++;


      gGameStats.score += o->score;
      gGameStats.isDirty = 1;
      gGameStats.noOfEnemies--;





      if (o->noOfHits >= 1) {


       o->alive[NKClib_page] = 0;
       o->isDirty[NKClib_page] = 1;
       o->onPath = PATH_COMPLETED;

       if (o->childObject != 
# 1603 "C:\\src\\Flipper\\Defender.h" 3 4
                            ((void *)0)
# 1603 "C:\\src\\Flipper\\Defender.h"
                                ) {


        o->childObject->onPath = FALLING;
        o->childObject->dYPos = gFallSpeed;
        o->childObject->targetYPos = getTerrainY(o->childObject->targetXPos);
       }


       int noOfParticles = 6;
       int selfRemovingSteps = 6;

       if (o->isMothership) {
        noOfParticles = 10;
        selfRemovingSteps = 10;
       }

       for (int i = 0; i < noOfParticles; i++) {

        int veloX = (1+(getRandom() - 50));
        int veloY = (1+(getRandom() - 50) / 2);

        DynVisObjDefender* ptr = addDynObj(DEBRIS, o->xPos - gXPosWorld, o->yPos, veloX, veloY, SPRITE_DEBRIS_SMALL);
        ptr->isSelfRemoving = selfRemovingSteps;
       }
       break;
      }
     }
    }
   }
  }
 }
}

void updateRadar() {


 CMD(0x01);


 for (int y = gRadarScreenPosY + gRadarScreenSizeY - 3; y < gRadarScreenPosY + gRadarScreenSizeY + 1; y++) {
  GDP_MOVETO(gRadarScreenPosX, y); GDP_HLINE(gRadarScreenSizeX);
 }


 for (int y = gRadarScreenPosY + gRadarScreenSizeY - 12; y <= gRadarScreenPosY + gRadarScreenSizeY - 3; y++) {
  GDP_MOVETO(gRadarScreenPosX, y); GDP_HLINE(gRadarScreenSizeX);
 }


 for (int y = gRadarScreenPosY; y <= gRadarScreenPosY + 1; y++) {
  GDP_MOVETO(gRadarScreenPosX, y); GDP_HLINE(gRadarScreenSizeX);
 }
 CMD(0x00);

 int offset = 1;
 int x1 = map(gXPosWorld , gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
 int x2 = map(gXPosWorld + 512, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);

 int test = 0;



 GDP_MOVETO(x1, gRadarScreenPosY + gRadarScreenSizeY -1 ); CMD(0b11010100);CMD(0b11010010); GDP_DRAWTO(x2, gRadarScreenPosY + gRadarScreenSizeY-1); CMD(0b11010100);
 GDP_MOVETO(x1, gRadarScreenPosY); GDP_DRAWTO(x2, gRadarScreenPosY);



 for (int i = 0; i < gNoOfDynObj; i++) {

  DynVisObjDefender* e = &listDynDefender[i];

  switch (e->type) {

   int x, y;

   case ENEMYSHIP:

    x = map(e->xPos, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
    y = map(e->yPos, 0, 256, gRadarScreenPosY + 5, gRadarScreenPosY + gRadarScreenSizeY);

    if (x < gRadarScreenPosX) {

     DebugPrintPos(0, 210, (char*)"e", x, DEC);


    }

    GDP_MOVETO(x, y);

    if (e->onPath) {
     GDP_SET_COLOR(RED);
     CMD(0b11111001); CMD(0b11111110); CMD(0b11111101);
    } else {
     GDP_SET_COLOR(WHITE);
     CMD(0b10101000);
    }

    GDP_SET_COLOR(WHITE);
    break;

   case SPACESHIP:

    x = map(e->xPos + gXPosWorld, gXPosWorldMin, gXPosWorldMax, gRadarScreenPosX, gRadarScreenPosX + gRadarScreenSizeX);
    y = map(e->yPos, 0, 256, gRadarScreenPosY + 5, gRadarScreenPosY + gRadarScreenSizeY);

    GDP_MOVETO(x, y);
    CMD(0b10101010); CMD(0b10101000); CMD(0b10101100);
    break;
  }
 }
}

void prep() {
# 1726 "C:\\src\\Flipper\\Defender.h"
 initMemory();


 initRandomSeedCache();

 initGraphics();
 pageFlip_2();



 gGameStats.noOfLives = 3;
 gGameStats.level = 1;
 gGameStats.score = 0;
 gGameStats.highScore = 0;
 gGameStats.noOfEnemies = 0;
 gGameStats.isDirty = 1;

 text_score[0] = 0x30;
 text_score[1] = 0x30;
 text_score[2] = 0x30;
 text_score[3] = 0x30;
 text_score[4] = 0x00;


 gTick = 0;
 gFrame = 1;

 initObj();

 GDP_CLS(); pageFlip_2();
 GDP_CLS(); pageFlip_2();
 drawStaticGraphics();

 GDP_SYNC_POS();

 gXPosPlayer = 56;
 gYPosPlayer = 120;
 gDirection = RIGHT;
# 1778 "C:\\src\\Flipper\\Defender.h"
}

void prep2() {

 initMemory();

 initObj();

 initGraphics();

 GDP_CSIZE(0x11);
# 1804 "C:\\src\\Flipper\\Defender.h"
}

void showSplashScreen() {


 DebugPrintPos(256 - 80, 128, (char*)"D E F E N D E R", 0, NONE);


 int fake = getRandom();

 waitForJoystickOrKeyboardFire();

}

void iterate2() {



 int fake = getRandom();
}

void drawTerrain(int refXPos) {






 int distToVertex = refXPos & (64 - 1);
# 1849 "C:\\src\\Flipper\\Defender.h"
 int intersec_y = getTerrainY(refXPos);



 GDP_MOVETO(0, gTerrainOffsetY + (intersec_y>>1));


 for (word x = -distToVertex + 64; x <= 511+64; x=x+64) {
   word number = getRandomSeedCached(refXPos + x);
   GDP_DRAWTO (x, gTerrainOffsetY + (number>>1));
 }
# 1880 "C:\\src\\Flipper\\Defender.h"
 GDP_SET_COLOR(WHITE);
}

void initLevel(int noOfLives, int level) {





 gPlayer = addDynObj(SPACESHIP, gXPosPlayer, gYPosPlayer, 1, 0, SPRITE_SPACESHIP_RIGHT);
 gPlayer->cmdList[0] = SPRITE_SPACESHIP_RIGHT;
 gPlayer->cmdList[1] = SPRITE_SPACESHIP_LEFT;
 gPlayer->actCmdListNo = 0;

 gPlayerThrustRight = addDynObj(THRUST, gXPosPlayer, gYPosPlayer-20, 1, 0, SPRITE_THRUST_RIGHT);
 gPlayerThrustRight->cmdList[0] = SPRITE_THRUST_RIGHT;
 gPlayerThrustRight->cmdList[1] = emptyList;
 gPlayerThrustRight->ID = 2;

 gPlayerThrustLeft = addDynObj(THRUST, gXPosPlayer, gYPosPlayer-20, 1, 0, SPRITE_THRUST_LEFT);
 gPlayerThrustLeft->cmdList[0] = SPRITE_THRUST_LEFT;
 gPlayerThrustLeft->cmdList[1] = emptyList;
 gPlayerThrustLeft->ID = 1;

 DynVisObjDefender* ptr = 
# 1904 "C:\\src\\Flipper\\Defender.h" 3 4
                         ((void *)0)
# 1904 "C:\\src\\Flipper\\Defender.h"
                             ;

 gNoOfEnemiesOnAbduction = 0;
 gLastAbductionFrame = -999;
# 1953 "C:\\src\\Flipper\\Defender.h"
 gGameStats.noOfEnemies = 5 + (gGameStats.level * 2);

 for (int i = 0; i < gGameStats.noOfEnemies; i++) {
  ptr = addDynObj(ENEMYSHIP, 8000 + (getRandom() * 38), 128 - 30, 0, 0, SPRITE_ENEMYSHIP_FINAL);
  ptr->sizeY = 7;
  ptr->isMothership = 1;
  ptr->score = 250;
 }


 gGameStats.noOfEnemies++;
 ptr = addDynObj(ENEMYSHIP, 9924, 120, 0, 0, SPRITE_ENEMYSHIP_FINAL);
 ptr->sizeY = 7;
 ptr->isMothership = 1;
 ptr->score = 250;

 gGameStats.noOfEnemies = gGameStats.noOfEnemies * 2;



 for (int i = 0; i < 10; i++) {

  int x = 8100 + (getRandom() * 38);
  int y = getTerrainY(x);

  ptr = addDynObj(PEOPLE, x, gTerrainOffsetY + (y >> 1) - 10, 0, 0, SPRITE_PEOPLE);
  ptr->ID = i + 50;
 }
# 1991 "C:\\src\\Flipper\\Defender.h"
 drawStaticGraphics();
}

void doAbduction() {

 if (gTick < 50) { return; }

 if (gNoOfEnemiesOnAbduction >= gMaxEnemiesOnAbduction) { return; }


 if (gFrame > (gLastAbductionFrame + gNoOfAbductionFramePause)) {

  int p = map(getRandom(), 0, 100, 0, gNoOfDynObj);

  if (listDynDefender[p].type == ENEMYSHIP) {

   int minDist = 999999;
   int minIndex = -1;

   if (listDynDefender[p].onPath == NO_PATH) {



    DynVisObjDefender* o = 
# 2014 "C:\\src\\Flipper\\Defender.h" 3 4
                          ((void *)0)
# 2014 "C:\\src\\Flipper\\Defender.h"
                              ;


    for (int i = 0; i < gNoOfDynObj; i++) {

     o = &listDynDefender[i];

     if ((o->type == PEOPLE) && (o->onPath == NO_PATH)) {

      if (abs((listDynDefender[p].xPos - o->xPos)) < minDist) {

       minDist = abs((listDynDefender[p].xPos - o->xPos));
       minIndex = i;
      }
     }
    }

    o = &listDynDefender[p];

    o->childObject = &listDynDefender[minIndex];
    o->targetXPos = o->childObject->xPos;
    o->targetYPos = gHooverDistance + 30;

    if (minIndex == -1) { return; }

    int xDiff = o->xPos - o->targetXPos;
    int yDiff = o->yPos - o->targetYPos;

    o->dYPos = -3;

    int inc = (yDiff + 1) / o->dYPos;
    if (inc == 0) { inc = 1; }
    int incX = (xDiff + 1) / inc;

    o->dXPos = incX;
    o->onPath = DIAGONAL_PATH;

    gNoOfEnemiesOnAbduction++;
   }
# 2085 "C:\\src\\Flipper\\Defender.h"
  }
 }
}

void iterate() {

 processKeyboard(); catchSync();

 Timer_load((word)0xFFFF);
 Timer_run();


 processJoystick();
# 2106 "C:\\src\\Flipper\\Defender.h"
 if (gGameState == MOURN) {


  if (gNoOfMournFrames >= 0) {


   doMovements();
   doCollisionsShort();
   clearDynObj();
   drawDynObj();

   pageFlip_2();
   gTick++;
   gFrame++;

   gNoOfMournFrames--;
   return;
  }


  if (gGameStats.noOfLives >= 0) {


   GDP_CLS();
   pageFlip_2();
   GDP_CLS();

   initObj();
   initLevel(gGameStats.noOfLives, gGameStats.level);

   gXPosPlayer = 56;
   gYPosPlayer = 120;
   gDirection = RIGHT;

   gGameState = PLAY;
   return;

  } else {


   GDP_CSIZE(0x42);
   GDP_SET_COLOR(RED);

   DebugPrintPos(52, 128, (char*)"G A M E   O V E R", 0, NONE);
   pageFlip_2();
   DebugPrintPos(52, 128, (char*)"G A M E   O V E R", 0, NONE);
   WAIT_MS(10 * 10);

   GDP_CLS();
   pageFlip_2();
   GDP_CLS();

   GDP_SET_COLOR(WHITE);

   gGameState = EXIT;
   return;
  }
 }

 if (gGameState == LEVELCHANGE) {


  for (int i = 0; i < 150; i++) {

   listDynDefender[i].alive[NKClib_page] = 0;
   listDynDefender[i].isDirty[NKClib_page] = 1;
   listDynDefender[i].isDirty[!NKClib_page] = 1;
  }

  clearDynObj();
  pageFlip_2();
  clearDynObj();



  CMD(0x00);
  GDP_CSIZE(0x42);

  DebugPrintPos(110, 135, (char*)"ATTACK WAVE", gGameStats.level, DEC);
  DebugPrintPos(110, 100, (char*)" COMPLETED", 0, NONE);

  pageFlip_2();

WAIT_MS(5 * 15);


  pageFlip_2();
  CMD(0x01);
  for (int i = 0; i < 67; i++) {
   GDP_MOVETO(0, 100 + i);
   GDP_HLINE(255); GDP_HLINE(255);
  }
  CMD(0x00);
  GDP_CSIZE(0x11);


  gGameStats.level++;
  gGameStats.isDirty = 1;
  initObj();

  initLevel(gGameStats.noOfLives, gGameStats.level);

  gXPosPlayer = 56;
  gYPosPlayer = 120;
  gDirection = RIGHT;

  gGameState = PLAY;
  return;
 }


 benchmark_i = 0; strcpy(benchmark_txt[benchmark_i], (char*)"doJoystick"); benchmark_us[benchmark_i] = Timer_lap(); benchmark_count[benchmark_i] = count; count = 0;


 doMovements();
 doCollisions();


  updateRadar();

 benchmark_i = 1; strcpy(benchmark_txt[benchmark_i], (char*)"updateRadar"); benchmark_us[benchmark_i] = Timer_lap(); benchmark_count[benchmark_i] = count; count = 0;





 gTerrainIsDirty = 1;

 if (gTerrainIsDirty == 1) {

  CMD(0x01);
  drawTerrain(gXPosWorldPrev[NKClib_page]);

  CMD(0x00);
  drawTerrain(gXPosWorld);
  gXPosWorldPrev[NKClib_page] = gXPosWorld;

  gTerrainIsDirty = 0;

 }
 benchmark_i = 2; strcpy(benchmark_txt[benchmark_i], (char*)"drawTerrain"); benchmark_us[benchmark_i] = Timer_lap(); benchmark_count[benchmark_i] = count; count = 0;
# 2275 "C:\\src\\Flipper\\Defender.h"
 clearDynObj(); benchmark_i = 3; strcpy(benchmark_txt[benchmark_i], (char*)"clearDynObj"); benchmark_us[benchmark_i] = Timer_lap(); benchmark_count[benchmark_i] = count; count = 0;
 drawDynObj(); benchmark_i = 4; strcpy(benchmark_txt[benchmark_i], (char*)"drawDynObj"); benchmark_us[benchmark_i] = Timer_lap(); benchmark_count[benchmark_i] = count; count = 0;


 gGameStats.noOfEnemies = getNoOfEnemies();


 if (gGameStats.noOfEnemies <= gNoOfMonstersForLevelChange) {
       gGameState = LEVELCHANGE;
 }



 pageFlip_2();
 gTick++;
 gFrame++;
}

void _start() {
# 2320 "C:\\src\\Flipper\\Defender.h"
 GDP_CSIZE(0x11);






 prep();
 initLevel(3, 1);

 while (gGameState != EXIT) {

  count = 0;
  iterate();


  if ((gTick >= 1000) && 0) {







   int i = 0;
   int maxIterations = 5 - 1;

   sum_us = 0;
   for (i=0; i <= maxIterations; i++) {

    sum_us += benchmark_us[i];
    sum_c += benchmark_count[i];
   }

   for (i=0; i <= maxIterations; i++) {

    DebugPrintPos( 0, 0 + (i * 9), (char*)benchmark_txt[i], 
# 2356 "C:\\src\\Flipper\\Defender.h" 3 4
                                                            ((void *)0)
# 2356 "C:\\src\\Flipper\\Defender.h"
                                                                , NONE);
    DebugPrintPos( 90, 0 + (i * 9), (char*)"", benchmark_us[i], DEC);
    DebugPrintPos(140, 0 + (i * 9), (char*)"", (benchmark_us[i] * 100) / sum_us, DEC); CMD('%');

    for (int y=0; y < 8; y++) {
     GDP_MOVETO(170, y + (i * 9)); GDP_HLINE(((benchmark_us[i] * 100) / sum_us)*2);
    }
    DebugPrintPos(340, 0 + (i * 9), (char*)"", benchmark_count[i], DEC);

   }

   i++; i++;
   DebugPrintPos(0, 0 + (i * 9), (char*)"Frame:", gTick, DEC);
   DebugPrintPos(0, 0 + (i * 9)-9, (char*)"  FPS:", 1000/(sum_us/1000), DEC);

   DebugPrintPos(90, 0 + (i * 9)-9-9, (char*)"  [uS]", 
# 2371 "C:\\src\\Flipper\\Defender.h" 3 4
                                                      ((void *)0)
# 2371 "C:\\src\\Flipper\\Defender.h"
                                                          , NONE);
   DebugPrintPos(80, 0 + (i * 9), (char*) "Total:", sum_us/1000, DEC); CMD(' '); CMD('m'); CMD('s');

   DebugPrintPos(340, 0 + (i * 9)-9-9, (char*)" [#count]", 
# 2374 "C:\\src\\Flipper\\Defender.h" 3 4
                                                          ((void *)0)
# 2374 "C:\\src\\Flipper\\Defender.h"
                                                              , NONE);

   DebugPrintPos(200, 0 + (i * 9), (char*)"# objects:", gNoOfDynObj, DEC);
   DebugPrintPos(340, 0 + (i * 9), (char*)" Total #count:", sum_c, DEC);
# 2389 "C:\\src\\Flipper\\Defender.h"
   gGameState = EXIT;
  }

 }
}
# 3 "file.c" 2
