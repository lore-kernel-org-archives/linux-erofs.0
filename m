Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF6960A2603
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=VJz+pWje
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflHg2xxrz3cFw;
	Thu, 03 Dec 2026 04:34:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232863;
	cv=none; b=Vks/K0CIjA54Q+5Mbamh+RL1Ji220aedg0D/2LBmujJBG9OSG+I7TFwrJuoDnVoi0u40P3KlBs6xjU9v81aTQeTvYlwS2sYKMUW6qx4OR6HNa2WPBIo5EsP5pHBEEe9AJTXLB5Yn6UL+Jkquj+mMuxmMpn474u0yvaBHPwWSMCiGC8Au4dLtQzbc20TZT1JaqA1FjSC7l1XbkpJr1hkWLDrfNssiZuzu2yhdtVaVlfw651eCJERhEU6I6UXUXoEpNArSqZ67UF2WSVr4b3XRdRpKok75+nfYhMALOfHpoBzpKPk6V4XE3TgnieYB1ct6Jy8Q5l6/ZYBqK7GBVPh45w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232863; c=relaxed/relaxed;
	bh=gb8waN6KZIZtSUHbAJWJQX6i34DWM6BtDTuoxTEb68A=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=Vh24wydC9ajf1Xgy0PSQCLn8/DJFraNf3NFKVeCGaUWe/zvimxWnbesiJyUicdWQRQeoPn6/qmWWbp48euDZ04yNz7tFTFFlIUDbfBANo2xYVCAGBIbcfmgKkbkypw2f918WD1frrMyvf93R+jX+gvlGN5MPo+VrNl46eLoxZTWpz5Mbhgi79f6IgoPQQwO+MTUeY6YuRDuQRYpP6tvJL3jtR4Swl6nfWeF87C/d0s/udM6zZmS3Cc/srOsPNk5xIYbMd6vzyV3bcVPhb6nzTJF5Jsly7UCj1P358fh59uNz97DcViHuEjqwg80/WT+Tv0r/G2KyVjkbEuuYIOVeAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=VJz+pWje; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=VJz+pWje;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflHf3R3qz3cCh
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 04:34:22 +1100 (AEDT)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173412euoutp017d341d6aec528f495490a7cae5832309~tgENGLjoh1896318963euoutp01x;
	Wed,  2 Dec 2026 17:34:12 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173412euoutp017d341d6aec528f495490a7cae5832309~tgENGLjoh1896318963euoutp01x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232852;
	bh=gb8waN6KZIZtSUHbAJWJQX6i34DWM6BtDTuoxTEb68A=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=VJz+pWjeFavtFkQ0K/DfA6yvEgmy75Ue4yqnkhOr/PZbp5/hHGWhO+KuDUkrr4n/9
	 rpTkhe3l5XiMymhPgkM7YDzfvJjovS6M0JmLyZLnBvCJM6LEgf+fQU9Lse6658Sg9o
	 wB0/n3mCOORiHbTVP51sij+hqbnNHVHWq19PulfE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202173411eucas1p14d1249acc61409955248334d8cb8e96a~tgEMQILqR2219122191eucas1p1F;
	Wed,  2 Dec 2026 17:34:11 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173409eusmtip2dcee51d396e6a852d66f54c7c43ac40d~tgEKW2nYa1616116161eusmtip2M;
	Wed,  2 Dec 2026 17:34:09 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:57 +0100
Subject: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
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
Message-Id: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2966;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=s8bwB/x38oo6SA94u34c/w9TI6K5lqp+bBT+bfCf7qw=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU1Ox9/O/3HoocNC5/a1yYfimq26Yt4nFzqPTf2w
	Wvjo9t7O0pZGMQ4GGTFFFnObow2kvzH8LT8+ONfMHNYmUCGMHBxCsBEbp1m+M26ZYrvx/DQgB8T
	7PeFfy1zPf1RzbN+8SalzFCTW46y3Q4M/6ym9B1zaRWQbbVcunjnx5+tEYtjPdVSV+0WvFTPaHR
	rPj8A
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the vendored LZ4, lz4hc levels 10 and up select upstream's optimal
parser, as they do in userspace. It suits data compressed once and read
many times; on zram's page-sized input it costs far more than it gains.
Writing 4K pages under KVM, against the fork's same levels:

                  binary             kernel source
  level 10   -74% speed, +0.06%   -51% speed, -0.21% size
  level 12   -78% speed, -0.07%   -51% speed, -0.26% size

The fork's levels 10-16 only searched deeper than level 9, and on 4K
pages compressed within 0.05% of it. Compress them as level 9 again,
and log it, so that existing settings do not drop to a quarter or half
of their speed. This applies to recompression algorithms too: their
pages are the same 4K. f2fs, which compresses clusters of 16K and more,
keeps upstream's levels. Document it in zram.rst.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 Documentation/admin-guide/blockdev/zram.rst |  4 ++++
 drivers/block/zram/backend_lz4hc.c          | 10 ++++++++++
 2 files changed, 14 insertions(+)

diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b1274d0bd429caedd307fd4a24f034b7..43f13ce803881bfd3f7bd997afe4d5e5d2877206 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -151,6 +151,10 @@ better the compression ratio, it even can take negatives values for some
 algorithms), for other algorithms `level` is acceleration level (the higher
 the value the lower the compression ratio).
 
+lz4hc compresses levels above 9 as level 9, and logs it: its higher levels
+select LZ4's optimal parser, which on page-sized input is several times
+slower for well under 1% smaller output.
+
 Parameters are handed over to the compression algorithm when the device is
 initialised, hence invalid parameters (or parameters that the selected
 algorithm does not support) are reported by the `disksize` write, and not
diff --git a/drivers/block/zram/backend_lz4hc.c b/drivers/block/zram/backend_lz4hc.c
index 0d86bc4091c1fa167168d14f61fec253165d009c..6809fbe9b654cd51b7f8da031be1cb070ead47fc 100644
--- a/drivers/block/zram/backend_lz4hc.c
+++ b/drivers/block/zram/backend_lz4hc.c
@@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
 		 */
 		pr_err("invalid compression level %d\n", params->level);
 		return -EINVAL;
+	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
+		/*
+		 * These levels select LZ4's optimal parser, which on a page
+		 * compresses 2-5 times slower than level 9 for well under
+		 * 1% smaller output.  It suits data compressed once and
+		 * read many times, not swap.
+		 */
+		pr_info("level %d compresses as level %d\n", params->level,
+			LZ4HC_OPT_MIN_CLEVEL - 1);
+		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
 	}
 
 	if (!params->dict || !params->dict_sz)

-- 
2.34.1


