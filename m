Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8B4606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 01:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=od/wjB8X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpxGL0H6Nz3cJQ;
	Wed, 16 Dec 2026 12:31:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797384697;
	cv=none; b=Plj0BCP/rbeYJG5Y1axyTbyP7Nd8OPHZj72KMM/AJMCRA/lyG6lyZIq6wdOQb5kI826/Yz4wlgexAF9eQp6AhjeGb/tED4Vi5r7Ua5z2VTFnAj5cRNuVLrwxfUt+rA4df1yLN2m0O8ClVm3Zwo4Ue9b2XD1DoJ/sRk96eRGox7svlP6BqFSLYHsWnMxs/1yTwyCx0ALIyWJSGoi1JpwTa2mu0ae/vgsgvxv8qrLbInUK3NzKMd5K4BCyjY8RR7G0stg3H+VoUmQ7ZHqQnVHIeVyUM3Qg+lkSUMSYzCQrNkGiiHQwO6s1ibWOxTspINyVGKKvrkFWX4rl6wi4ux2mAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797384697; c=relaxed/relaxed;
	bh=mhqn8105jYpSoTw3w2hTC7sEH/i0BR5DN+1Ex6FyCoI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SO0ynE2T21PkxxLTFhPc6nDON46hu2S+j4FwMeNjPVwN+AfVcXwcrD8ykUd9NUcZz/lkw2dPjmKrx62jJIKJ5OQjd72F1fiDzVrisCibam5IsiHuI1SUeyNmS6uxn8geKtoKsBzHGKSt7Dr7BD4B7jPvjxrlfXUsu7ONOnI5GLGZxaEEuvozSDJLauH/ulWW1MC/O1BUsFxmxjhY+/r887Qe0QZCua7oQIIecfdGFpWF6D/fVtLUsCjtearfon7Lp/Pi7V57CBJYFVivJ1i78DjxUCTZa1cGzyfyODTZxm8Zqkc9FezBUh4MWp1Wk8Dd9Fy+X6q+xg38QHcxjibjqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=od/wjB8X; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=od/wjB8X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com [IPv6:2a00:1450:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpxGJ3tzVz2xgv
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 12:31:36 +1100 (AEDT)
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1130990f8f.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797384693; x=1797989493; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhqn8105jYpSoTw3w2hTC7sEH/i0BR5DN+1Ex6FyCoI=;
        b=od/wjB8XiwSz+rMvli8TwFQ/16FSNnFXbJShEjLUzLE5MSGc72gLp0/tVDp+fEWZek
         Qg35O6nasknEeSQDJy6YOBEdOYxjL8bcIMVj2la8WaNLl+PZtyl0R56Qz+M64KQFT/xf
         1coyClTKGzrXGKGK0SNNuxE/K0O96J/8RTtIY0b75EZtRnQuQ7VHgdxJd1hcAFNP97WB
         xK2VL7z/2IR+l/uU7VUznMELUJyMsbjxfdmSIxXq7cdYQ6+vKhnlsKoeVkfNu8UGz5Ew
         zKp8r0R4UUgRw25CzfF8lXK/QnI+WXSG9pCxye7c8m7rOpLcGEcNhc3smGJk8w4ylBO4
         vqGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384693; x=1797989493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mhqn8105jYpSoTw3w2hTC7sEH/i0BR5DN+1Ex6FyCoI=;
        b=qz0rXcILz8KATl94Xv4GIhd1oCORD66MXgcbaXB1Jp8tnCl0lHHd3619viBlb+HOGo
         lG/OvnuQEuHT256SF/OIJcJloNa8+MiEVmenJVdpjtWC2fWBOPFl9WJzv97cBu+VhT4Q
         MUyCdrI539kahmiHeYWYMvA8i0kbszCl2Ffr2FRAnVDjO+SezW43QOf4SyTCXIh9OoI9
         buoMPvnFlwl2BVmxK5yzlG3DHxII7EVsYyyjlpR0Md9gR8cUaRSOSXZOzlJtUvGKkVFt
         hzMgfUNt+eFj7iKMnjZYdojAquwC1BQE2VJiJjzOodmr8ok9iKBSOBtEv2y1RNWnclBo
         gvTQ==
X-Gm-Message-State: AB4q+uE2qBMgc9BX4nTzk9rRG/h9J1KIgy0x0g6dt6L0ixgnI3hbvLRC
	jM5fqcqpWoT670pUHuX7Twsz+LEE0ONfEa5KGj+WXzt24/AfUb1bIiHanfIJcK0F29w5/mO5vme
	6qkCN0Bs=
X-Gm-Gg: AZFdTZcu9JoSopTqQ3pp8x4z+2l0eTOM70cSCSg+8vnra7ENjrDHC59mEqxhKxpcNzd
	4hQlwsMYlLR7qVHDu2MLnMjnhGbcDUAz8LVS0brDHlDnX58qsFLWWynbQ6uH3EAE5GkbtC3D4Xa
	isACJW0731qDlTBxRQUdFAaPo4GvjehaPQOahjRCXmBdAYWsc/+nLOfxFHUOLxUH8CONRuDQRUl
	ACXtoF1cmhlNaGees+9y1oYpZ+ghpWdjFfbKwqpgnnTHUBsPZaxS/uIMvjYR2FW2j4Asrz6JLmg
	/9svtp8iTfGUwZoxwl9FGaDH2SBZ6xHuREz8soBEmULZ9jef47dKUvBQ/U+zWcDwpGlW4G5KyvB
	HOCwiybwE51hF+oJwZZRdFw5DWmtSUmdNrHKzLcewfMDeur8tbfk/4uOLW03zUk+2Z28JS58VJA
	EC+Si+YJGJTB83KscHG+PcuI2BpW35qPDLSIay2xDMEmOCUyhvt/6fRzrpHxaKizdlBeWE8NTKI
	YCYfJcHxplXDxkaX/UPTqGyALIJ2kdhOV4pk4PMGoxCrbpYgqFMP5F7445Ns7mozlYmOlczTOoj
	yYIQBEZrZeAzkOyCmm0VC+dYh4LMRYx6SLtodEFFKkp8U/l7RtQchCR5Mtj2Myy9Ivj3Rc8L/U1
	ycjKpb64o0Sdeb60CauDALGR/sTmvNLhKh50=
X-Received: by 2002:a05:6000:288d:b0:48e:932:aefa with SMTP id ffacd0b85a97d-4ea5bf52775mr1782019f8f.26.1797384693238;
        Tue, 15 Dec 2026 17:31:33 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:9cb4:b033:e832:a0bd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm2194475f8f.39.2026.12.15.17.31.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 17:31:31 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 12/9] erofs-utils: lib: use 8-byte chunk indexes for 48-bit block addresses
