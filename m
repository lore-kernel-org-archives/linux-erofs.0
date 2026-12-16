Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A6606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YJCnlAqd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJY6SDcz3cQP;
	Wed, 16 Dec 2026 11:03:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379405;
	cv=none; b=mJZyjZaMioUAiJMjquXGhgQ1lQK73gS5vWtED7rbsvozZ7U6oY/Sjen4RJ//fQ1yh9CM8bcG41NfmBGZWM9XIUoFpa4UqlDlrERzF+ZvXIUHLdCf2dtSVmHcOL7w58c1gZyZ767FJFJJfa4qD70Z3n4WA0jkdL+QsrIj82M+qK2kPZRrXzp35cwDWKUlj1FMNFddjo4fwpfzTqtPq4D/+t0/Gp9YLYWUaWBEnlPLrcJp+7J3jSffwp9W2jS/mfWghEj2kA5bJPWoP6trIWwdG8aUGuqYXHpdnFX4T0e0vdlYy7/gMPdHTV5aQABmPKX8H7Fk8SO7PUXZNxeQGC7Big==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379405; c=relaxed/relaxed;
	bh=/X7/BpkPPP6ALw94avvqxVhiBV/Y2/BWBdMdrhQN1Ao=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QdCi+vugbP5DOvEa1f90RkcRSRE1fQGASnTtD4TO+7HNriqtxP8slZqUg2DrNtfxTUxD+noFsRD3nHJ9CUo2AtisRZZ1zPj8xAhu5wYkZcS5jWg9hDDYN77xWA+1KwEPFovZjUwS9Y2pQ4cfCrB8q/JIR+lLMDBrAiYhOM9kvkVZ1cJe2GBSaloiv6PvJ08yQSJKNnRV81QU6/OCBH5r7bqd3FFErYnf+xHJuLtleqelljVK15dcuhI74y3ztMicSljdnIxd4CisSOGdpAVqpY3kR/5o04O8S1yDVYD7d+dyXy+gP+76cmnz3PqxfmPC3jNIoNDD3i7ZHZpAK8uMSQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YJCnlAqd; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YJCnlAqd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJX75Hmz3cQL
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:24 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so896044f8f.3
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379402; x=1797984202; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/X7/BpkPPP6ALw94avvqxVhiBV/Y2/BWBdMdrhQN1Ao=;
        b=YJCnlAqdPldSXNIu81GKRn5WF6kLn1ctKkT9OC16HdwbjaIpbFkiCqI3gFkF+GXABD
         co2Ql/IFFA0HOULQTRzaM1tZDd9p7UJBtqeagXxlPs/2j6S+54XOzevQ51kKSKht+6p5
         YCwyL9WsrQiLlbzrLottc1ZVVvU7Mai9+Z6SxOcRjCJlB+2RUgaq7BXPf1yfBGLv2wZY
         NqtWg4Xefz3K8BR0xCxhvUyNu4wiTKwghS7PmcGOaHquDt7qnJQFb0jfZ2wLnEiDc7gt
         LAkpIpdkA3oQIxUnt0qrIm5NciShgXDX9loRu/N1gSF3PrYe3s5f2RsqbIbZa/0wI7Tg
         oGjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379402; x=1797984202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X7/BpkPPP6ALw94avvqxVhiBV/Y2/BWBdMdrhQN1Ao=;
        b=Fr6eTfJNeqnnTOs0DGL7hxVXyCI0NizcZb+NV1aGPnkZumjFWzMhi1m02S3WU+Cl5x
         vQPIvU8EmRfpMiO5sIKAB9cwEp358Q317NlYY51ECBZroy+gPE2UaOQR3ChErHhzhgnc
         IOtwu0rdoTK2EyBvkwTP9kLrZc/EZK6x9phtrhCaHQXOzZfUR3NU6Mh+qZwyWi91xfSS
         wX5cbtPKvgVp1Rom2KFJ8vmYEo6n/LKJZkkZv4F+zDOLkyB1rlhOD5AMd9hasqkVTtKT
         ifVWQFVI8h3W3LX/iPQGgDaoR9RX9UQTopdaaxwsVCsb5AnyZ6n/YwNiJADQwFBi3age
         fSWA==
