Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8E8606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 06:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV1MFpXc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq47H56qyz3cLQ;
	Wed, 16 Dec 2026 17:40:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797403259;
	cv=none; b=SIVQB8rBw6JQwCVilT6S69dwjeCSGY+IKxUa/j1e3S02VXRHtTgjmXNsT84kIarXOBVxM2FH9wrlUc5PMg2GtgVFo7feF0gkEIl22uapRW62oX1lSYat2g/Qp+T2RbCaIIvzxV7T0ZcaWNChA1Udxu8cV0jXibv1nd1kBEbVJmZFLXOeSLTCNdFcNFRzKT3Fz5NG8Fu/iMkOptdVvrKh08X1SEnQj7Bo22P/Fe+Og+FpbythpvLD7Ep2v2m8oaibkh+EopmdDenE6bQsvYc8nSIQpPZbcUi1S/DNV4ZD8c3Zw/bkUj1gdgRzmW+qzDuDPpKf3wS/vqSiCEsHiCnUIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797403259; c=relaxed/relaxed;
	bh=4XJkl/bhFUX6rBTCkFaP6BYvtQZANitPiswP8wQaVn8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=JvBrMjQeb7qJM4CTBRXpqjbPUOemgpNDUYf71+olmInc6tjesQex5QHhTAZtSm80mJ/jpnAYjIAfHPb8DKnK9xrF3YIxTtsC967laar2zc8HOpzoQdrNxF0InGCK4Wfm7CcvFJjsDBK7P2CcHIYVmI3gNkFK/U2PaIuoeHxM8Su5+mT0xpnNi39eIzYPAhXsDyYaWLPN5DGennVv9k3jXtoxmAVPdkCt3vNl56+/3hr+gS8Bz2+KdBeNl9hPOzYdAP+zL9uZifs3OxoDPTLo0jmmuPItfm9yvGqDbFBo4oQN81hN/8iDlEyAmG19lnB4T0mHfXztUsBrvrr4IlJSZg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV1MFpXc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=qwjhust@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV1MFpXc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=qwjhust@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq47G1Kvdz3cLN
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 17:40:57 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f02f04a426so11631655ad.1
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 22:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403255; x=1798008055; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XJkl/bhFUX6rBTCkFaP6BYvtQZANitPiswP8wQaVn8=;
        b=EV1MFpXcThs/GBdzhznAg+vNNwGkwdD1FWQ4Hb96H4YoD2VhOFtl6VLhJwphVXsbgj
         I9savwOKH8ClL2M5caRD1E8hgBvNRyd41JN5EYkpcQvLxDYvffASa9kGqKPg2gbEWwUl
         7+/kHbLpst+PJaC8GXsSYzn91FZ0DvncTHqZwt3wNLGqVfkyYqqRaX/3mtCG+XkadQAu
         iWOynND0qs+xm9vSMWObnbOSzTk+3RzjhP3LXcei4l+LsSu3bIu7jwBzFYQ2EGZtG/6N
         3HSufgLQ4g/UudzcmKOO/P7bY0lrBHXsH4VcrnZ8WbS9xx1OtvEDSEMklY1vcXvGFGTK
         AD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403255; x=1798008055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XJkl/bhFUX6rBTCkFaP6BYvtQZANitPiswP8wQaVn8=;
        b=mVvhCoMCghEZdl5Rd73Ac4Sn7vjIsMbbqYSW6eckF+tXb+maJ+4gwjy1NeodIG5V+t
         x9W3BYmz/9OUsdO7SsRKKOqadLVu/UwtgZGiB4i1j/ErZe9Xdl2tWaTMXu4K85JmgnZT
         +w0pLMCcPe/IuFwcIF58/ZHPVkD/7O2Cmbf4D5I/qo7mAIHCQrtXhRbpg10vb3F5cOY9
         oPpO9yAeppkxpGARJklp61XJs29MZdEyEIdZ4X7zfEu9pdoEhkehnCkd37NRnykzuYjI
         K2Ztw+OxEG4hZ/PmNgi6jNOrUMjEcLZ918KXIs5D28NZ3FK4ejkSHaVMCHrJ7DmM6bnY
         h5+w==
X-Forwarded-Encrypted: i=1; AL+hErFE0wGlOS/kyyTFbs6oJWuA+xk8FpQBOAuMryNFTZHrVMSaSD/N8TYAnYqEagGKtxQULfUAH+KcXGOHWw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH7HYxa9JLOLzM5y0JDM232d/FI+qnZaVb98ILMVvUJjoxEBMs8
	+6Hu0JmfwuE4qYzzRk29Jpw48duxxmu6wnihWcH373zKnn5SEm5RQ6pl
