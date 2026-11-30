Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AC5606A31C
	for <linux-erofs@archiver.kernel.org>; Mon, 30 Nov 2026 02:22:01 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd77r0LWjz2y1Y;
	Mon, 30 Nov 2026 13:22:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.147.23.51
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796005319;
	cv=none; b=jJH6a46Ttaj0CmHJ4ox1iZajgCrVhMADqfV19rIEoVkYgiiW+l0UPrW56ZTErWbyllzatiwyBoi3BEDDCrd7ApZ0pEA+ygqFA9cVkNz/WGzvQynIh7k2btYLjbGtNWjjitUPHQZM3eOrdDVumiWDIMjOGYVpChGopW98mr368xbKjYuJufLor5xhj70M9w+6K2yqijuwNDm5/IyfgC5+EPeJ5DXAJcJwi3H3eK7Yr2EhhHNnIowt7y2iphUglV2sckgQBETEt2M5VimNwx+XTLJ5oAeUVLIs1nTv0msD8eevyM6AuMMOAHZb+ytJuVLCasBSk6clKptL8VdnXKyhJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796005319; c=relaxed/relaxed;
	bh=pwyN2kFQSmMeKmw3yhSOogjdCnhW2ypMoGGdCKyIwsU=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=LpcWeygNbCOGO0Y1EDKz5qc+EwTDP6dk1JlfdrhxYADOyuNtjpQ8tfsiTloqtI4d5/S5NYGT1hsnQeUmLsVKjnhFWeVWPwc4wibXHPOwF0Q/imswd6piWT3tnbFY1thSQa/5A3ojawfk3cvdpheFzkmPvKzpTx6wuPupbrQfSUJUSKWakZ+Cdyh0AgJ/OIz0gaOSTltLQ0ASHIl0WUnS1iHZIIm1FDcpG0Jktw2xWpqrHHLSO6n5OceQaoctcC0IJkRycVVeTtpYTB2b/vidoKX8kT9dVrHcpMbbmp0PYrHUvDH9ePPrlzHJ7GPa2+YPLzZPxOEqRdE0KVPGz+7dyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lge.com; spf=pass (client-ip=156.147.23.51; helo=lgeamrelo11.lge.com; envelope-from=seula2.lee@lge.com; receiver=lists.ozlabs.org) smtp.mailfrom=lge.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lge.com (client-ip=156.147.23.51; helo=lgeamrelo11.lge.com; envelope-from=seula2.lee@lge.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 1797 seconds by postgrey-1.37 at boromir; Mon, 30 Nov 2026 13:21:58 AEDT
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd77p3mcvz2xRv
	for <linux-erofs@lists.ozlabs.org>; Mon, 30 Nov 2026 13:21:58 +1100 (AEDT)
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.51 with ESMTP; 30 Nov 2026 10:51:56 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: seula2.lee@lge.com
Received: from unknown (HELO aotp..) (10.157.70.65)
	by 156.147.1.127 with ESMTP; 30 Nov 2026 10:51:56 +0900
X-Original-SENDERIP: 10.157.70.65
X-Original-MAILFROM: seula2.lee@lge.com
From: Seula Lee <seula2.lee@lge.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <hsiangkao@linux.alibaba.com>,
	seula2.lee@lge.com
Subject: [PATCH] erofs-utils: lib: keep existing packed data on incremental builds
Date: Mon, 30 Nov 2026 10:51:53 +0900
Message-Id: <20261130015153.1063115-1-seula2.lee@lge.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On incremental builds, erofs_packedfile_init() reserves the range of
the old packed inode in the temporary packed file, but only blocks
read back for fragment deduplication are written to it, and the rest
is left as a hole.  erofs_flush_packed_inode() then builds the new
packed inode from the whole file, so existing fragments become zeroes:

$ mkfs.erofs -zlz4 -Efragments img.erofs dir1
$ mkfs.erofs -zlz4 -Efragments --incremental=data img.erofs dir2
$ fsck.erofs --extract=out img.erofs && cmp dir1/a1 out/a1
dir1/a1 out/a1 differ: byte 1, line 1

Using `--xattr-prefix` or `--zD` without `-Efragments` also triggers
the issue.

Write the whole old packed inode to the temporary file first.

Fixes: f511cfbbc0da ("erofs-utils: introduce fragment cache")
Signed-off-by: Seula Lee <seula2.lee@lge.com>
---
 lib/fragments.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/lib/fragments.c b/lib/fragments.c
index 9f83afe..69a57c7 100644
--- a/lib/fragments.c
+++ b/lib/fragments.c
@@ -382,11 +382,56 @@ int erofs_fragment_commit(struct erofs_inode *inode, u32 tofh)
 	return 0;
 }
 
+static int erofs_packedfile_preload_all(struct erofs_sb_info *sbi)
+{
+	struct erofs_packed_inode *epi = sbi->packedinode;
+	struct erofs_inode pi = {
+		.sbi = sbi,
+		.nid = sbi->packed_nid,
+	};
+	unsigned int bsz = erofs_blksiz(sbi);
+	struct erofs_vfile vf;
+	erofs_off_t pos, len;
+	char *buf;
+	ssize_t ret;
+
+	ret = erofs_read_inode_from_disk(&pi);
+	if (ret)
+		return ret;
+	ret = erofs_iopen(&vf, &pi);
+	if (ret)
+		return ret;
+
+	buf = malloc(EROFS_FRAGMENT_INMEM_SZ_MAX);
+	if (!buf)
+		return -ENOMEM;
+	for (pos = 0; pos < pi.i_size; pos += len) {
+		len = min_t(erofs_off_t, pi.i_size - pos,
+			    EROFS_FRAGMENT_INMEM_SZ_MAX);
+		ret = erofs_pread(&vf, buf, len, pos);
+		if (ret)
+			break;
+		ret = __erofs_io_pwrite(epi->fd, buf, len, pos);
+		if (ret != len) {
+			ret = ret < 0 ? ret : -EIO;
+			break;
+		}
+		ret = 0;
+	}
+	free(buf);
+	if (ret)
+		return ret;
+	for (pos = 0; pos < pi.i_size; pos += bsz)
+		__erofs_set_bit(erofs_blknr(sbi, pos), epi->uptodate);
+	return 0;
+}
+
 int erofs_flush_packed_inode(struct erofs_importer *im)
 {
 	struct erofs_sb_info *sbi = im->sbi;
 	struct erofs_packed_inode *epi = sbi->packedinode;
 	struct erofs_inode *inode;
+	int err;
 
 	if (!epi || !erofs_sb_has_fragments(sbi))
 		return 0;
@@ -394,6 +439,13 @@ int erofs_flush_packed_inode(struct erofs_importer *im)
 	if (!epi->pos)
 		return 0;
 
+	/* the base image has a packed inode: keep its data in the new one */
+	if (epi->uptodate) {
+		err = erofs_packedfile_preload_all(sbi);
+		if (err)
+			return err;
+	}
+
 	erofs_update_progressinfo("Processing packed data ...");
 	inode = erofs_mkfs_build_special_from_fd(im, epi->fd,
 						 EROFS_PACKED_INODE);

base-commit: 7e52cbffa83fbe9eb10bbf110cb12d503a048081
-- 
2.53.0


