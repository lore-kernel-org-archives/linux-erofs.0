Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4B0606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnrZs2Hx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9G1hPsz2y2J;
	Fri, 04 Dec 2026 19:32:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373138;
	cv=none; b=gxsJw7upNuHSXZMnLyEhoo39R9CbyTXjgo9wLlvdw5CZ8ZnqVxCscOPyfNVldsZRdFJEeCsf0zgi3dE7CnAGYja9OeY5lmwlFS7qYqx68W5Y6dtum1BA4l9mCUfslBSuWWjTi6xX5qUpRvYTqJSHV9cZJxxtcpz6FmNQwhNfYQPByI5CHR6JMXDBs20y0T7XIpvxVOpFE6AQm2hZmwZM41oVxzixzP9q6TtrMJAUcoRR7gK3Tlan8bJC1xX0NmYp4q0gnFz9+j1hZ81Ky5tnwf45V3yF5W92DE8f2jJWJCGk5T/P36eqd7q5LmLRzB00FY+gbxGun+bUw9OwsKUj8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373138; c=relaxed/relaxed;
	bh=zh54svzj9jLx4wvg4xatMwgP6vtynfi7ha4/sfIXFDU=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bhoOtdxWrDdPcqoGurIQsqIbxwQW6DdhIWb7QOKNH6UWEKHtqnaaXoKTaeKNa0xARbHfuCxUdXaVWpKSTbXERhalQtIzJMpgBZd7CWRg4hfXpUEowJ0YzI1Rj3T6VxPWWgF34zwVFJcDjloUpk/gCvkYuJiOg7FFTlIW6a/4QxYpGIAb/JE6FD5Qymf5wxXoADn+TmpjcirV7e2Qeg/PMX7MPKT07uoysguf9jCMKoJzYumc3L9MbmBjEtfJw6Su3D4hYvQiDUhy4JA/PjvybYDvVH/zt5cgwnf7ADkYUSaGIlTwLRVHCq8NuH8NEKzog28ab5qbj2TYw4fdaRTEIA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnrZs2Hx; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnrZs2Hx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9B6KCfz2yLP
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:14 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-491846221ffso550333f8f.3
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373132; x=1796977932; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zh54svzj9jLx4wvg4xatMwgP6vtynfi7ha4/sfIXFDU=;
        b=WnrZs2HxCmn5wRT6QEChhVBhAGew6ftl2z2rLSd2I96fUO1xF31ks266/Po0wNRZsD
         0n7dhtSvOsLJVz3uTaRFomF99YWp36tY4AD5F8cTC75NyDgEFvWiMCky54ecmQ6SWzwn
         Zy8fgKTDokF3u/E4rhdzA+pXWUg/a377tnVW6BAwZQSIn1sTBdRAmn1ZsYOWIu0b5/4q
         saazCbNyjTRPw08mIL0bEKlhL2aROnuEw+Bu4zF7P4ahlJ0kS1gBOR4oWdVvbC9IjTnB
         OYG+XyzGwU/iV4S65tQbDxnHuU3uoRtfHLWiEXJENUO6+OO8WofVjTs3RLMFLqQ06owz
         Ilsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373132; x=1796977932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zh54svzj9jLx4wvg4xatMwgP6vtynfi7ha4/sfIXFDU=;
        b=LgF9RCs5Qk4JFXT2uX6tzZop3/F4EMtidtwAsNhOvSs+VYsOmVDZ4rRrElYwdfyzhC
         xZkOSBWsVOarTle4ppq+QfXi/DVk8Z73cfh6Uz2nlNlZnRlC0ICXLwlb3zKDO8Eqok4x
         Gf98S3hCU7STPu8Gv4aQyu2UXFamqA2OoENxTbK0VeESv4DV+kMJKaAOW4BtUElglfY0
         I3cxyD0VOLmZu/fqjS52hx7y/4hPy192LcI0p4Vq1Yef4Ax/vAMm9qYX8tZekHMzdLzb
         h99uItUiKHMMFchFQV2bl0KDOj40+mma3sOh3JhOWcltPqDb4k6lxsl48rOTWeGxkDPG
         MQYw==
