	.arch armv8-a
	.file	"sobel_filter.cpp"
// GNU C++17 (Debian 14.2.0-19) version 14.2.0 (aarch64-linux-gnu)
//	compiled by GNU C version 14.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.27-GMP

// warning: MPFR header version 4.2.1 differs from library version 4.2.2.
// GGC heuristics: --param ggc-min-expand=91 --param ggc-min-heapsize=115922
// options passed: -mlittle-endian -mabi=lp64 -O3 -std=c++17 -fno-tree-loop-vectorize -fno-tree-slp-vectorize -fasynchronous-unwind-tables
	.text
#APP
	.globl _ZSt21ios_base_library_initv
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"basic_string: construction from null is not valid"
#NO_APP
	.text
	.align	2
	.p2align 5,,15
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1:
.LFB18458:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!	//,,,
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp	//,
	stp	x19, x20, [sp, 16]	//,,
	stp	x21, x22, [sp, 32]	//,,
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
// /usr/include/c++/14/bits/basic_string.h:235: 	return std::pointer_traits<pointer>::pointer_to(*_M_local_buf);
	add	x22, x0, 16	// _2, this,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	str	x22, [x0]	// _2, MEM[(struct _Alloc_hider *)this_1(D)]._M_p
// /usr/include/c++/14/bits/basic_string.h:650: 	if (__s == 0)
	cbz	x1, .L13	// __s,
	mov	x20, x0	// this, tmp117
	mov	x21, x1	// __s, tmp118
// /usr/include/c++/14/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	mov	x0, x1	//, __s
	bl	strlen		//
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	str	x0, [sp, 56]	// _4, __dnew
// /usr/include/c++/14/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	mov	x19, x0	// _4, tmp119
// /usr/include/c++/14/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	x0, 15	// _4,
	bhi	.L14		//,
// /usr/include/c++/14/bits/basic_string.h:432: 	if (__n == 1)
	cmp	x0, 1	// _4,
	bne	.L5		//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldrb	w0, [x21]	//, MEM[(const char_type &)__s_3(D)]
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x19, [x20, 8]	// _4, *this_1(D)._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	w0, [x20, 16]	// MEM[(const char_type &)__s_3(D)], MEM[(char_type &)this_1(D) + 16]
	strb	wzr, [x22, x19]	//, MEM[(char_type &)_20]
// /usr/include/c++/14/bits/basic_string.h:655:       }
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x21, x22, [sp, 32]	//,,
	ldp	x29, x30, [sp], 64	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
	.p2align 2,,3
.L5:
	.cfi_restore_state
// /usr/include/c++/14/bits/char_traits.h:421: 	if (__n == 0)
	cbnz	x0, .L4	// _4,
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x19, [x20, 8]	// _4, *this_1(D)._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x22, x19]	//, MEM[(char_type &)_20]
// /usr/include/c++/14/bits/basic_string.h:655:       }
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x21, x22, [sp, 32]	//,,
	ldp	x29, x30, [sp], 64	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
	.p2align 2,,3
.L14:
	.cfi_restore_state
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 56	//,,
	mov	x0, x20	//, this
	mov	x2, 0	//,
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x1, [sp, 56]	// __dnew, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x22, x0	// _2, tmp120
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [x20]	// _2, *this_1(D)._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x1, [x20, 16]	// __dnew, *this_1(D).D.33977._M_allocated_capacity
.L4:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	x2, x19	//, _4
	mov	x1, x21	//, __s
	mov	x0, x22	//, _2
	bl	memcpy		//
// /usr/include/c++/14/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	ldr	x22, [x20]	// _2, MEM[(const struct basic_string *)this_1(D)]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	ldr	x19, [sp, 56]	// _4, __dnew
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x19, [x20, 8]	// _4, *this_1(D)._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x22, x19]	//, MEM[(char_type &)_20]
// /usr/include/c++/14/bits/basic_string.h:655:       }
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x21, x22, [sp, 32]	//,,
	ldp	x29, x30, [sp], 64	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
.L13:
	.cfi_restore_state
// /usr/include/c++/14/bits/basic_string.h:651: 	  std::__throw_logic_error(__N("basic_string: "
	adrp	x0, .LC0	// tmp108,
	add	x0, x0, :lo12:.LC0	//, tmp108,
	bl	_ZSt19__throw_logic_errorPKc		//
	.cfi_endproc
.LFE18458:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1
	.section	.rodata.str1.8
	.align	3
.LC1:
	.string	"frame.type() == CV_8UC1"
	.align	3
.LC2:
	.string	"sobel_filter.cpp"
	.align	3
.LC3:
	.string	"applySobel"
	.align	3
.LC4:
	.string	"newRows > 0 && newCols > 0"
	.align	3
.LC5:
	.string	"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"
	.text
	.align	2
	.p2align 5,,15
	.global	_Z10applySobelRKN2cv3MatERS0_
	.type	_Z10applySobelRKN2cv3MatERS0_, %function
_Z10applySobelRKN2cv3MatERS0_:
.LFB13761:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13761
	stp	x29, x30, [sp, -80]!	//,,,
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x8, x0	// frame, tmp302
	mov	x29, sp	//,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 19, -64
	.cfi_offset 20, -56
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x0]	//, frame_31(D)->flags
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	tst	x0, 4095	// frame_31(D)->flags,
	bne	.L33		//,
// sobel_filter.cpp:40:     int newCols = frame.cols - 2;
	ldp	w12, w9, [x8, 8]	// frame_31(D)->rows, frame_31(D)->cols,
// sobel_filter.cpp:39:     int newRows = frame.rows - 2;
	sub	w12, w12, #2	// newRows, frame_31(D)->rows,
// sobel_filter.cpp:40:     int newCols = frame.cols - 2;
	sub	w9, w9, #2	// newCols, frame_31(D)->cols,
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	cmp	w12, 0	// newRows,
	ccmp	w9, 0, 4, gt	// newCols,,,
	ble	.L34		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x1]	//, MEM[(const struct Mat *)sobelFrame_43(D)].flags
	mov	x7, x1	// sobelFrame, tmp303
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	tst	x0, 4095	// MEM[(const struct Mat *)sobelFrame_43(D)].flags,
	bne	.L18		//,
	ldr	w0, [x1, 8]	//, sobelFrame_43(D)->rows
	cmp	w0, w12	// sobelFrame_43(D)->rows, newRows
	bne	.L18		//,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	w0, [x1, 12]	//, sobelFrame_43(D)->cols
	mov	x11, 0	// ivtmp.125,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	mov	w10, 255	// tmp294,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	cmp	w0, w9	// sobelFrame_43(D)->cols, newCols
	bne	.L18		//,
	.p2align 5,,15
.L19:
	mov	x6, x11	// ivtmp.125, ivtmp.125
	add	x11, x11, 1	// ivtmp.125, ivtmp.125,
// sobel_filter.cpp:35: void applySobel(const cv::Mat &frame, cv::Mat &sobelFrame) {
	mov	x4, 0	// ivtmp.119,
	.p2align 5,,15
