Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CE060A383C
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 21:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lrfMG+CC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jllZq3qprz2xjP;
	Fri, 11 Dec 2026 08:04:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796936691;
	cv=none; b=eC1SgX/+XVlNg5NR/tzzGOv7DBCG4CeSWHVe/dmjfIXGKRnysw+mXVpkxznJz6hWtwQsC7iP2kd+/lDbG9YdAIp5bH3nu1WPd0/3mjEDBU+0IrZ5+iGV+mdFsfkX8NuSihQmaHRcU+sTd2k9qJaq1HZOKLD+XC3tULrvDG9avps932gkgAaJucaKELXnOr/lymZE0k1tFQLzd3kfU2NflD4s7/wIvkfo1yEGdKYuq7IMQz4t1Z+bQrGxluXeC+gD/k9lJ7pQFZY9N2O9VRHb+SPtLmZX+5+HxG0bHZzT+w7i6glHSvL54AB8rTf1Jy3cLkSIqFF4hqtlgUj2vVpT2g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796936691; c=relaxed/relaxed;
	bh=6FSQkmHx/f9F6xqbFM3xRSGtrJxzmXf8GGyRTviIW2E=;
	h=From:Subject:Date:Message-Id:MIME-Version:To:Cc:Content-Type:
	 References; b=Pfo2jlAgwCLqqueFGwj1IEjr4Biezzzqskk8R5SpxPt5X4a59251WftCuudJkA09lSR5ED5wnnQRzCDp+r7GSF9Ut9monyQ7R7OGyN91EWLYhvAu61e5MsMQYRrEQ+hjchzemUhx5Ce7+5Cy0c/uyHooMPCfo210ggvWRBDUYKz4zIKavYw0HXrhToFmUtuWeq4SiOW0IOh6BfihLe4S5KGbrtRUY122R2FM6eWFbqtayNIC1u1XpzblYwC52d3dyoXf+e9vmv8ddkWl/e/zBpuiOBZv43t+XZviJoRFaxx07rg6mFYfLMxA5dOSiUYEvdcCWedO+T6DSk5OICFMqw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lrfMG+CC; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lrfMG+CC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jllZm57zBz2xSZ
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 08:04:45 +1100 (AEDT)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210434euoutp01faeb42a03abe4e462db5aee13e5e885d~wAGKhIRja2042420424euoutp01G;
	Thu, 10 Dec 2026 21:04:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210434euoutp01faeb42a03abe4e462db5aee13e5e885d~wAGKhIRja2042420424euoutp01G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936674;
	bh=6FSQkmHx/f9F6xqbFM3xRSGtrJxzmXf8GGyRTviIW2E=;
	h=From:Subject:Date:To:Cc:References:From;
	b=lrfMG+CC4omVEjoYkYKYrn6EHLT4UvFO8AU/XRZxUrPB8/HgDQLy3xZOrCXySAzJW
	 jSJlProW7Bu7vQow4TwCFQSxrjqs4uPYGOdIeQoKlivJAUCD6tVwkFLIOkpR/Mezlp
	 rgv9ma4GmbrFQrwJEGHidU+ctAssmV0bRb4FrW0I=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3~wAGKEMc263131631316eucas1p1x;
	Thu, 10 Dec 2026 21:04:34 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210432eusmtip20060814481279b2c7f015f5a4a4113ac~wAGIDbhsc2245122451eusmtip2h;
	Thu, 10 Dec 2026 21:04:32 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Subject: [PATCH v4 00/18] lib/lz4: stop forking upstream LZ4, vendor it
 instead
