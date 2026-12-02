Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BE6606A33D
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 03:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RthPC38C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfNFT1Qpmz3cm9;
	Wed, 02 Dec 2026 14:16:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::431"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796181373;
	cv=none; b=epHdK4x+AS9RnGtcsKn9bLtBJ/UV4HmuJH17Osz8/5UR9uBHUwkl24exh2IJWecnm94XNqUjY1OgmU+NDjC0dG7WRNArILNHRJtHCBi0RTGzneqtZQjI1zNtz/kQVJoNIE2M8aYSMHw0tgd7BBxUlP1+Qyi2Ay3Pzm61lRb8ngvKd9xREWehr1RePv3Rk/te/SU6Wy0WWXG/TPLM41KR77bcyICZSKNux3lmJvarKnJC6xHNJe1fW/bOE1xR8XMoG77eNUtaU5VSmqTVdUucbc+LivKl9KSikoOgBfCH7z2lSlcsoq+KiLnFhPwAX7sWKgt9PDKYLG2MX9xRAwaVdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796181373; c=relaxed/relaxed;
	bh=a+qGe6NTYDHYPs6PjIe0opbL9Oevs7x+4+3v/VB6LXE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KmEiU3Qid7eXHYJv+8WA3FjkzZW3eicLc1/hs6azNTzrhglfzU4Iqa72xx5sHHvNvq0qdRV8WoKwDXxvFaW0iTr9kYKa4pGrpjTd87EBEXJWP/AuXFP4HpupUVMHp3tXHRVqrwcNpiWSJuDP3A0ddOphcv3wnbwfODlbG66Sr3u4e0tgtFWb4+P4L5hQpJWba5NjvF3zZHaF8MSNmOgxEt4zYKchjOYtSUrct0oCaCAcux86hLDOwXofr4wdiwTPHnxTBDJrSdaoqBwlVLFjPbaigzrZyBlWP2SEA696QEeZGXhrAOo/PVnZW47h8YulLFgDHnhQ3Y29K2QEk+L2NQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RthPC38C; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com; envelope-from=ericcurtin17@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RthPC38C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com; envelope-from=ericcurtin17@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com [IPv6:2a00:1450:4864:20::431])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfNFS0C4Sz3cl0
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 14:16:11 +1100 (AEDT)
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-49412eb1474so8402114f8f.3
        for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 19:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181369; x=1796786169; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+qGe6NTYDHYPs6PjIe0opbL9Oevs7x+4+3v/VB6LXE=;
        b=RthPC38CQ1J6jvYyFcPts8zYP2RkeDrDxYevbImd2gjrX/i8qEXGy2kVr2ZyV7eYZm
         b9dQIquxzcPszogqYRBTwTeN18ZaGguTs0KM6/6n/97UJBEVQ3L2qHvkgv9YEPg0uMH4
         SdIJZ0lvzPfjSiG8jab+iOw7nU8WRjbQAscCznqEupBZxTnDugcjw7MHWKsxDSV1RqEK
         pFmT564pSg31VXDsQnRD6xK4Y/jnq/x3+u+B3OwjdSc2VOsa+nt0OfqHdEFIXPHg3qS+
         LG5Z+NPBMSBqKHJX2vLgLiGOUK4+iGKau7fTtoRqt1b3JZ+zmXtFK01fSoc8oD8gs0cE
         TLHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181369; x=1796786169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a+qGe6NTYDHYPs6PjIe0opbL9Oevs7x+4+3v/VB6LXE=;
        b=q87k1a6kLevDg8JIAD/YF8TNJYhbbiKtH/TyiNufwcwAkerysa0g8b07Hr4sX4XC9f
         0xXf00Ev3oN7t4eL3rWiwLZ49f+ByXQqYzwAeFcMfyz0g4KUk0YZoQuyi+2wo9aZq+Fh
         u8J7YVKK68DmjXJuOB5hU9YF5vEjoczAgD1EhIb3cX7zyg6WIGTb/nZUfXWK7F741Ay3
         WVHIYnK/Dw/o8J3wB4KT8vH5SPslfp3PZ1wRj2vVTOm0eh89eiq7nFzEPChOne2DvPaH
         PBHyIgbI7IsmuFBmd1JPtsOQ/dzZb3vuC/OT8rXtqcbSMXFT3NjyaddNQdCKZU8mzHtY
         fISw==
