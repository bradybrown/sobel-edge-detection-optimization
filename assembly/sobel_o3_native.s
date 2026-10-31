	.arch armv8-a+crc
	.file	"sobel_filter.cpp"
// GNU C++17 (Debian 14.2.0-19) version 14.2.0 (aarch64-linux-gnu)
//	compiled by GNU C version 14.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.27-GMP

// warning: MPFR header version 4.2.1 differs from library version 4.2.2.
// GGC heuristics: --param ggc-min-expand=91 --param ggc-min-heapsize=115922
// options passed: -mlittle-endian -mabi=lp64 -mcpu=cortex-a72+crc -O3 -std=c++17 -fasynchronous-unwind-tables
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
	.p2align 4,,15
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1:
.LFB18458:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!	//,,,
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp	//,
	stp	x21, x22, [sp, 32]	//,,
	.cfi_offset 21, -32
	.cfi_offset 22, -24
// /usr/include/c++/14/bits/basic_string.h:235: 	return std::pointer_traits<pointer>::pointer_to(*_M_local_buf);
	add	x22, x0, 16	// _2, this,
// /usr/include/c++/14/bits/basic_string.h:646:       basic_string(const _CharT* __s, const _Alloc& __a = _Alloc())
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 19, -48
	.cfi_offset 20, -40
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	str	x22, [x0]	// _2, MEM[(struct _Alloc_hider *)this_1(D)]._M_p
// /usr/include/c++/14/bits/basic_string.h:650: 	if (__s == 0)
	cbz	x1, .L13	// __s,
	mov	x20, x0	// this, tmp117
// /usr/include/c++/14/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	mov	x0, x1	//, __s
	mov	x21, x1	// __s, tmp118
	bl	strlen		//
// /usr/include/c++/14/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	x0, 15	// _4,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	str	x0, [sp, 56]	// _4, __dnew
// /usr/include/c++/14/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	mov	x19, x0	// _4, tmp119
// /usr/include/c++/14/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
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
	mov	x2, 0	//,
	mov	x0, x20	//, this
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
// /usr/include/c++/14/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	ldr	x19, [sp, 56]	// _4, __dnew
// /usr/include/c++/14/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	ldr	x22, [x20]	// _2, MEM[(const struct basic_string *)this_1(D)]._M_dataplus._M_p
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
	.p2align 4,,15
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
	mov	x29, sp	//,
	mov	x9, x0	// frame, tmp302
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 19, -64
	.cfi_offset 20, -56
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x0]	//, frame_31(D)->flags
// sobel_filter.cpp:36:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	tst	x0, 4095	// frame_31(D)->flags,
	bne	.L33		//,
// sobel_filter.cpp:40:     int newCols = frame.cols - 2;
	ldp	w13, w10, [x9, 8]	// frame_31(D)->rows, frame_31(D)->cols,
// sobel_filter.cpp:39:     int newRows = frame.rows - 2;
	sub	w13, w13, #2	// newRows, frame_31(D)->rows,
// sobel_filter.cpp:40:     int newCols = frame.cols - 2;
	sub	w10, w10, #2	// newCols, frame_31(D)->cols,
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	cmp	w13, 0	// newRows,
	ccmp	w10, 0, 4, gt	// newCols,,,
	ble	.L34		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x1]	//, MEM[(const struct Mat *)sobelFrame_43(D)].flags
	mov	x8, x1	// sobelFrame, tmp303
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	tst	x0, 4095	// MEM[(const struct Mat *)sobelFrame_43(D)].flags,
	bne	.L18		//,
	ldr	w0, [x1, 8]	//, sobelFrame_43(D)->rows
	cmp	w0, w13	// sobelFrame_43(D)->rows, newRows
	bne	.L18		//,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	w0, [x1, 12]	//, sobelFrame_43(D)->cols
	mov	x12, 0	// ivtmp.125,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	mov	w11, 255	// tmp294,
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	cmp	w0, w10	// sobelFrame_43(D)->cols, newCols
	bne	.L18		//,
	.p2align 3,,7
.L19:
	mov	x7, x12	// ivtmp.125, ivtmp.125
// sobel_filter.cpp:35: void applySobel(const cv::Mat &frame, cv::Mat &sobelFrame) {
	mov	x4, 0	// ivtmp.119,
	add	x12, x12, 1	// ivtmp.125, ivtmp.125,
	.p2align 3,,7
.L20:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x1, [x9, 72]	// frame_31(D)->step.p, frame_31(D)->step.p
	add	x15, x4, 2	// _350, ivtmp.119,
	mov	x6, x4	// ivtmp.119, ivtmp.119
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x0, [x9, 16]	// _161, frame_31(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x8, 72]	// sobelFrame_43(D)->step.p, sobelFrame_43(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x1, [x1]	// _163, *_162
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x16, x0, x4	// tmp248, _161, ivtmp.119
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	ldr	x3, [x8, 16]	// sobelFrame_43(D)->data, sobelFrame_43(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x14, [x2]	// *_62, *_62
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	mul	x5, x1, x7	// _165, _163, ivtmp.125
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x2, x0, x5	// tmp244, _161, _165
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x5, x1, x5	// _213, _163, _165
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w18, [x2, x4]	// _170, *_168
	add	x4, x4, 1	// ivtmp.119, ivtmp.119,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x1, x1, x5	// _261, _163, _213
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x19, x0, x5	// tmp257, _161, _213
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	madd	x14, x7, x14, x3	// tmp280, ivtmp.125, *_62, sobelFrame_43(D)->data
// sobel_filter.cpp:55:                     uchar pixel = frame.at<uchar>(y + dy, x + dx);
	add	x3, x0, x1	// tmp270, _161, _261
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w17, [x2, x15]	// _194, *_192
	ldrb	w2, [x2, x4]	// _182, *_180
	ldrb	w5, [x16, x5]	// _218, *_216
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w30, w17, w18	// _302, _194, _170
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x19, x15]	// _242, *_240
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp267, _182,
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w16, [x16, x1]	// _266, *_264
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w5, w30, w5, lsl 1	// sumX, _302, _218,
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w18	// _301, tmp267, _170
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w1, [x3, x4]	// _278, *_276
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w17	// _83, _301, _194
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w5, w0, lsl 1	// sumX_245, sumX, _242,
// sobel_filter.cpp:56:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w3, [x3, x15]	// _290, *_288
// sobel_filter.cpp:57:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w16	// sumY, _83, _266
	sub	w0, w0, w16	// _303, sumX_245, _266
	add	w1, w2, w1, lsl 1	// sumY, sumY, _278,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w3, w0	// sumX_293, _290, _303
	csneg	w0, w0, w0, pl	// _15, sumX_293, sumX_293,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w1, w1, w3	// sumY_296, sumY, _290
	csneg	w1, w1, w1, pl	// _16, sumY_296, sumY_296,
// sobel_filter.cpp:61:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w1	// _17, _15, _16
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _17,
	csel	w0, w0, w11, le	// _17, _17, tmp294,
// sobel_filter.cpp:64:             sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
	strb	w0, [x14, x6]	// _17, *_68
// sobel_filter.cpp:48:         for (int x = 0; x < newCols; x++) {
	cmp	w10, w4	// newCols, ivtmp.119
	bgt	.L20		//,
