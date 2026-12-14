Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63FD606A31D
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 09:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vrPXEWEm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnwXC2z1Pz2xnQ;
	Mon, 14 Dec 2026 20:55:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797242107;
	cv=none; b=WYLzGMyRtF+z+y28J5wQNsA1ZVmlNIwoXi9UV47ZFhXaPrFRsCKbSzHF3ScAjYFZM1JgMnNMdUG1pAHujzzHsmW/QyLdAWinzsvcZDbsfmf5YPBsKfUeu0ShAwtEnxuH7VtNsxsNLm/B8PTy2bqj10+k8HvMpaNSMG0NoiJ5g+3WfnYa9YByxjQh3G1MSkwziKpWpUuQB6v5NSNckbiSUCqSqyTfTOQ86lh83EF/V7wyNOdqyCLSTuX9d6QeMv4N8HeHph+OsySC7ezDbW5WP8zY+n1SZrR44kBvaIBAXGGIxDsu+7Ye32LP0ga8UgW4oOQ8Fkla5uZRi57rX7e+zw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797242107; c=relaxed/relaxed;
	bh=D0O20dvwhO/XfTwcU7kwlj+UVTmxGY0snGpu3HoUPAs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=mZwJWsWrTWQLVh3YlQQ59gV8+CiB7FHdgud1MgXbdTIicRPwEY/KEfAjwP/QHayvdAbKloe7AXRoqlf5sJfgn2ehoxG+Y3Gw2gdwVwGFEOVuH/ZjLhiR3PpTVY09RRmXv7nPF5KUmIkxh3XQG5Dr4Oz2iCB+teZZnjHLwTI63byADZPLE2h/mN8khXISll2M7r6Y7e7gsABrFRESiC65LlwsmBcFWYavVHvaD7FjCVyL54s930USCoDw+souiiViFJVbl2LnvCFP1yYQX0n+cvFZxs4OFJoc0FQ8oPYiom/69u2s2ERfIjKj7sTFe8FoOEHNvL7FP53it7R8qJpx4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vrPXEWEm; dkim-atps=neutral; spf=pass (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=lanbingying.lby@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vrPXEWEm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=lanbingying.lby@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnwX86vhwz2xmk
	for <linux-erofs@lists.ozlabs.org>; Mon, 14 Dec 2026 20:55:03 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797242098; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=D0O20dvwhO/XfTwcU7kwlj+UVTmxGY0snGpu3HoUPAs=;
	b=vrPXEWEmJfjetJ8UeYnZY6ur52uYdKrlPDVuG560+hoG6gWrHU2wrwt+zDm/g+X8xGQwl0y8hrN64+yZHz7HMeyFcE0bx2j+03YgFLM+IkKxrb2YGJOkXBMnIV1rY5uHk0RxHw867++b1cYoEY0tVnNUIqFW5PHvBIvEbocQVds=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R961e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=lanbingying.lby@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XHA6yNm_1797242080;
Received: from x31i01179.sqa.na131.tbsite.net(mailfrom:lanbingying.lby@linux.alibaba.com fp:SMTPD_---0XHA6yNm_1797242080 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 17:54:56 +0800
From: bingying lan <lanbingying.lby@linux.alibaba.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH] erofs-utils: mkfs: support -E nodiscard
Date: Mon, 14 Dec 2026 17:54:37 +0800
Message-ID: <20261214095437.1478642-1-lanbingying.lby@linux.alibaba.com>
X-Mailer: git-send-email 2.53.0.apsara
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When creating a filesystem on a block device, mkfs.erofs first issues
BLKDISCARD for the entire device.  Some thin-provisioned storage
backends translate discard into a zero-range operation that allocates
space for holes.  This can exhaust the backing store even when the
EROFS image is small.

Add -E nodiscard to skip the initial discard.  Keep the default
behavior unchanged.  Regular files and incremental builds are
unaffected.

Signed-off-by: bingying lan <lanbingying.lby@linux.alibaba.com>
---
 include/erofs/config.h | 1 +
 lib/io.c               | 2 ++
 man/mkfs.erofs.1       | 6 ++++++
 mkfs/main.c            | 4 ++++
 4 files changed, 13 insertions(+)

diff --git a/include/erofs/config.h b/include/erofs/config.h
index c796c95..03e75eb 100644
--- a/include/erofs/config.h
+++ b/include/erofs/config.h
@@ -48,6 +48,7 @@ struct erofs_configure {
 	char *c_compress_hints_file;
 	char c_force_chunkformat;
 	u8 c_mkfs_metabox_algid;
+	bool c_nodiscard;
 	const char *mount_point;
 	u32 c_root_xattr_isize;
 #ifdef EROFS_MT_ENABLED
diff --git a/lib/io.c b/lib/io.c
index 53a452c..bfa1760 100644
--- a/lib/io.c
+++ b/lib/io.c
@@ -327,6 +327,8 @@ repeat:
 			return ret;
 		}
 		sbi->devsz = round_down(sbi->devsz, erofs_blksiz(sbi));
+		if (cfg.c_nodiscard)
+			break;
 		ret = erofs_bdev_discard(fd, 0, sbi->devsz);
 		if (ret)
 			erofs_err("failed to erase block device(%s): %s",
diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index a66025c..de86991 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -135,6 +135,12 @@ for those images, however, there could be other use cases too.
 .B legacy-compress " (obsolete; should not be used in daily use)"
 Disable "compacted indexes" on-disk layout.
 .TP
+.BI nodiscard
+Skip the initial discard of the target block device.  By default,
+.B mkfs.erofs
+attempts to discard the entire device before building a new filesystem.
+This option has no effect on regular files or incremental builds.
+.TP
 .BI nosbcrc
 Disable filesystem superblock checksum explicitly.
 .TP
diff --git a/mkfs/main.c b/mkfs/main.c
index df696ec..f3205c4 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -554,6 +554,10 @@ static int parse_extended_opts(struct erofs_importer_params *params,
 			if (vallen)
 				return -EINVAL;
 			erofs_sb_clear_sb_chksum(&g_sbi);
+		} else if (MATCH_EXTENTED_OPT("nodiscard", token, keylen)) {
+			if (vallen)
+				return -EINVAL;
+			cfg.c_nodiscard = !clear;
 		} else if (MATCH_EXTENTED_OPT("noinline_data", token, keylen)) {
 			if (vallen)
 				return -EINVAL;

base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
-- 
2.53.0.apsara


