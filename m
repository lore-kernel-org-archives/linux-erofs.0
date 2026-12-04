Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF320606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLG1SiHq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9c1Kxrz2yQn;
	Fri, 04 Dec 2026 19:32:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373156;
	cv=none; b=j9UjpEKoJ4GyfCarrzELWvrf76QVRvoWPMYo0+kDzEnHes36xInUtC2rEYpDGvUkLULUcJLXHVg/ClQAsNhrBr8q/C/d/zwCf+c73bsRTMiRxqoBt6ppaLqP8qpUl3m3otezlhSQTtu5jJXyMIZTVxCH/3CDWTXjhIOapAFhdg/DZRbho6zbyulggPRMboO3y3R6sB4E4SEgfucCHSosJFr1GyxZYV3p1LzTLBeboPqUJYgMmQrpDFZ0gbg6c5P/yQ0I7vHT0AX8v2v4uF5t+DsKrJlpE8PjtuIzYDyO3UX6qQX8fHFMz0gVZOWl7WyWXB4ToodkWDgjhVggVgtYmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373156; c=relaxed/relaxed;
	bh=6qft4IFMwKpJ/Pr9sW3WVB/lVEDbCMOcJDMWnAeK3W4=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CDeU+DFXLWfSLKVtOl0ZGRNxS3j3GA1r7qof1Qdr7fnQ0Bwu96uY7dsxSI2nO6ey5dD75/Zm692Cw4zbA72TLAuiBP8Z03vtZFRfENxGECGhmykuUccfcokjiRf/vsA3cCzkD2QIRz0YgnrU5BJc28LQEepIymVvvc3r2OLTz8BFRsG3hk3VEdjyPSOX3KLg6TVF4rp6sqMubCHchNLLLZSPHUig/hIzIDdcIr4pcF98QzejQNtG2M89uInASboZeekRpYSgrReC6wuwJRDBI4FS/V0at5VAHjK/L+MindYlFuUaRfszjDkVWG3+hmytRVZheyPKDJSlJWiqQWUfyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLG1SiHq; dkim-atps=neutral; spf=pass (client-ip=209.85.221.54; helo=mail-wr1-f54.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLG1SiHq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.54; helo=mail-wr1-f54.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9Z4qQMz2yRC
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:34 +1100 (AEDT)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso383595f8f.1
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373151; x=1796977951; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6qft4IFMwKpJ/Pr9sW3WVB/lVEDbCMOcJDMWnAeK3W4=;
        b=yLG1SiHq7lH4oRH2frtapdXgKe2qp09GWkStW1DBXHgnfyRMypUFZLH9QGsOWVD4Fk
         3xzeuga7vg5nQg9WaMnPnO/CfFL44pNjeHxVmmzi02mTZceJnU+aIenuzqKFJKS56Lit
         2LDDJa2Qmt/Wp2k9gUVAKNDV5BADY6QNKafMhqwSqa+XscuVMnqoSi37KUpr5MgbObyN
         DsHDcMbg21EbUiXS9PRU2dSfCRAp2ylrXQhnOyEyo0M/stvTfV8U8z6OxNy2cV/3ZdxM
         05yHvQLwy7VLsUZgn3qTtqVV1QEo5yFkT9O0HGIS3I1w7+SRGNH1evGfGRc6Od9wbENy
         PmQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373151; x=1796977951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6qft4IFMwKpJ/Pr9sW3WVB/lVEDbCMOcJDMWnAeK3W4=;
        b=z0jwBn3C/J1tEXv+pNXILtd0YHzU624xSrh+EAtXvkoq6QhzCnDbuZHtvPg+dIjEMo
         G1zUPXg0FFUyS+V0zBwtgb4G4LqwtWWmdbqINzTAPzFh6IMAWYliGRzhSy/kPDYihpKa
         kjE94o84Lscm6OCc5vNXtzvIRVMD1uzFt2mAudSAxQdaLyR9P58upqSbkjvs/Ww55hfj
         QGDp0mAEFF0tRDgErm8BjM18N9Fnwg9bs9+ulTNjTaR094IOGqZbgO/YhTMGXGRnL2V4
         FBOmyyghGieuVBKMGTBK1x8lZn7F+7talS0BuDZftK1U89HcKawoKt+lMmLx9jgDuBF+
         y/7g==
X-Forwarded-Encrypted: i=1; AL+hErFXlV2FGHn5GIhGvJYRMFd4WHVuYnZu58H9/gWlW+S54YZ7WJ3WrC8nmWOgqL1TEKuAssXXwFt7NvUtvg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+p7vGklXNtNnto5O/NEkfO889an6W0ZTDSBkJuxMJoTER7K+tM
	zYNI5I1tcVKNjbh1tSKWC3AWcO1sn8huJTda78dRN/H7Lli4AW82RiZhDlYztA==
X-Gm-Gg: AZFdTZdUIci+LElTHUIZvs1/3eYNjWYASVcUuLHZfCcmOqKEmBARKLY9mCwgt6vcgpu
	iS7lq2QFmzpeGXqtL8Ive/dtMDx4Wzq8beUrn5mc5cBKIRyvHC0E/V05jTERQmRMa7+8av8ohi6
	jjTVF+G35BllUTsgyvschLHu5odBxoSUjZOdtjPPd4fcI5BnfWiz0NVvGzHAzClT2ZRwqUGfaNh
	V1hFW5DDSrcriZtA/PnHARHkfgXgFPrrw/iJAotHSTWYZzWXSi2VbJami8TYJZKRDpfXrJXMQn3
	FFZGlm5CX9l2ZalrMZrj+L/KUXeQ60hMD4b72ROHC+z8T9DHYczwJKdR4ZC1Labq12r1h+kX5TN
	+mVX7uQS8nHfhFqu6b/pUfBvgDiUgA53Ml8wy0xkInyVVl+U2QIZWM/6pk1fVw7kcp6S1TDTJsO
	BFRPwxNtnp4e38VWs59cbheHj86gbvSCRyGBt3LtY60M2bdI7/yKp7368TN/+7SkqylORqqOS5a
	vpen9lgxd596lxCaQ8ith+UijDF5CsrY/w2GdBwU8V2MR94KqxhucKq6P9fs0DOTy9LIEN30KFW
	ioIyyQlQH25U5zgY7tO+6Jd+xp9CtOzIlwQd0vFoCbYyrd6R+FAjTGcvuByM1/qUTNtqsg==
X-Received: by 2002:a05:6000:2503:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4d1eb030bc9mr2961947f8f.34.1796373150669;
        Fri, 04 Dec 2026 00:32:30 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:30 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 14/16] erofs-utils: lib: report a failure of the one-shot erofs_sha256()
