Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189F2606A69F
	for <linux-erofs@archiver.kernel.org>; Fri, 18 Dec 2026 12:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsywIl9L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrSHp56SPz3brm;
	Fri, 18 Dec 2026 23:53:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598390;
	cv=none; b=BcEMOaJVl5+9ocA4RGnuR9JVaR3kNnRINZD5y4UJJvosnzPTJCyC4nO/7RXvHTOsi8QjD86gZ+rGw4ztom23FI1UKoEsIvOhz4H5yZ++fTJ6v7uH7NgfEIgWFNWhJ416OZY03qcO8xzSqHUM1lSDxkwSjOXqQpwIZgC+1d4ecj+YK5bntVImsabzn6UbfwjV0Erzykbi+RRmFX5EJLG+1x5uTHxKbogJdO2urU+hD8VTDaOvGFvYw+I/2G9bAGP5IN1sy+rD5lJoKDazdODBBnHMnea8p+T1OUhI64wjgzGDfqMFCVfU4hopIjKOskwYGquXtASjodrkvW2whIkghQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598390; c=relaxed/relaxed;
	bh=sDk+b9n5sdDAt16bJv5oDo29twUNc1lR1Hm97DfWsD8=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=oRSqLVW1QRsUPAgGZE1IiPDWDdS+Sh60K1zW3XcqDJf6Tb/wuW7Zq6pff1bpSM56AmWqPn8aX145Uv3+2ly/AQ+4ubihpSHzbbkqYzLIb5jE645PI8cYbWFWP5CV0JaXT3DsplrgafgsWT/tyoHflDy44fCTOEY6orF+l/5fiEb97sDkjYdo7l9zSIrMwemJWgvEt3HqDF1UxbRhhJ3Rk4tAy7tZa5fReSoSNDd9A3jTht02g+fH5bieU42HmO37IRUQR2a7ieWYhbWkMmLCFTnYkZXXMinI/0TmjVbt+3awX71wrDatJNnv/Wh1XAUWBBjpxHidODu7dYkuGu3FJQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsywIl9L; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=fanjingbo1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsywIl9L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=fanjingbo1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com [IPv6:2a00:1450:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrSHm6C9Rz3brH
	for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 23:53:08 +1100 (AEDT)
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1553657f8f.2
        for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 04:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598384; x=1798203184; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDk+b9n5sdDAt16bJv5oDo29twUNc1lR1Hm97DfWsD8=;
        b=XsywIl9L3HqnYa8o3jmiWROrFr8jB6EFYPKmH3kyA2JEz+Gyi7pGKiQZhFdzUy5Try
         n6CSciyjolDoXwmh6+BvM6B83Ltcve1ziXJzrIAHW8bXidikw2q1drQj81lzuJqiGMwz
         b1nb73SZxLgHFKO61ADRuyS+0YdOy1BZN0as0fMSvIqoONnDxobdD8VvjSJrap7ZoZx7
         Ju5VWs41bxvaQSm2B84d1+dyfVO9DBK/LNm2K39MFCibwZeK0rlFhcxiJHRF1xt6VjtM
         bVIBep2axXseWJUzSiOPd1OkfZxpBQb+Zt1kLXAVWFTCdahcCBmq3mDlOelOPQdt0g/I
         B2Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598384; x=1798203184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDk+b9n5sdDAt16bJv5oDo29twUNc1lR1Hm97DfWsD8=;
        b=P2GYP6FcN7yH0JN33+7iWJWtE2xdGqEI8PBaNrERem6SQk/k/b7YUOup9gVzpnlUO7
         xO4/zmPKBlIV6XxGudqmrAc8ImA4+TIeEfEd1HJfZLiH1yYe7H0SqML7lf4iCoJN3cso
         pOPQsYB+VvwL7Z0xeExJ4h/AY0yNYrHQWj7MW3EL9kfTF08xE3kjwFgecreKMe1yZ0Hb
         Z6H5w5V0DQhq8icCa/IDLxsPHHvmbJZYSMLtI6k1YcLyLlsHcU1LzvNuQOGC1udapX2O
         NqsL3rkEZK8ghQjjPq3lO6nbXQpVOJ6nLqmP7TCFcyGkVypLbro1kqwjZqCmmAeoob9y
         0l8g==
X-Forwarded-Encrypted: i=1; AL+hErGwxWdBSEFTMeo6pQ6dth50m2qwpie3loslQJi/54dkE+04Ayoi53VrkMRrPcapPoJbRWq62P5zHj/WQw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH2FAXgMKxDkwNTQq43hHJUVBMmBxNdm6NhyC3PL7LIOjBWXExH
	cLMUSrEjpgemkILy1DXsMGo14pZfXgQWPPVZVqrEuiI4aYfdm+wts4Zh
X-Gm-Gg: AZFdTZcTFnMaswr8U1MvLv/ULlZYZSyBzUM9jnPEy8no3tdD3NgQ61WqplwVrPs2DCM
	4FjJso8Swr/AxtodmcRK7llLlRsdUf+yWnUl6M1TT+6z3QkZPm2JLSYROM+Nb/pBVIyjauqCGul
	5dsqQIUIm4XyH4ALZiyjV7X5LCnFgTBqA4kRmG2X4gP6XvoMCHh5/X9HRA/npZAKS/Ke5uECeki
	4Bue1uG/3YR9a5oc6XWaLgrmROHf8/QNShf5Nk6Hn6bF8RPJ08P1ZD3boevHuAYWHbMDNTefLzq
	g+r01yEBKPK5fgpdqL9Wrqg3+r4SX3KxYmsxygur7w6FKmFAakLxPBnVjpj/J5x7T1BYgcCGpuP
	SwHHdz2qO9Ek4L1a+d9236nepV1LaRkiCrgnYTDd23KKC5pR3KAGZbPcnnSBz1hAoi9j5nCHqkw
	xKphsqxcOCXRxKxwlA6Yg27SstmKwcvJdkKyQW34x3cNMYGueCJUErNqJgBCnq1V4n6blF26HmH
	CcpPMStOPm5vMXrtpPc+1Et8ks82i7x35ITy5IUaoGiHuVqjF1EbbjDEUgFIBL7Gem3csa8nBWY
	a5+0Z9naBFermSJb1zZxj5vPs7jOc2DI2tsOFdvFpmB8X8TG8jl06UScEQIdWX9XzKs2uezcouw
	tLxNTJQxWTdhSYUGrW4k2v3A2vyg=
X-Received: by 2002:a05:6000:250d:b0:4ed:5c81:d933 with SMTP id ffacd0b85a97d-4ed5c81db52mr3887897f8f.55.1797598384370;
        Fri, 18 Dec 2026 04:53:04 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm14451347f8f.34.2026.12.18.04.52.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:53:03 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Junrui Luo <moonafterrain@outlook.com>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH] erofs: restore outpages check in z_erofs_lz4_handle_overlap()
