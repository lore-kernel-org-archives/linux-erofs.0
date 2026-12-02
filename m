Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83083606A322
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 17:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=E4hXEoBK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflVg1QzSz3cHS;
	Thu, 03 Dec 2026 04:43:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796233435;
	cv=none; b=SYjGfX3mIWB0tj+MHQvzaEh3mqycUAvcB7HBb8fbH07vUZny/AupDsouBvFQKWS/tlhxKCxm1QtBh3w2JbEu+fEoisMeTzHUqNvn4JC/6aPWqyxJxBQEfTFrts2oxka8btGQBk6w4jpJPWCgc2vz1A3ira3Q/1Sy/wJNSKhhE9V00CpqH3QpdH9cbSc0Uh0cEfed+zY9Uur2XRmQoq0ipWMFJ2DDMtr+klzJobQEq2qyxXdlMq7TRQulduW84rAXk+f2sHNM59ZWuI/XZJgT5EgNpuEoewW136O/Wt/MMjyOy9dYcUyfcPDyoK3vjoCv8b3tq9FtGMr4i18QFyfayw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796233435; c=relaxed/relaxed;
	bh=OeQgX8awhbtZ1cd3RnDYN4Y9iQ4KHx/t6zYFA4+NnoM=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=SvmrUS7nGLCp6e2s0rfLLIEjn9BaVO/azYHSA0XX9jpVydAFPky9BwmvmaE/qerykhFJaZ7+nkAjaMh7sTPOLMzy/QekPi0c9YqBp3lrnTutidx1mcDL1igJ4XvoDWqxumnYLpGaLbbA5v3wPR4B5uvoC66bddjarr1tzmS2xl/xcLROAOBjnjpfqNu21V+GkcmLEgIv1YrsaHE3OgXHkaik9FCg+PMVS8N9GNYQOTtmJrGdlePQBiKONOKHd9M9MPjIECxDnNB2+QUkxt2NqjzJvK4GToqNJIzT7nqMNdoyuQ1nz2/2g877SQCTgt/u39sPR83Q5jBRyKGz0XdddQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=E4hXEoBK; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=E4hXEoBK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflVc1NKhz3cGw
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 04:43:50 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173423euoutp015f3c617005bb0c0391ca7c1d32a8fa20~tgEXEw-Yg1896918969euoutp01r;
	Wed,  2 Dec 2026 17:34:23 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173423euoutp015f3c617005bb0c0391ca7c1d32a8fa20~tgEXEw-Yg1896918969euoutp01r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232863;
	bh=OeQgX8awhbtZ1cd3RnDYN4Y9iQ4KHx/t6zYFA4+NnoM=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=E4hXEoBKCe7freN8u6bzh0R7pP0qv3XTcAnxq2ROoAr3Qz+cq9A6zoI74wWgFeuXL
	 GXWpgqf9lgnchzxvdBhFYUGcpWmImsQwNfgDTlT/VRVw+S5BsovK+IgmNdo45PkWDW
	 8BAMoDO+5QKquLfeVsdL9oPyA34FBgI8k54cWbdE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202173422eucas1p1c0bded15d94152e6de9c610fee428531~tgEWPDw3r2217822178eucas1p1l;
	Wed,  2 Dec 2026 17:34:22 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173420eusmtip2ed0a8144b1650ac721bd003c389ec8bf~tgEUMdS8f1126211262eusmtip2Q;
	Wed,  2 Dec 2026 17:34:20 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:33:02 +0100
Subject: [PATCH v3 18/18] lib/lz4: leave out lz4hc pattern analysis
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
Message-Id: <20261202-lz4-vendor-upstream-v3-18-a53bffa82fbb@samsung.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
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
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>,  Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>,  Herbert Xu
	<herbert@gondor.apana.org.au>,  David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2643;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=8wb6e0uoA5gPwA1KVgByG3xERlmnvrsB3+hBIcJJS8s=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU1CxbXns/YPCXkMsPfuFvcEw+8Lcm5flzJb3ru0
	uAnDBnOHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAioQsZGR6d3X3u86f5l6/6
	vHvIe/9mb7j2gb5GtyLrxUfe/Yiee7Ob4X+BYMHLrt5fWR9DLmw8cq1htgxrgtiFglkGU47Pn/Z
	3kSY/AA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531
X-EPHeader: CA
X-CMS-RootMailID: 20261202173422eucas1p1c0bded15d94152e6de9c610fee428531
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173422eucas1p1c0bded15d94152e6de9c610fee428531@eucas1p1.samsung.com>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pattern analysis lets lz4hc levels 9 and up jump over long runs of a
single byte. The fork never had it. In v1.11.1 its code sits in the
match search every level runs. It causes most of lz4hc's slowdown at
level 9, zram's default: with a dictionary, v1.11.1 is a third slower
than the fork there on the memory of real programs.

zram stores pages that hold a single repeated value without
compressing them, so pattern analysis seldom pays off there. Set
LZ4HC_PATTERN_ANALYSIS to 0 in lz4_deps.h.

With this commit and the two before it, zram's write speed on the
anonymous memory of four programs (headless Firefox and Chrome, cc1
compiling kernel/sched/core.c, Python running scripts/kernel-doc), in
a KVM guest on one core, median of 5 boots of 20 passes each, against
today's kernel, before and after these three commits:

                lz4hc:3        lz4hc:6        lz4hc:9   9, 16K dict
  Firefox     -6.0  -1.3     -4.2  +2.3     -1.0 +10.9    -32.2 +10.4
  Chrome      -6.1  -0.7     -3.1  +3.0     +2.5 +10.8    -31.4  +8.2
  gcc (cc1)   -6.1  -1.1     -2.5  +4.1     -2.5 +14.4    -33.8 +12.5
  Python      -5.0  -0.5     -2.2  +4.5     -5.8 +12.1    -40.4  +9.0

in percent. Compressed size stays within 0.05% of today's.

The other lz4hc users are f2fs and the crypto API's lz4hc. They lose
the speedup on long runs of one byte too: at levels 9 to 12 such input
compresses up to 22 times slower and up to 7% larger in upstream's own
benchmark, and level 12 on source text is 8-18% slower. Levels 9 and
10 on binaries and text get 6-29% faster. On other input, output at
levels 9 to 12 grows slightly: by under 1% in most cases tested, up to
1.8% at level 10 on a 4K block with a dictionary. Levels below 9
compress the same.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_deps.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/lz4/lz4_deps.h b/lib/lz4/lz4_deps.h
index 2c6f5ecdccc6566e4433962149988e2b91fa9e48..baa9a75fd22e8f4f2d44a2e916f77b62ad952532 100644
--- a/lib/lz4/lz4_deps.h
+++ b/lib/lz4/lz4_deps.h
@@ -45,6 +45,12 @@
 #define LZ4_HEAPMODE 1
 #define LZ4HC_HEAPMODE 1
 
+/* Pattern analysis only helps lz4hc levels 9 and up on long runs of one
+ * byte, and its code slows the match search of every level.  zram stores
+ * pages of a single value without compressing them, so leave it out.
+ */
+#define LZ4HC_PATTERN_ANALYSIS 0
+
 /* Failing stubs; nothing in the kernel reaches these. */
 static void *LZ4_malloc(size_t s) { return NULL; }
 static void *LZ4_calloc(size_t n, size_t s) { return NULL; }

-- 
2.34.1


