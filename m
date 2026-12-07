Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80662606A31F
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW1eDeyH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmh1P94z2xSS;
	Tue, 08 Dec 2026 04:21:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664100;
	cv=none; b=MQXCsIjul6RZwjr2TNG06nmLW5/ogLFPzVniSXQ4p3DgspBO2duq2MgBwbpbhgXIvVLLshHS0ZV9m2gRK3NM75LAdozu945pKtGBne+AZCauPB+nfi9o+l56CF/RUh+daDK7QtFlwF4moGa+QyGm3u212Mb+r+iQDCI4vGlp8ZFCApBqQvekTuMkrx5PAVHEdFMfnq+kpX6dvxy4D9saHn0s2zys2ZyRjpnbIS7yKy634HWyQegDhEdGxaBcARJ6h5qOVIbX2+MalZWHy1e8JSPD7EUS7QmNonQyKF6l2CS6SmtzCFmqXfF5/XOq2CjiiLyHgzkFMFHE0J6riPaQPw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664100; c=relaxed/relaxed;
	bh=2K+xOiE/NVpiVvxT26xJboejZFeL07mZ4Oun71v8cRU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=d1ONnJ1LGVQqSjaCD+qTlqlvash+EnJq/OYSKvr1gtNVRIXAhdgBA1SRHOz9typW9e6JX7R5eQe6NoVAZAKTFyQMFvFeJF1r/G7Rz0y4DoUSmYZye5agqcOnbTs+qRUr9/RUfRUSXwaLSO1vIGiAK6BgJBYzlGx04wXLqFbfmftVXr5pMZLmidgXBw5tIXe72eaVB8LQdHVPYasc3ulFcgE5AiQgWBwoYwiH6FqhfdijIy1uqzVRvM6MqjLQo1oZcr5jzSLHX8os1hXUFeRE8yyNW9B/erBJ9h0otQJsOM3U2mqaAAIcLmhv9VBy7iuUnyE2ZPYpqvU4oXFHVxbXww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW1eDeyH; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW1eDeyH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmg2H3dz2yQl
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A087408CF;
	Mon,  7 Dec 2026 17:21:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87E51F00936;
	Mon,  7 Dec 2026 17:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664097;
	bh=2K+xOiE/NVpiVvxT26xJboejZFeL07mZ4Oun71v8cRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fW1eDeyHiXFpwfZDSALl6LxN1aGqFZYM/ihy1C4NxiQ3h4JPP3VORahOZp0vLWm5C
	 Zd79Y42VIEVkO2gukj6lq5UUW0O0hUv8aq19fOWU3AFq79ycG9o/q0UUK5CZyLA8yP
	 R/TzyxhyyxEfEKUXCXezroOYFEMDC9tcQhrJslfIg65LUmBIHdZS2EI9aQGT3xV9Jd
	 nbsT9jP0vJFrTdDu7qHGqvUDybLy6YF/QVMX2Ik6UK28jedZ4vUd5jhZPlhO1cb3Yo
	 iuxXEWylaM2muonLAaYxSImYffmubXQ9ZMYXoAuoeTbKkWKzSYRWqU8FoYc4l1D7MI
	 U3EY8HT8MHfsA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:45 +0100
