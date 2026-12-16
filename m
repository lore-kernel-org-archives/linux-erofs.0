Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B4D606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=vgE7bSW2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJN12lkz3cPM;
	Wed, 16 Dec 2026 11:03:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379396;
	cv=none; b=njgOq0cxO8TNoVefeRcd32jUW6JRj/usZ08lurNsWiycy7BsT4CrnBBcjU/byTAFLu3UsU04AvDlMr1mdnlWIN3vo647c87blloMXQ2MZI498TnEXJDmhC99SYWWS6dFhvMu52E1DI8gtXH/2wEIR5RSoBgY62GxQD3Wk1JRDG23/gqcyLl0K4PNOKUnoLFLUNzlXYqzDruWP4ZgwWKlSCEcOVEO2k/XemkuOxhrC6XOejjOxfnNT995IzSwToclFmhhNieIp5m4wDYPNOfl2Hp1eqhgNZQK83iNAjBRb4JTMs3tWrWEw2C8ulU9TaDouYnLeH0kJRV3CHmLY7jbeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379396; c=relaxed/relaxed;
	bh=jx4bZhO3kUOgo4uPFFYceiCse0AgZKecpUtPlLAqLiI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TKh64/ccfdn7cpehA0LRkO3slZf6JoXVyFCrJCAdD6GFihDx5VlvTI+6NTmvuudW6okWDeZpRAgk3ueccd6wg4w67UwRDb0RaRPI4WbsH93+t2OAg9BfuVIV/x/PWbDLhbUcGGOAMeflUCFFy4KmlUqwobR+Xnek94zIawaEWmbeO1UtYw77RUSO9Lh6wBe5PrMwTxU6o4n14t9XQ4WLbZAvDTx/FJfHZoyJNr3fSEg3n1vXRg+iyeSpoVyZL8MgKC7aup2i0LSROatb7En2FFzrjNTkIfPEqNp1VRPZ4HXgiFlGDLRQC7YT/SDGLAHmY+uJGsNdxqgLvnJj0/eX4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=vgE7bSW2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=vgE7bSW2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJM1FPGz3cM8
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:15 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13689095e9.1
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379392; x=1797984192; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jx4bZhO3kUOgo4uPFFYceiCse0AgZKecpUtPlLAqLiI=;
        b=vgE7bSW2UDrdttyIBcn8Up/oKCZlM4QZkCLJ2ok7an15Ord2049uWF5stCzzRRUYgq
         +0YY2v3f88h6h04LIugm8MV7QlfxhsPjU/EHvxtqnJE5vGOkrPdJtE877UQr70PoOWLs
         dNTyleHeSrZt6vU+RgD7d9N/Mas6j93ngOFlhNz4SqPMDQmmaoyrT5gI4CYn48hXnRPd
         McsBa3KZvuUqMhPGN7zynZamWWS5Xg6Kg+lc16xoSueefkE4irm0TpC08VR9W7zDrRPs
         72IfEOdzEiFl/K5IDe/wYgj+qgSQqi56E7GejGhhlqnf6izY9dkkXBzy3WRn5yrHHcUP
         8Hcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379392; x=1797984192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jx4bZhO3kUOgo4uPFFYceiCse0AgZKecpUtPlLAqLiI=;
        b=rZ+AgIrbCYKqGEERI3fDH8hDa7W+qwE/12/n0g9vbG5pEKiN73mqirx7K0b0GbIbBv
         n9Zrxl+8GaQAg5WdpI51J6mEql+H3sGGzzOI/8pQdVQYG/3wcWM9WfhBG14hzJ3exBPZ
         A1WF8iRvrQ7Zg+7/SxcB7iHxHSL/QEh8yiI4jT8Hpkzkx5YSrktwmMAZ1U7CL9KUjQAe
         wnt5rVT+OAjo0hqizxkHL2PkgTbmgWCps+It9lQUfZ+4vPexnRLMjzPPVVtiJskMJKRg
         5/HM4NzGhqdvgCmRr5zTiaa0SBkmrfdHhdL96L3kg4QCwL8EbPhQ4ggxjel6phXp0L/B
         FwLQ==
X-Gm-Message-State: AB4q+uE0QqfhQgo7813bMaJOakuw9uqIhlU4k5H44MkUZM/S8tu3AIVf
	iKDQjuGm5eDfYpouZNgrtYuw4jaX2lOf1Z1oklcx23qlBMTGMtnU2BK0yVU9pcUqzoZyteKJXZs
	VbfUDegg=