// sobel_filter.cpp:47:     for (int y = 0; y < newRows; y++) {
	cmp	w13, w12	// newRows, ivtmp.125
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
	add	x1, x1, :lo12:.LC1	//, tmp196,
	mov	x0, x20	//, tmp197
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
	mov	x2, 0	//,
	add	x1, sp, 40	//,,
	mov	x0, x20	//, tmp221
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 40]	// tmp223, tmp222,
.LEHB2:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE2:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x5, .LC5	// tmp228,
	add	x5, x5, :lo12:.LC5	// tmp227, tmp228,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x7, [sp, 40]	// __dnew, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x6, x0	// _80, tmp304
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp239,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q28, [x5]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x2, .LC3	// tmp241,
	mov	x1, x20	//, tmp221
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x6, [sp, 48]	// _80, MEM[(struct basic_string *)_347]._M_dataplus._M_p
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp239,
	add	x2, x2, :lo12:.LC3	//, tmp241,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q30, q29, [x5, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w4, 43	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x7, [sp, 64]	// __dnew, MEM[(struct basic_string *)_347].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q28, [x6]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],* _80
	ldr	q31, [x5, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	stp	q30, q29, [x6, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
	ldr	x5, [x5, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	str	q31, [x6, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_80]
	str	x5, [x6, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_80]
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x5, [sp, 48]	// MEM[(struct basic_string *)_347]._M_dataplus._M_p, MEM[(struct basic_string *)_347]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x7, [sp, 56]	// __dnew, MEM[(struct basic_string *)_347]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x5, x7]	//, MEM[(char_type &)_86]
.LEHB3:
// sobel_filter.cpp:43:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE3:
.L34:
// sobel_filter.cpp:42:     CV_Assert(newRows > 0 && newCols > 0);
	add	x20, sp, 48	// tmp211,,
	adrp	x1, .LC4	// tmp210,
	add	x1, x1, :lo12:.LC4	//, tmp210,
	mov	x0, x20	//, tmp211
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
	.p2align 4,,15
	.global	_Z13applySobelPtrRKN2cv3MatERS0_
	.type	_Z13applySobelPtrRKN2cv3MatERS0_, %function
_Z13applySobelPtrRKN2cv3MatERS0_:
.LFB13763:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13763
	stp	x29, x30, [sp, -144]!	//,,,
	.cfi_def_cfa_offset 144
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	mov	x29, sp	//,
	mov	x11, x0	// frame, tmp1112
	stp	x19, x20, [sp, 16]	//,,
	stp	x21, x22, [sp, 32]	//,,
	stp	x23, x24, [sp, 48]	//,,
	stp	x25, x26, [sp, 64]	//,,
	stp	x27, x28, [sp, 80]	//,,
	.cfi_offset 19, -128
	.cfi_offset 20, -120
	.cfi_offset 21, -112
	.cfi_offset 22, -104
	.cfi_offset 23, -96
	.cfi_offset 24, -88
	.cfi_offset 25, -80
	.cfi_offset 26, -72
	.cfi_offset 27, -64
	.cfi_offset 28, -56
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x0]	//, frame_36(D)->flags
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	tst	x0, 4095	// frame_36(D)->flags,
	bne	.L71		//,
// sobel_filter.cpp:78:     int newCols = frame.cols - 2;
	ldp	w30, w13, [x11, 8]	// frame_36(D)->rows, _2,
// sobel_filter.cpp:77:     int newRows = frame.rows - 2;
	sub	w30, w30, #2	// newRows, frame_36(D)->rows,
// sobel_filter.cpp:78:     int newCols = frame.cols - 2;
	sub	w9, w13, #2	// newCols, _2,
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	cmp	w30, 0	// newRows,
	ccmp	w9, 0, 4, gt	// newCols,,,
	ble	.L72		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x1]	//, MEM[(const struct Mat *)sobelFrame_45(D)].flags
	mov	x12, x1	// sobelFrame, tmp1113
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	tst	x0, 4095	// MEM[(const struct Mat *)sobelFrame_45(D)].flags,
	bne	.L38		//,
	ldr	w0, [x1, 8]	//, sobelFrame_45(D)->rows
	cmp	w0, w30	// sobelFrame_45(D)->rows, newRows
	bne	.L38		//,
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	w0, [x1, 12]	//, sobelFrame_45(D)->cols
	mov	x8, 0	// ivtmp.330,
	cmp	w0, w9	// sobelFrame_45(D)->cols, newCols
	bne	.L38		//,
	movi	v31.4s, 0	//
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	movi	v30.8h, 0xff	//
	and	w19, w9, 15	// niters.215, newCols,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	movi	v29.16b, 0x2	//
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	mov	w10, 255	// tmp1102,
	sub	w21, w19, #1	// _940, niters.215,
	and	x7, x9, 4294967280	// _3135, newCols,
	and	w18, w9, -16	// niters_vector_mult_vf.138, newCols,
	mov	w20, w19	// _720, niters.215
	.p2align 3,,7
.L48:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x2, [x11, 72]	// frame_36(D)->step.p, frame_36(D)->step.p
	cmp	w13, 9	// _2,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x12, 72]	// sobelFrame_45(D)->step.p, sobelFrame_45(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x11, 16]	// _69, frame_36(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x15, [x2]	// _71, *_70
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x17, [x0]	// *_75, *_75
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x22, [x12, 16]	// _74, sobelFrame_45(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x26, x15, x8	// _72, _71, ivtmp.330
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x17, x8, x17	// _78, ivtmp.330, *_75
	add	x8, x8, 1	// ivtmp.330, ivtmp.330,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x25, x15, x26	// _67, _71, _72
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x3, x1, x26	// _73, _69, _72
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x15, x25, x15	// _47, _67, _71
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	add	x5, x1, x25	// _68, _69, _67
	add	x2, x1, x15	// _46, _69, _47
	ble	.L52		//,
	add	x0, x25, 1	// _596, _67,
	add	x6, x22, x17	// _3140, _74, _78
	add	x0, x1, x0	// _597, _69, _596
	add	x4, x15, 1	// _589, _47,
	sub	x0, x6, x0	// _598, _3140, _597
	add	x4, x1, x4	// _590, _69, _589
	add	x14, x26, 1	// _603, _72,
	cmp	x0, 16	// _598,
	add	x14, x1, x14	// _604, _69, _603
	sub	x0, x6, x4	// _591, _3140, _590
	ccmp	x0, 16, 0, hi	// _591,,,
	sub	x0, x6, x14	// _605, _3140, _604
	ccmp	x0, 16, 0, hi	// _605,,,
	bls	.L53		//,
	cmp	w13, 17	// _2,
	ble	.L54		//,
	add	x24, x26, 2	// _754, _72,
	add	x23, x25, 2	// _790, _67,
	add	x16, x15, 2	// _836, _47,
	mov	x0, 0	// ivtmp.310,
	add	x24, x1, x24	// vectp.154, _69, _754
	add	x23, x1, x23	// vectp.173, _69, _790
	add	x16, x1, x16	// vectp.197, _69, _836
	.p2align 3,,7
.L42:
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	q6, [x4, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_590 + ivtmp.310_3138 * 1]
	ldr	q5, [x14, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_604 + ivtmp.310_3138 * 1]
	ldr	q4, [x23, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)vectp.173_789 + ivtmp.310_3138 * 1]
	ldr	q21, [x2, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_46 + ivtmp.310_3138 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	umull	v1.8h, v6.8b, v29.8b	//,,
	umull2	v6.8h, v6.16b, v29.16b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	q3, [x5, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_68 + ivtmp.310_3138 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	zip1	v17.16b, v5.16b, v31.16b	//,,
	zip2	v5.16b, v5.16b, v31.16b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	q19, [x16, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)vectp.197_835 + ivtmp.310_3138 * 1]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	umull	v0.8h, v4.8b, v29.8b	//,,
	umull2	v4.8h, v4.16b, v29.16b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	q28, [x3, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_73 + ivtmp.310_3138 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	v17.8h, v17.8h	//,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw	v1.8h, v1.8h, v21.8b	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	v5.8h, v5.8h	//,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw2	v6.8h, v6.8h, v21.16b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	q26, [x24, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)vectp.154_753 + ivtmp.310_3138 * 1]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	zip1	v7.16b, v3.16b, v31.16b	//,,
	zip2	v3.16b, v3.16b, v31.16b	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	shl	v17.8h, v17.8h, 1	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw	v1.8h, v1.8h, v19.8b	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	shl	v5.8h, v5.8h, 1	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw2	v6.8h, v6.8h, v19.16b	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	neg	v7.8h, v7.8h	//,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	uaddw	v0.8h, v0.8h, v19.8b	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	neg	v3.8h, v3.8h	//,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	uaddw2	v4.8h, v4.8h, v19.16b	//,,
	usubl	v25.8h, v26.8b, v28.8b	//,,
	usubl2	v24.8h, v26.16b, v28.16b	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	v17.8h, v1.8h, v17.8h	//,,
	add	v5.8h, v6.8h, v5.8h	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	shl	v7.8h, v7.8h, 1	//,,
	shl	v3.8h, v3.8h, 1	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	v0.8h, v0.8h, v25.8h	//,,
	add	v4.8h, v4.8h, v24.8h	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	usubw	v17.8h, v17.8h, v28.8b	//,,
	usubw2	v5.8h, v5.8h, v28.16b	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	v7.8h, v0.8h, v7.8h	//,,
	add	v3.8h, v4.8h, v3.8h	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	usubw	v17.8h, v17.8h, v26.8b	//,,
	usubw2	v5.8h, v5.8h, v26.16b	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	usubw	v7.8h, v7.8h, v21.8b	//,,
	usubw2	v3.8h, v3.8h, v21.16b	//,,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v17.8h, v17.8h	//,
	abs	v5.8h, v5.8h	//,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v7.8h, v7.8h	//,
	abs	v3.8h, v3.8h	//,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	v7.8h, v17.8h, v7.8h	//,,
	add	v3.8h, v5.8h, v3.8h	//,,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	umin	v7.8h, v7.8h, v30.8h	//,,
	umin	v3.8h, v3.8h, v30.8h	//,,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	uzp1	v3.16b, v7.16b, v3.16b	//,,
	str	q3, [x6, x0]	//, MEM <vector(16) unsigned char> [(uchar *)_588 + ivtmp.310_3138 * 1]
	add	x0, x0, 16	// ivtmp.310, ivtmp.310,
	cmp	x7, x0	// _3135, ivtmp.310
	bne	.L42		//,
	mov	w16, w18	// niters_vector_mult_vf.138, niters_vector_mult_vf.138
	mov	w4, w18	// tmp.218, niters_vector_mult_vf.138
	cbz	w20, .L47	// _720,
	cmp	w21, 6	// _940,
	mov	w0, w19	// niters.215, niters.215
	bls	.L44		//,
.L41:
	uxtw	x14, w16	// _948, niters_vector_mult_vf.138
	tst	x0, 7	// niters.215,
	and	w0, w0, -8	// niters_vector_mult_vf.217_944, niters.215,
	add	x26, x26, x14	// _949, _72, _948
	add	x15, x15, x14	// _1010, _47, _948
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	x24, x1, x26	// tmp785, _69, _949
	add	x23, x1, x15	// tmp788, _69, _1010
	ldr	d16, [x1, x26]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.220_947]
	add	x25, x25, x14	// _983, _67, _948
	add	w4, w4, w0	// tmp.218, tmp.218, niters_vector_mult_vf.217_944
	add	x0, x1, x25	// tmp816, _69, _983
	ldr	d2, [x24, 1]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.224_954]
	ldr	d27, [x23, 2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.278_1034]
	ldr	d20, [x1, x15]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.260_1008]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	zip1	v2.16b, v2.16b, v31.16b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	d0, [x1, x25]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.242_981]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	usubl	v1.8h, v27.8b, v16.8b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	d18, [x24, 2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.233_968]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	v2.8h, v2.8h	//,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	d22, [x23, 1]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.270_1021]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	zip1	v0.16b, v0.16b, v31.16b	//,,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	ldr	d23, [x0, 2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.252_995]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw	v1.8h, v1.8h, v20.8b	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	shl	v2.8h, v2.8h, 1	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	neg	v0.8h, v0.8h	//,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	ushll	v22.8h, v22.8b, 1	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	v1.8h, v2.8h, v1.8h	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ushll	v23.8h, v23.8b, 1	//,,
	shl	v0.8h, v0.8h, 1	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	usubw	v1.8h, v1.8h, v18.8b	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	usubl	v18.8h, v18.8b, v16.8b	//,,
	add	v18.8h, v0.8h, v18.8h	//,,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	v22.8h, v1.8h, v22.8h	//,,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	usubw	v18.8h, v18.8h, v20.8b	//,,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v22.8h, v22.8h	//,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	uaddw	v18.8h, v18.8h, v27.8b	//,,
	add	v23.8h, v18.8h, v23.8h	//,,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v23.8h, v23.8h	//,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	v23.8h, v22.8h, v23.8h	//,,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	umin	v23.8h, v23.8h, v30.8h	//,,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	xtn	v23.8b, v23.8h	//,
	str	d23, [x6, w16, uxtw]	//, MEM <vector(8) unsigned char> [(uchar *)vectp.295_1056]
	beq	.L47		//,
