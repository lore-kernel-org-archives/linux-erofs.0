Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE6B606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7WiQW2s
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Z04FWkz2y83;
	Thu, 10 Dec 2026 08:02:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850120;
	cv=none; b=LTv7aeFoNdDoLKc2NPAMSBnLxS7T75y9C9xSiJqxVyMGRb9pjjYqOecFR1YybeZQLGSvw/nRHzI5O9Sq+QgV5069H58nW+icLHrbWDeyAGMtUZq5niIG7rX/lQh3xy0Uas5z6gAIwDkLO5vA/y3gynLWqxxm/xGVY8rh/ASh4z/4BZ1yQNTZzKt+UMYdCxjC/u4ffeESgDpKs6mNkdDalsYWLqHJPx74YXqPFxlcHiulg62P8k3IMzuHA1WIeoZ3UGDHb9M+j82IpDJ0xFSAVjj4SrZfRAbfVTd7e/PwBTvr9n2mn8HFreh8tS/Fij+c/9NDd+17/AmorSRZJWiVFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850120; c=relaxed/relaxed;
	bh=RP26+K6ZME6BT7uwj750UtbZiGLDG7xHFUk/9UBLVCM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=WOteXn6XhM2CouMm6AwOgBwtNraqp7TztGssYp7WRcCgrnFIjZJl7BXkmy+UdKYJA9gYa77ejpGIlJpkuFC1tHKi8C9fFQ3lI3Aw/p1IaNUYO275Fh6ligKuu13sR5uXKHKZnhdOKAmUsUSFTY1Lr3MHLLR1lclDjhlHeUQWTDwND6zMWAqoLv02gsQaXV1HkBp5ADE7w6ijZCAxeWEh0xDyrCRq88xd3VggbEXhi7pM/zZ7gtMx3ge6LSxbUy0inYqaTT+vgcIkcTx/xNaDN+LDKHSvdi5yVU47wC5Nl3GOtwnNd+CDR43N0tW1039guCdeUKW3pnr4iuP4zh7lrw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7WiQW2s; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7WiQW2s;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Yx5kbmz2xwN
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 081B940F4D;
	Wed,  9 Dec 2026 21:01:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7668A1F00A04;
	Wed,  9 Dec 2026 21:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850115;
	bh=RP26+K6ZME6BT7uwj750UtbZiGLDG7xHFUk/9UBLVCM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V7WiQW2sqlIqY1aovOe6vMdzLK2MArIjdy3iXLe43gkmVxuCfD/FrjCmAhamTNdEu
	 xUA5HtlPMld5pod0AizAZZiCU9T4SfPenzl2rAlFHpSqVK0nYfxyneQHBOwdYnTEd/
	 GnXrZe7al2vgGGy5pgkZblaq2pPIuZLTAiAjIbEK2gUI+lDFls99d/cp4hPefPYQ4b
	 qBNYAfAy2wFQtu4NcdD1Eqj7o9NXDcpHO9Zf6Cb3pYInVvwZvkpH/pvLvadkDI3hUI
	 mH32AkTm9OWd79c5YAN3Kc97JoaLT77bpRUv7yW4gR+ABHg/DF0bf58psQImKZ/6of
	 2pVoKIUvbzGYg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:15 +0100
Subject: [PATCH v2 06/10] erofs-utils: lib: add an importer for UAPI.16
 file manifests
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-uapi16-manifest-v2-6-1f83b72b0894@kernel.org>
References: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
In-Reply-To: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=59190; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7wpTIbMtv/pivwMsO5WZ9B40HsBhCYfPoE8TPMIeFH0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGmjiRV6gA7JG/ltSKyxXW68yKcoFjfDSF/2
 pXbyTrtTMKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBpgAKCRCOsFbVPuyx
 LZ8+D/4rEConzqiCZkxxxz2M6WLWkfFE+NKl9oPsQOieJnwLoOfp5wW3jmHUCFqHGJiKaE/Oda5
 /hl5pmfD/I5Obb1wdlpO5VYei6RCdXM7TPhnXeQ9ebpWuQax8I+HYJfsphx0yyPWoS9pO4VDnZj
 SGcGRnw3ooNMWksg1oofQbR6LdvPMAhnXlWa37j9hC2RvEe29+v24aVzc32Yq9L0MuxfJmvRUHr
 pXb3su+qVibdKzz+Do4p8RY0KX2cP8dS92YksRw5RTcaCYx3/TlDy8r4okJN4GJAsaVAp1PUJ0A
 E/faXl66UHIHd0VTKZCywso6QhJD4g+I7/oGnWC31Ki8zD9M9HuzYFyr5F3gxmq5ztFrVZBmz7P
 JDBNIkHbWpcY26f7kKVUm4QpMUu30nXSFy2tp6kLr+xOsFQ0YS/5CsPjYaP0Zc5ca11NyNdqF6v
 yQ96rtBEqzXD6+Sf7nppdH8exCZCIt7OEcggtAnF0iNl48lEcBdOnsrouDL0U1gYWNJ/4k4oV0r
 vvmc3KNxgK2EHRJxlcUQlXJqoBHFW2Nk9mXgm9Njlvtpp5JJ6vQm6A8lNfNW3cl63UPjxH4lFwb
 bsThrNYlUz167rRm98TNblMghAs6PbMghvWERe5URkL41NBlBwVgW6GX2I1WdF/lNIatrNL3XlC
 KHWBN6CxSsqElug==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UAPI.16 file manifests describe a tree of files: names, types, owners,
modes, timestamps, extended attributes, hard links and where the data of
each regular file can be taken from (cf. [1]). Add an importer that
builds a tree from such a manifest and the files it references, the way
the tar importer builds one from a tarball. mkfs.erofs gets an option
for it in the next patch.

We don't parse any JSON in erofs-utils. All of that is done by libuapi16
(cf. [2]), which reads and checks the manifest, including the order it
declares. For each regular file it hands out the sources the manifest
lists together with a plan: which bytes to read, which hash covers them
and where the data starts in them. When the library refuses a manifest
we print its own message, which names the record, the file and the field
it is about. The library escapes the control characters in what it
quotes of the manifest, and so do our own messages, which also cut a
string at 256 bytes. The manifest is read once from the start, so it can
come through a pipe.

The library also judges the validity window and the revocation of the
manifest and of each file in it, and we ask it about the current time,
whatever -T or SOURCE_DATE_EPOCH say. So an expired or revoked manifest
or file fails the build. That also means that a manifest past its window
can't be built again later.

We take literals and files below the data directory. We don't fetch URLs
and we don't decode anything, so such sources are refused and the next
one is tried. Literals go first as they need no I/O. A literal regular
file is written to the disk buffer while the manifest is read, the same
way the tar importer handles file data.

The library does no I/O on the data. We open the files ourselves with
openat2() below the data directory and nowhere else, and refuse to
follow symbolic links on the way. Otherwise a symbolic link planted in
the data directory could make a privileged mkfs.erofs read files that
whoever planted the link can't read. Where openat2() is missing or
blocked, we walk the path with O_NOFOLLOW instead. While the manifest is
read, a file that can't be opened, isn't a regular file or is too short
falls back to the next source.

The data is checked when the inode is dumped. The file is opened again
and the data is hashed before it is compressed or copied, so a file that
doesn't match the manifest fails the build. The importer hands the file
to lib/inode.c as the data source that the previous patch added, so
lib/inode.c doesn't know about any of this.

The data is read again for the image through the same descriptor that
was hashed. So the check holds unless someone writes to the checked file
itself during the build. Renaming or replacing files in the data
directory changes nothing. A pack, a file that holds the data of several
files and only has a hash as a whole, is hashed once, for the first file
that takes data from it. A write to the pack after that goes unnoticed
for the files after it.

A manifest can also come without any hashes. sha256 is a feature like
any other, and a manifest that doesn't list it has no sha256 fields. So
we take data that no hash covers as well, as it is, and print one
warning per build with the number of files whose data went into the
image unchecked.

Checking the data adds a SHA-256 pass over it, with the SHA-256 of
libuapi16. For a 2 GiB file on xfs the build takes 1.6s with the
manifest, about what sha256sum takes for that file on its own (1.6s),
while from the directory it takes no time at all as xfs reflinks the
data. For 51200 files of 2 KiB it's 0.46s against 0.94s from the
directory, as reading the manifest is cheaper than walking the tree.

The names that share an inodeToken describe one inode. The specification
has them agree on everything that belongs to the inode: the type, mode,
owner, mtime, size, sha256, device number, flags, DOS attributes and
extended attributes. We compare readOnly as well where it gives a
regular file without a mode its mode, taking unset as false. libuapi16
reads one record at a time, so we keep what the first name says and
refuse a later name that says something else, naming both. That way the
check of the data of the first name covers every other name as well.
With --hard-dereference each name becomes a file of its own.

If the manifest has no fsUUID we derive the UUID from the SHA-256 of the
signed part of the manifest as an RFC 9562 version 8 UUID, so that
signing the manifest keeps the UUID. The specification says that fsUUID
and fsLabel "are applied when a new file system is created and populated
from the manifest". So a UUID and a label that the caller gives have to
agree with them where the manifest has them, and a random UUID is
refused for a manifest with fsUUID. A manifest that lists fs-label
without fsLabel says that the file system has no label, so a label is
refused for it as well. fsLabel can use all 16 bytes of volume_name, as
the tar importer's labels do.

A character device 0:0 is an overlayfs whiteout. As for every other
source it marks its directory, so the directory gets the overlayfs
origin xattr or --ovlfs-strip takes the whiteout out.

