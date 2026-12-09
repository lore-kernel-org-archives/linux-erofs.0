Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A42D606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBEC1Kqa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Yp0tDjz2xlq;
	Thu, 10 Dec 2026 08:01:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850110;
	cv=none; b=JrSiUK9AbgMWYzS5bw2W3yYJUKBbB0ypV14mFEsHATqC51agLubhy8bLyrZPt6TsmxVJVdTuFz7FHnyVvKyVqeUgmce0dwyIKlZkNd4VhwrCn98Q5IP/k7ECNcqCKStUtZYC5ZKl2PzyqfVOBUvFB0cf/TXF/Oc9AHPvjqbc0d3xBwR9kKDGxeEGBJCb7jPmqw49FhIkMpyIdRtbs3S0so+978b1V0cUtlwEBOkQSQGj+2yws4pfCw7h3KcbFmFKtL+OoOPucBLF5nsFekbPN3vyJTFNrTbSYFoiD4zMLf2PVh3SNcscWN0Y3YIuOyCtuhuJdljq/eHRcDsvE51F2g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850110; c=relaxed/relaxed;
	bh=TCUJf4Y37fpPEWEB7pXFT3ZkWecIgoaf5SwCyamJ13o=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=UQ9Ihr6uvZff4g1jw/ZZRzWdcL7RecqaxIdG1P/eJ7IUEadTrv8U8XnNuKITrVy/JYI+SUWEX6BV6bHP8+/WpyYSsTr72smJQ45Kf0pHe8lQjCOrV8dfangK57HJGgoa275k3ULA4ELmAztSO2xjvzbpz+mNE9IEXb2DlnFpNqI2Nbv5WoJbI/QltT0OBWp48mCQODb8/6J66Wpwdaojh4veZBxbdvJGwyDsjKqswAQ2n9M/AP/2WR9kvtw/LqC00rZKrrnJkjaDKGCS6tLWEYONIubmXxcyN8EiKtuGJbnL9fZ2sh/AvlaiKKSdhg1ycVdak7TKdUlAXtOF///x2A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBEC1Kqa; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBEC1Kqa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Yn2pQQz2y7r
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B736457F2;
	Wed,  9 Dec 2026 21:01:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44DE71F00936;
	Wed,  9 Dec 2026 21:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850107;
	bh=TCUJf4Y37fpPEWEB7pXFT3ZkWecIgoaf5SwCyamJ13o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oBEC1KqaGdl7xNeex/PiNttQ5yfI1mSBzl7COvwBpG3QpOim7FhCvns20ACLcY/4d
	 idbIhpho4FUQWCgDCgSqQUPrAFLogcb1Wnum4VUtaVzjN85Vib+/JE37vNLgDtFgHB
	 kclZ2+RxjOnWaWtvFAlA3dRsuRJnffvNgcUwfbMsSD0V3/ghOj7ktj3pQlR7RuvyQ+
	 5UQtBRblXFvwxP1a8x3za/7kAJWfetGgE2imhFpQ9aW7IEA5FfpcaWY3S/HxdHO6UG
	 VtyUgTqE9NIX6Z0Af7ef2+r73QfXJWi4B2vwPVFGidvX3PZ0FYITb1zH7lJP4xrbG/
	 ShFP6gQc91o+A==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:12 +0100
