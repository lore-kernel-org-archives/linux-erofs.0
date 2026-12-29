Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB60D606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 04:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSDzOa6E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz0902Bgdz30WQ;
	Tue, 29 Dec 2026 15:09:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798517396;
	cv=none; b=ReogUJeTfDyiK2zQv9+mhho9bcn8AHqGUIEb+EMsapzzwMS4tz5b7F4BmW1GOu0MaHYpQSlw5hmxgsaBklhf9XhsYkBJlwygIVH1Gsed5SjH6WoE5sL02S0itdnZB5Ryn7sXKsV8ut6+33STKyf7oK5+svVhN6CnXXmHZeoYtWi2yBm5fK9aVjz3ZJX1rE/0wuk76rDgvjpxytwT5N0RNmJfbMbQerT91+J0JcSw0JQlxZ810WxW8HFR7cD3PtASj3MJGtYC5p2sIMZZaAYLxTVqXf/N+VPnDEQU2bYMR8HmhNNolYz6TH7PN6hCYTJ6boc7eSbAw1GOgzIuUun9ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798517396; c=relaxed/relaxed;
	bh=D/K1gOBZ1wo9uhheGXhBmAf7ubanHs4hwgkWyzdOKhc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=acFdq+YHytr1aw7lHeA0BAB9n6k0wK9LyL+n3/wnY1Lc7mUUjP2lpUTW0XzZEZRvHPTiEN1Tr2NDzOPvQWe3iX2kcYgT4e6V+6AGT9v3VJWzyRca6AQU3zeLkBwAk1J72SikWvSgFiBFDoehTLLkAQR8LT5O43WJvzhC/Ee6toxpf+uYZObWywfLcDXOJlnxiWkKNcRem8UUvVFU59hBjxV1krXuOXh58ZkfXrMPYt7FhWfFczbaEPEu82F99c45ZA1xMTiahSaR/I4vMiHqpqjEE0s+FHyYSWOpL48wq25Bo5E+gZTWBXBa+C1stJo1NHn4OPZQcWtElhczkFhHNA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSDzOa6E; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSDzOa6E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz08z1ybLz30Tf
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 15:09:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76FBD4379D
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 04:09:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C895D1F000D9;
	Tue, 29 Dec 2026 04:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798517392;
	bh=D/K1gOBZ1wo9uhheGXhBmAf7ubanHs4hwgkWyzdOKhc=;
	h=From:To:Cc:Subject:Date;
	b=TSDzOa6EhFlljChN/dkodU3WoDkZfQ9UBgLXdfDbpVli1iOBAMZ+Tu0PohU2iU8W7
	 hgISTXUF17M4b4dOGAHQ06pX59bJGbpaPHo6ePwdF5zq5BcitnqBK12Ybxbb24k86K
	 95UvHlOEqZPD1ub8zceBUNsS8CPq8wTS0T1N0797LPi8woHbGv8Uq7W4VPlWJKj2Ag
	 oyWRS3uQhHXK2pJg+avHRPOhjFRJ2BMb2mqjjh3ZkvuENDM86buceMgWbJU1RpMYNS
	 1cAowNc4anDZnOWXwnqTepbyzdRnwhNLQ8pvJzUK+eHOZaPDG2PrxZidMWavDpT7lR
	 CypKtLeO2s3Pw==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH] erofs-utils: tar: preserve directory markers for legacy entries
Date: Tue, 29 Dec 2026 04:09:37 +0000
Message-ID: <20261229040937.32126-1-xiang@kernel.org>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Trailing slashes are stripped from header and PAX paths before the NUL
typeflag check, so legacy directory entries become regular files.
Importing their children then fails with -ENOTDIR.

Defer stripping trailing slashes until after decoding the entry type,
including paths supplied by PAX and GNU long-name headers.  The common
normalization loop also makes the pathname sentinel unnecessary.

Fixes: 84af3c8d5ddb ("erofs-utils: tar: handle NUL typeflag for legacy tar entries")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/tar.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/lib/tar.c b/lib/tar.c
index 113c690..093a90e 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -496,7 +496,7 @@ int tarerofs_parse_pax_header(struct erofs_iostream *ios,
 
 	while (p < buf + size) {
 		char *kv, *key, *value;
-		int len, n, j;
+		int len, n;
 		/* extended records are of the format: "LEN NAME=VALUE\n" */
 		ret = sscanf(p, "%d %n", &len, &n);
 		if (ret < 1 || len <= n || len > buf + size - p) {
@@ -533,9 +533,6 @@ int tarerofs_parse_pax_header(struct erofs_iostream *ios,
 					ret = -ENOMEM;
 					goto out;
 				}
-				j = strlen(eh->path);
-				while (j && eh->path[j - 1] == '/')
-					eh->path[--j] = '\0';
 			} else if (!strncmp(kv, "linkpath=",
 					sizeof("linkpath=") - 1)) {
 				free(eh->link);
@@ -791,7 +788,7 @@ int tarerofs_parse_tar(struct erofs_importer *im, struct erofs_tarfile *tar)
 	struct erofs_sb_info *sbi = im->sbi;
 	struct erofs_inode *root = im->root;
 	bool whout, opq, e = false;
-	char _path[PATH_MAX + 1], *path = _path + 1;
+	char path[PATH_MAX];
 	erofs_os_stat_t st;
 	mode_t mode;
 	erofs_off_t tar_offset, dataoff;
@@ -925,10 +922,6 @@ out_eot:
 			erofs_info("substituting '.' for empty filename");
 			path[0] = '.';
 			path[1] = '\0';
-		} else {
-			*_path = '\0';
-			while (path[j - 1] == '/')
-				path[--j] = '\0';
 		}
 	}
 
@@ -1024,6 +1017,11 @@ out_eot:
 		goto out;
 	}
 
+	/* Preserve the directory marker until the legacy type is decoded. */
+	j = strlen(eh.path);
+	while (j && eh.path[j - 1] == '/')
+		eh.path[--j] = '\0';
+
 	mode = tarerofs_otoi(th->mode, sizeof(th->mode));
 	if (errno)
 		goto invalid_tar;
-- 
2.47.3