Date: Thu, 10 Dec 2026 22:04:24 +0100
Message-Id: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
X-Mailing-List: linux-erofs@lists.ozlabs.org
List-Id: <linux-erofs.lists.ozlabs.org>
List-Help: <mailto:linux-erofs+help@lists.ozlabs.org>
List-Owner: <mailto:linux-erofs+owner@lists.ozlabs.org>
List-Post: <mailto:linux-erofs@lists.ozlabs.org>
List-Subscribe: <mailto:linux-erofs+subscribe@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANgTG2sC/23O2wrCMAwG4FcZvbbSdnUernwP8aKHxBXcOtqtq
	GPvbh2ioLsJ/CH5kpFECA4iORQjCZBcdL7NQa4KYmrVXoA6mzMRTFRszyS9PiRN0Fof6NDFPoB
	qqNRG5AHLEA3Jm10AdLdZPZ1zrl3sfbjPRxJ/dd+e2Cx6iVNGudkiahDcSH2MqolDe1kb35CXm
	MRH4ZxVy4rICgCTpkRmt9b8K+VXyWVZKbOiNqVGVDuB+ueXaZqeqYBBNEQBAAA=
X-Change-ID: 20260904-lz4-vendor-upstream-4bc2202d0ffc
To: Michal Wilczynski <m.wilczynski@samsung.com>,  Nathan Chancellor
	<nathan@kernel.org>,  Nick Desaulniers <ndesaulniers@google.com>,  Bill
	Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,  Richard
	Henderson <richard.henderson@linaro.org>,  Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,  Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,  "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>,  Helge Deller <deller@gmx.de>,
	Heiko Carstens <hca@linux.ibm.com>,  Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>,  Christian Borntraeger
	<borntraeger@linux.ibm.com>,  Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>,  Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>,  Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,  Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org,  Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>,  Gao Xiang
	<xiang@kernel.org>, Juhyung Park <qkrwngud825@gmail.com>,  Chao Yu
	<chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>,  Eric Biggers
	<ebiggers@kernel.org>,  Herbert Xu <herbert@gondor.apana.org.au>,  David
	Laight <david.laight.linux@gmail.com>,  Sungguk <sungguk.na@samsung.com>,
	Jaehoon Chung <jh80.chung@samsung.com>,  Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=20729;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=57NA9XORqhm8ICDis2hMbcP9d+ZkkjrZkKBzfoMxXsA=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9++fLLcfbdAVvUhd965G8su7ma5Lxs598OV5OyNv
	0r+FvnIdZSyMIhxMMiKKbKc3RhtJPmP4Wn58ce/YOawMoEMYeDiFICJRDgxMrS1mCwKNNZ6125y
	snB+j/B03nSPVqvAyTZrfK/Hp9zKncXwPzC284uiwqFQxb2pXwzPd25u+7ExyzlSMOnGlFhmlbd
	nmAE=
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
X-EPHeader: CA
X-CMS-RootMailID: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
References: <CGME20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3@eucas1p1.samsung.com>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The in-kernel LZ4 is a fork. The decompressor was last synced with
upstream v1.8.3 in 2018 and the compressor with v1.7.3 in 2017, both by
hand. Upstream has made over 600 commits against lib/ since, and the gap
is maintained one cherry-pick at a time.

That has left real bugs in place: for example, the forked
LZ4_decompress_fast() has no bounds checks on its input, so corrupted
input reads past its end and before the output buffer.

This series vendors the upstream sources unmodified and adapts them at
build time, so a re-sync becomes a directory copy:

  upstream/lz4.c, upstream/lz4.h    verbatim upstream sources
  upstream/lz4hc.c, upstream/lz4hc.h
  lz4_deps.h                        the build environment
  lz4_kernel_api.h                  hands the LZ4 names back
  freestanding/                     ISO C headers -nostdinc drops
  lz4_compress.c                    the kernel's entry points
  lz4_decompress.c
  lz4hc_compress.c

Patches 1-5 prepare the fork: the pre-boot decompressor moves off
LZ4_decompress_fast(), which then goes, and zram and f2fs size their
streams by the library's constants and the new lz4hc_mem_compress()
rather than sizeof(). Patch 6 imports the v1.11.1 release, and patches
7-10 take four upstream commits merged on its dev branch since, each
by its upstream commit ID: the in-place decompression margin erofs
relies on, a rename of the local variable "current", and two lz4hc
speedups for small blocks. They go at the next re-sync to a release
that has them. Patches 11-16 add the build environment and switch the
compressor, HC compressor and decompressor over one at a time. Patch
17 (S. Biplab Raut) adds KUnit tests, and patch 18 gives lib/lz4 its
first MAINTAINERS entry.

