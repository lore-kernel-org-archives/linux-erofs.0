Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CFA606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScAiiaPP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9X0YRHz2ySY;
	Fri, 04 Dec 2026 19:32:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373152;
	cv=none; b=fR9laxlhdnBh3/NdLHiOYUwHzUcvFyQjnAbtssV5EVodrPufe5dPGz4pCOKDKeY41aQVx5CROmG1EQw0gm+K9pVAtcm1nhr4zlFMTsvITWcnkgXUKhz+aukJ+IfeBouRip9mn9QX359WuDWSIwOOOg1HagM8rXmi/ZymgAVlEUkpaVGMXC0q+nL+xYsQsgb9hjIn4vV9+Q0GytBnUtU0rD8nSV7IhVb46pMCarCZdOfF1Ot64H3YVhk28wJqIoH6+k0rmIQVQZC7CW96PQPADp4VsPXkwCw712Kt+uwqiVM0vQosz9q1uAPAWU4dcoWmZTDVQSkBkWcjpYWijdzJmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373152; c=relaxed/relaxed;
	bh=LmQi/m9PAXXBxB+0E3JE68jkwkPYXpGYhRTMr6YB7sc=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lhWXfGAyIEszoy6gofrcz5KTaBD4YD3F4WWWqt9qHdSiA+sQAIrnp6fAQEGPzKY8d+caiJDSJvPzN0SKHNLFeXP8Iqy0gKIV4YRiP86W5XTEvNdR6+T6DNdfSS+Lufa9oTOBJdDpoElDX5Q5H9dsth26QGpfjNbUf3uDjbEvv5p5UEkvaDuVv4Z1Oq3L4xTwu304LiRUNzOMqWx3sZjYSFpwoAlk+MB85VDymsB1v9H1Y+hJ9q+HFtunGMAuWz15O6rP+gp7bsPELcTDP+3Gqp2sJI7U/F0dkvqBtiLvGuxWkPvmw2kgKMW3DR83jyRhZY8piG7WQlUh02vyJ1tTEg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScAiiaPP; dkim-atps=neutral; spf=pass (client-ip=209.85.221.41; helo=mail-wr1-f41.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScAiiaPP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.41; helo=mail-wr1-f41.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9W0qrbz2yMK
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:31 +1100 (AEDT)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso419055f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373147; x=1796977947; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LmQi/m9PAXXBxB+0E3JE68jkwkPYXpGYhRTMr6YB7sc=;
        b=ScAiiaPPkPV23NzdRrE9M//OVCFpksqJGiGHB3BEW7GwmOqvbG7RxU/gX6hLqO07yR
         vm2+zoeV0vlcux5NJ3u3jnsHzQD1qhqkL8v84DXaofnppgBkmU/bVuF7/gYN1LU3YFMd
         sGF3Wvzq77++EzlppkK0KoVULqlkYtQkcnfllhYRKeGqH/MMp65knff0OK8QY8GYPLOl
         z+/0BEewa+bVUheXcTomPmmfE1rEkcVdre+0EuDSeDhu7BG0e3WdIW0S8at37OM4cDuM
         cHwmM7OrJRYn1hgP6AL/5smQTHjD15HDeP+sWjgZM8AzQbDr3gbRufcGc37t6Re9B2Mv
         amTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373147; x=1796977947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LmQi/m9PAXXBxB+0E3JE68jkwkPYXpGYhRTMr6YB7sc=;
        b=kH5IA6sxU3bPCT1mKQR44G2f/lDB+wFnxCajSEVvAgP0m0DeoQF+jwsOdhJs+BaMuB
         QSi2IUsUgZaADQlaea17gO5IjHGNkk7NKuYgGuFhRguWu12f3bE03zL/ny1HHwp6dylk
         RdQeoZ9NtDF6E+rjsHMl7SkHkEu1npWWLxn5bk5kivyLEBlSNxiD4CCmURWe9NN3+b6j
         34hUIw9b6vNpCT85hRDAfGpIdBvoujKyTj6yOBVtqOud+h4t8PbyJWFFDoVau4WVV0N7
         If0DGgkaM6U1Q4hIjHIOu5Ezu1gWFp0EfeLGuZZRgqvzbzPxrXCKRHSUgqCnqV4+Qixu
         XB1A==
X-Forwarded-Encrypted: i=1; AL+hErGn8GTeRG4bxQ+JwCuePw2CJyo6ecL/D49GZMB9oFxTg9Urg83+gEv27iMpvID/b/Qr/YmW2+7LiCo8bw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+mvgC2Y8jRy8xEajrmSG7uweiEOZCPb7f50P/pohOW9krTS5PH
	aglLaAtipvWLQlej5XghoaVA9TxLFL9lpH3HBBG+C1ONS0WgubR0vjX/6HKdIw==
X-Gm-Gg: AZFdTZfbFbH3HSwPZR+4ciwpK9s2c7aAkqukfBGnAbu4mkkgDw53saszZUsGcOwoRuy
	f4veIT0EaSxZBA+3wjSOq7fDbC+W86XivN/qlpk6xfifmWQZ+E9oWiRWJ9ZQ2eVP1T7+k7O2u/f
	v7EWG4MpuJSgFkUgf20WzD1uRgNDUWFbHt6mcuFYCpUqCy4tJt1g6+4cvd+TwM8Cdq3tq5cJTTQ
	x5syejmQX8wU4rkvReAPy2XEdmkF/iCaziIO/teVl/74B/DdnlXm9hzZO3tp1jjFXcHjMvq4oaU
	RvMQvx+pv+8hYsp935AiCuvgAwusZLN5/hn9H4seD9Fn1Qrd6ZN7yG4TQIPvFcoxKSfflJXIh0e
	sfXeY+b7yM7PALW/k/suwGHKINBIIPsHcYsysyB3c6D7YGRSLeb6omy9XQI51wYtkYMko5Qdh1q
	QWhYu2nlH8+olW9qcB7UL5GMgTOHFRBHVxVHHoC+0lKljQ6c79MP+c86/dZjVWO22TiLFYlLkdq
	0M9vkJGpwDNdlt2E1WDufV4oykPv6+LWxVJRLrP6pP50K2F5utyURFlaqzp+nef/7hLCYJOvNfl
	/k9J7SpvhH+5VjQVQYIxBTI9slQZCZecZ/h82EtD8qfYrsqSDoWVL0wQP3i4pxFGdmKb1g==
X-Received: by 2002:a05:6000:480f:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4d1e8612016mr2425832f8f.24.1796373147110;
        Fri, 04 Dec 2026 00:32:27 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:26 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 09/16] erofs-utils: lib: fix a use-after-free of fragment slots at teardown
