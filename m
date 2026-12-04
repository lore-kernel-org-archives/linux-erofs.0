Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C882606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rk/5RrCb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9S6DWNz2yRP;
	Fri, 04 Dec 2026 19:32:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373148;
	cv=none; b=b1Pj+d+zP/jv5UmMrCsZ/pu/f7Ll+Y+tGNiCMZjHXOW5jwMKcqQ3ua9XvigkOFfE9q6DcCC/novvjp4hncVbF2i0Zbwb9GBEKx42UHQnLne5qbMPfMHxLLT0f30rZaUSrAObdBKrcCPypsg683sF/UJekGXENFBSdJrCaPFNLsOiyKZ54VGlJxCQbsnzlrLuUQMjS4SdmaL5C5/PYuoiQqJLaXDPW/56IxCciuhnlCByydafWMEBwom0CtJyJcaEXQCV0cXI6MnUdD2AY4cUTO7ra/PzYkWMvWf53/whZ67vRlqr/qSaJmnT3Jby35qpMFKGAKtLNjXkG+Ab94rpeg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373148; c=relaxed/relaxed;
	bh=ttkSfCJXhYo+mWG7etjGT8HQs5WHfeAbnT3iN7T+vRI=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MCTKotj6ZBJWc+iPD1/Wz2ekOsUR4Y/0jYd4zdXd8Gjs+Vb+gqtdgjy19wqVVpmgW5WQLjX6JxdjBGKqAcJV4sS5A4pF7rPQz2C5Uf4K/2PujWWB1MAVyuhepZBshQ9kCTCHTpHWjMt33LrEy9qLd2olsnVMpWr+9rubjt+KPryr0dZGxm15aoOagvRv1HQKwV2cwisQESLh85VryM8YMcpNcmpEh8HZ5Grk3atIdHVocqt+7MFIUKeo4TgxAynj5gWw/riSdBzWKOK2GtGmJt1JDNDCD+Mwf64mVqHOmkq2YPAtER/LXG5sW/HimYGrr0DYorAaSFGHUTpreeaaxQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rk/5RrCb; dkim-atps=neutral; spf=pass (client-ip=209.85.221.42; helo=mail-wr1-f42.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rk/5RrCb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.42; helo=mail-wr1-f42.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9R2zMYz2yMK
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:27 +1100 (AEDT)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so612964f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373143; x=1796977943; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ttkSfCJXhYo+mWG7etjGT8HQs5WHfeAbnT3iN7T+vRI=;
        b=rk/5RrCb5pKcP9O2nMYxKStPoXjQ2GjJYAGRfl7LECW5XdnwCerRvkEo31TpQOQuA+
         csozcukrtqtVfxdQ3DcDheyPgbz7s6pGioL0iZ8hXhtm/oWX6BbbjK4DOmSY/pwkR1ra
         eByEWafymdpynIuCRks65h4sKnrrf8tfEw9igPEKLuau55k8iP8fD4RKlmU4Wrp/R/x7
         bD8fkacZti6FhK0Kdfbt61HtmEUiXcs0ChlZgNPhWUi5sTgBA7hf8CF6a0Ph+d33s4Rg
         Wc3AZstz9ucyYlPoV1Sv4AkeQrLJeXJc8sjUtcK1oBhclHD3WgSuHT9v20U8nkATNzFX
         w7YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373143; x=1796977943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ttkSfCJXhYo+mWG7etjGT8HQs5WHfeAbnT3iN7T+vRI=;
        b=CpEtFHw2G7OZ46EyPq8HkXQ6Bk6cK0mZMHUvnH72fYP89erGJCbsSIsyyGMLxXhWft
         36ROgW2ATVw2jjRx70DS1yCJlXzYwKtMvyHUvcNhUR/6xqNOtMOi95jzR+9iwjOpDMMh
         C9W9bwKeWdV4h1B5os7hwiQg6ep3ZdwCR2v8fUHSSFsMFK6JbuEOBLgs4VK/pJ5kk+hu
         Akth5gGcN8P5hMw6xvYrA8jO7Ry2obhOTf4fEyrVvmDqulaPrQjHTH6BE8YwJTf5O9xx
         5Z1tAMwZ+WnN1cijZrjO08T2qtcW7q0Wkthb5nfsbZCtPTBUULbA31dQDHQAq516OA9e
         J6IA==
X-Forwarded-Encrypted: i=1; AL+hErE46O+/i+7qOD84Yjqdwf6GN8v30r4z44P+1E7lisfj3A7gD3b5L3himsrdj/wtp9kPekBascFI6rugtg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8OuWbUyRdBmAP+vc/IpFCIC7bEsDRUmS46PMe/sxUJ6WG3kz7G
	m751iv7oabGex8ejVNw1iefo33kvTQmJyrw6OCX6pQq5vKpto0u7Uh94Tu4/YQ==
X-Gm-Gg: AZFdTZfTH0Hcm/lVtNHdf27DL344noV4dqBYL/cCtIY+L9RXGJMFNFNXw1vTByyMCjO
	uTmsO8minMz8jxv3384clF4JDZj0nAKjbuI8koM70mUqXLfH7mcuhkoAtB3fKVU3pSQYXyNPEnd
	pCvir5F4WBPPLpQHuu7o8lCECM3fHvZ0JhoObVOWdwIrGUlvzTxYRsGvYpuKvdrhS0vhZ7TKIGs
	PnhztvhOGh1KZsnBMg/8oli7PU0Dj11WkTbu3x9qdld+iw6114m2/Y0zPgBDrkdm4j3HivnCZAl
	vj/U5nUrLPUtrtMq/ySdsIqd6yLzbEFADRXbD6WUZHjQwGgYnDoCGpzOUB01Uq5Lp9E4oiEjx/K
	SjGvQ0lPTgVIHiC4Jtgc+FHmUTyYfAcknrbcotP+yMI6NuVttoQdCt4FpE1QOS2fhNYRyTkbCHw
	QlOticySN6HNzCT6Mshm61RwU5/au3f7jsOK9q2U0/WWrHYk/vMKwkBGVT5Z+jPiYQLDos0ETNf
	WUicCA5fUVlCgIZXD/N/e5lpEePmYzkPxCB6FSFSnyV4O4JEMywZlxreI3bQtCGP4lJBQxj0EZA
	65+QEIKVUSo+Fz9dn8/GsEz+p6UZ/qIvHNE+1Y5n5CTj3rqNqg+ifaH4QD6qrp+jfj9Knw==
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4d1e8cc3678mr2352565f8f.19.1796373142898;
        Fri, 04 Dec 2026 00:32:22 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:22 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 04/16] erofs-utils: lib: release a non-directory job on every error path
