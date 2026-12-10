Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546D3606D5C2
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=F2OuAaAQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jllb06Mzlz2yf5;
	Fri, 11 Dec 2026 08:05:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796936700;
	cv=none; b=Tfqbtl7sNcFfPlUGaKnRSSAjZ6JFIOgvBg0PCvBx64YDJV6gTXrPurp8DTb5eRHVzUSvpeVv+vf7i3c7PgIkCXoOfics0sZ2WMrACOYDLZ0QbNfdDVfzm3LTvkOGGrlqhyeig5jITy+yAlR7+atqdb7dNsgGQJSHd8wAdB+r4Sm5qse3Q9UmmPJXNmcvDW//Tvg7Bz2YCJTfWBB/fZVX49TqiEEOksIdk+EQDpR9OQZNQ3CPZDEZTe7Fb08edh0iE0UKQrYpR+dXFYAPgtwS916Qs/18mH0uvCoTBtVKveDwyietD5QDVk2JKN+tXr6kR72nayP6lP76QxYOyleEFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796936700; c=relaxed/relaxed;
	bh=ufoQSZ+GwSDjS7OOOPh3V5iC0P04A0ahCC9l9jPcP0Y=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=kxd3NaXvfEgviV9i0mTh59NJ9OSkG6/h2+xplwiwet5se0RhB3QwCHR4eAldob4tQ+ZNkPR5o7abdOQoUtN160qQ7p8RWBB3Y5j1y1lX7v457EZ2otlJjglRSF6f7vFENEHEMmhIHT+ppqc3uCp1KEG0hgbFrfjMaqI6075cfolG8mX43d6yRuAkVUHHVtP4gAdQcuk2mNpwF74HTFh7wnzawUy0knreD8BWdcRqvBJ+VhWIpHfTGZsHDdyzAusgY02+995j+gHRbZIUIBGlfPmZMpVWDo+dP5wrgSd1/8y691B/tSRDwlp3PTwijc6AUyFBUhmwT6bEaLsv40cJZg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=F2OuAaAQ; dkim-atps=neutral; spf=pass (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=F2OuAaAQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jllZz4Vg4z2ybK
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 08:04:59 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210449euoutp02642c9779ac2179348889386025152caf~wAGYeCPtY0166201662euoutp02R;
	Thu, 10 Dec 2026 21:04:49 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210449euoutp02642c9779ac2179348889386025152caf~wAGYeCPtY0166201662euoutp02R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936689;
	bh=ufoQSZ+GwSDjS7OOOPh3V5iC0P04A0ahCC9l9jPcP0Y=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=F2OuAaAQM+2BUchX0YX5B3oCECdXlsueWJLLRNj9zHPOQC3BkiV0Si+2rWuPHRYBc
	 uf6sv4Fj8mVvq1fbm9qdZSp/I+5A9VGrpeeueICF2hZKvPEpcdBRFth4eWlnDNJAhm
	 4Yua5miCozcOlE0qBVf9CKbsCTZD36GogEoUALBs=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356~wAGX_MNf22378023780eucas1p1o;
	Thu, 10 Dec 2026 21:04:49 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210447eusmtip26eec674926025d9ee8a3d9e1e57ca981~wAGWDiyRm2762327623eusmtip2U;
	Thu, 10 Dec 2026 21:04:47 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:31 +0100
Subject: [PATCH v4 07/18] lib/lz4: take upstream's larger in-place
 decompression margin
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
Message-Id: <20261210-lz4-vendor-upstream-v4-7-3e06db958eee@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2589;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=F+5TpG9PxoebTHieKHNU7UdB29zuT3uMzKg8gi6aHSc=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC98PsNR99S072We52frKv3N+HlzyKa14y7HD+1nTv
	1x7/MimuqOUhUGMg0FWTJHl7MZoI8l/DE/Ljz/+BTOHlQlkCAMXpwBMhOc6w18hxxuBxl2MmgGJ
	f/5zl5pZbNb+d6YnoLXg7sZPG906Cqcx/C8ymSdlWubAqJooq/Y0plbwxu3n+4/5Jsv+vfj4v+Q
	+dnYA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356
X-EPHeader: CA
X-CMS-RootMailID: 20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356@eucas1p1.samsung.com>
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs decompresses a pcluster in place when the slack after the output
is at least LZ4_DECOMPRESS_INPLACE_MARGIN(compressed size). v1.11.1
defines it as (compressedSize >> 8) + 32, but its fast decode loop, on
by default for x86, arm64 and ppc64 (and riscv64 with fast misaligned
access), copies matches in 64-byte steps since v1.11.0 and can
overwrite input it has not read yet: of 172410 valid streams laid out
as erofs does at exactly that margin, 3660 fail to decode, none with
the fork. Images mkfs.erofs built did not hit this, but nothing in the
format rules it out.

Upstream has since raised the margin to (compressedSize >> 8) + 65, the
exact bound for its 64-byte copies, which takes a 4K pcluster's margin
from 48 to 81 bytes. Take that change: upstream commit 3d5c81017890
("lz4: in-place decompression : enlarge LZ4_DECOMPRESS_INPLACE_MARGIN()"),
lz4 PR #2104 by Yann Collet, on upstream's dev branch after v1.11.1,
applied to upstream/lz4.h unmodified; its NEWS entry and unit test are
left out. Nothing builds upstream/ yet. The next re-sync to a release
that has the change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2104
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/lz4/upstream/lz4.h b/lib/lz4/upstream/lz4.h
index e69ae5627dcee63f71c0a4e42c4c8c58f337426c..1aceecf63030d2102c669856a0e5d3aeb5e3b968 100644
--- a/lib/lz4/upstream/lz4.h
+++ b/lib/lz4/upstream/lz4.h
@@ -684,7 +684,9 @@ int LZ4_compress_destSize_extState(void* state, const char* src, char* dst, int*
  * so it's possible to reduce memory requirements by playing with them.
  */
 
-#define LZ4_DECOMPRESS_INPLACE_MARGIN(compressedSize)          (((compressedSize) >> 8) + 32)
+/* The distance between input and output shrinks by the expansion of incompressible data, up to (compressedSize >> 8) + 2 bytes,
+ * and must stay larger than the 63 bytes the decoder can write beyond a copy : margin = (compressedSize >> 8) + 2 + 63 (+32 up to v1.11.1) */
+#define LZ4_DECOMPRESS_INPLACE_MARGIN(compressedSize)          (((compressedSize) >> 8) + 65)
 #define LZ4_DECOMPRESS_INPLACE_BUFFER_SIZE(decompressedSize)   ((decompressedSize) + LZ4_DECOMPRESS_INPLACE_MARGIN(decompressedSize))  /**< note: presumes that compressedSize < decompressedSize. note2: margin is overestimated a bit, since it could use compressedSize instead */
 
 #ifndef LZ4_DISTANCE_MAX   /* history window size; can be user-defined at compile time */

-- 
2.34.1


