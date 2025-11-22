
/* Exampe likersript: http://www.hertaville.com/a-sample-linker-script.html  */

GROUP(-lbcc -lc -lgcc)

MEMORY {
	/* gp     : ORIGIN = 0x000000, LENGTH = 0x010000          64 kB GP */
	GP_ram : ORIGIN = 0x010000, LENGTH = 0x400             /* 1kB GP ram */
	ram    : ORIGIN = 0x000000, LENGTH = 0xFFFFF           /*    1MB  */
}


SECTIONS {

    .text : {
		_text_sta = . ;
        *(.text)
		_text_end = ALIGN(0x2) ;
        } > ram

	.data : {
		_data_sta = . ;
		*(.data)
		_data_end = ALIGN(0x2) ;
	} > ram

	.rodata : {
		_rodata_sta = . ;
		*(.rodata)
		_rodata_end = ALIGN(0x2) ;
	} > ram

	.bss : {
		_bss_sta = . ;
		*(.bss)
		*(COMMON)
		_bss_end = ALIGN(0x2);
	} > ram
	_end = .;



	.interrupt : {
		_int_handler_sta = . ;
        *(.int)
		_int_end = ALIGN(0x2) ;
	} > ram
	
}

/*
 * Setup the memory map of the M68332BCC Business Card Computer.
 * stack grows down from high memory.
 *
 * The memory map look like this:
 * +--------------------+ <- low memory
 * | .text              |
 * |        _etext      |
 * |        ctor list   | the ctor and dtor lists are for
 * |        dtor list   | C++ support
 * +--------------------+
 * | .data              | initialized data goes here
 * |        _edata      |
 * +--------------------+
 * | .bss               |
 * |        __bss_start | start of bss, cleared by crt0
 * |        _end        | start of heap, used by sbrk()
 * +--------------------+
 * .                    .
 * .                    .
 * .                    .
 * |        __stack     | top of stack
 * +--------------------+
 */

