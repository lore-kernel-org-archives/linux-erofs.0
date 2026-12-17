Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754BE606A320
	for <linux-erofs@archiver.kernel.org>; Thu, 17 Dec 2026 00:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnW8hBhi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqX936K8qz2xjP;
	Thu, 17 Dec 2026 11:44:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797468247;
	cv=none; b=a3Py28X1hShkvY8H0lOSV2IIxno/fkQ7OPPBDxfY0v0DxuW+E102BGPxj0ngqpkBP9QQ5nJgSaJi2YAMr4MEOMaFQ3rKwE/ewKViZq9iNZfRdY4y7tYqQY/R9+LfnAGfaoIhIJQfmL60xw51QtnGwmtpr36HV60NExmcI6TB95/6cUuoYtIepiP6J6EZBvDgPboHUJEuvfbI7TEU74lrDPYAchRAZDHdgob+We8s8reo+d65TQUUCSJJx3JCo9NlTnC6Wu7bwKuJkkZNbWNmtufx9gzdDvfJcHw20XzVakT5ovyDeJ/8iSYpbSJpv7q1VX5Dd5lFSQQ6+2EP7+thCw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797468247; c=relaxed/relaxed;
	bh=Vipkq97WMnDKKGYkbjXJRABh/yAtDjNEkI5dZw+hwk4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VzfMmzqRuFOY7ZB2hJhKSMtp7HrD1pDK3FMDGE6JrGSIu3jqe/W0wrgBlEC+Pxk8Kd+RaI/dZrG61ddJ8iifUdSXcNN1/qbKjIA7/Yte3V1PtZMbBlg9TflNBKQh/nBSUFzBfSyeCP4SA46NToET9OdXDzRTjoNlWY/1l/yLRhP0JOdkv5Ry9xkcoR52WR2WFoHhL5Q//4c85bGyogMY7H2x4Z9VquChJWGPyMkwJFNFuImSZKvTt8tbCZCmi2M2sy8y+UfVM9d2uKGicuyDxBgd4mE8iP+ssohs2xAhDGep1tmkL/96u9FtLhlb5oKyqrbYgLkmbFQyMtbNNSt7tw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnW8hBhi; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=sjcobb2003@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnW8hBhi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=sjcobb2003@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqX923grZz2x99
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 11:44:06 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso106240f8f.0
        for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 16:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797468241; x=1798073041; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vipkq97WMnDKKGYkbjXJRABh/yAtDjNEkI5dZw+hwk4=;
        b=RnW8hBhi3V8UK5IIyhp4yQtifIAyqvd5VL5KFe82HyYGCJ7+S+jYuf99mU4lqqy1IR
         jjNzOtUg1wEg5BI8ZEQzml3eKex6DZ7WD0wYy6vTpozXJFdbBxJbfKw1wlySMgzRQa6d
         OJd+fpVoKsjNbhwwCEMsKYQ0dHYgI+5HeE40gvi392OmlJmgwPTHN/8LubczyaHoNEZ4
         WvM7OOieCXbB97Maua14tEEqNY72IAopPcsof7VFpeJPyh1YqzlX1eBJmbcnSLNbgURL
         gL5jkn7Iu0JDabsSAJwHrJpIfRvRObjx8geV4ltLyDTlsLaUKHw3albKu54MukuJ7dPH
         tiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468241; x=1798073041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vipkq97WMnDKKGYkbjXJRABh/yAtDjNEkI5dZw+hwk4=;
        b=hhaGXiUuI51oU9MZGG3jjWSG3FUHaw3v6v0+mQO1a+6YwQHqobcDec9FVRyTnLWo6n
         N28FmY3SSSYrcRV0UVDDi1/C2GrDYbVK8UIcEV55RqZfFH05rjHAc5gIm814FKtInE7e
         j9tIojB/1HrleMkmbdCdFJDhddzMRZsOMaHfU/8108Z3jcxLPPwdaOd6W8Z3LiXnjr3A
         boANT54YKSpUfGivIUUxiK9s0IgHKJDTjo2p24hCAnZom61p33X1aosZKYO2BgRqvYM+
         +TTX+gIRYC9eaJVHvzrl1ZGvkuLf6D+lZ2O+VX4F2X71Os93t21tJuvDn4uAbUGHDe0K
         iJyw==
