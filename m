Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45779606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMx0iXgF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJq3gVWz3c54;
	Sat, 12 Dec 2026 22:11:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073867;
	cv=none; b=Sw5MHJuc/wuNuoAZqPY8GdR1StQK3XlV85PvdMrDRq9XpnrXwyIneYHAIPMT/rnxmpqH+CqmkNbc6NzAL+dn+TbExiCjOfzJZXYDh/FD/gRwi+iJlO5bhDi0/Yi/Xycne+wF9ixuIO+IRaxJa1EyAjBgwhU5PDSkchuJR1CocxqqgmRrG6wRcOSYb6AI08TFge35SbGUzUu7msIFs8d2RGMJYsgqL3hZVrEtqmhf81BhX8m6dvPPIaJ1CGFyzbatzYjGyemT6wHtt/CZpWBedeeJTdfwsnyhM3UeiK02a/VGB5cU7ysIPLWO+vQV7TCDVweLgxT7srD1FT7FGd3ErA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073867; c=relaxed/relaxed;
	bh=reAsAg0XrVURGZWuAX5geiDSmX0xC5T78p4c12cBGc8=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SoZDJz5A5HttpYwzIA2x9adxh/yRzr/f7iSNWaVSHMRVO0IrNLUAyGA5ETCKEAnpvEP07baSHabjkzRz3flVLK8YzPbJ/1hlXtxOe7q03AkLwmVfkOG/hhjmtbdr1mBx2pSF0IB83hRrKj+SZN9KjH5soExhNs6tkvj+w3Nt8STMhm4KCvejVIK8qjnPaWzTcKuu/pbvcRNreY8WdbayMHUa3eXURtrS8LUqlx+79mMvQFy4qcZopKv4qmfq4f/mSr5aW2DsLPfItupGxqfy7fXyejFUWQFYj9/tZI/KQdWxHmUcsXFP+39B94No74wBRgy0R8axfmu5ucAmoquqQg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMx0iXgF; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMx0iXgF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com [IPv6:2a00:1450:4864:20::32f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJp3Sk7z3c4v
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:06 +1100 (AEDT)
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13546575e9.0
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073863; x=1797678663; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=reAsAg0XrVURGZWuAX5geiDSmX0xC5T78p4c12cBGc8=;
        b=kMx0iXgF7kRU4XaJl25I7mswI6ji+adrChGvdaFjpeZdJeKipP9EbbOCavRF3E0zs+
         kxfZxUnmSakjfG/LuURGlfWwvzzd0bbfV2X1kIoNDyN7CcbVkN64K0YuKhBqoigdREny
         0xnj3lDN0NMm0S95EX6jBJ5YggxVTZF2HprdHSDpFif01321FSu5lvVtL7Y9FuNPTmfi
         HaZUU9Fl4fe37r8vSZcRUQ+TNxcrRQk0QKjlmOviH1GEieI8cWZ8mnPDMWm4AxQc76Ou
         Me/QqcwbbqUiJoK4Z4pV5u9wF4AJSTPfFbw4t/ZVRB7uNCEfemFcMWriP3ie++MFYfqA
         EsDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073863; x=1797678663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=reAsAg0XrVURGZWuAX5geiDSmX0xC5T78p4c12cBGc8=;
        b=L82O3F8IJaNLLojN6IRegf2bJE3MvFXrLFQv3KVQlzUClA+6D2zo81nrVdzBQz1VDE
         tBLzv99XhWGVywDOtJiqGofDaKxA0yBpYplTQn8IIWV/RbNgHUbnStf8Au8mHTcB/R4c
         cb/ypibIKJ7IQ3aJG84+mYtXpwJwVz0SM7mDlOFzoGRzUwMpZrRFruIPRrALYiXUC6Jl
         97w7DSxLNMfyZtlXtEIEtmlpI2MtjplVwvRFEooiuIh8L69VHSZd8MnrasFy3Y+pkvQc
         /1Zz6jCqmgadFhwsRdfTkAr+WksFT+mYD/Cjzi7p7fiS/dpvR5Kx+rLPDlMhpkgoLXGe
         vSHw==
X-Forwarded-Encrypted: i=1; AL+hErEizph4ZrMnkQaAPCXwowPWxaamFCaD/CpBpNHMo0cABJuLVCJhtvzFj4AeTJd3LxGW6UvU74jAa48OEA==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/EF30/3jCPxwIsWfvEFHNHxKY8wWw0tAwEEGYQtUA0KKrgh6p+
	bVS4ryrNsG+CBjxE7gzrOYH/aV5t2KnmG9v453pdYWeYmNE/RL+xXLolhrFN3hdk
X-Gm-Gg: AZFdTZcegPwUNDWCOKkn9J8jSSw6x+bGw3AK0WStnHTK2W0xUwpOMmIiwBqldCKgr5+
	ROGZb9GprvN6Nf5vU91UviFE2U31MHDQ7Qd17WyEtE8RiP3c60yzQKI/KBluD2ObdnPbqYGCsat
	e7hDQZyMOtqKcTyP+Ix0XJb+yIV4RfMMAEzaPg1i5TwGu21it0ZDn90T+JMF11+kT5AwC7fWgyA
	fdUePwttTqz606Fup+fa2Y628Cio4y6a5FR/PKT3DEatTscHcZxsZ1+M5tlclgPEjxza+OcwubR
	HGOYIbC1AmgsfkLEGOgvVKyFrET5XcL3oPskJrKVI9k4jNGtL0iyqdEOwBA9lCoXQlYiQsXARwv
	2UPLyd9y7YMlB943DYGT6Ga3XwYClBoS3oDXdtZJQI1ugbPU7qwjTJ6+9KfGqCJwXzGckicQw2e
	wqUN2jebZHgwGOC7ssTouu9O/cXvFlV7tJ1DcziE8VOPia6sp10NNhK0gFXhPnq9S2045SK75kL
	f3e4R1++CcjN/Mw6p9yF/HcMC91Hue/33Nlby4U50TAFB3pYdnN147qYfEWOhxX9nFvgV/QIDMD
	6OKK1s9mziS6g3b3b32qeXYDaAdc5Zy457qDwgI1kN563IMs3eYIwYq2MPWgB18aweqvA0UUNvY
	VR/SnOcyMvkA=
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bc368aa081mr15742485e9.24.1797073862758;
        Sat, 12 Dec 2026 03:11:02 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:02 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 05/10] erofs-utils: lib: tar: fail on a pax header cut by the end of the input
