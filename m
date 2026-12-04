Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86599606A681
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=OpoYKffX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jglZK5wvyz2y2J;
	Fri, 04 Dec 2026 19:50:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=160.236.52.141
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796374233;
	cv=none; b=GeEt+cinZfkGwMy8rx2OFu793t+naIRpH+p6n1qu801mXYueMeA1kQBBmCGAhSIOPFRoR8qGYK3ujpIONEOXbfZZctsT6pmwfgIAC8GsCbZN5enT16z2HuBadS3pBjO2F1AQvq+VzlzflVse0L2IgZ9kEI43B2PWZk7YdWdlIzjKkjjntKQXfdXMM5JxjeobGaDRXLI143TPSX/be27w5WaBrMV6YIcAeL+VCZPuaq5tS4dI6NxFyQgwISBxw8QKENcLC6TSfG3B1hOChKrjMs5tgAmkuBUg0K1h0vYojy4+/3Xr4k+YQhQeZ5FI3e29aVvcdNxr22YsQpxGWvW3Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796374233; c=relaxed/relaxed;
	bh=RxONBKXdNlpp4EpIrCSL7YjuDumRAts3fufrOJVu7dU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=SAgq3QaX+cEIKT/iXD7Nn1pbxTX27oGb5WD4NessjIv+YyQrIegsD0QMJXJVVb/eDUIgtu9NKniII9uYMJbShq8hrqUqLJBO3d3RCqVJ2gZhxXlNoCSt5+k+fQiktv0o20PynE/8+WuM0En5veA7p9/eZtsrymvKqlUw52EzrCFKUHygQKEAdjXJeV9XqVkXenx1ZBWvqBHL43GMtGO7/uHn6717bu9zrm9OTglL8wwJEWqXexrsKpJP8VnLzQ9CmeMrB9aaFgCyShxu42SXT6LXUjjzxJ30cOcqmJGHYQfF8/tIyB4RxnkwrIXGCxVrePFeZk4zdBLfuO7FtlPslg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=OpoYKffX; dkim-atps=neutral; spf=pass (client-ip=160.236.52.141; helo=mail-m16023652141.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=OpoYKffX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=160.236.52.141; helo=mail-m16023652141.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m16023652141.xmail.ntesmail.com (mail-m16023652141.xmail.ntesmail.com [160.236.52.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jglZH18Hbz2xLF
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:50:27 +1100 (AEDT)
Received: from localhost.localdomain (unknown [124.243.154.148])
	by smtp.qiye.163.com (Hmail) with ESMTP id 571bce461;
	Fri, 4 Dec 2026 16:50:22 +0800 (GMT+08:00)
From: Wenyuan Xu <sereno.xu@deepseek.com>
To: xiang@kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs-utils: strip overlay impure xattrs with --ovlfs-strip
Date: Fri,  4 Dec 2026 08:50:16 +0000
Message-ID: <20261204085016.1323477-1-sereno.xu@deepseek.com>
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
X-HM-Tid: 0aa2403f547d03a3kunm029dfb4b166283
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTh1MVkIZHx8fSE8dT01MGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSU9IVUpOT1VKT0NZV1kWGg8SFR0UWUFZT0tIVU
	pLSU9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=OpoYKffXHDkWr6UnF0gbvKlEtQsDXC4fyUffGtun/MYRD+7GvCicDyEKf0PXtq1a6qBIbcKILCuFeF/w1+VadIE/BE9LiWVAOQtEHQvZMhq/YEps+2FlPZzafx9+8sSr+xM8U8SzxnZSMq/pccKf9QD0aWV0EsFMANv1LdwYfeI=; s=default; c=relaxed/relaxed; d=deepseek.com; v=1;
	bh=RxONBKXdNlpp4EpIrCSL7YjuDumRAts3fufrOJVu7dU=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mkfs.erofs builds an image from a source directory containing
entries with trusted.overlay.impure, such as an OverlayFS upperdir,
the xattr survives even with --ovlfs-strip=1. The stripping path
clears the opaque and origin xattrs, leaving impure attached.

Simply remove impure extended attribute with --ovlfs-strip.

Signed-off-by: Wenyuan Xu <sereno.xu@deepseek.com>
---
 include/erofs/xattr.h |  1 +
 lib/inode.c           |  1 +
 lib/xattr.c           | 16 ++++++++++++----
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/include/erofs/xattr.h b/include/erofs/xattr.h
index d46d9cc..802dfe5 100644
--- a/include/erofs/xattr.h
+++ b/include/erofs/xattr.h
@@ -26,6 +26,7 @@ struct erofs_importer;
 enum erofs_ovl_xattr {
 	EROFS_OVL_XATTR_OPAQUE,
 	EROFS_OVL_XATTR_ORIGIN,
+	EROFS_OVL_XATTR_IMPURE,
 };
 
 ssize_t erofs_sys_lsetxattr(const char *path, const char *name,
diff --git a/lib/inode.c b/lib/inode.c
index b69eb87..5abfcaa 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -2156,6 +2156,7 @@ static int erofs_mkfs_handle_inode(const struct erofs_mkfs_btctx *ctx,
 	if (params->ovlfs_strip) {
 		erofs_clear_ovl_xattr(inode, EROFS_OVL_XATTR_OPAQUE);
 		erofs_clear_ovl_xattr(inode, EROFS_OVL_XATTR_ORIGIN);
+		erofs_clear_ovl_xattr(inode, EROFS_OVL_XATTR_IMPURE);
 	} else if (inode->whiteouts) {
 		ret = erofs_set_ovl_xattr(inode, EROFS_OVL_XATTR_ORIGIN, NULL, 0);
 		if (ret)
diff --git a/lib/xattr.c b/lib/xattr.c
index 95158e5..749f7f4 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -69,6 +69,9 @@
 #ifndef OVL_XATTR_ORIGIN_POSTFIX
 #define OVL_XATTR_ORIGIN_POSTFIX "origin"
 #endif
+#ifndef OVL_XATTR_IMPURE_POSTFIX
+#define OVL_XATTR_IMPURE_POSTFIX "impure"
+#endif
 #ifndef OVL_XATTR_TRUSTED_PREFIX
 #define OVL_XATTR_TRUSTED_PREFIX XATTR_TRUSTED_PREFIX OVL_XATTR_NAMESPACE
 #endif
@@ -78,6 +81,9 @@
 #ifndef OVL_XATTR_ORIGIN
 #define OVL_XATTR_ORIGIN OVL_XATTR_TRUSTED_PREFIX OVL_XATTR_ORIGIN_POSTFIX
 #endif
+#ifndef OVL_XATTR_IMPURE
+#define OVL_XATTR_IMPURE OVL_XATTR_TRUSTED_PREFIX OVL_XATTR_IMPURE_POSTFIX
+#endif
 
 static ssize_t erofs_sys_llistxattr(const char *path, char *list, size_t size)
 {
@@ -617,6 +623,7 @@ void erofs_inode_clear_digest(struct erofs_inode *inode)
 static const char * const erofs_ovl_xattr_names[] = {
 	[EROFS_OVL_XATTR_OPAQUE] = OVL_XATTR_OPAQUE,
 	[EROFS_OVL_XATTR_ORIGIN] = OVL_XATTR_ORIGIN,
+	[EROFS_OVL_XATTR_IMPURE] = OVL_XATTR_IMPURE,
 };
 
 bool erofs_is_ovl_xattr(const char *name, enum erofs_ovl_xattr type)
@@ -638,11 +645,12 @@ int erofs_set_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type,
 
 void erofs_clear_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type)
 {
-	bool *flag = type == EROFS_OVL_XATTR_OPAQUE ?
-			&inode->opaque : &inode->origin;
-
 	erofs_removexattr(inode, erofs_ovl_xattr_names[type]);
-	*flag = false;
+
+	if (type == EROFS_OVL_XATTR_OPAQUE)
+		inode->opaque = false;
+	else if (type == EROFS_OVL_XATTR_ORIGIN)
+		inode->origin = false;
 }
 
 bool erofs_has_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type)
-- 
2.43.0