This is meant to go through Andrew's tree and is based on linux-next,
which carries the zram rework the lz4 backends saw this cycle; patch 12
needs acks from the boot maintainers, and patch 5 from f2fs.

The exported API changes in four ways.

The three stream types become incomplete. <linux/lz4.h> spelled out
their layout for the fork's benefit, upstream headers define the same
types and lib/decompress_unlz4.c ends up with both in one translation
unit. Callers allocate LZ4_MEM_COMPRESS, lz4hc_mem_compress(level) or
LZ4_MEM_DECOMPRESS bytes instead of sizeof(), as every caller but zram
already did. Each conversion patch makes its own type incomplete so no
step leaves the tree broken.

Sixteen macros go with them: the hash geometry (LZ4_HASHLOG,
LZ4_HASHTABLESIZE, LZ4_HASH_SIZE_U32, LZ4HC_DICTIONARY_LOGSIZE,
LZ4HC_MAXD, LZ4HC_MAXD_MASK, LZ4HC_HASH_LOG, LZ4HC_HASHTABLESIZE,
LZ4HC_HASH_MASK) and the sizes derived from it (LZ4_MEMORY_USAGE,
LZ4_STREAMSIZE{,_U64}, LZ4_STREAMHCSIZE{,_SIZET},
LZ4_STREAMDECODESIZE{,_U64}). They existed to lay out structures the
fork defined here; none has an in-tree user outside lib/lz4.
LZ4_compressBound() goes too: a static inline whose only caller was
lib/decompress_unlz4.c, now using the LZ4_COMPRESSBOUND() macro.

LZ4_MEM_DECOMPRESS, LZ4HC_MEM_COMPRESS_OPT, LZ4HC_OPT_MIN_CLEVEL and
lz4hc_mem_compress() are new.

LZ4_decompress_fast(), LZ4_decompress_fast_continue() and
LZ4_decompress_fast_usingDict() go. Upstream has deprecated them since
v1.9, and their last in-tree user, the pre-boot decompressor, now uses
LZ4_decompress_safe().

Four behaviour changes come from upstream. I have kept them rather
than patch the vendored sources, which is the divergence this series
removes.

 - LZ4HC levels 10 to 12 select upstream's optimal parser, and levels
   above 12 compress as 12. The fork had no optimal parser - level only
   scaled search depth - and its levels 10-16 compressed within 0.2% of
   its level 9, 0.05% on 4K pages. The parser's ~64K workspace follows
   the state (LZ4_STREAMHC_EXTSIZE), so callers allocate
   lz4hc_mem_compress(level) bytes: 64K more than LZ4HC_MEM_COMPRESS
   from level 10 up, nothing more below. A caller that still allocates
   LZ4HC_MEM_COMPRESS and asks for level 10 or more now writes past its
   state; the in-tree ones allocate by lz4hc_mem_compress() or, like
   crypto's lz4hc, compress at level 9, and patch 17's tests catch it
   under KASAN. The parser suits data compressed once and read many
   times. Level 12 against the fork's level 16, in independent blocks,
   library level with the kernel's code generation flags:

                       binary            kernel source
       block      size     speed      size     speed
          4K    -0.07%     -80%     -0.29%     -54%
         16K    -0.10%     -80%     -0.45%     -44%
         64K    -0.14%     -79%     -0.63%     -33%
        256K    -0.18%     -78%     -0.73%     -21%

   Level 10 is seldom worth it: on the binary from 64K up it is 1%
   larger than level 9, in upstream's own lz4 tool too. f2fs and zram
   get these levels as upstream has them. On a 4K page the parser makes
   the output at most ~0.25% smaller while compressing 2-4 times
   slower, so a zram setting of 10 or more is slower after this series
   than before; levels 9 and below are not affected.

 - erofs decompresses a pcluster in place when the slack after the
   output is at least LZ4_DECOMPRESS_INPLACE_MARGIN(compressed size).
   Upstream's fast decode loop copies matches in 64-byte steps since
   v1.11.0 and needs more than v1.11.1's (compressedSize >> 8) + 32;
   patch 7 takes upstream's + 65, which takes a 4K pcluster's margin
   from 48 to 81 bytes.

 - LZ4_decompress_safe_partial() with a zero-length target returns 0
   rather than -1, matching upstream since 725cb0aafdf7. No in-tree
   caller depends on it.

 - The compressors require wrkmem aligned to 8 bytes. Upstream checks
   this and LZ4_initStream() returns NULL, which upstream's own callers
   then dereference or ignore. The entry points check the alignment
   themselves, warn once and fail the call. Every in-tree caller uses
   kmalloc() or vmalloc() and is already aligned; <linux/lz4.h> now
   documents the requirement.