X-Forwarded-Encrypted: i=1; AL+hErH8mPjbf130xdr4YjXh3kWQzJOUziYmNgg05yvJ1P0ccIaUqtsCTGsmu/bbLcG9QZ4lMu/UM98SSkccGw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9WrBcHwSGG4SkSqh0k4bUa7ttQArs9DqgZhouodaYABNDpV3fQ
	OKNGf8fWBKgeasNs1L4iCljlhticySsItRApEXYZdx78bZ2u/nq01LWhBVg8yQ==
X-Gm-Gg: AZFdTZfw29vw8r2d4KccUQL0EdDZv0/omroxhp0gXQlCwDj4cnYkALKhcSw8ITER+PB
	nhOu0QFAYSpX0dzER0+ElKbdFYG2yu4UcRSZJU5AThYe0dxdRob9DpMGlArlj3xnhyH8W9pj4Sg
	nvZ4Zo8fWsuvLfR/NWq4Qp/ReddiOqJiolow2nh8ybkcpYM07frN3qpOFsdTugDYyGRGDIy5q/0
	LaQrgIi8N6f1KtVlVShli/rAMPAdxOhLGJNvhEUpPng6oi3UBF6jGJhm3iXUo29ciNAXGOuZ1/y
	1aybaxLTrKXmYGoNcMHVjc8RR62w3JxUTK6B9T9eDG6Yr8FLc/JVNLfxf+tz0Ha9FLM46+bXGMn
	by6XxYMC8lA5S2exuxSueve1swm8JphELa7m9SOVQ/IjdFCmy1ROHRIRe3AdO80iloOXuO5Uvz6
	QyeXk0ZgrlkHgqiQb3hXGXjPSfYsQm4A7o2O//c9UCpeFDcfhZM+bDTL4uFhVd9c/D0L5kivdu+
	iAg9E1Z5gh2Y7+tdMN96BGdW0pxKuhXLyIEMwt4F9lL8Vsa1OvvBCq4k04iJEea5Z3miB6g00YF
	7E52jAhPw8npDjDcAzhuBr7qynW66lRh7k/Rar3yWLAMIsByKFBIcHGA5/4vnFYXttDJmw==
X-Received: by 2002:a05:6000:24c7:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4d1ea97c87dmr2440277f8f.32.1796373131560;
        Fri, 04 Dec 2026 00:32:11 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm3815195f8f.43.2026.12.04.00.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:11 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 3/5] erofs-utils: lib: tar: fix xz decoding of short reads
Date: Fri,  4 Dec 2026 08:32:05 +0000
Message-ID: <20261204083207.1068016-4-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083207.1068016-1-mike.malyshev@gmail.com>
References: <20261204083207.1068016-1-mike.malyshev@gmail.com>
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

erofs_iostream_read() decodes xz input with one lzma_code() call per
refill, and takes a short read() of the compressed input for its end:

 - It passes LZMA_FINISH for that call, and LZMA_RUN again on the next
   one while input is left.  liblzma requires the action to stay
   LZMA_FINISH once given and fails with LZMA_PROG_ERROR, reported as
   -EIO.  A regular file hits this at its last read() whenever the data
   decoded after it exceeds the free part of the 32 KiB buffer, which is
   almost any real archive.  A pipe hits it at any short read.

 - One lzma_code() call may decode less than asked for, or nothing at
   all, once the input it has is used up.  The tar parser takes a short
   header read for a failure ("failed to read header block @ 0"), and a
   data read of 0 bytes for an I/O error, so a pipe that delivers the
   stream in small pieces fails as well.

Even the few hundred bytes of xz of a tar of one 1 MiB file of zeros
fail with "Input/output error":

  mkdir dir && head -c 1M /dev/zero >dir/zeros
  tar cf - dir | xz >dir.tar.xz
  mkfs.erofs --tar=f --unxz dir.erofs dir.tar.xz

Treat only a read of 0 as the end of the input and keep passing
LZMA_FINISH from then on, and decode until the buffer is full or the
stream ends, as erofs_io_read() and gzread() do for the other input
types.  A failed read() of the input is logged.

