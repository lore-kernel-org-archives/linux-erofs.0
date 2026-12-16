Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2412A606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JeJb5W3g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJH4JFfz2yRc;
	Wed, 16 Dec 2026 11:03:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379391;
	cv=none; b=EhPV/Lk/JQFZC/q5n0fWmEZR2bHkkc+VaDYe15uucNPhuF85aKYJWN0Z1mddBMNUDWGYUv7pEhlgdbRdzBGXZsIeX0D6ckrHByC8OQ5Cw2xzu8o2SpdGSFlrzkjpu2T5B5+Z8sXWzShR5vuga1JDPzPUxYJiaHYwFdtJ3E5JrGiCilDfyzxr4sytsWq8Z2vymtbYsrN0cLa5HvbLam+18cr+IQMKCutVXaASNCIZ1AVE/D+8wS2iY2zwR4g9/G9rMBO26NCbNvEabAmHciz3gJuHUrp6gQilRmJskt+4gPeLtRyf9e6LVCdjaPtRD2b/tYhonY5Iv7K7HVZ4BfBPqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379391; c=relaxed/relaxed;
	bh=mTelT76ouCjjQtzmvihSyOgM38OOqGarZVsk+yxwX50=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=eo4DOj/u8jbRfV0tiq4dD5oW7XsESlwKre2HO7rFqghJ70WX2NzDB5PniBf/OE2r4KCPyYXZqdPcgs37QfJW2ji9HJ/08Bbsq/HhsQIQn5qlVLb9rfDInFiVxsJS3OhFye0JxAm/m18+BuvRd0hT5rVlVQJo87Dzlkkm7rWl/Nkt0+oXKwRPR/Jc3PfpqMSqQeHjG3rFYMBx4HefmhlaB8Kdb/ucuC5kTlWutf+MhbagxZROXrqCBurHJFIbL46zd7aqYZ2rJVtApVNs85cdOlUhx0Q6Dg5716nSf56cwYQT7s0whLGnvkMe5sWp9t/gBpUGUfKchRwBTckNO6rYmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JeJb5W3g; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JeJb5W3g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com [IPv6:2a00:1450:4864:20::42d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJF4y4nz2xDD
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:08 +1100 (AEDT)
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a357b1c649so989587f8f.3
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379384; x=1797984184; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTelT76ouCjjQtzmvihSyOgM38OOqGarZVsk+yxwX50=;
        b=JeJb5W3gM7CF7I5kdsVO4Yt+Rr+WpdV94pNaS0cUn6bTEDNFA07bCTPzI4Ln+BLYgb
         XTNRLkxSh14QInipYgNpMMyRIOEMfrMhfgIK3bbKfPFBZc5PECSysDCxxZXfPUE4GNuF
         k5PGKObF1nhhr6R3k7RDu/GDpxrP8CNvNHmLGVQPswS2CU4zMKUgk+mGGVax3gphYR0+
         b1G1M80+DlZAICPj/6C4gBTRW22ftcGpuPl5maPwdP9eJvtrnVgg0XmeP/Y6Cy0yhVtN
         cyWizy94VQ8e37IOV+aR8G8XDUw1H0iivvmdGatlYWB4461grkTBYmzXRJOarczhFemz
         7QSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379384; x=1797984184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTelT76ouCjjQtzmvihSyOgM38OOqGarZVsk+yxwX50=;
        b=lKibcPYqAn/vkxF/WfmaugtxVij7H3SuuWoDMBTuMdf74K8TBnrVbC3vQDkO9owDmD
         XlET9LcNNz/5q/sBxblaGJmYGn5SGyxGn2shw4KTxc8FjteiSwq5sZ96CEqsqONmf82c
         0K5nEz01BKQeQOhwWyNrirZer5a4uh7qGiEZZIbNx0N8mlks3IpYyF+j4SeT0r/zxcJv
         Sdqg1s+xojTBUEF7bswRJpY6G0bdEZGXoUJECREd6Av/zU2QXsnAXii7xWT8ZrhGehbu
         DfLTyZ4686egtRkSSAs+muihRKNGVC+TPfvPEbEXg2TxzNR1w1smUrDBOCCEIdjE5QA3
         e58A==
X-Gm-Message-State: AB4q+uGkDDG7thgHMt4q3rpo14LJLjT+GmkR0J9n6gn09g36vPAcTGwL
	eWliaHth0E8d3TSk2xp1JGw1x86Kdg/c7zxzVR71yx6bnsdRGdxefNjRPTys7NHAr7SEx73kU9l
	iQqJHFWM=
X-Gm-Gg: AZFdTZcp6fOBfSuw9Nhicc4gjCVOzBIZSycHiXJ4d0y/I3FhO/5ETx2EfIuBm4ld0tg
	UCxkdUnW5NChK/sTrW7umPgFrqc5VA4fpbNxMvBrJyb5+k0u3NRTsY5IUgtFVjgTSTnMGMz4nCX
	ekgLMQLZFpJH/V7EnsFzWgybEA0x4CoiWVTqB8WpmFHtMYm4HdOgdodDTl1wTyq1KRdW3ZhmjDp
	kl3q2al/wvIwFpJqQbUOj6eGeo3dzPFX/Z5325DzaKENy82ELbR9AuA5JphRirLu0fScSNG5J9q
	rxJHNsmeWCVGSXMoNGvbFfa9zW7ybNP3OZM8huH+DyFGNhH97Mf4CC0NJKsfQM8sk0meVC1kyT5
	SxTUb3R/pjCxatsza5/rS1GV5dqHe/CNWAyXNdPC8gRlhHMMCk8myRYna2uxywe6xrmVWBVLrQO
	sfC+LgWVetA8KmU9TjQ6tS7Zw8O+nXO8m98NizwZ+i83hKxcgnUrRTIrs5jYhf10C8aO3u6WOqH
	wS3+7LJujXGBQXpBOtFtHDSUI8nLj1DHAEHKvarItVjtOodE2el9y/qosx1jwoq0b81bI4mSR+J
	gKZuKh1+UT4rIMkjarGBD97NIKsNiZ4Oq/dzHSrpGzSg58QcO1ywr264tVUWxV7QYewIJ1gKRIr
	70RjpyIuqlL+WtQ==
X-Received: by 2002:a05:6000:2489:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4ea5ccbf6fcmr1590342f8f.18.1797379384030;
        Tue, 15 Dec 2026 16:03:04 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:03 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 1/9] erofs-utils: lib: use 48-bit chunk indexes for block UINT32_MAX
Date: Wed, 16 Dec 2026 01:02:52 +0100
Message-ID: <20261216000300.89218-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 32-bit chunk index with all address bits set denotes a hole.
Therefore, use 48-bit chunk indexes for block UINT32_MAX as well.

Fixes: b0f7f58b5c98 ("erofs-utils: lib: fix 48bit addressing detection for chunk-based format")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/blobchunk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 5b51d93..4ecd654 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -309,7 +309,8 @@ void erofs_inode_fixup_chunkformat(struct erofs_inode *inode)
 
 		if (chunk->blkaddr == EROFS_NULL_ADDR)
 			continue;
-		if (chunk->blkaddr > UINT32_MAX) {
+		/* The all-ones address denotes a hole in a 32-bit index. */
+		if (chunk->blkaddr >= UINT32_MAX) {
 			_48bit = true;
 			break;
 		}
-- 
2.54.0 (Apple Git-157)


