Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72E5606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 05:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gugv2Byx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz2BV0ss0z30Tf;
	Tue, 29 Dec 2026 16:41:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::c9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798522882;
	cv=none; b=EYqosIbRJXdTcnhdPKdKaeJntqj4sFsguKmt0ydsCcGF8sP/9epG9rMSBVBPEibjuEOLuiTSKt9cSpJNMZSkGkgEW6QpEvXRplgfq5mwP0Uz6Udg/Pe9W1ofa6hg6PrdgN/ibQQSxY4sopqxfSNhMkI7VXXnOTtL2+6NpoCvchx6tvThlD2YjDv/XZU4OHLZ8PjaATkFRhQQzhrU64nr7I8iPrwxjib+UnOsSSrX9IeWFYnYL5uqMKBU5Cb3tGuMdSkUkfkoK12a/Rpl1MN2AJjnbW9qQDnAXaXtqRz84AqNXJdcG3+pt40zRaFZA3h68AVHjL1MBTslL9dmWP17UA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798522882; c=relaxed/relaxed;
	bh=YNa7t5fd7wbRrlgDfqeDEoCNl0aVPpMvfGVFbr9j6Xo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=VO4hvBTWkZUaNwgn/a07VTQMiy1MO5fCBRGHufOGSDl80eP4MuQ76vZYkPx/VH8qxRHMc6h9AtplS+fNC2p6b6NxO4pH8ujZ0ZYtxESGwzDogZY6B75yn42EOruxJgk6jVQRVLkqjiwHbrampPLmjr0scEPBKteM3a2kaZORGUW4H571Q8LHX9jSasF2mRBmG4j3eM7nz0uzUujbe65rW7Nf+8cigsrgROe55DbQ80uGAegWP44VMKh43P9689ADB74sJ5OrogudgOIiRE5TQaN3UBIZEIzfC+1qjfMe2wZp2my6Qys4tlyxu0aRSJfrYDjG3CDrmtP4nZOcjKgAhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gugv2Byx; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::c9; helo=out-201.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gugv2Byx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::c9; helo=out-201.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 79 seconds by postgrey-1.37 at boromir; Tue, 29 Dec 2026 16:41:17 AEDT
Received: from out-201.mta0.migadu.com (out-201.mta0.migadu.com [IPv6:2001:41d0:1004:224b::c9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz2BP4Hbqz30TY
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 16:41:17 +1100 (AEDT)
X-Envelope-To: linux-erofs@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=ln41DFo8QYLqWzp3BWzNaRI0NuDBoVz/BuC1+uS6RNU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798522858; v=1; x=1799127658;
 b=gugv2ByxM+EIYp9vnqgOhlykpiE9fgAvfPaOkP0deOm0pWqFlluy4P8XARVHt0MLbZAxlCvi
 Pi5y0qeMhrOaeQY6oub7BPALKmSKqEMCQm5Q0D/jV51ORjn/wLo7MiT3sU8ryknlt/P1t028Jze
 nASEJfohYH/i/XNOxBXYzw6E=
X-Envelope-To: linux-erofs@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id f3812ee3e42f2c51;
	Tue, 29 Dec 2026 05:39:36 +0000
X-Mizu-Trace-ID: f3812ee3e42f2c51
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Binglei Wang <l3b2w1@gmail.com>,
	Sheng Yong <shengyong1@xiaomi.com>,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH] erofs: account for fsoffset when decompressing tailpacked data
Date: Tue, 29 Dec 2026 13:39:24 +0800
Message-ID: <20261229053924.674324-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Cui <cuitao@kylinos.cn>

For a tailpacked pcluster, z_erofs_pcluster_begin() calls
erofs_bread() to get the page containing the compressed data.
While erofs_bread() takes buf->off into account when looking
up the page, z_erofs_pcluster_begin() computes the in-page
input offset from map->m_pa alone.

On block device mounts with a filesystem block size smaller
than PAGE_SIZE and a non-page-aligned fsoffset, this causes
the decompressor to read from the wrong offset within the
page, which can lead to read failures or incorrect file
contents.

Include map->buf.off when computing pageofs_in, as erofs_bread()
already does for mapped metadata.

Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on QEMU x86_64 with 4 KiB pages, using a 1 KiB block
size, LZ4 compression and ztailpacking.  SHA256 verification
of 519 files failed with fsoffset=1024 and fsoffset=2048
before the fix and passed afterwards.  No regressions were
observed with page-aligned offsets or ztailpacking disabled.

diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index 88ee75c0c4af..73d0ae7b5a04 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -871,7 +871,7 @@ static int z_erofs_pcluster_begin(struct z_erofs_frontend *fe)
 	} else {
 		folio_get(page_folio((struct page *)ptr));
 		WRITE_ONCE(fe->pcl->compressed_bvecs[0].page, ptr);
-		fe->pcl->pageofs_in = map->m_pa & ~PAGE_MASK;
+		fe->pcl->pageofs_in = (map->buf.off + map->m_pa) & ~PAGE_MASK;
 		fe->mode = Z_EROFS_PCLUSTER_FOLLOWED_NOINPLACE;
 	}
 	/* file-backed inplace I/O pages are traversed in reverse order */
-- 
2.53.0


