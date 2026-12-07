Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFC9606A31F
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 09:19:31 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjc4K2m8yz2yDc;
	Mon, 07 Dec 2026 20:19:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.147.23.51
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796635169;
	cv=none; b=IlC5Q4V9U8KN52hFHmvm/1jmI8l3jl0VGb8VzrLH1kT6wLesIyslWAyS6yYwddot5hcwm/dq7QJvqCB4i+xa/d5b4IAlY6+uXCG4e+GZTXAosvO0nIUGQq+toRb5BRNoN2JU4BchVXa/irh0P/Waj67AhrBrDCMXCKHnN5DGi7L+bhld6LxhHgM0ryIA7GYaoWCbCRGlcB5lpRIf4OYcX+UCV6bsp6KIWKEc8QFHRndPp4yncRF7/pkc034Xcc+6DqHuOflKbtAb1nfYceNSa7gsqihEzt8f3CWfXx7ata0uggWK4svIZRm1Ch4w1bKoH+3kLpPNAzOhf80QtOA1WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796635169; c=relaxed/relaxed;
	bh=KU+cwPkjD9VVW4c38eHfkS4J8v+Dke7GaEx0i0dwk9w=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=kUszcW/T81du9h0zpU4JcYFc6Y5q0XGsRHNO/bsRWo5AgHoTeVwOwDNFdHUVjj88af4Bwsg/qXvqhNfRaiZaiFCu1G2pthrB/C93zLlTlx4klmFqbXijbG20wtUjzIjfsxCRywQxZVqWdpjxbLk+X6AOX5KyUUSeFGvk4KiT+JWjnCfNWzLIXMxKdSTSU6jlG3B7/N/HMz0EQqKeQimXkOMvltQlGDI5881V1zJyJyuvUSwNn0jOgdKvHSHlwmOyEfmiwxq0FT1MbC5qSSpw8vL0kuMACRp/a54Iroein8hgCAL4FcOLwbnRcixhW8eZJrZGhJGsKfLz6tRhRJvRLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lge.com; spf=pass (client-ip=156.147.23.51; helo=lgeamrelo11.lge.com; envelope-from=seula2.lee@lge.com; receiver=lists.ozlabs.org) smtp.mailfrom=lge.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lge.com (client-ip=156.147.23.51; helo=lgeamrelo11.lge.com; envelope-from=seula2.lee@lge.com; receiver=lists.ozlabs.org)
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjc4J1hc3z2y7r
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 20:19:27 +1100 (AEDT)
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.51 with ESMTP; 7 Dec 2026 18:19:23 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: seula2.lee@lge.com
Received: from unknown (HELO aotp..) (10.157.70.65)
	by 156.147.1.127 with ESMTP; 7 Dec 2026 18:19:23 +0900
X-Original-SENDERIP: 10.157.70.65
X-Original-MAILFROM: seula2.lee@lge.com
From: Seula Lee <seula2.lee@lge.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Seula Lee <seula2.lee@lge.com>
Subject: [PATCH] erofs-utils: lib: fix incremental builds without `-z`
Date: Mon,  7 Dec 2026 18:19:21 +0900
Message-Id: <20261207091921.3056486-1-seula2.lee@lge.com>
X-Mailer: git-send-email 2.34.1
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit bb9f75521465 ("erofs-utils: lib: migrate `c_compr_opts`"),
`sbi->available_compr_algs` decides whether files are compressed, but
on incremental builds it is loaded from the base image even if no
compressor is set up for this run:

$ mkfs.erofs -zlz4 img.erofs dir1
$ mkfs.erofs --incremental=data img.erofs dir2 # with a >4KiB file
Segmentation fault (core dumped)

Check if compressors are set up for this run instead.

Fixes: bb9f75521465 ("erofs-utils: lib: migrate `c_compr_opts`")
Signed-off-by: Seula Lee <seula2.lee@lge.com>
---
I hit this crash while testing incremental builds without `-z`.
Before bb9f755, files written by such a build were stored
uncompressed (verified with df0e3b7), so this patch restores that
behavior.
---
 lib/compress.c          | 5 +++++
 lib/inode.c             | 4 ++--
 lib/liberofs_compress.h | 1 +
 lib/remotes/s3.c        | 3 ++-
 lib/tar.c               | 3 ++-
 5 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index fac15b5..5ffca6e 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2476,6 +2476,11 @@ int z_erofs_compress_init(struct erofs_importer *im)
 	return 0;
 }
 
