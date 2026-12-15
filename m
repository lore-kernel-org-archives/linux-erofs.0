Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D9B606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 15 Dec 2026 02:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lBylO39G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpLqZ2gJvz30MY;
	Tue, 15 Dec 2026 13:39:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797302394;
	cv=none; b=JUi8nmr/4Ska1FH78n/tMUWIvLbDCNFk8KlVWhedFsimWYkPoxinZtyT2AMPcPU59fk/bkjAD/rUrFW1SJ/W/OZ9KakGsetYOJNWyuE8ak2eYqToLYpNJ5b5EsEtrmzbnBuQAJoeqmC6IISlm1/pNWSHOi5J5Jv/BPxjXoEnlWhOyOLCUys2JjbEdWJ2XBrhTnHgaugCA5UNrpZS6qGimHYYqc3lTmT5qUP/qznEcZuvaZ+lHx92lpjf64i/JG2p5Y7LyKSSmX4/e16Deg+LTfRWJA8kMRi0okj2+rFjj0LW2QkFAzaxWvE0cFlTypoYCZB62AU3IuIqqFd8EQmv0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797302394; c=relaxed/relaxed;
	bh=1UFLxsheo0App38uKxE+FGFiEJHbsQa04vsJm4YpWMI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Jds62TOvnbzTdAs+QJTTfLeA3DrWslSoKi4Ar3nlDekcREgf5uvkFkBZ42sgH1feNRrWUyrXwGtdCna5I0WqiQm6E4kxiQtuq07XdNRfTIo/Jddh6p5SccZp6h+FdanrX/pvmU8W5sPcDDMX2mQl2c5zFqrSfcK2YrhyX+jqYt4fdjI/y7e6F9T/Dpa6enAyysCvB/MzQjxpGXUVwBDJS0e+hEV5i7OzVIf39wD9fUVD+UrTKYVpA2Y5IBi4rJAyITvKOLC4cTKZhUG7j4EXdXLaWGCnIZWN6+55QO7bnRJpYj3AtFpWyLJ5w59CDgTfTgCQlHfPiQjjqRhOloMcFA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lBylO39G; dkim-atps=neutral; spf=pass (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=lanbingying.lby@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lBylO39G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=lanbingying.lby@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpLqW5K5Lz30DY
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 13:39:49 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797302381; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1UFLxsheo0App38uKxE+FGFiEJHbsQa04vsJm4YpWMI=;
	b=lBylO39GW90l6XRYcDvCiwd1H9dokvRtDxKbFMWATYSfKbPioLwUT9ecWjzgB9h1+JfudeJaB5UPy3HRozBKWXLH/q3syVQyx8S+x8cJgkTh9a4+MsHLalKEUiC/yb5zHDtDB/FDBnfHuj2dSQGo6lspWcX+ROlh2wFyIerr+QI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R811e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=lanbingying.lby@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XHMVRKk_1797302363;
Received: from x31i01179.sqa.na131.tbsite.net(mailfrom:lanbingying.lby@linux.alibaba.com fp:SMTPD_---0XHMVRKk_1797302363 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:39:38 +0800
From: bingying lan <lanbingying.lby@linux.alibaba.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH v2] erofs-utils: mkfs: support --no-discard
Date: Tue, 15 Dec 2026 10:39:20 +0800
Message-ID: <20261215023920.3520345-1-lanbingying.lby@linux.alibaba.com>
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

Add --no-discard to skip the initial discard.  Keep the default
behavior unchanged.  Regular files and incremental builds are
unaffected.

Signed-off-by: bingying lan <lanbingying.lby@linux.alibaba.com>
---
Changes since v1:
- Replace -E nodiscard with --no-discard because discard is a block
  device operation.

 include/erofs/config.h | 1 +
 lib/io.c               | 2 ++
 man/mkfs.erofs.1       | 6 ++++++
 mkfs/main.c            | 5 +++++
 4 files changed, 14 insertions(+)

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
index a66025c..96d9e65 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -349,6 +349,12 @@ time.
 .BI "\-\-mount-point=" path
 Specify the prefix of target filesystem path (default: /).
 .TP
+.B \-\-no-discard
+Skip the initial discard of the target block device.  By default,
+.B mkfs.erofs
+attempts to discard the entire device before building a new filesystem.
+This option has no effect on regular files or incremental builds.
+.TP
 .B \-\-omit-fsmeta
 Omit source fsmeta devices, e.g. for TarFS fsmerge with only tar blobs.
 Fail if data refers to an omitted device.
diff --git a/mkfs/main.c b/mkfs/main.c
index df696ec..2bfc3a2 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -109,6 +109,7 @@ static struct option long_options[] = {
 	{"xattr-inode-digest", optional_argument, NULL, 539},
 	{"manifest", required_argument, NULL, 540},
 	{"omit-fsmeta", no_argument, NULL, 541},
+	{"no-discard", no_argument, NULL, 542},
 	{0, 0, 0, 0},
 };
 
@@ -218,6 +219,7 @@ static void usage(int argc, char **argv)
 		" --max-extent-bytes=#   set maximum decompressed extent size # in bytes\n"
 		" --manifest=X           build from manifest X and DATADIR, optionally with base images\n"
 		" --mount-point=X        X=prefix of target fs path (default: /)\n"
+		" --no-discard           skip the initial discard of the target block device\n"
 		" --omit-fsmeta          omit source fsmeta devices in blob-index rebuilds\n"
 		" --preserve-mtime       keep per-file modification time strictly\n"
 		" --offset=#             skip # bytes at the beginning of IMAGE.\n"
@@ -1534,6 +1536,9 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 		case 541:
 			mkfscfg.omit_fsmeta = true;
 			break;
+		case 542:
+			cfg.c_nodiscard = true;
+			break;
 		case 'V':
 			version();
 			exit(0);

base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
-- 
2.53.0.apsara


