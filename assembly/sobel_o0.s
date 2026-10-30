	.arch armv8-a
	.file	"sobel_filter.cpp"
// GNU C++17 (Debian 14.2.0-19) version 14.2.0 (aarch64-linux-gnu)
//	compiled by GNU C version 14.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.27-GMP

// warning: MPFR header version 4.2.1 differs from library version 4.2.2.
// GGC heuristics: --param ggc-min-expand=91 --param ggc-min-heapsize=115922
// options passed: -mlittle-endian -mabi=lp64 -O0 -std=c++17 -fasynchronous-unwind-tables
	.text
	.section	.text._ZNSt11char_traitsIcE6lengthEPKc,"axG",@progbits,_ZNSt11char_traitsIcE6lengthEPKc,comdat
	.align	2
	.weak	_ZNSt11char_traitsIcE6lengthEPKc
	.type	_ZNSt11char_traitsIcE6lengthEPKc, %function
_ZNSt11char_traitsIcE6lengthEPKc:
.LFB750:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!	//,,,
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp	//,
	str	x0, [sp, 24]	// __s, __s
// /usr/include/aarch64-linux-gnu/c++/14/bits/c++config.h:550:     return __builtin_is_constant_evaluated();
	mov	w0, 0	// D.393924,
// /usr/include/c++/14/bits/char_traits.h:388: 	if (std::__is_constant_evaluated())
	and	w0, w0, 1	// tmp103, D.393924,
	cmp	w0, 0	// tmp103,
	beq	.L3		//,
// /usr/include/c++/14/bits/char_traits.h:389: 	  return __gnu_cxx::char_traits<char_type>::length(__s);
	ldr	x0, [sp, 24]	//, __s
	bl	_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc		//
// /usr/include/c++/14/bits/char_traits.h:389: 	  return __gnu_cxx::char_traits<char_type>::length(__s);
	b	.L4		//
.L3:
// /usr/include/c++/14/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	ldr	x0, [sp, 24]	//, __s
	bl	strlen		//
// /usr/include/c++/14/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	nop	
.L4:
// /usr/include/c++/14/bits/char_traits.h:392:       }
	ldp	x29, x30, [sp], 32	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE750:
	.size	_ZNSt11char_traitsIcE6lengthEPKc, .-_ZNSt11char_traitsIcE6lengthEPKc
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZNK2cv3Mat4typeEv,"axG",@progbits,_ZNK2cv3Mat4typeEv,comdat
	.align	2
	.weak	_ZNK2cv3Mat4typeEv
	.type	_ZNK2cv3Mat4typeEv, %function
_ZNK2cv3Mat4typeEv:
.LFB8660:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	x0, [sp, 8]	// tmp103, this
	ldr	w0, [x0]	// _1, this_3(D)->flags
	and	w0, w0, 4095	// _4, _1,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:684: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE8660:
	.size	_ZNK2cv3Mat4typeEv, .-_ZNK2cv3Mat4typeEv
	.section	.text._ZNK2cv7MatSizeclEv,"axG",@progbits,_ZNK2cv7MatSizeclEv,comdat
	.align	2
	.weak	_ZNK2cv7MatSizeclEv
	.type	_ZNK2cv7MatSizeclEv, %function
_ZNK2cv7MatSizeclEv:
.LFB8717:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!	//,,,
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp	//,
	str	x0, [sp, 24]	// this, this
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x0, [sp, 24]	// tmp107, this
	ldr	x0, [x0]	// _1, this_7(D)->p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	add	x0, x0, 4	// _2, _1,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	w1, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x0, [sp, 24]	// tmp108, this
	ldr	x0, [x0]	// _4, this_7(D)->p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	w2, [x0]	// _5, *_4
	add	x0, sp, 40	// tmp109,,
	bl	_ZN2cv5Size_IiEC1Eii		//
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x0, [sp, 40]	// D.393738, D.133373
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1200: }
	ldp	x29, x30, [sp], 48	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE8717:
	.size	_ZNK2cv7MatSizeclEv, .-_ZNK2cv7MatSizeclEv
	.section	.rodata
	.align	3
	.type	_ZN7cvflannL8WORDSIZEE, %object
	.size	_ZN7cvflannL8WORDSIZEE, 8
_ZN7cvflannL8WORDSIZEE:
	.xword	16
	.align	3
	.type	_ZN7cvflannL9BLOCKSIZEE, %object
	.size	_ZN7cvflannL9BLOCKSIZEE, 8
_ZN7cvflannL9BLOCKSIZEE:
	.xword	8192
	.section	.text._ZSt3maxIiERKT_S2_S2_,"axG",@progbits,_ZSt3maxIiERKT_S2_S2_,comdat
	.align	2
	.weak	_ZSt3maxIiERKT_S2_S2_
	.type	_ZSt3maxIiERKT_S2_S2_, %function
_ZSt3maxIiERKT_S2_S2_:
.LFB12214:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// __a, __a
	str	x1, [sp]	// __b, __b
// /usr/include/c++/14/bits/stl_algobase.h:262:       if (__a < __b)
	ldr	x0, [sp, 8]	// tmp104, __a
	ldr	w1, [x0]	// _1, *__a_5(D)
	ldr	x0, [sp]	// tmp105, __b
	ldr	w0, [x0]	// _2, *__b_6(D)
// /usr/include/c++/14/bits/stl_algobase.h:262:       if (__a < __b)
	cmp	w1, w0	// _1, _2
	bge	.L10		//,
// /usr/include/c++/14/bits/stl_algobase.h:263: 	return __b;
	ldr	x0, [sp]	// _3, __b
	b	.L11		//
.L10:
// /usr/include/c++/14/bits/stl_algobase.h:264:       return __a;
	ldr	x0, [sp, 8]	// _3, __a
.L11:
// /usr/include/c++/14/bits/stl_algobase.h:265:     }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE12214:
	.size	_ZSt3maxIiERKT_S2_S2_, .-_ZSt3maxIiERKT_S2_S2_
	.section	.text._ZSt3minIiERKT_S2_S2_,"axG",@progbits,_ZSt3minIiERKT_S2_S2_,comdat
	.align	2
	.weak	_ZSt3minIiERKT_S2_S2_
	.type	_ZSt3minIiERKT_S2_S2_, %function
_ZSt3minIiERKT_S2_S2_:
.LFB12252:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// __a, __a
	str	x1, [sp]	// __b, __b
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	ldr	x0, [sp]	// tmp104, __b
	ldr	w1, [x0]	// _1, *__b_5(D)
	ldr	x0, [sp, 8]	// tmp105, __a
	ldr	w0, [x0]	// _2, *__a_6(D)
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w1, w0	// _1, _2
	bge	.L13		//,
// /usr/include/c++/14/bits/stl_algobase.h:239: 	return __b;
	ldr	x0, [sp]	// _3, __b
	b	.L14		//
.L13:
// /usr/include/c++/14/bits/stl_algobase.h:240:       return __a;
	ldr	x0, [sp, 8]	// _3, __a
.L14:
// /usr/include/c++/14/bits/stl_algobase.h:241:     }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE12252:
	.size	_ZSt3minIiERKT_S2_S2_, .-_ZSt3minIiERKT_S2_S2_
	.section	.rodata
	.type	_ZL11grayscale_R, %object
	.size	_ZL11grayscale_R, 1
_ZL11grayscale_R:
	.byte	54
	.type	_ZL11grayscale_G, %object
	.size	_ZL11grayscale_G, 1
_ZL11grayscale_G:
	.byte	-73
	.type	_ZL11grayscale_B, %object
	.size	_ZL11grayscale_B, 1
_ZL11grayscale_B:
	.byte	18
	.align	3
	.type	_ZL8sobel_Gx, %object
	.size	_ZL8sobel_Gx, 36
_ZL8sobel_Gx:
	.word	-1
	.word	0
	.word	1
	.word	-2
	.word	0
	.word	2
	.word	-1
	.word	0
	.word	1
	.align	3
	.type	_ZL8sobel_Gy, %object
	.size	_ZL8sobel_Gy, 36
_ZL8sobel_Gy:
	.word	-1
	.word	-2
	.word	-1
	.word	0
	.word	0
	.word	0
	.word	1
	.word	2
	.word	1
	.section	.text._ZSt5clampIiERKT_S2_S2_S2_,"axG",@progbits,_ZSt5clampIiERKT_S2_S2_S2_,comdat
	.align	2
	.weak	_ZSt5clampIiERKT_S2_S2_S2_
	.type	_ZSt5clampIiERKT_S2_S2_S2_, %function
_ZSt5clampIiERKT_S2_S2_S2_:
.LFB13716:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!	//,,,
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp	//,
	str	x0, [sp, 40]	// __val, __val
	str	x1, [sp, 32]	// __lo, __lo
	str	x2, [sp, 24]	// __hi, __hi
// /usr/include/aarch64-linux-gnu/c++/14/bits/c++config.h:550:     return __builtin_is_constant_evaluated();
	mov	w0, 0	// D.393921,
// /usr/include/c++/14/bits/stl_algo.h:3626:       __glibcxx_assert(!(__hi < __lo));
	and	w0, w0, 1	// tmp107, D.393921,
	cmp	w0, 0	// tmp107,
	beq	.L17		//,
	ldr	x0, [sp, 24]	// tmp108, __hi
	ldr	w1, [x0]	// _2, *__hi_8(D)
	ldr	x0, [sp, 32]	// tmp109, __lo
	ldr	w0, [x0]	// _3, *__lo_9(D)
	cmp	w1, w0	// _2, _3
	bge	.L17		//,
// /usr/include/c++/14/bits/stl_algo.h:3626:       __glibcxx_assert(!(__hi < __lo));
	mov	w0, 1	// iftmp.10_5,
// /usr/include/c++/14/bits/stl_algo.h:3626:       __glibcxx_assert(!(__hi < __lo));
	b	.L18		//
.L17:
// /usr/include/c++/14/bits/stl_algo.h:3626:       __glibcxx_assert(!(__hi < __lo));
	mov	w0, 0	// iftmp.10_5,
.L18:
// /usr/include/c++/14/bits/stl_algo.h:3626:       __glibcxx_assert(!(__hi < __lo));
	and	w0, w0, 1	// tmp110, iftmp.10_5,
	cmp	w0, 0	// tmp110,
// /usr/include/c++/14/bits/stl_algo.h:3627:       return std::min(std::max(__val, __lo), __hi);
	ldr	x1, [sp, 32]	//, __lo
	ldr	x0, [sp, 40]	//, __val
	bl	_ZSt3maxIiERKT_S2_S2_		//
// /usr/include/c++/14/bits/stl_algo.h:3627:       return std::min(std::max(__val, __lo), __hi);
	ldr	x1, [sp, 24]	//, __hi
	bl	_ZSt3minIiERKT_S2_S2_		//
// /usr/include/c++/14/bits/stl_algo.h:3628:     }
	ldp	x29, x30, [sp], 48	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13716:
	.size	_ZSt5clampIiERKT_S2_S2_S2_, .-_ZSt5clampIiERKT_S2_S2_S2_
	.section	.rodata
	.align	3
.LC0:
	.string	"frame.type() == CV_8UC1"
	.align	3
.LC1:
	.string	"sobel_filter.cpp"
	.align	3
.LC2:
	.string	"applySobel"
	.align	3
.LC3:
	.string	"newRows > 0 && newCols > 0"
	.align	3
.LC4:
	.string	"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"
	.text
	.align	2
	.global	_Z10applySobelRKN2cv3MatERS0_
	.type	_Z10applySobelRKN2cv3MatERS0_, %function
_Z10applySobelRKN2cv3MatERS0_:
.LFB13715:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13715
	stp	x29, x30, [sp, -256]!	//,,,
	.cfi_def_cfa_offset 256
	.cfi_offset 29, -256
	.cfi_offset 30, -248
	mov	x29, sp	//,
	str	x19, [sp, 16]	//,
	.cfi_offset 19, -240
	str	x0, [sp, 40]	// frame, frame
	str	x1, [sp, 32]	// sobelFrame, sobelFrame
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	ldr	x0, [sp, 40]	//, frame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	cmp	w0, 0	// _1,
	cset	w0, eq	// tmp127,
	and	w0, w0, 255	// retval.0_41, retval.0_41
	and	w0, w0, 1	// tmp128, retval.0_41,
	cmp	w0, 0	// tmp128,
	bne	.L22		//,
	add	x0, sp, 96	// tmp129,,
	str	x0, [sp, 208]	// tmp129, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x0, sp, 96	// tmp130,,
	add	x3, sp, 64	// tmp131,,
	mov	x2, x0	//, tmp130
	adrp	x0, .LC0	// tmp132,
	add	x1, x0, :lo12:.LC0	//, tmp132,
	mov	x0, x3	//, tmp131
.LEHB0:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE0:
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x1, sp, 64	// tmp133,,
	mov	w4, 36	//,
	adrp	x0, .LC1	// tmp134,
	add	x3, x0, :lo12:.LC1	//, tmp134,
	adrp	x0, .LC2	// tmp135,
	add	x2, x0, :lo12:.LC2	//, tmp135,
	mov	w0, -215	//,
.LEHB1:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE1:
.L22:
// sobel_filter.cpp:39:     int newRows = frame.rows - 2;
	ldr	x0, [sp, 40]	// tmp136, frame
	ldr	w0, [x0, 8]	// _2, frame_39(D)->rows
// sobel_filter.cpp:39:     int newRows = frame.rows - 2;
	sub	w0, w0, #2	// newRows_47, _2,
	str	w0, [sp, 228]	// newRows_47, newRows
// sobel_filter.cpp:40:     int newCols = frame.cols - 2;
	ldr	x0, [sp, 40]	// tmp138, frame
	ldr	w0, [x0, 12]	// _3, frame_39(D)->cols
// sobel_filter.cpp:40:     int newCols = frame.cols - 2;
	sub	w0, w0, #2	// newCols_48, _3,
	str	w0, [sp, 224]	// newCols_48, newCols
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	ldr	w0, [sp, 228]	// tmp140, newRows
	cmp	w0, 0	// tmp140,
	ble	.L23		//,
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	ldr	w0, [sp, 224]	// tmp141, newCols
	cmp	w0, 0	// tmp141,
	bgt	.L48		//,
.L23:
	add	x0, sp, 136	// tmp142,,
	str	x0, [sp, 200]	// tmp142, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	add	x0, sp, 136	// tmp143,,
	add	x3, sp, 104	// tmp144,,
	mov	x2, x0	//, tmp143
	adrp	x0, .LC3	// tmp145,
	add	x1, x0, :lo12:.LC3	//, tmp145,
	mov	x0, x3	//, tmp144
.LEHB2:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE2:
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	add	x1, sp, 104	// tmp146,,
	mov	w4, 42	//,
	adrp	x0, .LC1	// tmp147,
	add	x3, x0, :lo12:.LC1	//, tmp147,
	adrp	x0, .LC2	// tmp148,
	add	x2, x0, :lo12:.LC2	//, tmp148,
	mov	w0, -215	//,
.LEHB3:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE3:
.L48:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 32]	//, sobelFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	cmp	w0, 0	// _4,
	bne	.L25		//,
	ldr	x0, [sp, 32]	// tmp149, sobelFrame
	ldr	w0, [x0, 8]	// _5, sobelFrame_49(D)->rows
	ldr	w1, [sp, 228]	// tmp150, newRows
	cmp	w1, w0	// tmp150, _5
	bne	.L25		//,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 32]	// tmp151, sobelFrame
	ldr	w0, [x0, 12]	// _6, sobelFrame_49(D)->cols
	ldr	w1, [sp, 224]	// tmp152, newCols
	cmp	w1, w0	// tmp152, _6
	bne	.L25		//,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, 1	// iftmp.2_30,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	b	.L26		//
