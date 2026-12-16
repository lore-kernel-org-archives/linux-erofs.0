Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AE5606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 01:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mK+KakpW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpxGD6Lr4z2xnv;
	Wed, 16 Dec 2026 12:31:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797384692;
	cv=none; b=hgEiALSi9Cf2VHeU+JMgUF1C/lGe1NOBS2roLm8UJXUClRs17nxZ8Kvi1rqfWpq0imIXxMQ7YpzVRCMKlIYJgiUdsTwHm0oWZiiqQj3cMOC0fz/4o5AzsBY6NOx6R6Ou5+dPKfXFfurLgiIieglk9kLKqqan8lVRDbS0idNZ1w9oMqve99uhhKO6Mr80a+jryjqxtiOwmpCk+BiioCKpaYRFdSWEffmKZZ3jUj63ofqApHNWaJvyyH8E8zV23JYMhfxJaIZ23A39N0R481kwzYTyrWAKOgcKfZE2mgOMWman/TO5avcXxiKcoRl3ve4T9rqejZn/CInNPF3rzNr0FA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797384692; c=relaxed/relaxed;
	bh=OzBS3Nlcug2LRJCmtMBE2xFFqDho4z+AIQCFeCj3Nwg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fSU9PWLzGceNaMr2HXg2y+xrhmbYp+CriAk0WFIHdozgIl5pgPyeu7XhUB4eO6lQDDA9av4edyZXAkFBYcIekio2OVGvuPP6jr2186VEVvmrQEgORC2ZQyBSvon7MDhCrDXW768L6E5K9PMSKS1tnnM5WxZ2ekhDF3vhaKMrU/kJ/fSIWS9df/J+7fC73dXFMeHo1LpL1lbjR/TqsNCmsnhIRf+9jsoVZiFi1PHWC/ePBvd1ld9xtK5KDQuxJQUttasu2AOh2ltR92hYa5xgHBbkkt/Z5/2sJFXzkvU3cocGFzxPEwDBZy1WCx6Tb/TiIxj1WFBpzkkoiT0Lfrvp7A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mK+KakpW; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=mK+KakpW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpxGC45Yxz2xgv
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 12:31:30 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1004632f8f.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797384686; x=1797989486; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzBS3Nlcug2LRJCmtMBE2xFFqDho4z+AIQCFeCj3Nwg=;
        b=mK+KakpWbRqzgEUP+sfvAbr3xf9QobIINWLYOyMA4YKet9Q1tPFngkgsk8L+wcmBAW
         hg95iMrTF6sw6i3MPyNziW00oFD5BSaza2U3Wb99biFfG+QUrqCAsKOQmxEg7yU60uS0
         COuFcRgSm00TRMACe5NyjV6RphzyH0Jr19YOAtjHkCnNOKgTioBj11omRAf/H6EqnRix
         IWoU87Rey5qNkzxewk1c3yo1ehqo64mYlyso7MnxjBLXkqvoDKy7oR1n1YTtyK3mfCWT
         0qMeIF8zBkfpThS4yG3DFJue9UxZGZ7vyE4e3pKdK9je+kAcyUwiKeOSUwPVMvPy0i+X
         9mtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384686; x=1797989486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzBS3Nlcug2LRJCmtMBE2xFFqDho4z+AIQCFeCj3Nwg=;
        b=ubpJyWI7rkh4FjEPuMU9XK367r02jpLnxzopsPOHswY33M4pavhi1Fttm2dDYotLS1
         nNMyImn+DXN4OlUqWfJLyGRXgVT99tHKeHZ8JKs0UAZV4qvGq1B47VEAjl8zGF512WbO
         tjQi9oiPvOLeBwHYTpxSw+4hqmf73lmjhYsL04biVPpx3JyIfAl3TI1UcpHT2Uhwo183
         YoIW0SyRvGQelgaNmnsQ51AqAZHsiTn77s1Iy2+HoFoVdlBY/KQi/bY8/s5EAFKWJCii
         EUQo69vejzBlg09gPZIAIWWxgS71YWcp5Gw1CLXVXU7PhYfJ9i9KJORaxI6WgkNqauzC
         2THw==
