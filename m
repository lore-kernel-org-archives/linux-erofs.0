Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2370606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBF9yL+A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9Q2wMlz2yMl;
	Fri, 04 Dec 2026 19:32:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373146;
	cv=none; b=Tub1K3vRI30Y/vi2sxdQLfoFndpFTepCeL4xcTyJMqrPw2X9l99Bhy0dQjg3y7vAVikiVK3PPRq+SEVv6iAb34xCdr0+AQpdQ5phgsCy3CGzkxY2LHr0f3tvfD8H/7m96cBBvhHl6Vac0Dv0ozpibUDqvMP81RqGEsFQwDVaDUOpTj8rgTtOA/Zsf0gmm94iHbRIrGhHbov0aUAgzKgetVN7vbNGg8u3gxaE9r5kiBQXu1oS2NrkpOJQOhoKxDuuM8i+ung+iWqNH3MCiQTwleUlRo1Xg+5C9axe5mQjAEKxaMnFuOtYm2RDgMA22gss1Dn6TC6VjrWVR/gd4oP8ew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373146; c=relaxed/relaxed;
	bh=urE8OqysVfVWslqRC6sTHQZT6aL01UN+n/4x5wy4WXM=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CAF0TnWH3zoUaXQk7DSojt8qMtaudHZc7I5XdSEV4ZIQAXFdJ77w/h35JpI/KnZCZMq5XB5eqlyhbxuq/VJPkie8YBPZF8FLZ9RYf2lEf5TRNocR6y1ygdPvN/oU7erIW8iQfxt6D65LlnmKVR+dnfmUPOvkoIOoPNo8WufyKRDVZP3mMC+uKtDJC7/DvtlPlMniu0RrL53Y8610bY4G+6HIBNHExHKi/coSCPy0s8tLtykIOE+Z0DoJPT1QIzQUo608jnr3LBsJfFoyUCBBJHqIHv5AhHI0iPDUEsi2k0/RsWGsVxcXjcEAbrQV5HkbYlL7PuDx2AAqM1jeD/MGug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBF9yL+A; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBF9yL+A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9P2Kx2z2yPq
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:25 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so383292f8f.3
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373142; x=1796977942; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=urE8OqysVfVWslqRC6sTHQZT6aL01UN+n/4x5wy4WXM=;
        b=TBF9yL+AJLc2y8DKh3G0r3VaGRfwTaX0IhIcXd9w1Q8wC86Z2vzlwFi3si/Hyi14lp
         lFp8tY8DjfiA87KJs9X9zyl77b5sTEutLxKchWB3eC4kihdP6Aera80Sdg9M5zkgFSQF
         SZEVNVIRKMcXRho4j1KVMNM1MevZSal03Wl/9b0+Th2Jhv7vHZNdsyaigviwrC+lR5Wh
         fxquiTIATXFUgdVG/88DxKgCez9TvggbX7Hbv3v5XOjrprm2pKeG6DRJOIfc12rzEtsN
         bwmaNo3EmqIi4bdOi3tsSFDVJmDth5ZVho3uFQIRPwhyYx2YIpRRIRQKBQxn6BI61WZG
         BxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373142; x=1796977942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=urE8OqysVfVWslqRC6sTHQZT6aL01UN+n/4x5wy4WXM=;
        b=KMnB6Z2zeK+FA/Ln1W8fbByCkWMpYPYV0fPWpX1CdY6yXzWjGmWKNmG3+aIdCPENhD
         wWn4y0n7e4WwvyAJJ0qmkwH66Qu99UsxcP5lwSDCU6Uj6I/jp1SgcJD48vloWrTxfxKU
         sR4d0dWQ91uZ1noXhrsQyD6/Vdt/CsDVUXlQLh3zm7Tx58Gj6IRlxI0l7C3k9WE348tq
         lggP7gJzSmSRUHbFpTj1z2Tq5qD+gEuxNOzi2B47yMZRCCB7hRxYtak8mNUz7vdkvcY5
         A6N1FvYSoI039VSoZIxTkgAcyrsKbJFSpdld6/erSXpf5o72WP7tynD6gQSB1iMO4b2m
         LyzQ==
X-Forwarded-Encrypted: i=1; AL+hErFkApjHDbedFWKZqgFGSGkScuAJelAUBZX7qxjlNqGJHI06NVaP2POJyKdyTHerdinExJtr5sTN4j3GHg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/yKvJyCSw+toyLhU+igngCaPbCAiu97YumnkBoFNRX2u6cBX5V
	r9EckLOadoH5BRqywJtSgWlp2/Fp7OGyyykkJbdHRTgwUFFtCN793vZYkqe8oA==
X-Gm-Gg: AZFdTZcTRNUJ9CtipqC289BICaUGNYl5BUyURmcDzxmgj1WFsRa+jAlyIRTWLXtmP9D
	dkW135S7S0fB9Vx/iCg6Q6F/B/+yuaX64UBvFYbmzvYd2QJVtwtfnCasHLKyE5YqH1jc7xZV1DK
	jr2VfIH/ZHlIX5unqs0u6mrYVLkbvBmmUhRNxTLs+/qXzCw2R3b6YzXhLuX6EKAEKdQqHuGturn
	dXs9WgWR3wute4eHoNmXlLMD/1YaB2umaiOjfWXn1J5gNpH+N3ahUNSYkAvBdPR/QCVFOAF6uYx
	IviryTiPcJUmiORTaGdTtttjvEl1wJKGorq0ccq5lV+yZuCgWyhPikJC8nO2BXqCgusQXpdJPcg
	XK5QQgPJBb+kZSV72COIz/2R/wLqtLdt+6u7PP07O+5cmh8UBQ/dRf8hVF1FjQ2ZbbQkN3ZPhTR
	xIGrowh2OME+e1rwXagXsdqIHi5FeQHp7vU13SXxiXe1vqcKHmpDpLTQM2bH3dj9yUoyTRp3fFy
	j0k9Up9cSR51EBsCXAWXpEZ3REH3mRRojBxKxN48INlgSE7eu33lmtyqwBk77nJl3TvCYLwGB8S
	u8wImjq6ISWTPh9Rrg/ieS/WIaFnjnVHAKaFabSevkqOHf5xb6cDN/dOkWKWKthqDOcCvg==
