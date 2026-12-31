Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95942606A31F
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 08:36:11 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0Kz93zTQz30V2;
	Thu, 31 Dec 2026 19:36:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.87
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798706165;
	cv=none; b=ISm5jVPKWnvRYHP4ZF3oT5T6vmR4CPXptACY3jdCuoGmJkM18f5wXbl8F0wvkYOzcgVSwu9qNlBzI3SZdxoaUmt6anGCc+1Z5MSV9N1P2/aVykGWp40XYNdrbugyPzyBHmYC7WlKskHfHKjZ0VZKfuvZQcpw4Jx36vl4stS1Dh0NzyIgimQVykxqZCo5pV5+PG+gmJ0jB+pZWMMVuNEbZ3lSPoJvJioODNwz+FSeECO26vwQ/xohe+JUIs57Ahc349+FKVpcJlqaLw8x4yX2rsukJJuimUsLy8Y/2OGtMOYKXl4VZmoGYi0efE9d2Ihfmn1oEamKty6aHrqtq91fGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798706165; c=relaxed/relaxed;
	bh=ubUtfyhk2SSVU2C+NYt2zz/I8qlhV5e1ll2NuaTHu9Y=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=i5fV9xIhL4TaVZTYBWo8fLu1WZk/sBZAa+JeAsR3Fng1zLTBqxsg67mdQn2QXeH4WQ+heloW0qj+/gnJKbq2CHXai4/I2r/HvxL1pSFTkfT7KXaw0vL6l7KwsTpYaKB3ZphAEhbToV4rHTUC0C+JuJQ0T7fuKqu6QzRmuKkDLAB6/ewfb/xq9s38D1mrqfnAlPJO/1QqhgLi+57mk2x0ifzC8tWe7JS6QIGWmGMYfQ1HcY94NQIyKnSGm3/QGChXrxxu9tt1YnRiBnC5e3wJO/wfxxEwmjJ7q40ch8mODtkV4UGgHyVABXCc68SprvuNo2Io1vnsRNl1DegI5reHkw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.87; helo=out28-87.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.87; helo=out28-87.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-87.mail.aliyun.com (out28-87.mail.aliyun.com [115.124.28.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Kz82QhBz2yRc
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 19:36:03 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06894166|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0731938-0.000466109-0.92634;FP=14654834502697223410|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kaHPrP4_1798706153;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kaHPrP4_1798706153 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 16:35:54 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Mikhail Malyshev <mike.malyshev@gmail.com>
Subject: [PATCH 4/4] erofs-utils: lib: use positional reads for diskbuf fallback
Date: Thu, 31 Dec 2026 16:35:43 +0800
Message-ID: <20261231083543.28948-5-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261231083543.28948-1-hudson@cyzhu.com>
References: <20261231083543.28948-1-hudson@cyzhu.com>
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

Compression workers can read the same diskbuf handle while the
writer copies an incompressible file.  On synchronous Windows
handles even an offset-based ReadFile updates the file pointer.
A seek followed by sequential reads can therefore copy data from
another file.

On native Windows, track the read position for each flat diskbuf
copy, including the inline tail.  Chunked files bypass this path,
so read each diskbuf chunk at its known offset.

On Windows 11 with NTFS, unpatched experimental miscopied files
from the TAR in issue #65 in 2/5 default and 3/8 eight-worker runs.
With this series, all 87 files matched by SHA-256 on every run,
including tests with inline data and 4 KiB chunks.

Fixes: f9ceb52fa646 ("erofs-utils: add native Windows support")
Reported-by: Mikhail Malyshev <mike.malyshev@gmail.com>
Link: https://github.com/erofs/erofs-utils/issues/65
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/blobchunk.c |  7 ++++++-
 lib/inode.c     | 24 ++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index b91c599..90eb4f8 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -553,7 +553,12 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 		}
 
 		len = min_t(u64, inode->i_size - pos, chunksize);
-		ret = erofs_io_read(&vf, chunkdata, len);
+#if defined(_WIN32) && !defined(__CYGWIN__)
+		if (inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF)
+			ret = erofs_io_pread(&vf, chunkdata, len, startoff + pos);
+		else
+#endif
+			ret = erofs_io_read(&vf, chunkdata, len);
 		if (ret < 0)
 			goto err;
 		if (ret != len) {
diff --git a/lib/inode.c b/lib/inode.c
index 2e4db90..bf088de 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -703,6 +703,24 @@ static int erofs_write_unencoded_data(struct erofs_inode *inode,
 	return 0;
 }
 
+#if defined(_WIN32) && !defined(__CYGWIN__)
+/* A positional read on a synchronous Windows handle moves its file pointer. */
+static ssize_t erofs_diskbuf_read(struct erofs_vfile *vf, void *buf, size_t len)
+{
+	struct erofs_vfile src = { .fd = vf->fd };
+	ssize_t ret;
+
+	ret = erofs_io_pread(&src, buf, len, vf->offset);
+	if (ret > 0)
+		vf->offset += ret;
+	return ret;
+}
+
+static struct erofs_vfops erofs_diskbuf_read_ops = {
+	.read = erofs_diskbuf_read,
+};
+#endif
+
 static int erofs_write_unencoded_file(const struct erofs_importer *im,
 				      struct erofs_inode *inode, int fd, u64 fpos)
 {
@@ -726,6 +744,12 @@ static int erofs_write_unencoded_file(const struct erofs_importer *im,
 		return erofs_write_unencoded_data(inode, &vf, fpos, true, device_id);
 	}
 
+#if defined(_WIN32) && !defined(__CYGWIN__)
+	if (inode->datasource == EROFS_INODE_DATA_SOURCE_DISKBUF) {
+		vf.ops = &erofs_diskbuf_read_ops;
+		vf.offset = fpos;
+	}
+#endif
 	inode->datalayout = EROFS_INODE_FLAT_INLINE;
 	/* fallback to all data uncompressed */
 	return erofs_write_unencoded_data(inode, &vf, fpos,

