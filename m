Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B614606D5EF
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=RQkkf8SC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jllb40Y8gz2ygm;
	Fri, 11 Dec 2026 08:05:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796936704;
	cv=none; b=GvV0Fgso2s+plcwy0pA5yMRNWUsbqERfhHp3xn3KJywGSmzMLDMvmGUime5BENPdQctAg2978FjgMS420i0hTTPd7D1/DqZC9dISqUaU5+PCKl4tQ4FbabFs9eZtZT/13i5rgVYxBTXiz/KIdrGnZqTb0FADXKvrba7DgjgOti05SoS73Lo7ivA4k0MelJFa61sGXugcrPLZJbz1+DpUaLyVkGcnoWBJE/+VG17UB7edAcOcRjxpChcQWno6Hcp9/ZbUTK1I2aIZa5uRS/cKa6COxz0Jc0R3n//fQ4m9B65N7xJ4NH3vPqpD5krNhxXit/UAldXxXlM9QdpzMOcQew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796936704; c=relaxed/relaxed;
	bh=0urAKAqEmnoyZGYmS8mBEhJYH9C3a563ly060hH5pwc=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=MVvpHoc21zMJzvKG6kQEjLx+kRfdPWCwQ1OpbxgXEnyYz50V633tyXmHWThUNCZhZKdMoT063BO46jSGvWyQJM4Z2QGusZaqROyp8dZynoERQimhznLgklqQO0mDIkwmjjBImn2n4dSrFY5FxWy1uKrKUxNqGTY4viOrQ3X3QhQ2hFITUfa/TxxcuD/grzzWsGrNwtzAW8DAzN/NNwzihLFiO1zgADUFVULvLEx/ELBhY0zHglpT4LRqxBsqxRxrUr2rmr6hi4zIo5KWyR+W+7ynMRSM8r29EuS7HD1lf0VQuDHldkwwwkLIiTPcGzp1soIaIRCPiBEW3wcdBANhbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=RQkkf8SC; dkim-atps=neutral; spf=pass (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=RQkkf8SC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jllb21sP8z2ybK
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 08:05:02 +1100 (AEDT)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210452euoutp020c77b0a2a383c9f6d1ebfe27d2213b48~wAGaugPGD2417824178euoutp02T;
	Thu, 10 Dec 2026 21:04:52 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210452euoutp020c77b0a2a383c9f6d1ebfe27d2213b48~wAGaugPGD2417824178euoutp02T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936692;
	bh=0urAKAqEmnoyZGYmS8mBEhJYH9C3a563ly060hH5pwc=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=RQkkf8SC0aT35DuqKWCWxQg16f6oxg0MYcrFyARaImza0sFYhiolyIQ2OruHODJIR
	 WzhLA7spAuE/v5Hu9y/ukl+teOL2B4XQtdkQ7S5JaCkgB/sB3CgraKKkwvOtIQlqnf
	 AWojYSpWzB0smHN0XTDgVxiwk2TfdDQJrXarQr8k=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273~wAGaAstfw1822218222eucas1p1R;
	Thu, 10 Dec 2026 21:04:51 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210449eusmtip29619f94ffe831c8275c8dd789e40afdf~wAGYCMu4p0680006800eusmtip2F;
	Thu, 10 Dec 2026 21:04:49 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:32 +0100
Subject: [PATCH v4 08/18] lib/lz4: take upstream's rename of the local
 variable current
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
Message-Id: <20261210-lz4-vendor-upstream-v4-8-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8013;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=8Y3LHNqOB/MHstJak+wLy5fkiKqTT3UsgDQ99V2RNw0=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC98vOT0h1kGlzz1hJtPkgDgeqQ31pQvbPohOeH597
	oVHkbySHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAi89YxMjzlaur0fddTtaTM
	6VOk8FHnghbn1S9OqVWey/ipcvwaByvDP4OFb+d9cevs+cXC5O8w7dKU3gKNBPt5t63tLIMWOj4
	x4wMA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273
X-EPHeader: CA
X-CMS-RootMailID: 20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273@eucas1p1.samsung.com>
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4.c uses "current" as a local variable name, and the kernel defines
current as a macro. Wherever <asm/current.h> is in scope before lz4.c,
as it can be when the pre-boot decompressor pulls in
lib/decompress_unlz4.c, the declarations no longer compile.

Take upstream commit 6f4ce6b867f6 ("lz4: rename local variable current
to curIndex"), lz4 PR #2112 by Juhyung Park, on upstream's dev branch
after v1.11.1, applied to upstream/lz4.c unmodified, so the build
environment needs no workaround for it. Nothing builds upstream/ yet.
The next re-sync to a release that has the change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2112
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/lib/lz4/upstream/lz4.c b/lib/lz4/upstream/lz4.c
index 2ab4a114f14143f901899c4bcd8aa18ee9ee866a..53d0c777d940b9e75e19d8c70ad9fadff3aa1c95 100644
--- a/lib/lz4/upstream/lz4.c
+++ b/lib/lz4/upstream/lz4.c
@@ -1123,9 +1123,9 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
             int searchMatchNb = acceleration << LZ4_skipTrigger;
             do {
                 U32 const h = forwardH;
-                U32 const current = (U32)(forwardIp - base);
+                U32 const curIndex = (U32)(forwardIp - base);
                 U32 matchIndex = LZ4_getIndexOnHash(h, cctx->hashTable, tableType);
-                assert(matchIndex <= current);
+                assert(matchIndex <= curIndex);
                 assert(forwardIp - base < (ptrdiff_t)(2 GB - 1));
                 ip = forwardIp;
                 forwardIp += step;
@@ -1155,28 +1155,28 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                     match = base + matchIndex;
                 }
                 forwardH = LZ4_hashPosition(forwardIp, tableType);
-                LZ4_putIndexOnHash(current, h, cctx->hashTable, tableType);
+                LZ4_putIndexOnHash(curIndex, h, cctx->hashTable, tableType);
 
-                DEBUGLOG(7, "candidate at pos=%u  (offset=%u \n", matchIndex, current - matchIndex);
+                DEBUGLOG(7, "candidate at pos=%u  (offset=%u \n", matchIndex, curIndex - matchIndex);
                 if ((dictIssue == dictSmall) && (matchIndex < prefixIdxLimit)) { continue; }    /* match outside of valid area */
-                assert(matchIndex < current);
+                assert(matchIndex < curIndex);
                 /* noDict : the candidate is within input, so it is compared before checking its distance :
                  * this order is faster (better branch prediction) */
                 assert((dictDirective != noDict) || (match >= (const BYTE*)source));
                 if ( (dictDirective != noDict)
                   && ((tableType != byU16) || (LZ4_DISTANCE_MAX < LZ4_DISTANCE_ABSOLUTE_MAX))
-                  && (matchIndex+LZ4_DISTANCE_MAX < current)) {
+                  && (matchIndex+LZ4_DISTANCE_MAX < curIndex)) {
                     continue;
                 } /* too far */
 
                 if (LZ4_read32(match) == LZ4_read32(ip)) {
                     if ( (dictDirective == noDict)
                       && ((tableType != byU16) || (LZ4_DISTANCE_MAX < LZ4_DISTANCE_ABSOLUTE_MAX))
-                      && (matchIndex+LZ4_DISTANCE_MAX < current)) {
+                      && (matchIndex+LZ4_DISTANCE_MAX < curIndex)) {
                         continue;
                     } /* too far */
-                    assert((current - matchIndex) <= LZ4_DISTANCE_MAX);  /* match now expected within distance */
-                    if (maybe_extMem) offset = current - matchIndex;
+                    assert((curIndex - matchIndex) <= LZ4_DISTANCE_MAX);  /* match now expected within distance */
+                    if (maybe_extMem) offset = curIndex - matchIndex;
                     if (dictDirective == usingExtDict)   /* lowLimit : only needed once a match is found */
                         lowLimit = (matchIndex < startIndex) ? dictionary : (const BYTE*)source;
                     break;   /* match found */
@@ -1344,11 +1344,11 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
         } else {   /* byU32, byU16 */
 
             U32 const h = LZ4_hashPosition(ip, tableType);
-            U32 const current = (U32)(ip-base);
+            U32 const curIndex = (U32)(ip-base);
             U32 const hPrev = LZ4_hashPosition(ip-1, tableType);
             U32 prevIndex = LZ4_getIndexOnHash(hPrev, cctx->hashTable, tableType);
             U32 matchIndex;
-            LZ4_putIndexOnHash(current-1, hPrev, cctx->hashTable, tableType);
+            LZ4_putIndexOnHash(curIndex-1, hPrev, cctx->hashTable, tableType);
             if ((dictDirective == usingDictCtx) && (prevIndex < startIndex)) {
                 /* no occurrence in the current context : try the dictionary */
                 prevIndex = LZ4_getIndexOnHash(hPrev, dictCtx->hashTable, byU32) + dictDelta;
@@ -1359,7 +1359,7 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                 U32 const ctxIndex = ((usedTable && (prevIndex < startIndex)) ? startIndex : prevIndex) + 1;
                 int const inDict = (dictDirective == usingExtDict || dictDirective == usingDictCtx) && (ctxIndex < startIndex);
                 if ( ((dictIssue==dictSmall) ? (ctxIndex >= prefixIdxLimit) : 1)
-                  && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (ctxIndex+LZ4_DISTANCE_MAX >= current))
+                  && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (ctxIndex+LZ4_DISTANCE_MAX >= curIndex))
                   && (!inDict || (ctxIndex + 8 <= startIndex))   /* the 8 compared bytes are within the dictionary */
                   && LZ4_match8(inDict ? dictBase + (ctxIndex - dictDelta) : base + ctxIndex, ip) ) {
                     matchIndex = ctxIndex;
@@ -1369,7 +1369,7 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                         matchIndex = LZ4_getIndexOnHash(h, dictCtx->hashTable, byU32) + dictDelta;
                 }
             }
-            assert(matchIndex < current);
+            assert(matchIndex < curIndex);
             if (dictDirective == usingExtDict) {   /* select without branch */
                 ptrdiff_t const relIdx = (ptrdiff_t)matchIndex - (ptrdiff_t)startIndex;   /* < 0 : within dictionary */
                 match = ((relIdx < 0) ? dictEnd : (const BYTE*)source) + relIdx;
@@ -1381,14 +1381,14 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                 if (dictDirective == usingDictCtx)
                     lowLimit = (const BYTE*)source;   /* required for match length counter */
             }
-            LZ4_putIndexOnHash(current, h, cctx->hashTable, tableType);
-            assert(matchIndex < current);
+            LZ4_putIndexOnHash(curIndex, h, cctx->hashTable, tableType);
+            assert(matchIndex < curIndex);
             if ( ((dictIssue==dictSmall) ? (matchIndex >= prefixIdxLimit) : 1)
-              && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (matchIndex+LZ4_DISTANCE_MAX >= current))
+              && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (matchIndex+LZ4_DISTANCE_MAX >= curIndex))
               && (LZ4_read32(match) == LZ4_read32(ip)) ) {
                 token=op++;
                 *token=0;
-                if (maybe_extMem) offset = current - matchIndex;
+                if (maybe_extMem) offset = curIndex - matchIndex;
                 if (dictDirective == usingExtDict)
                     lowLimit = (matchIndex < startIndex) ? dictionary : (const BYTE*)source;   /* required for match length counter */
                 DEBUGLOG(6, "seq.start:%i, literals=%u, match.start:%i",

-- 
2.34.1


