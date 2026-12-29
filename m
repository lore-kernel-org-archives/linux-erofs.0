Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C00606A68A
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 13:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iFbwskUW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzDMT6SLxz309N;
	Wed, 30 Dec 2026 00:19:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::446"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798550389;
	cv=none; b=C/3U5ifcve5OKmBiuGOV30m7a9oHxkMcn7SGc8Ulk0pwNLaJORZsDF6gbbHwHENlzjsNoakh3/OyHrhBEN999jqi8EeJk04Yx+DWXi8/8B1q0KlfTlxUWEBj35lzTjdpG3Q7So0mMqqBTKP+d7Wfj8TP9cUF/5gxaM0lisYwVSSVr8knU9S1AEj3cIoYnpvbk0zOB7vBPPtpKnSHRd0cX+XPXoTIjfigOvYCsv0hJ2n4i74KB5Vr+Rl02GfmG/BofukLVoH5BPvyDbxE58Ub+5mBPvJDbLQ0PiaSu4AEcJv17RMHflCvFIDSItyCdhpGiZcon1g1o/iZ40FPdy9Sqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798550389; c=relaxed/relaxed;
	bh=82bIrZ8vtAnYx36A4QqZzrS1o95RKyKjSLN17XTAHAA=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=Twj7AaOke50zb1pGXVUUTM0hNVdMEbXwW8ikKxhPF25i0yNgmXMubZQQrTfDyTizM6Arxyhuw1XCJ+vVGAy3SO4vxwuQnuX1VARyI+c1UF8udViA90GOX/vGLdRAIJOYBuxzguYhfhXVmwHUoSGymarXOQVAUqXJFenNAR/oLVrnSsALfUqoN1WcvQROvScEFMJQI6SNEECuKCalm91q7xYeztk6cXcqpQQYqPumEjCpRSlR+nCr3awRk8GXBE6SKMD0KVR5daYh1Sj2owRHbdPGFcvDkdBgI+sh3WQVKO2ucbU/PDEJ2OAZm+LA3fOeuwqTJ2mLiRWKeX8zech5qg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iFbwskUW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::446; helo=mail-pf1-x446.google.com; envelope-from=3clmzawckcwcqlvunprnvvnsl.jvtspu14-lyvmzspz0z.v6shiz.vyn@flex--jeongik.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jeongik.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iFbwskUW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jeongik.bounces.google.com (client-ip=2607:f8b0:4864:20::446; helo=mail-pf1-x446.google.com; envelope-from=3clmzawckcwcqlvunprnvvnsl.jvtspu14-lyvmzspz0z.v6shiz.vyn@flex--jeongik.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x446.google.com (mail-pf1-x446.google.com [IPv6:2607:f8b0:4864:20::446])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzDMS21msz2ySV
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 00:19:47 +1100 (AEDT)
Received: by mail-pf1-x446.google.com with SMTP id d2e1a72fcca58-8f24b84d7f3so4590523b3a.1
        for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 05:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798550385; x=1799155185; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=82bIrZ8vtAnYx36A4QqZzrS1o95RKyKjSLN17XTAHAA=;
        b=iFbwskUWnFZd+u1h9ZojJ+M31ZhNVdIrmjFoksjfxmgjzXqwQCfwy/w7SREOoMxOgH
         sD7f7F0MuvSXHD/wQkBoy287pvJbmQRKkMKHj+CURy1g1dSletKEXH9y3AtDeObqfsls
         yOJlP95bmbXL3BSXkiXC21+UgZdam7lrZxMAttSbls+5NPNffqF2C1o+h7CBG1YTzIbm
         sN0tAeswIprHywO7/XrUk1DK//c3Mi/Ijx/c7GxNX4IrOfUmQRxTCpAkOA3IPnCsachZ
         OphcUbdFbv3ReQm5GPsZpsmkNMQkaXSiTMtgv/olksAeAeoa4YFC0sAWXUVYVdWHelts
         AErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550385; x=1799155185;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82bIrZ8vtAnYx36A4QqZzrS1o95RKyKjSLN17XTAHAA=;
        b=y2d0a6CLTkwcCEDW5wLJIA/cbk/ur2eqAX4xgJ/3QamRKtY5ZHb+IardUIayS4LmV3
         BcL3SQ2NAeofTPjgxYLyv+PAmjNUfW0DqV9WtLIP+iuhnrSJ1qWm5mruuqbtSmr9apFj
         +sHjov4qVssZnfd7ctgA1nFX/qONZx6t9T6NOObyQbUeCB+oZ7TDC10ruYKGgbeIlRhN
         UGtfFoPdVbpU4rrnFbMSP04bQNXQEPj4bWOBC/QTqUILU9M8+5O8fA7w8+AaVwWwQ41g
         VpDMOzzsQBCD7RY9iAHDVD2Z+uR4S0a9aMhKn1IXnU/1KPVHassXuYw0I7H4yw+10J5c
         ZWWw==
X-Gm-Message-State: AB4q+uFiNEIyRwyYxcycJ2XVR0AFoJnFktv7XHZrh47ESEPvfRlc5wD2
	/fQvGmhhwrzHv2aTk0RYrMZt3WLJ6B+3shOVm7goGqgwLrPvCatV2kwpPJtGf4A+56GLjzY7I8j
	1hhcJreKYuA==
X-Received: from pfmu16.prod.google.com ([2002:aa7:8390:0:b0:8a0:ecf:f0fa])
 (user=jeongik job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:3d0a:b0:8f2:25de:7884
 with SMTP id d2e1a72fcca58-8f274e2677dmr19331701b3a.54.1798550384812; Tue, 29
 Dec 2026 05:19:44 -0800 (PST)
Date: Tue, 29 Dec 2026 13:19:28 +0000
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
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229131928.1355570-1-jeongik@google.com>
Subject: [PATCH] AOSP: erofs-utils: mkfs: support permitted-only file capabilities
From: Jeongik Cha <jeongik@google.com>
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org, Sandeep Dhavale <dhavale@google.com>, 
	Jeongik Cha <jeongik@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A file capability without VFS_CAP_FLAGS_EFFECTIVE lets callers whose
bounding set lacks the capability still execve the binary instead of
failing with EPERM, while callers that have the capability in their
bounding set receive it in their permitted set and can raise it
explicitly when needed.

When building Android images with a canned fs_config file, read
capabilities_permitted_only via the new get_canned_fs_config() helper
in Android libcutils (<private/canned_fs_config.h>) when
HAVE_GET_CANNED_FS_CONFIG is defined, and omit VFS_CAP_FLAGS_EFFECTIVE
from the security.capability vfs_cap_data header when true:

    #define HAVE_GET_CANNED_FS_CONFIG 1

    struct canned_fs_config_entry {
        unsigned uid;
        unsigned gid;
        unsigned mode;
        uint64_t capabilities;
        bool capabilities_permitted_only;
    };

    bool get_canned_fs_config(const char* path,
                              struct canned_fs_config_entry* entry);

Keep the HAVE_GET_CANNED_FS_CONFIG guard so erofs-utils remains
buildable against older Android libcutils headers.

Behavior change: when HAVE_GET_CANNED_FS_CONFIG is defined and a path
is missing from the canned fs_config, erofs_droid_inode_fsconfig() now
logs an error via erofs_err() and returns -ENOENT instead of aborting
inside libcutils's legacy canned_fs_config().

Assisted-by: Gemini
Signed-off-by: Jeongik Cha <jeongik@google.com>
---
Note: The companion Android libcutils change adding get_canned_fs_config()
and HAVE_GET_CANNED_FS_CONFIG is currently under review. I will follow up
once it lands (or resend a v2 if the header interface changes).

 include/erofs/internal.h |  1 +
 lib/inode.c              | 29 +++++++++++++++++++++++++----
 lib/xattr.c              |  4 +++-
 3 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/include/erofs/internal.h b/include/erofs/internal.h
index 87c7b9a..60c791a 100644
--- a/include/erofs/internal.h
+++ b/include/erofs/internal.h
@@ -310,6 +310,7 @@ struct erofs_inode {
 
 #ifdef WITH_ANDROID
 	uint64_t capabilities;
+	bool capabilities_permitted_only;
 #endif
 };
 
diff --git a/lib/inode.c b/lib/inode.c
index 9c20fc9..54a825f 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1287,6 +1287,7 @@ int erofs_droid_inode_fsconfig(struct erofs_inode *inode,
 	char *decorated = NULL;
 
 	inode->capabilities = 0;
+	inode->capabilities_permitted_only = false;
 	if (!cfg.fs_config_file && !cfg.mount_point)
 		return 0;
 	/* avoid loading special inodes */
@@ -1304,17 +1305,37 @@ int erofs_droid_inode_fsconfig(struct erofs_inode *inode,
 		fspath = decorated;
 	}
 
-	if (cfg.fs_config_file)
+	if (cfg.fs_config_file) {
+#ifdef HAVE_GET_CANNED_FS_CONFIG
+		struct canned_fs_config_entry entry;
+
+		if (!get_canned_fs_config(fspath, &entry)) {
+			erofs_err("failed to find \"%s\" in canned fs_config",
+				  fspath);
+			free(decorated);
+			return -ENOENT;
+		}
+		uid = entry.uid;
+		gid = entry.gid;
+		mode = entry.mode;
+		inode->capabilities = entry.capabilities;
+		inode->capabilities_permitted_only =
+			entry.capabilities_permitted_only;
+#else
 		canned_fs_config(fspath, S_ISDIR(st->st_mode),
 				 cfg.target_out_path,
 				 &uid, &gid, &mode, &inode->capabilities);
-	else
+#endif
+	} else {
 		fs_config(fspath, S_ISDIR(st->st_mode),
 			  cfg.target_out_path,
 			  &uid, &gid, &mode, &inode->capabilities);
+	}
 
-	erofs_dbg("/%s -> mode = 0x%x, uid = 0x%x, gid = 0x%x, capabilities = 0x%" PRIx64,
-		  fspath, mode, uid, gid, inode->capabilities);
+	erofs_dbg("/%s -> mode = 0x%x, uid = 0x%x, gid = 0x%x, "
+		  "capabilities = 0x%" PRIx64 " (permitted_only=%d)",
+		  fspath, mode, uid, gid, inode->capabilities,
+		  inode->capabilities_permitted_only);
 
 	if (decorated)
 		free(decorated);
diff --git a/lib/xattr.c b/lib/xattr.c
index 61b8d08..7372c88 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -684,7 +684,9 @@ static int erofs_droid_xattr_set_caps(struct erofs_inode *inode)
 		return -ENOMEM;
 
 	sprintf(kvbuf, "%s", XATTR_NAME_SECURITY_CAPABILITY);
-	caps.magic_etc = VFS_CAP_REVISION_2 | VFS_CAP_FLAGS_EFFECTIVE;
+	caps.magic_etc = VFS_CAP_REVISION_2;
+	if (!inode->capabilities_permitted_only)
+		caps.magic_etc |= VFS_CAP_FLAGS_EFFECTIVE;
 	caps.data[0].permitted = (u32) capabilities;
 	caps.data[0].inheritable = 0;
 	caps.data[1].permitted = (u32) (capabilities >> 32);

base-commit: 164478c7793ddf69ed300f5923bc142beb665848
-- 
2.98.0.rc2.307.g244b56dba8-goog


