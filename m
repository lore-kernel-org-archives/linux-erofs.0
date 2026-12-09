Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02AB606A325
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOqqWLA+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Yh5V4Qz2xS2;
	Thu, 10 Dec 2026 08:01:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850104;
	cv=none; b=QOGdfShuDB/sKVjF2lHmip4YbHkV2012OWrLyMLHv/iGWQovlv4J1vVzr7lhvZU+GpF84JYg/89UmQYDIitXEUXlc9KUQUVK38NdC130OexkoJybSAppjclbUzTxCRIxZkizcquO4AqJHs66GX9K2D5l666fYRCNaPZRB1yleX32LZpmR7x+qgebQPz0SZnTElLMgWCbilExxWVjVCaYL7JuAESkxXZOTDEWqyfkkgHmZFb7ZccK/OftXoitAxnzviPRH4dVR/MpX98gK1XAbPOI2Nwd3Z9guVzLMR8wmx3xAtI0DUmpBaNATHfaasGbwDXoGLM6NcfdrsTfO786Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850104; c=relaxed/relaxed;
	bh=yuYPlWeL2oWLD0S7A8uZjvgs0Xc2XBZ5vuRpTloSjpY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=ZSCAkf0LYvwDRt3/Y2CRl9XpKQq01Xk+4EhXJ03yidl9fw04lQAdW6rkarNattRuJIxECBJjzvEt1UDf6ggqLu/ynsso9T4H2VQcGjFzMVTzVypsOXkzC+a5MFKOMbKmxL2RpI1LTaSHzevTMDZ2P9K0bC/c16maHyZBRdIdbeXDfm4CoGZdSnqvoKthYJIuTvkC/4Y/tuzsMBAFRDmPq69tEPXJ1O8DL0AI+Ux5mm/3Xf40BaO6Lf+8qwMsg+ADb50rCaex+s7X7E3H2+t4bxatDA41BS4NoJtgnd/ziMIXgV9P6D82hR39GcBHT2fidXRK7iQcIhwTh8j821EUmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOqqWLA+; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOqqWLA+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Yg6lpbz2xlq
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:43 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 286214576A;
	Wed,  9 Dec 2026 21:01:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD98D1F00A10;
	Wed,  9 Dec 2026 21:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850102;
	bh=yuYPlWeL2oWLD0S7A8uZjvgs0Xc2XBZ5vuRpTloSjpY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KOqqWLA+qRkjBYRHjk8TPJZYKbCuyusETkh9Dc9TtZdIMmKawJoQFkTVmyKwuL3as
	 4IjxmxrWaiq6xszFeWhWR8h/q7lVtKBSI1HnEizbX8SBPUN0hKRkkoyDbfsRlBMMFY
	 CKjk2D3+2FQcUvlDmWiwapeaRHOv6Lcb65eaEVVb9JZLiq+r4nGeecwWcI7oT+TuwT
	 2gN6q+efK9ZQknm153yTkr5mKKxE9DHPh2W9CxWK9UCJNostAiVjiAdkF/gdc4HJ0o
	 aI3P3ljQ8ENOHuSB5oPKkNc6So77G+LmI/b/rCdbP29X/24behphYJzL5hC+hlnxYx
	 QYFSRh2UNHGiw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:10 +0100
Subject: [PATCH v2 01/10] erofs-utils: lib: don't truncate the size in
 EROFS_INODE_XATTR_ICOUNT()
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
Message-Id: <20261209-uapi16-manifest-v2-1-1f83b72b0894@kernel.org>
References: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
In-Reply-To: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1680; i=brauner@kernel.org;
 h=from:subject:message-id; bh=qe4u0vCln9fm+CgIBS9AlaFeHhtUhJ7RskSqJgf+gYM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGeBbx0bwx8f/f4k5vbjaalEzdIRbgAq7Uex
 m5nk2C/CV6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBngAKCRCOsFbVPuyx
 LWPmEAC0wHScv//6lm17nhQH+kGK6TwV74iwdPSWGZla/+uKS0C1QZuLAF8RHDb+xJPmQoLMZMb
 VAMp6a7LObn/dUDm1Jhq4xiLX5k5rtX4HnIKjngPrNK1MLnvY8UcgRdQYauy9zjP5emrotLpQ5r
 0Z9GEeU6T8kRaiFJsJSNkv/pE69zGKDZFrq6SpId5akS0yxzQjua3G59eiSeQh0vDmMsxOEzk1E
 auFvrBgshzXpZIg/EVTCtK3nMeoa3oqlYH2dkZxhSL3WO/kL/T8jKhKX/rC0KgfHcUoaIuuRuAj
 EZaY3BQEzHCDF6/OE18dbdLlB8y2lUVswpQtP2V/88eIgtUXuBDLrE5an4RJJm6H5xbxGd7m5Mo
 s3q4ma2OotoRqfiAelN78xCWdB9nlkekT5nr+KZ5XxdWX2sAIhWfHXu4Es/UWt+5OGYySw9sj+3
 /u+hjkcTXxiuTRhvveH3W//wK9WbLY3OFC52ZOdmnarl7CuPvFZaExN8Yu5bJetiggcILPxqNKR
 fGlErxepenkqbRx3N7XQpTXXV0fbsYGwtqoHz+cKOtb0s97z8Fumo9acnP4F38XiVqT9+tS6noK
 HdDsLOcE59Fk0VQjZAY64ZNoSzyJqULVsW7nzhjNLrD1mzSzE0Bq4zA5G8wrcK5nkRckg9B4GSp
 pem18tMH/WOjICg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs_iflush() derives i_xattr_icount from the size of the xattr ibody
with EROFS_INODE_XATTR_ICOUNT(). The macro passes the size through
le16_to_cpu() before it checks it for zero, which truncates it to 16
bits (and byte-swaps it on big-endian hosts). So an ibody of exactly 64
KiB, or of any multiple of it, gets a count of 0.

A single user xattr is enough: a value of 65519 bytes with a one-byte
name makes the ibody 65536 bytes. For a directory with such a file
mkfs.erofs writes an image that fsck.erofs passes. But readers see no
xattrs at all and look for the inline data of the file right behind the
inode, where the ibody is. So fsck.erofs --extract and a mount both hand
back garbage for a file of 6 bytes, and the xattr is gone.

The size is a host-endian value and not an on-disk one, so drop
le16_to_cpu().

Fixes: 47d6895a5ff9 ("erofs-utils: introduce inline xattr support")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/erofs/xattr.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/erofs/xattr.h b/include/erofs/xattr.h
index 802dfe5..a917464 100644
--- a/include/erofs/xattr.h
+++ b/include/erofs/xattr.h
@@ -16,9 +16,9 @@ static inline unsigned int inlinexattr_header_size(struct erofs_inode *vi)
 }
 
 #define EROFS_INODE_XATTR_ICOUNT(_size)	({\
-	u32 __size = le16_to_cpu(_size); \
-	((__size) == 0) ? 0 : \
-	(_size - sizeof(struct erofs_xattr_ibody_header)) / \
+	u32 __size = (_size); \
+	(__size == 0) ? 0 : \
+	(__size - sizeof(struct erofs_xattr_ibody_header)) / \
 	sizeof(struct erofs_xattr_entry) + 1; })
 
 struct erofs_importer;

-- 
2.53.0


