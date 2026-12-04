Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF47606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJmp+HKH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9V05TCz2yRn;
	Fri, 04 Dec 2026 19:32:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373149;
	cv=none; b=Q4iYklHwzkm168B2ThbiDdP9pA1c301Po1vD4QiDdD79NhUkIvAtDfH/p4j+GIxay+VyI2wcOMW1Z7yxIvYDAyQr6F25A5FCU/yBG+i7yOhhEfNZC5aWpBP2V/8lfabQVYRbwJnbA45tlR1UHM+jnXCp/kY71SUcC83myu1+HRtYJUuC06EnO3xtPTCcIjxlRvFZaaPAn2PCs5fD3sN+lb25cscZneC8ni4ohj5Dpbb9gVVhdXm+bbgJ+fA3O2kh5p8P6gcLVuMZ2t2/C4K34wUppdwe50ZWNblMk1EXJd0AflbCQlJSsqcGv+JnsX+pLvvE/nvNA0AYczEf0ve29Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373149; c=relaxed/relaxed;
	bh=MEc0onbWF7XtzNaigfVBbgIjmownSgTCfo4/sVco3lA=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=faZpaVo3fPpDYM07NTUWyILxqxqtNB5NmjSBb3T0BqE6INqspwJV9j2yGB6FmiB1VHFNSk/jeqNYjmNWVr6QEnaeQOLkK6KjNLEt9Awq4eFoDZ7DSz87geZQvVpMmPwtqC29rtkS1ayG98A2xyEtVNegtlvTGW5kJHyTK8wQSDZmqSMtqE4cVlgvnNJtOe8xIvhC9lf7ggHS7d9QFwPXlBKh+FMyvTXf3oIMPaWxKvTQdUBNmyaSQ90vT3Z6eaJtvghfdPVtVQG8WI7V6ZlBNwOb3hsWE5fXDJ3SmJmU/xuQgJ9a4pTCckaXLpZVNPTYpB7KeVnkapskJAn7YjuFqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJmp+HKH; dkim-atps=neutral; spf=pass (client-ip=209.85.221.45; helo=mail-wr1-f45.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJmp+HKH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.45; helo=mail-wr1-f45.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9S43KLz2yPR
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:28 +1100 (AEDT)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so398954f8f.2
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373144; x=1796977944; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MEc0onbWF7XtzNaigfVBbgIjmownSgTCfo4/sVco3lA=;
        b=vJmp+HKHcfPNbhH11zRpateNB4yGYxiRGdkSUtTogJaAznAdPDE7r1FCT4jkql/0Nz
         dmSMkbcBP3KrQeyXFvQx0K/nB0tor7ALvpAw16FVz8eze4M9RNB1xx9T4ngRc11sCLbb
         YTtWT2oyfS8M2uQBnh3gSTAsE60wBS7PhWCHjQfcDV9g/eM0K8p/07zTuFiK5ujNFvHA
         2x+VQWUsDCdpONm5w1NOq89IpoyS1ACoJRkGisUgMhgjXuSz4tBpRD0ur8aRCYceftyJ
         EA0WCFeUcRn5/0xggrrNRItrpuB3mGBnX9ReIHEKykVVKMaSKlHudFRsJpq2/Vcj1zoA
         wl+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373145; x=1796977945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MEc0onbWF7XtzNaigfVBbgIjmownSgTCfo4/sVco3lA=;
        b=Oj2p4hrAAjvyUEuMfzZEO6E/5JG8Aze9LkRn4hZQODnmOnoC/HtWBDPkIX89v8V69v
         HhB4QCVH4uUhoh6+VZRA7neRhwIu91PO9DoYEnvC65gZEueQdJ6IAsV/oR3qGiyiJ4kP
         9CuludGJSoK1lptv2MjHYfgn/ikSjHLJg4U9o/Z25D549ldOy21GIda5wRKIAO0sk8uG
         XMnwq3ySz9Xz+tCxXUv4xe2OtLa8L8F5k7eVUoLbw6zTeXOrXwKbZJW3gixo89U8PHMO
         +Yl5wZ4ahLg+PmrW/VdU63FI+SmZEgBpEJs1B4bql70ruwPL16j11HkNJGbX8H5L/+qf
         Bmlw==
X-Forwarded-Encrypted: i=1; AL+hErH3KTUTFa7FRX7G1d+3sGsSR2BtLlut3o81qKVCbyFRIBw2wC9gtiMTNqetSeF/qBtcEw1b0zN0CLXd3Q==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9KIqAotunNbFOvTm+bXZpS+aWSdfVqOM/Nmul4Kghmta5HGt6v
	Gz1kqagfZOeD6Up+8VnUuI7m49PiEm9AWa8X44VMKXi31HbW0sYqeL3tyyrkaQ==
X-Gm-Gg: AZFdTZc5szrAPE/oAWB2ESnpVBOQgHpo3FOY1akWiGEJgo/dNU9kxvXi1uZlKsObdxv
	5HND9cKL+85zeYpe8d03muESvxpSEqqG2XwrQVUqwhZFG5sMyZNihKnEfUhGMvKIHLjRz0qxC0O
	K5Q05i0n4ZdV/Q5XC4cIVMcn1/nwu0nEn+UEjWriIB01XKfkBcu8kzu1kQpreUtJ4joGsh09t+F
	y58Y3PusG6O0ROwjyq6sxgMaytbrPD0G4iPXxadsX9yIpbnFaU9JmQfrmHgZqfUg3StXMizRoSc
	gZZ4Ro9SdeZpPi53Nu5lwalMkyQvtlR3BYWpCZf9VCF2YP70xGnifRBFxexIWIq7nzCAIp6vGuM
	qaSXjbyaJgfBflq2LB9ZKZVtM79CrjKbUpXuX3TD3fF6cVYxdEKa91NV47hqW4e3h/GjGPApvDO
	pIcuZA7J40RlNGCAKVXlPDy5mMEG+xKNh0OO/g2SfP5GOPHbLSo6CUk0XaGvUxlTciyXdwhK7Wd
	xOPbpwwOGlWNKlIyXBq6gp/bRZJXK2Za8F2PjVqO5kjphe/vb8rDlNidbjYfhb55jaG40oe31Xa
	wrkncWOWa9y6wJ8Oi6U8KAT9z5XIiVfPHHnYo9HzsoY8DXztjKfbq1stXRa86ojoibNDBw==
X-Received: by 2002:a05:6000:298e:20b0:4b4:55f3:a7d2 with SMTP id ffacd0b85a97d-4d1eb030bbemr1539329f8f.54.1796373144523;
        Fri, 04 Dec 2026 00:32:24 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:23 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 06/16] erofs-utils: lib: propagate inode buffer and tail write errors
