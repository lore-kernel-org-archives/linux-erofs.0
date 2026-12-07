Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CE9606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFbZ458O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmp0nN8z2yQn;
	Tue, 08 Dec 2026 04:21:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664106;
	cv=none; b=Mofc7phJgupF/kBiGa6VkCiGRGGe/e3kK9LM+GsJ5zycN/DJC6AnCs2F2gPPIScd1w0sbt2pZcGX9gkH7koUuafILnKNxlilP1bfK3+7fcwwZcWNK3ml3CcAh0tdIEKMOBIIUVEiGYQka6hniYl/FKPiuo+t9ZAh6gIDF4HbJkGLm+5/JpzDWBWWOOo+eK2xwFeU22ymodd0jSklsffL2wf7ZiMVptxNwHd0L+gzORvTJ8piTaVEm3y3UyUuJDqMSWHaetoFPug1JvId2m//T410aqR5QXzqKL0UzEsS3Y823fI+DxyGVUDdVsamir20UDkhKDvyloNDPcEAlhY15w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664106; c=relaxed/relaxed;
	bh=bsPWp4cNvE+zjUQATnmHxP58Pbd7bOgl2inj8bhwQ28=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=U8H6MICbqWMMmXdsUEzTWWTw6+VQYDv4qf8NEi/7AdjJEbHb9bfkloS/yWn7aqMc1YYrQh3qSosHdxDQzkmKBzT14Wu/NQacZDizll9tbLPafDI9lXo+p5UqsUO4sSlWDe4a2EqJqFtYwdY4a+QLH88ZSZjQw2Jc3WHwBKKbLxaQw5836h/L5eWH6kBu6IG3fTY0nX605xJFCkNOXO7uyyDXK07Rk6ZG9jDLYfBcuLFLbjkKJCQVuOGrIem88gFYmYc+fQZCgZ16wg8uF9B1zVnwwJC7q0Fm20BCxK2aX1YjdiHMF0mhgdbc314cT2s1he06idLIr5f1FWylOU/cKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFbZ458O; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFbZ458O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmn2TpXz2yQl
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A2CA60615;
	Mon,  7 Dec 2026 17:21:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAF41F00936;
	Mon,  7 Dec 2026 17:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664103;
	bh=bsPWp4cNvE+zjUQATnmHxP58Pbd7bOgl2inj8bhwQ28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VFbZ458OSwn6dP8T6Erq3RrkmY6K2FATv4q+jengr0lywdemX9BeG039XKMdQySeK
	 X3Ubqrk2VB0CQCOyudXr9mkiwhMcbm37cIBgX7HZw5imrpw9zTqyBMtQDbv1XDISne
	 GM0346al5Cc7lvBm6luleC9INe7wumiJjR4PRiZlKqyvlUsxUhgxdmG9Kv84jOay1T
	 I9GNVq9NrFsP4kfbhu3grhZ0g64AX+Oes15kGQemCFFqHeaXRuwS1UNenNm9o4XTMW
	 YOJG6ECzqJWLhAegQDYGnXOu7oVndKpXweLaLwbdyF9hkxYYKD/fPIr6Wk9b7NTf7F
	 k76jmzlV2ICpg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:47 +0100
Subject: [PATCH 09/10] erofs-utils: mkfs: add --uapi16-verify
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
Message-Id: <20261207-uapi16-manifest-v1-9-736f6e802064@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3467; i=brauner@kernel.org;
 h=from:subject:message-id; bh=/zGDtPmER2ttADvsJOjHh2QWbbJe9lEHFq5Y21YHXl8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFusDmid++aoGCTlGNsmSJXmjP78uZ7+i/DUWi
 Ajll9Ssy/SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbrAwAKCRCOsFbVPuyx
 LWuqD/9eJXYWxIWsrJZ5rX5J11t3XNC1k3FwBgw/kfvI5KlWmb2Ky4O4Z0JkYzrF+4x5otDUyPg
 xG2nC+cLFTxSiLSsxWnM7rFCPUVHunjNXnW1S53574B5rWmWzm8cqnbnxzY27m1wU195xqnjHH4
 jBLk/RdWtV3uLqpcpMgFH+WlniUjSYHF6Zf5xyjKAxlPDIhexpOx1V7YCN18FHRjptMBvao31pj
 QnHefeOfPnTpRJPHqpdaCEcpRrBg6nL6jIg4XG0dhR+e/FewaCBBqrD8EFYeNs1XVWCH1bGbuv9
 EiBoWn3ox1vN/9J/g4A39dVbFnY5w1CV8QmqR2MGmrw/9oNVGolp/B3kg5D2AKHW/wkPfjWz4t2
 dAW45iGuiVw+a93ZGqQc+QyqszgfpbDBte9LYujbeRk8jXKq9DVHeM+fIRU1rUkoCgHw4f/i8y8
 8NA2bVPp67P03oMQzPWcrQNxm0F7p+7R0v3Bs+c32QJqMHxOxMNGdSS/gHB/wgy6oBZzi45OK7Q
 6zyfxkEVn3fUN60uKHjFVrXUUuVjG9NkNB6LSgOYzDR1Fbu9pfarSEj+kcv9VjUm2uuXseKkGrX
 tpLPz9Y2Hdk24bXpTp9XSsHFjFZUDP7skEAoErE5YPgL9qa33GJfnN9v1hfU7zoOA6SJrfWcmf3
 ZVnRfsh+54XOoig==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an option with which mkfs.erofs only takes a UAPI.16 file manifest
