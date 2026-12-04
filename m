Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC90606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcR2wult
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9X5KBdz2yMK;
	Fri, 04 Dec 2026 19:32:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373152;
	cv=none; b=hA03/mwWIhYt/V1lgCmoxFPbRh5/mguTpXMymv8proqKkfdZr8PZrUUItUckX5mdqH97m8PGjsJqHcJyKhgAr2QRNu+m+VkcvtLxDTIQ8D7JOLn7g/hH1gRcK8vYdHWS5ZWpnFLIyrFen9xvgPDZYeX6wboi+NJ8MjVbtPhvdxwVPyKUGbgohOYrCAG1/NTZbVtGDzKGkHrRZ4T1X+jBjt2zG8NlbAUU+mtSoxkg9040VgxYTHeX5zMU9MGTZ9pTX0nnWlgf9i7oi2IQLxFn1Km0WfA662GwKGHVQKgJTdCDHGtvPXIbiAT0FxjrHAPU7i/Jnv056Tls+pVauSLLVw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373152; c=relaxed/relaxed;
	bh=dRSmI91A5zoA+SoU8WQeNBBQqRw4FI3xJrLYKzURh1k=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=A66m3pq5akjOeRpeEH15nttIRWSf2WWpW9pl9kToTEsXSx32bJ1eyUrP52tU0ixW6bJsNSbGlm4hwP5rPwpiL0WEbhG4lihy6fbiECLlCxefmr7puEl2xFRKNeduze9XK/nd+SwSO1mfcMX9mOuHLvR1xKYkRpwhWwk7RH8e9pmzQA5yxyV7z4lCtNNUuqaeSmDCHk0lOoqtmrU1TWrCahhruLznMpx4OwFnvdBTfrg7urlzQJZNBGPQ3Ilbo+t0cPDad6RqpFe2g6avO4creNF246RtEIQv7f+uOB2rOpJXDqV8Ru03tc6iIY20otkcRZr75o04/OEOPuNvnrDMeg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcR2wult; dkim-atps=neutral; spf=pass (client-ip=209.85.221.52; helo=mail-wr1-f52.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcR2wult;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.52; helo=mail-wr1-f52.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9W6Chmz2yS0
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:31 +1100 (AEDT)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so251773f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373148; x=1796977948; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dRSmI91A5zoA+SoU8WQeNBBQqRw4FI3xJrLYKzURh1k=;
        b=TcR2wultbocaZsxc+du34ClAy4FvUdYp9ZZELC6mTOj9vl0ALy62GGhRgjqCbVRg2O
         4xOEWPXb84FNSQZbit//J/0K7ThtLDPrg9GISPslehxw+lRjhDITFfu3k7NRcHD4OsC7
         FqaXcTRfNZdO8bnZqC0/PoYm+eC7N+1n+UBGcXga5nGKioHD/ciH/GZKApRDxsI/V8d/
         h+ZUQefo2AD+fVuvLbdue4ZRZMsf/n5I1lMy0tCuTkwVHwoTW8nNK706XMiEeiyC8WHo
         CtwpgiO3zoDnygEev8EuQI1TdHB1mVN2ctfB2g1I7wk7m3Mk9JrtqAj5MTZrNPtDwi+5
         Zkqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373148; x=1796977948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dRSmI91A5zoA+SoU8WQeNBBQqRw4FI3xJrLYKzURh1k=;
        b=e8bdP0ie83v2FwgsF0TLp6VdISnM7Fy7ydgD3zPyg+YfutHISGgCHCOeI+1ZS/TMcP
         VGCqYGQxDe/LOFWDDRxs7w7ovVYDN3ziRzIvATEV0tlPENnSSHdr08OaySZ23+xnyUv+
         Wh9tQO26DAkyiwDeg1MzPC68m08PZgA3u5+xwdGSGaEe1Sy8MsrSjlg1KydNgcQRmWP6
         s3V3cFhqFhYp4H+hPQwNApc83Y9IARzr9LQ4nxde+Lu3IzVLzezdgO7hs6oBb0zxK+dc
         lwGf/41zMjMwRFXdzG4tFhWnpYkBfj/kXtlFe+JWxA0oqhxusMJmEF9A7g6F08Y0IUm6
         yydQ==
X-Forwarded-Encrypted: i=1; AL+hErHO4u61I1gV8ldZLbKsRd8Z87dATjfFvrK8J8VC+xg6IGKCHK8ZZVjVRr120ZDhR+fseqX9heNjQMY0kQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+W5oGufvts4ow15/H7xKqUIE04lCfdy9hKTklLQAuv4xtx3+uL
	S0N+Rb8gun9mP+LuJDuZvsqQn7V9QfuFLQsu+7Lx77ImnlFWYCZoxj9pnlYqOw==
X-Gm-Gg: AZFdTZez20NgSBd6RgVprNcxkwbcSMN5TKjL4x5Y/bDZCdPzxtUPhoTcbUhqHZyBK6r
	hWEiGzwrdDlj8vUmLkaEqBSL2WzPhZZlCsLlw5tudswGXzBEEhGEqh/H4qxVPclptCFq82EgQ0E
	iao3sxoEbjJLPqKfK5SkQjwNHMlMa6Fr18753v1thj6Bd78P7NYG7ssjKTQmNWJ0zRXKvRs459o
	c7WUsPGyZt1ehJRwJggCxiAvBEmZV45i2F7kRVYcrXf2LkOpyAzKxRcX3m3cDNL7j64Rx1IlYG5
	bvY/KmlN9NJ5CCtZdf9PQbwKwQTi9kN4XDZ3n+6CiGVTi0+TkDlH6pehe0umLeil7i9UsNBpE2R
	61Dvej6g16Z+WrRLGKFQPN1J0r79qHJm2wE8Q5uMGeXOWlyJFCBOi1dTrKEspmxkfLTx/PKQh64
	6R8FMuW8KaBhRREGyCiRIYRGxnprf/CcA9kAubHXtUYYZTAv4aA9mDSJwXDFo4htUYL7gXoXsHR
	X//V35byxf5sKQSSUMuwNUNcU81jDlgXzSlLOjktKpknNjslhww7/7sLeYitOZIwfsQCOsDjyDa
	AR0PR1uNhPOlcZL4mjKa04+HdFLBTtSQqgCJC+mCTbEx3X3W24uuDAXEkUU8qiEe12fSGQ==
X-Received: by 2002:a05:6000:4617:b0:48d:f4ea:49c9 with SMTP id ffacd0b85a97d-4d1ed1b531emr2265489f8f.54.1796373147850;
        Fri, 04 Dec 2026 00:32:27 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:27 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 10/16] erofs-utils: lib: fix lost errors of multi-segment compressed writes
