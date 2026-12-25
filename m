Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7902E606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 25 Dec 2026 09:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1fLYRR8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwh1K5XMLz30DY;
	Fri, 25 Dec 2026 20:55:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798192517;
	cv=none; b=A8dpArYrFjc2M/iwdomessEDlN9lS1TZmYSVS0urHGlJfyStHMVv9UeGBCqoKiqsgMFbQGzZXuwXWaxg2C6LswzxzufXhVXMTPjN87PS4JU9nKN4C1s5qCMLa/KLfYpCvkyKzUlXespixt2mcL3MVRKQ3dT6jz89tZ5eGjKgiTsi7jAUQS3qJzwzEQwmlVCeGDcCU8aBgWmOEMeIIlyfhsCgvZL4BGQ9YsKSH0tRXwk+dq2ILpaVZNB9gOKv9ESEpzkues9qGJDguEC8vkJFwzfX+LTQYBAzmKdbFs9rubmoC9jQiiFukZkILHxR8nUjYyRPFqTO87RJ/TUPl66Hrw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798192517; c=relaxed/relaxed;
	bh=oTPaZyfQRE5Pifl7sCOF19ZIfVmm+L74tfT7wF2Jcos=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=lULm4Arv5I3++8vdTc4Rgywm4ebsqq0SfDWt7ZAfwGHIhtfpFyz3kRcMWLrsUQGCURLzcLbZTFbIvNilmLDjpmpuhjAIa2zmhA72LinO/ph/rfIFyP0SFji19/oDfmTRg+m07o4QEWcs1Td+XC9/QR2jO4qM7h2CMrXmme18bnI1FtsQUaeEnyFz0HXZCqssvWoPyC7xupNLCWyV+D5PmxLF0Wwl3tlH60UkWRz4CHAZcV1EYZgpvfFPdizRtYW0wNSqTzFLr4ofkPpuePSaVHjL872x0mvjdlF33zRaXfsoc3mFrPHfG49ozzDRtvG7b/IysktYkoXWofoMKRYPfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1fLYRR8; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=vineet789thakran@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1fLYRR8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=vineet789thakran@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com [IPv6:2607:f8b0:4864:20::132b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwh1J0Wwpz2yfN
	for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 20:55:15 +1100 (AEDT)
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38abd922fc3so5312666eec.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 01:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798192513; x=1798797313; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oTPaZyfQRE5Pifl7sCOF19ZIfVmm+L74tfT7wF2Jcos=;
        b=H1fLYRR8HZ0oGIPj4hp/iQIRJIrxZDmRjRnGAbn7k3O5znNGWeYYgEfOX5MqyBl/Cs
         gxQSbpBSAeslJWgUjn1NYjqRjlqMamyV/vmImyz0yy7zWkPNVyyUqZwfz4d72EY3eLeL
         15lOjirw4i1zGnwG8Ghross3/Qb8gu4k8gSa04RQ/rxyWRL65r79U8o5A9sFOP9nD72i
         Ql2+AACtMfG8Bc36gq/Irv/08ezEw5vPFRdgIQMzgHYD1ubMelpzU0rms3jZ5ZxaI1Xb
         5SsaEMopxunkQwzkqQlIrr0XZli/9cBgacfLc3VO2zY9CWSHRUPQ4Zmi8ta9N+mfP2wU
         0pAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192513; x=1798797313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTPaZyfQRE5Pifl7sCOF19ZIfVmm+L74tfT7wF2Jcos=;
        b=Av2PY0lKdCX/6esAGjFZhP1ZTkOu3OzfWfWhgnODN072HH9dE+aU7wNAJXFPYLWwQN
         2Lhi/1rDvCaqWsUlb/tBGLesI84ufQPfOifkc56ioNg/9VUwDP4fH7nItKZJsyw0DCw4
         Qxf70Fp+pxC+WuISZLO6nL6Kb1RrihiYALeji8exGfOBI0c5J3h3qpZF3qXpb69Cbu4P
         67IVqMbRi0H8WetDfWH2FnFUgTJIHzLWHJ8lp/TEGrNA99aUZN2XHJuhObucD/NIqOJY
         TiKx2yfUYL114ZNEHUBmi4AgSYr2mKRLlVYyay9vHug+V9rYfF3fioApNZH+gpsiYNX3
         nQ7g==
X-Forwarded-Encrypted: i=1; AL+hErG1bP7YxF5BuBYZRV9SNVXQlvMs9ZaLfmADrnKsezrPr4RyuNLN7elp51XxA0jiHNaZ4rKzkIsmQkwiZw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH8zFXxb2WW2UNZ49jLPWp3XZikmEXS/Vu+qtM1dKAkO798Hc1c
	au7TBwvxUG59p91PScxDkt12aUsKpXAJa74MHrMLZiy1uxfdsbWsPV6J
X-Gm-Gg: AZFdTZeKmaEf1Rr9dpA7ojHB6ZVxgtzrD/xbirFkHODaAPXBVlS3XL2/pjYNAJcmAL1
	ZChyd2t6NbCTJRn9CXMDacC6X8wdNeDHYeXwpLEGbn6choq3U4Id4ULWE+AN94Ook2qQTcFEu0F
	DkpqKt5yrpxxHWaK5wc7Qs5bZa8l4SJWJtzmHX3TRdPMOcLBgvn8+eFRg9Vu5OEQ2Uj7YauaEuE
	vH7RjyhlkS6AW0CWPzMkaYqdZWaHEBbE3ngGcWS9b7WWwpgZqhy1khh1ESqZa3xDrhc6lujTzqD
	q6x21e1QMZIHavDzsyVTZkm1JWGH7epG7bNDwr/Pgo0L1aquRE6qf4Mj0v38IG1b6vkm27e1FIb
	GSJT/IGvqjS6+Tn1c+//P8uwQt8mlL8OwnfEjYoJABjKSSltAMiGbu5MLpJ0Qf2ZSZjLxw+mnwr
	UILNaz87kUYT6kf7ktHpbuUWUraWQwUu/0StfwjeBiDTWCfyqCtSLwedFJZBIMrEbjjiZVe5jUR
	WbGPMH492GKwhZOeFBnMx+2Ltwf4RA9mnP5XbzEHwksyJixNM7pHoFWdL5CF2m2ZbOoRGpkvxv7
	wpJuZfhKZskUBVT494qR/Kf4aRadkd75TmfUOe3C+v7qKsqHa7AriQ4ptCZqZQ==
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr14183696eec.24.1798192513032;
        Fri, 25 Dec 2026 01:55:13 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm12755738eec.7.2026.12.25.01.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:55:12 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Gao Xiang <xiang@kernel.org>
Cc: Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 4/5] erofs: stop borrowing an unrelated mount's inode for page cache sharing
Date: Fri, 25 Dec 2026 09:54:52 +0000
Message-ID: <20261225095452.240522-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When EROFS page cache sharing (inode_share) is enabled, an inode's
reads are served through a backing file opened against a shared
address_space on an internal anonymous mount, so that identical
content across independently mounted images shares one page cache.
When that shared address_space needs to fault in a folio,
erofs_real_inode() supplies a "real" per-mount inode to do the actual
I/O with, by taking the spinlock protecting the content's ishare_list
and igrab()'ing the first inode on it: "fetch any one as real inode",
as the comment put it. That list holds one entry per filesystem
instance (mount) that currently has this content's file open, and
igrab() only takes a reference on the struct inode; it does not pin
the superblock the inode belongs to.