X-Forwarded-Encrypted: i=1; AL+hErHbShUYQQh4bbxQIAWR1M0YoOl5wJv1hMYgh+Ob9dHrwUMvaq5Rqk7W9BeqPsLosp2mVPwhBB673wkyxg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9vHJ7lRANiKv/5imBrPG8HSSgVOayAgwxOSVfBFb9qvWd9T5DX
	LSBaONuy/HocqAaw/8DRTeVvkItfpRZpRWJYp0RYg/YoPGbV/RVdKl7O
X-Gm-Gg: AZFdTZcq+xGlZxpCu/W9ENizEmU51+PpCuM36A3ejIMc8/nW/dC+7gzjc8fdOlnyxXh
	dB7+PoNtQzcFrhkrj4j2bEeFbAUQNV5DSdJBKaMpdthJor7G0M+Cwgl/yFU334jnM4n8o8Wz2y+
	C4dHC31QvKZtFG+zpadRxJHx5ij222XTju2+d8kMKsgjSJL261CU9I7mDaPpVn/4G2Ukz/9gYib
	3PUDA0xG87sWvbScNwkl3c+axsMUrPBv+T6tG4I4v4XBlFlzfN2E6AZtsEmxWdbMcVMZrEQUeei
	JX5RnSEEExyHEmooxsALIlwlX7SN2d3tYq57ia0kUBYtnou0M0XibLW2ga2f0W7BDd13UTmIHi5
	UrQajFsLHcxNlg0voU0cUqCgLFZ40v7mH7DkPI51p6sG4RSeIyifzM0I/0XGd7Hz30/DUwqjOhL
	q1V8HLVpSkkQMC7Ughu5+FE4mTXWJlJpcBoI5AifHAA+gIaFVFmK12VZ205poP+j+f3Q3w3AwDU
	II43RDEfGfGtIeEyxyn+4U3iOhO9eDBUo1PLYHcyKMcyd1uYIrbHO0vDDoPUQ2ELCBdvp0g+6ZQ
	uEPmhC7kbhQUQXBS6qor2FPHRRmzUgfnv1KfuQ==
X-Received: by 2002:a05:6000:2997:10b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4abb47b2244mr56856226f8f.23.1796181368571;
        Tue, 01 Dec 2026 19:16:08 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:08 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Nick Terrell <terrelln@fb.com>,
	David Sterba <dsterba@suse.com>,
	linux-erofs@lists.ozlabs.org
Subject: [RFC PATCH v2 11/22] erofs: Make the decompressor bounce buffers flexible arrays
Date: Wed,  2 Dec 2026 03:15:14 +0000
Message-ID: <20261202031533.1665444-12-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used as the size of the bounce[] member in the
deflate, lzma and zstd stream structures.

Turn bounce[] into a flexible array member in struct z_erofs_deflate,
z_erofs_lzma and z_erofs_zstd, move it to the end of struct
z_erofs_zstd, and allocate the structures with kzalloc_flex(*strm,
bounce, PAGE_SIZE) so that the run-time page size sets the buffer size.

In zdata.c, compute Z_EROFS_PCLUSTER_MAX_PAGES with PAGE_SIZE_MIN. It is
used as an upper bound and must be constant.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/erofs/decompressor_deflate.c | 4 ++--
 fs/erofs/decompressor_lzma.c    | 4 ++--
 fs/erofs/decompressor_zstd.c    | 4 ++--
 fs/erofs/zdata.c                | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/fs/erofs/decompressor_deflate.c b/fs/erofs/decompressor_deflate.c
