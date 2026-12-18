Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7CE606A32D
	for <linux-erofs@archiver.kernel.org>; Fri, 18 Dec 2026 08:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6enOLRB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrLwx72FBz3bZf;
	Fri, 18 Dec 2026 19:51:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797583889;
	cv=none; b=bhccS+el1jPy4XOpMynXFhW+FHKZP9fyBc9wHG5M22u6l4rkBl4B5s6n3JAv5pkQOY+0NM+7CNhyxNdEiCj2ts/+lPZNHBt0CyEIiriP6tLnh2UFBMZnL4JskRZN2AFdqMg4Ig0SC5B/f1nsgWN4owV529qgHDvGH3wcdNlgixa1BEPppMCrvUeXEocwmMALx/o6FMsfwVChGiqqI/XtTtZZ6Rc9f+zxC+n67r70tMsXJEJv7lGCOqoBTWhbfChupTUQyA7tdzf3NSOdqdaB/1CXNWuJSr8TvzWgKxjEc6wbFc7qPv634lZevBEcg8+xLIO15pyLFUA1Idf6kPRwaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797583889; c=relaxed/relaxed;
	bh=xl/nArvyEvg0ubCLr5/l9SZfG6VCujRkFMF6uuGjKpo=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=JRupHYVzqZYattyVac+38oYyQiqUnyXI/l4de0UReVt1A/RDktXICMtQx7b9rexSe0Oh6rzvi8frahlKvPZLY9BSd4C30kAkvaZV+MtmJNQX0uZgW0WoAayTt40kn4HXzskO3SCD7fHjlXQmb9ApXWgDsyHfVsToyN4zA74zAEh5UOZ5QozFh4wNCGeHXBNMM3mbBmvjnQqLqiX1akueFbJK6qDjbmj+i9KBaDf4/tQQ9qvNX3ri432hz5gAn/wunpkPPnJO84J1YM1amkDPgO7FqawR8+fpJw9jlz1v97QShT8yf6LgjsGjqy0cQJpkZlOfwFp7UIkd6KBCtq0bUA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6enOLRB; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com; envelope-from=leeonion.muyu@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6enOLRB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com; envelope-from=leeonion.muyu@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com [IPv6:2607:f8b0:4864:20::1031])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrLww4093z2ynW
	for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 19:51:28 +1100 (AEDT)
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso803180a91.1
        for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 00:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583886; x=1798188686; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xl/nArvyEvg0ubCLr5/l9SZfG6VCujRkFMF6uuGjKpo=;
        b=l6enOLRBPmtMX46l4zSnAbUdbiNTosSYv+35SzqRZIxWqo0EhZNO1pqcP6bWNJVYr/
         G9ZJRaI4jGvVOI7CymfJyuAXZ+VERo23f4vjLokPKkix06YPZphPWRc7uprErkMUiw4g
         rMaLfB3bvtCdrRH/G/nGA3QJr1+ukf445UTxN3oASUHRjLY5YAZJejAtJCnWhTuSCit+
         jq0CLrSjt5BsWg9p3tmbmuUFP/v2XYsJnCOoPziZmtVDdAW8Yv0OuUyWdpHCbo1mzgXl
         5u94qm/IE8Kd17LGojFaMIFxrwV6qfCXRCWV4MiuXl587Ft/6ls8T0CYagYWpTiwLnwJ
         OWqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583886; x=1798188686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xl/nArvyEvg0ubCLr5/l9SZfG6VCujRkFMF6uuGjKpo=;
        b=zCg1VYBYh4uL6CjKa2QU80kfSeYUqIL42tTKIEFfQLu+SQ6OO2YKndP/y0f9ZdqVqw
         0lpbwFv4p2UmdUZvfoyxl4GFycvkHbDty13hnN3smFGOfc7L7Uj8yts2VmQhP3KY2NFF
         qI+rgIq4MIgaxMOML4nsW3Lg3cGCMIImx8EgJ6rwIo3dBuOijamnLSayK6tHFyO9D3RB
         f9qgUnY7V35c/g+9lAemTxD2nafX8z6F9q+E/CqdD6ZExikaUXfhgPc8WhKjZr/CJaEM
         inU2IVCFF2XdZSpnu0eTNl4mACoYx0zkFIpfEQJSnUs/IzRKm10jc2pHN9yZm8IHoQ3s
         wUpA==
X-Forwarded-Encrypted: i=1; AL+hErHlN33blEn6+fk1avNVFPI+B5teFSDrfhxXNMHBZy/+iTiQ+7J/29qf/ATOclkmvy4wyEKngZ5X4d6Acg==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH2j3HaTxXSu0WaHG+kWWX1A8AIULKn1Elbwymvh+Sy7LSrCPXv
	yVRZbwibFZTCRWVaITbuBv854wCYvSUdNcV2rYI1csL+rhGvvtkarpQi
