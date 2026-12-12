Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851F0606A329
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEIePzew
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJp1FVdz3c3W;
	Sat, 12 Dec 2026 22:11:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073866;
	cv=none; b=fAUc4m9OnmemrEY1js69rrag3rZeSbbYM1RqtI2ZHf4+4SwVyASicBtKaQcMF+CrqTRU8EnSg17iqh14HD7CobcHuKSNbfpJe7VCu4WcbmtU/SsMIcU7sY8ENKnzcwG2KBOoR5ARW0toe67tgsf8GMorn/j5DxNdoApT0D/AVIFltH239xQlLNAzUZ6OX0ftX0Lywz3QZ840dtuS0NErHbmFlGHlwNWPi0H8oGTvP/zZm9oBnSxwsTEdVmeuK9xqupEXW1pk6J5qjLyhQgYwisvtAY/VC4LR18hHy6LA4eIKhGcaO0sR4SfbDNMCrTNMu3vOlC++WrAvxUgy61Fd+g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073866; c=relaxed/relaxed;
	bh=Jae0vsaC1d7Qdq6IC6Jy3Fzyc1sOcuSSQEV7688SkIs=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZyjcHn3UGu3djg29QZWZxxKBJoTtj+NZe8LsyCF2l0kGHi1loMnZ1d2nKgQfxMAvnxlLl2Qd/OkWIkEoK0sgVHc3rU0D3CoeSgsAee7bUPd0X+Bv+Vz7GyxQji97qeGhRewiMlMa3pb7HSiysrf+DLE5burRLh75EQ/aJfvlRX+P7IswHSmCLMnEDcbiba5IayHBDf0ZVWETJijelu37YDqELdsUnQQWTr9cSiFONaC2eD/SVw86vJU7nVaWnFZRIAvkr78bVDq7uO04Uv/vM8YJUL3VpBxZdJBqSXWB07pRXLsRTlhK99l9Hmvwz5tP2sMkYjEksHVQUvgvk5F/8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEIePzew; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEIePzew;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com [IPv6:2a00:1450:4864:20::336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJm2jnwz3c3v
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:04 +1100 (AEDT)
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso13950155e9.2
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073861; x=1797678661; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jae0vsaC1d7Qdq6IC6Jy3Fzyc1sOcuSSQEV7688SkIs=;
        b=iEIePzews3l8NEBJ9rICNr435ncJo4Fcw6mrpDGBUC6tcD5H1N0AazVWSCa+J9oHnG
         7HxgAk9/4TGqxPEt4nil+fNNCHO+5kfRtHMaZtkBaH8u2hJDbu1ZgAdoxNwVdqwwrMva
         IR7AwMlYJQty/IVqj25Iah/NphsqfIaLiklY2gVOWWRzNwLltobAHM4sGGbpNpWkOcEu
         9F9j1PCXBA0QmWPAIAiv+TyjjZ1imGZ5UPu9he3xix3lifniVcZQ9xb1Jws112PgPT00
         NhLEEHwWh2RCTP/FFZBTH95TiPiEnjAxh0Ay/Rv8Kmy96GQV385DhWRBaAysHrAdIcKD
         LP4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073861; x=1797678661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jae0vsaC1d7Qdq6IC6Jy3Fzyc1sOcuSSQEV7688SkIs=;
        b=mN7hBBvNzOTjxtdbxzQ/43GDNKqLDfzcqVzfXblRPCSSlttKBu/0+D0gH1Y+ArrPak
         TLdfXfUjhSwN3shVoSqqbr5U5943dJ9N5FjbITWGYjyqjz5CpcehSKa6oheej7/L4TaC
         hl34ANO7KH41e7WA3VRTpc5xwKpNVjeV98KjpHEteau3YZMh4MjmJYcqhNX0A75CO6ll
         mFKBYHxhb+HhJRjIlZtZ7rPh7yIqMV3mTcwOF6qgiqbeZwXQyZxIXMmjMYx9yxmqg1PC
         67RVWUpDE/V1HuHNh8joo+dEe5OkSjmJ/dv6/Pwro/y2d1VtXFvBVom/9uzthGLZZ3NM
         L7EA==
X-Forwarded-Encrypted: i=1; AL+hErF8OJ3GjtAjDOUraFSZUvgB8JNASJMcBxq+hiCPv28VHwECK1Z0fTycH0er/UTSOV9FPt56Gek5BkAKEg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+azN+WDBL6Q4SK/bP5kWDYeyK3vYBRccL9Jo8nY4DcOBp19u3X
	bO7dHlIIk4McU9PoL8Wt3L9muib2UXwLxux03fcAbVCfwewNUBnm8GwjI+baGo+T
X-Gm-Gg: AZFdTZfaiC4b8kPJw5aH5ugn5m/Tu0HvYUg4A8GbwSPv469N/BezEjz4lsJI34NiJ3C
	wPUdRoC8DppgytEfsYhAk5/IzfJ3wry9DAQK3SDPuc/GCPxuvDXsg0MFP/rBcmENAiEZQ2hTwQb
	YWxZkQ1IXv42uVqPYg7p4c5bmzJM5D6IcHmgRJFricFjm4/DRP4eWRZdV50YIj3JonGYiIAsuer
	HMS3Mo+3JuBj3dSAxGlpAjRprwgrJpuqiUj+BSQcjTHjIWapHMxk57kR8HliRuj4JFZXXeiAIy+
	8gbRgN+UMLgJmdz4ghpcBhw195MvqwP68hCpy2G9vv42Yw6y6pAX5CAm9D4Xt3obGM6EuqjuRrX
	V/cf+AqaO1zqcpKoCRBE5FdTz8pgOBFa7wXjirvEPtZ196qjPMF+2YBlRTa4Mv3t4Ebm+bsJiSK
	sfwTGP/uh7PL0+/dn/G8RoEn/A9i6L3DFKEtuXoQft+Fi+94SImiDts/veo92vdqijgIYlUQqbk
	8wW4YXQShS0/PxDLnHO3w89K7hJb8tcjUgVAYCUVi0Q132PQ0VQJhDLF4w/CJZEmIuaS0iEVIHD
	O0MIXQ5U41iy5mD80aQa3vtwKD+dtESHsh7BlndUzS0Umued+gboRUYycRy5mgJc1Bj+IdTzw8o
	CjeAuEDRTGTxQyNMLZWrJbTeGOz2YZ2Te
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr23415335e9.34.1797073860761;
        Sat, 12 Dec 2026 03:11:00 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:00 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 03/10] erofs-utils: lib: tar: skip the data of aufs whiteouts
