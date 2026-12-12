Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE7D606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELBU6/5x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJy5V41z3c5q;
	Sat, 12 Dec 2026 22:11:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073874;
	cv=none; b=QwKP1VpxxdRtaCzmGZIU4zwBhcWhk9VsSnwAmvRwJZirWMG1UaXKnXJ/tkWoD92ZHmAUxxBN7z3isUJpniTUArLrtfnw7uhZkaq4tgPwHvDeAkLpur7VRjZnxhcMniYBLW/B0TDGONZ8uL527HzcbDwTW1cpNOmIt0hWAIEcmagt/tZxs/LVZL/x0srMtYp7slFJsBSofquH0tW8Zqy96rCdX34wiKejYO1cOWx/JDBlLRte5OWHN00jkPqjRETFhUEckE4CgGZsLZ1kPokfll6y1N7xS+P1Te+qenslRS6Mju1H4PCB0x/UUCW+KVBOj7AGuQ0qumzu5gtYgRL5Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073874; c=relaxed/relaxed;
	bh=7lAY2BLnlz221zY6oVW+8vdBhr0tYG/x+ras6x8WLzA=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=duzY7YikoYPLttukJkQrDgqS+nS1vEuWLXrVSyjqA3LwANZWgI2MpuRCn4ALkZGlVMEhNtdkwUUxWT4B+VHWpKyeei+7HD68EsTxyiWKddVA7dqdq0nbdcmft+f4K8vM5fMxrARr5vDvtJOzM2Fcr+pgdqcJyuEAjnftZ70iTGkITrfSGU/LlbY0v7gxHMfYzVbXHf3kRJ8Vks3y1HrSJYQp77/vCr24Bgeco56gDaRelwTf+MbtbHRy0n01Zim0KLgqvMjvxgMfi4C4mg20aUndh7IthCdrlPZeDkSQV4wEoUsrx3mUwmEOciXn7NJQ4SW36Kpxd3eIrRQnhDIcTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELBU6/5x; dkim-atps=neutral; spf=pass (client-ip=209.85.221.43; helo=mail-wr1-f43.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELBU6/5x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.43; helo=mail-wr1-f43.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJx3pykz3c5f
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:13 +1100 (AEDT)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1461014f8f.1
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073870; x=1797678670; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7lAY2BLnlz221zY6oVW+8vdBhr0tYG/x+ras6x8WLzA=;
        b=ELBU6/5xAJ8iycyCZ0HK+nfHQQa7lI3YdrulUyZTXvHBIwLRLAteAhiSaw+/93vbZ6
         nERxBvUEhAJj9uywBrJBemITu3Vmn35J83f63KGFAQj5ZDoxi3LMw2jM+lDgh/czyTTA
         6gBX5GpvdHxnMfrf3XQKG7Y9o7knE/A8P9sY991n1tK3T4+Q58TYpC3G9xZw8gzIP5za
         NvThEarXD8bFcvZvyiHK3HSEvXb4PZ+bfTRv9dIE/1oPSLEfcupd7YICPHID4XcTvolY
         m2z5xA7yjwk+D/sJ/Ebu90EnslpVZavDqmPTAn4Yec2z2vAwUiDselRCth8c1MgCEkCw
         uDlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073870; x=1797678670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7lAY2BLnlz221zY6oVW+8vdBhr0tYG/x+ras6x8WLzA=;
        b=ZZOyoJLEBjuJEqCrxqstZ0LnzYYNbYvVPQd/sC16/vwcemz7yRnAIemiBRJATeSKSf
         IZlR9aJCGsnYA4n3EGZwFqgjEZPbIyCj5a830nvONhHBFwA/R55FJvBFdtPxeJL3PeFp
         rv+QcBsHqtMIsKk4tcC9b+pefBCNaB4Y1ApP/IwK2SfcuRGr+/5Y842uwkCW34LqBah/
         BzihBQBpoVlpwg+IkwHy0k5BUIugg+cSE4xoBIikc4NVrUnP9yTd45gGa9g3uqaB1S0F
         4w8Ofq7EazJ5u0GWowiwweO9aRhk7xHJlFmO7A5+CMxNe0rafSM1jbV4gtgnwMYlpLsj
         2/FQ==
X-Forwarded-Encrypted: i=1; AL+hErEZw2i9GHGwZlETQavvGYexAxmJKmEUHr5I7funhC+abVWKoeuW6tzZN0gQo16t8CqT9NKN9EQdWLI6wQ==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG39+ko8Id2qSOg6B6f/QO8HDcpaLeMPTqlyLJRKS6EDvU9d94W
	JM8sJVPZsu0PrgLl4Nqsnyyvhz+VzyWQDmJOid1PLjJqLguB1o8T9Tn8S8KvgGmH
X-Gm-Gg: AZFdTZc1BbsOoMVpvcZpDSjJ3nYRk4BQPiucquxcUadP8Rp7Jet1jWiCIKWtusMw07M
	092W3+c9LSgFIA48R/BFEgdbmzT4gG4tV3l+qewMV4dcvIhy4O93mDDJch9KHIeBz00gu2WCV5D
	fKNUtL9Spj+Gj0pq8zB8ibOtyX04YE/F1RwlPkKQW9OjquuHzmV9YxueeLYDgsd4olrXZHwNlAG
	9QX2cTioQMtih5ZgVCm6aiUYrDTu5A4najguCspr9zvgda4qHfkZBilQydjiK+tPOGy/3ha3i40
	HpXbZR4VoHhzsRBTcplR5OmjFt/iqgrwrnhnxNxhEyPlerNwu8epxTXLZPf/27HlaCnMz6kUzoh
	1WmoVXlSD5k8svWq00u3PQrq17X+Cv876S2Q+0wrEIww4ABK+tueicSav6nAEznHjwfYlNLmYTF
	4rW8JQjvXCZwGtmDBwjibWe8Ej5S7D1Jv7X0s4z2WnXitS/+1a/+EU8Y8zoAXPaQ+zJoYskJV+N
	mciUl+Z4npby/n+weTk2nFQrj7O8s6O9A0F5AqRwMAiv8D52gWMeSlnykDn2WYG7jf1QGX9crm1
	olxQ6A1n0nnpHcemmoUxIPOGsCclU2qqnjhFDo1hqns2x9+ySLTYvh2kuLxZ5OOQ+sDnLnEXnkn
	+DzvVRBekJtg=
X-Received: by 2002:adf:e00c:0:20b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4e55aca4df8mr928801f8f.48.1797073869441;
        Sat, 12 Dec 2026 03:11:09 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:09 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 10/10] erofs-utils: lib: tar: decode gzip input with inflate()