X-Gm-Gg: AZFdTZfEQUXV1vJC99AtUwHZWxvJqBCQcTtXooxCEnRAvXamk72S8OdYc6g7MI0Ng+b
	MLx/tH8HcPHClMTbMLszqrblT26PvUpdKAfIh00qNIay44WwFa0FLi9/lZXD5Ie1K+TDALSUZdW
	I46ufvdocYRj8pNdWKfDA3yvAl+9piaGLovGYemeFLY8w3tn46dann/O1NFcV0eD2nPZJRVYTlz
	EGzGQDj/qreq8Vz1JkZL4FcHyip5ld+6UPX4rRhD7zQCi/MH4BJewDa6RcWeCMgg+9iU+4dt06r
	bMcVQJcDP3ooVoEoCgvFcC7oYiblIGzIAEGJ2LkaYmJr0UdpcIk4JJW60JiVwjmx51XWtnWS/z8
	t52UPNSwGM2k5p1Z+AA2yuzpkN1LRuvVvE9+LDgNkgmisvCZj8qJ4iIVVl7C5RVBW5x3WrCrGOp
	rWWp3ufI2XuBjrlaXMrpTfNu3Rb7p1mgDusa88olXqatXjEuXVT3ut1vmJjG+LgUvLSmnok0g26
	p6wssKzuUmiV3b5ovhdJ8OCn3avffAJzQLNqJybqlflauYWQAaofLzjAhDRyCT2gkixMgdNKHIH
	wKXVqpZxtm8iJnCBC5uX3bCOBJBZB63a4hxn9/sUXzrlrtZA3cP6DLBb/Qtknyr4nRpXMv/YffV
	iBBNMTmcb3a+Psg==
X-Received: by 2002:a05:600c:8b2f:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bd936b87e2mr11369795e9.13.1797379391812;
        Tue, 15 Dec 2026 16:03:11 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:11 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 4/9] erofs-utils: lib: fix spurious DBG_BUGON() on large block addresses
Date: Wed, 16 Dec 2026 01:02:55 +0100
Message-ID: <20261216000300.89218-4-xiang.gao@docker.com>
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

erofs_mapbh() returns an erofs_blk_t.  Assigning it to a signed int
can trigger DBG_BUGON() for valid block addresses with bit 31 set.

Check bh->block->blkaddr against EROFS_NULL_ADDR after mapping.

Fixes: 21d84349e79a ("erofs-utils: rearrange on-disk metadata")
Fixes: a17497f0844a ("erofs-utils: introduce inode operations")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/inode.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index b8824e2..06ef019 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -184,7 +184,7 @@ int erofs_allocate_inode_bh_data(struct erofs_inode *inode, erofs_blk_t nblocks,
 	struct erofs_sb_info *sbi = inode->sbi;
 	struct erofs_bufmgr *bmgr;
 	struct erofs_buffer_head *bh;
-	int ret, type;
+	int type;
 
 	if (device_id < 0)
 		bmgr = erofs_metadata_bmgr(sbi, false);
@@ -219,8 +219,8 @@ int erofs_allocate_inode_bh_data(struct erofs_inode *inode, erofs_blk_t nblocks,
 	inode->bh_data = bh;
 
 	/* get blkaddr of the bh */
-	ret = erofs_mapbh(NULL, bh->block);
-	DBG_BUGON(ret < 0);
+	erofs_mapbh(NULL, bh->block);
+	DBG_BUGON(bh->block->blkaddr == EROFS_NULL_ADDR);
 
 	/* write blocks except for the tail-end block */
 	if (device_id < 0)
@@ -1166,9 +1166,9 @@ static int erofs_write_tail_end(struct erofs_importer *im,
 				}
 				inode->lazy_tailblock = false;
 			}
-			ret = erofs_mapbh(NULL, bh->block);
+			erofs_mapbh(NULL, bh->block);
 		}
-		DBG_BUGON(ret < 0);
+		DBG_BUGON(bh->block->blkaddr == EROFS_NULL_ADDR);
 		bmgr = (struct erofs_bufmgr *)bh->block->buffers.fsprivate;
 		pos = erofs_btell(bh, true) - erofs_blksiz(sbi);
 
-- 
2.54.0 (Apple Git-157)


