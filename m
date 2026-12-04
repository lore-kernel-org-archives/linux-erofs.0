Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B357606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOHeW5Sr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9V0Pdzz2yQG;
	Fri, 04 Dec 2026 19:32:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373149;
	cv=none; b=Om84mc0SgXNnBrfjGbdmlHq5B/sLQT5uUkH1sbOiqolnDK4G/019GFnjPEGRAUeOmYLjCW4d/qzNS3JF2uyEoZnfZbmwXm+p+dbg0MYc+XKmWDh4uqVmEC4Bobg+9y/WLJTrhdjVCZrFMwDbRXGvhwfAhGmrvKTYFP/45uoy+IhdmtRr/mIsK04iaCew9QsTGeJp7gotu50kPdB6UfRqM7JUbRSO6rafNSIpGRK8vQSlbCdEvXBzZsaQ18mI1o0l24SCntBoibPj9N4RH5kAvf7jdCdGynRNTlYRSGzCUmuO4/rBoFA1J7snLBiwXLqazC+xcul0NVgXEvu8VODWRg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373149; c=relaxed/relaxed;
	bh=HFbVO8gIh1ps+iNmEun4fLqRIDfcJ5dKxzHEpdotQYQ=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=P1cL0Il9OtpWmhZRzAdJb3kaM2juxPCOwICw7Wl0Bl+3onyOEQn7jrwD90XrvcAicjjLKlnov/uWkz896+m7lOD5Vz8RSoYoIEVl3G1oZUjLCe+Ky59Kb+55yz/wHSj7wfZVnA+aokvcD5L7gp0N87WieUhpcwMLraHNVP1JP+ENL8hmsDsZE/9LyQNVvlQxCqT//ROLF6IN0nSGGU1LpiDj9TOVxCvPV2b75dd6bPdbI9rNUPZQalNBicJ70r8vF0qbLmcK2iWHaDiot9mG3aj0YH2Ejehhc57FbmyKNj8lx+2dygljIpm6cgFg/PsDkTMdOWgVOFJp5Wogo/HI4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOHeW5Sr; dkim-atps=neutral; spf=pass (client-ip=209.85.128.41; helo=mail-wm1-f41.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOHeW5Sr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.128.41; helo=mail-wm1-f41.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9S4Dqkz2yPq
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:28 +1100 (AEDT)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so5178975e9.2
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373144; x=1796977944; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HFbVO8gIh1ps+iNmEun4fLqRIDfcJ5dKxzHEpdotQYQ=;
        b=vOHeW5SrPlRuwtr17qEBKa/2o5AiGFqdNsPpgRbsF0aREFdpHEzshuHro5nNRNtddq
         /tcsCiYVF+1jpXj12YiTgOf5HLX/yyfthfkw7DREL4gB6s+x7SNcVsMfGz7zxLK3lJrw
         nJlYAdV4C93cI1UwTx4RXAHycxKYZnf7iTh02yOUVongPWLQ+XwB57E0YKsBFDXdiY92
         PgPDzpN0hnYLA3J5baX8OV+OIvta4ArK8G5C5Yuhfc+Hip+nAp6D+XDn60yzew5E1+Os
         JOetXs0/LvG1/c2ilIvUg5Y9yPQ/Pz4rMJr0qkp+FaAJi7R3xmK2lsp6zY94iDiNaYvk
         5CRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373144; x=1796977944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HFbVO8gIh1ps+iNmEun4fLqRIDfcJ5dKxzHEpdotQYQ=;
        b=Ux4GycDlWQ2hh9RLS/iziSD8lJEQ8qby3Pqw1xM6YKelNAMgS2O67365Zx1OTLYPhf
         pDqFN4l9AMZXrZhRpPMGyxabKopYNlCuz+T/HW6xbnJwuxhYWKWDn3JHwx0CVpCfqz4k
         wnvcIA4/usE1IAkQqBz/Jh506tBMQ/mYYzuF9ZdL5DNIQGoH0+xneCxqItNjKfCkd6QA
         zaLeqlvyFHPlq6+GVZ0VBH1omn2UsrfgbVzv/lGpwD5Z2o0FWyVsjiLJ/InmbB+QSUkW
         W0aOC3CfnJIj4xbw+tz01yWdBMp7IiweXv5DGNHv6Adl70BAg+NvWVCoDh3aUdVk2Ljv
         7W/Q==
