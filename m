Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72736606A31F
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 18:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KexU8sVy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDvm1Bcbz2xGF;
	Mon, 07 Dec 2026 05:55:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796583347;
	cv=none; b=eQilHMIXu0m+rvKoipMdcayNxPmX0Sx6JlfulavYn4il1Ua112bWVGoxRLv1PQrfWqP6Cr8ciHdR7Nu0zKod+RnA7woAYU44bDaahkrOuEqWoc1KydHmTajA8NiuH6G6yLeKvhDsl0QHS//B23atMUGAWOdfkHmzeRO+jiZOBE65GVlksKp5oLmb/7pWXtK3tu2cZcRfzN6JSm2ED3LSbycJdog9AxYujtDLIgHgcCRxp8ih7ROTnPWDD4o6+g1Ip3lk8mj4k1ovgJQzO60dbz6G92xmGPhxTKplU2alZiaNH5pmVQw+9L1KdSMLj2CoMgFRoG7tB8nNIyKKLp8WmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796583347; c=relaxed/relaxed;
	bh=fSe8R/+rgEKaYXY3NwtOtg7avO4XgHq3Ib2Tp4BdWrQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=YNvLaWJSFlzcOAKNUxM9aCjALAjsqIYqyu9H9fcQuRxEp47eRInMsaRMEaGXjKyz3ZZ2TFUjqFEIkA9Ot5GY17PYq0Fm0xwfUKSmn2Z6qBueKitHf2A0t7QioZpG6qP1on5YvwyvqbpnBfSmKDN7/jabKWFNE4+IyK55z9NXaNtP+dDgYnYHQ23hAgMTBCt1ZhBi4Ug3vuJIFMncSXL9kDIHMxPWtJcEyAEcH6j/l+0BLPSoBRA4NOUK+cmMbLEEcpIjjwm4WXthmLJWzR/bJV9KLAqFz8ptNwxWzKp6OBY7e47HASJTRZ3k9mFDgsh8w2gWuYAM9aqQtCekiTd3dw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KexU8sVy; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KexU8sVy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDvl0K12z2xGr
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 05:55:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08CAC44215
	for <linux-erofs@lists.ozlabs.org>; Sun,  6 Dec 2026 18:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C151F00A11;
	Sun,  6 Dec 2026 18:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583344;
	bh=fSe8R/+rgEKaYXY3NwtOtg7avO4XgHq3Ib2Tp4BdWrQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KexU8sVy4/gJ6Mji/TtqsBGVYB1KEkfDhnJuf2hyu9YxmdCvd4y/ToeBweGSO6u8d
	 COdVJH4rEH7pQSb/b+gZ5QKCmIUYKIWh2O3ShTm22i9FUv6dgW5BCGQoI6fuYAW0Rh
	 RXUHhCBHQxz815OlHjfkyeu31Zs9XNPh2MQh7QP2rpolf1szI6mVY0VbI1hkIYTLNL
	 wXLdtyn0BHVxkgjZRP/W5Q1FeMkogMFsyWV1YYPxHAPDcREJBojv4AUR3bgOy7hkCH
	 k510kpCf2XUwhNJ2ANqJOkw78CD6n94Ymxvcx0j9QB61XMBqtYA1IB9BnE8j/I+jem
	 aPwPOcnP7618A==
From: Christian Brauner <brauner@kernel.org>
Date: Sun, 06 Dec 2026 19:55:32 +0100
Subject: [PATCH 1/2] erofs-utils: lib: fix interlaced ztailpacking
 pclusters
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
Message-Id: <20261206-fix-interlaced-ztailpacking-v1-1-a65ca90699f3@kernel.org>
References: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
In-Reply-To: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3156; i=brauner@kernel.org;
 h=from:subject:message-id; bh=hBzdn/A1DjWPzy1hu9OCRtVFVVodbvz+f7JQM0WL2L8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFa+pkkw4tqb/z62T2WHRk0IwLfieflFAxJvbO
 Drr4zsEB3iJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxWvqQAKCRCOsFbVPuyx
 LccaEACeWF7pLZvmYubv8WDxldN+KK/9+Ylm44ccGf3j9otlO53tAsbsOrzZ1NkLIc60JoNUX0L
 Fc9fg+6OXuP60hh8ey790rjh3Q0n3ezLe1INuwd14nbZgEuldXegoxgsv4zPlPuJiFZdPEWpEaX
 Yy3bVocYPQOeW18oJd8utGNjbQDsxMzSxFNhP0mZNuC2cH6VhSFhr5RSrGymztK+qYWExCuNU1F
 AsLCxQ3wsq5aZGmKlmAk6lbhiAB9G/AZsirddsA92dS2iP8IGuSjAOv32uCjsB3fAU7KdgN+r2o
 RX4jJvp5TQr4AauhzmCTlcAx3RyJSlL/5AYnZ+X8w9IccCVJH7xNPtogKO/awUS9qcJ14Zg6/6Q
 3fvBz24o6s0zQxW8ps9EvpbpmJUF7w9tMVxGBjDNVGYwpB4IqL58KOsakB8fvTu7IJQbicS8k51
 RzKmNO50fYxukoqtCTu13etfIflCn6pHq3X7dAVdcvDoyIDs+6AJKdYNzZGkFrrE2rMHviQvC8i
 kVvNx27tdESHNSAEAXCfPl6vFzvajysXH5RqY/zBQ0hprxmlKUk7ehY8Lw0S5wYhAelKHL/0AD5
 t1js+1vTjL23LqQu01bTS4rCzw+SdWLfVMeslfMjMdLKs/9orLHH/D7tPXs7vPztMdsOLIQOJw2
 /8DP7RAXFysUHvA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Source kernel commit: 862427ebb81d1f6abbf74d799790e1694b37b187

