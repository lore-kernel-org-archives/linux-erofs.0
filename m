Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5691606A31D
	for <linux-erofs@archiver.kernel.org>; Fri, 11 Dec 2026 15:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTXS8dJC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmDXT2myNz2y2f;
	Sat, 12 Dec 2026 02:49:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797004169;
	cv=none; b=DUvyoUy05TGeCdAYcPnyb97YuEZQhexVD84LVxQea3z/C2gxnL8y1lPXAmdun9o47/w/cYyY/CflFwyBI7a6I54mmVNAu/Bv4KWUxOVvjOC9CJI8C8QURj2tii1Dq3IhEZICip+qXe2Gr8F6Ej/S+Ozi7Zuxsv3rIleXOtKXeLkQO2JNv5OELYIC2u1D0kZKtHObCqEADs+5t2Q5VlIVrj04EouzrDer94/R9WxAsrye5dgSOpZtHLEqckg8DfPPVXZ2H6DMnMdmbFvSL651XtFeDaJlTMQk/j3zd6ZxJiX8qq4kDefrJaSaf8b4pezC2mou0QZ9Sa6HFOlihc7EuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797004169; c=relaxed/relaxed;
	bh=oaeyynRXI2uKfiAekvMGc0FlBndiVzFKmL+6I7JutqM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Sndw/yS319gvPS+r/mFvGIq2CKW5MDr/KFGoPbyVRZkP74ODHAqA18noPtgENPS+W3P5aEBsMb9/ehlLgeX7s5Ezuaa3taqc9sNkzt7rOX+Ve+pWS1b0j/RyuJhzJn5lAfzEE7hcq/LVWG3bmY9leGiMaSNWr2EVu79E19YveoWtenVNGN2m30voVnTq1mLlYn55xRHGRaqg1VV5W23vRIlVIHhGMbxpQ+ylR0RGoyW8FZJoCJfR1n1THqvlCbRiNjTVaBpjs8xBfAAPvrxUnGx+5VCkaJdUd7Ls7s5Ek5Xf3WzpXqJ7kIUwXv9kPiIaM+Ub+gAWtTa8tOLa6svVew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTXS8dJC; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com; envelope-from=sjcobb2003@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTXS8dJC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com; envelope-from=sjcobb2003@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com [IPv6:2a00:1450:4864:20::332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmDXS1Qpbz2xjQ
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 02:49:27 +1100 (AEDT)
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso4659245e9.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 07:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004163; x=1797608963; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaeyynRXI2uKfiAekvMGc0FlBndiVzFKmL+6I7JutqM=;
        b=fTXS8dJC0ij1Cw7R5a9hVBknwFPfKndlZOeDZY2uuIotc7wYb0Zf8yAULRAoR5Slma
         dKv0CWvUDiZQ4RWxSczOml9OcpPNSD+BRfM1+IyYG80/bVlpgFjOmpJ2hM+j/bZ1UuVI
         thDsBHDe7Tiw2W7SQrgbslAq2w3iedRsCdg/LWqqGDyLEPtioZTnvb17Ad5ptrzmHWEo
         zZmzFEvpTmo0Uw4enNphKkgVcXJkEpPEM0w0YBR9eHQo2JzPBzwzkb/NLcOy+RCbeFJz
         WoTzXBFNpbgxaYPGtn6UFJPzix7Y9Mk8BKaSInUg7LqyzSf4qzespPXz1RWTfNZQ1Q5I
         I9/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004163; x=1797608963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaeyynRXI2uKfiAekvMGc0FlBndiVzFKmL+6I7JutqM=;
        b=Z8tzT9BeCWzvnsei/ovr4eaRgeJ2NCA5IfRM9f/m1AfiehbxPCM8GiAdOiQHrbJcP0
         RXGlgNXKzaBocnpUiyG/Fz/vkTPiMwhgtK0RTb5pGoX19TDBm0BoNAIV7b37+MP3/Vww
         MPBjicd/8HX8TRQvoGAWWVa0VzQNG3SJbfok9OORm7LkAxEFVadMNVNpt53WCsE7PVae
         4vdRvZf5+wZNkoy77mYGJMZyHgK98+EK8KKB6bkvCnE5+876BQXjNa8MNPxdvwBwbr0J
         BwDfCSjvx4z8y19hfX7huH//Q2IZve8gJHxg76o+VRmUp8Gik+cIA/EhEuBH+tJrtcQh
         S4TA==
X-Gm-Message-State: APuU4Z9+lgh9vBYl2fmRYYcaaG95VwNyRSgm+1g4P+wZEqOGz876ESwe
	DfUzNF06GSVlvwOZFyzmjUdsIpGFE7QrP67ZV5q5nPcdwtiPxbLpRrvBzn+k+mdJ
X-Gm-Gg: AZFdTZeSDlyGBGCM3tixjtaZ0gBpJ53zTU1Q8LTD5M6mhuctxtFpLGega+UodQNcCSI
	MfREQdo+/q95xsrXwOe1I5xT79W8Nwx2npWleHyzPT4XyF/xvauLWOE8/eqso/Hd2NBpMxojXQ1
	jihCPuJgRq+xeJifM5QtMRRQjXtU90n+17dC3BkeKzRt1NlZx6rWUJ3xGnzff8FMqYUjfuSsGQg
	/znZdprXXGxvF61ewpwdFpED9KZYsJjTWEVMgYkNrBJGmVshh8Jc6+bptKw79UJj25W3va+revw
	YnITTEEga0MqQd3A19neZUbRt+cIeQ0+pdPIfGJYoqO/Zi+sRTw/Zq9TGDlZBEYZp26vWBxJjhk
	GDLAdobFNvvRuymuknUozLw6qk8VWEjJDQ0anRSQaZdCUBhlSme4afYp7nZLnY9zSlDrZt2E0o7
	dUT7CkKIVqhmQMz1zyaz7bW/H2FC7ClwXPjCHP9MBQHwBr9QGloROi9dzZVfPfZP11K7yWImwS6
	v1rXiEq22O9UrdDbDN7rnRt8IvJu5C2OBR1TYb7M89d4+0WgKxm9lKfUB+6jWluf5f0HgwHhjCC
	xK8DK+39Yn8DbGVKml+SKDTt
X-Received: by 2002:a05:600c:c16e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc2c7a9cd1mr38183115e9.2.1797004163134;
        Fri, 11 Dec 2026 07:49:23 -0800 (PST)
Received: from slaptop ([148.252.164.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm57019955e9.0.2026.12.11.07.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:49:22 -0800 (PST)
From: Samuel Cobb <sjcobb2003@gmail.com>
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org,
	sjcobb2003@gmail.com
Subject: [PATCH] erofs-utils: mkfs: apply selinux file-contexts to tar inputs
Date: Fri, 11 Dec 2026 15:47:35 +0000
Message-ID: <20261211154906.246731-1-sjcobb2003@gmail.com>
X-Mailer: git-send-email 2.51.2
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch provided as mentioned on the github issue: 
https://github.com/erofs/erofs-utils/issues/62

Currently, one is unable to create an erofs image labeled with selinux
metadata when using a tar input. For my use-case, this is used to add
SCHILY trusted attributes in a build environment when CAP_SYS_ADMIN is
not present, therefore deferring this requirement until the image is
mounted. This implementation replaces any existing security.selinux
xattrs that may be present in favour of the ones provided in
--file-contexts. Behaviour without --file-contexts is unchanged.

Signed-off-by: Samuel Cobb <sjcobb2003@gmail.com>
---
 include/erofs/xattr.h |  1 +
 lib/tar.c             |  4 ++++
 lib/xattr.c           | 19 +++++++++++++++++++
 3 files changed, 24 insertions(+)

diff --git a/include/erofs/xattr.h b/include/erofs/xattr.h
index 802dfe5..df27f07 100644
--- a/include/erofs/xattr.h
+++ b/include/erofs/xattr.h
@@ -60,6 +60,7 @@ int erofs_set_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type,
 			const void *value, size_t size);
 void erofs_clear_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type);
 bool erofs_has_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type);
