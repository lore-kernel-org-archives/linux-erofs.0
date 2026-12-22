Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB915606A31A
	for <linux-erofs@archiver.kernel.org>; Tue, 22 Dec 2026 09:35:51 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtqkG1mB0z2ySY;
	Tue, 22 Dec 2026 20:35:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.57
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797932150;
	cv=none; b=XVZMTJbHak2PunPRsDwKM7SC3byhiyFjjTf+4sunGO20s3032h4O6ix5QTO0hoyNfaOv0KkS2sMBMGIkjal044e1lVwoVhLZ2PYRcZCWq6zashL4yhODfVVav/IWAKkOPiO4PpIpCgey2CzPTbZJfStFurxdTBaieTrtKaFEZmUOBc0l/F7/UJfHDzLgC2vSjuQPTC8WMgBqkZgddlH/SUXfQxr9kRDesVN6Jqmtn1naBDopx4SK2D2aZMU/aKIhqvQOdCp+apr5L2pF++z+wTfcbb3d9lWPbizBaT3waWyrYS2ck34C1tJc4OkeVHQjEfpWLl8P6gB+j81VLweFww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797932150; c=relaxed/relaxed;
	bh=zcH1Rkvu51ICxx7Xnv/8hjwL/I/VlFjY5otIjPLiU5k=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=T8Htvxv/LESyfvkbM/iM+RqomGgUHodNCwtXaHo/pQrF2k3AfCvr919yafpw3z8f4h4rVQQEP+EPA77niTtEZ/jNAewg2hJD0dd+i9gfXadVxn6tMwbcH6Ty8sB4I4UrWO35gX3M270kEVjmRCmWEo2PssyFXGE0W7Q5vlS89e7ya+5KrqrCCXzLP+VyjVBmwfTzcFL4ns7p/zdpjfqTxJSVgfbQYVF3CwOmEhrX/JdSeQqaE9P8GWhXsyB4TBW31+b95GYgrvnAQsM5O4QNEtE9vKXP5JTNK8LdUNa2iqGCjm4eiF4XDI036PUsGpTXDs9R74H06g2LYeVEORUo7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.57; helo=out28-57.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.57; helo=out28-57.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-57.mail.aliyun.com (out28-57.mail.aliyun.com [115.124.28.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtqkD66nnz2ySV
	for <linux-erofs@lists.ozlabs.org>; Tue, 22 Dec 2026 20:35:47 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00243569-0.000134509-0.99743;FP=9384131698817369336|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kTfKhPz_1797932139;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kTfKhPz_1797932139 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 17:35:39 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 1/2] erofs-utils: oci: parse image references by manifest digest
Date: Tue, 22 Dec 2026 17:35:36 +0800
Message-ID: <20261222093537.97297-1-hudson@cyzhu.com>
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

For repo@sha256:<hex>, mkfs.erofs treats the colon as a tag
separator and requests /v2/repo@sha256/manifests/<hex>.

Use the digest for manifest lookup even if a tag is also present.
Match containerd's digest syntax by requiring lowercase hexadecimal
of the correct length for SHA-256, SHA-384 or SHA-512. Reject invalid
digests before contacting the registry.

Assisted-by: Codex:gpt-6
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/remotes/oci.c | 51 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/lib/remotes/oci.c b/lib/remotes/oci.c
index 3180c70..9b36c4d 100644
--- a/lib/remotes/oci.c
+++ b/lib/remotes/oci.c
@@ -1042,6 +1042,23 @@ out_auth:
 	return ret;
 }
 
+static bool ocierofs_valid_digest(const char *digest)
+{
+	size_t len;
+
+	if (!strncmp(digest, "sha256:", 7))
+		len = 64;
+	else if (!strncmp(digest, "sha384:", 7))
+		len = 96;
+	else if (!strncmp(digest, "sha512:", 7))
+		len = 128;
+	else
+		return false;
+
+	digest += 7;
+	return strspn(digest, "0123456789abcdef") == len && digest[len] == '\0';
+}
+
 /*
  * ocierofs_parse_ref - Parse OCI image reference string
  * @ctx: OCI context structure
@@ -1051,22 +1068,26 @@ out_auth:
  */
 static int ocierofs_parse_ref(struct ocierofs_ctx *ctx, const char *ref_str)
 {
-	const char *slash, *colon, *dot;
-	const char *repo_part;
-	size_t len;
+	const char *slash, *colon, *dot, *digest;
+	const char *repo_part, *repo_end;
 	char *tmp;
 
 	if (!ctx || !ref_str)
 		return -EINVAL;
 
+	digest = strchr(ref_str, '@');
+	if (digest && !ocierofs_valid_digest(digest + 1)) {
+		erofs_err("invalid OCI manifest digest");
+		return -EINVAL;
+	}
+
 	slash = strchr(ref_str, '/');
 	if (slash) {
 		dot = strchr(ref_str, '.');
 		colon = strchr(ref_str, ':');
 		/* a dot or colon before the slash indicating a registry */
 		if ((dot && dot < slash) || (colon && colon < slash)) {
-			len = slash - ref_str;
-			tmp = erofs_os_strndup(ref_str, len);
+			tmp = erofs_os_strndup(ref_str, slash - ref_str);
 			if (!tmp)
 				return -ENOMEM;
 			free(ctx->registry);
@@ -1080,12 +1101,18 @@ static int ocierofs_parse_ref(struct ocierofs_ctx *ctx, const char *ref_str)
 	}
 
 	colon = strchr(repo_part, ':');
-	if (colon) {
-		len = colon - repo_part;
-		tmp = erofs_os_strndup(repo_part, len);
-	} else {
+	repo_end = colon;
+	if (digest) {
+		/* The colon in the digest is not a tag separator. */
+		if (!repo_end || repo_end > digest)
+			repo_end = digest;
+		if (repo_end == repo_part || repo_end + 1 == digest)
+			return -EINVAL;
+	}
+	if (repo_end)
+		tmp = erofs_os_strndup(repo_part, repo_end - repo_part);
+	else
 		tmp = strdup(repo_part);
-	}
 	if (!tmp)
 		return -ENOMEM;
 
@@ -1104,9 +1131,9 @@ static int ocierofs_parse_ref(struct ocierofs_ctx *ctx, const char *ref_str)
 	free(ctx->repository);
 	ctx->repository = tmp;
 
-	if (colon) {
+	if (digest || colon) {
 		free(ctx->tag);
-		ctx->tag = strdup(colon + 1);
+		ctx->tag = strdup((digest ?: colon) + 1);
 		if (!ctx->tag)
 			return -ENOMEM;
 	}
-- 
2.51.0