.L20:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [x8, 72]	// frame_31(D)->step.p, frame_31(D)->step.p
	add	x14, x4, 2	// _350, ivtmp.119,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x3, [x8, 16]	// _161, frame_31(D)->data
	mov	x5, x4	// ivtmp.119, ivtmp.119
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [x0]	// _163, *_162
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x17, x3, x4	// tmp248, _161, ivtmp.119
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	ldr	x16, [x7, 16]	// sobelFrame_43(D)->data, sobelFrame_43(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	mul	x2, x0, x6	// _165, _163, ivtmp.125
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x13, x3, x2	// tmp244, _161, _165
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x2, x0, x2	// _213, _163, _165
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x20, x3, x2	// tmp257, _161, _213
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x1, x0, x2	// _261, _163, _213
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x3, x3, x1	// tmp270, _161, _261
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w30, [x13, x4]	// _170, *_168
	add	x4, x4, 1	// ivtmp.119, ivtmp.119,
	ldrb	w18, [x13, x14]	// _194, *_192
	ldrb	w15, [x17, x2]	// _218, *_216
	ldrb	w2, [x13, x4]	// _182, *_180
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w19, w18, w30	// _302, _194, _170
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x13, [x7, 72]	// tmp310, sobelFrame_43(D)->step.p
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w15, w19, w15, lsl 1	// sumX, _302, _218,
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x20, x14]	// _242, *_240
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp267, _182,
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w17, [x17, x1]	// _266, *_264
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w30	// _301, tmp267, _170
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x13, [x13]	// *_62, *_62
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w18	// _83, _301, _194
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w1, [x3, x4]	// _278, *_276
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w15, w0, lsl 1	// sumX_245, sumX, _242,
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w3, [x3, x14]	// _290, *_288
	sub	w0, w0, w17	// _303, sumX_245, _266
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w17	// sumY, _83, _266
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	madd	x13, x6, x13, x16	// tmp280, ivtmp.125, *_62, sobelFrame_43(D)->data
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w3, w0	// sumX_293, _290, _303
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w1, w2, w1, lsl 1	// sumY, sumY, _278,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	csneg	w0, w0, w0, pl	// _15, sumX_293, sumX_293,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w1, w1, w3	// sumY_296, sumY, _290
	csneg	w1, w1, w1, pl	// _16, sumY_296, sumY_296,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w1	// _17, _15, _16
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _17,
	csel	w0, w0, w10, le	// _17, _17, tmp294,
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	strb	w0, [x13, x5]	// _17, *_68
// sobel_filter.cpp:48:         for (int x = 0; x < newCols; x++) {
	cmp	w9, w4	// newCols, ivtmp.119
	bgt	.L20		//,
// sobel_filter.cpp:47:     for (int y = 0; y < newRows; y++) {
	cmp	w12, w11	// newRows, ivtmp.125
	bgt	.L19		//,
// sobel_filter.cpp:70: }
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x29, x30, [sp], 80	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
.L33:
	.cfi_restore_state
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x20, sp, 48	// tmp197,,
	adrp	x1, .LC1	// tmp196,
	mov	x0, x20	//, tmp197
	add	x1, x1, :lo12:.LC1	//, tmp196,
.LEHB0:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE0:
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	adrp	x3, .LC2	// tmp199,
	adrp	x2, .LC3	// tmp201,
	mov	x1, x20	//, tmp197
	add	x3, x3, :lo12:.LC2	//, tmp199,
	add	x2, x2, :lo12:.LC3	//, tmp201,
	mov	w4, 36	//,
	mov	w0, -215	//,
