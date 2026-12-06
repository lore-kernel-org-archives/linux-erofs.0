Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E20606A321
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 18:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOKaFUzP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDvl6NL8z2xKQ;
	Mon, 07 Dec 2026 05:55:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796583347;
	cv=none; b=MHL47qKjfMdjPesHZiLxz87b1x45KvquqceM9mQKX78d8z7b3P6L/FPgZko6WXwuxafJUu4ZtzmRkLU7/YheeAuqcQolbdy6QD20BICWyhvNCmBpMiIyirTZrAxtK90ENoicthdrZofe+98JT29bCYiHEOZcuAPZ/+SYEOYpnPZEVzrjpvqQfQ+1ha/3hCbYxpVp0vZxGKPLZ8U6dNJiVGyuR7HYbr1nfZ7Tlv2/4vdy0R95egRzGADtB/mouxP2qRcKuyEagBwWUMFFfKuE32EVs8yYjAynjHUCBAAOiYHuZpHzRXSzjrqpOfvcKQUSU/uD38e0rYDV92Rq40N9Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796583347; c=relaxed/relaxed;
	bh=x0yn6cL5W8l0GBbZs0uAvxuTKJCVcIuc9vSFL13Nrmg=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=UrBCMNL+eqMVvHg9o9lYCmlsHhkeWHaDQbWlL0nvFPD3qqtlpNiDIwNc2LbDM3fYPIEVOkfKs8gOWtLDW2th8Km3He22Ml1hJQ7pOIMGMz8uWTfRCRbJ34uQxQeVP6UhgUIh9wPgDcKGw8K0XxzF06h9KG4rqBTSZDkVFWS0ybM3fbc72tzIvke9TI1HJBdOUMm6VbMsosBX3t0puxIAvqxWdUjWx3a9aU/17iY0ZT+Ppw2F8JZMVzOvv3vloxgPmGHoSqgTPtvn34MzmyHVZdIMWVR6BFz4epIq7SpAqTBZtq3Y5q3dsTPS9UY6LwHgDsHaA6QtGzgKtMI5D28yTQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOKaFUzP; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOKaFUzP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDvk56Hwz2xGF
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 05:55:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 975E2422AA
	for <linux-erofs@lists.ozlabs.org>; Sun,  6 Dec 2026 18:55:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD241F00A11;
	Sun,  6 Dec 2026 18:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583343;
	bh=x0yn6cL5W8l0GBbZs0uAvxuTKJCVcIuc9vSFL13Nrmg=;
	h=From:Subject:Date:To:Cc;
	b=HOKaFUzPtDup8E78KkHtzadZ+mvSZIhiX8un4NsNXtw+qJqE7A6Lqs+rGKiDtHpFv
	 kXCp36Em5GTx6OeY9nelMgEL8IkQXx+quRoRSATtqMJLozFKSmioehemYebVOPHbxp
	 G9k60w8CsRja38f+23jzEjK9OCwPJSlUiv7/6p5OEBghUbJuvASNJ0EiBcYwYYGVvK
	 Zh3Tngp718E/rcxYcoDz23nptNolahTdtyz+tEffKg6zSxm7dhLA7BcPKNuEnVLuMt
	 yNwKHCSaXDfLjwtl6ooPPL+tkq/hhhS0UoTCy0Rh339gez5dwviD0ALlizXtdOJJOB
	 DCt5pAK0Pl2JA==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/2] erofs-utils: lib: fix uncompressed tails of interlaced
 inodes
Date: Sun, 06 Dec 2026 19:55:31 +0100
Message-Id: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBAAv0L2bGPpAYJfMR627VJWSSHbQoyEv
 9vqcSaTOSCRMCW4NQcI7Zx4iQXaSwNuwhhIsS8MRpuuNbpTI78Vx0wyoyOvPhl5XtG9OAbVkx1
 Q9+PgjYFyWIVK/rvfH39Om32Sy3VZC4uJlBWMbqpqEQ4cr552OM8vphn4s5wAAAA=
