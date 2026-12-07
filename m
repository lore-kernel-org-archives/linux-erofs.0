Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E679606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzlVGBfx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmL10D3z2yQJ;
	Tue, 08 Dec 2026 04:21:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664082;
	cv=none; b=Rx7oFSixlVaTvZchKgeWxHz+IcdgMX4lvt/cDduQPCOFReTN8z4aX2rPBN+V3RRcvbf+KbpXgatM+iShe+jzEtm4J6S93XVNn0E/nj0rqSkUzDzqGFh7mGLGI5zsEOZB2XlCb5LZeI915MRTdyAx14A2Aa9+KTx01QsDY+mu4PUsX3AUk3ZwhHLaPCN8MWRgdiIwL4EegQFbpZGE8zFCZ0CVEFxfX/d9OApj1wQsU8KvPnLAuoWkarWyTNHuySD03uspcRCWUZW95Wxy6suQgTY3IwPLsX9qjesEqZ8pTO1paM/RYUfjJG2laccgnaPWa/KNEHojWbC27jk640PXJw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664082; c=relaxed/relaxed;
	bh=yuYPlWeL2oWLD0S7A8uZjvgs0Xc2XBZ5vuRpTloSjpY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=U8L16vN/wnLS1IrsTT8lnWlUXjJYQX85FJKBjbPTKuiZGLUOvaTEIK8Xv/5iKQrsN6jXniz4wGJHKsB7O6DrEHcofUrBis+FboxNw2SIeJcLmBnMq4H/lOvG8hTD6dOEOTyS9vG4U2io11qPNJco/M4Z85cvtBrwUom37N8sfboJ+Sta4pTzHPIOCgXa8oCtkOK+6yJvop0qcLBBXY7R1d2yuHihNOuu+nAPxEf/uPrn1mYSZr6KtcageiXhOfL6TSbYzaFQAY2r1AaLotwX+MO6azKxrlk1wL68QB4UhqtolV2w+oHiAdyY+RKaI5gajtRdf20HrQ1sBlZgEA8qTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzlVGBfx; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzlVGBfx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmK2GyBz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5D716214E;
	Mon,  7 Dec 2026 17:21:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6B81F0093B;
	Mon,  7 Dec 2026 17:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664078;
	bh=yuYPlWeL2oWLD0S7A8uZjvgs0Xc2XBZ5vuRpTloSjpY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PzlVGBfxavI11uRO6cJilPahHNVjPvg5smVu3Rhc3Awq3t/GEgJbG49IBarnU72iJ
	 OTJqu4XRzEO2GspqF0p1P1jdlA/HzEuYwP660aLg8uvNJa28dM1OgkekhC7DzqMyST
	 YDQeDDHAAjuInN5n0qfO2c/FTX1vPzMH5Cp2+LLwoMdBB7DfEBrbWRXPCfy4HtAOqe
	 P8CGw2zodFuER1eqIufvn5zif1GYSsqXZiRFuSOjVHVp8mcYPEaIY1DoyA6579k45F
	 1zkMzMr4N3XnBe2/Yf5qrfd2AzJx7IOIFJQ2/4rOqR0yUDLDMB/Tju+4p73iD/Yp5J
	 wNbRyMExVqFXw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:39 +0100
Subject: [PATCH 01/10] erofs-utils: lib: don't truncate the size in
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
Message-Id: <20261207-uapi16-manifest-v1-1-736f6e802064@kernel.org>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
In-Reply-To: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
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
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFur2eB0VAN0zUq3oekTu3P4dNCbuyRwhIi8FE
 xoZQ5yVpt2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbq9gAKCRCOsFbVPuyx
 LXLiD/4z8OwO51rXU04u/k2pzj16rSBmXykAHixGw1CuDo+xnty9b74auwGJGAELIyhp2ZIgr3I
 3egzmaK/9R+ViwkjfLf8U1A+K92zJcDUO1e6/Xz45nipnuS4KjsNav/IX9GS+JlmLplrP9kE/9M
 H0DAc11/4Hp7X+5G61AG3MKAg5XT0EbD9jnC7g5QvpQlw3WVgBqubRB4IK0gd6Sx9RVmjnsdrUc
 F5h0cfFP2dqZhgXicBEBgpabp09+w3kvM19ruc+8FUi0arhYWKOtx5t3tZYZUXK/LEblzTEEhQ4
 5SfOQTiku34BoWhjWCL/xQE39+sOuRY3bYC9BPUkzL4kre1lLxzNa/RBIAf65BtLLEHY2+JJJux
 o/2HBq75CB/RCje8T1fgAuBa/6YeoAVLju3/81QEiBd2m/0NiC8th9Kz8pW7IoDi+NUpFzYnfQn
 Zef5LI2GSiYRvYa3zGcA13Jcyl6Y5RSKAqEmAycxnNeC2BT9scDqIGW/xjc57EPGgfCqD6jHlES
 UYW8Na7POglAiWOx9j8EIJgBzQtDAZ1xNuIMHOKMyKSO8ja5M71K6UqQBFCV2wPjD/ISR4uH+Qr
 SKp2eIHMq2R/LFUi/1zEoOn7J3xqvtc9NIfO+WVCgZmaPOQ+M9ParWAHSDKpMeQ6uAIEqtgeeAO
 aQZBNpoUA9YZV6Q==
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


