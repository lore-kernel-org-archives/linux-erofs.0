Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84302606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSNSi7Ep
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJv5S4yz3c5M;
	Sat, 12 Dec 2026 22:11:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073871;
	cv=none; b=Sy647laKeWQeRXR5SnlyZt8hUlkw2+O2HXST+aRCL3cZ1zozbhFSs7NykiEaEGrbj3/FDZjNzXLpLC8WIhoXGKjU/JJHyoBdXFPgp0UsELj9KxFeymBSd9SBgnEnDY2INulIhqgp4oZdnAN8bPv5LwQS+uiixVZ9Se4CBJqjlo2Cao5whY2IUDoLnmSvkYGjxeMHjXc1b/pP1Z8RqzsKlx1b2WKj+kvfbhgnv2H3S5IIZVKozufWt93fXV7f4NtZ9rFZUXsYtDM72p3myNYniAj1SFSO0fNzIcOMLRrkT5wkFDn5MXvFmfMQMr0YWdIu+cyg1yB2i2vU/QLcOl9jjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073871; c=relaxed/relaxed;
	bh=xaJ5qkS6OtS1tFuPwFHR5kFLTgRZcxGJdymFFsroW7Q=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Hcgpaq1b6NOcF7eEqJWfVrFa5D94WUyNMGfHTkBy/cT9K39HgGruX9Vx6LYI2xJKeKx3eJMykHHkrOT3NJR/eVorp3In17BqI7iu09GihVV/K7KG6IyGvJ6WFVefnijoJqVsa+M7x5cpIP+cy8RJWquq456KitrhqQYRF6p7wjAOAlBkhY9mQYBMy6mdEj1VuhEFujZeS4o0bDDYzCJT72h5fOdJLk/503LN7yPrporSAgFPB9iwo1tV9lBIL8B5D1diOq6e8rZoOjAt+y0ObeyaoLecM9xdky1JM4iCgZIwMV05M/6LJu7NmEnoXLVGHcqcrtAaEHlHh9jG74Xprg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSNSi7Ep; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSNSi7Ep;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJt4Q4lz30WF
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:10 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1112379f8f.0
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073867; x=1797678667; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xaJ5qkS6OtS1tFuPwFHR5kFLTgRZcxGJdymFFsroW7Q=;
        b=eSNSi7EpAMV2ZhZkQSuhbf9/zVFjIT1GOcwgHTwMcai1/j+j03S6woIG/yMeDsHlPf
         IAeKpaU6gBhboLes5d7js4God1MQJg/ddbRonlCxcwxg0ZDdTiOsSNaWNY5AnQQiZIVp
         97ntRP1dO0GE7hqlrkb5SCzPVVQ1AhajNBtsqCFuKe2osszWjs/jpax4h7P/dotkru3t
         wiMyvlzlPeVBnRtrigmXW+jtZvo87+aVuBG5XNxge/4dsz0ell9FIAoM+MXD9xAJ79Bx
         8GUixUPfV1Fm0OkfQCqibqNgj3YGD8F4XEiptpbBf0Y7XQE5GUIT46c5BqVxBdAPQLSY
         bdnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073867; x=1797678667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xaJ5qkS6OtS1tFuPwFHR5kFLTgRZcxGJdymFFsroW7Q=;
        b=TR1EuahEygC/ZUq5xVbnc4chGnRboe3XXsiQ1oyOcX5h05EhEoXgHhlgo5L9jmSCNv
         eRg75ZleyNUEMiHr9qDaW1QuUC9+Ld/WWcGqfd1w30/9dT404N4ynavgTaWPjZ+4TXDp
         EJJBsFbKzrlcBjaJ4yRUQmvmYPAFCmBDfVGNlxEmhPeS0rNsBMkWk0I8KHgIZy7se3ZR
         Fd9HLakyDxBXOXGVTUZrOjBI0Vip6t5B2V5414bETduwDspFDXlZPW5DERGAaD5bJ6YK
         dFGpZwcgqHwEl/cx5A1IG3xEOz5d0/FtG/C75Y/JYjCjcZO99mOWJngtR1tlVYMTl+8k
         zA7g==
