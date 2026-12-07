Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC53606A324
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 03:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=NoI0X/8+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjRfQ5bykz2xlh;
	Mon, 07 Dec 2026 13:59:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796612398;
	cv=none; b=Kyn8PWUp2TSYLEX0EhYlM2gXF/yuJ5b7uNQAs/u1yNajpBPyGAMn1TbrCx4PTja54dM2PHOdDPQZoFGaqM4thCMR1qmXUOZzsD77SpUzGAUhldTcPTFUHKCyTi3xGK0oog4broQntrRJoFqzIU42jZi4kBdwkP6cpfMH0XLd0JpG4ZIpzUmHCgtpnGV+T7I9Dta1bTc5B/nI78cEY6U4Em7iqUrkaU/BvOu0/4SHqWVBbayNOn5FgwwgRT2pn4hhGnbILX3FA+nkAP6g+02bs8ePb1KwO00aRQIlFaEtOTN7G7pcmhnqEGykLSjyyEKwkA+kYaurIK+JATWpeMACpw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796612398; c=relaxed/relaxed;
	bh=+QMZIcfVqNWENJVnipNWjwNRqW9+QI4RVQ2FSbcGLfI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=bSP0WN5YwXk/Yva7YMOE58ZNLVUHj+VYqeyrRJDkci4IOnW6GfJVcC4g25vicV8fQvGSfIPDYNchpXiww0btsbxjhzQAtEIVPcKZ+abNlKucUU+tAhY2GJipAttyns9DzDUZOcI8Xo6jB6gqIlSKjOFyN1GHBkFCt5a7x0XrF9ZuUhuNvRwtSphYoBO7x/BrLh/+ohkVJEa7hqh1UaJ6GTTl1coAOoDf+29B3naxi2MJLPYpWa2wsRZLYf/s6i/hI+4cENxmzniwgd+wptaelHhXDDArEYR/grQGniVeet1F01hvg2KzVPJ4wBAYlBwbT+mBSDQeocnvKeyDlyTe8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=NoI0X/8+; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=NoI0X/8+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com [IPv6:2a00:1450:4864:20::32b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjRfP12Kpz2xSN
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 13:59:56 +1100 (AEDT)
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso27399505e9.3
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 18:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796612388; x=1797217188; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QMZIcfVqNWENJVnipNWjwNRqW9+QI4RVQ2FSbcGLfI=;
        b=NoI0X/8+Fx5IArx2hpV09xwD9VrRhE7XpsQxLnWFuuBMshKI6aLNcoaHfvcSSi0JAB
         sZjFvGSdLEFKzDUUffdWhezw7WsNxU09KJKOCtwLr4BsDTj3x8zYzHugHge+Pfdbja8R
         jVD5XlvKe0FgwPl602phJJgQGFkew0002OK1fosnXiG5HOka93RFjHbnTUAEJa5MJrmz
         a+FuoizjEyn8qFZzoYCf5YS+GCGXmAnM70hOiNyRiURXGGuG+39kjHZQiUBZpGCyda0J
         FtFGg15ptFFtKQDtXyGawGPFFYLTed6+7HS6XsBqapFgeUpkVqlHlostkT+dkBc+bN0R
         cVMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612388; x=1797217188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QMZIcfVqNWENJVnipNWjwNRqW9+QI4RVQ2FSbcGLfI=;
        b=2xx2vL1qSusxou9P+17Y3ES1mzsrDwAMFzI5Cq2bxuzZv0RmPZX0+Dx2xApVXpQlNm
         bu8BxsV1Pv19daJS64ia9gXXrNjvsC5m8g4BNOXq4BKVDtzGw7Udsic/xVjo2PhD4T28
         lR9NXLOs79f7lG/r5Di0j+Y+hb9iaRFKP9jONo9E2WzQ1IVZOfX0FOf/9gQKOh2ry7mO
         1TuLowu+qPqV+bd2ok7VOBt6nhBY/a4p8GCXZUx0Y+CaCalcTXn76V/ky7c0GQX1TUVJ
         CvqCRRy3RQSOy9b8uNDxptvSyJ+RfXk1NSqvDjWOrN3Q86Q25nsG5Qt9rSCmyMWdvDUx
         87Jg==
X-Gm-Message-State: APuU4Z/9kzSmiofymlfmYdppg72kZlw/MVHRRENI20/iS/0KiR7zvYQF
	x8HPchny2buduwrGLhWBPrIt+4c1c/XGdXkFJpGm0lQMV+Yk4UlKBmYWALUW5nxauCckiv9jwvw
	oDY3k
X-Gm-Gg: AZFdTZfDFy0dUSPGiX0W9AR8o3wCf7p4luiTSJLGJvMhkniuCscyL0tQumYILgi11Y5
	R6P78NHBVAYSPZEkJyO8+JEIJnPqTdKegDz7+xPBpPXoAk7Cm1+ImDvcdz07OUpU0E1a8Km73Do
	PBSyZf0z0SL2eybky7vCx1fVS6dbT3Ifyq6j+PjbWWbQHa0wS3JJ/o2bnD/qTVtqX33WXCnNMhq
	c1vuGYrrTUjfl7MB93b74+kzl0qmBK6wLPtGq6VlT4xzrsWFL3++nZI3D0gUvxioaXeWw/A0Rw+
	s5aPiwYlih7VGs4oMIbS8b7aQN922WcLIaz3B2DIz/IOFqYtoCvpi4PV2FomlQnhTvQFvEn1KJy
	tiewojhz/m16U51KH2D+PP2IHQuj7ykQSQilHfHuy3Z88WBmwAOPdIJZ+MDY88RP+sWnmpe2ORX
	shxlDGThPdBRflpCPa1kuRkRI88otJM3iYakbpXCWORONYlEp+TiTxRlqIlu5YlrC3cXkrQVwtS
	l37MG8zmJw8w21urJFiy5UbELqBPEIBW9MJapcSOQD/tICo1YH9+you5uSItqG33zZBiVUhnnzX
	9EppfGRC2G9+DjACFSXqIlq0K+IrgJqRbAhhO2HCMjZX
X-Received: by 2002:a05:600c:45c3:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bbeb8512b3mr167866375e9.11.1796612388361;
        Sun, 06 Dec 2026 18:59:48 -0800 (PST)
Received: from F7R9GP321C ([212.144.246.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm19672138f8f.46.2026.12.06.18.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:59:47 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	YanXin Li <fadouse@pm.me>,
	stable@vger.kernel.org,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH v3] erofs: validate fsoffset alignment and fix metadata reads
Date: Mon,  7 Dec 2026 03:59:43 +0100
Message-ID: <20261207025943.46870-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: YanXin Li <fadouse@pm.me>

For block-backed mounts, fsoffset is validated too late, allowing
out-of-bounds reads of the superblock, its checksum and compression
configurations.  Metadata copies also ignore the backing offset.

On a 4 KiB-page kernel with Generic KASAN, reproduce by placing a
1 KiB-block image after a 3072-byte prefix in a loop backing file.
With /dev/loopN exposing the whole file, run:

  mount -t erofs -o fsoffset=3072 /dev/loopN /mnt

The superblock falls in the next page, past the mapped page:

  BUG: KASAN: use-after-free in erofs_fc_fill_super+0x2b04/0x36c0
  Read of size 4 at addr ffff88800f8c1000 by task test_erofs_fsof/102
  ...
  erofs_fc_fill_super
  get_tree_bdev_flags
  erofs_fc_get_tree
  vfs_get_tree
  fc_mount
  path_mount
  __x64_sys_mount

Fix this by validating sector alignment upfront, mapping the superblock
at its actual offset, checking block alignment before checksumming and
including the backing offset when bounding metadata copies.

Reject fsoffset=4095 and fsoffset=2048 for 4 KiB-block images with -EINVAL
before unsafe accesses.  Keep supporting fsoffset=3072 for 1 KiB-block
images and fsoffset=2048 for 2 KiB-block images with compression configs.

Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
Cc: stable@vger.kernel.org
Signed-off-by: YanXin Li <fadouse@pm.me>
[ Gao Xiang: adjust the logic a bit and refine the commit message. ]
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
v3:
 - don't use PAGE_SIZE since erofs_bread() can handle it correctly

 fs/erofs/super.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index ce05557bd998..8b292ce1299e 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -38,9 +38,9 @@ void _erofs_printk(struct super_block *sb, const char *fmt, ...)
 	va_end(args);
 }
 
-static int erofs_superblock_csum_verify(struct super_block *sb, void *sbdata)
+static int erofs_superblock_csum_verify(struct super_block *sb,
+					struct erofs_super_block *dsb)
 {
-	struct erofs_super_block *dsb = sbdata + EROFS_SUPER_OFFSET;
 	u32 len = 1 << EROFS_SB(sb)->blkszbits, crc;
 
 	if (len > EROFS_SUPER_OFFSET)
@@ -109,8 +109,8 @@ void *erofs_read_metadata(struct super_block *sb, struct erofs_buf *buf,
 	*lengthp = len;
 
 	for (i = 0; i < len; i += cnt) {
-		cnt = min_t(int, sb->s_blocksize - erofs_blkoff(sb, *offset),
-			    len - i);
+		cnt = min_t(int, len - i, sb->s_blocksize -
+				erofs_blkoff(sb, buf->off + *offset));
 		ptr = erofs_bread(buf, *offset, true);
 		if (IS_ERR(ptr)) {
 			kfree(buffer);
@@ -252,16 +252,14 @@ static int erofs_read_superblock(struct super_block *sb)
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct erofs_super_block *dsb;
-	void *data;
 	int ret;
 
-	data = erofs_read_metabuf(&buf, sb, 0, false);
-	if (IS_ERR(data)) {
+	dsb = erofs_read_metabuf(&buf, sb, EROFS_SUPER_OFFSET, false);
+	if (IS_ERR(dsb)) {
 		erofs_err(sb, "cannot read erofs superblock");
-		return PTR_ERR(data);
+		return PTR_ERR(dsb);
 	}
 
-	dsb = (struct erofs_super_block *)(data + EROFS_SUPER_OFFSET);
 	ret = -EINVAL;
 	if (le32_to_cpu(dsb->magic) != EROFS_SUPER_MAGIC_V1) {
 		erofs_err(sb, "cannot find valid erofs superblock");
@@ -273,6 +271,11 @@ static int erofs_read_superblock(struct super_block *sb)
 		erofs_err(sb, "blkszbits %u isn't supported", sbi->blkszbits);
 		goto out;
 	}
+	if (sbi->dif0.fsoff & ((1UL << sbi->blkszbits) - 1)) {
+		erofs_err(sb, "fsoffset %llu is not aligned to block size %lu",
+			  sbi->dif0.fsoff, 1UL << sbi->blkszbits);
+		goto out;
+	}
 	if (dsb->dirblkbits) {
 		erofs_err(sb, "dirblkbits %u isn't supported", dsb->dirblkbits);
 		goto out;
@@ -280,7 +283,7 @@ static int erofs_read_superblock(struct super_block *sb)
 
 	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
 	if (erofs_sb_has_sb_chksum(sbi)) {
-		ret = erofs_superblock_csum_verify(sb, data);
+		ret = erofs_superblock_csum_verify(sb, dsb);
 		if (ret)
 			goto out;
 	}
@@ -553,6 +556,9 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 			clear_opt(&sbi->opt, DIRECT_IO);
 		break;
 	case Opt_fsoffset:
+		if (result.uint_64 & (SECTOR_SIZE - 1))
+			return invalfc(fc, "fsoffset %llu is not " __stringify(SECTOR_SIZE) "-byte aligned",
+				       result.uint_64);
 		sbi->dif0.fsoff = result.uint_64;
 		break;
 	case Opt_inode_share:
@@ -741,9 +747,6 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 			return -EINVAL;
 		}
 	}
-	if (sbi->dif0.fsoff & (sb->s_blocksize - 1))
-		return invalfc(fc, "fsoffset %llu is not aligned to block size %lu",
-			       sbi->dif0.fsoff, sb->s_blocksize);
 
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && sbi->blkszbits != PAGE_SHIFT) {
 		erofs_info(sb, "unsupported blocksize for DAX");
-- 
2.54.0 (Apple Git-157)