Date: Fri,  4 Dec 2026 08:32:16 +0000
Message-ID: <20261204083218.1068082-15-mike.malyshev@gmail.com>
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

With OpenSSL, the one-shot erofs_sha256() can fail (EVP_Digest() does
when it cannot allocate its context, for one), which it only checks
with DBG_BUGON(): the digest is then whatever the caller's buffer
held.  Its callers key deduplication on that digest: chunk
deduplication (erofs_get_chunk(), and the zero chunk of
erofs_insert_zerochunk()) and the deduplication of compressed data
(z_erofs_dedupe_match() and z_erofs_dedupe_insert()).  A garbage
digest can match another chunk or extent, and mkfs then points a file
at unrelated data: with every EVP_Digest() failing, --chunksize=4096
stores two files of 64 KiB of random data as one 4 KiB chunk repeated,
in an image that fsck.erofs accepts.

Return -1 from erofs_sha256() when it fails, as erofs_sha256_done()
does.  A chunk whose digest cannot be computed fails the file with
-EIO, and the zero chunk the set-up; a compressed extent without a
digest is neither matched nor recorded for deduplication.

Fixes: 26ea086bf721 ("erofs-utils: prefer using OpenSSL for SHA256")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/blobchunk.c       |  7 +++++--
 lib/dedupe.c          | 11 ++++++++---
 lib/liberofs_sha256.h |  4 ++--
 lib/sha256.c          | 14 ++++++++------
 4 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index 5b51d93..b178ae6 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -95,7 +95,8 @@ static struct erofs_chunkitem *erofs_get_chunk(struct erofs_sb_info *sbi,
 	u8 sha256[32];
 	int ret;
 
-	erofs_sha256(buf, size, sha256);
+	if (erofs_sha256(buf, size, sha256))
+		return ERR_PTR(-EIO);
 	hash = memhash(sha256, sizeof(sha256));
 	head = &chunkmgr->chunks[hash & (EROFS_CHUNK_NR_BUCKETS - 1)];
 	if (cfg.c_dedupe != EROFS_DEDUPE_FORCE_OFF) {
@@ -698,8 +699,10 @@ static int erofs_insert_zerochunk(struct erofs_chunkmgr *cmgr,
 	if (!zeros)
 		return -ENOMEM;
 
-	erofs_sha256(zeros, chunksize, sha256);
+	ret = erofs_sha256(zeros, chunksize, sha256);
 	free(zeros);
+	if (ret)
+		return -EIO;
 	hash = memhash(sha256, sizeof(sha256));
 	chunk = malloc(sizeof(*chunk));
 	if (!chunk)
diff --git a/lib/dedupe.c b/lib/dedupe.c
index b242f7d..2d7b953 100644
--- a/lib/dedupe.c
+++ b/lib/dedupe.c
@@ -127,8 +127,9 @@ int z_erofs_dedupe_match(struct z_erofs_dedupe_ctx *ctx)
 		if (&e->list == p)
 			continue;
 
-		erofs_sha256(cur, window_size, sha256);
-		if (memcmp(sha256, e->prefix_sha256, sizeof(sha256)))
+		/* a digest that cannot be computed matches nothing */
+		if (erofs_sha256(cur, window_size, sha256) ||
+		    memcmp(sha256, e->prefix_sha256, sizeof(sha256)))
 			continue;
 
 		extra = min_t(unsigned int, ctx->end - cur - window_size,
@@ -177,7 +178,11 @@ int z_erofs_dedupe_insert(struct z_erofs_inmem_extent *e,
 	}
 
 	di->original_length = e->length;
-	erofs_sha256(original_data, window_size, di->prefix_sha256);
+	/* without its digest, the extent is not recorded for dedupe */
+	if (erofs_sha256(original_data, window_size, di->prefix_sha256)) {
+		free(di);
+		return 0;
+	}
 	memcpy(di->extra_data, original_data + window_size,
 	       e->length - window_size);
 	di->pstart = e->pstart;
diff --git a/lib/liberofs_sha256.h b/lib/liberofs_sha256.h
index 6bcf03c..484ae42 100644
--- a/lib/liberofs_sha256.h
+++ b/lib/liberofs_sha256.h
@@ -23,7 +23,7 @@ int erofs_sha256_process(struct sha256_state *md,
 		const unsigned char *in, unsigned long inlen);
 int erofs_sha256_done(struct sha256_state *md, unsigned char *out);
 
-void erofs_sha256(const unsigned char *in, unsigned long in_size,
-		  unsigned char out[32]);
+int erofs_sha256(const unsigned char *in, unsigned long in_size,
+		 unsigned char out[32]);
 
 #endif
diff --git a/lib/sha256.c b/lib/sha256.c
index cf14c3c..af46536 100644
--- a/lib/sha256.c
+++ b/lib/sha256.c
@@ -225,21 +225,23 @@ int erofs_sha256_done(struct sha256_state *md, unsigned char *out)
 }
 #endif
 
-void erofs_sha256(const unsigned char *in, unsigned long in_size,
-		  unsigned char out[32])
+int erofs_sha256(const unsigned char *in, unsigned long in_size,
+		 unsigned char out[32])
 {
 #ifdef __USE_OPENSSL_SHA256
 	unsigned int mdsize;
-	int ret = EVP_Digest(in, in_size, out, &mdsize, EVP_sha256(), NULL);
 
-	DBG_BUGON(ret != 1);
+	if (EVP_Digest(in, in_size, out, &mdsize, EVP_sha256(), NULL) != 1)
+		return -1;
 #else
 	struct sha256_state md;
 
 	erofs_sha256_init(&md);
-	erofs_sha256_process(&md, in, in_size);
-	erofs_sha256_done(&md, out);
+	if (erofs_sha256_process(&md, in, in_size) ||
+	    erofs_sha256_done(&md, out))
+		return -1;
 #endif
+	return 0;
 }
 
 #ifdef UNITTEST
-- 
2.43.0


