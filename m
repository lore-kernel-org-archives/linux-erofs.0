Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3B5606A31D
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2IBDxB0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJt0HSfz3c58;
	Sat, 12 Dec 2026 22:11:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073870;
	cv=none; b=hwBFEq6Og2dEDXFW9mcJnmt3vGopFPGjJyyNRwR1lTTrHvG23Irre49K9Ushtetn7pAGKSlSYj0PlqBIV+sdg7FOcOKNhscxYhLxKXeEKWei/c7H3R+kfOuGcmjJ1RPlYvSdOASz/OjdzAtpmi3qggRVi2I9G8D8VHqLj+J4BIndNsO+CeaKi06KR36hE1yU9NqTDkj2ITCz6K9b05fr41OoJPG2z0qZm+wSFe7v30rwbSwJSnEsvNOQO/Lc3bphdwXnPNGVV6+qsyZ6LQj7KuJm6aU4+ytdmxiZeSZ8Q1/spY21ApZ1ZO+bQOWz0GwD55IEe/Vz70pz/SEoPddy0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073870; c=relaxed/relaxed;
	bh=GIW31Mh4cV62PMxQS3oCEsfBXOTsRtrIlV4P4PEZiqk=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LgLTfYq07pzxca1GhbRCUJ7H3jHRlpJWlAYGIin8ihxw9qq/vp0qVTW9Tpsl6PmV35rlat3MukXZ+2sjXGhwI2Kzd9ECk2IgxVU2s5ZJrOVzlsZtyoLo5m4tSOghwcemXC7pDTST7VpS4DGHlVtYtapbkTT+rQvbINos8N7qj8/obqL0s4jbb9V3/MQ22p+Z8c0wMoq0o/Vm2pgvzxNleIP5io9QKGYaPuo8Sa1cLjh3eGcIH2a4XO8/hp1i+ewZjLx3LShuJvIbvqtoQfJ4j0uzxr7S1ZBFcEnR70kGM0jVhx2irO1IQYibpzIcbl9fgmqogdDnVwLq/eqVGzKQ+w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2IBDxB0; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2IBDxB0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJr6cTLz30WF
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:08 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so977532f8f.3
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073866; x=1797678666; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GIW31Mh4cV62PMxQS3oCEsfBXOTsRtrIlV4P4PEZiqk=;
        b=N2IBDxB0BeB0SYEUdeYXfJb9Ctn/iSU8rRp9YxY6642fxAigJIBmWTuS+j0OXkM7fy
         4ZYrhkCPMIpkk/1AN2UQLV5e6aHLDJpYrniN7UoSn9cZTyXU0FKQKLJhJCj3b0Pe8rKm
         1EZ1n9SJoxXvBVsztFVrfuIfOHLxqszl5F7Rsb+H4i34u/oqNSq5aCab6haVAKQNLx3R
         NH9gWSDvoLPIMINBP/JwHyMlcBIbXmzu3nZe37RTanX5RvIWIhdroPSx94HjR8yPc6sP
         3MtkQPwWYuS/AsV/u7gcoyhgGYC5sdfAiGPjV8lN22mwSHUdVrAVgJXxdba+Fh8UPsVh
         gmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073866; x=1797678666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GIW31Mh4cV62PMxQS3oCEsfBXOTsRtrIlV4P4PEZiqk=;
        b=iWbHx3/ogzVmCWb+3L4IxFI+yVai+mppPrvj12YheHKkJ65BL06nXexU0ULSel4Nu4
         zh5/wGenGRZtHZ4BdDiEuuFFK1w80hMpFFqwaFvA5cYEKqdyEvPJLJ42OgHT5BoHsxSS
         emB6Id6kfhLREzoLVaX7yBel4gLptoD938hs6ZQxUnNLr4irXTuosU0n6/3qgVHbx9Cz
         vPVHkGOZSQ47vlCLcoa0jBch8L87oudaeCUCKPbs2yE2n7IboOlSssU3zHR2tEj6TPkq
         CfTDmLFlIizRAM3r1aiftOn5tmwYBDPvM8jRL5ioH0/RFhUpKUjPIkCmy4wW2rQeAwGJ
         GkFA==
