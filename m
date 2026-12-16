Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD3E606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 01:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=sTPtXOY0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpxGH0JQxz2yhV;
	Wed, 16 Dec 2026 12:31:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797384694;
	cv=none; b=JN941vGcXUM62QR7WzBjLvDcMOqzvRW6hK/D1wXjnxYf88bH+Xb7FKDjXIi0qFd3gpoUyO+GNmVhcj44S+V3nIIJCpinhmITRYcGe0AqP+3R3b4HRyfSKLq0KkWta/dlYzU1bDanXnYAyhPkGBTKVPXbvza4b3cS0T79CjrLmnPRV3SsFKAhkD6HZfoqkxm45tI8O9KJYhPF4Oq48S++dLi3ij+FK4hQ5JJWVg2pk8kdVHzCfG/UV2wHR2Ox+/lZ7ZShaiYqVWphb5XQJHv+crv2UOILdrvmRyue4dk2XCw2lz5PneFQwjX09Y8Sa8ae7yOfD04YEMfASURTBcJ5bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797384694; c=relaxed/relaxed;
	bh=oqUNhW5rqanTsaQH+CmuG9DOA/n3zeJHZOmea4XjMFI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Uqw42CUQfiWWwSZm1L24Hml6+ZgjyeNCYR5qIArpMMstpqpt9tufl7tL7XfJ14yXWQgG+OG09P1LziimEcT+yxFt9NJMxS9quGgSdcAdVw9OCzc5QOCfanmaO8zs79OA0mScoVnDvrnAMgNu3TYh8bfhM6ofcqlrIA6gFc0UPB3fBOBtypts+7SxFMkiqiKv5++f7f2VKhg7AyLmQTx01cMC+RjYtpLAPHtMapBCU6Aa7PtIPK66f/6OcztGYUAHmKYr3teQP+qu5BZ7aET3l+CNKA2wANcVNhGpAEg3RSzYr/JUUyOp8wf+FTpeBLUE0MG2RAzgIAMbpwpPjAxWyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=sTPtXOY0; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=sTPtXOY0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpxGG1mxrz2xgv
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 12:31:34 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso862338f8f.2
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 17:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797384691; x=1797989491; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqUNhW5rqanTsaQH+CmuG9DOA/n3zeJHZOmea4XjMFI=;
        b=sTPtXOY0ewm+PanOw2ntCGmBg64f19gNy1b3DdgYBKP+9sHVh8VB80RE5ac5WsEyK1
         OwXCuGixIu5Ysun4TXmsivCMok5n0j1gOltsjma8/uHkNkJSK/SO56+X35DLIYESqZAg
         VwObjVIgN+LpF9vFyJOyTCVNVbOJUEA1VOzzsY8uREpIwZmuU7gZtmWQ9UzI1BFBVKAl
         TL0MQcYAgZJtPUQO9vyrtgOLJyLg8CLISFCrvQmrBtsjmOSpcXIhohkKyNPXZ/bp3Xag
         7hajwX7YmYG1E98TMl+HLtMZbOk7pAG//nCEMFKPtfOPafLSpw+mWH35ijxdgbdMd3Do
         GbTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384691; x=1797989491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqUNhW5rqanTsaQH+CmuG9DOA/n3zeJHZOmea4XjMFI=;
        b=sNnMWqBKh74MCNOfsSQ7DTtT5TcfuhxFiZqeQYSwQNYNtt6RWj7e5or/3kHsupblCD
         z2nFOiBkSzwZljat6YwKdTcUAQDn/JU7IdUer79vMwaktcJrpW91m8dD/6S5sRAxlctU
         ukgmVuwyYVAaFah00wFL5O5OqHAfTg4RD2mf6mFDJU3EgsFEDvXgQxcz5nN3RFur03aM
         V13rSO1I+wYW7SeLDiJnVeJN5iFi161082sClSHkvCLVzd/YtFl3DOzvFgVF365pU1cA
         ZBbPfnNgmEs4e3NMTru6PJEZtWPvGbQ7P101duOJ5mwf7SWxe9xzZyictE/yQvDCNfp1
         EWRg==
X-Gm-Message-State: AB4q+uE+DhwzWege+vR513L4bZo/IHUTeY9WkP/58wVy9oTEsxmJvCFN
	Ev6OeMdQmSma8FkxxWYyCmgPdMWLwEDEjMPIDWD61OUfUQQ0efzylDTDhZis68cq4VwMdniGkbH
	X38Jpqk4=
