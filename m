Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43DE606A31A
	for <linux-erofs@archiver.kernel.org>; Tue, 22 Dec 2026 02:18:56 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtf273DnFz30YZ;
	Tue, 22 Dec 2026 13:18:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.64
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797905935;
	cv=none; b=WcLeGLF19Bnr4cFtgakHONTGEDTH1Y+dLho/CQNerPqD+99qIag0MzjMXj4AIc7397X7CCur2k1rrSMGRa5e4wEokG9J5RPYycxIwuCbW25VGYkl8hV72i95D+WLjIZNdsbxEOBwRKbrR7zVNui0OHlXjkcfEh2f0JQr4i9Wr2cEu5ooHniWZN7I5pE2+HlHXjFrlGUbZ28nBP7686rVnydHxRAXQ3tq9l9Eicmpx/2wK3q1SdSOVTXl6Mf+71EP5lO1IJYb9avRPk6ny5mXEkf/+K+xUc1P0xcoH5pMnKURgiXrgS/XW7tjI1ZsN63rg3FEwFFYniW3GrRyxi7/Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797905935; c=relaxed/relaxed;
	bh=sGvGNtwBbUCGf8QEbCZABgM+T5qotK6TfkhNOgaGMT8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PL+sbv5hFPhCGGPI9r8RmFBQDb41FAnZXzourCTwwekvdkZhrwqi1R59sSQmJmXWHnaJFB3wiSnYaJGQ4INAfRQmF8ySzzkRUrBYpq/PduohUHfBYP5+oh6NQSD0bCo7GD4IYZ9c0VyHj0y/E1NceUJolrrsyZo1wain0fDUn4FdTgmxZWM2wL7r9dGyOhOZc2QEacbgyAsTyOq3BPqgrX/j1rXIYgqk/WFAUpjriCkeA/sVaSoEfW4r4SOyqloY6/0ThU4OklV9epbxwjZTX2QxP+QPsN6rE83ebgteGUSbIY/coue3lJ/BveVx1au6+Jf8+Woudh8mCeOxjzSANw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.64; helo=out28-64.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.64; helo=out28-64.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-64.mail.aliyun.com (out28-64.mail.aliyun.com [115.124.28.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtf263mV8z30Wd
	for <linux-erofs@lists.ozlabs.org>; Tue, 22 Dec 2026 13:18:53 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.333449|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.000828234-7.47056e-05-0.999097;FP=14983268439891272196|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kTJELYw_1797905923;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kTJELYw_1797905923 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:18:46 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 2/2] erofs-utils: mkfs: make implicit TAR roots reproducible
Date: Tue, 22 Dec 2026 10:18:40 +0800
Message-ID: <20261222021840.94566-2-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261222021840.94566-1-hudson@cyzhu.com>
References: <20261222021840.94566-1-hudson@cyzhu.com>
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

The alpine:3.22 linux/amd64 layer (710f3da1112f) omits a root entry.
With the same UUID and timestamp, --tar=f --ungzip builds by root
and nobody produced different images because the root UID/GID
followed the build user.

Default the root to 0:0 and mode 0755 in clean TAR builds, honoring
forced ownership and explicit TAR roots. Both Alpine builds now
produce byte-identical images.

Assisted-by: Codex:gpt-6
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 mkfs/main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mkfs/main.c b/mkfs/main.c
index 2896d10..49198d1 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -2092,6 +2092,13 @@ int main(int argc, char **argv)
 
 	importer.root = root;
 	if (source_mode == EROFS_MKFS_SOURCE_TAR) {
+		if (!incremental_mode) {
+			root->i_mode = S_IFDIR | 0755;
+			if (importer_params.fixed_uid == -1)
+				root->i_uid = 0;
+			if (importer_params.fixed_gid == -1)
+				root->i_gid = 0;
+		}
 		while (!(err = tarerofs_parse_tar(&importer, &erofstar)))
 			;
 	} else if (source_mode == EROFS_MKFS_SOURCE_REBUILD) {
-- 
2.51.0


