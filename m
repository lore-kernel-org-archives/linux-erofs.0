Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CF8606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdwuiMAv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmN4t4sz2yQn;
	Tue, 08 Dec 2026 04:21:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664084;
	cv=none; b=G8kBn8DDnKrSpR3yPwmDreuUQpye8UjDiF7mTG1jn2zrDYIjVB/UsOdMSQhuQoXUaJaOWmTT9fsEObGp587NLI675QL1s8ePyZrKLNd9NVRUWu0b1WQeAKUGMg9A/JlxpmJu29ism3qIDegWp7c4ZoQ13+z37+gW8VHwsT63N3iYpnR3S4yHHSJcWHqIXPXBwGLd5/8yjhLYTJR5vb4IqA+ggdd0LpUQDiKmenPeefoLu4LPeGIl9QizURO+TuKVxBUxeLbFi6qM7vcX3Bnx90Uxc8Bqm0oCEk8XEcRjeKhMtfPUl3f30uk80xoOOuwz0wCx+iL0r4Ca7H+VztaLGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664084; c=relaxed/relaxed;
	bh=Tq4p+CU1LjpQ9Vds4YkYKKHyudjweme2rdbiB99u864=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=YnAWDjzrx/qmV84erhn9sL8udCMvRIZ8SHiVuMdHveyx6tyJnarbT1759C1e/xT2pr4i/6SIgRZjT4f9KruSYV7vltCXpayfkKgfC5F2ZHwgaHZqGqSgWPkVLM5dtuGfN9KKdbIftLaPfqAEZvD9qpdcWbO5nfPp/CaOdn1p/9N5ypaZoSU6sb5jLPj4EXIxKb4KNTHOYULiUOQ5sj4CXnrHL9nLJAMIpB3JdrsQNxv/Z9WD8tlWHuXxgfyLBA5yU+FXxtMG8qOgSBDTMOnW1dmbMnipfRX9pvo5ExSE3XIZ8a2W6esZB3VvPmFQV5iVgakAirQGRXOc3vO9PbUIWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdwuiMAv; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdwuiMAv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmM6B5wz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB41461932;
	Mon,  7 Dec 2026 17:21:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FBD1F0093B;
	Mon,  7 Dec 2026 17:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664081;
	bh=Tq4p+CU1LjpQ9Vds4YkYKKHyudjweme2rdbiB99u864=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OdwuiMAvurCPIfHJzspLMUAXwTlT5uakcyDCyshrYH6zG5nRO8W4TDgtqcQx2KdjG
	 hgrur2VGSoA6XnMpc/mroZYsnq+xKj+/vMfdmPtMZ9laNFjJLl5BqlQdMIYmiBa+P2
	 BrnBtH5Ssy1EEBY6t5kh1Eb4PdlBQhZYz5PnffcQ7sWu3+WoPDWEC592csd7z6N4+J
	 aAx9NOEhHFobif9i5BIwLRRebrUDMxBLa6o1f4pw6S9LiwkOvVuidMD18EM6QU98nz
	 lqv8Nzm0FjfwwS/7keXkuD4TYBtZy9xJ3J0lp1WXs4nlQcRwX87lWjOArIQsmclahH
	 QegB+e6G1d3VQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:40 +0100
Subject: [PATCH 02/10] erofs-utils: lib: refuse xattrs that i_xattr_icount
 can't describe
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
Message-Id: <20261207-uapi16-manifest-v1-2-736f6e802064@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=GwBMRTP16MgfllQScsLMt5doOl5Zchb9vMb/77M3kTg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFur4HnwovoO6DtAy2iDnWZ9XY0NXTqYYfSNX1
 uffCLnF3/CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbq+AAKCRCOsFbVPuyx
 LXjLD/0SwZHW1tDHtc9CgcO2pDfEvkX3FD69/Ts43XJZpjgz7DQM2bRTKGtZBF0q6jC0pDKU+EO
 Y2LNezu0SSgMJSFkKiI7M0RD1i1aHDZzwGInhlPG3Puar2i0LRaYE5cHslTNTnsvdgeMORGoal3
 wNBtLQFcQUxZhKQ3vqZr8soDICBylgATRLOG1mxpBjeKtCDY1Rd98nKTXIsfMTfW38QDJAcUkEn
 GRVLTxoSUdWWQDx86x6tdkT4Y4TkDpQ/tXLGfkj2m4Ywq/5oxYlUktwBebO56yoTw54IJeKeS7J
 7zD1RQPZ0MFzHPykaxo6scW5QfgbKjVOPU7diT6eK1flHsxSWM+eqOFhu+sii7Iuoo/5KhMlj1W
 zc/E0D6Td23vLxsDWNTh276ulei1cPSVk3R5G4mIzWx98AUp1N2JHW8e0mDpekf8f10/4CSvHCV
 JJr3djAD30HkNB0GdcQZkwvmpGmyG+nNhW5hLXmuH4d0QCKCkC1zR9wgaKMOpAy5hTvw5AmlyK9
 E62QuAU0pgevb/eo+39oqg/6Uu2r4IGfV51IfRxQ22CTb9rRRTMp6DYJRIBW6JptaVJiQqTSncC
 9u2hnPKVEpt2w5I4+0fuoMJ6NEeoXTRlyUk6fY7WlTgBo5cBH97BTa+pQqsJvB5LHMBwKny5w6E
 4mQLRSQJYN6PmlA==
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


