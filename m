Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98EE606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFATXPLx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9G4DWyz2yLP;
	Fri, 04 Dec 2026 19:32:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373138;
	cv=none; b=IRf8ROlIR/ahlilwL5E6dOWPlaBZJHgJmrIgc+hXiVOWt7o9gocdz3tZYvwaQ291mYzSVOlBroTm7yVeRCksHc8zoZBIHKLWUyRqc0PcQ9deoE/gaZa5ZKd/80kO7rI3ydSIt6FvYnN82SxD+4kANZHkIbxZauXbw9IBlBVfjyOoauzalS3a7w6SwawLlV8/cwX6vH+H8Q6gQ5MDQFy2aCnSxAFfXg7ahATa7n6q5BVBKZlBwqlLqXhlfkHJ0gzKf6FYF57ysnfzSilSip6mN5JvbFt6OHMx7s6bRohOhseLDfO8kpO2o5usmKP6JILzOJWW8mAUocePqmvtOQbj2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373138; c=relaxed/relaxed;
	bh=9s6osrIkUIQA7tax9NI7cMSWfUa3iBBo7dD5spO7WK8=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CG0llGJtrGOdKGj6ZYNPtMx3CUackzCGjm1oryQfoinKwKlM8Bd/UpSn9lUy0J/+iuo8LTT4loXAV5UM/OSt/GZeYtwfE9bPU8FWjPAXvlzKNhCu+kVU5VBLXyQ00OWv6acMVI4D2fp+FS+AGBUvCOb7khukgnkgNb6MG76KtwHzGXxJI2UL5PiLHqPz75qOBr9OrlXQVjqwR4Qsi+aQR4X0rz/n3RMoutXZJ9tTSh3FtSBmh+RMy2FolRn9wnTa3BLynmxN/hdlSoG/5YZKIXKx67r/PXXWhXLOv0Z1a54JWyTU+qwI0sD5oIdsuLtS912nb17O+lM7RfiPJ1Y0kg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFATXPLx; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFATXPLx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9D2j07z2xLF
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:15 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso418908f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373133; x=1796977933; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9s6osrIkUIQA7tax9NI7cMSWfUa3iBBo7dD5spO7WK8=;
        b=tFATXPLxAKXYS3imAoykTuf2k3pNGzUJBSdHs3xLoEBT+6dgvKxKaaQj4+hIZYFxzH
         /276/1Dbx7065rCvf3Rw/Cx7bCWmmS2UBeIkz/Wl9rQVtO00DBap15t+j1rHo9Kq+Nle
         WNVXhmtPvJ8d+l6qX7+GiJBs5FJNrCFF0V9v3DC5AFA5gGbBqhtzpKnsBbqPFTJOlmBW
         A+IB9DMuewH/9d5HDJ95AuETRk0eYSFzdWWRPJ1dBUo950GogdCE5MdjVEFtJ1WhIMGw
         r0SlKppwEtzwlnw/8Zj3owIQegn+9FSbc8Cox+Mwa+Ntnrf0HokhQlMveCB9AlDFJWeu
         Eypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373133; x=1796977933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9s6osrIkUIQA7tax9NI7cMSWfUa3iBBo7dD5spO7WK8=;
        b=XpgzD+qRLtHSRhxqBDCu37rbr4zNCSNRqnyfm8/60kCwRtzy+hJhJm5zADYwEJue3h
         F2NOFaYAQiBBT0ELDSwECNDlwSNV/JGPUVc0C9IDeOL74rKbqF3ENlfzSjy0Cjtn+ein
         BDq6S/7tHrqtRPcDo7ftkERnBqlSxDq9+dq8A0X8/zYMBK1aBONlTfpKa4s8cBtbw8wn
         vt14jP/YEu7+XT9EYgpjpvOU9aCQ9YrHgFl7nAt1w4jllbQ9YJgLnIboJseW4PDxLLj5
         M/ADk//5biIri/5idYZt5wNQyEWrTicrc31LjDU9tgwyDUxJEHWmnjXoGcNBhsmu81/c
         X20w==
