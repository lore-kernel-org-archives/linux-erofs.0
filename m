Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B643D606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 11 Dec 2026 21:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=zJrq0lJj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmNQ4491Cz2xnh;
	Sat, 12 Dec 2026 08:44:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797025468;
	cv=none; b=S90CnXaxF0MsfRsXQGeOvIbypQPv6KsRZKGJphTQtkPvvsnfTqDdmDwOhWw0hjYIYpuDT4Gry8ixxur0r6JxmDabLYLw+RQXC6Nf7ZzVrBgcdAar/LqtS02BMNAbnqZpP7KyOVvbIih3NX9a1Lxiax6mDmCEmDwYZcXXRz/rWEFFmeuI/o6dXfPbQ76f9rYOqF0NLDH4S4iEzxsck3+NnTzb5vI8iFlgB3YzKz2hWIzPD+Ek1HLmevT5B477gNfB/j49avha/GykI3JEUTPd263rhQpOq9A3LlA+dG4pd0C1lu2ARyQK1jd50JzBY13UMVUThFwbJLZ92n1LaPLr8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797025468; c=relaxed/relaxed;
	bh=XW0uDJaS+5bhBiVJ1Klk6I4KOTM3Tv45dlru862slto=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=R6EXqEHKyOhMZ5f8lk31SJIXsaJYv4qm39qbor1D4owEqZadipCRSopn+dmasBNWA8VrGigSAbiqh65EoKi/QdOizuel2/reEWTB/exBBpO4QGA3OnVOdL4BbCcor2wW88cdy3fZ5tFZbLBXcwnMNo8+H6xQBH+1epTNkEAuyDF7ppHptXITEqyXWqrHtF5JDcfclXuXDjF71wz/rSNx7x60MvBQJD8LPxSUVXcc6KohiQ71/uC2ZLxSmldHIbcVhmVgH953XJ6TxW2yShjfuRP0YmRmnxOAJZv9rTLk/pv/K3fF0se0h5IBXIxYyr9xiyR9Gq6AHszKvRoh6K+r0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=zJrq0lJj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=zJrq0lJj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com [IPv6:2607:f8b0:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmNQ3056gz2xmV
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 08:44:25 +1100 (AEDT)
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so575544b3a.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 13:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797025463; x=1797630263; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XW0uDJaS+5bhBiVJ1Klk6I4KOTM3Tv45dlru862slto=;
        b=zJrq0lJjtORrKPm8b3EHSBklB4iQKHby/vf4xmHn4WTSqobEVNAplo6LMKhjUXVgYL
         TnUmbkQFYKIxwb1LdDl2MYgGkXC/tk9yW0cUlF40gtTo/aNI5+8h8zqW23kxmEeMYpVb
         qev6zME0J57FSwXedG83bjnDAex+7fyQXkFQl1/1bU2f4+u4ON/F/irrk/oYvmzefXwA
         PbPH7WYOZbagMDvsoqXoU+96lcCTIhteDwXL08bXNsWZ3Ewcn/vEUKVwgxLo+HBZyp9E
         mJRad8Ten8223+zfCR2h0hNtfVljle26gwyN4X5MLklHeEPy3wxecsZiiUw3o/q4LpOe
         eynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025463; x=1797630263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XW0uDJaS+5bhBiVJ1Klk6I4KOTM3Tv45dlru862slto=;
        b=Xyt1cXa22E8CBjt+HlZIqjdneScaettM0CDm39BE/mKjPoeqs1KXGqQ+YFj2qwlz8w
         JMApvosE00hT4WudTMZi2x7Cc/CjE69XiOFa1bGxsAPIZr8egMBgrZNoZEVLHaHXredo
         U4CeZKvTjIuLihPHxauamr4DuJWY0p1LZbYsmeYbXceFxguZc7nKmLFRD6jEqbWobz0m
         zFBmAsqbuKV+8FojJl70byS2wy8nFSWFhi4YAw7kYPZeooSC37wfqhPDqdAoV4qz7Mwz
         tj+W0SRlI5Z/2L84qtoeztqbAusH8TT6EBh8KBDOKSt3XS6e00YIAQHza15MFlhbDfoA
         F5gQ==
X-Gm-Message-State: AB4q+uEMn8gGV+AwYrhNqUW22096ldfOZIUNgHtZjXt/dgpNt1p6Y4y5
	HN3XPe7yYBNuFYT5Wc/iekERzwPrs660IxYAy9BM05yYlBGM2QO4bN0tkXF668ajI0nujPZh47B
	/iFXhb2w=
X-Gm-Gg: AZFdTZfBZYftlhTzLj5yJwC7AhzhojLm8mMxUhMR+OgjNx/Wl7KYMAoqPUkqGP8dI/i
	2cUPs6ZqUWTqA/ZI41cFYn0OCs8juQN6EQ56GfYglZYbFxqwf50M5hKwRXyIOmAyYUB3K8jGynb
	V6XgHggpScJDUHqjoqRNbsIevQvyDHsIZFDa1Cfm42YBL61zf7DoKAOtLp2ghM6dn8/IvK3rDCM
	aVg6urXOwLLUeUcFko5/5ybKuBhm2GsR8ZdfvL7Zy6ySiEq1PHwq2wFzxR0tFr6DeKtaPyBJAtb
	3YwFpmEM9XKsC+Cq2dwzCvMnWAga8inNduTuhsE698sqF/dzM0I0c5EqTvBFysrnc9b6H3WqZjO
	juI2LdCz6x0oREPyr6wUiDs+L34UIK1uxqdnstwxj+ABcRD7iNLWmKsoqJ6mvNEa6Ao1lxxdvih
	VfLVQ/sj53ujS3Xcyjw2OkZlL+TAZNQVeGRJwgnAKcJzEl7eScwA+NYSPhhlsCg8m4w7MBkf14y
	opbiEzZAI0/RSgjlR9C1uD96k2fZB6XuEUze0r/b8VJDyK8rDDNSumS++oUWaWqyTk90lgTVAjG
	0tY3cdoBisCqKO1DBDnj4ybI/WCJH67jF68lDIw/geptoV2/oj5raNVgLRc=
X-Received: by 2002:a05:6a00:9509:b0:8e2:1c28:59c2 with SMTP id d2e1a72fcca58-8e983b4c19fmr14851b3a.30.1797025463365;
        Fri, 11 Dec 2026 13:44:23 -0800 (PST)
Received: from F7R9GP321C.hsia.nevaya ([50.175.87.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a233csm2542905b3a.13.2026.12.11.13.44.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 13:44:23 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>,
	Yan Song <yansong.ys@antgroup.com>
Subject: [PATCH] erofs: fall back to RWF_DONTCACHE for compressed O_DIRECT reads
Date: Fri, 11 Dec 2026 13:44:20 -0800
Message-ID: <20261211214420.61257-1-xiang.gao@docker.com>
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

Compressed EROFS files currently reject O_DIRECT which breaks some
AI inference applications. Allow applications that use O_DIRECT for
one-pass reads to read compressed files by falling back to
RWF_DONTCACHE.

This keeps our implementation much simple and lets newly cached folios
be dropped after use. One-pass buffered I/O can be more efficient than
native direct I/O when nearby reads reuse decompressed data. Native
direct I/O for compressed inodes can be evaluated later.

Keep O_DIRECT disabled for shared inodes.

Reported-by: Yan Song <yansong.ys@antgroup.com>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/data.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/fs/erofs/data.c b/fs/erofs/data.c
index 239eeba72004..5b78a97b8670 100644
--- a/fs/erofs/data.c
+++ b/fs/erofs/data.c
@@ -436,6 +436,12 @@ static sector_t erofs_bmap(struct address_space *mapping, sector_t block)
 	return iomap_bmap(mapping, block, erofs_iomap_next);
 }
 
+static int erofs_file_open(struct inode *inode, struct file *file)
+{
+	file->f_mode |= FMODE_CAN_ODIRECT;
+	return 0;
+}
+
 static ssize_t erofs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct inode *inode = file_inode(iocb->ki_filp);
@@ -447,13 +453,18 @@ static ssize_t erofs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (IS_ENABLED(CONFIG_FS_DAX) && IS_DAX(inode))
 		return dax_iomap_rw(iocb, to, erofs_iomap_next);
 
-	if ((iocb->ki_flags & IOCB_DIRECT) && inode->i_sb->s_bdev) {
-		struct erofs_iomap_iter_ctx iter_ctx = {
-			.realinode = inode,
-		};
-
-		return iomap_dio_rw(iocb, to, erofs_iomap_next,
-				    NULL, 0, &iter_ctx, 0);
+	if (iocb->ki_flags & IOCB_DIRECT) {
+		if (erofs_inode_is_data_compressed(EROFS_I(inode)->datalayout)) {
+			iocb->ki_flags &= ~IOCB_DIRECT;
+			iocb->ki_flags |= IOCB_DONTCACHE;
+		} else if (inode->i_sb->s_bdev) {
+			struct erofs_iomap_iter_ctx iter_ctx = {
+				.realinode = inode,
+			};
+
+			return iomap_dio_rw(iocb, to, erofs_iomap_next,
+					    NULL, 0, &iter_ctx, 0);
+		}
 	}
 	return filemap_read(iocb, to, 0);
 }
@@ -462,7 +473,6 @@ const struct address_space_operations erofs_aops = {
 	.read_folio = erofs_read_folio,
 	.readahead = erofs_readahead,
 	.bmap = erofs_bmap,
-	.direct_IO = noop_direct_IO,
 	.release_folio = iomap_release_folio,
 	.invalidate_folio = iomap_invalidate_folio,
 };
@@ -524,6 +534,7 @@ loff_t erofs_file_llseek(struct file *file, loff_t offset, int whence)
 }
 
 const struct file_operations erofs_file_fops = {
+	.open		= erofs_file_open,
 	.llseek		= erofs_file_llseek,
 	.read_iter	= erofs_file_read_iter,
 	.unlocked_ioctl = erofs_ioctl,
-- 
2.54.0 (Apple Git-157)


