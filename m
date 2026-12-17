Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5507D606A320
	for <linux-erofs@archiver.kernel.org>; Thu, 17 Dec 2026 04:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D331R43a
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqcW85QBDz3bQq;
	Thu, 17 Dec 2026 15:00:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1035"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797480004;
	cv=none; b=NDb0qBT8uAT0dft9RorieVhP93O8eCUXczhpfVJbMO+L5wSaj3+58EwWROeg5FZkNnLwSZyHSwtpb3PZt6Zp/T195lmKJ1mybYXsNmDjWdWNoEjomhsL/0qeD35tgXHZHUkAmJfRPXtumLJIUXPCq701f25vI31s+X3YLaQY6Z4iNCSH+JtbjRvUZlzUZM0F7xSV2PBlckGuwSEJn1EyjNoPC8BKpwB7UAwJAzG5YYDPQiULE6fLtJs9bRADZnwLZb6iq+8KpGFMCbf4z7H3ANXP7CkryT3kYdwC8dVzUBKrCuNeRLwjgSIQkfgLdkfmqSwtxElWkCE3fwuCgYJ6cA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797480004; c=relaxed/relaxed;
	bh=+/1IZsE8/Ubw441mLEX7VlJMWCsYGqH2o+r9/e7mVU8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=inoWwe60mxwKTc7igymoYEfUfEkMoGkhPr3rYDjKeeLTgrdHTU1tUz/z1tp3dgad8IiX5awKcAa8QxUEwoss4BylIPSpXdcgCiFN/XCrUj0emHleYYcjm4OdxMKUVBFS0MOPXqxXzqhVdL4UDRwiQLgY1+/QYc4eb3cHFGN6ar2x4nNo8tNIdaq6Fir+DcnAmOJzRPkKJ1GpNSq2pKolp5TjRjsgUDJs1wwPfvxEDM5h261KWC2TG5XR9JNaHJA7Fqu3Z2QcyHvp5R3I2IYpM4CwbNEZIEpJdAmxsyHpUWg4+pcqq7Xi3hTZ0ifocHzIofKKo2FxZUXsh7lU9TAdJw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D331R43a; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D331R43a;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com [IPv6:2607:f8b0:4864:20::1035])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqcW71gZNz3bNw
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 15:00:02 +1100 (AEDT)
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so183269a91.0
        for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 20:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480000; x=1798084800; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/1IZsE8/Ubw441mLEX7VlJMWCsYGqH2o+r9/e7mVU8=;
        b=D331R43aLydt+YsoweGhVewVvVLFFSfArL+tyBzUYZTe509NesIS3WSsVgjMaumFjV
         cr6VA9esCGHd7JEww7WmBbToo5YnCttXN1cwbRP8qWOOVYWdi5O3xyYzqAuSweOONIqh
         1sUWB1HUvyFrUSVsQ5aQ/7c4xoQbRIjHr7BFUU+478z8xb0Uxqx00VYDNDZVjpNLwQ4B
         bSOWDSM8yFhNpsepvAhMimkL0rsabcrUTNdHHGZgKdhP/3eym8s5NV41gsOKSEOobugZ
         0TM4K643jwf6pb8PZQ+2JhC0pqDV/1V0OJcfDHEqEEB1Ts4AgABJCUeHmZQjG5NL+SVl
         lm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480000; x=1798084800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+/1IZsE8/Ubw441mLEX7VlJMWCsYGqH2o+r9/e7mVU8=;
        b=lKIFRcz88UkGYWDRIHrHGUZEVSL2UsdXweKPeMt4RI/oSoU+kFH66RYdFRDZk8cZ4l
         gGDQnlVrMICFEZi74CBxY4yWwDdTbPb3aBbrx6ix9s91z4ui9yvbOsNM/SmV8IqZUa6z
         dkuucAtAwY1MuS490KQZ0rFOM/PfS3yNpRM3qQxj6dy0Vzis0nOIzo5jzubwgJxu4i+e
         bCRGvYE8BPxk3hUQBbZ466xIMq6w8iNev1ZGptB8JqqUy+BJhmc8SQTgYtOIzF+MXiXK
         Vblich/t79oHO5ckLccqItyaWsAa+HGAliP87ztTaLqF+VT3r6ubZPe3KCSBydcn0vqc
         tqTw==
