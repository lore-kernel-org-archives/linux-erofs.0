Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430DC606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=oe04s+li
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJR2Sznz3cPb;
	Wed, 16 Dec 2026 11:03:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379399;
	cv=none; b=OJnPcedNpVriGw+3g6GA44WXzpgYgUYPZywyPIrjbzhrlEl77eJJYfp0ZmAKnHbSaOWkVtGq4RfKEJq6dCAjc9DCjBe42aiItowYR7WGNpSshOTomG1XJ8j8Kgi2hT/7h/li9jjVXrrAv6dbmL0mmHjr1eNRIA7QG7Imm5x8+0u1N1OMAkGiBS4j6gDVghPleMvhdNpqwm7+9QUq7mkV0KxEjvXCycaN0sR7KD66U6GDVLNfAUCeMPitaF5bQwGrFgQvF9YTBbh+6tPaZPmP8HIEr2/81v4I973Zaw4NDcANRzsxLZhZ1ozQlt5faOXdOw3AIAisfHlDR0QO27D4sg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379399; c=relaxed/relaxed;
	bh=6scrXEkhLrvyOLpZpBEvTyKnWMr5Ie+EKe3yQ3Ki4Ek=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ft/Qtsy6gE24gR4JlS7RQdUMKmw81uAhhpjCzf8BLznUzMK8a7xIG0d4LU1b/XLDf3iKjjSmB+EsVnYUdC+wS8SGpg6dtPDVmt4sr4SnCZsOD9kaKmN7gkKTBysMRn0a9lUKD7IDKBc9S5x7AjutRc7AIKCq/IX6c5wCeKWrjyQLKfaCtK1fZv11VRnkI68SEuN+/HJWPye4ntm7I/vpr0RPAaI2IGtZ+aqnA/LaM7GYROK6efCCtYhhFE9WWjrUXZW91BZf49SYNa1cdbtCnyX8wqGOQB8+0x6btwMZWG9dLVYCxu75jYR3UOkabfbTHFEIgUgkFyAxE9b/mgTkOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=oe04s+li; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=oe04s+li;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJQ2f5Hz3cM8
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:18 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1062098f8f.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379395; x=1797984195; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6scrXEkhLrvyOLpZpBEvTyKnWMr5Ie+EKe3yQ3Ki4Ek=;
        b=oe04s+lif4OobG44SbaW5Npbm4ATGIf7asb9xllaY6cvVmrM5xpSzN3alnAbDQtmRw
         rle9oS21jcRTI/9601wK5OD86bGujxdaN/BREFn+7+46S8/ziik42izqFOl8Lc/M53Cs
         uZd7z9mxJk81K37fnI6FXOc6nQUB1kPGnZ3sLt+EAWKEmq2jneYmxkXgecXuU+THabjc
         Tug62gBCq5nq4lCBgisalRK2x2mE4GnaM3pywzIoCYwFXb/QMUBQI96QoBAmTjI0vMBI
         VVNHUHku1otQg/LQAxkeDexarv/yZS0jJUkcv/C+CE+j1BjCp4/6agH4IhmYATMWQXrE
         uiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379395; x=1797984195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6scrXEkhLrvyOLpZpBEvTyKnWMr5Ie+EKe3yQ3Ki4Ek=;
        b=c+EJBQytTpb7Yvo2SMT8LR/9cTo1xhyp2HfAsNzTYTWddfDVA6Y9OQ6qT/7XILih8U
         nIhZe9FFvfPs/9NCPCKkkvsqgrwIVXlAoBwOZLeTqH0tkun5W6iT2Bpoobvpnc0AGlr7
         3LCsON7cIyDb5TmXlA6hVvUyAy0Z0G5sjyxeuWaLPE0sXaKJ/Y3AoCnLR9IonBwmJHeu
         7au7ldv8JazouEkxKBdsftmPC4mR7ei5GHFocAZi1x1nbToJQcxfzIQBv+oQDCh1zfjl
         WqYMxdoUrYbhcJhIwbHP75Q9K4EWrAQkMf1y9PVnubpXeEUskYYGvGFlniQXQvccHxeN
         A9ow==
X-Gm-Message-State: AB4q+uFg3i+vAr3u40rnKYZLmr+FGg2ZcPaLtBaOgNGCK+kzAZT3VIrS
	u+q7mn7P5OFSHVDpVpuTzrbx3Z3jkzeLcycPvcmKQp2p2i3Q8xqBR892ZrnYWL15hVUU8T9G0kr
	z9Ba/ApA=
X-Gm-Gg: AZFdTZcgP0fTyX5vho/bd1ULnArhqkdKZQa8IqjlCSlDQVCmvsGTYTmhe+VZFYQ+LgO
	BMS1QV3y/cB+akWa1YjZje1FNjL2CrCYooAXiFRLxaUg+yH7s0ktVM9/qNNAdslEexmkym0eJg2
	zYg7pqJ2w1GWVeTb/JhDSq4k1ulQ0fQ3f5qswS4WmJm8BI1bt3KdNs8J/ztUJ6R6vPFZBSwJK+H
	UUQFDI9LcpyF1xUFInT+FVeto9WlMbwVI4L1YcpW9qpar9LkSBRynyeszfO5lH9zRY3yQoChr54
	80upW5MRyLTnHvjV9Plw2ZrPTgs2DftKgF1+OGVgBQ3hcv5r7vcPeFhTMCsP2u7bFWhpaKMQfPy
	OV9fqqoXqYrS9eKYPtur4xXj66rag3+2bibiaB2bToboRhhNhJxy4NF45xKekp0TWPpEfh8FvWv
	8e4ZZ+17pPX8Z24/E+8Kq+K2ggtLn5rRMLXjLabBHkYCdgeLsDZEzlerckWnjmGfD21yGTuxBuz
	kY55yQDsMdCsCnE6edl8IE7GhR8VyFSF3xX5CfDjDx9Wg2dAa8Iet8SLDzOP7n+V5n/EU4iTN/7
	Rl7zgMJVZqHV5d9rjZF90Pn8s/sP1k+sbu9Tfgac8MWQ3DO3k7FwUC5rc6midwm0NIzuPIbmUqu
	kKs92C5WQwFRBGA==
X-Received: by 2002:adf:e009:0:20b0:4d1:8b3d:7b69 with SMTP id ffacd0b85a97d-4ea7f388c62mr569631f8f.41.1797379395217;
        Tue, 15 Dec 2026 16:03:15 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:14 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 5/9] erofs-utils: lib: fix error handling in erofs_mkfs_handle_nondirectory()
Date: Wed, 16 Dec 2026 01:02:56 +0100
Message-ID: <20261216000300.89218-5-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000300.89218-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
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

Skip erofs_write_tail_end() if erofs_prepare_inode_buffer() fails.
Also return any error from erofs_write_tail_end() to the caller.

Fixes: a17497f0844a ("erofs-utils: introduce inode operations")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/inode.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index 06ef019..91c5050 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1601,9 +1601,10 @@ static int erofs_mkfs_handle_nondirectory(const struct erofs_mkfs_btctx *btctx,
 	}
 	if (ret)
 		return ret;
-	erofs_prepare_inode_buffer(btctx->im, inode);
-	erofs_write_tail_end(btctx->im, inode);
-	return 0;
+	ret = erofs_prepare_inode_buffer(btctx->im, inode);
+	if (ret)
+		return ret;
+	return erofs_write_tail_end(btctx->im, inode);
 }
 
 static int erofs_mkfs_create_directory(const struct erofs_mkfs_btctx *ctx,
-- 
2.54.0 (Apple Git-157)


