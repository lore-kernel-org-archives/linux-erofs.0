Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E7606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 21:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUQKDwN0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzQxZ4r95z2y2h;
	Wed, 30 Dec 2026 08:16:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798578994;
	cv=none; b=OdCk/BIk/KuzAYEQT28zaWJrTr17hW4EuVaxOlOyuoSFGDvV3sFxm3IZ22PD05yvWXYw12bKw5Dm2N7kToqs1shI6br2klpqB4nHAFvCMIvTMFKaJrAPDyPfi8gRxSJXG2YtjdnIMhU2hjCdPAiH8pOFozNL7v7t5T+ocbomD6tuYi5/qtjRM0g1jnmSfuVyrhiWf5QjTO0P1DaGHA7jZFm2YlxMhAwBr/6gKU7MB8x9OrXbR537d5nOAB2zfKqZ78WyrGAMPa2ZZfbi+N9ZLZ+jvnHras7kZW/LRDlAohAospszZRdYazqJgwY7TavCfpR6U47cpC9bckfK0dwOMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798578994; c=relaxed/relaxed;
	bh=fRdCtXSSUnaiI+OyABn3OyVz00duaNtAhh1Uor9SnM4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=GkiIPHQBhdPBtIfN4CCCAQNpd9UyioKyCuFNxz+5z3s07qz6o72nF/yTEUvl5sSO7WirnQaZB4WjcW5EauMmmdAh4euTdsA0+gI7Ki6F4Rt6Iv5Ao8QYlvclZunDle2g8Ihn9fUgzdMmRDPZ2MIEFQhq5DgIERgHZA7nPtfIUc0HAldGTaQbRPBndZWCA0C++9/v5BmsC65aPAp0CBK1Z6Yb3/XVXfITecB7q5BIIU6nfwxPws3GNt9YmC4spaOb2Ln6a2B9hZZBvM9g00vtJOC9x0mRs2fOAB023F4lUwb5tyz9ojiBCx2c05//5V7dOsYOcuyZ+ZVn2O8kbHKELw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUQKDwN0; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUQKDwN0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzQxY3HNbz2xyB
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 08:16:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88C4F40424;
	Tue, 29 Dec 2026 21:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0FC1F000DA;
	Tue, 29 Dec 2026 21:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798578990;
	bh=fRdCtXSSUnaiI+OyABn3OyVz00duaNtAhh1Uor9SnM4=;
	h=From:To:Cc:Subject:Date;
	b=FUQKDwN0Nd1JRpFO92HUg3jtkQm6Px5Ih4GO1PSnXa2nK828JgLZ75RMMKdycDW09
	 5G7VBJrQv0LRWWj3Tn+ainC2LRCfVagvpei1jzF2F26GGqDOlDoW+H0M8hPSm+3x0M
	 wDdVpWTU42VNk7b8NuGMsopPSGTDkoXZzclRntFQ0n0AYB6mbS+fv1i4xEBmkwjqPP
	 RaR71dwcO3F/aijUZH/cN4teUOrqs6JwcTb99IqdWNqNs30ueD2uToQf78gC8qcYNM
	 G3DJ5m/KbXaHDCOn79hyL0Oy5ZolJ9r3U6FjMtpZCOP6hN62Ynd3LH+ddlWcJ8NdOK
	 Uqgec5Q1SosRg==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	John Zielke <j.l.zielke@gmail.com>
Subject: [PATCH] erofs-utils: lib: use a separate diskbuf file on ZFS
Date: Tue, 29 Dec 2026 21:16:12 +0000
Message-ID: <20261229211612.6732-1-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reusing the output file for diskbuf makes chunk writes dirty the same
inode queried by SEEK_DATA.  On ZFS, each seek can then force a txg
sync, causing severe slowdowns and write amplification.

Use a separate temporary file on ZFS to avoid this coupling.

Fixes: b022ffb0c662 ("erofs-utils: lib: refactor unencoded chunk handling")
Reported-by: John Zielke <j.l.zielke@gmail.com>
Closes: https://github.com/erofs/erofs-utils/issues/60
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/diskbuf.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/lib/diskbuf.c b/lib/diskbuf.c
index 81ce7d6..bca4567 100644
--- a/lib/diskbuf.c
+++ b/lib/diskbuf.c
@@ -7,6 +7,9 @@
 #include <sys/stat.h>
 #include <unistd.h>
 #include <stdlib.h>
+#ifdef HAVE_SYS_STATFS_H
+#include <sys/statfs.h>
+#endif
 
 /* A simple approach to avoid creating too many temporary files */
 static struct erofs_diskbufstrm {
@@ -89,6 +92,23 @@ int erofs_os_tmpfile(void)
 }
 #endif
 
+#ifndef _WIN32
+static bool erofs_should_force_tmpfile(struct erofs_vfile *vf)
+{
+#if defined(HAVE_SYS_STATFS_H) && defined(HAVE_FSTATFS)
+	struct statfs stfs;
+
+	/*
+	 * On ZFS, SEEK_DATA on a dirty file can wait for a txg sync.
+	 * Keep diskbuf separate so each output chunk doesn't dirty it again.
+	 */
+	if (!vf->ops && !fstatfs(vf->fd, &stfs))
+		return stfs.f_type == 0x2fc12fc1;
+#endif
+	return !!vf->ops;
+}
+#endif
+
 int erofs_diskbuf_init(unsigned int nstrms)
 {
 	struct erofs_diskbufstrm *strm;
@@ -108,7 +128,8 @@ int erofs_diskbuf_init(unsigned int nstrms)
 		 * 2 TiB scratch range.
 		 */
 #ifndef _WIN32
-		if (strm == dbufstrm && !g_sbi.bdev.ops) {
+		if (strm == dbufstrm &&
+		    !erofs_should_force_tmpfile(&g_sbi.bdev)) {
 			strm->devpos = 1ULL << 40;
 			if (!ftruncate(g_sbi.bdev.fd, strm->devpos << 1)) {
 				strm->fd = dup(g_sbi.bdev.fd);
-- 
2.47.3


