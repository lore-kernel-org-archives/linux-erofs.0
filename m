Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48270606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiMnR/TG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Yw4N4jz2xwP;
	Thu, 10 Dec 2026 08:01:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850116;
	cv=none; b=CIiKd3EYcEvB0ezq9I+BrBxlP38hOfzO+Iz5oM5+LxD8Roc/OD5Uzz6i9K41GQkxvw9EsIQ5gGdTC7XSnuEhAOCBmA0vvyXlkk+LwKyCmZ2OyKzFJlPcPRziCA1RI9363QwD+m62NMm9Jbx4DvpW7NDgC8noaAEY1QdSi1ikQucZXCIYx55O54JT4YS0YVLCnsD71tMzhfFlcAdYQt4JdWiNSQparr4wwpUXxX44U2qW7PPK46DG5MOUp4cOnf2NTzxo/D0GzTs0gdj8yAbEq4JGaI5TtWAblcqQH8Gy/gcCryZegJjwNSL5gN2N+wlNz9c8NsfOXY8au3zVNaVKHg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850116; c=relaxed/relaxed;
	bh=Mufnj9LxutUto9KntIHQ70R593A+l7KRKK0umToxfnY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=BLqR1NappYdwT6xnVQjgwYNFVXP4aTwB75bce5xfO/aSYSm4PsHpsSVMxW945yNW3b9yUW/2OkOZCd84NtTUY1EdEqSmKLcyYuFfjlmT1gCDzUl7bp0iRpq/X1c72EbfkPQmoYdkGlMeUMl8A9/W/PqlUUr1LWcw6lbOt1W+aZ1KLifcfeBtaykIAF/PwTy6wphbDwNgkiQQdtrIrOrKFMLRrs6GVFiM39OflUZym5qW2tU0jMR5Ue9P4NE6IWoEmz5m1jlzcj2dVPhRjkFSzFfGUZGYRl6moaUL+pPvq9xfJ88yq+rxNB5P81FlcyCkI8DdSX/eQ3lx3d4762c71g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiMnR/TG; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiMnR/TG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Yv5MnPz2xwN
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46E0A61503;
	Wed,  9 Dec 2026 21:01:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DCB1F0092B;
	Wed,  9 Dec 2026 21:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850113;
	bh=Mufnj9LxutUto9KntIHQ70R593A+l7KRKK0umToxfnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aiMnR/TGrmtvWv1fT4G9jVj+gZAv5oAVsTQbJTndPEaMCPGzM/PHxe0oA2VDMGw98
	 BitlS045rEFQp+sqW03cNXkXNTkExgSM80G4RCtLqEbAU5UkgkbLIz6MUp6PIaBds7
	 Jyj182GPdvcY9DqRkwLwbBNsxzWBRY5+DUtW9xtaVy6spjpQb4VKhk3980hCxlvkXR
	 xSAgY9BIunLsIZo81c8rHg+C82f8RtukB6MaedmnE9sILrMG6rygmQur5ml1qeGU48
	 jN3PckG66TpEqFg6Mf3N+DdD4cLhzaYJ6a+acS4im96gUFjr52lU1VkoycCJ/XTtDw
	 TfiHbjgqqhhIA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:14 +0100
Subject: [PATCH v2 05/10] erofs-utils: lib: add a data source that
 importers open themselves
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-uapi16-manifest-v2-5-1f83b72b0894@kernel.org>
References: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
In-Reply-To: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6548; i=brauner@kernel.org;
 h=from:subject:message-id; bh=733ZyQz7yDTh7kUBLBoAu2NvdTZ9VhQtOY6kz9KFOIU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGkiVYB3RzIynWr2+fCstlXIabjsnGs1QvqC
 FdHY6xnBwCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBpAAKCRCOsFbVPuyx
 LWxHD/9Db25uFLXQ4H1EmiDkNz6Y4EsQc/P0/M2tDSSyeP1qvg0Eq6T/7Iq4k80YxMOknhBfrom
 ehosaJIWd173v0fIa6+3y5JnCHJoOYf4qQG5wtNy8pITmHtIPVGPDzowX5DpPcigDGGG+yXDbHr
 xACMlzTCX2jgwLvHezZkmy5YFoycxQVEofcAW2ATj34K9D7zD1JbB2l+Ub3CMtcoQuIkrTPeec6
 jrRIkfd4+96WygJu6iIiZI7XxV3z5BwN6sZx2INoF1SLJ4Nw+o9XH60NovBNEPnWnhFigkGRwPB
 XTr2iaj3qJNQN58Nu40A9gnApOhQZYJLZQjmPnbF8ljNsXe9cJMtDn2yrPuQ1MYyMMuR49v6lkN
 u2gTjMccdugmzSQYKIBy3c0dAYhTR7zecVUmtQlHjrOWxkW9yCP6R3gTYGFMIC1hjRpCpYN0/Cp
 T5+3U2IM5DlbfcqYV2TW7YBujWpqafeC7lcgRH52HyEj0Gei9Df+Lxccl6bA3CFT6TiDjSUBCm+
 CBJX62Yjv5X0GTzLeAyU/m5p+uK81Ex1nORGPPRkj87x624mcuO9KJP4VhRDqyCKynwTQ3E2eR+
 zD4exqaoZOgdlN1BfyAQplV11x/dJ+LmXF+biovi+/juchcqgho2YKS2+9WGCMoyaKIKx7Ke+gH
 dmN+31Wnj1QYGuA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The data of a regular file comes from a local path, the disk buffer or a