.L44:
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w1, w4, 2	// _751, tmp.218,
	add	w14, w4, 1	// _161, tmp.218,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w15, [x3, w4, sxtw]	// _160, *_152
	ldrb	w25, [x3, w1, sxtw]	// _172, *_266
	ldrb	w16, [x3, w14, sxtw]	// _745, *_163
	ldrb	w23, [x5, w4, sxtw]	// _763, *_175
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w26, w25, w15	// _173, _172, _160
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w1, sxtw]	// _191, *_769
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w16, w16, lsl 1	// tmp839, _745,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x2, w4, sxtw]	// _195, *_779
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w23, w26, w23, lsl 1	// sumX, _173, _763,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w16, w16, w15	// _169, tmp839, _160
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w15, [x2, w14, sxtw]	// _214, *_196
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w16, w16, w25	// _174, _169, _172
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w23, w0, lsl 1	// sumX_193, sumX, _191,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x2, w1, sxtw]	// _218, *_801
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w16, w16, w24	// sumY, _174, _195
	sub	w0, w0, w24	// _787, sumX_193, _195
	add	w15, w16, w15, lsl 1	// sumY, sumY, _214,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w23, w0	// sumX_231, _218, _787
	csneg	w0, w0, w0, pl	// _233, sumX_231, sumX_231,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w15, w15, w23	// sumY_232, sumY, _218
	csneg	w15, w15, w15, pl	// _813, sumY_232, sumY_232,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w15	// _814, _233, _813
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _814,
	csel	w0, w0, w10, le	// _814, _814, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w4, sxtw]	// _814, *_820
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	cmp	w9, w14	// newCols, _161
	ble	.L47		//,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w15, w4, 3	// _20, tmp.218,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x3, w14, sxtw]	// _250, *_163
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	sxtw	x16, w15	// _32, _20
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x3, w15, sxtw]	// _23, *_53
	ldrb	w24, [x3, w1, sxtw]	// _261, *_266
	ldrb	w23, [x5, w14, sxtw]	// _672, *_670
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w28, w27, w25	// _667, _23, _250
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w15, sxtw]	// _677, *_675
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w24, w24, lsl 1	// tmp871, _261,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w26, [x2, w14, sxtw]	// _680, *_196
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w23, w28, w23, lsl 1	// sumX, _667, _672,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w24, w24, w25	// _19, tmp871, _250
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x2, w1, sxtw]	// _977, *_801
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w24, w24, w27	// _669, _19, _23
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w23, w0, lsl 1	// sumX_678, sumX, _677,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x2, w15, sxtw]	// _688, *_686
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w24, w24, w26	// sumY, _669, _680
	sub	w0, w0, w26	// _681, sumX_678, _680
	add	w25, w24, w25, lsl 1	// sumY, sumY, _977,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w23	// sumX_689, _681, _688
	csneg	w0, w0, w0, pl	// _690, sumX_689, sumX_689,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w23, w23, w25	// sumY_990, _688, sumY
	csneg	w23, w23, w23, pl	// _994, sumY_990, sumY_990,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w23	// _691, _690, _994
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _691,
	csel	w0, w0, w10, le	// _691, _691, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w14, sxtw]	// _691, *_694
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	cmp	w9, w1	// newCols, _751
	ble	.L47		//,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x3, w15, sxtw]	// _704, *_53
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w14, w4, 4	// _706, tmp.218,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x3, w14, sxtw]	// _710, *_708
	ldrb	w0, [x3, w1, sxtw]	// _700, *_266
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w25, w25, lsl 1	// tmp903, _704,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x5, w1, sxtw]	// _715, *_769
	ldrb	w26, [x2, w1, sxtw]	// _970, *_801
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w25, w25, w0	// _1033, tmp903, _700
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w0, w23, w0	// _711, _710, _700
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w25, w25, w23	// _712, _1033, _710
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x5, w14, sxtw]	// _934, *_718
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w27, w0, w24, lsl 1	// sumX, _711, _715,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x2, w15, sxtw]	// _1003, *_686
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w25, w25, w26	// sumY, _712, _970
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x2, w14, sxtw]	// _1035, *_1023
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w23, w27, w23, lsl 1	// sumX_956, sumX, _934,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w0, w25, w0, lsl 1	// sumY, sumY, _1003,
	sub	w23, w23, w26	// _982, sumX_956, _970
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w24	// sumY_1053, sumY, _1035
	csneg	w0, w0, w0, pl	// _965, sumY_1053, sumY_1053,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w23, w23, w24	// sumX_1036, _982, _1035
	csneg	w23, w23, w23, pl	// _1057, sumX_1036, sumX_1036,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w23	// _978, _965, _1057
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _978,
	csel	w0, w0, w10, le	// _978, _978, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w1, sxtw]	// _978, *_1005
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	cmp	w15, w9	// _20, newCols
	bge	.L47		//,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x3, w14, sxtw]	// _579, *_708
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w1, w4, 5	// _576, tmp.218,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	add	x16, x22, x16	// tmp940, _74, _32
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x3, w15, sxtw]	// _584, *_53
	ldrb	w26, [x3, w1, sxtw]	// _572, *_574
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w22, w0, lsl 1	// tmp935, _579,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x5, w15, sxtw]	// _567, *_675
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w22, w22, w24	// _577, tmp935, _584
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x2, w15, sxtw]	// _557, *_686
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w24, w26, w24	// _571, _572, _584
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w22, w22, w26	// _570, _577, _572
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x2, w14, sxtw]	// _552, *_1023
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w25, w24, w25, lsl 1	// sumX, _571, _567,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x5, w1, sxtw]	// _562, *_564
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w22, w22, w23	// sumY, _570, _557
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w15, [x2, w1, sxtw]	// _547, *_549
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w0, w22, w0, lsl 1	// sumY, sumY, _552,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w22, w25, w24, lsl 1	// sumX_560, sumX, _562,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w15, w0	// sumY_545, _547, sumY
	sub	w22, w22, w23	// _556, sumX_560, _557
	csneg	w0, w0, w0, pl	// _543, sumY_545, sumY_545,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w15, w15, w22	// sumX_546, _547, _556
	csneg	w15, w15, w15, pl	// _544, sumX_546, sumX_546,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w15	// _542, _543, _544
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _542,
	csel	w0, w0, w10, le	// _542, _542, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x16, x17]	// _542, *_539
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	cmp	w9, w14	// newCols, _706
	ble	.L47		//,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w15, w4, 6	// _523, tmp.218,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w16, [x3, w14, sxtw]	// _531, *_708
	ldrb	w24, [x3, w15, sxtw]	// _519, *_521
	ldrb	w17, [x3, w1, sxtw]	// _526, *_574
	ldrb	w22, [x5, w14, sxtw]	// _514, *_718
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w25, w24, w16	// _518, _519, _531
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w15, sxtw]	// _742, *_511
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w17, w17, lsl 1	// tmp967, _526,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x2, w14, sxtw]	// _747, *_1023
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w22, w25, w22, lsl 1	// sumX, _518, _514,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w17, w17, w16	// _524, tmp967, _531
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w16, [x2, w1, sxtw]	// _782, *_549
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w17, w17, w24	// _517, _524, _519
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w22, w0, lsl 1	// sumX_794, sumX, _742,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w22, [x2, w15, sxtw]	// _809, *_797
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w17, w17, w23	// sumY, _517, _747
	sub	w0, w0, w23	// _748, sumX_794, _747
	add	w16, w17, w16, lsl 1	// sumY, sumY, _782,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w22	// sumX_810, _748, _809
	csneg	w0, w0, w0, pl	// _816, sumX_810, sumX_810,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w16, w16, w22	// sumY_815, sumY, _809
	csneg	w16, w16, w16, pl	// _829, sumY_815, sumY_815,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w16	// _830, _816, _829
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _830,
	csel	w0, w0, w10, le	// _830, _830, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w14, sxtw]	// _830, *_848
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	cmp	w9, w1	// newCols, _576
	ble	.L47		//,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w16, w4, 7	// _225, tmp.218,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w14, [x3, w1, sxtw]	// _212, *_574
	ldrb	w24, [x3, w16, sxtw]	// _229, *_227
	ldrb	w17, [x3, w15, sxtw]	// _222, *_521
	ldrb	w22, [x5, w1, sxtw]	// _237, *_564
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w25, w24, w14	// _230, _229, _212
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w16, sxtw]	// _246, *_241
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w17, w17, lsl 1	// tmp1000, _222,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w23, [x2, w1, sxtw]	// _256, *_549
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w22, w25, w22, lsl 1	// sumX, _230, _237,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w17, w17, w14	// _224, tmp1000, _212
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w14, [x2, w15, sxtw]	// _263, *_797
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w17, w17, w24	// _234, _224, _229
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w22, w0, lsl 1	// sumX_248, sumX, _246,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w22, [x2, w16, sxtw]	// _271, *_269
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w17, w17, w23	// sumY, _234, _256
	sub	w0, w0, w23	// _257, sumX_248, _256
	add	w14, w17, w14, lsl 1	// sumY, sumY, _263,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w22	// sumX_274, _257, _271
	csneg	w0, w0, w0, pl	// _272, sumX_274, sumX_274,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w14, w14, w22	// sumY_273, sumY, _271
	csneg	w14, w14, w14, pl	// _275, sumY_273, sumY_273,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w14	// _276, _272, _275
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _276,
	csel	w0, w0, w10, le	// _276, _276, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w1, sxtw]	// _276, *_279
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	cmp	w9, w15	// newCols, _523
	ble	.L47		//,
// sobel_filter.cpp:105:                     uchar pixel = inputPtr[x + dx];
	add	w4, w4, 8	// _893, tmp.218,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w22, [x3, w15, sxtw]	// _885, *_521
	ldrb	w17, [x3, w4, sxtw]	// _897, *_895
	ldrb	w1, [x5, w15, sxtw]	// _902, *_511
	ldrb	w3, [x3, w16, sxtw]	// _890, *_227
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w23, w17, w22	// _898, _897, _885
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w4, sxtw]	// _907, *_905
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w5, w23, w1, lsl 1	// sumX, _898, _902,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w14, [x2, w15, sxtw]	// _912, *_797
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w3, w3, lsl 1	// tmp1033, _890,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w1, [x2, w16, sxtw]	// _917, *_269
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w3, w3, w22	// _892, tmp1033, _885
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w5, w0, lsl 1	// sumX_909, sumX, _907,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w4, [x2, w4, sxtw]	// _922, *_920
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w3, w3, w17	// _899, _892, _897
	add	w2, w3, w14	// sumY, _899, _912
	sub	w0, w0, w14	// _913, sumX_909, _912
	add	w1, w2, w1, lsl 1	// sumY, sumY, _917,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w4	// sumX_923, _913, _922
	csneg	w0, w0, w0, pl	// _925, sumX_923, sumX_923,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w1, w1, w4	// sumY_924, sumY, _922
	csneg	w1, w1, w1, pl	// _926, sumY_924, sumY_924,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w1	// _927, _925, _926
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _927,
	csel	w0, w0, w10, le	// _927, _927, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w15, sxtw]	// _927, *_930
.L47:
// sobel_filter.cpp:85:     for (int y = 0; y < newRows; y++) {
	cmp	w30, w8	// newRows, ivtmp.330
	bgt	.L48		//,
// sobel_filter.cpp:121: }
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x21, x22, [sp, 32]	//,,
	ldp	x23, x24, [sp, 48]	//,,
	ldp	x25, x26, [sp, 64]	//,,
	ldp	x27, x28, [sp, 80]	//,,
	ldp	x29, x30, [sp], 144	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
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
.L52:
	.cfi_restore_state
	add	x6, x22, x17	// _3140, _74, _78
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mov	x1, 0	// ivtmp.300,
.L40:
	add	x22, x3, 2	// _3144, _73,
	add	x17, x5, 2	// _3143, _68,
	add	x16, x3, 1	// _3145, _73,
	add	x15, x2, 1	// _3142, _46,
	add	x14, x2, 2	// _3141, _46,
	.p2align 3,,7
.L46:
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w4, [x3, x1]	// _614, MEM[(const uchar *)_73 + ivtmp.300_3147 * 1]
	ldrb	w26, [x22, x1]	// _626, MEM[(const uchar *)_3144 + ivtmp.300_3147 * 1]
	ldrb	w23, [x16, x1]	// _619, MEM[(const uchar *)_3145 + ivtmp.300_3147 * 1]
	ldrb	w24, [x5, x1]	// _631, MEM[(const uchar *)_68 + ivtmp.300_3147 * 1]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w27, w26, w4	// _627, _626, _614
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x17, x1]	// _636, MEM[(const uchar *)_3143 + ivtmp.300_3147 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w23, w23, lsl 1	// tmp1068, _619,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x2, x1]	// _641, MEM[(const uchar *)_46 + ivtmp.300_3147 * 1]
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w24, w27, w24, lsl 1	// sumX, _627, _631,
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w23, w23, w4	// _621, tmp1068, _614
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w4, [x15, x1]	// _646, MEM[(const uchar *)_3142 + ivtmp.300_3147 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w23, w23, w26	// _628, _621, _626
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w24, w0, lsl 1	// sumX_638, sumX, _636,
// sobel_filter.cpp:107:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x14, x1]	// _651, MEM[(const uchar *)_3141 + ivtmp.300_3147 * 1]
// sobel_filter.cpp:108:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w23, w23, w25	// sumY, _628, _641
	sub	w0, w0, w25	// _642, sumX_638, _641
	add	w4, w23, w4, lsl 1	// sumY, sumY, _646,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w24	// sumX_652, _642, _651
	csneg	w0, w0, w0, pl	// _654, sumX_652, sumX_652,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w4, w4, w24	// sumY_653, sumY, _651
	csneg	w4, w4, w4, pl	// _655, sumY_653, sumY_653,
// sobel_filter.cpp:112:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w4	// _656, _654, _655
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _656,
	csel	w0, w0, w10, le	// _656, _656, tmp1102,
// sobel_filter.cpp:115:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, x1]	// _656, MEM[(uchar *)_3140 + ivtmp.300_3147 * 1]
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	add	x1, x1, 1	// ivtmp.300, ivtmp.300,
	cmp	w9, w1	// newCols, ivtmp.300
	bgt	.L46		//,
	b	.L47		//
.L53:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mov	x1, 0	// ivtmp.300,
	b	.L40		//
.L54:
// sobel_filter.cpp:95:         for (int x = 0; x < newCols; x++) {
	mov	w4, 0	// tmp.218,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mov	w16, 0	// niters_vector_mult_vf.138,
	mov	w0, w9	// niters.215, newCols
	b	.L41		//
.L71:
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	add	x20, sp, 112	// tmp650,,
	adrp	x1, .LC1	// tmp649,
	add	x1, x1, :lo12:.LC1	//, tmp649,
	mov	x0, x20	//, tmp650
.LEHB7:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE7:
// sobel_filter.cpp:74:     CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale
	adrp	x3, .LC2	// tmp652,
	adrp	x2, .LC6	// tmp654,
	mov	x1, x20	//, tmp650
	add	x3, x3, :lo12:.LC2	//, tmp652,
	add	x2, x2, :lo12:.LC6	//, tmp654,
	mov	w4, 74	//,
	mov	w0, -215	//,