Date: Fri,  4 Dec 2026 08:32:06 +0000
Message-ID: <20261204083218.1068082-5-mike.malyshev@gmail.com>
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

A non-directory job holds the source file opened for it, the inode's
spooled data, and, for a compressed file, its compression context,
whose segments may still be compressing on the workers.  Only
erofs_mkfs_job_write_file() released them, and not the context when
its first lseek() fails.  The other ways a job can end leak them:

 - erofs_mkfs_handle_nondirectory() returns when
   erofs_prepare_xattr_ibody() fails, before the data is written;
 - erofs_mkfs_begin_nondirectory() returns without closing the source
   when erofs_begin_compressed_file() fails;
 - erofs_mkfs_go() returns -ECHILD and forgets the job when the job
   worker has exited and the queue is full.

A context of its own then stays allocated, with its segments still
compressing on the workers from a source that may be closed; the
shared context (without compression workers, or with -Eall-fragments)
stays held, as it does when erofs_begin_compressed_file() fails on it.
erofs_mkfs_build_special_from_fd(), which builds the packed and
metabox inodes, also leaks its inode on its errors.

Release what a job holds in one place, erofs_mkfs_ndir_release(), on
every path, and let erofs_mkfs_go() own the job even when it cannot
queue it.  A new helper, erofs_abort_compressed_file(), drops a
compression context whose data will not be written: it waits for the
segments of a context of its own, frees what they produced and the
context, or releases the shared context, marked as failed, as
erofs_write_compressed_file() does on errors.
erofs_begin_compressed_file() uses it on its errors too, and
erofs_mkfs_build_special_from_fd() puts its inode on its errors.

Fixes: 9fa9b017f773 ("erofs-utils: mkfs: support fragments")
Fixes: dafce405358a ("erofs-utils: lib: introduce non-directory jobitem context")
Fixes: 93badc027964 ("erofs-utils: mkfs: handle early exit of the dfops worker")
Fixes: edd57fffa738 ("erofs-utils: lib: delay erofs_prepare_xattr_ibody()")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c          |  61 +++++++++++++++++++---
 lib/inode.c             | 112 +++++++++++++++++++++++++++-------------
 lib/liberofs_compress.h |   1 +
 3 files changed, 131 insertions(+), 43 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index e651009..c62540e 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1864,6 +1864,14 @@ int z_erofs_mt_compress(struct z_erofs_compress_ictx *ictx)
 	return 0;
 }
 
