/*
** Test main kalibi. Kopyala: cp main_ornek.c main_isalpha.c
** Calistir: ./araclar/scriptler/dene.sh isalpha
** Bu dosyalar TESLIM EDILMEZ, Norm'a uymasi gerekmez.
*/
#include <stdio.h>
#include <ctype.h>
#include "libft.h"

int	main(void)
{
	int	c;
	int	hata;

	hata = 0;
	c = -1;
	while (c <= 255)
	{
		/* is fonksiyonlarinda orijinal 1024 gibi deger donebilir:
		   sadece "ikisi de 0 mi / ikisi de 0 degil mi" karsilastir */
		if ((isalpha(c) != 0) != (ft_isalpha(c) != 0))
		{
			printf("KO  c=%d  orijinal=%d  senin=%d\n", c, isalpha(c), ft_isalpha(c));
			hata++;
		}
		/* subject: eslesirse tam olarak 1 donmeli */
		if (ft_isalpha(c) != 0 && ft_isalpha(c) != 1)
		{
			printf("KO  c=%d  1 yerine %d dondu\n", c, ft_isalpha(c));
			hata++;
		}
		c++;
	}
	if (hata == 0)
		printf("OK  ft_isalpha (-1..255)\n");
	return (hata != 0);
}
