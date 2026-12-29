Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63C9606A68B
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+TH3qsv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz2cd2Z1jz30V0;
	Tue, 29 Dec 2026 17:00:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::c5"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798524033;
	cv=none; b=olxIO4LsBim5GE3V1smkJUaGWbD8Bn++BfnOTMJl9HMn+kae59QkvhfW6ZBEYbq5zrx8z9qePJANzvgtTZ4sI5hYo6Dg4ZDcCf2xwIA0Jh0niI9ovY2BN1qMNiawbm3XsttyOh3HxkxktCQqBED2sX0bfPrhz1S8qxcFQCk69VWS7ucIL3oQkiX691UR2UNluIN7siNlwRgmeXLU/TFTGrurne9YfRTjNK7Hk3qOC2LZ4cDOpn+jFzby36Il3TKguN9VrjLqI5ZnyKTPgMav7JASwr3D0G5D9pE8JB6ey+WquQipFjNsn5rVXiVsMWjfzS3gCjysRVZCPv8b1ci0tA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798524033; c=relaxed/relaxed;
	bh=NOoc+eykscfwZDslOOhtoJPCRgTrMyXCnY5HtLYtmH8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SjyT2exsjQ/rWZRbKleMjQXvrMVu17j3hRxjLX+5G+m+jL3LHOubjb2+tMW5kt06Tql/wQRZ52v1lELpG/UUzssavPGK4SWSYHBlXDDY1wLmNy96sUNUjUR6VYVa+A3szIsjlmbdNAbsZVBWt8SnfEUx16s/gwzEo36F3UET8M8W01f4CZB94AXY7u1NKzLkBd8OWxMBQtFJ/UEHl6uphJLzT5siwHWXbKrfS1u1wxw0SJpmEWOQLS8OWd5Q4kP/Qws5mdaPV3WVOM4dN20ek1EtSgn4xl3gNdaub5PZ5vc6FrOVaDSRT7W9Fuy4BlOqRYimdfgkyh+///Ty2Z/6ZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+TH3qsv; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::c5; helo=out-197.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+TH3qsv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::c5; helo=out-197.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org)
Received: from out-197.mta0.migadu.com (out-197.mta0.migadu.com [IPv6:2001:41d0:1004:224b::c5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz2cZ4HSZz2xlq
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 17:00:30 +1100 (AEDT)
X-Envelope-To: linux-erofs@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=NIa9qgmXl+QbLWznnSmQdnKtcyuyo/G/MTLUeI129J8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524011; v=1; x=1799128811;
 b=U+TH3qsvFFyxNi/FwIAJZ8s16gb01enUixBeXI2fa4EsqrpkHS8tYHz37Ad7WFWMxdHn3U5u
 Nvd8kJMN5iFZhwMWCqCGp5I2vG2ihNF6X3rhfD1QOuFOUBfq8+jWPtktzJaSvWUtEw9wFJAMJpD
 ikKl7vgXT3f5cmIBKpC8nbrM=
X-Envelope-To: linux-erofs@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 072bb70c0e3c6ee8;
	Tue, 29 Dec 2026 06:00:11 +0000
X-Mizu-Trace-ID: 072bb70c0e3c6ee8
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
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
Subject: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte extent records
Date: Tue, 29 Dec 2026 13:59:43 +0800
Message-ID: <20261229055945.677287-2-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229055945.677287-1-cui.tao@linux.dev>
References: <20261229055945.677287-1-cui.tao@linux.dev>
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

For 4-byte extent records, the physical address is derived from
a shared 8-byte base address and the physical lengths of preceding
extents.  Only the encoded length is stored in each record.

However, z_erofs_map_blocks_ext() uses EROFS_NULL_ADDR to distinguish
these records from 8-byte records that store a physical address in
pstart_lo.

If a corrupted image supplies a base address of EROFS_NULL_ADDR,
z_erofs_map_blocks_ext() reads pstart_lo past the end of the
4-byte record.  When the record ends at a page boundary, this
results in a four-byte out-of-bounds read.  The resulting physical
address can be reported to userspace through FIEMAP.

Reject EROFS_NULL_ADDR when reading the shared base address.
Also check that the record contains pstart_lo before accessing it,
since accumulating physical lengths can also cause the running
physical address to reach EROFS_NULL_ADDR.

Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on x86_64 QEMU with next-20261221.

Before this patch, FIEMAP reports fe_physical=1 for a malformed
image with 4-byte extent records and a shared base physical address
of EROFS_NULL_ADDR.  Reading the file also returns data from an
incorrect physical offset.

With this patch, z_erofs_map_blocks_ext() rejects the invalid
base address with -EFSCORRUPTED and FIEMAP fails as expected.

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..b39eeb74a65f 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -533,6 +533,8 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			pa = le64_to_cpu(*(__le64 *)ext);
+			if (pa == EROFS_NULL_ADDR)
+				return -EFSCORRUPTED;
 			pos += sizeof(__le64);
 			lstart = 0;
 		} else {
@@ -549,8 +551,11 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (pa != EROFS_NULL_ADDR) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
-			} else {
+			} else if (recsz > offsetof(struct z_erofs_extent,
+						   pstart_lo)) {
 				map->m_pa = le32_to_cpu(ext->pstart_lo);
+			} else {
+				return -EFSCORRUPTED;
 			}
 			pos += recsz;
 		}
-- 
2.53.0