X-Gm-Gg: AZFdTZcn17Gwu9c7abJnQiA4zznZvBARSgxNtHyqklX1hEQUTvuFM67m1zfY8wIxrRY
	VUfg9oGm9ur1zlCv8mSKah3461zQIn5s9yNxTFxPW0ZvXo/OScnkCb6Io3yvQBtT8wtdQmCPCcd
	RRACnftcOLzVuBOpYgorrAGQMwV4aj+k01+eqLCnruZ78WL5KlZUE0SppxGyVBaUHuEbSVfGhF4
	cuTG3PdjgXsH/UI+JL7b9TlNn7OpaQOIhf270Cy4mX1mYQ4yUi2cRZwHvoLyeO4XoLZ/op3fmhA
	yZ8GyGgIEo6tlZjvZtcjuT3v09rrTEwVMsCxUqRd8H93XQsU6kY6y2pzu4sVc3O3FEVxASGiVrV
	QZr27HQzVXQB4W0gV2qv4EGI/FGkD8GL64++w5+rHZ2AgKoy8dat97hnNioq5Gr5XiwAThIuOP9
	ztQtzqyACsva4TXzNbVnVM3v+hkHUdy7xnP2CGi7BUSwlHv0Fw97AOcSKc1rquuG9hJN73sBQ1k
	3GbHTOnqcneei1ybx7Y/n3RTDWd0WRz7uEDXF7mfVpEsI+vaeVi2P8LfDC2+i4mS1piZsKF+n9d
	tB9IQcs1jaQ9t51M7KZfKKc/pb6fFQAnuui3u70dIoOH8jqNmiudB5c6kmHgtnZsjMcObIUOKHd
	Srg==
X-Received: by 2002:a17:90b:1d51:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b9701ce139mr3477407a91.11.1797583885809;
        Fri, 18 Dec 2026 00:51:25 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm10325921b3a.0.2026.12.18.00.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:51:25 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH] erofs: hide unsupported features in sysfs
Date: Fri, 18 Dec 2026 16:51:20 +0800
Message-Id: <20261218085120.3018611-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The /sys/fs/erofs/features interface describes enabled kernel features,
but attributes are registered even when their corresponding support is
not built in.  This reports support for compression layouts in no-ZIP
kernels and for long xattr name prefixes in no-XATTR kernels.

Advertise compr_cfgs, big_pcluster, compr_head2, ztailpacking and
dedupe only with ZIP support, and xattr_prefixes only with XATTR
support.

Keep fragments available with either compression or XATTR support, since
packed inodes are also used for long xattr name prefixes without
compression.

Fixes: 168e9a76200c ("erofs: add sysfs interface")

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 fs/erofs/sysfs.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/erofs/sysfs.c b/fs/erofs/sysfs.c
index dfcec9376cd5..3723182759bb 100644
--- a/fs/erofs/sysfs.c
+++ b/fs/erofs/sysfs.c
@@ -86,30 +86,42 @@ static struct attribute *erofs_attrs[] = {
 ATTRIBUTE_GROUPS(erofs);
 
 /* Features this copy of erofs supports */
+#ifdef CONFIG_EROFS_FS_ZIP
 EROFS_ATTR_FEATURE(compr_cfgs);
 EROFS_ATTR_FEATURE(big_pcluster);
+EROFS_ATTR_FEATURE(compr_head2);
+EROFS_ATTR_FEATURE(ztailpacking);
+EROFS_ATTR_FEATURE(dedupe);
+#endif
 EROFS_ATTR_FEATURE(chunked_file);
 EROFS_ATTR_FEATURE(device_table);
-EROFS_ATTR_FEATURE(compr_head2);
 EROFS_ATTR_FEATURE(sb_chksum);
-EROFS_ATTR_FEATURE(ztailpacking);
+#if defined(CONFIG_EROFS_FS_ZIP) || defined(CONFIG_EROFS_FS_XATTR)
 EROFS_ATTR_FEATURE(fragments);
-EROFS_ATTR_FEATURE(dedupe);
+#endif
+#ifdef CONFIG_EROFS_FS_XATTR
 EROFS_ATTR_FEATURE(xattr_prefixes);
+#endif
 EROFS_ATTR_FEATURE(48bit);
 EROFS_ATTR_FEATURE(metabox);
 
 static struct attribute *erofs_feat_attrs[] = {
+#ifdef CONFIG_EROFS_FS_ZIP
 	ATTR_LIST(compr_cfgs),
 	ATTR_LIST(big_pcluster),
+	ATTR_LIST(compr_head2),
+	ATTR_LIST(ztailpacking),
+	ATTR_LIST(dedupe),
+#endif
 	ATTR_LIST(chunked_file),
 	ATTR_LIST(device_table),
-	ATTR_LIST(compr_head2),
 	ATTR_LIST(sb_chksum),
-	ATTR_LIST(ztailpacking),
+#if defined(CONFIG_EROFS_FS_ZIP) || defined(CONFIG_EROFS_FS_XATTR)
 	ATTR_LIST(fragments),
-	ATTR_LIST(dedupe),
+#endif
+#ifdef CONFIG_EROFS_FS_XATTR
 	ATTR_LIST(xattr_prefixes),
+#endif
 	ATTR_LIST(48bit),
 	ATTR_LIST(metabox),
 	NULL,

-- 
base-commit: 3d8a9611e776f9e6e28fa72138d7f98dac373fb7