.L25:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, 0	// iftmp.2_30,
.L26:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp153, iftmp.2_30,
	cmp	w0, 0	// tmp153,
	bne	.L27		//,
	add	x0, sp, 176	// tmp154,,
	str	x0, [sp, 192]	// tmp154, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x0, sp, 176	// tmp155,,
	add	x3, sp, 144	// tmp156,,
	mov	x2, x0	//, tmp155
	adrp	x0, .LC4	// tmp157,
	add	x1, x0, :lo12:.LC4	//, tmp157,
	mov	x0, x3	//, tmp156
.LEHB4:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE4:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x1, sp, 144	// tmp158,,
	mov	w4, 43	//,
	adrp	x0, .LC1	// tmp159,
	add	x3, x0, :lo12:.LC1	//, tmp159,
	adrp	x0, .LC2	// tmp160,
	add	x2, x0, :lo12:.LC2	//, tmp160,
	mov	w0, -215	//,
.LEHB5:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE5:
.L27:
// sobel_filter.cpp:47:     for (int y = 0; y < newRows; y++) {
	str	wzr, [sp, 252]	//, y
// sobel_filter.cpp:47:     for (int y = 0; y < newRows; y++) {
	b	.L28		//
.L35:
// sobel_filter.cpp:48:         for (int x = 0; x < newCols; x++) {
	str	wzr, [sp, 248]	//, x
// sobel_filter.cpp:48:         for (int x = 0; x < newCols; x++) {
	b	.L29		//
.L34:
// sobel_filter.cpp:49:             int sumX = 0; 
	str	wzr, [sp, 244]	//, sumX
// sobel_filter.cpp:50:             int sumY = 0;
	str	wzr, [sp, 240]	//, sumY
// sobel_filter.cpp:52:             for (int dy = 0; dy < 3; dy++) {
	str	wzr, [sp, 236]	//, dy
// sobel_filter.cpp:52:             for (int dy = 0; dy < 3; dy++) {
	b	.L30		//
.L33:
// sobel_filter.cpp:53:                 for(int dx = 0; dx < 3; dx++) {
	str	wzr, [sp, 232]	//, dx
// sobel_filter.cpp:53:                 for(int dx = 0; dx < 3; dx++) {
	b	.L31		//
.L32:
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	ldr	w1, [sp, 252]	// tmp161, y
	ldr	w0, [sp, 236]	// tmp162, dy
	add	w3, w1, w0	// _7, tmp161, tmp162
	ldr	w1, [sp, 248]	// tmp163, x
	ldr	w0, [sp, 232]	// tmp164, dx
	add	w0, w1, w0	// _8, tmp163, tmp164
	mov	w2, w0	//, _8
	mov	w1, w3	//, _7
	ldr	x0, [sp, 40]	//, frame
	bl	_ZNK2cv3Mat2atIhEERKT_ii		//
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	ldrb	w0, [x0]	// tmp165, *_9
	strb	w0, [sp, 219]	// tmp165, pixel
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [sp, 219]	// _10, pixel
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	adrp	x0, _ZL8sobel_Gx	// tmp167,
	add	x3, x0, :lo12:_ZL8sobel_Gx	// tmp166, tmp167,
	ldrsw	x4, [sp, 232]	// tmp168, dx
	ldrsw	x1, [sp, 236]	// tmp169, dy
	mov	x0, x1	// tmp170, tmp169
	lsl	x0, x0, 1	// tmp170, tmp170,
	add	x0, x0, x1	// tmp170, tmp170, tmp169
	add	x0, x0, x4	// tmp171, tmp170, tmp168
	ldr	w0, [x3, x0, lsl 2]	// _11, sobel_Gx[dy_28][dx_29]
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	mul	w0, w2, w0	// _12, _10, _11
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldr	w1, [sp, 244]	// tmp173, sumX
	add	w0, w1, w0	// sumX_80, tmp173, _12
	str	w0, [sp, 244]	// sumX_80, sumX
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	ldrb	w2, [sp, 219]	// _13, pixel
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	adrp	x0, _ZL8sobel_Gy	// tmp175,
	add	x3, x0, :lo12:_ZL8sobel_Gy	// tmp174, tmp175,
	ldrsw	x4, [sp, 232]	// tmp176, dx
	ldrsw	x1, [sp, 236]	// tmp177, dy
	mov	x0, x1	// tmp178, tmp177
	lsl	x0, x0, 1	// tmp178, tmp178,
	add	x0, x0, x1	// tmp178, tmp178, tmp177
	add	x0, x0, x4	// tmp179, tmp178, tmp176
	ldr	w0, [x3, x0, lsl 2]	// _14, sobel_Gy[dy_28][dx_29]
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	mul	w0, w2, w0	// _15, _13, _14
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	ldr	w1, [sp, 240]	// tmp181, sumY
	add	w0, w1, w0	// sumY_81, tmp181, _15
	str	w0, [sp, 240]	// sumY_81, sumY
// sobel_filter.cpp:53:                 for(int dx = 0; dx < 3; dx++) {
	ldr	w0, [sp, 232]	// tmp183, dx
	add	w0, w0, 1	// dx_82, tmp183,
	str	w0, [sp, 232]	// dx_82, dx
.L31:
// sobel_filter.cpp:53:                 for(int dx = 0; dx < 3; dx++) {
	ldr	w0, [sp, 232]	// tmp184, dx
	cmp	w0, 2	// tmp184,
	ble	.L32		//,
// sobel_filter.cpp:52:             for (int dy = 0; dy < 3; dy++) {
	ldr	w0, [sp, 236]	// tmp186, dy
	add	w0, w0, 1	// dy_77, tmp186,
	str	w0, [sp, 236]	// dy_77, dy
.L30:
// sobel_filter.cpp:52:             for (int dy = 0; dy < 3; dy++) {
	ldr	w0, [sp, 236]	// tmp187, dy
	cmp	w0, 2	// tmp187,
	ble	.L33		//,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	ldr	w0, [sp, 244]	// tmp188, sumX
	cmp	w0, 0	// tmp188,
	csneg	w1, w0, w0, ge	// _16, tmp188, tmp188,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	ldr	w0, [sp, 240]	// tmp189, sumY
	cmp	w0, 0	// tmp189,
	csneg	w0, w0, w0, ge	// _17, tmp189, tmp189,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w1, w0	// _18, _16, _17
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	str	w0, [sp, 60]	// _18, gradient_magnitude
// sobel_filter.cpp:62:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	str	wzr, [sp, 184]	//, D.339463
// sobel_filter.cpp:62:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	mov	w0, 255	// tmp190,
	str	w0, [sp, 188]	// tmp190, D.339464
// sobel_filter.cpp:62:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	add	x2, sp, 188	// tmp191,,
	add	x1, sp, 184	// tmp192,,
	add	x0, sp, 60	// tmp193,,
	bl	_ZSt5clampIiERKT_S2_S2_S2_		//
// sobel_filter.cpp:62:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	ldr	w0, [x0]	// tmp194, *_19
	str	w0, [sp, 220]	// tmp194, clamped
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	ldr	w0, [sp, 220]	// tmp195, clamped
	and	w19, w0, 255	// _20, tmp195
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	ldr	w2, [sp, 248]	//, x
	ldr	w1, [sp, 252]	//, y
	ldr	x0, [sp, 32]	//, sobelFrame
	bl	_ZN2cv3Mat2atIhEERT_ii		//
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	mov	w1, w19	// tmp196, _20
	strb	w1, [x0]	// tmp196, *_21
// sobel_filter.cpp:48:         for (int x = 0; x < newCols; x++) {
	ldr	w0, [sp, 248]	// tmp198, x
	add	w0, w0, 1	// x_75, tmp198,
	str	w0, [sp, 248]	// x_75, x
.L29:
// sobel_filter.cpp:48:         for (int x = 0; x < newCols; x++) {
	ldr	w1, [sp, 248]	// tmp199, x
	ldr	w0, [sp, 224]	// tmp200, newCols
	cmp	w1, w0	// tmp199, tmp200
	blt	.L34		//,
// sobel_filter.cpp:47:     for (int y = 0; y < newRows; y++) {
	ldr	w0, [sp, 252]	// tmp202, y
	add	w0, w0, 1	// y_61, tmp202,
	str	w0, [sp, 252]	// y_61, y
.L28:
// sobel_filter.cpp:47:     for (int y = 0; y < newRows; y++) {
	ldr	w1, [sp, 252]	// tmp203, y
	ldr	w0, [sp, 228]	// tmp204, newRows
	cmp	w1, w0	// tmp203, tmp204
	blt	.L35		//,
// sobel_filter.cpp:70: }
	b	.L49		//
.L43:
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	mov	x19, x0	// tmp207,
	add	x0, sp, 64	// tmp205,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L37		//
.L42:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp206,
.L37:
	add	x0, sp, 96	// tmp210,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394007, tmp206
.LEHB6:
	bl	_Unwind_Resume		//
.L45:
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	mov	x19, x0	// tmp213,
	add	x0, sp, 104	// tmp211,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L39		//
.L44:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp212,
.L39:
	add	x0, sp, 136	// tmp216,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394008, tmp212
	bl	_Unwind_Resume		//
.L47:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	x19, x0	// tmp219,
	add	x0, sp, 144	// tmp217,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L41		//
.L46:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp218,
.L41:
	add	x0, sp, 176	// tmp222,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394009, tmp218
	bl	_Unwind_Resume		//
.LEHE6:
.L49:
// sobel_filter.cpp:70: }
	ldr	x19, [sp, 16]	//,
	ldp	x29, x30, [sp], 256	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13715:
	.section	.gcc_except_table,"a",@progbits
.LLSDA13715:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13715-.LLSDACSB13715
.LLSDACSB13715:
	.uleb128 .LEHB0-.LFB13715
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L42-.LFB13715
	.uleb128 0
	.uleb128 .LEHB1-.LFB13715
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L43-.LFB13715
	.uleb128 0
	.uleb128 .LEHB2-.LFB13715
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L44-.LFB13715
	.uleb128 0
	.uleb128 .LEHB3-.LFB13715
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L45-.LFB13715
	.uleb128 0
	.uleb128 .LEHB4-.LFB13715
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L46-.LFB13715
	.uleb128 0
	.uleb128 .LEHB5-.LFB13715
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L47-.LFB13715
	.uleb128 0
	.uleb128 .LEHB6-.LFB13715
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE13715:
	.text
	.size	_Z10applySobelRKN2cv3MatERS0_, .-_Z10applySobelRKN2cv3MatERS0_
	.section	.rodata
	.align	3
.LC5:
	.string	"applySobelPtr"
	.text
	.align	2
	.global	_Z13applySobelPtrRKN2cv3MatERS0_
	.type	_Z13applySobelPtrRKN2cv3MatERS0_, %function
_Z13applySobelPtrRKN2cv3MatERS0_:
.LFB13717:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13717
	stp	x29, x30, [sp, -304]!	//,,,
	.cfi_def_cfa_offset 304
	.cfi_offset 29, -304
	.cfi_offset 30, -296
	mov	x29, sp	//,
	str	x19, [sp, 16]	//,
	.cfi_offset 19, -288
	str	x0, [sp, 40]	// frame, frame
	str	x1, [sp, 32]	// sobelFrame, sobelFrame
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	ldr	x0, [sp, 40]	//, frame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	cmp	w0, 0	// _1,
	cset	w0, eq	// tmp133,
	and	w0, w0, 255	// retval.11_45, retval.11_45
	and	w0, w0, 1	// tmp134, retval.11_45,
	cmp	w0, 0	// tmp134,
	bne	.L51		//,
	add	x0, sp, 120	// tmp135,,
	str	x0, [sp, 232]	// tmp135, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x0, sp, 120	// tmp136,,
	add	x3, sp, 88	// tmp137,,
	mov	x2, x0	//, tmp136
	adrp	x0, .LC0	// tmp138,
	add	x1, x0, :lo12:.LC0	//, tmp138,
	mov	x0, x3	//, tmp137
.LEHB7:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE7:
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x1, sp, 88	// tmp139,,
	mov	w4, 74	//,
	adrp	x0, .LC1	// tmp140,
	add	x3, x0, :lo12:.LC1	//, tmp140,
	adrp	x0, .LC5	// tmp141,
	add	x2, x0, :lo12:.LC5	//, tmp141,
	mov	w0, -215	//,
.LEHB8:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE8:
.L51:
// sobel_filter.cpp:77:     int newRows = frame.rows - 2;
	ldr	x0, [sp, 40]	// tmp142, frame
	ldr	w0, [x0, 8]	// _2, frame_43(D)->rows
// sobel_filter.cpp:77:     int newRows = frame.rows - 2;
	sub	w0, w0, #2	// newRows_51, _2,
	str	w0, [sp, 276]	// newRows_51, newRows
// sobel_filter.cpp:78:     int newCols = frame.cols - 2;
	ldr	x0, [sp, 40]	// tmp144, frame
	ldr	w0, [x0, 12]	// _3, frame_43(D)->cols
// sobel_filter.cpp:78:     int newCols = frame.cols - 2;
	sub	w0, w0, #2	// newCols_52, _3,
	str	w0, [sp, 272]	// newCols_52, newCols
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	ldr	w0, [sp, 276]	// tmp146, newRows
	cmp	w0, 0	// tmp146,
	ble	.L52		//,
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	ldr	w0, [sp, 272]	// tmp147, newCols
	cmp	w0, 0	// tmp147,
	bgt	.L77		//,
.L52:
	add	x0, sp, 160	// tmp148,,
	str	x0, [sp, 224]	// tmp148, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	add	x0, sp, 160	// tmp149,,
	add	x3, sp, 128	// tmp150,,
	mov	x2, x0	//, tmp149
	adrp	x0, .LC3	// tmp151,
	add	x1, x0, :lo12:.LC3	//, tmp151,
	mov	x0, x3	//, tmp150
.LEHB9:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE9:
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	add	x1, sp, 128	// tmp152,,
	mov	w4, 80	//,
	adrp	x0, .LC1	// tmp153,
	add	x3, x0, :lo12:.LC1	//, tmp153,
	adrp	x0, .LC5	// tmp154,
	add	x2, x0, :lo12:.LC5	//, tmp154,
	mov	w0, -215	//,
.LEHB10:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE10:
.L77:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 32]	//, sobelFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	cmp	w0, 0	// _4,
	bne	.L54		//,
	ldr	x0, [sp, 32]	// tmp155, sobelFrame
	ldr	w0, [x0, 8]	// _5, sobelFrame_53(D)->rows
	ldr	w1, [sp, 276]	// tmp156, newRows
	cmp	w1, w0	// tmp156, _5
	bne	.L54		//,
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 32]	// tmp157, sobelFrame
	ldr	w0, [x0, 12]	// _6, sobelFrame_53(D)->cols
	ldr	w1, [sp, 272]	// tmp158, newCols
	cmp	w1, w0	// tmp158, _6
	bne	.L54		//,
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, 1	// iftmp.13_36,
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	b	.L55		//
.L54:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, 0	// iftmp.13_36,
.L55:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp159, iftmp.13_36,
	cmp	w0, 0	// tmp159,
	bne	.L56		//,
	add	x0, sp, 200	// tmp160,,
	str	x0, [sp, 216]	// tmp160, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x0, sp, 200	// tmp161,,
	add	x3, sp, 168	// tmp162,,
	mov	x2, x0	//, tmp161
	adrp	x0, .LC4	// tmp163,
	add	x1, x0, :lo12:.LC4	//, tmp163,
	mov	x0, x3	//, tmp162
