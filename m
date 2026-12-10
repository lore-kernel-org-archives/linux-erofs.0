Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8EB606A329
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=knb2Cdr2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jllZw3JRGz2yVP;
	Fri, 11 Dec 2026 08:04:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796936696;
	cv=none; b=jlCTVdUKN0X1MrxRMOoQi71XNgYF4GmG8Jrf3gT8i/ou5730jZoN1QJDuvnTpb1dm8Ha8tJFXLfHAqEAjknfu1y3HfYeZsMjB/u00di/ZFp/uIypwUmnH4THJRX7f246o23ddWMpTX3B5MwyawugXEYojY2D4WGGG3eku+PtfZFS2VOjW23fksCmdV4gP5d66he2LTbgYr47DVi3o7Df4f/GecyKIYpW80FAfJszDsNkm9aJAVxYD3sOwZwGpyO2WIfKBAbJOJHoVi0x+W6RrsgQkJOJOeo9Xg+hgpV4G6Dro/u14yKHLqx5fKI8VGvUmzfObLQxUhoCNemM57zZtw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796936696; c=relaxed/relaxed;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=PujB2FW5kfp73LjHyN7i5hl4uMzgd4S9W0dCxWBn4dPuFUeqiJjQ6elOW9BOJ4EOzoHJD4GQkw4C2SP7BgopZuoLj8NUjYZ+bk3qmdzqUjq8jDGG6SXRaeJvJEIx76ZzwOthsXb22uOaX1u6BXjTS7Kj4mnxcH9b2Y7oOh4u4xyvA+KrUPBnnnaf3VAWtHYWyGyGleDlL+7iHZCx/H5tliUHY4Y0fTk0z9wLf6tClf0ksYiga/ym97nrtEoRyZVPmki0GqhkLbmcP/JoJgt4hQ6N4eSgkHb0jEXuhj7tv8IdiEaaFkT4wpQpLGY23f3EF86CI++O1ZpqVuJeRfHZWg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=knb2Cdr2; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=knb2Cdr2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jllZv3lJlz2xnW
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 08:04:55 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210445euoutp01ac42484f807855175221e31d69276396~wAGUttG162393123931euoutp018;
	Thu, 10 Dec 2026 21:04:45 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210445euoutp01ac42484f807855175221e31d69276396~wAGUttG162393123931euoutp018
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936685;
	bh=SYDLz4i0yrrMY+m1Cr3os9h/p8TEbbAgLa9Dfye3acA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=knb2Cdr2UFvvVRZlXpl2bTRTGkA7lxz9lrTMFYorwxYJ/dhS8jxWThGVMDYzKe/D4
	 IJsTcLh+iQbC2aRKvrI6sLIWB/ubOu0HbIsudI+3gUeCuXJw03WHSXMALM2waV4YUg
	 M6h8ya7gLuRf3wVcvKdEJNCMt0+nAPSWowo4ZMYE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745~wAGT2RWvy1769317693eucas1p2P;
	Thu, 10 Dec 2026 21:04:44 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210442eusmtip274842d4aef3a6b1e823f4a5a738c47a9~wAGR88DfR0680006800eusmtip2E;
	Thu, 10 Dec 2026 21:04:42 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:29 +0100
Subject: [PATCH v4 05/18] f2fs: size the lz4hc context by the compression
 level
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
Message-Id: <20261210-lz4-vendor-upstream-v4-5-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=IFuAmEp6Ta/LEQ7fbeqUqTmrVP+ZbJbsbQXAX1fJbSY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9+/63Vl0Y69+qv3GPXrGO/YNGvOpbI03Ylza010A
	9Ya8J1V6yhlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATyV/LyHDhh+PCVXf8hSpT
	fjm8XjLjYZyQ6Xq7vz/PF29nELsqtLiekWH2HmOd4k9sL4MvxZY/eCgjlfV6zjeLTZL/7KdMnrQ
	ybiYfAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
X-EPHeader: CA
X-CMS-RootMailID: 20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210444eucas1p28bdc376b09cb8c7a1014675cd2db6745@eucas1p2.samsung.com>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4_init_compress_ctx() allocates LZ4HC_MEM_COMPRESS bytes for any
non-zero lz4hc level. With the vendored LZ4 library that follows in this
series, levels 10 and up need a ~64K workspace after the state, so
allocate lz4hc_mem_compress(level) instead. It is LZ4HC_MEM_COMPRESS at
every level until then.

The context is sized by the level as it is already sized by lz4 vs
lz4hc: F2FS_IOC_SET_COMPRESS_OPTION, the only thing that changes an
inode's level, refuses an inode with dirty pages or blocks.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 fs/f2fs/compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index d0e989254ffe4b86bc20194d9e0f8137a3efb4b8..39c1bfb3619a0732306b6b30e3063121e8162b21 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -252,7 +252,7 @@ static int lz4_init_compress_ctx(struct compress_ctx *cc)
 
 #ifdef CONFIG_F2FS_FS_LZ4HC
 	if (F2FS_I(cc->inode)->i_compress_level)
-		size = LZ4HC_MEM_COMPRESS;
+		size = lz4hc_mem_compress(F2FS_I(cc->inode)->i_compress_level);
 #endif
 
 	cc->private = f2fs_vmalloc(F2FS_I_SB(cc->inode), size);

-- 
2.34.1


