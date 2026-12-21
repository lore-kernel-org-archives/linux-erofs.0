Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC196606A33E
	for <linux-erofs@archiver.kernel.org>; Mon, 21 Dec 2026 11:36:35 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtGS23hMDz2ybK;
	Mon, 21 Dec 2026 22:36:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.67
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797852994;
	cv=none; b=TohxWvtxgnuPwaq5WoGe2eXtJp2AAjoZ8vd6bH0PmM6YNmOg8SDBA72gPTi8xLX72PyYfwizgWGXicA3qucncdbHAz65f8CQP6AjDCoKJ/mkmA0LI7AH4rB75SYF6dmkdLBxy2eutqNHE+0ryLsaHG4T9DmA3FX1pl3H6dVqqUc405F2O0mUki9tZ8qVqQiTOnV7w+4h5+RBEZmUgCwhB9fxYK432FK3PG0G0Nnmixd+Uf7w+XlmNju6hCd0Hy6jtFxbHAGw44eLpOSJtO0GSsNyRK/BUsbLFjblnT7qnHpQ5Yn5Zwzsle1OeXBIJtH8Ty8M0+Qo6yjCU7Q3GjPILA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797852994; c=relaxed/relaxed;
	bh=f+ru0WxAtlPayPEUHMzbH9h83rycHoFej2XV6UbQpsk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Er50vKpyowzrd6GFeLan7SobYNMPdcJ7ZPlrQDArU2QJXjCL9t1EFzM38cncGrur0Njw7mOd0gIE1reOUY1UNuprOscH6z0OssBc4krA/w+4WtkDzeRnNWQ7ld/21e+gC00OG+1nA1f0w2WfPBX5Rqj3Z/EdACx9CW0ojqhWD25s6GLYFYmbo3LPkGZOl2W3gTUlU/U1eSsQeaUtvqqRmvVQGkL18jPzsO7UuCt39ya3lTmy82Umozx9NusDgSVSJfu1tY1wE/bgd/uvqTg6MIiTZs5aRCcnFeTDncYxovP9PkNtmWU7tnU2Fe9bI0/kN30I6j6uIm4r6/KnZkdxsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.67; helo=out28-67.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.67; helo=out28-67.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-67.mail.aliyun.com (out28-67.mail.aliyun.com [115.124.28.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtGS034Ybz2yR1
	for <linux-erofs@lists.ozlabs.org>; Mon, 21 Dec 2026 22:36:30 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07688095|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.274109-0.00176655-0.724124;FP=10034951562410346193|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kSvKYw9_1797852982;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kSvKYw9_1797852982 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 19:36:22 +0800
From: Chengyu Zhu <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH] erofs-utils: tar: restore holes in GNU PAX files
Date: Mon, 21 Dec 2026 19:36:22 +0800
Message-ID: <20261221113622.12113-1-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

Importing a non-OCI rootfs tarball with mkfs.erofs --tar=f can
silently corrupt sparse files. With GNU tar or libarchive PAX 1.0
input, a 32 MiB file with two 4 KiB extents becomes an 8704-byte
file under GNUSparseFile.<pid>/ while mkfs.erofs returns success.

Decode GNU PAX 0.0, 0.1 and 1.0 maps and reuse the EROFS chunk writer
to preserve holes. Reject missing or truncated sparse member headers.
Full OCI imports share this support. OCI tar-index imports reject
GNU PAX sparse entries.

Imports of GNU tar (0.0, 0.1, 1.0) and libarchive (1.0) archives
retain paths, contents and extents. Go's archive/tar reads the same
logical contents, and the ordinary TAR it writes imports correctly.

Link: https://www.gnu.org/software/tar/manual/html_node/Sparse-Formats.html
Assisted-by: Codex:gpt-6
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 include/erofs/internal.h |   1 +
 lib/blobchunk.c          |  21 ++-
 lib/inode.c              |   5 +
 lib/tar.c                | 316 ++++++++++++++++++++++++++++++++++++++-
 man/mkfs.erofs.1         |   3 +
 5 files changed, 332 insertions(+), 14 deletions(-)

diff --git a/include/erofs/internal.h b/include/erofs/internal.h
index 87c7b9a..df28cdd 100644
--- a/include/erofs/internal.h
+++ b/include/erofs/internal.h
@@ -273,6 +273,7 @@ struct erofs_inode {
 	/* OVL: non-merge dir that may contain whiteout entries */
 	bool whiteouts;
 	bool dot_omitted;
+	bool tar_sparse;
 
 	unsigned int xattr_isize;
 	unsigned int extent_isize;
diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 968a6a0..0b6ead8 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -471,12 +471,12 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 	struct erofs_sb_info *sbi = inode->sbi;
 	struct erofs_vfile vf = { .fd = fd };
 	unsigned int chunkbits = inode->u.chunkbits;
-	unsigned int count, unit;
+	unsigned int unit;
 	struct erofs_chunkitem *chunk, *lastch;
 	union erofs_chunk_index_slot *idx;
-	erofs_off_t pos, len, chunksize, interval_start;
+	erofs_off_t pos, len, chunksize, interval_start, count;
 	erofs_blk_t minextblks;
-	u8 *chunkdata;
+	u8 *chunkdata = NULL;
 	ssize_t ret;
 
 	/* if the file is fully sparsed, use one big chunk instead */
@@ -488,7 +488,7 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 	if (chunkbits - sbi->blkszbits > EROFS_CHUNK_FORMAT_BLKBITS_MASK)
 		chunkbits = EROFS_CHUNK_FORMAT_BLKBITS_MASK + sbi->blkszbits;
 	chunksize = 1ULL << chunkbits;
-	count = DIV_ROUND_UP(inode->i_size, chunksize);
+	count = (inode->i_size - 1) / chunksize + 1;
 
 	if (device_id)
 		inode->u.chunkformat |= EROFS_CHUNK_FORMAT_INDEXES;
@@ -497,9 +497,9 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 	else
 		unit = EROFS_BLOCK_MAP_ENTRY_SIZE;
 
-	chunkdata = malloc(chunksize);
-	if (!chunkdata)
-		return -ENOMEM;
+	if (count > min_t(u64, UINT_MAX, SSIZE_MAX) / unit ||
+	    count > SIZE_MAX / sizeof(*idx))
+		return -E2BIG;
 
 	inode->extent_isize = count * unit;
 	inode->chunkindexes = malloc(count * sizeof(*idx));
@@ -552,6 +552,13 @@ int erofs_blob_write_chunked_file(struct erofs_inode *inode, int fd,
 		}
 
 		len = min_t(u64, inode->i_size - pos, chunksize);
+		if (!chunkdata) {
+			chunkdata = malloc(len);
+			if (!chunkdata) {
+				ret = -ENOMEM;
+				goto err;
+			}
+		}
 		ret = erofs_io_read(&vf, chunkdata, len);
 		if (ret < 0)
 			goto err;
diff --git a/lib/inode.c b/lib/inode.c
index 8df1818..3766f5f 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -618,6 +618,9 @@ int erofs_write_file_from_buffer(struct erofs_inode *inode, char *buf)
 static bool erofs_file_is_compressible(struct erofs_importer *im,
 				       struct erofs_inode *inode)
 {
+	/* Sparse TAR entries use chunk indexes to represent their holes. */
+	if (inode->tar_sparse)
+		return false;
 	if (erofs_is_metabox_inode(inode) &&
 	    !im->params->pclusterblks_metabox)
 		return false;
@@ -705,6 +708,8 @@ static int erofs_write_unencoded_file(const struct erofs_importer *im,
 	char chunkbits = im->params->chunkszbits_def;
 	int device_id = im->params->ddev_id_def;
 
+	if (inode->tar_sparse && !chunkbits)
+		chunkbits = inode->sbi->blkszbits;
 	if (chunkbits &&
 	    inode->datasource != EROFS_INODE_DATA_SOURCE_REBUILD_BLOB) {
 		inode->u.chunkbits = chunkbits;
diff --git a/lib/tar.c b/lib/tar.c
index ddaa7f9..424aa12 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -478,9 +478,208 @@ static unsigned int url_decode(char *str, unsigned int len)
 	return d - str;
 }
 
-int tarerofs_parse_pax_header(struct erofs_iostream *ios,
-			      struct erofs_pax_header *eh, u32 size)
+struct tarerofs_sparse_extent {
+	u64 offset, length;
+};
+
+struct tarerofs_sparse {
+	struct tarerofs_sparse_extent *extents;
+	size_t count, capacity;
+	char *name;
+	u64 size, entries, offset;
+	bool enabled, has_size, has_entries, has_offset, has_major, has_minor;
+	u64 major, minor;
+};
+
+static int tarerofs_sparse_number(const char **p, u64 *number)
+{
+	const char *s = *p;
+	u64 value = 0;
+
+	if (*s < '0' || *s > '9')
+		return -EFSCORRUPTED;
+	do {
+		unsigned int digit = *s++ - '0';
+
+		if (value > (INT64_MAX - digit) / 10ULL)
+			return -EOVERFLOW;
+		value = value * 10 + digit;
+	} while (*s >= '0' && *s <= '9');
+	*p = s;
+	*number = value;
+	return 0;
+}
+
+static int tarerofs_sparse_add(struct tarerofs_sparse *sp, u64 off, u64 len)
+{
+	if (sp->count == sp->capacity) {
+		size_t capacity = sp->capacity ? sp->capacity * 2 : 8;
+		void *extents;
+
+		if (capacity < sp->capacity ||
+		    capacity > SIZE_MAX / sizeof(*sp->extents))
+			return -EOVERFLOW;
+		extents = realloc(sp->extents, capacity * sizeof(*sp->extents));
+		if (!extents)
+			return -ENOMEM;
+		sp->extents = extents;
+		sp->capacity = capacity;
+	}
+	sp->extents[sp->count++] = (struct tarerofs_sparse_extent){off, len};
+	return 0;
+}
+
+static int tarerofs_sparse_pax(struct tarerofs_sparse *sp,
+			       const char *key, const char *value)
+{
+	u64 n;
+	int ret;
+
+	if (!sp)
+		return -EOPNOTSUPP;
+	sp->enabled = true;
+	if (!strcmp(key, "name")) {
+		char *path;
+
+		if (!*value || strlen(value) > PATH_MAX)
+			return -EFSCORRUPTED;
+		path = strdup(value);
+		if (!path)
+			return -ENOMEM;
+		free(sp->name);
+		sp->name = path;
+		return 0;
+	}
+	if (!strcmp(key, "map")) {
+		if (sp->count || sp->has_offset)
+			return -EFSCORRUPTED;
+		while (*value) {
+			u64 off;
+
+			ret = tarerofs_sparse_number(&value, &off);
+			if (ret || *value != ',')
+				return ret ? ret : -EFSCORRUPTED;
+			++value;
+			ret = tarerofs_sparse_number(&value, &n);
+			if (ret || (*value && *value != ','))
+				return ret ? ret : -EFSCORRUPTED;
+			ret = tarerofs_sparse_add(sp, off, n);
+			if (ret)
+				return ret;
+			if (*value && !*++value)
+				return -EFSCORRUPTED;
+		}
+		return 0;
+	}
+	ret = tarerofs_sparse_number(&value, &n);
+	if (ret || *value)
+		return ret ? ret : -EFSCORRUPTED;
+	if (!strcmp(key, "size") || !strcmp(key, "realsize")) {
+		sp->size = n;
+		sp->has_size = true;
+	} else if (!strcmp(key, "numblocks")) {
+		sp->entries = n;
+		sp->has_entries = true;
+	} else if (!strcmp(key, "major")) {
+		sp->major = n;
+		sp->has_major = true;
+	} else if (!strcmp(key, "minor")) {
+		sp->minor = n;
+		sp->has_minor = true;
+	} else if (!strcmp(key, "offset")) {
+		if (sp->has_offset)
+			return -EFSCORRUPTED;
+		sp->offset = n;
+		sp->has_offset = true;
+	} else if (!strcmp(key, "numbytes")) {
+		if (!sp->has_offset)
+			return -EFSCORRUPTED;
+		sp->has_offset = false;
+		return tarerofs_sparse_add(sp, sp->offset, n);
+	} else {
+		return -EOPNOTSUPP;
+	}
+	return 0;
+}
+
+static int tarerofs_sparse_line(struct erofs_iostream *ios, u64 *left, u64 *n)
+{
+	char line[21];
+	size_t len = 0;
+	const char *p = line;
+
+	while (*left && len < sizeof(line) - 1) {
+		int ret = erofs_iostream_bread(ios, &line[len], 1);
+
+		if (ret != 1)
+			return ret < 0 ? ret : -EIO;
+		--*left;
+		if (line[len] == '\n') {
+			line[len] = '\0';
+			ret = tarerofs_sparse_number(&p, n);
+			if (ret)
+				return ret;
+			return p == line + len ? 0 : -EFSCORRUPTED;
+		}
+		++len;
+	}
+	return -EFSCORRUPTED;
+}
+
+static int tarerofs_sparse_read_map(struct erofs_iostream *ios,
+				    struct tarerofs_sparse *sp, u64 stored)
+{
+	u64 left = stored, count, i, end = 0;
+	int ret;
+
+	if (!sp->has_size || sp->has_offset || sp->has_major != sp->has_minor)
+		return -EFSCORRUPTED;
+	if (sp->major == 1 && sp->minor == 0) {
+		if (sp->count || sp->has_entries)
+			return -EFSCORRUPTED;
+		ret = tarerofs_sparse_line(ios, &left, &count);
+		if (ret)
+			return ret;
+		if (count > left / 4)
+			return -EFSCORRUPTED;
+		for (i = 0; i < count; ++i) {
+			u64 off, len;
+
+			ret = tarerofs_sparse_line(ios, &left, &off);
+			if (!ret)
+				ret = tarerofs_sparse_line(ios, &left, &len);
+			if (!ret)
+				ret = tarerofs_sparse_add(sp, off, len);
+			if (ret)
+				return ret;
+		}
+		i = -(stored - left) & 511;
+		if (i > left || erofs_iostream_lskip(ios, i))
+			return -EFSCORRUPTED;
+		stored = left - i;
+	} else if (sp->major || sp->minor > 1) {
+		return -EOPNOTSUPP;
+	} else if (!sp->has_entries || sp->entries != sp->count) {
+		return -EFSCORRUPTED;
+	}
+	for (i = 0; i < sp->count; ++i) {
+		u64 off = sp->extents[i].offset, len = sp->extents[i].length;
+
+		if (off < end || off > sp->size || len > sp->size - off ||
+		    len > stored)
+			return -EFSCORRUPTED;
+		end = off + len;
+		stored -= len;
+	}
+	return stored ? -EFSCORRUPTED : 0;
+}
+
+static int tarerofs_parse_pax_header(struct erofs_iostream *ios,
+				     struct erofs_pax_header *eh, u32 size,
+				     struct tarerofs_sparse *sparse)
 {
+	static const char sparse_prefix[] = "GNU.sparse.";
+	const size_t sparse_len = sizeof(sparse_prefix) - 1;
 	char *buf, *p;
 	int ret;
 
@@ -490,8 +689,11 @@ int tarerofs_parse_pax_header(struct erofs_iostream *ios,
 	p = buf;
 
 	ret = erofs_iostream_bread(ios, buf, size);
-	if (ret != size)
+	if (ret != size) {
+		if (ret >= 0)
+			ret = -EIO;
 		goto out;
+	}
 	buf[size] = '\0';
 
 	while (p < buf + size) {
@@ -522,7 +724,14 @@ int tarerofs_parse_pax_header(struct erofs_iostream *ios,
 
 			value++;
 
-			if (!strncmp(kv, "path=", sizeof("path=") - 1)) {
+			if (!strncmp(kv, sparse_prefix, sparse_len)) {
+				value[-1] = '\0';
+				ret = tarerofs_sparse_pax(sparse,
+							  kv + sparse_len,
+							  value);
+				if (ret)
+					goto out;
+			} else if (!strncmp(kv, "path=", sizeof("path=") - 1)) {
 				free(eh->path);
 				if (!*value) {
 					eh->path = NULL;
@@ -784,9 +993,66 @@ static int tarerofs_write_file_data(struct erofs_inode *inode,
 	return nread < 0 ? nread : 0;
 }
 
+static int tarerofs_write_sparse_data(struct erofs_inode *inode,
+				      struct erofs_tarfile *tar,
+				      struct tarerofs_sparse *sparse,
+				      u64 stored)
+{
+	struct erofs_vfile vf;
+	erofs_os_stat_t st;
+	u64 start;
+	size_t i;
+	int ret;
+
+	ret = tarerofs_sparse_read_map(&tar->ios, sparse, stored);
+	if (ret || !sparse->size)
+		return ret;
+	ret = erofs_blob_init(inode->sbi, 0);
+	if (ret)
+		return ret;
+	inode->i_diskbuf = calloc(1, sizeof(*inode->i_diskbuf));
+	if (!inode->i_diskbuf)
+		return -ENOMEM;
+	vf = (struct erofs_vfile){
+		.fd = erofs_diskbuf_reserve(inode->i_diskbuf, 0, &start),
+	};
+	inode->datasource = EROFS_INODE_DATA_SOURCE_DISKBUF;
+	if (vf.fd < 0)
+		return vf.fd;
+	inode->tar_sparse = true;
+	if (start > INT64_MAX || sparse->size > INT64_MAX - start)
+		return -EOVERFLOW;
+	for (i = 0; i < sparse->count; ++i) {
+		u64 off = start + sparse->extents[i].offset;
+		u64 length = sparse->extents[i].length;
+
+		while (length) {
+			void *buf;
+			int nr = erofs_iostream_read(&tar->ios, &buf, length);
+
+			if (nr <= 0)
+				return nr ? nr : -EIO;
+			if (erofs_io_pwrite(&vf, buf, off, nr) != nr)
+				return -EIO;
+			off += nr;
+			length -= nr;
+		}
+	}
+	if (erofs_os_fstat(vf.fd, &st))
+		return -errno;
+	if ((u64)st.st_size < start + sparse->size) {
+		ret = erofs_io_ftruncate(&vf, start + sparse->size);
+		if (ret)
+			return ret;
+	}
+	erofs_diskbuf_commit(inode->i_diskbuf, sparse->size);
+	return 0;
+}
+
 int tarerofs_parse_tar(struct erofs_importer *im, struct erofs_tarfile *tar)
 {
 	struct erofs_pax_header eh = tar->global;
+	struct tarerofs_sparse sparse = {};
 	struct erofs_importer_params *params = im->params;
 	struct erofs_sb_info *sbi = im->sbi;
 	struct erofs_inode *root = im->root;
@@ -822,6 +1088,8 @@ restart:
 	tar_offset = tar->offset;
 	ret = erofs_iostream_read(&tar->ios, (void **)&th, sizeof(*th));
 	if (ret != sizeof(*th)) {
+		if (sparse.enabled)
+			goto invalid_tar;
 		if (tar->ios.feof) {
 			erofs_warn("unexpected end of file @ %llu (may be non-standard tar without end of archive zeros)", tar_offset);
 			ret = 1;
@@ -842,6 +1110,8 @@ restart:
 	if (errno) {
 		if (*th->name == '\0') {
 out_eot:
+			if (sparse.enabled)
+				goto invalid_tar;
 			if (e) {	/* end of tar 2 empty blocks */
 				ret = 1;
 				goto out;
@@ -962,7 +1232,7 @@ out_eot:
 		if ((u64)st.st_size >= UINT_MAX)
 			goto invalid_tar;
 		ret = tarerofs_parse_pax_header(&tar->ios, &tar->global,
-						st.st_size);
+						st.st_size, NULL);
 		if (ret)
 			goto out;
 		if (tar->global.path) {
@@ -977,7 +1247,8 @@ out_eot:
 	case 'x':
 		if ((u64)st.st_size >= UINT_MAX)
 			goto invalid_tar;
-		ret = tarerofs_parse_pax_header(&tar->ios, &eh, st.st_size);
+		ret = tarerofs_parse_pax_header(&tar->ios, &eh, st.st_size,
+						&sparse);
 		if (ret)
 			goto out;
 		goto restart;
@@ -1000,6 +1271,8 @@ out_eot:
 		eh.link[st.st_size] = '\0';
 		goto restart;
 	default:
+		if (sparse.enabled)
+			goto invalid_tar;
 		erofs_info("unrecognized typeflag %xh @ %llu - ignoring",
 			   th->typeflag, tar_offset);
 		(void)erofs_iostream_lskip(&tar->ios, st.st_size);
@@ -1007,6 +1280,24 @@ out_eot:
 		goto out;
 	}
 
+	if (sparse.enabled) {
+		if (th->typeflag != '0' ||
+		    (sparse.major == 1 && !sparse.name))
+			goto invalid_tar;
+		if (tar->index_mode || tar->headeronly_mode ||
+		    tar->ddtaridx_mode || tar->rvsp_mode) {
+			erofs_err("GNU PAX sparse requires full TAR import");
+			ret = -EOPNOTSUPP;
+			goto out;
+		}
+		if (sparse.name) {
+			if (eh.path != path)
+				free(eh.path);
+			eh.path = sparse.name;
+			sparse.name = NULL;
+		}
+	}
+
 	mode = tarerofs_otoi(th->mode, sizeof(th->mode));
 	if (errno)
 		goto invalid_tar;
@@ -1080,6 +1371,10 @@ out_eot:
 		ret = PTR_ERR(d);
 		goto out;
 	}
+	if (sparse.enabled && (whout || opq)) {
+		ret = -EFSCORRUPTED;
+		goto out;
+	}
 
 	if (!d) {
 		/* some tarballs include '.' which indicates the root directory */
@@ -1189,13 +1484,18 @@ new_inode:
 	ret = __erofs_fill_inode(im, inode, &st, eh.path);
 	if (ret)
 		goto out;
-	inode->i_size = st.st_size;
+	inode->i_size = sparse.enabled ? sparse.size : st.st_size;
 
 	if (!S_ISDIR(inode->i_mode)) {
 		if (S_ISLNK(inode->i_mode)) {
 			inode->i_size = strlen(eh.link);
 			inode->i_link = malloc(inode->i_size + 1);
 			memcpy(inode->i_link, eh.link, inode->i_size + 1);
+		} else if (sparse.enabled) {
+			ret = tarerofs_write_sparse_data(inode, tar, &sparse,
+							 st.st_size);
+			if (ret)
+				goto out;
 		} else if (inode->i_size) {
 			if (tar->headeronly_mode) {
 				ret = erofs_write_zero_inode(inode);
@@ -1250,6 +1550,8 @@ out:
 	if (eh.path != path)
 		free(eh.path);
 	free(eh.link);
+	free(sparse.name);
+	free(sparse.extents);
 	tarerofs_remove_xattrs(&eh.xattrs);
 	return ret;
 
diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index 96d9e65..ad757d3 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -438,6 +438,9 @@ directory.
 \fIMODE\fR may be one of \fBf\fR, \fBi\fR, or \fBheaderball\fR.
 
 \fBf\fR: Generate a full EROFS image from a regular tarball. (default)
+GNU PAX sparse files (formats 0.0, 0.1 and 1.0) retain their logical sizes.
+The chunk-based layout can preserve holes at chunk granularity when the
+staging filesystem reports them.
 
 \fBi\fR: Generate a meta-only EROFS image from a regular tarball. Only
 metadata such as dentries, inodes, and xattrs will be added to the image,
-- 
2.51.0


