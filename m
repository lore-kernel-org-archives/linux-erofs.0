Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392A4606A31A
	for <linux-erofs@archiver.kernel.org>; Sun, 20 Dec 2026 15:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=I7pvwBQH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jslnc5Hp3z30WF;
	Mon, 21 Dec 2026 02:35:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797780900;
	cv=none; b=MyIYivJ4MwuY4vuTA6ydBrF+/vmfo+jmOHkopA4Utx5Lg3o7aDktvuBYaVPaC356ucBfWt1PUPaAreJJgXdshUH42woXvVWN6POriEXDYe01po8c4Gj/QIy0UA0l+hW+7pEnQ+4rKGpmkNY2FacHC4OZb4Uq50bBsciYMM2PMCZjKvcYPg+fpQJNXTY6SfqZa//GUdftFxecNBECnXo3lGrp1S8TcYFJCoE6bVFmlSZfduOfb0/ILtQxuvrGxZsA0qRMKUCFo1LU0A25rb2EECvPMAP9gJG9ON/evixnQ0zMVB90FdUo8xXFAqoPkc5S65hp9uuXeA+4Ln7lc7SRfA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797780900; c=relaxed/relaxed;
	bh=Iq5O8ZZxhQTq80QyRdtkyIy0UBwEbr+A6ZeWbuAWF8A=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=NG4v2VtX3/eSiMWv7V4SpzBi+6fYbH4uEjOTl9wn4pHIsbYLO9bbvanmdvMJiGTyvV+WahHMHR/sabPHHrJzwVJF9itZcW+XziIH1G9IGaLEqAO4uJVmMYfEX7xVV2osxPmiYgRPwS6EM4I7ylKUD1+L8++WeDNhZerTFIhr8V+kITzD2VaY7GVet11Ni6ntZY/m23Z9H+wRgW57muhtgJvOrGZReiTNP1KkGEBopWqn2dMp98h1bZrX53/rjM5gCNKzD4L1Nj2BMxoilwO1NnPtTr7iukS6dsyqL1K0Eed8ZaOt+8uzo1PXpDwQnaDdkBRv6NJnqJVo3ptCS5cC/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com; dkim=pass (2048-bit key; unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=I7pvwBQH; dkim-atps=neutral; spf=pass (client-ip=52.13.214.179; helo=pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=8072a4b42=tnealt@amazon.com; receiver=lists.ozlabs.org) smtp.mailfrom=amazon.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=I7pvwBQH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amazon.com (client-ip=52.13.214.179; helo=pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=8072a4b42=tnealt@amazon.com; receiver=lists.ozlabs.org)
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jslnb3Dr3z30Vv
	for <linux-erofs@lists.ozlabs.org>; Mon, 21 Dec 2026 02:34:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797780899; x=1829316899;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Iq5O8ZZxhQTq80QyRdtkyIy0UBwEbr+A6ZeWbuAWF8A=;
  b=I7pvwBQHVi76LaDayGvIV8nX9hqyn7AEb5Np/iiUH859+oCVz8KcCswK
   Ss5cfj+0EEIV9piP6sxPlILVXrKNC6lJhcl3GBHDUVA/6eCJJOFEjWVOf
   lDIRDUcHdes0BV6oj7qoUfnQKnyvFNLfZ5e8Mzeg31tUhOkouZh+thgl8
   Rt77Hbr/RlhlJtaPYyEyoQr3Mt0ZXFy5QSGtBWA7HuaDUedKI/rUm9leM
   gAnmMd8ZCc48AKH1dex1KcEJkL1pas3kv+8mNvZPBdSAQnVE0s1/953Iw
   Q0nNZ6bXXduwVbnXbnV5OoHU2vyr5YSoqsRujMX57DNwDW6w5g6Wb1AVu
   Q==;
X-CSE-ConnectionGUID: SwhafTFlQs2pzPwe33D75Q==
X-CSE-MsgGUID: IspdiDRnSW66TNnVfe59Gg==
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="37472686"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 15:34:52 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:14488]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 9a975a77-4d6b-42ab-b437-77af1a2654b7; Sun, 20 Dec 2026 15:34:52 +0000 (UTC)
X-Farcaster-Flow-ID: 9a975a77-4d6b-42ab-b437-77af1a2654b7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 15:34:52 +0000
Received: from dev-dsk-tnealt-1e-a142019b.us-east-1.amazon.com (10.96.136.176)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 15:34:51 +0000
From: Todd Neal <tnealt@amazon.com>
To: <linux-erofs@lists.ozlabs.org>
CC: Gao Xiang <xiang@kernel.org>, Yifan Zhao <zhaoyifan28@huawei.com>
Subject: [PATCH] erofs-utils: lib: hide older layers below non-directory entries
Date: Sun, 20 Dec 2026 15:34:45 +0000
Message-ID: <20261220153445.193965-1-tnealt@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

overlayfs stops looking up older layers at the first entry that is not
a directory.  A directory recreated above a regular file or symlink
should therefore hide the directory contents of layers below that file.