.LEHB11:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE11:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x1, sp, 168	// tmp164,,
	mov	w4, 81	//,
	adrp	x0, .LC1	// tmp165,
	add	x3, x0, :lo12:.LC1	//, tmp165,
	adrp	x0, .LC5	// tmp166,
	add	x2, x0, :lo12:.LC5	//, tmp166,
	mov	w0, -215	//,
.LEHB12:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE12:
.L56:
// sobel_filter.cpp:85:     for (int y = 0; y < newRows; y++) {
	str	wzr, [sp, 300]	//, y
// sobel_filter.cpp:85:     for (int y = 0; y < newRows; y++) {
	b	.L57		//
.L64:
// sobel_filter.cpp:86:         uchar *outputPtr = sobelFrame.ptr<uchar>(y);
	ldr	w1, [sp, 300]	//, y
	ldr	x0, [sp, 32]	//, sobelFrame
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
	str	x0, [sp, 264]	//, outputPtr
// sobel_filter.cpp:90:             frame.ptr<uchar>(y),
	ldr	w1, [sp, 300]	//, y
	ldr	x0, [sp, 40]	//, frame
	bl	_ZNK2cv3Mat3ptrIhEEPKT_i		//
// sobel_filter.cpp:93:         };
	str	x0, [sp, 64]	// _7, inputRows[0]
// sobel_filter.cpp:91:             frame.ptr<uchar>(y + 1),
	ldr	w0, [sp, 300]	// tmp167, y
	add	w0, w0, 1	// _8, tmp167,
	mov	w1, w0	//, _8
	ldr	x0, [sp, 40]	//, frame
	bl	_ZNK2cv3Mat3ptrIhEEPKT_i		//
// sobel_filter.cpp:93:         };
	str	x0, [sp, 72]	// _9, inputRows[1]
// sobel_filter.cpp:92:             frame.ptr<uchar>(y + 2)
	ldr	w0, [sp, 300]	// tmp168, y
	add	w0, w0, 2	// _10, tmp168,
	mov	w1, w0	//, _10
	ldr	x0, [sp, 40]	//, frame
	bl	_ZNK2cv3Mat3ptrIhEEPKT_i		//
// sobel_filter.cpp:93:         };
	str	x0, [sp, 80]	// _11, inputRows[2]
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	str	wzr, [sp, 296]	//, x
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	b	.L58		//
.L63:
// sobel_filter.cpp:96:             int sumX = 0; 
	str	wzr, [sp, 292]	//, sumX
// sobel_filter.cpp:97:             int sumY = 0;
	str	wzr, [sp, 288]	//, sumY
// sobel_filter.cpp:99:             for (int dy = 0; dy < 3; dy++) {
	str	wzr, [sp, 284]	//, dy
// sobel_filter.cpp:99:             for (int dy = 0; dy < 3; dy++) {
	b	.L59		//
.L62:
// sobel_filter.cpp:101:                 const uchar *inputPtr = inputRows[dy];
	ldrsw	x0, [sp, 284]	// tmp169, dy
	lsl	x0, x0, 3	// tmp170, tmp169,
	add	x1, sp, 64	// tmp171,,
	ldr	x0, [x1, x0]	// tmp172, inputRows[dy_34]
	str	x0, [sp, 248]	// tmp172, inputPtr
// sobel_filter.cpp:103:                 for(int dx = 0; dx < 3; dx++) {
	str	wzr, [sp, 280]	//, dx
// sobel_filter.cpp:103:                 for(int dx = 0; dx < 3; dx++) {
	b	.L60		//
.L61:
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	w1, [sp, 296]	// tmp173, x
	ldr	w0, [sp, 280]	// tmp174, dx
	add	w0, w1, w0	// _12, tmp173, tmp174
	sxtw	x0, w0	// _13, _12
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	x1, [sp, 248]	// tmp175, inputPtr
	add	x0, x1, x0	// _14, tmp175, _13
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldrb	w0, [x0]	// tmp176, *_14
	strb	w0, [sp, 247]	// tmp176, pixel
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [sp, 247]	// _15, pixel
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	adrp	x0, _ZL8sobel_Gx	// tmp178,
	add	x3, x0, :lo12:_ZL8sobel_Gx	// tmp177, tmp178,
	ldrsw	x4, [sp, 280]	// tmp179, dx
	ldrsw	x1, [sp, 284]	// tmp180, dy
	mov	x0, x1	// tmp181, tmp180
	lsl	x0, x0, 1	// tmp181, tmp181,
	add	x0, x0, x1	// tmp181, tmp181, tmp180
	add	x0, x0, x4	// tmp182, tmp181, tmp179
	ldr	w0, [x3, x0, lsl 2]	// _16, sobel_Gx[dy_34][dx_35]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	mul	w0, w2, w0	// _17, _15, _16
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldr	w1, [sp, 292]	// tmp184, sumX
	add	w0, w1, w0	// sumX_92, tmp184, _17
	str	w0, [sp, 292]	// sumX_92, sumX
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	ldrb	w2, [sp, 247]	// _18, pixel
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	adrp	x0, _ZL8sobel_Gy	// tmp186,
	add	x3, x0, :lo12:_ZL8sobel_Gy	// tmp185, tmp186,
	ldrsw	x4, [sp, 280]	// tmp187, dx
	ldrsw	x1, [sp, 284]	// tmp188, dy
	mov	x0, x1	// tmp189, tmp188
	lsl	x0, x0, 1	// tmp189, tmp189,
	add	x0, x0, x1	// tmp189, tmp189, tmp188
	add	x0, x0, x4	// tmp190, tmp189, tmp187
	ldr	w0, [x3, x0, lsl 2]	// _19, sobel_Gy[dy_34][dx_35]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	mul	w0, w2, w0	// _20, _18, _19
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	ldr	w1, [sp, 288]	// tmp192, sumY
	add	w0, w1, w0	// sumY_93, tmp192, _20
	str	w0, [sp, 288]	// sumY_93, sumY
// sobel_filter.cpp:103:                 for(int dx = 0; dx < 3; dx++) {
	ldr	w0, [sp, 280]	// tmp194, dx
	add	w0, w0, 1	// dx_94, tmp194,
	str	w0, [sp, 280]	// dx_94, dx
.L60:
// sobel_filter.cpp:103:                 for(int dx = 0; dx < 3; dx++) {
	ldr	w0, [sp, 280]	// tmp195, dx
	cmp	w0, 2	// tmp195,
	ble	.L61		//,
// sobel_filter.cpp:99:             for (int dy = 0; dy < 3; dy++) {
	ldr	w0, [sp, 284]	// tmp197, dy
	add	w0, w0, 1	// dy_90, tmp197,
	str	w0, [sp, 284]	// dy_90, dy
.L59:
// sobel_filter.cpp:99:             for (int dy = 0; dy < 3; dy++) {
	ldr	w0, [sp, 284]	// tmp198, dy
	cmp	w0, 2	// tmp198,
	ble	.L62		//,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	ldr	w0, [sp, 292]	// tmp199, sumX
	cmp	w0, 0	// tmp199,
	csneg	w1, w0, w0, ge	// _21, tmp199, tmp199,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	ldr	w0, [sp, 288]	// tmp200, sumY
	cmp	w0, 0	// tmp200,
	csneg	w0, w0, w0, ge	// _22, tmp200, tmp200,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w1, w0	// _23, _21, _22
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	str	w0, [sp, 60]	// _23, gradient_magnitude
// sobel_filter.cpp:113:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	str	wzr, [sp, 208]	//, D.339538
// sobel_filter.cpp:113:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	mov	w0, 255	// tmp201,
	str	w0, [sp, 212]	// tmp201, D.339539
// sobel_filter.cpp:113:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	add	x2, sp, 212	// tmp202,,
	add	x1, sp, 208	// tmp203,,
	add	x0, sp, 60	// tmp204,,
	bl	_ZSt5clampIiERKT_S2_S2_S2_		//
// sobel_filter.cpp:113:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	ldr	w0, [x0]	// tmp205, *_24
	str	w0, [sp, 260]	// tmp205, clamped
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	ldrsw	x0, [sp, 296]	// _25, x
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	ldr	x1, [sp, 264]	// tmp206, outputPtr
	add	x0, x1, x0	// _26, tmp206, _25
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	ldr	w1, [sp, 260]	// tmp207, clamped
	and	w1, w1, 255	// _27, tmp207
	strb	w1, [x0]	// tmp208, *_26
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	ldr	w0, [sp, 296]	// tmp210, x
	add	w0, w0, 1	// x_87, tmp210,
	str	w0, [sp, 296]	// x_87, x
.L58:
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	ldr	w1, [sp, 296]	// tmp211, x
	ldr	w0, [sp, 272]	// tmp212, newCols
	cmp	w1, w0	// tmp211, tmp212
	blt	.L63		//,
// sobel_filter.cpp:85:     for (int y = 0; y < newRows; y++) {
	ldr	w0, [sp, 300]	// tmp214, y
	add	w0, w0, 1	// y_74, tmp214,
	str	w0, [sp, 300]	// y_74, y
.L57:
// sobel_filter.cpp:85:     for (int y = 0; y < newRows; y++) {
	ldr	w1, [sp, 300]	// tmp215, y
	ldr	w0, [sp, 276]	// tmp216, newRows
	cmp	w1, w0	// tmp215, tmp216
	blt	.L64		//,
// sobel_filter.cpp:121: }
	b	.L78		//
.L72:
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	mov	x19, x0	// tmp219,
	add	x0, sp, 88	// tmp217,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L66		//
.L71:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp218,
.L66:
	add	x0, sp, 120	// tmp222,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394015, tmp218
.LEHB13:
	bl	_Unwind_Resume		//
.L74:
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	mov	x19, x0	// tmp225,
	add	x0, sp, 128	// tmp223,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L68		//
.L73:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp224,
.L68:
	add	x0, sp, 160	// tmp228,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394016, tmp224
	bl	_Unwind_Resume		//
.L76:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	x19, x0	// tmp231,
	add	x0, sp, 168	// tmp229,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L70		//
.L75:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp230,
.L70:
	add	x0, sp, 200	// tmp234,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394017, tmp230
	bl	_Unwind_Resume		//
.LEHE13:
.L78:
// sobel_filter.cpp:121: }
	ldr	x19, [sp, 16]	//,
	ldp	x29, x30, [sp], 304	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13717:
	.section	.gcc_except_table
.LLSDA13717:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13717-.LLSDACSB13717
.LLSDACSB13717:
	.uleb128 .LEHB7-.LFB13717
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L71-.LFB13717
	.uleb128 0
	.uleb128 .LEHB8-.LFB13717
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L72-.LFB13717
	.uleb128 0
	.uleb128 .LEHB9-.LFB13717
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L73-.LFB13717
	.uleb128 0
	.uleb128 .LEHB10-.LFB13717
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L74-.LFB13717
	.uleb128 0
	.uleb128 .LEHB11-.LFB13717
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L75-.LFB13717
	.uleb128 0
	.uleb128 .LEHB12-.LFB13717
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L76-.LFB13717
	.uleb128 0
	.uleb128 .LEHB13-.LFB13717
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSE13717:
	.text
	.size	_Z13applySobelPtrRKN2cv3MatERS0_, .-_Z13applySobelPtrRKN2cv3MatERS0_
	.section	.rodata
	.align	3
.LC6:
	.string	"coloredFrame.type() == CV_8UC3"
	.align	3
.LC7:
	.string	"makeGrayscale"
	.align	3
.LC8:
	.string	"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"
	.text
	.align	2
	.global	_Z13makeGrayscaleRKN2cv3MatERS0_
	.type	_Z13makeGrayscaleRKN2cv3MatERS0_, %function
_Z13makeGrayscaleRKN2cv3MatERS0_:
.LFB13718:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13718
	stp	x29, x30, [sp, -192]!	//,,,
	.cfi_def_cfa_offset 192
	.cfi_offset 29, -192
	.cfi_offset 30, -184
	mov	x29, sp	//,
	str	x19, [sp, 16]	//,
	.cfi_offset 19, -176
	str	x0, [sp, 40]	// coloredFrame, coloredFrame
	str	x1, [sp, 32]	// grayFrame, grayFrame
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	ldr	x0, [sp, 40]	//, coloredFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	cmp	w0, 16	// _1,
	cset	w0, eq	// tmp126,
	and	w0, w0, 255	// retval.14_35, retval.14_35
	and	w0, w0, 1	// tmp127, retval.14_35,
	cmp	w0, 0	// tmp127,
	bne	.L80		//,
	add	x0, sp, 96	// tmp128,,
	str	x0, [sp, 168]	// tmp128, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x0, sp, 96	// tmp129,,
	add	x3, sp, 64	// tmp130,,
	mov	x2, x0	//, tmp129
	adrp	x0, .LC6	// tmp131,
	add	x1, x0, :lo12:.LC6	//, tmp131,
	mov	x0, x3	//, tmp130
.LEHB14:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE14:
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x1, sp, 64	// tmp132,,
	mov	w4, 131	//,
	adrp	x0, .LC1	// tmp133,
	add	x3, x0, :lo12:.LC1	//, tmp133,
	adrp	x0, .LC7	// tmp134,
	add	x2, x0, :lo12:.LC7	//, tmp134,
	mov	w0, -215	//,
.LEHB15:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE15:
.L80:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 32]	//, grayFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	cmp	w0, 0	// _2,
	bne	.L81		//,
	ldr	x0, [sp, 32]	// tmp135, grayFrame
	add	x0, x0, 64	// _3, tmp135,
	bl	_ZNK2cv7MatSizeclEv		//
	str	x0, [sp, 104]	// tmp136, D.339569
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 40]	// tmp137, coloredFrame
	add	x0, x0, 64	// _4, tmp137,
	bl	_ZNK2cv7MatSizeclEv		//
	str	x0, [sp, 112]	// tmp138, D.339570
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x1, sp, 112	// tmp139,,
	add	x0, sp, 104	// tmp140,,
	bl	_ZN2cveqIiEEbRKNS_5Size_IT_EES5_		//
	and	w0, w0, 255	// _5, tmp141
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp142, _5,
	cmp	w0, 0	// tmp142,
	beq	.L81		//,
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w0, 1	// iftmp.16_24,
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	b	.L82		//
.L81:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w0, 0	// iftmp.16_24,
.L82:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp143, iftmp.16_24,
	cmp	w0, 0	// tmp143,
	bne	.L83		//,
	add	x0, sp, 152	// tmp144,,
	str	x0, [sp, 160]	// tmp144, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x0, sp, 152	// tmp145,,
	add	x3, sp, 120	// tmp146,,
	mov	x2, x0	//, tmp145
	adrp	x0, .LC8	// tmp147,
	add	x1, x0, :lo12:.LC8	//, tmp147,
	mov	x0, x3	//, tmp146
.LEHB16:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE16:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x1, sp, 120	// tmp148,,
	mov	w4, 133	//,
	adrp	x0, .LC1	// tmp149,
	add	x3, x0, :lo12:.LC1	//, tmp149,
	adrp	x0, .LC7	// tmp150,
	add	x2, x0, :lo12:.LC7	//, tmp150,
	mov	w0, -215	//,