Subject: [PATCH v2 03/10] erofs-utils: build: add optional libuapi16
 support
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-uapi16-manifest-v2-3-1f83b72b0894@kernel.org>
References: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
In-Reply-To: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4955; i=brauner@kernel.org;
 h=from:subject:message-id; bh=n4RxhOQJiOnYMucteHPukgjbCo579CAxUnX5xVN0Iuk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGhNcNa3+hqPlzT3IcYDoDFjQaU5o8xFFpaN
 6fJw42XE32JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBoQAKCRCOsFbVPuyx
 LVhBD/wOjV6yczv3un+VVh74o7toM3IKxdT3A02J8ehKf7r61EBwtWyQ4qUHJlIe75VJfomWXIm
 Z3KQplUOYvO1In3gjcxgnR03Ua+6aq0i8fXYsUekaXIpsixi07/24UpzjXZadvT2uUy+9b4qN7Z
 z4bDbXUFqFK4s8mfQ39FaU5t18eGRQSQ9FXYUqYGOqhmDdBTHibvd8+nu6hj/NkaMBo7pRBp0m0
 Bsdfih9TigmQpGwHPqPGAshBl1uJM77/PQ2GEgUFnnHd4fapAHvpyP+JW499Z+Zyk8JSA4/a5gy
 Y9sJ3dO1zzhpao+UlQOh89t4HoczZVXWfsaesmgzGJH3Ol0/shvr3Z/zGsNWKuQ/MymtSejnr/5
 mJPGYXC3BVqgrGnrzXJPbs0uput+qurwWh3OqLLJO86aEGSBnP3SdnT2vyqvebCBFtpQhe1g6Kx
 9uPtl1GFTbMonsRfikG99HNPeczTV17bp0yWK4r68ELb6tF/jxn60sALH6rf9IeF9MzT+/IhnH0
 SxA3T2HT/vJy21Ayl/Gp2lJOshdbt5srAefyjJKryzU/1xMsxSZxvB+qSgADuXmuf6wBffVpvyl
 g37sX7GV3HbFkFOLHzdyLAgdFR7cv5l60kyltqMh+Q1Cf6ZwLsmuRjSRm9tGNUWhLsMkkHDHN4B
 v4baiSO7r3XZw3g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libuapi16 is the library for UAPI.16 file manifests (cf. [1], [2]). It
reads and checks them, and the next patches use it to build images from
manifests.

Look for it with pkg-config like for the other optional libraries, and
list it in docs/INSTALL.md. --with-uapi16 defaults to auto. We need the
API of libuapi16 0.2.0, so require at least that.

The block differs from the other ones in three ways. With --with-uapi16
configure also fails when pkg-config finds the library but uapi16.h is
missing, and not only when pkg-config doesn't find it. Snapshots of
0.2.0 from before the reader got its verifier API lack
uapi16_reader_set_signed_part_fn(), which the importer needs, so a
libuapi16 without it counts as not found instead of failing configure.
And libuapi16 doesn't go into LIBEROFS_LIBS, as only mkfs.erofs uses it.
The importer gets a convenience library of its own, which only
mkfs.erofs links, together with libuapi16. So fsck.erofs, dump.erofs,
erofsfuse, mount.erofs and liberofsfuse pull in neither.

While at it, check for linux/openat2.h, which lib/uapi16.c uses where
the libc doesn't define struct open_how.

[1]: https://uapi-group.org/specifications/specs/file_manifest/
[2]: https://github.com/systemd/uapi16

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 configure.ac    | 38 ++++++++++++++++++++++++++++++++++++++
 docs/INSTALL.md |  1 +
 2 files changed, 39 insertions(+)

diff --git a/configure.ac b/configure.ac
index 166b054..ac5fc9b 100644
--- a/configure.ac
+++ b/configure.ac
@@ -209,6 +209,10 @@ AC_ARG_WITH(json_c,
    [AS_HELP_STRING([--with-json-c],
       [Enable and build with json-c support @<:@default=auto@:>@])])
 
+AC_ARG_WITH(uapi16,
+   [AS_HELP_STRING([--with-uapi16],
+      [Enable and build with libuapi16 support @<:@default=auto@:>@])])
+
 AC_ARG_WITH(libnl3,
    [AS_HELP_STRING([--with-libnl3],
       [Enable and build with libnl3 support @<:@default=auto@:>@])])