.LEHB8:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE8:
.L38:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 128	// tmp673,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 88	// tmp674,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 112	// tmp672,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x2, 0	//,
	add	x1, sp, 104	//,,
	mov	x0, x20	//, tmp672
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 104]	// tmp674, tmp673,
.LEHB9:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE9:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x5, .LC5	// tmp679,
	add	x5, x5, :lo12:.LC5	// tmp678, tmp679,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x7, [sp, 104]	// __dnew, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x6, x0	// _90, tmp1114
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp690,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q28, [x5]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x2, .LC6	// tmp692,
	mov	x1, x20	//, tmp672
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x6, [sp, 112]	// _90, MEM[(struct basic_string *)_51]._M_dataplus._M_p
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp690,
	add	x2, x2, :lo12:.LC6	//, tmp692,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q30, q29, [x5, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w4, 81	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x7, [sp, 128]	// __dnew, MEM[(struct basic_string *)_51].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q28, [x6]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],* _90
	ldr	q31, [x5, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	stp	q30, q29, [x6, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
	ldr	x5, [x5, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	str	q31, [x6, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_90]
	str	x5, [x6, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_90]
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x5, [sp, 112]	// MEM[(struct basic_string *)_51]._M_dataplus._M_p, MEM[(struct basic_string *)_51]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x7, [sp, 120]	// __dnew, MEM[(struct basic_string *)_51]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x5, x7]	//, MEM[(char_type &)_96]
.LEHB10:
// sobel_filter.cpp:81:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE10:
.L72:
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	add	x20, sp, 112	// tmp663,,
	adrp	x1, .LC4	// tmp662,
	add	x1, x1, :lo12:.LC4	//, tmp662,
	mov	x0, x20	//, tmp663
.LEHB11:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE11:
// sobel_filter.cpp:80:     CV_Assert(newRows > 0 && newCols > 0);
	adrp	x3, .LC2	// tmp665,
	adrp	x2, .LC6	// tmp667,
	mov	x1, x20	//, tmp663
	add	x3, x3, :lo12:.LC2	//, tmp665,
	add	x2, x2, :lo12:.LC6	//, tmp667,
	mov	w4, 80	//,
	mov	w0, -215	//,
.LEHB12:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE12:
.L55:
.L70:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x19, x0	// tmp1116,
	mov	x0, x20	//, tmp663
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp1093
.LEHB13:
	bl	_Unwind_Resume		//
.LEHE13:
.L57:
	b	.L70		//
.L56:
	b	.L70		//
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
	.uleb128 .L55-.LFB13763
	.uleb128 0
	.uleb128 .LEHB9-.LFB13763
	.uleb128 .LEHE9-.LEHB9
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB10-.LFB13763
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L57-.LFB13763
	.uleb128 0
	.uleb128 .LEHB11-.LFB13763
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB13763
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L56-.LFB13763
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
	.p2align 4,,15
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
	bne	.L91		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x1]	//, MEM[(const struct Mat *)grayFrame_23(D)].flags
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	tst	x2, 4095	// MEM[(const struct Mat *)grayFrame_23(D)].flags,
	bne	.L75		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x2, [x0, 64]	// _24, MEM[(const struct MatSize *)coloredFrame_17(D) + 64B].p
	ldr	x3, [x1, 64]	// _38, MEM[(const struct MatSize *)grayFrame_23(D) + 64B].p
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldp	w5, w2, [x2]	// *_24, MEM[(int *)_24 + 4B],* _24
	ldp	w4, w3, [x3]	// *_38, MEM[(int *)_38 + 4B],* _38
	cmp	w5, w4	// *_24, *_38
	ccmp	w2, w3, 0, eq	// MEM[(int *)_24 + 4B], MEM[(int *)_38 + 4B],,
	beq	.L92		//,
.L75:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 64	// tmp183,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 70	// tmp184,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_remember_state
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x19, sp, 48	// tmp182,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x2, 0	//,
	add	x1, sp, 40	//,,
	mov	x0, x19	//, tmp182
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 40]	// tmp184, tmp183,
.LEHB14:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE14:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x5, .LC9	// tmp189,
	add	x5, x5, :lo12:.LC9	// tmp188, tmp189,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x7, [sp, 40]	// __dnew, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x6, x0	// _74, tmp247
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp199,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q29, q28, [x5, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x2, .LC8	// tmp201,
	mov	x1, x19	//, tmp182
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x6, [sp, 48]	// _74, MEM[(struct basic_string *)_153]._M_dataplus._M_p
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp199,
	add	x2, x2, :lo12:.LC8	//, tmp201,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x5]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w4, 133	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x7, [sp, 64]	// __dnew, MEM[(struct basic_string *)_153].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	x5, [x5, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"]
	stp	q29, q28, [x6, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
	stp	q31, q30, [x6]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],* _74
	str	x5, [x6, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)_74]
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x5, [sp, 48]	// MEM[(struct basic_string *)_153]._M_dataplus._M_p, MEM[(struct basic_string *)_153]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x7, [sp, 56]	// __dnew, MEM[(struct basic_string *)_153]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x5, x7]	//, MEM[(char_type &)_80]
.LEHB15:
// sobel_filter.cpp:133:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE15:
.L92:
	.cfi_restore_state
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w2, [x0, 8]	//, coloredFrame_17(D)->rows
	cmp	w2, 0	// coloredFrame_17(D)->rows,
	ble	.L73		//,
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_17(D)->cols
	mov	x9, 0	// ivtmp.345,
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mov	w12, 54	// tmp243,
	mov	w11, 183	// tmp244,
	.p2align 3,,7
.L77:
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, 0	// _10,
	ble	.L73		//,
	mov	x7, 0	// ivtmp.343,
	mov	x3, 0	// ivtmp.341,
	.p2align 3,,7
.L78:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x0, 72]	// coloredFrame_17(D)->step.p, coloredFrame_17(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x6, [x0, 16]	// coloredFrame_17(D)->data, coloredFrame_17(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x4, [x1, 72]	// grayFrame_23(D)->step.p, grayFrame_23(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	ldr	x2, [x2]	// *_54, *_54
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ldr	x10, [x1, 16]	// grayFrame_23(D)->data, grayFrame_23(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:901:     return ((_Tp*)(data + step.p[0] * i0))[i1];
	ldr	x4, [x4]	// *_42, *_42
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	madd	x2, x9, x2, x7	// _60, ivtmp.345, *_54, ivtmp.343
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:912:     return ((const _Tp*)(data + step.p[0] * i0))[i1];
	add	x7, x7, 3	// ivtmp.343, ivtmp.343,
	add	x5, x6, x2	// _61, coloredFrame_17(D)->data, _60
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w8, [x6, x2]	// _6, MEM[(const unsigned char *)_61]
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	madd	x4, x9, x4, x10	// tmp212, ivtmp.345, *_42, grayFrame_23(D)->data
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w6, [x5, 1]	// _3, MEM[(const unsigned char *)_61 + 1B]
	ldrb	w5, [x5, 2]	// _1, MEM[(const unsigned char *)_61 + 2B]
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ubfiz	w2, w8, 3, 13	// tmp226, _6,,
	add	w2, w2, w8	// tmp227, tmp226, _6
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mul	w6, w6, w11	// tmp218, _3, tmp244
	madd	w5, w12, w5, w6	// tmp222, tmp243, _1, tmp218
// sobel_filter.cpp:143:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	add	w2, w5, w2, lsl 1	// tmp232, tmp222, tmp227,
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	ubfx	x2, x2, 8, 8	// tmp235, tmp232,,
// sobel_filter.cpp:146:             grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
	strb	w2, [x4, x3]	// tmp235, *_46
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	add	x3, x3, 1	// ivtmp.341, ivtmp.341,
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_17(D)->cols
// sobel_filter.cpp:137:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, w3	// _10, ivtmp.341
	bgt	.L78		//,
// sobel_filter.cpp:136:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w3, [x0, 8]	//, coloredFrame_17(D)->rows
	add	w4, w9, 1	// _105, ivtmp.345,
	cmp	w4, w3	// _105, coloredFrame_17(D)->rows
	bge	.L73		//,
	add	x9, x9, 1	// ivtmp.345, ivtmp.345,
	b	.L77		//
.L73:
// sobel_filter.cpp:152: }
	ldp	x29, x30, [sp], 80	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
.L91:
	.cfi_restore_state
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	adrp	x1, .LC7	// tmp160,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x20, sp, 48	// tmp161,,
	add	x1, x1, :lo12:.LC7	//, tmp160,
	mov	x0, x20	//, tmp161
.LEHB16:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE16:
// sobel_filter.cpp:131:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	adrp	x3, .LC2	// tmp163,
	adrp	x2, .LC8	// tmp165,
	mov	x1, x20	//, tmp161
	add	x3, x3, :lo12:.LC2	//, tmp163,
	add	x2, x2, :lo12:.LC8	//, tmp165,
	mov	w4, 131	//,
	mov	w0, -215	//,
.LEHB17:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE17:
.L85:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x1, x0	// tmp249,
	mov	x0, x19	//, tmp182
	mov	x19, x1	// tmp242, tmp249
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp242
.LEHB18:
	bl	_Unwind_Resume		//
.L84:
	mov	x19, x0	// tmp248,
	mov	x0, x20	//, tmp161
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp240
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
	.uleb128 .L85-.LFB13764
	.uleb128 0
	.uleb128 .LEHB16-.LFB13764
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB13764
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L84-.LFB13764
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
	.p2align 4,,15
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
	bne	.L111		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w2, [x1]	//, MEM[(const struct Mat *)grayFrame_27(D)].flags
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	tst	x2, 4095	// MEM[(const struct Mat *)grayFrame_27(D)].flags,
	bne	.L95		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:1199:     return Size(p[1], p[0]);
	ldr	x2, [x0, 64]	// _28, MEM[(const struct MatSize *)coloredFrame_21(D) + 64B].p
	ldr	x3, [x1, 64]	// _43, MEM[(const struct MatSize *)grayFrame_27(D) + 64B].p
// /usr/include/opencv4/opencv2/core/types.hpp:1791:     return a.width == b.width && a.height == b.height;
	ldp	w5, w2, [x2]	// *_28, MEM[(int *)_28 + 4B],* _28
	ldp	w4, w3, [x3]	// *_43, MEM[(int *)_43 + 4B],* _43
	cmp	w5, w4	// *_28, *_43
	ccmp	w2, w3, 0, eq	// MEM[(int *)_28 + 4B], MEM[(int *)_43 + 4B],,
	beq	.L112		//,
.L95:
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
	mov	x2, 0	//,
	add	x1, sp, 40	//,,
	mov	x0, x19	//, tmp181
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	stp	x4, x3, [sp, 40]	// tmp183, tmp182,
.LEHB19:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE19:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x5, .LC9	// tmp188,
	add	x5, x5, :lo12:.LC9	// tmp187, tmp188,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x7, [sp, 40]	// __dnew, __dnew
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x6, x0	// _74, tmp241
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp198,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q29, q28, [x5, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	adrp	x2, .LC10	// tmp200,
	mov	x1, x19	//, tmp181
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x6, [sp, 48]	// _74, MEM[(struct basic_string *)_53]._M_dataplus._M_p
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp198,
	add	x2, x2, :lo12:.LC10	//, tmp200,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q30, [x5]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	mov	w4, 158	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x7, [sp, 64]	// __dnew, MEM[(struct basic_string *)_53].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	x5, [x5, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"]
	stp	q29, q28, [x6, 32]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],
	stp	q31, q30, [x6]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"],* _74
	str	x5, [x6, 62]	// MEM <char[1:70]> [(void *)"grayFrame.type() == CV_8UC1 && grayFrame.size() == coloredFrame.size()"], MEM <char[1:70]> [(void *)_74]
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldr	x5, [sp, 48]	// MEM[(struct basic_string *)_53]._M_dataplus._M_p, MEM[(struct basic_string *)_53]._M_dataplus._M_p
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x7, [sp, 56]	// __dnew, MEM[(struct basic_string *)_53]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x5, x7]	//, MEM[(char_type &)_80]
.LEHB20:
// sobel_filter.cpp:158:     CV_Assert(grayFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE20:
.L112:
	.cfi_restore_state
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w2, [x0, 8]	//, coloredFrame_21(D)->rows
	cmp	w2, 0	// coloredFrame_21(D)->rows,
	ble	.L93		//,
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_21(D)->cols
	mov	x10, 0	// ivtmp.360,
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	mov	w9, 54	// tmp237,
	mov	w8, 183	// tmp238,
	.p2align 3,,7
.L101:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x4, [x0, 72]	// coloredFrame_21(D)->step.p, coloredFrame_21(D)->step.p
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, 0	// _14,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x1, 72]	// grayFrame_27(D)->step.p, grayFrame_27(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x3, [x0, 16]	// _50, coloredFrame_21(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x5, [x4]	// *_51, *_51
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x2]	// *_47, *_47
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x7, [x1, 16]	// _46, grayFrame_27(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x5, x10, x5	// _54, ivtmp.360, *_51
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x2, x10, x2	// _49, ivtmp.360, *_47
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ble	.L93		//,
	mov	x4, 0	// ivtmp.354,
	add	x3, x3, x5	// ivtmp.356, _50, _54
	add	x7, x7, x2	// _77, _46, _49
	.p2align 3,,7