X-Forwarded-Encrypted: i=1; AL+hErHt+G90ooN893JnHsEVUXvu0/QAtgdZN4rGnWoIu4NdXoIXs+ec/k6ZZes5R+6ZygDlktbvOhxD1EqspA==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHa1OTJtyd4ChDOO6a4YRVSO12UIT06FgrVTZ5w8h87XKEohhnq
	nC8f5+YHfYzpIE1tqAtPk1aKUuITU1aumhA/EMrbj8nZAJVpLF01tJZR
X-Gm-Gg: AZFdTZeDZL7rf3IsBRULDoi/XUCzWcjMYonMUFd8AItWNYxK+VV0QmeEuwec+TKUqI/
	Ek2tKi961yF3ctEl2Rq0MFUzqBv3p1RqZuzSeEE6IzBBRdQ1VEt5+l9gsj7nzI+ja9YNK1cbvsA
	SAGBOd5ftm3aOSZLq777f+qeKc4Rvg9UZlNi74/pDSAKZp2p1AFg5VjN/sJGggdrQM63DFkIHGF
	XvvyQ1NlHfE3lrB77A4R+XKJLtjHo19H/9W8qfXbooQTjZzUR0iSIQjFsrJf4V3EvQgHCP1I0u+
	44xqyIrvMnZk3BphoZxO/NqVB6JNwB5NvPsdiGFbGij9RaM+KUPNEfqOcOCJQg9aGYr+jvCkhzZ
	HHVxY0OyGTDwrlHS3Bpse2EoZP4D+RiFNKLI6HCtsBWaqjPKztuyb6yfhkmhoImEJvbGszjBU/M
	rEzXLM6VcZ041M+5pomICKcD7v42rtQas4YVKi3ZQjtZff2CR4VaJKtP9NmqOlayw5tVuQ1H9BP
	cDGV0PaaFLvwT6x0LmfyxNqjJcw3Ny/p2vgSCR7+/Ci1qx5zAAFu5VIZtf5VeyN1dkMXDF5v+Ai
	FF97aCW8q9KuoK5UZrUFWCC5I/zAcNYS6Kru6oi8+HOAv88B64bZGYYurs5b72BFKpHpSxdYmeG
	J24SMyEMms/s=
X-Received: by 2002:a05:6000:481d:b0:4e4:f6e0:bfb3 with SMTP id ffacd0b85a97d-4e55a8cecefmr1135536f8f.20.1797073867114;
        Sat, 12 Dec 2026 03:11:07 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:05 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 08/10] erofs-utils: lib: tar: fix xz decoding of short reads
Date: Sat, 12 Dec 2026 11:10:54 +0000
Message-ID: <20261212111056.2192924-9-mike.malyshev@gmail.com>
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

Treat only a read of 0 as the end of the input, and keep passing
LZMA_FINISH from then on.  Decode as the previous patch refills the
buffer from a plain tar: call lzma_code() until the buffer holds the
bytes asked for or the input ends, and read more input, with
erofs_io_read_atleast(), only once lzma_code() has used up what it
has.  Decoding until the buffer is full would wait for input that
nothing needs yet, so a complete .tar.xz from a pipe whose writer keeps
it open would not be imported until the writer closes it.

Decode one stream at a time, and look for the next one only when more
data is needed.  With LZMA_CONCATENATED, lzma_code() goes on past the
end of a stream as far as the free buffer lets it, so whether data
after the stream that the archive ends in failed the import depended
on how far the decoder got: from a file it nearly always did, from a
pipe it may not.  Now nothing after that stream is read, and a .tar.xz
followed by other data is imported, as xz --single-stream reads it,
where xz -d, GNU tar and bsdtar reject it.  Where the tar goes on past
a stream, the input must end there or go on with what
LZMA_CONCATENATED would decode next: stream padding and another stream
after an .xz stream, another member after an .lz member, nothing after
a .lzma stream (lzma_auto_decoder() would take any of the three after
any other).