+/* free what a compressed segment produced when it will not be written */
+static void z_erofs_mt_drop_segment(struct z_erofs_compress_sctx *sctx)
+{
+	z_erofs_free_extents(&sctx->extents);
+	free(sctx->membuf);
+	sctx->membuf = NULL;
+}
+
 int erofs_mt_write_compressed_file(struct z_erofs_compress_ictx *ictx)
 {
 	struct erofs_sb_info *sbi = ictx->inode->sbi;
@@ -2025,7 +2033,8 @@ void *erofs_prepare_compressed_file(struct erofs_importer *im,
 #endif
 		ictx = &g_ictx;
 	} else {
-		ictx = malloc(sizeof(*ictx));
+		/* no segments (->mtworks) until z_erofs_mt_compress() */
+		ictx = calloc(1, sizeof(*ictx));
 		if (!ictx)
 			return ERR_PTR(-ENOMEM);
 	}
@@ -2150,12 +2159,7 @@ int erofs_begin_compressed_file(struct z_erofs_compress_ictx *ictx)
 #endif
 	return 0;
 err_out:
-	if (inode->idata) {
-		free(inode->idata);
-		inode->idata = NULL;
-	}
-	if (ictx != &g_ictx)
-		free(ictx);
+	erofs_abort_compressed_file(ictx);
 	return ret;
 }
 
@@ -2226,6 +2230,49 @@ out:
 	return ret;
 }
 
+/*
+ * Drop a file whose compression has begun but whose data will not be
+ * written, along with its tail data (inode->idata).  A context of its own is
+ * freed, once the segments still being compressed are done and what they
+ * produced is freed; the shared context is not freed but released, marked
+ * as failed, as erofs_write_compressed_file() does on errors.  @ictx cannot
+ * be used afterwards.
+ */
+void erofs_abort_compressed_file(struct z_erofs_compress_ictx *ictx)
+{
+	struct erofs_inode *inode = ictx->inode;
+
+#ifdef EROFS_MT_ENABLED
+	if (ictx != &g_ictx) {
+		struct erofs_compress_work *cur, *head = ictx->mtworks;
+
+		while (head) {
+			cur = head;
+			head = cur->next;
+			pthread_mutex_lock(&ictx->mutex);
+			while (cur->errcode > 0)
+				pthread_cond_wait(&cur->cond, &ictx->mutex);
+			pthread_mutex_unlock(&ictx->mutex);
+
+			z_erofs_mt_drop_segment(&cur->ctx);
+
+			pthread_mutex_lock(&z_erofs_mt_ctrl.mutex);
+			cur->next = z_erofs_mt_ctrl.idle;
+			z_erofs_mt_ctrl.idle = cur;
+			pthread_mutex_unlock(&z_erofs_mt_ctrl.mutex);
+		}
+		free(ictx);
+	} else {
+		pthread_mutex_lock(&ictx->mutex);
+		ictx->seg_num = INT_MAX;
+		pthread_cond_signal(&ictx->cond);
+		pthread_mutex_unlock(&ictx->mutex);
+	}
+#endif
+	free(inode->idata);
+	inode->idata = NULL;
+}
+
 int erofs_begin_compress_dir(struct erofs_importer *im,
 			     struct erofs_inode *inode)
 
diff --git a/lib/inode.c b/lib/inode.c
index 668dd57..8004384 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1523,6 +1523,38 @@ struct erofs_mkfs_job_ndir_ctx {
 	u64 fpos;
 };
 