X-Gm-Message-State: AB4q+uFbNjDJc1Tw5aMSk1KG1fLsn6beKpa6MSvYR1HF3Wbu22y75ujq
	cB3vyvq7nO66ta2Y7/QWpVhGemtMYDj7srFHkj1PNuPV4D2pMOzMDvAM3SyUYf6Z
X-Gm-Gg: AZFdTZf8iCR7DdhZC0IJOQ2uPf7WRdotLQkn2qJNRPHSkVAfwu8bK9kdKEb5EXFKEFz
	wq+949vz0PVpYmFtOIFvR3GLx4ZMXfitJvAgUrScSM4GcVqzibYFAWBaKHiNgTT9asr2swCjewA
	6dfywCEsC9vWzdw8C5o2A1IvBR6Ta+hlxSgXOm9Hp1NN+Qe2UYwjjmiVz0/1DGYL+lto0C32rrL
	65vE743OPgpB1qSuQq65cemQyKs0Ghj2EKu+0nfVCpFKwavyCnQYkVNybnyDQZKQwNe22d1S7jD
	YRewTld/6hPA2Hk0RcbTVwEzA9hdRMLNuc/n+o6yN0tlqxNwE4oYgdeXM0jkoh0qnlYHHjX3mcN
	QggY/cD5CjccuRjubuLoO6TGF960L91MGnx5fHzk8Ckqwc0r5Gi1UotTE6MOP+wKg0aSDx39q5u
	Xp56FVIndOAmcGfcz1iw1bBQ5WNMQbxKUZMsm9TJfqK9HFi5UTQtV9EyUOwlVgpo8qQNpWLHas3
	+GcNkJju/YTl8tnOjXE3u7hhFMx6/jwXeVixpbHlbFnqff8UnevpEc9b/VHG9aC33J7X086L482
	FXLn0/f0kTlrnWJD8D0UNuzjE5EdsMVcoEEs7UMOY6ZTQnk8WL8hD70sU99lC1qV4xn4KaNZos6
	fCUBWqOen1uxQzh4Noz5O6BOr1H/EACiip/CnEjkLYQ==
X-Received: by 2002:a17:90a:f8c7:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b96ffdba8dmr299608a91.43.1797479999944;
        Wed, 16 Dec 2026 19:59:59 -0800 (PST)
Received: from localhost.localdomain ([14.96.171.114])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm13372474a91.4.2026.12.16.19.59.58
        for <linux-erofs@lists.ozlabs.org>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 19:59:59 -0800 (PST)
From: Seikh Imran <seikhimran1010@gmail.com>
To: linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs-utils: lib: zero spare space in metadata blocks
Date: Thu, 17 Dec 2026 09:29:55 +0530
Message-ID: <20261217035955.32317-1-seikhimran1010@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The buffer manager writes only actual buffer contents plus the tail of
the last block of each buffer block.  Tail zeroing was skipped whenever
a block still contained deferred buffers, and alignment gaps between
buffers were never written at all, so spare bytes could retain whatever
was already on the target.  This is masked by ftruncate() on regular
files, but block devices don't guarantee zeroes after discard.

Write alignment gaps through dedicated zero-fill buffers so they are
covered by the normal flush path, zero the block tail even when the
block contains deferred buffers, and explicitly zero the padding before
compressed and chunk-based extent metadata.

Link: https://github.com/erofs/erofs-utils/issues/38
Signed-off-by: Seikh Imran <seikhimran1010@gmail.com>
---
 lib/cache.c | 40 ++++++++++++++++++++++++++++++++++++++--
 lib/inode.c | 35 +++++++++++++++++++++++++++++++++--
 2 files changed, 70 insertions(+), 5 deletions(-)

diff --git a/lib/cache.c b/lib/cache.c
index f964e47..8b161a4 100644
--- a/lib/cache.c
+++ b/lib/cache.c
@@ -78,6 +78,25 @@ static void erofs_set_bbktmap(struct erofs_bufmgr *bmgr, int type,
 	__erofs_set_bit(bit, bmgr->bktmap[type][mapped]);
 }
 
