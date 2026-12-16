Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E49C606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0vapZ4Qh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJb3Z5Yz3cQh;
	Wed, 16 Dec 2026 11:03:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379407;
	cv=none; b=jOEJoY+XKxV9WPj2FZBETUX+oqYPQj876VqCUDa8OXEufrO/Y8tzhbJVB0fDHA8RcxUd64q8ZtCoxEIQGEtgwFELc7Bd12Mh52u4ciXZR8wPMzU3JA66tyj69WDIRlhvPz4M7fjvFXqfViL/cA93iz3WmlCiEMVlCi96YOxfDC/fejpdixlfxJJh4OR3x4XnA+MvyueVRS9xKwSLoOOMFllbFJzRz+XnpEtDRLqfyevNglUL3kVIOyT/ncUlvhb3ZIRvCydK1uoN+T14LTfPmGij3YYezvXxq1GVFYjD+Y7tywPcJ5OrWRoHNkr8EIrES0e0uypO03JHZ60qFzhcGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379407; c=relaxed/relaxed;
	bh=tOpe8Dzp+NRht9kZKnGWBSZ8OgTr8bavZ2cLc2VlTvc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YbExIsGWbyC7Pn53dKY5DNuctGaY31docWGPol798pZuwtHdR17a3fAQELY+nuk+WzPOBADBgwu9wljW6/M2YU9wjPuuorUP7xP9U92Rh0abJfFvAQ4JnbtiU8g4IJReEcX7gOYqvGDj24FM+6wwXfhJGMENHce8SyI2fndXlxpUFi9EI73M5+AQ84OQeD2DogcMLOtB/KgB45lvTQHcBUcHJLxfWPS7ffrMyF6BAonacsKlElnXzQhJl8d946hezY1aR6CflaHSA6uj6vVlz6c8aEkq+HAUtySYyPcZzStHkmbNzs4OAMZfI/fESEv8w+sv8MucltpfN8ZSvs5gaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0vapZ4Qh; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0vapZ4Qh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJZ4BRCz3cQL
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:26 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc28257948so13252755e9.3
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379403; x=1797984203; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOpe8Dzp+NRht9kZKnGWBSZ8OgTr8bavZ2cLc2VlTvc=;
        b=0vapZ4QhaTZYdDPcHq77IOqo0zhyvDHWzI4KN8WfxbM23I/hKCdbCwaG7Q+dhgiWun
         S1SylXlVMeWbq2VC8okid8/MKq+XEXlj5ZBkMDzC2il6ocYdCr5y57IxeUfyqmFOjqlC
         TqHNHYDUBWeBpn5EwKqzhwd9s4L6L4vsPujbSH6z6JuryOHUJAVeFaAYnCm+fol6wkTf
         rlukPxVxBFrlwuKVJsweu7gI57dKtIC+hGO9RWQl1XSLeFfOT7lErhn/DpFvmLg5J3gK
         FUTcKihyKUZUWsEB8u1jLqkpmnSlga8Libbb6Fd3Hnksso7iA3QDyKG5B9W+WKounH5x
         APwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379403; x=1797984203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOpe8Dzp+NRht9kZKnGWBSZ8OgTr8bavZ2cLc2VlTvc=;
        b=XL5KWfMV/+9rNnQWHbx36Wo19xt20VJ5i8MUqgf+g90aSHa4XULZJs+Yf3iszKOAwf
         IecutJVrLrpdRTzVFG8lmkQ9KRUWa1ZORoQh7H63Ua0447E/tDRbGtp0/jLmokSV9ejc
         90sG2pNsSiV2k0IAH4nPiCitYVZnqXCsQnnCZK3r3Ie+ZSHepkyRnlJKwH/RK7NMZ1Im
         WTeUBOaEt8nPMHYdXwveNZ2aPECblu+FUMhwZQ5HrROv5g1/kbsFqhGtaSOgQKHiB5Om
         Wq+MlsRtLO7yfZfZCS2kXwhWdzldRf2VNGJjZULQQokJnb4wVHEim6AyBy6HB7l7+TJ7
         4ywg==
X-Gm-Message-State: AB4q+uGFAzdoLWM2lehqH2v3DLvYHaZ2N3Y70y4QPa1HMNc3DTHBMwew
	WYH77pXd56WT+h2ylSVP0ToKYAAjhElaq4CCNF9nPOgIVtN9iVMpnekz7qEbLgleu6mNYkwNM+B
	/uGVzb70=