The kernel commit says that mkfs.erofs never generates interlaced
ztailpacking pclusters but it does. With -Efragments every compressed
inode gets Z_EROFS_ADVISE_INTERLACED_PCLUSTER, the packed inode
included. The packed inode can't put its own tail into a fragment, so
with -Eztailpacking a tail of less than a block that doesn't compress
is inlined as is. That's a plain pcluster and it isn't interlaced.

Currently, we treat it as interlaced anyway. So z_erofs_decompress()
rotates the tail by the block offset where it starts. That gives back
garbage for the files whose fragments sit in the tail, and it can read
past the end of the input buffer which is only z_idata_size bytes. This
hits everything that reads file data through liberofs, so fsck.erofs
--extract, dump.erofs --cat and erofsfuse. fsck.erofs itself passes
because it has nothing to compare the data against. Kernels without the
commit above misread such images the same way.

For example:

    mkdir -p src/holes src/p
    head -c 1048576 /dev/zero > src/holes/inner
    head -c 10000 /dev/urandom > src/p/first
    head -c 7000 /dev/urandom > src/p/middle
    mkfs.erofs -zlz4hc -Efragments,ztailpacking img src
    fsck.erofs --extract=x img
    cmp src/p/middle x/p/middle

fsck.erofs succeeds but the end of p/middle comes back wrong.

Follow the kernel and only treat plain pclusters as interlaced if they
aren't inline. While at it, refuse interlaced input that isn't exactly
one block. Interlaced data wraps around within a whole block so anything
shorter is corrupted and we'd read past the end of the input buffer.

Fixes: 608058d8fc54 ("erofs-utils: fuse: support interlaced uncompressed pcluster")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/decompress.c | 7 +++++--
 lib/zmap.c       | 3 ++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/lib/decompress.c b/lib/decompress.c
index de5ec97..feb8f9c 100644
--- a/lib/decompress.c
+++ b/lib/decompress.c
@@ -541,8 +541,11 @@ int z_erofs_decompress(struct z_erofs_decompress_req *rq)
 		if (rq->decodedlength < rq->decodedskip)
 			return -EFSCORRUPTED;
 
-		/* XXX: should support inputsize >= erofs_blksiz(sbi) later */
-		if (rq->inputsize > erofs_blksiz(sbi))
+		/*
+		 * XXX: should support inputsize >= erofs_blksiz(sbi) later.
+		 * Interlaced data wraps around within a whole block.
+		 */
+		if (rq->inputsize != erofs_blksiz(sbi))
 			return -EFSCORRUPTED;
 
 		count = rq->decodedlength - rq->decodedskip;
diff --git a/lib/zmap.c b/lib/zmap.c
index 40a376b..45155e2 100644
--- a/lib/zmap.c
+++ b/lib/zmap.c
@@ -519,7 +519,8 @@ static int z_erofs_map_blocks_fo(struct erofs_inode *vi,
 			err = -EFSCORRUPTED;
 			goto out;
 		}
-		if (vi->z_advise & Z_EROFS_ADVISE_INTERLACED_PCLUSTER)
+		if ((vi->z_advise & Z_EROFS_ADVISE_INTERLACED_PCLUSTER) &&
+		    !(map->m_flags & EROFS_MAP_META))
 			map->m_algorithmformat = Z_EROFS_COMPRESSION_INTERLACED;
 		else
 			map->m_algorithmformat = Z_EROFS_COMPRESSION_SHIFTED;

-- 
2.53.0


