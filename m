Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC0D606A685
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 08:36:01 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0Kz304T5z2ygm;
	Thu, 31 Dec 2026 19:35:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.41
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798706158;
	cv=none; b=kp5g3jiLfGkAkAvAkD0Cm2cS+tpDNCSjiCKewIpLqx1PhoLk2h4fHWL+prrZYpLmHho6rJPzI0LqPy+yUUAsNGjXaEyAlIOgQBXMsLUGSHaK5oWu49AWjAqW+aO47UaeWuU6DUSG53ja+AKkNiBdBI4XvOC93Mxa3PY5zc/UOjY4cLrhf/9LHcjsDxCNhmETCHpq0ap0VihiNYNpcQjQHVxxSWucP4bQ1nfGtkUoMZpIGIt1sF6kiQKdZIwQ1r7R+Sz1feG++OpnOQ72Y4mrSaKrNOZGl53xRFDwxLb7q7zMEJf91oxbKIoUeFAdInJmV3np5DFVT9oV1f1Zhgmc8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798706158; c=relaxed/relaxed;
	bh=IHj9f8nO6FDiye3hh+XBUSs9KGqWBSp0O0rbx5u8AlI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nohjvnAo1fjOnWGuCQg1sAjgu0FH/CF/NChZ0OOuy3e8oZ4mtMt/ejgvHRA7fFQ3h9yNVly9bK3UWltDiGQj6YrzD8A+WhVD/nlSyDqQD1Jcc0NSNko5G183ycn0wXAM+yiQvhqYSIETuU7rHWc8HK41uVu9uAzodtZmZIiBBCP8Zl/AaAHad5OpMOxzAERn9eJq8ZfCQZFr+LUR+oivR4xK5EidZtgv+ZFT2VqpCh43w/Glsr0pcq3O9Qcan4XLD+ixrVC9PmNhHzVGN+qN88GKNthOIvlCiEO8r1uVXIgAo/2YEBWdFWjpa+/e+pL/7BCSJ1kF9Sfmip//td9sIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.41; helo=out28-41.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.41; helo=out28-41.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-41.mail.aliyun.com (out28-41.mail.aliyun.com [115.124.28.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Kz151Vmz2ySD
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 19:35:56 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08107975|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0045869-0.00347912-0.991934;FP=9947226740347209168|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kaHPrIU_1798706147;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kaHPrIU_1798706147 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 16:35:51 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 1/4] erofs-utils: lib: keep full inode numbers in the hardlink cache
Date: Thu, 31 Dec 2026 16:35:40 +0800
Message-ID: <20261231083543.28948-2-hudson@cyzhu.com>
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

The Windows stat wrapper supplies a 64-bit file index, and the cache
stores it as such. Passing the index through ino_t truncates it to 16
bits on MinGW-w64, so the lookup can miss or find a different inode.

Use the same 64-bit type for lookups and stored keys. This also keeps
the full on-disk NID when rebuilding images on hosts with narrow ino_t.

On Windows 11 with NTFS, unpatched experimental assigned separate
EROFS NIDs to two NTFS hardlink pairs. With this series applied, each
pair shared one NID with a link count of two and extracted correctly.

Fixes: f9ceb52fa646 ("erofs-utils: add native Windows support")
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 include/erofs/inode.h | 2 +-
 lib/inode.c           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/erofs/inode.h b/include/erofs/inode.h
index 5051c77..70a0833 100644
--- a/include/erofs/inode.h
+++ b/include/erofs/inode.h
@@ -31,7 +31,7 @@ umode_t erofs_ftype_to_mode(unsigned int ftype, unsigned int perm);
 void erofs_inode_manager_init(void);
 void erofs_insert_ihash(struct erofs_inode *inode);
 void erofs_remove_ihash(struct erofs_inode *inode);
-struct erofs_inode *erofs_iget(dev_t dev, ino_t ino);
+struct erofs_inode *erofs_iget(dev_t dev, u64 ino);
 unsigned int erofs_iput(struct erofs_inode *inode);
 erofs_nid_t erofs_lookupnid(struct erofs_inode *inode);
 int erofs_iflush(struct erofs_inode *inode);
diff --git a/lib/inode.c b/lib/inode.c
index dfd78d3..2e4db90 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -103,7 +103,7 @@ void erofs_remove_ihash(struct erofs_inode *inode)
 }
 
 /* get the inode from the (source) inode # */
-struct erofs_inode *erofs_iget(dev_t dev, ino_t ino)
+struct erofs_inode *erofs_iget(dev_t dev, u64 ino)
 {
 	u32 nr = (ino ^ dev) % ARRAY_SIZE(erofs_ihash);
 	struct list_head *head = &erofs_ihash[nr];