X-Forwarded-Encrypted: i=1; AL+hErG0IrccwcVE1laLhwMJl+wP9ymClyKNbudByMNISlcHkWb4K6QQXafTmzxDrjVlpPbNEKtExs5XRLmfzw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFfG6+7/E+GWWwfk80CMNTiEZdrEXr0v6jl3JQj9EecYAWsCc28
	LB17ulrIpmFBgM631EtEoxJNUAr9wukBshxu2rqgRnsHIddKw2a9RyjuoKBMmCEG
X-Gm-Gg: AZFdTZcqXJ63oDnSiwCKRUfCGoRawqDk8pGhJEr/xtjeyh9cjmLEbakPOFvUYFoL8zC
	4N6qsrwpghgWJ3il+9QiTr9gSnSNsD4vxgL8NJ5KB+XR84G2YFU16RYX1IwEOoKwBBsMe4jrR6A
	CUSQd//wvSpTAi8dXZp++K9E0ESBvnm62NUtCXUOprhEFVJ+DLy4USApyBiSddHFKGE/ZgmS8vF
	6K0m56zV468/g2IFMzwizBcdW/YJ6AhuuHw7bdGpURHWMzrH6NQpYpWgBZIYzHsh1tXcSQoba7E
	3hWu5nzH+dYDbpAosdZefh0QJYPWrLlTr8bwwKzfR/pDJsm8nKENrDkmPpD6EIPjFjQtndccS5t
	BHef06aEGRZBsqv+cWP4PqZpXA0J3MSaolMzIzQLiariad6dw2hDoOxlHGDPzDr964dya0vODaM
	vN54zsZkhMEGCDP+FgeEnHZLwl0B8eD3AGNMZ36lkcOQhjzdrst7gZ61TMxQHyhEuKUiMyWxHy1
	ut8vJkNwm2+w7n0Kg24cXQt0XH5Gg7ZtN2z7qRo150Cu8ElWVOXPl9w3DfkC8K613D0LlyJBY3T
	+0xs9swMsN8yQ/64I2jAULtjX5Xj9ytcgMyALtIk3jIv5wX+Zc7lWsMlZO7VGE6FuszAIzK1YZ8
	S9WqHYiMLU1k=
X-Received: by 2002:a5d:4088:0:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4e4e809ea2bmr1949445f8f.43.1797073865601;
        Sat, 12 Dec 2026 03:11:05 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:04 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 07/10] erofs-utils: lib: tar: do not wait for unneeded input of a plain tar
Date: Sat, 12 Dec 2026 11:10:53 +0000
Message-ID: <20261212111056.2192924-8-mike.malyshev@gmail.com>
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

erofs_iostream_read() refills its 32 KiB buffer with erofs_io_read(),
which calls read() until the buffer is full or the input ends.  From a
pipe, that waits for data that nothing has asked for yet, so a complete
tar is not imported until its writer closes the pipe:

  mkdir dir && echo hello >dir/file
  tar cf dir.tar dir
  { cat dir.tar; sleep 10; } | { time mkfs.erofs --tar=f dir.erofs; }

takes 10 seconds, and a writer that waits for mkfs.erofs to exit
before it closes the pipe never finishes.  Before the buffer came in,
the parser read only the bytes it needed, and mkfs.erofs finished at
once.

erofs_io_read() reads all it is asked for unless the file ends first,
as readn() in Stevens' UNIX Network Programming does: right for a
caller that needs every byte, wrong for refilling a read-ahead buffer.
A refill reads at least what the caller needs and at most what the
buffer holds, as stdio refills its buffers and as Go's io.ReadAtLeast()
reads: one read() at a time, where a short read is normal, EINTR is
retried, and only a read of 0 is the end of the file.

Add erofs_io_read_atleast() for that beside erofs_io_read(), whose
file descriptor case becomes erofs_io_read_atleast() of every byte,
and refill the buffer with it until the buffer holds the bytes asked
for.  A vfile with a read() of its own is read by it one call at a
time as well; erofs_io_read() still makes a single call of it.  From a
regular file, read() fills the buffer as before.

