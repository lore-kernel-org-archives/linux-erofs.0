Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13855606A339
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=re9TzELZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflHl6tnQz3cCh;
	Thu, 03 Dec 2026 04:34:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232867;
	cv=none; b=gG3xvQs8s7Dl3r6VBbt0B34Hr9B4KeOPd/K55+L/iP8CS0wm8IysOz74tUBEmV9v0tMBprfgdtu5zAs2mvZssst0XoQhRZpDoylAd2lXWqdGpzUHV+Sdn3k/yuVBzpGbWpJnNxSIxSZL7l+IgXyc1Ovm8SwFisi9tZiTfT6+MvDvz6JC6d+DWN2dGa8nRTDf4B48DIAKVVthow9uSdaxV56SwXi+WlB4tFcCpsEYBe+gI/H4iBwlTHGolGauTbVjnzZGcWtUbMF6m43zEAYisl4MgcwZ/64piQ02jrEQdVMkrlPmmIoPy5xH9C3Qvk8Sc6X1JPpBb0KbFnepH6CT3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232867; c=relaxed/relaxed;
	bh=ZbY4UyuzS/dN0Wod/icauklj+l39MOun5MLWSx09wOU=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=Um00REWEKIidt8t1wpnaHJbxG22f7VeANviz8eSjS2z9ATmHvfnhw2WKgAEQv1bN9eFWmy8jDSNpeO+XRQh0WHlYBDKWcd/jHzAUADgD6d+4MmuTjOBAq95L9ivl2eNgicw018ZyCRMjYEa8zqlvlIYBtYEpZme5Jf/WO8lW5dPdzNi0moTHl7m4fTpfdv+DJ9zZPUJbWrcwOQXFVxRs/MauCCp+ZVOl6syo6j2l9LUD8eJjTeDQ7CcsMPrF0wvJCYa2dunBger0BePGtyrmkMZ9I/Dte+ReEJ+AbTFr3yKsT8Kn/yh98hN4GvV3WvPaFJ+p568pAKmmzVjiOSyPUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=re9TzELZ; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=re9TzELZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflHl0L72z3cGb
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 04:34:27 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173417euoutp019d98f4cfec6b3559c78c846674a8410f~tgERRYUFU1896318963euoutp01y;
	Wed,  2 Dec 2026 17:34:17 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173417euoutp019d98f4cfec6b3559c78c846674a8410f~tgERRYUFU1896318963euoutp01y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232857;
	bh=ZbY4UyuzS/dN0Wod/icauklj+l39MOun5MLWSx09wOU=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=re9TzELZexi5R3HABQgx1jO0uX3Dov2JTezVCZmT7fRPeXvaN5VbLoxu1u5KWcj9h
	 RoEtFrlKoqoC1uBiZUBWjLWqPGKamgFxRp2kTH3fBND05Uvf/DhJOQ7qIEEeWQaEjw
	 iRi9RNKBWiKAjDaa3EtSkAUTF8PpnGlYB3bsDB+Y=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740~tgEQN08PY2445724457eucas1p2_;
	Wed,  2 Dec 2026 17:34:16 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173414eusmtip20a6e77c3927cfc9c92f8cc086d218691~tgEOUHJH_1048510485eusmtip2W;
	Wed,  2 Dec 2026 17:34:14 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:59 +0100
Subject: [PATCH v3 15/18] MAINTAINERS: add an entry for the LZ4 compression
 library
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
Message-Id: <20261202-lz4-vendor-upstream-v3-15-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1461;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=F+RbEJTBtx8CzWrwh7PXWNOVb5GcYkTivSdfmicAZ1U=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU9nBH+m/FNdumOO7a8N+58//Sl79b5JRyLVyzXy
	G94tODnl45SFgYxDgZZMUWWsxujjST/MTwtP/74F8wcViaQIQxcnAIwkX/TGP6p3hUz/yKXzOFk
	6anFuUSmSuHYlENn1+xZKvUoIn/VpvwHjAxPEmO7Dt0T05K6YJCwjrf9mpCtDmutdYZzDMu/+tr
	d1zgB
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740
X-EPHeader: CA
X-CMS-RootMailID: 20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740@eucas1p2.samsung.com>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lib/lz4/ has never had one: get_maintainer.pl returns only the LKML
fallback for every file in it, including include/linux/lz4.h, which eight
subsystems build against.

The entry also takes lib/decompress_unlz4.c and its header, which
decode LZ4 kernel images and initramfs through lib/lz4, the way XZ
EMBEDDED covers its own equivalents, and crypto/lz4.c and crypto/lz4hc.c,
the crypto API wrappers zswap uses, as ZSTD takes crypto/zstd.c.

This matters more now than it did. Now that lib/lz4 is vendored
upstream sources, someone has to bump them to new upstream releases
and decide what the kernel-side glue may do. I am willing to do that,
so add myself as its maintainer.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c99721cce8346611c3f4312b14b237af..3eacac286443a933ff9f1ea523ba5f3b5d562ba7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16105,6 +16105,16 @@ S:	Supported
 F:	drivers/net/pcs/pcs-lynx.c
 F:	include/linux/pcs-lynx.h
 
+LZ4 COMPRESSION LIBRARY
+M:	Michal Wilczynski <m.wilczynski@samsung.com>
+S:	Maintained
+F:	crypto/lz4.c
+F:	crypto/lz4hc.c
+F:	include/linux/decompress/unlz4.h
+F:	include/linux/lz4.h
+F:	lib/decompress_unlz4.c
+F:	lib/lz4/
+
 M68K ARCHITECTURE
 M:	Geert Uytterhoeven <geert@linux-m68k.org>
 L:	linux-m68k@lists.linux-m68k.org

-- 
2.34.1