.LEHB1:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE1:
.L18:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 64	// tmp222,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 88	// tmp223,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 48	// tmp221,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 40	//,,
	mov	x2, 0	//,
	mov	x0, x20	//, tmp221
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 40]	// tmp223, tmp222,
.LEHB2:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE2:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x4, .LC5	// tmp228,
	add	x4, x4, :lo12:.LC5	// tmp227, tmp228,
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [sp, 48]	// _80, MEM[(struct basic_string *)_347]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x5, [sp, 40]	// __dnew, __dnew
	str	x5, [sp, 64]	// __dnew, MEM[(struct basic_string *)_347].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x4]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp239,
	adrp	x2, .LC3	// tmp241,
	mov	x1, x20	//, tmp221
	add	x3, x3, :lo12:.LC2	//, tmp239,
	add	x2, x2, :lo12:.LC3	//, tmp241,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q30, [x0]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],* _80
	ldr	q31, [x4, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	ldp	q30, q29, [x4, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
	ldr	x4, [x4, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	str	x4, [x0, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_80]
	stp	q30, q29, [x0, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w4, 43	//,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	str	q31, [x0, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_80]
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, -215	//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x6, [sp, 48]	// MEM[(struct basic_string *)_347]._M_dataplus._M_p, MEM[(struct basic_string *)_347]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 56]	// __dnew, MEM[(struct basic_string *)_347]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_86]
.LEHB3:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE3:
.L34:
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	add	x20, sp, 48	// tmp211,,
	adrp	x1, .LC4	// tmp210,
	mov	x0, x20	//, tmp211
	add	x1, x1, :lo12:.LC4	//, tmp210,
.LEHB4:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE4:
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	adrp	x3, .LC2	// tmp213,
	adrp	x2, .LC3	// tmp215,
	mov	x1, x20	//, tmp211
	add	x3, x3, :lo12:.LC2	//, tmp213,
	add	x2, x2, :lo12:.LC3	//, tmp215,
	mov	w4, 42	//,
	mov	w0, -215	//,
.LEHB5:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE5:
.L26:
.L32:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x19, x0	// tmp306,
	mov	x0, x20	//, tmp211
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp299
.LEHB6:
	bl	_Unwind_Resume		//
.LEHE6:
.L28:
	b	.L32		//
.L27:
	b	.L32		//
	.cfi_endproc
.LFE13761:
	.section	.gcc_except_table,"a",@progbits
.LLSDA13761:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13761-.LLSDACSB13761
.LLSDACSB13761:
	.uleb128 .LEHB0-.LFB13761
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13761
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L26-.LFB13761
	.uleb128 0
	.uleb128 .LEHB2-.LFB13761
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB13761
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L28-.LFB13761
	.uleb128 0
	.uleb128 .LEHB4-.LFB13761
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB5-.LFB13761
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L27-.LFB13761
	.uleb128 0
	.uleb128 .LEHB6-.LFB13761
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE13761:
	.text
	.size	_Z10applySobelRKN2cv3MatERS0_, .-_Z10applySobelRKN2cv3MatERS0_
	.section	.rodata.str1.8
	.align	3
.LC6:
	.string	"applySobelPtr"
	.text
	.align	2
	.p2align 5,,15
	.global	_Z13applySobelPtrRKN2cv3MatERS0_
	.type	_Z13applySobelPtrRKN2cv3MatERS0_, %function
_Z13applySobelPtrRKN2cv3MatERS0_:
.LFB13763:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13763
	stp	x29, x30, [sp, -96]!	//,,,
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x17, x0	// frame, tmp283
	mov	x29, sp	//,
	stp	x19, x20, [sp, 16]	//,,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x0]	//, frame_36(D)->flags
// sobel_filter.cpp:73: void applySobelPtr(const cv::Mat &frame, cv::Mat &sobelFrame) {
	str	x21, [sp, 32]	//,
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	tst	x0, 4095	// frame_36(D)->flags,
	bne	.L54		//,
// sobel_filter.cpp:78:     int newCols = frame.cols - 2;
	ldp	w18, w13, [x17, 8]	// frame_36(D)->rows, frame_36(D)->cols,
// sobel_filter.cpp:77:     int newRows = frame.rows - 2;
	sub	w18, w18, #2	// newRows, frame_36(D)->rows,
// sobel_filter.cpp:78:     int newCols = frame.cols - 2;
	sub	w13, w13, #2	// newCols, frame_36(D)->cols,
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	cmp	w18, 0	// newRows,
	ccmp	w13, 0, 4, gt	// newCols,,,
	ble	.L55		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x1]	//, MEM[(const struct Mat *)sobelFrame_45(D)].flags
	mov	x16, x1	// sobelFrame, tmp284
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	tst	x0, 4095	// MEM[(const struct Mat *)sobelFrame_45(D)].flags,
	bne	.L38		//,
	ldr	w0, [x1, 8]	//, sobelFrame_45(D)->rows
	cmp	w0, w18	// sobelFrame_45(D)->rows, newRows
	bne	.L38		//,
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	w0, [x1, 12]	//, sobelFrame_45(D)->cols
	mov	x15, 0	// ivtmp.145,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	mov	w14, 255	// tmp269,
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	cmp	w0, w13	// sobelFrame_45(D)->cols, newCols
	bne	.L38		//,
	.p2align 5,,15
.L39:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [x17, 72]	// frame_36(D)->step.p, frame_36(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mov	x1, 0	// ivtmp.137,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x16, 72]	// sobelFrame_45(D)->step.p, sobelFrame_45(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [x0]	// _71, *_70
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x2]	// *_75, *_75
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x3, x0, x15	// _72, _71, ivtmp.145
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x5, [x17, 16]	// _69, frame_36(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x6, x0, x3	// _67, _71, _72
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x7, [x16, 16]	// _74, sobelFrame_45(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x2, x15, x2	// _78, ivtmp.145, *_75
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x0, x6, x0	// _47, _67, _71
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x6, x5, x6	// _68, _69, _67
	add	x4, x5, x0	// _46, _69, _47
	add	x5, x5, x3	// _73, _69, _72
	add	x7, x7, x2	// _300, _74, _78
	add	x12, x4, 1	// _302, _46,
	add	x11, x4, 2	// _301, _46,
	add	x10, x6, 2	// _303, _68,
	add	x9, x5, 2	// _304, _73,
	add	x8, x5, 1	// _305, _73,
	add	x15, x15, 1	// ivtmp.145, ivtmp.145,
	.p2align 5,,15
.L40:
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w3, [x8, x1]	// _164, MEM[(const uchar *)_305 + ivtmp.137_307 * 1]
	ldrb	w2, [x5, x1]	// _153, MEM[(const uchar *)_73 + ivtmp.137_307 * 1]
	ldrb	w20, [x9, x1]	// _175, MEM[(const uchar *)_304 + ivtmp.137_307 * 1]
	ldrb	w30, [x6, x1]	// _193, MEM[(const uchar *)_68 + ivtmp.137_307 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w3, w3, lsl 1	// tmp249, _164,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x10, x1]	// _215, MEM[(const uchar *)_303 + ivtmp.137_307 * 1]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w21, w20, w2	// _267, _175, _153
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w19, [x4, x1]	// _233, MEM[(const uchar *)_46 + ivtmp.137_307 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w3, w3, w2	// _266, tmp249, _153
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w30, w21, w30, lsl 1	// sumX, _267, _193,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x12, x1]	// _244, MEM[(const uchar *)_302 + ivtmp.137_307 * 1]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w30, w0, lsl 1	// sumX_218, sumX, _215,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w3, w3, w20	// _60, _266, _175
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w30, [x11, x1]	// _255, MEM[(const uchar *)_301 + ivtmp.137_307 * 1]
	sub	w0, w0, w19	// _268, sumX_218, _233
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w3, w3, w19	// sumY, _60, _233
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w30, w0	// sumX_258, _255, _268
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w3, w2, lsl 1	// sumY, sumY, _244,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	csneg	w0, w0, w0, pl	// _18, sumX_258, sumX_258,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w2, w2, w30	// sumY_261, sumY, _255
	csneg	w2, w2, w2, pl	// _19, sumY_261, sumY_261,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w2	// _20, _18, _19
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _20,
	csel	w0, w0, w14, le	// _20, _20, tmp269,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x7, x1]	// _20, MEM[(uchar *)_300 + ivtmp.137_307 * 1]
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	add	x1, x1, 1	// ivtmp.137, ivtmp.137,
	cmp	w13, w1	// newCols, ivtmp.137
	bgt	.L40		//,
// sobel_filter.cpp:85:     for (int y = 0; y < newRows; y++) {
	cmp	w18, w15	// newRows, ivtmp.145
	bgt	.L39		//,
// sobel_filter.cpp:121: }
	ldr	x21, [sp, 32]	//,
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x29, x30, [sp], 96	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
.L54:
	.cfi_restore_state
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x20, sp, 64	// tmp185,,
	adrp	x1, .LC1	// tmp184,
	mov	x0, x20	//, tmp185
	add	x1, x1, :lo12:.LC1	//, tmp184,
.LEHB7:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE7:
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	adrp	x3, .LC2	// tmp187,
	adrp	x2, .LC6	// tmp189,
	mov	x1, x20	//, tmp185
	add	x3, x3, :lo12:.LC2	//, tmp187,
	add	x2, x2, :lo12:.LC6	//, tmp189,
	mov	w4, 74	//,
	mov	w0, -215	//,
.LEHB8:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE8:
.L38:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 80	// tmp210,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 88	// tmp211,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 64	// tmp209,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 56	//,,
	mov	x2, 0	//,
	mov	x0, x20	//, tmp209
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 56]	// tmp211, tmp210,
.LEHB9:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE9:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x4, .LC5	// tmp216,
	add	x4, x4, :lo12:.LC5	// tmp215, tmp216,
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [sp, 64]	// _90, MEM[(struct basic_string *)_308]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x5, [sp, 56]	// __dnew, __dnew
	str	x5, [sp, 80]	// __dnew, MEM[(struct basic_string *)_308].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x4]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp227,
	adrp	x2, .LC6	// tmp229,
	mov	x1, x20	//, tmp209
	add	x3, x3, :lo12:.LC2	//, tmp227,
	add	x2, x2, :lo12:.LC6	//, tmp229,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q30, [x0]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],* _90
	ldr	q31, [x4, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	ldp	q30, q29, [x4, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
	ldr	x4, [x4, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	str	x4, [x0, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_90]
	stp	q30, q29, [x0, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w4, 81	//,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	str	q31, [x0, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_90]
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, -215	//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x6, [sp, 64]	// MEM[(struct basic_string *)_308]._M_dataplus._M_p, MEM[(struct basic_string *)_308]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 72]	// __dnew, MEM[(struct basic_string *)_308]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_96]
.LEHB10:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE10:
.L55:
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	add	x20, sp, 64	// tmp199,,
	adrp	x1, .LC4	// tmp198,
	mov	x0, x20	//, tmp199
	add	x1, x1, :lo12:.LC4	//, tmp198,
.LEHB11:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE11:
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	adrp	x3, .LC2	// tmp201,
	adrp	x2, .LC6	// tmp203,
	mov	x1, x20	//, tmp199
	add	x3, x3, :lo12:.LC2	//, tmp201,
	add	x2, x2, :lo12:.LC6	//, tmp203,
	mov	w4, 80	//,
	mov	w0, -215	//,
.LEHB12:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE12:
.L45:
.L53:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x19, x0	// tmp287,
	mov	x0, x20	//, tmp199
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp274
.LEHB13:
	bl	_Unwind_Resume		//
.LEHE13:
.L47:
	b	.L53		//
.L46:
	b	.L53		//
	.cfi_endproc
.LFE13763:
	.section	.gcc_except_table
.LLSDA13763:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13763-.LLSDACSB13763
.LLSDACSB13763:
	.uleb128 .LEHB7-.LFB13763
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB8-.LFB13763
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L45-.LFB13763
	.uleb128 0
	.uleb128 .LEHB9-.LFB13763
	.uleb128 .LEHE9-.LEHB9
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB10-.LFB13763
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L47-.LFB13763
	.uleb128 0
	.uleb128 .LEHB11-.LFB13763
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB13763
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L46-.LFB13763
	.uleb128 0
	.uleb128 .LEHB13-.LFB13763
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSE13763:
	.text
	.size	_Z13applySobelPtrRKN2cv3MatERS0_, .-_Z13applySobelPtrRKN2cv3MatERS0_
	.section	.rodata.str1.8
	.align	3
.LC7:
	.string	"coloredFrame.type() == CV_8UC3"
	.align	3
.LC8:
	.string	"makeGrayscale"
	.align	3
.LC9:
	.string	"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"
	.text
	.align	2
	.p2align 5,,15
	.global	_Z13makeGrayscaleRKN2cv3MatERS0_
	.type	_Z13makeGrayscaleRKN2cv3MatERS0_, %function
_Z13makeGrayscaleRKN2cv3MatERS0_:
.LFB13764:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13764
	stp	x29, x30, [sp, -80]!	//,,,
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp	//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x0]	//, coloredFrame_17(D)->flags
	and	w2, w2, 4095	// _22, coloredFrame_17(D)->flags,
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	cmp	w2, 16	// _22,
	bne	.L74		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x1]	//, MEM[(const struct Mat *)grayFrame_23(D)].flags
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	tst	x2, 4095	// MEM[(const struct Mat *)grayFrame_23(D)].flags,
	bne	.L58		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x2, [x0, 64]	// _24, MEM[(const struct MatSize *)coloredFrame_17(D) + 64B].p
	ldr	x3, [x1, 64]	// _38, MEM[(const struct MatSize *)grayFrame_23(D) + 64B].p
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldp	w5, w2, [x2]	// *_24, MEM[(int *)_24 + 4B],* _24
	ldp	w4, w3, [x3]	// *_38, MEM[(int *)_38 + 4B],* _38
	cmp	w5, w4	// *_24, *_38
	ccmp	w2, w3, 0, eq	// MEM[(int *)_24 + 4B], MEM[(int *)_38 + 4B],,
	beq	.L75		//,
.L58:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 64	// tmp184,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 70	// tmp185,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_remember_state
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x19, sp, 48	// tmp183,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 40	//,,
	mov	x2, 0	//,
	mov	x0, x19	//, tmp183
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 40]	// tmp185, tmp184,
.LEHB14:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE14:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x2, .LC9	// tmp190,
	add	x2, x2, :lo12:.LC9	// tmp189, tmp190,
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [sp, 48]	// _74, MEM[(struct basic_string *)_158]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x5, [sp, 40]	// __dnew, __dnew
	str	x5, [sp, 64]	// __dnew, MEM[(struct basic_string *)_158].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q29, q28, [x2, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp200,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x2]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	x1, x19	//, tmp183
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	x2, [x2, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"]
	stp	q29, q28, [x0, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp200,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	str	x2, [x0, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)_74]
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w4, 133	//,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q30, [x0]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],* _74
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x2, .LC8	// tmp202,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x6, [sp, 48]	// MEM[(struct basic_string *)_158]._M_dataplus._M_p, MEM[(struct basic_string *)_158]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 56]	// __dnew, MEM[(struct basic_string *)_158]._M_string_length
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x2, x2, :lo12:.LC8	//, tmp202,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_80]
.LEHB15:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE15:
.L75:
	.cfi_restore_state
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w2, [x0, 8]	//, coloredFrame_17(D)->rows
	cmp	w2, 0	// coloredFrame_17(D)->rows,
	ble	.L56		//,
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_17(D)->cols
	mov	x8, 0	// ivtmp.160,
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mov	w11, 54	// tmp248,
	mov	w10, 183	// tmp249,
	.p2align 5,,15
.L60:
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, 0	// _10,
	ble	.L56		//,
	mov	x3, 0	// ivtmp.156,
	.p2align 5,,15
.L61:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x0, 72]	// coloredFrame_17(D)->step.p, coloredFrame_17(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ubfiz	x4, x3, 1, 32	// tmp209, ivtmp.156,,
	add	x4, x4, w3, uxtw	// _106, tmp209, ivtmp.156
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x7, [x0, 16]	// coloredFrame_17(D)->data, coloredFrame_17(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x2]	// *_54, *_54
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x6, [x1, 72]	// grayFrame_23(D)->step.p, grayFrame_23(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	madd	x2, x8, x2, x4	// _60, ivtmp.160, *_54, _106
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldr	x9, [x1, 16]	// grayFrame_23(D)->data, grayFrame_23(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x5, x7, x2	// _61, coloredFrame_17(D)->data, _60
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x4, [x6]	// *_42, *_42
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w6, [x5, 1]	// _3, MEM[(const unsigned char *)_61 + 1B]
	ldrb	w5, [x5, 2]	// _1, MEM[(const unsigned char *)_61 + 2B]
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w7, [x7, x2]	// _6, MEM[(const unsigned char *)_61]
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	madd	x4, x8, x4, x9	// tmp217, ivtmp.160, *_42, grayFrame_23(D)->data
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mul	w2, w6, w10	// tmp223, _3, tmp249
	madd	w5, w11, w5, w2	// tmp227, tmp248, _1, tmp223
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ubfiz	w2, w7, 3, 13	// tmp231, _6,,
	add	w2, w2, w7	// tmp232, tmp231, _6
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	add	w2, w5, w2, lsl 1	// tmp237, tmp227, tmp232,
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ubfx	x2, x2, 8, 8	// tmp240, tmp237,,
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	strb	w2, [x4, x3]	// tmp240, *_46
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	add	x3, x3, 1	// ivtmp.156, ivtmp.156,
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_17(D)->cols
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, w3	// _10, ivtmp.156
	bgt	.L61		//,
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w3, [x0, 8]	//, coloredFrame_17(D)->rows
	add	w4, w8, 1	// _110, ivtmp.160,
	cmp	w4, w3	// _110, coloredFrame_17(D)->rows
	bge	.L56		//,
	add	x8, x8, 1	// ivtmp.160, ivtmp.160,
	b	.L60		//
.L56:
// sobel_filter.cpp:152: }
	ldp	x29, x30, [sp], 80	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
.L74:
	.cfi_restore_state
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x20, sp, 48	// tmp162,,
	mov	x0, x20	//, tmp162
	adrp	x1, .LC7	// tmp161,
	add	x1, x1, :lo12:.LC7	//, tmp161,
.LEHB16:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE16:
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	adrp	x3, .LC2	// tmp164,
	adrp	x2, .LC8	// tmp166,
	mov	x1, x20	//, tmp162
	add	x3, x3, :lo12:.LC2	//, tmp164,
	add	x2, x2, :lo12:.LC8	//, tmp166,
	mov	w4, 131	//,
	mov	w0, -215	//,
.LEHB17:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE17:
.L68:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x1, x0	// tmp254,
	mov	x0, x19	//, tmp183
	mov	x19, x1	// tmp247, tmp254
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp247
.LEHB18:
	bl	_Unwind_Resume		//
.L67:
	mov	x19, x0	// tmp253,
	mov	x0, x20	//, tmp162
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp245
	bl	_Unwind_Resume		//
.LEHE18:
	.cfi_endproc
.LFE13764:
	.section	.gcc_except_table
.LLSDA13764:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13764-.LLSDACSB13764
.LLSDACSB13764:
	.uleb128 .LEHB14-.LFB13764
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB13764
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L68-.LFB13764
	.uleb128 0
	.uleb128 .LEHB16-.LFB13764
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB13764
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L67-.LFB13764
	.uleb128 0
	.uleb128 .LEHB18-.LFB13764
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
.LLSDACSE13764:
	.text
	.size	_Z13makeGrayscaleRKN2cv3MatERS0_, .-_Z13makeGrayscaleRKN2cv3MatERS0_
	.section	.rodata.str1.8
	.align	3
.LC10:
	.string	"makeGrayscalePtr"
	.text
	.align	2
	.p2align 5,,15
	.global	_Z16makeGrayscalePtrRKN2cv3MatERS0_
	.type	_Z16makeGrayscalePtrRKN2cv3MatERS0_, %function
_Z16makeGrayscalePtrRKN2cv3MatERS0_:
.LFB13765:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13765
	stp	x29, x30, [sp, -80]!	//,,,
	.cfi_def_cfa_offset 80
	.cfi_offset 29, -80
	.cfi_offset 30, -72
	mov	x29, sp	//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x0]	//, coloredFrame_21(D)->flags
	and	w2, w2, 4095	// _26, coloredFrame_21(D)->flags,
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	cmp	w2, 16	// _26,
	bne	.L94		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x1]	//, MEM[(const struct Mat *)grayFrame_27(D)].flags
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	tst	x2, 4095	// MEM[(const struct Mat *)grayFrame_27(D)].flags,
	bne	.L78		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x2, [x0, 64]	// _28, MEM[(const struct MatSize *)coloredFrame_21(D) + 64B].p
	ldr	x3, [x1, 64]	// _43, MEM[(const struct MatSize *)grayFrame_27(D) + 64B].p
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldp	w5, w2, [x2]	// *_28, MEM[(int *)_28 + 4B],* _28
	ldp	w4, w3, [x3]	// *_43, MEM[(int *)_43 + 4B],* _43
	cmp	w5, w4	// *_28, *_43
	ccmp	w2, w3, 0, eq	// MEM[(int *)_28 + 4B], MEM[(int *)_43 + 4B],,
	beq	.L95		//,
.L78:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 64	// tmp182,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 70	// tmp183,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_remember_state
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x19, sp, 48	// tmp181,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 40	//,,
	mov	x2, 0	//,
	mov	x0, x19	//, tmp181
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 40]	// tmp183, tmp182,
.LEHB19:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE19:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x2, .LC9	// tmp188,
	add	x2, x2, :lo12:.LC9	// tmp187, tmp188,
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [sp, 48]	// _74, MEM[(struct basic_string *)_53]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x5, [sp, 40]	// __dnew, __dnew
	str	x5, [sp, 64]	// __dnew, MEM[(struct basic_string *)_53].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q29, q28, [x2, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp198,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x2]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	x1, x19	//, tmp181
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	x2, [x2, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"]
	stp	q29, q28, [x0, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp198,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	str	x2, [x0, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)_74]
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w4, 158	//,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q30, [x0]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],* _74
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x2, .LC10	// tmp200,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x6, [sp, 48]	// MEM[(struct basic_string *)_53]._M_dataplus._M_p, MEM[(struct basic_string *)_53]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 56]	// __dnew, MEM[(struct basic_string *)_53]._M_string_length
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x2, x2, :lo12:.LC10	//, tmp200,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_80]
.LEHB20:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE20:
.L95:
	.cfi_restore_state
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w2, [x0, 8]	//, coloredFrame_21(D)->rows
	cmp	w2, 0	// coloredFrame_21(D)->rows,
	ble	.L76		//,
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_21(D)->cols
	mov	x10, 0	// ivtmp.175,
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mov	w9, 54	// tmp237,
	mov	w8, 183	// tmp238,
	.p2align 5,,15
.L84:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x3, [x1, 72]	// grayFrame_27(D)->step.p, grayFrame_27(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x4, [x0, 72]	// coloredFrame_21(D)->step.p, coloredFrame_21(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x5, [x3]	// *_47, *_47
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x6, [x4]	// *_51, *_51
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x7, [x1, 16]	// _46, grayFrame_27(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x5, x10, x5	// _49, ivtmp.175, *_47
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x3, [x0, 16]	// _50, coloredFrame_21(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x6, x10, x6	// _54, ivtmp.175, *_51
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, 0	// _14,
	ble	.L76		//,
	add	x3, x3, x6	// ivtmp.171, _50, _54
	add	x7, x7, x5	// _140, _46, _49
	mov	x4, 0	// ivtmp.169,
	.p2align 5,,15
.L81:
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w2, [x3, 1]	// _6, MEM[(const unsigned char *)_148 + 1B]
	ldrb	w5, [x3, 2]	// _4, MEM[(const unsigned char *)_148 + 2B]
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w6, [x3], 3	// _9, MEM[(const unsigned char *)_148]
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mul	w2, w2, w8	// tmp211, _6, tmp238
	madd	w5, w9, w5, w2	// tmp215, tmp237, _4, tmp211
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ubfiz	w2, w6, 3, 13	// tmp219, _9,,
	add	w2, w2, w6	// tmp220, tmp219, _9
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	add	w2, w5, w2, lsl 1	// tmp225, tmp215, tmp220,
// sobel_filter.cpp:175:             gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ubfx	x2, x2, 8, 8	// tmp228, tmp225,,
// sobel_filter.cpp:175:             gray_row_ptr[x] = static_cast<uchar>(intermediate_gray_pixel >> 8);
	strb	w2, [x7, x4]	// tmp228, MEM[(uchar *)_140 + ivtmp.169_147 * 1]
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	add	x4, x4, 1	// ivtmp.169, ivtmp.169,
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_21(D)->cols
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, w4	// _14, ivtmp.169
	bgt	.L81		//,
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w3, [x0, 8]	//, coloredFrame_21(D)->rows
	add	w4, w10, 1	// _134, ivtmp.175,
	cmp	w4, w3	// _134, coloredFrame_21(D)->rows
	bge	.L76		//,
	add	x10, x10, 1	// ivtmp.175, ivtmp.175,
	b	.L84		//
.L76:
// sobel_filter.cpp:181: }
	ldp	x29, x30, [sp], 80	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
.L94:
	.cfi_restore_state
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x20, sp, 48	// tmp160,,
	mov	x0, x20	//, tmp160
	adrp	x1, .LC7	// tmp159,
	add	x1, x1, :lo12:.LC7	//, tmp159,
.LEHB21:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE21:
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	adrp	x3, .LC2	// tmp162,
	adrp	x2, .LC10	// tmp164,
	mov	x1, x20	//, tmp160
	add	x3, x3, :lo12:.LC2	//, tmp162,
	add	x2, x2, :lo12:.LC10	//, tmp164,
	mov	w4, 156	//,
	mov	w0, -215	//,
.LEHB22:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE22:
.L88:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x1, x0	// tmp243,
	mov	x0, x19	//, tmp181
	mov	x19, x1	// tmp235, tmp243
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp235
.LEHB23:
	bl	_Unwind_Resume		//
.L87:
	mov	x19, x0	// tmp242,
	mov	x0, x20	//, tmp160
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp233
	bl	_Unwind_Resume		//
.LEHE23:
	.cfi_endproc
.LFE13765:
	.section	.gcc_except_table
.LLSDA13765:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13765-.LLSDACSB13765
.LLSDACSB13765:
	.uleb128 .LEHB19-.LFB13765
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB20-.LFB13765
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L88-.LFB13765
	.uleb128 0
	.uleb128 .LEHB21-.LFB13765
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB13765
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L87-.LFB13765
	.uleb128 0
	.uleb128 .LEHB23-.LFB13765
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
.LLSDACSE13765:
	.text
	.size	_Z16makeGrayscalePtrRKN2cv3MatERS0_, .-_Z16makeGrayscalePtrRKN2cv3MatERS0_
	.section	.rodata.str1.8
	.align	3
.LC11:
	.string	"streamColorToSobel"
	.align	3
.LC12:
	.string	"coloredFrame.rows >= 3"
	.align	3
.LC13:
	.string	"coloredFrame.cols >= 3"
	.align	3
.LC14:
	.string	"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"
	.text
	.align	2
	.p2align 5,,15
	.global	_Z18streamColorToSobelRKN2cv3MatERS0_S3_
	.type	_Z18streamColorToSobelRKN2cv3MatERS0_S3_, %function
_Z18streamColorToSobelRKN2cv3MatERS0_S3_:
.LFB13767:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13767
	stp	x29, x30, [sp, -144]!	//,,,
	.cfi_def_cfa_offset 144
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	mov	x13, x0	// coloredFrame, tmp604
	mov	x29, sp	//,
	stp	x19, x20, [sp, 16]	//,,
	stp	x21, x22, [sp, 32]	//,,
	stp	x23, x24, [sp, 48]	//,,
	stp	x25, x26, [sp, 64]	//,,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x0]	//, coloredFrame_38(D)->flags
// sobel_filter.cpp:221: {
	str	x27, [sp, 80]	//,
	.cfi_offset 19, -128
	.cfi_offset 20, -120
	.cfi_offset 21, -112
	.cfi_offset 22, -104
	.cfi_offset 23, -96
	.cfi_offset 24, -88
	.cfi_offset 25, -80
	.cfi_offset 26, -72
	.cfi_offset 27, -64
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	and	w0, w0, 4095	// _56, coloredFrame_38(D)->flags,
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	cmp	w0, 16	// _56,
	bne	.L133		//,
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	ldr	w22, [x13, 8]	//, coloredFrame_38(D)->rows
	cmp	w22, 2	// _1,
	ble	.L134		//,
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	ldr	w0, [x13, 12]	//, coloredFrame_38(D)->cols
	cmp	w0, 2	// _2,
	ble	.L135		//,
	mov	x21, x1	// sobelFrame, tmp605
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w1, [x1]	//, MEM[(const struct Mat *)sobelFrame_53(D)].flags
// sobel_filter.cpp:226:     int newRows = coloredFrame.rows - 2;
	sub	w22, w22, #2	// newRows, _1,
// sobel_filter.cpp:227:     int newCols = coloredFrame.cols - 2;
	sub	w14, w0, #2	// newCols, _2,
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	tst	x1, 4095	// MEM[(const struct Mat *)sobelFrame_53(D)].flags,
	bne	.L100		//,
	ldr	w1, [x21, 8]	//, sobelFrame_53(D)->rows
	cmp	w1, w22	// sobelFrame_53(D)->rows, newRows
	bne	.L100		//,
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	w1, [x21, 12]	//, sobelFrame_53(D)->cols
	cmp	w1, w14	// sobelFrame_53(D)->cols, newCols
	bne	.L100		//,
	mov	x18, x2	// grayRows, tmp606
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x2]	//, MEM[(const struct Mat *)grayRows_57(D)].flags
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	ands	w2, w2, 4095	// y, MEM[(const struct Mat *)grayRows_57(D)].flags,
	bne	.L102		//,
	ldr	w1, [x18, 8]	//, grayRows_57(D)->rows
	cmp	w1, 3	// grayRows_57(D)->rows,
	bne	.L102		//,
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	ldr	w1, [x18, 12]	//, grayRows_57(D)->cols
	cmp	w0, w1	// _2, grayRows_57(D)->cols
	bne	.L102		//,
	ldr	x1, [x13, 16]	// ivtmp.235, coloredFrame_38(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mov	x3, 0	// ivtmp.233,
	ldr	x8, [x18, 16]	// _112, MEM[(uchar * *)grayRows_57(D) + 16B]
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w7, 54	// tmp381,
	mov	w6, 183	// tmp384,
	.p2align 5,,15
.L104:
	ldrb	w0, [x1, 1]	// _240, MEM[(const unsigned char *)_728 + 1B]
	ldrb	w4, [x1, 2]	// _238, MEM[(const unsigned char *)_728 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w5, [x1], 3	// _243, MEM[(const unsigned char *)_728]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w6	// tmp383, _240, tmp384
	madd	w4, w7, w4, w0	// tmp387, tmp381, _238, tmp383
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w5, 3, 13	// tmp391, _243,,
	add	w0, w0, w5	// tmp392, tmp391, _243
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w4, w0, lsl 1	// tmp397, tmp387, tmp392,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp400, tmp397,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x8, x3]	// tmp400, MEM[(uchar *)_112 + ivtmp.233_745 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x3, x3, 1	// ivtmp.233, ivtmp.233,
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w0, [x13, 12]	//, coloredFrame_38(D)->cols
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, w3	// _251, ivtmp.233
	bgt	.L104		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x18, 72]	// MEM[(size_t * *)grayRows_57(D) + 72B], MEM[(size_t * *)grayRows_57(D) + 72B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x3, [x13, 72]	// coloredFrame_38(D)->step.p, coloredFrame_38(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x8, [x1]	// pretmp_743, *_111
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x4, [x3]	// _178, *_177
	ldr	x10, [x18, 16]	// pretmp_739, MEM[(uchar * *)grayRows_57(D) + 16B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x13, 16]	// _176, coloredFrame_38(D)->data
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, 0	// _251,
	ble	.L105		//,
	add	x1, x1, x4	// ivtmp.229, _176, _178
	add	x8, x10, x8	// _747, pretmp_739, pretmp_743
	mov	x3, 0	// ivtmp.227,
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w7, 54	// tmp407,
	mov	w6, 183	// tmp410,
	.p2align 5,,15
