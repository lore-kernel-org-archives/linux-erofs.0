Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF087606A32C
	for <linux-erofs@archiver.kernel.org>; Sun, 13 Dec 2026 13:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YhXscqAE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnPrN3TFLz30Vn;
	Mon, 14 Dec 2026 00:52:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797169940;
	cv=none; b=Bwa/yQa2pTBYf59SLXJ4ohdfhUOQqjPRdkRdlScNV6BM42cEW2hg65JrINQIz9H+BI6C2P2aHX7VXAatWAxSPePyjGdU22hs7LwzUxNSipRn4Uj0BTMMuJCLk2RbXXeS4Am8SQwNIJbBXqqauYE+wXY2B8zuQDVaLT7CL8qWXzxFqS96MYICF+Md5Ng3d6U2tC+lQPdTZBlFPSUHuuGvp5S7b4PHEWdjl0tqouvMI82KZKA2m1u5gXrNJ56PSdLNGSwREpMAKCwHkD4FTbg222XjA7x93qvNwbahxBnwYpDEni1Qksenj7Tywb+Z8wqKw0TW9/ChY+SZ/Jutl+KuCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797169940; c=relaxed/relaxed;
	bh=b72w1TornPYwTJBW9gLiZY2pkVDUkqBCpuCB2aziWko=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=n+kSXI1PPeEG+FpcmhoZdBvfFA2Exsy7L2rf+xBt9/3sM1oP46+5l8BsRk90xkb6o5Jms1tqIf3QMF9gd8hgTn41GSstyL7NK5JSZNYxu8IBoYn7KimDroQrwErf5ZeSNlJm+slN8elmKwBqph6wYVRLvlJvqL4GFvJzqCO+8d1xQF1kZyihBRCrhOLixPuMLe01vFk6cMqrcBLFbwJcT0JtwsSQRkM1sa5vC2eOD/YWX3TWPFjByofYs51Yz87Ej9K16YPUBLk8j7rukhrksH5E3hPTRsfSVfZ6t8eKdYa3VRkO01JzEng6OMBv9qWtBI1bnuQ1xxhEW9KM1cVZ7w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YhXscqAE; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YhXscqAE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com [IPv6:2a00:1450:4864:20::52d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnPrK5WDDz30Qv
	for <linux-erofs@lists.ozlabs.org>; Mon, 14 Dec 2026 00:52:16 +1100 (AEDT)
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3885754a12.0
        for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 05:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797169933; x=1797774733; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b72w1TornPYwTJBW9gLiZY2pkVDUkqBCpuCB2aziWko=;
        b=YhXscqAEmssCKKSufRRbTmyzEIujPQoiFfPMMYM0vF2/Kw1zCIiRQEF73q1K6Y0eFL
         HUcx2T+IdlFvxO1WI3WUClpeAQUoxCnQn3Nb1VI8J3do1LY1rZHNUHyPML9vz5SzsAhB
         /sG06KRuV0yYVuKsZjk1ylTvMc0d8rSF+nTrgkc7Geyy7Gr7UcztyfIc5fG71s5Vt4Im
         U8Ns+KFZ475sGdI+y3MNS24nyIQu1LFKInAGCzn65kyMuD02AOa0rPs+dWogtD4/44mU
         C+K7YAKKDBjpMCr6/vQXdzE9sirYbHk3NgMN6y2qJsESQ+gAi8v70jBHDGLsoexqQ+Ez
         1Ogw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169933; x=1797774733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b72w1TornPYwTJBW9gLiZY2pkVDUkqBCpuCB2aziWko=;
        b=rlAV/1fB+0rImgT2qfEPYNj6fWF3VyaX/TB7LemONQDmKlShqWDs5FXV3gjl2sc3PE
         M9LQbTjUBkWOvJhswXAJM+73ryUV+5Xud2tO3+jhlL3iyndXxamnZ4kS9fWb00h+73h5
         Ts7QFAMC+Ds0TrP1M/qEwuAfJY9e2Y/dHMz+H3xpjx9lRl5ocr4pUSLlZdu1C0nYMMCU
         N4HkLeGWFLDOLE3xABXurE3aJuw7bDGvsfzrLNG5nY5KVLvKhNUDiH3wD3p0Sx5VcyDF
         /5Z2fKAk55HeLH9DEucc0qCxQ/QNdBDr4n4LbmRINcXBEnjxiZTw68BeJR2Cn3JX9TYk
         poyA==
X-Gm-Message-State: AB4q+uHUvEPfhMYmjpKUw2MIZ0hs8j8/nND3UqdVmKk+Iqhdr8Z2PU24
	+Z4Nep4JzhpZthubomh1OgdRA1OrwGThuDSnEyf7omEEGTzBfXBAaj3N6IIq0ZW9VbJt/LywH/5
	aaPumJPI+nw==
X-Gm-Gg: AZFdTZcb9KsnkBvb/hH9ruDFudyY21XOktMs03YQwksb0Qi+SJA8AqrHa+7Y1yxZO6U
	vJZQcFoP+Iowf302NKKE8N3L/njSe2b9TQA/5F9+8kJTsPZywjh4CnEeqOxJqGx06+r166mykY0
	oD5iViRPlJ3IufpmVrs5waY5RMTVSvygFeQo8HXBYux4kBOXuVtkgkQGmg9VEopt8iqB/X6FYs5
	JE0I24k29msvezEOXWgPzS5ok+zI8M+QWf3zXxq3pcTFCiKv7VYR4yYJ0B0OgnuU2c1ZZbtQzY3
	18vatNtfN/VZ6QXjcsO8I805BcFhi2boZPcadceld+3snqoO+YZc+Z+uP2FXC0l8ofUXPwjUtXH
	qm7I3UVAD22nPJOE8SH2EBPgBwS2d4TDRjFbQcRGJQLZyZ5rgqNrLszcLNrpuazCvgHV3PsecIC
	6BQDhry/cfC70q6ZNyzk94bHR8atB14Fgj6LKEkLQWgGGSp6RKlX31nn7GLOi5YJfgF4/3Wp/+H
	MEvMzfhetWrsS6gnfei6+1N3kNhCFS9kzfshIiH1EwHYkaGBUglffbgQ0A1GssoqAYFuYO1Whka
	CXiM6H4I0FMhBPEYB04SgFdkHPtJ/r6HY0tyBMv1
X-Received: by 2002:a05:6402:2355:b0:6c5:51e7:cdc9 with SMTP id 4fb4d7f45d1cf-6c551e7e053mr516832a12.25.1797169932726;
        Sun, 13 Dec 2026 05:52:12 -0800 (PST)
Received: from F7R9GP321C ([77.241.232.2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c407a2dbf0sm1105442a12.0.2026.12.13.05.52.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 05:52:11 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs-utils: lib: add qcow2 file-delta support
Date: Sun, 13 Dec 2026 14:52:08 +0100
Message-ID: <20261213135208.9281-1-xiang.gao@docker.com>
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

Support DIFF[QCOW2] manifest records with backing chains, raw
backing files, zero clusters, and deflate/Zstandard compression.

Unallocated ranges inherit the existing file contents.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/Makefile.am           |   2 +-
 lib/deltas/qcow2.c        | 479 ++++++++++++++++++++++++++++++++++++++
 lib/liberofs_file_delta.h |   6 +-
 lib/manifest.c            |  43 +++-
 4 files changed, 519 insertions(+), 11 deletions(-)
 create mode 100644 lib/deltas/qcow2.c

diff --git a/lib/Makefile.am b/lib/Makefile.am
index e84030d..1685e3a 100644
--- a/lib/Makefile.am
+++ b/lib/Makefile.am
@@ -50,7 +50,7 @@ liberofs_la_SOURCES = config.c io.c cache.c super.c inode.c xattr.c exclude.c \
 		      fragments.c dedupe.c uuid_unparse.c uuid.c tar.c \
 		      block_list.c rebuild.c diskbuf.c bitops.c dedupe_ext.c \
 		      vmdk.c metabox.c global.c importer.c base64.c manifest.c \
-		      deltas/dm_persistent.c
+		      deltas/dm_persistent.c deltas/qcow2.c
 
 liberofs_la_CFLAGS = -Wall ${libuuid_CFLAGS} -I$(top_srcdir)/include
 liberofs_la_LIBADD = $(LIBEROFS_LIBS)
diff --git a/lib/deltas/qcow2.c b/lib/deltas/qcow2.c
new file mode 100644
index 0000000..d048291
--- /dev/null
+++ b/lib/deltas/qcow2.c
@@ -0,0 +1,479 @@
+// SPDX-License-Identifier: GPL-2.0+ OR MIT
+#define _GNU_SOURCE
+#include <config.h>
+#include "liberofs_file_delta.h"
+#ifdef HAVE_ZLIB
+#include <zlib.h>
+#endif
+
+#ifdef HAVE_LIBZSTD
+#include <zstd.h>
+#endif
+
+#define QCOW2_MAGIC_STRING "QFI\xfb"
+#define QCOW2_EXT_MAGIC_BACKING_FORMAT 0xe2792aca
+#define QCOW2_INCOMPAT_COMPRESSION BIT_ULL(3)
+#define QCOW2_COMPRESSION_TYPE_ZLIB 0
+#define QCOW2_COMPRESSION_TYPE_ZSTD 1
+#define QCOW_OFFSET 0x00fffffffffffe00ULL
+/* indicate that the refcount of the referenced cluster is exactly one. */
+#define QCOW_OFLAG_COPIED     BIT_ULL(63)
+/* indicate that the cluster is compressed (they never have the copied flag) */
+#define QCOW_OFLAG_COMPRESSED BIT_ULL(62)
+
+struct QCowHeader {
+	__be32 magic;
+	__be32 version;
+	__be64 backing_file_offset;
+	__be32 backing_file_size;
+	__be32 cluster_bits;
+	__be64 size;
+	__be32 crypt_method;
+	__be32 l1_size;
+	__be64 l1_table_offset;
+	__be64 refcount_table_offset;
+	__be32 refcount_table_clusters;
+	__be32 nb_snapshots;
+	__be64 snapshots_offset;
+
+	/* Version 3 and later. */
+	__be64 incompatible_features;
+	__be64 compatible_features;
+	__be64 autoclear_features;
+	__be32 refcount_order;
+	__be32 header_length;
+
+	/* Additional fields. */
+	u8 compression_type;
+	u8 padding[7];
+} __packed;
+
+struct erofs_qcow2 {
+	struct erofs_file_delta fdl;
+	struct erofs_vfile *vf;
+	struct erofs_vfile backing_vf, decoded;
+	struct erofs_qcow2 *backing;
+	dev_t dev;
+	u64 ino;
+	u64 size, file_size, l1_offset;
+	u32 cluster_bits, version;
+	u8 compression_type;
+	bool raw;
+};
+
+static const struct erofs_file_delta_ops qcow2_ops;
+
+static int qcow2_read(struct erofs_qcow2 *q, void *buf, size_t len, u64 pos)
+{
+	if (pos > q->file_size || len > q->file_size - pos)
+		return -EFSCORRUPTED;
+	return erofs_pread(q->vf, buf, len, pos);
+}
+
+static void qcow2_close(struct erofs_file_delta *fdl)
+{
+	struct erofs_qcow2 *q = container_of(fdl, struct erofs_qcow2, fdl);
+
+	while (q) {
+		struct erofs_qcow2 *backing = q->backing;
+
+		if (q->decoded.fd >= 0)
+			erofs_io_close(&q->decoded);
+		if (q->backing_vf.fd >= 0)
+			erofs_io_close(&q->backing_vf);
+		free(q);
+		q = backing;
+	}
+}
+
+static struct erofs_qcow2 *qcow2_open(struct erofs_vfile *vf, bool raw,
+				    char **next_path, bool *next_raw)
+{
+	u32 backing_length, header_length, l1_size, type, length;
+	u64 backing_offset, extension;
+	struct erofs_qcow2 *q;
+	erofs_os_stat_t st;
+	struct QCowHeader h = {};
+	size_t extensions_size;
+	u8 *extensions = NULL;
+	bool backing_raw;
+	char *name;
+	int ret;
+
+	*next_path = NULL;
+	*next_raw = false;
+	q = malloc(sizeof(*q));
+	if (!q)
+		return ERR_PTR(-ENOMEM);
+	*q = (struct erofs_qcow2) {
+		.decoded.fd = -1,
+		.backing_vf.fd = -1,
+		.fdl.ops = &qcow2_ops,
+		.vf = vf,
+		.raw = raw,
+	};
+	ret = erofs_io_fstat(q->vf, &st);
+	if (ret)
+		goto fail;
+	q->dev = st.st_dev;
+	q->ino = st.st_ino;
+	q->file_size = st.st_size;
+	if (raw) {
+		q->size = q->file_size;
+		return q;
+	}
+	BUILD_BUG_ON(sizeof(h) != 112);
+	header_length = min_t(u64, sizeof(h), q->file_size);
+	ret = qcow2_read(q, &h, header_length, 0);
+	if (ret)
+		goto fail;
+	ret = -EFSCORRUPTED;
+	q->version = be32_to_cpu(h.version);
+	if (memcmp(&h.magic, QCOW2_MAGIC_STRING, sizeof(QCOW2_MAGIC_STRING) - 1) ||
+	    (q->version != 2 && q->version != 3))
+		goto fail;
+	backing_offset = be64_to_cpu(h.backing_file_offset);
+	backing_length = be32_to_cpu(h.backing_file_size);
+	q->cluster_bits = be32_to_cpu(h.cluster_bits);
+	q->size = be64_to_cpu(h.size);
+	l1_size = be32_to_cpu(h.l1_size);
+	q->l1_offset = be64_to_cpu(h.l1_table_offset);
+	if (q->cluster_bits < 9 || q->cluster_bits > 21 || q->size > INT64_MAX)
+		goto fail;
+	if ((l1_size && q->l1_offset < (1ULL << q->cluster_bits)) ||
+	    q->l1_offset & ((1ULL << q->cluster_bits) - 1) ||
+	    q->l1_offset > q->file_size ||
+	    (u64)l1_size * 8 > q->file_size - q->l1_offset ||
+	    (q->size && ((q->size - 1) >> (2 * q->cluster_bits - 3)) >= l1_size))
+		goto fail;
+	if (h.crypt_method) /* Encryption */ {
+		ret = -EOPNOTSUPP;
+		goto fail;
+	}
+	header_length = offsetof(struct QCowHeader, incompatible_features);
+	if (q->version == 3) {
+		if (be64_to_cpu(h.incompatible_features) & ~QCOW2_INCOMPAT_COMPRESSION) {
+			ret = -EOPNOTSUPP;
+			goto fail;
+		}
+		header_length = be32_to_cpu(h.header_length);
+	}
+	ret = -EFSCORRUPTED;
+	extensions_size = min_t(u64, 1ULL << q->cluster_bits, q->file_size);
+	if (header_length < (q->version == 3 ? 104 : 72) ||
+	    header_length > extensions_size)
+		goto fail;
+	if (backing_offset) {
+		if (backing_offset < header_length || backing_offset > extensions_size ||
+		    !backing_length || backing_length > extensions_size - backing_offset)
+			goto fail;
+	} else if (backing_length) {
+		goto fail;
+	}
+	if (header_length > offsetof(struct QCowHeader, compression_type))
+		q->compression_type = h.compression_type;
+	ret = -EOPNOTSUPP;
+	if (q->compression_type > QCOW2_COMPRESSION_TYPE_ZSTD)
+		goto fail;
+	extensions_size -= header_length;
+	extensions = malloc(extensions_size + 1);
+	ret = -ENOMEM;
+	if (!extensions)
+		goto fail;
+	ret = qcow2_read(q, extensions, extensions_size, header_length);
+	if (ret)
+		goto fail;
+	backing_raw = false;
+	for (extension = 0;;) {
+		__be32 ext[2];
+
+		ret = -EFSCORRUPTED;
+		if (sizeof(ext) > extensions_size - extension ||
+		    (backing_offset && header_length + extension + sizeof(ext) > backing_offset))
+			goto fail;
+		memcpy(ext, extensions + extension, sizeof(ext));
+		type = be32_to_cpu(ext[0]);
+		length = be32_to_cpu(ext[1]);
+		if (!type)
+			break;
+		extension += 8;
+		if (round_up((u64)length, 8) > extensions_size - extension)
+			goto fail;
+		if (type == QCOW2_EXT_MAGIC_BACKING_FORMAT) {
+			ret = -EOPNOTSUPP;
+			if (length == 3 && !memcmp(extensions + extension, "raw", 3))
+				backing_raw = true;
+			else if (length == 5 && !memcmp(extensions + extension, "qcow2", 5))
+				backing_raw = false;
+			else
+				goto fail;
+		}
+		extension += round_up((u64)length, 8);
+	}
+	if (!backing_offset)
+		goto out;
+	name = (char *)extensions + backing_offset - header_length;
+	ret = -EINVAL;
+	if (memchr(name, 0, backing_length))
+		goto fail;
+	name[backing_length] = 0;
+	ret = -ENOMEM;
+	*next_path = strdup(name);
+	if (!*next_path)
+		goto fail;
+	*next_raw = backing_raw;
+out:
+	free(extensions);
+	return q;
+fail:
+	free(extensions);
+	qcow2_close(&q->fdl);
+	return ERR_PTR(ret);
+}
+
+/* Materialize compressed data in a raw scratch container for delta callers. */
+static int qcow2_compressed(struct erofs_qcow2 *q, u64 entry, u64 pos,
+			    struct erofs_delta_map *map)
+{
+	u64 cluster = 1ULL << q->cluster_bits;
+	unsigned int shift = 62 - (q->cluster_bits - 8);
+	u64 offset = entry & ((1ULL << shift) - 1);
+	u64 sectors = 1 + ((entry >> shift) & ((1ULL << (q->cluster_bits - 8)) - 1));
+	u64 length;
+	u8 *input, *output;
+	int ret;
+
+	if ((entry & QCOW_OFLAG_COPIED) || offset >> 56 || offset >= q->file_size)
+		return -EFSCORRUPTED;
+	length = min(sectors * 512 - (offset & 511), q->file_size - offset);
+	if (length > cluster * 2)
+		return -EFSCORRUPTED;
+	input = malloc(length + cluster);
+	if (!input)
+		return -ENOMEM;
+	output = input + length;
+	ret = qcow2_read(q, input, length, offset);
+	if (ret)
+		goto out;
+	switch (q->compression_type) {
+#ifdef HAVE_ZLIB
+	case QCOW2_COMPRESSION_TYPE_ZLIB: {
+		z_stream stream = {};
+
+		stream.next_in = input;
+		stream.avail_in = length;
+		stream.next_out = output;
+		stream.avail_out = cluster;
+		ret = inflateInit2(&stream, -12);
+		if (ret != Z_OK) {
+			ret = ret == Z_MEM_ERROR ? -ENOMEM : -EIO;
+			goto out;
+		}
+		ret = inflate(&stream, Z_FINISH);
+		inflateEnd(&stream);
+		if ((ret != Z_STREAM_END && ret != Z_BUF_ERROR) || stream.total_out != cluster) {
+			ret = -EFSCORRUPTED;
+			goto out;
+		}
+		break;
+	}
+#endif
+#ifdef HAVE_LIBZSTD
+	case QCOW2_COMPRESSION_TYPE_ZSTD: {
+		size_t framesize = ZSTD_findFrameCompressedSize(input, length);
+		size_t decoded;
+
+		ret = -EFSCORRUPTED;
+		if (ZSTD_isError(framesize))
+			goto out;
+		decoded = ZSTD_decompress(output, cluster, input, framesize);
+		if (ZSTD_isError(decoded) || decoded != cluster)
+			goto out;
+		break;
+	}
+#endif
+	default:
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+	if (q->decoded.fd < 0) {
+		q->decoded.fd = erofs_os_tmpfile();
+		if (q->decoded.fd < 0) {
+			ret = q->decoded.fd;
+			goto out;
+		}
+	}
+	ret = erofs_io_pwrite(&q->decoded, output, round_down(pos, cluster), cluster);
+	if (ret >= 0) {
+		ret = ret == cluster ? 0 : -EIO;
+		map->vf = &q->decoded;
+		map->sourceoffset = pos;
+	}
+out:
+	free(input);
+	return ret;
+}
+
+static erofs_off_t qcow2_alignment(struct erofs_file_delta *fdl)
+{
+	struct erofs_qcow2 *top = container_of(fdl, struct erofs_qcow2, fdl), *q;
+	u64 boundary = top->size;
+
+	for (q = top; q; q = q->backing) {
+		/* Short backing files introduce an interior zero boundary. */
+		if (q->size < top->size)
+			boundary |= q->size;
+		if (!q->raw)
+			boundary |= 1ULL << q->cluster_bits;
+	}
+	return boundary ? boundary & -boundary : BIT_ULL(63);
+}
+
+static int qcow2_map(struct erofs_file_delta *fdl, struct erofs_delta_map *map)
+{
+	u64 pos = map->offset, end, entry, cluster, index;
+	struct erofs_qcow2 *top, *q;
+	__be64 disk;
+	int ret;
+
+	top = container_of(fdl, struct erofs_qcow2, fdl);
+	map->length = 0;
+	map->vf = NULL;
+	map->sourceoffset = 0;
+	while (pos < top->size) {
+		end = top->size;
+		for (q = top; q; q = q->backing) {
+			if (pos >= q->size)
+				break; /* A short backing file supplies zeroes. */
+			end = min(end, q->size);
+			if (q->raw) {
+				map->vf = q->vf;
+				map->sourceoffset = pos;
+				break;
+			}
+			cluster = 1ULL << q->cluster_bits;
+			end = min(end, round_down(pos, cluster) + cluster);
+			index = pos >> (2 * q->cluster_bits - 3);
+			ret = qcow2_read(q, &disk, sizeof(disk), q->l1_offset + index * 8);
+			if (ret)
+				return ret;
+			entry = be64_to_cpu(disk);
+			if (entry & ~(QCOW_OFLAG_COPIED | QCOW_OFFSET))
+				return -EFSCORRUPTED;
+			entry &= QCOW_OFFSET;
+			if (!entry)
+				continue;
+			if (entry & (cluster - 1) || entry > q->file_size ||
+			    cluster > q->file_size - entry)
+				return -EFSCORRUPTED;
+			index = (pos >> q->cluster_bits) & (cluster / 8 - 1);
+			ret = qcow2_read(q, &disk, sizeof(disk), entry + index * 8);
+			if (ret)
+				return ret;
+			entry = be64_to_cpu(disk);
+			if (entry & QCOW_OFLAG_COMPRESSED) {
+				ret = qcow2_compressed(q, entry, pos, map);
+				if (ret)
+					return ret;
+				break;
+			}
+			if (entry & ~(QCOW_OFLAG_COPIED | QCOW_OFFSET | 1ULL) ||
+			    (q->version == 2 && (entry & 1)))
+				return -EFSCORRUPTED;
+			if (entry & 1)
+				break;
+			entry &= QCOW_OFFSET;
+			if (!entry)
+				continue;
+			if (entry & (cluster - 1) || entry > q->file_size ||
+			    cluster > q->file_size - entry)
+				return -EFSCORRUPTED;
+			map->vf = q->vf;
+			map->sourceoffset = entry + (pos & (cluster - 1));
+			break;
+		}
+		if (q) {
+			map->offset = pos;
+			map->length = end - pos;
+			return 0;
+		}
+		pos = end; /* Unallocated throughout the chain inherits the parent. */
+	}
+	return 0;
+}
+
+static const struct erofs_file_delta_ops qcow2_ops = {
+	.get_alignment = qcow2_alignment,
+	.map = qcow2_map,
+	.close = qcow2_close,
+	.name = "qcow2",
+};
+
+struct erofs_file_delta *erofs_qcow2_open(struct erofs_vfile *vf, const char *dir)
+{
+	struct erofs_qcow2 *top, *q, *layer, *ancestor;
+	char *backing_path, *next_path;
+	const char *separator = "/";
+	size_t len = strlen(dir);
+	bool backing_raw, next_raw, absolute;
+	int ret;
+
+	top = qcow2_open(vf, false, &backing_path, &backing_raw);
+	if (IS_ERR(top))
+		return ERR_CAST(top);
+	if (!len || dir[len - 1] == '/')
+		separator = "";
+#if defined(_WIN32) && !defined(__CYGWIN__)
+	else if (dir[len - 1] == '\\' || (len == 2 && dir[1] == ':'))
+		separator = "";
+	else
+		separator = "\\";
+#endif
+	q = top;
+	while (backing_path) {
+		absolute = backing_path[0] == '/';
+#if defined(_WIN32) && !defined(__CYGWIN__)
+		absolute = absolute || backing_path[0] == '\\' ||
+			(((backing_path[0] >= 'A' && backing_path[0] <= 'Z') ||
+			  (backing_path[0] >= 'a' && backing_path[0] <= 'z')) &&
+			 backing_path[1] == ':');
+#endif
+		if (!absolute) {
+			if (asprintf(&next_path, "%s%s%s", dir, separator, backing_path) < 0) {
+				ret = -ENOMEM;
+				goto fail;
+			}
+			free(backing_path);
+			backing_path = next_path;
+		}
+		q->backing_vf.fd = erofs_os_open(backing_path, O_RDONLY | O_BINARY);
+		if (q->backing_vf.fd < 0) {
+			ret = -errno;
+			goto fail;
+		}
+		layer = qcow2_open(&q->backing_vf, backing_raw,
+				   &next_path, &next_raw);
+		free(backing_path);
+		backing_path = next_path;
+		if (IS_ERR(layer)) {
+			ret = PTR_ERR(layer);
+			goto fail;
+		}
+		q->backing = layer;
+		if (!layer->raw) {
+			for (ancestor = top; ancestor != layer; ancestor = ancestor->backing) {
+				if (ancestor->dev == layer->dev && ancestor->ino == layer->ino) {
+					ret = -ELOOP;
+					goto fail;
+				}
+			}
+		}
+		q = layer;
+		backing_raw = next_raw;
+	}
+	return &top->fdl;
+fail:
+	free(backing_path);
+	qcow2_close(&top->fdl);
+	return ERR_PTR(ret);
+}
diff --git a/lib/liberofs_file_delta.h b/lib/liberofs_file_delta.h
index ab6d54c..b5921bb 100644
--- a/lib/liberofs_file_delta.h
+++ b/lib/liberofs_file_delta.h
@@ -17,7 +17,8 @@ struct erofs_file_delta;
 struct erofs_file_delta_ops {
 	/*
 	 * Maximum power-of-two boundary alignment in bytes; 0 means no updates.
-	 * EOF need not be aligned. BIT_ULL(63) means no boundary constraint.
+	 * All replacement boundaries, including the delta EOF, must be aligned.
+	 * BIT_ULL(63) means no boundary constraint.
 	 */
 	erofs_off_t (*get_alignment)(struct erofs_file_delta *fdl);
 	/*
@@ -37,4 +38,7 @@ struct erofs_file_delta {
 /* The caller retains ownership of vf. Return ERR_PTR() on failure. */
 struct erofs_file_delta *erofs_dm_persistent_open(struct erofs_vfile *vf);
 
+/* Caller retains vf; dir locates relative backing files, owned by the delta. */
+struct erofs_file_delta *erofs_qcow2_open(struct erofs_vfile *vf, const char *dir);
+
 #endif
diff --git a/lib/manifest.c b/lib/manifest.c
index ee7396e..66477a7 100644
--- a/lib/manifest.c
+++ b/lib/manifest.c
@@ -112,9 +112,15 @@ static int erofs_manifest_decode(char *s)
 	return 0;
 }
 
+enum {
+	EROFS_MANIFEST_DELTA_NONE,
+	EROFS_MANIFEST_DELTA_DM_SNAP,
+	EROFS_MANIFEST_DELTA_QCOW2,
+};
+
 static int erofs_manifest_load_local(struct erofs_importer *im,
 		struct erofs_inode *root,
-		char *imagepath, const char *srcpath, bool delta_fmt)
+		char *imagepath, char *srcpath, unsigned int delta_fmt)
 {
 	struct erofs_inode *inode, *parent;
 	struct erofs_dentry *d;
@@ -147,7 +153,23 @@ static int erofs_manifest_load_local(struct erofs_importer *im,
 		input.fd = erofs_os_open(srcpath, O_RDONLY | O_BINARY);
 		if (input.fd < 0)
 			return -errno;
-		fdl = erofs_dm_persistent_open(&input);
+		if (delta_fmt == EROFS_MANIFEST_DELTA_QCOW2) {
+			const char *slash = strrchr(srcpath, '/');
+#if defined(_WIN32) && !defined(__CYGWIN__)
+			const char *backslash = strrchr(srcpath, '\\');
+
+			if (backslash && (!slash || backslash > slash))
+				slash = backslash;
+			if (!slash &&
+			    ((srcpath[0] >= 'A' && srcpath[0] <= 'Z') ||
+			     (srcpath[0] >= 'a' && srcpath[0] <= 'z')) && srcpath[1] == ':')
+				slash = srcpath + 1;
+#endif
+			srcpath[slash ? slash - srcpath + 1 : 0] = '\0';
+			fdl = erofs_qcow2_open(&input, srcpath);
+		} else {
+			fdl = erofs_dm_persistent_open(&input);
+		}
 		if (IS_ERR(fdl)) {
 			ret = PTR_ERR(fdl);
 		} else {
@@ -253,7 +275,7 @@ static int erofs_manifest_parse_record(struct erofs_importer *im,
 {
 	char *fields[3], *token, *imagepath, *payload, *srcpath;
 	unsigned int nr = 0;
-	bool dm_snap = false;
+	unsigned int delta_fmt = EROFS_MANIFEST_DELTA_NONE;
 	int ret;
 
 	while ((token = strsep(&line, " "))) {
@@ -271,21 +293,24 @@ static int erofs_manifest_parse_record(struct erofs_importer *im,
 		if (len <= 6 || fields[0][len - 1] != ']' || nr != 3)
 			return -EINVAL;
 		fields[0][len - 1] = '\0';
-		if (strcmp(fields[0] + 5, "DM_SNAP"))
+		if (!strcmp(fields[0] + 5, "DM_SNAP"))
+			delta_fmt = EROFS_MANIFEST_DELTA_DM_SNAP;
+		else if (!strcmp(fields[0] + 5, "QCOW2"))
+			delta_fmt = EROFS_MANIFEST_DELTA_QCOW2;
+		else
 			return -EOPNOTSUPP;
-		dm_snap = true;
 	}
-	if (nr != (dm_snap ? 3 : 2))
+	if (nr != (delta_fmt ? 3 : 2))
 		return -EINVAL;
-	imagepath = fields[dm_snap ? 1 : 0];
-	payload = fields[dm_snap ? 2 : 1];
+	imagepath = fields[delta_fmt ? 1 : 0];
+	payload = fields[delta_fmt ? 2 : 1];
 	if (erofs_manifest_decode(imagepath) || *imagepath != '/' ||
 	    erofs_manifest_decode(payload))
 		return -EINVAL;
 	if (asprintf(&srcpath, "%s/%s", im->params->source, payload) < 0)
 		return -ENOMEM;
 	ret = erofs_manifest_load_local(im, root,
-				       imagepath, srcpath, dm_snap);
+				       imagepath, srcpath, delta_fmt);
 	free(srcpath);
 	return ret;
 }
-- 
2.54.0 (Apple Git-157)