+bool z_erofs_has_compressors(struct erofs_sb_info *sbi)
+{
+	return sbi->zmgr && sbi->zmgr->ccfg[0].enable;
+}
+
 int z_erofs_compress_exit(struct erofs_sb_info *sbi)
 {
 	int i, ret;
diff --git a/lib/inode.c b/lib/inode.c
index 668dd57..8c5ae85 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -2091,7 +2091,7 @@ static int erofs_mkfs_begin_nondirectory(const struct erofs_mkfs_btctx *btctx,
 			goto err_close;
 
 		if (inode->datasource != EROFS_INODE_DATA_SOURCE_REBUILD_BLOB &&
-		    inode->sbi->available_compr_algs &&
+		    z_erofs_has_compressors(inode->sbi) &&
 		    erofs_file_is_compressible(im, inode)) {
 			ctx.ictx = erofs_prepare_compressed_file(im, inode);
 			if (IS_ERR(ctx.ictx)) {
@@ -2418,7 +2418,7 @@ struct erofs_inode *erofs_mkfs_build_special_from_fd(struct erofs_importer *im,
 		return ERR_PTR(ret);
 	}
 
-	if (sbi->available_compr_algs &&
+	if (z_erofs_has_compressors(sbi) &&
 	    erofs_file_is_compressible(im, inode)) {
 		ictx = erofs_prepare_compressed_file(im, inode);
 		if (IS_ERR(ictx))
diff --git a/lib/liberofs_compress.h b/lib/liberofs_compress.h
index 43227a2..7a2b515 100644
--- a/lib/liberofs_compress.h
+++ b/lib/liberofs_compress.h
@@ -30,6 +30,7 @@ int erofs_write_compress_dir(struct erofs_inode *inode, struct erofs_vfile *vf);
 
 int z_erofs_compress_init(struct erofs_importer *im);
 int z_erofs_compress_exit(struct erofs_sb_info *sbi);
+bool z_erofs_has_compressors(struct erofs_sb_info *sbi);
 
 int z_erofs_mt_global_exit(void);
 
diff --git a/lib/remotes/s3.c b/lib/remotes/s3.c
index 882665e..dd7dacb 100644
--- a/lib/remotes/s3.c
+++ b/lib/remotes/s3.c
@@ -20,6 +20,7 @@
 #include "erofs/diskbuf.h"
 #include "erofs/importer.h"
 #include "../liberofs_cache.h"
+#include "../liberofs_compress.h"
 #include "liberofs_rebuild.h"
 #include "liberofs_s3.h"
 #include "liberofs_base64.h"
@@ -1071,7 +1072,7 @@ static int s3erofs_remote_getobject(struct erofs_importer *im,
 		return -EIO;
 
 	resp.pos = 0;
-	if (!sbi->available_compr_algs && im->params->no_datainline) {
+	if (!z_erofs_has_compressors(sbi) && im->params->no_datainline) {
 		unsigned int device_id = im->params->ddev_id_def;
 
 		inode->datalayout = EROFS_INODE_FLAT_PLAIN;
diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..857aa60 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -19,6 +19,7 @@
 #include "liberofs_base64.h"
 #include "liberofs_cache.h"
 #include "liberofs_chunk.h"
+#include "liberofs_compress.h"
 #include "liberofs_gzran.h"
 #include "liberofs_rebuild.h"
 #include "liberofs_sha256.h"
@@ -1220,7 +1221,7 @@ new_inode:
 								 inode->i_size))
 					ret = -EIO;
 			} else if (tar->try_no_reorder &&
-				   !sbi->available_compr_algs &&
+				   !z_erofs_has_compressors(sbi) &&
 				   params->no_datainline) {
 				ret = tarerofs_write_uncompressed_file(inode, tar);
 			} else {

base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
-- 
2.43.0


