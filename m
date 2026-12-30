Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2040B606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 02:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF+j4SMH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzZ2T5K97z2ySg;
	Wed, 30 Dec 2026 13:36:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798598177;
	cv=none; b=Qi9VJdG1y+Rb5Dush+7te/Rqv1wDvDEy722NjDQO+B/hZ2BDXwHffX6U/qnL5TEK3ziStToAIWG6yRab4vunAtmx1JZhOCEgvusx4QenHkZlS4jbT8dHja/OwPBhnJVSNHZwuTbu72dGwZn8ndFmd0Y54RvydDRyBdlrqbLyKGhxd85pXnPGL2p1XHV6j6IaqqbHiLZCvZdFr/eGtYKdOITLAOcXI9wb7vLQCvrjx0kGbaboyfiCRL6895G1wiW/ihChr18bnAvHDiE2nBBgsgfQ39coR5W6uuXOUwRLiOoP/av/QhCFXjv9vRIW0YqGgGRJsII9EvrBPnQFh3wU3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798598177; c=relaxed/relaxed;
	bh=7kMCJjJkg6ol0Z2F0B//IShFSrl8GgvkaeknDAYe9wY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hlHivwCDpPGEbolCAY2sre4LoZFMknKpfIXh/rcaBtJFM/GJqphUDgqa786P0wacfh9yKqILM0YpiLXTSyjy0mjWXaToFwjzHQfe2bTtHnA/Z8Wpa9OPQQWaPLYOsGZI6YSa2Ae649Boz5V3Z57OFlmI6FaOJ25w9loWy+cLV43aM2oeEL69SA3sCdN27EJkuGnwPoNAd5/zA6m9TDt2HGXoeW3gHaoq3KrXuqw4EreaxVuFbHKlg905DFzEnRmk2DcwCfxsTSTO9jQwk3CsZUfzI1swcJL+IzJT2385+C9waeYxbfBo7Y0gNuNH5WmTre1IbcjRFtDXpUaykyPeIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF+j4SMH; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF+j4SMH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzZ2T1Mwwz2xrC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 13:36:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD85860DEC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 02:36:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AB61F000DA;
	Wed, 30 Dec 2026 02:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598174;
	bh=7kMCJjJkg6ol0Z2F0B//IShFSrl8GgvkaeknDAYe9wY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gF+j4SMHRDR42t6dZSSEC+l0uUUdBqkZ9CuaSc/OhzBo8hbVNVffY/VC9eaUILBKN
	 Vb+Iz/lwxQitWjuxodozVQQAL7BX6vL2UvhuM9SnNegilzUoI3rie875gns50Kpk1i
	 0d/8vQraOcHXt5GrulHNa9IbXOkbizOSYqYAntYZBkC4UkG27IEbAghV2kGVppkP3r
	 eshbMTaaie3ap9WUaVoAvjTS0YBzlC5EZFu+nrRf/PfiHD4qu0tY2fYJnOVP17qiLM
	 zW2KzJd4ZmnE5YwFJdvXvvzGv/w32Sm8qxjMYdhAaUda0o2GnGq5DIYiCur31HMZLy
	 y0UH5k1U2JfSg==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH 2/5] erofs-utils: mkfs: reject --blobdev in tar/OCI index mode
Date: Wed, 30 Dec 2026 02:35:49 +0000
Message-ID: <20261230023553.33785-2-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230023553.33785-1-xiang@kernel.org>
References: <20261230023553.33785-1-xiang@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tar and OCI index modes use the device table for source data.  Combining
them with --blobdev truncates the blob file and can overwrite the indexed
device size with zero.  If the blob path aliases the input tarball, the
input is destroyed too.

Reject these combinations during option parsing, before opening output
devices.  Keep --blobdev available for full-data imports.

Fixes: 54dd7ebd10b5 ("erofs-utils: mkfs: enable `--blobdev` for flat inode layouts")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 mkfs/main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mkfs/main.c b/mkfs/main.c
index 2896d10..5006dec 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -1554,6 +1554,13 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 	if (manifest_file && source_mode != EROFS_MKFS_SOURCE_LOCALDIR)
 		return -EINVAL;
 
+	if (mkfscfg.blobdev_path &&
+	    ((source_mode == EROFS_MKFS_SOURCE_TAR && erofstar.index_mode) ||
+	     (source_mode == EROFS_MKFS_SOURCE_OCI && mkfs_oci_tarindex_mode))) {
+		erofs_err("--blobdev is incompatible with tar/OCI index mode");
+		return -EINVAL;
+	}
+
 	/* TODO: can be implemented with (deviceslot) mapped_blkaddr */
 	if (mkfscfg.blobdev_path &&
 	    cfg.c_force_chunkformat == FORCE_INODE_BLOCK_MAP) {
-- 
2.47.3


