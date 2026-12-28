Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99420606A31F
	for <linux-erofs@archiver.kernel.org>; Mon, 28 Dec 2026 12:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=Dsh4f6YY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jybsw6HwSz2xlq;
	Mon, 28 Dec 2026 23:55:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798462532;
	cv=none; b=Z4kLuZw/aBMovwOmxceb+d6PkyG/fikm6cX5GgcGwX+vAePYVuKVMIARtf22B+3RXUipmU3J3K18ZwQMDJucIRfO4qlyjohnIwoVigdoIFCBgNO+Gh8qmtR6YX6+URzUlwomutghDpWHyNXCcqZ7slftp6wxN5EL69azJQdvAl11Z2b1qtdDFsM98zOGFJfMDpjBLlSb1mKIrp34PhkR/34Vc9r3iK1pu0IMepdAnIs4QW3EKOzxOUZdV2RvGPF1DRzGt88PJmhIg5AimQWf/OKeYG0CK8QOtieIITWLFzJfEsaL19n3WBFKw/9aaNRIriwFyNpbq9k0Roz1HJGJtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798462532; c=relaxed/relaxed;
	bh=ZLXsr/JBs2F56Bdj7RtJexLKZGvVSSHCD0QjTKcf22o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=droQTBX5dv/AIdddN2pPfQx5IL42KbC+8mh04YHGxqfu3JSEO8PRngtAsUXAKFE+7BaWwdwtOHjP2yQzY4eGnKcJMUmdd6z/nEXqR9UhLZ5/skzmj2AIHKZiWekuV1UT9YmOnjIU2bhpksTaLiP7wAOJCg+A4NQMg25N/Y/nui3mOZuhpL/UiZoUtNChnJ0mvVYnM3HyJycF5hefaLKMwZsnVT/eFoDSR1R1klEnDDV/joPZvVR3U5bkG1tINUvIlYfFEuJtZ9LtdDB0ABjy4yF7X8pYrzUCuWNdG0LXUZkwEvEjQj1HayvBKXdaeiQ8V6bsWG6XaPksD9c/inMMkg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=Dsh4f6YY; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=Dsh4f6YY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jybst4jcJz2xjQ
	for <linux-erofs@lists.ozlabs.org>; Mon, 28 Dec 2026 23:55:29 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3419330f8f.3
        for <linux-erofs@lists.ozlabs.org>; Mon, 28 Dec 2026 04:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1798462526; x=1799067326; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLXsr/JBs2F56Bdj7RtJexLKZGvVSSHCD0QjTKcf22o=;
        b=Dsh4f6YY6mI3l5z2HFb32cqFzdG/6/DpZ5AU5HfsDOSAv+jZVdd+kpP4yPBvclPrbE
         VSi3NFwpzI/x+JCJf7sVOLKteKUOwFvJj1M/6Md/VOXs9ybE43JXv5JNuLCac45m8dkt
         l2+kLkPwipZ6LyiJwOwHdPfiDM3ixvmd10mhxrYFIlvS/RpxFjDaDZ2aWZKH3jJ2DyJ5
         Ur36Xzc2hbI2SqzAg5KtHB9KlMf1rhh4ERA97vwDiYtBYd1Nis/0bvwJlglrb8lZ+P5I
         R2WMq43w6xl5t+roGeSTX8ZVjblkbGgeGOh9JDs6CZJr7mc+GMMpeJRKppYE7bwEHXvv
         htww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462526; x=1799067326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLXsr/JBs2F56Bdj7RtJexLKZGvVSSHCD0QjTKcf22o=;
        b=ap+SCfZoWaJQYocMoJjhaa0eQpyuYOcYOIL2ew+TmoDBBzZMu+N9Hc7hsCLniHUFAw
         FX2ysPvpCH4s0FB/EwtOpDygJH/gPMHMqOTlsErdNxV8895uRyn8LYJ3UU02Jx9+ABTF
         Rb3F4punN4ApTbiF10kdDHiDolylWunbHl3QNYp5d0pln59PNeGQchB7uv0quqovjfbT
         qgpxcf7/RS43ocvwDQY10Yn/Zo3Fbp1R5/TJ1mCkrlhovIBxKPUSORJHt/Iqm8yzSy2y
         OPL6S0LESgCmq0GFyaNHHFQixYTsJiqKGFA1KaXoFBaz8SXrxmk1/awHdJnLCbOKRpgM
         YSiw==
