Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FE9606A32A
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=EOczwcnu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflHn4QrCz3cH3;
	Thu, 03 Dec 2026 04:34:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232869;
	cv=none; b=XKWYNtCg2LYlfVU7XAy8EmUGzlW1yOROM4ZBsJouoRutQSCoCTEN78VFqKnG+ZdGf5NlyZBb3lq0wnuQjSAUNckMAVGOl/azYA/abbHyHKXhmCun/XOpLi++kbAmTbtbv2W5lwHoWEs/FIQR11muFLLmJKk4hvhCfK++HHhmXiYqwTZAXwJqxqSox+IqBYhfVwWS9Tuosnzlhm34aBCcd5D/lCh/0vWIrhwHIUGFv9gByT+ThWA9QE9/7y9sDHdHQ6g59ZZSSbfUavnKNKqOhUiVRRxALwj1WrlRUw0IgiT04tKT1jpVSxgMMvOUNdeb+Xbkp3NcAu6V9lGx6myIYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232869; c=relaxed/relaxed;
	bh=9WtISeVyzAkielhTd1e1ANPhO10zUsiq2bX+sYVNuFY=;
	h=From:Date:Subject:MIME-Version:Message-Id:In-Reply-To:To:Cc:
	 Content-Type:References; b=e3771fBPX4wCKDz74/Wc9KaU3whg/RXry3PVDtHtUmg/cj92b6BMOQ+qzcsibKSvfPyFfCnP+yT8s0oRylQ0kXoovFc5vBERhfF9aJ159X0r1BsBlTJXWn5REWu8C1/JRYVvp/KRAsXl4zb/f0cPPK2IfGneYagJCvBM7qCOGIM7+/+p/1AwEeF4DaDMlYgruxF8zcGuWF0Kq2sR6SSPEdT0PrnppLmH/lotzjMhShEyZ0nu8y73/lTsuecYaCBv074+glHaiGg8s/rhvkKHzeo8FjK0B4jwNQXPhHYnwARpaO3qfWlqQeXuRthim3ozGtH9RcvzsQV2Znrz2Wd1uw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=EOczwcnu; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=EOczwcnu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflHm4mtkz3cGb
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 04:34:28 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173418euoutp01ca126135655a84d7b315bc1e320ec5f6~tgESowmYE1910419104euoutp01n;
	Wed,  2 Dec 2026 17:34:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173418euoutp01ca126135655a84d7b315bc1e320ec5f6~tgESowmYE1910419104euoutp01n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232858;
	bh=9WtISeVyzAkielhTd1e1ANPhO10zUsiq2bX+sYVNuFY=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=EOczwcnuv1Nu6AaRVy++Dyx/4yvhYduJoUUr9NpkyZWuK+4ZXcipdrZPNzEQDMVVo
	 vx7pzlmgG2hwqgsLFWU24OCbuTFjWi8L0xDbB1hPDJeZer4Asyh6tLx7xc5i40Iri7
	 XNKPWxmtunTydFJXNI6PCb8wY1hjMILfLV/jV3iw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747~tgESJT13r2464124641eucas1p2F;
	Wed,  2 Dec 2026 17:34:18 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173416eusmtip29ad69b65e6e6eee6f7b07a7ba2f046fe~tgEQR0FFn1047710477eusmtip2M;
	Wed,  2 Dec 2026 17:34:16 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:33:00 +0100
Subject: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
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
Message-Id: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6740;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=VVm13CAYzj3Du2WrJXOLBOw4T/LIiScFEbDYUppRHTo=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJUxvrKeYvSotP0Uy+OCNXpRZtseBbsUvn5nrnY7d
	OGiue4qHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAiEmsZGS4snnOiv6uO992f
	45+8P5jocd8/N1Mo6+DUYIvY6To/deYw/K+wn34lVVBo1pkHzmfv8BZYvlpr+GpO8ie20MCG1/b
	8v7gB
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-EPHeader: CA
X-CMS-RootMailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
than x86_64 has general-purpose registers, and tests for an external
dictionary on every candidate, even when none is loaded. On the 4K
pages zram compresses, v1.11.1's lz4hc is slower than the fork it
replaces.

Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
up the hash chain search without a dictionary": input without a
dictionary gets its own copy of the search, without the external
dictionary branch, which checks the maximum match length on pointers
it already holds. Output is unchanged.

The pull request is not merged yet. If upstream changes it, this patch
follows; once a release has it, the next re-sync replaces this patch.
Note the change in lz4_deps.h's description of upstream/.

Link: https://github.com/lz4/lz4/pull/2216
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_deps.h       |  7 ++++---
 lib/lz4/upstream/lz4hc.c | 43 +++++++++++++++++++++++++++++++++++++------
 2 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/lib/lz4/lz4_deps.h b/lib/lz4/lz4_deps.h
index dc5112a146ac91f7a06189f7baec8629f83e4b59..65ed729be6158fba6a6974f35cb185e7a0a7adf9 100644
--- a/lib/lz4/lz4_deps.h
+++ b/lib/lz4/lz4_deps.h
@@ -5,9 +5,10 @@
  *
  * Build environment for the vendored upstream LZ4 sources.
  *
- * upstream/ is LZ4 v1.11.1, unmodified.  Replace it with a later release
- * rather than patch it.  The three entry point files include this header
- * first.
+ * upstream/ is LZ4 v1.11.1, plus the lz4hc change of upstream pull
+ * request #2216, not yet merged.  Replace it with a later release rather
+ * than patch it further.  The three entry point files include this
+ * header first.
  */
 
 #ifndef __LZ4_DEPS_H__
