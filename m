Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBC8606A321
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDd7XC4W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmR0k8sz2yRZ;
	Tue, 08 Dec 2026 04:21:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664087;
	cv=none; b=eSjnLrBbI9+25qtCbr/DgsZ2JXfXTx3WRyT0q4cj9FBuqdnmmkTvm73PgMIOi3AMcyPJD8A8QZ/Da37pxwrQDyz/5OWpt3n3GZ+wx6t7uPpd84q3YhAWhoC5DxLTxt+hbUXpi26LkUTKO+rWiV7P0KwvwSZC3O/A34+XkAxpURIew94n47lv5yYWghtVH81FJ3a08Ey4gJVfXVIdkaCU4ILA8zX4Jg3yJO0D2SgLTldsM4WB0EvFU4lPiZQca44WLOhCmZ/S8GML3eRxvnOslESLJl0KsWuq0tPTvQfK5gaPS0RYwaoxe4WWLJ5cJMTlgjaZLW8C60kmUv7VFus4fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664087; c=relaxed/relaxed;
	bh=0YSvZUnCbcnMQekFN6tSB/kvu7U5MIstMxmlcvkDG2A=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=H2HeJLXHeVhspcTekS1UrGX0SUx1F7jfZ2DpxTdyQiX2oBetyrzobPAt7IWfXRxKabWqukhjZ9ns9jZKsFalGqq0COvt/lrBb3JsQ3nEqE9YsnNlR+CO3IMuG8ndGa4xk1B2iUw3Q3j8L1wXRxsyjFFIZLT1yyoALdw1l28Lx3meWXaya23RRh1mqa6yZziQqvtDqfodVIogi7tXRMTnQLqzdUOx8Lwe5CYW9/SSdGAgp8OsSLTZlF2G/QquZpJXA33Ar210PccLXi82Oe0uW4dDhoTQolGm8rVAe/udF3S235YqBthlFm5ptlNI3NRNKFyItuGivP6DPXk0MhvKuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDd7XC4W; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDd7XC4W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmQ2Pprz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF1DB40224;
	Mon,  7 Dec 2026 17:21:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349141F00936;
	Mon,  7 Dec 2026 17:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664084;
	bh=0YSvZUnCbcnMQekFN6tSB/kvu7U5MIstMxmlcvkDG2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZDd7XC4Wsr/zd1GuhZ7N/pwsqaBILa43LRE9cuQ3Q1Mos+GtS4iKMpCjHeR9ifkFH
	 1dyD8VWrotH1691tg1sYL6wNI/SpvgbRrP2OaK44t5g1hWFxxWrrOVou6O64SrT/uC
	 BrNH6A/dL6BRVT/pCg8u/3HUdgg/FsvsnGl6vKkE1LyxBeOxjmwSC94I8NvwQz82ct
	 o1hnPaOZpKVBWFQVrWUMaXtnnsLmt+452EGcXfThRWbz2d+p2mAfm9QXmAkeg0kIvc
	 8VvtCI3Jjc+AItxmdbE44QBG6BI9iT829bLf6xJzkxtMfa21qyCUiPGktZYnHWhfb2
	 LA+39YbAsRtHg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:41 +0100
