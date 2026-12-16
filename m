Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4462606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:47 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqHg20MkLz3cdy;
	Thu, 17 Dec 2026 02:20:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.78
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797434445;
	cv=none; b=drlSpj0Jk0yJJl6kygj2jcATVnIGg95jq1AzKvCNJMXkwLWfdN8IKYAXW/6kOPM/vENxlT8clYaWLjjHsVFah6HBlgbXjsgc/VlGbHDER0lfgHOdnwOs5+pFt92rnSLcWd4mc+gNahdG2Cc1C8QPHqcQCbOz+cHCopZ8kixsKtfpTHffjq1Vk16dNzGHB8pKZuK2nfjfcwKkLHYN/gC+AWC7tKBWsOFfJb0X4VyGfr0vlzV/Wo1K0ApD2VTnGGK9ryAqkHYCBEasGLILuCAJ7o+QM6bPf92J5EI/WMukMWE9Yvonw3ydYG0vDxupGHjgWxs1qm0fxWKejsa2OGXNig==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797434445; c=relaxed/relaxed;
	bh=OlwBEnPKtrQImjCp98yzETklKXqKDjvqjFAjs7wzX4A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UIf6M/JVhXtBQEorappRMUq8G71jmytJxy84pkUbH7ZsYmHioOQRV4rXAB9VGMqMrZYnzCGHwmdMG6sr4K+3WSKwTYhYJnNb0Mvg4dNVUWQdFZlnh3HEWhtAGfZC925Fo7543geZefq4A7S/U4J94vsvA1bqb/pq+maHFCRZIDjgKL5iJMrtvAMjQmHt2cPwCVzRc1dkcro76uPU7kRJtItkOjaNMxnnlg+g/70H4+YXIUD3y+hZPC0T//fNrEC1A5plsFYV6PXLOkeLZsIW3u/amuTBPZqqMqgcTvhK6aw0CX1I68rxrYe8mVTRVlmx22vcSkZOCwhY9B97iTUmRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.78; helo=out28-78.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.78; helo=out28-78.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-78.mail.aliyun.com (out28-78.mail.aliyun.com [115.124.28.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqHg05hKJz3cdT
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 02:20:42 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07440643|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00692721-0.0016404-0.991432;FP=10297197175807035027|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kPSnSAX_1797434432;
Received: from HUDSONZHU-MB0.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kPSnSAX_1797434432 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 23:20:33 +0800
From: Chengyu Zhu <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH v2] erofs-utils: lib: recognize OCI whiteout entries
Date: Wed, 16 Dec 2026 23:20:32 +0800
Message-ID: <50dc6ee480ac70fec50b4e7e2e043d9daddec607.1797434011.git.hudson@cyzhu.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261212151847.2363-1-hudson@cyzhu.com>
References: <20261212151847.2363-1-hudson@cyzhu.com>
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

Enable TAR whiteout conversion for OCI imports. Track inherited entries
at layer boundaries so opaque markers remove only lower-layer children.

Fixes: 1af0cc1b8395 ("erofs-utils: mkfs: add OCI registry support")
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
Changes in v2:
- Track lower-layer entries and remove them when parsing opaque markers,
  preserving current-layer entries, including for root opaque markers.

Tested with richarvey/nginx-php-fpm:1.9.1. Enabling aufs alone leaves four
deleted archives under /var/www/html. v2 removes them and keeps index.php,
matching umoci.

OCI imports and EROFS mounts pass on mainline d74658b96e25 with
--ovlfs-strip=0/1. Overlay mounts pass with strip=0.

 include/erofs/internal.h |  1 +
 include/erofs/tar.h      |  1 +
 lib/remotes/oci.c        |  2 +-
 lib/tar.c                | 42 ++++++++++++++++++++++++++++++----------
 4 files changed, 35 insertions(+), 11 deletions(-)

diff --git a/include/erofs/internal.h b/include/erofs/internal.h
index 87c7b9a..47b5dfd 100644
--- a/include/erofs/internal.h
+++ b/include/erofs/internal.h
@@ -358,6 +358,7 @@ static inline struct erofs_inode *erofs_parent_inode(struct erofs_inode *inode)
 
 #define EROFS_DENTRY_FLAG_VALIDNID	0x01
 #define EROFS_DENTRY_FLAG_FIXUP_PNID	0x02
