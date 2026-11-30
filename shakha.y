%{
	#define YYSTYPE double
	#include <stdio.h>
	int yylex(void);
	void yyerror(char *s);

	double sym[26];
	int run = 1;
%}

%token NUMBER VARIABLE
%token SONKHA DOSOMIK DEKHO YODI NAHOLE LOOP
%token EQ NE LE GE

%left EQ NE
%left '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'

%%

program:
	| program statement
	;

statement:
	simple
	| if_stmt
	| loop_stmt
	;

simple:
	declaration
	| VARIABLE '=' expression '$'	{
						int i = $1;
						if (run) sym[i] = $3;
					}
	| DEKHO '(' expression ')' '$'	{
						if (run) printf("%.10g\n", $3);
					}
	;

declaration:
	TYPE ID1 '$'
	;

ID1:
	ID1 ',' decl_item
	| decl_item
	;

decl_item:
	VARIABLE			{
						int i = $1;
						if (run) sym[i] = 0;
					}
	| VARIABLE '=' expression	{
						int i = $1;
						if (run) sym[i] = $3;
					}
	;

TYPE:
	SONKHA
	| DOSOMIK
	;

block:
	simple
	| block simple
	;

if_stmt:
	if_part else_part		{ run = 1; }
	;

if_head:
	YODI '(' expression ')'		{ run = ($3 != 0); }
	;

if_part:
	if_head ':' block ';'		{ run = !run; }
	;

else_part:
	| NAHOLE ':' block ';'
	;

loop_stmt:
	LOOP '(' VARIABLE ',' expression ',' expression ')' ':' DEKHO '(' expression ')' '$' ';'
					{
						int i = $3;
						int k;
						for (k = $5; k <= $7; k++)
							printf("%.10g\n", $12);
						sym[i] = k;
					}
	;

expression:
	NUMBER				{ $$ = $1; }
	| VARIABLE			{ $$ = sym[(int) $1]; }
	| expression '+' expression	{ $$ = $1 + $3; }
	| expression '-' expression	{ $$ = $1 - $3; }
	| expression '*' expression	{ $$ = $1 * $3; }
	| expression '/' expression	{ $$ = $1 / $3; }
	| expression '%' expression	{ $$ = (int) $1 % (int) $3; }
	| expression '<' expression	{ $$ = $1 < $3; }
	| expression '>' expression	{ $$ = $1 > $3; }
	| expression LE expression	{ $$ = $1 <= $3; }
	| expression GE expression	{ $$ = $1 >= $3; }
	| expression EQ expression	{ $$ = $1 == $3; }
	| expression NE expression	{ $$ = $1 != $3; }
	| '(' expression ')'		{ $$ = $2; }
	;

%%

void yyerror(char *s) {
	printf("%s\n", s);
}

int main(void) {
	freopen("input.txt", "r", stdin);
	freopen("output.txt", "w", stdout);
	yyparse();
	return 0;
}