X-Gm-Message-State: AB4q+uEu76XKQJR5y6Yd7PkiJXjGdImstC8MNeHhlZ3m19dPO62qeKIP
	GtNj/HSaEWe/opgCMmXwFKjYYOHFj/fIzJs5mljr6r2y5TIAQxPxO8cBcjgnbcdFJM4K6Q==
X-Gm-Gg: AZFdTZdUQa3r60bU9gQ94L8a0SD/FyDM37tg95xu6aGO1frWUZtj9sEvUSEZ6vDjzHl
	NT2daNTqS22/obtK4o1iFAMJK2ZIFuIJYa98vuwcJuc/xyXsnM8N4v5DenCEMl1xoxlEUlng/x6
	Fn5JIMLZXvBl9vv/ROB9CsfTWxt+7GeBFFtXiV/LmA4LQnkMDs9P7ubl0S56kN5EQUydNlbmBPI
	NM+ZUx/ND07tQL/7kr6821Bi+2dMIibgi8CwLDQIt92+WhbbVjXOzMao4TnK0UfKqMD58GFpDBg
	OAdVt1jZ1vrB7r1j02C3N/zmqucuUTSxngYFakFVK+5GIa7BhOejWGJNwqqZYODoNM5ef0KszqN
	UV39+k09sDaGS/pvz3di7FkFpnMdAkPwJKafTm72fRvhz2rmpl5MWuZegTNX2P8Zik+UzEsl+QT
	jjPzP+sCMKeWB3HeOs3sJmjqFg51JwUv/xyrBCipUvrnM4roaq+4rEb7cGkNr5YnSmrRu/29PgD
	XvjNDiyeMYITKin8sa4T5+/TfHpGx4hzRGXJAa/Sju+Jhpgx5yfQRZkFlLttvSVaJ6j7QYHubUi
	A9buLoQc/xff4PE/6yCXmSttZYMnZnNxIhxx9IzbxkCjwQ==
X-Received: by 2002:a5d:64c5:0:b0:4e1:e05c:c1fc with SMTP id ffacd0b85a97d-4ec1f679f68mr261136f8f.53.1797468241021;
        Wed, 16 Dec 2026 16:44:01 -0800 (PST)