+/*
+ * Release what a non-directory job holds once its data is written, or will
+ * never be: a compression context not yet consumed, the source file opened
+ * for the job, and the inode's spooled data.
+ */
+static void erofs_mkfs_ndir_release(struct erofs_mkfs_job_ndir_ctx *ctx)
+{
+	struct erofs_inode *inode = ctx->inode;
+
+	/* first, as its compression workers may still read the source */
+	if (ctx->ictx) {
+		erofs_abort_compressed_file(ctx->ictx);
+		ctx->ictx = NULL;
+	}
+	/* the diskbuf's fd is shared and released along with the diskbuf */
+	if (ctx->fd >= 0 &&
+	    inode->datasource != EROFS_INODE_DATA_SOURCE_DISKBUF)
+		close(ctx->fd);
+	ctx->fd = -1;
+
+	if (inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF) {
+		erofs_diskbuf_close(inode->i_diskbuf);
+		free(inode->i_diskbuf);
+		inode->i_diskbuf = NULL;
+		inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
+	} else if (inode->datasource == EROFS_INODE_DATA_SOURCE_REBUILD_BLOB) {
+		free(inode->rebuild_blobpath);
+		inode->rebuild_blobpath = NULL;
+		inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
+	}
+}
+
 static int erofs_mkfs_job_write_file(const struct erofs_mkfs_btctx *btctx,
 				     struct erofs_mkfs_job_ndir_ctx *ctx)
 {
@@ -1537,6 +1569,7 @@ static int erofs_mkfs_job_write_file(const struct erofs_mkfs_btctx *btctx,
 
 	if (ctx->ictx) {
 		ret = erofs_write_compressed_file(ctx->ictx);
+		ctx->ictx = NULL;	/* consumed, whatever the result */
 		if (ret != EROFS_RETVAL_FALLBACK)
 			goto out;
 		if (erofs_os_lseek(ctx->fd, ctx->fpos, SEEK_SET) < 0) {
@@ -1547,21 +1580,7 @@ static int erofs_mkfs_job_write_file(const struct erofs_mkfs_btctx *btctx,
 	/* fallback to all data uncompressed */
 	ret = erofs_write_unencoded_file(btctx->im, inode, ctx->fd, ctx->fpos);
 out:
-	if (inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF) {
-		erofs_diskbuf_close(inode->i_diskbuf);
-		free(inode->i_diskbuf);
-		inode->i_diskbuf = NULL;
-		inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
-	} else if (inode->datasource == EROFS_INODE_DATA_SOURCE_REBUILD_BLOB) {
-		free(inode->rebuild_blobpath);
-		inode->rebuild_blobpath = NULL;
-		inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
-		DBG_BUGON(ctx->fd < 0);
-		close(ctx->fd);
-	} else {
-		DBG_BUGON(ctx->fd < 0);
-		close(ctx->fd);
-	}
+	erofs_mkfs_ndir_release(ctx);
 	return ret;
 }
 
@@ -1573,8 +1592,10 @@ static int erofs_mkfs_handle_nondirectory(const struct erofs_mkfs_btctx *btctx,
 
 	ret = erofs_prepare_xattr_ibody(inode,
 					btctx->incremental && IS_ROOT(inode));
-	if (ret)
+	if (ret) {
+		erofs_mkfs_ndir_release(ctx);
 		return ret;
+	}
 
 	if (S_ISLNK(inode->i_mode)) {
 		char *symlink = inode->i_link;
@@ -1733,6 +1754,15 @@ static void erofs_mkfs_pop_jobitem(struct erofs_mkfs_dfops *q)
 	pthread_mutex_unlock(&q->lock);
 }
 
+/* release what a job holds when it will never run */
+static void erofs_mkfs_drop_jobitem(enum erofs_mkfs_jobtype type, void *elem)
+{
+	if (type == EROFS_MKFS_JOB_NDIR)
+		erofs_mkfs_ndir_release(elem);
+	else if (type == EROFS_MKFS_JOB_DIR_BH)
+		erofs_iput(*(struct erofs_inode **)elem);
+}
+
 static void *z_erofs_mt_dfops_worker(void *arg)
 {
 	const struct erofs_mkfs_btctx *ctx = arg;
@@ -1754,6 +1784,7 @@ static void *z_erofs_mt_dfops_worker(void *arg)
 	return (void *)(intptr_t)(ret < 0 ? ret : 0);
 }
 
+/* the job owns @elem from here on, even if it cannot be queued */
 static int erofs_mkfs_go(const struct erofs_mkfs_btctx *ctx,
 			 enum erofs_mkfs_jobtype type, void *elem, int size)
 {
@@ -1765,6 +1796,7 @@ static int erofs_mkfs_go(const struct erofs_mkfs_btctx *ctx,
 	while (q->tail - q->head >= q->entries) {
 		if (q->exited) {
 			pthread_mutex_unlock(&q->lock);
+			erofs_mkfs_drop_jobitem(type, elem);
 			return -ECHILD;
 		}
 		pthread_cond_wait(&q->full, &q->lock);
@@ -2061,6 +2093,7 @@ static int erofs_mkfs_begin_nondirectory(const struct erofs_mkfs_btctx *btctx,
 	struct erofs_importer *im = btctx->im;
 	struct erofs_mkfs_job_ndir_ctx ctx =
 		{ .inode = inode, .fd = -1 };
+	void *ictx;
 	int ret;
 
 	if (S_ISREG(inode->i_mode) && inode->i_size) {
@@ -2088,30 +2121,29 @@ static int erofs_mkfs_begin_nondirectory(const struct erofs_mkfs_btctx *btctx,
 
 		ret = erofs_set_inode_fingerprint(inode, ctx.fd, ctx.fpos);
 		if (ret < 0)
-			goto err_close;
+			goto err;
 
 		if (inode->datasource != EROFS_INODE_DATA_SOURCE_REBUILD_BLOB &&
 		    inode->sbi->available_compr_algs &&
 		    erofs_file_is_compressible(im, inode)) {
-			ctx.ictx = erofs_prepare_compressed_file(im, inode);
-			if (IS_ERR(ctx.ictx)) {
-				ret = PTR_ERR(ctx.ictx);
-				goto err_close;
+			ictx = erofs_prepare_compressed_file(im, inode);
+			if (IS_ERR(ictx)) {
+				ret = PTR_ERR(ictx);
+				goto err;
 			}
-			erofs_bind_compressed_file_with_fd(ctx.ictx,
+			erofs_bind_compressed_file_with_fd(ictx,
 							   ctx.fd, ctx.fpos);
-			ret = erofs_begin_compressed_file(ctx.ictx);
+			ret = erofs_begin_compressed_file(ictx);
+			/* it releases ictx when it fails */
 			if (ret)
-				return ret;
+				goto err;
+			ctx.ictx = ictx;
 		}
 	}
 out:
 	return erofs_mkfs_go(btctx, EROFS_MKFS_JOB_NDIR, &ctx, sizeof(ctx));
-
-err_close:
-	/* the diskbuf fd is shared and released along with the diskbuf */
-	if (inode->datasource != EROFS_INODE_DATA_SOURCE_DISKBUF)
-		close(ctx.fd);
+err:
+	erofs_mkfs_ndir_release(&ctx);
 	return ret;
 }
 
@@ -2421,22 +2453,26 @@ struct erofs_inode *erofs_mkfs_build_special_from_fd(struct erofs_importer *im,
 	if (sbi->available_compr_algs &&
 	    erofs_file_is_compressible(im, inode)) {
 		ictx = erofs_prepare_compressed_file(im, inode);
-		if (IS_ERR(ictx))
-			return ERR_CAST(ictx);
+		if (IS_ERR(ictx)) {
+			ret = PTR_ERR(ictx);
+			goto err_iput;
+		}
 
 		erofs_bind_compressed_file_with_fd(ictx, fd, 0);
 		ret = erofs_begin_compressed_file(ictx);
 		if (ret)
-			return ERR_PTR(ret);
+			goto err_iput;
 		ret = erofs_write_compressed_file(ictx);
 		if (!ret)
 			goto out;
 		if (ret != EROFS_RETVAL_FALLBACK)
-			 return ERR_PTR(ret);
+			goto err_iput;
 
 		ret = erofs_os_lseek(fd, 0, SEEK_SET);
-		if (ret < 0)
-			return ERR_PTR(-errno);
+		if (ret < 0) {
+			ret = -errno;
+			goto err_iput;
+		}
 	}
 
 	inode->datalayout = EROFS_INODE_FLAT_INLINE;
@@ -2445,11 +2481,15 @@ struct erofs_inode *erofs_mkfs_build_special_from_fd(struct erofs_importer *im,
 			inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF,
 			0);
 	if (ret)
-		return ERR_PTR(ret);
+		goto err_iput;
 out:
 	erofs_prepare_inode_buffer(im, inode);
 	erofs_write_tail_end(im, inode);
 	return inode;
+err_iput:
+	/* buffer heads using the inode hold their own references */
+	erofs_iput(inode);
+	return ERR_PTR(ret);
 }
 
 int erofs_fixup_root_inode(struct erofs_inode *root)
diff --git a/lib/liberofs_compress.h b/lib/liberofs_compress.h
index 43227a2..a1aa433 100644
--- a/lib/liberofs_compress.h
+++ b/lib/liberofs_compress.h
@@ -22,6 +22,7 @@ void erofs_bind_compressed_file_with_fd(struct z_erofs_compress_ictx *ictx,
 void z_erofs_free_metadata(struct erofs_inode *inode);
 char *z_erofs_write_metadata(struct erofs_inode *inode);
 int erofs_begin_compressed_file(struct z_erofs_compress_ictx *ictx);
+void erofs_abort_compressed_file(struct z_erofs_compress_ictx *ictx);
 int erofs_write_compressed_file(struct z_erofs_compress_ictx *ictx);
 
 int erofs_begin_compress_dir(struct erofs_importer *im,
-- 
2.43.0