X-Forwarded-Encrypted: i=1; AL+hErGmbPYZJ1Aish75ag7b9Smdt9RIiVu46jm6Gu8Fs56St5glKzvc2dzDY86SOKgvKhz8nFyPItG6vKoVdg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+ztGR+87oxLJzeH8KiSS0zHpF3Za4zp5tvVIudQl3gmc5+wqh4
	VmXhWKMCH8ugCuqsWI3XtwribxU6h36iQRYCl950CqkRzVNckDPEj+SeF0tzmA==
X-Gm-Gg: AZFdTZfLc+Gd3P++LCtz5CGXBPm+/5/grQV97deIxYVJsKqQaG+Badtdck9NKwu9H+a
	t4aV8C2CAaQxUuAABezZSL2xilO2/sC0QjfcqJZ5kNINksm6Y6ZKwQeJQle+XRHA1mkXg9KtJIj
	Ki8TvSm8WRu+bzEVztSAQ984o1E2y1cmp3ROuawzX7U9SCHYaHUWgljImNm9y8CWLdkkVswbS4g
	0WhKROZ3QClJlsksY8Tkqf7BluEl0rcwnMo66WBaeKuRc6qEDxPbjksoEyEpw76/35AqUWb3fmY
	Uo24jBzZDckL4SExHoc1H6G3oskqY89MKgDMSbHIyTeo7r5xn3IeztrgvEN1omjrQOBDXcX2lrQ
	4LT5f6pt2NvSSNDvr2eih+jVSxniNquPlzJmyn4BouwW3vLs59WRDmBPHNl5rfIbcQxm9E5OlXE
	chmPKcpq0SuBXNwyo/rLA2JLJL05LG2qUn4B69ZB8WgpxPkLNaGnM5NBvp4OPummX67anBX1QEB
	yEyyiWLQOZpxvEFKEf5aaqtS4b8ovdvadNLr4AW+npvwNNJKIQwnzVLsOu73vvMKv77VeCeIwr8
	0lHKYJNh+f56lvRhvldvql536hHUHeIUH8WIlFz7uXaABZzWgl4c8f9VTVX3GpFaO5YK2O8=
X-Received: by 2002:a05:600c:3b8a:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bbeb8de4c3mr22098235e9.35.1796373143600;
        Fri, 04 Dec 2026 00:32:23 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:23 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 05/16] erofs-utils: lib: drop the jobs of a dead mkfs worker
Date: Fri,  4 Dec 2026 08:32:07 +0000
Message-ID: <20261204083218.1068082-6-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083218.1068082-1-mike.malyshev@gmail.com>
References: <20261204083218.1068082-1-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a job fails, the job worker of erofs_mkfs_build_tree() exits and
leaves the jobs still in its queue behind.  Since commit 93badc027964
("erofs-utils: mkfs: handle early exit of the dfops worker"), the main
thread notices that when the queue is full; until then it keeps
queueing jobs that will never run, and two of its waits never end:

 - without compression workers (--workers=0) or with -Eall-fragments,
   a queued job may hold the shared compression context, which the
   next erofs_prepare_compressed_file() then waits for forever;
 - erofs_mkfs_flushjobs() waits for the worker to run every queued
   job, which a dead worker never does.

The first one is easy to reach: with --workers=0, when the output
filesystem fills up while an incompressible file is being rewritten as
uncompressed data, mkfs.erofs hangs instead of failing.

So the worker drops the jobs left in its queue when it exits,
erofs_mkfs_go() refuses new jobs as soon as the worker has exited, not
only when the queue is full, and erofs_mkfs_flushjobs() returns
-ECHILD for a dead worker.  erofs_mkfs_dump_tree() returns that error
rather than fixing up a root whose directory job never ran;
erofs_mkfs_build_tree() reports the worker's own error instead, as for
any -ECHILD.

Fixes: 0943f2d46387 ("erofs-utils: mkfs: enable inter-file multi-threaded compression")
Fixes: 37e5abcd8720 ("erofs-utils: mkfs: assign root NID in the main thread")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/inode.c | 47 +++++++++++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 14 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index 8004384..8f96dba 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1719,14 +1719,18 @@ struct erofs_mkfs_dfops {
 	bool exited;
 };
 