.L106:
	ldrb	w0, [x1, 1]	// _202, MEM[(const unsigned char *)_750 + 1B]
	ldrb	w4, [x1, 2]	// _200, MEM[(const unsigned char *)_750 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w5, [x1], 3	// _205, MEM[(const unsigned char *)_750]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w6	// tmp409, _202, tmp410
	madd	w4, w7, w4, w0	// tmp413, tmp407, _200, tmp409
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w5, 3, 13	// tmp417, _205,,
	add	w0, w0, w5	// tmp418, tmp417, _205
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w4, w0, lsl 1	// tmp423, tmp413, tmp418,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp426, tmp423,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x8, x3]	// tmp426, MEM[(uchar *)_747 + ivtmp.227_756 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x3, x3, 1	// ivtmp.227, ivtmp.227,
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w0, [x13, 12]	//, coloredFrame_38(D)->cols
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, w3	// _213, ivtmp.227
	bgt	.L106		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x18, 72]	// MEM[(size_t * *)grayRows_57(D) + 72B], MEM[(size_t * *)grayRows_57(D) + 72B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x3, [x13, 72]	// coloredFrame_38(D)->step.p, coloredFrame_38(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x8, [x1]	// pretmp_743, *_109
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x4, [x3]	// *_139, *_139
	ldr	x10, [x18, 16]	// pretmp_739, MEM[(uchar * *)grayRows_57(D) + 16B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	lsl	x6, x8, 1	// _147, pretmp_743,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x13, 16]	// _138, coloredFrame_38(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	lsl	x4, x4, 1	// _142, *_139,
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, 0	// _213,
	ble	.L105		//,
	add	x1, x1, x4	// ivtmp.223, _138, _142
	add	x6, x10, x6	// _758, pretmp_739, _147
	mov	x3, 0	// ivtmp.221,
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w8, 54	// tmp433,
	mov	w7, 183	// tmp436,
	.p2align 5,,15