X-Gm-Message-State: AB4q+uHWogk5SDf/PxbuDX9LCur81hPkBSxGlFTyZUvtgPCp8s/Hsc2T
	2Ix99DKLkKLOSlslnHq5AiQnYG+v/9w3WIjRxLQt3sApmcT3lrMXw5jnPEbLuYHqbIPGDaWFbqu
	dG+AMZ6A=
X-Gm-Gg: AZFdTZdrmNXyJYUHNTrSewHZg3aopqHc1PyV9IRp1LszKYaQ57Io/9elqDAzpl8rIsL
	y0kxaoZFTEHHUC7m7+uenveoe7Vz7O7EeofrQH/SXcieVEUFuuTlegQdaanxXDJYkAd7Rf18OxA
	orX9p7NAXgcC0hi/VEezPw/xeSEQt0PhbdOfvmUvuJtRTtFlmAsqQAXmQV8XAfFNPI+6qRrfqi9
	PwnEvDYLwDUSHIcNQfkT8KfovbxJJdcAZLAsrpEkXMsJ4Vve8ku0tXEzw5OrqIl0T604a1QNBo6
	cieJ4YspSk3nFwxVtNVgaHAnkqBJiEjFoiK4iXFUC/Aa7bFOLl6DpTOsrrJS0dSyCrj6U7xzMeA
	XBGx2jUvZrLesAjE1ff3C/Z2TT8W6OFG/zZ1eR776sGCNYzMOg/36sIzK4JXZoOJt48m+9REo03
	FcjzVqEx8RTmTq8ATkc+Fq/zUVQJgx4oXniWdqqKGla33ENKK5TDNkA846SjS11iuS5ENRlb8He
	ihFqB0VtDIYj18AVnLye7vyeBsF8xSVd5lJmMZSxZWER2P3chapQpeb8FUFzRvvak78DjTzVh/E
	dYsCgwRIoQZFf+HkRh2OwSChnJ06aLm6ymTLEQrIETwpMwGIcDBCRLvuv+tlkgavfTr04KcAMYD
	vvBsjiRmt3fpZqvNV8Ypk
X-Received: by 2002:a05:6000:2203:b0:4f1:3fa0:f249 with SMTP id ffacd0b85a97d-4f13fa0f2c7mr26226586f8f.55.1798462526173;
        Mon, 28 Dec 2026 04:55:26 -0800 (PST)
