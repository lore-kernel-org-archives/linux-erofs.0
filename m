Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3255F606A31F
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 08:36:09 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0Kz64JW2z30TP;
	Thu, 31 Dec 2026 19:36:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.84
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798706162;
	cv=none; b=ha/ZDihbv5MkrHN4TPz1xx9DSEEdFABJjspReVE1RqX8ZktL4IHAQE/dMgGEgV+6UynoxKvmRWZq0Gn9rEsRtSzitRfr2QUW1CkckCARMwvS24jgEz2vb4xd8bDYg8GX8cWXjGxzMm9Ta1zswfL3EhycfEvxAu1qMm75JjRKcwP3Mcd6fhVxMOvm6fg/L/zbqhgYfBbe09Yqj3tkcwLchxe2OZYjmLZ2b7eEoFtM+dkVGura6IntPMsHFG4QUV4OqEtYvKiVvi3yXvtXO6264z0gVGQD6F72PL9BDPcHkuHGG9Syc5R80DdA1v5ME9k2z/xhkYpISNpX+CvnvTQHtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798706162; c=relaxed/relaxed;
	bh=EkcKbnYGSDpFZkhLbCKDkN5TzUrG+/7R2Xx281MZEsQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QpQCXca4JYQfbQGkN6EwscTMZ35V5hrUlIb6ekK0IX9u85NUJnnbtqRNNuGyKQ05PADmwSh8+u8Sf5FDVoiD1A354MGw+NjWucA/fJvPKMzahaxVPYXmdQiSENKnqZceEX7+FKAEeCycGFdVTSfnHHW616a+oDXbTi0kB8P+HgK/65hQcEkja0armqmQE80ukZwfMGcGD0YBXurkG8vWFmm74PqSp0r62kLP++qrOjcF6uw11z6AjqHfDtKPFDuOl/03IL31fiJI7SpDFJG5j+LpQb2KUkxX5BAxMeAkuxsf1noBqq9lBScyiwN4sdUSf5/FrbMJW4lbJ5KIUMlgWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.84; helo=out28-84.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.84; helo=out28-84.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-84.mail.aliyun.com (out28-84.mail.aliyun.com [115.124.28.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Kz54WYBz2yRc
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 19:36:01 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1102913|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00202803-9.05993e-05-0.997881;FP=1110194768773186882|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kaHPrNi_1798706152;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kaHPrNi_1798706152 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 16:35:53 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 3/4] erofs-utils: lib: avoid racing on the serial segment count
Date: Thu, 31 Dec 2026 16:35:42 +0800
Message-ID: <20261231083543.28948-4-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261231083543.28948-1-hudson@cyzhu.com>
References: <20261231083543.28948-1-hudson@cyzhu.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

The producer reserves g_ictx by setting seg_num to one under the
mutex.  The writer stores the same value again without holding the
mutex, while the producer may already be checking whether it can
reuse the context for the next file.

Drop the redundant store.  Without threading, g_ictx is the only
context and its segment count is always one, so initialize it once.

On Windows 11 with NTFS, a build without threading produced the same
image from the TAR in issue #65 as all 16 runs of the threaded build.

Fixes: af61e61a8935 ("erofs-utils: mkfs: prepare inter-file multi-threaded compression")
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index b8c4261..90e6cff 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -70,6 +70,8 @@ static struct z_erofs_compress_ictx g_ictx = {
 #ifdef EROFS_MT_ENABLED
 	.mutex = PTHREAD_MUTEX_INITIALIZER,
 	.cond = PTHREAD_COND_INITIALIZER,
+#else
+	.seg_num = 1,
 #endif
 };
 
@@ -2220,7 +2222,6 @@ int erofs_write_compressed_file(struct z_erofs_compress_ictx *ictx)
 	}
 	pstart = erofs_pos(sbi, erofs_mapbh(NULL, bh->block));
 
-	ictx->seg_num = 1;
 	sctx = (struct z_erofs_compress_sctx) {
 		.ictx = ictx,
 		.queue = g_queue,