when a pkcs7 signature of it was made with the key of one of the
certificates in a file:

    mkfs.erofs --uapi16-manifest=tree.Uapi16Manifest \
               --uapi16-verify=certs.pem tree.erofs DATADIR

The option takes the certificates, so there's no asking for verification
without saying what to trust. It only goes with --uapi16-manifest.

The manifest is verified before the image is opened. So a manifest that
doesn't verify leaves no image behind, and an image that already is at
that path isn't touched either.

Without the option nothing changes. Like --uapi16-manifest the option
only exists when mkfs.erofs is built with what it needs, here libuapi16
and OpenSSL.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 mkfs/main.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/mkfs/main.c b/mkfs/main.c
index d52ebf4..b217f52 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -112,6 +112,9 @@ static struct option long_options[] = {
 	{"omit-fsmeta", no_argument, NULL, 541},
 #ifdef HAVE_LIBUAPI16
 	{"uapi16-manifest", required_argument, NULL, 542},
+#endif
+#ifdef HAVE_UAPI16_VERIFY
+	{"uapi16-verify", required_argument, NULL, 543},
 #endif
 	{0, 0, 0, 0},
 };
@@ -249,6 +252,10 @@ static void usage(int argc, char **argv)
 		"                                             headerball=file data is omitted in the source stream)\n"
 #ifdef HAVE_LIBUAPI16
 		" --uapi16-manifest=X    build from UAPI.16 file manifest X and DATADIR\n"
+#endif
+#ifdef HAVE_UAPI16_VERIFY
+		" --uapi16-verify=X      build only from a UAPI.16 manifest signed with the key\n"
+		"                        of a certificate in X\n"
 #endif
 		" --ovlfs-strip=<0,1>    strip overlayfs metadata in the target image (e.g. whiteouts)\n"
 		" --quiet                quiet execution (do not write anything to standard output.)\n"
@@ -1557,6 +1564,13 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 			}
 			uapi16cfg.manifest = optarg;
 			break;
+		case 543:
+			if (uapi16cfg.certs) {
+				erofs_err("duplicated certificates %s", optarg);
+				return -EINVAL;
+			}
+			uapi16cfg.certs = optarg;
+			break;
 		case 'V':
 			version();
 			exit(0);
@@ -1572,6 +1586,10 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 	if (manifest_file && source_mode != EROFS_MKFS_SOURCE_LOCALDIR)
 		return -EINVAL;
 
+	if (uapi16cfg.certs && !uapi16cfg.manifest) {
+		erofs_err("--uapi16-verify only works with --uapi16-manifest");
+		return -EINVAL;
+	}
 	if (uapi16cfg.manifest) {
 		if (manifest_file || source_mode != EROFS_MKFS_SOURCE_LOCALDIR) {
 			erofs_err("--uapi16-manifest cannot be used with another source");
@@ -1914,6 +1932,18 @@ int main(int argc, char **argv)
 	else
 		importer_params.build_time = 0;
 
+	/*
+	 * A manifest that has to be signed is verified before the image is
+	 * opened, so when it doesn't verify no image is left behind.
+	 */
+	if (uapi16cfg.certs) {
+		/* the names of a hard link are judged as the build takes them */
+		uapi16cfg.hard_dereference = importer_params.hard_dereference;
+		err = erofs_uapi16_verify(&uapi16cfg);
+		if (err)
+			goto exit;
+	}
+
 	err = erofs_dev_open(&g_sbi, cfg.c_img_path, O_RDWR |
 				(incremental_mode ? 0 : O_TRUNC));
 	if (err) {

-- 
2.53.0