X-Gm-Message-State: AB4q+uEjkYsKugNEEvfXMK02PkCbrG79p6c9WHJCDq4lT4jBPBJBjnwL
	I5QhSFq28U6Tzv1Bg7TTm/fuDukykGj0TTAFR78V7d1o2UZzDmkXVTxIIybvrmluwknd4dA9NYQ
	5bYHqRz0=
X-Gm-Gg: AZFdTZdZ/gf7/P52PNpvaiBoHx1K1qeBEk4YmVhNABTDjfEyV0wxYm2Io25JxJT2soM
	ZvD/It88rXvwHKjQlWt3sWTPEgOJspv6+7FLil7644NBxq6w07EQVbLb/Q6CPFkj1wXQF6RTjI3
	fEWeOUrvAU9QHk0iGCSTzDDbvnKbbWc3vU/ZB+AmmsX65EE5OuZ5Y2NPA2WTnh6jsmMHdC5ZQ2H
	IDoJ1l0hdHe/CHYCwvO/tf4kWM9EI58mjGUfJ4m/sLkv9SsFKSJjEtrsnGUoBkw2ZTuezxafmVI
	r7v6LEVnS/AhxxvZ7TobAoloywFKQmH2/xS5LQTNCWxjtnRqTh4w6JxFcW51NIQdF81s5eCKFct
	l6r63F4jQYwE5G+dEQyVWUCcZAfLAsxsCaOl7WFQWQnkGOmm+Cw2HPeMcCU/PJK9qemLmrgcBLP
	JLyi5mTRYZCRVNZkSO1ZboG1goGnKqisIWg++Iip2NzY2c11NhWBC1MNJqH6KAjq3aYf9n2PoHf
	2LrMvqMWutDpH22qFzgbN5vEbspNB0B+um96/VSZ70zsX0UIHQ6n4HJ09sYslZx3OWhk7xxckNV
	dtNtmnW8YizTU27vh44LanJs3Tc/K8/y4e4pQj8ap5daeOHcxkxTvfZCY6A78qscPqVlP34Rtm2
	RklFQM6JcyBPMIA==
X-Received: by 2002:a05:6000:250e:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4ea7d4c74d4mr1061719f8f.37.1797384686295;
        Tue, 15 Dec 2026 17:31:26 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:9cb4:b033:e832:a0bd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm2194475f8f.39.2026.12.15.17.31.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 17:31:24 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 10/9] erofs-utils: lib: limit FLAT_PLAIN to 48-bit blob-index rebuilds
Date: Wed, 16 Dec 2026 02:31:18 +0100
Message-ID: <20261216013120.16138-1-xiang.gao@docker.com>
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

The unified block address of a FLAT_PLAIN file may reach or exceed
UINT32_MAX when merging multiple images.  Fall back to chunk indexes
for 32-bit filesystems to avoid -EOVERFLOW in erofs_iflush().

Let mkfs inherit the 48-bit feature before loading any tree.  Reject
48-bit sources if the destination lacks this feature.

Fixes: 64cff6936c06 ("erofs-utils: lib: keep FLAT_PLAIN inodes in blob-index rebuilds")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/rebuild.c | 40 +++++++++++++++++++++++++---------------
 mkfs/main.c   |  3 +++
 2 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/lib/rebuild.c b/lib/rebuild.c
index a6818f6..d8dcb3b 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -272,7 +272,19 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 	u64 count, i;
 	erofs_off_t chunksize;
 
