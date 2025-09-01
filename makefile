CC = gcc
CFLAGS  = -g -Wall
TARGET = ProjOut
SUBDIR_ROOTS := Basics Datatypes Functions Arrays Strings Pointers Structs
DIRS := . $(shell find $(SUBDIR_ROOTS) -type d)
GARBAGE_PATTERNS := *.o \ *~ core .depend .*.cmd *.ko *.mod.c
GARBAGE := $(foreach DIR,$(DIRS),$(addprefix $(DIR)/,$(GARBAGE_PATTERNS)))  

all:
	for dir in $(SUBDIR_ROOTS) ; do \
        make -C  $$dir ; \
    done
	$(CC) $(CFLAGS) -c main.c
	$(CC) $(CFLAGS) -o $(TARGET) main.o \
	Basics/basic.o \
	Basics/basicExer1.o \
        Arrays/array.o \
	Arrays/arrExer1.o \
	Arrays/arrExer2.o \
        Arrays/arrExer3.o \
        Arrays/arrExer4.o \
        Arrays/arrExer5.o \
	Arrays/arrExer6.o \
	Arrays/arrExer7.o \
	Arrays/arrExer8.o \
	Arrays/arrExer9.o \
	Strings/string.o \
	Strings/stringExer1.o \
	Strings/stringExer2.o \
	Strings/stringExer3.o \
    	Strings/stringExer4.o \
	Strings/stringExer5.o \
	Strings/stringExer6.o \
	Strings/stringExer7.o \
	Strings/stringExer8.o \
	Strings/stringExer9.o \
	Datatypes/datatype.o \
	Datatypes/dataExercise1.o \
	Datatypes/dataExercise2.o \
	Datatypes/dataExercise3.o \
	Datatypes/dataExercise4.o \
	Datatypes/dataExercise5.o \
	Datatypes/dataExercise6.o \
	Datatypes/dataExercise7.o \
	Datatypes/dataExercise8.o \
    	Datatypes/dataExercise9.o \
    	Datatypes/dataExercise10.o \
	Datatypes/dataExercise11.o \
	Datatypes/dataExercise12.o \
	Datatypes/dataExercise13.o \
	Datatypes/dataExercise14.o \
	Datatypes/dataExercise15.o \
	Functions/function.o \
	Functions/funcExer1.o \
	Functions/funcExer2.o \
	Functions/funcExer3.o \
	Functions/funcExer4.o \
	Functions/funcExer5.o \
	Functions/funcExer6.o \
	Functions/funcExer7.o \
	Pointers/pointer.o \
	Pointers/ptrExer1.o \
    	Pointers/ptrExer2.o \
	Pointers/ptrExer3.o \
	Pointers/ptrExer4.o \
	Pointers/ptrExer5.o \
	Pointers/ptrExer6.o \
	Pointers/ptrExer7.o \
	Pointers/ptrExer8.o \
	Pointers/ptrExer9.o \
	Pointers/ptrExer10.o \
    	Pointers/ptrExer11.o \
	Pointers/ptrExer12.o \
	Pointers/ptrExer13.o \
	Pointers/ptrExer14.o \
	Pointers/ptrExer15.o \
	Pointers/ptrExer16.o \
	Pointers/ptrExer17.o \
	Structs/struct.o \
	Structs/structExer1.o \
	Structs/structExer2.o \
	Structs/structExer3.o \
	Structs/structExer4.o \
	Structs/structExer5.o \
	Structs/structExer6.o \
	Structs/structExer7.o \
	Structs/structExer8.o \
	Structs/structExer9.o \
	Structs/structExer10.o \
	Structs/structExer11.o \
	Structs/structExer12.o \
	Structs/structExer13.o \
	Structs/structExer14.o \
	Structs/structExer15.o \
	Structs/structExer16.o \
	Structs/structExer17.o \
	Structs/structExer18.o \
	Structs/structExer20.o \
	Structs/structExer21.o \
	Structs/structExer22.o \
	Structs/structExer23.o \
	Structs/structExer24.o \
	Structs/structExer25.o \
	Structs/structExer26.o \
	Structs/structExer27.o \
	Structs/structExer28.o \
	Structs/structExer29.o \
	Structs/structExer30.o \
	Structs/structExer31.o \
	Structs/structExer32.o \
	Structs/structExer33.o \
	Structs/structExer34.o \
	-lpthread

main.o: main.c main.h 
	$(CC) $(CFLAGS) -c main.c


clean:
	rm -rf $(GARBAGE)