.LEHB17:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE17:
.L83:
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	str	wzr, [sp, 188]	//, y
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	b	.L84		//
.L87:
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	str	wzr, [sp, 184]	//, x
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	b	.L85		//
.L86:
// sobel_filter.cpp:138:             cv::Vec3b pixel = coloredFrame.at<cv::Vec3b>(y, x);
	ldr	w2, [sp, 184]	//, x
	ldr	w1, [sp, 188]	//, y
	ldr	x0, [sp, 40]	//, coloredFrame
	bl	_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii		//
	mov	x1, x0	// _6,
// sobel_filter.cpp:138:             cv::Vec3b pixel = coloredFrame.at<cv::Vec3b>(y, x);
	add	x0, sp, 56	// tmp151,,
.LEHB18:
	bl	_ZN2cv3VecIhLi3EEC1ERKS1_		//
// sobel_filter.cpp:139:             uchar blue = pixel[0];
	add	x0, sp, 56	// tmp152,,
	mov	w1, 0	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:139:             uchar blue = pixel[0];
	ldrb	w0, [x0]	// tmp153, *_7
	strb	w0, [sp, 183]	// tmp153, blue
// sobel_filter.cpp:140:             uchar green = pixel[1];
	add	x0, sp, 56	// tmp154,,
	mov	w1, 1	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:140:             uchar green = pixel[1];
	ldrb	w0, [x0]	// tmp155, *_8
	strb	w0, [sp, 182]	// tmp155, green
// sobel_filter.cpp:141:             uchar red = pixel[2];
	add	x0, sp, 56	// tmp156,,
	mov	w1, 2	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:141:             uchar red = pixel[2];
	ldrb	w0, [x0]	// tmp157, *_9
	strb	w0, [sp, 181]	// tmp157, red
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w0, [sp, 181]	// _10, red
	and	w1, w0, 65535	// _10, _10
	mov	w0, 54	// tmp160,
	mul	w0, w1, w0	// tmp159, _10, tmp160
	and	w1, w0, 65535	// _11, tmp159
	ldrb	w0, [sp, 182]	// _12, green
	and	w2, w0, 65535	// _12, _12
	mov	w0, 183	// tmp163,
	mul	w0, w2, w0	// tmp162, _12, tmp163
	and	w0, w0, 65535	// _13, tmp162
	add	w0, w1, w0	// tmp164, _11, _13
	and	w1, w0, 65535	// _14, tmp164
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w0, [sp, 183]	// _15, blue
	and	w0, w0, 65535	// _15, _15
	mov	w2, w0	// tmp166, _15
	mov	w0, w2	// tmp167, tmp166
	ubfiz	w0, w0, 3, 13	// tmp167, tmp167,,
	add	w0, w0, w2	// tmp168, tmp167, tmp169
	ubfiz	w0, w0, 1, 15	// tmp170, tmp168,,
	and	w0, w0, 65535	// _16, tmp168
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	add	w0, w1, w0	// tmp171, _14, _16
	strh	w0, [sp, 178]	// tmp172, intermediate_gray_pixel
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldrh	w0, [sp, 178]	// tmp173, intermediate_gray_pixel
	lsr	w0, w0, 8	// tmp174, tmp173,
	and	w0, w0, 65535	// _17, tmp174
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	and	w19, w0, 255	// _18, _17
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldr	w2, [sp, 184]	//, x
	ldr	w1, [sp, 188]	//, y
	ldr	x0, [sp, 32]	//, grayFrame
	bl	_ZN2cv3Mat2atIhEERT_ii		//
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	mov	w1, w19	// tmp175, _18
	strb	w1, [x0]	// tmp175, *_19
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w0, [sp, 184]	// tmp177, x
	add	w0, w0, 1	// x_73, tmp177,
	str	w0, [sp, 184]	// x_73, x
.L85:
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	x0, [sp, 40]	// tmp178, coloredFrame
	ldr	w0, [x0, 12]	// _20, coloredFrame_33(D)->cols
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w1, [sp, 184]	// tmp179, x
	cmp	w1, w0	// tmp179, _20
	blt	.L86		//,
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w0, [sp, 188]	// tmp181, y
	add	w0, w0, 1	// y_60, tmp181,
	str	w0, [sp, 188]	// y_60, y
.L84:
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	x0, [sp, 40]	// tmp182, coloredFrame
	ldr	w0, [x0, 8]	// _21, coloredFrame_33(D)->rows
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w1, [sp, 188]	// tmp183, y
	cmp	w1, w0	// tmp183, _21
	blt	.L87		//,
// sobel_filter.cpp:152: }
	b	.L96		//
.L93:
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	mov	x19, x0	// tmp186,
	add	x0, sp, 64	// tmp184,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L89		//
.L92:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp185,
.L89:
	add	x0, sp, 96	// tmp189,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394019, tmp185
	bl	_Unwind_Resume		//
.L95:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	x19, x0	// tmp192,
	add	x0, sp, 120	// tmp190,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L91		//
.L94:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp191,
.L91:
	add	x0, sp, 152	// tmp195,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394020, tmp191
	bl	_Unwind_Resume		//
.LEHE18:
.L96:
// sobel_filter.cpp:152: }
	ldr	x19, [sp, 16]	//,
	ldp	x29, x30, [sp], 192	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13718:
	.section	.gcc_except_table
.LLSDA13718:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13718-.LLSDACSB13718
.LLSDACSB13718:
	.uleb128 .LEHB14-.LFB13718
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L92-.LFB13718
	.uleb128 0
	.uleb128 .LEHB15-.LFB13718
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L93-.LFB13718
	.uleb128 0
	.uleb128 .LEHB16-.LFB13718
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L94-.LFB13718
	.uleb128 0
	.uleb128 .LEHB17-.LFB13718
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L95-.LFB13718
	.uleb128 0
	.uleb128 .LEHB18-.LFB13718
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
.LLSDACSE13718:
	.text
	.size	_Z13makeGrayscaleRKN2cv3MatERS0_, .-_Z13makeGrayscaleRKN2cv3MatERS0_
	.section	.rodata
	.align	3
.LC9:
	.string	"makeGrayscalePtr"
	.text
	.align	2
	.global	_Z16makeGrayscalePtrRKN2cv3MatERS0_
	.type	_Z16makeGrayscalePtrRKN2cv3MatERS0_, %function
_Z16makeGrayscalePtrRKN2cv3MatERS0_:
.LFB13719:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13719
	stp	x29, x30, [sp, -208]!	//,,,
	.cfi_def_cfa_offset 208
	.cfi_offset 29, -208
	.cfi_offset 30, -200
	mov	x29, sp	//,
	str	x19, [sp, 16]	//,
	.cfi_offset 19, -192
	str	x0, [sp, 40]	// coloredFrame, coloredFrame
	str	x1, [sp, 32]	// grayFrame, grayFrame
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	ldr	x0, [sp, 40]	//, coloredFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	cmp	w0, 16	// _1,
	cset	w0, eq	// tmp129,
	and	w0, w0, 255	// retval.18_38, retval.18_38
	and	w0, w0, 1	// tmp130, retval.18_38,
	cmp	w0, 0	// tmp130,
	bne	.L98		//,
	add	x0, sp, 96	// tmp131,,
	str	x0, [sp, 168]	// tmp131, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x0, sp, 96	// tmp132,,
	add	x3, sp, 64	// tmp133,,
	mov	x2, x0	//, tmp132
	adrp	x0, .LC6	// tmp134,
	add	x1, x0, :lo12:.LC6	//, tmp134,
	mov	x0, x3	//, tmp133
.LEHB19:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE19:
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x1, sp, 64	// tmp135,,
	mov	w4, 156	//,
	adrp	x0, .LC1	// tmp136,
	add	x3, x0, :lo12:.LC1	//, tmp136,
	adrp	x0, .LC9	// tmp137,
	add	x2, x0, :lo12:.LC9	//, tmp137,
	mov	w0, -215	//,
.LEHB20:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE20:
.L98:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 32]	//, grayFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	cmp	w0, 0	// _2,
	bne	.L99		//,
	ldr	x0, [sp, 32]	// tmp138, grayFrame
	add	x0, x0, 64	// _3, tmp138,
	bl	_ZNK2cv7MatSizeclEv		//
	str	x0, [sp, 104]	// tmp139, D.340661
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 40]	// tmp140, coloredFrame
	add	x0, x0, 64	// _4, tmp140,
	bl	_ZNK2cv7MatSizeclEv		//
	str	x0, [sp, 112]	// tmp141, D.340662
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x1, sp, 112	// tmp142,,
	add	x0, sp, 104	// tmp143,,
	bl	_ZN2cveqIiEEbRKNS_5Size_IT_EES5_		//
	and	w0, w0, 255	// _5, tmp144
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp145, _5,
	cmp	w0, 0	// tmp145,
	beq	.L99		//,
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w0, 1	// iftmp.20_27,
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	b	.L100		//
.L99:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w0, 0	// iftmp.20_27,
.L100:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp146, iftmp.20_27,
	cmp	w0, 0	// tmp146,
	bne	.L101		//,
	add	x0, sp, 152	// tmp147,,
	str	x0, [sp, 160]	// tmp147, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x0, sp, 152	// tmp148,,
	add	x3, sp, 120	// tmp149,,
	mov	x2, x0	//, tmp148
	adrp	x0, .LC8	// tmp150,
	add	x1, x0, :lo12:.LC8	//, tmp150,
	mov	x0, x3	//, tmp149
.LEHB21:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE21:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x1, sp, 120	// tmp151,,
	mov	w4, 158	//,
	adrp	x0, .LC1	// tmp152,
	add	x3, x0, :lo12:.LC1	//, tmp152,
	adrp	x0, .LC9	// tmp153,
	add	x2, x0, :lo12:.LC9	//, tmp153,
	mov	w0, -215	//,
.LEHB22:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE22:
.L101:
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	str	wzr, [sp, 204]	//, y
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	b	.L102		//
.L105:
// sobel_filter.cpp:162:         const cv::Vec3b *color_row_ptr = coloredFrame.ptr<cv::Vec3b>(y);
	ldr	w1, [sp, 204]	//, y
	ldr	x0, [sp, 40]	//, coloredFrame
	bl	_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i		//
	str	x0, [sp, 192]	//, color_row_ptr
// sobel_filter.cpp:164:         uchar *gray_row_ptr = grayFrame.ptr<uchar>(y);
	ldr	w1, [sp, 204]	//, y
	ldr	x0, [sp, 32]	//, grayFrame
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
	str	x0, [sp, 184]	//, gray_row_ptr
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	str	wzr, [sp, 200]	//, x
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	b	.L103		//
.L104:
// sobel_filter.cpp:167:             cv::Vec3b pixel = color_row_ptr[x];
	ldrsw	x1, [sp, 200]	// _6, x
// sobel_filter.cpp:167:             cv::Vec3b pixel = color_row_ptr[x];
	mov	x0, x1	// tmp154, _6
	lsl	x0, x0, 1	// tmp154, tmp154,
	add	x0, x0, x1	// _7, tmp154, _6
	ldr	x1, [sp, 192]	// tmp155, color_row_ptr
	add	x1, x1, x0	// _8, tmp155, _7
	add	x0, sp, 56	// tmp156,,
.LEHB23:
	bl	_ZN2cv3VecIhLi3EEC1ERKS1_		//
// sobel_filter.cpp:168:             uchar blue = pixel[0];
	add	x0, sp, 56	// tmp157,,
	mov	w1, 0	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:168:             uchar blue = pixel[0];
	ldrb	w0, [x0]	// tmp158, *_9
	strb	w0, [sp, 183]	// tmp158, blue
// sobel_filter.cpp:169:             uchar green = pixel[1];
	add	x0, sp, 56	// tmp159,,
	mov	w1, 1	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:169:             uchar green = pixel[1];
	ldrb	w0, [x0]	// tmp160, *_10
	strb	w0, [sp, 182]	// tmp160, green
// sobel_filter.cpp:170:             uchar red = pixel[2];
	add	x0, sp, 56	// tmp161,,
	mov	w1, 2	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:170:             uchar red = pixel[2];
	ldrb	w0, [x0]	// tmp162, *_11
	strb	w0, [sp, 181]	// tmp162, red
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w0, [sp, 181]	// _12, red
	and	w1, w0, 65535	// _12, _12
	mov	w0, 54	// tmp165,
	mul	w0, w1, w0	// tmp164, _12, tmp165
	and	w1, w0, 65535	// _13, tmp164
	ldrb	w0, [sp, 182]	// _14, green
	and	w2, w0, 65535	// _14, _14
	mov	w0, 183	// tmp168,
	mul	w0, w2, w0	// tmp167, _14, tmp168
	and	w0, w0, 65535	// _15, tmp167
	add	w0, w1, w0	// tmp169, _13, _15
	and	w1, w0, 65535	// _16, tmp169
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w0, [sp, 183]	// _17, blue
	and	w0, w0, 65535	// _17, _17
	mov	w2, w0	// tmp171, _17
	mov	w0, w2	// tmp172, tmp171
	ubfiz	w0, w0, 3, 13	// tmp172, tmp172,,
	add	w0, w0, w2	// tmp173, tmp172, tmp174
	ubfiz	w0, w0, 1, 15	// tmp175, tmp173,,
	and	w0, w0, 65535	// _18, tmp173
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	add	w0, w1, w0	// tmp176, _16, _18
	strh	w0, [sp, 178]	// tmp177, intermediate_gray_pixel
// sobel_filter.cpp:175:             gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldrh	w0, [sp, 178]	// tmp178, intermediate_gray_pixel
	lsr	w0, w0, 8	// tmp179, tmp178,
	and	w2, w0, 65535	// _19, tmp179
// sobel_filter.cpp:175:             gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldrsw	x0, [sp, 200]	// _20, x
// sobel_filter.cpp:175:             gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldr	x1, [sp, 184]	// tmp180, gray_row_ptr
	add	x0, x1, x0	// _21, tmp180, _20
// sobel_filter.cpp:175:             gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
	and	w1, w2, 255	// _22, _19
	strb	w1, [x0]	// tmp181, *_21
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w0, [sp, 200]	// tmp183, x
	add	w0, w0, 1	// x_78, tmp183,
	str	w0, [sp, 200]	// x_78, x
.L103:
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	x0, [sp, 40]	// tmp184, coloredFrame
	ldr	w0, [x0, 12]	// _23, coloredFrame_36(D)->cols
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w1, [sp, 200]	// tmp185, x
	cmp	w1, w0	// tmp185, _23
	blt	.L104		//,
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w0, [sp, 204]	// tmp187, y
	add	w0, w0, 1	// y_67, tmp187,
	str	w0, [sp, 204]	// y_67, y
.L102:
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	x0, [sp, 40]	// tmp188, coloredFrame
	ldr	w0, [x0, 8]	// _24, coloredFrame_36(D)->rows
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w1, [sp, 204]	// tmp189, y
	cmp	w1, w0	// tmp189, _24
	blt	.L105		//,
// sobel_filter.cpp:181: }
	b	.L114		//
.L111:
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	mov	x19, x0	// tmp192,
	add	x0, sp, 64	// tmp190,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L107		//
.L110:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp191,
.L107:
	add	x0, sp, 96	// tmp195,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394024, tmp191
	bl	_Unwind_Resume		//
.L113:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	x19, x0	// tmp198,
	add	x0, sp, 120	// tmp196,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L109		//
.L112:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp197,
.L109:
	add	x0, sp, 152	// tmp201,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394025, tmp197
	bl	_Unwind_Resume		//