X-Gm-Message-State: AB4q+uGuKYBi+F2YaO6H68r7dgeNvKKVyJ/OYQq3GFJKkSFxsOlPMrWo
	+Zu9IqUxi/0wOEewhvOL4RinxGk6ww5pc7NFB0ukui+vUDACYle1rhsY4QPvQHLr3sI+QJyYWCU
	Mk4D6hlg=
X-Gm-Gg: AZFdTZc0Bg4vZmTRfTvloBzgebMdS/WsxzapZqTnzH0lye7ldxx7jvQTsZQd1/ejpMc
	ah42DIcdobNSYVP7WYYrHZIzHKyX0b4B7AjwbyyiL+PC/8lvP/IMvc4esU5JuFYPJNeRfUeJeCN
	FGjTOfwnu8TyvWronOiFwPNb+JW9gofo/g8n7EIupkSnK9tQcA9v6EI7HB/sKWeAjt7HMjig/oj
	MLV4w/5cdTeL4jVUWmfUCvdXKz3UMS5QzLzrNH7Q8vJx911fXjWjsl0GObjsbR2C6siKSsjdxfm
	zYy9GYf4LUeF9pepG+5z/YTSY6mnSzUTWkSx0i2VVu22MTnFV4G0cndGZjdZlFEgYPOs6clQp6j
	SRnn9NVt3mSj2GMykQP5xnrLjdboJIUZo+8dNSHUluFndb3tO0C+uGY3GLLR4a97HjSb+2Yz6gs
	YQ2lrode0NMxlbu9nVFAnrw7Gk8os8qUj7vAcp+1hV4Tpauf4zb9GKOPsi+71esevuo4IFJKn91
	bQDsCVKH4vJKfSl0swh85yQ9RtH7xQFwv4ixJAEWwgwHK6XYulX4hKRTSZpN+rEvisJICi6C0Dd
	BYvwnJgxyGBsFlUPpv8KaVe1u5eu39oDN2cLd9kKY5Wmjz8MLXp3op7LhIsgqawR9x+WkwV4kvh
	Q60+jmQtBrMHBJQ==
X-Received: by 2002:a05:6000:4914:b0:4d3:292:215e with SMTP id ffacd0b85a97d-4ea7ebdba11mr750539f8f.13.1797379401612;
        Tue, 15 Dec 2026 16:03:21 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:20 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 8/9] erofs-utils: lib: support FLAT_PLAIN in erofs_chunk_apply_deltas()
Date: Wed, 16 Dec 2026 01:02:59 +0100
Message-ID: <20261216000300.89218-8-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000300.89218-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Treat a FLAT_PLAIN file as a single extent and split it into chunks
according to the delta alignment.  Reuse the original device and
block addresses for unchanged data and preserve holes.

Determine the chunk address width after applying all deltas since
the last chunk requiring 48-bit addressing may have been replaced.

For now, reject FLAT_PLAIN targets with a pending data source before
opening the delta file.

Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/blobchunk.c | 32 +++++++++++++++++++++++---------
 lib/manifest.c  | 13 +++++++++++--
 2 files changed, 34 insertions(+), 11 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 884512d..af65d5f 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -169,8 +169,9 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 {
 	struct erofs_sb_info *sbi = inode->sbi;
 	struct erofs_delta_map delta;
-	union erofs_chunk_index_slot *indexes, *old = inode->chunkindexes;
+	union erofs_chunk_index_slot *indexes, *old = NULL;
 	struct erofs_chunkitem *chunk;
+	struct erofs_chunkitem flat = { .blkaddr = EROFS_NULL_ADDR };
 	erofs_off_t pos, alignment, len;
 	unsigned int oldbits, chunkbits;
 	u64 count, i;
@@ -178,15 +179,26 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 	u8 *buf = NULL;
 	int ret;
 
-	if (inode->datalayout != EROFS_INODE_CHUNK_BASED)
+	if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
+		old = inode->chunkindexes;
+		DBG_BUGON(!old);
+		oldbits = inode->u.chunkbits;
+	} else if (inode->datalayout == EROFS_INODE_FLAT_PLAIN) {
+		DBG_BUGON(inode->datasource != EROFS_INODE_DATA_SOURCE_NONE);
+		if (inode->u.i_blkaddr != EROFS_NULL_ADDR) {
+			flat.blkaddr = erofs_inode_dev_baddr(inode);
+			flat.device_id = inode->u.i_blkaddr >> EROFS_I_BLKADDR_DEV_ID_BIT;
+		}
+		oldbits = max_t(unsigned int, sbi->blkszbits,
+				inode->i_size > 1 ? ilog2(inode->i_size - 1) + 1 : 0);
+	} else {
 		return -EOPNOTSUPP;
+	}
 	if (!fdl || !inode->i_size)
 		return 0;
 	alignment = fdl->ops->get_alignment(fdl);
 	if (!alignment)
 		return 0;