Date: Fri,  4 Dec 2026 08:32:11 +0000
Message-ID: <20261204083218.1068082-10-mike.malyshev@gmail.com>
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

z_erofs_mt_f_workfn() runs the works queued on one fragment slot in
turn.  It reported each work done before it took the slot lock to look
for the next one, so once the last work of a build was reported, mkfs
could free the slots in z_erofs_compress_exit() while the worker was
still reading fs->pending.  On an error exit, where the teardown
follows the wait closely, AddressSanitizer reports that use-after-free:
with -Efragments and compression workers, a write error (a full disk,
say) is enough to get there.

Report each work done only once the worker is done with the slot.

Fixes: 5b8fa3f8af05 ("erofs-utils: mkfs: add multi-bucket fragment queues")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 62 ++++++++++++++++++++++++++++++++------------------
 1 file changed, 40 insertions(+), 22 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index 420d121..8bcb1ec 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1657,9 +1657,8 @@ void *z_erofs_mt_wq_tls_free(struct erofs_workqueue *wq, void *priv)
 	return NULL;
 }
 
-void z_erofs_mt_workfn(struct erofs_work *work, void *tlsp)
+static int __z_erofs_mt_workfn(struct erofs_compress_work *cwork, void *tlsp)
 {
-	struct erofs_compress_work *cwork = (struct erofs_compress_work *)work;
 	struct erofs_compress_wq_tls *tls = tlsp;
 	struct z_erofs_compress_sctx *sctx = &cwork->ctx;
 	struct z_erofs_compress_ictx *ictx = sctx->ictx;
@@ -1678,7 +1677,7 @@ void z_erofs_mt_workfn(struct erofs_work *work, void *tlsp)
 		ret = erofs_compressor_init(sbi, &lc->handle, &lc->zset,
 					    pclustersize_max);
 		if (ret)
-			goto out;
+			return ret;
 		lc->algorithmtype =
 			z_erofs_get_compress_algorithm_id(&lc->handle);
 		lc->enable = true;
@@ -1691,14 +1690,22 @@ void z_erofs_mt_workfn(struct erofs_work *work, void *tlsp)
 	sctx->chandle = &lc->handle;
 	erofs_compressor_reset(sctx->chandle);
 	sctx->membuf = malloc(round_up(sctx->remaining, erofs_blksiz(sbi)));
-	if (!sctx->membuf) {
-		ret = -ENOMEM;
-		goto out;
-	}
-	ret = z_erofs_compress_segment(sctx, sctx->seg_idx * cfg.c_mkfs_segment_size,
-				       EROFS_NULL_ADDR);
+	if (!sctx->membuf)
+		return -ENOMEM;
+	return z_erofs_compress_segment(sctx,
+			sctx->seg_idx * cfg.c_mkfs_segment_size,
+			EROFS_NULL_ADDR);
+}
+
+/*
+ * The work's waiter may free what the work used, the fragment slots
+ * included, as soon as it is woken: report a work done only once the
+ * worker no longer touches them.
+ */
+static void z_erofs_mt_work_done(struct erofs_compress_work *cwork, int ret)
+{
+	struct z_erofs_compress_ictx *ictx = cwork->ctx.ictx;
 
-out:
 	DBG_BUGON(ret > 0);
 	pthread_mutex_lock(&ictx->mutex);
 	cwork->errcode = ret;
@@ -1706,30 +1713,41 @@ out:
 	pthread_mutex_unlock(&ictx->mutex);
 }
 