Date: Sat, 12 Dec 2026 11:10:49 +0000
Message-ID: <20261212111056.2192924-4-mike.malyshev@gmail.com>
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

With --aufs, a file named .wh.<name> becomes a whiteout of <name>: a
character device 0:0.  Its size was kept, and its data read and stored
as the content of that character device, which nothing can read:

  python3 -c 'if 1:
      import io, tarfile
      t = tarfile.open("wh.tar", "w")
      w = tarfile.TarInfo("d/.wh.gone"); w.size = 100
      t.addfile(w, io.BytesIO(b"W" * 100)); t.close()'
  mkfs.erofs --tar=f --aufs wh.erofs wh.tar
  dump.erofs --path=/d/gone wh.erofs

shows "Size: 100  On-disk size: 100  char dev".  OCI whiteouts are
empty files, but nothing keeps a writer from giving one data.

Skip that data, as for an opaque marker, and give the whiteout a size
of 0.

Fixes: 95d315fd7958 ("erofs-utils: introduce tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/tar.c b/lib/tar.c
index cabdf01..62609a0 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -1197,6 +1197,11 @@ new_inode:
 	}
 
 	if (whout) {
+		/* a whiteout is a 0:0 character device: skip any data it has */
+		ret = tarerofs_skip_data(tar, st.st_size, eh.path);
+		if (ret)
+			goto out;
+		st.st_size = 0;
 		inode->i_mode = (inode->i_mode & ~S_IFMT) | S_IFCHR;
 		inode->u.i_rdev = EROFS_WHITEOUT_DEV;
 		d->type = EROFS_FT_CHRDEV;
-- 
2.43.0