Date: Wed, 16 Dec 2026 02:31:20 +0100
Message-ID: <20261216013120.16138-3-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216013120.16138-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
 <20261216013120.16138-1-xiang.gao@docker.com>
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

Setting EROFS_CHUNK_FORMAT_48BIT alone still leaves a 4-byte block
map in place.  As a result, block UINT32_MAX is interpreted as a
hole and larger block addresses are truncated.

Finalize the chunk format before reserving inode space.  Switch
to 8-byte chunk indexes if a block address no longer fits in a
4-byte block map, or return -EINVAL if -Eforce-inode-blockmap
was specified.

Fixes: d41a717721a2 ("erofs-utils: mkfs: support 48-bit block addressing for unencoded inodes")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/blobchunk.c      | 40 +++++++++++++++++++++-------------------
 lib/inode.c          |  8 +++++++-
 lib/liberofs_chunk.h |  2 +-
 3 files changed, 29 insertions(+), 21 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 19010d0..968a6a0 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -293,7 +293,6 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 	inode->u.chunkbits = chunkbits;
 	inode->u.chunkformat = EROFS_CHUNK_FORMAT_INDEXES |
 		(chunkbits - sbi->blkszbits);
-	erofs_inode_fixup_chunkformat(inode);
 	indexes = NULL;
 	ret = 0;
 out:
@@ -302,36 +301,40 @@ out:
 	return ret;
 }
 
