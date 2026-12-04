Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D53606A689
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 03:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=MNG2Gr+p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgd4p5dMyz2xmV;
	Fri, 04 Dec 2026 14:58:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.224.82.126
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796356682;
	cv=none; b=d6PEP5Z5ImPxIAaRSuqQHfYCY9Rs6h+qP4H3BPvaUxFeJmzKlbrIIkrSjTtTBGGkm03C9+iK6oeMWi1KVFp0A+O98xjGGW9vYCXBFIBJT68R2fzSLsLZjUq3FFULap7fu9SRz7Ra6JpMf7+KBzHW6AALQ615BaoRunyQPWgDI2Y7cTuyr2bAxKKybLYCCwQymMlovbclw3IAuD91U9aijdlA7YbHZsH54jt145ZNrNOPwUc0rtgc6ftAawWEdEIIoEl7xypEVvLtfmFdaHjmT/MhueDYDrWpUyQBUK18TXL2f7e8XgwB5IW3bi06AtD6/32Xixj4kRvtrzGE5HfbQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796356682; c=relaxed/relaxed;
	bh=gVelK9qicwzUT9ukq83y9zOjjsRflDmOePNPeG3bUaM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=ME168For802gqvE8gHbBRmK7IPMHn0+gMdI+GGcrbBGL/k7LrY6GaU3DZER97KRj3tf1w+8vDjRBmJoKJ2c0w7yqj59rOYxIGRMcDFIdEEswgg/p/ZwIPXsmj6mCbVIvmaJFIl9Lff2kpR+0XrWoRFyYGDS6vvORGmFF0FYY+bW5enOAaeryQpPHdCfUPLb34Lkavll9FuuahvB9MwRdPVks80fiUzDDRJ8LN/8TMbyR2SktaPNGbGiFM54bdY0EN13SoMviMAEwaaUlMNJAy+8n5csqy/UXPNKWJLS6zUWhhcw9CGhuDCD89cZPPVqJxi3+7twyXlAkZi2cKBELhQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=MNG2Gr+p; dkim-atps=neutral; spf=pass (client-ip=156.224.82.126; helo=mail-m82126.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=MNG2Gr+p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=156.224.82.126; helo=mail-m82126.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m82126.xmail.ntesmail.com (mail-m82126.xmail.ntesmail.com [156.224.82.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgd4n1mNhz2xjM
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 14:58:00 +1100 (AEDT)
Received: from localhost.localdomain (unknown [124.243.154.201])
	by smtp.qiye.163.com (Hmail) with ESMTP id 5710f6bfe;
	Fri, 4 Dec 2026 11:57:55 +0800 (GMT+08:00)
From: Wenyuan Xu <sereno.xu@deepseek.com>
To: xiang@kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs-utils: support flat inline layout in blob-index rebuild
Date: Fri,  4 Dec 2026 03:57:54 +0000
Message-ID: <20261204035754.1268528-1-sereno.xu@deepseek.com>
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
X-HM-Tid: 0aa23f33974c03a3kunm64168244136115
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR9KVkJPShlCGEofT0weGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSU9IVUpOT1VJS0pZV1kWGg8SFR0UWUFZT0tIVU
	pLSU9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=MNG2Gr+pcJSSQtuk99iSRHbOr3+5lv6Wug/T3qNHrqvWq3v+XdJ9xNt1xkYaQFk5NvTaMXy7Otgh8y4oy49BQyauss7OgbFlazxN8+NjhjieyRl//lOALODy6iObkcvwZts09+G+8VnivZPNBixjRLtrh4HK6tqzYHaG6Z54LoA=; s=default; c=relaxed/relaxed; d=deepseek.com; v=1;
	bh=gVelK9qicwzUT9ukq83y9zOjjsRflDmOePNPeG3bUaM=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flat inline file with i_size smaller than blksize stores all its
data in the inline tail. Keep the flat inline layout and try to pack
that data into the rebuilt inode. If the tail does not fit, fallback
to the flat plain layout with a local block in the target rebuilt image.

For files with complete data blocks, reference those blocks in the
source image and store the inline tail as a local chunk.

Signed-off-by: Wenyuan Xu <sereno.xu@deepseek.com>
---
 lib/blobchunk.c      |  4 ++--
 lib/liberofs_chunk.h |  2 ++
 lib/rebuild.c        | 50 ++++++++++++++++++++++++++++++++------------
 3 files changed, 41 insertions(+), 15 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 712a38a..f17b460 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -81,8 +81,8 @@ static unsigned int memhash(const void *buf, size_t len)
 	return hash;
 }
 
-static struct erofs_chunkitem *erofs_get_chunk(struct erofs_sb_info *sbi,
-					       int device_id, u8 *buf, u64 size)
+struct erofs_chunkitem *erofs_get_chunk(struct erofs_sb_info *sbi,
+				       int device_id, const u8 *buf, u64 size)
 {
 	struct erofs_bufmgr *bmgr = device_id ? sbi->devs[device_id - 1].bmgr : sbi->bmgr;
 	struct erofs_chunkmgr *chunkmgr = sbi->chunkmgr;
diff --git a/lib/liberofs_chunk.h b/lib/liberofs_chunk.h
index bf73bc6..b44be7f 100644
--- a/lib/liberofs_chunk.h
+++ b/lib/liberofs_chunk.h
@@ -17,6 +17,8 @@ extern "C"
 struct erofs_chunkitem *erofs_get_unhashed_chunk(struct erofs_sb_info *sbi,
 		unsigned int device_id, erofs_blk_t blkaddr,
 		erofs_off_t sourceoffset);
+struct erofs_chunkitem *erofs_get_chunk(struct erofs_sb_info *sbi,
+				       int device_id, const u8 *buf, u64 size);
 struct erofs_file_delta;
 int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 			     struct erofs_file_delta *fdl);
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 36699d5..484cfee 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -254,7 +254,6 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 	erofs_off_t chunksize;
 	erofs_blk_t blkaddr;
 
-	/* TODO: fill data map in other layouts */
 	if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
 		chunkbits = inode->u.chunkbits;
 		if (chunkbits < dst_sb->blkszbits) {
@@ -269,6 +268,14 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 			chunkbits = dst_sb->blkszbits;
 		if (chunkbits - dst_sb->blkszbits > EROFS_CHUNK_FORMAT_BLKBITS_MASK)
 			chunkbits = EROFS_CHUNK_FORMAT_BLKBITS_MASK + dst_sb->blkszbits;
+	} else if (inode->datalayout == EROFS_INODE_FLAT_INLINE) {
+		u64 nblocks = BLK_ROUND_UP(inode->sbi, inode->i_size) - 1;
+
+		/* Use the largest chunk size that starts a new chunk at the tail. */
+		chunkbits = dst_sb->blkszbits;
+		if (nblocks)
+			chunkbits += min_t(unsigned int, __builtin_ctzll(nblocks),
+					   EROFS_CHUNK_FORMAT_BLKBITS_MASK);
 	} else {
 		erofs_err("%s: unsupported datalayout %d ", inode->i_srcpath,
 			  inode->datalayout);
@@ -298,7 +305,19 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 		if (ret)
 			goto err;
 
-		if (!(map.m_flags & EROFS_MAP_MAPPED)) {
+		if (map.m_flags & EROFS_MAP_META) {
+			u8 tail[EROFS_MAX_BLOCK_SIZE];
+
+			ret = erofs_read_one_data(inode, &map, (char *)tail, 0,
+						  map.m_plen);
+			if (ret)
+				goto err;
+			/*
+			 * Indexing the preceding full blocks with
+			 * erofs_get_unhashed_chunk() initialized the chunk manager.
+			 */
+			chunk = erofs_get_chunk(dst_sb, 0, tail, map.m_plen);
+		} else if (!(map.m_flags & EROFS_MAP_MAPPED)) {
 			chunk = erofs_get_unhashed_chunk(dst_sb, 0, EROFS_NULL_ADDR, 0);
 		} else {
 			struct erofs_sb_info *src = inode->sbi;
@@ -344,17 +363,6 @@ err:
 	return ret;
 }
 
-static int erofs_rebuild_write_blob_index(struct erofs_rebuild_params *params,
-					  struct erofs_inode *inode)
-{
-	int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
-					  struct erofs_inode *inode);
-
-	if (is_inode_layout_compression(inode))
-		return z_erofs_rebuild_load_metadata(params, inode);
-	return erofs_rebuild_load_chunk_index(params, inode);
-}
-
 static int erofs_rebuild_write_full_data(struct erofs_inode *inode)
 {
 	struct erofs_sb_info *src_sbi = inode->sbi;
@@ -420,6 +428,22 @@ static int erofs_rebuild_write_full_data(struct erofs_inode *inode)
 	return err;
 }
 
+static int erofs_rebuild_write_blob_index(struct erofs_rebuild_params *params,
+					  struct erofs_inode *inode)
+{
+	int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
+					  struct erofs_inode *inode);
+
+	if (is_inode_layout_compression(inode))
+		return z_erofs_rebuild_load_metadata(params, inode);
+	if (inode->datalayout == EROFS_INODE_FLAT_INLINE &&
+	    inode->i_size < erofs_blksiz(inode->sbi)) {
+		inode->u.i_blkaddr = EROFS_NULL_ADDR;
+		return erofs_rebuild_write_full_data(inode);
+	}
+	return erofs_rebuild_load_chunk_index(params, inode);
+}
+
 static int erofs_rebuild_update_inode(struct erofs_rebuild_params *params,
 				      struct erofs_inode *inode)
 {
-- 
2.43.0