.L107:
	ldrb	w0, [x1, 1]	// _164, MEM[(const unsigned char *)_762 + 1B]
	ldrb	w4, [x1, 2]	// _162, MEM[(const unsigned char *)_762 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w5, [x1], 3	// _167, MEM[(const unsigned char *)_762]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w7	// tmp435, _164, tmp436
	madd	w4, w8, w4, w0	// tmp439, tmp433, _162, tmp435
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w5, 3, 13	// tmp443, _167,,
	add	w0, w0, w5	// tmp444, tmp443, _167
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w4, w0, lsl 1	// tmp449, tmp439, tmp444,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp452, tmp449,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x6, x3]	// tmp452, MEM[(uchar *)_758 + ivtmp.221_769 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x3, x3, 1	// ivtmp.221, ivtmp.221,
	ldr	w0, [x13, 12]	//, coloredFrame_38(D)->cols
	cmp	w0, w3	// coloredFrame_38(D)->cols, ivtmp.221
	bgt	.L107		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x18, 72]	// grayRows_57(D)->step.p, grayRows_57(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x10, [x18, 16]	// pretmp_739, grayRows_57(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x8, [x0]	// pretmp_743, *pretmp_735
.L105:
// sobel_filter.cpp:245:         int topSlot = y % 3;
	mov	w30, 43691	// tmp458,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mov	x17, 3	// ivtmp.216,