Received: from F7R9GP321C ([2a02:8108:8397:8400:989c:240a:11ee:8d52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm41199711f8f.8.2026.12.28.04.55.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:55:25 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Wenyuan Xu <sereno.xu@deepseek.com>,
	Gao Xiang <xiang.gao@docker.com>,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v2] erofs-utils: rebuild: prepare xattrs before sizing compressed indexes
Date: Mon, 28 Dec 2026 13:55:22 +0100
Message-ID: <20261228125522.44517-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228053259.1109815-1-sereno.xu@deepseek.com>
References: <20261228053259.1109815-1-sereno.xu@deepseek.com>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wenyuan Xu <sereno.xu@deepseek.com>

Shared source xattrs can become inline on rebuild, changing compact
index alignment.  Sizing indexes before destination xattrs are ready
can reserve the wrong amount of space and corrupt the rebuilt file.

Keep the source extents until destination xattrs are prepared, then
choose the compressed index layout.  Preserve per-extent algorithms
and avoid 8-byte extent records for external devices, whose final
addresses may exceed 32 bits.

Fixes: 1c230a485f25 ("erofs-utils: mkfs: support rebuild mode for compressed inodes")
Signed-off-by: Wenyuan Xu <sereno.xu@deepseek.com>
Co-developed-by: Gao Xiang <xiang.gao@docker.com>
Cc: Lucas Karpinski <lkarpinski@nvidia.com>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/compress.c          | 60 ++++++++++++++++++++++++++++++++---------
 lib/inode.c             |  4 +++
 lib/liberofs_compress.h |  1 +
 3 files changed, 52 insertions(+), 13 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index 3f7b996..64d0110 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1085,22 +1085,33 @@ static void z_erofs_write_mapheader(struct erofs_inode *inode,
 
 struct z_erofs_metadata_ctx {
 	struct list_head extents;
+	bool consecutive;
 };
 
-static int z_erofs_prepare_layout(struct erofs_inode *inode,
-				  struct list_head *extents,
-				  bool consecutive, bool no_compact)
+static int z_erofs_attach_extents_to_inode(struct erofs_inode *inode,
+					   struct list_head *extents,
+					   bool consecutive)
 {
-	struct erofs_sb_info *sbi = inode->sbi;
 	struct z_erofs_metadata_ctx *ctx;
-	unsigned int metasz;
-	int ret;
 
 	ctx = malloc(sizeof(*ctx));
 	if (!ctx)
 		return -ENOMEM;
 	init_list_head(&ctx->extents);
 	list_splice_tail(extents, &ctx->extents);
+	init_list_head(extents);
+	ctx->consecutive = consecutive;
+	inode->compressmeta = ctx;
+	return 0;
+}
+
+static int z_erofs_prepare_layout(struct erofs_inode *inode, bool no_compact,
+				  bool force_extents)
+{
+	struct erofs_sb_info *sbi = inode->sbi;
+	struct z_erofs_metadata_ctx *ctx = inode->compressmeta;
+	unsigned int metasz;
+	int ret;
 
 	/* if the entire file is a fragment, a simplified form is used. */
 	if (inode->i_size <= inode->fragment_size) {
@@ -1127,7 +1138,8 @@ static int z_erofs_prepare_layout(struct erofs_inode *inode,
 		devid = ei->e.device_id;
 		nexts = 0;
 		list_for_each_entry(ei, &ctx->extents, list) {
-			pstart_hi |= (ei->e.pstart > UINT32_MAX);
+			/* External device bases are assigned after layout selection. */
+			pstart_hi |= ei->e.device_id || ei->e.pstart > UINT32_MAX;
 			if ((ei->e.pstart | ei->e.plen) & ((1U << sbi->blkszbits) - 1))
 				unaligned_data = true;
 			if (pend != ei->e.pstart || devid != ei->e.device_id)
@@ -1154,7 +1166,8 @@ static int z_erofs_prepare_layout(struct erofs_inode *inode,
 		moff = round_up(moff, recsz) -
 			Z_EROFS_MAP_HEADER_START(inode->inode_isize + inode->xattr_isize);
 		metasz = moff + recsz * nexts + 8 * (recsz <= 4);
-		if (unaligned_data || metasz < EROFS_FULL_INDEXES_SZ(inode)) {
+		if (force_extents || unaligned_data ||
+		    metasz < EROFS_FULL_INDEXES_SZ(inode)) {
 			inode->z_lclusterbits = lclusterbits;
 			inode->z_extents = nexts;
 			inode->datalayout = EROFS_INODE_COMPRESSED_FULL;
@@ -1170,7 +1183,7 @@ static int z_erofs_prepare_layout(struct erofs_inode *inode,
 	 */
 	if (inode->fragment_size && inode->fragmentoff >> 32) {
 		inode->datalayout = EROFS_INODE_COMPRESSED_FULL;
-	} else if (!no_compact && consecutive &&
+	} else if (!no_compact && ctx->consecutive &&
 		   inode->z_lclusterbits <= 14) {
 		if (inode->z_lclusterbits <= 12)
 			inode->z_advise |= Z_EROFS_ADVISE_COMPACTED_2B;
@@ -1197,10 +1210,26 @@ static int z_erofs_prepare_layout(struct erofs_inode *inode,
 
 out:
 	inode->extent_isize = metasz;
-	inode->compressmeta = ctx;
 	return 0;
 }
 
+int z_erofs_rebuild_prepare_layout(struct erofs_inode *inode)
+{
+	bool force_extents;
+
+	if (!is_inode_layout_compression(inode) ||
+	    !inode->compressmeta || inode->extent_isize)
+		return 0;
+
+	/* Extent records carry their compression algorithms individually. */
+	force_extents = inode->datalayout == EROFS_INODE_COMPRESSED_FULL &&
+		(inode->z_advise & Z_EROFS_ADVISE_EXTENTS);
+	inode->z_advise &= ~(Z_EROFS_ADVISE_COMPACTED_2B |
+			    Z_EROFS_ADVISE_BIG_PCLUSTER_1 |
+			    Z_EROFS_ADVISE_BIG_PCLUSTER_2);
+	return z_erofs_prepare_layout(inode, false, force_extents);
+}
+
 static void z_erofs_write_extents(struct erofs_inode *inode,
 				  struct list_head *extents, u8 *metabuf)
 {
@@ -1473,10 +1502,13 @@ int erofs_commit_compressed_file(struct z_erofs_compress_ictx *ictx,
 	DBG_BUGON(ptotal < ((!!inode->idata_size) << bbits));
 	ptotal -= (u64)(!!inode->idata_size) << bbits;
 
-	ret = z_erofs_prepare_layout(inode, &ictx->extents, !ictx->dedupe,
-				     params->no_zcompact);
+	ret = z_erofs_attach_extents_to_inode(inode, &ictx->extents,
+					      !ictx->dedupe);
 	if (ret)
 		goto err_free_idata;
+	ret = z_erofs_prepare_layout(inode, params->no_zcompact, false);
+	if (ret)
+		goto err_free_meta;
 
 	/* estimate if data compression saves space or not */
 	if (!inode->fragment_size && ptotal + inode->idata_size +
@@ -2619,8 +2651,10 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		list_add_tail(&ei->list, &extents);
 		map.m_la += map.m_llen;
 	}
+
+	/* The inode writer selects the layout once the xattr size is final. */
 	inode->z_lclusterbits = sbi->blkszbits;
-	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
+	err = z_erofs_attach_extents_to_inode(inode, &extents, consecutive);
 	if (err)
 		goto err_out;
 	return 0;
diff --git a/lib/inode.c b/lib/inode.c
index e729183..9c20fc9 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1612,6 +1612,10 @@ static int erofs_mkfs_handle_nondirectory(const struct erofs_mkfs_btctx *btctx,
 	if (ret)
 		return ret;
 
+	ret = z_erofs_rebuild_prepare_layout(inode);
+	if (ret)
+		return ret;
+
 	if (S_ISLNK(inode->i_mode)) {
 		char *symlink = inode->i_link;
 
diff --git a/lib/liberofs_compress.h b/lib/liberofs_compress.h
index 7a2b515..b0593ba 100644
--- a/lib/liberofs_compress.h
+++ b/lib/liberofs_compress.h
@@ -15,6 +15,7 @@
 struct z_erofs_compress_ictx;
 
 int z_erofs_drop_inline_pcluster(struct erofs_inode *inode);
+int z_erofs_rebuild_prepare_layout(struct erofs_inode *inode);
 void *erofs_prepare_compressed_file(struct erofs_importer *im,
 				    struct erofs_inode *inode);
 void erofs_bind_compressed_file_with_fd(struct z_erofs_compress_ictx *ictx,
-- 
2.54.0 (Apple Git-157)