X-Change-ID: 20261206-fix-interlaced-ztailpacking-7eb9a07f9d22
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3148; i=brauner@kernel.org;
 h=from:subject:message-id; bh=QkkZnUorXgJCZwSfNMGZmPvO95cLYgbisTM7qnR9b7I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFa+ncNoEALI/5Gz+Od6T44b3dVIKMLGiXb2In
 NKKzvgRTGqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxWvpwAKCRCOsFbVPuyx
 LaLmD/0Ynzv1zWwrxxnhravgbZ2aZSPbaAo2cZWjnbMDjf0tUgcorBjUO9qRTFCTIqwqI3iML6O
 wIhK807LaxBm3KOGLlOqL3a4t/wHdI8c3UEI/A5uk5EiWj0IyCcxGXpfXyLjQ9plmiB4978hBdd
 Z1+sKuLIAEYR0R6m0U4rdw/5rXbZ+JKkO/7AKjUnJhl8buHyBFpyg4mUB0AOdfb3CKS+ameRbtL
 zIhwf7DX5vLvDAVE3RRe4wtGuOqlSQzjlzpt4ZQndgF8WXSxFZQklchFFva6R8VnvIhM+uhdsnA
 oV3WYzgz5PBm9uNrxPlSi1XzQgPRKZ9nYLj6mX/tV+f0edii6BMb1vIIsrLw/UG9n/p+PkTVFZZ
 Azo0x227lNct/rU9xK0D5xQHMreXIy8UwLzxUAJWP5cNaTTlVnKOwpSmLYAsdrf0LHoTrQSqGLa
 +0a/vNi+PeGKR33aaNySY90Fw0xup4ubT06WYkWqjc/hFh8Vd7ieOf48mUHB3hhmnj4a7/g2gmH
 T0isrSUlXEc8lX4wv+2hQbw6nj7K98Pab1ko2XZCPRp217kkQ+i7fD8YwhO0m352u5uPK3OcU3N
 JaOuff4iSeY8pMF5T1wqthdGj58+wR6/q1LJORMIdvjHIy1KOftoEhk15RV/8fpZlQmJ1C31AKs
 50Xstp/2HnTgaQQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With -Efragments, and without -Ededupe, compressed inodes get
Z_EROFS_ADVISE_INTERLACED_PCLUSTER, the packed inode included. The
packed inode can't put its own tail into a fragment though. So with
-Eztailpacking a tail of less than a block that doesn't compress is
inlined as is. That's a plain pcluster and it isn't interlaced. It's
been like that since fragments were added in v1.6.

Kernel commit 862427ebb81d ("erofs: fix interlaced ztailpacking
pclusters") says that mkfs.erofs never generates such pclusters. It
does, and there are two bugs around them:

(1) Our reader treats the inline tail as interlaced and rotates it. The
    files whose fragments sit in the tail come back wrong and we can
    read past the end of the input buffer. That hits fsck.erofs
    --extract, dump.erofs --cat and erofsfuse. Kernels without
    862427ebb81d misread such images the same way. The first patch
    ports the kernel fix and refuses interlaced input that isn't
    exactly one block.

(2) If the tail doesn't fit into the rest of the block where the
    inode's metadata ends, mkfs.erofs drops the inline pcluster and
    writes the tail as is into a block of its own. That's no longer
    inline, so every reader, the fixed ones included, treats it as
    interlaced and rotates it. The second patch stops inlining
    uncompressed tails of inodes with interlaced pclusters.

I could've kept inlining the tail where it fits, since 862427ebb81d
reads it correctly and it went to stable down to 6.1, which is where
interlaced pclusters came in. But a kernel that hasn't been updated
still misreads it. So I'd rather spend a block on the packed inode and
build images that read back correctly everywhere. Images only change
with -Efragments,ztailpacking, and only where a tail doesn't compress.

Images that already have the second layout can't be fixed on the read
side. Nothing tells such a tail apart from a properly interlaced
pcluster, so they have to be rebuilt.

The reproducers are in the commit messages. I also built images of a
few trees with mkfs.erofs before the series, after the first patch and
after the second, and extracted every image with each of the three
fsck.erofs builds: lz4hc, zstd, lzma, -C65536, dedupe, 48bit, -b1024
and --workers=1. Every image the new mkfs.erofs builds reads back
correctly with all three. Of 24 images with a big packed inode, the old
reader gets 20 of the old mkfs.erofs's images wrong. With the first
patch it's 11, and those are the second layout. valgrind shows
invalid reads in z_erofs_decompress() with the old reader and none with
the new one.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (2):
      erofs-utils: lib: fix interlaced ztailpacking pclusters
      erofs-utils: lib: don't inline uncompressed tails of interlaced inodes

 lib/compress.c   | 7 ++++++-
 lib/decompress.c | 7 +++++--
 lib/zmap.c       | 3 ++-
 3 files changed, 13 insertions(+), 4 deletions(-)
---
base-commit: 5f61b0fd301c7e7cf7db11b9ddf800a4b1810565
change-id: 20261206-fix-interlaced-ztailpacking-7eb9a07f9d22


