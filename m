Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41855606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 05:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf/JI/eu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz1Mq2RhHz30DH;
	Tue, 29 Dec 2026 16:04:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798520663;
	cv=none; b=fz1LBZxolpU1RvZSBTFVqAxnesY4YTX09NQx4rZbpUmBzygTJoAoTSJQh78Cz6LajtNMG+jNW2EnQksDVgjHY67sxks6cnELShpvS2XjaPDqz8/LdVUAlr78coYqZo9aIScu80VjGowav8c6dEV8n7pdEgpmIDUgi2TKZFPRfzEM2U/+j4pMkyaxQd0bzLjFtPGdHrtpzuI4oqeEbQ3kVjFJIrsNzjdjK9agWt0fhuXBzgjy5FK+iQETjOJQgZI+rZ172W7PLAI25ZRktEhJ+wilP0ZDnhHRuPRMAuy+4XbdPwdlBbyfh8QI6CYIW2TLdtV3CW6jtxNOLS+HNT/Jjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798520663; c=relaxed/relaxed;
	bh=oxEFFVEJ3pJfDe48xdwYBaS6GQHDzRgHL/Ux83ou2gM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=MVsuXznTpP2VH+7Mro3ey7sXOrA67VReGKiR6mApxmquXZFnRvpFpNePOYuEVxRHs6UFuq3UJGf+lTwady7fTABi6thgKCQ05lRub1QE217YGOKrGaF+ObOGbSXITMGIL835VhUVxgHS7y+RldHFNWbjFDmPewmsrvke2OLD3x4F2CSqU4lx+BgWCKjascDltvnUOT83VwKrLQwVGv1OwzaAAvPpZWBidfoBaB1w/Ma4+y9vbbZ2uqgIdYdnwYeQ5INRdngQXb1kgxAkhIrHE2p+2EuK09PT0wAkEgZvNwrGrhwTz+kmWGZAZKVtfSQJEB4w/eaxVGp4RxXEqv5+6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf/JI/eu; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf/JI/eu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz1Mp3T8nz2yqN
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 16:04:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CBDE443A9;
	Tue, 29 Dec 2026 05:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F271F000D9;
	Tue, 29 Dec 2026 05:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520660;
	bh=oxEFFVEJ3pJfDe48xdwYBaS6GQHDzRgHL/Ux83ou2gM=;
	h=From:To:Cc:Subject:Date;
	b=Hf/JI/euPJTA/vIogQAoRdYO35Fa5+JGXb0JUxACxf8Sj2YCBU6GAKgfVxpZnFaEu
	 5RmfEe+2+xNQorMd9hvcG9Z9EnFhxrV7O61bE/QTNt8HGxKdEk+8D1P91AGM6bG9CL
	 Cm+p765iS1lX6aPe3DYWI223bDi5GePSY6QBKVktYv9Razlx9Kk9N2RpMyv+vTqBrr
	 Mxej09ZkXoQ025EP2ul2tmAVHSibTpjig5Vg13L5RUosF31ao37W8AnxmekRnl8kOm
	 CS8j8Pf93YTLxAPhKpU4x3PAdkH8ceJXOBaeHkHG5V4Z6/mt+5f0VtdANEP3sMsTgr
	 VoJjdqAOBy8Lg==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Stepan Koltsov <stepan.koltsov@gmail.com>
Subject: [PATCH] erofs-utils: lib: fix metadata offset truncation beyond 2 GiB
Date: Tue, 29 Dec 2026 05:03:29 +0000
Message-ID: <20261229050330.39386-1-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs_fixup_meta_blkaddr() stores the metadata byte offset in an int.
When the root inode is placed sufficiently far beyond 2 GiB, the offset
is truncated, yielding an invalid metadata block address and root NID.
Debug builds can abort, while release builds emit a corrupt image.

Use s64, as in erofs_lookupnid(), to retain large offsets and preserve
the negative block offset used by the inode metadata zone.

Fixes: 69c673ddf825 ("erofs-utils: mkfs: add optional support for inode meta zone")
Reported-by: Stepan Koltsov <stepan.koltsov@gmail.com>
Closes: https://github.com/erofs/erofs-utils/issues/66
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/inode.c b/lib/inode.c
index dfd78d3..00405ba 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1503,7 +1503,7 @@ static void erofs_fixup_meta_blkaddr(struct erofs_inode *root)
 	struct erofs_buffer_head *const bh = root->bh;
 	struct erofs_sb_info *sbi = root->sbi;
 	int bsz = erofs_blksiz(sbi);
-	int meta_offset = 0;
+	s64 meta_offset = 0;
 	erofs_off_t off;
 
 	erofs_mapbh(NULL, bh->block);
-- 
2.47.3