Date: Sat, 12 Dec 2026 11:10:51 +0000
Message-ID: <20261212111056.2192924-6-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212111056.2192924-1-mike.malyshev@gmail.com>
References: <20261212111056.2192924-1-mike.malyshev@gmail.com>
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

tarerofs_parse_pax_header() returns what erofs_iostream_bread() returns
when it reads fewer bytes than the extended header holds.  At the end
of the input, that is the positive count of the bytes it did read, and
tarerofs_parse_tar() passes it on to its callers, which take a positive
result for the end of the archive: a tar cut inside a pax extended
header is imported up to the entry before it, without a word.  For
example, a tar cut 50 bytes into the extended header that GNU tar
writes for its first entry:

  mkdir dir && echo hello >dir/file
  tar --format=pax -cf dir.tar dir
  head -c 562 dir.tar >cut.tar
  mkfs.erofs --tar=f cut.erofs cut.tar

exits 0 with an empty image and no message, where GNU tar reports
"Unexpected EOF in archive".

Fail with "unexpected end of file in a pax header" instead.  A cut GNU
long name or long link name already fails ("invalid tar").

Fixes: 95d315fd7958 ("erofs-utils: introduce tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/tar.c b/lib/tar.c
index a822a72..e2c6d6e 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -490,8 +490,13 @@ int tarerofs_parse_pax_header(struct erofs_iostream *ios,
 	p = buf;
 
 	ret = erofs_iostream_bread(ios, buf, size);
-	if (ret != size)
+	if (ret != size) {
+		if (ret >= 0) {
+			erofs_err("unexpected end of file in a pax header");
+			ret = -EIO;
+		}
 		goto out;
+	}
 	buf[size] = '\0';
 
 	while (p < buf + size) {
-- 
2.43.0