Date: Fri, 18 Dec 2026 20:52:49 +0800
Message-Id: <20261218125249.57977-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 21e161de2dc6 ("erofs: fix unsigned underflow in
z_erofs_lz4_handle_overlap()") checked that rq->outpages >= rq->inpages
before indexing rq->out[rq->outpages - rq->inpages + i] for LZ4
in-place decompression.

Commit a5242d37c83a ("erofs: error out obviously illegal extents in
advance") removed that check and rejected full-reference compressed
extents with m_llen < m_plen in z_erofs_map_sanity_check().

Commit d3386e17393b ("erofs: relax sanity check for tail pclusters
due to ztailpacking") subsequently exempted extents reaching EOF
(map->m_la + map->m_llen >= inode->i_size) from that metadata check
without restoring the outpages check in z_erofs_lz4_handle_overlap().

As a result, an EOF LZ4 big-pcluster with rq->outpages < rq->inpages
can again enter the in-place path when full decoding, input-end
alignment, and output margin requirements are satisfied.  Subtracting
rq->inpages from rq->outpages then wraps in unsigned arithmetic and
indexes past rq->out[], causing a kernel page fault:

  BUG: unable to handle page fault for address: fffff5210008ee11
  Oops: Oops: 0000 [#1] SMP KASAN
  RIP: 0010:z_erofs_lz4_decompress+0x8b3/0x1490

Restore the rq->outpages >= rq->inpages check in
z_erofs_lz4_handle_overlap() (reapplying the original guard from
commit 21e161de2dc6 ("erofs: fix unsigned underflow in
z_erofs_lz4_handle_overlap()")) so such requests fall back to the
bounce buffer (z_erofs_get_gbuf()) while retaining the relaxed EOF
tail-pcluster validation.

Tested on two crafted images (legacy and 48-bit layouts): the unpatched
kernel panicked during LZ4 decompression on both, whereas with this
patch both reported corrupted compressed data (-EFSCORRUPTED) without
crashing, while valid multi-page LZ4 big-pcluster, regular EOF tail
fallback, inline ztailpacking, and 48-bit fragment images decompressed
with matching SHA-256 digests.

Fixes: d3386e17393b ("erofs: relax sanity check for tail pclusters due to ztailpacking")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Note: Liu Chao previously sent a similar guard against an older tree in
October 2026 [1], where Gao Xiang pointed out commits 21e161de2dc6 and
a5242d37c83a and requested a reproducer against latest upstream.  This
patch targets latest upstream after commit d3386e17393b re-exposed the
EOF path, with a minimal reproducer below.

[1] https://lore.kernel.org/linux-erofs/atHNmmoGa3d3iAea@MacBookPro/

Minimal reproducer (crafted legacy EROFS image, gzip + base64):

  H4sIAAAAAAACA+3ZsUrDQBgA4CQt2kFCHd0tdcrkA1ik7VJQdKpLpSBFKg6+QTc338TJwU0E
  H0Rd7As4SszZFIqCKDgofh8E7r/7899/R7ZEEfBfPT48359vDdeSYrwSNaKknO+kjfE8J1nI
  H6Xj/sW4e3Z593Q9uTm8fV+vUjzxN/ZPozyvfrIe1l5aSZSVcV4I9aeVadiq6HhmvehyPg6n
  2CjHzaKbLMtOjkbZ8Pj0Y/1wtqtJHNWbszgu5+b1g6WF/LjsKeRUa3ER15drPiMAAAAAAAB+
  Qp702t3Wdn/Q3tvp7A96B5uD1bc/ZF+Q7g7Cyy4RAAAAAAAAAP6+uisAAAAAAAAAAAAAAAAA
  AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOAXeAWPOPmLAAABAA==

  $ mount -t erofs -o ro crafted_legacy.erofs /mnt
  $ dd if=/mnt/leg.bin of=/dev/null bs=12288

 fs/erofs/decompressor.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/erofs/decompressor.c b/fs/erofs/decompressor.c
index 771d862af..5b5a6cdfc 100644
--- a/fs/erofs/decompressor.c
+++ b/fs/erofs/decompressor.c
@@ -114,6 +114,7 @@ static void *z_erofs_lz4_handle_overlap(const struct z_erofs_decompress_req *rq,
 	oend = rq->pageofs_out + rq->outputsize;
 	omargin = PAGE_ALIGN(oend) - oend;
 	if (!rq->partial_decoding && may_inplace &&
+	    rq->outpages >= rq->inpages &&
 	    omargin >= LZ4_DECOMPRESS_INPLACE_MARGIN(rq->inputsize)) {
 		for (i = 0; i < rq->inpages; ++i)
 			if (rq->out[rq->outpages - rq->inpages + i] !=
-- 
2.53.0


