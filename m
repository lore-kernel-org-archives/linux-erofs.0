Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA74606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAE8cu+u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9Z6JqMz2yhV;
	Fri, 04 Dec 2026 19:32:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373154;
	cv=none; b=jhsJqjouckq0KTrFt1EQyt0zYernQptnkt8ZWngepf3tSxE+Uk2tSzkmoyyejULOzKnpJPbQAU/rPxgKALnni0PR+TLdKctYYEWAVrCJov039sb1ZQ1Hs9bDwPchRciKQqrNb2zxrdR8mPTH2v3Evvmuw7CQ+2Iyqia/v1G6cKwZ32nsRYcUaq1pGY1CpecB+kzuAFPjtn4BCpRHp7xP+EM+Cq9g28j0hrBZhcArVTtMVrOyodC8Cf6Xc8eZW+Jy1TVPqHefh8DsUnbw7cV13Hc6s/Tmw8DNWRv+JKugpm6JNc7EyvqTnzn0HXOeyke0CAwVDoO0AVlZh4UcYa/DWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373154; c=relaxed/relaxed;
	bh=3gWLsuxUbzoYjOZDy1sX+asDrDVJvMsdW5tHVSOMV40=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DfWFeD1P/zZQywHhyomqHurW0j4VrIPOl46Gaf3pP/KDiYCcsPCOkGPkhHoTEO63Je1jWBFgtZ4f/VcqaenwdlzqFjV/Vu+9Yb7JT8lVoS4wziEISyE8FShsFDDtps/dMpQwPWFmxyLNeElkf/EL7qQdiltpAB0GWRk1EdzNSftSq/LIpFY60Oe5QZMwwpC07Hd1LoACcA6EyTtKlv0WU7cUA6+jvraLbDfhdLqRIOi/hveHeIvAkeo9r54Y3QnkBqoLpHIVK5e1tXIAXQK+0pgQSrvQ3SEiIaApOrmVZPb3CdrAzmZictIUn2xWlck5cuoupVSgLZ1sX2Ei5av9+w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAE8cu+u; dkim-atps=neutral; spf=pass (client-ip=209.85.221.47; helo=mail-wr1-f47.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAE8cu+u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.47; helo=mail-wr1-f47.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9Y1zVLz2yS0
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:33 +1100 (AEDT)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so389035f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373149; x=1796977949; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3gWLsuxUbzoYjOZDy1sX+asDrDVJvMsdW5tHVSOMV40=;
        b=QAE8cu+uxgSEpzgelTQ+CC/BwwPZwiBniiZCtFbxUvYVqeR39nWVHfqS4GulZgENAs
         wiQcfhD82pA1JW41Z0ygHwF2InmBMMVr6WTL3nUSf1TPTQG1kD6UUPA+QxZTYHw1qs65
         pf7ydOwaNt8yI9gFtZBXY029lR9fFHsdjot2X5PGzz+aC9rcKtNwvWow9JBWF6541rgv
         3ktJOvcU54y5y3AuW4vkREnGDjctqfwWn758F/ZBEZvfCbMaQIkyvbD88342E67+fgv4
         cykslNNo6kfQwi6h3FTua/uGNVhkhcxON+9yzN1NF5umowShRBRA+M3gd6FIwdzz6T6T
         3gHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373149; x=1796977949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3gWLsuxUbzoYjOZDy1sX+asDrDVJvMsdW5tHVSOMV40=;
        b=jr1IYGzSz9dZ/n3rlMb6v1EihdR3GyqxIvuw5Y7sVzVWB3CyxBUK0mnzNohY2w6qsl
         tMO6GeNyURXNZv1JYu0flXErmRHQH4RoafEc2ToPy850cJRfcDfRvPGsvLLLmt1y46WA
         yRlGaPa3z0jdpFUI3H0RjBllWZD1QsQY2BsFBk4bvcwYJsbWD4rFKNiZtVZDZtJ+fvSW
         aZ/9Y+SKU3FygG+4nJe/3HT2psiSGyGc4Rw+71gQhMGBj4tq7Wb1j+fpLqrTKEG0b4lu
         HRzs+lgxYgP4M5E6vHqOchgRSM/MYzt9q0Jd6qRapwfKEQXsjUAsClh624yk80k6mROW
         xg9Q==
X-Forwarded-Encrypted: i=1; AL+hErFhguiFpJwPk4ycTCyDxVArlZ5r89wgVTNFF4VC1GODFeLsJWAvE8Io7bAAJk1jH1BfQTObdAcJSB9IZw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/VLQMPt83XVi7h0NqJxl5JQgpULikzr1k6tgr+0AgF3qiDK4eO
	tVKnfqde/7m1eVN/fz3IdD8DsH2VvNm13lglP7KG7Y0X3R8cephAWc92kInOhg==
X-Gm-Gg: AZFdTZfVe1HSI2J4irjG8rcTmZ5O+Bl+BVwzc+TMSZirR//zp4sq2LN8GU/o8Og5dB0
	QBm9WoVU3UVe6MnqubCwiYdFjLb3c2R+2QwOUn7FxwrvvgvQXDFkeOL49NKK9rEG12SGX57D/MJ
	7M/9vPOUGkDuut2Swy+1MN250Uxe5GZLpC9IqQGQCXrxMnjeVRq5C1RzP3OAhbuAkCLMlYTu3k/
	qYFX5Fjlld6Yl/Pfy7m4RCkTpb2m93cXRZZOUbOhRr9jhWwe/oY47V6XeVTZlNBGmshQYvYEy38
	v+e/XZLEfnTqIrxRLRxSPDdEhChi2QH3ONf173Zjd9xX4doBswhg3WUlSRls6ailJ7z+VqiXrOw
	KkYDe112hAuahKlf7uubSe726C/gWE3Xc91VNYnLwISuPBW8aw4UUtLEBWBSUS8SH+Q1gsm9klK
	jL3fCS7/C1eM5ZkWAe9XXiEWZ9xu1ScXdHOdEwofXk7jHhlzX9UJ4vJTLKwU3Ih8r57XhMDXcQJ
	Sh2fYh2FZBxYHEOkUmJ1VjOTG3BvVtHdTVFuWCawPY0VlKlgCKLYjk8LsQMEhPMg3JBONST55A3
	l9JMiXB2s4Fdw8Sg0Xwmtgs3CgPDLSopPne0RwPo2zRYgHFesfCVQ3wvaOwTOh6leBLViA==
X-Received: by 2002:a05:6000:186e:b0:487:6f2:1a4c with SMTP id ffacd0b85a97d-4d1ea4b3addmr2218464f8f.25.1796373149215;
        Fri, 04 Dec 2026 00:32:29 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:28 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 12/16] erofs-utils: lib: let a compression worker without state fail its work
