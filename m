Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E27606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 02:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFwJtYIm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzZ2Z0Fbcz2yng;
	Wed, 30 Dec 2026 13:36:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798598181;
	cv=none; b=XLbLp7QfALPKvoYoZkRWenice/OKtQJlGMZicj5HSzBCJbYGztvKPedfwGUQMpOxEPRmag74YvnfLmvNyocsLHr+DfOzwwv6uMPW91AbvrSK4KDRpkRfwtcpLe4yKdUtXrjcP/0cEYtZ+I13wzZGDS6nN7jpitBwcsHhjmSJ59s74At50G4tEU2OXDVjDQTd5gA60ZeanA7h9XThfHr10kqINhoVXRFhdjvxIpZ9dGOul2v9wnr+3NmcamF9f1XkZv/PeiXXEVlpfKBbEowQINiTpXpvLvnEpd/pCuPoumds17/hD4/n2VD0aw8kRJ5WMj8YvGnLD3yEDc0UGhtqBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798598181; c=relaxed/relaxed;
	bh=VDJevHsw5T3CcZBt3XuB9OiK53tppXLLicIdYMSRIww=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FL3pCaMpgdmsCXAx8o0hLL+LLy4aMQ8577WnnlUBGU9BIJ0wKrS/dfyGqPq3FitKw8G0RxKRe0DYju3KeyuJ/kitdkd0MH5Go+kXAjU/dgN8TUbR6awpUxdE7sh4xio7Tf7RO5pFxzUwuaVmwl38ozFqa+aLAGPSynno5dMdYDNrqZcztXkJ57tQFComxzL35kRVM1LtT201c4SDMzivmkGe1e2e8+zPf3+LAr3J0PrCrIBZjdBaVMulFfcK7rhF6ei9J4GAZatd8kJsoLwxvqdzNzYkqh0bxeTyP1SM93qmhyT1ifa2Me/X9NWv9VtgLhDP/LhY6j2mU/pRcrFqxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFwJtYIm; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFwJtYIm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzZ2Y23wXz2xrC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 13:36:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F80B60E39
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 02:36:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E811F000DE;
	Wed, 30 Dec 2026 02:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598179;
	bh=VDJevHsw5T3CcZBt3XuB9OiK53tppXLLicIdYMSRIww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aFwJtYImotxKjx+msLLvDAPwzgEKYpMEpSnSIS8FQEL9zlK6NwPxQgAGmfxj+VU0w
	 5UWTda0uEraoNo3/tn1/DpdaFwBnAA0U52b1yKFPW0HCa9bfR8lBm36PwJoxDEIg9/
	 PILJ4FLpOdnBGumNunvQjoXGjYZ323UsNcKJ4UWSw8eSh+bAQdUrAuyctagwHjG4cB
	 tRlIdDGukU2nq6ObyLHZw/AjNxcOfHNQhdMCisUc2ISQFTE7CQngsU1vfZSd6aVxb5
	 VgDJNb8mPjW8EUlM7wKxRKq2/j47CfNjrHDPjNJIr5Mk1lf5whQaHpPl1XkzBcMnh4
	 WzndYKRgOvETQ==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH 4/5] erofs-utils: lib: clean up partial trees on import errors
Date: Wed, 30 Dec 2026 02:35:51 +0000
Message-ID: <20261230023553.33785-4-xiang@kernel.org>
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

Dropping the root inode after a TAR parse or rebuild error only frees
its immediate dentries.  Nested inodes and buffered file data remain
referenced, which can trigger the diskbuf cleanup assertion.

Share the partial-tree cleanup between TAR parsing and mkfs error
handling before tree dumping starts taking ownership of inode references.
Drop owned inode references, but skip borrowed placeholders and on-disk
NIDs.

Fixes: 95d315fd7958 ("erofs-utils: introduce tarerofs")
Fixes: cdd34def670b ("erofs-utils: mkfs: introduce rebuild mode")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/liberofs_rebuild.h |  2 ++
 lib/rebuild.c          | 17 +++++++++++++++++
 lib/tar.c              |  2 ++
 mkfs/main.c            |  8 +++++++-
 4 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/lib/liberofs_rebuild.h b/lib/liberofs_rebuild.h
index 38b0b82..66beb4a 100644
--- a/lib/liberofs_rebuild.h
+++ b/lib/liberofs_rebuild.h
@@ -20,6 +20,8 @@ struct erofs_rebuild_params {
 struct erofs_dentry *erofs_rebuild_get_dentry(struct erofs_inode *pwd,
 		char *path, bool aufs, bool *whout, bool *opq, bool to_head);
 
+void erofs_rebuild_cleanup_tree(struct erofs_inode *inode);
+
 int erofs_rebuild_load_tree(struct erofs_rebuild_params *params);
 
 int erofs_rebuild_load_basedir(struct erofs_inode *dir, u64 *nr_subdirs,
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 0184dd3..0a93cd5 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -243,6 +243,23 @@ struct erofs_dentry *erofs_rebuild_get_dentry(struct erofs_inode *pwd,
 					  to_head, 0);
 }
 
+void erofs_rebuild_cleanup_tree(struct erofs_inode *inode)
+{
+	struct erofs_dentry *d, *n;
+
+	list_for_each_entry_safe(d, n, &inode->i_subdirs, d_child) {
+		list_del(&d->d_child);
+		/* Unresolved entries borrow their parent inode, not a reference. */
+		if (d->type != EROFS_FT_UNKNOWN &&
+		    !(d->flags & EROFS_DENTRY_FLAG_VALIDNID) && d->inode) {
+			if (!is_dot_dotdot(d->name))
+				erofs_rebuild_cleanup_tree(d->inode);
+			erofs_iput(d->inode);
+		}
+		free(d);
+	}
+}
+
 static int erofs_rebuild_map_dev(struct erofs_rebuild_params *params,
 				 struct erofs_inode *inode, struct erofs_map_dev *mdev)
 {
diff --git a/lib/tar.c b/lib/tar.c
index c1db10b..6d26e48 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -1269,6 +1269,8 @@ out:
 		free(eh.path);
 	free(eh.link);
 	tarerofs_remove_xattrs(&eh.xattrs);
+	if (ret < 0)
+		erofs_rebuild_cleanup_tree(root);
 	return ret;
 
 invalid_tar:
diff --git a/mkfs/main.c b/mkfs/main.c
index 5006dec..caac4ae 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -1863,6 +1863,7 @@ int main(int argc, char **argv)
 	};
 	struct erofs_inode *root = NULL;
 	bool tar_index_512b = false;
+	bool tree_dump_started = false;
 	struct timeval t;
 	FILE *blklst = NULL;
 	int err;
@@ -2167,6 +2168,8 @@ int main(int argc, char **argv)
 		}
 	}
 
+	/* Dump jobs may take ownership of inode references from here on. */
+	tree_dump_started = true;
 	err = erofs_importer_load_tree(&importer, manifest_file ||
 				       source_mode != EROFS_MKFS_SOURCE_LOCALDIR,
 				       incremental_mode);
@@ -2208,8 +2211,11 @@ int main(int argc, char **argv)
 		fclose(vmdk_dcf);
 	}
 exit:
-	if (root)
+	if (root) {
+		if (!tree_dump_started)
+			erofs_rebuild_cleanup_tree(root);
 		erofs_iput(root);
+	}
 	z_erofs_dedupe_exit();
 	blklst = erofs_blocklist_close();
 	if (blklst)
-- 
2.47.3


