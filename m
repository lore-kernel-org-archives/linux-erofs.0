Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7328D606A31D
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 19:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JHe0F/DZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl67R4l0Zz2y32;
	Thu, 10 Dec 2026 06:57:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796846243;
	cv=none; b=OjGeS8+HDw5Wa60uOmoTOseXKsLKeKgiSRJs/Qj0M0EHSd+yUt/dxJEfTxLBeHDA/ZYfZh0ufUQMGz+Y8UVWI1P2NxnmCwDcQc4OooTKt6saMpqhCcqamJez95m38Lmgz/CykcV3qSGbJYizTHKmbC1urnFOA5S/pqapIDXoFbFaQRfknIytfK8wHo0WZpfaGHowiDhZwQm4aciPIT8CX6AqdP7jECJefStGc2HiEV2IQBi7wUc+wYer0gY3PCOfU1e+Zfm5CynJ3GlCy6jN+LEMQaapwG9H4m7F46lhPtL0sivbvUq2SG1onw/RZutd22doF7de6yZjt3qb1WacWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796846243; c=relaxed/relaxed;
	bh=hNXJbvbMt35BwAA8yh8OmqBij3Wbs+4NzHVzMdj7m8w=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=E56BGBgen4KvBeBtuDsTkLM40uFMo4vHj6+IhmH17ZQe/7esZ18bkZqAXhU2INev7dKEp2zUs9Hu8NMH2KK3Y6exg5Yh/kLHYaL5VWCmF5GpM5UY0noChGCxYMAOQK50cJQQxCtafVRvLcLltMIygM97rp9rEZXmXgr4/GYWFvMYXqU+8qRDDf3Ly7WYEXZxKgffpxl/usJc0QBwPln395DcIW4wLwF+J9MGcDa9IK/AEG7bba+zG2iTlj0c8CAESXx7Rhw7qL8747Hm2ae0t5MFMrBc1T+myjzWkmZzdC/ILxHAe3c8DzG+eI97FWgxQhivNPE00HxRo6DjUjhDBw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JHe0F/DZ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JHe0F/DZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com [IPv6:2607:f8b0:4864:20::102b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl67Q2bgCz2xsW
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 06:57:20 +1100 (AEDT)
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so679343a91.1
        for <linux-erofs@lists.ozlabs.org>; Wed, 09 Dec 2026 11:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796846239; x=1797451039; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNXJbvbMt35BwAA8yh8OmqBij3Wbs+4NzHVzMdj7m8w=;
        b=JHe0F/DZCJtWsywI99Od6S8GHWcb32d7avwFqCXnqeBdPF+EJunLERh9R2x6Z1PPwx
         zLDOn28ODAOQaK7DjC92O3XABImAsy0qd25/PE6oScXYQwUsHG6a+baM0Q0AtArcoaPY
         SDkIRc2yCkDJliy2HGrBtHd+pfKSW70gTJPL5EBFFk7v7PvsZzElb18s598l5UGf+HtZ
         7kYtJk1vs7CBSKvBVsWMnlClgQnxcHcUN5idWEUUneZ7DMt8RqEp5LGJB/aR6wgE2+Q3
         PE5l/MLVSm++OBFIyZwIJCz3Qs39aatQ2utNDvbvdBrTd08rYov1J3lsrmQ0UXh4trDr
         iWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846239; x=1797451039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNXJbvbMt35BwAA8yh8OmqBij3Wbs+4NzHVzMdj7m8w=;
        b=G33BvZVq8+h2N5Tfn+QKToDTCatjXxvz5MJDgF00xF4fUxIdtjLOOgRN39KJ8Uy3dE
         ygZxzYYzc99zQpIPOjMaqbUzurYI05h3t97EUV5dKLcFVD2M0v8ynDQv3UjIV97V2+o9
         vQcwq79IiRJuso16V3SteoMvJVR3xz3Z6j1mjZASHYhxvxWWJdpkjrzffAwGGY4snMML
         tuW5T8SvnbRHjJgt1hdkzpf16GHY91lPq/V8b2Exob8OvE59ywPtYu709CRDVVqjot+m
         xjKYa8Mp9hJ5UDaF7pLabo3cQ5vRV/R17fraR13seqlaARWAvvIdktfDo8UZOAmdhMum
         3VlA==
X-Gm-Message-State: AB4q+uHJmv2ahVENyp8PCF0qNqZKo08yar6l7Ccbncf8zaETn4A/NxYG
	QhtALUmnKQsaSxP4J9jYQbV3t15e/UYINfkzjLSqtfLY8Z1rAdv21lk0ntPDAwNOlBHA9UnPOVm
	zsv8cN6tmFA==
X-Gm-Gg: AZFdTZdzQFbQu323tmv5YUVaEck+2SyO//K8OYw6KSfjeWR3VO1H/K/ahINleaw/jqk
	G0Qr3JBuOGpQ/KhV4z9IUjX//5MhqgcFUWHZ9VzwwhCyYD4Asdfpki2FiJSNYL0n8fUydkrt3WV
	okXV6cl+YttGCUlHAygBjT9fXLKklG1L6kMZkYCb+Cv3DchbWxGlXfztDLPDjB84tdZF3UkO1Wu
	mf734S4uMHYMV8OdYR+/0gT74tCpRE50fKpCEcS6oNqyykA67ccfk0doRVxCeOHK2qYtFoThbEC
	Ejj8s/6ks2vlxOsusHqPoSbvGZMsOxsHBpwLE+YHID9/7zkm1unuvJqHlDodYZgomFLMpy6WWtQ
	ZRttlElrcDQRmuEqS8qCoves7ChzmK0mJP8MPHVuTRvgiE/zJbNBY/7ahd4s/3Pm1bH1q5i5cYi
	3j55WKAZJs4hvmHoluTPlbOwosDkZ1f+VkqxB6zJvtj9n367y3ukzSVLRDTTlBZvX0OGa/FaUnl
	2UbQaD8+1lmPcJHRdLOmR0Xdc5dfgiPyW8e7pUx/OW4E4GScqP8xpiLWx67lavvbqRwlr0lSeTb
	8UajeKME51ECI81v7j0FGTN8ZNKoSbYMOAuT4PCkarI=
X-Received: by 2002:a17:90b:37c7:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b86f596c8amr3390750a91.17.1796846238745;
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
Received: from F7R9GP321C ([50.175.102.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f94e957sm80482a91.4.2026.12.09.11.57.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs: remove dead device tag fallback
Date: Wed,  9 Dec 2026 11:57:15 -0800
Message-ID: <20261209195715.23969-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the fscache backend was removed, mounts without `device=` always
use flat-device mode.  Mounts with device= already have a path for each
extra device.  Neither case can reach the on-disk tag fallback.

Remove this misleading logic, which still suggests that EROFS can use
on-disk tags as device paths.  Device tags should be interpreted
exclusively in userspace.

Fixes: c37460cd9b2f ("erofs: remove fscache backend entirely")
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/super.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bce0b..a55f553b24c5 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -145,16 +145,6 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 	if (IS_ERR(dis))
 		return PTR_ERR(dis);
 
-	if (!sbi->devs->flatdev && !dif->path) {
-		if (!dis->tag[0]) {
-			erofs_err(sb, "empty device tag @ pos %llu", *pos);
-			return -EINVAL;
-		}
-		dif->path = kmemdup_nul(dis->tag, sizeof(dis->tag), GFP_KERNEL);
-		if (!dif->path)
-			return -ENOMEM;
-	}
-
 	if (!sbi->devs->flatdev) {
 		file = erofs_is_fileio_mode(sbi) ?
 				filp_open(dif->path, O_RDONLY | O_LARGEFILE, 0) :
-- 
2.54.0 (Apple Git-157)


