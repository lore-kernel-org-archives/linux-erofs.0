Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90218606A31F
	for <linux-erofs@archiver.kernel.org>; Fri,  1 Jan 2027 15:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT8omy5p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k16lJ3mHXz2yQJ;
	Sat, 02 Jan 2027 02:13:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798816412;
	cv=none; b=D3eM0Ou7zC4SXRXPa06N98Krp58I0+p9L7CRdN+8bBx48+kVa8SXb2xqhJ2T04rLeWF1jHyszXZU0pgZl73/0V+SLpuTD2eSpPOupgSvJWab76fAUxCer692eITlA2VECWHVTxyCOrE4OpAIyVRF1M+JkpqSDIsLk7cGNW7yZ2qSBYNnhECii93A6AQ1BwGZyER3Fkk3IQYqAwaLvOzsLdPgMvzjacqnrcDq9Z2ZZduXS9bHVIx+B/BAGuHZtvfL3wMFBKnHX/w2pDSKKNmDTE9Bjrd0osVpcsr8WiiE+MdtftZ4PcmHNxtJ31NxVvZb8mFbkQ15gazfj7wMHTOYcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798816412; c=relaxed/relaxed;
	bh=EblgdwgK0hlGSD6OA9b8rGd7pSytcQ9SIR9j8f/MAU0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZHVLJms3gJ03dVl590rdl2KbselqrjSkfZPsNoUyOaVLyDb9TQVEKOOF+YWVGbjmNhyApjurYwjGUdgpj8goLpR5pLcNtNRkb4L+KE/Q1z2QnMH2DpGdrJtZ1kRQE45on522T5o5YVL7pHFJrDUvxdOkw3C4gd8ae0HueLDVlghyIM9b6kYjuuIPzmlh2Cf3jaFKF6HDhJxeYfmCkhCVvsblDVUuV8RL99I/hk9iaUPsiMZTw+vIRQeq12em2rXfZH+oCgrXlOKH6DF09/6MCWGtW9zpxPoPv1KT1LrKRxTJ/1J1V/OJk+EaISJB6pr9p+bknEJptca6IpodhAGivQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT8omy5p; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT8omy5p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k16lH34b9z2yMK
	for <linux-erofs@lists.ozlabs.org>; Sat, 02 Jan 2027 02:13:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CF1F4380E
	for <linux-erofs@lists.ozlabs.org>; Fri,  1 Jan 2027 15:13:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B99B1F000CA;
	Fri,  1 Jan 2027 15:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798816408;
	bh=EblgdwgK0hlGSD6OA9b8rGd7pSytcQ9SIR9j8f/MAU0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WT8omy5pI6AZJmcTUUwuC4KQhj53V77NC6SaO21IwNIO7NrMwfOjL1Qynkze6Mffw
	 lzZDZgEweNXiHTq41QCA86DXQspSbDHtefrEcnEDP1LOmNeVtvLO3fxsPGI9jhMQuG
	 2uvtbvKBWP/tTbFrF1rDKJHpqObOyC7BNGxRkUlkcBvCm7LXN79UvTSMpHC5vRwdh1
	 bIe3Gmi+zR4yMWdTSOKJ9l2bVxsdxiA2DSOrX8zdNIrvi10Fb+7RJ6CPkgG/zU232e
	 OZxt9vpNoBrqIr4EQKKgBSqrhIu3HfVBvWjC6Fzd+QA0XBWnKV697kQAnzmJrEiq+R
	 DUCsKY7HgIxLw==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH v2 1/2] erofs-utils: lib: honor ignore_mtime in 48-bit inode selection
Date: Fri,  1 Jan 2027 15:13:14 +0000
Message-ID: <20270101151314.42302-1-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101134221.21001-1-xiang@kernel.org>
References: <20270101134221.21001-1-xiang@kernel.org>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 48-bit timestamp range check bypasses ignore_mtime, causing
force-inode-compact builds to fail for out-of-range mtimes.
--ignore-mtime likewise keeps these mtimes in extended inodes.

Preserve mtimes that fit the compact offset range.  For out-of-range
mtimes, use extended inodes unless ignore_mtime is set; otherwise,
replace the mtime with the build time.  Use epoch + build_time since
the epoch alone is only the compact timestamp base in 48-bit layouts.

Reproducer (GNU touch):

  D=$(mktemp -d)
  mkdir "$D/src"
  touch -d @-5 "$D/src/file"
  mkfs/mkfs.erofs -E 48bit,force-inode-compact -T 4294969296 \
      --mkfs-time "$D/img" "$D/src"

The file should use a compact inode with mtime 4294969296.

Fixes: b9866c3 ("erofs-utils: lib: fix compact inode timestamp overflow")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/inode.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index 3f2bf26..e258919 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1273,11 +1273,12 @@ static bool erofs_should_use_inode_extended(struct erofs_importer *im,
 	if (!erofs_is_special_identifier(path) &&
 	    inode->i_mtime != inode->sbi->epoch) {
 		/* Compact mtimes are unsigned 32-bit offsets in 48-bit layouts. */
-		if (erofs_sb_has_48bit(inode->sbi))
-			return inode->i_mtime - inode->sbi->epoch > UINT32_MAX;
+		if (erofs_sb_has_48bit(inode->sbi) &&
+		    inode->i_mtime - inode->sbi->epoch <= UINT32_MAX)
+			return false;
 		if (!params->ignore_mtime)
 			return true;
-		inode->i_mtime = inode->sbi->epoch;
+		inode->i_mtime = inode->sbi->epoch + inode->sbi->build_time;
 	}
 	return false;
 }
-- 
2.47.3