-	DBG_BUGON(!old);
-	oldbits = inode->u.chunkbits;
 	chunkbits = min_t(unsigned int, oldbits, ilog2(alignment));
 	chunkbits = min_t(unsigned int, chunkbits, EROFS_DELTA_CHUNK_MAX_BITS);
 	if (chunkbits < sbi->blkszbits)
@@ -205,9 +217,11 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 		erofs_off_t within;
 
 		pos = i << chunkbits;
-		chunk = old[pos >> oldbits].chunk;
-		within = pos & ((1ULL << oldbits) - 1);
-		if (within && chunk->blkaddr != EROFS_NULL_ADDR) {
+		chunk = old ? old[pos >> oldbits].chunk : &flat;
+		within = old ? pos & ((1ULL << oldbits) - 1) : pos;
+		if (chunk->blkaddr == EROFS_NULL_ADDR) {
+			chunk = &erofs_holechunk;
+		} else if (within || !old) {
 			chunk = erofs_get_unhashed_chunk(sbi, chunk->device_id,
 				chunk->blkaddr + erofs_blknr(sbi, within), 0);
 			if (IS_ERR(chunk)) {
@@ -277,9 +291,9 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 	inode->extent_isize = count * sizeof(struct erofs_inode_chunk_index);
 	inode->datalayout = EROFS_INODE_CHUNK_BASED;
 	inode->u.chunkbits = chunkbits;
-	inode->u.chunkformat = (inode->u.chunkformat & EROFS_CHUNK_FORMAT_48BIT) |
-		EROFS_CHUNK_FORMAT_INDEXES |
+	inode->u.chunkformat = EROFS_CHUNK_FORMAT_INDEXES |
 		(chunkbits - sbi->blkszbits);
+	erofs_inode_fixup_chunkformat(inode);
 	indexes = NULL;
 	ret = 0;
 out:
diff --git a/lib/manifest.c b/lib/manifest.c
index 66477a7..cf1b04b 100644
--- a/lib/manifest.c
+++ b/lib/manifest.c
@@ -147,9 +147,18 @@ static int erofs_manifest_load_local(struct erofs_importer *im,
 		inode = d ? d->inode : root;
 		if (!S_ISREG(inode->i_mode) || !inode->i_size)
 			return -EINVAL;
-		/* TODO: prepare chunk indexes for locally imported targets. */
-		if (inode->datalayout != EROFS_INODE_CHUNK_BASED || !inode->chunkindexes)
+		switch (inode->datalayout) {
+		case EROFS_INODE_CHUNK_BASED:
+			if (!inode->chunkindexes)
+				return -EOPNOTSUPP;
+			break;
+		case EROFS_INODE_FLAT_PLAIN:
+			if (inode->datasource != EROFS_INODE_DATA_SOURCE_NONE)
+				return -EOPNOTSUPP;
+			break;
+		default:
 			return -EOPNOTSUPP;
+		}
 		input.fd = erofs_os_open(srcpath, O_RDONLY | O_BINARY);
 		if (input.fd < 0)
 			return -errno;
-- 
2.54.0 (Apple Git-157)