.L98:
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w2, [x3, 1]	// _6, MEM[(const unsigned char *)_143 + 1B]
	ldrb	w5, [x3, 2]	// _4, MEM[(const unsigned char *)_143 + 2B]
// sobel_filter.cpp:172:             uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
	ldrb	w6, [x3], 3	// _9, MEM[(const unsigned char *)_143]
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
	strb	w2, [x7, x4]	// tmp228, MEM[(uchar *)_77 + ivtmp.354_139 * 1]
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	add	x4, x4, 1	// ivtmp.354, ivtmp.354,
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	ldr	w2, [x0, 12]	//, coloredFrame_21(D)->cols
// sobel_filter.cpp:166:         for (int x = 0; x < coloredFrame.cols; x++) {
	cmp	w2, w4	// _14, ivtmp.354
	bgt	.L98		//,
// sobel_filter.cpp:161:      for (int y = 0; y < coloredFrame.rows; y++) {
	ldr	w3, [x0, 8]	//, coloredFrame_21(D)->rows
	add	w4, w10, 1	// _134, ivtmp.360,
	cmp	w4, w3	// _134, coloredFrame_21(D)->rows
	bge	.L93		//,
	add	x10, x10, 1	// ivtmp.360, ivtmp.360,
	b	.L101		//
.L93:
// sobel_filter.cpp:181: }
	ldp	x29, x30, [sp], 80	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret	
.L111:
	.cfi_restore_state
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	adrp	x1, .LC7	// tmp159,
	stp	x19, x20, [sp, 16]	//,,
	.cfi_offset 20, -56
	.cfi_offset 19, -64
// sobel_filter.cpp:156:     CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR
	add	x20, sp, 48	// tmp160,,
	add	x1, x1, :lo12:.LC7	//, tmp159,
	mov	x0, x20	//, tmp160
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
.L105:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x1, x0	// tmp243,
	mov	x0, x19	//, tmp181
	mov	x19, x1	// tmp235, tmp243
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp235
.LEHB23:
	bl	_Unwind_Resume		//
.L104:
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
	.uleb128 .L105-.LFB13765
	.uleb128 0
	.uleb128 .LEHB21-.LFB13765
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB13765
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L104-.LFB13765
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
	.p2align 4,,15
	.global	_Z18streamColorToSobelRKN2cv3MatERS0_S3_
	.type	_Z18streamColorToSobelRKN2cv3MatERS0_S3_, %function
_Z18streamColorToSobelRKN2cv3MatERS0_S3_:
.LFB13767:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13767
	stp	x29, x30, [sp, -176]!	//,,,
	.cfi_def_cfa_offset 176
	.cfi_offset 29, -176
	.cfi_offset 30, -168
	mov	x29, sp	//,
	mov	x8, x0	// coloredFrame, tmp1438
	stp	x19, x20, [sp, 16]	//,,
	stp	x21, x22, [sp, 32]	//,,
	stp	x23, x24, [sp, 48]	//,,
	stp	x25, x26, [sp, 64]	//,,
	stp	x27, x28, [sp, 80]	//,,
	.cfi_offset 19, -160
	.cfi_offset 20, -152
	.cfi_offset 21, -144
	.cfi_offset 22, -136
	.cfi_offset 23, -128
	.cfi_offset 24, -120
	.cfi_offset 25, -112
	.cfi_offset 26, -104
	.cfi_offset 27, -96
	.cfi_offset 28, -88
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x0]	//, coloredFrame_38(D)->flags
	and	w0, w0, 4095	// _56, coloredFrame_38(D)->flags,
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	cmp	w0, 16	// _56,
	bne	.L167		//,
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	ldr	w0, [x8, 8]	//, coloredFrame_38(D)->rows
	cmp	w0, 2	// _1,
	ble	.L168		//,
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	ldr	w23, [x8, 12]	//, coloredFrame_38(D)->cols
	cmp	w23, 2	// _2,
	ble	.L169		//,
	mov	x22, x1	// sobelFrame, tmp1439
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w1, [x1]	//, MEM[(const struct Mat *)sobelFrame_53(D)].flags
	mov	x18, x2	// grayRows, tmp1440
// sobel_filter.cpp:226:     int newRows = coloredFrame.rows - 2;
	sub	w2, w0, #2	// newRows, _1,
// sobel_filter.cpp:227:     int newCols = coloredFrame.cols - 2;
	sub	w14, w23, #2	// niters.379, _2,
// sobel_filter.cpp:226:     int newRows = coloredFrame.rows - 2;
	str	w2, [sp, 104]	// newRows, %sfp
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	tst	x1, 4095	// MEM[(const struct Mat *)sobelFrame_53(D)].flags,
	bne	.L117		//,
	ldr	w0, [x22, 8]	//, sobelFrame_53(D)->rows
	cmp	w0, w2	// sobelFrame_53(D)->rows, newRows
	bne	.L117		//,
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	ldr	w0, [x22, 12]	//, sobelFrame_53(D)->cols
	cmp	w0, w14	// sobelFrame_53(D)->cols, niters.379
	bne	.L117		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:683:     return CV_MAT_TYPE(flags);
	ldr	w0, [x18]	//, MEM[(const struct Mat *)grayRows_57(D)].flags
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	tst	x0, 4095	// MEM[(const struct Mat *)grayRows_57(D)].flags,
	bne	.L119		//,
	ldr	w0, [x18, 8]	//, grayRows_57(D)->rows
	cmp	w0, 3	// grayRows_57(D)->rows,
	bne	.L119		//,
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	ldr	w0, [x18, 12]	//, grayRows_57(D)->cols
	cmp	w23, w0	// _2, grayRows_57(D)->cols
	bne	.L119		//,
	ldr	x1, [x8, 16]	// ivtmp.605, coloredFrame_38(D)->data
	movi	v31.4s, 0	//
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mov	x2, 0	// ivtmp.603,
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w6, 54	// tmp849,
	mov	w5, 183	// tmp852,
	ldr	x7, [x18, 16]	// _112, MEM[(uchar * *)grayRows_57(D) + 16B]
	.p2align 3,,7
.L121:
	ldrb	w0, [x1, 1]	// _240, MEM[(const unsigned char *)_3333 + 1B]
	ldrb	w3, [x1, 2]	// _238, MEM[(const unsigned char *)_3333 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w4, [x1], 3	// _243, MEM[(const unsigned char *)_3333]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w5	// tmp851, _240, tmp852
	madd	w3, w6, w3, w0	// tmp855, tmp849, _238, tmp851
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w4, 3, 13	// tmp859, _243,,
	add	w0, w0, w4	// tmp860, tmp859, _243
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w3, w0, lsl 1	// tmp865, tmp855, tmp860,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp868, tmp865,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x7, x2]	// tmp868, MEM[(uchar *)_112 + ivtmp.603_3338 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x2, x2, 1	// ivtmp.603, ivtmp.603,
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w0, [x8, 12]	//, coloredFrame_38(D)->cols
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, w2	// _251, ivtmp.603
	bgt	.L121		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x2, [x8, 72]	// coloredFrame_38(D)->step.p, coloredFrame_38(D)->step.p
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, 0	// _251,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x18, 72]	// MEM[(size_t * *)grayRows_57(D) + 72B], MEM[(size_t * *)grayRows_57(D) + 72B]
	ldr	x12, [x18, 16]	// pretmp_739, MEM[(uchar * *)grayRows_57(D) + 16B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [x2]	// _178, *_177
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x1]	// pretmp_743, *_111
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x8, 16]	// _176, coloredFrame_38(D)->data
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ble	.L122		//,
	mov	x3, 0	// ivtmp.597,
	add	x1, x1, x0	// ivtmp.599, _176, _178
	add	x2, x12, x2	// _3340, pretmp_739, pretmp_743
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w7, 54	// tmp875,
	mov	w6, 183	// tmp878,
	.p2align 3,,7
.L123:
	ldrb	w0, [x1, 1]	// _202, MEM[(const unsigned char *)_3343 + 1B]
	ldrb	w4, [x1, 2]	// _200, MEM[(const unsigned char *)_3343 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w5, [x1], 3	// _205, MEM[(const unsigned char *)_3343]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w6	// tmp877, _202, tmp878
	madd	w4, w7, w4, w0	// tmp881, tmp875, _200, tmp877
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w5, 3, 13	// tmp885, _205,,
	add	w0, w0, w5	// tmp886, tmp885, _205
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w4, w0, lsl 1	// tmp891, tmp881, tmp886,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp894, tmp891,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x2, x3]	// tmp894, MEM[(uchar *)_3340 + ivtmp.597_3349 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x3, x3, 1	// ivtmp.597, ivtmp.597,
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w0, [x8, 12]	//, coloredFrame_38(D)->cols
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, w3	// _213, ivtmp.597
	bgt	.L123		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x2, [x8, 72]	// coloredFrame_38(D)->step.p, coloredFrame_38(D)->step.p
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w0, 0	// _213,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x18, 72]	// MEM[(size_t * *)grayRows_57(D) + 72B], MEM[(size_t * *)grayRows_57(D) + 72B]
	ldr	x12, [x18, 16]	// pretmp_739, MEM[(uchar * *)grayRows_57(D) + 16B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x0, [x2]	// *_139, *_139
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x1]	// pretmp_743, *_109
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x8, 16]	// _138, coloredFrame_38(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	lsl	x0, x0, 1	// _142, *_139,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	lsl	x5, x2, 1	// _147, pretmp_743,
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ble	.L122		//,
	mov	x2, 0	// ivtmp.591,
	add	x1, x1, x0	// ivtmp.593, _138, _142
	add	x5, x12, x5	// _3351, pretmp_739, _147
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w7, 54	// tmp901,
	mov	w6, 183	// tmp904,
	.p2align 3,,7
.L124:
	ldrb	w0, [x1, 1]	// _164, MEM[(const unsigned char *)_3355 + 1B]
	ldrb	w3, [x1, 2]	// _162, MEM[(const unsigned char *)_3355 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w4, [x1], 3	// _167, MEM[(const unsigned char *)_3355]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w6	// tmp903, _164, tmp904
	madd	w3, w7, w3, w0	// tmp907, tmp901, _162, tmp903
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w4, 3, 13	// tmp911, _167,,
	add	w0, w0, w4	// tmp912, tmp911, _167
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w3, w0, lsl 1	// tmp917, tmp907, tmp912,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp920, tmp917,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x5, x2]	// tmp920, MEM[(uchar *)_3351 + ivtmp.591_3362 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x2, x2, 1	// ivtmp.591, ivtmp.591,
	ldr	w0, [x8, 12]	//, coloredFrame_38(D)->cols
	cmp	w0, w2	// coloredFrame_38(D)->cols, ivtmp.591
	bgt	.L124		//,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x18, 72]	// grayRows_57(D)->step.p, grayRows_57(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x12, [x18, 16]	// pretmp_739, grayRows_57(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x0]	// pretmp_743, *pretmp_735
.L122:
	and	w13, w14, -16	// niters_vector_mult_vf.381, niters.379,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	movi	v30.8h, 0xff	//
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	movi	v29.16b, 0x2	//
	sub	w1, w23, w13	// _1045, _2, niters_vector_mult_vf.381
// sobel_filter.cpp:245:         int topSlot = y % 3;
	mov	w19, 43691	// tmp926,
	movk	w19, 0xaaaa, lsl 16	// tmp926,,
	sub	w3, w1, #2	// niters.458, _1045,
	sub	w1, w1, #3	// _1103, _1045,
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	mov	w0, 0	// y,
	sub	w23, w23, #3	// _122, _2,
	mov	x16, 3	// ivtmp.588,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	mov	w15, 255	// tmp1425,
	and	x10, x14, 4294967280	// _3369, niters.379,
	str	w1, [sp, 116]	// _1103, %sfp
// sobel_filter.cpp:205:             grayscale_R * red +
	mov	w21, 54	// tmp1436,
	and	w1, w14, 15	// _797, niters.379,
	mov	w20, 183	// tmp1437,
	stp	w1, w3, [sp, 108]	// _797, niters.458,
	.p2align 3,,7
