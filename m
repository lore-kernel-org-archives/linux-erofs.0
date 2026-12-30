Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABEA606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 02:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8q660Ew
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzZ2b6sWKz30Pp;
	Wed, 30 Dec 2026 13:36:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798598183;
	cv=none; b=dKttoMQsJIEoe98QpYNu/zgxt5I5HFNX1SffByYIpsHtVTfX+whnwpxEWkxsPxX/YEyJ2L/ePqtvm9Be/CdeTG8llcJXrlQTTR/H36JJdsoy3eCKt1XaGm814v9xFe9T0PGOOpHfkrbilqicYDEY5Ldv7qaRB/RXwwLSjLgs7lnUm64oJUiBQ8y4zggxvptExgXlVvFY/Fwj6cyVz4v2xx/bqwZ1ASEm40C2IDHH54i6P7EpmeAz7On1SSqUgMk0nx7XpS3ajoEnIOAygO7z3yvlFFcQipaFpkdSrf5Z8QkJUlSrIGaW6hfRTqKkbwx2biukoKtS9uumi6D3bgcm0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798598183; c=relaxed/relaxed;
	bh=WZKt9dTPEGsyWdKTsxx0p++XZaiKnDHutU3kH7XCncM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OaST/NBEF9BaZIpOoYOEHgp+QixNa6GUCNbQKl6vIok0pve+r3IzS2fs/+fgjirvvfWNl+NokRrprx4eeUGu9XciE7U1CkV+AStujKSlzFH5oCYO8Paj35X5e3VjPd9HLp5qE5qIiL8GVdQbKeJKQAfy7b/y3wLC2O1JzARMN6LpOrj48FVGkUSdqqi8K8McJ2Mg88NMSSSv43HmsqRcGJMd04e393y0m+yNesqDB3IaZ2s5OomblyJ6Oi6rdpOk3eiUfASrjwTsFxmf2uvcNvVNqfpWZ3JQI2S84ZPC3h8jXDtLNzneBBsziDIJ4LvTzN5IConf0xnce9joOD7gqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8q660Ew; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8q660Ew;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzZ2b0ds5z2xrC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 13:36:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9453F43A25;
	Wed, 30 Dec 2026 02:36:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 204C01F000D9;
	Wed, 30 Dec 2026 02:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598181;
	bh=WZKt9dTPEGsyWdKTsxx0p++XZaiKnDHutU3kH7XCncM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d8q660EwE4Ldg/uYMfV26UyhbJ1bQvzHMPkUIGGugvT6439bmOdqL0q7C+u2bGxYY
	 WbKZ1ftv2x6ZobkqSRmel+Dwzs2tcIxTMJMbzw7hjXnKHrPkUq6aY2ffbL1B5d8p+M
	 Ot1y9qBvCSgUYRUXqSfHy5Xfu2iTklIlTZEISlCCwvCcpffxe1hW7D4L//y4pHDDrl
	 nneVFZMrPiQC/bymwHY80wOKBgTri5TNDT9w4STEETs3vqIpBVH2Es1qLgEyQUHHC/
	 pfygYt8SZ/eno0dJU42wFfLlDzo8+I1NoLS8Bh6H1/6GTO1q+2VwydMtw9R61G1Z80
	 xGyHkkMh46DYA==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Chris Ayoub <cayoub@openai.com>,
	Hoon Jo <pagaia@hotmail.com>,
	Gao Xiang <xiang@kernel.org>
Subject: [PATCH 5/5] erofs-utils: lib: index dentries for tar imports and rebuilds
Date: Wed, 30 Dec 2026 02:35:52 +0000
Message-ID: <20261230023553.33785-5-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230023553.33785-1-xiang@kernel.org>
References: <20261230023553.33785-1-xiang@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Ayoub <cayoub@openai.com>

Wide-directory TAR imports and snapshot rebuilds repeatedly scan all
existing dentries.  Use parent/name hash lookups instead, retaining the
directory list for output.