Report why liblzma failed ("failed to decompress xz input: compressed
data is corrupt"), where each failure was a bare -EIO, and free
ios->lzma when its decoder cannot be set up in erofs_iostream_open().

Fixes: 0266f3a45cc5 ("erofs-utils: support xz/lzma/lzip streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 163 +++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 137 insertions(+), 26 deletions(-)

diff --git a/lib/tar.c b/lib/tar.c
index 1e4d4aa..1ad8509 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -51,8 +51,105 @@ struct tar_header {
 struct erofs_iostream_liblzma {
 	u8 inbuf[32768];
 	lzma_stream strm;
-	int fd;
+	struct erofs_vfile vf;
+	int magic;	/* the first byte of the input: its format (-1: none) */
+	bool inend;	/* the input hit EOF: LZMA_FINISH from now on */
+	bool streamend;	/* a stream ended: another one may follow */
 };
+
+/* report why liblzma failed, as xz(1) words it: -ENOMEM or -EIO */
+static int erofs_iostream_lzma_error(lzma_ret ret)
+{
+	static const char *const why[] = {
+		[LZMA_MEM_ERROR] = "cannot allocate memory",
+		[LZMA_MEMLIMIT_ERROR] = "memory usage limit reached",
+		[LZMA_FORMAT_ERROR] = "file format not recognized",
+		[LZMA_OPTIONS_ERROR] = "unsupported options",
+		[LZMA_DATA_ERROR] = "compressed data is corrupt",
+		[LZMA_BUF_ERROR] = "unexpected end of input",
+	};
+
+	erofs_err("failed to decompress xz input: %s (lzma_ret %d)",
+		  (unsigned int)ret < ARRAY_SIZE(why) && why[ret] ?
+		  why[ret] : "internal error (bug)", ret);
+	return ret == LZMA_MEM_ERROR || ret == LZMA_MEMLIMIT_ERROR ?
+		-ENOMEM : -EIO;
+}
+
+/*
+ * Read more compressed input if lzma_code() has used it up: 0 or -errno.
+ * Short reads (pipes) are not the end of the input: only a read of 0 is,
+ * and LZMA_FINISH must then be passed on every later call (liblzma fails
+ * with LZMA_PROG_ERROR if the action goes back to LZMA_RUN).
+ */
+static int erofs_iostream_lzma_input(struct erofs_iostream_liblzma *lzma)
+{
+	ssize_t ret;
+
+	if (lzma->strm.avail_in || lzma->inend)
+		return 0;
+	ret = erofs_io_read_atleast(&lzma->vf, lzma->inbuf, 1,
+				    sizeof(lzma->inbuf));
+	if (ret < 0)
+		return ret;
+	lzma->strm.next_in = lzma->inbuf;
+	lzma->strm.avail_in = ret;
+	lzma->inend = !ret;
+	if (lzma->magic < 0 && ret)
+		lzma->magic = lzma->inbuf[0];
+	return 0;
+}
+
+/*
+ * Start decoding a stream, for each stream of the input.  Without
+ * LZMA_CONCATENATED, lzma_code() returns LZMA_STREAM_END at the end of
+ * every stream, rather than going on into what follows it.
+ */
+static int erofs_iostream_lzma_init(struct erofs_iostream_liblzma *lzma)
+{
+	lzma_ret ret = lzma_auto_decoder(&lzma->strm, UINT64_MAX, 0);
+
+	return ret == LZMA_OK ? 0 : erofs_iostream_lzma_error(ret);
+}
+
+/*
+ * After a stream, when more data is needed: the input may end, or go on
+ * with a stream of the format it started with, as LZMA_CONCATENATED reads
+ * it: .xz after stream padding (null bytes, a multiple of four), .lz with
+ * no padding; .lzma holds one stream.  1 if a stream follows, 0 at the end
+ * of the input, or -errno.
+ */
+static int erofs_iostream_lzma_next(struct erofs_iostream_liblzma *lzma)
+{
+	unsigned int pad = 0;
+	int err;
+
+	for (;;) {
+		err = erofs_iostream_lzma_input(lzma);
+		if (err)
+			return err;
+		if (!lzma->strm.avail_in || *lzma->strm.next_in ||
+		    lzma->magic != 0xfd)
+			break;
+		++lzma->strm.next_in;
+		--lzma->strm.avail_in;
+		++pad;
+	}
+	if (pad & 3) {
+		erofs_err("invalid xz stream padding");
+		return -EIO;
+	}
+	if (!lzma->strm.avail_in)
+		return 0;
+	/* as lzma_auto_decoder() does, tell .xz by 0xfd and .lz by 'L' */
+	if (*lzma->strm.next_in != lzma->magic ||
+	    (lzma->magic != 0xfd && lzma->magic != 'L')) {
+		erofs_err("unexpected data after an xz stream");
+		return -EIO;
+	}
+	err = erofs_iostream_lzma_init(lzma);
+	return err ?: 1;
+}
 #endif
 
 void erofs_iostream_close(struct erofs_iostream *ios)
@@ -66,7 +163,7 @@ void erofs_iostream_close(struct erofs_iostream *ios)
 	} else if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
 #if defined(HAVE_LIBLZMA)
 		lzma_end(&ios->lzma->strm);
-		close(ios->lzma->fd);
+		erofs_io_close(&ios->lzma->vf);
 		free(ios->lzma);
 #endif
 		return;
@@ -97,17 +194,19 @@ int erofs_iostream_open(struct erofs_iostream *ios, int fd, int decoder)
 #endif
 	} else if (decoder == EROFS_IOS_DECODER_LIBLZMA) {
 #ifdef HAVE_LIBLZMA
-		lzma_ret ret;
+		int ret;
 
-		ios->lzma = malloc(sizeof(*ios->lzma));
+		ios->lzma = calloc(1, sizeof(*ios->lzma));
 		if (!ios->lzma)
 			return -ENOMEM;
-		ios->lzma->fd = fd;
+		ios->lzma->vf = (struct erofs_vfile){ .fd = fd };
+		ios->lzma->magic = -1;
 		ios->lzma->strm = (lzma_stream)LZMA_STREAM_INIT;
-		ret = lzma_auto_decoder(&ios->lzma->strm,
-					UINT64_MAX, LZMA_CONCATENATED);
-		if (ret != LZMA_OK)
-			return -EFAULT;
+		ret = erofs_iostream_lzma_init(ios->lzma);
+		if (ret) {
+			free(ios->lzma);
+			return ret;
+		}
 		ios->sz = fsz = 0;
 		ios->bufsize = 32768;
 #else
@@ -193,28 +292,40 @@ int erofs_iostream_read(struct erofs_iostream *ios, void **buf, u64 bytes)
 		} else if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
 #ifdef HAVE_LIBLZMA
 			struct erofs_iostream_liblzma *lzma = ios->lzma;
-			lzma_action action = LZMA_RUN;
+			bool more = false;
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
-			if (ret2 != LZMA_OK) {
+			/*
+			 * decode until the buffer holds @bytes (or is full) or
+			 * the input ends; one call may give less, and input is
+			 * read only once lzma_code() has used up what it has
+			 */
+			while (lzma->strm.avail_out &&
+			       ios->bufsize - lzma->strm.avail_out < bytes) {
+				if (more) {
+					ret = erofs_iostream_lzma_input(lzma);
+					if (ret)
+						return ret;
+				}
+				if (lzma->streamend) {
+					ret = erofs_iostream_lzma_next(lzma);
+					if (ret < 0)
+						return ret;
+					if (!ret) {
+						ios->feof = true;
+						break;
+					}
+					lzma->streamend = false;
+				}
+				ret2 = lzma_code(&lzma->strm, lzma->inend ?
+						 LZMA_FINISH : LZMA_RUN);
 				if (ret2 == LZMA_STREAM_END)
-					ios->feof = true;
-				else
-					return -EIO;
+					lzma->streamend = true;
+				else if (ret2 != LZMA_OK)
+					return erofs_iostream_lzma_error(ret2);
+				more = ret2 == LZMA_OK;
 			}
 			ret = ios->bufsize - rabytes - lzma->strm.avail_out;
 			ios->tail += ret;
-- 
2.43.0


