Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F75606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 02:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9/UQ0/M
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzZ2X1jwhz2ybQ;
	Wed, 30 Dec 2026 13:36:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798598180;
	cv=none; b=XZ+uPyVDv8nBx3e3isXmhyjEV+6hsC1dPB4DqeJ+TrUdWk6itA0+aU5EGPN83jtMHKp1FM+gKpMcLGNuUZo9vV9RpXitHbgfloaSGFVNm7u3iEQxQRnTg1l9sscsdiUXjhjOl8YKcSVs/0FkVNpfkXaTQ+n8KwCJs2Gl2xqen9nTnO+20ENv4zv62LAWnPer3je0nmPZAzhVmxkrQQIf4ywcOQyEMCa3gp+xMKNPfdwIW/IeEaoSMcO/nJmtbpByukQECKQrRQc6oRUNwd7OrQ9d3n9sFFFBZD98GIHzSn5whlhTjOkxqzFSsvhQN76AeInP3r26T31CczMdsBCuLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798598180; c=relaxed/relaxed;
	bh=seWKre3Tklt9tHfDD3vhKnyGHqRka9NrIx97CMWt2bQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=c+sa+ATLiur22I+KjvCBBjlAIlgtzgwYCt2Nar51/EWh4EpqUErlw1ZanKpPTbTUyQ+cfqXNKDCySsDf6oaEnJWBgkSZ2Djpsh8dOaFzxfOy53BWOgZTJ5ko5wTO68xqmNUa0jRbPeeckwRfMScBzTRA01CDuy4/z/hpWRj0fKSw2pifhK0x4QFTO2yfMj3je7i/lGCYu9iQx9GC1jdEgt6UMU3np/R9DXlCacpBZUlhn/vBu87nXHJwT0mqDXkryps7l4XMlKBgV3ivCT+wWOx0UktOYBd7QyoTqFM8zxnDiD8YSkJ8Tl9iJ+ShWD7xRp5mNeQhKsDiow2QS20H6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9/UQ0/M; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9/UQ0/M;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzZ2W372Fz2xrC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 13:36:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5648860DF6
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 02:36:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253C61F000D9;
	Wed, 30 Dec 2026 02:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598177;
	bh=seWKre3Tklt9tHfDD3vhKnyGHqRka9NrIx97CMWt2bQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P9/UQ0/MlLeaYgg6bCvUBl7NxSw3Y0ghw6nutkpsQjjGjzrJKrLqDCtC7TOHRFIZn
	 Oer2wAeyPfFshdiXGnFibb6enSatEz8gwFj6E3BYAvVg9Jn9mXVGMCBFXhQ6sHN6Ns
	 MrdVCBI8HGhd3El5lFjm+7DnXAy/i0HsMNd3Q8NhcdE4nNnA7ip4+p30UgHUrUgDVe
	 YDWmpk7CvR/53acr6vbyO7TrRkg+HMTKCx1nwSPfjq9FbMqsPr6EeLcqRavVKg6zvd
	 l5LsnQV+EnVUHK7jHrRjj2FGXilRl4E96rIwS2k0nb8DOAzD3zDOMBcEBWADYuat2n
	 WdLOmH5vJIF3A==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH 3/5] erofs-utils: lib: check overlay opaque xattr values
Date: Wed, 30 Dec 2026 02:35:50 +0000
Message-ID: <20261230023553.33785-3-xiang@kernel.org>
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

trusted.overlay.opaque=x is an xwhiteout hint, not an opaque marker.
Treating its presence as opacity makes incremental TAR imports skip
loading base directory entries, silently dropping unchanged children.

Set the opaque flag only for the single-byte value "y" in TAR, local
and on-disk xattr imports.  Replace existing non-opaque hints when
setting an opaque marker to avoid duplicate xattrs.

Fixes: e2e2f52f9109 ("erofs-utils: lib: avoid duplicate overlay opaque xattrs")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/tar.c   |  7 +++++--
 lib/xattr.c | 11 +++++++++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/lib/tar.c b/lib/tar.c
index 093a90e..c1db10b 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -425,8 +425,11 @@ int tarerofs_apply_xattrs(struct erofs_inode *inode, struct list_head *xattrs)
 			continue;
 		if (erofs_is_ovl_xattr(item->kv, EROFS_OVL_XATTR_ORIGIN))
 			inode->origin = true;
-		if (erofs_is_ovl_xattr(item->kv, EROFS_OVL_XATTR_OPAQUE))
-			inode->opaque |= S_ISDIR(inode->i_mode);
+		if (erofs_is_ovl_xattr(item->kv, EROFS_OVL_XATTR_OPAQUE)) {
+			erofs_clear_ovl_xattr(inode, EROFS_OVL_XATTR_OPAQUE);
+			inode->opaque = S_ISDIR(inode->i_mode) &&
+					vsz == 1 && v[0] == 'y';
+		}
 		ret = erofs_vfs_setxattr(inode, item->kv, v, vsz);
 		if (ret == -ENODATA)
 			erofs_err("Failed to set xattr(%s)=%.*s to file %s",
diff --git a/lib/xattr.c b/lib/xattr.c
index e83e75d..4b99eab 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -516,7 +516,9 @@ static int read_xattrs_from_file(struct erofs_sb_info *sbi, const char *path,
 		if (inode) {
 			if (erofs_is_ovl_xattr(key, EROFS_OVL_XATTR_ORIGIN))
 				inode->origin = true;
-			if (erofs_is_ovl_xattr(key, EROFS_OVL_XATTR_OPAQUE))
+			if (erofs_is_ovl_xattr(key, EROFS_OVL_XATTR_OPAQUE) &&
+			    item->len[1] == 1 &&
+			    item->kvbuf[EROFS_XATTR_KSIZE(item->len)] == 'y')
 				inode->opaque |= S_ISDIR(inode->i_mode);
 			ret = erofs_inode_xattr_add(&inode->i_xattrs, item);
 			if (ret < 0)
@@ -645,6 +647,9 @@ int erofs_set_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type,
 			return 0;
 		*flag = true;
 	}
+	/* Replace a non-opaque hint such as "x" with the opaque marker. */
+	if (type == EROFS_OVL_XATTR_OPAQUE)
+		erofs_removexattr(inode, erofs_ovl_xattr_names[type]);
 	return erofs_vfs_setxattr(inode, erofs_ovl_xattr_names[type], value, size);
 }
 
@@ -763,7 +768,6 @@ int erofs_read_xattrs_from_disk(struct erofs_inode *inode)
 				ret = -EINVAL;
 				goto out;
 			}
-			inode->opaque = true;
 		}
 
 		ret = erofs_getxattr(inode, key, NULL, 0);
@@ -787,6 +791,9 @@ int erofs_read_xattrs_from_disk(struct erofs_inode *inode)
 
 		if (erofs_is_ovl_xattr(key, EROFS_OVL_XATTR_ORIGIN))
 			inode->origin = true;
+		if (erofs_is_ovl_xattr(key, EROFS_OVL_XATTR_OPAQUE) &&
+		    size == 1 && *(char *)value == 'y')
+			inode->opaque = true;
 		ret = erofs_vfs_setxattr(inode, key, value, size);
 		free(value);
 		if (ret)
-- 
2.47.3