Date: Sat, 12 Dec 2026 11:10:56 +0000
Message-ID: <20261212111056.2192924-11-mike.malyshev@gmail.com>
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

erofs_iostream_read() reads gzip input with gzread(), which goes wrong
in two ways here.

At the end of the input, gzread() returns 0 and gzerror() reports Z_OK,
or Z_BUF_ERROR if the input ended in the middle of a gzip stream (see
zlib.h on gzread).  erofs_iostream_read() expects Z_STREAM_END, which
only zlib's old gzio.c (before 1.2.4) reported there, so with any
current zlib it takes every end of a .tar.gz input for an error:
"failed to gzread: " and an I/O error.  Well-formed archives do not get
there, because the parser stops at their end-of-archive blocks, but a
tar without them, which the parser accepts with a warning ("may be
non-standard tar without end of archive zeros"), fails once gzipped:

  mkdir dir && echo hello >dir/file
  tar -b1 -cf dir.tar dir
  head -c $(($(stat -c %s dir.tar) - 1024)) dir.tar | gzip >dir.tar.gz
  mkfs.erofs --tar=f --ungzip dir.erofs dir.tar.gz

And gzread() returns only once it has every byte asked for, or at the
end of the input, and asking it for less does not help: zlib reads
until its own 8 KiB input buffer is full (gz_load()), and decodes until
its own 16 KiB output buffer is (gz_decomp()).  From a pipe, that waits
for input that nothing has asked for yet, so a complete .tar.gz is not
imported until its writer closes the pipe:

  tar czf dir.tar.gz dir
  { cat dir.tar.gz; sleep 10; } |
  { time mkfs.erofs --tar=f --ungzip dir.erofs; }

takes 10 seconds, as it has since gzip input was first supported.
Taking gzread()'s Z_OK for the end would not help with this, and would
let in a damaged member: gzread() takes anything after a member that is
not another member for the end of the input, so a .tar.gz of several
members, one of which starts between two entries with a damaged byte,
would be imported up to that member, with the warning above.

Decode with inflate() instead, as lib/gzran.c does for --gzinfo, and
refill as for a plain tar and xz: call inflate() until the buffer holds
the bytes asked for or the input ends, and read more input with
erofs_io_read_atleast() only when inflate() can give no more without
it.  At the end of the archive, decode the rest of the gzip member it
ends in, which verifies the member's CRC and length over all that was
imported, as for xz, and read nothing after that member.

As gzread() does, a member may follow another, and input that does not
start with a gzip header is read as it is.  Otherwise:

 - Where a member ends and the tar goes on, the input must end there or
   go on with another member; anything else is an error ("unexpected
   data after a gzip member").  That includes zeros, which gzip -d, GNU
   tar and bsdtar accept after a tar without end-of-archive blocks, so
   this is stricter than they are; dev rejected that input too, as it
   failed at every end of a gzip stream.

 - Nothing after the member that the archive ends in is read: data
   there is ignored, a damaged member included, which dev rejected when
   its read-ahead got that far.

 - A .tar.gz cut in the trailer of that member is rejected: its CRC and
   length are now verified.  dev accepted it once the archive had ended.

 - An empty input is an error ("unexpected end of file"), as it is for
   gzip -d and was for dev.

 - Errors read "failed to decompress gzip input: " and zlib's message,
   or "unexpected end of file" for a member cut short, where they read
   "failed to gzread: ".

--gzinfo decodes through lib/gzran.c, which still fills its buffers:
a checkpoint copies the 32 KiB before it from the window that each
call fills, so returning early there is a change of its own, and it is
left as it is.

Fixes: e3dfe4b8db26 ("erofs-utils: mkfs: support tgz streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 194 +++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 171 insertions(+), 23 deletions(-)

diff --git a/lib/tar.c b/lib/tar.c
index f6a7e52..d3dc1e3 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -153,12 +153,153 @@ static int erofs_iostream_lzma_next(struct erofs_iostream_liblzma *lzma)
 }
 #endif
 
+#if defined(HAVE_ZLIB)
+/*
+ * --ungzip: decode with inflate(), so that a refill can return as soon as
+ * the bytes asked for are there (gzread() reads until its own buffers are
+ * full)
+ */
+struct erofs_iostream_zlib {
+	u8 inbuf[32768];
+	z_stream strm;
+	struct erofs_vfile vf;
+	enum {
+		EROFS_GZ_START,		/* nothing decoded yet */
+		EROFS_GZ_MEMBER,	/* inside a gzip member */
+		EROFS_GZ_END,		/* a member ended: another may follow */
+		EROFS_GZ_RAW,		/* not gzip: the input is the tar */
+	} state;
+	bool inend;	/* the input hit EOF */
+	bool last;	/* the archive ended: decode no member after this one */
+};
+
+/*
+ * Add at least @min bytes of input to what inflate() left, unless the input
+ * ends first (inend is then set, and stays set): 0 or -errno.
+ */
+static int erofs_iostream_zlib_input(struct erofs_iostream_zlib *gz,
+				     unsigned int min)
+{
+	z_stream *strm = &gz->strm;
+	ssize_t ret;
+
+	if (gz->inend)
+		return 0;
+	if (strm->avail_in)
+		memmove(gz->inbuf, strm->next_in, strm->avail_in);
+	ret = erofs_io_read_atleast(&gz->vf, gz->inbuf + strm->avail_in, min,
+				    sizeof(gz->inbuf) - strm->avail_in);
+	if (ret < 0)
+		return ret;
+	strm->next_in = gz->inbuf;
+	strm->avail_in += ret;
+	gz->inend = ret < min;
+	return 0;
+}
+
+/*
+ * Decode until the buffer holds @want bytes or the input ends: 0 or -errno.
+ * More input is read only when no more output can be made without it.  As
+ * gzread() does, a member may follow another, and input that does not
+ * start with one is read as it is.  Where a member ends and more is
+ * needed, the input must end or go on with another member; and once the
+ * archive has ended (last), nothing after its member is read.
+ */
+static int erofs_iostream_gunzip(struct erofs_iostream *ios,
+				 unsigned int want)
+{
+	struct erofs_iostream_zlib *gz = ios->handler;
+	z_stream *strm = &gz->strm;
+	unsigned int n;
+	int ret;
+
+	while (ios->tail < want) {
+		if (gz->state == EROFS_GZ_MEMBER) {
+			strm->next_out = (u8 *)ios->buffer + ios->tail;
+			strm->avail_out = ios->bufsize - ios->tail;
+			ret = inflate(strm, Z_NO_FLUSH);
+			ios->tail = ios->bufsize - strm->avail_out;
+			if (ret == Z_STREAM_END) {
+				gz->state = EROFS_GZ_END;
+			} else if (ret == Z_BUF_ERROR && !gz->inend) {
+				/* no progress: inflate() needs more input */
+				ret = erofs_iostream_zlib_input(gz, 1);
+				if (ret)
+					return ret;
+			} else if (ret == Z_BUF_ERROR) {
+				/* the input ends inside a member */
+				goto eof;
+			} else if (ret != Z_OK) {
+				erofs_err("failed to decompress gzip input: %s",
+					  strm->msg ?: zError(ret));
+				return ret == Z_MEM_ERROR ? -ENOMEM : -EIO;
+			}
+			continue;
+		}
+		if (gz->last) {
+			ios->feof = true;
+			break;
+		}
+		if (gz->state != EROFS_GZ_RAW) {
+			/* the start of the input or the end of a member */
+			if (strm->avail_in < 2) {
+				ret = erofs_iostream_zlib_input(gz,
+						2 - strm->avail_in);
+				if (ret)
+					return ret;
+			}
+			if (strm->avail_in >= 2 && strm->next_in[0] == 0x1f &&
+			    strm->next_in[1] == 0x8b) {
+				inflateReset(strm);
+				gz->state = EROFS_GZ_MEMBER;
+				continue;
+			}
+			if (gz->state == EROFS_GZ_END && strm->avail_in) {
+				erofs_err("unexpected data after a gzip member");
+				return -EIO;
+			}
+			if (gz->state == EROFS_GZ_END) {
+				ios->feof = true;
+				break;
+			}
+			/* an empty input, which gzip -d rejects too */
+			if (!strm->avail_in)
+				goto eof;
+			gz->state = EROFS_GZ_RAW;
+		}
+		if (!strm->avail_in) {
+			ret = erofs_iostream_zlib_input(gz, 1);
+			if (ret)
+				return ret;
+			if (!strm->avail_in) {
+				ios->feof = true;
+				break;
+			}
+		}
+		n = min_t(unsigned int, strm->avail_in,
+			  ios->bufsize - ios->tail);
+		memcpy(ios->buffer + ios->tail, strm->next_in, n);
+		strm->next_in += n;
+		strm->avail_in -= n;
+		ios->tail += n;
+	}
+	return 0;
+eof:
+	erofs_err("failed to decompress gzip input: unexpected end of file");
+	return -EIO;
+}
+#endif
+
 void erofs_iostream_close(struct erofs_iostream *ios)
 {
 	free(ios->buffer);
 	if (ios->decoder == EROFS_IOS_DECODER_GZIP) {
 #if defined(HAVE_ZLIB)
-		gzclose(ios->handler);
+		struct erofs_iostream_zlib *gz = ios->handler;
+
+		inflateEnd(&gz->strm);
+		erofs_io_close(&gz->vf);
+		free(gz);
 #endif
 		return;
 	} else if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
@@ -185,9 +326,20 @@ int erofs_iostream_open(struct erofs_iostream *ios, int fd, int decoder)
 	ios->dumpfd = -1;
 	if (decoder == EROFS_IOS_DECODER_GZIP) {
 #if defined(HAVE_ZLIB)
-		ios->handler = gzdopen(fd, "r");
-		if (!ios->handler)
+		struct erofs_iostream_zlib *gz;
+		int ret;
+
+		gz = calloc(1, sizeof(*gz));
+		if (!gz)
 			return -ENOMEM;
+		gz->vf = (struct erofs_vfile){ .fd = fd };
+		/* gzip only, as gzread() */
+		ret = inflateInit2(&gz->strm, 15 + 16);
+		if (ret != Z_OK) {
+			free(gz);
+			return ret == Z_MEM_ERROR ? -ENOMEM : -EFAULT;
+		}
+		ios->handler = gz;
 		ios->sz = fsz = 0;
 		ios->bufsize = 32768;
 #else
@@ -272,21 +424,11 @@ int erofs_iostream_read(struct erofs_iostream *ios, void **buf, u64 bytes)
 	if (!ios->feof) {
 		if (ios->decoder == EROFS_IOS_DECODER_GZIP) {
 #if defined(HAVE_ZLIB)
-			ret = gzread(ios->handler, ios->buffer + rabytes,
-				     ios->bufsize - rabytes);
-			if (ret <= 0) {
-				const char *errstr;
-				int errnum;
-
-				errstr = gzerror(ios->handler, &errnum);
-				if (!ret && errnum == Z_STREAM_END) {
-					ios->feof = true;
-				} else {
-					erofs_err("failed to gzread: %s", errstr);
-					return -EIO;
-				}
-			}
-			ios->tail += ret;
+			ret = erofs_iostream_gunzip(ios,
+					min_t(u64, bytes, ios->bufsize));
+			if (ret)
+				return ret;
+			ret = ios->tail - rabytes;
 #else
 			return -EOPNOTSUPP;
 #endif
@@ -422,18 +564,24 @@ int erofs_iostream_lskip(struct erofs_iostream *ios, u64 sz)
 }
 
 /*
- * At the end of the archive, decode the rest of the compressed stream that
- * it ends in, so that the stream's integrity check covers all that was
+ * At the end of the archive, decode the rest of the gzip member or xz
+ * stream that it ends in, so that its integrity check covers all that was
  * imported (and a dump file gets the rest of it), but read nothing after
- * that stream: the writer of a pipe may keep it open.  No more bytes come
- * after this (feof), however often it is called: 0 or -errno.
+ * it: the writer of a pipe may keep it open.  No more bytes come after
+ * this (feof), however often it is called: 0 or -errno.
  */
 static int erofs_iostream_finish(struct erofs_iostream *ios)
 {
 	void *buf;
 	int ret;
 
-	if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
+	if (ios->decoder == EROFS_IOS_DECODER_GZIP) {
+#if defined(HAVE_ZLIB)
+		struct erofs_iostream_zlib *gz = ios->handler;
+
+		gz->last = true;
+#endif
+	} else if (ios->decoder == EROFS_IOS_DECODER_LIBLZMA) {
 #ifdef HAVE_LIBLZMA
 		ios->lzma->last = true;
 #endif
-- 
2.43.0