X-Gm-Gg: AZFdTZcUxnJr7Icl6eFPq1FogijG7C90tiQ6iNvMzSKheXid0LzUp/XhZegiYUqJZVM
	Bk2gjjQbY8wc4JmVdLTMEjNl9NXTdOBk1/rIga46e8HkbZDV8Nh8mfuJkWvtUCWuw1/T0h96S7B
	so/gyavJ82u5dLBe7sHd29ETLe3g75Mw4kVeFv4IZ75JT64Yh31oLY9ZwYa+OPwpO5rf+bf98aN
	kAypQkCZnpU+otVucLwvKm/PjLbB8Zp0zd8ojDPGknki35+efb37dk5BpQAGOkGa68dHSXiNxrg
	itQ1vVbG2kCwDlPPECALR+Jg/4yGwSZ+KfFXUVzMXN6Zs0unhrc9C/a4OnQ/+yUk41QX61yI1Cm
	u6lMr9Oj+i9tz83PAlkTPkwe6TZqGX+x9xRPPETiGSpaVixL/pBgjyhIJ30lAMsOQW4g0ECjdC1
	rQJOMHTc/KfcThOECYxpG/bcdHgHNFQTTStVNyaV9+4dEGs7Y7n6yNYPigbO2Ko56zT66Fj/Qfw
	ZEcgtDWF7P9XQ8u3h+rG5j4BrSlfTBWC5re5ln5hqqm9s4NTJIegAC+lurHPvi7tTs21TSpQZFx
	1Tku+7E2vK15nNfze2w2eNMfmK4+0j6rm+m4SQ9bckbhxUPe76v7OE5Uuy3bS3PUpAAniizytbu
	Z9y3yXP0E28qaAA==
X-Received: by 2002:a05:600c:350e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd92e614eemr14637995e9.26.1797379403220;
        Tue, 15 Dec 2026 16:03:23 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:22 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 9/9] erofs-utils: lib: keep FLAT_PLAIN inodes in blob-index rebuilds
Date: Wed, 16 Dec 2026 01:03:00 +0100
Message-ID: <20261216000300.89218-9-xiang.gao@docker.com>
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

Currently erofs_rebuild_load_chunk_index() converts FLAT_PLAIN
files to chunk-based files even though each file can be mapped
directly in the unified address space.

Keep the original layout and save the remapped device ID and
device-relative block address for erofs_iflush().  Share device
remapping and the --omit-fsmeta check with chunk-based files.

Build chunk indexes for these files only when applying file deltas.

Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/rebuild.c | 82 +++++++++++++++++++++++++++------------------------
 1 file changed, 44 insertions(+), 38 deletions(-)

diff --git a/lib/rebuild.c b/lib/rebuild.c
index b1f5bbe..a6818f6 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -243,6 +243,25 @@ struct erofs_dentry *erofs_rebuild_get_dentry(struct erofs_inode *pwd,
 					  to_head, 0);
 }
 