+#define EROFS_DENTRY_FLAG_TAR_LOWER	0x04
 struct erofs_dentry {
 	struct list_head d_child;	/* child of parent list */
 	union {
diff --git a/include/erofs/tar.h b/include/erofs/tar.h
index cc1df17..d467c70 100644
--- a/include/erofs/tar.h
+++ b/include/erofs/tar.h
@@ -56,6 +56,7 @@ struct erofs_tarfile {
 	int fd;
 	u64 offset;
 	bool index_mode, headeronly_mode, rvsp_mode, aufs;
+	bool oci_layer;
 	bool ddtaridx_mode;
 	bool try_no_reorder;
 };
diff --git a/lib/remotes/oci.c b/lib/remotes/oci.c
index 3e86e91..7e9d969 100644
--- a/lib/remotes/oci.c
+++ b/lib/remotes/oci.c
@@ -856,7 +856,7 @@ static int ocierofs_process_tar_stream(struct erofs_importer *importer, int fd,
 				       const struct ocierofs_config *config,
 				       u64 *tar_offset_out)
 {
-	struct erofs_tarfile tarfile = {};
+	struct erofs_tarfile tarfile = { .aufs = true, .oci_layer = true };
 	int ret, decoder, zinfo_fd;
 	struct erofs_vfile vf;
 
diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..2fb25a5 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -783,6 +783,27 @@ static int tarerofs_write_file_data(struct erofs_inode *inode,
 	return nread < 0 ? nread : 0;
 }
 
+static void tarerofs_update_layer(struct erofs_inode *dir, bool opaque)
+{
+	struct erofs_dentry *d, *next;
+
+	/* ponytail: scan the merged tree per layer; track opaque paths if costly. */
+	list_for_each_entry_safe(d, next, &dir->i_subdirs, d_child) {
+		if (d->type == EROFS_FT_DIR)
+			tarerofs_update_layer(d->inode, opaque);
+		if (opaque && (d->flags & EROFS_DENTRY_FLAG_TAR_LOWER) &&
+		    (d->type != EROFS_FT_DIR ||
+		     list_empty(&d->inode->i_subdirs))) {
+			tarerofs_remove_inode(d->inode);
+			erofs_iput(d->inode);
+			list_del(&d->d_child);
+			free(d);
+		} else if (!opaque) {
+			d->flags |= EROFS_DENTRY_FLAG_TAR_LOWER;
+		}
+	}
+}
+
 int tarerofs_parse_tar(struct erofs_importer *im, struct erofs_tarfile *tar)
 {
 	struct erofs_pax_header eh = tar->global;
@@ -1080,22 +1101,21 @@ out_eot:
 		goto out;
 	}
 
-	if (!d) {
+	if (d && tar->oci_layer)
+		d->flags &= ~EROFS_DENTRY_FLAG_TAR_LOWER;
+	if (opq) {
+		inode = d ? d->inode : root;
+		if (tar->oci_layer)
+			tarerofs_update_layer(inode, true);
+		ret = erofs_set_ovl_xattr(inode, EROFS_OVL_XATTR_OPAQUE, "y", 1);
+		goto out;
+	} else if (!d) {
 		/* some tarballs include '.' which indicates the root directory */
 		if (!S_ISDIR(st.st_mode)) {
 			ret = -ENOTDIR;
 			goto out;
 		}
 		inode = root;
-	} else if (opq) {
-		DBG_BUGON(d->type == EROFS_FT_UNKNOWN);
-		DBG_BUGON(!d->inode);
-		/*
-		 * needed if the tar tree is used soon, thus we have no chance
-		 * to generate it from xattrs.  No impact to mergefs.
-		 */
-		ret = erofs_set_ovl_xattr(d->inode, EROFS_OVL_XATTR_OPAQUE, "y", 1);
-		goto out;
 	} else if (th->typeflag == '1') {	/* hard link cases */
 		struct erofs_dentry *d2;
 		bool dumb;
@@ -1241,6 +1261,8 @@ new_inode:
 	ret = tarerofs_apply_xattrs(inode, &eh.xattrs);
 
 out:
+	if (tar->oci_layer && (ret > 0 || ret == -ENODATA))
+		tarerofs_update_layer(root, false);
 	if (eh.path != path)
 		free(eh.path);
 	free(eh.link);
-- 
2.47.1