Subject: [PATCH 03/10] erofs-utils: build: add optional libuapi16 support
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
Message-Id: <20261207-uapi16-manifest-v1-3-736f6e802064@kernel.org>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
In-Reply-To: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4622; i=brauner@kernel.org;
 h=from:subject:message-id; bh=qgslrc3OFZUa9WhADqlRTLHOA6BPIL99Ch+n4i+qmKI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFur54QiD9GqEUM01Dx6IKN5VKbLc1Zr82DwZx
 qguLJ8fb+eJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbq+QAKCRCOsFbVPuyx
 LZyUEACnV7ABzmpV7lEEUEI99GE20CutsHGEFIi8dk8fcIOsgpoOE4CUXqsAn9EACqawgxJ+s6G
 V4usRSZj02EOxgarJNzHRt0xt6Nj4xwYwp1aQPqx6wYqHPB2KgpFlt/ca5Dz9AycZdJV1eLgIqf
 TjROlBU2JwtNMcpF13HCanLBJEcqKEU999lmNlVhvRX7FMl9zN0ZOAeaadEsekp2Oey+5nBdcRd
 6PgM3Ib9EdrbUQlK1Og8b1QZPWxZgUJRlPfhf2aOZq/qpyM+R5Wd/m2esJD+TjT2l8st36bWrb/
 a3FF3f2Okn/8g1boZzI+oHrQ4Zm5AmLihHSbK053QLgMCh5Q5pdmBOS22JshUptKZZ0+Zzx4VT9
 vLEI+7DV3kosR7jnXzsVSDHLTZRNaEzblVtk0stf9/kQaaJwgcTzGDeUNzhKZvwyGK9CGQfwDWg
 08Y/NCclBTIrNMi/qVXVz4VgGJnoekM5Ge/ClLbg1nMHapaYyH7Fh+nm9BuhxvLTM0Cy1Pz4S7M
 +e/f6zuvRE8kBks91/BxYl+I9euh3tFVnEZ4+EVSgo2R2gXetYZ5k6UXbeV60SrPiBMxfyGwq9n
 v6Wtv6P32YEJ9B+h1KuUogeCw8Mea6/Unl9HaEieZIxjLW9nKubBNKWD/gFZz58LlGASglGqwb6
 AObkWNd84NBROJA==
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

The block differs from the other ones in two ways. With --with-uapi16
configure also fails when pkg-config finds the library but uapi16.h is
missing, and not only when pkg-config doesn't find it. And libuapi16
doesn't go into LIBEROFS_LIBS, as only mkfs.erofs uses it. The importer
gets a convenience library of its own, which only mkfs.erofs links,
together with libuapi16. So fsck.erofs, dump.erofs, erofsfuse,
mount.erofs and liberofsfuse pull in neither.

[1]: https://uapi-group.org/specifications/specs/file_manifest/
[2]: https://github.com/systemd/uapi16

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 configure.ac    | 37 +++++++++++++++++++++++++++++++++++++
 docs/INSTALL.md |  1 +
 2 files changed, 38 insertions(+)

diff --git a/configure.ac b/configure.ac
index 166b054..70179b4 100644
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
@@ -685,6 +690,31 @@ AS_IF([test "x$with_json_c" != "xno"], [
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
+      AC_CHECK_LIB(uapi16, uapi16_reader_open, [], [
+        AC_MSG_ERROR([libuapi16 doesn't work properly])])
+      AC_CHECK_DECL(uapi16_reader_open, [have_uapi16="yes"],
+        [AC_MSG_ERROR([libuapi16 doesn't work properly])], [[
+#include <uapi16.h>
+      ]])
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
@@ -850,6 +880,7 @@ AM_CONDITIONAL([ENABLE_STATIC_FUSE], [test "x${enable_static_fuse}" = "xyes"])
 AM_CONDITIONAL([ENABLE_OCI], [test "x${have_oci}" = "xyes"])
 AM_CONDITIONAL([ENABLE_FANOTIFY], [test "x${have_fanotify}" = "xyes"])
 AM_CONDITIONAL([ENABLE_UBLK], [test "x${have_ublk}" = "xyes"])
+AM_CONDITIONAL([ENABLE_LIBUAPI16], [test "x${have_uapi16}" = "xyes"])
 
 LIBEROFS_LIBS="${libselinux_LIBS} ${libuuid_LIBS} ${liblz4_LIBS} \
 ${liblzma_LIBS} ${zlib_LIBS} ${libdeflate_LIBS} ${libzstd_LIBS} \
@@ -920,6 +951,12 @@ if test "x$have_libxml2" = "xyes"; then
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