The layout follows lib/zstd, except that LZ4 has no upstream import
tool or deps header, so the glue lives outside the vendored files.

The import is the v1.11.1 release tag, unmodified, plus the four
upstream commits of patches 7-10:

  3d5c81017890  lz4 PR #2104  enlarge LZ4_DECOMPRESS_INPLACE_MARGIN()
  6f4ce6b867f6  lz4 PR #2112  rename local variable current to curIndex
  e04b4e2a86fa  lz4 PR #2230  lz4hc: less pattern analysis
  8ea12870852f  lz4 PR #2235  lz4hc: faster search without a dict

v1.11.0 contains the three upstream commits v2 backported on top of
v1.10.0, and v1.11.1 fixes LZ4_resetStreamHC() on uninitialised memory
and turns on the fast decode loop on ppc64.

checkpatch reports about 3400 errors against patch 6, and a few against
patches 7-10: upstream's coding style, and no SPDX tags, in files kept
verbatim.

Measured in the kernel: three kernels differing only in lib/lz4, booted
one core under KVM, each reading 1.3GB of kernel source from an LZ4
erofs image with the page cache dropped before every pass, median of
140 passes on an idle machine. The middle column is upstream v1.11.1
with LZ4_FAST_DEC_LOOP=0, to separate the version bump from the decode
loop upstream added in v1.9.0.

                        erofs read, MB/s
  erofs cluster    today   v1.11.1   + fast loop    net
             4K     2131      2155          2356   +11%
            64K     2602      2627          2869   +10%

The same three decoders at the library level, each block decoded on
its own as zram does a page: x86_64, the kernel's code generation flags
(no SSE), median of 21 interleaved runs, on upstream's datagen with a
fixed seed (byte-identical anywhere) and on a tar of kernel sources:

                                 decompression, MB/s
  corpus           block  ratio    today   v1.11.1  + fast loop   net
  datagen -s0 -P60   4K  1.09x     4451      4446         5660   +27%
                    16K  1.34x     3835      3825         5022   +31%
                    64K  1.90x     4620      4651         5617   +22%
                   256K  1.92x     6665      6767         8160   +22%
  kernel source tar  4K  2.31x     3616      3527         4136   +14%
                    16K  2.60x     3641      3569         4176   +15%
                    64K  2.85x     3640      3570         4097   +13%
                   256K  2.98x     4022      4078         4741   +18%

Compression measured in zram: one core under KVM, 20 passes in each of 5
boots per kernel, kernels interleaved, median of the per-boot ratios
against today's kernel. The data is the anonymous memory of four
programs started fresh (Firefox and Chrome headless on local pages, cc1
compiling kernel/sched/core.c, Python running scripts/kernel-doc),
same-filled pages dropped, 27-32MB each. lz4 is the same with or without
patches 9-10:

                 lz4 speed   size
  Firefox          -0.1%   -1.47%
  Chrome           +0.1%   -0.43%
  gcc (cc1)        +1.2%   -0.43%
  Python            0.0%   -0.44%