.LEHE23:
.L114:
// sobel_filter.cpp:181: }
	ldr	x19, [sp, 16]	//,
	ldp	x29, x30, [sp], 208	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13719:
	.section	.gcc_except_table
.LLSDA13719:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13719-.LLSDACSB13719
.LLSDACSB13719:
	.uleb128 .LEHB19-.LFB13719
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L110-.LFB13719
	.uleb128 0
	.uleb128 .LEHB20-.LFB13719
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L111-.LFB13719
	.uleb128 0
	.uleb128 .LEHB21-.LFB13719
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L112-.LFB13719
	.uleb128 0
	.uleb128 .LEHB22-.LFB13719
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L113-.LFB13719
	.uleb128 0
	.uleb128 .LEHB23-.LFB13719
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
.LLSDACSE13719:
	.text
	.size	_Z16makeGrayscalePtrRKN2cv3MatERS0_, .-_Z16makeGrayscalePtrRKN2cv3MatERS0_
	.align	2
	.type	_ZL16convertRowToGrayRKN2cv3MatERS0_ii, %function
_ZL16convertRowToGrayRKN2cv3MatERS0_ii:
.LFB13720:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!	//,,,
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp	//,
	str	x0, [sp, 40]	// coloredFrame, coloredFrame
	str	x1, [sp, 32]	// grayRows, grayRows
	str	w2, [sp, 28]	// colorRow, colorRow
	str	w3, [sp, 24]	// bufferRow, bufferRow
// sobel_filter.cpp:191:         coloredFrame.ptr<cv::Vec3b>(colorRow);
	ldr	w1, [sp, 28]	//, colorRow
	ldr	x0, [sp, 40]	//, coloredFrame
	bl	_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i		//
	str	x0, [sp, 80]	//, row_ptr
// sobel_filter.cpp:194:         grayRows.ptr<uchar>(bufferRow);
	ldr	w1, [sp, 24]	//, bufferRow
	ldr	x0, [sp, 32]	//, grayRows
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
	str	x0, [sp, 72]	//, grayFrame
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	str	wzr, [sp, 92]	//, x
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	b	.L116		//
.L117:
// sobel_filter.cpp:198:         cv::Vec3b pixel = row_ptr[x];
	ldrsw	x1, [sp, 92]	// _1, x
// sobel_filter.cpp:198:         cv::Vec3b pixel = row_ptr[x];
	mov	x0, x1	// tmp118, _1
	lsl	x0, x0, 1	// tmp118, tmp118,
	add	x0, x0, x1	// _2, tmp118, _1
	ldr	x1, [sp, 80]	// tmp119, row_ptr
	add	x1, x1, x0	// _3, tmp119, _2
	add	x0, sp, 56	// tmp120,,
	bl	_ZN2cv3VecIhLi3EEC1ERKS1_		//
// sobel_filter.cpp:200:         uchar blue = pixel[0];
	add	x0, sp, 56	// tmp121,,
	mov	w1, 0	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:200:         uchar blue = pixel[0];
	ldrb	w0, [x0]	// tmp122, *_4
	strb	w0, [sp, 71]	// tmp122, blue
// sobel_filter.cpp:201:         uchar green = pixel[1];
	add	x0, sp, 56	// tmp123,,
	mov	w1, 1	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:201:         uchar green = pixel[1];
	ldrb	w0, [x0]	// tmp124, *_5
	strb	w0, [sp, 70]	// tmp124, green
// sobel_filter.cpp:202:         uchar red = pixel[2];
	add	x0, sp, 56	// tmp125,,
	mov	w1, 2	//,
	bl	_ZN2cv3VecIhLi3EEixEi		//
// sobel_filter.cpp:202:         uchar red = pixel[2];
	ldrb	w0, [x0]	// tmp126, *_6
	strb	w0, [sp, 69]	// tmp126, red
// sobel_filter.cpp:205:             grayscale_R * red +
	ldrb	w0, [sp, 69]	// _7, red
	and	w1, w0, 65535	// _7, _7
	mov	w0, 54	// tmp129,
	mul	w0, w1, w0	// tmp128, _7, tmp129
	and	w1, w0, 65535	// _8, tmp128
	ldrb	w0, [sp, 70]	// _9, green
	and	w2, w0, 65535	// _9, _9
	mov	w0, 183	// tmp132,
	mul	w0, w2, w0	// tmp131, _9, tmp132
	and	w0, w0, 65535	// _10, tmp131
	add	w0, w1, w0	// tmp133, _8, _10
	and	w1, w0, 65535	// _11, tmp133
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w0, [sp, 71]	// _12, blue
	and	w0, w0, 65535	// _12, _12
	mov	w2, w0	// tmp135, _12
	mov	w0, w2	// tmp136, tmp135
	ubfiz	w0, w0, 3, 13	// tmp136, tmp136,,
	add	w0, w0, w2	// tmp137, tmp136, tmp138
	ubfiz	w0, w0, 1, 15	// tmp139, tmp137,,
	and	w0, w0, 65535	// _13, tmp137
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w1, w0	// tmp140, _11, _13
	strh	w0, [sp, 66]	// tmp141, intermediate_gray_pixel
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ldrh	w0, [sp, 66]	// tmp142, intermediate_gray_pixel
	lsr	w0, w0, 8	// tmp143, tmp142,
	and	w2, w0, 65535	// _14, tmp143
// sobel_filter.cpp:210:         grayFrame[x] =
	ldrsw	x0, [sp, 92]	// _15, x
// sobel_filter.cpp:210:         grayFrame[x] =
	ldr	x1, [sp, 72]	// tmp144, grayFrame
	add	x0, x1, x0	// _16, tmp144, _15
// sobel_filter.cpp:210:         grayFrame[x] =
	and	w1, w2, 255	// _17, _14
	strb	w1, [x0]	// tmp145, *_16
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w0, [sp, 92]	// tmp147, x
	add	w0, w0, 1	// x_41, tmp147,
	str	w0, [sp, 92]	// x_41, x
.L116:
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	x0, [sp, 40]	// tmp148, coloredFrame
	ldr	w0, [x0, 12]	// _18, coloredFrame_22(D)->cols
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w1, [sp, 92]	// tmp149, x
	cmp	w1, w0	// tmp149, _18
	blt	.L117		//,
// sobel_filter.cpp:215: }
	nop	
	nop	
	ldp	x29, x30, [sp], 96	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13720:
	.size	_ZL16convertRowToGrayRKN2cv3MatERS0_ii, .-_ZL16convertRowToGrayRKN2cv3MatERS0_ii
	.section	.rodata
	.align	3
.LC10:
	.string	"streamColorToSobel"
	.align	3
.LC11:
	.string	"coloredFrame.rows >= 3"
	.align	3
.LC12:
	.string	"coloredFrame.cols >= 3"
	.align	3
.LC13:
	.string	"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"
	.text
	.align	2
	.global	_Z18streamColorToSobelRKN2cv3MatERS0_S3_
	.type	_Z18streamColorToSobelRKN2cv3MatERS0_S3_, %function
_Z18streamColorToSobelRKN2cv3MatERS0_S3_:
.LFB13721:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13721
	stp	x29, x30, [sp, -416]!	//,,,
	.cfi_def_cfa_offset 416
	.cfi_offset 29, -416
	.cfi_offset 30, -408
	mov	x29, sp	//,
	str	x19, [sp, 16]	//,
	.cfi_offset 19, -400
	str	x0, [sp, 56]	// coloredFrame, coloredFrame
	str	x1, [sp, 48]	// sobelFrame, sobelFrame
	str	x2, [sp, 40]	// grayRows, grayRows
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	ldr	x0, [sp, 56]	//, coloredFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	cmp	w0, 16	// _1,
	cset	w0, eq	// tmp144,
	and	w0, w0, 255	// retval.21_57, retval.21_57
	and	w0, w0, 1	// tmp145, retval.21_57,
	cmp	w0, 0	// tmp145,
	bne	.L119		//,
	add	x0, sp, 128	// tmp146,,
	str	x0, [sp, 336]	// tmp146, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	add	x0, sp, 128	// tmp147,,
	add	x3, sp, 96	// tmp148,,
	mov	x2, x0	//, tmp147
	adrp	x0, .LC6	// tmp149,
	add	x1, x0, :lo12:.LC6	//, tmp149,
	mov	x0, x3	//, tmp148
.LEHB24:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE24:
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	add	x1, sp, 96	// tmp150,,
	mov	w4, 222	//,
	adrp	x0, .LC1	// tmp151,
	add	x3, x0, :lo12:.LC1	//, tmp151,
	adrp	x0, .LC10	// tmp152,
	add	x2, x0, :lo12:.LC10	//, tmp152,
	mov	w0, -215	//,
.LEHB25:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE25:
.L119:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	ldr	x0, [sp, 56]	// tmp153, coloredFrame
	ldr	w0, [x0, 8]	// _2, coloredFrame_55(D)->rows
	cmp	w0, 2	// _2,
	bgt	.L120		//,
	add	x0, sp, 168	// tmp154,,
	str	x0, [sp, 328]	// tmp154, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	add	x0, sp, 168	// tmp155,,
	add	x3, sp, 136	// tmp156,,
	mov	x2, x0	//, tmp155
	adrp	x0, .LC11	// tmp157,
	add	x1, x0, :lo12:.LC11	//, tmp157,
	mov	x0, x3	//, tmp156
.LEHB26:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE26:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	add	x1, sp, 136	// tmp158,,
	mov	w4, 223	//,
	adrp	x0, .LC1	// tmp159,
	add	x3, x0, :lo12:.LC1	//, tmp159,
	adrp	x0, .LC10	// tmp160,
	add	x2, x0, :lo12:.LC10	//, tmp160,
	mov	w0, -215	//,
.LEHB27:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE27:
.L120:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	ldr	x0, [sp, 56]	// tmp161, coloredFrame
	ldr	w0, [x0, 12]	// _3, coloredFrame_55(D)->cols
	cmp	w0, 2	// _3,
	bgt	.L121		//,
	add	x0, sp, 208	// tmp162,,
	str	x0, [sp, 320]	// tmp162, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	add	x0, sp, 208	// tmp163,,
	add	x3, sp, 176	// tmp164,,
	mov	x2, x0	//, tmp163
	adrp	x0, .LC12	// tmp165,
	add	x1, x0, :lo12:.LC12	//, tmp165,
	mov	x0, x3	//, tmp164
.LEHB28:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE28:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	add	x1, sp, 176	// tmp166,,
	mov	w4, 224	//,
	adrp	x0, .LC1	// tmp167,
	add	x3, x0, :lo12:.LC1	//, tmp167,
	adrp	x0, .LC10	// tmp168,
	add	x2, x0, :lo12:.LC10	//, tmp168,
	mov	w0, -215	//,
.LEHB29:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE29:
.L121:
// sobel_filter.cpp:226:     int newRows = coloredFrame.rows - 2;
	ldr	x0, [sp, 56]	// tmp169, coloredFrame
	ldr	w0, [x0, 8]	// _4, coloredFrame_55(D)->rows
// sobel_filter.cpp:226:     int newRows = coloredFrame.rows - 2;
	sub	w0, w0, #2	// newRows_73, _4,
	str	w0, [sp, 388]	// newRows_73, newRows
// sobel_filter.cpp:227:     int newCols = coloredFrame.cols - 2;
	ldr	x0, [sp, 56]	// tmp171, coloredFrame
	ldr	w0, [x0, 12]	// _5, coloredFrame_55(D)->cols
// sobel_filter.cpp:227:     int newCols = coloredFrame.cols - 2;
	sub	w0, w0, #2	// newCols_74, _5,
	str	w0, [sp, 384]	// newCols_74, newCols
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 48]	//, sobelFrame
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	cmp	w0, 0	// _6,
	bne	.L122		//,
	ldr	x0, [sp, 48]	// tmp173, sobelFrame
	ldr	w0, [x0, 8]	// _7, sobelFrame_75(D)->rows
	ldr	w1, [sp, 388]	// tmp174, newRows
	cmp	w1, w0	// tmp174, _7
	bne	.L122		//,
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	x0, [sp, 48]	// tmp175, sobelFrame
	ldr	w0, [x0, 12]	// _8, sobelFrame_75(D)->cols
	ldr	w1, [sp, 384]	// tmp176, newCols
	cmp	w1, w0	// tmp176, _8
	bne	.L122		//,
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, 1	// iftmp.23_44,
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	b	.L123		//
.L122:
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, 0	// iftmp.23_44,
.L123:
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp177, iftmp.23_44,
	cmp	w0, 0	// tmp177,
	bne	.L124		//,
	add	x0, sp, 248	// tmp178,,
	str	x0, [sp, 312]	// tmp178, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x0, sp, 248	// tmp179,,
	add	x3, sp, 216	// tmp180,,
	mov	x2, x0	//, tmp179
	adrp	x0, .LC4	// tmp181,
	add	x1, x0, :lo12:.LC4	//, tmp181,
	mov	x0, x3	//, tmp180
.LEHB30:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE30:
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x1, sp, 216	// tmp182,,
	mov	w4, 230	//,
	adrp	x0, .LC1	// tmp183,
	add	x3, x0, :lo12:.LC1	//, tmp183,
	adrp	x0, .LC10	// tmp184,
	add	x2, x0, :lo12:.LC10	//, tmp184,
	mov	w0, -215	//,
.LEHB31:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE31:
.L124:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	ldr	x0, [sp, 40]	//, grayRows
	bl	_ZNK2cv3Mat4typeEv		//
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	cmp	w0, 0	// _9,
	bne	.L125		//,
	ldr	x0, [sp, 40]	// tmp185, grayRows
	ldr	w0, [x0, 8]	// _10, grayRows_85(D)->rows
	cmp	w0, 3	// _10,
	bne	.L125		//,
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	ldr	x0, [sp, 40]	// tmp186, grayRows
	ldr	w1, [x0, 12]	// _11, grayRows_85(D)->cols
	ldr	x0, [sp, 56]	// tmp187, coloredFrame
	ldr	w0, [x0, 12]	// _12, coloredFrame_55(D)->cols
	cmp	w1, w0	// _11, _12
	bne	.L125		//,
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	mov	w0, 1	// iftmp.25_45,
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	b	.L126		//
.L125:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	mov	w0, 0	// iftmp.25_45,
.L126:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	and	w0, w0, 1	// tmp188, iftmp.25_45,
	cmp	w0, 0	// tmp188,
	bne	.L127		//,
	add	x0, sp, 288	// tmp189,,
	str	x0, [sp, 304]	// tmp189, this
// /usr/include/c++/14/bits/new_allocator.h:88:       __new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
// /usr/include/c++/14/bits/allocator.h:161:       allocator() _GLIBCXX_NOTHROW { }
	nop	
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	add	x0, sp, 288	// tmp190,,
	add	x3, sp, 256	// tmp191,,
	mov	x2, x0	//, tmp190
	adrp	x0, .LC13	// tmp192,
	add	x1, x0, :lo12:.LC13	//, tmp192,
	mov	x0, x3	//, tmp191
.LEHB32:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_		//
.LEHE32:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	add	x1, sp, 256	// tmp193,,
	mov	w4, 234	//,
	adrp	x0, .LC1	// tmp194,
	add	x3, x0, :lo12:.LC1	//, tmp194,
	adrp	x0, .LC10	// tmp195,
	add	x2, x0, :lo12:.LC10	//, tmp195,
	mov	w0, -215	//,
