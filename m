Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283B7606A325
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnGlU3hm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJw6Zv2z30WF;
	Sat, 12 Dec 2026 22:11:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073872;
	cv=none; b=LjvggLgb+b84uxpR4HjzUevcw4x6I1AdjdoLepRepAKLkXb9oWg5HOtQdjJiUBE3vXzO+jKgpx01iKL1JTJ82KMPgRUm/b6YcRyZfccphT38MtlOzkLRWY//7pjelASlnrBAkCOqA3dtey3WstLygUtEcRCNG1jg50quyw6C3erWTZvgjASMQit64W9uE5b6eK6RLstDiyfXaJawednv+yXoKKL5uT+oWVAzw8uisxlXKtklWsDnlsvJOzeisrFpA3Gk05Iade6VTcwjJp1v83NDz56isUxfrN1JQRSkaZdoNYBLBVjotx6ynbsOljA5O9wS/H6CgvDG9Ongl8T7Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073872; c=relaxed/relaxed;
	bh=RFEAh/EGrpq1BuaVHNdfaJpCiwWAahg/f/D3/grRbSc=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZxbNqEuU4OdROA+2RSH+E9flpKUsDAcvDQ8+g6FI54dYiKf+IWu+v0dD31MGoGpGyUlEWC7L3CvsmoDUF1SiyMYJyvyndW52U+kri4vtxkPoMPJBI63yLnn2ePFrwhy5b68ogwuks5xE2XELavEd9pujtFLTEAJxFRziQrOYQy//lQFmrMusDjNSW0gDNxDu6YZcxkaXyBGTRkNcyHdKGXNl3M96Dl8R7AsxM1nMo3Ghh4aSetGlfF0GVTQsNJdYws3YY4xOjS1zvEz4YxqzZ+2vZWPFd+nuqvGB6U5UieNSkR/RUm6P6FEIaVhEZocuE3B05lVSj8CrupjEaiakPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnGlU3hm; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnGlU3hm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJv6KFRz3c5f
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:11 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a358881793so1050141f8f.0
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073869; x=1797678669; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RFEAh/EGrpq1BuaVHNdfaJpCiwWAahg/f/D3/grRbSc=;
        b=CnGlU3hm5Vl072oSwNdpcGalyfv/azCvlF/sl+DK8S0eT0BKyGRzoFeUqMaTDnO4Vl
         jhezE/CVZJ9SK9DYivcSNRGER+c/hVDc+lvd1o54akWOvsRXtXCF5qZu+Ba60OedTMEM
         YZibm1B3kzgE0Sm5Aa7dAPCSAZ83mg6P4MEEl82r8G4YkkUo1hBQoxlZZGoHAHWV9qom
         x1YsDX37BbZyV7GnyHgxDqk9kMzwFL/JWU3+XpITGAUKNyKlIjZxpHb+J/p6n95TriGW
         DzHNLh4igNUJhy+GMgeGmaJ58S08Ms6Cle+fvocTxBwylrsrxT1xvkY9y4P49K2cXQZ1
         a5FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073869; x=1797678669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RFEAh/EGrpq1BuaVHNdfaJpCiwWAahg/f/D3/grRbSc=;
        b=kTlI14yBETq4HtApN4WwO+xQMeVCUQHi93SFsD0wZX9lTs6PLC6jyQHEcmkvO2OXo7
         pxo5H2Lu/84ozWyClbRse8cu6kpzaACQWNAtZNr/kOpBxIbsuql62GPz80vi99GTnGl2
         jyc6adRz/s6MngcHeXhrh0wMvueB8oMyKfiCACYCvv+994rkzGDd21YfiA1sa4ZW3O3w
         O0tW8I5uwYNjr6tcsWQlgmPA+G+keZc963B7PwUYZc/Py/7ZtWU60guzsHvds1wLbqtG
         1lV7B/JzF7+w4QTh5yRFAn2vQ7ToI5Bu9L7eNos6DIsOYVKP2OM4KbcPfpNSNSa6TOF+
         jCwg==
X-Forwarded-Encrypted: i=1; AL+hErHw59rQLqu23s5M1dW1mAxM0YRVaObg9abobylGwCtGUbBVsYVEUfzMEq10mEkuBFaMJ8cYOkoxMovIjQ==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGBqRiPlU+/l4Eqw7HcIU19SRjwJgafsM/AryXcbp5aiQhaG6te
	TKDJxLXg+rBWfqhANZL2YmgjW9jvQFu9tW54PWFMHuTL45Uiny2bAx/nuce3IViJ
X-Gm-Gg: AZFdTZcPb5mZ1KFq7vD8g84BMCRzo7wHZflxlxE7XEojElXGrAOTuxR4dMFC+WsVpwH
	iDUCd4u4nn8gQzy4QL4ejB+VazX3KUxD8NMHsxsv41lR1b1OvsM9LmCEnHIZvwODjPI86wJxG9y
	Op3bWssNFzyR/CgJ6xfkiVuPh1ECWcnvVQ9km29GIfcHEEswqAXARHRuSlOIt2yArgCxMlEM5oT
	VW4HJ07fHfl/phdJOgzGTPRHpWyNrvnTwAnQ8bId2uxgk3V8U88R/odpzQqbfX2zq0pSZtgSXYG
	jgBlH1VLc6Yv4Fk+Uucaa/uyqUryFAnWHjL7OACDPjjiMYrrvw5ClACkvF6P1I9HkQ8I3hPj+TG
	cnEtmt1IXPykQw+A+ub5d5Tzo6yVTIjS1H2zQvocBGZWVMqPdvwTPauE/AnMnXPz9SyRhUFEeXB
	RSfqoHVBVbQAWX4G6tRgiTLOfWWtciSLs635XSmiosuNhDI/A5w0DZOLmnAoTP5DAwlnqnM7eb2
	doqKgC92y39KJ6vWEn0DSFiHiREISyUO/mJKuf14Bv479ydfCQ56l3HMSCJ446CTSgemqrTsSZl
	7jjT9U5WBmJ52jH2LDxE8p5iqwQOeJG3F6/6zB0Zxfh8JlkxP2Ph22HwBYnQRmmowU79URR2KCh
	FJTQ1eni1aBA=