Fields a manifest doesn't record default to 0755 for directories, 0777
for symbolic links and 0644 for everything else, to uid and gid 0 and to
the build time. readOnly stands for the w bits of a regular file, so
without a mode a regular file that the manifest says is read-only gets
no write permission. A manifest that names an owner without an ID is
refused as erofs only stores IDs. Sub-manifests and symbolic link
targets that the manifest doesn't carry as they are aren't supported for
now.

The importer goes into a convenience library of its own,
liberofs_uapi16.la, and not into liberofs.la. A library that takes in
liberofs.la, as liberofsfuse does with --enable-static-fuse, gets all of
its objects, and would need libuapi16 for nothing.

[1]: https://uapi-group.org/specifications/specs/file_manifest/
[2]: https://github.com/systemd/uapi16

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/Makefile.am       |    9 +
 lib/liberofs_uapi16.h |   38 ++
 lib/uapi16.c          | 1662 +++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 1709 insertions(+)

diff --git a/lib/Makefile.am b/lib/Makefile.am
index 0576ba5..2b751fd 100644
--- a/lib/Makefile.am
+++ b/lib/Makefile.am
@@ -38,6 +38,7 @@ noinst_HEADERS = $(top_srcdir)/include/erofs_fs.h \
       $(top_srcdir)/lib/liberofs_metabox.h \
       $(top_srcdir)/lib/liberofs_nbd.h \
       $(top_srcdir)/lib/liberofs_s3.h \
+      $(top_srcdir)/lib/liberofs_uapi16.h \
       $(top_srcdir)/lib/liberofs_ublk.h
 
 noinst_HEADERS += compressor.h
@@ -106,6 +107,14 @@ liberofs_la_SOURCES += backends/ublk.c
 endif
 liberofs_la_SOURCES += remotes/oci.c remotes/docker_config.c
 liberofs_la_CFLAGS += ${json_c_CFLAGS}
+if ENABLE_LIBUAPI16
+# the importer of UAPI.16 file manifests, which mkfs.erofs alone links, as a
+# library that takes in liberofs.la, e.g. liberofsfuse, would get it too
+noinst_LTLIBRARIES += liberofs_uapi16.la
+liberofs_uapi16_la_SOURCES = uapi16.c
+liberofs_uapi16_la_CFLAGS = -Wall ${libuuid_CFLAGS} -I$(top_srcdir)/include \
+	${libuapi16_CFLAGS}
+endif
 liberofs_la_SOURCES += gzran.c
 
 if ENABLE_S3
