Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938ED606A31F
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 17:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NBxLkW0Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjBqG5s0rz2xGr;
	Mon, 07 Dec 2026 04:21:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1345"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796577706;
	cv=none; b=Bw5zGYWzJpRTOuljdVIaCJ+bXWdfg1IdRn7XjqfsC0H7yvuJm7WjQ4Xgxrsut6R68R43BqZrC58535X994+en8fVEC3HvMbGPm3M5hRqns5BA/6LcZjGEPVjQSJP0ChLMTU9jF/cmIcPUEgbFpbcExR1lxdKVDymlcu8x2C3NddOCA36NgOlonPOkUO3oh2DGbDaK+QIQeBbh9wkWWUqqY00/huXQoCb5XN9r08fmULhIKO86E6rrO3T49ZWrSRwhSC/Eo+MIUZf3Axs0QYF8ZiQnIMD6GhoOGCPbMFsHPmJYdjiw/Qf2nJpOanH4oXg2lefMKkcBOa7pyp4jj3v4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796577706; c=relaxed/relaxed;
	bh=m5sKko1gQ5kNbmQ9jgzv4tKqXbVpDIvI+qrbov+mPFI=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=CKGNcdq2xJRAcipJpTh+1NVzHFzULWvZX7vinRIoQ5Go8uP0uYSCJcklvNbgsLHhs2No+gX1PSMnCwYJ7RIKfTz53+eUocyj62YDvDun/BkSGb/e3ih2UdWkvTd37fgfDVE3vcCEFAnjYDykzhOp9NU7yqSR658kto9Co2ooD0nRTcIxhRj54hkDxLh1jyrP9lrQq67SZ+J/1Bkyk9Umz1VEqD8xnogNPzwS6WYm/QlroQWxTdaQyh4vWLROnOTygZMr5VbLK587WYDHIVV8D5iRvcm+JdAAcKsbUmhXsfEsC/lvAroy2+Q6kSgrg+jUG0n2/uagrolJ8vmS8dhrPQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NBxLkW0Q; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1345; helo=mail-dy1-x1345.google.com; envelope-from=3pjkvawckc40z85xv89x55x2v.t532z4be-v85w92z9a9.5g2rs9.58x@flex--irogers.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NBxLkW0Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--irogers.bounces.google.com (client-ip=2607:f8b0:4864:20::1345; helo=mail-dy1-x1345.google.com; envelope-from=3pjkvawckc40z85xv89x55x2v.t532z4be-v85w92z9a9.5g2rs9.58x@flex--irogers.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1345.google.com (mail-dy1-x1345.google.com [IPv6:2607:f8b0:4864:20::1345])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjBqD4FQlz2xGF
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 04:21:43 +1100 (AEDT)
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3286052eec.0
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 09:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577701; x=1797182501; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5sKko1gQ5kNbmQ9jgzv4tKqXbVpDIvI+qrbov+mPFI=;
        b=NBxLkW0Q46Q2dfJ7YMLp5tobhdbfzDedofgUiFuhhs11PJowuXbRAAAXtUTOJULH/m
         DTOQGS9wwSXIiXt53EKPC/YM1DO6Nd2UPum/Mh/gEDne+Wgw55dAV6OpDONwNpC506Tf
         otkNIJrytZlpg3Th3ejC3zoTVETgfV7efVViTBiMJKwVJpLsB0ct6zHoi14FJTI2Q7fO
         fczTAdC3I6zXAXe6vqWUlKxKu3D9g1eGHP3eJZg9s7HYu5jjBeipjbaBLOl6Nt2FZMBe
         QUs/Os3pjiREsoFKYJsyO+ebxrJ9nSG/EJTQyYs9KYq93MimOAjHd40qn2gK3+dpl4eq
         bWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577701; x=1797182501;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5sKko1gQ5kNbmQ9jgzv4tKqXbVpDIvI+qrbov+mPFI=;
        b=SNJNu/HAHevbac0N9IW7Jomb0PP95GElVnbwnX+KvUtsqtFdTpEF1cUGwiCsZglJc3
         ozr3mPoeKgtgq9RUSd0yYsRIC2AWKKOlDeXFZDYy9xIecI69s53LV4GKEwgv1GPWEcK1
         DmH+l4JqMBKuY69BSyEK24sAgJrL24K+M9+gvTLO7P9BFIWQaHAS1/L0AWT/GcNyer5I
         FXACNHX2akgGgOhUZYMZDFVcciDb4pHDjUBGhYLEzZ8747suqyf9xkStQw4y30NSGj+b
         2NsbAUifsQ3DdSEyxuVl1gbqSKrGjHdsuDJDau+dHPPZMYTEFl+8bNAW3MF//sgmcpNm
         1kDQ==
X-Forwarded-Encrypted: i=1; AL+hErFds75PdJln1yQpxcw5Ofa9by9+5pBECpxXg0JZjYRZ/J4Xy4SWE7hosKAGHCX2lnpstoIvRS4hDJJdQQ==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEvePD14afRYHHzh4aiyayLDako3Kj4tctK7HVLkPvIZYCzQVfA
	9QtQZp6l28j/vTUxaOi8GG3HJtiMIXRMv/LSM4c5t6OvgFMIc9p9+7M3r48swk+gn5ZH/M8pAXy
	eb8Nx+LWxOg==
X-Received: from dyblf37.prod.google.com ([2002:a05:7301:a25:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:78a:b0:36f:4981:da16
 with SMTP id 5a478bee46e88-387521884cdmr7856533eec.25.1796577700227; Sun, 06
 Dec 2026 09:21:40 -0800 (PST)
Date: Sun,  6 Dec 2026 09:21:36 -0800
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
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172136.3909231-1-irogers@google.com>
Subject: [PATCH] erofs: sysfs: Dynamically allocate erofs_root and erofs_feat
From: Ian Rogers <irogers@google.com>
To: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>, 
	Sandeep Dhavale <dhavale@google.com>, Hongbo Li <hongbohbli@tencent.com>, 
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs_root and erofs_feat are static kset/kobject instances in tristate
module erofs whose kobj_types lacked .release callbacks. When unloading
the erofs module (or failing erofs_init_sysfs()) with
CONFIG_DEBUG_KOBJECT_RELEASE=y, kobject_delayed_cleanup() can run after
the module has been unmapped. Even with module-resident release
callbacks waiting on a completion, free_module() only calls
synchronize_rcu() and does not wait for a preempted kworker to finish
returning from module text.

Allocate erofs_root via kset_create_and_add() and erofs_feat via
kobject_create_and_add() with kobj_attribute-based sysfs groups so both
use the built-in release callbacks in lib/kobject.c, and remove
erofs_feat synchronously via kobject_del() before putting it so no
module show/store callbacks can execute after erofs_exit_sysfs(). This
also avoids running erofs_attr_show()/erofs_attr_store()'s container_of()
into struct erofs_sb_info on non-superblock kobjects.

Fixes: 168e9a76200c ("erofs: add sysfs interface")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 fs/erofs/sysfs.c | 133 ++++++++++++++++++++++++-----------------------
 1 file changed, 69 insertions(+), 64 deletions(-)

diff --git a/fs/erofs/sysfs.c b/fs/erofs/sysfs.c
index 3654a945b299..d1bcae3b8de9 100644
--- a/fs/erofs/sysfs.c
+++ b/fs/erofs/sysfs.c
@@ -10,11 +10,9 @@
 #include "compress.h"
 
 enum {
-	attr_feature,
 	attr_drop_caches,
 	attr_pointer_ui,
 	attr_pointer_bool,
-	attr_accel,
 };
 
 enum {
@@ -34,7 +32,16 @@ static struct erofs_attr erofs_attr_##_name = {				\
 	.attr_id = attr_##_id,						\
 }
 #define EROFS_ATTR_FUNC(_name, _mode)	EROFS_ATTR(_name, _mode, _name)
-#define EROFS_ATTR_FEATURE(_name)	EROFS_ATTR(_name, 0444, feature)
+
+static ssize_t erofs_feat_show(struct kobject *kobj,
+			       struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "supported\n");
+}
+
+#define EROFS_ATTR_FEATURE(_name)					\
+static struct kobj_attribute erofs_attr_##_name =			\
+	__ATTR(_name, 0444, erofs_feat_show, NULL)
 
 #define EROFS_ATTR_OFFSET(_name, _mode, _id, _struct)	\
 static struct erofs_attr erofs_attr_##_name = {			\
@@ -63,7 +70,31 @@ EROFS_ATTR_RW_UI(sync_decompress, erofs_sb_info);
 EROFS_ATTR_FUNC(drop_caches, 0200);
 #endif
 #ifdef CONFIG_EROFS_FS_ZIP_ACCEL
-EROFS_ATTR_FUNC(accel, 0644);
+static ssize_t accel_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	return z_erofs_crypto_show_engines(buf, PAGE_SIZE, '\n');
+}
+
+static ssize_t accel_store(struct kobject *kobj, struct kobj_attribute *attr,
+			   const char *buf, size_t len)
+{
+	unsigned long t;
+	int ret;
+
+	buf = skip_spaces(buf);
+	z_erofs_crypto_disable_all_engines();
+	while (*buf) {
+		t = strcspn(buf, "\n");
+		ret = z_erofs_crypto_enable_engine(buf, t);
+		if (ret < 0)
+			return ret;
+		buf += buf[t] != '\0' ? t + 1 : t;
+	}
+	return len;
+}
+
+static struct kobj_attribute erofs_attr_accel = __ATTR_RW(accel);
 #endif
 EROFS_ATTR_RW_UI(dir_ra_bytes, erofs_sb_info);
 
@@ -135,8 +166,6 @@ static ssize_t erofs_attr_show(struct kobject *kobj,
 	unsigned char *ptr = __struct_ptr(sbi, a->struct_type, a->offset);
 
 	switch (a->attr_id) {
-	case attr_feature:
-		return sysfs_emit(buf, "supported\n");
 	case attr_pointer_ui:
 		if (!ptr)
 			return 0;
@@ -145,8 +174,6 @@ static ssize_t erofs_attr_show(struct kobject *kobj,
 		if (!ptr)
 			return 0;
 		return sysfs_emit(buf, "%d\n", *(bool *)ptr);
-	case attr_accel:
-		return z_erofs_crypto_show_engines(buf, PAGE_SIZE, '\n');
 	}
 	return 0;
 }
@@ -199,19 +226,6 @@ static ssize_t erofs_attr_store(struct kobject *kobj, struct attribute *attr,
 		if (t & 1)
 			invalidate_mapping_pages(MNGD_MAPPING(sbi), 0, -1);
 		return len;
-#endif
-#ifdef CONFIG_EROFS_FS_ZIP_ACCEL
-	case attr_accel:
-		buf = skip_spaces(buf);
-		z_erofs_crypto_disable_all_engines();
-		while (*buf) {
-			t = strcspn(buf, "\n");
-			ret = z_erofs_crypto_enable_engine(buf, t);
-			if (ret < 0)
-				return ret;
-			buf += buf[t] != '\0' ? t + 1 : t;
-		}
-		return len;
 #endif
 	}
 	return 0;
@@ -235,44 +249,15 @@ static const struct kobj_type erofs_sb_ktype = {
 	.release	= erofs_sb_release,
 };
 
-static const struct kobj_type erofs_ktype = {
-	.default_groups = erofs_groups,
-	.sysfs_ops	= &erofs_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): erofs_root is
-	 * a static struct kset in tristate module erofs, and erofs_exit_sysfs()
-	 * calls kset_unregister(); unloading the module unmaps the static
-	 * storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kset erofs_root = {
-	.kobj	= {.ktype = &erofs_ktype},
-};
-
-static const struct kobj_type erofs_feat_ktype = {
-	.default_groups = erofs_feat_groups,
-	.sysfs_ops	= &erofs_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): erofs_feat is
-	 * a static struct kobject in tristate module erofs, and
-	 * erofs_exit_sysfs() calls kobject_put(); unloading the module unmaps
-	 * the static storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kobject erofs_feat = {
-	.kset	= &erofs_root,
-};
+static struct kset *erofs_root;
+static struct kobject *erofs_feat;
 
 int erofs_register_sysfs(struct super_block *sb)
 {
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	int err;
 
-	sbi->s_kobj.kset = &erofs_root;
+	sbi->s_kobj.kset = erofs_root;
 	init_completion(&sbi->s_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_kobj, &erofs_sb_ktype, NULL, "%s",
 				   sb->s_sysfs_name);
@@ -296,23 +281,43 @@ void erofs_unregister_sysfs(struct super_block *sb)
 
 void erofs_exit_sysfs(void)
 {
-	kobject_put(&erofs_feat);
-	kset_unregister(&erofs_root);
+	kobject_del(erofs_feat);
+	kobject_put(erofs_feat);
+	erofs_feat = NULL;
+	kset_unregister(erofs_root);
+	erofs_root = NULL;
 }
 
 int __init erofs_init_sysfs(void)
 {
 	int ret;
 
-	kobject_set_name(&erofs_root.kobj, "erofs");
-	erofs_root.kobj.parent = fs_kobj;
-	ret = kset_register(&erofs_root);
-	if (!ret) {
-		ret = kobject_init_and_add(&erofs_feat, &erofs_feat_ktype,
-					   NULL, "features");
-		if (!ret)
-			return 0;
-		erofs_exit_sysfs();
+	erofs_root = kset_create_and_add("erofs", NULL, fs_kobj);
+	if (!erofs_root)
+		return -ENOMEM;
+
+	ret = sysfs_create_groups(&erofs_root->kobj, erofs_groups);
+	if (ret)
+		goto err_root;
+
+	erofs_feat = kobject_create_and_add("features", &erofs_root->kobj);
+	if (!erofs_feat) {
+		ret = -ENOMEM;
+		goto err_root;
 	}
+
+	ret = sysfs_create_groups(erofs_feat, erofs_feat_groups);
+	if (ret)
+		goto err_feat;
+
+	return 0;
+
+err_feat:
+	kobject_del(erofs_feat);
+	kobject_put(erofs_feat);
+	erofs_feat = NULL;
+err_root:
+	kset_unregister(erofs_root);
+	erofs_root = NULL;
 	return ret;
 }

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
-- 
2.56.1.915.g69d5ec7298-goog