X-Received: by 2002:adf:e19a:0:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4e4e5e271demr2783274f8f.45.1797073868727;
        Sat, 12 Dec 2026 03:11:08 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:07 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 09/10] erofs-utils: lib: tar: verify the xz stream that an archive ends in
Date: Sat, 12 Dec 2026 11:10:55 +0000
Message-ID: <20261212111056.2192924-10-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The parser stops reading at the end-of-archive blocks, and the xz
decoder stops once the parser has what it asked for.  The integrity
checks of an xz stream come after the data they cover, at the end of
each block and in the index, so they are verified only if the decoder
has got that far by then, which depends on what follows the archive
and on how the input arrives.  For example, a tar written in 1 MiB
records, whose .tar.xz has lost its last byte:

  mkdir dir && echo hello >dir/file
  tar -b 2048 -cf dir.tar dir && xz dir.tar
  head -c -1 dir.tar.xz >cut.tar.xz
  mkfs.erofs --tar=f --unxz cut.erofs cut.tar.xz

exits 0, where xz -t reports "Unexpected end of input".  A damaged
block check is missed the same way, and a pipe that delivers the
stream in pieces leaves the decoder short of the checks more often.

At the end of the archive, decode the rest of the xz stream it ends in,
which verifies its checks, and read nothing after that stream: the
writer of a pipe may keep it open.  The previous patch decodes one
stream at a time, so the end of the stream is known without reading
past it.  A dump file (--unxz=FILE) now holds the decompressed data to
the end of that stream, rather than to wherever the read-ahead
stopped.

Fixes: 0266f3a45cc5 ("erofs-utils: support xz/lzma/lzip streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 include/erofs/tar.h |  6 ++++++
 lib/tar.c           | 35 +++++++++++++++++++++++++++++++++--
 2 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/include/erofs/tar.h b/include/erofs/tar.h
index cc1df17..6997cc8 100644
--- a/include/erofs/tar.h
+++ b/include/erofs/tar.h
@@ -42,6 +42,12 @@ struct erofs_iostream {
 	};
 	u64 sz;
 	char *buffer;
+	/*
+	 * buffer[head, tail) is what was read ahead of the parser.  feof: no
+	 * more is read into it, because the input ended, or because the
+	 * archive did, and erofs_iostream_finish() decoded the rest of the
+	 * compressed stream it ends in and dropped it (head == tail).
+	 */
 	unsigned int head, tail, bufsize;
 	int decoder, dumpfd;
 	bool feof;
diff --git a/lib/tar.c b/lib/tar.c
index 1ad8509..f6a7e52 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -55,6 +55,7 @@ struct erofs_iostream_liblzma {
 	int magic;	/* the first byte of the input: its format (-1: none) */
 	bool inend;	/* the input hit EOF: LZMA_FINISH from now on */
 	bool streamend;	/* a stream ended: another one may follow */
+	bool last;	/* the archive ended: read no stream after this one */
 };
 
 /* report why liblzma failed, as xz(1) words it: -ENOMEM or -EIO */
@@ -310,7 +311,8 @@ int erofs_iostream_read(struct erofs_iostream *ios, void **buf, u64 bytes)
 						return ret;
 				}
 				if (lzma->streamend) {
-					ret = erofs_iostream_lzma_next(lzma);
+					ret = lzma->last ? 0 :
+						erofs_iostream_lzma_next(lzma);
 					if (ret < 0)
 						return ret;
 					if (!ret) {
@@ -419,6 +421,35 @@ int erofs_iostream_lskip(struct erofs_iostream *ios, u64 sz)
 	return sz ? -EIO : 0;
 }
 
+/*
+ * At the end of the archive, decode the rest of the compressed stream that
+ * it ends in, so that the stream's integrity check covers all that was
+ * imported (and a dump file gets the rest of it), but read nothing after
+ * that stream: the writer of a pipe may keep it open.  No more bytes come
+ * after this (feof), however often it is called: 0 or -errno.
+ */
+static int erofs_iostream_finish(struct erofs_iostream *ios)
+{
+	void *buf;
+	int ret;
+
+	if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
+#ifdef HAVE_LIBLZMA
+		ios->lzma->last = true;
+#endif
+	} else {
+		ios->feof = true;	/* no integrity check to verify */
+	}
+	while (!ios->feof) {
+		ios->head = ios->tail;	/* the archive needs none of it */
+		ret = erofs_iostream_read(ios, &buf, ios->bufsize);
+		if (ret < 0)
+			return ret;
+	}
+	ios->head = ios->tail;
+	return 0;
+}
+
 static long long tarerofs_otoi(const char *ptr, int len)
 {
 	char inp[32];
@@ -987,7 +1018,7 @@ restart:
 		if (*th->name == '\0') {
 out_eot:
 			if (e) {	/* end of tar 2 empty blocks */
-				ret = 1;
+				ret = erofs_iostream_finish(&tar->ios) ?: 1;
 				goto out;
 			}
 			e = true;	/* empty jump to next block */
-- 
2.43.0