// sobel_filter.cpp:245:         int topSlot = y % 3;
	movk	w30, 0xaaaa, lsl 16	// tmp458,,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	mov	w15, 255	// tmp550,
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w20, 54	// tmp602,
	mov	w19, 183	// tmp603,
	.p2align 5,,15
.L114:
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	add	w16, w2, 1	// _8, y,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	add	w4, w2, 2	// _772, y,
// sobel_filter.cpp:245:         int topSlot = y % 3;
	umull	x1, w2, w30	// tmp457, y, tmp458
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sub	x5, x17, #3	// _771, ivtmp.216,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x7, [x21, 72]	// sobelFrame_53(D)->step.p, sobelFrame_53(D)->step.p
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	umull	x3, w4, w30	// tmp495, _772, tmp458
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	umull	x0, w16, w30	// tmp475, _8, tmp458
// sobel_filter.cpp:245:         int topSlot = y % 3;
	lsr	x1, x1, 33	// tmp456, tmp457,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x9, [x21, 16]	// _74, sobelFrame_53(D)->data
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	lsr	x3, x3, 33	// tmp494, tmp495,
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	lsr	x0, x0, 33	// tmp474, tmp475,
// sobel_filter.cpp:245:         int topSlot = y % 3;
	add	w1, w1, w1, lsl 1	// tmp462, tmp456, tmp456,
	sub	w6, w2, w1	// topSlot_65, y, tmp462
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	add	w1, w3, w3, lsl 1	// tmp500, tmp494, tmp494,
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	add	w0, w0, w0, lsl 1	// tmp480, tmp474, tmp474,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	sub	w4, w4, w1	// bottomSlot_67, _772, tmp500
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	sub	w3, w16, w0	// middleSlot_66, _8, tmp480
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sxtw	x6, w6	// _93, topSlot_65
	sxtw	x4, w4	// _44, bottomSlot_67
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mov	x1, 0	// ivtmp.201,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sxtw	x3, w3	// _87, middleSlot_66
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x7]	// *_72, *_72
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	madd	x4, x4, x8, x10	// _39, _44, pretmp_743, pretmp_739
	madd	x7, x6, x8, x10	// _95, _93, pretmp_743, pretmp_739
	madd	x3, x3, x8, x10	// _89, _87, pretmp_743, pretmp_739
	add	x8, x4, 2	// _778, _39,
	madd	x5, x5, x0, x9	// _777, _771, *_72, _74
	add	x12, x7, 2	// _781, _95,
	add	x11, x7, 1	// _782, _95,
	add	x10, x3, 2	// _780, _89,
	add	x9, x4, 1	// _779, _39,
	.p2align 5,,15