lz4hc write speed, v1.11.1 alone and with all 18 patches:

                           no dictionary        16K dictionary
                       lz4hc:3   :6     :9    lz4hc:3   :6     :9
  Firefox  v1.11.1        -6%   -4%    -1%       -7%   -4%   -32%
           this series    -1%   +2%   +11%       -4%   -2%    +2%
  Chrome   v1.11.1        -6%   -3%    +2%       -6%   -3%   -32%
           this series     0%   +3%   +10%       -4%   -1%     0%
  cc1      v1.11.1        -6%   -3%    -2%       -6%   -3%   -34%
           this series    -1%   +4%    +9%       -4%   -1%    -6%
  Python   v1.11.1        -5%   -2%    -6%       -6%   -4%   -40%
           this series    -1%   +4%    +9%       -6%    0%    -5%

lz4 is within 2% of today and compresses up to 1.5% smaller; on
synthetic data it is within 3%. lz4hc compresses up to 0.15% smaller
on program memory. On v1.11.1 alone it is slower at most levels, up to
40% at zram's default level 9 with a dictionary; the section at the
end explains it. With patches 9-10 it is faster than today at levels 6
and 9 without a dictionary, within 1% at level 3, and within 6% with a
dictionary. On a binary and on upstream's datagen output, lz4hc with a
dictionary stays 6-11% slower. Patches 13 and 14 have library-level
numbers.

The cost is size: lib/lz4 grows from 45K to 119K of text on x86_64,
the compressors most (lz4 21K to 40K, lz4hc 12K to 64K). That is
upstream code the fork never had; patches 9-10 account for 28K of
lz4hc's, by building the hash chain search once per case.

========================================================================
Background: lz4hc on small blocks, and the upstream changes
========================================================================

This explains the v1.11.1 lz4hc numbers above and patches 9-10.

The time goes to LZ4HC_InsertAndGetWiderMatch(), which every lz4hc level
runs. Since the fork it has gained a separate maximum match length
(upstream 502b02b44630), an external dictionary branch and the level 9+
pattern analysis, and it now keeps more values live than x86_64 has
registers; perf shows no extra cache or branch misses. On zram's 4K
pages of program memory that costs 2-7% at levels 3 and 6 and, with a
dictionary, about a third at level 9.

I reported this upstream with measurements and two pull requests,

 1. https://github.com/lz4/lz4/pull/2230 (merged, e04b4e2a86fa)
    Pattern analysis is compiled out of levels 3-8, and at levels 9-10
    runs only for long runs of a repeated value. Same output at levels
    3-8.
 2. https://github.com/lz4/lz4/pull/2235 (merged, 8ea12870852f)
    Builds the hash chain search a second time without the external
    dictionary branch, for input without a dictionary, and checks the
    maximum match length on pointers the search already holds. Same
    output.

Both are in upstream's dev branch but not in a release yet, so patches
9 and 10 take them by commit ID. zram write speed against today's
kernel, same setup as above, plus four synthetic inputs; the v1.11.1
rows here and above are from a run the day before:

                           no dictionary        16K dictionary
                       lz4hc:3   :6     :9    lz4hc:3   :6     :9
  binary   v1.11.1        -7%   -6%   -12%       -7%   -6%   -24%
           + 1            -6%   -4%    -6%       -5%   -5%    -5%
           + 1 + 2        -2%    0%    -2%       -6%   -6%    -6%
  kernel   v1.11.1        -6%   -3%    +1%       -6%   -3%    -7%
  source   + 1            -3%   -1%    +5%       -2%    0%    +4%
           + 1 + 2        -1%   +2%    +8%       -5%    0%    +4%
  datagen  v1.11.1       -14%  -14%   -14%      -12%  -11%   -11%
           + 1            -8%   -8%   -12%       -8%   -7%    -9%
           + 1 + 2        -3%   -4%     0%      -10%   -9%   -11%
  byte     v1.11.1        -2%   -1%  +186%       -1%   +1%  +259%
  runs     + 1            -2%    0%  +186%       -1%   -2%  +259%
           + 1 + 2        -2%    0%  +186%       -1%   +1%  +257%