X-Gm-Gg: AZFdTZeblKoVTIihyzvKY0yZuchsadKIp7nMX+fwDPf6/Q2WKvaEJIlPuE2lQ3RdbET
	wBZox0oNNhVMHVeyPneBm/xlw3mV9inWQZE4i9Y8aSzjF/Ngf0y19BgYq5cZYsu5JbuAX06OnqR
	Acxbgg34VWzc9m7w7KW6DL9YsXsLThwuKGh2hjQ+versgQRF/31YEIdcIli1YblGYucGWOzfZb2
	qkP47JxvW1HEHYrjFplLtFK/WJKT6vLeF2srqbmmdLR/y82ZeMQKBN3D/gKpkaPU4NrOSwa36vU
	TbRs/ViUK/otQWejjIkbVo6OSpQFsm6HawAwkbw6jT0mpCWccfDxfI7aOQ5j1O7YaYEhhhcXMWw
	VXUJsKVF5lXmbxaGHbOQ5zlWvBc7scZrq9Har2DYThJ9TE8TSN9OLO7VAMO/3R3qXilb0ho0tw6
	45zHzqOFYGopv8FWUJt/EMPOEks5cps8zigasa3hKo4EOsCvrvJEaEVaGfWSXG1lMSMQc9NmkxD
	7bopWQcQ2dxTDufBp/JH+ZPLKiddi50DTrM3Tvj2s7zek6fldLd9KnnVRfwg/rqCU5Vq2s/nxYX
	XVX0TKWWQcQc73g7ZnX295S6uCiDNvZkzqEJY37d/SKzE5n9of9N1h6NSXbNVtrImdMYgLeE18+
	C7zzHIU9G
X-Received: by 2002:a17:903:2acc:b0:2e4:b112:14d with SMTP id d9443c01a7336-2f51ffb33femr14765955ad.54.1797403255210;
        Tue, 15 Dec 2026 22:40:55 -0800 (PST)
Received: from qiwenjie-ThinkCentre-M760t.mioffice.cn ([43.224.245.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33047475ad.45.2026.12.15.22.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:40:54 -0800 (PST)
From: Wenjie Qi <qwjhust@gmail.com>
To: xiang@kernel.org
Cc: chao@kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-fsdevel@vger.kernel.org,
	shengyong1@xiaomi.com,
	qiwenjie@xiaomi.com,
	qwjhust@gmail.com
Subject: [PATCH] erofs: use dropbehind for buffered directio fallback
Date: Wed, 16 Dec 2026 14:40:48 +0800
Message-ID: <c4685429113c5cc45105a83c3d4203db5e92cbe3.1797402813.git.qiwenjie@xiaomi.com>
X-Mailer: git-send-email 2.43.0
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

From: Wenjie Qi <qiwenjie@xiaomi.com>

File-backed mounts can populate the backing file's page cache even when
directio is requested. The backing file may lack direct I/O support, or
its filesystem may choose buffered reads for individual requests.

For backing files advertising FOP_DONTCACHE, carry IOCB_DONTCACHE on
directio requests so buffered fallback can drop newly instantiated
image-cache folios after copying. Respect the backing filesystem's
capability declaration, as internal callers such as NFSD do.

Keep IOCB_DIRECT selection independent of FOP_DONTCACHE, so filesystems
without dropbehind support retain their existing direct I/O behavior.
Leave mounts without directio and the completion and error paths
unchanged.

Signed-off-by: Wenjie Qi <qiwenjie@xiaomi.com>
Signed-off-by: Sheng Yong <shengyong1@xiaomi.com>
---
 fs/erofs/fileio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/erofs/fileio.c b/fs/erofs/fileio.c
index e13293ec70de..3a410fce0fcd 100644
--- a/fs/erofs/fileio.c
+++ b/fs/erofs/fileio.c
@@ -53,9 +53,13 @@ static void erofs_fileio_rq_submit(struct erofs_fileio_rq *rq)
 	rq->iocb.ki_pos = rq->bio.bi_iter.bi_sector << SECTOR_SHIFT;
 	rq->iocb.ki_ioprio = get_current_ioprio();
 	rq->iocb.ki_complete = erofs_fileio_ki_complete;
-	if (test_opt(&EROFS_SB(rq->sb)->opt, DIRECT_IO) &&
-	    rq->iocb.ki_filp->f_mode & FMODE_CAN_ODIRECT)
-		rq->iocb.ki_flags = IOCB_DIRECT;
+	if (test_opt(&EROFS_SB(rq->sb)->opt, DIRECT_IO)) {
+		/* Request dropbehind for buffered fallback where supported. */
+		if (rq->iocb.ki_filp->f_op->fop_flags & FOP_DONTCACHE)
+			rq->iocb.ki_flags |= IOCB_DONTCACHE;
+		if (rq->iocb.ki_filp->f_mode & FMODE_CAN_ODIRECT)
+			rq->iocb.ki_flags |= IOCB_DIRECT;
+	}
 	iov_iter_bvec(&iter, ITER_DEST, rq->bvecs, rq->bio.bi_vcnt,
 		      rq->bio.bi_iter.bi_size);
 	scoped_with_creds(rq->iocb.ki_filp->f_cred)

base-commit: 43016d65d95cc0b3033f3eb46b3b2181f6c71cc4
-- 
2.43.0


