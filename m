Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1857606A31A
	for <linux-erofs@archiver.kernel.org>; Thu, 24 Dec 2026 12:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KjwuYvTP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw7gF0Frbz30DH;
	Thu, 24 Dec 2026 23:37:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798115864;
	cv=none; b=SGwxVMc6UbasEK4CXPd7XPpudQqFBoLYn8Ymg5obPlknPqjDvwWhS6AsniXHuvfeJJCqJ8e4A2WJNhT8JPByRul3X+it3o1EexnrLogk2YkQevFgrTNZ75jGZI7TadaP0TwybC4ODMPfOsoyIfbtGQMzpIWxH4WfHh2M/wVHzpQbC++kqxZsH6DaJWeFzAtQENZ136hBwEZMHFByLkHebcsisXr0QzFUPxWZDBVtvhHPdv5aRXfZo0p6kRl0xtoUmmYm5qRvjCF44es36dCrPwU242RuT0ZNOf6i+3Mt2o9uNpVO6pZYgKgz6aaEL2v5VK+LSdt8gA0VWvf/xKIdmg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798115864; c=relaxed/relaxed;
	bh=uebv5bz6LA5yPW6L/QzC6HylvSda9ZXfK8/WMDBlOa0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=StboAwuWEgTnkmniHeMtS43F6EobRbE4UDvmzpCjhGW3VwsCHg+Ns3nTOwSoTZ5hwJaPyWn5ory4uBgCkWUTvmUSmwJsUdvGU/uI48pc+aDW78nQujeEkGl8KXXEWQsiCCzzuySKqGeUWzS0ckQvG9PtmkH26k+uxZzdjW+xqK9g8vvuSSn6hHoy4FOWjtJ3j2TiepSYKrwc82+GXMwuru2doD9ZCHF2I5KC8lgl3PtRTCq4+a8B0wpRQYl1Uwk8Wwv30ZOLKlCB2dOi/46sGR80ehKv8frIqQybsylKBPnM3oeKwUg8z6/B1o/eybJk0Vo0OS5q6kMP8U35L+/B8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=posteo.de; dkim=pass (2048-bit key; secure) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KjwuYvTP; dkim-atps=neutral; spf=pass (client-ip=185.67.36.66; helo=mout02.posteo.de; envelope-from=telans@posteo.de; receiver=lists.ozlabs.org) smtp.mailfrom=posteo.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KjwuYvTP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=posteo.de (client-ip=185.67.36.66; helo=mout02.posteo.de; envelope-from=telans@posteo.de; receiver=lists.ozlabs.org)
X-Greylist: delayed 445 seconds by postgrey-1.37 at boromir; Thu, 24 Dec 2026 23:37:41 AEDT
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw7g9241Hz2yjv
	for <linux-erofs@lists.ozlabs.org>; Thu, 24 Dec 2026 23:37:39 +1100 (AEDT)
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 1C66824010A
	for <linux-erofs@lists.ozlabs.org>; Thu, 24 Dec 2026 13:30:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798115408;
	bh=uebv5bz6LA5yPW6L/QzC6HylvSda9ZXfK8/WMDBlOa0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=KjwuYvTPFiCNLm6v2elLGajZNfTCEbPzqgje530JYiIPB4L048/OI5mJh2630O8fF
	 ZZkz/HWv+cxkg5bcbPsEA5JZvQp6eTSZ8nz0ZZRlYI8eXe8vUTM/isZkYcQrzi99nU
	 AMDRr02JSftS0F8MprxwmAd2z9XQP50V2ZuI5Gc9hVYASvrnelYFCTHlrva7zYLVyv
	 Xl43IytDrj9WfO4Yw5LfZpbbicjpblCda6AEEY3NeuNorF88Uos1kgdsE+SaG1DDE3
	 L2Hgm0piXgnvH328FaPuxntZmftbY7PNIMiPE/ScxzmjL15O8/Tm8QTJ2D265lfWZq
	 HGMa1EzHAaKLg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jw7VL5q3lz9rxR;
	Thu, 24 Dec 2026 13:30:01 +0100 (CET)
