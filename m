Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3275606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 25 Dec 2026 02:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8hZ/M64
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwVRc25XFz2ySm;
	Fri, 25 Dec 2026 13:43:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::533"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798166636;
	cv=none; b=C8Ixipt5SH4QaOXrT++NMVe6oysic+qykf43+l1GoHaC7RPTTO5GzbL3xaOVRkUh5h/ynjKIrySKXeaSWxO2znVk4Ub1MJ5t50SX6lKD5etB4mSFONidLdxZVT5tmLUGwrShWoumFqgqvEaPtEpCIFlI0vJZ8wWkwbpI1zdS6IhaP/HdIiTJTLmdxmpoGm0DGSRVwx6Sy++eMBEwaIrBmM0fsGcYbCQZ70nto8CleOVeYqbXNPYg3yFoyxkfboNN6zQTo5lQHmKRzZmKarhnxMzetwU59qtAZSFmF4rmH+1XLiWCUYsuqsvKSfWAsMWyNwNF7V4uFwF7wCrkk9++PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798166636; c=relaxed/relaxed;
	bh=QjReQWrSE6idk01yhiTXvaWllC4o1ctmvt30g7GGcHE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ADTQBv7NHitvQIHuK/2jnWRl2njb4YpGpAb2siRpi8+LZVDcJLh6oZ2heyLedvEDIDybkwMB06TLBkzYyPUyQZofzlcCO5TFQNIh7pKFJXIChHHwWm8ddv9mIKHFP36KJNf/mn4OU5wO+k5lmdsdbUXaY17MksKhQEmlcC2u7OibBfUmIRPhXUkGAAo/ZdVm4Q40vR45OPSlVlDqsFgdzkFZmnud2gPLC0JW65wUiTX7hrRStwAtzwZU5O3fYAL44Mky0xW4m691nwYDJ2irS5HyxDb5kD8fmeQDOqMtTSs1/1CKDgrAsY62luWSDh7MVSUKGaSGeujqF3XyQsRgWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8hZ/M64; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=flyingpenghao@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8hZ/M64;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=flyingpenghao@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com [IPv6:2607:f8b0:4864:20::533])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwVRZ625kz2ySb
	for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 13:43:54 +1100 (AEDT)
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ccca948203aso1260600a12.3
        for <linux-erofs@lists.ozlabs.org>; Thu, 24 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166632; x=1798771432; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjReQWrSE6idk01yhiTXvaWllC4o1ctmvt30g7GGcHE=;
        b=N8hZ/M64zqgNBncxulu7x6NnwAXiw4ZGiVLS+4mT1CORF6dDIxCl3I52rRh9NBbTNS
         0V4bvdzfN7JxM1XKEXunqORtDTK26tc/kve7p3c+atUodgL7rDeDRj5l6pG9CDKMVXgW
         XmZerv4MdaVxrNrxO9qYox3pbmRnQGLccQZ2u/tFtCoFdP4c7V0U448ghOKKJIG7f4I1
         Jl2vejM96X3Vf3RCVruEZixJIwPnBoV4JgAxczWKpghLIc278aj+ajyQDlhYOch0Tb8+
         xE20Y/XXC084eA3BHyTvUUxv/npeMY9phQ7SkwJMfqewTLhORlsEHPs18igch7xmlMlR
         k4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166632; x=1798771432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjReQWrSE6idk01yhiTXvaWllC4o1ctmvt30g7GGcHE=;
        b=odydxfTNPfYLgZmVfQdgTg4tAOhqEJzKxtVISpisr8tYXRweN6/ZdieARGez+FTqbI
         Zzeo9bsr4VYZrFCQXxmgbvqkLtcuKCeQBbQYc282qHHcAu0oYGLSwdZ/cpe+LezDlDvL
         fDA/MTFqRS+ZiI9wa1LBsxWhJ10JsJo9UryiXvuUdagjus2SZkQA8VVzdFVSi/a81kcq
         gzlyRhGok32J0A0bq9shCU7uZwNJhAfmdW0L1N7lm4usyNoSk0e3DfAHsywai4Mq+ADs
         7alDe/LkK0/j1e49Yzq/cnqKT7RnZMfSyTSELTnKDK6rj2SyFdkdYEueTL7uIDcegvbJ
         w8jA==
X-Gm-Message-State: AB4q+uGEwrn9PV/B6AqMirIR3RBZPim/T9DeNXNQ4Ap2F76KZKoks1tP
	T8tBmO5838mzoRT/TFUHA89Q4ELRrHAwxVaSCINTJ0FR4NWQTN5Aoe01