Rebuild and incremental modes only treat a lower whiteout this way.  Any
other lower non-directory (regular file, symlink, device, fifo or
socket) is skipped instead, so contents of a directory further down are
merged back in.

Mark the merged directory opaque for any lower non-directory, as is
already done for whiteouts.

Fixes: 39147b48b76d ("erofs-utils: lib: add erofs_rebuild_load_tree() helper")
Fixes: f64d9d02576b ("erofs-utils: introduce incremental builds")
Assisted-by: kiro-cli:claude-opus-5.5
Signed-off-by: Todd Neal <tnealt@amazon.com>
---
This shows up when merging container image layers with --ovlfs-strip=1.

Reproducer (no root needed; old must not be listed):

  mkdir -p l1/x l2 l3/x
  echo old > l1/x/old; echo f > l2/x; echo new > l3/x/new
  for l in l1 l2 l3; do mkfs.erofs --quiet -Enoinline_data $l.erofs $l; done
  mkfs.erofs --quiet --ovlfs-strip=1 merged.erofs l1.erofs l2.erofs l3.erofs
  dump.erofs --ls --path=/x merged.erofs

Before: new, old.  After: new.

Stacking the same three images with overlayfs (as root) lists only new:

  for l in l1 l2 l3; do mkdir -p m$l; mount -t erofs -o ro $l.erofs m$l; done
  mkdir -p ovl
  mount -t overlay overlay -o lowerdir=$PWD/ml3:$PWD/ml2:$PWD/ml1 ovl
  ls ovl/x

Tested by comparing merged images (read back with fsck.erofs --extract)
against kernel overlayfs over the same per-layer images: every 3-layer
stack of {absent, file, symlink, whiteout, dir, opaque dir, dir with a
nested whiteout, whiteout plus dir in one layer} and every 4-layer stack
of {file, whiteout, dir, opaque dir}, 768 stacks.  36 stacks differed on
dev, all of this kind; none differ with this patch.  Incremental mode
(--incremental=data adding x/new over a base image with a file or
symlink x, stacked on an older x/old) leaked x/old before and does not
after.

A further 784 3-layer stacks mixing in char/block devices, fifos and
sockets, including partial merges kept as overlayfs lowers, differed in
8 stacks on dev and none with this patch.  Incremental mode with a base
x of each of those types behaved the same way.

 lib/rebuild.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/lib/rebuild.c b/lib/rebuild.c
index 36699d5..c112dc9 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -537,20 +537,19 @@ static int erofs_rebuild_dirent_iter(struct erofs_dir_context *ctx)
 		if (ret)
 			goto out;
 		mergedir = d->inode;
-		if (erofs_inode_is_whiteout(&src)) {
+		if (!S_ISDIR(src.i_mode)) {
 			/*
-			 * The upper directory hides this whiteout, but older
-			 * layers must stay hidden as well.  Mark the merged
-			 * directory opaque to stop both the current tree merge
-			 * and a later overlayfs merge.
+			 * The upper directory hides this whiteout or other
+			 * non-directory, but older layers must stay hidden as
+			 * well, as overlayfs stops its lookup here.  Mark the
+			 * merged directory opaque to stop both the current
+			 * tree merge and a later overlayfs merge.
 			 */
 			ret = erofs_set_ovl_xattr(mergedir,
 						  EROFS_OVL_XATTR_OPAQUE,
 						  "y", 1);
 			goto out;
 		}
-		if (!S_ISDIR(src.i_mode))
-			goto out;
 		/*
 		 * The lower directory is opaque, so layers below it must stay
 		 * hidden.  Preserve that property on the merged directory.
@@ -746,15 +745,16 @@ static int erofs_rebuild_basedir_dirent_iter(struct erofs_dir_context *ctx)
 	} else if (S_ISDIR(d->inode->i_mode)) {
 		struct erofs_inode *inode = d->inode;
 
-		/* the upper directory hides this whiteout */
-		if (ctx->de_ftype == EROFS_FT_CHRDEV &&
-		    erofs_nid_is_whiteout(dir->sbi, ctx->de_nid))
+		if (ctx->de_ftype != EROFS_FT_DIR &&
+		    ctx->de_ftype != EROFS_FT_UNKNOWN) {
+			/*
+			 * the upper directory hides this whiteout or other
+			 * non-directory, so older layers stay hidden too
+			 */
 			ret = erofs_set_ovl_xattr(inode,
 					EROFS_OVL_XATTR_OPAQUE, "y", 1);
-
-		/* update sub-directories only for recursively loading */
-		if (ctx->de_ftype == EROFS_FT_DIR ||
-		    ctx->de_ftype == EROFS_FT_UNKNOWN) {
+		} else {
+			/* update sub-directories only for recursively loading */
 			erofs_remove_ihash(inode);
 			inode->dev = dir->sbi->dev;
 			inode->i_ino[1] = ctx->de_nid;
-- 
2.50.1


