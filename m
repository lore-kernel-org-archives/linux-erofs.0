Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A06606A31A
	for <linux-erofs@archiver.kernel.org>; Tue, 22 Dec 2026 09:35:52 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtqkG3RYJz2ySV;
	Tue, 22 Dec 2026 20:35:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.85
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797932150;
	cv=none; b=LmM5uwjis3f5hKRGrNmTw9wYpHDKRruRV5ua3Qx8HNtP7joPK5AkEG4DKjGP08ECdQ+Ark+/jiOXIeDFpPa8PpRK5RkBiDvu1Kc82IzJPo5CJ9Jt1w/C15KHxX92IhQ1yeFgJozAbbqlc+pXgwQWhFAg6F21tT/e7htr3TZw35TRIQ3WrttEV8rxcPCV/bX36aEsV0xunVZSpos4kHoS26rpeSi5ffSJGXW6jiaAMCChgIIsr5SmpTKPTUN2X9ZPAL/B7pfsT/bljCjyidCsx30YJw5IF+0ycCc6YVFDGuPsEndWj3kFOR6Ot7OTZ1kbhRJCsGFMJX1JGcUyC2n38Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797932150; c=relaxed/relaxed;
	bh=amF8UfYr8q9WMgq+VguQjSeb8Phuw+47CrjMA9umNvs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AHKQUkWJE0811aIIeeFhX5vr5ip8WSBh+5d88MNcDE0xEDGcYK+mmc16jc9uoD7YM0N9dC3eTRGgDTkMupBJVbjcuIqkKz8wspz4gd2VjyYLPmGbuJxVAPRE1jufAUqZdLfkGEAJOvbqABSjBVEjkCsxQdxFSmmdwZs+hY98U7jCHoOuRqpaFV2/W7x5XU9vASz6cNWthhpWmtera8As/eOBUqDritVgDWnf952OrSVNrJHasL89fOluO/t6d+AhnvALmU8K+2YWot/dzLjh/d2dO6XHAVynUacNRtl9TRbWyA4As4geyUH4RusSMKBsniKz7wbWFOrYoTJxq+yzaA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.85; helo=out28-85.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.85; helo=out28-85.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-85.mail.aliyun.com (out28-85.mail.aliyun.com [115.124.28.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtqkD65tsz2ySN
	for <linux-erofs@lists.ozlabs.org>; Tue, 22 Dec 2026 20:35:46 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0176861-0.0019974-0.980317;FP=9950402254301317040|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kTfKhQi_1797932139;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kTfKhQi_1797932139 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 17:35:41 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 2/2] erofs-utils: oci: accept manifests without a mediaType field
Date: Tue, 22 Dec 2026 17:35:37 +0800
Message-ID: <20261222093537.97297-2-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261222093537.97297-1-hudson@cyzhu.com>
References: <20261222093537.97297-1-hudson@cyzhu.com>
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

mkfs.erofs treats a single image manifest without the optional
top-level mediaType as a manifest list and aborts the import.

Use the HTTP Content-Type to distinguish image manifests from indexes.
When the header is absent or generic, check the JSON mediaType and,
if omitted, distinguish the two by their members. Reject conflicting
specific HTTP and JSON types.

Assisted-by: Codex:gpt-6
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/remotes/oci.c | 78 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 58 insertions(+), 20 deletions(-)

diff --git a/lib/remotes/oci.c b/lib/remotes/oci.c
index 9b36c4d..1362fda 100644
--- a/lib/remotes/oci.c
+++ b/lib/remotes/oci.c
@@ -8,6 +8,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <strings.h>
 #include <unistd.h>
 #include <fcntl.h>
 #include <sys/types.h>
@@ -66,10 +67,10 @@ static inline const char *ocierofs_get_api_registry(const char *registry)
 	return !strcmp(registry, DOCKER_REGISTRY) ? DOCKER_API_REGISTRY : registry;
 }
 
-static inline bool ocierofs_is_manifest(const char *media_type)
+static bool ocierofs_media_type_is(const char *type, size_t len,
+				   const char *expected)
 {
-	return media_type && (!strcmp(media_type, DOCKER_MEDIATYPE_MANIFEST_V2) ||
-			       !strcmp(media_type, OCI_MEDIATYPE_MANIFEST));
+	return len == strlen(expected) && !strncasecmp(type, expected, len);
 }
 
 static inline void ocierofs_request_cleanup(struct ocierofs_request *req)
