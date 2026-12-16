Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8E2606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mxCBu6vJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJH6BdBz2xDD;
	Wed, 16 Dec 2026 11:03:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379391;
	cv=none; b=jYsDRkeb7bG7/mINTZDY/GGCHDVvGC4olS4PSdZVxJDAWeVM6+HyD5mwTH5ag3mjHS2oAoCXOTO81KYaVmCBzkAsFnFoTRH8WS7hVlej0e+ns9pANm9H4ZpjFIbjxozcEjViiTtLopU0QmhTgyN+bjI5A4MGjgp7okpOsdtYJOPoBm4p/vIcXztaCAXtSihu8vdiRo9pvHGor0rwel1L1DTwJD0DIRDmeHHBiXPIJ7JLi8z7W5UQvWiL6GXYPWyKpdNQxCdnPmqW1bG6eYBEhbadN8xruM4mbiCMt1Q0WuMoNK0v0grjkq14bfMANNRyUClK6Gm5dhTSxC3bqAh9DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379391; c=relaxed/relaxed;
	bh=P2zanYgFmKMSJbvFh7UDHeMc5qW1HAkcFvtiw5k38Gk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZicYqIfyfiUf6UqEnxjYyVGxmqh32yOUqEi3QLRJRIav7ATsr0biAV/eOU2NEHHweNT/MWJfLuqBkx+VZRT0UgmGq6Y67EjDDKxPjMbdFU7u+0YrBuCdm5rT54zTpbC5UcfhFz9p3WmFGvYUnA05dXkV3LMsgFJiJuU+Ply84/3OziG2nkR2fTkQbNesDy0iRRwlT8D2M1bpZvYJM1qJZFSzh+7LlPCwTHo5vxiwaLvj7ldIoCM6OMiY+h9ilI6B8/nifgIqRC1o1JPd9rENNUdday1DAT/0vRzyAie1yax2EfY9eXHgL7fVhJFf4VKjnLuOeg+m62vVmaF9aBgEDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mxCBu6vJ; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mxCBu6vJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJF6h2wz2xdY
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:09 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso843390f8f.2
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379386; x=1797984186; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P2zanYgFmKMSJbvFh7UDHeMc5qW1HAkcFvtiw5k38Gk=;
        b=mxCBu6vJxsxvR6I8SkvZzKDxFi8Hcx2CNGWB+H499bU0+qENC1/YH/VnHyeDpvWxC9
         jjXp8BnFq/BoDs6JJAo0D9s2vp6THiC35WGo9JTO6ChiN6bQWct26Ygw1rmcxfcvcvAl
         b9cVfMK+EsmhtPhgXZ84U/eEV9Sqt26rgK3M4v7akrpGsUlXAqYCT5/RatPuw4LtOxo5
         zprDfUtlrYFwsO3MDydIN/b1RDERa1yS4sfSe90xyz/lE5Tz8dk1A8Xi+gZHJF1Oe7+U
         h1rdbV66Sfkzwwfcn9q9oNnpdizxiolze1M3Kmx6ulD6LsNvaoLd/9qbSvvGs7GOSY06
         x1FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379386; x=1797984186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P2zanYgFmKMSJbvFh7UDHeMc5qW1HAkcFvtiw5k38Gk=;
        b=qsL2VFGR5esY/Vg6SULQ76fXQOZkVKoPRFOP0upm+nRuGpPLXtsvqASiwkc7PCE7Nd
         xetlA/o7s8cxfXuMiYQ4W/UNT9LGm9gPBh8kK/ZE0fRrCIiVTWZC8cFPSfNticVoxog3
         9cnvjd+PLisZnR/1fCM6R0LUtHz0Jegid3B0KlmaaMF9NADqMfiHkTAdEyKxlhjZsu1I
         6/GmKOT5dQsqk9OkZO1MsXdx88NbMJb51emAPGYv3vB5tgFhUWhf/Fyn+gu+FMtL1pay
         GAEX1VmAOCBXRWty04Aipdmy7BHVCSFhdBu1tpTWQH8tCsFwiEVH3867bNUhBr+BbiBW
         np5w==
X-Gm-Message-State: AB4q+uEWqidUNscDBvVggS9Vi+yiP6lSfH+4kbpFqN+WzubsjsdUo6uI
	WfvlZBwrhFtvlXzeJk8wJq+4V6LL+6mTn82F0C5O7Fthaa4bUob+F33ffYMET/32MzueCkd14JX
	T0VVpswI=