With a dictionary, 2 leaves the dictionary search as it was but
makes it about 2% slower at level 3 than with 1 alone: gcc inlines
both copies of the search into one function, which grows from 28K
to 47K. Keeping the dictionary copy out of line makes it about 2%
faster than with 1 alone at levels 3 and 6, and I have offered that
upstream.

---
Changes in v4:
- Drop v3's patch 13, which had zram compress lz4hc levels above 9 as
  level 9: zram passes the levels through (Sergey)
- Drop v3's patches 16-18, which took the unmerged lz4 PRs #2216 and
  #2217 (Sergey). Upstream reworked them into #2230 and #2235, merged
  on its dev branch; new patches 9 and 10 take those by commit ID
- New patches 7 and 8 take upstream's in-place margin fix (#2104) and
  its rename of "current" (#2112) by commit ID (Gao Xiang, Juhyung
  Park). The decompressor switch no longer overrides
  LZ4_DECOMPRESS_INPLACE_MARGIN, and the build environment no longer
  saves and restores the current macro for arc
- Remeasure zram, and patch 14's library-level lz4hc numbers, with
  the upstream commits; drop the section on the unmerged PRs
- Link to v3: https://lore.kernel.org/r/20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com

Changes in v3:
- Rebase on linux-next (next-20261201), which carries this cycle's
  rework of zram's lz4 backends (Sergey)
- Patch 8 also covers alpha's new pre-boot decompressor stub
- Import upstream v1.11.1 instead of v1.10.0; the three backports are
  in the release, so patches 5-7 of v2 go
- Drop v2's patch 3: linux-next's zram resets the lz4hc dictionary
  stream once in setup_params (Sergey)
- New patch 4 has zram size its streams by LZ4_MEM_COMPRESS and
  lz4hc_mem_compress(), so the lib/lz4 patches no longer touch
  drivers/block/zram (Sergey)
- Keep LZ4HC levels 10-12 as upstream has them rather than clamping
  them to 9: new patch 3 adds lz4hc_mem_compress(), patches 4 and new 5
  have zram and f2fs size their lz4hc states by it
- New patch 13: zram compresses lz4hc levels above 9 as level 9, since
  on a page the optimal parser takes 2-5 times as long for under 0.3%
  smaller output
- New patch 14: KUnit tests for lib/lz4 (S. Biplab Raut), with the HC
  level test sizing its work memory by lz4hc_mem_compress()
- Fold the in-place margin into the decompressor switch (Gao Xiang),
  and widen it to upstream dev's (compressedSize >> 8) + 65 (lz4 PR
  #2104) for v1.11's 64-byte match copies; +65 is upstream's bound,
  where an earlier reply in the v2 thread said +68
- Patch 1 decodes with LZ4_decompress_safe() rather than the partial
  variant, and rejects an image that ends before its stated size
- Restore the current macro after the vendored sources: fixes the arc
  allmodconfig build (kernel test robot)
- Predefine LZ4_FORCE_NOINLINE, new in v1.11, which the kernel's
  noinline macro otherwise expands inside
- Remeasure everything with v1.11.1
- Measure compression in zram; explain the lz4hc slowdown on small
  blocks and the upstream changes that would fix it, in a separate
  section at the end
- New patches 16-18, optional and last: take the two lz4hc changes
  filed upstream as lz4 pull requests #2216 and #2217, and leave out
  pattern analysis, so lz4hc in zram is faster than today at levels 6
  and 9 on program memory instead of slower
- Link to v2: https://lore.kernel.org/r/20261106-lz4-vendor-upstream-v2-0-ee04c3f0d7dc@samsung.com

Changes in v2:
- Drop the RFC prefix
- New patches 1-2: move the pre-boot decompressor to
  LZ4_decompress_safe_partial() and remove LZ4_decompress_fast() and its
  variants from the fork, ahead of the import (Sergey)
- New patch 3: zram's lz4hc backend resets its stream once, not per page
- New patches 6-7: backport upstream's arm64 fast decode loop (Sergey)
  and its match length limit fix
