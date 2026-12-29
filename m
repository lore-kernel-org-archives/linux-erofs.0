Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FF5606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 11:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7kkxpq4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzB7P1Cvfz2yfN;
	Tue, 29 Dec 2026 22:39:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798544353;
	cv=none; b=ZmZubIQHJV8qBq18DIzC6Hy7RX3Gfn90UwGUbgO3qVUFrtxEHDp9PpTEZ9WHsVytX2L8ZpeZypI//AyX5HK5q+dMhLVQKsUjLhTVBwbsWPTXKDEPsOCqzRLIckaPcjZPgzDuG4KCB108RA2xwq5XK4EE+Xzp+nBInMfVIq7ZtWTo572LOORDyC4CApnExfanjwKwXJPt5DKsy3qqL6bafcLJ1FsvwuWmX4+gnb206d2mW/18vCMEqSX4Ma34d9fekuVkVTGpQHzvZmzp3WZXcsW/rQutUe3Dzobhtj6LEDBYr1ROaGQZA83ufFyapBdmWdAYAvBjYtWPtF58It8jTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798544353; c=relaxed/relaxed;
	bh=1ghLK24RjroGI/CLHcRNTJumh27i9uaeMLQT7cdL1ss=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=DXYO7ctdZ2kZDjJtsunN3efyszebCwFA7AK7awHBTDu9Ed44PCCBXK7+sPCXG2wnaebINMz8uQG8wEq+MWVO06RP6iBsnZ/BIg/VpnBHKaaZUcAGDi+CiWYmUFejmLXoBdnVI9IUzBsg8RAviZKJjqiP9RjjohyZpXOpvRuAnlFRUzpjX2P5RKHAJg6NxHGNslcNRyjKUs0Ike3TyoLg0i8jaJN8kb8z85lphAIq8XwgSPJwospv29sP+4HG08qCd2JQisencpNIw9zk/rudlxitFykbzB5LmKYtcCKN8wXWHttIi3EuCOuntdcux/IuHKEyrxe86PKHrlZAPNrGgw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7kkxpq4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=zhanxusheng1024@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7kkxpq4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=zhanxusheng1024@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com [IPv6:2607:f8b0:4864:20::102e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzB7N1hKGz2xNC
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 22:39:11 +1100 (AEDT)
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2186013a91.1
        for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 03:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544349; x=1799149149; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ghLK24RjroGI/CLHcRNTJumh27i9uaeMLQT7cdL1ss=;
        b=u7kkxpq4mavx84Rmk4jGT3NAf/VZrKmwN8x+qE3j8QD+Wi9k/Q9QQnRL9/nEi9hUvY
         uJNtV+zkc1StdnzGSuwNKzhYbNgf/VumF22Z/oPby19Gc+3i02AWKvMAeB16R4W298mx
         HCUxm+tx9l9EtTKlo/qIc4ABIsNp8ExM9kYXwIORpTpAiBAcqJyOjwFM22p5X1bCiUTq
         39+rHn6jIKwQhkp2OP2Pw1TDYlUB5ki89KeA41wDTf7Yg3r+DRe+DswIdFfdWRRm7GPs
         HW5ONJUA3DGwbLmZSX6SL2Lps7u44pTZevPhGsPGy2g+bfF/ZwxGiUqFFr/a0D9arAWy
         rYJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544349; x=1799149149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ghLK24RjroGI/CLHcRNTJumh27i9uaeMLQT7cdL1ss=;
        b=DwQQ/kGZ2V5oBHzYKwxy6dCBcD1lqAyk8LmElOOieG1Cs+Vbd8ZMTiYtZmv1Fy/O0C
         jlGgd1eAPoG5QvS6H8Nn4RBQuAVtkA006ixFn0EtbNVKWIFZXoiIYEjem1k3WoKA1GuU
         z/vpq7XN9d+aEDJ63wovUj3cJ+5HN0aU2dksfX0MEK+RvCrLmu0/U4n6ALxRHeAlRV5s
         NuA1mv0YNEumgL6lRB9tT2hzg12c3WdsiRzsFXgZ9gRGLvJrSC8qB7wtERvvf7mZe0yv
         hvMlWPREBBQLd0xwYMrAhPRCyZ7WIhYhDzp/Fa5DhdNZhWRPov45YIop6BbqvIQgnXXs
         B13A==
X-Gm-Message-State: AB4q+uHQM3rlgczDvnR/mQjCKlscIer8ApSbiMyOsSSFG52/z3X0XQlf
	ChVZATMAVgwv6quL1F2mPXxvv2rhUcvweZy1hdV8Ut6wtcKgRBdN9md2q/3DtA==
X-Gm-Gg: AZFdTZefvLenM910+aTJxNGut5QdAhvrmj0f6H8u7dShgCoquXr4h1SZ1niDIlAo2ug
	5QsWHGiT4f2ZvI00dg6hdn5T7SNwpmWApdqwAb2amzHYcigezzWqT0fMvAj1mCqgya0icQC8ysy
	JLR4BDw2XJgnIVDKyQLIdV09ph0o8oGdxgEi7w/eIKudg4nJQlohCUcPpEfa5AAt/sYmZ233RTQ
	WXFwF6n5P+K4NeNLK6is42FPzRsp9vgBT9syReg146uEmXTPseen+431L9K+CcjodUqZ0bCKLLl
	6X4N++rCz1feYZpgb4vdD7bVj1O3c+B/3d64/tSaiwb77GWYGW/pmSWNEbwdPktKGlqS5okp3PL
	+nbNxE1x2nEE24I8naoRNAG3wDLPxjkZFoE89DlV+Ee/yyk76jqmo8EenIM34KbSDa/6gaCY3Pp
	DyrOjOD/1ESN9pf7y7s8xJ8fqUYu1HAFr6U8qIiZucmnQLFegUJw9NBb0sviQ/hEi/Wm50t3CwP
	nBWKVUfya8u1zZ/ynANJytYM8Hbm3IgenbznMJ/Ebx6EvuOKLniAWXt8f0h0tmpO3dAPLhbIw09
	SgG5pmZgMX5b1bRtOKPqEcxLNDtB9EOSGxtn5JwvrLPYrAc1Kwx/YsNgcOycsk3kLPkR
X-Received: by 2002:a17:90b:1c09:b0:3bb:7674:7025 with SMTP id 98e67ed59e1d1-3bbbb485b31mr16959885a91.14.1798544348841;
        Tue, 29 Dec 2026 03:39:08 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm13727142a91.6.2026.12.29.03.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:39:08 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH] erofs-utils: lib: clear the inline tail size when compression falls back