X-Gm-Gg: AZFdTZfM/JsSErXy1sHV05giXT8QgoCQEjwJ00GP/hIs5WqrHoRpj6R2R5fCIAsYnBG
	HPlmq42OVO3aTxVPtL45jXld6gVqj2KNJgOkT6fN1ddq6CM6oW17h3zeKZ1RPTlYXbgX+OX5J4c
	A8oCS+01JxRonBSZBxD9U43jpbNk6pQg9N/NLS7K6aj67hIqWhIZOG9SrWDHOMRRicNV9PuA6SQ
	Gnde7BeIcDdx1dC5XdyEbQYm4BA0dpf+SLAjra58pgbLShEqfF6GyS/g4akCnciWj+EPfJTItQe
	Qoa7c99bQ4T55BnlnCIrNAQcGNcHbgEmo3DxvMY5XyKgrAC5w2akw4SP6LBLO5M4wZyVSszcBQS
	u/eJ/oxpfzFMWkoklJFCUKCDajQESkgVzspdbWgf+aSE67HANFKDml5EsM2L+gOtpazn3X4egwl
	clsfTLu9cojqo0vkxvpDeakyQTAQVFAKZaQ3lUWSMyalksjMsDEyFUUL0tP/CaHDglyKOP5zgNz
	Tlw8MOxKY6kOWB3O/9dF7ampBSVOOGgcoiydnSWvuJffK/uF0Gnu8lS8yTMvTkNhVdpJwBhuNBF
	bndS955EC3iPb/sI1Lxn1W8ut7IdflR6WaufO8sEGxnZdKJLSqfnCKKwELcQiOnHoo1JRwwAyJh
	iv8TkZbMqNW6Twp0ytQs=
X-Received: by 2002:a17:90b:1c09:b0:3b9:be5e:2bf with SMTP id 98e67ed59e1d1-3bbbb0e8995mr8545906a91.10.1798166631811;
        Thu, 24 Dec 2026 18:43:51 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm10208021a91.1.2026.12.24.18.43.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 18:43:51 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: xiang@kernel.org,
	chao@kernel.org,
	hongbohbli@tencent.com
Cc: linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs: support DAX for FLAT_INLINE inodes except the inline tail
Date: Fri, 25 Dec 2026 10:43:47 +0800
Message-ID: <20261225024347.10973-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkfs.erofs without -E noinline_data packs the last partial block of every
file (up to 4032 bytes) inline into the inode's metadata block, so over
98% of files in a typical image are EROFS_INODE_FLAT_INLINE.  Currently
only FLAT_PLAIN/CHUNK_BASED inodes get S_DAX, so flipping an existing
image to virtio-pmem + dax=always only accelerates the remaining ~2%.

All full data blocks of a FLAT_INLINE inode are stored in plain data
blocks just like FLAT_PLAIN; only the tail block (< blocksize, at a page
boundary since DAX requires blkszbits == PAGE_SHIFT) lives in metadata
and cannot be mapped directly.

Enable S_DAX for FLAT_INLINE inodes that have at least one full data
block, keep everything below the tail on the DAX path and handle the
tail page separately:

 - erofs_iomap_begin(): never hand an EROFS_MAP_META (IOMAP_INLINE)
   extent to the DAX path.

 - erofs_file_read_iter(): DAX-read up to the tail offset and copy the
   inline tail straight from the metadata block (erofs_dax_read_inline()),
   so read(), O_DIRECT and splice never instantiate page cache for it.

 - erofs_dax_huge_fault(): a PTE fault on the tail page maps a single
   page cache folio via erofs_dax_tail_fault().  filemap_fault() must
   not be used here: its mmap readahead (backward read-around, or 2 MiB
   aligned under VM_HUGEPAGE) would insert folios at indices < tail and
   collide with the DAX entries in i_pages, and page_cache_ra_unbounded()
   does not skip DAX value entries.  PMD/PUD faults that overlap the tail
   return VM_FAULT_FALLBACK; a PTE fault never does, as VM_FAULT_FALLBACK
   is part of VM_FAULT_ERROR and would hit BUG() in mm_fault_error().

 - Inodes of other layouts keep the plain dax_iomap_rw()/dax_iomap_fault()
   paths, and DAX inodes no longer get large folio support so that the
   tail page is always a single order-0 folio.

 - erofs_evict_inode(): truncate the tail page before
   dax_break_layout_final(), which only expects DAX entries in i_pages.

A file of at most one block stays entirely in the page cache (no S_DAX).

Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 fs/erofs/data.c     | 115 +++++++++++++++++++++++++++++++++++++++++++-
 fs/erofs/inode.c    |   7 ++-
 fs/erofs/internal.h |  14 ++++++
 fs/erofs/super.c    |  11 ++++-
 4 files changed, 142 insertions(+), 5 deletions(-)