Date: Fri,  4 Dec 2026 08:32:08 +0000
Message-ID: <20261204083218.1068082-7-mike.malyshev@gmail.com>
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

The results of erofs_prepare_inode_buffer() and erofs_write_tail_end()
were ignored in several places, and so was the write of the full
blocks of a symlink target in erofs_write_file_from_buffer(): a failed
allocation, or a failed write of a tail block or of a symlink target
(-ENOSPC, -EIO, -ENOMEM), went unnoticed, and mkfs could carry on and
exit 0 with a broken image.  A symlink target of 512 bytes or more
fills a block with -b 512, or with --tar=i, which uses 512-byte
blocks; when that block cannot be written, mkfs exits 0 and
fsck.erofs --extract fails with "failed to create symlink".

Return the error from:

 - erofs_write_file_from_buffer();
 - erofs_mkfs_handle_nondirectory(), the job of a non-directory inode,
   so that it reaches erofs_mkfs_build_tree() as a data write error
   does;
 - the EROFS_MKFS_JOB_DIR_BH job of erofs_mkfs_jobfn(), which writes a
   directory's tail block; it now drops its inode reference on errors
   as well;
 - erofs_mkfs_build_special_from_fd(), which builds the packed and
   metabox inodes, through its error exit.

erofs_metabox_iflush() and erofs_flush_packed_inode() check for
ERR_PTR(); erofs_flush_packed_inode() used to dereference it.
erofs_metabox_iflush() also treated a failed lseek() on the metabox
file as an empty metabox; return the error instead.

When the inline tail cannot be attached, erofs_prepare_inode_buffer()
returned with the inode's buffer head still queued and its op not set,
which the teardown after the error then called: drop that buffer head
first.

Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/fragments.c |  2 ++
 lib/inode.c     | 36 ++++++++++++++++++++++--------------
 lib/metabox.c   |  8 ++++++--
 3 files changed, 30 insertions(+), 16 deletions(-)

diff --git a/lib/fragments.c b/lib/fragments.c
index 9f83afe..d1238fd 100644
--- a/lib/fragments.c
+++ b/lib/fragments.c
@@ -397,6 +397,8 @@ int erofs_flush_packed_inode(struct erofs_importer *im)
 	erofs_update_progressinfo("Processing packed data ...");
 	inode = erofs_mkfs_build_special_from_fd(im, epi->fd,
 						 EROFS_PACKED_INODE);
