Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0958606A31F
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 03:57:04 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0CnC4W9rz2yVZ;
	Thu, 31 Dec 2026 14:57:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.67
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798689423;
	cv=none; b=Ogo7RCArMXS1ymm7azRkNmCe4ZjXUq9FGjpHG4/pHTGs7NQIqomL0cv1a/VL0KMRkcTMy9txqQhqYDNBbIdcdRL25Yd0Kjuy1Kwr6hD6PPblre7DK9rfiktSczM4rSz4t709diUrtIWvuZ2fbd2MIU9mQifO8ayuLCNrta8WzD8xXcAyYMFW/3iG0IDid952457YZvzKQcGbyMEj90VqCKVHOsqFdlcA5oB1itYxbYjQ0CZmL0BEz2AYbCDzrFByR7gWw4dwU7Sx5e1wD+hPWJZ/2x5/YdPkrexiGQ2vpanUW3wUWXCLLEIWsATqPUCDP2Q7PYCIRbssTc0NXrnPrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798689423; c=relaxed/relaxed;
	bh=uXRwxIe2WioyXTFd8Fj6k0940KeNg4oZedAUSIhfQtk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=lva8LGbiq8UOBiaPHpIAE1otAI6dPoKgoXsNXYPYkzf3uW8IoZxCW5VF2Nze/wop0sIaBJkeWhMbWd1MT8CRUNqw10THImIgkNWt4ApMKAc3FNpYs++QWpUt0HTMjvBjgKUTc+oN/7T4mqHh/2g2LGMbaG8t97Q/fLBsxZIiWWaVlT1IhpYIocSHcUZphRS1wZtsxj3AlTIwxo5wBoHDpcj08b6upBiox8kInRqWWNa6coHYRliqQgHUFoo30qQMQZqzQolVKaUvcvSgCDgsaDjRQoEQiIHiHODkOwT/ENEe75c9wqvBFGDRr1pWt8fzfcmnM8ILFwSFL7A/KMyLHg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.67; helo=out28-67.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.67; helo=out28-67.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-67.mail.aliyun.com (out28-67.mail.aliyun.com [115.124.28.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0CnB2wmpz2ySY
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 14:56:59 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07452934|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00658401-0.000465641-0.99295;FP=10013470367566882736|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.ka6D1Kn_1798689409;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.ka6D1Kn_1798689409 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 11:56:50 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH] erofs-utils: rebuild: distinguish opaque directories from whiteout hints
Date: Thu, 31 Dec 2026 11:56:48 +0800
Message-ID: <20261231035648.17868-1-hudson@cyzhu.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

Commit 09c3cf55277a ("erofs-utils: lib: check overlay opaque xattr values")
checks xattr values on import.  Rebuild and incremental merges still
treat any trusted.overlay.opaque on a lower directory as "y", hiding
older entries when the value is the whiteout hint "x".

Propagate opacity only for a single-byte "y".

Reproduce as root in an empty directory.

  mkdir mnt
  for i in bottom middle top; do
    mkdir -p "$i/dir"
    echo "$i" > "$i/dir/$i"
  done
  setfattr -n trusted.overlay.opaque -v x middle/dir
  for i in bottom middle top; do
    mkfs.erofs --ovlfs-strip=0 "$i.img" "$i"
  done
  mkfs.erofs --clean=data --ovlfs-strip=0 out.img \
    bottom.img middle.img top.img
  mount -t erofs -o loop,ro out.img mnt
  ls -1 mnt/dir
  getfattr -d -m '^trusted\.overlay\.opaque$' mnt/dir
  umount mnt

Before this fix, only middle and top are visible and the merged
directory has opaque="y".  Afterward, all three files are visible
and the opaque xattr is absent.  A real "y" still hides bottom.

Fixes: 2215039e548d ("erofs-utils: fix opaque handling for merged dirs in rebuild mode")
Fixes: a7cb9e32de42 ("erofs-utils: lib: persist opaque xattrs for incremental build")
Assisted-by: Codex:gpt-6
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 include/erofs/xattr.h | 2 +-
 lib/rebuild.c         | 4 ++--
 lib/xattr.c           | 8 ++++++--
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/include/erofs/xattr.h b/include/erofs/xattr.h
index a917464..d2d6366 100644
--- a/include/erofs/xattr.h
+++ b/include/erofs/xattr.h
@@ -59,7 +59,7 @@ bool erofs_is_ovl_xattr(const char *name, enum erofs_ovl_xattr type);
 int erofs_set_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type,
 			const void *value, size_t size);
 void erofs_clear_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type);
-bool erofs_has_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type);
+bool erofs_ovl_xattr_is_opaque(struct erofs_inode *inode);
 int erofs_read_xattrs_from_disk(struct erofs_inode *inode);
 
 bool erofs_xattr_prefix_matches(const char *key, unsigned int *index,
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 0184dd3..a5cae81 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -568,7 +568,7 @@ static int erofs_rebuild_dirent_iter(struct erofs_dir_context *ctx)
 		 * The lower directory is opaque, so layers below it must stay
 		 * hidden.  Preserve that property on the merged directory.
 		 */
-		if (erofs_has_ovl_xattr(&src, EROFS_OVL_XATTR_OPAQUE))
+		if (erofs_ovl_xattr_is_opaque(&src))
 			ret = erofs_set_ovl_xattr(mergedir,
 						  EROFS_OVL_XATTR_OPAQUE,
 						  "y", 1);
@@ -812,7 +812,7 @@ int erofs_rebuild_load_basedir(struct erofs_inode *dir, u64 *nr_subdirs,
 	}
 
 	/* the lower opaque directory gets merged */
-	if (erofs_has_ovl_xattr(&fakeinode, EROFS_OVL_XATTR_OPAQUE))
+	if (erofs_ovl_xattr_is_opaque(&fakeinode))
 		ret = erofs_set_ovl_xattr(dir, EROFS_OVL_XATTR_OPAQUE, "y", 1);
 	erofs_inode_free_xattrs(&fakeinode);
 	if (ret)
diff --git a/lib/xattr.c b/lib/xattr.c
index e83e75d..bdbe22a 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -658,9 +658,13 @@ void erofs_clear_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type)
 		inode->origin = false;
 }
 
-bool erofs_has_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type)
+bool erofs_ovl_xattr_is_opaque(struct erofs_inode *inode)
 {
-	return erofs_getxattr(inode, erofs_ovl_xattr_names[type], NULL, 0) >= 0;
+	char value;
+	int ret;
+
+	ret = erofs_getxattr(inode, OVL_XATTR_OPAQUE, &value, sizeof(value));
+	return ret == sizeof(value) && value == 'y';
 }
 
 #ifdef WITH_ANDROID

base-commit: 3a167ffbf22b52f8bc8c6ddc0a03b9599efca8d6