Date: Fri,  4 Dec 2026 08:32:14 +0000
Message-ID: <20261204083218.1068082-13-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083218.1068082-1-mike.malyshev@gmail.com>
References: <20261204083218.1068082-1-mike.malyshev@gmail.com>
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

A worker of the compression workqueue gets the state that
z_erofs_mt_wq_tls_alloc() returns, NULL when one of its allocations
failed, and runs with it: __z_erofs_mt_workfn() dereferences that NULL
state on the first segment the worker is given, and so does
z_erofs_mt_wq_tls_free() when the worker exits, even if it never got
any work.  Either way mkfs dies with SIGSEGV instead of failing when
memory runs out as the workers start.

Fail the works of such a worker with -ENOMEM, which the reaper of the
file reports as its error, and return early from
z_erofs_mt_wq_tls_free(): there is nothing to free.

Fixes: 830b27bc2334 ("erofs-utils: mkfs: introduce inner-file multi-threaded compression")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index 67fb4dc..76375cb 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1645,6 +1645,9 @@ void *z_erofs_mt_wq_tls_free(struct erofs_workqueue *wq, void *priv)
 	struct erofs_compress_wq_tls *tls = priv;
 	int i;
 
+	/* the worker's z_erofs_mt_wq_tls_alloc() failed */
+	if (!tls)
+		return NULL;
 	for (i = 0; i < EROFS_MAX_COMPR_CFGS; i++) {
 		if (!tls->ccfg[i].enable)
 			continue;
@@ -1666,9 +1669,13 @@ static int __z_erofs_mt_workfn(struct erofs_compress_work *cwork, void *tlsp)
 	struct erofs_sb_info *sbi = inode->sbi;
 	int zsetno = container_of(cwork->zset, struct erofs_compress_cfg, zset)
 			- sbi->zmgr->ccfg;
-	struct erofs_compress_cfg *lc = &tls->ccfg[zsetno];
+	struct erofs_compress_cfg *lc;
 	int ret;
 
+	/* the worker's z_erofs_mt_wq_tls_alloc() failed: fail its works */
+	if (!tls)
+		return -ENOMEM;
+	lc = &tls->ccfg[zsetno];
 	if (__erofs_unlikely(!lc->enable)) {
 		unsigned int pclustersize_max =
 			ictx->im->params->pclusterblks_max << sbi->blkszbits;
-- 
2.43.0


