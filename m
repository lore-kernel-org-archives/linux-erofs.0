Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F1E606A320
	for <linux-erofs@archiver.kernel.org>; Tue,  1 Dec 2026 13:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=BQNPf6MI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2Wb40mMz3dHL;
	Wed, 02 Dec 2026 00:57:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=89.108.82.222
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796133435;
	cv=none; b=PePf43xTuN03V4bHLlYGWlgnRM+Zv2M9YkqsjVn+fOikOl+MmjT/soMEFx70Lv8FUI29XDsCtbZFmEVIf+OZ7dgbdN3leNVFS1L6HTYRC7kf5ENkVFzBryGD77iCKTHqKop4yxFmH4Hl3w9u4qMNTs9T8Mq4VOxvjPN/0VxslJfFgLpGMWMOa88W0bWsGm8toJMt/UVQFLpku9Y/e49ljmR03ZX1UQ0vjfydO99gmyx0+nXIYJP7UGh5Cq0hYyqBmT7TrubOTYSIdOkhkL043aUtdp4LyodRhz9fCj46zE52Qbn+DshH1a6yLxf0d6qGeGDS9wm7mThmBaXLvUpvlA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796133435; c=relaxed/relaxed;
	bh=Upe/6pc9vtWlRDSLy+85XX1qHQS7hFnGGqSsX+HLUYw=;
	h=Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc; b=WOzq1CeIPpDLd8+mP9uiYDWi8fI8IFePPzZv0o75CcTZb+DlGxGplq3GxDf6yfvzfax+xlED+0jTKiaqkDRQ0SBovOiLQlKU53hZR2XNTTy+xPLPvvSn/h6Igq6V7B+GfX7VlOKECLolSzsbYa2XRhW1/kS1N59jYTA8haHTO467qspDVBTGwhd01y7EFaWfEeRm6yf8lOuPFjcaEZ0klGh2tjYu9DkjEFdV4NqYsMDkC4rTES9XkdHEtOF4dm38K9ClXzRWmRInS+zMTbAln+VKH/HnQiSG2WUuLpsoIalpXsycrGPjwzbP6NrRr+bRKMjUB9g0T/yt4Ika8waoDw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=massivetech.ru; dkim=pass (2048-bit key; unprotected) header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=BQNPf6MI; dkim-atps=neutral; spf=pass (client-ip=89.108.82.222; helo=mail.shopvds.ru; envelope-from=info@massivetech.ru; receiver=lists.ozlabs.org) smtp.mailfrom=massivetech.ru
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=massivetech.ru
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=BQNPf6MI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=massivetech.ru (client-ip=89.108.82.222; helo=mail.shopvds.ru; envelope-from=info@massivetech.ru; receiver=lists.ozlabs.org)
Received: from mail.shopvds.ru (mail.shopvds.ru [89.108.82.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf2WZ3v32z3dHK
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 00:57:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=massivetech.ru; s=dkim; h=Cc:To:Subject:Date:From:References:In-Reply-To:
	Message-ID:Sender:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Upe/6pc9vtWlRDSLy+85XX1qHQS7hFnGGqSsX+HLUYw=; b=BQNPf6MIU0HmF++yhrWsV5Gsuf
	Cda7rxbThtw2xK3W/60w2P4/N0jXfky8p6BB2wwVc+gJSHxb2uTwto95fC4759KyWQceOTBiMVadh
	aOF/NvWc8Ms0PrNEpTu1nThtA6EoR7TgL5vUnK7IgEiTXmRTDDUOv3RfNHKgIKoXJdn1SCDDn2EPM
	SiL0mhAh3n3r8lknt6/CI6KlPM/LDifZSxeAv0ztLAZxTplkgmFiRjJNnf1neAk8M5UrfWLQvucf8
	aG8RnwyBG+5pNUNC1Ros7Bw+kXtyTEFo+vmVZjvXK3ReqYDtvoBebZin+CdzweTr3cCHKln+PWdMu
	FPUs0tFg==;
Received: from root by panel.shopvds.ru with local (Exim 4.97)
	(envelope-from <info@massivetech.ru>)
	id 1xYO0Q-0000000FxHn-1JYi;
	Tue, 01 Dec 2026 16:34:50 +0300
Message-ID: <66c696d294765fa5692ba07a5dcc4e7a2b41887f.1796132090.git.info@massivetech.ru>
In-Reply-To: <cover.1796132090.git.info@massivetech.ru>
References: <cover.1796132090.git.info@massivetech.ru>
From: Konstantin Adzer <info@massivetech.ru>
Date: Tue, 1 Dec 2026 16:06:10 +0300
Subject: [PATCH 2/3] hfs: return ERR_PTR() from hfs_iget()
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Dan Williams <djbw@kernel.org>,
    Vishal Verma <vishal.l.verma@intel.com>,
    Dave Jiang <dave.jiang@intel.com>,
    Alison Schofield <alison.schofield@intel.com>,
    Eric Van Hensbergen <ericvh@kernel.org>,
    Latchesar Ionkov <lucho@ionkov.net>,
    Dominique Martinet <asmadeus@codewreck.org>,
    Christian Schoenebeck <linux_oss@crudebyte.com>,
    David Sterba <dsterba@suse.com>,
    David Howells <dhowells@redhat.com>,
    Marc Dionne <marc.dionne@auristor.com>,
    Luis de Bethencourt <luisbg@kernel.org>,
    Salah Triki <salah.triki@gmail.com>,
    Chris Mason <mason@kernel.org>,
    Ilya Dryomov <idryomov@gmail.com>,
    Alex Markuze <amarkuze@redhat.com>,
    Xiubo Li <xiubo.li@clyso.com>,
    Viacheslav Dubeyko <slava@dubeyko.com>,
    Jan Harkes <jaharkes@cs.cmu.edu>,
    coda@cs.cmu.edu,
    Nicolas Pitre <nico@fluxnic.net>,
    Tyler Hicks <code@tyhicks.com>,
    Gao Xiang <xiang@kernel.org>,
    Chao Yu <chao@kernel.org>,
    Yue Hu <zbestahu@gmail.com>,
    Jingbo Xu <jefflexu@163.com>,
    Sandeep Dhavale <dhavale@google.com>,
    Hongbo Li <hongbohbli@tencent.com>,
    Chunhai Guo <guochunhai@vivo.com>,
    Jan Kara <jack@suse.cz>,
    "Theodore Ts'o" <tytso@mit.edu>,
    Andreas Dilger <adilger.kernel@dilger.ca>,
    Baokun Li <libaokun@linux.alibaba.com>,
    Ojaswin Mujoo <ojaswin@linux.ibm.com>,
    "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
    Zhang Yi <yi.zhang@huawei.com>,
    Jaegeuk Kim <jaegeuk@kernel.org>,
    Miklos Szeredi <miklos@szeredi.hu>,
    Andreas Gruenbacher <agruenba@redhat.com>,
    John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
    Yangtao Li <frank.li@vivo.com>,
    Richard Weinberger <richard@nod.at>,
    Anton Ivanov <anton.ivanov@cambridgegreys.com>,
    Johannes Berg <johannes@sipsolutions.net>,
    Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>,
    David Woodhouse <dwmw2@infradead.org>,
    Dave Kleikamp <shaggy@kernel.org>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>,
    Trond Myklebust <trondmy@kernel.org>,
    Anna Schumaker <anna@kernel.org>,
    Ryusuke Konishi <konishi.ryusuke@gmail.com>,
    Namjae Jeon <linkinjeon@kernel.org>,
    Hyunchul Lee <hyc.lee@gmail.com>,
    Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    Mark Fasheh <mark@fasheh.com>,
    Joel Becker <jlbec@evilplan.org>,
    Joseph Qi <joseph.qi@linux.alibaba.com>,
    Heming Zhao <heming.zhao@suse.com>,
    Mike Marshall <hubcap@omnibond.com>,
    Martin Brandenburg <martin@omnibond.com>,
    Amir Goldstein <amir73il@gmail.com>,
    Anders Larsen <al@alarsen.net>,
    Paulo Alcantara <pc@manguebit.org>,
    Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>,
    Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>,
    Phillip Lougher <phillip@squashfs.org.uk>,
    Zhihao Cheng <chengzhihao1@huawei.com>,
    Jori Koolstra <jkoolstra@xs4all.nl>,
    Damien Le Moal <dlemoal@kernel.org>,
    Naohiro Aota <naohiro.aota@wdc.com>,
    Johannes Thumshirn <jth@kernel.org>,
    Johannes Weiner <hannes@cmpxchg.org>,
    "Michal Koutný" <mkoutny@suse.com>,
    linux-doc@vger.kernel.org,
    nvdimm@lists.linux.dev,
    linux-cxl@vger.kernel.org,
    v9fs@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-afs@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-btrfs@vger.kernel.org,
    ceph-devel@vger.kernel.org,
    codalist@coda.cs.cmu.edu,
    ecryptfs@vger.kernel.org,
    linux-erofs@lists.ozlabs.org,
    linux-ext4@vger.kernel.org,
    linux-f2fs-devel@lists.sourceforge.net,
    fuse-devel@lists.linux.dev,
    gfs2@lists.linux.dev,
    linux-um@lists.infradead.org,
    linux-mtd@lists.infradead.org,
    jfs-discussion@lists.sourceforge.net,
    driver-core@lists.linux.dev,
    linux-nfs@vger.kernel.org,
    linux-nilfs@vger.kernel.org,
    ntfs@lists.linux.dev,
    ntfs3@lists.linux.dev,
    ocfs2-devel@lists.linux.dev,
    devel@lists.orangefs.org,
    linux-unionfs@vger.kernel.org,
    linux-cifs@vger.kernel.org,
    samba-technical@lists.samba.org,
    cgroups@vger.kernel.org
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

hfs_iget() returns NULL both for a catalog record that is neither a
file nor a directory and for a failed iget5_locked(). hfs_lookup() turns
that into -EACCES and hfs_fill_super() into -EINVAL.

Return ERR_PTR(-EIO) for the unexpected record type, the error
hfs_read_inode() returns for a bad record, and ERR_PTR(-ENOMEM) for a
failed iget5_locked(), and pass the error on in both callers, so that
hfs_iget() can forward the error of iget5_locked() once that returns
ERR_PTR().

Signed-off-by: Konstantin Adzer <info@massivetech.ru>
---
 fs/hfs/dir.c   | 2 --
 fs/hfs/inode.c | 8 +++++---
 fs/hfs/super.c | 4 +++-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/hfs/dir.c b/fs/hfs/dir.c
index f6b97da19788..b6b8945712a9 100644
--- a/fs/hfs/dir.c
+++ b/fs/hfs/dir.c
@@ -35,8 +35,6 @@ static struct dentry *hfs_lookup(struct inode *dir, struct dentry *dentry,
 			inode = ERR_PTR(res);
 	} else {
 		inode = hfs_iget(dir->i_sb, &fd.search_key->cat, &rec);
-		if (!inode)
-			inode = ERR_PTR(-EACCES);
 	}
 	hfs_find_exit(&fd);
 	return d_splice_alias(inode, dentry);
diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 7e590e1308ea..b836b2f8d544 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -433,7 +433,7 @@ static int hfs_read_inode(struct inode *inode, void *data)
  *
  * Given the MDB for a HFS filesystem, a 'key' and an 'entry' in
  * the catalog B-tree and the 'type' of the desired file return the
- * inode for that file/directory or NULL.  Note that 'type' indicates
+ * inode for that file/directory or an ERR_PTR().  Note that 'type' indicates
  * whether we want the actual file or directory, or the corresponding
  * metadata (AppleDouble header file or CAP metadata file).
  */
@@ -451,10 +451,12 @@ struct inode *hfs_iget(struct super_block *sb, struct hfs_cat_key *key, hfs_cat_
 		cnid = be32_to_cpu(rec->file.FlNum);
 		break;
 	default:
-		return NULL;
+		return ERR_PTR(-EIO);
 	}
 	inode = iget5_locked(sb, cnid, hfs_test_inode, hfs_read_inode, &data);
-	if (inode && (inode_state_read_once(inode) & I_NEW))
+	if (!inode)
+		return ERR_PTR(-ENOMEM);
+	if (inode_state_read_once(inode) & I_NEW)
 		unlock_new_inode(inode);
 	return inode;
 }
diff --git a/fs/hfs/super.c b/fs/hfs/super.c
index 7abc0e61a222..809da672fb0f 100644
--- a/fs/hfs/super.c
+++ b/fs/hfs/super.c
@@ -378,8 +378,10 @@ static int hfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	res = -EINVAL;
 	root_inode = hfs_iget(sb, &fd.search_key->cat, &rec);
 	hfs_find_exit(&fd);
-	if (!root_inode)
+	if (IS_ERR(root_inode)) {
+		res = PTR_ERR(root_inode);
 		goto bail_no_root;
+	}
 
 	if (is_bad_inode(root_inode)) {
 		iput(root_inode);
-- 
2.56.1