.L138:
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	add	w9, w0, 1	// _8, y,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	add	w3, w0, 2	// _3365, y,
// sobel_filter.cpp:245:         int topSlot = y % 3;
	umull	x1, w0, w19	// tmp925, y, tmp926
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x5, [x22, 72]	// sobelFrame_53(D)->step.p, sobelFrame_53(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sub	x11, x16, #3	// _3364, ivtmp.588,
	cmp	w23, 6	// _122,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	umull	x4, w3, w19	// tmp961, _3365, tmp926
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	umull	x17, w9, w19	// tmp942, _8, tmp926
// sobel_filter.cpp:245:         int topSlot = y % 3;
	lsr	x1, x1, 33	// tmp924, tmp925,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x25, [x22, 16]	// _74, sobelFrame_53(D)->data
// sobel_filter.cpp:245:         int topSlot = y % 3;
	add	w1, w1, w1, lsl 1	// tmp930, tmp924, tmp924,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	lsr	x4, x4, 33	// tmp960, tmp961,
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	lsr	x17, x17, 33	// tmp941, tmp942,
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	add	w4, w4, w4, lsl 1	// tmp966, tmp960, tmp960,
// sobel_filter.cpp:245:         int topSlot = y % 3;
	sub	w7, w0, w1	// topSlot_65, y, tmp930
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	add	w17, w17, w17, lsl 1	// tmp947, tmp941, tmp941,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x5]	// *_72, *_72
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sxtw	x7, w7	// _93, topSlot_65
// sobel_filter.cpp:247:         int bottomSlot = (y + 2) % 3;
	sub	w0, w3, w4	// bottomSlot_67, _3365, tmp966
// sobel_filter.cpp:246:         int middleSlot = (y + 1) % 3;
	sub	w17, w9, w17	// middleSlot_66, _8, tmp947
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sxtw	x0, w0	// _44, bottomSlot_67
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x28, x7, x2	// _94, _93, pretmp_743
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	sxtw	x17, w17	// _87, middleSlot_66
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x17, x17, x2	// _88, _87, pretmp_743
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	add	x4, x12, x28	// _95, pretmp_739, _94
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x2, x0, x2	// _40, _44, pretmp_743
	mul	x11, x11, x1	// _58, _3364, *_72
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	add	x5, x12, x17	// _89, pretmp_739, _88
	add	x3, x12, x2	// _39, pretmp_739, _40
	bls	.L145		//,
	add	x0, x17, 1	// _83, _88,
	add	x6, x25, x11	// _3374, _74, _58
	add	x0, x12, x0	// _82, pretmp_739, _83
	add	x1, x28, 1	// _64, _94,
	sub	x0, x6, x0	// _81, _3374, _82
	add	x1, x12, x1	// _63, pretmp_739, _64
	add	x24, x2, 1	// _117, _40,
	cmp	x0, 16	// _81,
	add	x24, x12, x24	// _116, pretmp_739, _117
	sub	x0, x6, x1	// _62, _3374, _63
	ccmp	x0, 16, 0, hi	// _62,,,
	sub	x0, x6, x24	// _115, _3374, _116
	ccmp	x0, 16, 0, hi	// _115,,,
	bls	.L146		//,
	cmp	w23, 14	// _122,
	bls	.L126		//,
	add	x30, x28, 2	// _922, _94,
	add	x27, x17, 2	// _958, _88,
	add	x26, x2, 2	// _1004, _40,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mov	x0, 0	// ivtmp.559,
	add	x30, x12, x30	// vectp.397, pretmp_739, _922
	add	x27, x12, x27	// vectp.416, pretmp_739, _958
	add	x26, x12, x26	// vectp.440, pretmp_739, _1004
	.p2align 3,,7
.L127:
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	q6, [x24, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_116 + ivtmp.559_3372 * 1]
	ldr	q5, [x1, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_63 + ivtmp.559_3372 * 1]
	ldr	q4, [x27, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)vectp.416_957 + ivtmp.559_3372 * 1]
	ldr	q21, [x3, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_39 + ivtmp.559_3372 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	umull	v1.8h, v6.8b, v29.8b	//,,
	umull2	v6.8h, v6.16b, v29.16b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	q3, [x5, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_89 + ivtmp.559_3372 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	zip1	v17.16b, v5.16b, v31.16b	//,,
	zip2	v5.16b, v5.16b, v31.16b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	q19, [x26, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)vectp.440_1003 + ivtmp.559_3372 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	umull	v0.8h, v4.8b, v29.8b	//,,
	umull2	v4.8h, v4.16b, v29.16b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	q28, [x4, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)_95 + ivtmp.559_3372 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	v17.8h, v17.8h	//,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw	v1.8h, v1.8h, v21.8b	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	v5.8h, v5.8h	//,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw2	v6.8h, v6.8h, v21.16b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	q26, [x30, x0]	//, MEM <const vector(16) unsigned char> [(const uchar *)vectp.397_921 + ivtmp.559_3372 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	zip1	v7.16b, v3.16b, v31.16b	//,,
	zip2	v3.16b, v3.16b, v31.16b	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	shl	v17.8h, v17.8h, 1	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw	v1.8h, v1.8h, v19.8b	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	shl	v5.8h, v5.8h, 1	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw2	v6.8h, v6.8h, v19.16b	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	neg	v7.8h, v7.8h	//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	uaddw	v0.8h, v0.8h, v19.8b	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	neg	v3.8h, v3.8h	//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	uaddw2	v4.8h, v4.8h, v19.16b	//,,
	usubl	v25.8h, v26.8b, v28.8b	//,,
	usubl2	v24.8h, v26.16b, v28.16b	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	v17.8h, v1.8h, v17.8h	//,,
	add	v5.8h, v6.8h, v5.8h	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	shl	v7.8h, v7.8h, 1	//,,
	shl	v3.8h, v3.8h, 1	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	v0.8h, v0.8h, v25.8h	//,,
	add	v4.8h, v4.8h, v24.8h	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	usubw	v17.8h, v17.8h, v28.8b	//,,
	usubw2	v5.8h, v5.8h, v28.16b	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	v7.8h, v0.8h, v7.8h	//,,
	add	v3.8h, v4.8h, v3.8h	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	usubw	v17.8h, v17.8h, v26.8b	//,,
	usubw2	v5.8h, v5.8h, v26.16b	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	usubw	v7.8h, v7.8h, v21.8b	//,,
	usubw2	v3.8h, v3.8h, v21.16b	//,,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v17.8h, v17.8h	//,
	abs	v5.8h, v5.8h	//,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v7.8h, v7.8h	//,
	abs	v3.8h, v3.8h	//,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	v7.8h, v17.8h, v7.8h	//,,
	add	v3.8h, v5.8h, v3.8h	//,,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	umin	v7.8h, v7.8h, v30.8h	//,,
	umin	v3.8h, v3.8h, v30.8h	//,,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	uzp1	v3.16b, v7.16b, v3.16b	//,,
	str	q3, [x6, x0]	//, MEM <vector(16) unsigned char> [(uchar *)_118 + ivtmp.559_3372 * 1]
	add	x0, x0, 16	// ivtmp.559, ivtmp.559,
	cmp	x10, x0	// _3369, ivtmp.559
	bne	.L127		//,
	ldr	w0, [sp, 108]	//, %sfp
	mov	w26, w13	// niters_vector_mult_vf.381, niters_vector_mult_vf.381
	mov	w1, w13	// tmp.461, niters_vector_mult_vf.381
	cbz	w0, .L132	// _797,
	ldp	w24, w0, [sp, 112]	//,,
	cmp	w0, 6	// _1103,
	bls	.L129		//,
.L144:
	uxtw	x0, w26	// _1111, niters_vector_mult_vf.381
	tst	x24, 7	// niters.458,
	and	w24, w24, -8	// niters_vector_mult_vf.460_1107, niters.458,
	add	x28, x28, x0	// _1112, _94, _1111
	add	x2, x2, x0	// _1173, _40, _1111
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	x27, x12, x28	// tmp1069, pretmp_739, _1112
	add	x0, x17, x0	// _1146, _88, _1111
	add	x17, x12, x2	// tmp1072, pretmp_739, _1173
	ldr	d16, [x12, x28]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.463_1110]
	add	w1, w1, w24	// tmp.461, tmp.461, niters_vector_mult_vf.460_1107
	add	x24, x12, x0	// tmp1100, pretmp_739, _1146
	ldr	d2, [x27, 1]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.467_1117]
	ldr	d27, [x17, 2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.521_1197]
	ldr	d20, [x12, x2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.503_1171]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	zip1	v2.16b, v2.16b, v31.16b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	d0, [x12, x0]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.485_1144]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	usubl	v1.8h, v27.8b, v16.8b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	d18, [x27, 2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.476_1131]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	v2.8h, v2.8h	//,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	d22, [x17, 1]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.513_1184]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	zip1	v0.16b, v0.16b, v31.16b	//,,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	ldr	d23, [x24, 2]	//, MEM <const vector(8) unsigned char> [(const uchar *)vectp.495_1158]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	uaddw	v1.8h, v1.8h, v20.8b	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	shl	v2.8h, v2.8h, 1	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	neg	v0.8h, v0.8h	//,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	ushll	v22.8h, v22.8b, 1	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	v1.8h, v2.8h, v1.8h	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ushll	v23.8h, v23.8b, 1	//,,
	shl	v0.8h, v0.8h, 1	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	usubw	v1.8h, v1.8h, v18.8b	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	usubl	v18.8h, v18.8b, v16.8b	//,,
	add	v18.8h, v0.8h, v18.8h	//,,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	v22.8h, v1.8h, v22.8h	//,,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	usubw	v18.8h, v18.8h, v20.8b	//,,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v22.8h, v22.8h	//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	uaddw	v18.8h, v18.8h, v27.8b	//,,
	add	v23.8h, v18.8h, v23.8h	//,,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	abs	v23.8h, v23.8h	//,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	v23.8h, v22.8h, v23.8h	//,,
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	umin	v23.8h, v23.8h, v30.8h	//,,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	xtn	v23.8b, v23.8h	//,
	str	d23, [x6, w26, uxtw]	//, MEM <vector(8) unsigned char> [(uchar *)vectp.538_1219]
	beq	.L132		//,