X-Gm-Gg: AZFdTZfwKA9E9Yf7zPML9JhldeccPlaRwfFc9VO5j3jjLoEYKg+9Ib+W1ZmRTzfH+Cs
	O7lNCrA+GD/M8HhRn5fzu/YohP/ajoHHLm1l7PHug9xeS/I+foPbl1jXaQNj7oANzIz77ItRiMj
	wsF9/Qf7zxTUAWj5L3AXIijQupkAjBM4oWE1ESpGu2oqorIMNALTmQD9My6rbDn2M5XjiSPzQ5C
	DpVtRzf8+qnYNcKExFWJg/HlE3Cg0IO4J+6FrjZSsg5LlzUKn9FEMAJjfg2JKfWt40J4aqFtIKu
	LxvNqFK2PxfDD9yQaQ2a0YriXZvWW6JfY4tw0Iu4v7izVgH3+FfI3lJqyRCTc2V370re1Y3l8/I
	+0CkImO9C4T1s+3WE+t2iXkwmoet7IxC7c8iAdJ6q/g69qjzitwWZzGgtwdvU/ozxxjaV6055tx
	Q4AxKSDoomUoj9Blpa2v9nFPF1UYg07CCaLZXF8fOMYBj38kzqBDW+UsDuf5/aiwkqmVoZ8Cs2s
	uO2tCMxcXBeB77F2not/cWvmJ/wn6bCg0Ek4t4EEm8M8VPuZ7RtKlkf/BckIAU/UOZUmsTx9GaY
	w+DjSHvh72IdDYtCQcFH/Du0CSfAF4oBcyfpaa9XBmmJtrWYEB0aCU9mXRq6V2Wa2n/BzOkB59w
	1DGZTe9RF2Ec9UA==
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4ea5c41f2bbmr1646705f8f.33.1797379386359;
        Tue, 15 Dec 2026 16:03:06 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:05 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 2/9] erofs-utils: lib: fix in-place chunk index conversion on 32-bit hosts
Date: Wed, 16 Dec 2026 01:02:53 +0100
Message-ID: <20261216000300.89218-2-xiang.gao@docker.com>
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

erofs_write_chunk_indexes() advances by sizeof(void *) when reading
chunk pointers.  On 32-bit hosts, it reads padding when pointers
are stored eight bytes apart.  If the pointers are packed together,
writing an eight-byte index overwrites the next pointer.

Use a union of the chunk pointer and the on-disk index throughout
so that each entry can hold either one.  The on-disk block map
entry size remains unchanged.

Fixes: 03cbf7b8f7f7 ("erofs-utils: mkfs: support chunk-based uncompressed files")
Fixes: bf89f139e6de ("erofs-utils: mkfs: support file deltas in manifests")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/blobchunk.c      | 47 ++++++++++++++++++++++----------------------
 lib/liberofs_chunk.h |  6 ++++++
 lib/rebuild.c        |  6 +++---
 3 files changed, 32 insertions(+), 27 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 4ecd654..b6c77d7 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -169,7 +169,8 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 {
 	struct erofs_sb_info *sbi = inode->sbi;
 	struct erofs_delta_map delta;
-	struct erofs_chunkitem **indexes, **old = inode->chunkindexes, *chunk;
+	union erofs_chunk_index_slot *indexes, *old = inode->chunkindexes;
+	struct erofs_chunkitem *chunk;
 	erofs_off_t pos, alignment, len;
 	unsigned int oldbits, chunkbits;
 	u64 count, i;
@@ -204,7 +205,7 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 		erofs_off_t within;
 
 		pos = i << chunkbits;
-		chunk = old[pos >> oldbits];
+		chunk = old[pos >> oldbits].chunk;
 		within = pos & ((1ULL << oldbits) - 1);
 		if (within && chunk->blkaddr != EROFS_NULL_ADDR) {
 			chunk = erofs_get_unhashed_chunk(sbi, chunk->device_id,
@@ -214,7 +215,7 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 				goto out;
 			}
 		}
-		indexes[i] = chunk;
+		indexes[i].chunk = chunk;
 	}
 	delta.offset = 0;
 	while (delta.offset < inode->i_size) {
@@ -267,7 +268,7 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 				ret = PTR_ERR(chunk);
 				goto out;
 			}
-			indexes[(delta.offset + pos) >> chunkbits] = chunk;
+			indexes[(delta.offset + pos) >> chunkbits].chunk = chunk;
 		}
 		delta.offset += delta.length;
 	}