-	if (inode->datalayout == EROFS_INODE_FLAT_PLAIN) {
+	if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
+		chunkbits = inode->u.chunkbits;
+		if (chunkbits < dst_sb->blkszbits) {
+			erofs_err("%s: chunk size %u is smaller than the target block size %u",
+				  inode->i_srcpath, 1U << chunkbits,
+				  1U << dst_sb->blkszbits);
+			return -EINVAL;
+		}
+	} else if (inode->datalayout != EROFS_INODE_FLAT_PLAIN) {
+		erofs_err("%s: unsupported datalayout %d", inode->i_srcpath,
+			  inode->datalayout);
+		return -EOPNOTSUPP;
+	} else if (erofs_sb_has_48bit(dst_sb)) {
 		struct erofs_map_dev mdev = {};
 
 		if (inode->u.i_blkaddr == EROFS_NULL_ADDR)
@@ -285,18 +297,12 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 		inode->u.i_blkaddr = erofs_blknr(dst_sb, mdev.m_pa) |
 			((u64)mdev.m_deviceid << EROFS_I_BLKADDR_DEV_ID_BIT);
 		return 0;
-	}
-	if (inode->datalayout != EROFS_INODE_CHUNK_BASED) {
-		erofs_err("%s: unsupported datalayout %d ", inode->i_srcpath,
-			  inode->datalayout);
-		return -EOPNOTSUPP;
-	}
-
-	chunkbits = inode->u.chunkbits;
-	if (chunkbits < dst_sb->blkszbits) {
-		erofs_err("%s: chunk size %u is smaller than the target block size %u",
-			  inode->i_srcpath, 1U << chunkbits, 1U << dst_sb->blkszbits);
-		return -EINVAL;
+	} else {
+		/* The final unified address may exceed the 32-bit limit. */
+		chunkbits = dst_sb->blkszbits;
+		if (inode->i_size > erofs_blksiz(dst_sb))
+			chunkbits = min_t(unsigned int, ilog2(inode->i_size - 1) + 1,
+					  dst_sb->blkszbits + EROFS_CHUNK_FORMAT_BLKBITS_MASK);
 	}
 	chunksize = 1ULL << chunkbits;
 	count = inode->i_size / chunksize + !!(inode->i_size % chunksize);
@@ -341,6 +347,8 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 		}
 		idx++->chunk = chunk;
 	}
+	inode->datalayout = EROFS_INODE_CHUNK_BASED;
+	inode->u.chunkbits = chunkbits;
 	inode->u.chunkformat = EROFS_CHUNK_FORMAT_INDEXES;
 	inode->u.chunkformat |= chunkbits - dst_sb->blkszbits;
 	return 0;
@@ -671,6 +679,10 @@ int erofs_rebuild_load_tree(struct erofs_rebuild_params *params)
 	}
 
 	if (params->datamode == EROFS_REBUILD_DATA_BLOB_INDEX) {
+		if (erofs_sb_has_48bit(sbi) && !erofs_sb_has_48bit(dst_sbi)) {
+			erofs_err("%s requires 48-bit addressing", fsid);
+			return -EOPNOTSUPP;
+		}
 		if (erofs_sb_has_ztailpacking(sbi))
 			erofs_sb_set_ztailpacking(dst_sbi);
 		if (erofs_sb_has_dedupe(sbi))
@@ -682,8 +694,6 @@ int erofs_rebuild_load_tree(struct erofs_rebuild_params *params)
 			ret = -EOPNOTSUPP;
 			goto out;
 		}
-		if (erofs_sb_has_48bit(sbi))
-			erofs_sb_set_48bit(dst_sbi);
 	}
 
 	inode.nid = sbi->root_nid;
diff --git a/mkfs/main.c b/mkfs/main.c
index 22ba6b9..2896d10 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -1767,6 +1767,9 @@ static int erofs_mkfs_rebuild_load_trees(struct erofs_inode *root)
 					  src->dif0.src_path);
 				return -EINVAL;
 			}
+			/* Decide the flat layout policy before loading any tree. */
+			if (erofs_sb_has_48bit(src))
+				erofs_sb_set_48bit(&g_sbi);
 			omit_fsmeta = mkfscfg.omit_fsmeta && src->extra_devices;
 			if (src->extra_devices >= ARRAY_SIZE(src->blobfd) ||
 			    src->extra_devices + !omit_fsmeta > UINT16_MAX - extra_devices)
-- 
2.54.0 (Apple Git-157)