.L129:
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w24, w1, 1	// _443, tmp.461,
	add	w12, w1, 2	// _919, tmp.461,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x4, w1, sxtw]	// _442, *_434
	ldrb	w2, [x4, w24, sxtw]	// _913, *_445
	ldrb	w26, [x4, w12, sxtw]	// _454, *_548
	ldrb	w0, [x5, w1, sxtw]	// _931, *_457
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp1123, _913,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w28, [x5, w12, sxtw]	// _473, *_937
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w30, w26, w27	// _455, _454, _442
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w27	// _451, tmp1123, _442
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w17, [x3, w1, sxtw]	// _477, *_947
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w26	// _456, _451, _454
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w0, w30, w0, lsl 1	// sumX, _455, _931,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x3, w24, sxtw]	// _496, *_478
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w0, w28, lsl 1	// sumX_475, sumX, _473,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w26, [x3, w12, sxtw]	// _500, *_969
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w17	// sumY, _456, _477
	sub	w0, w0, w17	// _955, sumX_475, _477
	add	w2, w2, w27, lsl 1	// sumY, sumY, _496,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w26, w0	// sumX_513, _500, _955
	csneg	w0, w0, w0, pl	// _515, sumX_513, sumX_513,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w2, w2, w26	// sumY_514, sumY, _500
	csneg	w2, w2, w2, pl	// _981, sumY_514, sumY_514,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w2	// _982, _515, _981
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _982,
	csel	w0, w0, w15, le	// _982, _982, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w1, sxtw]	// _982, *_988
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	cmp	w14, w24	// niters.379, _443
	ble	.L132		//,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w17, w1, 3	// _21, tmp.461,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w28, [x4, w24, sxtw]	// _532, *_445
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	sxtw	x0, w17	// _3, _21
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x4, w17, sxtw]	// _24, *_86
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	str	x0, [sp, 120]	// _3, %sfp
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x4, w12, sxtw]	// _543, *_548
	ldrb	w0, [x5, w24, sxtw]	// _838, *_836
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w26, w27, w28	// _833, _24, _532
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w30, [x5, w17, sxtw]	// _843, *_841
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp1155, _543,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w0, w26, w0, lsl 1	// sumX, _833, _838,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w26, [x3, w24, sxtw]	// _846, *_478
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w28	// _20, tmp1155, _532
	sub	w2, w2, w27	// _835, _20, _24
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w28, [x3, w12, sxtw]	// _1140, *_969
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w0, w30, lsl 1	// sumX_844, sumX, _843,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x3, w17, sxtw]	// _854, *_852
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w26	// sumY, _835, _846
	sub	w0, w0, w26	// _847, sumX_844, _846
	add	w2, w2, w28, lsl 1	// sumY, sumY, _1140,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w27	// sumX_855, _847, _854
	csneg	w0, w0, w0, pl	// _856, sumX_855, sumX_855,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w27, w27, w2	// sumY_1153, _854, sumY
	csneg	w27, w27, w27, pl	// _1157, sumY_1153, sumY_1153,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w27	// _857, _856, _1157
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _857,
	csel	w0, w0, w15, le	// _857, _857, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w24, sxtw]	// _857, *_860
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	cmp	w14, w12	// niters.379, _919
	ble	.L132		//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x4, w17, sxtw]	// _870, *_86
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w26, w1, 4	// _872, tmp.461,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x4, w26, sxtw]	// _876, *_874
	ldrb	w0, [x4, w12, sxtw]	// _866, *_548
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w24, w24, lsl 1	// tmp1187, _870,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w28, [x5, w12, sxtw]	// _881, *_937
	ldrb	w30, [x3, w12, sxtw]	// _1133, *_969
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w24, w24, w0	// _1196, tmp1187, _866
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w0, w2, w0	// _877, _876, _866
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w24, w24, w2	// _878, _1196, _876
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x5, w26, sxtw]	// _1100, *_884
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w28, w0, w28, lsl 1	// sumX, _877, _881,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x3, w17, sxtw]	// _1166, *_852
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w24, w24, w30	// sumY, _878, _1133
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x3, w26, sxtw]	// _1198, *_1186
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w2, w28, w2, lsl 1	// sumX_1119, sumX, _1100,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w0, w24, w0, lsl 1	// sumY, sumY, _1166,
	sub	w2, w2, w30	// _1145, sumX_1119, _1133
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w27	// sumY_1216, sumY, _1198
	csneg	w0, w0, w0, pl	// _1128, sumY_1216, sumY_1216,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w2, w2, w27	// sumX_1199, _1145, _1198
	csneg	w2, w2, w2, pl	// _1220, sumX_1199, sumX_1199,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w2	// _1141, _1128, _1220
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _1141,
	csel	w0, w0, w15, le	// _1141, _1141, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w12, sxtw]	// _1141, *_1168
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	cmp	w17, w14	// _21, niters.379
	bge	.L132		//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x4, w26, sxtw]	// _144, *_874
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w12, w1, 5	// _153, tmp.461,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	sxtw	x0, w17	// _3, _21
	add	x25, x25, x0	// tmp1224, _74, _3
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w28, [x4, w17, sxtw]	// _129, *_86
	ldrb	w27, [x4, w12, sxtw]	// _157, *_155
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp1219, _144,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x5, w17, sxtw]	// _179, *_841
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w28	// _148, tmp1219, _129
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w12, sxtw]	// _186, *_184
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w30, w27, w28	// _158, _157, _129
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w27	// _159, _148, _157
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w17, [x3, w17, sxtw]	// _195, *_852
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w24, w30, w24, lsl 1	// sumX, _158, _179,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w28, [x3, w26, sxtw]	// _215, *_1186
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w24, w0, lsl 1	// sumX_192, sumX, _186,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x3, w12, sxtw]	// _221, *_219
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w17	// sumY, _159, _195
	sub	w0, w0, w17	// _196, sumX_192, _195
	add	w28, w2, w28, lsl 1	// sumY, sumY, _215,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w27	// sumX_222, _196, _221
	csneg	w0, w0, w0, pl	// _224, sumX_222, sumX_222,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w28, w28, w27	// sumY_223, sumY, _221
	csneg	w28, w28, w28, pl	// _227, sumY_223, sumY_223,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w28	// _229, _224, _227
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _229,
	csel	w0, w0, w15, le	// _229, _229, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x25, x11]	// _229, *_232
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	cmp	w14, w26	// niters.379, _872
	ble	.L132		//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x4, w12, sxtw]	// _270, *_155
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w11, w1, 6	// _273, tmp.461,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x4, w26, sxtw]	// _260, *_874
	ldrb	w24, [x4, w11, sxtw]	// _291, *_275
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp1251, _270,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w26, sxtw]	// _297, *_884
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w25	// _272, tmp1251, _260
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x5, w11, sxtw]	// _910, *_300
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w28, w24, w25	// _293, _291, _260
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w24	// _294, _272, _291
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w17, [x3, w26, sxtw]	// _915, *_1186
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w0, w28, w0, lsl 1	// sumX, _293, _297,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x3, w12, sxtw]	// _950, *_219
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w0, w27, lsl 1	// sumX_962, sumX, _910,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x3, w11, sxtw]	// _977, *_965
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w17	// sumY, _294, _915
	sub	w0, w0, w17	// _916, sumX_962, _915
	add	w2, w2, w25, lsl 1	// sumY, sumY, _950,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w24	// sumX_978, _916, _977
	csneg	w0, w0, w0, pl	// _984, sumX_978, sumX_978,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w2, w2, w24	// sumY_983, sumY, _977
	csneg	w2, w2, w2, pl	// _997, sumY_983, sumY_983,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w2	// _998, _984, _997
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _998,
	csel	w0, w0, w15, le	// _998, _998, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w26, sxtw]	// _998, *_1016
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	cmp	w14, w12	// niters.379, _153
	ble	.L132		//,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w2, [x4, w11, sxtw]	// _715, *_275
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w17, w1, 7	// _718, tmp.461,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w26, [x4, w12, sxtw]	// _710, *_155
	ldrb	w25, [x4, w17, sxtw]	// _722, *_720
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp1284, _715,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x5, w12, sxtw]	// _727, *_184
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w26	// _717, tmp1284, _710
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w27, [x5, w17, sxtw]	// _732, *_730
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w28, w25, w26	// _723, _722, _710
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w25	// _724, _717, _722
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w24, [x3, w12, sxtw]	// _749, *_219
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w0, w28, w0, lsl 1	// sumX, _723, _727,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w26, [x3, w11, sxtw]	// _754, *_965
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w0, w27, lsl 1	// sumX_746, sumX, _732,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x3, w17, sxtw]	// _759, *_757
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w24	// sumY, _724, _749
	sub	w0, w0, w24	// _750, sumX_746, _749
	add	w2, w2, w26, lsl 1	// sumY, sumY, _754,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w25	// sumX_762, _750, _759
	csneg	w0, w0, w0, pl	// _760, sumX_762, sumX_762,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w2, w2, w25	// sumY_761, sumY, _759
	csneg	w2, w2, w2, pl	// _763, sumY_761, sumY_761,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w2	// _764, _760, _763
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _764,
	csel	w0, w0, w15, le	// _764, _764, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w12, sxtw]	// _764, *_767
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	cmp	w14, w11	// niters.379, _273
	ble	.L132		//,
// sobel_filter.cpp:267:                     uchar pixel = grayRowPtrs[dy][x + dx];
	add	w12, w1, 8	// _1059, tmp.461,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w25, [x4, w11, sxtw]	// _1051, *_275
	ldrb	w24, [x4, w12, sxtw]	// _1063, *_1061
	ldrb	w2, [x4, w17, sxtw]	// _1056, *_720
	ldrb	w4, [x5, w11, sxtw]	// _1068, *_300
	ldrb	w0, [x5, w12, sxtw]	// _1073, *_1071
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w5, w24, w25	// _1064, _1063, _1051
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w2, w2, lsl 1	// tmp1317, _1056,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w1, [x3, w17, sxtw]	// _1083, *_757
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w5, w5, w4, lsl 1	// sumX, _1064, _1068,
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w25	// _1058, tmp1317, _1051
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w4, [x3, w11, sxtw]	// _1078, *_965
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w2, w2, w24	// _1065, _1058, _1063
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w5, w0, lsl 1	// sumX_1075, sumX, _1073,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w3, [x3, w12, sxtw]	// _1088, *_1086
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w2, w2, w4	// sumY, _1065, _1078
	sub	w0, w0, w4	// _1079, sumX_1075, _1078
	add	w1, w2, w1, lsl 1	// sumY, sumY, _1083,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w3	// sumX_1089, _1079, _1088
	csneg	w0, w0, w0, pl	// _1091, sumX_1089, sumX_1089,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w1, w1, w3	// sumY_1090, sumY, _1088
	csneg	w1, w1, w1, pl	// _1092, sumY_1090, sumY_1090,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w1	// _1093, _1091, _1092
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _1093,
	csel	w0, w0, w15, le	// _1093, _1093, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, w11, sxtw]	// _1093, *_1096
.L132:
// sobel_filter.cpp:285:         if (nextColorRow < coloredFrame.rows)
	ldr	w0, [x8, 8]	//, coloredFrame_38(D)->rows
	cmp	w0, w16	// coloredFrame_38(D)->rows, ivtmp.588
	bgt	.L133		//,
.L136:
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	ldr	w0, [sp, 104]	//, %sfp
	add	x16, x16, 1	// ivtmp.588, ivtmp.588,
	cmp	w9, w0	// _8, newRows
	bge	.L170		//,
.L134:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x1, [x18, 72]	// grayRows_57(D)->step.p, grayRows_57(D)->step.p
	mov	w0, w9	// y, _8
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x12, [x18, 16]	// pretmp_739, grayRows_57(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x2, [x1]	// pretmp_743, *pretmp_741
	b	.L138		//
.L133:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x2, [x8, 72]	// coloredFrame_38(D)->step.p, coloredFrame_38(D)->step.p
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x18, 72]	// MEM[(size_t * *)grayRows_57(D) + 72B], MEM[(size_t * *)grayRows_57(D) + 72B]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ldr	w1, [x8, 12]	//, coloredFrame_38(D)->cols
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x3, [x2]	// *_253, *_253
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	ldr	x0, [x0]	// *_107, *_107
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	cmp	w1, 0	// coloredFrame_38(D)->cols,
	ldr	x5, [x18, 16]	// _106, MEM[(uchar * *)grayRows_57(D) + 16B]
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	mul	x3, x16, x3	// _256, ivtmp.588, *_253
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:723:     return (const _Tp*)(data + step.p[0] * y);
	ldr	x1, [x8, 16]	// _252, coloredFrame_38(D)->data
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mul	x0, x7, x0	// _261, _93, *_107
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	ble	.L136		//,
	mov	x2, 0	// ivtmp.543,
	add	x1, x1, x3	// ivtmp.545, _252, _256
	add	x5, x5, x0	// _3383, _106, _261
	.p2align 3,,7
.L137:
// sobel_filter.cpp:205:             grayscale_R * red +
	ldrb	w0, [x1, 1]	// _278, MEM[(const unsigned char *)_3386 + 1B]
	ldrb	w3, [x1, 2]	// _276, MEM[(const unsigned char *)_3386 + 2B]
// sobel_filter.cpp:206:             grayscale_G * green +
	ldrb	w4, [x1], 3	// _281, MEM[(const unsigned char *)_3386]
// sobel_filter.cpp:205:             grayscale_R * red +
	mul	w0, w0, w20	// tmp1385, _278, tmp1437
	madd	w3, w21, w3, w0	// tmp1389, tmp1436, _276, tmp1385
// sobel_filter.cpp:206:             grayscale_G * green +
	ubfiz	w0, w4, 3, 13	// tmp1393, _281,,
	add	w0, w0, w4	// tmp1394, tmp1393, _281
// sobel_filter.cpp:204:         uint16_t intermediate_gray_pixel =
	add	w0, w3, w0, lsl 1	// tmp1399, tmp1389, tmp1394,
// sobel_filter.cpp:212:                 intermediate_gray_pixel >> 8
	ubfx	x0, x0, 8, 8	// tmp1402, tmp1399,,
// sobel_filter.cpp:210:         grayFrame[x] =
	strb	w0, [x5, x2]	// tmp1402, MEM[(uchar *)_3383 + ivtmp.543_3392 * 1]
