Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6158606A323
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US3Ft2ZB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Yn1v55z2xyh;
	Thu, 10 Dec 2026 08:01:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850109;
	cv=none; b=OKihxVHnUbbp2y/zMI7BEi1mIcOKOxjILZSZ6rYT0A0i42q8W+ZGndN3HBJgipyAFYwURQz3g1sBNMax4Yqr2uasoY/k0k8QAVBEUlL1qrVcMlnFRV19eN0uorEjYCP98tOBWNhRdcARfpRvAuciBuXnrYoaW+P+VXIrLeeBYMRgpM3rgZ4q4J62FsGsD42pPkxFEntvUceFhFCSPAq0NjOKO0b0bfwPlSi7hq7IvOCXNvzZYkKjIvUywM4Q3Mase/0uo8mFP2luTrVaKp+bFbZ1pomIS5xq8b/t3rtcvb6AOzKvivSNoHkOR6ioPM19WdTW7OSM/gVGovPD6VIEyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850109; c=relaxed/relaxed;
	bh=Tq4p+CU1LjpQ9Vds4YkYKKHyudjweme2rdbiB99u864=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=GguWfV3ZhlRGB2iwDFvy8d/qEIZDO0V8bfka/ungyQffaoTRvmfXU/sNfZtDdwbs3qwNJq7KmTpcB3c9EaPeFjRZGV6j8f/vEUu0vn25glIeLl54jrq9nkLNZ3XsntHhevos1NplQU6+4/DMxHrshuxsyO+7U1yr5gMZt9rezVizaoZj5mS5+xAn0ITtB17vlon+vOOs7O8EAWTCAVvNyDoXUY21PyrPf/ZkauO7xr2IrI99V3Dh6bCHqD2ee+t/l7AG90ahCXS3yP5W+5PIMmNaz01OC0ehbVV5XWIpESaGtRTvyV6CUYmjKjPiTMoKAywRreUYP11ei+Zo1YduOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US3Ft2ZB; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US3Ft2ZB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Ym2Bj1z2xlq
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBE0C45574;
	Wed,  9 Dec 2026 21:01:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F0B1F01D6D;
	Wed,  9 Dec 2026 21:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850104;
	bh=Tq4p+CU1LjpQ9Vds4YkYKKHyudjweme2rdbiB99u864=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=US3Ft2ZButYi4V/IY06t7GNTQHMJVtZ3ZoOq+Tg9cvXkj7DGUSyNu+rWMUFuWm646
	 9GKWIjviPyaDRp/uyIbcIXX3upc6x+LtvQFPj+6nqLAv+lviUlxSFSSCuAULfYTj18
	 n8pkjHGbceDJmdAkHiWAua3IDivv48aBte+BdeqDgQ7UrE0pHbVNwW9OXY7E34+ZKc
	 4jjIpLnfpXC/iQmbXwjK5JMz6RA4Rh0yKYwx+89mWO0QZIijIs0bNhlZZp+XEcggcR
	 DCTKs/Z7cTccgpYZTdJeGiXAqMHIjXMnzf6uf2UjaZ7AzTkszjsNpqxNeeS+ZIHFfO
	 CputLP5vK1JEA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:11 +0100
Subject: [PATCH v2 02/10] erofs-utils: lib: refuse xattrs that
 i_xattr_icount can't describe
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
Message-Id: <20261209-uapi16-manifest-v2-2-1f83b72b0894@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=GwBMRTP16MgfllQScsLMt5doOl5Zchb9vMb/77M3kTg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGgQKURtjw1WEHfdFg4Kg9x4yIuagKLx3yS3
 TeO9K11efCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBoAAKCRCOsFbVPuyx
 Law1EADKiXN2vBurTullTGBwM98sZ54Qo+4Y6NmqDQuyqevdb7NqWwgD/NTEQCxSXL9HTQPhAzs
 HXRnqLRM5SsYrdl4F50q7bBtPZo5EHc82+AiQVEPffeMtLSR+pMaEaJdNuPey0bjSD0smT4VJlM
 4D/L+VidcwKYnNdezPPvukyqCJbZJlMMY5aYB9xBPrjJxCoA/wNvv+YdUKf3/dJpEKycU0Ex/7E
 HHtT+B1lEMeHbSXrdJ22JWfwO1fZdlaYCBAAcJVGhzRFDR0guQeF4+qaeI0IOwrvb2pcKR7yvBU
 0IP2wvP1r/7Wm/quqwrd4ZVw2zTw6xvJtmwO8/DA2Y4wpomN0H8JLzQQF92nTCgEUfXkqQ1aCW5
 YJvPYA6z7z3GHVtzQeMU4azck96/xGqx6y9ziiVHlxpmSPqDEemFSAQzbVCDTqXuMd6/SFCPrFG
 vLOlXFIwFACpMztzyuUTHVihxTXHexbDvKHX6sXIoBe5T4ekN1lrIrfnRCyHMyL09UdYWFdAA0p
 aDRJh+2VKuyccQ1FQWt+sxLMRdbUUP3Ozqj9g2ahMYf9S2t/FaZ6XByjdosDhJFlLnF6ltQITtj
 EEPOKLhWdM58Jq5t39fclLtX24LEpnnl5TblOpptCsj/sYi9hwJiJBIc1o+vfWwiwtCy8f3ltlt
 Csyhrc/EBBe/6qQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i_xattr_icount has 16 bits, so the largest xattr ibody it can describe
has 12 + 4 * 65534 = 262148 bytes. erofs_prepare_xattr_ibody() never
checks for that, and past it the count gets truncated when
erofs_iflush() stores it.

Five user xattrs of 60000 bytes do that. For a tarball that carries them
mkfs.erofs --tar=f exits 0, but fsck.erofs reports "xattr entry beyond
xattr_isize", getxattr() on a mount fails with EUCLEAN, and reading the
file either fails with EUCLEAN as well or returns the bytes of the
xattrs.

Refuse such an ibody instead of writing an image that can't be read
back.

Fixes: 47d6895a5ff9 ("erofs-utils: introduce inline xattr support")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/xattr.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/xattr.c b/lib/xattr.c
index ab0b664..61b8d08 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -804,6 +804,10 @@ static inline unsigned int erofs_next_xattr_align(unsigned int pos,
 			item->len[0] + item->len[1] - item->prefix_len);
 }
 
+/* the largest xattr ibody that the 16 bits of i_xattr_icount can describe */
+#define EROFS_XATTR_IBODY_MAX	(sizeof(struct erofs_xattr_ibody_header) + \
+				 sizeof(struct erofs_xattr_entry) * (UINT16_MAX - 1))
+
 int erofs_prepare_xattr_ibody(struct erofs_inode *inode, bool noroom)
 {
 	unsigned int target_xattr_isize = inode->xattr_isize;
@@ -842,6 +846,11 @@ out:
 			  inode->nid | 0ULL);
 		return -ENOSPC;
 	}
+	if (ret > EROFS_XATTR_IBODY_MAX) {
+		erofs_err("xattrs of %s take %d bytes, more than an inode can hold (%zu)",
+			  inode->i_srcpath, ret, EROFS_XATTR_IBODY_MAX);
+		return -ENOSPC;
+	}
 	inode->xattr_isize = ret;
 	return 0;
 }

-- 
2.53.0