@@ -624,9 +625,11 @@ static char *ocierofs_get_manifest_digest(struct ocierofs_ctx *ctx,
 	struct ocierofs_request req = {};
 	struct ocierofs_response resp = {};
 	json_object *root, *manifests, *manifest, *platform_obj, *arch_obj;
-	json_object *os_obj, *digest_obj, *schema_obj, *media_type_obj;
-	char *digest = NULL;
-	const char *api_registry;
+	json_object *os_obj, *digest_obj, *obj;
+	char *digest = NULL, *content_type = NULL;
+	const char *api_registry, *type;
+	bool infer_type, has_manifests;
+	size_t type_len;
 	int ret = 0, len, i;
 
 	api_registry = ocierofs_get_api_registry(registry);
@@ -659,25 +662,55 @@ static char *ocierofs_get_manifest_digest(struct ocierofs_ctx *ctx,
 		goto out;
 	}
 
-	if (json_object_object_get_ex(root, "schemaVersion", &schema_obj)) {
-		if (json_object_get_int(schema_obj) < 0) {
-			digest = strdup(tag);
-			ret = 0;
-			goto out_json;
+	curl_easy_getinfo(ctx->curl, CURLINFO_CONTENT_TYPE, &content_type);
+	type = content_type ?: "";
+	type += strspn(type, " \t");
+	type_len = strcspn(type, ";");
+	while (type_len && (type[type_len - 1] == ' ' ||
+			    type[type_len - 1] == '\t'))
+		--type_len;
+	infer_type = !type_len ||
+		ocierofs_media_type_is(type, type_len, "application/json") ||
+		ocierofs_media_type_is(type, type_len,
+				       "application/octet-stream") ||
+		ocierofs_media_type_is(type, type_len, "text/plain");
+	if (json_object_object_get_ex(root, "mediaType", &obj)) {
+		const char *declared;
+
+		if (!json_object_is_type(obj, json_type_string))
+			goto invalid_type;
+		declared = json_object_get_string(obj);
+		if (infer_type) {
+			type = declared;
+			type_len = strlen(type);
+			infer_type = false;
+		} else if (!ocierofs_media_type_is(type, type_len, declared)) {
+			goto invalid_type;
 		}
 	}
 
-	if (json_object_object_get_ex(root, "mediaType", &media_type_obj)) {
-		const char *media_type = json_object_get_string(media_type_obj);
-
-		if (ocierofs_is_manifest(media_type)) {
-			digest = strdup(tag);
-			ret = 0;
-			goto out_json;
-		}
+	has_manifests = json_object_object_get_ex(root, "manifests",
+						  &manifests);
+	if (ocierofs_media_type_is(type, type_len, OCI_MEDIATYPE_MANIFEST) ||
+	    ocierofs_media_type_is(type, type_len,
+				   DOCKER_MEDIATYPE_MANIFEST_V2) ||
+	    (infer_type && !has_manifests &&
+	     json_object_object_get_ex(root, "config", &obj) &&
+	     json_object_is_type(obj, json_type_object) &&
+	     json_object_object_get_ex(root, "layers", &obj) &&
+	     json_object_is_type(obj, json_type_array))) {
+		digest = strdup(tag);
+		ret = digest ? 0 : -ENOMEM;
+		goto out_json;
 	}
 
-	if (!json_object_object_get_ex(root, "manifests", &manifests)) {
+	if (!(infer_type && has_manifests) &&
+	    !ocierofs_media_type_is(type, type_len, OCI_MEDIATYPE_INDEX) &&
+	    !ocierofs_media_type_is(type, type_len,
+				    DOCKER_MEDIATYPE_MANIFEST_LIST))
+		goto invalid_type;
+	if (!has_manifests ||
+	    !json_object_is_type(manifests, json_type_array)) {
 		erofs_err("no manifests found in manifest list");
 		ret = -EINVAL;
 		goto out_json;
@@ -725,6 +758,11 @@ out:
 	ocierofs_response_cleanup(&resp);
 	ocierofs_request_cleanup(&req);
 	return ret ? ERR_PTR(ret) : digest;
+
+invalid_type:
+	erofs_err("unsupported or invalid manifest media type");
+	ret = -EINVAL;
+	goto out_json;
 }
 
 static void ocierofs_free_layers_info(struct ocierofs_layer_info **layers, int count)
-- 
2.51.0


