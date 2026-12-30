Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F21A606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 02:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxzz8YbP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzZ2R3pC6z2ySN;
	Wed, 30 Dec 2026 13:36:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798598175;
	cv=none; b=FdcMdJF1NuxMaptcbmcFBxXCeKpBE1s6pyLngR5NT90Ll43fPRh1DhrVHSE+GZzosiEJ2s/2RSpbl/1yAZPPb+UPx6Uvj9eAkuyB6ZhLSU0gWXA65+FJlXLBwuKAR4FKNiay9819caogDBTPCQzRQ91lzwTzvOwANRTwQnGgiHBoGWoN/wavHRPrqAzdDM5WKJAWQvCXya4b6Gz9Nx6IZMfHLJm+EWWLJ/NfICPtb83AghN3I3zM43WtMRH0jLIUx4cU4iam/kn9Wsp2YnHjFw/Vjg9T/PFY3ge1Dkbz203AjC4bW49lj2oP3gOkd/W3JGxNsXVlSmaAlmZ7n04JhA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798598175; c=relaxed/relaxed;
	bh=IDP1FdG1QHCq6+3Pch7DFvJlW7nkZgaqWGJNmzlslvQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=hi/BVj5+/pYzJGymP2xp0m7ZLN0PA1xzqrhtKiGWSvXMYgw6P1KZYCld8m4G3grqD1DzdwQt7P38rrqiJ+pUZTJNjtQe174UUl/Cr6XzGlUsxmJzBFxpmLEtIQtr8hsoz0gNTbJ08feusY7vLB9Qd6PQIQTvixHndviqjXpyPdcxZMaQthu4diGwaL0ufZ3MBKWI4fheJ6d/kh032n0ihUnvfLPE7GMrfgRn9Yx8Am9DskY5Hm+EXwKpIZ1goP4jbjg56v/zu/ygaKCENepOFiIRKcEBWwOf/KpmNFNzD6aqIf0yNsH6JKmJqPQnfT5TGFccCJYSj8l/4nbYLd2r5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxzz8YbP; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxzz8YbP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzZ2Q5Bfcz2xrC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 13:36:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 922D2440AD
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 02:36:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A261F000DA;
	Wed, 30 Dec 2026 02:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598172;
	bh=IDP1FdG1QHCq6+3Pch7DFvJlW7nkZgaqWGJNmzlslvQ=;
	h=From:To:Cc:Subject:Date;
	b=Yxzz8YbPudztWmyQXMmIzQx0y5RF2I3H1btI1TxBcyZjayAdVCLcjWyGGPMSIBp9V
	 KZ3QiyIgGcF/BB/lqi7V0ziD6zPuJbWfFMQ9w88VQWIr1IIDSBfgcfD6NNS6+oKBKu
	 7QIakGWpCC1+7//VYLzJMoSyo5dk5GgXPgQ1NYhKPadXOu/R4W7Zcxc5awG1yXBYxd
	 +NHQxp8qVimCHVkSh3yS3yP2vp+ZFU3ZGVP3rldsf1lTOJBjX/NN3CQsZdBNDfhCl8
	 1aY92Wgq++BN8Cj011ZjQ7BgHrzxCysOTDY7vh+yAskTbwSwrjeBlPQNnTR8fTymw+
	 /SIDMlaQSOPxA==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH 1/5] erofs-utils: lib: fix compact inode timestamp overflow
Date: Wed, 30 Dec 2026 02:35:48 +0000
Message-ID: <20261230023553.33785-1-xiang@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

48-bit compact inodes store mtimes as unsigned 32-bit offsets from the
epoch, but inode selection does not check whether the offsets fit.

Blob-index rebuilds and large tar indexes can enable 48-bit addressing
after importer initialization, leaving the epoch at the build time.
Older mtimes then underflow and are read back 2^32 seconds too late.

Use extended inodes for offsets outside the 32-bit range, and assert
the range when writing compact inodes.  Leave the epoch unchanged to
avoid invalidating other compact inode timestamps.

Fixes: d41a717721a2 ("erofs-utils: mkfs: support 48-bit block addressing for unencoded inodes")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/inode.c b/lib/inode.c
index 00405ba..0a75790 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -855,6 +855,7 @@ int erofs_iflush(struct erofs_inode *inode)
 
 	switch (inode->inode_isize) {
 	case sizeof(struct erofs_inode_compact):
+		DBG_BUGON(inode->i_mtime - sbi->epoch > UINT32_MAX);
 		fmt |= 0 | (inode->datalayout << 1);
 		u.dic.i_xattr_icount = cpu_to_le16(icount);
 		u.dic.i_mode = cpu_to_le16(inode->i_mode);
@@ -1263,8 +1264,10 @@ static bool erofs_should_use_inode_extended(struct erofs_importer *im,
 	if (inode->i_nlink > USHRT_MAX)
 		return true;
 	if (!erofs_is_special_identifier(path) &&
-	    !erofs_sb_has_48bit(inode->sbi) &&
 	    inode->i_mtime != inode->sbi->epoch) {
+		/* Compact mtimes are unsigned 32-bit offsets in 48-bit layouts. */
+		if (erofs_sb_has_48bit(inode->sbi))
+			return inode->i_mtime - inode->sbi->epoch > UINT32_MAX;
 		if (!params->ignore_mtime)
 			return true;
 		inode->i_mtime = inode->sbi->epoch;
-- 
2.47.3