From: James Beddek <telans@posteo.de>
To: linux-erofs@lists.ozlabs.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Sarthak Kukreti <sarthakkukreti@google.com>,
	James Beddek <telans@posteo.de>
Subject: [PATCH] erofs: fix interlaced pclusters shared at different in-block offsets
Date: Thu, 24 Dec 2026 12:30:07 +0000
Message-ID: <20261224122954.2736539-1-telans@posteo.de>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Interlaced pclusters are stored rotated by the in-block offset of their
extent, so their decoded data depends on pcl->pageofs_out.  Extents
reading one pcluster at the same time share a single decoding, so if
two extents reference an interlaced pcluster at different in-block
offsets, one of them silently gets its data rotated by the difference,
which then stays in the page cache.

mkfs.erofs -Efragments (erofs-utils 1.8.6+) creates such sharing with
its extent-based deduplication.  It was seen as two applications with
near-identical libraries crashing at startup in a VM whose image was
built with -zlz4hc -Eztailpacking -Efragments.

Don't attach a reader to an in-flight interlaced pcluster which is being
filled for another in-block offset; let it use a pcluster of its own.
Like inline pclusters, it isn't registered in managed_pslots, skips the
managed cache and is freed after decompression, so split that out of
from_meta as a new anon flag.

Fixes: fdffc091e6f9 ("erofs: support interlaced uncompressed data for compressed files")
Cc: stable@vger.kernel.org
Signed-off-by: James Beddek <telans@posteo.de>
---
Reproducer (as root):

  mkdir -p src/a src/b mnt
  head -c 8192 /dev/urandom > r
  dd if=r bs=1 skip=4041 count=1 | dd of=r bs=1 seek=8137 conv=notrunc
  { head -c 8192 /dev/zero | tr '\0' a; cat r; } > src/a/f
  { head -c 8191 /dev/zero | tr '\0' a; printf b; cat r; } > src/b/f
  mkfs.erofs -zlz4hc -Efragments img src
  mount -t erofs -o loop,ro img mnt
  bad=0
  for i in $(seq 1000); do
          echo 3 > /proc/sys/vm/drop_caches
          cat mnt/a/f > /dev/null & cat mnt/b/f > /dev/null & wait
          cmp -s src/a/f mnt/a/f && cmp -s src/b/f mnt/b/f ||
                  bad=$((bad + 1))
  done
  echo "$bad of 1000 wrong"

On erofs dev (4df0770d6501) in an 8-vCPU QEMU guest, nearly every try
came back wrong before; after, none in 15000 tries, also none with
cache_strategy=disabled or readahead, and no reports on a debug kernel
(KASAN, lockdep, PROVE_RCU).  Every kernel since v6.1 is affected.
mkfs.erofs could also compare the offset when deduplicating.

Sarthak's unmerged "erofs: bypass managed_pslots xarray when compressed
cache and dedupe are disabled" adds a similar pcl->anon; I'm happy to
rebase onto it.