Compare parent and patched builds with this reproducer (bash, GNU tools):

  set -eu
  tmp=$(mktemp -d)
  mkdir "$tmp/src"
  seq -f "$tmp/src/f%05g" 70000 | tr '\n' '\0' | xargs -0 touch
  tar --mtime=@0 -C "$tmp/src" -cf "$tmp/wide.tar" .
  time ./mkfs/mkfs.erofs --quiet --tar=f -T0 --mkfs-time --sort=none \
      "$tmp/wide.erofs" "$tmp/wide.tar"

Assisted-by: Codex:gpt-5
Signed-off-by: Chris Ayoub <cayoub@openai.com>
[ Gao Xiang: Rebase and cover TAR imports with indexed dentry wrappers. ]
Reported-by: Hoon Jo <pagaia@hotmail.com>
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 include/erofs/inode.h    |   4 ++
 include/erofs/internal.h |   1 +
 lib/inode.c              |  29 +++++----
 lib/liberofs_rebuild.h   |   5 ++
 lib/manifest.c           |   2 +-
 lib/rebuild.c            | 134 +++++++++++++++++++++++++++++++++++++--
 mkfs/main.c              |   7 +-
 7 files changed, 165 insertions(+), 17 deletions(-)

diff --git a/include/erofs/inode.h b/include/erofs/inode.h
index 5051c77..23733c6 100644
--- a/include/erofs/inode.h
+++ b/include/erofs/inode.h
@@ -35,8 +35,12 @@ struct erofs_inode *erofs_iget(dev_t dev, ino_t ino);
 unsigned int erofs_iput(struct erofs_inode *inode);
 erofs_nid_t erofs_lookupnid(struct erofs_inode *inode);
 int erofs_iflush(struct erofs_inode *inode);
+void __erofs_d_alloc(struct erofs_dentry *d, struct erofs_inode *parent,
+		     const char *name, unsigned int namelen);
 struct erofs_dentry *erofs_d_alloc(struct erofs_inode *parent,
 				   const char *name);
+/* Does not unlink d_child. */
+void erofs_d_free(struct erofs_dentry *d);
 int erofs_allocate_inode_bh_data(struct erofs_inode *inode, erofs_blk_t nblocks,
 				 int device_id);
 bool erofs_nid_is_whiteout(struct erofs_sb_info *sbi, erofs_nid_t nid);
diff --git a/include/erofs/internal.h b/include/erofs/internal.h
index 87c7b9a..13364b5 100644
--- a/include/erofs/internal.h
+++ b/include/erofs/internal.h
@@ -358,6 +358,7 @@ static inline struct erofs_inode *erofs_parent_inode(struct erofs_inode *inode)
 
 #define EROFS_DENTRY_FLAG_VALIDNID	0x01
 #define EROFS_DENTRY_FLAG_FIXUP_PNID	0x02