-static void erofs_mkfs_flushjobs(struct erofs_sb_info *sbi)
+/* wait until the worker has run every queued job; -ECHILD if it died */
+static int erofs_mkfs_flushjobs(struct erofs_sb_info *sbi)
 {
 	struct erofs_mkfs_dfops *q = sbi->mkfs_dfops;
+	int ret;
 
 	pthread_mutex_lock(&q->lock);
-	if (!q->idle)
+	while (!q->idle && !q->exited)
 		pthread_cond_wait(&q->drain, &q->lock);
+	ret = q->exited ? -ECHILD : 0;
 	pthread_mutex_unlock(&q->lock);
+	return ret;
 }
 
 static void *erofs_mkfs_top_jobitem(struct erofs_mkfs_dfops *q)
@@ -1768,19 +1772,31 @@ static void *z_erofs_mt_dfops_worker(void *arg)
 	const struct erofs_mkfs_btctx *ctx = arg;
 	struct erofs_sb_info *sbi = ctx->im->sbi;
 	struct erofs_mkfs_dfops *dfops = sbi->mkfs_dfops;
+	struct erofs_mkfs_jobitem *item;
 	int ret;
 
 	do {
-		struct erofs_mkfs_jobitem *item;
-
 		item = erofs_mkfs_top_jobitem(dfops);
 		ret = erofs_mkfs_jobfn(ctx, item);
 		erofs_mkfs_pop_jobitem(dfops);
 	} while (!ret);
 
+	/*
+	 * Nothing is queued once exited is set, so drop the jobs that will
+	 * never run: one may hold the compression context that the next
+	 * erofs_prepare_compressed_file() waits for.
+	 */
+	pthread_mutex_lock(&dfops->lock);
 	dfops->exited = true;
-	if (ret < 0)
-		pthread_cond_signal(&dfops->full);
+	pthread_cond_signal(&dfops->full);
+	pthread_cond_signal(&dfops->drain);
+	while (dfops->head != dfops->tail) {
+		item = dfops->queue + (dfops->head++ & (dfops->entries - 1));
+		pthread_mutex_unlock(&dfops->lock);
+		erofs_mkfs_drop_jobitem(item->type, &item->u);
+		pthread_mutex_lock(&dfops->lock);
+	}
+	pthread_mutex_unlock(&dfops->lock);
 	return (void *)(intptr_t)(ret < 0 ? ret : 0);
 }
 
@@ -1793,13 +1809,12 @@ static int erofs_mkfs_go(const struct erofs_mkfs_btctx *ctx,
 
 	pthread_mutex_lock(&q->lock);
 
-	while (q->tail - q->head >= q->entries) {
-		if (q->exited) {
-			pthread_mutex_unlock(&q->lock);
-			erofs_mkfs_drop_jobitem(type, elem);
-			return -ECHILD;
-		}
+	while (!q->exited && q->tail - q->head >= q->entries)
 		pthread_cond_wait(&q->full, &q->lock);
+	if (q->exited) {
+		pthread_mutex_unlock(&q->lock);
+		erofs_mkfs_drop_jobitem(type, elem);
+		return -ECHILD;
 	}
 
 	item = q->queue + (q->tail++ & (q->entries - 1));
@@ -1822,8 +1837,9 @@ static int erofs_mkfs_go(const struct erofs_mkfs_btctx *ctx,
 	memcpy(&item.u, elem, size);
 	return erofs_mkfs_jobfn(ctx, &item);
 }
-static void erofs_mkfs_flushjobs(struct erofs_sb_info *sbi)
+static int erofs_mkfs_flushjobs(struct erofs_sb_info *sbi)
 {
+	return 0;
 }
 #endif
 
@@ -2250,7 +2266,10 @@ static int erofs_mkfs_dump_tree(const struct erofs_mkfs_btctx *ctx)
 
 	/* assign root NID immediately for non-incremental builds */
 	if (!ctx->incremental) {
-		erofs_mkfs_flushjobs(sbi);
+		/* -ECHILD: the caller reports the worker's own error */
+		err = erofs_mkfs_flushjobs(sbi);
+		if (err)
+			return err;
 		erofs_fixup_meta_blkaddr(root);
 		sbi->root_nid = root->nid;
 	}
-- 
2.43.0