- New patch 12: widen LZ4_DECOMPRESS_INPLACE_MARGIN for the fast decode
  loop
- Compressor entry points check wrkmem alignment, warn and fail (Sergey)
- Patch 13 names the upstream counterpart of each retired local patch
  (Sergey)
- MAINTAINERS: also cover lib/decompress_unlz4.c and
  include/linux/decompress/unlz4.h (Eric)
- Remeasure erofs reads with more runs on an idle machine
- Link to v1: https://lore.kernel.org/r/20260925-lz4-vendor-upstream-v1-0-1c7ffbe21c4b@samsung.com

---
Michal Wilczynski (17):
      lib/decompress_unlz4: use LZ4_decompress_safe() before boot
      lib/lz4: remove LZ4_decompress_fast() and its variants
      lib/lz4: add lz4hc_mem_compress()
      zram: lz4/lz4hc: size the streams by the library's constants
      f2fs: size the lz4hc context by the compression level
      lib/lz4: import upstream LZ4 sources verbatim
      lib/lz4: take upstream's larger in-place decompression margin
      lib/lz4: take upstream's rename of the local variable current
      lib/lz4: take upstream's lz4hc pattern analysis rework
      lib/lz4: take upstream's lz4hc hash chain search without a dictionary
      lib/lz4: add the build environment for the vendored sources
      arch: boot: put the LZ4 freestanding headers on the decompressor path
      lib/lz4: switch the compressor to the vendored sources
      lib/lz4: switch the HC compressor to the vendored sources
      lib/lz4: switch the decompressor to the vendored sources
      lib/lz4: replace lz4_kernel_api.h's prototypes with <linux/lz4.h>
      MAINTAINERS: add an entry for the LZ4 compression library

S. Biplab Raut (1):
      lib/lz4: add KUnit tests for compression and decompression

 Documentation/filesystems/f2fs.rst   |    2 +
 MAINTAINERS                          |   10 +
 arch/alpha/boot/compressed/Makefile  |    3 +
 arch/arm/boot/compressed/Makefile    |    3 +
 arch/mips/boot/compressed/Makefile   |    4 +
 arch/parisc/boot/compressed/Makefile |    3 +
 arch/s390/boot/Makefile              |    3 +
 arch/x86/boot/compressed/Makefile    |    3 +
 drivers/block/zram/backend_lz4.c     |    6 +-
 drivers/block/zram/backend_lz4hc.c   |   13 +-
 fs/f2fs/compress.c                   |    2 +-
 include/linux/lz4.h                  |  261 +--
 lib/Kconfig                          |   15 +
 lib/decompress_unlz4.c               |   22 +-
 lib/lz4/.kunitconfig                 |    5 +
 lib/lz4/Makefile                     |   17 +-
 lib/lz4/freestanding/limits.h        |   14 +
 lib/lz4/freestanding/stddef.h        |   15 +
 lib/lz4/freestanding/stdint.h        |   14 +
 lib/lz4/freestanding/string.h        |   14 +
 lib/lz4/lz4_compress.c               |  946 +----------
 lib/lz4/lz4_decompress.c             |  724 +--------
 lib/lz4/lz4_deps.h                   |  119 ++
 lib/lz4/lz4_kernel_api.h             |   34 +
 lib/lz4/lz4defs.h                    |  247 ---
 lib/lz4/lz4hc_compress.c             |  799 +--------
 lib/lz4/tests/Makefile               |    2 +
 lib/lz4/tests/lz4_kunit.c            |  912 +++++++++++
 lib/lz4/upstream/lz4.c               | 2955 ++++++++++++++++++++++++++++++++++
 lib/lz4/upstream/lz4.h               |  873 ++++++++++
 lib/lz4/upstream/lz4hc.c             | 2348 +++++++++++++++++++++++++++
 lib/lz4/upstream/lz4hc.h             |  402 +++++
 32 files changed, 8038 insertions(+), 2752 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260904-lz4-vendor-upstream-4bc2202d0ffc

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>