.LEHB33:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE33:
.L127:
// sobel_filter.cpp:238:     convertRowToGray(coloredFrame, grayRows, 0, 0);
	mov	w3, 0	//,
	mov	w2, 0	//,
	ldr	x1, [sp, 40]	//, grayRows
	ldr	x0, [sp, 56]	//, coloredFrame
.LEHB34:
	bl	_ZL16convertRowToGrayRKN2cv3MatERS0_ii		//
// sobel_filter.cpp:239:     convertRowToGray(coloredFrame, grayRows, 1, 1);
	mov	w3, 1	//,
	mov	w2, 1	//,
	ldr	x1, [sp, 40]	//, grayRows
	ldr	x0, [sp, 56]	//, coloredFrame
	bl	_ZL16convertRowToGrayRKN2cv3MatERS0_ii		//
// sobel_filter.cpp:240:     convertRowToGray(coloredFrame, grayRows, 2, 2);
	mov	w3, 2	//,
	mov	w2, 2	//,
	ldr	x1, [sp, 40]	//, grayRows
	ldr	x0, [sp, 56]	//, coloredFrame
	bl	_ZL16convertRowToGrayRKN2cv3MatERS0_ii		//
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	str	wzr, [sp, 412]	//, y
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	b	.L128		//
.L136:
// sobel_filter.cpp:245:         int topSlot = y % 3;
	ldr	w1, [sp, 412]	// tmp197, y
	mov	w0, 21846	// tmp199,
	movk	w0, 0x5555, lsl 16	// tmp199,,
	smull	x0, w1, w0	// tmp198, tmp197, tmp199
	lsr	x2, x0, 32	// tmp200, tmp198,
	asr	w0, w1, 31	// tmp201, tmp197,
	sub	w2, w2, w0	// tmp196, tmp200, tmp201
	mov	w0, w2	// tmp202, tmp196
	lsl	w0, w0, 1	// tmp202, tmp202,
	add	w0, w0, w2	// tmp202, tmp202, tmp196
	sub	w0, w1, w0	// topSlot_99, tmp197, tmp202
	str	w0, [sp, 380]	// topSlot_99, topSlot
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	ldr	w0, [sp, 412]	// tmp204, y
	add	w1, w0, 1	// _13, tmp204,
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	mov	w0, 21846	// tmp206,
	movk	w0, 0x5555, lsl 16	// tmp206,,
	smull	x0, w1, w0	// tmp205, _13, tmp206
	lsr	x2, x0, 32	// tmp207, tmp205,
	asr	w0, w1, 31	// tmp208, _13,
	sub	w2, w2, w0	// tmp209, tmp207, tmp208
	mov	w0, w2	// tmp210, tmp209
	lsl	w0, w0, 1	// tmp210, tmp210,
	add	w0, w0, w2	// tmp210, tmp210, tmp209
	sub	w0, w1, w0	// middleSlot_100, _13, tmp210
	str	w0, [sp, 376]	// middleSlot_100, middleSlot
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	ldr	w0, [sp, 412]	// tmp212, y
	add	w1, w0, 2	// _14, tmp212,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	mov	w0, 21846	// tmp214,
	movk	w0, 0x5555, lsl 16	// tmp214,,
	smull	x0, w1, w0	// tmp213, _14, tmp214
	lsr	x2, x0, 32	// tmp215, tmp213,
	asr	w0, w1, 31	// tmp216, _14,
	sub	w2, w2, w0	// tmp217, tmp215, tmp216
	mov	w0, w2	// tmp218, tmp217
	lsl	w0, w0, 1	// tmp218, tmp218,
	add	w0, w0, w2	// tmp218, tmp218, tmp217
	sub	w0, w1, w0	// bottomSlot_101, _14, tmp218
	str	w0, [sp, 372]	// bottomSlot_101, bottomSlot
// sobel_filter.cpp:251:             grayRows.ptr<uchar>(topSlot),
	ldr	w1, [sp, 380]	//, topSlot
	ldr	x0, [sp, 40]	//, grayRows
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
// sobel_filter.cpp:254:         };
	str	x0, [sp, 72]	// _15, grayRowPtrs[0]
// sobel_filter.cpp:252:             grayRows.ptr<uchar>(middleSlot),
	ldr	w1, [sp, 376]	//, middleSlot
	ldr	x0, [sp, 40]	//, grayRows
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
// sobel_filter.cpp:254:         };
	str	x0, [sp, 80]	// _16, grayRowPtrs[1]
// sobel_filter.cpp:253:             grayRows.ptr<uchar>(bottomSlot)
	ldr	w1, [sp, 372]	//, bottomSlot
	ldr	x0, [sp, 40]	//, grayRows
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
// sobel_filter.cpp:254:         };
	str	x0, [sp, 88]	// _17, grayRowPtrs[2]
// sobel_filter.cpp:256:         uchar* outputPtr = sobelFrame.ptr<uchar>(y);
	ldr	w1, [sp, 412]	//, y
	ldr	x0, [sp, 48]	//, sobelFrame
	bl	_ZN2cv3Mat3ptrIhEEPT_i		//
	str	x0, [sp, 360]	//, outputPtr
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	str	wzr, [sp, 408]	//, x
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	b	.L129		//
.L134:
// sobel_filter.cpp:260:             int sumX = 0;
	str	wzr, [sp, 404]	//, sumX
// sobel_filter.cpp:261:             int sumY = 0;
	str	wzr, [sp, 400]	//, sumY
// sobel_filter.cpp:263:             for (int dy = 0; dy < 3; dy++)
	str	wzr, [sp, 396]	//, dy
// sobel_filter.cpp:263:             for (int dy = 0; dy < 3; dy++)
	b	.L130		//
.L133:
// sobel_filter.cpp:265:                 for (int dx = 0; dx < 3; dx++)
	str	wzr, [sp, 392]	//, dx
// sobel_filter.cpp:265:                 for (int dx = 0; dx < 3; dx++)
	b	.L131		//
.L132:
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldrsw	x0, [sp, 396]	// tmp220, dy
	lsl	x0, x0, 3	// tmp221, tmp220,
	add	x1, sp, 72	// tmp222,,
	ldr	x1, [x1, x0]	// _18, grayRowPtrs[dy_42]
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	w2, [sp, 408]	// tmp223, x
	ldr	w0, [sp, 392]	// tmp224, dx
	add	w0, w2, w0	// _19, tmp223, tmp224
	sxtw	x0, w0	// _20, _19
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	x0, x1, x0	// _21, _18, _20
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldrb	w0, [x0]	// tmp225, *_21
	strb	w0, [sp, 351]	// tmp225, pixel
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [sp, 351]	// _22, pixel
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	adrp	x0, _ZL8sobel_Gx	// tmp227,
	add	x3, x0, :lo12:_ZL8sobel_Gx	// tmp226, tmp227,
	ldrsw	x4, [sp, 392]	// tmp228, dx
	ldrsw	x1, [sp, 396]	// tmp229, dy
	mov	x0, x1	// tmp230, tmp229
	lsl	x0, x0, 1	// tmp230, tmp230,
	add	x0, x0, x1	// tmp230, tmp230, tmp229
	add	x0, x0, x4	// tmp231, tmp230, tmp228
	ldr	w0, [x3, x0, lsl 2]	// _23, sobel_Gx[dy_42][dx_43]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	mul	w0, w2, w0	// _24, _22, _23
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldr	w1, [sp, 404]	// tmp233, sumX
	add	w0, w1, w0	// sumX_132, tmp233, _24
	str	w0, [sp, 404]	// sumX_132, sumX
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	ldrb	w2, [sp, 351]	// _25, pixel
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	adrp	x0, _ZL8sobel_Gy	// tmp235,
	add	x3, x0, :lo12:_ZL8sobel_Gy	// tmp234, tmp235,
	ldrsw	x4, [sp, 392]	// tmp236, dx
	ldrsw	x1, [sp, 396]	// tmp237, dy
	mov	x0, x1	// tmp238, tmp237
	lsl	x0, x0, 1	// tmp238, tmp238,
	add	x0, x0, x1	// tmp238, tmp238, tmp237
	add	x0, x0, x4	// tmp239, tmp238, tmp236
	ldr	w0, [x3, x0, lsl 2]	// _26, sobel_Gy[dy_42][dx_43]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	mul	w0, w2, w0	// _27, _25, _26
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	ldr	w1, [sp, 400]	// tmp241, sumY
	add	w0, w1, w0	// sumY_133, tmp241, _27
	str	w0, [sp, 400]	// sumY_133, sumY
// sobel_filter.cpp:265:                 for (int dx = 0; dx < 3; dx++)
	ldr	w0, [sp, 392]	// tmp243, dx
	add	w0, w0, 1	// dx_134, tmp243,
	str	w0, [sp, 392]	// dx_134, dx
.L131:
// sobel_filter.cpp:265:                 for (int dx = 0; dx < 3; dx++)
	ldr	w0, [sp, 392]	// tmp244, dx
	cmp	w0, 2	// tmp244,
	ble	.L132		//,
// sobel_filter.cpp:263:             for (int dy = 0; dy < 3; dy++)
	ldr	w0, [sp, 396]	// tmp246, dy
	add	w0, w0, 1	// dy_130, tmp246,
	str	w0, [sp, 396]	// dy_130, dy
.L130:
// sobel_filter.cpp:263:             for (int dy = 0; dy < 3; dy++)
	ldr	w0, [sp, 396]	// tmp247, dy
	cmp	w0, 2	// tmp247,
	ble	.L133		//,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	ldr	w0, [sp, 404]	// tmp248, sumX
	cmp	w0, 0	// tmp248,
	csneg	w1, w0, w0, ge	// _28, tmp248, tmp248,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	ldr	w0, [sp, 400]	// tmp249, sumY
	cmp	w0, 0	// tmp249,
	csneg	w0, w0, w0, ge	// _29, tmp249, tmp249,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w1, w0	// _30, _28, _29
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	str	w0, [sp, 68]	// _30, gradient_magnitude
// sobel_filter.cpp:276:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	str	wzr, [sp, 296]	//, D.340744
// sobel_filter.cpp:276:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	mov	w0, 255	// tmp250,
	str	w0, [sp, 300]	// tmp250, D.340745
// sobel_filter.cpp:276:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	add	x2, sp, 300	// tmp251,,
	add	x1, sp, 296	// tmp252,,
	add	x0, sp, 68	// tmp253,,
	bl	_ZSt5clampIiERKT_S2_S2_S2_		//
// sobel_filter.cpp:276:             int clamped = std::clamp(gradient_magnitude, 0, 255);
	ldr	w0, [x0]	// tmp254, *_31
	str	w0, [sp, 352]	// tmp254, clamped
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	ldrsw	x0, [sp, 408]	// _32, x
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	ldr	x1, [sp, 360]	// tmp255, outputPtr
	add	x0, x1, x0	// _33, tmp255, _32
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	ldr	w1, [sp, 352]	// tmp256, clamped
	and	w1, w1, 255	// _34, tmp256
	strb	w1, [x0]	// tmp257, *_33
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	ldr	w0, [sp, 408]	// tmp259, x
	add	w0, w0, 1	// x_128, tmp259,
	str	w0, [sp, 408]	// x_128, x
.L129:
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	ldr	w1, [sp, 408]	// tmp260, x
	ldr	w0, [sp, 384]	// tmp261, newCols
	cmp	w1, w0	// tmp260, tmp261
	blt	.L134		//,
// sobel_filter.cpp:283:         int nextColorRow = y + 3;
	ldr	w0, [sp, 412]	// tmp263, y
	add	w0, w0, 3	// nextColorRow_111, tmp263,
	str	w0, [sp, 356]	// nextColorRow_111, nextColorRow
// sobel_filter.cpp:285:         if (nextColorRow < coloredFrame.rows)
	ldr	x0, [sp, 56]	// tmp264, coloredFrame
	ldr	w0, [x0, 8]	// _35, coloredFrame_55(D)->rows
// sobel_filter.cpp:285:         if (nextColorRow < coloredFrame.rows)
	ldr	w1, [sp, 356]	// tmp265, nextColorRow
	cmp	w1, w0	// tmp265, _35
	bge	.L135		//,
// sobel_filter.cpp:287:             convertRowToGray(coloredFrame, grayRows, nextColorRow, topSlot);
	ldr	w3, [sp, 380]	//, topSlot
	ldr	w2, [sp, 356]	//, nextColorRow
	ldr	x1, [sp, 40]	//, grayRows
	ldr	x0, [sp, 56]	//, coloredFrame
	bl	_ZL16convertRowToGrayRKN2cv3MatERS0_ii		//
.L135:
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	ldr	w0, [sp, 412]	// tmp267, y
	add	w0, w0, 1	// y_115, tmp267,
	str	w0, [sp, 412]	// y_115, y
.L128:
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	ldr	w1, [sp, 412]	// tmp268, y
	ldr	w0, [sp, 388]	// tmp269, newRows
	cmp	w1, w0	// tmp268, tmp269
	blt	.L136		//,
// sobel_filter.cpp:292: }
	b	.L157		//
.L148:
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	mov	x19, x0	// tmp272,
	add	x0, sp, 96	// tmp270,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L138		//
.L147:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp271,
.L138:
	add	x0, sp, 128	// tmp275,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394027, tmp271
	bl	_Unwind_Resume		//
.L150:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	mov	x19, x0	// tmp278,
	add	x0, sp, 136	// tmp276,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L140		//
.L149:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp277,
.L140:
	add	x0, sp, 168	// tmp281,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394028, tmp277
	bl	_Unwind_Resume		//
.L152:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	mov	x19, x0	// tmp284,
	add	x0, sp, 176	// tmp282,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L142		//
.L151:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp283,
.L142:
	add	x0, sp, 208	// tmp287,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394029, tmp283
	bl	_Unwind_Resume		//
.L154:
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	x19, x0	// tmp290,
	add	x0, sp, 216	// tmp288,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L144		//
.L153:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp289,
.L144:
	add	x0, sp, 248	// tmp293,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394030, tmp289
	bl	_Unwind_Resume		//
.L156:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	mov	x19, x0	// tmp296,
	add	x0, sp, 256	// tmp294,,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev		//
	b	.L146		//
.L155:
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	mov	x19, x0	// tmp295,
.L146:
	add	x0, sp, 288	// tmp299,,
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
	mov	x0, x19	// D.394031, tmp295
	bl	_Unwind_Resume		//
.LEHE34:
.L157:
// sobel_filter.cpp:292: }
	ldr	x19, [sp, 16]	//,
	ldp	x29, x30, [sp], 416	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13721:
	.section	.gcc_except_table
.LLSDA13721:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13721-.LLSDACSB13721
.LLSDACSB13721:
	.uleb128 .LEHB24-.LFB13721
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L147-.LFB13721
	.uleb128 0
	.uleb128 .LEHB25-.LFB13721
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L148-.LFB13721
	.uleb128 0
	.uleb128 .LEHB26-.LFB13721
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L149-.LFB13721
	.uleb128 0
	.uleb128 .LEHB27-.LFB13721
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L150-.LFB13721
	.uleb128 0
	.uleb128 .LEHB28-.LFB13721
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L151-.LFB13721
	.uleb128 0
	.uleb128 .LEHB29-.LFB13721
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L152-.LFB13721
	.uleb128 0
	.uleb128 .LEHB30-.LFB13721
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L153-.LFB13721
	.uleb128 0
	.uleb128 .LEHB31-.LFB13721
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L154-.LFB13721
	.uleb128 0
	.uleb128 .LEHB32-.LFB13721
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L155-.LFB13721
	.uleb128 0
	.uleb128 .LEHB33-.LFB13721
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L156-.LFB13721
	.uleb128 0
	.uleb128 .LEHB34-.LFB13721
	.uleb128 .LEHE34-.LEHB34
	.uleb128 0
	.uleb128 0
