Keep the folder tree structure as below

Proj\
	App1\
		Source\
		Public\
	App2\
		Source\
		Public\
	...
	...

Keep .c source files in source folders
Keep .h header files in Public folders
Everything present in all the pulic folders is available in build path for inclusion.

Makefile builds every source file from every source folder and creates .o objects in respective source folders.
Links all objects with the stm32f446re.ld linker file to generate 
	. ELF
	. hex
	. map files
	
Make clean cleans ELF, hex, map and all .o objects