Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45E7606A32E
	for <linux-erofs@archiver.kernel.org>; Fri, 11 Dec 2026 12:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp52n8rJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm8Ws3VSjz2yYs;
	Fri, 11 Dec 2026 23:48:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:3a::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796993321;
	cv=none; b=fFOIfJX2qdl7oejCL2s3carLwU8mKpJFqRuUIPtEi6Ae1VywcQBgcEkMsrG9TPY/qh7N8qvsmz3XR2i2MEmuBiuOhX1kT++IqfYozLFh4RrVpWKeGYVYYMsEZfUMOF7Y12mm2HswnGy9+u3iNwPTXYw+sqPGV52YCqamebaINuoivaA83F+mjDrSbnqMEURNZIVDYSLuwA/vElXpXq6ptvGqHd0ZE3rGwJncpVy8Ma7YUKipKZJXjJVncgm7WkYtLl/hCkpssa52C/R5CSLW0kDuNu67DhE7ah0dZNio4WNWhTzwc/GPzf8cekS3z64K/QEmzO5VPmd2jfrZ5vEN7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796993321; c=relaxed/relaxed;
	bh=OSMa2MNTU4K4j4PWDbhKY/Fg+7jcS67Q+TtzfOJelT4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=R9dWNZ7tSbdb4r9S1tvNs+TA4sDp5pnBf4+7+uBTOMVaBalrT07+Wbb4dS+6Kwb6NAqlQc7axJ0uq07VqQ+CVGvHDtTNWQPxHoca8J0DxjTCfwYSZGaN2lM30jxbqlduQOSWekjI1D4zuy3a/6d5H8EBQRZcQrdSDVAPndURXw9ZBj0HKSmM9Rw+hFxxY4x5MLuxiTSr3AUgwwXFT1xNMtBoJ49dxIJZshOtvu6z5SH2RWKXk7hJFnzPzQoTlhzgDWWlZSPuQD6S91esggKSDBOVVUNf4UMdqsr5dOZWDBd0OUYmZJKYYY9SCJRkjffDwOIgfxiSSG6K51tPVMznUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp52n8rJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:3a::1; helo=mail-pi2-x01.google.com; envelope-from=enjoyyourlife615@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp52n8rJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:3a::1; helo=mail-pi2-x01.google.com; envelope-from=enjoyyourlife615@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pi2-x01.google.com (mail-pi2-x01.google.com [IPv6:2607:f8b0:4864:3a::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm8Wq6ZKMz2y2f
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 23:48:39 +1100 (AEDT)
Received: by mail-pi2-x01.google.com with SMTP id 41be03b00d2f7-ce19e138c64so23943a12.1
        for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 04:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993317; x=1797598117; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OSMa2MNTU4K4j4PWDbhKY/Fg+7jcS67Q+TtzfOJelT4=;
        b=Yp52n8rJWZUbsumdrgSVaWRZw3AbtV1oVJ/VcxbzSJWI0UUyZnbr0dcCFJ0qfbmAVH
         jeAlY+lidO19GaIweKWsh5/ALD6UPHEVmtEx+8U9ICqJPNRqgv1+udbMJNhoadVscrpX
         UHSPuguRpX2zAdCas7WfduLsqDpoqPLJJvpI9+8Cgw0xnEbl3z8JnLStuQPTANG19Jdh
         qahcYXlVULNnixHXACl+Ymd3uTZHFdhxBJeVDg8VUIrofQFOmVkJvzUXpzcQqqx9KXIk
         Qs9vjOhgLwhWXA1D03omo92MLotxM3kdolYSAOua1Zph9S5+DLalzUCPFAvv+cHUL8g0
         IAIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993317; x=1797598117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OSMa2MNTU4K4j4PWDbhKY/Fg+7jcS67Q+TtzfOJelT4=;
        b=ni4utScVGZqaIGnJETo0kvUaPBkU2srfAOxB6AfTKuuhvtR7eh+NxqTYPWM8YVYTEx
         M414uTQJzjghcY9WJLFZJYV6qGh3QQYlVOkOrGaAFuE6If5m/gFZ7Ro+hcmyk07ATQU1
         r91/jz7zN/zSN7BLSfDXO9W3l3WS4nAPLgbfOfTeuEX/CR0GJBn8ltFwSIQfXHFHOF7R
         w5SfD218QaJsFfZSxRu8bwSjwJ7pPUaVo8KeDzYoj2Y6yQLluArrThctRPdwIrdrT9ox
         WeHZ/klkSJZEJwsp7AHA9N5S2GudcEIj5F2z4jKH3uaeLqm52NbfzKW88axp3hJskpiS
         jAQQ==
X-Gm-Message-State: AB4q+uFHs4g+yfnpr8wNwP1xRTDgN0WH2Sj/ckv2gPud7hf4aVZJ3pfn
	Ped8GmtSut3Rso1INTROVRYu1W7KFVkut5PYyWwN//FHdxMSwrdqzl0X
X-Gm-Gg: AZFdTZd1nGp4v4knur1JgNXy+1/I3NvZE4qNOrVJiOA//ztS4689FECY88OQdi/VHk6
	tcv6/2u4l0QzN1v1Hr/PV+TsDh3+E1BgEpio6zCiJPt6mgKFXFpRT0fsMdwZxlGng+1TUFlMeip
	uvUfh5oB610QcrlXIUWoGHF9hHo3SLxHY7Y74C7iwZUxZq5W63pYs8ZDdTk7vO6Lhq8sWvHNwoq
	lu6pS1tzAhb4aLhQ0TQa0MaGxYwhE1e3jlVN4db1L6OXIA0pCJZSPbGTeqDvMXn5Q7bGQ1Ucmzz
	yADKNDEKUSpLm+qX3LbRsXKIdshz8f23KFFQgFaq1XqCaCapQgaVq/Z2nC1wjAZVY3JjGHf44kn
	tv9nDDbn68z7gJISd/FnVsGv1h+KVdIp7HS6cOvXTVFkHjZPbHz8Y254hOj9/Bco5C7tUZEmiMw
	tAYHMYtGfBxHNaBksGk+OOmD2PePlHD3XacbTLtglSyBWJ1eCYQTqOElatroakoEzEdCsALm7d1
	iU4fF3NfSdd3X/a7WgfKQlgbPyR0G27FlnGZhwpFuWLfswBbfoqR9wyTIC0xS6PvYKzR1NxkqVe
	GoaP2jChvxicN4TXxTB7lRmljP6zl9UwU6M9uMD++YTl9hXM8+HxFOXtv8PUc5RS2yxhZu8HFro
	GzA==
X-Received: by 2002:a05:6a00:a21e:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8e86969a5cdmr971324b3a.0.1796993316842;
        Fri, 11 Dec 2026 04:48:36 -0800 (PST)
Received: from localhost.localdomain ([240a:429f:2200:e549:30f9:9af8:f4f4:d2db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2c28dcbsm1734593b3a.56.2026.12.11.04.48.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:48:36 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: xiang@kernel.org,
	chao@kernel.org
Cc: linux-erofs@lists.ozlabs.org,
	zbestahu@gmail.com,
	jefflexu@163.com,
	sdhavale@google.com,
	hongbohbli@tencent.com,
	guochunhai@vivo.com
Subject: [PATCH] erofs: limit chunk index scanning for direct reads
Date: Fri, 11 Dec 2026 20:48:11 +0800
Message-ID: <20261211124811.39040-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs_map_chunks() scans consecutive chunk indexes up to the end of
the metadata block, even when a direct read needs only one chunk.
Limit the scan to chunks that intersect the requested range, clipped
at EOF.

On arm64 QEMU HVF with a RAM-backed multi-device image and 4 KiB
chunks, seven 4 KiB direct reads mapped 252 to 508 chunks each before
the change and one chunk each after it. Across 16 paired runs, 4 KiB
random direct-read throughput increased by a paired median of 26.0%.
The 1 MiB sequential direct-read result changed by +0.2%.

Codex assisted with implementation and testing.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 fs/erofs/data.c     | 19 +++++++++++++++----
 fs/erofs/internal.h |  1 -
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/erofs/data.c b/fs/erofs/data.c
index 968303afd..cf76b41f3 100644
--- a/fs/erofs/data.c
+++ b/fs/erofs/data.c
@@ -87,7 +87,8 @@ void *erofs_read_metabuf(struct erofs_buf *buf, struct super_block *sb,
 	return erofs_bread(buf, offset, true);
 }
 
-static int erofs_map_chunks(struct inode *inode, struct erofs_map_blocks *map)
+static int erofs_map_chunks(struct inode *inode, struct erofs_map_blocks *map,
+			    bool direct)
 {
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct super_block *sb = inode->i_sb;
@@ -104,6 +105,15 @@ static int erofs_map_chunks(struct inode *inode, struct erofs_map_blocks *map)
 	erofs_off_t endpos = round_up(pos + 1, sb->s_blocksize);
 	u64 last, addr;
 
+	/* Direct I/O only uses the chunks covered by the request. */
+	if (direct) {
+		u64 len = min_t(u64, map->m_llen, inode->i_size - map->m_la);
+		u64 offset = map->m_la & (chunksize - 1);
+		u64 count = round_up(offset + len, chunksize) >> vi->chunkbits;
+
+		endpos = min(endpos, pos + count * unit);
+	}
+
 	idx = erofs_read_metabuf(&buf, sb, pos, erofs_inode_in_metabox(inode));
 	if (IS_ERR(idx))
 		return PTR_ERR(idx);
@@ -148,7 +158,8 @@ static int erofs_map_chunks(struct inode *inode, struct erofs_map_blocks *map)
 	return 0;
 }
 
-int erofs_map_blocks(struct inode *inode, struct erofs_map_blocks *map)
+static int erofs_map_blocks(struct inode *inode, struct erofs_map_blocks *map,
+			    bool direct)
 {
 	struct super_block *sb = inode->i_sb;
 	struct erofs_inode *vi = EROFS_I(inode);
@@ -162,7 +173,7 @@ int erofs_map_blocks(struct inode *inode, struct erofs_map_blocks *map)
 	if (map->m_la >= inode->i_size)
 		goto out;
 	if (vi->datalayout == EROFS_INODE_CHUNK_BASED) {
-		err = erofs_map_chunks(inode, map);
+		err = erofs_map_chunks(inode, map, direct);
 	} else if (tailinline || vi->startblk != EROFS_NULL_ADDR) {
 		pos = erofs_pos(sb, erofs_iblks(inode) - tailinline);
 		map->m_flags = EROFS_MAP_MAPPED;
@@ -298,7 +309,7 @@ static int erofs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 
 	map.m_la = offset;
 	map.m_llen = length;
-	ret = erofs_map_blocks(realinode, &map);
+	ret = erofs_map_blocks(realinode, &map, flags & IOMAP_DIRECT);
 	if (ret < 0)
 		return ret;
 
diff --git a/fs/erofs/internal.h b/fs/erofs/internal.h
index 8363c0c05..bfb62d284 100644
--- a/fs/erofs/internal.h
+++ b/fs/erofs/internal.h
@@ -419,7 +419,6 @@ int erofs_map_dev(struct super_block *sb, struct erofs_map_dev *dev);
 int erofs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		 u64 start, u64 len);
 loff_t erofs_file_llseek(struct file *file, loff_t offset, int whence);
-int erofs_map_blocks(struct inode *inode, struct erofs_map_blocks *map);
 void erofs_onlinefolio_init(struct folio *folio);
 void erofs_onlinefolio_split(struct folio *folio);
 void erofs_onlinefolio_end(struct folio *folio, int err, bool dirty);

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.50.1 (Apple Git-155)


