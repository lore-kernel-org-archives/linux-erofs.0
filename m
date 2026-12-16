Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F1606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=VDKwFuSG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJV0BKKz3cPp;
	Wed, 16 Dec 2026 11:03:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379401;
	cv=none; b=k80Mpbiypv1PwK6GtN2SWr2U/xFsLLHSspLeMKNxz2mGDc6UpT7W3EdNAwt2K/yUvwdxPFwPxP5Gq+2/ZAteqMcGtOzWjYLaldGwNIG7m9ggl8MMM7NmjJoddXjDvQrj6rtCaptUOdt8QZIdPSJbhtdaxyQQRjjUv5BviyW8ZFowsmMN/mtwCRNEVVIBUWQm9WBygahGfRiPsap+tuhTgL4b4R7SxhQ190P4kXo3tEvEKQykkg20ql3TG9PVuKUPuVg1Uol1+Uugm+lc6nqDwienazymOQmyDM0E1P+TMaTsQ1OcmdlN/oPhNtXYCMfEpj+Eaam0EILfJJzTBo/ZJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379401; c=relaxed/relaxed;
	bh=1ugoKKvNXAp1dQzOP4C9N9JzEwzk9A8crGwgnPo630E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fhw9a36bGYjayUeXTNHKpyRMFhcYY0kwv4NwHjqWX2i8Kf57BqxTFaZHNmVjx/RQZhlJWzbcvbuBVdK5vd1WaLnGIPkpweW6ZeCRzHv0auWslN4mOhPig+DD1zPIMlGPy5h37uQ/lEVDpERd8MEWJHYGKMDayKix8ddWB2gu0uJhzej0lOSmvmr1sQ7R929sarMDvPwwfgGw23j0GmyWmNqY3T20Zuv5qNcS6fVlh7JEISviJ/QiTzI388iRrA9zVu4N7hJe0gHvmp4ac7lGQaCNy+k/m/LTwc8M1vx9UDIVCetpFlFtkrsiHYDwt9fydOVYXc4p81p2b1n27qEydQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=VDKwFuSG; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=VDKwFuSG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJT0BVGz3cM8
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:20 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8318585e9.1
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379398; x=1797984198; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ugoKKvNXAp1dQzOP4C9N9JzEwzk9A8crGwgnPo630E=;
        b=VDKwFuSGqNB0dty0vilEA8hTj3rLdYlwr+16NICNWES+6AVzKRZd8+cm7waxzjRt9p
         s/9wA1dIFaEAGMhDzxeqGylu5eAjkBX8XKcQcfduq+pJPepfdypRH7cI66M7n+u8ARSo
         Zy+sjBlBxFV6XU2/mMmdubFYV8yBJfPkiyFELI0iSjsfbl0L9FQHmiTWdn+yY4GkH2y9
         nT7TzJeHGFa6h6WSctyEXMRJkXBIQGJvo77egs+BN9PYMcH666ikTC0vnL0BIBbu4tcX
         JfPLg9gzbhmj2UW9QIxAlgaZcerFL+wxqSpYyYnyfFfFlcONemqbU1xWmn/z/bsTiAcF
         CIFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379398; x=1797984198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ugoKKvNXAp1dQzOP4C9N9JzEwzk9A8crGwgnPo630E=;
        b=PHv+MQyYGqXt+k4UyQwh3hgKkzPyExyhL4LxQivIW/hNCMOiIOKis9TaQNk7GSlJit
         dJW4nVDzYM00AVK7CfV4zE+zkkZD4P+r7Skw92lFBuTUNQEnWeN9A8xhJiO9kv1KUDu9
         P6LqVDYJcEelFQj1J/GVlScPBdnWJjLubMbVt70vx7IOYiis9Z7CZcLUxly2LZ4ghMWh
         O+HSzBeNfGtKcoZ8i6zbQ+++IXIsBFFJlEyWxFoF1lqEbeTa/mKl5IOtVQg70j74ziB3
         0ryKPGa3/l7CHZQ9hWpJneChMsHDm4c5WlE2pBamQtBdJptWzU0NewI3/hW17UMSJUXj
         MReA==
X-Gm-Message-State: AB4q+uFIxIQmhScAplLprHi7mbTUO238a2wMwoWiiYbYk5aK6PTddkKg
	quHVZlxDZfaQcWNdx4PbKz95VoNrFJvaMg92XYDV19UK6Aw6QDxs8HgF7rfAXUGAHIMJK5Ednoh
	C+cZLHXA=