+int erofs_set_selabel_xattr(struct erofs_inode *inode);
 int erofs_read_xattrs_from_disk(struct erofs_inode *inode);
 
 bool erofs_xattr_prefix_matches(const char *key, unsigned int *index,
diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..d764377 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -1239,6 +1239,10 @@ new_inode:
 		goto out;
 
 	ret = tarerofs_apply_xattrs(inode, &eh.xattrs);
+        if (ret)
+                goto out;
+
+        ret = erofs_set_selabel_xattr(inode);
 
 out:
 	if (eh.path != path)
diff --git a/lib/xattr.c b/lib/xattr.c
index ab0b664..df47b55 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -663,6 +663,25 @@ bool erofs_has_ovl_xattr(struct erofs_inode *inode, enum erofs_ovl_xattr type)
 	return erofs_getxattr(inode, erofs_ovl_xattr_names[type], NULL, 0) >= 0;
 }
 
+int erofs_set_selabel_xattr(struct erofs_inode *inode)
+{
+#ifdef HAVE_LIBSELINUX
+        struct erofs_xattritem *item;
+
+	item = erofs_get_selabel_xattr(inode->sbi, inode->i_srcpath,
+				       inode->i_mode);
+	if (IS_ERR(item))
+		return PTR_ERR(item);
+	if (!item)
+		return 0;
+
+	erofs_removexattr(inode, XATTR_NAME_SECURITY_SELINUX);
+	return erofs_inode_xattr_add(&inode->i_xattrs, item);
+#else
+        return 0;
+#endif
+}
+
 #ifdef WITH_ANDROID
 static int erofs_droid_xattr_set_caps(struct erofs_inode *inode)
 {
-- 
2.51.2