.LLSDACSE13721:
	.text
	.size	_Z18streamColorToSobelRKN2cv3MatERS0_S3_, .-_Z18streamColorToSobelRKN2cv3MatERS0_S3_
	.section	.text._ZN9__gnu_cxx11char_traitsIcE6lengthEPKc,"axG",@progbits,_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc,comdat
	.align	2
	.weak	_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc
	.type	_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc, %function
_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc:
.LFB13722:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!	//,,,
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp	//,
	str	x0, [sp, 24]	// __p, __p
// /usr/include/c++/14/bits/char_traits.h:202:       std::size_t __i = 0;
	str	xzr, [sp, 40]	//, __i
// /usr/include/c++/14/bits/char_traits.h:203:       while (!eq(__p[__i], char_type()))
	b	.L159		//
.L160:
// /usr/include/c++/14/bits/char_traits.h:204:         ++__i;
	ldr	x0, [sp, 40]	// tmp106, __i
	add	x0, x0, 1	// __i_13, tmp106,
	str	x0, [sp, 40]	// __i_13, __i
.L159:
// /usr/include/c++/14/bits/char_traits.h:203:       while (!eq(__p[__i], char_type()))
	ldr	x1, [sp, 24]	// tmp107, __p
	ldr	x0, [sp, 40]	// tmp108, __i
	add	x0, x1, x0	// _1, tmp107, tmp108
// /usr/include/c++/14/bits/char_traits.h:203:       while (!eq(__p[__i], char_type()))
	strb	wzr, [sp, 39]	//, D.340776
	add	x1, sp, 39	// tmp109,,
	bl	_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_		//
	and	w0, w0, 255	// _2, tmp110
// /usr/include/c++/14/bits/char_traits.h:203:       while (!eq(__p[__i], char_type()))
	eor	w0, w0, 1	// tmp111, _2,
	and	w0, w0, 255	// retval.4_10, tmp111
	and	w0, w0, 1	// tmp112, retval.4_10,
	cmp	w0, 0	// tmp112,
	bne	.L160		//,
// /usr/include/c++/14/bits/char_traits.h:205:       return __i;
	ldr	x0, [sp, 40]	// _12, __i
// /usr/include/c++/14/bits/char_traits.h:206:     }
	ldp	x29, x30, [sp], 48	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13722:
	.size	_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc, .-_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD5Ev,comdat
	.align	2
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev:
.LFB13820:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!	//,,,
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp	//,
	str	x0, [sp, 24]	// this, this
	ldr	x0, [sp, 24]	// tmp100, this
	str	x0, [sp, 40]	// tmp100, this
// /usr/include/c++/14/bits/allocator.h:182:       ~allocator() _GLIBCXX_NOTHROW { }
	ldr	x0, [sp, 40]	//, this
	bl	_ZNSt15__new_allocatorIcED2Ev		//
	nop	
// /usr/include/c++/14/bits/basic_string.h:186:       struct _Alloc_hider : allocator_type // TODO check __is_final
	nop	
	ldp	x29, x30, [sp], 48	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE13820:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD1Ev
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD1Ev,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev
	.section	.text._ZN2cv5Size_IiEC2Eii,"axG",@progbits,_ZN2cv5Size_IiEC5Eii,comdat
	.align	2
	.weak	_ZN2cv5Size_IiEC2Eii
	.type	_ZN2cv5Size_IiEC2Eii, %function
_ZN2cv5Size_IiEC2Eii:
.LFB14106:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// _width, _width
	str	w2, [sp]	// _height, _height
// /usr/include/opencv4/opencv2/core/types.hpp:1690:     : width(_width), height(_height) {}
	ldr	x0, [sp, 8]	// tmp100, this
	ldr	w1, [sp, 4]	// tmp101, _width
	str	w1, [x0]	// tmp101, this_2(D)->width
// /usr/include/opencv4/opencv2/core/types.hpp:1690:     : width(_width), height(_height) {}
	ldr	x0, [sp, 8]	// tmp102, this
	ldr	w1, [sp]	// tmp103, _height
	str	w1, [x0, 4]	// tmp103, this_2(D)->height
// /usr/include/opencv4/opencv2/core/types.hpp:1690:     : width(_width), height(_height) {}
	nop	
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14106:
	.size	_ZN2cv5Size_IiEC2Eii, .-_ZN2cv5Size_IiEC2Eii
	.weak	_ZN2cv5Size_IiEC1Eii
	.set	_ZN2cv5Size_IiEC1Eii,_ZN2cv5Size_IiEC2Eii
	.section	.rodata
	.align	3
.LC14:
	.string	"basic_string: construction from null is not valid"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5IS3_EEPKcRKS3_,comdat
	.align	2
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_:
.LFB14110:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14110
	stp	x29, x30, [sp, -80]!	//,,,
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp	//,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 19, -64
	.cfi_offset 20, -56
	str	x0, [sp, 56]	// this, this
	str	x1, [sp, 48]	// __s, __s
	str	x2, [sp, 40]	// __a, __a
// /usr/include/c++/14/bits/basic_string.h:647:       : _M_dataplus(_M_local_data(), __a)
	ldr	x19, [sp, 56]	// _1, this
	ldr	x0, [sp, 56]	//, this
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv		//
// /usr/include/c++/14/bits/basic_string.h:647:       : _M_dataplus(_M_local_data(), __a)
	ldr	x2, [sp, 40]	//, __a
	mov	x1, x0	//, _2
	mov	x0, x19	//, _1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC1EPcRKS3_		//
// /usr/include/c++/14/bits/basic_string.h:650: 	if (__s == 0)
	ldr	x0, [sp, 48]	// tmp106, __s
	cmp	x0, 0	// tmp106,
	bne	.L165		//,
// /usr/include/c++/14/bits/basic_string.h:651: 	  std::__throw_logic_error(__N("basic_string: "
	adrp	x0, .LC14	// tmp107,
	add	x0, x0, :lo12:.LC14	//, tmp107,
.LEHB35:
	bl	_ZSt19__throw_logic_errorPKc		//
.L165:
// /usr/include/c++/14/bits/basic_string.h:653: 	const _CharT* __end = __s + traits_type::length(__s);
	ldr	x0, [sp, 48]	//, __s
	bl	_ZNSt11char_traitsIcE6lengthEPKc		//
	mov	x1, x0	// _3,
// /usr/include/c++/14/bits/basic_string.h:653: 	const _CharT* __end = __s + traits_type::length(__s);
	ldr	x0, [sp, 48]	// tmp109, __s
	add	x0, x0, x1	// __end_15, tmp109, _3
	str	x0, [sp, 72]	// __end_15, __end
// /usr/include/c++/14/bits/basic_string.h:654: 	_M_construct(__s, __end, forward_iterator_tag());
	mov	w3, w20	//, D.393624
	ldr	x2, [sp, 72]	//, __end
	ldr	x1, [sp, 48]	//, __s
	ldr	x0, [sp, 56]	//, this
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag		//
.LEHE35:
// /usr/include/c++/14/bits/basic_string.h:655:       }
	b	.L168		//
.L167:
	mov	x19, x0	// tmp110,
	ldr	x0, [sp, 56]	// _4, this
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD1Ev		//
	mov	x0, x19	// D.394036, tmp110
.LEHB36:
	bl	_Unwind_Resume		//
.LEHE36:
.L168:
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x29, x30, [sp], 80	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14110:
	.section	.gcc_except_table
.LLSDA14110:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14110-.LLSDACSB14110
.LLSDACSB14110:
	.uleb128 .LEHB35-.LFB14110
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L167-.LFB14110
	.uleb128 0
	.uleb128 .LEHB36-.LFB14110
	.uleb128 .LEHE36-.LEHB36
	.uleb128 0
	.uleb128 0
.LLSDACSE14110:
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5IS3_EEPKcRKS3_,comdat
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.text
	.align	2
	.type	_ZN2cveqIiEEbRKNS_5Size_IT_EES5_, %function
_ZN2cveqIiEEbRKNS_5Size_IT_EES5_:
.LFB14736:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// a, a
	str	x1, [sp]	// b, b
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldr	x0, [sp, 8]	// tmp106, a
	ldr	w1, [x0]	// _1, a_7(D)->width
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldr	x0, [sp]	// tmp107, b
	ldr	w0, [x0]	// _2, b_8(D)->width
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	cmp	w1, w0	// _1, _2
	bne	.L170		//,
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldr	x0, [sp, 8]	// tmp108, a
	ldr	w1, [x0, 4]	// _3, a_7(D)->height
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldr	x0, [sp]	// tmp109, b
	ldr	w0, [x0, 4]	// _4, b_8(D)->height
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	cmp	w1, w0	// _3, _4
	bne	.L170		//,
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	mov	w0, 1	// iftmp.17_5,
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	b	.L171		//
.L170:
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	mov	w0, 0	// iftmp.17_5,
.L171:
// /usr/include/opencv4/opencv2/core/types.hpp:1792: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14736:
	.size	_ZN2cveqIiEEbRKNS_5Size_IT_EES5_, .-_ZN2cveqIiEEbRKNS_5Size_IT_EES5_
	.section	.text._ZNK2cv3Mat2atIhEERKT_ii,"axG",@progbits,_ZNK2cv3Mat2atIhEERKT_ii,comdat
	.align	2
	.weak	_ZNK2cv3Mat2atIhEERKT_ii
	.type	_ZNK2cv3Mat2atIhEERKT_ii, %function
_ZNK2cv3Mat2atIhEERKT_ii:
.LFB14908:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// i0, i0
	str	w2, [sp]	// i1, i1
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [sp, 8]	// tmp109, this
	ldr	x1, [x0, 16]	// _1, this_9(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [sp, 8]	// tmp110, this
	ldr	x0, [x0, 72]	// _2, this_9(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldrsw	x0, [sp, 4]	// _4, i0
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	mul	x2, x2, x0	// _5, _3, _4
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldrsw	x0, [sp]	// _6, i1
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x0, x2, x0	// _7, _5, _6
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x0, x1, x0	// _12, _1, _7
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:913: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14908:
	.size	_ZNK2cv3Mat2atIhEERKT_ii, .-_ZNK2cv3Mat2atIhEERKT_ii
	.section	.text._ZN2cv3Mat2atIhEERT_ii,"axG",@progbits,_ZN2cv3Mat2atIhEERT_ii,comdat
	.align	2
	.weak	_ZN2cv3Mat2atIhEERT_ii
	.type	_ZN2cv3Mat2atIhEERT_ii, %function
_ZN2cv3Mat2atIhEERT_ii:
.LFB14909:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// i0, i0
	str	w2, [sp]	// i1, i1
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [sp, 8]	// tmp109, this
	ldr	x1, [x0, 16]	// _1, this_9(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [sp, 8]	// tmp110, this
	ldr	x0, [x0, 72]	// _2, this_9(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldrsw	x0, [sp, 4]	// _4, i0
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	mul	x2, x2, x0	// _5, _3, _4
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldrsw	x0, [sp]	// _6, i1
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	add	x0, x2, x0	// _7, _5, _6
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	add	x0, x1, x0	// _12, _1, _7
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:902: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14909:
	.size	_ZN2cv3Mat2atIhEERT_ii, .-_ZN2cv3Mat2atIhEERT_ii
	.section	.text._ZN2cv3Mat3ptrIhEEPT_i,"axG",@progbits,_ZN2cv3Mat3ptrIhEEPT_i,comdat
	.align	2
	.weak	_ZN2cv3Mat3ptrIhEEPT_i
	.type	_ZN2cv3Mat3ptrIhEEPT_i, %function
_ZN2cv3Mat3ptrIhEEPT_i:
.LFB14910:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// y, y
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [sp, 8]	// tmp107, this
	ldr	x1, [x0, 16]	// _1, this_7(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [sp, 8]	// tmp108, this
	ldr	x0, [x0, 72]	// _2, this_7(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldrsw	x0, [sp, 4]	// _4, y
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x0, x2, x0	// _5, _3, _4
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	add	x0, x1, x0	// _9, _1, _5
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:717: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14910:
	.size	_ZN2cv3Mat3ptrIhEEPT_i, .-_ZN2cv3Mat3ptrIhEEPT_i
	.section	.text._ZNK2cv3Mat3ptrIhEEPKT_i,"axG",@progbits,_ZNK2cv3Mat3ptrIhEEPKT_i,comdat
	.align	2
	.weak	_ZNK2cv3Mat3ptrIhEEPKT_i
	.type	_ZNK2cv3Mat3ptrIhEEPKT_i, %function
_ZNK2cv3Mat3ptrIhEEPKT_i:
.LFB14911:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// y, y
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [sp, 8]	// tmp107, this
	ldr	x1, [x0, 16]	// _1, this_7(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [sp, 8]	// tmp108, this
	ldr	x0, [x0, 72]	// _2, this_7(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x2, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldrsw	x0, [sp, 4]	// _4, y
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x0, x2, x0	// _5, _3, _4
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x0, x1, x0	// _9, _1, _5
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:724: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14911:
	.size	_ZNK2cv3Mat3ptrIhEEPKT_i, .-_ZNK2cv3Mat3ptrIhEEPKT_i
	.section	.text._ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii,"axG",@progbits,_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii,comdat
	.align	2
	.weak	_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii
	.type	_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii, %function
_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii:
.LFB14912:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// i0, i0
	str	w2, [sp]	// i1, i1
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [sp, 8]	// tmp110, this
	ldr	x2, [x0, 16]	// _1, this_10(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [sp, 8]	// tmp111, this
	ldr	x0, [x0, 72]	// _2, this_10(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x1, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldrsw	x0, [sp, 4]	// _4, i0
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	mul	x3, x1, x0	// _5, _3, _4
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldrsw	x1, [sp]	// _6, i1
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	mov	x0, x1	// tmp112, _6
	lsl	x0, x0, 1	// tmp112, tmp112,
	add	x0, x0, x1	// _7, tmp112, _6
	add	x0, x3, x0	// _8, _5, _7
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x0, x2, x0	// _13, _1, _8
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:913: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14912:
	.size	_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii, .-_ZNK2cv3Mat2atINS_3VecIhLi3EEEEERKT_ii
	.section	.text._ZN2cv3VecIhLi3EEC2ERKS1_,"axG",@progbits,_ZN2cv3VecIhLi3EEC5ERKS1_,comdat
	.align	2
	.weak	_ZN2cv3VecIhLi3EEC2ERKS1_
	.type	_ZN2cv3VecIhLi3EEC2ERKS1_, %function
_ZN2cv3VecIhLi3EEC2ERKS1_:
.LFB14914:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!	//,,,
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp	//,
	str	x0, [sp, 24]	// this, this
	str	x1, [sp, 16]	// m, m
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:826:     : Matx<_Tp, cn, 1>(m.val) {}
	ldr	x0, [sp, 24]	// _1, this
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:826:     : Matx<_Tp, cn, 1>(m.val) {}
	ldr	x1, [sp, 16]	// _2, m
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:826:     : Matx<_Tp, cn, 1>(m.val) {}
	bl	_ZN2cv4MatxIhLi3ELi1EEC2EPKh		//
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:826:     : Matx<_Tp, cn, 1>(m.val) {}
	nop	
	ldp	x29, x30, [sp], 32	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14914:
	.size	_ZN2cv3VecIhLi3EEC2ERKS1_, .-_ZN2cv3VecIhLi3EEC2ERKS1_
	.weak	_ZN2cv3VecIhLi3EEC1ERKS1_
	.set	_ZN2cv3VecIhLi3EEC1ERKS1_,_ZN2cv3VecIhLi3EEC2ERKS1_
	.section	.text._ZN2cv3VecIhLi3EEixEi,"axG",@progbits,_ZN2cv3VecIhLi3EEixEi,comdat
	.align	2
	.weak	_ZN2cv3VecIhLi3EEixEi
	.type	_ZN2cv3VecIhLi3EEixEi, %function