X-Gm-Gg: AZFdTZe/uRsw8A4dPYN6yI7oAMDAB/G1qoVrrvx5G0J2HDbXsw7r9X5ODZaYkbX/aJ2
	aftfvtpeqkxY2I6iSLaG4XX7/lWkFa4w4tGnNFhw4QYdkRDBD/a37BCq02aEmxV96PEEeHkYDo2
	NhqTEM/8CoBFHhzw0KjGGAtFVO4198V8klvx2B27xOWdvpAtntaygNOkM/p7Aqum33Cq5FfN8SY
	AAQOFjVpfLixcTheshTYoEgKctC2m9jHsd8bE+r14kWjZdk8/qT8bmknCq6D3D6dWsrNorfoD2I
	nA9uBh4gnUo+DHa00IaYGEzScIYIWkRBQc8bHZmrWlCNzx2lyqWc4ghdHjoZSthSVpj9lO/aRJ8
	7jwIu93tT5gBoqTLe/4r+DL+w1Me/aomz5bNVnPVp5+LoAtkeSVIxUUp82L0kdhTT62pqB71CHp
	B5/3tYu7cgYGsoY3wlCnATQcH9wg3SYkwogg62rKHtIPBa1Oo+lFAKiyY/9WNdO4tJks+SYqmun
	lIhqTRygVc2fQCgrnK39itcQqAb55m7TXGgp82MkZR6WmgPi27I/XqrdWdPzP8cxPWWg4ROnYSN
	QH4Ynrqsh7f+xiXIil9od3P6EVW+9YP4h0vwM+2aqo9mGSU9YMCAj6w6vnFBBjBr6wvZXsu9yNs
	OdE7RKwAbWg4sUw==
X-Received: by 2002:a05:600c:524a:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd92c72b39mr17027255e9.1.1797379397633;
        Tue, 15 Dec 2026 16:03:17 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:17 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 6/9] erofs-utils: lib: fix block addressing for flat inodes
Date: Wed, 16 Dec 2026 01:02:57 +0100
Message-ID: <20261216000300.89218-6-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000300.89218-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A device-relative block address may fit in 32 bits even though
the final address does not.  The device base is unknown when
reserving inode space, and compact inodes share the high address
bits with the link count.

On 48-bit filesystems, reserve extended inodes for hard-linked
regular files already mapped to external devices.  Return -EINVAL
if an extended inode is required with `force-inode-compact`.

Check the final block address on all devices, including the primary
device.  FLAT_PLAIN reserves the all-ones address for holes, so
block UINT32_MAX also needs 48-bit encoding.

Directories and hard-linked files with only tail data still need
handling if the first block is allocated after inode reservation.

Fixes: 54dd7ebd10b5 ("erofs-utils: mkfs: enable `--blobdev` for flat inode layouts")
Fixes: 6eae70b17a2b ("erofs-utils: mkfs: enable directory data in the metadata zone")
Fixes: d41a717721a2 ("erofs-utils: mkfs: support 48-bit block addressing for unencoded inodes")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/inode.c | 65 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 47 insertions(+), 18 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index 91c5050..7ba6e84 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -750,20 +750,27 @@ static int erofs_write_dir_file(const struct erofs_importer *im,
 	return err;
 }
 