Subject: [PATCH 07/10] erofs-utils: mkfs: add --uapi16-manifest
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
Message-Id: <20261207-uapi16-manifest-v1-7-736f6e802064@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8750; i=brauner@kernel.org;
 h=from:subject:message-id; bh=2hVxLjHRDQeZnKN/kM/gTNr0gkIoQ0dc10iRnfNOuPc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFusA+j7MjMBH/vpZU2QqzoZTJhx6rmci9gP3Y
 FwfYreLOYOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbrAAAKCRCOsFbVPuyx
 LcHdEACci32U6FcQXJwZhotyomRwFXR9DW/p3fQitlxkurChBbDwVnf7Fog/lVg+xQoXOOSRXOS
 KB1oNEDWjoRb1XZt3EeF+bH0mgzhadXyVK9FZLJX+GToEQYk7niE5d0VE3ZWm8Mwb0ssdwXwJx1
 OAfjNRU96W1o4HGKZKfNruE6e22PYtKAkX/SSDJmrRMQwRPpBO9/ZmaiO8A3LcFW3aD7HCuVI+s
 4SqMuaZ7kH78Spnvw1V8VN0LpyH1n64B42I0KAqwZQ2mOyELXQLfqmwv8EBXvm/iO+mlOwsDNUg
 vxWGNaRoyrLE7nJ4MaKZA/JtvlAuBeirj7gSovrcMypGQ9GL1XNvjWaqy3N7RbzXtPrxMMt9tzL
 mqR42WtX0YMTFPLedlOFwcMZbNs/MkMyXk1ud3QB6UnorYpduaT0ADKU+2AQwZyBBch+jCKDfKo
 vKRG9tT8aVdm6vypYaIm1Bqrr621P401jq7i9cDfjFqC3aAVS25CcDVktENtv06JknVqiimXS9w
 79bqC/Yfe5wlDjzNUSH+FtTemFX8LWVXzquYE4TXaT8Hi9E/zSahD7Z5IEF2btbnDTPz7GYFHYg
 VMYvFr/N/ZTYTiEl1BkokGsWSe9R8eTw23rIDS+eoLFdkcoBVs+TauXnURsPHzvzQUi6SrOXySE
 XdHWiABuoVwfIDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an option to build an image from a UAPI.16 file manifest and the
files it references:

    mkfs.erofs --uapi16-manifest=tree.Uapi16Manifest tree.erofs DATADIR

It selects a source of its own, as --tar, --s3 and --oci do, and can't
be combined with them, with --manifest, with base images or with
--incremental. DATADIR is the directory the files of the manifest are
in, as for --manifest. The data is always taken in full, so --clean only
works with "data".

--manifest keeps meaning the line format. A UAPI.16 manifest could be
told apart from it by its first byte, a record separator. But the two
formats don't take the same arguments and options, as --manifest takes
base images and works with --incremental, and what --manifest does
shouldn't depend on the first byte of the file it's given. So a separate
option it is.

Without -U the UUID of the image comes from the manifest: its fsUUID, or
else the UUID derived from its signed part. So the same manifest always
gives the same UUID, and with SOURCE_DATE_EPOCH set the same manifest
and data give the same image. -U random asks for a random UUID instead.
-U and -L can't override fsUUID and fsLabel, as the file system takes
those from the manifest, so they have to agree with them where the
manifest has them, and -U random is refused for a manifest with fsUUID.

Like --s3 and --oci the option only exists when mkfs.erofs is built with
libuapi16. mkfs.erofs links the library of the importer, ahead of
liberofs.la, and libuapi16. It's the only one that does, so fsck.erofs,
dump.erofs, erofsfuse, mount.erofs and liberofsfuse don't depend on
libuapi16.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 mkfs/Makefile.am | 10 ++++++++-
 mkfs/main.c      | 63 +++++++++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 69 insertions(+), 4 deletions(-)

diff --git a/mkfs/Makefile.am b/mkfs/Makefile.am
index f511a09..d55ed1e 100644
--- a/mkfs/Makefile.am
+++ b/mkfs/Makefile.am
@@ -5,4 +5,12 @@ bin_PROGRAMS     = mkfs.erofs
 AM_CPPFLAGS = ${libselinux_CFLAGS}
 mkfs_erofs_SOURCES = main.c
 mkfs_erofs_CFLAGS = -Wall -I$(top_srcdir)/include
-mkfs_erofs_LDADD = $(top_builddir)/lib/liberofs.la $(LIBEROFS_LIBS)
+mkfs_erofs_LDADD =
+if ENABLE_LIBUAPI16
+# the importer takes from liberofs.la, so it comes first
+mkfs_erofs_LDADD += $(top_builddir)/lib/liberofs_uapi16.la
+endif
+mkfs_erofs_LDADD += $(top_builddir)/lib/liberofs.la $(LIBEROFS_LIBS)
+if ENABLE_LIBUAPI16
+mkfs_erofs_LDADD += ${libuapi16_LIBS}
+endif
diff --git a/mkfs/main.c b/mkfs/main.c
index df696ec..d52ebf4 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -34,6 +34,7 @@
 #include "../lib/liberofs_private.h"
 #include "../lib/liberofs_rebuild.h"
 #include "../lib/liberofs_s3.h"