@@ -267,6 +271,7 @@ AC_CHECK_HEADERS(m4_flatten([
 	linux/falloc.h
 	linux/fs.h
 	linux/loop.h
+	linux/openat2.h
 	linux/types.h
 	linux/xattr.h
 	limits.h
@@ -685,6 +690,32 @@ AS_IF([test "x$with_json_c" != "xno"], [
   ])
 ])
 
+# Configure libuapi16, which UAPI.16 file manifests need
+have_uapi16="no"
+AS_IF([test "x$with_uapi16" != "xno"], [
+  PKG_CHECK_MODULES([libuapi16], [uapi16 >= 0.2.0], [
+    # Paranoia: don't trust the result reported by pkgconfig before trying out
+    saved_LIBS="$LIBS"
+    saved_CPPFLAGS=${CPPFLAGS}
+    CPPFLAGS="${libuapi16_CFLAGS} ${CPPFLAGS}"
+    LIBS="${libuapi16_LIBS} $LIBS"
+    AC_CHECK_HEADERS([uapi16.h])
+    AS_IF([test "x$ac_cv_header_uapi16_h" = "xyes"], [
+      # snapshots of 0.2.0 from before this setter count as not found
+      AC_CHECK_LIB(uapi16, uapi16_reader_set_signed_part_fn, [
+        AC_CHECK_DECL(uapi16_reader_set_signed_part_fn, [have_uapi16="yes"],
+          [], [[
+#include <uapi16.h>
+        ]])
+      ])
+    ])
+    LIBS="${saved_LIBS}"
+    CPPFLAGS="${saved_CPPFLAGS}"], [:])
+  AS_IF([test "x$with_uapi16" = "xyes" -a "x$have_uapi16" != "xyes"], [
+    AC_MSG_ERROR([Cannot find proper libuapi16 >= 0.2.0])
+  ])
+])
+
 # Validate dependencies for OCI registry
 AS_IF([test "x$enable_oci" = "xyes"], [
   AS_IF([test "x$have_libcurl" = "xyes" -a "x$have_json_c" = "xyes"], [
@@ -850,6 +881,7 @@ AM_CONDITIONAL([ENABLE_STATIC_FUSE], [test "x${enable_static_fuse}" = "xyes"])
 AM_CONDITIONAL([ENABLE_OCI], [test "x${have_oci}" = "xyes"])
 AM_CONDITIONAL([ENABLE_FANOTIFY], [test "x${have_fanotify}" = "xyes"])
 AM_CONDITIONAL([ENABLE_UBLK], [test "x${have_ublk}" = "xyes"])
+AM_CONDITIONAL([ENABLE_LIBUAPI16], [test "x${have_uapi16}" = "xyes"])
 
 LIBEROFS_LIBS="${libselinux_LIBS} ${libuuid_LIBS} ${liblz4_LIBS} \
 ${liblzma_LIBS} ${zlib_LIBS} ${libdeflate_LIBS} ${libzstd_LIBS} \
@@ -920,6 +952,12 @@ if test "x$have_libxml2" = "xyes"; then
   AC_SUBST([libxml2_CFLAGS])
 fi
 
+if test "x$have_uapi16" = "xyes"; then
+  AC_DEFINE([HAVE_LIBUAPI16], 1, [Define to 1 if libuapi16 is found])
+  AC_SUBST([libuapi16_LIBS])
+  AC_SUBST([libuapi16_CFLAGS])
+fi
+
 if test "x$have_s3" = "xyes"; then
   AC_DEFINE([S3EROFS_ENABLED], 1, [Define to 1 if s3 is enabled])
 fi
diff --git a/docs/INSTALL.md b/docs/INSTALL.md
index ba55373..09985e5 100644
--- a/docs/INSTALL.md
+++ b/docs/INSTALL.md
@@ -12,6 +12,7 @@ The following libraries are required or optional, depending on the features you
 * `libfuse` 2.6 or later, or `libfuse3`, for `erofsfuse`
 * `libxml2` and `json-c` for OCI registry support
 * `libcurl` and `OpenSSL` for S3 object storage support
+* `libuapi16` 0.2.0 or later for UAPI.16 file manifest support
 
 [^1]: LZ4 versions earlier than 1.9.3 are not recommended due to known bugs in `LZ4_compress_destSize()`,
 `LZ4_compress_HC_destSize()`, and `LZ4_decompress_safe_partial()`.

-- 
2.53.0