Fixes: e3dfe4b8db26 ("erofs-utils: mkfs: support tgz streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 include/erofs/io.h |  2 ++
 lib/io.c           | 57 +++++++++++++++++++++++++++++++---------------
 lib/tar.c          | 11 ++++++---
 3 files changed, 49 insertions(+), 21 deletions(-)

diff --git a/include/erofs/io.h b/include/erofs/io.h
index eafcaa6..b859ae8 100644
--- a/include/erofs/io.h
+++ b/include/erofs/io.h
@@ -82,6 +82,8 @@ int erofs_io_fallocate(struct erofs_vfile *vf, u64 offset, size_t len, bool pad)
 int erofs_io_ftruncate(struct erofs_vfile *vf, u64 length);
 ssize_t erofs_io_pread(struct erofs_vfile *vf, void *buf, size_t len, u64 offset);
 ssize_t erofs_io_read(struct erofs_vfile *vf, void *buf, size_t len);
+ssize_t erofs_io_read_atleast(struct erofs_vfile *vf, void *buf, size_t min,
+			      size_t len);
 off_t erofs_io_lseek(struct erofs_vfile *vf, u64 offset, int whence);
 
 ssize_t erofs_copy_file_range(int fd_in, u64 *off_in, int fd_out, u64 *off_out,
diff --git a/lib/io.c b/lib/io.c
index 53a452c..140aae2 100644
--- a/lib/io.c
+++ b/lib/io.c
@@ -527,34 +527,55 @@ out:
 	return __erofs_copy_file_range(fd_in, off_in, fd_out, off_out, length);
 }
 
-ssize_t erofs_io_read(struct erofs_vfile *vf, void *buf, size_t bytes)
+/*
+ * Read at least @min bytes and at most @len (@min <= @len), one read at a
+ * time, as a stdio buffer refill or Go's io.ReadAtLeast() does: a short
+ * read is normal, and only a read of 0 is the end of the file.  Returns
+ * the bytes read, fewer than @min only at the end of the file, or -errno
+ * (the bytes read before the error are not counted).
+ */
+ssize_t erofs_io_read_atleast(struct erofs_vfile *vf, void *buf, size_t min,
+			      size_t len)
 {
-	ssize_t i = 0;
-
-	if (vf->ops)
-		return vf->ops->read(vf, buf, bytes);
-
-	while (bytes) {
-		int len = bytes > INT_MAX ? INT_MAX : bytes;
-		int ret;
+	size_t i = 0;
+	ssize_t ret;
 
-		ret = read(vf->fd, buf + i, len);
-		if (ret < 1) {
-			if (ret == 0) {
-				break;
-			} else if (errno != EINTR) {
+	DBG_BUGON(min > len);
+	while (i < min) {
+		if (vf->ops) {
+			ret = vf->ops->read(vf, buf + i, len - i);
+			if (ret < 0)
+				return ret;
+		} else {
+			ret = read(vf->fd, buf + i, min_t(size_t, len - i,
+							  INT_MAX));
+			if (ret < 0) {
+				if (errno == EINTR)
+					continue;
+				ret = -errno;
 				erofs_err("failed to read : %s",
-					  strerror(errno));
-				return -errno;
+					  erofs_strerror(ret));
+				return ret;
 			}
-			continue;
 		}
-		bytes -= ret;
+		if (!ret)
+			break;
 		i += ret;
 	}
 	return i;
 }
 
+/*
+ * A file descriptor is read for all @bytes unless the file ends first, as
+ * readn() does; a vfile with a read() of its own gets one call of it.
+ */
+ssize_t erofs_io_read(struct erofs_vfile *vf, void *buf, size_t bytes)
+{
+	if (vf->ops)
+		return vf->ops->read(vf, buf, bytes);
+	return erofs_io_read_atleast(vf, buf, bytes, bytes);
+}
+
 ssize_t erofs_io_write(struct erofs_vfile *vf, void *buf, size_t len)
 {
 	if (vf->ops)
diff --git a/lib/tar.c b/lib/tar.c
index 5bae730..1e4d4aa 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -230,12 +230,17 @@ int erofs_iostream_read(struct erofs_iostream *ios, void **buf, u64 bytes)
 			if (!ret)
 				ios->feof = true;
 		} else {
-			ret = erofs_io_read(&ios->vf, ios->buffer + rabytes,
-					    ios->bufsize - rabytes);
+			unsigned int want = min_t(u64, bytes, ios->bufsize);
+
+			/* at least what is asked for, at most the buffer */
+			ret = erofs_io_read_atleast(&ios->vf,
+					ios->buffer + rabytes, want - rabytes,
+					ios->bufsize - rabytes);
 			if (ret < 0)
 				return ret;
 			ios->tail += ret;
-			if (ret < ios->bufsize - rabytes)
+			/* fewer bytes than asked for only at the end */
+			if (ios->tail < want)
 				ios->feof = true;
 		}
 		if (__erofs_unlikely(ios->dumpfd >= 0))
-- 
2.43.0