While here, free the decoder state when lzma_auto_decoder() fails in
erofs_iostream_open(), and return -ENOMEM for a memory error.

Fixes: 0266f3a45cc5 ("erofs-utils: support xz/lzma/lzip streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 56 ++++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/lib/tar.c b/lib/tar.c
index cabdf01..250ddc7 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -52,7 +52,36 @@ struct erofs_iostream_liblzma {
 	u8 inbuf[32768];
 	lzma_stream strm;
 	int fd;
+	bool inend;	/* the input hit EOF: LZMA_FINISH from now on */
 };
+
+/*
+ * Refill the compressed input when it is used up.  Returns the action for
+ * the next lzma_code(), or -errno.  Short reads (pipes) are not the end of
+ * the input: only a read of 0 is, and LZMA_FINISH must then be passed on
+ * every later call (liblzma fails with LZMA_PROG_ERROR if the action goes
+ * back to LZMA_RUN).
+ */
+static int erofs_iostream_lzma_input(struct erofs_iostream_liblzma *lzma)
+{
+	if (!lzma->strm.avail_in && !lzma->inend) {
+		ssize_t ret;
+
+		lzma->strm.next_in = lzma->inbuf;
+		do {
+			ret = read(lzma->fd, lzma->inbuf, sizeof(lzma->inbuf));
+		} while (ret < 0 && errno == EINTR);
+		if (ret < 0) {
+			ret = -errno;
+			erofs_err("failed to read the xz input: %s",
+				  erofs_strerror(ret));
+			return ret;
+		}
+		lzma->strm.avail_in = ret;
+		lzma->inend = !ret;
+	}
+	return lzma->inend ? LZMA_FINISH : LZMA_RUN;
+}
 #endif
 
 void erofs_iostream_close(struct erofs_iostream *ios)
@@ -103,11 +132,14 @@ int erofs_iostream_open(struct erofs_iostream *ios, int fd, int decoder)
 		if (!ios->lzma)
 			return -ENOMEM;
 		ios->lzma->fd = fd;
+		ios->lzma->inend = false;
 		ios->lzma->strm = (lzma_stream)LZMA_STREAM_INIT;
 		ret = lzma_auto_decoder(&ios->lzma->strm,
 					UINT64_MAX, LZMA_CONCATENATED);
-		if (ret != LZMA_OK)
-			return -EFAULT;
+		if (ret != LZMA_OK) {
+			free(ios->lzma);
+			return ret == LZMA_MEM_ERROR ? -ENOMEM : -EFAULT;
+		}
 		ios->sz = fsz = 0;
 		ios->bufsize = 32768;
 #else
@@ -193,23 +225,17 @@ int erofs_iostream_read(struct erofs_iostream *ios, void **buf, u64 bytes)
 		} else if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
 #ifdef HAVE_LIBLZMA
 			struct erofs_iostream_liblzma *lzma = ios->lzma;
-			lzma_action action = LZMA_RUN;
 			lzma_ret ret2;
 
-			if (!lzma->strm.avail_in) {
-				lzma->strm.next_in = lzma->inbuf;
-				ret = read(lzma->fd, lzma->inbuf,
-					   sizeof(lzma->inbuf));
-				if (ret < 0)
-					return -errno;
-				lzma->strm.avail_in = ret;
-				if (ret < sizeof(lzma->inbuf))
-					action = LZMA_FINISH;
-			}
 			lzma->strm.next_out = (u8 *)ios->buffer + rabytes;
 			lzma->strm.avail_out = ios->bufsize - rabytes;
-
-			ret2 = lzma_code(&lzma->strm, action);
+			/* fill the buffer, as erofs_io_read() does */
+			do {
+				ret = erofs_iostream_lzma_input(lzma);
+				if (ret < 0)
+					return ret;
+				ret2 = lzma_code(&lzma->strm, ret);
+			} while (ret2 == LZMA_OK && lzma->strm.avail_out);
 			if (ret2 != LZMA_OK) {
 				if (ret2 == LZMA_STREAM_END)
 					ios->feof = true;
-- 
2.43.0


