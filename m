Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1875606A683
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 11:18:34 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz9gX5lMQz2yrC;
	Tue, 29 Dec 2026 22:18:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.66
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798543112;
	cv=none; b=EcYWUw+U9872jrTMjhZ2NirmdcRFGreJxKKcw7Q5YExemEviO/iYGu8eAGNh5i3X+etYb89q11jxKamya9KrpR3aNBnSUFkdRCBF+e2+Xwuu7uZQQDZl5YU3Q/RS/Gmwulujpdr/ujX8ogb7yD4RmOfbcAyxjtLLHfm5hOIH33RTgNQkesvr5ANxOQJRKV5vGx0zEDNPq4y/cAtbFgi6fqLsNTgpny/DHMgwFfo/E3RvBZMQG0XnnuvFslWQ6pAJOzjooTQi/9iWjv+WVlLZlmT2hkiJIYcEeYAELvTnCry0+zzRqn97GIzs///2IUYuh45ZkQL9TkCaI83NyTQqyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798543112; c=relaxed/relaxed;
	bh=sFrVELrVZwwoMaK0Tx4cJZKj/HUWCtkIUBizNuJR1w4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=QeQ5l5BRl/uS7+oNm8xR0SEgEAGB5sBY0xsB5ficRF4mlfbsNqH3C8xatYSGLSavVCdab0nzNfNxJ2LdJRnyZdl7J3HCM2v6JiSEESCd5wFO/G6Nk/QO+YSmlzg4leAHd5rToRXlqYSVlAwuoSx3aEuXQZ9iV2jeW3SGqKm0eGo0/2rrqm9WO8P3WtArebiMgzbn3oiSXOtprG3W76YmLxK6eLZuHMi+UXb4Bw5LiQxeaq6SO4cso1AMSgZlJEqND0Gu7Ryj5xLkg1xxu5o7Z1cASusWnquYC5Z9S0Eb7MVOhLBaIQVW3uiDRn4lW+5ZWEbsxe7P7KCrUJzhVdrhMg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.66; helo=out28-66.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.66; helo=out28-66.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-66.mail.aliyun.com (out28-66.mail.aliyun.com [115.124.28.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz9gW0cnjz2yng
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 22:18:28 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.9191398|0.1744528;CH=green;DM=|AD|false|;DS=CONTINUE|ham_regular_dialog|0.00583631-0.000840164-0.993324;FP=6987458111772050902|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kYtSfTp_1798543098;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kYtSfTp_1798543098 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 19:18:18 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH] erofs: fix STATX_DIOALIGN for files using inode sharing
Date: Tue, 29 Dec 2026 19:18:16 +0800
Message-ID: <20261229111816.8002-1-hudson@cyzhu.com>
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

On a block-backed EROFS mount, statx() reports the device's direct I/O
alignment requirements for every uncompressed regular file. For files
using erofs_ishare_fops, however, erofs_ishare_file_open() rejects
O_DIRECT with -EINVAL before any I/O takes place.

Only report the device alignments for uncompressed files using
erofs_file_fops. Keep STATX_DIOALIGN in the result mask and leave both
alignments at zero for files using erofs_ishare_fops.

Check the file operations selected by erofs_fill_inode() because files
without a usable fingerprint can still use the regular file operations
on an inode_share mount.

Fixes: 34096ba919fd ("erofs: support unencoded inodes for page cache share")
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
Tested on x86-64 with CoreDNS v1.11.1, Alpine 3.22.8 and Ubuntu Base
24.04.5. For each file tree, mkfs.erofs 1.9 built two uncompressed
images with --xattr-inode-digest=trusted.erofs.digest. Both were
mounted on read-only loop devices with inode_share,domain_id=realtest.

For the six files tested, statx() returned 512 for both alignments
before the fix and zero for both afterwards. STATX_DIOALIGN remained
set and open(O_DIRECT) returned EINVAL in both runs.

With sharing disabled, the same three binaries retained their 512-byte
alignments and passed an aligned 4 KiB direct read.

 fs/erofs/inode.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/fs/erofs/inode.c b/fs/erofs/inode.c
index 26ea3790ff21..c5c11ace0067 100644
--- a/fs/erofs/inode.c
+++ b/fs/erofs/inode.c
@@ -327,14 +327,12 @@ int erofs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				  STATX_ATTR_IMMUTABLE);
 
 	/*
-	 * Return the DIO alignment restrictions if requested.
-	 *
-	 * In EROFS, STATX_DIOALIGN is only supported in bdev-based mode
-	 * and uncompressed inodes, otherwise we report no DIO support.
+	 * Files using erofs_ishare_fops reject O_DIRECT at open time.
+	 * Other files on the same mount may still support direct I/O.
 	 */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		stat->result_mask |= STATX_DIOALIGN;
-		if (bdev && !compressed) {
+		if (bdev && !compressed && inode->i_fop == &erofs_file_fops) {
 			stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
 			stat->dio_offset_align = bdev_logical_block_size(bdev);
 		}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