+	if (IS_ERR(inode))
+		return PTR_ERR(inode);
 	sbi->packed_nid = erofs_lookupnid(inode);
 	erofs_iput(inode);
 	return 0;
diff --git a/lib/inode.c b/lib/inode.c
index 8f96dba..916ca77 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -601,8 +601,11 @@ int erofs_write_file_from_buffer(struct erofs_inode *inode, char *buf)
 	if (ret)
 		return ret;
 
-	if (nblocks)
-		erofs_blk_write(sbi, buf, inode->u.i_blkaddr, nblocks);
+	if (nblocks) {
+		ret = erofs_blk_write(sbi, buf, inode->u.i_blkaddr, nblocks);
+		if (ret)
+			return ret;
+	}
 	inode->idata_size = inode->i_size % erofs_blksiz(sbi);
 	if (inode->idata_size) {
 		inode->idata = malloc(inode->idata_size);
@@ -1078,8 +1081,10 @@ noinline:
 
 		/* allocate inline buffer */
 		ibh = erofs_battach(bh, META, inode->idata_size);
-		if (IS_ERR(ibh))
+		if (IS_ERR(ibh)) {
+			erofs_bdrop(bh, true);	/* its op is not set yet */
 			return PTR_ERR(ibh);
+		}
 
 		ibh->op = &erofs_skip_write_bhops;
 		inode->bh_inline = ibh;
@@ -1622,9 +1627,10 @@ static int erofs_mkfs_handle_nondirectory(const struct erofs_mkfs_btctx *btctx,
 	}
 	if (ret)
 		return ret;
-	erofs_prepare_inode_buffer(btctx->im, inode);
-	erofs_write_tail_end(btctx->im, inode);
-	return 0;
+	ret = erofs_prepare_inode_buffer(btctx->im, inode);
+	if (ret)
+		return ret;
+	return erofs_write_tail_end(btctx->im, inode);
 }
 
 static int erofs_mkfs_create_directory(const struct erofs_mkfs_btctx *ctx,
@@ -1697,12 +1703,12 @@ static int erofs_mkfs_jobfn(const struct erofs_mkfs_btctx *ctx,
 
 	if (item->type == EROFS_MKFS_JOB_DIR_BH) {
 		ret = erofs_write_dir_file(ctx->im, inode);
-		if (ret)
-			return ret;
-		erofs_write_tail_end(ctx->im, inode);
-		inode->bh->op = &erofs_write_inode_bhops;
+		if (!ret)
+			ret = erofs_write_tail_end(ctx->im, inode);
+		if (!ret)
+			inode->bh->op = &erofs_write_inode_bhops;
 		erofs_iput(inode);
-		return 0;
+		return ret;
 	}
 	return -EINVAL;
 }
@@ -2502,9 +2508,11 @@ struct erofs_inode *erofs_mkfs_build_special_from_fd(struct erofs_importer *im,
 	if (ret)
 		goto err_iput;
 out:
-	erofs_prepare_inode_buffer(im, inode);
-	erofs_write_tail_end(im, inode);
-	return inode;
+	ret = erofs_prepare_inode_buffer(im, inode);
+	if (!ret)
+		ret = erofs_write_tail_end(im, inode);
+	if (!ret)
+		return inode;
 err_iput:
 	/* buffer heads using the inode hold their own references */
 	erofs_iput(inode);
diff --git a/lib/metabox.c b/lib/metabox.c
index 587f6dd..9cbfd2e 100644
--- a/lib/metabox.c
+++ b/lib/metabox.c
@@ -99,6 +99,7 @@ int erofs_metabox_iflush(struct erofs_importer *im)
 	struct erofs_sb_info *sbi = im->sbi;
 	struct erofs_metamgr *mxgr = sbi->mxgr;
 	struct erofs_inode *inode;
+	off_t size;
 	int err;
 
 	if (!mxgr || !erofs_sb_has_metabox(sbi))
@@ -108,10 +109,13 @@ int erofs_metabox_iflush(struct erofs_importer *im)
 	if (err)
 		return err;
 
-	if (erofs_io_lseek(&mxgr->vf, 0, SEEK_END) <= 0)
-		return 0;
+	size = erofs_io_lseek(&mxgr->vf, 0, SEEK_END);
+	if (size <= 0)
+		return size;	/* an error, or an empty metabox */
 	inode = erofs_mkfs_build_special_from_fd(im, mxgr->vf.fd,
 						 EROFS_METABOX_INODE);
+	if (IS_ERR(inode))
+		return PTR_ERR(inode);
 	sbi->metabox_nid = erofs_lookupnid(inode);
 	erofs_iput(inode);
 	return 0;
-- 
2.43.0