diff --git a/lib/lz4/upstream/lz4hc.c b/lib/lz4/upstream/lz4hc.c
index b394c3961d35d80a8e89a4b0838ff8eea42adfe6..9f8985a7b166917c629b1e5673e9a409d6fb71ac 100644
--- a/lib/lz4/upstream/lz4hc.c
+++ b/lib/lz4/upstream/lz4hc.c
@@ -75,7 +75,9 @@
 
 
 /*===   Enums   ===*/
-typedef enum { noDictCtx, usingDictCtxHc } dictCtx_directive;
+/* noExtDictHc : no dictCtx, and no external dictionary either (lowLimit == dictLimit) :
+ * every candidate is within the prefix, so the match search leaves out the external dictionary code. */
+typedef enum { noDictCtx, usingDictCtxHc, noExtDictHc } dictCtx_directive;
 
 
 /*===   Constants   ===*/
@@ -1085,15 +1087,19 @@ LZ4HC_InsertAndGetWiderMatch (
                 ipIndex, matchIndex, lowestMatchIndex);
 
     /* Candidates only replace the current match if strictly longer,
-     * so stopping once @longest reaches @maxLength doesn't change the result. */
-    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0) && (longest<maxLength)) {
+     * so stopping once @longest reaches @maxLength doesn't change the result.
+     * Without a dictionary, the same test on pointers keeps one variable less
+     * live in the hash chain search. */
+    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0)
+        && (dict == noExtDictHc ? iLowLimit + longest < iHighLimit : longest < maxLength)) {
         int matchLength=0;
         nbAttempts--;
         assert(matchIndex < ipIndex);
+        assert(dict != noExtDictHc || matchIndex >= prefixIdx);
         if (favorDecSpeed && (ipIndex - matchIndex < 8)) {
             /* do nothing:
              * favorDecSpeed intentionally skips matches with offset < 8 */
-        } else if (matchIndex >= prefixIdx) {   /* within current Prefix */
+        } else if (dict == noExtDictHc || matchIndex >= prefixIdx) {   /* within current Prefix */
             const BYTE* const matchPtr = prefixPtr + (matchIndex - prefixIdx);
             assert(matchPtr < ip);
             assert(longest >= 1);
@@ -1109,7 +1115,7 @@ LZ4HC_InsertAndGetWiderMatch (
                         DEBUGLOG(7, "Found match of len=%i within prefix, offset=%i, back=%i", longest, offset, -back);
                         HEX_CMP(7, ip + back, ip + back - offset, (size_t)matchLength);
             }   }   }
-        } else {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
+        } else if (dict != noExtDictHc) {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
             const BYTE* const matchPtr = dictStart + (matchIndex - dictIdx);
             assert(matchIndex >= dictIdx);
             if ( likely(matchIndex <= prefixIdx - 4)
@@ -1440,6 +1446,26 @@ LZ4_FORCE_INLINE int LZ4HC_compress_hashChain (
 }
 
 
+/* The hash chain compressor, once without an external dictionary and once for the
+ * other cases, each out of line : inlined into LZ4HC_compress_generic_internal(),
+ * compilers instantiate it per call site and directive (clang : 2 to 3 times), and
+ * its search loop's register allocation then varies with the surrounding code. */
+LZ4_FORCE_NOINLINE int
+LZ4HC_compress_hashChain_noExtDict(LZ4HC_CCtx_internal* const ctx,
+    const char* const src, char* const dst, int* const srcSizePtr, int const maxOutputSize,
+    int const maxNbAttempts, const limitedOutput_directive limit)
+{
+    return LZ4HC_compress_hashChain(ctx, src, dst, srcSizePtr, maxOutputSize, maxNbAttempts, limit, noExtDictHc);
+}
+
+LZ4_FORCE_NOINLINE int
+LZ4HC_compress_hashChain_anyDict(LZ4HC_CCtx_internal* const ctx,
+    const char* const src, char* const dst, int* const srcSizePtr, int const maxOutputSize,
+    int const maxNbAttempts, const limitedOutput_directive limit, const dictCtx_directive dict)
+{
+    return LZ4HC_compress_hashChain(ctx, src, dst, srcSizePtr, maxOutputSize, maxNbAttempts, limit, dict);
+}
+
 static int LZ4HC_compress_optimal( LZ4HC_CCtx_internal* ctx,
     const char* const source, char* dst,
     int* srcSizePtr, int dstCapacity,
@@ -1481,7 +1507,12 @@ LZ4HC_compress_generic_internal (
                                 src, dst, srcSizePtr, dstCapacity,
                                 limit, dict);
         } else if (cParam.strat == lz4hc) {
-            result = LZ4HC_compress_hashChain(ctx,
+            if (dict == noDictCtx && ctx->lowLimit == ctx->dictLimit)
+                result = LZ4HC_compress_hashChain_noExtDict(ctx,
+                                src, dst, srcSizePtr, dstCapacity,
+                                cParam.nbSearches, limit);
+            else
+                result = LZ4HC_compress_hashChain_anyDict(ctx,
                                 src, dst, srcSizePtr, dstCapacity,
                                 cParam.nbSearches, limit, dict);
         } else {

-- 
2.34.1