diff --git a/fs/erofs/data.c b/fs/erofs/data.c
index e0b4ab96bc1e..3851b2d38cc5 100644
--- a/fs/erofs/data.c
+++ b/fs/erofs/data.c
@@ -313,6 +313,10 @@ static int erofs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		return 0;
 	}
 
+	/* inline data can only be read through the page cache */
+	if ((map.m_flags & EROFS_MAP_META) && (flags & IOMAP_DAX))
+		return -EOPNOTSUPP;
+
 	if (!(map.m_flags & EROFS_MAP_META) || !erofs_inode_in_metabox(realinode)) {
 		mdev = (struct erofs_map_dev) {
 			.m_deviceid = map.m_deviceid,
@@ -436,6 +440,44 @@ static sector_t erofs_bmap(struct address_space *mapping, sector_t block)
 	return iomap_bmap(mapping, block, erofs_iomap_next);
 }
 
+/*
+ * Copy the inline tail of a FLAT_INLINE DAX inode straight out of its
+ * metadata block, so that read() (buffered or O_DIRECT) never instantiates
+ * a page cache folio for it; only an mmap() fault of the tail page does.
+ */
+static ssize_t erofs_dax_read_inline(struct kiocb *iocb, struct iov_iter *to)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
+	struct erofs_map_blocks map = { .m_la = iocb->ki_pos };
+	size_t len, copied;
+	void *ptr;
+	int err;
+
+	if (iocb->ki_pos >= i_size_read(inode))
+		return 0;
+	err = erofs_map_blocks(inode, &map);
+	if (err)
+		return err;
+	if (!(map.m_flags & EROFS_MAP_META)) {
+		DBG_BUGON(1);
+		return -EFSCORRUPTED;
+	}
+
+	ptr = erofs_read_metabuf(&buf, inode->i_sb, map.m_pa,
+				 erofs_inode_in_metabox(inode));
+	if (IS_ERR(ptr))
+		return PTR_ERR(ptr);
+	len = min_t(loff_t, iov_iter_count(to),
+		    i_size_read(inode) - iocb->ki_pos);
+	copied = copy_to_iter(ptr, len, to);
+	erofs_put_metabuf(&buf);
+	if (!copied)
+		return -EFAULT;
+	iocb->ki_pos += copied;
+	return copied;
+}
+
 static ssize_t erofs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct inode *inode = file_inode(iocb->ki_filp);
@@ -444,8 +486,28 @@ static ssize_t erofs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (!iov_iter_count(to))
 		return 0;
 
-	if (IS_ENABLED(CONFIG_FS_DAX) && IS_DAX(inode))
-		return dax_iomap_rw(iocb, to, erofs_iomap_next);
+	if (IS_ENABLED(CONFIG_FS_DAX) && IS_DAX(inode)) {
+		loff_t tail;
+		size_t count, dax_len;
+		ssize_t ret, tail_ret;
+
+		if (EROFS_I(inode)->datalayout != EROFS_INODE_FLAT_INLINE)
+			return dax_iomap_rw(iocb, to, erofs_iomap_next);
+
+		tail = erofs_inline_tail_off(inode);
+		if (iocb->ki_pos >= tail)
+			return erofs_dax_read_inline(iocb, to);
+
+		count = iov_iter_count(to);
+		dax_len = min_t(loff_t, count, tail - iocb->ki_pos);
+		iov_iter_truncate(to, dax_len);
+		ret = dax_iomap_rw(iocb, to, erofs_iomap_next);
+		iov_iter_reexpand(to, count - (dax_len - iov_iter_count(to)));
+		if (ret < 0 || ret != dax_len || !iov_iter_count(to))
+			return ret;
+		tail_ret = erofs_dax_read_inline(iocb, to);
+		return tail_ret < 0 ? ret : ret + tail_ret;
+	}
 
 	if ((iocb->ki_flags & IOCB_DIRECT) && inode->i_sb->s_bdev) {
 		struct erofs_iomap_iter_ctx iter_ctx = {
@@ -468,9 +530,58 @@ const struct address_space_operations erofs_aops = {
 };
 
 #ifdef CONFIG_FS_DAX
+/*
+ * Fault only the single inline tail page without invoking filemap_fault().
+ * filemap_fault() runs mmap readahead (including backward read-around and
+ * VM_HUGEPAGE 2 MiB alignment), which would insert page cache folios into
+ * indices < tail in i_mapping->i_pages, clobbering existing DAX entries or
+ * causing SIGBUS on subsequent DAX faults.
+ */
+static vm_fault_t erofs_dax_tail_fault(struct vm_fault *vmf)
+{
+	struct file *file = vmf->vma->vm_file;
+	struct address_space *mapping = file->f_mapping;
+	struct inode *inode = mapping->host;
+	pgoff_t index = vmf->pgoff;
+	struct folio *folio;
+
+	if (unlikely(index >= DIV_ROUND_UP(i_size_read(inode), PAGE_SIZE)))
+		return VM_FAULT_SIGBUS;
+
+retry:
+	filemap_invalidate_lock_shared(mapping);
+	folio = read_mapping_folio(mapping, index, file);
+	filemap_invalidate_unlock_shared(mapping);
+	if (IS_ERR(folio))
+		return vmf_error(PTR_ERR(folio));
+
+	folio_lock(folio);
+	if (unlikely(folio->mapping != mapping)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		goto retry;
+	}
+	vmf->page = folio_file_page(folio, index);
+	return VM_FAULT_LOCKED;
+}
+
 static vm_fault_t erofs_dax_huge_fault(struct vm_fault *vmf,
 		unsigned int order)
 {
+	struct inode *inode = file_inode(vmf->vma->vm_file);
+
+	if (EROFS_I(inode)->datalayout == EROFS_INODE_FLAT_INLINE) {
+		loff_t pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+		loff_t tail = erofs_inline_tail_off(inode);
+
+		if (pos >= tail) {
+			if (order)
+				return VM_FAULT_FALLBACK;
+			return erofs_dax_tail_fault(vmf);
+		}
+		if (order && pos + (1UL << (order + PAGE_SHIFT)) > tail)
+			return VM_FAULT_FALLBACK;
+	}
 	return dax_iomap_fault(vmf, order, NULL, NULL, erofs_iomap_next);
 }
 
diff --git a/fs/erofs/inode.c b/fs/erofs/inode.c
index 26ea3790ff21..b247cc71134b 100644
--- a/fs/erofs/inode.c
+++ b/fs/erofs/inode.c
@@ -214,7 +214,9 @@ static int erofs_read_inode(struct inode *inode)
 	inode->i_flags &= ~S_DAX;
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && S_ISREG(inode->i_mode) &&
 	    (vi->datalayout == EROFS_INODE_FLAT_PLAIN ||
-	     vi->datalayout == EROFS_INODE_CHUNK_BASED))
+	     vi->datalayout == EROFS_INODE_CHUNK_BASED ||
+	     (vi->datalayout == EROFS_INODE_FLAT_INLINE &&
+	      erofs_inline_tail_off(inode))))
 		inode->i_flags |= S_DAX;
 err_out:
 	erofs_put_metabuf(&buf);