Date: Fri,  4 Dec 2026 08:32:12 +0000
Message-ID: <20261204083218.1068082-11-mike.malyshev@gmail.com>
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

erofs_mt_write_compressed_file() reaps the segments of a file in order
and stored each segment's result in ret, overwriting the one before.
When a segment failed, or its data write in z_erofs_merge_segment()
failed, and a later segment of the same file succeeded, the error was
lost: mkfs committed the file without the failed part and exited 0.
With a 40 MiB file (three 16 MiB segments) and a write error in its
first or second segment, the image passes fsck.erofs, but the file is
cut short and fsck.erofs --extract fails.

Keep the first error.  After it, only wait for the remaining segments
and free what they produced, without writing them.  Then free the
extents of the segments merged before the error, which the error path
leaked, and revoke the data buffer.  This also stops freeing the
context while its segments are still being compressed when the data
buffer cannot be allocated: the segments are reaped on that path too.

Fixes: 5115db2f7545 ("erofs-utils: mkfs: add per-segment reaper for multi-threaded compression")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index 8bcb1ec..97fb1cc 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1893,43 +1893,40 @@ static void z_erofs_mt_drop_segment(struct z_erofs_compress_sctx *sctx)
 int erofs_mt_write_compressed_file(struct z_erofs_compress_ictx *ictx)
 {
 	struct erofs_sb_info *sbi = ictx->inode->sbi;
-	struct erofs_buffer_head *bh = NULL;
+	struct erofs_buffer_head *bh;
 	struct erofs_compress_work *head = ictx->mtworks, *cur;
-	erofs_off_t pstart, ptotal = 0;
+	erofs_off_t pstart = 0, ptotal = 0;
 	struct erofs_bufmgr *bmgr = ictx->device_id ?
 		sbi->devs[ictx->device_id - 1].bmgr : sbi->bmgr;
-	int ret;
+	int ret = 0, err;
 
 	bh = erofs_balloc(bmgr, DATA, 0, 0);
-	if (IS_ERR(bh)) {
+	if (IS_ERR(bh))
 		ret = PTR_ERR(bh);
-		goto out;
-	}
+	else
+		pstart = erofs_pos(sbi, erofs_mapbh(NULL, bh->block));
 
 	DBG_BUGON(!head);
-	pstart = erofs_pos(sbi, erofs_mapbh(NULL, bh->block));
-
-	ret = 0;
 	do {
 		cur = head;
 		head = cur->next;
 
 		pthread_mutex_lock(&ictx->mutex);
-		while ((ret = cur->errcode) > 0)
+		while ((err = cur->errcode) > 0)
 			pthread_cond_wait(&cur->cond, &ictx->mutex);
 		pthread_mutex_unlock(&ictx->mutex);
 
-		if (!ret) {
-			int ret2;
-
+		/* after the first error, only reap the remaining segments */
+		if (!ret && !err) {
 			cur->ctx.pstart = pstart;
-			ret2 = z_erofs_merge_segment(ictx, &cur->ctx);
-			if (ret2)
-				ret = ret2;
-
+			err = z_erofs_merge_segment(ictx, &cur->ctx);
 			ptotal += cur->ctx.pstart - pstart;
 			pstart = cur->ctx.pstart;
+		} else {
+			z_erofs_mt_drop_segment(&cur->ctx);
 		}
+		if (!ret)
+			ret = err;
 
 		pthread_mutex_lock(&z_erofs_mt_ctrl.mutex);
 		cur->next = z_erofs_mt_ctrl.idle;
@@ -1938,8 +1935,11 @@ int erofs_mt_write_compressed_file(struct z_erofs_compress_ictx *ictx)
 	} while (head);
 
 	if (ret) {
+		/* the extents of the segments merged before the error */
+		z_erofs_free_extents(&ictx->extents);
 		/* as erofs_write_compressed_file() does on errors */
-		erofs_bdrop(bh, true);	/* revoke buffer */
+		if (!IS_ERR(bh))
+			erofs_bdrop(bh, true);	/* revoke buffer */
 		free(ictx->inode->idata);
 		ictx->inode->idata = NULL;
 		goto out;
-- 
2.43.0