+static int erofs_bh_flush_zero_gap(struct erofs_buffer_head *bh, bool abort)
+{
+	if (!abort) {
+		struct erofs_bufmgr *bmgr = bh->block->buffers.fsprivate;
+		size_t len = (size_t)(uintptr_t)bh->fsprivate;
+		int ret;
+
+		ret = erofs_io_fallocate(bmgr->vf, erofs_btell(bh, false),
+					 len, true);
+		if (ret)
+			return ret;
+	}
+	return erofs_bh_flush_generic_end(bh);
+}
+
+static const struct erofs_bhops erofs_zero_gap_bhops = {
+	.flush = erofs_bh_flush_zero_gap,
+};
+
 static void erofs_update_bwatermeter(struct erofs_buffer_block *bb, bool free)
 {
 	struct erofs_bufmgr *bmgr = bb->buffers.fsprivate;
@@ -145,6 +164,17 @@ static int __erofs_battach(struct erofs_buffer_block *bb,
 	}
 
 	if (!dryrun) {
+		if (alignedoffset > boff && bh) {
+			struct erofs_buffer_head *zbh = malloc(sizeof(*zbh));
+
+			if (!zbh)
+				return -ENOMEM;
+			zbh->off = boff;
+			zbh->block = bb;
+			zbh->op = &erofs_zero_gap_bhops;
+			zbh->fsprivate = (void *)(uintptr_t)(alignedoffset - boff);
+			list_add_tail(&zbh->list, &bb->buffers.list);
+		}
 		if (bh) {
 			bh->off = alignedoffset;
 			bh->block = bb;
@@ -488,9 +518,10 @@ static int __erofs_bflush(struct erofs_bufmgr *bmgr,
 				return ret;
 		}
 
-		if (skip)
-			continue;
-
+		/*
+		 * Zero out the block tail even if some buffers are deferred,
+		 * since padding always lies beyond all allocated buffers.
+		 */
 		padding = blksiz - (p->buffers.off & (blksiz - 1));
 		if (padding != blksiz) {
 			ret = erofs_io_fallocate(bmgr->vf,
@@ -500,6 +531,9 @@ static int __erofs_bflush(struct erofs_bufmgr *bmgr,
 				return ret;
 		}
 
+		if (skip)
+			continue;
+
 		if (p->type != DATA)
 			bmgr->metablkcnt += p->buffers.nblocks;
 		erofs_dbg("block %llu to %llu flushed", p->blkaddr | 0ULL,
diff --git a/lib/inode.c b/lib/inode.c
index b8824e2..30479a0 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -906,11 +906,42 @@ int erofs_iflush(struct erofs_inode *inode)
 	off += ret;
 	if (inode->extent_isize) {
 		if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
+			unsigned int unit = (inode->u.chunkformat &
+					     EROFS_CHUNK_FORMAT_INDEXES) ?
+				sizeof(struct erofs_inode_chunk_index) :
+				EROFS_BLOCK_MAP_ENTRY_SIZE;
+			erofs_off_t end = erofs_iloc(inode) +
+				roundup(inode->inode_isize +
+					inode->xattr_isize, 8) +
+				inode->extent_isize;
+			erofs_off_t idxoff = roundup(off, unit);
+
+			if (idxoff > off) {
+				ret = erofs_io_fallocate(ibmgr->vf, off,
+							 idxoff - off, true);
+				if (ret < 0)
+					return ret;
+			}
+			if (end > idxoff + inode->extent_isize) {
+				ret = erofs_io_fallocate(ibmgr->vf,
+						idxoff + inode->extent_isize,
+						end - idxoff -
+						inode->extent_isize, true);
+				if (ret < 0)
+					return ret;
+			}
 			ret = erofs_write_chunk_indexes(inode, ibmgr->vf, off);
 		} else {	/* write compression metadata */
 			char *metabuf;
-
-			off = roundup(off, 8);
+			unsigned int pad = roundup(off, 8) - off;
+
+			if (pad) {
+				ret = erofs_io_fallocate(ibmgr->vf, off, pad,
+							 true);
+				if (ret < 0)
+					return ret;
+				off += pad;
+			}
 			metabuf = z_erofs_write_metadata(inode);
 			if (IS_ERR(metabuf))
 				return PTR_ERR(metabuf);