rebuild blob, and lib/inode.c knows how to open each of them. An
importer that has to do more than open a file to get at the data, e.g.
check it against a hash first, has to teach lib/inode.c how. The
importer for UAPI.16 file manifests later in this series is one: it
opens the data below a directory without following symbolic links and
checks it against the hashes of the manifest.

So add EROFS_INODE_DATA_SOURCE_IMPORTER. The importer embeds a struct
erofs_inode_datasrc into its own record of where the data is and points
i_datasrc at it. The ops take the source, as struct erofs_file_delta_ops
take the delta, and live in lib/liberofs_datasrc.h, as only lib/ uses
them.

When the file is written ->open() hands lib/inode.c a descriptor and the
offset the data starts at, the same pair that erofs_diskbuf_getfd()
gives. lib/inode.c seeks to that offset, as for the disk buffer, and
closes the descriptor once the data is written. ->open() runs where the
tree is walked, one file after the other. ->release() frees the source
once the data is written, on the dfops worker if there is one, or when
the inode is put.

This way lib/inode.c doesn't call into any importer, and the tools that
only read images don't link one or the libraries it needs.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/erofs/internal.h |  4 ++++
 lib/Makefile.am          |  1 +
 lib/inode.c              | 18 +++++++++++++++++-
 lib/liberofs_datasrc.h   | 34 ++++++++++++++++++++++++++++++++++
 4 files changed, 56 insertions(+), 1 deletion(-)

diff --git a/include/erofs/internal.h b/include/erofs/internal.h
index 87c7b9a..bdb50e1 100644
--- a/include/erofs/internal.h
+++ b/include/erofs/internal.h
@@ -202,12 +202,15 @@ EROFS_FEATURE_FUNCS(ishare_xattrs, compat, COMPAT_ISHARE_XATTRS)
 #define EROFS_I_Z_INITED	(1 << EROFS_I_Z_INITED_BIT)
 
 struct erofs_diskbuf;
+/* the data source an importer opens itself, see lib/liberofs_datasrc.h */
+struct erofs_inode_datasrc;
 
 #define EROFS_INODE_DATA_SOURCE_NONE		0
 #define EROFS_INODE_DATA_SOURCE_LOCALPATH	1
 #define EROFS_INODE_DATA_SOURCE_DISKBUF		2
 #define EROFS_INODE_DATA_SOURCE_RESVSP		3
 #define EROFS_INODE_DATA_SOURCE_REBUILD_BLOB	4