+#define EROFS_DENTRY_FLAG_INDEXED		0x04
 struct erofs_dentry {
 	struct list_head d_child;	/* child of parent list */
 	union {
diff --git a/lib/inode.c b/lib/inode.c
index 0a75790..e61c02a 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -129,7 +129,7 @@ unsigned int erofs_iput(struct erofs_inode *inode)
 		return got;
 
 	list_for_each_entry_safe(d, t, &inode->i_subdirs, d_child)
-		free(d);
+		erofs_d_free(d);
 
 	z_erofs_free_metadata(inode);
 	erofs_remove_ihash(inode);
@@ -152,6 +152,20 @@ unsigned int erofs_iput(struct erofs_inode *inode)
 	return 0;
 }
 
+void __erofs_d_alloc(struct erofs_dentry *d, struct erofs_inode *parent,
+		     const char *name, unsigned int namelen)
+{
+	unsigned int fsz = round_up(namelen + 1, EROFS_DENTRY_NAME_ALIGNMENT);
+
+	memcpy(d->name, name, namelen);
+	memset(d->name + namelen, 0, fsz - namelen);
+	d->inode = NULL;
+	d->namelen = namelen;
+	d->type = EROFS_FT_UNKNOWN;
+	d->flags = 0;
+	list_add_tail(&d->d_child, &parent->i_subdirs);
+}
+
 struct erofs_dentry *erofs_d_alloc(struct erofs_inode *parent,
 				   const char *name)
 {
@@ -166,14 +180,7 @@ struct erofs_dentry *erofs_d_alloc(struct erofs_inode *parent,
 	d = malloc(sizeof(*d) + fsz);
 	if (!d)
 		return ERR_PTR(-ENOMEM);
-
-	memcpy(d->name, name, namelen);
-	memset(d->name + namelen, 0, fsz - namelen);
-	d->inode = NULL;
-	d->namelen = namelen;
-	d->type = EROFS_FT_UNKNOWN;
-	d->flags = 0;
-	list_add_tail(&d->d_child, &parent->i_subdirs);
+	__erofs_d_alloc(d, parent, name, namelen);
 	return d;
 }
 
@@ -1940,7 +1947,7 @@ static int erofs_mkfs_import_localdir(struct erofs_importer *im, struct erofs_in
 		if (rule)
 			continue;
 
-		d = erofs_d_alloc(dir, dp->d_name);
+		d = erofs_d_alloc_indexed(dir, dp->d_name);
 		if (IS_ERR(d)) {
 			ret = PTR_ERR(d);
 			goto err_closedir;
@@ -2001,7 +2008,7 @@ static void erofs_dentry_kill(struct erofs_dentry *d)
 {
 	list_del(&d->d_child);
 	erofs_d_invalidate(d);
-	free(d);
+	erofs_d_free(d);
 }
 
 static int erofs_prepare_dir_inode(const struct erofs_mkfs_btctx *ctx,
diff --git a/lib/liberofs_rebuild.h b/lib/liberofs_rebuild.h
index 66beb4a..881febf 100644
--- a/lib/liberofs_rebuild.h
+++ b/lib/liberofs_rebuild.h
@@ -22,6 +22,11 @@ struct erofs_dentry *erofs_rebuild_get_dentry(struct erofs_inode *pwd,
 
 void erofs_rebuild_cleanup_tree(struct erofs_inode *inode);
 
+void erofs_rebuild_dentry_index_init(void);
+int erofs_rebuild_dentry_index_exit(void);
+struct erofs_dentry *erofs_d_alloc_indexed(struct erofs_inode *parent,
+					  const char *name);
+
 int erofs_rebuild_load_tree(struct erofs_rebuild_params *params);
 
 int erofs_rebuild_load_basedir(struct erofs_inode *dir, u64 *nr_subdirs,
diff --git a/lib/manifest.c b/lib/manifest.c
index cf1b04b..52ea1f4 100644
--- a/lib/manifest.c
+++ b/lib/manifest.c
@@ -274,7 +274,7 @@ out_inode:
 	erofs_iput(inode);
 out_dentry:
 	list_del(&d->d_child);
-	free(d);
+	erofs_d_free(d);
 	return ret;
 }
 
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 0a93cd5..a49d4c2 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -15,9 +15,11 @@
 #include "erofs/xattr.h"
 #include "erofs/internal.h"
 #include "erofs/io.h"
+#include "erofs/lock.h"
 #include "liberofs_chunk.h"
 #include "liberofs_rebuild.h"
 #include "liberofs_uuid.h"
+#include "liberofs_xxhash.h"
 
 #ifdef HAVE_LINUX_AUFS_TYPE_H
 #include <linux/aufs_type.h>
@@ -27,6 +29,113 @@
 #define AUFS_WH_DIROPQ		AUFS_WH_PFX AUFS_DIROPQ_NAME
 #endif
 
+/* Keep chains short for million-entry imports (16 MiB on 64-bit systems). */
+#define EROFS_REBUILD_DENTRY_HASHSIZE	1048576
+
+struct erofs_rebuild_global {
+	erofs_mutex_t lock;
+	/* Init and exit are serialized against all dentry users. */
+	bool initialized;
+	struct list_head heads[EROFS_REBUILD_DENTRY_HASHSIZE];
+};
+
+static struct erofs_rebuild_global g_erofs_rebuild;
+
+struct erofs_dentry_indexed {
+	struct list_head list;
+	struct erofs_inode *parent;
+	/* Keep last: base ends in a flexible array for the entry name. */
+	struct erofs_dentry base;
+};
+
+static unsigned int erofs_rebuild_dentry_hash(struct erofs_inode *parent,
+					      const char *name, size_t len)
+{
+	u64 addr = (uintptr_t)parent;
+
+	return xxh32(name, len, addr ^ (addr >> 32)) &
+		(EROFS_REBUILD_DENTRY_HASHSIZE - 1);
+}
+
+void erofs_rebuild_dentry_index_init(void)
+{
+	struct erofs_rebuild_global *rbg = &g_erofs_rebuild;
+	unsigned int i;
+
+	if (rbg->initialized)
+		return;
+	for (i = 0; i < ARRAY_SIZE(rbg->heads); ++i)
+		init_list_head(&rbg->heads[i]);
+	erofs_mutex_init(&rbg->lock);
+	rbg->initialized = true;
+}
+
+void erofs_d_free(struct erofs_dentry *d)
+{
+	struct erofs_dentry_indexed *indexed;
+	struct erofs_rebuild_global *rbg = &g_erofs_rebuild;
+
+	if (!(d->flags & EROFS_DENTRY_FLAG_INDEXED)) {
+		free(d);
+		return;
+	}
+	indexed = container_of(d, struct erofs_dentry_indexed, base);
+	erofs_mutex_lock(&rbg->lock);
+	list_del(&indexed->list);
+	erofs_mutex_unlock(&rbg->lock);
+	free(indexed);
+}
+
+int erofs_rebuild_dentry_index_exit(void)
+{
+	struct erofs_rebuild_global *rbg = &g_erofs_rebuild;
+	unsigned int i;
+
+	if (!rbg->initialized)
+		return 0;
+	/* Keep the index alive until all indexed dentries have been freed. */
+	for (i = 0; i < ARRAY_SIZE(rbg->heads); ++i)
+		if (!list_empty(&rbg->heads[i])) {
+			DBG_BUGON(1);
+			return -EBUSY;
+		}
+#ifdef EROFS_MT_ENABLED
+	pthread_mutex_destroy(&rbg->lock);
+#endif
+	rbg->initialized = false;
+	return 0;
+}
+
+struct erofs_dentry *erofs_d_alloc_indexed(struct erofs_inode *parent,
+					  const char *name)
+{
+	struct erofs_rebuild_global *rbg = &g_erofs_rebuild;
+	unsigned int namelen, fsz;
+	struct erofs_dentry_indexed *indexed;
+	struct erofs_dentry *d;
+
+	if (!rbg->initialized)
+		return erofs_d_alloc(parent, name);
+	namelen = strlen(name);
+	if (namelen > EROFS_NAME_LEN) {
+		DBG_BUGON(1);
+		return ERR_PTR(-ENAMETOOLONG);
+	}
+	fsz = round_up(namelen + 1, EROFS_DENTRY_NAME_ALIGNMENT);
+	indexed = malloc(sizeof(*indexed) + fsz);
+	if (!indexed)
+		return ERR_PTR(-ENOMEM);
+	d = &indexed->base;
+	__erofs_d_alloc(d, parent, name, namelen);
+	indexed->parent = parent;
+	d->flags |= EROFS_DENTRY_FLAG_INDEXED;
+	erofs_mutex_lock(&rbg->lock);
+	list_add_tail(&indexed->list, &rbg->heads[
+		erofs_rebuild_dentry_hash(parent, d->name, d->namelen)]);
+	erofs_mutex_unlock(&rbg->lock);
+	return d;
+}
+
 /*
  * These non-existent parent directories are created with the same permissions
  * as their parent directories.  It is expected that a call to create these
@@ -63,7 +172,7 @@ static struct erofs_dentry *erofs_rebuild_mkdir(struct erofs_inode *dir,
 	inode->dev = dir->dev;
 	inode->i_nlink = 2;
 
-	d = erofs_d_alloc(dir, s);
+	d = erofs_d_alloc_indexed(dir, s);
 	if (IS_ERR(d)) {
 		erofs_iput(inode);
 	} else {
@@ -75,8 +184,25 @@ static struct erofs_dentry *erofs_rebuild_mkdir(struct erofs_inode *dir,
 
 struct erofs_dentry *erofs_d_lookup(struct erofs_inode *dir, const char *name)
 {
+	struct erofs_rebuild_global *rbg = &g_erofs_rebuild;
 	struct erofs_dentry *d;
 
+	if (rbg->initialized) {
+		struct erofs_dentry_indexed *indexed;
+		struct list_head *head = &rbg->heads[
+			erofs_rebuild_dentry_hash(dir, name, strlen(name))];
+
+		d = NULL;
+		erofs_mutex_lock(&rbg->lock);
+		list_for_each_entry(indexed, head, list)
+			if (indexed->parent == dir &&
+			    !strcmp(indexed->base.name, name)) {
+				d = &indexed->base;
+				break;
+			}
+		erofs_mutex_unlock(&rbg->lock);
+		return d;
+	}
 	list_for_each_entry(d, &dir->i_subdirs, d_child)
 		if (!strcmp(d->name, name))
 			return d;
@@ -130,7 +256,7 @@ static struct erofs_dentry *erofs_rebuild_follow_link(struct erofs_inode *root,
 		if (d->type == EROFS_FT_UNKNOWN) {
 			/* The unresolved target does not own an inode. */
 			list_del(&d->d_child);
-			free(d);
+			erofs_d_free(d);
 			return ERR_PTR(-ENOENT);
 		}
 		if (d->type != EROFS_FT_SYMLINK)
@@ -218,7 +344,7 @@ static struct erofs_dentry *__erofs_rebuild_get_dentry(struct erofs_inode *root,
 				if (IS_ERR(d))
 					return d;
 			} else {
-				d = erofs_d_alloc(pwd, s);
+				d = erofs_d_alloc_indexed(pwd, s);
 				if (IS_ERR(d))
 					return d;
 				d->type = EROFS_FT_UNKNOWN;
@@ -256,7 +382,7 @@ void erofs_rebuild_cleanup_tree(struct erofs_inode *inode)
 				erofs_rebuild_cleanup_tree(d->inode);
 			erofs_iput(d->inode);
 		}
-		free(d);
+		erofs_d_free(d);
 	}
 }
 
diff --git a/mkfs/main.c b/mkfs/main.c
index caac4ae..199431f 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -1866,7 +1866,7 @@ int main(int argc, char **argv)
 	bool tree_dump_started = false;
 	struct timeval t;
 	FILE *blklst = NULL;
-	int err;
+	int err, err2;
 	u32 crc;
 
 	err = liberofs_global_init();
@@ -2007,6 +2007,8 @@ int main(int argc, char **argv)
 	importer_params.chunkszbits_def = mkfscfg.chunkbits;
 	if (mkfs_manifest_rebuild && !mkfscfg.chunkbits)
 		importer_params.chunkszbits_def = g_sbi.blkszbits;
+	/* Start indexing before allocating any dentries. */
+	erofs_rebuild_dentry_index_init();
 	err = erofs_importer_init(&importer);
 	if (err)
 		goto exit;
@@ -2244,6 +2246,9 @@ exit:
 			close(erofstar.ios.dumpfd);
 	}
 	erofs_importer_exit(&importer);
+	err2 = erofs_rebuild_dentry_index_exit();
+	if (!err)
+		err = err2;
 
 	if (err) {
 		erofs_err("\tCould not format the device : %s\n",
-- 
2.47.3