_ZN2cv3VecIhLi3EEixEi:
.LFB14916:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// i, i
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:934:     return this->val[i];
	ldrsw	x0, [sp, 4]	// tmp102, i
	ldr	x1, [sp, 8]	// tmp103, this
	add	x0, x1, x0	// _3, tmp103, tmp102
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:935: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14916:
	.size	_ZN2cv3VecIhLi3EEixEi, .-_ZN2cv3VecIhLi3EEixEi
	.section	.text._ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i,"axG",@progbits,_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i,comdat
	.align	2
	.weak	_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i
	.type	_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i, %function
_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i:
.LFB14917:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	w1, [sp, 4]	// y, y
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [sp, 8]	// tmp107, this
	ldr	x1, [x0, 16]	// _1, this_7(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [sp, 8]	// tmp108, this
	ldr	x0, [x0, 72]	// _2, this_7(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x2, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldrsw	x0, [sp, 4]	// _4, y
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x0, x2, x0	// _5, _3, _4
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x0, x1, x0	// _9, _1, _5
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:724: }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14917:
	.size	_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i, .-_ZNK2cv3Mat3ptrINS_3VecIhLi3EEEEEPKT_i
	.section	.text._ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_,"axG",@progbits,_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_,comdat
	.align	2
	.weak	_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_
	.type	_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_, %function
_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_:
.LFB14918:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// __c1, __c1
	str	x1, [sp]	// __c2, __c2
// /usr/include/c++/14/bits/char_traits.h:137:       { return __c1 == __c2; }
	ldr	x0, [sp, 8]	// tmp104, __c1
	ldrb	w1, [x0]	// _1, *__c1_4(D)
	ldr	x0, [sp]	// tmp105, __c2
	ldrb	w0, [x0]	// _2, *__c2_5(D)
// /usr/include/c++/14/bits/char_traits.h:137:       { return __c1 == __c2; }
	cmp	w1, w0	// _1, _2
	cset	w0, eq	// tmp107,
	and	w0, w0, 255	// _6, _6
// /usr/include/c++/14/bits/char_traits.h:137:       { return __c1 == __c2; }
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14918:
	.size	_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_, .-_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_
	.section	.text._ZNSt15__new_allocatorIcED2Ev,"axG",@progbits,_ZNSt15__new_allocatorIcED5Ev,comdat
	.align	2
	.weak	_ZNSt15__new_allocatorIcED2Ev
	.type	_ZNSt15__new_allocatorIcED2Ev, %function
_ZNSt15__new_allocatorIcED2Ev:
.LFB14972:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
// /usr/include/c++/14/bits/new_allocator.h:104:       ~__new_allocator() _GLIBCXX_USE_NOEXCEPT { }
	nop	
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14972:
	.size	_ZNSt15__new_allocatorIcED2Ev, .-_ZNSt15__new_allocatorIcED2Ev
	.weak	_ZNSt15__new_allocatorIcED1Ev
	.set	_ZNSt15__new_allocatorIcED1Ev,_ZNSt15__new_allocatorIcED2Ev
	.section	.text._ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_,"axG",@progbits,_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC5EPS4_,comdat
	.align	2
	.weak	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_
	.type	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_, %function
_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_:
.LFB14979:
	.cfi_startproc
	sub	sp, sp, #16	//,,
	.cfi_def_cfa_offset 16
	str	x0, [sp, 8]	// this, this
	str	x1, [sp]	// __s, __s
// /usr/include/c++/14/bits/basic_string.tcc:239: 	  explicit _Guard(basic_string* __s) : _M_guarded(__s) { }
	ldr	x0, [sp, 8]	// tmp100, this
	ldr	x1, [sp]	// tmp101, __s
	str	x1, [x0]	// tmp101, this_2(D)->_M_guarded
// /usr/include/c++/14/bits/basic_string.tcc:239: 	  explicit _Guard(basic_string* __s) : _M_guarded(__s) { }
	nop	
	add	sp, sp, 16	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14979:
	.size	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_, .-_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_
	.weak	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC1EPS4_
	.set	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC1EPS4_,_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC2EPS4_
	.section	.text._ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev,"axG",@progbits,_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD5Ev,comdat
	.align	2
	.weak	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev
	.type	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev, %function
_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev:
.LFB14982:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14982
	stp	x29, x30, [sp, -32]!	//,,,
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp	//,
	str	x0, [sp, 24]	// this, this
// /usr/include/c++/14/bits/basic_string.tcc:242: 	  ~_Guard() { if (_M_guarded) _M_guarded->_M_dispose(); }
	ldr	x0, [sp, 24]	// tmp102, this
	ldr	x0, [x0]	// _1, this_5(D)->_M_guarded
// /usr/include/c++/14/bits/basic_string.tcc:242: 	  ~_Guard() { if (_M_guarded) _M_guarded->_M_dispose(); }
	cmp	x0, 0	// _1,
	beq	.L194		//,
// /usr/include/c++/14/bits/basic_string.tcc:242: 	  ~_Guard() { if (_M_guarded) _M_guarded->_M_dispose(); }
	ldr	x0, [sp, 24]	// tmp103, this
	ldr	x0, [x0]	// _2, this_5(D)->_M_guarded
// /usr/include/c++/14/bits/basic_string.tcc:242: 	  ~_Guard() { if (_M_guarded) _M_guarded->_M_dispose(); }
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
.L194:
// /usr/include/c++/14/bits/basic_string.tcc:242: 	  ~_Guard() { if (_M_guarded) _M_guarded->_M_dispose(); }
	nop	
	ldp	x29, x30, [sp], 32	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14982:
	.section	.gcc_except_table
.LLSDA14982:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14982-.LLSDACSB14982
.LLSDACSB14982:
.LLSDACSE14982:
	.section	.text._ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev,"axG",@progbits,_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD5Ev,comdat
	.size	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev, .-_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev
	.weak	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD1Ev
	.set	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD1Ev,_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD2Ev
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag,comdat
	.align	2
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag:
.LFB14977:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14977
	stp	x29, x30, [sp, -128]!	//,,,
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp	//,
	str	x19, [sp, 16]	//,
	.cfi_offset 19, -112
	str	x0, [sp, 56]	// this, this
	str	x1, [sp, 48]	// __beg, __beg
	str	x2, [sp, 40]	// __end, __end
	strb	w3, [sp, 32]	// D.352977, D.352977
	ldr	x0, [sp, 48]	// tmp112, __beg
	str	x0, [sp, 72]	// tmp112, __first
	ldr	x0, [sp, 40]	// tmp113, __end
	str	x0, [sp, 120]	// tmp113, __last
// /usr/include/c++/14/bits/stl_iterator_base_funcs.h:151:       return std::__distance(__first, __last,
	ldr	x0, [sp, 72]	// __first.8_32, __first
// /usr/include/c++/14/bits/stl_iterator_base_types.h:240:     { return typename iterator_traits<_Iter>::iterator_category(); }
	nop	
	str	x0, [sp, 112]	// __first.8_32, __first
	ldr	x0, [sp, 120]	// tmp114, __last
	str	x0, [sp, 104]	// tmp114, __last
// /usr/include/c++/14/bits/stl_iterator_base_funcs.h:106:       return __last - __first;
	ldr	x1, [sp, 104]	// tmp115, __last
	ldr	x0, [sp, 112]	// tmp116, __first
	sub	x0, x1, x0	// D.393953, tmp115, tmp116
// /usr/include/c++/14/bits/stl_iterator_base_funcs.h:152: 			     std::__iterator_category(__first));
	nop	
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	str	x0, [sp, 88]	// _2, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	ldr	x0, [sp, 88]	// __dnew.5_3, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	x0, 15	// __dnew.5_3,
	bls	.L199		//,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x0, sp, 88	// tmp117,,
	mov	x2, 0	//,
	mov	x1, x0	//, tmp117
	ldr	x0, [sp, 56]	//, this
.LEHB37:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE37:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x1, x0	//, _4
	ldr	x0, [sp, 56]	//, this
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEPc		//
// /usr/include/c++/14/bits/basic_string.tcc:230: 	    _M_capacity(__dnew);
	ldr	x0, [sp, 88]	// __dnew.6_5, __dnew
	mov	x1, x0	//, __dnew.6_5
	ldr	x0, [sp, 56]	//, this
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_capacityEm		//
	b	.L200		//
.L199:
	ldr	x0, [sp, 56]	// tmp118, this
	str	x0, [sp, 96]	// tmp118, this
// /usr/include/c++/14/bits/basic_string.h:360:       }
	nop	
.L200:
// /usr/include/c++/14/bits/basic_string.tcc:245: 	} __guard(this);
	add	x0, sp, 80	// tmp119,,
	ldr	x1, [sp, 56]	//, this
	bl	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardC1EPS4_		//
// /usr/include/c++/14/bits/basic_string.tcc:247: 	this->_S_copy_chars(_M_data(), __beg, __end);
	ldr	x0, [sp, 56]	//, this
	bl	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv		//
// /usr/include/c++/14/bits/basic_string.tcc:247: 	this->_S_copy_chars(_M_data(), __beg, __end);
	ldr	x2, [sp, 40]	//, __end
	ldr	x1, [sp, 48]	//, __beg
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcPKcS7_		//
// /usr/include/c++/14/bits/basic_string.tcc:249: 	__guard._M_guarded = 0;
	str	xzr, [sp, 80]	//, __guard._M_guarded
// /usr/include/c++/14/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	ldr	x0, [sp, 88]	// __dnew.7_7, __dnew
	mov	x1, x0	//, __dnew.7_7
	ldr	x0, [sp, 56]	//, this
.LEHB38:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_set_lengthEm		//
.LEHE38:
// /usr/include/c++/14/bits/basic_string.tcc:252:       }
	add	x0, sp, 80	// tmp120,,
	bl	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD1Ev		//
	b	.L203		//
.L202:
	mov	x19, x0	// tmp122,
	add	x0, sp, 80	// tmp121,,
	bl	_ZZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tagEN6_GuardD1Ev		//
	mov	x0, x19	// D.394038, tmp122
.LEHB39:
	bl	_Unwind_Resume		//
.LEHE39:
.L203:
	ldr	x19, [sp, 16]	//,
	ldp	x29, x30, [sp], 128	//,,,
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE14977:
	.section	.gcc_except_table
.LLSDA14977:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14977-.LLSDACSB14977
.LLSDACSB14977:
	.uleb128 .LEHB37-.LFB14977
	.uleb128 .LEHE37-.LEHB37
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB38-.LFB14977
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L202-.LFB14977
	.uleb128 0
	.uleb128 .LEHB39-.LFB14977
	.uleb128 .LEHE39-.LEHB39
	.uleb128 0
	.uleb128 0
.LLSDACSE14977:
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag,comdat
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag
	.section	.text._ZN2cv4MatxIhLi3ELi1EEC2EPKh,"axG",@progbits,_ZN2cv4MatxIhLi3ELi1EEC5EPKh,comdat
	.align	2
	.weak	_ZN2cv4MatxIhLi3ELi1EEC2EPKh
	.type	_ZN2cv4MatxIhLi3ELi1EEC2EPKh, %function
_ZN2cv4MatxIhLi3ELi1EEC2EPKh:
.LFB15786:
	.cfi_startproc
	sub	sp, sp, #32	//,,
	.cfi_def_cfa_offset 32
	str	x0, [sp, 8]	// this, this
	str	x1, [sp]	// values, values
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	str	wzr, [sp, 28]	//, i
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	b	.L205		//
.L206:
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	ldrsw	x0, [sp, 28]	// _1, i
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	ldr	x1, [sp]	// tmp103, values
	add	x0, x1, x0	// _2, tmp103, _1
	ldrb	w2, [x0]	// _3, *_2
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	ldr	x1, [sp, 8]	// tmp104, this
	ldrsw	x0, [sp, 28]	// tmp105, i
	strb	w2, [x1, x0]	// tmp106, this_7(D)->val[i_4]
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	ldr	w0, [sp, 28]	// tmp108, i
	add	w0, w0, 1	// i_12, tmp108,
	str	w0, [sp, 28]	// i_12, i
.L205:
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:281:     for( int i = 0; i < channels; i++ ) val[i] = values[i];
	ldr	w0, [sp, 28]	// tmp109, i
	cmp	w0, 2	// tmp109,
	ble	.L206		//,
// /usr/include/opencv4/opencv2/core/matx.inl.hpp:282: }
	nop	
	nop	
	add	sp, sp, 32	//,,
	.cfi_def_cfa_offset 0
	ret	
	.cfi_endproc
.LFE15786:
	.size	_ZN2cv4MatxIhLi3ELi1EEC2EPKh, .-_ZN2cv4MatxIhLi3ELi1EEC2EPKh
	.weak	_ZN2cv4MatxIhLi3ELi1EEC1EPKh
	.set	_ZN2cv4MatxIhLi3ELi1EEC1EPKh,_ZN2cv4MatxIhLi3ELi1EEC2EPKh
	.section	.rodata
	.type	_ZNSt8__detail30__integer_to_chars_is_unsignedIjEE, %object
	.size	_ZNSt8__detail30__integer_to_chars_is_unsignedIjEE, 1
_ZNSt8__detail30__integer_to_chars_is_unsignedIjEE:
	.byte	1
	.type	_ZNSt8__detail30__integer_to_chars_is_unsignedImEE, %object
	.size	_ZNSt8__detail30__integer_to_chars_is_unsignedImEE, 1
_ZNSt8__detail30__integer_to_chars_is_unsignedImEE:
	.byte	1
	.type	_ZNSt8__detail30__integer_to_chars_is_unsignedIyEE, %object
	.size	_ZNSt8__detail30__integer_to_chars_is_unsignedIyEE, 1
_ZNSt8__detail30__integer_to_chars_is_unsignedIyEE:
	.byte	1
	.type	_ZSt12__is_ratio_vISt5ratioILl1ELl1000000000EEE, %object
	.size	_ZSt12__is_ratio_vISt5ratioILl1ELl1000000000EEE, 1
_ZSt12__is_ratio_vISt5ratioILl1ELl1000000000EEE:
	.byte	1
	.type	_ZSt12__is_ratio_vISt5ratioILl1ELl1EEE, %object
	.size	_ZSt12__is_ratio_vISt5ratioILl1ELl1EEE, 1
_ZSt12__is_ratio_vISt5ratioILl1ELl1EEE:
	.byte	1
	.type	_ZSt12__is_ratio_vISt5ratioILl1000000000ELl1EEE, %object
	.size	_ZSt12__is_ratio_vISt5ratioILl1000000000ELl1EEE, 1
_ZSt12__is_ratio_vISt5ratioILl1000000000ELl1EEE:
	.byte	1
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align	3
	.type	DW.ref.__gxx_personality_v0, %object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.xword	__gxx_personality_v0
	.global	__gxx_personality_v0
	.ident	"GCC: (Debian 14.2.0-19) 14.2.0"
	.section	.note.GNU-stack,"",@progbits
