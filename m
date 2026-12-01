Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1F9606A31A
	for <linux-erofs@archiver.kernel.org>; Tue,  1 Dec 2026 13:02:09 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf1Hz12qnz3d2S;
	Wed, 02 Dec 2026 00:02:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.147.23.51
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796130127;
	cv=none; b=GMYqKQwTzYfkiyEMWVQfcc21flRTeSn80kLjLNe6Ddpk/7+5sTbwBbX7FodTvlAIQ4J5Bd62EHc40xhK0zizk7Nizgr+GwAyvA5AkZkjaWhGKIzKsii1V+8DSJwIuZbxa8zMmaHsG/mGbdoAjJlZA1Hmf3xUc9FtIvbVooh15Q3y3YLn7dG7gVEjzQLvXGHgAfQMHQqRnu9cw2fG38gvFtR5R387X44R71X678R8HPtOn//nIDTsrJ9KhpeqSyeqfIlSFQ6NtXAdthBOpxzHbZitLCH6frJsmwE3e/FJrmlngolw8YgeR7cni0kmIWah87M38O4Wg8K7LqbL3l0UpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796130127; c=relaxed/relaxed;
	bh=TujBuiMpkAEMh38D46mYByjHA8UAetqTYvzmfzwDmsc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=bvroe91Sqg29X8f3dy2RCGa30V4M1QlPpdqx0riiRTSbgh8Io57eeOMHfQ6Bz1JZNEPvFuAyBms4dT7Zqd3IAPYsU7bHwZsEHojDfxiw4pkab+3EbiUm0aleTwNs1nQl5wt/+kE4b0FPNPgHAahojRnWRguyiDywXOIjrNSRWLKqYCFz2I2ojKNJ7HN7Am2nqTA5LhmE9lIKgIFnXsf+1afdGjCCeliqy+6GDFvCcTnIEpdImPnXlBSnrx5GdYjPm7w8TwMU5zLz94yWsQhtT3UGgOIZjuco1Wz4+ve5alRenflEVc8W2scgzaIdk38989T7p4v7dzbl/ugX+M5sgA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lge.com; spf=pass (client-ip=156.147.23.51; helo=lgeamrelo11.lge.com; envelope-from=seula2.lee@lge.com; receiver=lists.ozlabs.org) smtp.mailfrom=lge.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lge.com (client-ip=156.147.23.51; helo=lgeamrelo11.lge.com; envelope-from=seula2.lee@lge.com; receiver=lists.ozlabs.org)
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf1Hy04wGz3clw
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 00:02:04 +1100 (AEDT)
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.51 with ESMTP; 1 Dec 2026 22:02:01 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: seula2.lee@lge.com
Received: from unknown (HELO aotp..) (10.157.70.65)
	by 156.147.1.126 with ESMTP; 1 Dec 2026 22:02:01 +0900
X-Original-SENDERIP: 10.157.70.65
X-Original-MAILFROM: seula2.lee@lge.com
From: Seula Lee <seula2.lee@lge.com>
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org,
	Seula Lee <seula2.lee@lge.com>
Subject: [PATCH v2] erofs-utils: lib: disallow incremental builds with existing fragments
Date: Tue,  1 Dec 2026 22:01:59 +0900
Message-Id: <20261201130159.1459418-1-seula2.lee@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <aw3ZrbA9QUJwY2a-@XiangdeMacBook-Pro.local>
References: <aw3ZrbA9QUJwY2a-@XiangdeMacBook-Pro.local>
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

On incremental builds, the old packed inode is only partially loaded
into the temporary packed file, but the new packed inode is built from
the whole file, so existing fragments become zeroes:

$ mkfs.erofs -zlz4 -Efragments img.erofs dir1
$ mkfs.erofs -zlz4 -Efragments --incremental=data img.erofs dir2
$ fsck.erofs --extract=out img.erofs && cmp dir1/a1 out/a1
dir1/a1 out/a1 differ: byte 1, line 1

Using `--xattr-prefix` or `--zD` without `-Efragments` also triggers
the issue.

Refuse such builds for now until the old fragment data can be reused.

Fixes: f511cfbbc0da ("erofs-utils: introduce fragment cache")
Suggested-by: Gao Xiang <xiang@kernel.org>
Signed-off-by: Seula Lee <seula2.lee@lge.com>
---
Hi Xiang,

Thanks for the review.  I've updated the patch to just return
-EOPNOTSUPP for now instead of rewriting the packed inode.

The check is in erofs_importer_load_tree() next to the metabox one,
because erofs_packedfile_init() doesn't know whether it's an
incremental build.  Let me know if you'd prefer it elsewhere.

Thanks.

v2:
 - refuse such builds instead of rewriting the whole packed inode.

v1: https://lore.kernel.org/r/20261130015153.1063115-1-seula2.lee@lge.com
---
 lib/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/inode.c b/lib/inode.c
index ad6f081..a61162a 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -2365,6 +2365,12 @@ int erofs_importer_load_tree(struct erofs_importer *im, bool rebuild,
 		erofs_err("Metadata-compressed filesystems don't implement incremental builds for now");
 		return -EOPNOTSUPP;
 	}
+	if (__erofs_unlikely(incremental && im->sbi->packedinode &&
+			     erofs_sb_has_fragments(im->sbi) &&
+			     im->sbi->packed_nid > 0)) {
+		erofs_err("Incremental builds with an existing packed inode are not supported for now");
+		return -EOPNOTSUPP;
+	}
 
 	return erofs_mkfs_build_tree(&((struct erofs_mkfs_btctx) {
 		.im = im,

base-commit: 7e52cbffa83fbe9eb10bbf110cb12d503a048081
-- 
2.53.0


