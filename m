Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB31606A335
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=CA7wGb74
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jldj26p6Zz30hg;
	Fri, 11 Dec 2026 03:39:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796920790;
	cv=none; b=myHFk5zIFI7cPzBeU8E4AVKwgmxBNipB1X4yJM0xZX2MwKNJjNdkHPgJTn8E4GH+SnjTH/EvKJhLAaLKejld9dAdC1GSylLpS5/edBSwlzuvk56ci1sSbD71O+8Ovk4EWbpjIxyI/Ht6uJEw30OqAWgB6L6Eza546rIzy6AnibRx+/xmWESMyfFqXrUcXt+VflpZInkth3im/0EYmhZeupXgMLLgUOtUM+yZxVLw021OwSjNewep5Z8uPi/DT8/+HmF7HxcXOQ6q3PdBYsXYWYF/tCwAJU4vZIE5OAePdBPvT8S7VLasDUnG9hCpfUjFr+I3zKC5R2JmIDEQismctw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796920790; c=relaxed/relaxed;
	bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PZc0paoYUYoexbBsnCeBngjzAV1+cV1MTzKvoYEM53y/uEw3fnBJl1BYzV9rJsZY2m3+eFArH4aL5bESsiPXv9jcBCjobE4cifjnaAfh66lyYSfQLTz8dvxd30yD2tLacHbhTPIWHa7UDbrlBQVgC86xJ1W6PEpOxkapPHx84bJlgqiPHeRllZYa4pqmuWNFuolRTWAWBMfOX/JGBVvcwstYs/2Y+2sMQwT5Y2RXoO1KWn/TGcA0eFW/YAyPt/CH8yafsxOSAFJGJ9IuAE/BXf3oXGHmDOkNxOpPffzJIN6cWcUqr3MoHjbGag1924PrZujE4n0emWocLnbxmBikBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=CA7wGb74; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=CA7wGb74;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jldj21fWDz30Wh
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 03:39:50 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f05bc71e01so14611175ad.0
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796920787; x=1797525587; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=CA7wGb74AsXc1RXaAcdGTbdpWJjbKAMHyLYxK38iqq27PWL2fUJ98rAUfFpyJr32Rg
         3eTBRcBXQslKG7bZerdB+GzgRe6EoSe9aKsjBBuqsj5GJNMNOod5BTr1aEDrFR+6x3Zm
         iUx+9Nmy9iPQx/MMbfT9EowcCj6/dEwCHrvIRD8aM3gb4J8FNVb1MYmdR7cfPFlw1Hwq
         74cGeCdv56Lxr2zmafq7VOalf4CSFCg9pNBuizkjqzP1aHYqSa+lgu31ckjYr4nj7jEN
         BtSYdrNqYq+qIB/eiTaytIS4eVllMtPBsr7rJ8jnZT81WQfIB5VvXg2ygTTYTDKL6G+O
         TI8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920787; x=1797525587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=PbqATd/WVSlcWWDOVk/nE0A3k9PwQF6BRgBE4B2U/kMPlgsZHvsmeYFZoFM8bWpj9e
         zAjulM7qxLRpQsJSLphqvtZLW/jHBfkbunwNduog4+gn3I/4zzKfSBqqe4gUg8RsB0EV
         YAogc/OdoHuP7+vSepY02wcl5joVo4kgif7U96mEga4iF/h6/kkHPm0LAM8papB24//U
         NruMTQR8ChsXGaucD/+36K1bKh0Wc+IDFQY1mkf5JcHCSy37l1Bfkx+ubC9mliqcLy4Q
         XNoYEu+HHjwW9RHX9BsiUoY/kteoa20eUvCsKKzSwvj9HRqRgC4vfdtxE5R07wp6ev9f
         EeaQ==
X-Gm-Message-State: AB4q+uGONyfNksjKxU4oAO45XLVSsUsXYjAb9GrsI4rERZxefLjkQAbc
	V0kcrdud1p7xeM3VffFMCN/oMdPvoJxXz7DH19wmQW9EDt2OdyH88c8PvSknzCabmf2JwRHzfGZ
	iCKZ20Yo=