+static bool erofs_flat_blkaddr_fits(struct erofs_inode *inode,
+				    erofs_blk_t blkaddr, erofs_blk_t mask)
+{
+	/* FLAT_PLAIN reserves the all-ones address for holes. */
+	return blkaddr < mask || (blkaddr == mask &&
+				  inode->datalayout != EROFS_INODE_FLAT_PLAIN);
+}
+
 static int erofs_inode_map_flat_blkaddr(struct erofs_inode *inode)
 {
-	const struct erofs_sb_info *sbi = inode->sbi;
-	erofs_blk_t dev_startblk;
+	struct erofs_sb_info *sbi = inode->sbi;
+	erofs_blk_t dev_startblk, blkaddr;
 	int dev_id;
 
 	if (inode->u.i_blkaddr == EROFS_NULL_ADDR)
 		return 0;
 
 	dev_id = inode->u.i_blkaddr >> EROFS_I_BLKADDR_DEV_ID_BIT;
-	if (!dev_id)
-		return 0;
-
-	if (dev_id <= sbi->extra_devices) {
+	if (!dev_id) {
+		dev_startblk = 0;
+	} else if (dev_id <= sbi->extra_devices) {
 		if (!sbi->devs[dev_id - 1].uniaddr) {
 			DBG_BUGON(1);	/* impossible now */
 			return -EBUSY;
@@ -777,7 +784,11 @@ static int erofs_inode_map_flat_blkaddr(struct erofs_inode *inode)
 		DBG_BUGON(dev_id != sbi->extra_devices + 1);
 		dev_startblk = sbi->metazone_startblk;
 	}
-	inode->u.i_blkaddr = erofs_inode_dev_baddr(inode) + dev_startblk;
+	blkaddr = erofs_inode_dev_baddr(inode) + dev_startblk;
+	if (!erofs_flat_blkaddr_fits(inode, blkaddr,
+			erofs_sb_has_48bit(sbi) ? BIT_ULL(48) - 1 : UINT32_MAX))
+		return -EOVERFLOW;
+	inode->u.i_blkaddr = blkaddr;
 	return 0;
 }
 
@@ -823,7 +834,7 @@ int erofs_iflush(struct erofs_inode *inode)
 	    inode->u.i_blocks > UINT32_MAX) {
 		nb.blocks_hi = cpu_to_le16(inode->u.i_blocks >> 32);
 	} else if (inode->datalayout != EROFS_INODE_CHUNK_BASED &&
-		   inode->u.i_blkaddr > UINT32_MAX) {
+		   !erofs_flat_blkaddr_fits(inode, inode->u.i_blkaddr, UINT32_MAX)) {
 		nb.startblk_hi = cpu_to_le16(inode->u.i_blkaddr >> 32);
 		if (inode->u.i_blkaddr == EROFS_NULL_ADDR) {
 			nlink_1 = false;
@@ -962,6 +973,12 @@ static int erofs_prepare_tail_block(struct erofs_inode *inode)
 			return -EIO;
 		}
 	} else {
+		/*
+		 * TODO: For hard-linked regular files with only tail data,
+		 * account for a possible 48-bit block address when sizing
+		 * the inode.  The tail block is allocated after inode space
+		 * is reserved.
+		 */
 		inode->lazy_tailblock = true;
 	}
 	if (is_inode_layout_compression(inode))
@@ -971,15 +988,17 @@ static int erofs_prepare_tail_block(struct erofs_inode *inode)
 
 static bool erofs_inode_need_48bit(struct erofs_inode *inode)
 {
-	if (inode->datalayout == EROFS_INODE_CHUNK_BASED) {
-		if (inode->u.chunkformat & EROFS_CHUNK_FORMAT_48BIT)
-			return true;
-	} else if (!is_inode_layout_compression(inode)) {
-		if (inode->u.i_blkaddr != EROFS_NULL_ADDR &&
-		    erofs_inode_dev_baddr(inode) > UINT32_MAX)
-			return true;
-	}
-	return false;
+	if (inode->datalayout == EROFS_INODE_CHUNK_BASED)
+		return inode->u.chunkformat & EROFS_CHUNK_FORMAT_48BIT;
+	if (is_inode_layout_compression(inode) ||
+	    inode->u.i_blkaddr == EROFS_NULL_ADDR)
+		return false;
+
+	/* The device base is unknown and an inline tail may spill to disk. */
+	if (S_ISREG(inode->i_mode) && erofs_sb_has_48bit(inode->sbi))
+		return inode->u.i_blkaddr >= UINT32_MAX;
+	return !erofs_flat_blkaddr_fits(inode, erofs_inode_dev_baddr(inode),
+				       UINT32_MAX);
 }
 
 static u64 erofs_inode_meta_size(struct erofs_inode *inode)
@@ -1007,9 +1026,15 @@ static int erofs_prepare_inode_buffer(struct erofs_importer *im,
 		if (!erofs_sb_has_48bit(sbi))
 			return -ENOSPC;
 		if (inode->inode_isize == sizeof(struct erofs_inode_compact) &&
-		    inode->i_nlink != 1)
+		    inode->i_nlink != 1) {
+			if (params->force_inodeversion == EROFS_FORCE_INODE_COMPACT) {
+				erofs_err("file %s cannot be in compact form",
+					  inode->i_srcpath);
+				return -EINVAL;
+			}
 			inode->inode_isize =
 				sizeof(struct erofs_inode_extended);
+		}
 	}
 	inodesize = erofs_inode_meta_size(inode);
 
@@ -1636,6 +1661,10 @@ static int erofs_mkfs_create_directory(const struct erofs_mkfs_btctx *ctx,
 	 * Directory on-disk inodes should be close to other inodes
 	 * in the parent directory since parent directories should
 	 * generally be prioritized.
+	 *
+	 * FIXME: Directory data blocks are allocated later.  A compact
+	 * inode cannot encode a FLAT_PLAIN directory whose first block
+	 * is at UINT32_MAX or above.
 	 */
 	ret = erofs_prepare_inode_buffer(ctx->im, inode);
 	if (ret)
-- 
2.54.0 (Apple Git-157)