X-Received: by 2002:adf:e014:0:10b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4d1eb12549bmr1650516f8f.35.1796373142094;
        Fri, 04 Dec 2026 00:32:22 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:21 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 03/16] erofs-utils: lib: free the extents of a file that fails to commit
Date: Fri,  4 Dec 2026 08:32:05 +0000
Message-ID: <20261204083218.1068082-4-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs_commit_compressed_file() leaves the file's extents in the
compression context on its early error exits, before they are turned
into metadata: since the function was split out, when the index
buffer cannot be allocated (now a failure of z_erofs_prepare_layout()),
and since commit 84bae6acdbee ("erofs-utils: lib: keep full data until
the fragment is committed"), when the fragment commit fails, as it does
with -Efragments when the temporary packed file cannot be written (a
full tmpdir).  Its callers then free or reuse the context, and the
extents leak.

z_erofs_prepare_layout() moves the extents onto the metadata it
allocates, but left the caller's list head pointing into them, and on
a failed conversion to the compact index format it returned without
freeing that metadata, extents and all.
z_erofs_rebuild_load_metadata(), which frees its list when
z_erofs_prepare_layout() fails, then walked into that metadata.

Empty the caller's list once the extents have moved, give them back
when the conversion fails, and free whatever the context still holds
on the error exits, with one helper, z_erofs_free_extents(), which
z_erofs_free_metadata() and z_erofs_rebuild_load_metadata() now use
too.

Fixes: ca5e84ed408a ("erofs-utils: lib: split out erofs_commit_compressed_file()")
Fixes: 84bae6acdbee ("erofs-utils: lib: keep full data until the fragment is committed")
Fixes: 6c2d57540118 ("erofs-utils: mkfs: defer compressed metadata generation")
Fixes: 1c230a485f25 ("erofs-utils: mkfs: support rebuild mode for compressed inodes")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index fac15b5..e651009 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1096,6 +1096,7 @@ static int z_erofs_prepare_layout(struct erofs_inode *inode,
 		return -ENOMEM;
 	init_list_head(&ctx->extents);
 	list_splice_tail(extents, &ctx->extents);
+	init_list_head(extents);
 
 	/* if the entire file is a fragment, a simplified form is used. */
 	if (inode->i_size <= inode->fragment_size) {
@@ -1185,8 +1186,12 @@ static int z_erofs_prepare_layout(struct erofs_inode *inode,
 	if (inode->datalayout == EROFS_INODE_COMPRESSED_COMPACT) {
 		ret = z_erofs_convert_to_compact_format(inode, 0, metasz,
 							NULL);
-		if (ret < 0)
+		if (ret < 0) {
+			/* the extents stay the caller's */
+			list_splice_tail(&ctx->extents, extents);
+			free(ctx);
 			return ret;
+		}
 		metasz = ret;
 	}
 
@@ -1427,18 +1432,24 @@ int z_erofs_compress_segment(struct z_erofs_compress_sctx *ctx,
 	return 0;
 }
 
+static void z_erofs_free_extents(struct list_head *extents)
+{
+	struct z_erofs_extent_item *ei, *n;
+
+	list_for_each_entry_safe(ei, n, extents, list) {
+		list_del(&ei->list);
+		free(ei);
+	}
+}
+
 void z_erofs_free_metadata(struct erofs_inode *inode)
 {
 	struct z_erofs_metadata_ctx *mctx = inode->compressmeta;
-	struct z_erofs_extent_item *ei, *n;
 
 	if (!mctx)
 		return;
 
-	list_for_each_entry_safe(ei, n, &mctx->extents, list) {
-		list_del(&ei->list);
-		free(ei);
-	}
+	z_erofs_free_extents(&mctx->extents);
 	free(mctx);
 	inode->compressmeta = NULL;
 }
@@ -1509,6 +1520,7 @@ err_free_meta:
 	z_erofs_free_metadata(inode);
 	inode->extent_isize = 0;
 err_free_idata:
+	z_erofs_free_extents(&ictx->extents);
 	erofs_bdrop(bh, true);	/* revoke buffer */
 	if (inode->idata) {
 		free(inode->idata);
@@ -2506,7 +2518,7 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		.buf = __EROFS_BUF_INITIALIZER,
 		.m_la = 0,
 	};
-	struct z_erofs_extent_item *ei, *n;
+	struct z_erofs_extent_item *ei;
 	erofs_off_t pend = EROFS_NULL_ADDR;
 	bool consecutive = true;
 	LIST_HEAD(extents);
@@ -2620,9 +2632,6 @@ err_free_ei:
 err_out:
 	free(inode->idata);
 	inode->idata = NULL;
-	list_for_each_entry_safe(ei, n, &extents, list) {
-		list_del(&ei->list);
-		free(ei);
-	}
+	z_erofs_free_extents(&extents);
 	return err;
 }
-- 
2.43.0


