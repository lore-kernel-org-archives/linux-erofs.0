Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1BD606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 15:19:03 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmqpt2RsLz2xfX;
	Sun, 13 Dec 2026 02:19:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.56
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797088742;
	cv=none; b=YpW9bdoOVk3m4h+6ERGmqbguELZJlxza2vzGp9izz/2PAWrKPr4XGc7m0v96XioGTPPpaPFJ97Uny+ElQAuolWElDo74gMLrB09WWzuZpkWxpORZFZrfXUMbAxui0xf/A29KvoX98FBA9GWyVkLVuxUOxrwCnViSebZKAUfAajMhHsDmVeYHjhVmwwEok1v4B1jhzbHlm4qMaNXWl3tKEeQfFfUt9qzlxi89y2JDdxf8rhnkKZ6ZfwD+cwV/sRcFo00BpOrdmb8Vzry7iwNRDz9r4hMfZv+3htf7VGQ7/9Xqh8Vk6yy5dH1EV2GCaxhJy5qAZPJPsrHtXrUMJrLAjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797088742; c=relaxed/relaxed;
	bh=MZHNyIxEQPZRTva7NOfOi2kCFesfyt5XqRyI7fzBN3k=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=IbOI35MibJaXNIOc505t/PTBAS9ExiXVyRGSrJFBWDA88VIt/gz4YHkp1YaMNzs5OkvPnJguvES0rBSi4Gsz/FV213l5/OuVm3csYL9kNkP+fiMDS+LY6knpVM9zmlXksc0GzYW+pCWlX2+DFW8I1L0smBqNHoJ7cWH2qmOWYceGnpYk5ueF4RVBYxSpoPyx6TSqOJb+egHm4L8eRxvIhkmyJpmaufPjgoepMrK/ghUK39gYe7sVdl/NxWrFt0aTYKCqU3ie2tG/OxZJRuJkh/PB3I//Vp9QuCFcOySC1/AIm9po97Z5kkPifdMqhIdQKmNAgyPNVu2UW8s/RCxuNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.56; helo=out28-56.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.56; helo=out28-56.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-56.mail.aliyun.com (out28-56.mail.aliyun.com [115.124.28.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmqps0JKpz2xQr
	for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 02:18:59 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1110023|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00308352-0.000360625-0.996556;FP=10263277239556310148|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kMP-cH8_1797088730;
Received: from HUDSONZHU-MB0.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kMP-cH8_1797088730 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 12 Dec 2026 23:18:51 +0800
From: Chengyu <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH] erofs-utils: lib: recognize OCI whiteout entries
Date: Sat, 12 Dec 2026 23:18:47 +0800
Message-ID: <20261212151847.2363-1-hudson@cyzhu.com>
X-Mailer: git-send-email 2.47.1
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

OCI imports currently store .wh.* entries as regular files. Enable the
existing TAR whiteout conversion so --ovlfs-strip=1 can remove them.

Fixes: 1af0cc1b8395 ("erofs-utils: mkfs: add OCI registry support")
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/remotes/oci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/remotes/oci.c b/lib/remotes/oci.c
index 3e86e91..3180c70 100644
--- a/lib/remotes/oci.c
+++ b/lib/remotes/oci.c
@@ -856,7 +856,7 @@ static int ocierofs_process_tar_stream(struct erofs_importer *importer, int fd,
 				       const struct ocierofs_config *config,
 				       u64 *tar_offset_out)
 {
-	struct erofs_tarfile tarfile = {};
+	struct erofs_tarfile tarfile = { .aufs = true };
 	int ret, decoder, zinfo_fd;
 	struct erofs_vfile vf;
 

base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
-- 
2.47.1


