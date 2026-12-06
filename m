Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D68F606A31F
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 08:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT4VDBBD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhyxn4WWrz2yDm;
	Sun, 06 Dec 2026 19:26:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796545597;
	cv=none; b=LYeLp6CZbCHdnHDNL7Epo4Np02CQNTktxHQo0zUeV23sTs4PAgsqJzT/94SOqaRAuUFJnqiIlbjoOPwyZuqs3cRcYkvwjNc+qg1SiB/4N04VYUR/MmLhl5PZ9sWR1N18mdWFTLWfo7ubcJ5/5kDBZBa6gqdOJAvXx+BWzXD1fCHKI/hjUwF/fxLwlSci+tXf852/uzD64d4qGT20UvmpD8dnw6RXuelnqmu8TgZqwU+ZE+sxbM1z/ECFOzLfX1zi61iU8E3dbFdgmFF+IRCdaLxj7VIoBUScL2bIlHpM3H7CFmSalXBtVJkDH+XtUEPd35exQUOrWnklRhjEDLFtCA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796545597; c=relaxed/relaxed;
	bh=BeYKuGBq29OkCh2rL4bPiBWT25ypZbNxew92ZwQ5XFA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=PJv/IK39tdxu1Ff/MlEWIt1ctUX4puNg+iNoh22+hB+/qIzsR7B+6D3C9i8dEU6baJDIqy4/g6nvfo/ekPp91ViTfW1nzBMhoph7q1/wUROfsXH7AVs6OO5y9BQBvKaojT/ye5tUBa+GxaR0OaU0njKbKIQVFQkUleo8pFyyQuk3NDLA1o6Zq7tHzD1rWoRSYRl+GB+ZAnoLqfKNlRIYR1f8+CUPkSnDBYrY9WAJGmVq96J1FYkgqfMEZTILYf6rXHHqnEjmiRpIykrOuC1rlcdXmYL8FC42m0busi+SJ/VJQwvjgrSkTeIvbfdMtRk1MNUx3rbiEFtFhlsMtRzZDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT4VDBBD; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT4VDBBD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com [IPv6:2607:f8b0:4864:20::1336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhyxm0zQlz2y2B
	for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 19:26:35 +1100 (AEDT)
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386ab9ab619so3802661eec.1
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 00:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545592; x=1797150392; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BeYKuGBq29OkCh2rL4bPiBWT25ypZbNxew92ZwQ5XFA=;
        b=jT4VDBBDPibhUXgyAKGouTHYuhwh4Jx4PB1/JRVaBE72RaMLT0pDGXVYLfLr8H+T87
         0ur0/X093tGpTY8nBuYknvbrLjFcEGYJarIJgycSr0DbFlvFRJrEus6TxRZNpP1ZztFz
         XGaJ0g/+fQxbXldoxPWGFcTh3TcyppIxKqYvZzSFRVvtSqhUmDGXPuTV92RhDAI2cwa2
         lXmbSnh3WhbddSJ1KIDtJIKEgf46MKSDpOuZSj7bcOOk+8rPoB8dvnsJaIVi1FU2A7U8
         PsyjmvXpz7CIhDNAgPQCz6nFSydS4qIC6ZVchAOKNKbHNzrtPATBzaZpeFG/uZP+oueh
         izqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545592; x=1797150392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeYKuGBq29OkCh2rL4bPiBWT25ypZbNxew92ZwQ5XFA=;
        b=rQoEaseeg0hscln0i5K1uyPqaCJWukg4Kx+AX2njrIdJ/KUcA9wbxhUOGH2qcoV5qI
         gV1TcRN9QdnTCfOC0KE98K4ohOnZPjSJ6Bk0on4ZQZfOIPjAagA2vBweSY8zkeIAxX9s
         pCZsWt7/cDIF0S+91a+mt3alenik+fr8lUR3ak+EWMEJbaIO40+yS/wNLKHurwCwE5fa
         ohSic+dCdAO5GQYBCF8W1JyXmZklqIn4V+rnBsR+klVKUM/27Zmqy1CG4OenVhpBaAxI
         z717gC4B29m3IpUOOrKSEF1mrj50h7eYRncg7zTn8am573JQBGlWO5g2fUz7+8ti0cDB
         +A6g==
X-Gm-Message-State: AB4q+uFTVecG/3PaT+nuZl9gfHuWKXLZ/8Tq//SlvEsiF74BMRgvaNAq
	XrSXS8dDUl3455m56j2WSTwSMqA0NRt2wAYCrJoUU8dLIpeGOzbz3O5uiFugqVfp
X-Gm-Gg: AZFdTZdhJeE5qwkqConSCd7Hfw2T9bmkLYk7Fo78nD+OIsJvIyfpKKffHwYyPdU2U8I
	9u5b/KHcRsaten1llWeh3/TiuwLal5CrRbMd9nJ9QdZh5fsA7UO1yvXLXYl7lTs7WV2gkM3sX4T
	Az5IU03iYokDG1Qpi4oqHGk2pWTvBAQWH8X4kUF4a/cwdyBXNSzwaFM8pGDJA9D+sHp/9vRA4tt
	xURpDfEiNdqiqxrEmLwOOAf137nP+SfMKnL4KMkFwHqXRAWo8RCoB5ANA2ErTB+dTZ7osKPgGzD
	W8kziD64nePC71anORIjtlcbRBQuYfqns0v2NWY/0dctH7j4C6RYDERpIeuzQIgSr2OOUERLPez
	9I7Xtj7sIgx1t1dLnyNUC5z3+aWaEocfOnIcshLwRzIhHp/r0wI0z7RJE7+jiBN1nfBi81sBwNB
	fQiP/SnXvKJ4mH0lgZjmG8PcfJ1lRZdmqOoDe1fB4Y/jqw+ugkMy06SiE0rMQKLpGT7yGcoD2Nr
	lNNjdJaT52KMxQV73VKBrKcfkY3wxjq3I9UAa7uLMATXN4ywcOq3GbH/4vuMaqGHAJDYK0O1Igq
	aDQp6ATZbCJ8EL9HtkgSUnbOJDWSJBUQ3Ay0WBJSBcx93hyMD7RsKCOQm3wLeSso6YdCuZoXspu
	b5hnO
X-Received: by 2002:a05:7300:4f24:b0:386:240c:19dd with SMTP id 5a478bee46e88-387520b0356mr7353101eec.9.1796545591762;
        Sun, 06 Dec 2026 00:26:31 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm32644225eec.21.2026.12.06.00.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:26:31 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org,
	Kel Modderman <kelvmod@gmail.com>
Subject: [PATCH 1/2] erofs-utils: lib: fix 32-bit overflow in zstd destsize estimate
Date: Sun,  6 Dec 2026 18:26:21 +1000
Message-ID: <20261206082622.2823236-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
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

libzstd_compress_destsize() estimates the next input size as
dstsize * m / csize.  size_t is 32 bits on 32-bit hosts, so the
product wraps once m reaches 4 GiB / dstsize, i.e. 1 MiB for 4 KiB
pclusters, which happens whenever input compresses better than 256:1.
The estimate then usually falls back to l + 1 and the search advances
one byte per ZSTD_compress2() call:

  $ mkdir dir; yes abcdefgh | head -c 3000000 > dir/f
  $ mkfs.erofs -zzstd,3 dir.erofs dir

takes 0.02s on x86_64 but makes no progress in 60s on i386.  In
linux-firmware, mediatek/mt7981_wo.bin (2.4 MB) takes 243s.

Do the multiplication in 64 bits, and clamp it to r - 1 since the
quotient may not fit in 32 bits either.

Fixes: ed2f7cf8b748 ("erofs-utils: add preliminary zstd support [x]")
Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 lib/compressor_libzstd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/compressor_libzstd.c b/lib/compressor_libzstd.c
index 06f16c2..55903e9 100644
--- a/lib/compressor_libzstd.c
+++ b/lib/compressor_libzstd.c
@@ -76,7 +76,7 @@ static int libzstd_compress_destsize(const struct erofs_compress *c,
 			 * Estimate needed input prefix size based on current
 			 * compression ratio.
 			 */
-			m = (dstsize * m) / csize;
+			m = min_t(u64, (u64)dstsize * m / csize, r - 1);
 		} else {
 doesnt_fit:
 			/* Doesn't fit */
-- 
2.55.0


