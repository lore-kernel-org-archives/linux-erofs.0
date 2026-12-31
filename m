Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB795606A686
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 08:36:05 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0Kz51LXKz2ySD;
	Thu, 31 Dec 2026 19:36:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.57
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798706161;
	cv=none; b=AhyaNDQ0HiqHCWd6wSgh+yIMwM5TQZKymv4IXpIttCvJ3YC42go2Mkvokp1gAEmMAS9ySQvMws6XLULlrzgbn6Dpqg6/mSC1dXkG/1xeTzQf7GekLN/AyAOBidkv74pJvFsL4RbRAahbG/8LDEvwlwy/ly3F9Em6r/c+Yf114hhWNtKz0CN/NFDirLa+Oky41YGrJs4Lt5rrjoJkMiDo00ta3CUvemTMN3nXzbsnpfL/cyX8KQUQ8Go4n8FFV835S3YSD8D1ItlodvyeSpT5buN0UA7P+reA3gs9wgiNxjGg5kB+AgaXQCNESOR8KCeLA7ITUJjAvy/F6e4cHDea3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798706161; c=relaxed/relaxed;
	bh=g6hNWdDe7vrk4g/s6Ar8wqSzA61Ydjw9Lp/h41WWCqA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hjetYZtPsJa9rrsZo/AgWxrJNQ9IxfKmk6bnqWz9DA2MwtQJek8do7juFGznh3EOntuiwhLXk5coutd54XxOpDEqpAIvvaRcmyDSlxURMpEpmzLATcA4QSTqDXahYCcllkUSoLEfz7Sm1c0BkO4TjFiaxrkPfGFBEaPYMq2DRuuz+7AVX+EU53Cgd7zt9hGKFDRFe0OLr8B7T3FhNB7I6krhK/hzFA5VgfWWtbHFUHnTj33of8LWDqZFDs+YLZ5Hg0mjixo8Z+mxtt9GvYaF5mjzrY/Mtk70A619fJt6yhYWZG6avJ2YhicHklkHqGIU1F17SaPnKkCtJlYH0QoaIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.57; helo=out28-57.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.57; helo=out28-57.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-57.mail.aliyun.com (out28-57.mail.aliyun.com [115.124.28.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Kz41dqGz2yRc
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 19:35:59 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07454264|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00122954-0.000508047-0.998262;FP=5137609093564573042|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kaHPrMR_1798706151;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kaHPrMR_1798706151 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 16:35:52 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Mikhail Malyshev <mike.malyshev@gmail.com>
Subject: [PATCH 2/4] erofs-utils: lib: initialize serial compression locks statically
Date: Thu, 31 Dec 2026 16:35:41 +0800
Message-ID: <20261231083543.28948-3-hudson@cyzhu.com>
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

With --workers=0, z_erofs_mt_global_init() returns before initializing
the mutex and condition variable of g_ictx.  The producer and writer
still use both to hand off the serial compression context.  Zero-filled
storage is not a portable pthread initializer.

Use static initializers so the context is ready regardless of whether
a compression workqueue is created.

On Windows 11 with NTFS, the Alpine TAR from issue #65 timed out
after 120 seconds with --workers=0 on unpatched experimental.
With this series applied, all three runs completed in about 0.3s.

Fixes: b8cc6a36b560 ("erofs-utils: mkfs: implement multi-threaded fragments")
Reported-by: Mikhail Malyshev <mike.malyshev@gmail.com>
Link: https://github.com/erofs/erofs-utils/issues/65
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/compress.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index da265c4..b8c4261 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -66,7 +66,12 @@ struct z_erofs_compress_ictx {		/* inode context */
 #endif
 };
 
-static struct z_erofs_compress_ictx g_ictx;
+static struct z_erofs_compress_ictx g_ictx = {
+#ifdef EROFS_MT_ENABLED
+	.mutex = PTHREAD_MUTEX_INITIALIZER,
+	.cond = PTHREAD_COND_INITIALIZER,
+#endif
+};
 
 struct z_erofs_compress_sctx {		/* segment context */
 	union {
@@ -1980,8 +1985,6 @@ static int z_erofs_mt_global_init(struct erofs_importer *im)
 		}
 		z_erofs_mt_enabled = true;
 	}
-	pthread_mutex_init(&g_ictx.mutex, NULL);
-	pthread_cond_init(&g_ictx.cond, NULL);
 	return 0;
 }
 

