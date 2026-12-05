*This project has been created as part of the 42 curriculum by osoy.*

# Libft

## Description

Libft is my first C library: a static library (`libft.a`) that re-implements a set of
standard C library functions and adds extra utilities I will reuse in later 42 projects.

<!-- TODO: projenin amacini 2-3 cumleyle kendi kelimelerinle yaz -->

### Library overview

| Part | Contents |
|---|---|
| 1. Libc functions | Character checks (`ft_isalpha`, …), string functions (`ft_strlen`, `ft_strlcpy`, …), memory functions (`ft_memset`, `ft_memmove`, …), `ft_atoi`, `ft_calloc`, `ft_strdup` |
| 2. Additional functions | New strings with `malloc` (`ft_substr`, `ft_strjoin`, `ft_strtrim`, `ft_split`, `ft_itoa`, `ft_strmapi`), `ft_striteri`, output to a file descriptor (`ft_putchar_fd`, `ft_putstr_fd`, `ft_putendl_fd`, `ft_putnbr_fd`) |
| 3. Linked list | `t_list` structure and `ft_lstnew`, `ft_lstadd_front`, `ft_lstadd_back`, `ft_lstsize`, `ft_lstlast`, `ft_lstdelone`, `ft_lstclear`, `ft_lstiter`, `ft_lstmap` |

<!-- TODO: subject "detailed description of the library" istiyor: her grubun ne ise yaradigini,
     ilginc tasarim kararlarini (memmove'da kopyalama yonu, calloc'ta tasma kontrolu, split'te
     hata durumunda temizlik...) kendi kelimelerinle anlat -->

## Instructions

```bash
make        # builds libft.a
make clean  # removes object files
make fclean # removes object files and libft.a
make re     # rebuilds everything
```

Using the library in another program:

```c
#include "libft.h"
```

```bash
cc -Wall -Wextra -Werror main.c -L. -lft -o program
```

## Resources

- `man 3 <function>` pages for the original libc functions (e.g. `man 3 strlcpy`)
<!-- TODO: kullandigin diger kaynaklari ekle (makale, video, arkadas...) -->

### AI usage

<!-- TODO: GERCEGI yaz: AI'yi ne icin kullandin (ornegin kavram aciklamasi, hata bulma,
     belgeleri duzenleme) ve hangi kisimlarda KULLANMADIN (ornegin fonksiyonlarin kodu) -->