Received: from slaptop ([2a0a:ef40:1678:ec01:d272:b656:1867:e70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm8779513f8f.58.2026.12.16.16.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:44:00 -0800 (PST)
From: Samuel Cobb <sjcobb2003@gmail.com>
To: linux-erofs@lists.ozlabs.org
Cc: Samuel Cobb <sjcobb2003@gmail.com>
Subject: [PATCH v2] erofs-utils: mkfs: apply selinux file-contexts to tar inputs
Date: Thu, 17 Dec 2026 00:43:56 +0000
Message-ID: <20261217004356.1043678-1-sjcobb2003@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261211154906.246731-1-sjcobb2003@gmail.com>
References: <20261211154906.246731-1-sjcobb2003@gmail.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provided is the updated patch outlining the recommended changes noted
in https://github.com/erofs/erofs-utils/issues/62.

These are sweeping changes and no longer have any relation to the
initial patch.

Signed-off-by: Samuel Cobb <sjcobb2003@gmail.com>
---
 include/erofs/tar.h   |  1 +
 include/erofs/xattr.h |  1 +
 lib/tar.c             | 49 +++++++++++++++++++++++++++++++++++++++++++
 lib/xattr.c           | 20 ++++++++++++++++++
 mkfs/main.c           |  6 ++++++
 5 files changed, 77 insertions(+)

diff --git a/include/erofs/tar.h b/include/erofs/tar.h
index cc1df17..1acd240 100644
--- a/include/erofs/tar.h
+++ b/include/erofs/tar.h
@@ -65,6 +65,7 @@ struct erofs_importer;
 void erofs_iostream_close(struct erofs_iostream *ios);
 int erofs_iostream_open(struct erofs_iostream *ios, int fd, int decoder);
 int tarerofs_parse_tar(struct erofs_importer *im, struct erofs_tarfile *tar);
+int tarerofs_apply_selabels(struct erofs_inode *root);
 
 #ifdef __cplusplus
 }
diff --git a/include/erofs/xattr.h b/include/erofs/xattr.h
index 802dfe5..9681018 100644
--- a/include/erofs/xattr.h
+++ b/include/erofs/xattr.h
@@ -34,6 +34,7 @@ ssize_t erofs_sys_lsetxattr(const char *path, const char *name,
 
 int erofs_xattr_init(struct erofs_sb_info *sbi);
 int erofs_scan_file_xattrs(struct erofs_inode *inode);
+int erofs_set_selabel_xattr(struct erofs_inode *root, const char *path);
 void erofs_inode_clear_xattrs(struct erofs_inode *inode);
 void erofs_inode_clear_digest(struct erofs_inode *inode);
 int erofs_prepare_xattr_ibody(struct erofs_inode *inode, bool noroom);
diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..867a437 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -1,5 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+ OR MIT
+#define _GNU_SOURCE
 #include <unistd.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <sys/stat.h>
@@ -688,6 +690,53 @@ void tarerofs_remove_inode(struct erofs_inode *inode)
 	--inode->i_parent->i_nlink;
 }
 
+#ifdef HAVE_LIBSELINUX
+static int tarerofs_set_selabels(struct erofs_inode *inode, const char *path)
+{
+        struct erofs_dentry *d;
+        int ret;
+
+        ret = erofs_set_selabel_xattr(inode, path);
+        
+        if (ret)
+                return ret;
+
+        if (!S_ISDIR(inode->i_mode))
+                return 0;
+
+        list_for_each_entry(d, &inode->i_subdirs, d_child){
+                char *subpath;
+
+                if(!d->inode || is_dot_dotdot(d->name))
+                        continue;
+
+                if(*path)
+                        ret = asprintf(&subpath, "%s/%s", path, d->name);
+                else
+                        ret = asprintf(&subpath, "%s", d->name);
+
+                if (ret < 0)
+                        return -ENOMEM;
+
+                ret = tarerofs_set_selabels(d->inode, subpath);
+
+                free(subpath);
+                if (ret)
+                        return ret;
+        }
+        return 0;
+}
+#endif
+
+int tarerofs_apply_selabels(struct erofs_inode *root)
+{
+#ifdef HAVE_LIBSELINUX
+        if(cfg.sehnd)
+                return tarerofs_set_selabels(root, "");
+#endif
+        return 0;
+}
+
 static int tarerofs_write_uncompressed_file(struct erofs_inode *inode,
 					    struct erofs_tarfile *tar)
 {
diff --git a/lib/xattr.c b/lib/xattr.c
index ab0b664..f48aa51 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -706,6 +706,26 @@ static int erofs_droid_xattr_set_caps(struct erofs_inode *inode)
 }
 #endif
 
+int erofs_set_selabel_xattr(struct erofs_inode *inode, const char *path)
+{
+#ifdef HAVE_LIBSELINUX
+        struct erofs_xattritem *item;
+        
+        if(!cfg.sehnd)
+                return 0;
+
+        erofs_removexattr(inode, XATTR_NAME_SECURITY_SELINUX);
+        item = erofs_get_selabel_xattr(inode->sbi, path, inode->i_mode);
+        if(IS_ERR(item))
+                return PTR_ERR(item);
+        if(!item)
+                return 0;
+        return erofs_inode_xattr_add(&inode->i_xattrs, item);
+#else
+        return 0;
+#endif
+}
+
 int erofs_scan_file_xattrs(struct erofs_inode *inode)
 {
 	int ret;
diff --git a/mkfs/main.c b/mkfs/main.c
index df696ec..ebffb0e 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -2145,6 +2145,12 @@ int main(int argc, char **argv)
 		}
 	}
 
+        if (source_mode == EROFS_MKFS_SOURCE_TAR) {
+                err = tarerofs_apply_selabels(root);
+                if(err)
+                        goto exit;
+        }
+
 	err = erofs_importer_load_tree(&importer, manifest_file ||
 				       source_mode != EROFS_MKFS_SOURCE_LOCALDIR,
 				       incremental_mode);
-- 
2.51.2


