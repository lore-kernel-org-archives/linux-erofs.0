Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD069606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 11:23:12 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz9mv2T19z3090;
	Tue, 29 Dec 2026 22:23:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798543391;
	cv=none; b=ImKiopX1eokwJzP7ydVP9wfIlJAc8wj5m6KfMTA6GJlMeRx1n8IZmu/PutQjrvoyLemLbSgu32oPMWU/YU/lbpxF24wUUbELzkZB0l4qjh/4uLqujMYAElSV/ZlhMd1qxQqKm8RpWokq4HqJqgD2mEfQAc3/gU66rqpzeXe3Fi4ysEwzYHHNTv9tNO48Px37d1wMNXK6SC7tSl3eYFXnlL84X3Eqc1n0tkqLrpFxdJ2qPxASi5pmwtscTc7nJRcKMfsiiQT/oGJLIumLfVFRP/Y+1C9fODrKqZq0v4AOtyVYxuNV9GGFXzHiIKW1k6NBc84JCqv+Z0per0lfenYmWA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798543391; c=relaxed/relaxed;
	bh=3Y07mIUg9XAgULOhOnQ+o0f99vuFMWlwCNGcYKt/ggA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=nvCZ6xJoa5Mz7R7Dy+u8wZ82IanKzEUWsMfEZU8+NTQ9nwHAogUua5ZMTwRaAxUIGe9pFYRIODJGmo3FGD9Nny/33OqAFAkckSzXnBUE2IO2cUw/SGv6ZkxIRMHiPr15Yul2jQteLMMqascSCbWu2q9drISRxh361RBdBjbytX6g2wvH0IpSJMJqH4N8UTFOLMobgDXT62MnY2kmZw1020oyIUAyNnV3n4XA057sdAJGjEp6vzIWsARkPMQSkxrztBIN8UOtgFEXUUFUK5/Wt8ubZk1vhlBcAgh7GdlgG63tlGwcPjNvpVbDkKWDuD5kjuph+oLj/JEUr1vfRQFXUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.55; helo=out28-55.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.55; helo=out28-55.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-55.mail.aliyun.com (out28-55.mail.aliyun.com [115.124.28.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz9mt1qMCz2yqN
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 22:23:09 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.265499|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0445235-0.00421522-0.951261;FP=10261491694496695968|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kYoeA1S_1798543382;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kYoeA1S_1798543382 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 19:23:03 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH] erofs: show superblock_share in mount options
Date: Tue, 29 Dec 2026 19:23:01 +0800
Message-ID: <20261229112301.17328-1-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

A file-backed EROFS mount with superblock_share looks like a private
mount in /proc/self/mountinfo and /proc/self/mounts. Recreating the
mount from the reported options silently drops the sharing policy.

The option also affects the mount after setup. As long as the flag is
set, erofs_fc_reconfigure() rejects remounts with -EBUSY even if no
other mount uses the superblock.

Have erofs_show_options() print superblock_share when the flag is set,
just as it does for inode_share.

Fixes: cd4108319bb3 ("erofs: reuse superblock for file-backed mounts")
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 fs/erofs/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 4f615c5dc1e2..f6183806aab3 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -1214,6 +1214,8 @@ static int erofs_show_options(struct seq_file *seq, struct dentry *root)
 		seq_printf(seq, ",fsoffset=%llu", sbi->dif0.fsoff);
 	if (test_opt(opt, INODE_SHARE))
 		seq_puts(seq, ",inode_share");
+	if (test_opt(opt, SUPERBLOCK_SHARE))
+		seq_puts(seq, ",superblock_share");
 	return 0;
 }
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