index 6167af1ffeb9..4cd441cb9070 100644
--- a/fs/erofs/decompressor_deflate.c
+++ b/fs/erofs/decompressor_deflate.c
@@ -5,7 +5,7 @@
 struct z_erofs_deflate {
 	struct z_erofs_deflate *next;
 	struct z_stream_s z;
-	u8 bounce[PAGE_SIZE];
+	u8 bounce[];
 };
 
 static DEFINE_SPINLOCK(z_erofs_deflate_lock);
@@ -71,7 +71,7 @@ static int z_erofs_load_deflate_config(struct super_block *sb,
 		     ++z_erofs_deflate_avail_strms) {
 			struct z_erofs_deflate *strm;
 
-			strm = kzalloc_obj(*strm);
+			strm = kzalloc_flex(*strm, bounce, PAGE_SIZE);
 			if (!strm)
 				goto failed;
 			/* XXX: in-kernel zlib cannot customize windowbits */
diff --git a/fs/erofs/decompressor_lzma.c b/fs/erofs/decompressor_lzma.c
index 9d15f94cbee1..5a5897b12f83 100644
--- a/fs/erofs/decompressor_lzma.c
+++ b/fs/erofs/decompressor_lzma.c
@@ -6,7 +6,7 @@ struct z_erofs_lzma {
 	struct z_erofs_lzma *next;
 	struct xz_dec_microlzma *state;
 	unsigned int dict_size;
-	u8 bounce[PAGE_SIZE];
+	u8 bounce[];
 };
 
 /* considering the LZMA performance, no need to use a lockless list for now */
@@ -56,7 +56,7 @@ static int __init z_erofs_lzma_init(void)
 				CONFIG_EROFS_FS_ZIP_LZMA_DEFAULT_MAX_STREAMS);
 
 	for (i = 0; i < z_erofs_lzma_nstrms; ++i) {
-		struct z_erofs_lzma *strm = kzalloc_obj(*strm);
+		struct z_erofs_lzma *strm = kzalloc_flex(*strm, bounce, PAGE_SIZE);
 
 		if (!strm) {
 			z_erofs_lzma_exit();
diff --git a/fs/erofs/decompressor_zstd.c b/fs/erofs/decompressor_zstd.c
index ab318a2400f9..e9dc6eb67561 100644
--- a/fs/erofs/decompressor_zstd.c
+++ b/fs/erofs/decompressor_zstd.c
@@ -4,9 +4,9 @@
 
 struct z_erofs_zstd {
 	struct z_erofs_zstd *next;
-	u8 bounce[PAGE_SIZE];
 	void *wksp;
 	unsigned int wkspsz;
+	u8 bounce[];
 };
 
 static DEFINE_SPINLOCK(z_erofs_zstd_lock);
@@ -59,7 +59,7 @@ static int __init z_erofs_zstd_init(void)
 	     ++z_erofs_zstd_avail_strms) {
 		struct z_erofs_zstd *strm;
 
-		strm = kzalloc_obj(*strm);
+		strm = kzalloc_flex(*strm, bounce, PAGE_SIZE);
 		if (!strm) {
 			z_erofs_zstd_exit();
 			return -ENOMEM;
diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index e981e371d6c2..bc4a7133a097 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -10,7 +10,7 @@
 #include <trace/events/erofs.h>
 
 #define Z_EROFS_MAX_SYNC_DECOMPRESS_BYTES	12288
-#define Z_EROFS_PCLUSTER_MAX_PAGES	(Z_EROFS_PCLUSTER_MAX_SIZE / PAGE_SIZE)
+#define Z_EROFS_PCLUSTER_MAX_PAGES	(Z_EROFS_PCLUSTER_MAX_SIZE / PAGE_SIZE_MIN)
 #define Z_EROFS_INLINE_BVECS		2
 
 struct z_erofs_bvec {