.L108:
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x11, x1]	// _446, MEM[(const uchar *)_782 + ivtmp.201_784 * 1]
	ldrb	w2, [x7, x1]	// _435, MEM[(const uchar *)_95 + ivtmp.201_784 * 1]
	ldrb	w26, [x12, x1]	// _457, MEM[(const uchar *)_781 + ivtmp.201_784 * 1]
	ldrb	w24, [x3, x1]	// _475, MEM[(const uchar *)_89 + ivtmp.201_784 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w23, w23, lsl 1	// tmp530, _446,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x10, x1]	// _497, MEM[(const uchar *)_780 + ivtmp.201_784 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w27, w26, w2	// _549, _457, _435
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x4, x1]	// _515, MEM[(const uchar *)_39 + ivtmp.201_784 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w23, w23, w2	// _548, tmp530, _435
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w24, w27, w24, lsl 1	// sumX, _549, _475,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x9, x1]	// _526, MEM[(const uchar *)_779 + ivtmp.201_784 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w24, w0, lsl 1	// sumX_500, sumX, _497,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w23, w23, w26	// _182, _548, _457
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x8, x1]	// _537, MEM[(const uchar *)_778 + ivtmp.201_784 * 1]
	sub	w0, w0, w25	// _550, sumX_500, _515
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w23, w23, w25	// sumY, _182, _515
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w24, w0	// sumX_540, _537, _550
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w23, w2, lsl 1	// sumY, sumY, _526,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	csneg	w0, w0, w0, pl	// _19, sumX_540, sumX_540,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w2, w2, w24	// sumY_543, sumY, _537
	csneg	w2, w2, w2, pl	// _20, sumY_543, sumY_543,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w2	// _21, _19, _20
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _21,
	csel	w0, w0, w15, le	// _21, _21, tmp550,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x5, x1]	// _21, MEM[(uchar *)_777 + ivtmp.201_784 * 1]
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	add	x1, x1, 1	// ivtmp.201, ivtmp.201,
	cmp	w14, w1	// newCols, ivtmp.201
	bgt	.L108		//,
// sobel_filter.cpp:285:         if (nextColorRow < coloredFrame.rows)
	ldr	w0, [x13, 8]	//, coloredFrame_38(D)->rows
	cmp	w0, w17	// coloredFrame_38(D)->rows, ivtmp.216
	bgt	.L109		//,
.L112:
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	add	x17, x17, 1	// ivtmp.216, ivtmp.216,
	cmp	w16, w22	// _8, newRows
	bge	.L136		//,
.L110:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x18, 72]	// grayRows_57(D)->step.p, grayRows_57(D)->step.p
	mov	w2, w16	// y, _8
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x10, [x18, 16]	// pretmp_739, grayRows_57(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x8, [x0]	// pretmp_743, *pretmp_741
	b	.L114		//
.L109:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [x13, 72]	// coloredFrame_38(D)->step.p, coloredFrame_38(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x18, 72]	// MEM[(size_t * *)grayRows_57(D) + 72B], MEM[(size_t * *)grayRows_57(D) + 72B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [x0]	// *_253, *_253
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x1]	// *_107, *_107
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w2, [x13, 12]	//, coloredFrame_38(D)->cols
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x0, x17, x0	// _256, ivtmp.216, *_253
	ldr	x5, [x18, 16]	// _106, MEM[(uchar * *)grayRows_57(D) + 16B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x6, x6, x1	// _261, _93, *_107
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x13, 16]	// _252, coloredFrame_38(D)->data
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w2, 0	// coloredFrame_38(D)->cols,
	ble	.L112		//,
	add	x1, x1, x0	// ivtmp.197, _252, _256
	add	x5, x5, x6	// _786, _106, _261
	mov	x2, 0	// ivtmp.195,
	.p2align 5,,15