So a read on mount A's copy of a file can end up using mount B's real
inode for the actual I/O, if B's inode happens to be the most recently
added entry on the list. If B is unmounted while that read is still
using its borrowed inode, generic_shutdown_super() runs through
regardless of the outstanding reference (printing "Busy inodes after
unmount"), and erofs_kill_sb() frees B's superblock-private state.
The read then dereferences that freed state through the borrowed
inode's i_sb, well after this unrelated unmount has nothing to do with
mount A's own read.

Every caller already has, through the file or readahead_control it was
given, the one real inode that was pinned by erofs_ishare_file_open()
at open time and kept alive by file->private_data for exactly as long
as that specific file stays open: the very inode the read is actually
being made on behalf of. Use that instead of picking an arbitrary,
differently-owned entry off the global ishare_list, which removes the
need to igrab/iput a borrowed reference at all.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 fs/erofs/data.c     | 10 ++--------
 fs/erofs/internal.h |  5 ++---
 fs/erofs/ishare.c   | 23 +++--------------------
 fs/erofs/zdata.c    | 11 ++---------
 4 files changed, 9 insertions(+), 40 deletions(-)

diff --git a/fs/erofs/data.c b/fs/erofs/data.c
index e0b4ab96bc1e9..6bd6453701f17 100644
--- a/fs/erofs/data.c
+++ b/fs/erofs/data.c
@@ -393,9 +393,8 @@ int erofs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
  */
 static int erofs_read_folio(struct file *file, struct folio *folio)
 {
-	bool need_iput;
 	struct erofs_iomap_iter_ctx iter_ctx = {
-		.realinode = erofs_real_inode(folio_inode(folio), &need_iput),
+		.realinode = erofs_real_inode(file, folio_inode(folio)),
 	};
 	struct erofs_sb_info *sbi = EROFS_I_SB(iter_ctx.realinode);
 	struct iomap_read_folio_ctx read_ctx = {
@@ -406,16 +405,13 @@ static int erofs_read_folio(struct file *file, struct folio *folio)
 
 	trace_erofs_read_folio(iter_ctx.realinode, folio, true);
 	iomap_read_folio(erofs_iomap_next, &read_ctx, &iter_ctx);
-	if (need_iput)
-		iput(iter_ctx.realinode);
 	return 0;
 }
 
 static void erofs_readahead(struct readahead_control *rac)
 {
-	bool need_iput;
 	struct erofs_iomap_iter_ctx iter_ctx = {
-		.realinode = erofs_real_inode(rac->mapping->host, &need_iput),
+		.realinode = erofs_real_inode(rac->file, rac->mapping->host),
 	};
 	struct erofs_sb_info *sbi = EROFS_I_SB(iter_ctx.realinode);
 	struct iomap_read_folio_ctx read_ctx = {
@@ -427,8 +423,6 @@ static void erofs_readahead(struct readahead_control *rac)
 	trace_erofs_readahead(iter_ctx.realinode, readahead_index(rac),
 			      readahead_count(rac), true);
 	iomap_readahead(erofs_iomap_next, &read_ctx, &iter_ctx);
-	if (need_iput)
-		iput(iter_ctx.realinode);
 }
 
 static sector_t erofs_bmap(struct address_space *mapping, sector_t block)
diff --git a/fs/erofs/internal.h b/fs/erofs/internal.h
index c16dfa752cf93..13e5972b930c5 100644
--- a/fs/erofs/internal.h
+++ b/fs/erofs/internal.h
@@ -521,15 +521,14 @@ int __init erofs_init_ishare(void);
 void erofs_exit_ishare(void);
 bool erofs_ishare_fill_inode(struct inode *inode);
 void erofs_ishare_free_inode(struct inode *inode);
-struct inode *erofs_real_inode(struct inode *inode, bool *need_iput);
+struct inode *erofs_real_inode(struct file *file, struct inode *inode);
 #else
 static inline int erofs_init_ishare(void) { return 0; }
 static inline void erofs_exit_ishare(void) {}
 static inline bool erofs_ishare_fill_inode(struct inode *inode) { return false; }
 static inline void erofs_ishare_free_inode(struct inode *inode) {}
-static inline struct inode *erofs_real_inode(struct inode *inode, bool *need_iput)
+static inline struct inode *erofs_real_inode(struct file *file, struct inode *inode)
 {
-	*need_iput = false;
 	return inode;
 }
 #endif
diff --git a/fs/erofs/ishare.c b/fs/erofs/ishare.c
index ea146fa8a27c7..13cd642cb9b1a 100644
--- a/fs/erofs/ishare.c
+++ b/fs/erofs/ishare.c
@@ -192,30 +192,13 @@ const struct file_operations erofs_ishare_fops = {
 	.fadvise	= erofs_ishare_fadvise,
 };
 
-struct inode *erofs_real_inode(struct inode *inode, bool *need_iput)
+struct inode *erofs_real_inode(struct file *file, struct inode *inode)
 {
-	struct erofs_inode *vi, *vi_share;
-	struct inode *realinode = NULL;
-
-	*need_iput = false;
 	if (inode->i_sb != erofs_ishare_mnt->mnt_sb)
 		return inode;
 
-	vi_share = EROFS_I(inode);
-	spin_lock(&vi_share->ishare_lock);
-	/* fetch any one as real inode */
-	DBG_BUGON(list_empty(&vi_share->ishare_list));
-	list_for_each_entry(vi, &vi_share->ishare_list, ishare_list) {
-		realinode = igrab(&vi->vfs_inode);
-		if (realinode) {
-			*need_iput = true;
-			break;
-		}
-	}
-	spin_unlock(&vi_share->ishare_lock);
-
-	DBG_BUGON(!realinode);
-	return realinode;
+	DBG_BUGON(!file);
+	return file->private_data;
 }
 
 int __init erofs_init_ishare(void)
diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index de93f72e09692..5a118ddf9e975 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -1855,8 +1855,7 @@ static void z_erofs_pcluster_readmore(struct z_erofs_frontend *f,
 static int z_erofs_read_folio(struct file *file, struct folio *folio)
 {
 	struct inode *sharedinode = folio->mapping->host;
-	bool need_iput;
-	struct inode *realinode = erofs_real_inode(sharedinode, &need_iput);
+	struct inode *realinode = erofs_real_inode(file, sharedinode);
 	Z_EROFS_DEFINE_FRONTEND(f, realinode, sharedinode, folio_pos(folio));
 	int err;
 
@@ -1875,16 +1874,13 @@ static int z_erofs_read_folio(struct file *file, struct folio *folio)
 	erofs_put_metabuf(&f.map.buf);
 	erofs_release_pages(&f.pagepool);
 
-	if (need_iput)
-		iput(realinode);
 	return err;
 }
 
 static void z_erofs_readahead(struct readahead_control *rac)
 {
 	struct inode *sharedinode = rac->mapping->host;
-	bool need_iput;
-	struct inode *realinode = erofs_real_inode(sharedinode, &need_iput);
+	struct inode *realinode = erofs_real_inode(rac->file, sharedinode);
 	Z_EROFS_DEFINE_FRONTEND(f, realinode, sharedinode, readahead_pos(rac));
 	unsigned int nrpages = readahead_count(rac);
 	struct folio *folio;
@@ -1906,9 +1902,6 @@ static void z_erofs_readahead(struct readahead_control *rac)
 	(void)z_erofs_runqueue(&f, nrpages << PAGE_SHIFT);
 	erofs_put_metabuf(&f.map.buf);
 	erofs_release_pages(&f.pagepool);
-
-	if (need_iput)
-		iput(realinode);
 }
 
 const struct address_space_operations z_erofs_aops = {
-- 
2.43.0