+void z_erofs_mt_workfn(struct erofs_work *work, void *tlsp)
+{
+	struct erofs_compress_work *cwork = (struct erofs_compress_work *)work;
+
+	z_erofs_mt_work_done(cwork, __z_erofs_mt_workfn(cwork, tlsp));
+}
+
 void z_erofs_mt_f_workfn(struct erofs_work *work, void *tlsp)
 {
 	struct erofs_compress_work *cwork = (struct erofs_compress_work *)work;
 	struct erofs_sb_info *sbi = cwork->ctx.ictx->inode->sbi;
 	u32 tofh = cwork->ctx.ictx->tofh;
 	struct z_erofs_compress_fslot *fs = &sbi->zmgr->fslot[tofh & 1023];
+	struct erofs_compress_work *next;
+	int ret;
 
-	while (1) {
-		z_erofs_mt_workfn(work, tlsp);
+	do {
+		ret = __z_erofs_mt_workfn(cwork, tlsp);
 		pthread_mutex_lock(&fs->lock);
-
 		if (list_empty(&fs->pending)) {
+			next = NULL;
 			fs->inprogress = false;
-			pthread_mutex_unlock(&fs->lock);
-			break;
+		} else {
+			next = list_first_entry(&fs->pending,
+						struct erofs_compress_work,
+						ctx.sibling);
+			list_del(&next->ctx.sibling);
 		}
-		cwork = list_first_entry(&fs->pending,
-					 struct erofs_compress_work,
-					 ctx.sibling);
-		list_del(&cwork->ctx.sibling);
 		pthread_mutex_unlock(&fs->lock);
-		init_list_head(&cwork->ctx.extents);
-		work = &cwork->work;
-	}
+		/* done with the slot: report the work only now */
+		z_erofs_mt_work_done(cwork, ret);
+		if (next)
+			init_list_head(&next->ctx.extents);
+		cwork = next;
+	} while (cwork);
 }
 
 int z_erofs_merge_segment(struct z_erofs_compress_ictx *ictx,
-- 
2.43.0