Developed with Claude (Anthropic's AI coding assistant), which analysed
the bug, wrote the fix and ran the tests; I have tested it and reviewed
manually as best I can.
---
 fs/erofs/zdata.c | 45 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index 412ff143370c..ea6816bc88c5 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -77,6 +77,9 @@ struct z_erofs_pcluster {
 	/* I: whether compressed data is in-lined or not */
 	bool from_meta;
 
+	/* I: whether pcluster is not registered in managed_pslots */
+	bool anon;
+
 	/* L: whether partial decompression or not */
 	bool partial;
 
@@ -556,7 +559,7 @@ static void z_erofs_bind_cache(struct z_erofs_frontend *fe)
 	unsigned int i;
 
 	if (i_blocksize(fe->inode) != PAGE_SIZE ||
-	    fe->mode < Z_EROFS_PCLUSTER_FOLLOWED)
+	    fe->mode < Z_EROFS_PCLUSTER_FOLLOWED || pcl->anon)
 		return;
 
 	for (i = 0; i < pclusterpages; ++i) {
@@ -742,7 +745,7 @@ static bool z_erofs_get_pcluster(struct z_erofs_pcluster *pcl)
 	return true;
 }
 
-static int z_erofs_register_pcluster(struct z_erofs_frontend *fe)
+static int z_erofs_register_pcluster(struct z_erofs_frontend *fe, bool anon)
 {
 	struct erofs_map_blocks *map = &fe->map;
 	struct super_block *sb = fe->inode->i_sb;
@@ -766,6 +769,7 @@ static int z_erofs_register_pcluster(struct z_erofs_frontend *fe)
 	pcl->pageofs_in = pageofs_in;
 	pcl->pageofs_out = map->m_la & ~PAGE_MASK;
 	pcl->from_meta = map->m_flags & EROFS_MAP_META;
+	pcl->anon = pcl->from_meta || anon;
 	fe->mode = Z_EROFS_PCLUSTER_FOLLOWED;
 
 	/*
@@ -775,7 +779,7 @@ static int z_erofs_register_pcluster(struct z_erofs_frontend *fe)
 	mutex_init(&pcl->lock);
 	DBG_BUGON(!mutex_trylock(&pcl->lock));
 
-	if (!pcl->from_meta) {
+	if (!pcl->anon) {
 		while (1) {
 			xa_lock(&sbi->managed_pslots);
 			pre = __xa_cmpxchg(&sbi->managed_pslots, pcl->pos,
@@ -806,6 +810,24 @@ static int z_erofs_register_pcluster(struct z_erofs_frontend *fe)
 	return err;
 }
 
+static void z_erofs_put_pcluster(struct erofs_sb_info *sbi,
+				 struct z_erofs_pcluster *pcl, bool try_free);
+
+/*
+ * Interlaced pclusters are decoded by rotating the raw data by the in-block
+ * offset of the extent start, so extents sharing one at different offsets
+ * can't be filled from a single decoding.  Called with the pcluster lock held.
+ */
+static bool z_erofs_pcluster_offset_mismatch(struct z_erofs_frontend *fe)
+{
+	struct z_erofs_pcluster *pcl = fe->pcl;
+
+	if (pcl->algorithmformat != Z_EROFS_COMPRESSION_INTERLACED ||
+	    !pcl->length)
+		return false;
+	return (pcl->pageofs_out ^ fe->map.m_la) & (i_blocksize(fe->inode) - 1);
+}
+
 static int z_erofs_pcluster_begin(struct z_erofs_frontend *fe)
 {
 	struct erofs_map_blocks *map = &fe->map;
@@ -845,14 +867,21 @@ static int z_erofs_pcluster_begin(struct z_erofs_frontend *fe)
 		fe->pcl = pcl;
 		ret = -EEXIST;
 	} else {
-		ret = z_erofs_register_pcluster(fe);
+		ret = z_erofs_register_pcluster(fe, false);
 	}
 
 	if (ret == -EEXIST) {
 		mutex_lock(&fe->pcl->lock);
-		/* check if this pcluster hasn't been linked into any chain. */
-		if (!cmpxchg(&fe->pcl->next, NULL, fe->head)) {
-			/* .. so it can be attached to our submission chain */
+		if (z_erofs_pcluster_offset_mismatch(fe)) {
+			/* decode this extent with a pcluster of its own */
+			mutex_unlock(&fe->pcl->lock);
+			z_erofs_put_pcluster(EROFS_SB(sb), fe->pcl, false);
+			fe->pcl = NULL;
+			ret = z_erofs_register_pcluster(fe, true);
+			if (ret)
+				return ret;
+		} else if (!cmpxchg(&fe->pcl->next, NULL, fe->head)) {
+			/* not linked into any chain, so attach it to ours */
 			fe->head = fe->pcl;
 			fe->mode = Z_EROFS_PCLUSTER_FOLLOWED;
 		} else {	/* otherwise, it belongs to an inflight chain */
@@ -1374,7 +1403,7 @@ static int z_erofs_decompress_pcluster(struct z_erofs_backend *be, bool eio)
 	WRITE_ONCE(pcl->next, NULL);
 	mutex_unlock(&pcl->lock);
 
-	if (pcl->from_meta)
+	if (pcl->anon)
 		z_erofs_free_pcluster(pcl);
 	else
 		z_erofs_put_pcluster(sbi, pcl, try_free);

base-commit: 4df0770d65011cc5d96925561c8db5089f4d5b10
-- 
2.56.1


