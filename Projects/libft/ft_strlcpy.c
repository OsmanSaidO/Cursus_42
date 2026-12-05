/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_strlcpy.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: osoy <osoy@student.42kocaeli.com.tr>       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/05 16:38:56 by osoy              #+#    #+#             */
/*   Updated: 2026/12/05 17:03:18 by osoy             ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include <string.h>

size_t strlcpy(char *dst, const char *src, size_t size){
    size_t i;
    i = 0; 
    
    while (i != size)
    {
        if(src[i] != '\0'){
        dst[i] = src[i];
        i++;
        }   
    }
    dst[i] = '\0    '
}