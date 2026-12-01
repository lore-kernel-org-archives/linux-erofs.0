Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BA6606A325
	for <linux-erofs@archiver.kernel.org>; Tue,  1 Dec 2026 02:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=awaqNiM4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdlvj4YSzz2yCP;
	Tue, 01 Dec 2026 13:58:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.224.82.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796093921;
	cv=none; b=nwaAiSvuS+jbBa0QMH2vXs5OQ8nzJBYvGig3StXWgYYEdzRFmh1DPFfy0K7j4Qo5LdnckOUQENRMYTLO5uGCqRXVwU3G3YP5VDl/LBb4uOt/A1tpia3LW9gU2QasYOX06Eck9sVfMJ8FypeiR7EEPvJKJuA5X13vTkVZb+bCRlLq0sx60uo9CgtXbr+sj7mg2j3Q44Yr6w0zfHJMY7E0gqSaKtMXHRm9G/tG03qKRBqlJ6Zla8Zku+yTwqibhjK8w3gTJnZZc38T+kXwfgNY7olajBgVfvRAu2u6yf+Xk16X/tOwAMmrhKmo2spWes8G0oDATtZLZYfsqSLhGGbtbA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796093921; c=relaxed/relaxed;
	bh=yA5roHkAT5SOdihf/hyvwiDbezw9o2Rvql9G1Er+Cpo=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=e18kDiwZyqQELmqdWubLtMA3xmN/QKyJJ5R0CQRr1qEN54u3O1XCkqTRIbVjDdzajotavPQCXZrlUvmJngxnqDYDad/hcGq5diFICTP7XqcsWo07dAvAWZ5MlECRPWtWHvKfHbo3APOGPgwyf3VO4qdWrquwdWDm36MO/GWj2JcBoKrtSzfHd6lc6Z4Qk0cs9cSZt4OQYG60QQU6T3x3nsYCTkuw2JTC7lLnd7KEwmQ/iT+1m3/W8zhj/3K3GgCq/ZnCbXdy3jQxRY55RN2+r+qveunaPqTc9syQnm1mnRSm2sApSNdjCRSPRIjNxhCun3DJggyG0FgtBx5DuNQHwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=awaqNiM4; dkim-atps=neutral; spf=pass (client-ip=156.224.82.13; helo=mail-m8213.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=awaqNiM4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=156.224.82.13; helo=mail-m8213.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m8213.xmail.ntesmail.com (mail-m8213.xmail.ntesmail.com [156.224.82.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdlvf2npTz2xlq
	for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 13:58:35 +1100 (AEDT)
Received: from localhost.localdomain (unknown [124.243.154.171])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569a38185;
	Tue, 1 Dec 2026 10:58:27 +0800 (GMT+08:00)
From: Wenyuan Xu <sereno.xu@deepseek.com>
To: xiang@kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs-utils: mkfs: simplify manifest and rebuild source argument parsing
Date: Tue,  1 Dec 2026 02:58:22 +0000
Message-ID: <20261201025822.722343-1-sereno.xu@deepseek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127040427.99710-4-xiang.gao@docker.com>
References: <20261127040427.99710-4-xiang.gao@docker.com>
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
X-HM-Tid: 0aa22f8a0ff303a3kunm546a9de2d2f225
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHklDVklCHkhITB5OQxgdTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSU9IVUpOT1VKTEpZV1kWGg8SFR0UWUFZT0tIVU
	pLSU9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=awaqNiM4KZPhYfbHVjlSKByOPbgs5KfvEjeeoaYQquQKqrUlaSYUoWIsvqp6z5rBUjFwFgiX8p19Cbk3NdBohmusnQ8uJvpLthCuAeOzyPpigHDlmj2Og3SGET3sX8jISQOQR+JBanvFOTaFMW+APYcJNbC5A/GnH+h2ttWDh84=; c=relaxed/relaxed; s=default; d=deepseek.com; v=1;
	bh=yA5roHkAT5SOdihf/hyvwiDbezw9o2Rvql9G1Er+Cpo=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract helpers for opening rebuild sources and parsing manifest
arguments. Handle the trailing DATADIR in the manifest parser and
reuse the rebuild parser for both forms of image input.

Also drop the redundant bounds check for OCI source argument parsing
as the caller enters mkfs_parse_sources() only when optind < argc.

Signed-off-by: Wenyuan Xu <sereno.xu@deepseek.com>
---
 mkfs/main.c | 127 +++++++++++++++++++++++++++-------------------------
 1 file changed, 65 insertions(+), 62 deletions(-)

diff --git a/mkfs/main.c b/mkfs/main.c
index 0601b83..c154333 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -973,41 +973,83 @@ static void erofs_rebuild_cleanup(void)
 	rebuild_src_count = 0;
 }
 
+static int mkfs_parse_rebuild_sources(int argc, char *argv[], int optind)
+{
+	while (optind < argc) {
+		const char *path = argv[optind++];
+		struct erofs_sb_info *src;
+		int err;
+
+		src = calloc(1, sizeof(*src));
+		if (!src) {
+			erofs_rebuild_cleanup();
+			return -ENOMEM;
+		}
+
+		err = erofs_dev_open(src, path, O_RDONLY);
+		if (err) {
+			free(src);
+			erofs_rebuild_cleanup();
+			return err;
+		}
+
+		/* extra device index starts from 1 */
+		src->dev = ++rebuild_src_count;
+		list_add(&src->list, &rebuild_src_list);
+	}
+	source_mode = EROFS_MKFS_SOURCE_REBUILD;
+	return 0;
+}
+
+static int mkfs_parse_manifest_sources(int argc, char *argv[], int optind)
+{
+	const char *s;
+	erofs_os_stat_t st;
+
+	if (erofs_os_stat((s = argv[argc - 1]), &st))
+		return -ENOENT;
+	if (!S_ISDIR(st.st_mode))
+		return -ENOTDIR;
+	cfg.c_src_path = erofs_os_realpath(s, NULL);
+	if (!cfg.c_src_path)
+		return -ENOENT;
+	if (optind == argc - 1)
+		return 0;
+	return mkfs_parse_rebuild_sources(argc - 1, argv, optind);
+}
+
 static int mkfs_parse_sources(int argc, char *argv[], int optind)
 {
 	erofs_os_stat_t st;
 	int err, fd;
-	char *s, *datadir = NULL;
+	const char *s;
+
+	if (manifest_file)
+		return mkfs_parse_manifest_sources(argc, argv, optind);
 
-	if (manifest_file) {
-		datadir = argv[--argc];
-		if (optind == argc)
-			goto out_datadir;
-	}
 	switch (source_mode) {
 	case EROFS_MKFS_SOURCE_LOCALDIR:
-		err = erofs_os_lstat((s = argv[optind++]), &st);
+		err = erofs_os_lstat((s = argv[optind]), &st);
 		if (err) {
 			erofs_err("failed to stat %s: %s", s,
 				  erofs_strerror(-errno));
 			return -ENOENT;
 		}
-		if (S_ISDIR(st.st_mode)) {
-			if (datadir)
-				return -EINVAL;
-			cfg.c_src_path = erofs_os_realpath(s, NULL);
-			if (!cfg.c_src_path) {
-				erofs_err("failed to parse source directory: %s",
-					  erofs_strerror(-errno));
-				return -ENOENT;
-			}
-			erofs_set_fs_root(cfg.c_src_path);
-		} else {
+		if (!S_ISDIR(st.st_mode)) {
 			cfg.c_src_path = strdup(s);
 			if (!cfg.c_src_path)
 				return -ENOMEM;
-			source_mode = EROFS_MKFS_SOURCE_REBUILD;
+			return mkfs_parse_rebuild_sources(argc, argv, optind);
 		}
+
+		optind++;
+		cfg.c_src_path = erofs_os_realpath(s, NULL);
+		if (!cfg.c_src_path) {
+			erofs_err("failed to parse source directory: %s",
+				  erofs_strerror(-errno));
+			return -ENOENT;
+		}
+		erofs_set_fs_root(cfg.c_src_path);
 		break;
 	case EROFS_MKFS_SOURCE_TAR:
 		cfg.c_src_path = strdup(argv[optind++]);
@@ -1043,14 +1085,9 @@ static int mkfs_parse_sources(int argc, char *argv[], int optind)
 #endif
 #ifdef OCIEROFS_ENABLED
 	case EROFS_MKFS_SOURCE_OCI:
-		if (optind < argc) {
-			cfg.c_src_path = strdup(argv[optind++]);
-			if (!cfg.c_src_path)
-				return -ENOMEM;
-		} else {
-			erofs_err("missing OCI source argument");
-			return -EINVAL;
-		}
+		cfg.c_src_path = strdup(argv[optind++]);
+		if (!cfg.c_src_path)
+			return -ENOMEM;
 		break;
 #endif
 	default:
@@ -1058,44 +1095,10 @@ static int mkfs_parse_sources(int argc, char *argv[], int optind)
 		return -EINVAL;
 	}
 
-	if (source_mode == EROFS_MKFS_SOURCE_REBUILD) {
-		char *srcpath = cfg.c_src_path;
-		struct erofs_sb_info *src;
-
-		do {
-			src = calloc(1, sizeof(struct erofs_sb_info));
-			if (!src) {
-				erofs_rebuild_cleanup();
-				return -ENOMEM;
-			}
-
-			err = erofs_dev_open(src, srcpath, O_RDONLY);
-			if (err) {
-				free(src);
-				erofs_rebuild_cleanup();
-				return err;
-			}
-
-			/* extra device index starts from 1 */
-			src->dev = ++rebuild_src_count;
-			list_add(&src->list, &rebuild_src_list);
-		} while (optind < argc && (srcpath = argv[optind++]));
-	} else if (optind < argc) {
+	if (optind < argc) {
 		erofs_err("unexpected argument: %s\n", argv[optind]);
 		return -EINVAL;
 	}
-out_datadir:
-	if (datadir) {
-		if (erofs_os_stat(datadir, &st))
-			return -errno;
-		if (!S_ISDIR(st.st_mode))
-			return -ENOTDIR;
-		s = erofs_os_realpath(datadir, NULL);
-		if (!s)
-			return -errno;
-		free(cfg.c_src_path);
-		cfg.c_src_path = s;
-	}
 	return 0;
 }
 
-- 
2.43.0