// sobel_filter.cpp:196:     for (int x = 0; x < coloredFrame.cols; x++)
	add	x2, x2, 1	// ivtmp.543, ivtmp.543,
	ldr	w0, [x8, 12]	//, coloredFrame_38(D)->cols
	cmp	w0, w2	// coloredFrame_38(D)->cols, ivtmp.543
	bgt	.L137		//,
// sobel_filter.cpp:242:     for (int y = 0; y < newRows; y++)
	ldr	w0, [sp, 104]	//, %sfp
	add	x16, x16, 1	// ivtmp.588, ivtmp.588,
	cmp	w9, w0	// _8, newRows
	blt	.L134		//,
.L170:
// sobel_filter.cpp:292: }
	ldp	x19, x20, [sp, 16]	//,,
	ldp	x21, x22, [sp, 32]	//,,
	ldp	x23, x24, [sp, 48]	//,,
	ldp	x25, x26, [sp, 64]	//,,
	ldp	x27, x28, [sp, 80]	//,,
	ldp	x29, x30, [sp], 176	//,,,
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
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
.L145:
	.cfi_restore_state
	add	x6, x25, x11	// _3374, _74, _58
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mov	x2, 0	// ivtmp.549,
.L125:
	add	x30, x4, 2	// _3378, _95,
	add	x28, x5, 2	// _3377, _89,
	str	w9, [sp, 120]	// _8, %sfp
	add	x27, x4, 1	// _3379, _95,
	add	x26, x3, 1	// _3376, _39,
	add	x25, x3, 2	// _3375, _39,
	.p2align 3,,7
.L131:
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w1, [x27, x2]	// _22, MEM[(const uchar *)_3379 + ivtmp.549_3381 * 1]
	ldrb	w17, [x4, x2]	// _30, MEM[(const uchar *)_95 + ivtmp.549_3381 * 1]
	ldrb	w12, [x30, x2]	// _12, MEM[(const uchar *)_3378 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	neg	w1, w1, lsl 1	// tmp1352, _22,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w9, [x5, x2]	// _316, MEM[(const uchar *)_89 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w1, w1, w17	// _17, tmp1352, _30
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w0, [x28, x2]	// _804, MEM[(const uchar *)_3377 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w24, w12, w17	// _11, _12, _30
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	sub	w12, w1, w12	// _10, _17, _12
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w11, [x3, x2]	// _809, MEM[(const uchar *)_39 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	sub	w9, w24, w9, lsl 1	// sumX, _11, _316,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w17, [x26, x2]	// _814, MEM[(const uchar *)_3376 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	add	w0, w9, w0, lsl 1	// sumX_806, sumX, _804,
// sobel_filter.cpp:269:                     sumX += pixel * sobel_Gx[dy][dx];
	ldrb	w1, [x25, x2]	// _819, MEM[(const uchar *)_3375 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:270:                     sumY += pixel * sobel_Gy[dy][dx];
	add	w12, w12, w11	// sumY, _10, _809
	sub	w0, w0, w11	// _810, sumX_806, _809
	add	w17, w12, w17, lsl 1	// sumY, sumY, _814,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w0, w0, w1	// sumX_820, _810, _819
	csneg	w0, w0, w0, pl	// _822, sumX_820, sumX_820,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	adds	w1, w17, w1	// sumY_821, sumY, _819
	csneg	w1, w1, w1, pl	// _823, sumY_821, sumY_821,
// sobel_filter.cpp:274:             int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
	add	w0, w0, w1	// _824, _822, _823
// /usr/include/c++/14/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	w0, 255	// _824,
	csel	w0, w0, w15, le	// _824, _824, tmp1425,
// sobel_filter.cpp:278:             outputPtr[x] = static_cast<uchar>(clamped);
	strb	w0, [x6, x2]	// _824, MEM[(uchar *)_3374 + ivtmp.549_3381 * 1]
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	add	x2, x2, 1	// ivtmp.549, ivtmp.549,
	cmp	w14, w2	// niters.379, ivtmp.549
	bgt	.L131		//,
	ldr	w9, [sp, 120]	//, %sfp
	b	.L132		//
.L146:
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mov	x2, 0	// ivtmp.549,
	b	.L125		//
.L126:
	mov	w24, w14	// niters.458, niters.379
// sobel_filter.cpp:258:         for (int x = 0; x < newCols; x++)
	mov	w1, 0	// tmp.461,
// /usr/include/opencv4/opencv2/core/mat.inl.hpp:716:     return (_Tp*)(data + step.p[0] * y);
	mov	w26, 0	// niters_vector_mult_vf.381,
	b	.L144		//
.L167:
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	add	x20, sp, 144	// tmp774,,
	adrp	x1, .LC7	// tmp773,
	add	x1, x1, :lo12:.LC7	//, tmp773,
	mov	x0, x20	//, tmp774
.LEHB24:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE24:
// sobel_filter.cpp:222:     CV_Assert(coloredFrame.type() == CV_8UC3);
	adrp	x3, .LC2	// tmp776,
	adrp	x2, .LC11	// tmp778,
	mov	x1, x20	//, tmp774
	add	x3, x3, :lo12:.LC2	//, tmp776,
	add	x2, x2, :lo12:.LC11	//, tmp778,
	mov	w4, 222	//,
	mov	w0, -215	//,
.LEHB25:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE25:
.L119:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 160	// tmp826,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 86	// tmp827,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 144	// tmp825,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x2, 0	//,
	add	x1, sp, 136	//,,
	mov	x0, x20	//, tmp825
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	stp	x4, x3, [sp, 136]	// tmp827, tmp826,
.LEHB26:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE26:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x5, .LC14	// tmp832,
	add	x5, x5, :lo12:.LC14	// tmp831, tmp832,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x7, [sp, 136]	// MEM[(long unsigned int *)_16], MEM[(long unsigned int *)_16]
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x6, x0	// _131, tmp1442
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp843,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldr	q31, [x5, 64]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"]
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	adrp	x2, .LC11	// tmp845,
	mov	x1, x20	//, tmp825
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x6, [sp, 144]	// _131, MEM[(struct basic_string *)_35]._M_dataplus._M_p
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp843,
	add	x2, x2, :lo12:.LC11	//, tmp845,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q29, q28, [x5]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	mov	w4, 234	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x7, [sp, 160]	// MEM[(long unsigned int *)_16], MEM[(struct basic_string *)_35].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	str	q31, [x6, 64]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)_131]
	ldp	q31, q30, [x5, 32]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],
	ldr	x5, [x5, 78]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"]
	stp	q29, q28, [x6]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],* _131
	str	x5, [x6, 78]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)_131]
	stp	q31, q30, [x6, 32]	// MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"], MEM <char[1:86]> [(void *)"grayRows.type() == CV_8UC1 && grayRows.rows == 3 && grayRows.cols == coloredFrame.cols"],
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldp	x5, x6, [sp, 136]	// __dnew.5_135, MEM[(struct basic_string *)_35]._M_dataplus._M_p,
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 152]	// __dnew.5_135, MEM[(struct basic_string *)_35]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_137]
.LEHB27:
// sobel_filter.cpp:234:     CV_Assert(grayRows.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE27:
.L169:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	add	x20, sp, 144	// tmp790,,
	adrp	x1, .LC13	// tmp789,
	add	x1, x1, :lo12:.LC13	//, tmp789,
	mov	x0, x20	//, tmp790
.LEHB28:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE28:
// sobel_filter.cpp:224:     CV_Assert(coloredFrame.cols >= 3);
	adrp	x3, .LC2	// tmp792,
	adrp	x2, .LC11	// tmp794,
	mov	x1, x20	//, tmp790
	add	x3, x3, :lo12:.LC2	//, tmp792,
	add	x2, x2, :lo12:.LC11	//, tmp794,
	mov	w4, 224	//,
	mov	w0, -215	//,
.LEHB29:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE29:
.L117:
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x3, sp, 160	// tmp802,,
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	x4, 88	// tmp803,
// /usr/include/c++/14/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	add	x20, sp, 144	// tmp801,,
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x2, 0	//,
	add	x1, sp, 136	//,,
	mov	x0, x20	//, tmp801
// /usr/include/c++/14/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	stp	x4, x3, [sp, 136]	// tmp803, tmp802,
.LEHB30:
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm		//
.LEHE30:
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	adrp	x5, .LC5	// tmp808,
	add	x5, x5, :lo12:.LC5	// tmp807, tmp808,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	ldr	x7, [sp, 136]	// MEM[(long unsigned int *)_16], MEM[(long unsigned int *)_16]
// /usr/include/c++/14/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	x6, x0	// _119, tmp1441
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x3, .LC2	// tmp819,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q31, q28, [x5]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	adrp	x2, .LC11	// tmp821,
	mov	x1, x20	//, tmp801
// /usr/include/c++/14/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	str	x6, [sp, 144]	// _119, MEM[(struct basic_string *)_35]._M_dataplus._M_p
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	add	x3, x3, :lo12:.LC2	//, tmp819,
	add	x2, x2, :lo12:.LC11	//, tmp821,
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	ldp	q30, q29, [x5, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	mov	w4, 230	//,
	mov	w0, -215	//,
// /usr/include/c++/14/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	str	x7, [sp, 160]	// MEM[(long unsigned int *)_16], MEM[(struct basic_string *)_35].D.33977._M_allocated_capacity
// /usr/include/c++/14/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	stp	q31, q28, [x6]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],* _119
	ldr	q31, [x5, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	stp	q30, q29, [x6, 32]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"],
	ldr	x5, [x5, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"]
	str	q31, [x6, 64]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_119]
	str	x5, [x6, 80]	// MEM <char[1:88]> [(void *)"sobelFrame.type() == CV_8UC1 && sobelFrame.rows == newRows && sobelFrame.cols == newCols"], MEM <char[1:88]> [(void *)_119]
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	ldp	x5, x6, [sp, 136]	// __dnew.5_123, MEM[(struct basic_string *)_35]._M_dataplus._M_p,
// /usr/include/c++/14/bits/basic_string.h:223:       { _M_string_length = __length; }
	str	x5, [sp, 152]	// __dnew.5_123, MEM[(struct basic_string *)_35]._M_string_length
// /usr/include/c++/14/bits/char_traits.h:350: 	__c1 = __c2;
	strb	wzr, [x6, x5]	//, MEM[(char_type &)_125]
.LEHB31:
// sobel_filter.cpp:230:     CV_Assert(sobelFrame.type() == CV_8UC1 &&
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE31:
.L168:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	add	x20, sp, 144	// tmp782,,
	adrp	x1, .LC12	// tmp781,
	add	x1, x1, :lo12:.LC12	//, tmp781,
	mov	x0, x20	//, tmp782
.LEHB32:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.1		//
.LEHE32:
// sobel_filter.cpp:223:     CV_Assert(coloredFrame.rows >= 3);
	adrp	x3, .LC2	// tmp784,
	adrp	x2, .LC11	// tmp786,
	mov	x1, x20	//, tmp782
	add	x3, x3, :lo12:.LC2	//, tmp784,
	add	x2, x2, :lo12:.LC11	//, tmp786,
	mov	w4, 223	//,
	mov	w0, -215	//,
.LEHB33:
	bl	_ZN2cv5errorEiRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcS9_i		//
.LEHE33:
.L147:
.L166:
// /usr/include/c++/14/bits/basic_string.h:809:       { _M_dispose(); }
	mov	x19, x0	// tmp1444,
	mov	x0, x20	//, tmp782
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv		//
	mov	x0, x19	//, tmp1409
.LEHB34:
	bl	_Unwind_Resume		//
.LEHE34:
.L151:
	b	.L166		//
.L149:
	b	.L166		//
.L148:
	b	.L166		//
.L150:
	b	.L166		//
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
	.uleb128 .L147-.LFB13767
	.uleb128 0
	.uleb128 .LEHB26-.LFB13767
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB27-.LFB13767
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L151-.LFB13767
	.uleb128 0
	.uleb128 .LEHB28-.LFB13767
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB29-.LFB13767
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L149-.LFB13767
	.uleb128 0
	.uleb128 .LEHB30-.LFB13767
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB31-.LFB13767
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L150-.LFB13767
	.uleb128 0
	.uleb128 .LEHB32-.LFB13767
	.uleb128 .LEHE32-.LEHB32
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB33-.LFB13767
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L148-.LFB13767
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