@@ -289,6 +290,7 @@ out:
 
 void erofs_inode_fixup_chunkformat(struct erofs_inode *inode)
 {
+	union erofs_chunk_index_slot *chunks = inode->chunkindexes;
 	unsigned int unit, src;
 	u64 extent_count;
 	bool _48bit;
@@ -304,8 +306,7 @@ void erofs_inode_fixup_chunkformat(struct erofs_inode *inode)
 
 	extent_count = inode->extent_isize / unit;
 	for (src = 0; src < extent_count; ++src) {
-		struct erofs_chunkitem *chunk =
-			*(void **)(inode->chunkindexes + src * sizeof(void *));
+		struct erofs_chunkitem *chunk = chunks[src].chunk;
 
 		if (chunk->blkaddr == EROFS_NULL_ADDR)
 			continue;
@@ -329,7 +330,8 @@ s64 erofs_write_chunk_indexes(struct erofs_inode *inode, struct erofs_vfile *vf,
 	erofs_blk_t extent_start = EROFS_NULL_ADDR;
 	erofs_off_t source_offset;
 	unsigned int unit, zeroedlen;
-	u64 dst, src;
+	union erofs_chunk_index_slot *chunks = inode->chunkindexes;
+	u64 dst;
 	bool _48bit;
 
 	if (inode->u.chunkformat & EROFS_CHUNK_FORMAT_INDEXES)
@@ -339,13 +341,10 @@ s64 erofs_write_chunk_indexes(struct erofs_inode *inode, struct erofs_vfile *vf,
 
 	chunkblks = 1ULL << (inode->u.chunkformat & EROFS_CHUNK_FORMAT_BLKBITS_MASK);
 	_48bit = inode->u.chunkformat & EROFS_CHUNK_FORMAT_48BIT;
-	for (dst = src = 0; dst < inode->extent_isize;
-	     src += sizeof(void *), dst += unit) {
-		struct erofs_chunkitem *chunk;
+	for (dst = 0; dst < inode->extent_isize; dst += unit) {
+		struct erofs_chunkitem *chunk = chunks++->chunk;
 		erofs_blk_t startblk;
 
-		chunk = *(void **)(inode->chunkindexes + src);
-
 		if (chunk->blkaddr == EROFS_NULL_ADDR) {
 			startblk = EROFS_NULL_ADDR;
 		} else if (chunk->device_id) {
@@ -397,6 +396,7 @@ int erofs_blob_mergechunks(struct erofs_inode *inode, unsigned int chunkbits,
 			   unsigned int new_chunkbits)
 {
 	struct erofs_sb_info *sbi = inode->sbi;
+	union erofs_chunk_index_slot *chunks = inode->chunkindexes;
 	unsigned int dst, src, unit, count;
 
 	if (new_chunkbits - sbi->blkszbits > EROFS_CHUNK_FORMAT_BLKBITS_MASK)
@@ -411,8 +411,7 @@ int erofs_blob_mergechunks(struct erofs_inode *inode, unsigned int chunkbits,
 
 	count = round_up(inode->i_size, 1ULL << new_chunkbits) >> new_chunkbits;
 	for (dst = src = 0; dst < count; ++dst) {
-		*((void **)inode->chunkindexes + dst) =
-			*((void **)inode->chunkindexes + src);
+		chunks[dst] = chunks[src];
 		src += 1U << (new_chunkbits - chunkbits);
 	}
 
@@ -457,7 +456,7 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 	unsigned int chunkbits = inode->u.chunkbits;
 	unsigned int count, unit;
 	struct erofs_chunkitem *chunk, *lastch;
-	struct erofs_inode_chunk_index *idx;
+	union erofs_chunk_index_slot *idx;
 	erofs_off_t pos, len, chunksize, interval_start;
 	erofs_blk_t minextblks;
 	u8 *chunkdata;
@@ -486,7 +485,7 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 		return -ENOMEM;
 
 	inode->extent_isize = count * unit;
-	inode->chunkindexes = malloc(count * max(sizeof(*idx), sizeof(void *)));
+	inode->chunkindexes = malloc(count * sizeof(*idx));
 	if (!inode->chunkindexes) {
 		ret = -ENOMEM;
 		goto err;
@@ -526,7 +525,7 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 				interval_start = pos;
 			}
 			do {
-				*(void **)idx++ = &erofs_holechunk;
+				idx++->chunk = &erofs_holechunk;
 				pos += chunksize;
 			} while (pos < offset);
 			DBG_BUGON(pos != offset);
@@ -555,7 +554,7 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 						&minextblks);
 			interval_start = pos;
 		}
-		*(void **)idx++ = chunk;
+		idx++->chunk = chunk;
 		lastch = chunk;
 	}
 	erofs_update_minextblks(sbi, interval_start, pos, &minextblks);
@@ -576,7 +575,7 @@ int erofs_write_zero_inode(struct erofs_inode *inode)
 	unsigned int chunkbits = ilog2(inode->i_size - 1) + 1;
 	unsigned int count;
 	erofs_off_t chunksize, len, pos;
-	struct erofs_inode_chunk_index *idx;
+	union erofs_chunk_index_slot *idx;
 
 	if (chunkbits < sbi->blkszbits)
 		chunkbits = sbi->blkszbits;
@@ -589,7 +588,7 @@ int erofs_write_zero_inode(struct erofs_inode *inode)
 	count = DIV_ROUND_UP(inode->i_size, chunksize);
 
 	inode->extent_isize = count * EROFS_BLOCK_MAP_ENTRY_SIZE;
-	idx = calloc(count, max(sizeof(*idx), sizeof(void *)));
+	idx = calloc(count, sizeof(*idx));
 	if (!idx)
 		return -ENOMEM;
 	inode->chunkindexes = idx;
@@ -605,7 +604,7 @@ int erofs_write_zero_inode(struct erofs_inode *inode)
 			return PTR_ERR(chunk);
 		}
 
-		*(void **)idx++ = chunk;
+		idx++->chunk = chunk;
 	}
 	inode->datalayout = EROFS_INODE_CHUNK_BASED;
 	return 0;
@@ -616,7 +615,7 @@ int tarerofs_write_chunkes(struct erofs_inode *inode, erofs_off_t data_offset)
 	struct erofs_sb_info *sbi = inode->sbi;
 	unsigned int chunkbits = ilog2(inode->i_size - 1) + 1;
 	unsigned int count, unit, device_id;
-	struct erofs_inode_chunk_index *idx;
+	union erofs_chunk_index_slot *idx;
 	struct erofs_buffer_head *bh;
 	erofs_off_t chunksize, len, pos;
 	erofs_blk_t blkaddr;
@@ -649,7 +648,7 @@ int tarerofs_write_chunkes(struct erofs_inode *inode, erofs_off_t data_offset)
 	count = DIV_ROUND_UP(inode->i_size, chunksize);
 
 	inode->extent_isize = count * unit;
-	idx = calloc(count, max(sizeof(*idx), sizeof(void *)));
+	idx = calloc(count, sizeof(*idx));
 	if (!idx)
 		return -ENOMEM;
 	inode->chunkindexes = idx;
@@ -667,7 +666,7 @@ int tarerofs_write_chunkes(struct erofs_inode *inode, erofs_off_t data_offset)
 			return PTR_ERR(chunk);
 		}
 
-		*(void **)idx++ = chunk;
+		idx++->chunk = chunk;
 		blkaddr += erofs_blknr(sbi, len);
 		data_offset += len;
 	}
diff --git a/lib/liberofs_chunk.h b/lib/liberofs_chunk.h
index bf73bc6..75bf367 100644
--- a/lib/liberofs_chunk.h
+++ b/lib/liberofs_chunk.h
@@ -14,6 +14,12 @@ extern "C"
 
 #include "erofs/internal.h"
 
+/* Each pointer is replaced in place by an on-disk chunk index. */
+union erofs_chunk_index_slot {
+	struct erofs_chunkitem *chunk;
+	struct erofs_inode_chunk_index index;
+};
+
 struct erofs_chunkitem *erofs_get_unhashed_chunk(struct erofs_sb_info *sbi,
 		unsigned int device_id, erofs_blk_t blkaddr,
 		erofs_off_t sourceoffset);
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 36699d5..b1f5bbe 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -249,7 +249,7 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 	struct erofs_sb_info *dst_sb = params->mergeroot->sbi;
 	int ret;
 	unsigned int unit, chunkbits;
-	struct erofs_chunkitem **idx;
+	union erofs_chunk_index_slot *idx;
 	u64 count, i;
 	erofs_off_t chunksize;
 	erofs_blk_t blkaddr;
@@ -282,7 +282,7 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 	if (count > min_t(u64, UINT_MAX, SSIZE_MAX) / unit)
 		return -E2BIG;
 	inode->extent_isize = count * unit;
-	idx = calloc(count, max_t(size_t, sizeof(*idx), unit));
+	idx = calloc(count, sizeof(*idx));
 	if (!idx)
 		return -ENOMEM;
 	inode->chunkindexes = idx;
@@ -330,7 +330,7 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 			ret = PTR_ERR(chunk);
 			goto err;
 		}
-		*idx++ = chunk;
+		idx++->chunk = chunk;
 
 	}
 	inode->datalayout = EROFS_INODE_CHUNK_BASED;
-- 
2.54.0 (Apple Git-157)