X-Forwarded-Encrypted: i=1; AL+hErG4CAKCDtx74zp1a9x2eWXlQiYuRjSTjxlU6uxY0w857E/tvrhAa+IRYocRwKoZgqLuT6JsVg19cG915Q==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+yCpvlbCnO/3rNx4/nsR/xn0FdI4mUk7R7nu1XMqYb4RdUKbsV
	vYwy/SSq2S+qqypIhTZsjD2jX8Jny6uZG3Fd29H/FHVmwp+3MU7fsiHG
X-Gm-Gg: AZFdTZcG0JaPv8dg7OMUCZDQ/ZQSCw1KS5EuPeCNRny0xCbZ/LtVGfyzatoAa3qJnUO
	b4xBc+Wuk2m11WJa/B+KNfCn0AHwHr2n/1ebux57X30hGlG1F3uHB3QrbER7ML1wlk5pB/DpcIu
	KgRPaW5DF78EpT1FeRhZOBhb9SEGuHS+Y7AcOFWY/i9pJcUQm7aaX27eXc5JCVtwsDXcbHW9mfi
	3u5wrZG11PpO/jEoXlk+L98owwqoeiR02krZnlFEqogR+x59krN4u+IajK2QrKjmdYBPQQGWcXl
	2b71y/cnz0x5VOpoHWUBKle/PjwJcUmUnhMUjRRlhjKBHuYPhybm80StrR6BfZbNW0+TTdvuBnb
	G+iQBOXR18dkcnLHOUjoQTwKGfIJveGS744oj11bKBR0ZNFPCDUXw3/2mPQSmttPKH8TQ2666U6
	FLtlR2vThqOUgCge3xPJ5+V/7o/RclMNcgQ1VTT7iXcsBp4N6l5eidc2xHhKjFANsTiy6B/SFL5
	aZf2bskh0Dp7xOkgdF8b6En8AZlCxiDTIKyYmy2nfP0l1VVh4NUa8ru9QhqzDtvZaS9yZJXMyVi
	uEGXcDihK9Inn6FZRuLZ6chQkpwy2JexB23pSvg1+qC6gIJYZWx8TwIf2Z0/KlDT9R5EAw==
X-Received: by 2002:a05:6000:1846:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4d1e7999392mr3048883f8f.11.1796373132700;
        Fri, 04 Dec 2026 00:32:12 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm3815195f8f.43.2026.12.04.00.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:11 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 4/5] erofs-utils: lib: tar: accept the end of a gzip stream
Date: Fri,  4 Dec 2026 08:32:06 +0000
Message-ID: <20261204083207.1068016-5-mike.malyshev@gmail.com>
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

At the end of the input, gzread() returns 0 and gzerror() reports Z_OK,
or Z_BUF_ERROR if the input ended in the middle of a gzip stream (see
zlib.h on gzread).  erofs_iostream_read() expects Z_STREAM_END, which
only zlib's old gzio.c (before 1.2.4) reported there, so with any
current zlib it takes every end of a .tar.gz input for an error:
"failed to gzread: " and an I/O error.

Well-formed archives do not get there, because the parser stops at
their end-of-archive blocks.  A tar without them, which the parser
accepts with a warning ("may be non-standard tar without end of archive
zeros"), fails when it is gzipped:

  tar -b1 -cf dir.tar dir
  head -c $(($(stat -c %s dir.tar) - 1024)) dir.tar | gzip >dir.tar.gz
  mkfs.erofs --tar=f --ungzip dir.erofs dir.tar.gz

Take a read of 0 with Z_OK, or Z_STREAM_END from an old zlib, for the
end of the stream.  A truncated stream still fails.

Fixes: e3dfe4b8db26 ("erofs-utils: mkfs: support tgz streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/tar.c b/lib/tar.c
index 250ddc7..9db4985 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -211,7 +211,12 @@ int erofs_iostream_read(struct erofs_iostream *ios, void **buf, u64 bytes)
 				int errnum;
 
 				errstr = gzerror(ios->handler, &errnum);
-				if (!ret && errnum == Z_STREAM_END) {
+				/*
+				 * the end of the input: Z_OK (Z_STREAM_END
+				 * before zlib 1.2.4); Z_BUF_ERROR if truncated
+				 */
+				if (!ret && (errnum == Z_OK ||
+					     errnum == Z_STREAM_END)) {
 					ios->feof = true;
 				} else {
 					erofs_err("failed to gzread: %s", errstr);
-- 
2.43.0


