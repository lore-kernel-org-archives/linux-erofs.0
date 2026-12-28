Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0AC606A685
	for <linux-erofs@archiver.kernel.org>; Mon, 28 Dec 2026 05:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=LXzOsKK7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyQ9Z6835z2xjQ;
	Mon, 28 Dec 2026 16:38:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.195.24.109
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798436306;
	cv=none; b=UB8Sc8U2GBDdf8B4kq8gnTyH2+BQE/yPKdkfU2f0Csx3SDm1WpywnehfV4YhQ1+g0pGjAxiexmBD3+yl0kQvbJnLOGqqPz8UkXM/nGUlgFoGfsSROr74OKySkhsKp4/MRkcTw+eMV8mxYUw+ZyDu6pa90sAyW4nu5iE5276gupwVEUB+tuKNULdJZ1/C/5xxoTNWwbJJDvvHoAfURW7ukHONe5C/vlfAHWPclbSg97/kT0WP73v9MapuK4N2NpeKCDWluEVXKCc/8UABcy2h0d+lky2CvjqB3c5gbETCiy08u8zfWBz8YsPY+ulTT22rqmGMmRGC1sNhnaHglvxtHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798436306; c=relaxed/relaxed;
	bh=ODt/3YgLqZhRyfWjf/RHq4CRImxQ4PrW+mOx3puYePE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=emCM5kwVJn4QqoVMJeZx9eReUNWEGRcNmtfdWC9SMsSnRE2zWLq/tNQ71KUaxIWL0SyagGJ5BG7bXeEur2YmVuG1KRMjipLmvDkLrP45SM07tRt5pAogHE9WXW8NlvLKYnRu3Ag7yjdMcPOpQSAOnqOFpMUgyM/TtJ/D2nsYmywbmlPJxSFuCPFP+TKIFCSvqz/iw+CCPSXh1It+Pfb+GaZqxmyAzlfBX0S03sBclr+8D/oUMGA5w4pyPm9BO/GhShUQid7UEBXRu0bjIlzi0zhuGhsivockakVoffOcmmNE6VaJ0s6KceWDDw9pu4wdE74Scfq+NpWl8GQGhb7xVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=LXzOsKK7; dkim-atps=neutral; spf=pass (client-ip=45.195.24.109; helo=mail-m24109.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=LXzOsKK7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=45.195.24.109; helo=mail-m24109.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 305 seconds by postgrey-1.37 at boromir; Mon, 28 Dec 2026 16:38:22 AEDT
Received: from mail-m24109.xmail.ntesmail.com (mail-m24109.xmail.ntesmail.com [45.195.24.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyQ9V6SwNz2xgv
	for <linux-erofs@lists.ozlabs.org>; Mon, 28 Dec 2026 16:38:22 +1100 (AEDT)
Received: from localhost.localdomain (unknown [124.243.154.152])
	by smtp.qiye.163.com (Hmail) with ESMTP id 726c7d3cc;
	Mon, 28 Dec 2026 13:33:03 +0800 (GMT+08:00)
From: Wenyuan Xu <sereno.xu@deepseek.com>
To: linux-erofs@lists.ozlabs.org,
	xiang@kernel.org
Cc: lkarpinski@nvidia.com
Subject: [PATCH] erofs-utils: rebuild: size inline xattrs before compressed indexes
Date: Mon, 28 Dec 2026 05:32:59 +0000
Message-ID: <20261228053259.1109815-1-sereno.xu@deepseek.com>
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
X-HM-Tid: 0aa2bb234ec503a3kunmefcd1f402c96cb
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT04eVhlCHxofGhpCTEtDGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSU9IVUpOT1VKTklZV1kWGg8SFR0UWUFZT0tIVU
	pLSEpMTU1VSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=LXzOsKK77IN7Chx+96t3U7cwePKH2+8U4qTOnA8PRMeQUTVPoqEsirZh+m6G6yh3CoRhL5hFyNrnEttj+3s9HGO+yV/dd/N4k3PGKICxT5xtQQ6yuIlov4sbqtnw9KfXLfM7rGeox4w4ev2Y5QKHruRLHAeLiPNbd6/LJl5bjgw=; s=default; c=relaxed/relaxed; d=deepseek.com; v=1;
	bh=ODt/3YgLqZhRyfWjf/RHq4CRImxQ4PrW+mOx3puYePE=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A blob-index rebuild can store shared source xattrs inline.  The
source xattr size is needed to locate the compressed indexes, but
using it to align the new indexes can give the wrong size when
inline xattrs take more space.

By the time the indexes are written, the inode has its final xattr
size.  The compact indexes can then exceed the reserved space or
leave a gap before the inline tail, making the file unreadable.

Calculate the destination xattr size after loading the source
extents and before choosing the new index layout.

Fixes: 1c230a485f25 ("erofs-utils: mkfs: support rebuild mode for compressed inodes")
Signed-off-by: Wenyuan Xu <sereno.xu@deepseek.com>
---
When reviewing "erofs-utils: mkfs: support FULLDATA rebuilds for
compressed inodes" series[1], AI agent reports this issue.  Since
this issue also exists in blob-indexd rebuild, I sent this as a
separate fix.

[1] https://lore.kernel.org/all/20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com/
---
 lib/compress.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/compress.c b/lib/compress.c
index 3f7b996..97acb1b 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -19,6 +19,7 @@
 #include "compressor.h"
 #include "erofs/block_list.h"
 #include "erofs/compress_hints.h"
+#include "erofs/xattr.h"
 #ifdef EROFS_MT_ENABLED
 #include "erofs/workqueue.h"
 #endif
@@ -2619,6 +2620,15 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		list_add_tail(&ei->list, &extents);
 		map.m_la += map.m_llen;
 	}
+
+	/*
+	 * Source shared xattrs may become inline on rebuild.
+	 * Recalculate xattr_isize in this case.
+	 */
+	err = erofs_prepare_xattr_ibody(inode, false);
+	if (err)
+		goto err_out;
+
 	inode->z_lclusterbits = sbi->blkszbits;
 	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
 	if (err)
-- 
2.43.0