.L113:
// sobel_filter.cpp:205:             grayscale_R * red +
	ldrb	w0, [x1, 1]	// _278, MEM[(const unsigned char *)_789 + 1B]
	ldrb	w3, [x1, 2]	// _276, MEM[(const unsigned char *)_789 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w4, [x1], 3	// _281, MEM[(const unsigned char *)_789]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w19	// tmp563, _278, tmp603
	madd	w3, w20, w3, w0	// tmp567, tmp602, _276, tmp563
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w4, 3, 13	// tmp571, _281,,
	add	w0, w0, w4	// tmp572, tmp571, _281
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w3, w0, lsl 1	// tmp577, tmp567, tmp572,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp580, tmp577,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x5, x2]	// tmp580, MEM[(uchar *)_786 + ivtmp.195_795 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x2, x2, 1	// ivtmp.195, ivtmp.195,
	ldr	w0, [x13, 12]	//, coloredFrame_38(D)->cols
	cmp	w0, w2	// coloredFrame_38(D)->cols, ivtmp.195
	bgt	.L113		//,
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	add	x17, x17, 1	// ivtmp.216, ivtmp.216,
	cmp	w16, w22	// _8, newRows
	blt	.L110		//,
.L136:
// sobel_filter.cpp:292: }
	ldr	x27, [sp, 80]	//,
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x21, x22, [sp, 32]	//,,
	ldp	x23, x24, [sp, 48]	//,,
	ldp	x25, x26, [sp, 64]	//,,
	ldp	x29, x30, [sp], 144	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret	
.L133:
	.cfi_restore_state
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	add	x20, sp, 112	// tmp306,,
	adrp	x1, .LC7	// tmp305,
	mov	x0, x20	//, tmp306
	add	x1, x1, :lo12:.LC7	//, tmp305,
.LEHB24:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE24:
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	adrp	x3, .LC2	// tmp308,
	adrp	x2, .LC11	// tmp310,
	mov	x1, x20	//, tmp306
	add	x3, x3, :lo12:.LC2	//, tmp308,
	add	x2, x2, :lo12:.LC11	//, tmp310,
	mov	w4, 222	//,
	mov	w0, -215	//,
.LEHB25:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE25:
.L102:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 128	// tmp358,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 86	// tmp359,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 112	// tmp357,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 104	//,,
	mov	x2, 0	//,
	mov	x0, x20	//, tmp357
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	stp	x4, x3, [sp, 104]	// tmp359, tmp358,
.LEHB26:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE26:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x4, .LC14	// tmp364,
	add	x4, x4, :lo12:.LC14	// tmp363, tmp364,
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [sp, 112]	// _131, MEM[(struct basic_string *)_788]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x1, [sp, 104]	// MEM[(long unsigned int *)_787], MEM[(long unsigned int *)_787]
	str	x1, [sp, 128]	// MEM[(long unsigned int *)_787], MEM[(struct basic_string *)_788].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x4]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp375,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	q29, [x4, 64]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"]
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	adrp	x2, .LC11	// tmp377,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q30, [x0]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],* _131
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp375,
	add	x2, x2, :lo12:.LC11	//, tmp377,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x4, 32]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],
	str	q29, [x0, 64]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)_131]
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	mov	x1, x20	//, tmp357
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	x4, [x4, 78]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"]
	str	x4, [x0, 78]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)_131]
	stp	q31, q30, [x0, 32]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	mov	w4, 234	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldp	x5, x6, [sp, 104]	// __dnew.5_135, MEM[(struct basic_string *)_788]._M_dataplus._M_p,
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 120]	// __dnew.5_135, MEM[(struct basic_string *)_788]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_137]
.LEHB27:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE27:
.L135:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	add	x20, sp, 112	// tmp322,,
	adrp	x1, .LC13	// tmp321,
	mov	x0, x20	//, tmp322
	add	x1, x1, :lo12:.LC13	//, tmp321,
.LEHB28:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE28:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	adrp	x3, .LC2	// tmp324,
	adrp	x2, .LC11	// tmp326,
	mov	x1, x20	//, tmp322
	add	x3, x3, :lo12:.LC2	//, tmp324,
	add	x2, x2, :lo12:.LC11	//, tmp326,
	mov	w4, 224	//,
	mov	w0, -215	//,
.LEHB29:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE29:
.L100:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 128	// tmp334,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 88	// tmp335,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 112	// tmp333,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	add	x1, sp, 104	//,,
	mov	x2, 0	//,
	mov	x0, x20	//, tmp333
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	stp	x4, x3, [sp, 104]	// tmp335, tmp334,
.LEHB30:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE30:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x4, .LC5	// tmp340,
	add	x4, x4, :lo12:.LC5	// tmp339, tmp340,
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x0, [sp, 112]	// _119, MEM[(struct basic_string *)_788]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x1, [sp, 104]	// MEM[(long unsigned int *)_787], MEM[(long unsigned int *)_787]
	str	x1, [sp, 128]	// MEM[(long unsigned int *)_787], MEM[(struct basic_string *)_788].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x4]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp351,
	adrp	x2, .LC11	// tmp353,
	add	x3, x3, :lo12:.LC2	//, tmp351,
	add	x2, x2, :lo12:.LC11	//, tmp353,
	mov	x1, x20	//, tmp333
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q30, [x0]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],* _119
	ldr	q31, [x4, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	ldp	q30, q29, [x4, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
	ldr	x4, [x4, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	str	x4, [x0, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_119]
	stp	q30, q29, [x0, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w4, 230	//,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	str	q31, [x0, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_119]
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w0, -215	//,
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldp	x5, x6, [sp, 104]	// __dnew.5_123, MEM[(struct basic_string *)_788]._M_dataplus._M_p,
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 120]	// __dnew.5_123, MEM[(struct basic_string *)_788]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_125]
.LEHB31:
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE31:
.L134:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	add	x20, sp, 112	// tmp314,,
	adrp	x1, .LC12	// tmp313,
	mov	x0, x20	//, tmp314
	add	x1, x1, :lo12:.LC12	//, tmp313,
.LEHB32:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE32:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	adrp	x3, .LC2	// tmp316,
	adrp	x2, .LC11	// tmp318,
	mov	x1, x20	//, tmp314
	add	x3, x3, :lo12:.LC2	//, tmp316,
	add	x2, x2, :lo12:.LC11	//, tmp318,
	mov	w4, 223	//,
	mov	w0, -215	//,
.LEHB33:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE33:
.L120:
.L132:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x19, x0	// tmp610,
	mov	x0, x20	//, tmp314
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp587
.LEHB34:
	bl	_Unwind_Resume		//
.LEHE34:
.L124:
	b	.L132		//
.L122:
	b	.L132		//
.L121:
	b	.L132		//
.L123:
	b	.L132		//
	.cfi_endproc
.LFE13767:
	.section	.gcc_except_table
.LLSDA13767:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13767-.LLSDACSB13767
.LLSDACSB13767:
	.uleb128 .LEHB24-.LFB13767
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB25-.LFB13767
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L120-.LFB13767
	.uleb128 0
	.uleb128 .LEHB26-.LFB13767
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB27-.LFB13767
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L124-.LFB13767
	.uleb128 0
	.uleb128 .LEHB28-.LFB13767
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB29-.LFB13767
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L122-.LFB13767
	.uleb128 0
	.uleb128 .LEHB30-.LFB13767
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB31-.LFB13767
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L123-.LFB13767
	.uleb128 0
	.uleb128 .LEHB32-.LFB13767
	.uleb128 .LEHE32-.LEHB32
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB33-.LFB13767
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L121-.LFB13767
	.uleb128 0
	.uleb128 .LEHB34-.LFB13767
	.uleb128 .LEHE34-.LEHB34
	.uleb128 0
	.uleb128 0
.LLSDACSE13767:
	.text
	.size	_Z18streamColorToSobelRKN2cv3MatERS0_S3_, .-_Z18streamColorToSobelRKN2cv3MatERS0_S3_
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