+static int erofs_rebuild_map_dev(struct erofs_rebuild_params *params,
+				 struct erofs_inode *inode, struct erofs_map_dev *mdev)
+{
+	int ret;
+
+	ret = erofs_map_dev(inode->sbi, mdev);
+	if (ret)
+		return ret;
+	if (erofs_blkoff(inode->sbi, mdev->m_pa))
+		return -EFSCORRUPTED;
+	if (params->force_omit_fsmeta && !mdev->m_deviceid) {
+		erofs_err("%s: file data refers to the source primary device",
+			  inode->i_srcpath);
+		return -EINVAL;
+	}
+	mdev->m_deviceid += params->sbi->dev - params->force_omit_fsmeta;
+	return 0;
+}
+
 static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 					  struct erofs_inode *inode)
 {
@@ -252,29 +271,33 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 	union erofs_chunk_index_slot *idx;
 	u64 count, i;
 	erofs_off_t chunksize;
-	erofs_blk_t blkaddr;
-
-	/* TODO: fill data map in other layouts */
-	if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
-		chunkbits = inode->u.chunkbits;
-		if (chunkbits < dst_sb->blkszbits) {
-			erofs_err("%s: chunk size %u is smaller than the target block size %u",
-				  inode->i_srcpath, 1U << chunkbits,
-				  1U << dst_sb->blkszbits);
-			return -EINVAL;
-		}
-	} else if (inode->datalayout == EROFS_INODE_FLAT_PLAIN) {
-		chunkbits = ilog2(inode->i_size - 1) + 1;
-		if (chunkbits < dst_sb->blkszbits)
-			chunkbits = dst_sb->blkszbits;
-		if (chunkbits - dst_sb->blkszbits > EROFS_CHUNK_FORMAT_BLKBITS_MASK)
-			chunkbits = EROFS_CHUNK_FORMAT_BLKBITS_MASK + dst_sb->blkszbits;
-	} else {
+
+	if (inode->datalayout == EROFS_INODE_FLAT_PLAIN) {
+		struct erofs_map_dev mdev = {};
+
+		if (inode->u.i_blkaddr == EROFS_NULL_ADDR)
+			return 0;
+		mdev.m_pa = erofs_pos(inode->sbi, inode->u.i_blkaddr);
+		ret = erofs_rebuild_map_dev(params, inode, &mdev);
+		if (ret)
+			return ret;
+		/* erofs_iflush() resolves the final unified address. */
+		inode->u.i_blkaddr = erofs_blknr(dst_sb, mdev.m_pa) |
+			((u64)mdev.m_deviceid << EROFS_I_BLKADDR_DEV_ID_BIT);
+		return 0;
+	}
+	if (inode->datalayout != EROFS_INODE_CHUNK_BASED) {
 		erofs_err("%s: unsupported datalayout %d ", inode->i_srcpath,
 			  inode->datalayout);
 		return -EOPNOTSUPP;
 	}
 
+	chunkbits = inode->u.chunkbits;
+	if (chunkbits < dst_sb->blkszbits) {
+		erofs_err("%s: chunk size %u is smaller than the target block size %u",
+			  inode->i_srcpath, 1U << chunkbits, 1U << dst_sb->blkszbits);
+		return -EINVAL;
+	}
 	chunksize = 1ULL << chunkbits;
 	count = inode->i_size / chunksize + !!(inode->i_size % chunksize);
 
@@ -301,40 +324,23 @@ static int erofs_rebuild_load_chunk_index(struct erofs_rebuild_params *params,
 		if (!(map.m_flags & EROFS_MAP_MAPPED)) {
 			chunk = erofs_get_unhashed_chunk(dst_sb, 0, EROFS_NULL_ADDR, 0);
 		} else {
-			struct erofs_sb_info *src = inode->sbi;
 			struct erofs_map_dev mdev = {
 				.m_deviceid = map.m_deviceid,
 				.m_pa = map.m_pa,
 			};
 
-			ret = erofs_map_dev(src, &mdev);
+			ret = erofs_rebuild_map_dev(params, inode, &mdev);
 			if (ret)
 				goto err;
-			blkaddr = erofs_blknr(src, mdev.m_pa);
-			/* dif->blocks may be 0; only uniaddr is valid for mapping */
-			if (erofs_blkoff(src, mdev.m_pa)) {
-				ret = -EFSCORRUPTED;
-				goto err;
-			}
-			if (params->force_omit_fsmeta && !mdev.m_deviceid) {
-				erofs_err("%s: file data refers to the source primary device",
-					  inode->i_srcpath);
-				ret = -EINVAL;
-				goto err;
-			}
-			chunk = erofs_get_unhashed_chunk(dst_sb,
-				params->sbi->dev + mdev.m_deviceid - params->force_omit_fsmeta,
-				blkaddr, 0);
+			chunk = erofs_get_unhashed_chunk(dst_sb, mdev.m_deviceid,
+					erofs_blknr(inode->sbi, mdev.m_pa), 0);
 		}
 		if (IS_ERR(chunk)) {
 			ret = PTR_ERR(chunk);
 			goto err;
 		}
 		idx++->chunk = chunk;
-
 	}
-	inode->datalayout = EROFS_INODE_CHUNK_BASED;
-	inode->u.chunkbits = chunkbits;
 	inode->u.chunkformat = EROFS_CHUNK_FORMAT_INDEXES;
 	inode->u.chunkformat |= chunkbits - dst_sb->blkszbits;
 	return 0;
-- 
2.54.0 (Apple Git-157)