+#define EROFS_INODE_DATA_SOURCE_IMPORTER	5
 
 enum erofs_idata_type {
 	EROFS_IDATA_TYPE_RAW,
@@ -257,6 +260,7 @@ struct erofs_inode {
 	union {
 		char *i_link;
 		struct erofs_diskbuf *i_diskbuf;
+		struct erofs_inode_datasrc *i_datasrc;
 	};
 	char *rebuild_blobpath;
 	erofs_off_t rebuild_src_dataoff;
diff --git a/lib/Makefile.am b/lib/Makefile.am
index e84030d..0576ba5 100644
--- a/lib/Makefile.am
+++ b/lib/Makefile.am
@@ -28,6 +28,7 @@ noinst_HEADERS = $(top_srcdir)/include/erofs_fs.h \
       $(top_srcdir)/lib/liberofs_cache.h \
       $(top_srcdir)/lib/liberofs_chunk.h \
       $(top_srcdir)/lib/liberofs_compress.h \
+      $(top_srcdir)/lib/liberofs_datasrc.h \
       $(top_srcdir)/lib/liberofs_file_delta.h \
       $(top_srcdir)/lib/liberofs_fragments.h \
       $(top_srcdir)/lib/liberofs_private.h \
diff --git a/lib/inode.c b/lib/inode.c
index 8c17a65..cda68b3 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -27,6 +27,7 @@
 #include "liberofs_cache.h"
 #include "liberofs_chunk.h"
 #include "liberofs_compress.h"
+#include "liberofs_datasrc.h"
 #include "liberofs_fragments.h"
 #include "liberofs_metabox.h"
 #include "liberofs_private.h"
@@ -141,6 +142,8 @@ unsigned int erofs_iput(struct erofs_inode *inode)
 		free(inode->i_diskbuf);
 	} else if (inode->datasource == EROFS_INODE_DATA_SOURCE_REBUILD_BLOB) {
 		free(inode->rebuild_blobpath);
+	} else if (inode->datasource == EROFS_INODE_DATA_SOURCE_IMPORTER) {
+		inode->i_datasrc->ops->release(inode->i_datasrc);
 	} else {
 		free(inode->i_link);
 	}
@@ -1531,7 +1534,8 @@ static int erofs_mkfs_job_write_file(const struct erofs_mkfs_btctx *btctx,
 	struct erofs_inode *inode = ctx->inode;
 	int ret;
 
-	if (inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF &&
+	if ((inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF ||
+	     inode->datasource == EROFS_INODE_DATA_SOURCE_IMPORTER) &&
 	    erofs_os_lseek(ctx->fd, ctx->fpos, SEEK_SET) < 0) {
 		ret = -errno;
 		goto out;
@@ -1560,6 +1564,12 @@ out:
 		inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
 		DBG_BUGON(ctx->fd < 0);
 		close(ctx->fd);
+	} else if (inode->datasource == EROFS_INODE_DATA_SOURCE_IMPORTER) {
+		inode->i_datasrc->ops->release(inode->i_datasrc);
+		inode->i_datasrc = NULL;
+		inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
+		DBG_BUGON(ctx->fd < 0);
+		close(ctx->fd);
 	} else {
 		DBG_BUGON(ctx->fd < 0);
 		close(ctx->fd);
@@ -2084,6 +2094,12 @@ static int erofs_mkfs_begin_nondirectory(const struct erofs_mkfs_btctx *btctx,
 				return -errno;
 			ctx.fpos = inode->rebuild_src_dataoff;
 			break;
+		case EROFS_INODE_DATA_SOURCE_IMPORTER:
+			ctx.fd = inode->i_datasrc->ops->open(inode->i_datasrc,
+							     inode, &ctx.fpos);
+			if (ctx.fd < 0)
+				return ctx.fd;
+			break;
 		default:
 			goto out;
 		}
diff --git a/lib/liberofs_datasrc.h b/lib/liberofs_datasrc.h
new file mode 100644
index 0000000..66b7a6d
--- /dev/null
+++ b/lib/liberofs_datasrc.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0+ OR MIT */
+#ifndef __EROFS_LIB_LIBEROFS_DATASRC_H
+#define __EROFS_LIB_LIBEROFS_DATASRC_H
+
+#include "erofs/internal.h"
+
+struct erofs_inode_datasrc;
+
+/*
+ * The data of a regular file that its importer opens itself when the file
+ * is written, e.g. to check it first: EROFS_INODE_DATA_SOURCE_IMPORTER.
+ */
+struct erofs_inode_datasrc_ops {
+	/*
+	 * Returns a descriptor with the data from *fpos on, which the caller
+	 * closes, or -errno.  It's called where the tree is walked, for one
+	 * file after the other, so it needs no lock of its own.
+	 */
+	int (*open)(struct erofs_inode_datasrc *src, struct erofs_inode *inode,
+		    u64 *fpos);
+	/*
+	 * Frees the source once its data is written, on the dfops worker if
+	 * there is one, or when the inode is put.  So a build that fails can
+	 * leave it, as it can leave the descriptor of a local path open.
+	 */
+	void (*release)(struct erofs_inode_datasrc *src);
+};
+
+/* The importer embeds this in its own record of where the data is. */
+struct erofs_inode_datasrc {
+	const struct erofs_inode_datasrc_ops *ops;
+};
+
+#endif

-- 
2.53.0