X-Gm-Gg: AZFdTZcNAfRsf38Mbp3ITgcvcoR5FMOhQocTtSqoDmWjX98IqCEmChJQLDFPz9mgcrj
	/yQR7Hs0fbFjEF8Xr+gBYypSAOGIzyhwDBZJ91d59r0EGSEwb2xAxDVo+ZMQBFuu7rnFEZsgh/2
	6sLH2nSgt/jgIbcl0bLrpaeCsZgF4v+Ucd7SLErmmY5v2+a2mhzpgzUk5cBZ0j/uoznl+4APEF+
	7tsiynt+VbAMgDkMWVQHb8XgiBckiVFOThI6eqJv+6R7n4HMA+aVowHdTRXUbJXFakDIMqj0St4
	0yLkC0nb4j1LmqEci3lY2b6Xpq32BaONV+0CqCwQdC18kSp+AqG1ujQULPuSnymyLJDUE8GYUrX
	ZsodrnHANVEgSe//pP4ayTPXxPtTW3zZJrnQtlDviR0pKDTKdaM82dnTGemmVMEYLk3osxL7+uV
	jZjO6gCqlK/ZYvzs/wNnyjKbB3TPaIg7BE6gJK9OIcd0wbEKWS0SkP9vpeHDHztx+h8bO1u1AxC
	MMCrEZ61dJgqlhRwdc+/0+u749d1Tasi3MXcvO8II9fOm1N/LHxiRDeSVaRJOY+f5XhIet9gPOW
	kBvJFyUKIWpAX581xqDhUO6hTRmh/W3mmr/+FGvK0tJ0jlC/tAGpo2Zg8HnGrbCN+EIibb7L/41
	ztA6iFQLHbtWXBg==
X-Received: by 2002:a05:6000:1a8b:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ea5c13c731mr1737677f8f.26.1797384690773;
        Tue, 15 Dec 2026 17:31:30 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:9cb4:b033:e832:a0bd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm2194475f8f.39.2026.12.15.17.31.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 17:31:29 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 11/9] erofs-utils: lib: fix 48-bit addressing detection for large tarballs
Date: Wed, 16 Dec 2026 02:31:19 +0100
Message-ID: <20261216013120.16138-2-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216013120.16138-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
 <20261216013120.16138-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tarerofs_write_chunkes() ignores the last partial block when
checking if 48-bit addressing is needed.  Also, trailing headers
and end markers can push the device size past UINT32_MAX blocks.

Round up the chunk length and check the final tar offset at the
end of the archive.

Since 48-bit chunk indexes store their own high address bits,
hard-linked chunk-based files can still use compact inodes.

Fixes: 5e19f9f204fe ("erofs-utils: lib: support >2TiB tarballs for EROFS index-only images")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/blobchunk.c | 2 +-
 lib/inode.c     | 4 +++-
 lib/tar.c       | 5 +++++
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index af65d5f..19010d0 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -681,7 +681,7 @@ int tarerofs_write_chunkes(struct erofs_inode *inode, erofs_off_t data_offset)
 		}
 
 		idx++->chunk = chunk;
-		blkaddr += erofs_blknr(sbi, len);
+		blkaddr += BLK_ROUND_UP(sbi, len);
 		data_offset += len;
 	}
 
diff --git a/lib/inode.c b/lib/inode.c
index 7ba6e84..e16e738 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1025,7 +1025,9 @@ static int erofs_prepare_inode_buffer(struct erofs_importer *im,
 	if (erofs_inode_need_48bit(inode)) {
 		if (!erofs_sb_has_48bit(sbi))
 			return -ENOSPC;
-		if (inode->inode_isize == sizeof(struct erofs_inode_compact) &&
+		/* Chunk indexes store their own high address bits. */
+		if (inode->datalayout != EROFS_INODE_CHUNK_BASED &&
+		    inode->inode_isize == sizeof(struct erofs_inode_compact) &&
 		    inode->i_nlink != 1) {
 			if (params->force_inodeversion == EROFS_FORCE_INODE_COMPACT) {
 				erofs_err("file %s cannot be in compact form",
diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..b421a24 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -1241,6 +1241,11 @@ new_inode:
 	ret = tarerofs_apply_xattrs(inode, &eh.xattrs);
 
 out:
+	/* The final headers and end markers count towards the device size. */
+	if (ret == 1 && tar->index_mode && sbi->extra_devices &&
+	    BLK_ROUND_UP(sbi, tar->offset) > UINT32_MAX)
+		erofs_sb_set_48bit(sbi);
+
 	if (eh.path != path)
 		free(eh.path);
 	free(eh.link);
-- 
2.54.0 (Apple Git-157)