+#include "../lib/liberofs_uapi16.h"
 #include "../lib/liberofs_uuid.h"
 
 #define EROFS_EA_INODE_DIGEST_DEFAULT "erofs.fingerprint.v1"
@@ -109,6 +110,9 @@ static struct option long_options[] = {
 	{"xattr-inode-digest", optional_argument, NULL, 539},
 	{"manifest", required_argument, NULL, 540},
 	{"omit-fsmeta", no_argument, NULL, 541},
+#ifdef HAVE_LIBUAPI16
+	{"uapi16-manifest", required_argument, NULL, 542},
+#endif
 	{0, 0, 0, 0},
 };
 
@@ -243,6 +247,9 @@ static void usage(int argc, char **argv)
 		" --tar=X                generate a full or index-only image from a tarball(-ish) source\n"
 		"                        (X = f|i|headerball; f=full mode, i=index mode,\n"
 		"                                             headerball=file data is omitted in the source stream)\n"
+#ifdef HAVE_LIBUAPI16
+		" --uapi16-manifest=X    build from UAPI.16 file manifest X and DATADIR\n"
+#endif
 		" --ovlfs-strip=<0,1>    strip overlayfs metadata in the target image (e.g. whiteouts)\n"
 		" --quiet                quiet execution (do not write anything to standard output.)\n"
 #ifndef NDEBUG
@@ -331,9 +338,12 @@ static enum {
 	EROFS_MKFS_SOURCE_S3,
 	EROFS_MKFS_SOURCE_OCI,
 	EROFS_MKFS_SOURCE_REBUILD,
+	EROFS_MKFS_SOURCE_UAPI16,
 } source_mode;
 
 static const char *manifest_file;
+static struct erofs_uapi16 uapi16cfg;
+static bool mkfs_fixed_label, mkfs_random_uuid;
 static unsigned int rebuild_src_count;
 static LIST_HEAD(rebuild_src_list);
 static bool mkfs_manifest_rebuild;
@@ -979,7 +989,7 @@ static int mkfs_parse_sources(int argc, char *argv[], int optind)
 	int err, fd;
 	char *s, *datadir = NULL;
 
-	if (manifest_file) {
+	if (manifest_file || source_mode == EROFS_MKFS_SOURCE_UAPI16) {
 		datadir = argv[--argc];
 		if (optind == argc)
 			goto out_datadir;
@@ -1053,6 +1063,9 @@ static int mkfs_parse_sources(int argc, char *argv[], int optind)
 		}
 		break;
 #endif
+	case EROFS_MKFS_SOURCE_UAPI16:
+		erofs_err("unexpected argument: %s", argv[optind]);
+		return -EINVAL;
 	default:
 		erofs_err("unexpected source_mode: %d", source_mode);
 		return -EINVAL;
@@ -1159,6 +1172,7 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 			}
 			strncpy(g_sbi.volume_name, optarg,
 				sizeof(g_sbi.volume_name));
+			mkfs_fixed_label = true;
 			break;
 
 		case 'T':
@@ -1170,10 +1184,12 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 			has_timestamp = true;
 			break;
 		case 'U':
