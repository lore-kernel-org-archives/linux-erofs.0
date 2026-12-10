Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C721606A31A
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=ySaYJ8B9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jldhF57CGz30hg;
	Fri, 11 Dec 2026 03:39:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796920749;
	cv=none; b=QrSkFYRGA2HRFkFCCXjJUmp7T+SxICLShIQJTBhCs9DN+kKZMsfrPBErblWSgh9F65pF1PCykgsknMLWZa9pA1ld59UN+vGIR5rRWvTr8su6C2iK1HvvlDVafoESBddbDSBMTPbs3UdE9Q2TDoSdQ7/f2gLfLOnnIV2kMtxvd0geZmULryp30gBCv42ZjK0ePQOZw7uXUzX9jfbsLqLh2YU9zvtRUS97gz+CJIw2qROqwOvObyflS28ph+YkZCYpgXKezgC6IC02+s2v3cfGWPSPwQhwomN+sOA8vY9iYDLip8mxWQIw1korf3LX3umohXGTHMffj1npYE6L3pEW7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796920749; c=relaxed/relaxed;
	bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=kD+9FgL/qxrY/yX+wq+DwBrANLi48maRJVfpHXDFKPz/eC/RzqOlbP9+++uzhYa/iIkqFNraepI9zGfDvUXtSspSzSGycbvSo1h+9j/g6abpP+kHcgYBkWiArfIBihSo6ji1fGtclrapXiHq6fRUG2Qxb0MRZN9kXmn8QoTAiVAb4bR+WlId3kD+SQXHc5WXgIGovg8rJAXXdOcXsRVYDnDip/KYf5DolWCCAfFNzma+eiRro3BjZx6ENumtIIE4/83PnM+y97ruYqGJInGDz3U2bEM+iI5lli5uOuL+WBKls/kv8/Q0wY9Ew5LmKuUt91W841VPiJcmBGxmRDVRtA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=ySaYJ8B9; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=ySaYJ8B9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com [IPv6:2607:f8b0:4864:20::534])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jldhD3HqHz30Wh
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 03:39:07 +1100 (AEDT)
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce13249fff8so639261a12.0
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796920744; x=1797525544; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=ySaYJ8B9vtSAdG1I6Rda9SQwqAASiREWfQjDsQkqC5wGDTsEx5jEYWck/HS/a79p6B
         izKTW8Gjpj/2GcZvifgEr3WCWVqp3AI0HQ6avLFVltwbEhjKBDO3zsgYL1Y1IWxJNEv9
         WMtIqCXQiAJCe2JEWPuWruJqVEEvKbwCzXE+xZ18pPG7t06l4ugk1AZJbhuRi15GUhDq
         /xxMbjPbyvG2HaUN/mEERatRBy8UgNY+VlHKqlFCw9IWkA3DUr9EZ8lkiOH/6UrdBhzK
         qr8es75A9fS7CTDZBWpw7oy/iL8IAKqmufED1YAZUVvLaq+gcF4hfXqeO7B6YTnBR+rC
         9NXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920744; x=1797525544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=CXtEDrf4XUFEa3OqMRElz6+TpKVqTlFDjkNalSdlknspZNr0DYYiON7mXDcLmNBCY3
         Fd9meBcKaoYtIE7eDjNOJUMK+8nT1xAmb1gpmtgy5SSqPZ+M3csrQgVBFvelqwiOMbed
         UpxHojZ1w3WQIY5V0q79EO73WdAgldRPfTbWmD1SegcGHzUb3l6/1UJ8JUGSzQKp2T2L
         FECgyJtS+Rq2fXxwp7DHOLVOZr/qbZX4uZaqIKfModVE5++9rnwg1joZyikrj3pwAZLS
         1chXsxqITRGyatS4Cuiwv2zY3HOQovZUpBi1FPR3+kfVcGxhPphB6vwGlBIQOLsDqS8z
         5pkg==
X-Gm-Message-State: APuU4Z/NGOVR8oxPPKMg3UIRNmIzZW7jYO+6iyvRZXY6Un7aDJ97C647
	OuR/s8GhuW9C9B37TLLMFnzjDqH8ufAcbsfhoeTSlLJuysXgvNIviLlPL5UM4FX9cTfFfkjUi/p
	8AfT7NmY=
X-Gm-Gg: AZFdTZcNgItKXTS9YjOaqJ+7Q+ATFdgFpCmGJfctbW+CLf9uvfrICVqasZ+vwdTgbL/
	y0dgXRI4Ktw2U0q3t6Fg2831W+GHcbmGBJ/YqvoJgyDYwZ1Weojdm1cWxD1hFWRulDAXP5W72US
	S/8hiBDL+GYYIHpPmAzxaRe/O8GkkEdRZ7u9VeNSUwzHzCMthsnjjC+/dNyR/K4AopzZXVK42OQ
	nngvsp8c4usnPq/E/W6zl+/I83ks4HfZPmWRIgdhnISn3KpHBRLROl61spk121sfYpnOWf12N/R
	AcoQp4r+yJWhq4afdzsxa63haQkI9FJ9Xywa52K7/DznBgQ9660YBO8tfc5lJz9fIhHXSrIH/sR
	bbHkAiBIcX9G2XpUbM4vSiAHNqq4t4/E98Kb0TdxCHOwix3/U62aElLO6nMgHIfOTIT2w300hJ5
	vdzeUH68PSXorYGJTCGuyuTErbLMkDoCyFhdKHcOo9zPtVSdPImPDaICFUHn4kgKR62Jvz0oE86
	Q3JEjFNUuYvTuMXHmn477AtoEa4BiWKVVaTpXaiNHhkZhWzSIQgPZwy/4uyajkNHxQ46R338xr1
	NLxprx7F4ct70WkgHu20pdqu6x72v7Sl0U3EpQ==
X-Received: by 2002:a05:6a21:e08a:b0:3f9:563:a646 with SMTP id adf61e73a8af0-41dace8ce0cmr2864609637.2.1796920744251;
        Thu, 10 Dec 2026 08:39:04 -0800 (PST)
Received: from F7R9GP321C ([65.152.133.111])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm3903650a12.29.2026.12.10.08.39.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:39:03 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 1/2] erofs: open extra devices when parsing mount options
Date: Thu, 10 Dec 2026 08:38:57 -0800
Message-ID: <20261210163858.67419-1-xiang.gao@docker.com>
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


