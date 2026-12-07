Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E768606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny0k2x5n
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmY1PCfz2ySV;
	Tue, 08 Dec 2026 04:21:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664093;
	cv=none; b=DsGxhZhbKQJvt2C/XJpzrNr21Uvfx/VHTMeNGyd/bf2tA/P6vGB8Kx/8nlxBZjkMKivChP7FkBqJzRKKP/Oc0qgg1pc1O6njDtG+rhBRu/LlPlx6n/+qYQZB/ywoCSC2rYDMPy0ugbNhBxhUGEYTRKDWx2/oojW0xa7pNgzLgrpy9/LxCQFV+2TtJpYEFRaL3WWSShXnIX8e3X4oepnplZHKTSM/PKxKa0ALfzSJQwi8PlICZ8PNOphihqFO6XnYTIUybk1wHhdGtVdYrXjkL3F3x83oSm+nH8J2+9WM2zabeStStAUsSLru+TlQTfgTKOZj1Atg5kO1Yn3p5bAsjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664093; c=relaxed/relaxed;
	bh=KwGP9D/pED+L98LDyxWip6pX6VtEVOj+j97S71bJGqk=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=fJjgwQT2Erc3IQYjwjwVGAeqyWFc/LSFd7+AnfguDY6EFMc9uVOAdWaEwFwAe5NmSaXjr/Y8h+rM/f4T1F7RApwULaI3s1z3PPjqr3KB40+pkUx4UvUeFC7pC5v2J8tRJukaIKIMWquQtJcG4F/6F+utvNMIzl2lHs+k4ZHypj1TUsIq6dM6SY6Yk8y/gWjtUxTNWM79wK7zXKljKPppP5/XcfmwbcEg6eSeUgRwntcSfujF6JY1KLUeGF+y58VCLTZlJsO77ytnb1KRYL3JtD8SHqQG8nJfHIr6wcIFwM9SJ060YF3jscg9GGEOWrd/yQKGqzAJmTAFIedCrlNLKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny0k2x5n; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny0k2x5n;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmX3Fw2z2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:32 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE50441893;
	Mon,  7 Dec 2026 17:21:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A84A1F00A10;
	Mon,  7 Dec 2026 17:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664090;
	bh=KwGP9D/pED+L98LDyxWip6pX6VtEVOj+j97S71bJGqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ny0k2x5n0vrQs86Zs75ZI/xOJ5MSQi8PzlCSWOh+9GD7rcTBX+CAMnyD65FxlWWle
	 8ZBXvCuq9k6dU5cXSUiotH+yJ7KLY8pYD0wxDv4XCrDk+2wlau6PA4UpgWdiQPZ1dd
	 yf/2KKflLDmxUnTL9pRUCX0AlFSRclIbv6/iJCMYy2w38oLW4F1A5RM4RNr0iHMcQ0
	 X6ZA0lGNlEf4OeLLEhOlSP4hqezJsc5eB6BLxLcRY24oIVx7OAK8wZt+HxwD3GgAIj
	 otQoNCSewcyFFXCqArNmf3zjfYuH0oG5HrxycG/Ygyty09/IltErUh47agg2smjkMg
	 hY48gHSgtTbgQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:43 +0100
Subject: [PATCH 05/10] erofs-utils: lib: add a data source that importers
 open themselves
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
Message-Id: <20261207-uapi16-manifest-v1-5-736f6e802064@kernel.org>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
In-Reply-To: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6619; i=brauner@kernel.org;
 h=from:subject:message-id; bh=4nXDM0I/l7ZPPtI8Og80EiG/7TlAM1P4KjObrlvAx1Q=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGsW6vygTk4M5PcAF6x2RRCXiGBtfUVWE+j7rFq6sKJTjkqAz
 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrFur8AAoJEI6wVtU+7LEtmHQQAJvO
 0CO/Cp4PCHHGBw3jJfrCgZGe9iphj/9rSGkcpRsDrEnhIDTK/3i2PWxMlb1EYMPcmTnSU1dQY7+
 TF/KWn3HjLl0EVxkpnqphXmX+2mY1ZbKLETfEP9xj0E8D/AiaJP2nDIgh+Jx7irXMwXw98nkLHn
 h6LqJAImksbNz/HgAUbuAVEYvtFXGm3pnNzGJ6byxymH0opevj+Si/jz80XjEXhAvS9MLh9jqwP
 bFCM+TiZ9zc7oDjmviq2o55rzSaxoEYhQfIDchmGOdrqNVjmU4ljkwnOx97JeW1REEWzLkRON5r
 +HiZNuJnftKdE2lTIxj/QiN5SrV3IGsfQUPZX0asdlpLpmdNFRjFPjAB1082o8Omfp5S27g+zyQ
 8R2v+6ik9Sod6MHQPUkS8t1lzEydmkzndZR3og5PYUvs8Ulsa7Kha0vb31RpkOxvZ/vcuiOq2CR
 iPi6fRUhHC0Hu8lMl+qFTF8axxfgE5AJdNf0rRV435jz8CTPy0y4oG2TbXkPzYy/kwCz9JzkKME
 N+5Ulvm6lbxD9H/n2O2eJB8fbNWk8PP7uWcegSXNPXESD+J4zi9SBeLFDTgQbNtEIdlMoyNTBZc
 HSh87NdUnPGItDX7WRFwn0qlu3H27ruw4BtuqlbYSQqjs4LtQ3PeKcHtSBl7L30X6t2TJXAz1bA
 bApMz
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
check it against a hash first, can't get in without teaching lib/inode.c
about it. The importer for UAPI.16 file manifests later in this series
is one: it opens the data below a directory without following symbolic
links and checks it against the hashes of the manifest.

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

This keeps lib/inode.c free of any importer. So the tools that only read
images don't link an importer or the libraries it needs. Only
mkfs.erofs, which calls the importer, does.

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