X-Gm-Gg: AZFdTZcUSSs32q7zp0ca8y8aJY+ISJbsK3D4AbyI+1+d9CdnjQPlhYaNQ1qKVJ/3nQi
	M/I/xduHPEkAetvQgOxzXMeUtWrsU2az4dWlGI5ckLGhkIgD9vuFEo4cRK3Bi9niNIjvo9WVfCz
	Px02zeGnK36JFvqzEOHDSz/3dpd7JqG86L3ISylhAEPH6Di5uG9nujFQcEhn1PiePXsQ5/DWYLp
	5cYoV0rfL0Gij/f5gYpwu/OGaX8CVyeo0sDmC5hnVZwDgJp0kK9rbWwJ/QoIKJGQ0UB3nmRyR3U
	f8K+32CrUEJFRnOoe8evZGlMxHqCWBfpijI5zysE4ugIggQOtj+z/+k+ZtlZWePaLnWcUsKqhNR
	SPk4KIs7tASkvsaIUAh+Zd+XXXirljai42TFOKfB1pFhYx/J3rDQFsBjZhLCL8+JDPb24NUqPrY
	GxkYXRYy3QCz5gzys6Jts1VcRV5YcTIkE3fxyrJXd3qVEwMcepH4U8ZpiJ0G1s+AVisMUVgtQRK
	Hf93ObC5Xj77I/JF2KXGNBndeVh1QrM70DvhEe7M64S/k6tEhfvRCLGJR2HWOIpmhGd2+2MPwuJ
	Yv6oGg7xJh2nVM4XJDKFKw1Jh9VWPi5xqBmztA==
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr81649675ad.15.1796920787229;
        Thu, 10 Dec 2026 08:39:47 -0800 (PST)
