Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5705B606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 03:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=MRdnZnd9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgd392LtNz2xmV;
	Fri, 04 Dec 2026 14:56:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.209.128.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796356597;
	cv=none; b=ZwE6vZd4e6DGR5wfYSVDiudWvyonul+diaRuAnyK0tpymSvNir3n1OX5XwOw6dlWk9PDfvHai0IKq06jlQu93oczZDgC/UHcbs9NbL7Ea8fBkrndhTypvITUbCkdXTd4qv1ZYksxzNjOI3YIZYRudZmGRnou+uLABDJ6Y2wTmFsBzn2PuhP0fF6bhwrrLf4tHaU9ssuMHdNKRtXrhQyA+c8OJ+9xWmRaahOMM5UFN2bW+HP4z2lqqB3dBfN65MPRI+6RselFjVUBEHxgJTGvU5OiVzWVvH0z/qTGmo7IaqJ2tp0TaM82PVCkjZpvJh35tsLn9NDQBbpu9cNO9XG4+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796356597; c=relaxed/relaxed;
	bh=slVPMXVk6SDT7fwW5/ZNMHT2e/JDOQLCLjgRa0VrlCs=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=DW4lQtq64Mrx4qYwUHYhTpIu8mLAYureEHwe5BvGinN7BrXue1O/xTCycsR8ommcszRwbA81Gi09+Gh8rLhwB/okuaiRoNp94RsNam4LZ+lCYS0KZFriRGf79I+9PPPoSav7eOnS4PQcctUVc1ZPtfygR19lWzuGQ//lOfmsGZiipRILY5VFDyo++iI8ixYh8sBOm4uhLgIM7wQkpLkqqe4T/gDU97S9/YQJRxagrDxpKzALQm8vhesseYn9rHAT8c6ADhcUwQ0FLHf9gJkg6Bx3P4jePLXUXiUOR4QL8F/IcGLr6m+LwxjsFpdVl86PMx21qfSCfltFrdz/KgoEuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=MRdnZnd9; dkim-atps=neutral; spf=pass (client-ip=103.209.128.158; helo=mail-m128158.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=MRdnZnd9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=103.209.128.158; helo=mail-m128158.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m128158.netease.com (mail-m128158.netease.com [103.209.128.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgd360kcZz2xjM
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 14:56:30 +1100 (AEDT)
Received: from localhost.localdomain (unknown [124.243.154.213])
	by smtp.qiye.163.com (Hmail) with ESMTP id 5710f6a42;
	Fri, 4 Dec 2026 11:56:22 +0800 (GMT+08:00)
From: Wenyuan Xu <sereno.xu@deepseek.com>
To: xiang@kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs-utils: reject zero-byte writes when padding chunks
Date: Fri,  4 Dec 2026 03:56:20 +0000
Message-ID: <20261204035620.1268321-1-sereno.xu@deepseek.com>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa23f322acd03a3kunmbb19b147135d36
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTkkaVkxIHU5IH0weGkJDGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSU9IVUpOT1VJSkhZV1kWGg8SFR0UWUFZT0tIVU
	pLSU9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=MRdnZnd9ovT2lf/UAHk6ow7KJvyr9P31cbZGYfhuwSJ7U/7qMXtMw5dtCApVNnlsapvNFyEClilZNrfnlQGSk6CU8z0sedhe8+xS7Jh3OzVERNgk5vZWVsnz5BLrlMhsKX5tgK1gy2RDuwhWwpb/gyGwOkeEJhyiSweCw8AO0Ro=; s=default; c=relaxed/relaxed; d=deepseek.com; v=1;
	bh=slVPMXVk6SDT7fwW5/ZNMHT2e/JDOQLCLjgRa0VrlCs=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a chunk fills only part of its last block, write zero padding
after the payload. The short-write check skips a zero return, so
the chunk can be registered before its padding has been written.

Treat any nonnegative return smaller than the requested padding
length as -EIO.

Signed-off-by: Wenyuan Xu <sereno.xu@deepseek.com>
---
 lib/blobchunk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 5b51d93..712a38a 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -144,7 +144,7 @@ static struct erofs_chunkitem *erofs_get_chunk(struct erofs_sb_info *sbi,
 			padding = erofs_blksiz(sbi) - padding;
 			ret = erofs_io_pwrite(bmgr->vf, zeroed,
 					      pos + size, padding);
-			if (ret > 0 && ret != padding)
+			if (ret >= 0 && ret != padding)
 				ret = -EIO;
 		}
 	} else if (ret >= 0) {
-- 
2.43.0