-void erofs_inode_fixup_chunkformat(struct erofs_inode *inode)
+int erofs_inode_fixup_chunkformat(struct erofs_inode *inode)
 {
 	union erofs_chunk_index_slot *chunks = inode->chunkindexes;
-	unsigned int unit, src;
-	u64 extent_count;
-	bool _48bit;
+	unsigned int unit, count, i;
 
 	if (inode->u.chunkformat & EROFS_CHUNK_FORMAT_INDEXES)
 		unit = sizeof(struct erofs_inode_chunk_index);
 	else
 		unit = EROFS_BLOCK_MAP_ENTRY_SIZE;
 
-	_48bit = inode->u.chunkformat & EROFS_CHUNK_FORMAT_48BIT;
-	if (_48bit)
-		return;
-
-	extent_count = inode->extent_isize / unit;
-	for (src = 0; src < extent_count; ++src) {
-		struct erofs_chunkitem *chunk = chunks[src].chunk;
+	count = inode->extent_isize / unit;
+	for (i = 0; i < count; ++i) {
+		erofs_blk_t blkaddr = chunks[i].chunk->blkaddr;
 
-		if (chunk->blkaddr == EROFS_NULL_ADDR)
-			continue;
 		/* The all-ones address denotes a hole in a 32-bit index. */
-		if (chunk->blkaddr >= UINT32_MAX) {
-			_48bit = true;
+		if (blkaddr != EROFS_NULL_ADDR && blkaddr >= UINT32_MAX)
 			break;
+	}
+	if (i == count)
+		return 0;
+
+	if (unit == EROFS_BLOCK_MAP_ENTRY_SIZE) {
+		if (cfg.c_force_chunkformat == FORCE_INODE_BLOCK_MAP) {
+			erofs_err("%s requires 48-bit chunk indexes", inode->i_srcpath);
+			return -EINVAL;
 		}
+		if (count > min_t(u64, UINT_MAX, SSIZE_MAX) /
+			    sizeof(struct erofs_inode_chunk_index))
+			return -E2BIG;
+		inode->extent_isize = count * sizeof(struct erofs_inode_chunk_index);
+		inode->u.chunkformat |= EROFS_CHUNK_FORMAT_INDEXES;
 	}
-	if (_48bit)
-		inode->u.chunkformat |= EROFS_CHUNK_FORMAT_48BIT;
+	inode->u.chunkformat |= EROFS_CHUNK_FORMAT_48BIT;
+	return 0;
 }
 
 s64 erofs_write_chunk_indexes(struct erofs_inode *inode, struct erofs_vfile *vf,
@@ -690,7 +693,6 @@ int tarerofs_write_chunkes(struct erofs_inode *inode, erofs_off_t data_offset)
 	 * after 1.9 is out.
 	 */
 	if (blkaddr > UINT32_MAX) {
-		inode->u.chunkformat |= EROFS_CHUNK_FORMAT_48BIT;
 		erofs_info("48-bit block addressin enabled for indexing larger tar");
 		erofs_sb_set_48bit(sbi);
 	}
diff --git a/lib/inode.c b/lib/inode.c
index e16e738..34267f3 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -821,7 +821,6 @@ int erofs_iflush(struct erofs_inode *inode)
 	} else if (is_inode_layout_compression(inode)) {
 		u1.blocks_lo = cpu_to_le32(inode->u.i_blocks);
 	} else if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
-		erofs_inode_fixup_chunkformat(inode);
 		u1.c.format = cpu_to_le16(inode->u.chunkformat);
 	} else {
 		ret = erofs_inode_map_flat_blkaddr(inode);
@@ -1022,6 +1021,13 @@ static int erofs_prepare_inode_buffer(struct erofs_importer *im,
 
 	DBG_BUGON(inode->bh || inode->bh_inline);
 
+	/* A 48-bit address can expand a block map to 8-byte indexes. */
+	if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
+		int ret = erofs_inode_fixup_chunkformat(inode);
+
+		if (ret)
+			return ret;
+	}
 	if (erofs_inode_need_48bit(inode)) {
 		if (!erofs_sb_has_48bit(sbi))
 			return -ENOSPC;
diff --git a/lib/liberofs_chunk.h b/lib/liberofs_chunk.h
index 75bf367..e2259d0 100644
--- a/lib/liberofs_chunk.h
+++ b/lib/liberofs_chunk.h
@@ -26,7 +26,7 @@ struct erofs_chunkitem *erofs_get_unhashed_chunk(struct erofs_sb_info *sbi,
 struct erofs_file_delta;
 int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 			     struct erofs_file_delta *fdl);
-void erofs_inode_fixup_chunkformat(struct erofs_inode *inode);
+int erofs_inode_fixup_chunkformat(struct erofs_inode *inode);
 s64 erofs_write_chunk_indexes(struct erofs_inode *inode, struct erofs_vfile *vf,
 				 erofs_off_t off);
 int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
-- 
2.54.0 (Apple Git-157)