Received: from F7R9GP321C ([65.152.133.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm43413375ad.15.2026.12.10.08.39.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:39:46 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 1/2] erofs: open extra devices when parsing mount options
Date: Thu, 10 Dec 2026 08:39:43 -0800
Message-ID: <20261210163944.67635-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210163858.67419-1-xiang.gao@docker.com>
References: <20261210163858.67419-1-xiang.gao@docker.com>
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

Open device= paths in erofs_fc_parse_param() and keep the files directly
in erofs_device_info. This removes dif->path and avoids retaining
pathnames for the lifetime of the mount.

For block-backed mounts, claim and register each block device once the
superblock is available. Check that the claimed device matches the
opened file. Distinguish claimed files by their block-device inode so
partial mount cleanup releases each file correctly.

Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/internal.h |  1 -
 fs/erofs/super.c    | 71 +++++++++++++++++++++++----------------------
 2 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/fs/erofs/internal.h b/fs/erofs/internal.h
index c16dfa752cf9..d05d1a224854 100644
--- a/fs/erofs/internal.h
+++ b/fs/erofs/internal.h
@@ -42,7 +42,6 @@ typedef u64 erofs_off_t;
 typedef u64 erofs_blk_t;
 
 struct erofs_device_info {
-	char *path;
 	struct file *file;
 	struct dax_device *dax_dev;
 	u64 fsoff, dax_part_off;
diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index a55f553b24c5..1b02e7c1cc4c 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -137,8 +137,8 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 			     struct erofs_device_info *dif, erofs_off_t *pos)
 {
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
+	struct file *file = dif->file;
 	struct erofs_deviceslot *dis;
-	struct file *file;
 	bool _48bit;
 
 	dis = erofs_read_metabuf(buf, sb, *pos, false);
@@ -146,34 +146,36 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 		return PTR_ERR(dis);
 
 	if (!sbi->devs->flatdev) {
-		file = erofs_is_fileio_mode(sbi) ?
-				filp_open(dif->path, O_RDONLY | O_LARGEFILE, 0) :
-				fs_bdev_file_open_by_path(dif->path,
-						BLK_OPEN_READ, sb->s_type, sb);
-		if (IS_ERR(file)) {
-			if (file == ERR_PTR(-ENOTBLK))
-				return -EINVAL;
-			return PTR_ERR(file);
-		}
-
 		if (!erofs_is_fileio_mode(sbi)) {
-			dif->dax_dev = fs_dax_get_by_bdev(file_bdev(file),
+			struct block_device *bdev;
+
+			if (!S_ISBLK(file_inode(file)->i_mode))
+				return -EINVAL;
+			bdev = file_bdev(file);
+			file = fs_bdev_file_open_by_dev(bdev->bd_dev,
+						BLK_OPEN_READ, sb->s_type, sb);
+			if (IS_ERR(file))
+				return PTR_ERR(file);
+			if (file_bdev(file) != bdev) {
+				fs_bdev_file_release(file, sb);
+				return -ENXIO;
+			}
+			fput(dif->file);
+			dif->file = file;
+			dif->dax_dev = fs_dax_get_by_bdev(bdev,
 					&dif->dax_part_off, NULL, NULL);
 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
-			fput(file);
 			return -EINVAL;
 		} else if (erofs_is_stacked_file(file)) {
-			erofs_err(sb, "%s: file-backed devices cannot be on stacked fses",
-				  dif->path);
-			fput(file);
+			erofs_err(sb, "%pD: file-backed devices cannot be on stacked fses",
+				  file);
 			return -EINVAL;
 		}
 		if (!dif->dax_dev && test_opt(&sbi->opt, DAX_ALWAYS)) {
-			erofs_info(sb, "DAX unsupported by %s. Turning off DAX.",
-				   dif->path);
+			erofs_info(sb, "DAX unsupported by %pD. Turning off DAX.",
+				   file);
 			clear_opt(&sbi->opt, DAX_ALWAYS);
 		}
-		dif->file = file;
 	}
 
 	_48bit = erofs_sb_has_48bit(sbi);
@@ -489,6 +491,7 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 	struct erofs_sb_info *sbi = fc->s_fs_info;
 	struct fs_parse_result result;
 	struct erofs_device_info *dif;
+	struct file *file __free(fput) = NULL;
 	int opt, ret;
 
 	opt = fs_parse(fc, erofs_fs_parameters, param, &result);
@@ -527,22 +530,22 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 			return -EINVAL;
 		break;
 	case Opt_device:
+		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+			break;
+		file = filp_open(param->string, O_RDONLY | O_LARGEFILE, 0);
+		if (IS_ERR(file))
+			return PTR_ERR(file);
 		dif = kzalloc_obj(*dif);
 		if (!dif)
 			return -ENOMEM;
-		dif->path = kstrdup(param->string, GFP_KERNEL);
-		if (!dif->path) {
-			kfree(dif);
-			return -ENOMEM;
-		}
 		down_write(&sbi->devs->rwsem);
 		ret = idr_alloc(&sbi->devs->tree, dif, 0, 0, GFP_KERNEL);
 		up_write(&sbi->devs->rwsem);
 		if (ret < 0) {
-			kfree(dif->path);
 			kfree(dif);
 			return ret;
 		}
+		dif->file = no_free_ptr(file);
 		++sbi->devs->extra_devices;
 		break;
 	case Opt_domain_id:
@@ -922,15 +925,17 @@ static int erofs_release_device_info(int id, void *ptr, void *data)
 {
 	struct super_block *sb = data;
 	struct erofs_device_info *dif = ptr;
+	struct file *file = dif->file;
 
 	fs_put_dax(dif->dax_dev, NULL);
-	if (dif->file) {
-		if (S_ISBLK(file_inode(dif->file)->i_mode))
-			fs_bdev_file_release(dif->file, sb);
+	if (file) {
+		/* Claimed files use the block-device inode directly. */
+		if (S_ISBLK(file_inode(file)->i_mode) &&
+		    file_inode(file) == file->f_mapping->host)
+			fs_bdev_file_release(file, sb);
 		else
-			fput(dif->file);
+			fput(file);
 	}
-	kfree(dif->path);
 	kfree(dif);
 	return 0;
 }
@@ -959,11 +964,7 @@ static void erofs_fc_free(struct fs_context *fc)
 {
 	struct erofs_sb_info *sbi = fc->s_fs_info;
 
-	/*
-	 * Freed here only if an error occurs before the sb is set up; at that
-	 * point no block-backed device has been claimed (that happens in
-	 * fill_super), so the NULL sb never reaches fs_bdev_file_release().
-	 */
+	/* Devices owned by the mount context have no superblock registration. */
 	if (sbi)
 		erofs_sb_free(sbi, NULL);
 }
-- 
2.54.0 (Apple Git-157)