diff --git a/lib/liberofs_uapi16.h b/lib/liberofs_uapi16.h
new file mode 100644
index 0000000..db2bb28
--- /dev/null
+++ b/lib/liberofs_uapi16.h
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: GPL-2.0+ OR MIT */
+#ifndef __EROFS_LIB_LIBEROFS_UAPI16_H
+#define __EROFS_LIB_LIBEROFS_UAPI16_H
+
+#include "erofs/importer.h"
+
+struct erofs_uapi16_state;
+
+struct erofs_uapi16 {
+	/* the UAPI.16 file manifest, which is read once from its start */
+	const char *manifest;
+	/* the UUID is given, and fsUUID of the manifest has to agree */
+	bool fixed_uuid;
+	/* a random UUID is asked for, which no fsUUID agrees with */
+	bool random_uuid;
+	/* the label is given, and fsLabel of the manifest has to agree */
+	bool fixed_label;
+
+	/* what the data of the files needs until it is written */
+	struct erofs_uapi16_state *state;
+};
+
+#ifdef HAVE_LIBUAPI16
+int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u);
+void erofs_uapi16_close(struct erofs_uapi16 *u);
+#else
+static inline int erofs_uapi16_build_tree(struct erofs_importer *im,
+					  struct erofs_uapi16 *u)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void erofs_uapi16_close(struct erofs_uapi16 *u)
+{
+}
+#endif
+
+#endif
diff --git a/lib/uapi16.c b/lib/uapi16.c
new file mode 100644
index 0000000..5a0e9ae
--- /dev/null
+++ b/lib/uapi16.c
@@ -0,0 +1,1662 @@
+// SPDX-License-Identifier: GPL-2.0+ OR MIT
+/*
+ * Builds a tree from a UAPI.16 file manifest and the files next to it.
+ *
+ * libuapi16 reads and checks the manifest, and says for each regular file
+ * where its data can be taken from and how to check it.  The data itself is
+ * opened and hashed here.
+ */
+#define _GNU_SOURCE
+#include <fcntl.h>
+#include <limits.h>
+#include <search.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/sysmacros.h>
+#include <time.h>
+#include <unistd.h>
+#include <linux/fs.h>
+#include <uapi16.h>
+#include "erofs/diskbuf.h"
+#include "erofs/inode.h"
+#include "erofs/print.h"
+#include "erofs/xattr.h"
+#include "liberofs_datasrc.h"
+#include "liberofs_uapi16.h"
+#include "liberofs_uuid.h"
+#ifdef HAVE_LINUX_OPENAT2_H
+#include <linux/openat2.h>
+#endif
+#if defined(__NR_openat2) && !defined(RESOLVE_BENEATH)
+/* the ABI of openat2() from linux/openat2.h, which newer libcs define too */
+struct open_how {
+	u64 flags;
+	u64 mode;
+	u64 resolve;
+};
+
+#define RESOLVE_NO_MAGICLINKS	0x02
+#define RESOLVE_NO_SYMLINKS	0x04
+#define RESOLVE_BENEATH		0x08
+#endif
+
+/*
+ * What is taken of the sources of a regular file: a range of a file below
+ * the data directory, or all of a file to check it as a whole and cut the
+ * data out, also where no hash covers the data.  Nothing is fetched and
+ * nothing is decoded.  The kinds are taken one after the other, literals
+ * first, as they need no I/O.
+ */
+#define EROFS_UAPI16_JUDGE	(UAPI16_ACCEPT_RANGE | UAPI16_ACCEPT_CUT | \
+				 UAPI16_ACCEPT_UNVERIFIABLE)
+
+/*
+ * How a file that holds data is opened for reading.  openat2() is called
+ * through syscall(), so the libc doesn't add O_LARGEFILE as it does for
+ * open(), and on 32-bit kernels files of 2 GiB and more fail to open
+ * without it.
+ */
+#define EROFS_UAPI16_READ_FLAGS	(O_RDONLY | O_NONBLOCK | O_NOCTTY | O_LARGEFILE)
+
+#define EROFS_UAPI16_BUFSIZE	(1U << 17)
+/* the longest name of an extended attribute, without "user." */
+#define EROFS_UAPI16_XATTR_NAME_MAX	(255 - 5)
+
+/* stored_size is there: without it the stored bytes reach to the end */
+#define EROFS_UAPI16_STORED_SIZE	(1U << 0)
+/* stored_sha256 is there */
+#define EROFS_UAPI16_STORED_SHA256	(1U << 1)
+/* data_sha256 is there */
+#define EROFS_UAPI16_DATA_SHA256	(1U << 2)
+/* file_size is there: the file has to be exactly that long */
+#define EROFS_UAPI16_FILE_SIZE		(1U << 3)
+/* the file is the one of the inode's own name, i_srcpath */
+#define EROFS_UAPI16_OWN_NAME		(1U << 4)
+
+/*
+ * Where a regular file has its data: in a file below the data directory,
+ * from `offset` on and i_size long.  Before the data is used, stored_sha256
+ * is checked against the bytes from stored_offset on, stored_size of them,
+ * and data_sha256 against the data.
+ */
+struct erofs_uapi16_data {
+	struct erofs_inode_datasrc src;
+	struct erofs_uapi16_state *st;
+	u64 offset;
+	u64 stored_offset;
+	u64 stored_size;
+	u64 file_size;
+	u8 stored_sha256[32];
+	u8 data_sha256[32];
+	unsigned int flags;
+	char file[];
+};
+
+/* A file that holds the data of several files, checked as a whole. */
+struct erofs_uapi16_pack {
+	dev_t dev;
+	ino_t ino;
+	u64 offset, size;
+	u8 sha256[32];
+};
+
+#define EROFS_UAPI16_HAS_MODE		(1U << 0)
+#define EROFS_UAPI16_HAS_UID		(1U << 1)
+#define EROFS_UAPI16_HAS_GID		(1U << 2)
+#define EROFS_UAPI16_HAS_MTIME		(1U << 3)
+#define EROFS_UAPI16_HAS_SIZE		(1U << 4)
+#define EROFS_UAPI16_HAS_SHA256		(1U << 5)
+#define EROFS_UAPI16_HAS_MAJOR		(1U << 6)
+#define EROFS_UAPI16_HAS_MINOR		(1U << 7)
+
+/*
+ * What the names of a file with several have to agree on, as they all
+ * describe the one inode: the fields of the object as the manifest has
+ * them, before any default applies.
+ */
+struct erofs_uapi16_ident {
+	/* EROFS_UAPI16_HAS_*: which of the fields below the object has */
+	unsigned int has;
+	u32 type, mode, uid, gid;
+	u64 mtime, size, major, minor;
+	/* the Linux flags, and the DOS attributes */
+	uapi16_flags_t iflags, dos;
+	/* readOnly, where unset counts as false, as for the specification */
+	bool read_only;
+	/* userName and groupName, or NULL */
+	char *user, *group;
+	u8 sha256[32];
+	/* the SHA-256 of the extended attributes, names and values */
+	u8 xattrs[32];
+};
+
+/* The first name of a file with several, by its inode token. */
+struct erofs_uapi16_link {
+	uapi16_inode_token_t token;
+	struct erofs_inode *inode;
+	struct erofs_uapi16_ident id;
+};
+
+/* A directory whose entries are still to come. */
+struct erofs_uapi16_dir {
+	struct erofs_inode *inode;
+	char *name;
+	size_t len;
+};
+
+/* What the data of the files needs until it is written. */
+struct erofs_uapi16_state {
+	/* the data directory, which the data of every file is below */
+	int datadir;
+	/* openat2() is missing, or a seccomp filter blocks it */
+	bool no_openat2;
+	/* the files that were checked as a whole, as struct erofs_uapi16_pack */
+	void *packs;
+	char *buf;
+};
+
+struct erofs_uapi16_ctx {
+	struct erofs_importer *im;
+	struct erofs_uapi16_state *st;
+	u64 now_usec;
+	bool ordered;
+	struct erofs_uapi16_dir *dirs;
+	unsigned int ndirs, maxdirs;
+	void *links;
+	/* the regular files whose data no hash of the manifest covers */
+	unsigned int unchecked;
+	/* why the last file source that was tried could not be taken */
+	char why[PATH_MAX + 64];
+	int why_err;
+};
+
+/* The message of the library names the record, file and field it is about. */
+static void erofs_uapi16_lib_error(uapi16_error *e)
+{
+	erofs_err("failed to read UAPI.16 manifest: %s",
+		  uapi16_error_message(e));
+	uapi16_error_free(e);
+}
+
+/* the most of a string of the manifest that a message quotes */
+#define EROFS_UAPI16_ESC_MAX	256
+
+/*
+ * Escapes a string of the manifest for a message into `buf`, as libuapi16
+ * escapes what its messages quote: a name can hold the control characters
+ * of C1, and a terminal takes those as commands, as it does those of C0
+ * and DEL.  The backslash is escaped as well, so that an escape in the
+ * string reads as none.  What doesn't fit into EROFS_UAPI16_ESC_MAX bytes
+ * is cut, and "..." stands in for it.
+ */
+static const char *__erofs_uapi16_esc(const char *s, char *buf)
+{
+	const unsigned char *p = (const unsigned char *)s;
+	size_t n = 0, len, ulen;
+	char unit[8];
+
+	while (*p) {
+		len = 1;
+		if (*p == '\\' || *p == '\t' || *p == '\n' || *p == '\r') {
+			unit[0] = '\\';
+			unit[1] = *p == '\t' ? 't' : *p == '\n' ? 'n' :
+				  *p == '\r' ? 'r' : '\\';
+			unit[2] = '\0';
+		} else if (*p < 0x20 || *p == 0x7f) {
+			snprintf(unit, sizeof(unit), "\\u{%x}", *p);
+		} else if (*p == 0xc2 && p[1] >= 0x80 && p[1] <= 0x9f) {
+			snprintf(unit, sizeof(unit), "\\u{%x}", p[1]);
+			len = 2;
+		} else {
+			/* a character of UTF-8 is never cut in two */
+			while (*p >= 0xc0 && len < 4 && (p[len] & 0xc0) == 0x80)
+				++len;
+			memcpy(unit, p, len);
+			unit[len] = '\0';
+		}
+		ulen = strlen(unit);
+		if (n + ulen > EROFS_UAPI16_ESC_MAX) {
+			memcpy(buf + n, "...", sizeof("..."));
+			return buf;
+		}
+		memcpy(buf + n, unit, ulen);
+		n += ulen;
+		p += len;
+	}
+	buf[n] = '\0';
+	return buf;
+}
+
+/* each use gets a buffer of its own, which lives until the end of its block */
+#define erofs_uapi16_esc(s) \
+	__erofs_uapi16_esc(s, (char [EROFS_UAPI16_ESC_MAX + 4]) { 0 })
+
+/*
+ * Opens `file` below `datadir` one component at a time with O_NOFOLLOW,
+ * where openat2() is missing or blocked.
+ */
+static int erofs_uapi16_walk(int datadir, const char *file, u64 flags)
+{
+	char name[NAME_MAX + 1];
+	int dir = datadir, fd;
+	struct stat stbuf;
+	const char *end;
+	size_t len;
+
+	for (;;) {
+		end = strchrnul(file, '/');
+		len = end - file;
+		/* libuapi16 hands out no such names */
+		if (!len || (file[0] == '.' &&
+			     (len == 1 || (len == 2 && file[1] == '.')))) {
+			fd = -EINVAL;
+			goto out;
+		}
+		if (len > NAME_MAX) {
+			fd = -ENAMETOOLONG;
+			goto out;
+		}
+		memcpy(name, file, len);
+		name[len] = '\0';
+		if (!*end)
+			break;
+		do {
+			fd = openat(dir, name, O_PATH | O_DIRECTORY |
+					       O_NOFOLLOW | O_CLOEXEC);
+		} while (fd < 0 && errno == EINTR);
+		if (fd < 0) {
+			fd = -errno;
+			/* as openat2() fails on a symbolic link on the way */
+			if (fd == -ENOTDIR &&
+			    !fstatat(dir, name, &stbuf, AT_SYMLINK_NOFOLLOW) &&
+			    S_ISLNK(stbuf.st_mode))
+				fd = -ELOOP;
+			goto out;
+		}
+		if (dir != datadir)
+			close(dir);
+		dir = fd;
+		file = end + 1;
+	}
+	do {
+		fd = openat(dir, name, flags | O_NOFOLLOW | O_CLOEXEC);
+	} while (fd < 0 && errno == EINTR);
+	if (fd < 0)
+		fd = -errno;
+out:
+	if (dir != datadir)
+		close(dir);
+	return fd;
+}
+
+/*
+ * Opens a file below the data directory and nowhere else, through no
+ * symbolic link: one planted there could otherwise make mkfs.erofs read
+ * what whoever planted it cannot.  O_NONBLOCK keeps a FIFO there from
+ * blocking the open, and nothing is read before fstat() says that it is a
+ * regular file.  With it, a file that someone holds a lease on fails to
+ * open with EAGAIN, which is not retried, as that would spin until the
+ * lease is broken.  RESOLVE_BENEATH only fails with EAGAIN for a "..",
+ * which no name has.  Where openat2() is missing or blocked, the path is
+ * walked one component at a time instead.
+ */
+static int erofs_uapi16_openat(struct erofs_uapi16_state *st,
+			       const char *file, u64 flags)
+{
+#ifdef __NR_openat2
+	struct open_how how = {
+		.flags = flags | O_CLOEXEC,
+		.resolve = RESOLVE_BENEATH | RESOLVE_NO_SYMLINKS |
+			   RESOLVE_NO_MAGICLINKS,
+	};
+	int fd;
+
+	if (!st->no_openat2) {
+		do {
+			fd = syscall(__NR_openat2, st->datadir, file,
+				     &how, sizeof(how));
+		} while (fd < 0 && errno == EINTR);
+		return fd < 0 ? -errno : fd;
+	}
+#endif
+	return erofs_uapi16_walk(st->datadir, file, flags);
+}
+
+/* Whether openat2() works: an O_PATH open runs no LSM or fanotify check. */
+static void erofs_uapi16_probe_openat2(struct erofs_uapi16_state *st)
+{
+#ifdef __NR_openat2
+	struct open_how how = {
+		.flags = O_PATH | O_CLOEXEC,
+		.resolve = RESOLVE_BENEATH | RESOLVE_NO_SYMLINKS |
+			   RESOLVE_NO_MAGICLINKS,
+	};
+	int fd;
+
+	do {
+		fd = syscall(__NR_openat2, st->datadir, ".", &how,
+			     sizeof(how));
+	} while (fd < 0 && errno == EINTR);
+	if (fd >= 0) {
+		close(fd);
+	} else if (errno == ENOSYS || errno == EPERM) {
+		/* an old kernel, or a seccomp filter */
+		erofs_dbg("openat2() fails with %s, so paths are walked",
+			  erofs_strerror(-errno));
+		st->no_openat2 = true;
+	}
+#endif
+}
+
+/* Says what is wrong with the file `st` for the data `d`, or NULL. */
+static const char *erofs_uapi16_check_file(const struct stat *st,
+					   const struct erofs_uapi16_data *d,
+					   u64 size)
+{
+	u64 fsize = st->st_size;
+
+	if (!S_ISREG(st->st_mode))
+		return "is not a regular file";
+	if (d->offset > fsize || size > fsize - d->offset)
+		return "is too short";
+	if ((d->flags & EROFS_UAPI16_FILE_SIZE) && fsize != d->file_size)
+		return "has another size than the manifest says";
+	if ((d->flags & EROFS_UAPI16_STORED_SIZE) &&
+	    (d->stored_offset > fsize ||
+	     d->stored_size > fsize - d->stored_offset))
+		return "is too short";
+	return NULL;
+}
+
+/* Hashes the `len` bytes of `fd` at `pos`, which all have to be there. */
+static int erofs_uapi16_hash(struct erofs_uapi16_state *st, int fd, u64 pos,
+			     u64 len, uapi16_sha256_digest_t *digest)
+{
+	uapi16_sha256_context *sha256 = NULL;
+	ssize_t n;
+	int ret;
+
+	ret = uapi16_sha256_context_new(&sha256);
+	if (ret < 0)
+		return ret;
+	while (len) {
+		n = pread(fd, st->buf, min_t(u64, len, EROFS_UAPI16_BUFSIZE),
+			  pos);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0) {
+			/* a file that got shorter since it was looked at */
+			ret = n < 0 ? -errno : -EBADMSG;
+			goto out;
+		}
+		ret = uapi16_sha256_context_update(sha256, st->buf, n);
+		if (ret < 0)
+			goto out;
+		pos += n;
+		len -= n;
+	}
+	ret = uapi16_sha256_context_finish(sha256, digest);
+out:
+	uapi16_sha256_context_free(sha256);
+	return ret;
+}
+
+static int erofs_uapi16_cmp_pack(const void *a, const void *b)
+{
+	const struct erofs_uapi16_pack *x = a, *y = b;
+
+	if (x->dev != y->dev)
+		return x->dev < y->dev ? -1 : 1;
+	if (x->ino != y->ino)
+		return x->ino < y->ino ? -1 : 1;
+	if (x->offset != y->offset)
+		return x->offset < y->offset ? -1 : 1;
+	if (x->size != y->size)
+		return x->size < y->size ? -1 : 1;
+	return memcmp(x->sha256, y->sha256, sizeof(x->sha256));
+}
+
+/*
+ * Checks the bytes the plan reads, which hold more than the data: all of a
+ * file that only has a hash as a whole, a pack.  A pack is checked once, as
+ * the data directory is not to change while mkfs.erofs runs, as with any
+ * other source tree.
+ */
+static int erofs_uapi16_check_pack(struct erofs_uapi16_state *st, int fd,
+				   const struct stat *stbuf,
+				   const struct erofs_uapi16_data *d,
+				   u64 size, const char *file)
+{
+	struct erofs_uapi16_pack key = {
+		.dev = stbuf->st_dev,
+		.ino = stbuf->st_ino,
+		.offset = d->stored_offset,
+		.size = size,
+	}, *pack;
+	uapi16_sha256_digest_t digest;
+	int ret;
+
+	memcpy(key.sha256, d->stored_sha256, sizeof(key.sha256));
+	if (tfind(&key, &st->packs, erofs_uapi16_cmp_pack))
+		return 0;
+	ret = erofs_uapi16_hash(st, fd, d->stored_offset, size, &digest);
+	if (ret)
+		return ret;
+	if (memcmp(digest.bytes, d->stored_sha256, sizeof(digest.bytes)))
+		return -EBADMSG;
+	erofs_dbg("checked %llu bytes of %s as a whole",
+		  (unsigned long long)size, erofs_uapi16_esc(file));
+	pack = malloc(sizeof(*pack));
+	if (!pack)
+		return -ENOMEM;
+	*pack = key;
+	if (!tsearch(pack, &st->packs, erofs_uapi16_cmp_pack)) {
+		free(pack);
+		return -ENOMEM;
+	}
+	return 0;
+}
+
+/*
+ * Opens the file that holds the data of `inode`, and checks the data as the
+ * plan of its source says.  The data starts at `*fpos` in the file.  It is
+ * read again through the returned descriptor when it is written, so the
+ * check holds unless someone writes to that file during the build.  A
+ * pack is checked once, for the first file that takes data from it.
+ */
+static int erofs_uapi16_open_data(struct erofs_inode_datasrc *src,
+				  struct erofs_inode *inode, u64 *fpos)
+{
+	struct erofs_uapi16_data *d =
+		container_of(src, struct erofs_uapi16_data, src);
+	const char *file = d->flags & EROFS_UAPI16_OWN_NAME ?
+				inode->i_srcpath : d->file;
+	struct erofs_uapi16_state *st = d->st;
+	uapi16_sha256_digest_t digest;
+	const char *problem;
+	u64 stored_size;
+	struct stat stbuf;
+	bool whole, hashed;
+	int fd, ret;
+
+	fd = erofs_uapi16_openat(st, file, EROFS_UAPI16_READ_FLAGS);
+	if (fd < 0) {
+		erofs_err("failed to open %s for %s: %s",
+			  erofs_uapi16_esc(file),
+			  erofs_uapi16_esc(inode->i_srcpath),
+			  erofs_strerror(fd));
+		return fd;
+	}
+	if (fstat(fd, &stbuf)) {
+		ret = -errno;
+		goto err;
+	}
+	problem = erofs_uapi16_check_file(&stbuf, d, inode->i_size);
+	if (problem) {
+		erofs_err("%s for %s %s", erofs_uapi16_esc(file),
+			  erofs_uapi16_esc(inode->i_srcpath), problem);
+		ret = -EBADMSG;
+		goto err_close;
+	}
+
+	stored_size = d->flags & EROFS_UAPI16_STORED_SIZE ?
+			d->stored_size : stbuf.st_size - d->stored_offset;
+	/* where the plan reads just the data, one hash covers both */
+	whole = d->stored_offset == d->offset && stored_size == inode->i_size;
+	hashed = false;
+	if (d->flags & EROFS_UAPI16_STORED_SHA256) {
+		if (whole) {
+			ret = erofs_uapi16_hash(st, fd, d->offset,
+						inode->i_size, &digest);
+			if (!ret && memcmp(digest.bytes, d->stored_sha256,
+					   sizeof(digest.bytes)))
+				ret = -EBADMSG;
+			hashed = true;
+		} else {
+			ret = erofs_uapi16_check_pack(st, fd, &stbuf, d,
+						      stored_size, file);
+		}
+		if (ret)
+			goto err;
+	}
+	if (d->flags & EROFS_UAPI16_DATA_SHA256) {
+		ret = 0;
+		if (!hashed)
+			ret = erofs_uapi16_hash(st, fd, d->offset,
+						inode->i_size, &digest);
+		if (!ret && memcmp(digest.bytes, d->data_sha256,
+				   sizeof(digest.bytes)))
+			ret = -EBADMSG;
+		if (ret)
+			goto err;
+	}
+	*fpos = d->offset;
+	return fd;
+
+err:
+	if (ret == -EBADMSG)
+		erofs_err("%s for %s does not have the data the manifest says",
+			  erofs_uapi16_esc(file),
+			  erofs_uapi16_esc(inode->i_srcpath));
+	else
+		erofs_err("failed to check %s for %s: %s",
+			  erofs_uapi16_esc(file),
+			  erofs_uapi16_esc(inode->i_srcpath),
+			  erofs_strerror(ret));
+err_close:
+	close(fd);
+	return ret;
+}
+
+static void erofs_uapi16_release_data(struct erofs_inode_datasrc *src)
+{
+	free(container_of(src, struct erofs_uapi16_data, src));
+}
+
+static const struct erofs_inode_datasrc_ops erofs_uapi16_data_ops = {
+	.open = erofs_uapi16_open_data,
+	.release = erofs_uapi16_release_data,
+};
+
+static int erofs_uapi16_write_diskbuf(struct erofs_inode *inode,
+				      const char *data, u64 len)
+{
+	struct erofs_diskbuf *db;
+	int fd, ret = 0;
+	ssize_t n;
+	u64 off;
+
+	db = calloc(1, sizeof(*db));
+	if (!db)
+		return -ENOMEM;
+	fd = erofs_diskbuf_reserve(db, 0, &off);
+	if (fd < 0) {
+		free(db);
+		return -EBADF;
+	}
+	inode->i_diskbuf = db;
+	inode->datasource = EROFS_INODE_DATA_SOURCE_DISKBUF;
+	while (len) {
+		n = pwrite(fd, data, min_t(u64, len, SSIZE_MAX), off);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0) {
+			ret = n < 0 ? -errno : -EIO;
+			break;
+		}
+		data += n;
+		off += n;
+		len -= n;
+	}
+	erofs_diskbuf_commit(db, inode->i_size);
+	return ret;
+}
+
+/* Takes the data of a regular file from a literal of the manifest. */
+static int erofs_uapi16_take_literal(struct erofs_inode *inode,
+				     const char *name,
+				     const uapi16_source_t *s,
+				     bool has_size, u64 size)
+{
+	/*
+	 * The reader has checked the literal against the hashes.  As it has no
+	 * encoding, the data is the stored_size bytes at stored_offset, which
+	 * the library guarantees to lie inside the literal.
+	 */
+	if (!(s->mask & UAPI16_SOURCE_HAS_STORED_SIZE) ||
+	    (has_size && size != s->stored_size)) {
+		erofs_err("%s: the literal does not hold the data",
+			  erofs_uapi16_esc(name));
+		return -EBADMSG;
+	}
+	inode->i_size = s->stored_size;
+	if (!inode->i_size)
+		return 0;
+	return erofs_uapi16_write_diskbuf(inode,
+				(const char *)s->literal + s->stored_offset,
+				inode->i_size);
+}
+
+/*
+ * Takes the data of a regular file from the file source `s`, where the file
+ * is below the data directory and long enough.  Returns 1 where it is not,
+ * so that the next source is tried.
+ */
+static int erofs_uapi16_take_file(struct erofs_uapi16_ctx *ctx,
+				  struct erofs_inode *inode, const char *name,
+				  const uapi16_source_t *s, bool has_size,
+				  u64 size)
+{
+	bool own = !strcmp(s->file, name);
+	size_t len = own ? 0 : strlen(s->file) + 1;
+	struct erofs_uapi16_data *d;
+	const char *problem;
+	struct stat st;
+	u64 end, fpos;
+	int fd, ret;
+
+	if (has_size && (s->mask & UAPI16_SOURCE_HAS_DATA_SIZE) &&
+	    s->data_size != size) {
+		erofs_err("%s: source %zu is of another size",
+			  erofs_uapi16_esc(name), s->index);
+		return -EBADMSG;
+	}
+	/*
+	 * A file that can't be opened for reading falls back to the next
+	 * source, as one that is missing does.
+	 */
+	fd = erofs_uapi16_openat(ctx->st, s->file, EROFS_UAPI16_READ_FLAGS);
+	if (fd < 0) {
+		snprintf(ctx->why, sizeof(ctx->why), "cannot open %s: %s",
+			 erofs_uapi16_esc(s->file), erofs_strerror(fd));
+		ctx->why_err = fd;
+		return 1;
+	}
+	ret = fstat(fd, &st) ? -errno : 0;
+	close(fd);
+	if (ret) {
+		snprintf(ctx->why, sizeof(ctx->why), "cannot stat %s: %s",
+			 erofs_uapi16_esc(s->file), erofs_strerror(ret));
+		ctx->why_err = ret;
+		return 1;
+	}
+
+	d = calloc(1, sizeof(*d) + len);
+	if (!d)
+		return -ENOMEM;
+	d->src.ops = &erofs_uapi16_data_ops;
+	d->st = ctx->st;
+	d->offset = s->offset;
+	d->stored_offset = s->stored_offset;
+	if (s->mask & UAPI16_SOURCE_HAS_STORED_SIZE) {
+		d->stored_size = s->stored_size;
+		d->flags |= EROFS_UAPI16_STORED_SIZE;
+	}
+	if (s->mask & UAPI16_SOURCE_HAS_ORIGINAL_SIZE) {
+		d->file_size = s->original_size;
+		d->flags |= EROFS_UAPI16_FILE_SIZE;
+	}
+	if (s->mask & UAPI16_SOURCE_HAS_STORED_SHA256) {
+		memcpy(d->stored_sha256, s->stored_sha256.bytes,
+		       sizeof(d->stored_sha256));
+		d->flags |= EROFS_UAPI16_STORED_SHA256;
+	}
+	if (s->mask & UAPI16_SOURCE_HAS_DATA_SHA256) {
+		memcpy(d->data_sha256, s->data_sha256.bytes,
+		       sizeof(d->data_sha256));
+		d->flags |= EROFS_UAPI16_DATA_SHA256;
+	}
+	if (own)
+		d->flags |= EROFS_UAPI16_OWN_NAME;
+	else
+		memcpy(d->file, s->file, len);
+
+	/* Without a size the data reaches to the end of what is read. */
+	if (!has_size) {
+		if (s->mask & UAPI16_SOURCE_HAS_DATA_SIZE) {
+			size = s->data_size;
+		} else {
+			end = st.st_size;
+			if (s->mask & UAPI16_SOURCE_HAS_STORED_SIZE)
+				end = min_t(u64, end,
+					    s->stored_offset + s->stored_size);
+			size = end > s->offset ? end - s->offset : 0;
+		}
+	}
+	problem = erofs_uapi16_check_file(&st, d, size);
+	if (problem) {
+		snprintf(ctx->why, sizeof(ctx->why), "%s %s",
+			 erofs_uapi16_esc(s->file), problem);
+		ctx->why_err = -EBADMSG;
+		free(d);
+		return 1;
+	}
+	inode->i_size = size;
+	inode->i_datasrc = &d->src;
+	inode->datasource = EROFS_INODE_DATA_SOURCE_IMPORTER;
+	if (size) {
+		/* the plan of a source that no hash covers checks nothing */
+		if (!(d->flags & (EROFS_UAPI16_STORED_SHA256 |
+				  EROFS_UAPI16_DATA_SHA256)))
+			ctx->unchecked++;
+		return 0;
+	}
+
+	/*
+	 * Nothing reads the data of an empty file when it is written, so it is
+	 * checked now: without a size, the file can come out empty where the
+	 * manifest has the hash of more data.
+	 */
+	fd = erofs_uapi16_open_data(&d->src, inode, &fpos);
+	if (fd < 0)
+		return fd;
+	close(fd);
+	free(d);
+	inode->i_datasrc = NULL;
+	inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
+	return 0;
+}
+
+/* Takes the data of a regular file from the first source that can be taken. */
+static int erofs_uapi16_load_data(struct erofs_uapi16_ctx *ctx,
+				  struct erofs_inode *inode,
+				  const uapi16_file_object *o,
+				  const char *name)
+{
+	static const uapi16_accept_flags_t kinds[] = {
+		UAPI16_ACCEPT_LITERAL, UAPI16_ACCEPT_FILE,
+	};
+	uapi16_refused_t refused = UAPI16_REFUSED_NONE;
+	uapi16_accept_flags_t accept;
+	uapi16_source_t s;
+	bool has_size;
+	unsigned int i;
+	size_t cursor;
+	u64 size;
+	int ret;
+
+	has_size = uapi16_file_object_size(o, &size) >= 0;
+	if (has_size && !size)
+		return 0;
+
+	ctx->why[0] = '\0';
+	ctx->why_err = 0;
+	for (i = 0; i < ARRAY_SIZE(kinds); ++i) {
+		accept = kinds[i] | EROFS_UAPI16_JUDGE;
+		cursor = 0;
+		while ((ret = uapi16_file_object_next_source(o, accept, &cursor,
+							     &s, sizeof(s))) > 0) {
+			if (s.refused != UAPI16_REFUSED_NONE) {
+				erofs_dbg("%s: source %zu is refused: %s",
+					  erofs_uapi16_esc(name), s.index,
+					  uapi16_refused_name(s.refused));
+				refused = s.refused;
+				continue;
+			}
+			if (s.kind == UAPI16_SOURCE_KIND_LITERAL)
+				return erofs_uapi16_take_literal(inode, name,
+							&s, has_size, size);
+			ret = erofs_uapi16_take_file(ctx, inode, name, &s,
+						     has_size, size);
+			if (ret <= 0)
+				return ret;
+			erofs_dbg("%s: source %zu: %s",
+				  erofs_uapi16_esc(name), s.index, ctx->why);
+		}
+		if (ret < 0)
+			return ret;
+	}
+
+	if (ctx->why[0]) {
+		erofs_err("%s: no source to take the data from: %s",
+			  erofs_uapi16_esc(name), ctx->why);
+		return ctx->why_err;
+	}
+	if (refused != UAPI16_REFUSED_NONE)
+		erofs_err("%s: no source to take the data from: the last one is refused: %s",
+			  erofs_uapi16_esc(name),
+			  uapi16_refused_name(refused));
+	else
+		erofs_err("%s: no source to take the data from: mkfs.erofs takes files below the data directory and literals",
+			  erofs_uapi16_esc(name));
+	return -EOPNOTSUPP;
+}
+
+static int erofs_uapi16_load_symlink(struct erofs_inode *inode,
+				     const uapi16_file_object *o,
+				     const char *name)
+{
+	const void *target;
+	size_t size;
+	int ret;
+
+	ret = uapi16_file_object_symlink_target(o, &target, &size);
+	if (ret == -ENODATA) {
+		erofs_err("%s: mkfs.erofs only takes symbolic link targets that the manifest carries as they are",
+			  erofs_uapi16_esc(name));
+		return -EOPNOTSUPP;
+	}
+	if (ret < 0)
+		return ret;
+	if (!size || size >= PATH_MAX || memchr(target, '\0', size)) {
+		erofs_err("%s: invalid symbolic link target",
+			  erofs_uapi16_esc(name));
+		return -EINVAL;
+	}
+	inode->i_link = malloc(size + 1);
+	if (!inode->i_link)
+		return -ENOMEM;
+	memcpy(inode->i_link, target, size);
+	inode->i_link[size] = '\0';
+	inode->i_size = size;
+	return 0;
+}
+
+static int erofs_uapi16_load_device(struct erofs_inode *inode,
+				    const uapi16_file_object *o,
+				    const char *name)
+{
+	u64 major, minor;
+
+	if (uapi16_file_object_major(o, &major) < 0 ||
+	    uapi16_file_object_minor(o, &minor) < 0) {
+		erofs_err("%s: the manifest has no device numbers",
+			  erofs_uapi16_esc(name));
+		return -EOPNOTSUPP;
+	}
+	/* what the 32 bits of an erofs device number hold */
+	if (major > 0xfff || minor > 0xfffff) {
+		erofs_err("%s: device number %llu:%llu is too large",
+			  erofs_uapi16_esc(name), (unsigned long long)major,
+			  (unsigned long long)minor);
+		return -EOVERFLOW;
+	}
+	inode->u.i_rdev = erofs_new_encode_dev(makedev(major, minor));
+	return 0;
+}
+
+/* Fills in what all types of files have from the file object `o`. */
+static int erofs_uapi16_fill(struct erofs_uapi16_ctx *ctx,
+			     struct erofs_inode *inode,
+			     const uapi16_file_object *o, u32 type,
+			     const char *name)
+{
+	struct erofs_importer *im = ctx->im;
+	struct erofs_sb_info *sbi = im->sbi;
+	u32 mode, uid = 0, gid = 0;
+	uapi16_read_only_t read_only;
+	erofs_os_stat_t st = {};
+	uapi16_xattr_t xattr;
+	u64 mtime;
+	const char *owner;
+	size_t i, count;
+	int ret;
+
+	if (uapi16_file_object_mode(o, &mode) < 0) {
+		mode = type == S_IFDIR ? 0755 : type == S_IFLNK ? 0777 : 0644;
+		/*
+		 * readOnly stands for the w bits of a regular file, and says
+		 * nothing about the mode of the other types.
+		 */
+		if (type == S_IFREG &&
+		    uapi16_file_object_read_only(o, &read_only) >= 0 &&
+		    read_only == UAPI16_READ_ONLY_YES)
+			mode &= ~0222;
+	}
+	/* erofs keeps no names of owners, only IDs */
+	if (uapi16_file_object_uid(o, &uid) < 0 &&
+	    uapi16_file_object_user_name(o, &owner) >= 0) {
+		erofs_err("%s: the manifest has the user %s but no user ID",
+			  erofs_uapi16_esc(name), erofs_uapi16_esc(owner));
+		return -EOPNOTSUPP;
+	}
+	if (uapi16_file_object_gid(o, &gid) < 0 &&
+	    uapi16_file_object_group_name(o, &owner) >= 0) {
+		erofs_err("%s: the manifest has the group %s but no group ID",
+			  erofs_uapi16_esc(name), erofs_uapi16_esc(owner));
+		return -EOPNOTSUPP;
+	}
+	st.st_mode = type | mode;
+	st.st_uid = uid;
+	st.st_gid = gid;
+	if (uapi16_file_object_mtime_nsec(o, &mtime) >= 0) {
+		st.st_mtime = mtime / 1000000000;
+		ST_MTIM_NSEC_SET(&st, mtime % 1000000000);
+	} else {
+		st.st_mtime = sbi->epoch + sbi->build_time;
+		ST_MTIM_NSEC_SET(&st, sbi->fixed_nsec);
+	}
+	ret = __erofs_fill_inode(im, inode, &st, inode->i_srcpath);
+	if (ret)
+		return ret;
+	inode->i_mode = st.st_mode;
+
+	if (im->params->no_xattrs ||
+	    uapi16_file_object_user_xattrs(o, &count) < 0)
+		return 0;
+	for (i = 0; i < count; ++i) {
+		ret = uapi16_file_object_user_xattr(o, i, &xattr);
+		if (ret < 0)
+			return ret;
+		/* what the kernel takes, and what an erofs entry holds */
+		if (strlen(xattr.name) > EROFS_UAPI16_XATTR_NAME_MAX ||
+		    xattr.size > UINT16_MAX) {
+			erofs_err("%s: an extended attribute has a name of %zu and a value of %zu bytes, more than erofs takes",
+				  erofs_uapi16_esc(name), strlen(xattr.name),
+				  xattr.size);
+			return -E2BIG;
+		}
+		ret = erofs_setxattr(inode, EROFS_XATTR_INDEX_USER, xattr.name,
+				     xattr.value, xattr.size);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int erofs_uapi16_cmp_name(const void *a, const void *b)
+{
+	return strcmp(*(const char * const *)a, *(const char * const *)b);
+}
+
+/*
+ * A manifest that declares no order can list a name twice in a directory
+ * without the reader finding it, so look for that once all the entries of
+ * the directory are there.
+ */
+static int erofs_uapi16_check_unique(struct erofs_uapi16_dir *dir)
+{
+	struct erofs_dentry *d;
+	unsigned int n = 0, i;
+	const char **names;
+	int ret = 0;
+
+	list_for_each_entry(d, &dir->inode->i_subdirs, d_child)
+		++n;
+	if (n < 2)
+		return 0;
+	names = malloc(n * sizeof(*names));
+	if (!names)
+		return -ENOMEM;
+	i = 0;
+	list_for_each_entry(d, &dir->inode->i_subdirs, d_child)
+		names[i++] = d->name;
+	qsort(names, n, sizeof(*names), erofs_uapi16_cmp_name);
+	for (i = 1; i < n; ++i) {
+		if (!strcmp(names[i - 1], names[i])) {
+			erofs_err("%s%s%s is listed twice",
+				  erofs_uapi16_esc(dir->name),
+				  dir->len ? "/" : "",
+				  erofs_uapi16_esc(names[i]));
+			ret = -EEXIST;
+			break;
+		}
+	}
+	free(names);
+	return ret;
+}
+
+static int erofs_uapi16_pop_dir(struct erofs_uapi16_ctx *ctx)
+{
+	struct erofs_uapi16_dir *dir = &ctx->dirs[--ctx->ndirs];
+	int ret = 0;
+
+	if (!ctx->ordered)
+		ret = erofs_uapi16_check_unique(dir);
+	free(dir->name);
+	return ret;
+}
+
+static int erofs_uapi16_push_dir(struct erofs_uapi16_ctx *ctx,
+				 struct erofs_inode *inode, const char *name)
+{
+	struct erofs_uapi16_dir *dir;
+
+	if (ctx->ndirs == ctx->maxdirs) {
+		unsigned int max = ctx->maxdirs ? ctx->maxdirs * 2 : 16;
+
+		dir = realloc(ctx->dirs, max * sizeof(*dir));
+		if (!dir)
+			return -ENOMEM;
+		ctx->dirs = dir;
+		ctx->maxdirs = max;
+	}
+	dir = &ctx->dirs[ctx->ndirs];
+	dir->name = strdup(name);
+	if (!dir->name)
+		return -ENOMEM;
+	dir->len = strlen(name);
+	dir->inode = inode;
+	++ctx->ndirs;
+	return 0;
+}
+
+/*
+ * Finds the directory the file `name` is in.  A manifest lists the files
+ * below a directory right after it, so it is one of those still open.
+ */
+static struct erofs_inode *erofs_uapi16_parent(struct erofs_uapi16_ctx *ctx,
+					       const char *name,
+					       const char **base)
+{
+	const char *slash = strrchr(name, '/');
+	size_t len = slash ? slash - name : 0;
+	struct erofs_uapi16_dir *dir;
+	int ret;
+
+	*base = slash ? slash + 1 : name;
+	for (;;) {
+		dir = &ctx->dirs[ctx->ndirs - 1];
+		if (!dir->len || (dir->len < len + 1 && name[dir->len] == '/' &&
+				  !memcmp(dir->name, name, dir->len)))
+			break;
+		ret = erofs_uapi16_pop_dir(ctx);
+		if (ret)
+			return ERR_PTR(ret);
+	}
+	if (dir->len != len) {
+		erofs_err("%s does not come right after its directory",
+			  erofs_uapi16_esc(name));
+		return ERR_PTR(-EINVAL);
+	}
+	return dir->inode;
+}
+
+static void erofs_uapi16_put_ident(struct erofs_uapi16_ident *id)
+{
+	free(id->user);
+	free(id->group);
+}
+
+/* Hashes the extended attributes of `o`, names and values, into `out`. */
+static int erofs_uapi16_hash_xattrs(const uapi16_file_object *o, u8 *out)
+{
+	uapi16_sha256_context *sha256 = NULL;
+	uapi16_sha256_digest_t digest;
+	uapi16_xattr_t xattr;
+	size_t i, count;
+	u8 has;
+	u64 n;
+	int ret;
+
+	ret = uapi16_sha256_context_new(&sha256);
+	if (ret < 0)
+		return ret;
+	/* an object that says nothing about them differs from one without */
+	has = uapi16_file_object_user_xattrs(o, &count) >= 0;
+	ret = uapi16_sha256_context_update(sha256, &has, sizeof(has));
+	for (i = 0; has && ret >= 0 && i < count; ++i) {
+		ret = uapi16_file_object_user_xattr(o, i, &xattr);
+		if (ret < 0)
+			break;
+		n = xattr.size;
+		ret = uapi16_sha256_context_update(sha256, xattr.name,
+						   strlen(xattr.name) + 1);
+		if (ret >= 0)
+			ret = uapi16_sha256_context_update(sha256, &n,
+							   sizeof(n));
+		if (ret >= 0)
+			ret = uapi16_sha256_context_update(sha256, xattr.value,
+							   xattr.size);
+	}
+	if (ret >= 0)
+		ret = uapi16_sha256_context_finish(sha256, &digest);
+	uapi16_sha256_context_free(sha256);
+	if (ret < 0)
+		return ret;
+	memcpy(out, digest.bytes, sizeof(digest.bytes));
+	return 0;
+}
+
+static int erofs_uapi16_get_ident(const uapi16_file_object *o, u32 type,
+				  struct erofs_uapi16_ident *id)
+{
+	uapi16_sha256_digest_t digest;
+	uapi16_read_only_t read_only;
+	const char *owner;
+	int ret;
+
+	memset(id, 0, sizeof(*id));
+	id->type = type;
+	if (uapi16_file_object_mode(o, &id->mode) >= 0)
+		id->has |= EROFS_UAPI16_HAS_MODE;
+	if (uapi16_file_object_uid(o, &id->uid) >= 0)
+		id->has |= EROFS_UAPI16_HAS_UID;
+	if (uapi16_file_object_gid(o, &id->gid) >= 0)
+		id->has |= EROFS_UAPI16_HAS_GID;
+	if (uapi16_file_object_mtime_nsec(o, &id->mtime) >= 0)
+		id->has |= EROFS_UAPI16_HAS_MTIME;
+	if (uapi16_file_object_size(o, &id->size) >= 0)
+		id->has |= EROFS_UAPI16_HAS_SIZE;
+	if (uapi16_file_object_sha256(o, &digest) >= 0) {
+		memcpy(id->sha256, digest.bytes, sizeof(id->sha256));
+		id->has |= EROFS_UAPI16_HAS_SHA256;
+	}
+	if (uapi16_file_object_major(o, &id->major) >= 0)
+		id->has |= EROFS_UAPI16_HAS_MAJOR;
+	if (uapi16_file_object_minor(o, &id->minor) >= 0)
+		id->has |= EROFS_UAPI16_HAS_MINOR;
+	ret = uapi16_file_object_inode_flags(o, &id->iflags);
+	if (ret >= 0)
+		ret = uapi16_file_object_dos_attributes(o, &id->dos);
+	if (ret < 0)
+		return ret;
+	id->read_only = uapi16_file_object_read_only(o, &read_only) >= 0 &&
+			read_only == UAPI16_READ_ONLY_YES;
+
+	if (uapi16_file_object_user_name(o, &owner) >= 0) {
+		id->user = strdup(owner);
+		if (!id->user)
+			return -ENOMEM;
+	}
+	if (uapi16_file_object_group_name(o, &owner) >= 0) {
+		id->group = strdup(owner);
+		if (!id->group) {
+			ret = -ENOMEM;
+			goto err;
+		}
+	}
+	ret = erofs_uapi16_hash_xattrs(o, id->xattrs);
+	if (!ret)
+		return 0;
+err:
+	erofs_uapi16_put_ident(id);
+	return ret;
+}
+
+/* Whether `a` and `b` agree on the field `bit`, whose values are x and y. */
+static bool erofs_uapi16_same(const struct erofs_uapi16_ident *a,
+			      const struct erofs_uapi16_ident *b,
+			      unsigned int bit, u64 x, u64 y)
+{
+	if ((a->has ^ b->has) & bit)
+		return false;
+	return !(a->has & bit) || x == y;
+}
+
+/* The flag fields of a manifest, by their bits. */
+struct erofs_uapi16_flag {
+	u64 bit;
+	const char *name;
+};
+
+static const struct erofs_uapi16_flag erofs_uapi16_iflags[] = {
+	{ FS_APPEND_FL, "flagAppendOnly" },
+	{ FS_IMMUTABLE_FL, "flagImmutable" },
+	{ FS_NOATIME_FL, "flagNoAtime" },
+	{ FS_NOCOW_FL, "flagNoCow" },
+	{ FS_NODUMP_FL, "flagNoDump" },
+};
+
+/* the bits of the DOS attributes in a directory entry of FAT */
+static const struct erofs_uapi16_flag erofs_uapi16_dos_flags[] = {
+	{ 0x02, "flagHidden" },
+	{ 0x04, "flagSystem" },
+	{ 0x20, "flagArchive" },
+};
+
+/* Names the first flag that `a` and `b` don't agree on, or NULL. */
+static const char *erofs_uapi16_flags_diff(const uapi16_flags_t *a,
+					   const uapi16_flags_t *b,
+					   const struct erofs_uapi16_flag *f,
+					   unsigned int n, const char *other)
+{
+	u64 diff = (a->stated ^ b->stated) |
+		   ((a->set ^ b->set) & a->stated & b->stated);
+	unsigned int i;
+
+	if (!diff)
+		return NULL;
+	for (i = 0; i < n; ++i)
+		if (diff & f[i].bit)
+			return f[i].name;
+	return other;
+}
+
+static bool erofs_uapi16_same_name(const char *x, const char *y)
+{
+	if (!x || !y)
+		return x == y;
+	return !strcmp(x, y);
+}
+
+/* Names the first field that `a` and `b` don't agree on, or NULL. */
+static const char *erofs_uapi16_ident_diff(const struct erofs_uapi16_ident *a,
+					   const struct erofs_uapi16_ident *b)
+{
+	const char *what;
+
+	if (a->type != b->type)
+		return "type";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_MODE, a->mode, b->mode))
+		return "mode";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_UID, a->uid, b->uid))
+		return "uid";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_GID, a->gid, b->gid))
+		return "gid";
+	if (!erofs_uapi16_same_name(a->user, b->user))
+		return "userName";
+	if (!erofs_uapi16_same_name(a->group, b->group))
+		return "groupName";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_MTIME,
+			       a->mtime, b->mtime))
+		return "mTimeNSec";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_SIZE, a->size, b->size))
+		return "size";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_SHA256, 0, 0) ||
+	    memcmp(a->sha256, b->sha256, sizeof(a->sha256)))
+		return "sha256";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_MAJOR,
+			       a->major, b->major))
+		return "major";
+	if (!erofs_uapi16_same(a, b, EROFS_UAPI16_HAS_MINOR,
+			       a->minor, b->minor))
+		return "minor";
+	what = erofs_uapi16_flags_diff(&a->iflags, &b->iflags,
+				       erofs_uapi16_iflags,
+				       ARRAY_SIZE(erofs_uapi16_iflags),
+				       "flags");
+	if (what)
+		return what;
+	what = erofs_uapi16_flags_diff(&a->dos, &b->dos, erofs_uapi16_dos_flags,
+				       ARRAY_SIZE(erofs_uapi16_dos_flags),
+				       "DOS attributes");
+	if (what)
+		return what;
+	/* readOnly gives a regular file without a mode its mode */
+	if (a->type == S_IFREG && !(a->has & EROFS_UAPI16_HAS_MODE) &&
+	    a->read_only != b->read_only)
+		return "readOnly";
+	if (memcmp(a->xattrs, b->xattrs, sizeof(a->xattrs)))
+		return "extendedAttributes";
+	return NULL;
+}
+
+static void erofs_uapi16_free_link(void *p)
+{
+	struct erofs_uapi16_link *link = p;
+
+	erofs_uapi16_put_ident(&link->id);
+	free(link);
+}
+
+static int erofs_uapi16_cmp_link(const void *a, const void *b)
+{
+	const struct erofs_uapi16_link *x = a, *y = b;
+
+	return x->token < y->token ? -1 : x->token > y->token;
+}
+
+/*
+ * Adds `name`, a later name of the file whose first name is `first`, once
+ * it says the same about the file.  Returns 1 where the name is to be a
+ * file of its own instead, as --hard-dereference asks.
+ */
+static int erofs_uapi16_add_name(struct erofs_uapi16_ctx *ctx,
+				 const struct erofs_uapi16_link *first,
+				 const struct erofs_uapi16_ident *id,
+				 struct erofs_inode *parent,
+				 const char *name, const char *base)
+{
+	struct erofs_inode *inode = first->inode;
+	const char *what;
+	struct erofs_dentry *d;
+
+	what = erofs_uapi16_ident_diff(&first->id, id);
+	if (what) {
+		erofs_err("%s and %s share an inodeToken but not their %s",
+			  erofs_uapi16_esc(inode->i_srcpath),
+			  erofs_uapi16_esc(name), what);
+		return -EINVAL;
+	}
+	if (ctx->im->params->hard_dereference)
+		return 1;
+	if (inode->i_nlink == UINT32_MAX)
+		return -EOVERFLOW;
+	d = erofs_d_alloc(parent, base);
+	if (IS_ERR(d))
+		return PTR_ERR(d);
+	d->inode = erofs_igrab(inode);
+	d->type = erofs_mode_to_ftype(inode->i_mode);
+	++inode->i_nlink;
+	/* overlayfs links its whiteouts to one inode */
+	if (erofs_inode_is_whiteout(inode))
+		parent->whiteouts = true;
+	return 0;
+}
+
+static int erofs_uapi16_load_object(struct erofs_uapi16_ctx *ctx,
+				    const uapi16_file_object *o)
+{
+	struct erofs_uapi16_link key, *link = NULL, **found;
+	struct erofs_inode *parent, *inode;
+	struct erofs_dentry *d;
+	const char *name, *base;
+	size_t count;
+	u32 type;
+	int ret;
+
+	ret = uapi16_file_object_name(o, &name);
+	if (ret >= 0)
+		ret = uapi16_file_object_type(o, &type);
+	if (ret < 0)
+		return ret;
+	parent = erofs_uapi16_parent(ctx, name, &base);
+	if (IS_ERR(parent))
+		return PTR_ERR(parent);
+	if (strlen(base) > EROFS_NAME_LEN) {
+		erofs_err("%s: the name is too long for erofs",
+			  erofs_uapi16_esc(name));
+		return -ENAMETOOLONG;
+	}
+
+	/* -ENODATA says that the file has no other name */
+	if (type != S_IFDIR &&
+	    uapi16_file_object_inode_token(o, &key.token) >= 0) {
+		ret = erofs_uapi16_get_ident(o, type, &key.id);
+		if (ret)
+			return ret;
+		found = tfind(&key, &ctx->links, erofs_uapi16_cmp_link);
+		if (found) {
+			/* a later name of a file that is there already */
+			ret = erofs_uapi16_add_name(ctx, *found, &key.id,
+						    parent, name, base);
+			erofs_uapi16_put_ident(&key.id);
+			if (ret <= 0)
+				return ret;
+		} else {
+			link = malloc(sizeof(*link));
+			if (!link) {
+				erofs_uapi16_put_ident(&key.id);
+				return -ENOMEM;
+			}
+			*link = key;
+		}
+	}
+
+	inode = erofs_new_inode(ctx->im->sbi);
+	if (IS_ERR(inode)) {
+		ret = PTR_ERR(inode);
+		goto err_link;
+	}
+	inode->i_parent = parent;
+	inode->i_nlink = 1;
+	inode->i_srcpath = strdup(name);
+	if (!inode->i_srcpath) {
+		ret = -ENOMEM;
+		goto err_inode;
+	}
+	ret = erofs_uapi16_fill(ctx, inode, o, type, name);
+	if (ret)
+		goto err_inode;
+
+	switch (type) {
+	case S_IFDIR:
+		/* a directory with contents is that of another manifest */
+		if (uapi16_file_object_contents(o, &count) >= 0 && count) {
+			erofs_err("%s: mkfs.erofs takes no sub-manifests",
+				  erofs_uapi16_esc(name));
+			ret = -EOPNOTSUPP;
+		}
+		inode->i_nlink = 2;
+		break;
+	case S_IFREG:
+		ret = erofs_uapi16_load_data(ctx, inode, o, name);
+		break;
+	case S_IFLNK:
+		ret = erofs_uapi16_load_symlink(inode, o, name);
+		break;
+	case S_IFCHR:
+	case S_IFBLK:
+		ret = erofs_uapi16_load_device(inode, o, name);
+		break;
+	case S_IFIFO:
+	case S_IFSOCK:
+		break;
+	default:
+		erofs_err("%s is of an unknown type %o",
+			  erofs_uapi16_esc(name), type);
+		ret = -EOPNOTSUPP;
+		break;
+	}
+	if (ret)
+		goto err_inode;
+
+	d = erofs_d_alloc(parent, base);
+	if (IS_ERR(d)) {
+		ret = PTR_ERR(d);
+		goto err_inode;
+	}
+	d->inode = inode;
+	d->type = erofs_mode_to_ftype(inode->i_mode);
+	if (S_ISDIR(inode->i_mode))
+		return erofs_uapi16_push_dir(ctx, inode, name);
+	/* a directory with whiteouts of overlayfs is marked, as for any source */
+	if (erofs_inode_is_whiteout(inode))
+		parent->whiteouts = true;
+	if (link) {
+		link->inode = inode;
+		if (!tsearch(link, &ctx->links, erofs_uapi16_cmp_link)) {
+			erofs_uapi16_free_link(link);
+			return -ENOMEM;
+		}
+	}
+	return 0;
+
+err_inode:
+	erofs_iput(inode);
+err_link:
+	if (link)
+		erofs_uapi16_free_link(link);
+	return ret;
+}
+
+/* Takes the fields of the root, and the identity of the file system. */
+static int erofs_uapi16_load_root(struct erofs_uapi16_ctx *ctx,
+				  const uapi16_file_object *root,
+				  const struct erofs_uapi16 *u,
+				  bool *derive_uuid)
+{
+	struct erofs_sb_info *sbi = ctx->im->sbi;
+	char uuidstr[37];
+	const char *label;
+	uapi16_uuid_t uuid;
+	int ret;
+
+	ret = erofs_uapi16_fill(ctx, ctx->im->root, root, S_IFDIR, "/");
+	if (ret)
+		return ret;
+
+	/*
+	 * A new file system gets fsUUID and fsLabel of the manifest, so -U
+	 * and -L can only say the same.
+	 */
+	if (uapi16_file_object_fs_uuid(root, &uuid) >= 0) {
+		if (u->random_uuid ||
+		    (u->fixed_uuid &&
+		     memcmp(sbi->uuid, uuid.bytes, sizeof(sbi->uuid)))) {
+			erofs_uuid_unparse_lower(uuid.bytes, uuidstr);
+			erofs_err("the file system gets fsUUID %s of the manifest, so -U can't set another UUID",
+				  uuidstr);
+			return -EINVAL;
+		}
+		memcpy(sbi->uuid, uuid.bytes, sizeof(sbi->uuid));
+	} else if (!u->fixed_uuid && !u->random_uuid) {
+		*derive_uuid = true;
+	}
+
+	if (uapi16_file_object_fs_label(root, &label) >= 0) {
+		size_t len = strlen(label);
+
+		/* a label that fills volume_name needs no NUL */
+		if (len > sizeof(sbi->volume_name)) {
+			erofs_err("fsLabel of the manifest is %zu bytes, longer than erofs takes",
+				  len);
+			return -ENAMETOOLONG;
+		}
+		if (!u->fixed_label) {
+			memset(sbi->volume_name, 0, sizeof(sbi->volume_name));
+			memcpy(sbi->volume_name, label, len);
+		} else if (strncmp(sbi->volume_name, label,
+				   sizeof(sbi->volume_name))) {
+			/*
+			 * A manifest that lists fs-label without fsLabel says
+			 * that the file system has no label, and the reader
+			 * hands that out as "".
+			 */
+			if (*label)
+				erofs_err("the file system gets fsLabel %s of the manifest, so -L can't set another label",
+					  erofs_uapi16_esc(label));
+			else
+				erofs_err("the manifest gives the file system no label, so -L can't set one");
+			return -EINVAL;
+		}
+	}
+	return 0;
+}
+
+/* Feeds the signed part of the manifest to the hash the UUID comes from. */
+static int erofs_uapi16_hash_signed_part(const void *data, size_t size,
+					 void *sha256)
+{
+	return uapi16_sha256_context_update(sha256, data, size);
+}
+
+int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
+{
+	struct erofs_uapi16_ctx ctx = { .im = im };
+	uapi16_sha256_context *sha256 = NULL;
+	struct erofs_uapi16_state *st;
+	const uapi16_file_object *root;
+	uapi16_file_object *o = NULL;
+	uapi16_reader *reader = NULL;
+	uapi16_sha256_digest_t digest;
+	struct erofs_sb_info *sbi = im->sbi;
+	uapi16_error *e = NULL;
+	bool derive_uuid = false;
+	uapi16_order_t order;
+	struct timespec ts;
+	int fd = -1, ret;
+
+	/* what the data of the files needs until erofs_uapi16_close() */
+	st = calloc(1, sizeof(*st));
+	if (!st)
+		return -ENOMEM;
+	st->datadir = -1;
+	u->state = st;
+	ctx.st = st;
+	st->buf = malloc(EROFS_UAPI16_BUFSIZE);
+	if (!st->buf)
+		return -ENOMEM;
+	st->datadir = open(im->params->source,
+			   O_PATH | O_DIRECTORY | O_CLOEXEC);
+	if (st->datadir < 0) {
+		ret = -errno;
+		erofs_err("failed to open %s: %s", im->params->source,
+			  erofs_strerror(ret));
+		return ret;
+	}
+	erofs_uapi16_probe_openat2(st);
+	/* the validity of the manifest and its files is judged at this time */
+	if (clock_gettime(CLOCK_REALTIME, &ts)) {
+		ret = -errno;
+		erofs_err("failed to get the time: %s", erofs_strerror(ret));
+		return ret;
+	}
+	ctx.now_usec = (u64)ts.tv_sec * 1000000 + ts.tv_nsec / 1000;
+
+	/*
+	 * Without fsUUID the UUID comes from the signed part of the manifest,
+	 * so that signing it again keeps the UUID.  Whether the manifest has
+	 * fsUUID is known once its root is read, so the signed part is hashed
+	 * in any case.
+	 */
+	ret = uapi16_sha256_context_new(&sha256);
+	if (ret < 0)
+		goto out;
+	fd = open(u->manifest, O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		ret = -errno;
+		erofs_err("failed to open UAPI.16 manifest %s: %s",
+			  u->manifest, erofs_strerror(ret));
+		goto out;
+	}
+	ret = uapi16_reader_open(fd, &reader, &e);
+	if (ret < 0)
+		goto out;
+	ret = uapi16_reader_set_signed_part_fn(reader,
+					       erofs_uapi16_hash_signed_part,
+					       sha256);
+	if (ret < 0)
+		goto out;
+	/* the root comes first */
+	ret = uapi16_reader_next(reader, &o, &e);
+	if (ret >= 0 && ret != UAPI16_READ_ROOT) {
+		erofs_err("unexpected %d from uapi16_reader_next()", ret);
+		ret = -EIO;
+	}
+	if (ret >= 0)
+		ret = uapi16_reader_root(reader, &root);
+	if (ret >= 0)
+		ret = uapi16_file_object_check_validity(root, ctx.now_usec, &e);
+	if (ret < 0)
+		goto out;
+	/* the reader checks the order a manifest declares */
+	ctx.ordered = uapi16_file_object_order(root, &order) >= 0 &&
+		      order == UAPI16_ORDER_CODEPOINT;
+
+	ret = erofs_uapi16_load_root(&ctx, root, u, &derive_uuid);
+	if (ret)
+		goto out;
+	ret = erofs_uapi16_push_dir(&ctx, im->root, "");
+	if (ret)
+		goto out;
+
+	while ((ret = uapi16_reader_next(reader, &o, &e)) == UAPI16_READ_FILE) {
+		ret = uapi16_file_object_check_validity(o, ctx.now_usec, &e);
+		if (ret < 0)
+			break;
+		ret = erofs_uapi16_load_object(&ctx, o);
+		if (ret)
+			break;
+	}
+	/* mkfs.erofs verifies no signature, so pass over them */
+	if (ret == UAPI16_READ_SIGNATURES_BEGIN)
+		ret = uapi16_reader_next(reader, &o, &e);
+	if (ret < 0)
+		goto out;
+	if (ret != UAPI16_READ_END) {
+		erofs_err("unexpected %d from uapi16_reader_next()", ret);
+		ret = -EIO;
+		goto out;
+	}
+
+	while (ctx.ndirs) {
+		ret = erofs_uapi16_pop_dir(&ctx);
+		if (ret)
+			goto out;
+	}
+	if (derive_uuid) {
+		ret = uapi16_sha256_context_finish(sha256, &digest);
+		if (ret < 0)
+			goto out;
+		memcpy(sbi->uuid, digest.bytes, sizeof(sbi->uuid));
+		/* an RFC 9562 UUID of version 8 */
+		sbi->uuid[6] = (sbi->uuid[6] & 0x0f) | 0x80;
+		sbi->uuid[8] = (sbi->uuid[8] & 0x3f) | 0x80;
+	}
+	if (ctx.unchecked)
+		erofs_warn("the manifest has no hash for the data of %u file%s, which go%s into the image unchecked",
+			   ctx.unchecked, ctx.unchecked == 1 ? "" : "s",
+			   ctx.unchecked == 1 ? "es" : "");
+	ret = 0;
+out:
+	if (e)
+		erofs_uapi16_lib_error(e);
+	while (ctx.ndirs)
+		free(ctx.dirs[--ctx.ndirs].name);
+	free(ctx.dirs);
+	tdestroy(ctx.links, erofs_uapi16_free_link);
+	uapi16_file_object_free(o);
+	uapi16_reader_free(reader);
+	if (fd >= 0)
+		close(fd);
+	uapi16_sha256_context_free(sha256);
+	return ret;
+}
+
+void erofs_uapi16_close(struct erofs_uapi16 *u)
+{
+	struct erofs_uapi16_state *st = u->state;
+
+	if (!st)
+		return;
+	if (st->datadir >= 0)
+		close(st->datadir);
+	tdestroy(st->packs, free);
+	free(st->buf);
+	free(st);
+	u->state = NULL;
+}

-- 
2.53.0