+			mkfs_random_uuid = false;
 			if (!strcmp(optarg, "clear")) {
 				memset(fixeduuid, 0, 16);
 			} else if (!strcmp(optarg, "random")) {
 				valid_fixeduuid = false;
+				mkfs_random_uuid = true;
 				break;
 			} else if (erofs_uuid_parse(optarg, fixeduuid)) {
 				erofs_err("invalid UUID %s", optarg);
@@ -1534,6 +1550,13 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 		case 541:
 			mkfscfg.omit_fsmeta = true;
 			break;
+		case 542:
+			if (uapi16cfg.manifest) {
+				erofs_err("duplicated UAPI.16 manifest %s", optarg);
+				return -EINVAL;
+			}
+			uapi16cfg.manifest = optarg;
+			break;
 		case 'V':
 			version();
 			exit(0);
@@ -1549,6 +1572,23 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 	if (manifest_file && source_mode != EROFS_MKFS_SOURCE_LOCALDIR)
 		return -EINVAL;
 
+	if (uapi16cfg.manifest) {
+		if (manifest_file || source_mode != EROFS_MKFS_SOURCE_LOCALDIR) {
+			erofs_err("--uapi16-manifest cannot be used with another source");
+			return -EINVAL;
+		}
+		if (incremental_mode) {
+			erofs_err("--uapi16-manifest cannot be used with --incremental");
+			return -EINVAL;
+		}
+		if (dataimport_mode != EROFS_MKFS_DATA_IMPORT_DEFAULT &&
+		    dataimport_mode != EROFS_MKFS_DATA_IMPORT_FULLDATA) {
+			erofs_err("--uapi16-manifest only works with --clean=data");
+			return -EINVAL;
+		}
+		source_mode = EROFS_MKFS_SOURCE_UAPI16;
+	}
+
 	/* TODO: can be implemented with (deviceslot) mapped_blkaddr */
 	if (mkfscfg.blobdev_path &&
 	    cfg.c_force_chunkformat == FORCE_INODE_BLOCK_MAP) {
@@ -1574,7 +1614,7 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 			erofs_err("--blobdev is currently incompatible with rebuild mode");
 			return -EINVAL;
 		}
-	} else if (manifest_file) {
+	} else if (manifest_file || uapi16cfg.manifest) {
 		erofs_err("missing argument: DATADIR");
 		return -EINVAL;
 	} else if (source_mode != EROFS_MKFS_SOURCE_TAR) {
@@ -1954,7 +1994,8 @@ int main(int argc, char **argv)
 
 	if ((source_mode == EROFS_MKFS_SOURCE_TAR && !erofstar.index_mode) ||
 	    (source_mode == EROFS_MKFS_SOURCE_S3) ||
-	    (source_mode == EROFS_MKFS_SOURCE_OCI)) {
+	    (source_mode == EROFS_MKFS_SOURCE_OCI) ||
+	    (source_mode == EROFS_MKFS_SOURCE_UAPI16)) {
 		err = erofs_diskbuf_init(1);
 		if (err) {
 			erofs_err("failed to initialize diskbuf: %s",
@@ -2119,6 +2160,20 @@ int main(int argc, char **argv)
 			if (err)
 				goto exit;
 #endif
+	} else if (source_mode == EROFS_MKFS_SOURCE_UAPI16) {
+		uapi16cfg.fixed_uuid = valid_fixeduuid;
+		uapi16cfg.random_uuid = mkfs_random_uuid;
+		uapi16cfg.fixed_label = mkfs_fixed_label;
+		err = erofs_uapi16_build_tree(&importer, &uapi16cfg);
+		if (err)
+			goto exit;
+		err = erofs_build_shared_xattrs(&g_sbi,
+						mkfscfg.inlinexattr_tolerance);
+		if (err) {
+			erofs_err("failed to build shared xattrs: %s",
+				  erofs_strerror(err));
+			goto exit;
+		}
 	}
 	if (err < 0)
 		goto exit;
@@ -2196,6 +2251,8 @@ exit:
 	erofs_cleanup_exclude_rules();
 	erofs_xattr_cleanup_name_prefixes();
 	erofs_rebuild_cleanup();
+	if (source_mode == EROFS_MKFS_SOURCE_UAPI16)
+		erofs_uapi16_close(&uapi16cfg);
 	erofs_diskbuf_exit();
 	if (!err && source_mode == EROFS_MKFS_SOURCE_TAR) {
 		if (mkfs_aws_zinfo_file) {

-- 
2.53.0