@@ -255,7 +257,8 @@ static int erofs_fill_inode(struct inode *inode)
 		return 0;
 	}
 
-	mapping_set_large_folios(inode->i_mapping);
+	if (!IS_DAX(inode))
+		mapping_set_large_folios(inode->i_mapping);
 	aops = erofs_get_aops(inode);
 	if (IS_ERR(aops))
 		return PTR_ERR(aops);
diff --git a/fs/erofs/internal.h b/fs/erofs/internal.h
index c16dfa752cf9..22414c9e0568 100644
--- a/fs/erofs/internal.h
+++ b/fs/erofs/internal.h
@@ -293,6 +293,20 @@ struct erofs_inode {
 
 #define EROFS_I(ptr)	container_of(ptr, struct erofs_inode, vfs_inode)
 
+/*
+ * Start of the tail block of a FLAT_INLINE inode (packed inline right after
+ * the on-disk inode).  Everything below it is stored in plain data blocks and
+ * can be mapped with DAX; the tail block itself lives in the metadata block
+ * and has to go through the page cache.
+ */
+static inline erofs_off_t erofs_inline_tail_off(struct inode *inode)
+{
+	if (EROFS_I(inode)->datalayout != EROFS_INODE_FLAT_INLINE ||
+	    !inode->i_size)
+		return inode->i_size;
+	return round_down(inode->i_size - 1, i_blocksize(inode));
+}
+
 static inline bool erofs_inode_in_metabox(struct inode *inode)
 {
 	return EROFS_I(inode)->nid & BIT_ULL(EROFS_DIRENT_NID_METABOX_BIT);
diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bce0b..c07400ad12df 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -1199,8 +1199,17 @@ static int erofs_show_options(struct seq_file *seq, struct dentry *root)
 
 static void erofs_evict_inode(struct inode *inode)
 {
-	if (IS_DAX(inode))
+	if (IS_DAX(inode)) {
+		/*
+		 * The inline tail of a FLAT_INLINE inode is cached as a regular
+		 * folio among the DAX entries; drop it first since
+		 * dax_break_layout_final() only expects DAX entries.
+		 */
+		if (EROFS_I(inode)->datalayout == EROFS_INODE_FLAT_INLINE)
+			truncate_inode_pages(&inode->i_data,
+					     erofs_inline_tail_off(inode));
 		dax_break_layout_final(inode);
+	}
 	erofs_ishare_free_inode(inode);
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
-- 
2.43.7


