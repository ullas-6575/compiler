%option noyywrap

%{
	#define YYSTYPE double
	#include <stdio.h>
	#include <stdlib.h>
	#include "shakha.tab.h"
	extern YYSTYPE yylval;
	void yyerror(char *s);
%}

digit	[0-9]
number	{digit}*[.]?{digit}+

%%

"#".*			;

"sonkha"		return(SONKHA);
"dosomik"		return(DOSOMIK);
"dekho"			return(DEKHO);
"yodi"			return(YODI);
"nahole"		return(NAHOLE);
"loop"			return(LOOP);

[a-z]			{
				yylval = *yytext - 'a';
				return VARIABLE;
			}

{number}		{
				sscanf(yytext, "%lf", &yylval);
				return NUMBER;
			}

"=="			return(EQ);
"!="			return(NE);
"<="			return(LE);
">="			return(GE);

[-+*/%<>=()$:;,]	{ return *yytext; }

[ \t\r\n]+		;

.			yyerror("Unknown character");

%%