Date: Tue, 29 Dec 2026 19:39:04 +0800
Message-ID: <20261229113904.1545546-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

With -Eztailpacking, compressing a file can prepare an inline tail.
If compression saves too little, the file falls back to uncompressed
storage, and the error path frees inode->idata but leaves idata_size.

With --chunksize, that fallback writes a chunk-based inode, which has
no inline tail.  erofs_write_tail_end() still sees idata_size, gives
the tail a data block and stores its address in inode->u, the union
that also holds chunkformat.  The inode is written with a bogus chunk
format:

  head -c 2000000 /dev/urandom > src/f
  mkfs.erofs -zlz4 -Eztailpacking --chunksize=8192 t.img src
  <E> erofs: 	Could not format the device : [Error 14] Bad address

The write fails because it takes the tail from the freed, now NULL,
idata.  Older builds such as 0538bc0 write an inode that fsck.erofs
rejects with "unsupported chunk format 1ea", and the kernel fails to
open it with -EOPNOTSUPP.

Clear idata_size together with idata.

Fixes: ddea76ad592f ("erofs-utils: mkfs: support tail-packing inline compressed data")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
The two metabox fixes I sent in November still apply and are still
needed:
https://lore.kernel.org/all/20261113075814.1526283-1-zhanxusheng1024@gmail.com/

 lib/compress.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/compress.c b/lib/compress.c
index da265c4..a31f06d 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1558,6 +1558,7 @@ err_free_idata:
 		free(inode->idata);
 		inode->idata = NULL;
 	}
+	inode->idata_size = 0;
 	return ret;
 }
 
@@ -2245,6 +2246,7 @@ err_free_idata:
 		free(inode->idata);
 		inode->idata = NULL;
 	}
+	inode->idata_size = 0;
 out:
 #ifdef EROFS_MT_ENABLED
 	pthread_mutex_lock(&ictx->mutex);

base-commit: 344317817230aaeabbd1b7b7504e2530489ad258
-- 
2.43.0


