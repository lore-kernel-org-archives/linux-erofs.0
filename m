Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA57E606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0yBHH7k
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Z92sKPz2xS2;
	Thu, 10 Dec 2026 08:02:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850129;
	cv=none; b=TQ6faC6o8sBPU0+fZaycyHPloJYjqC9gvS0Ajlnrjw8UI6MhuDXfFUdb0otquAcoy9owsFwReRmYJwwuxa0Y0Ez3KRshSUiTN1Ner2wf0EbX6uj7UQTkhz6lER0pOJM86pYANTJRfFWkmrkjE4tSqgVcEvrHqqro0VFj+YuRIWQTxGkzFs4u89qm4L12/1mgW5Zj9KG+KJqD6MgWqDCQr6YPS9l2xfqWbCILAJMa4pcOLgORd26c1cTgYFVVyFe8n6rboLWJ92c/HcTykirYFoGdnvuqwPSvYBqwdkwaPMprV6ZoA3TI1kCBeppFvEhkr0m/cOv/XRAh2H2jn2aTWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850129; c=relaxed/relaxed;
	bh=n5aB7hjBX98i+qmJ5GX+ATCJOiUshp7VfsIGaLbPIbE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=jHr0HsaoCFT+L72RqOrZQlfi9HOvPPGEc/m4NWdEuAQCsKzLIG6ulDTURoP+Z4+iLsDft/Dhw2qZkW955gKarOy+aQazWT+CgR8lF6S1aVScNEsiHAlEqTpDC6m96iipyKJa8wYVHhfZAOVpUpCGGIuxMvGOirkwEC1wO2sEIyp2948U8pJ7R93mu6KtkcAIE1XoGhtH0TkfgOzN8X/DI3o/ZkR9zFMtIsX1Uu+/rC+3fturzo4TyOpbMQ8rVt0LxtYQTDUf3UXUxthps9/PtKOfFBnOSGrBXB17WgmkNr6FelSZsyXFquGzThRhAe7A+zFzeZW6mI3p5kvwm89FIw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0yBHH7k; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0yBHH7k;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Z41zcTz2xmV
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:02:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A56BF61503;
	Wed,  9 Dec 2026 21:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2296F1F00A04;
	Wed,  9 Dec 2026 21:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850121;
	bh=n5aB7hjBX98i+qmJ5GX+ATCJOiUshp7VfsIGaLbPIbE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D0yBHH7kUzSUJrJySAWYYEUPM/NNmXZ84r2ZPC065KJ6Kjo5Fny3WK5jOAbdRq11l
	 0DYBjYQ5Nj6QK+WaMfjzy8zkMmLlmNT1wXiUbXP612rrqIo7LwM4F/1JUaKm2Acq+l
	 wZsvaU2UgSs84jJJR6KjBsycLUqoss4Czurq6IMPDDa/l8RsmXlVJKC59F6dM+fn31
	 Hy1rUkpYKR9qkzV7H9s8YxT7X2fdvchdjap+P85QKZEfyAaWdJqUvsuu9ERwIc4F2d
	 oPzNfMatDk6RsCA/qk46jlmw7uevM72WpOc0OTQnNeGbr8Y3DYtY4RIP6IxG2Pgm3C
	 W1KQpQX/ncMxw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:17 +0100
Subject: [PATCH v2 08/10] erofs-utils: lib: verify the signatures of
 UAPI.16 file manifests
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
Message-Id: <20261209-uapi16-manifest-v2-8-1f83b72b0894@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=44018; i=brauner@kernel.org;
 h=from:subject:message-id; bh=BenRiFMa4ZLmhB4MnVQfmYz6k9LcxrPClFNZ2FPLJNE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGplVZkWILlMFClPH80mfuTVs4yP6Xhtm8Nq
 /yAz6s+F5SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBqQAKCRCOsFbVPuyx
 LUlKEADY1Ab+2GK9HRvl+/oYQ4bGgm6TBITtVZxvQayotpxABHQKe9+Cy/KXKG8sI0SxmpaL+Hr
 Oa/qWDr9PHKdND8BvJdvJrH2kK7Cl27esS8TEmJKipHin66vxZX2tSWZcva/lPYH3EGehZ4Arta
 KSDXP/J5m7lLenwlDmbsHlBUo+uBb3UWbeE6JzX8uL6mSmtUj7TV8Q3xQc6LZKcQ+Ub4J74SQHp
 hY8qRBdvHuUk789Iou1yW1E5fkCaV2rjoSfFWA2vaWjvcx+l6BL5dWO3+h9p/7yWUK+H41UM451
 JMyqEJuhkSnUCGy9yvE3YOHhntncm+mx0+90enXkcu03zKQkWE7FNBNxvigjLbRuJnqOV6tWOxj
 q/MBIvK5bpsmCrRtPiSSXGASKb/ycrHXjN+YrAo+fr2iiBJt3Z2M9CV1zANEAD0tcNvCtmAH8Jd
 kU3OPN4RHtU57MQ+OTYhFAL8ZWlSWF7kZ84VKbL/9FeWNS4AvAElBBsA7DlLNvitjQbrKkeAGJB
 rtd+kr42YZTn3Pl2OQDRRE6x0JqlFkPSEMjIBuRq3Tx3cxV6EU0jx/cbkR6GEhLVJDvQzbPM57S
 OM7s/FTNYkJxjlpu+1APmtytfodayJ00Iz0894vzdnd8iiyZ8zJ2mv+Kvu6lznBMOM2y10XYSpr
 X0/VYXQ6tyR+8AA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UAPI.16 file manifest can carry signatures over everything that comes
before them, its signed part (cf. [1]). libuapi16 neither makes nor
verifies a signature. Instead, its caller sets a verifier on the reader,
callbacks that get the signed part as it's read and judge each signature
object of the mechanisms the verifier takes. The reader only gets to the
end of the manifest once one of them verified.

Add erofs_uapi16_verify(), which checks with such a verifier that a
pkcs7 signature of the manifest was made with the key of one of a set of
certificates, before anything is built from the manifest. We only do
PKCS#7, with the CMS of OpenSSL, which erofs-utils already links
optionally. OpenPGP would need yet another library. So the verification
is only there when erofs-utils is built with libuapi16 and with
OpenSSL 3, as docs/INSTALL.md now says, and configure checks for the CMS
verification of OpenSSL as well. BoringSSL's openssl/cms.h can only
sign.

The certificates are trusted the way systemd trusts the certificates of
UAPI.16 manifests: each on its own, without building a chain. A
certificate that says what it's for has to be for code signing and allow
digital signatures. On top of that a certificate with a critical
extension that OpenSSL doesn't understand is refused, as RFC 5280 asks,
and so is one whose key has less than 112 bits of security. A signature
that names the SHA-256 of its certificate in its key field is only tried
with that certificate.

A signature also has to look like a manifest signature: a detached CMS
over data with nothing after it, and if it has signed attributes their
content type has to be data. On top of that it's refused if OpenSSL
doesn't write it back byte for byte, which keeps out BER wherever
OpenSSL decodes it. Every signer of it is tried with every certificate,
so a manifest could ask for a lot of public key operations. A signature
whose key field isn't the SHA-256 of one of the certificates is declined
without any of that, as fsmanifest does. A signature with more than 8
signers isn't tried at all, and libuapi16 refuses a manifest with more
than 16 signature objects. A manifest has one signer per signature, and
one or two signatures.

Which digest a signature uses is only known once the signatures are
read, and they come after the signed part, which can be large for a
manifest of millions of files. So we don't keep the signed part around.
Instead it runs through a digest of SHA-256, SHA-384 and SHA-512 each
while it's read, and CMS_SignerInfo_verify_content() takes the right one
at the end, as in systemd. Other digests don't verify.

CMS doesn't sign which digest a signer used (cf. [2]). Unless the digest
is tied to the key, an ML-DSA-87 signature over SHA-256 verifies just
the same, and that's no stronger than the 128 bits SHA-256 has against
collisions. So the digest is pinned per type of key:

- Ed25519 only verifies with SHA-512, as RFC 8419 requires.
- ML-DSA only verifies with SHA-512, and SLH-DSA with SHA-256 for the
  two sets of 128 bits that hash with SHA-2 and with SHA-512 for the
  other four. Those are the digests that RFC 9882 and RFC 9814 have
  every implementation support. Both RFCs allow other digests that are
  long enough, but we only take the one they name. The sets of SLH-DSA
  that hash with SHAKE don't verify.
- EC and RSA verify with SHA-256, SHA-384 or SHA-512, as long as the
  digest is at least as strong as the key by NIST SP 800-57. So P-384
  and RSA from 7680 bits on need SHA-384 or SHA-512, and P-521 and RSA
  from 15360 bits on need SHA-512. RSA goes by the steps of SP 800-57
  instead of the bits OpenSSL computes. OpenSSL gives RSA-4096 152 bits,
  which would rule out SHA-256 for a very common key.
- Keys of other types, e.g. Ed448, RSA-PSS or DSA, never verify. A
  certificate with such a key is still taken, it just can't vouch for a
  manifest.

A digestAlgorithm of sha256WithRSAEncryption and the like counts as its
SHA-2, as libcrypto takes it for that.

Telling the types of keys apart takes EVP_PKEY_is_a(), which is why the
verification needs OpenSSL 3.

The verification is a separate pass over the manifest, before
mkfs.erofs creates the image. So a manifest that doesn't verify leaves
no image behind, and an existing image at that path isn't touched. The
pass also judges the validity windows and revocations of the manifest
and its files, at the same time the build judges them, as they are part
of what the signer said. And a signed manifest only vouches for data
that it has a hash of, which is why with the verification a regular
file whose data no hash covers is refused, instead of going in with a
warning, here and in the build. A regular file that has no source the
build takes, e.g. one with only URLs, is refused here as well, with the
message of the build. As in the build, a later name of a hard link gets
the data of the first name, so only the sources of the first name
count, unless --hard-dereference makes each name a file of its own.

The manifest is read once from its start and can come through a pipe, so
it is copied into a temporary file in TMPDIR while it is read, an
O_TMPFILE where the file system supports it. Whatever isn't a manifest
ends the copy right away. The build then reads that copy. It hashes the
signed part for the UUID anyway, and that hash has to match the one the
verification took, so a copy that changes between the two reads is
refused.

At the end of the manifest libuapi16 refuses it unless a pkcs7 signature
verified. We print our own error for each case: no signatures at all,
only signatures of other mechanisms, and pkcs7 signatures that don't
verify. What libuapi16 counted of the signatures goes to the debug
output, and so does what OpenSSL says about a signature or a certificate
it didn't take, and why we refused a signature ourselves.

[1]: https://uapi-group.org/specifications/specs/file_manifest/
[2]: https://www.rfc-editor.org/rfc/rfc6211

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 configure.ac          |  29 ++
 docs/INSTALL.md       |   1 +
 lib/Makefile.am       |   2 +-
 lib/liberofs_uapi16.h |  17 +
 lib/uapi16.c          | 991 ++++++++++++++++++++++++++++++++++++++++++++++++--
 5 files changed, 1005 insertions(+), 35 deletions(-)

diff --git a/configure.ac b/configure.ac
index ac5fc9b..c166a59 100644
--- a/configure.ac
+++ b/configure.ac
@@ -770,6 +770,30 @@ AS_IF([test "x$with_openssl" != "xno"], [
   ])
 ])
 
+# UAPI.16 file manifests are verified with the CMS of openssl 3, which BoringSSL
+# and an openssl built with no-cms lack, whatever their openssl/cms.h says
+have_uapi16_verify="no"
+AS_IF([test "x$have_uapi16" = "xyes" -a "x$have_openssl" = "xyes"], [
+  saved_LIBS="$LIBS"
+  saved_CPPFLAGS=${CPPFLAGS}
+  CPPFLAGS="${openssl_CFLAGS} ${CPPFLAGS}"
+  LIBS="${openssl_LIBS} $LIBS"
+  AC_CHECK_HEADERS([openssl/cms.h], [
+    AC_CHECK_DECL([CMS_SignerInfo_verify_content], [
+      AC_CHECK_DECL([EVP_PKEY_is_a], [
+        AC_SEARCH_LIBS([CMS_SignerInfo_verify_content], [crypto],
+                       [have_uapi16_verify="yes"])
+      ], [], [[
+#include <openssl/evp.h>
+      ]])
+    ], [], [[
+#include <openssl/cms.h>
+    ]])
+  ])
+  LIBS="${saved_LIBS}"
+  CPPFLAGS="${saved_CPPFLAGS}"
+])
+
 # Configure libxml2
 have_libxml2="no"
 AS_IF([test "x$with_libxml2" != "xno"], [
@@ -958,6 +982,11 @@ if test "x$have_uapi16" = "xyes"; then
   AC_SUBST([libuapi16_CFLAGS])
 fi
 
+if test "x$have_uapi16_verify" = "xyes"; then
+  AC_DEFINE([HAVE_UAPI16_VERIFY], 1,
+	    [Define to 1 if UAPI.16 file manifests can be verified])
+fi
+
 if test "x$have_s3" = "xyes"; then
   AC_DEFINE([S3EROFS_ENABLED], 1, [Define to 1 if s3 is enabled])
 fi
diff --git a/docs/INSTALL.md b/docs/INSTALL.md
index 09985e5..15fd7e6 100644
--- a/docs/INSTALL.md
+++ b/docs/INSTALL.md
@@ -13,6 +13,7 @@ The following libraries are required or optional, depending on the features you
 * `libxml2` and `json-c` for OCI registry support
 * `libcurl` and `OpenSSL` for S3 object storage support
 * `libuapi16` 0.2.0 or later for UAPI.16 file manifest support
+* `libuapi16` and `OpenSSL` 3.0 or later with CMS for verifying UAPI.16 file manifests
 
 [^1]: LZ4 versions earlier than 1.9.3 are not recommended due to known bugs in `LZ4_compress_destSize()`,
 `LZ4_compress_HC_destSize()`, and `LZ4_decompress_safe_partial()`.
diff --git a/lib/Makefile.am b/lib/Makefile.am
index 2b751fd..1285715 100644
--- a/lib/Makefile.am
+++ b/lib/Makefile.am
@@ -113,7 +113,7 @@ if ENABLE_LIBUAPI16
 noinst_LTLIBRARIES += liberofs_uapi16.la
 liberofs_uapi16_la_SOURCES = uapi16.c
 liberofs_uapi16_la_CFLAGS = -Wall ${libuuid_CFLAGS} -I$(top_srcdir)/include \
-	${libuapi16_CFLAGS}
+	${libuapi16_CFLAGS} ${openssl_CFLAGS}
 endif
 liberofs_la_SOURCES += gzran.c
 
diff --git a/lib/liberofs_uapi16.h b/lib/liberofs_uapi16.h
index db2bb28..6bfa2c7 100644
--- a/lib/liberofs_uapi16.h
+++ b/lib/liberofs_uapi16.h
@@ -9,6 +9,14 @@ struct erofs_uapi16_state;
 struct erofs_uapi16 {
 	/* the UAPI.16 file manifest, which is read once from its start */
 	const char *manifest;
+	/*
+	 * the certificates in PEM, or NULL for a manifest that needs none: a
+	 * pkcs7 signature of the manifest has to be made with the key of one
+	 * of them
+	 */
+	const char *certs;
+	/* each name of a file is a file of its own, as for --hard-dereference */
+	bool hard_dereference;
 	/* the UUID is given, and fsUUID of the manifest has to agree */
 	bool fixed_uuid;
 	/* a random UUID is asked for, which no fsUUID agrees with */
@@ -35,4 +43,13 @@ static inline void erofs_uapi16_close(struct erofs_uapi16 *u)
 }
 #endif
 
+#ifdef HAVE_UAPI16_VERIFY
+int erofs_uapi16_verify(struct erofs_uapi16 *u);
+#else
+static inline int erofs_uapi16_verify(struct erofs_uapi16 *u)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 #endif
diff --git a/lib/uapi16.c b/lib/uapi16.c
index 5a0e9ae..88e418c 100644
--- a/lib/uapi16.c
+++ b/lib/uapi16.c
@@ -41,16 +41,24 @@ struct open_how {
 #define RESOLVE_NO_SYMLINKS	0x04
 #define RESOLVE_BENEATH		0x08
 #endif
+#ifdef HAVE_UAPI16_VERIFY
+#include <openssl/bio.h>
+#include <openssl/cms.h>
+#include <openssl/err.h>
+#include <openssl/evp.h>
+#include <openssl/pem.h>
+#include <openssl/x509.h>
+#include <openssl/x509v3.h>
+#endif
 
 /*
  * What is taken of the sources of a regular file: a range of a file below
  * the data directory, or all of a file to check it as a whole and cut the
- * data out, also where no hash covers the data.  Nothing is fetched and
- * nothing is decoded.  The kinds are taken one after the other, literals
- * first, as they need no I/O.
+ * data out.  Nothing is fetched and nothing is decoded.  The kinds are taken
+ * one after the other, literals first, as they need no I/O.  Data that no
+ * hash covers is taken as well, unless the manifest was verified.
  */
-#define EROFS_UAPI16_JUDGE	(UAPI16_ACCEPT_RANGE | UAPI16_ACCEPT_CUT | \
-				 UAPI16_ACCEPT_UNVERIFIABLE)
+#define EROFS_UAPI16_JUDGE	(UAPI16_ACCEPT_RANGE | UAPI16_ACCEPT_CUT)
 
 /*
  * How a file that holds data is opened for reading.  openat2() is called
@@ -152,11 +160,58 @@ struct erofs_uapi16_state {
 	int datadir;
 	/* openat2() is missing, or a seccomp filter blocks it */
 	bool no_openat2;
+	/* the copy of the manifest that erofs_uapi16_verify() verified, or -1 */
+	int manifest;
+	bool verified;
+	/* the SHA-256 of the signed part of the verified copy */
+	u8 signed_sha256[32];
+	/* the time the validity of the manifest and its files is judged at */
+	u64 now_usec;
 	/* the files that were checked as a whole, as struct erofs_uapi16_pack */
 	void *packs;
 	char *buf;
 };
 
+/* The state of `u`, which the first call makes. */
+static struct erofs_uapi16_state *erofs_uapi16_get_state(struct erofs_uapi16 *u)
+{
+	struct erofs_uapi16_state *st = u->state;
+
+	if (st)
+		return st;
+	st = calloc(1, sizeof(*st));
+	if (!st)
+		return NULL;
+	st->buf = malloc(EROFS_UAPI16_BUFSIZE);
+	if (!st->buf) {
+		free(st);
+		return NULL;
+	}
+	st->datadir = -1;
+	st->manifest = -1;
+	u->state = st;
+	return st;
+}
+
+/* The time of the build, the same for the verification and the build. */
+static int erofs_uapi16_now(struct erofs_uapi16_state *st, u64 *now)
+{
+	struct timespec ts;
+	int ret;
+
+	if (!st->now_usec) {
+		if (clock_gettime(CLOCK_REALTIME, &ts)) {
+			ret = -errno;
+			erofs_err("failed to get the time: %s",
+				  erofs_strerror(ret));
+			return ret;
+		}
+		st->now_usec = (u64)ts.tv_sec * 1000000 + ts.tv_nsec / 1000;
+	}
+	*now = st->now_usec;
+	return 0;
+}
+
 struct erofs_uapi16_ctx {
 	struct erofs_importer *im;
 	struct erofs_uapi16_state *st;
@@ -739,6 +794,27 @@ static int erofs_uapi16_take_file(struct erofs_uapi16_ctx *ctx,
 	return 0;
 }
 
+/*
+ * Says why the regular file `name` has no source that mkfs.erofs takes,
+ * where `refused` is why the last one it passed over was refused.
+ */
+static int erofs_uapi16_no_source(const char *name, uapi16_refused_t refused)
+{
+	if (refused == UAPI16_REFUSED_UNVERIFIABLE) {
+		erofs_err("%s: no hash of the manifest covers the data, which --uapi16-verify doesn't take",
+			  erofs_uapi16_esc(name));
+		return -EPERM;
+	}
+	if (refused != UAPI16_REFUSED_NONE)
+		erofs_err("%s: no source to take the data from: the last one is refused: %s",
+			  erofs_uapi16_esc(name),
+			  uapi16_refused_name(refused));
+	else
+		erofs_err("%s: no source to take the data from: mkfs.erofs takes files below the data directory and literals",
+			  erofs_uapi16_esc(name));
+	return -EOPNOTSUPP;
+}
+
 /* Takes the data of a regular file from the first source that can be taken. */
 static int erofs_uapi16_load_data(struct erofs_uapi16_ctx *ctx,
 				  struct erofs_inode *inode,
@@ -765,6 +841,8 @@ static int erofs_uapi16_load_data(struct erofs_uapi16_ctx *ctx,
 	ctx->why_err = 0;
 	for (i = 0; i < ARRAY_SIZE(kinds); ++i) {
 		accept = kinds[i] | EROFS_UAPI16_JUDGE;
+		if (!ctx->st->verified)
+			accept |= UAPI16_ACCEPT_UNVERIFIABLE;
 		cursor = 0;
 		while ((ret = uapi16_file_object_next_source(o, accept, &cursor,
 							     &s, sizeof(s))) > 0) {
@@ -794,14 +872,7 @@ static int erofs_uapi16_load_data(struct erofs_uapi16_ctx *ctx,
 			  erofs_uapi16_esc(name), ctx->why);
 		return ctx->why_err;
 	}
-	if (refused != UAPI16_REFUSED_NONE)
-		erofs_err("%s: no source to take the data from: the last one is refused: %s",
-			  erofs_uapi16_esc(name),
-			  uapi16_refused_name(refused));
-	else
-		erofs_err("%s: no source to take the data from: mkfs.erofs takes files below the data directory and literals",
-			  erofs_uapi16_esc(name));
-	return -EOPNOTSUPP;
+	return erofs_uapi16_no_source(name, refused);
 }
 
 static int erofs_uapi16_load_symlink(struct erofs_inode *inode,
@@ -1504,6 +1575,842 @@ static int erofs_uapi16_hash_signed_part(const void *data, size_t size,
 	return uapi16_sha256_context_update(sha256, data, size);
 }
 
+#ifdef HAVE_UAPI16_VERIFY
+/* the signers of a pkcs7 signature that are tried */
+#define EROFS_UAPI16_MAX_SIGNERS	8
+
+/*
+ * What a signature of the manifest has to be made with: the key of one of
+ * the certificates of --uapi16-verify, each trusted on its own and without a
+ * chain, as systemd trusts the certificates of UAPI.16 manifests.  Which
+ * digest a signature uses is only known once the signatures are read, after
+ * the signed part, so the signed part runs through a digest of each that a
+ * signature can use and is never kept.
+ */
+struct erofs_uapi16_verifier {
+	X509 **certs;
+	unsigned int ncerts;
+	/* the SHA-256 of each certificate, which the key of a signature names */
+	u8 (*fprs)[32];
+	BIO *digests;
+	const char *manifest;
+	u64 now_usec;
+	/* the signature objects have begun */
+	bool in_signatures;
+	/* --hard-dereference, and the inode tokens of the files seen so far */
+	bool hard_dereference;
+	void *tokens;
+	/* the first mechanism other than pkcs7 that can be printed */
+	char other[32];
+	/* the certificate of the signature that verified */
+	X509 *signer;
+};
+
+static int erofs_uapi16_ssl_error(const char *str, size_t len, void *what)
+{
+	if (len && str[len - 1] == '\n')
+		--len;
+	erofs_dbg("%s: %.*s", (const char *)what, (int)len, str);
+	return 1;
+}
+
+/* Hands what OpenSSL says went wrong to the debug output, and clears it. */
+static void erofs_uapi16_ssl_errors(const char *what)
+{
+	ERR_print_errors_cb(erofs_uapi16_ssl_error, (void *)what);
+	ERR_clear_error();
+}
+
+static void erofs_uapi16_verifier_free(struct erofs_uapi16_verifier *v)
+{
+	unsigned int i;
+
+	for (i = 0; i < v->ncerts; ++i)
+		X509_free(v->certs[i]);
+	free(v->certs);
+	free(v->fprs);
+	BIO_free_all(v->digests);
+	tdestroy(v->tokens, free);
+}
+
+/* What is wrong with a certificate for signing manifests, as for systemd. */
+static const char *erofs_uapi16_cert_problem(X509 *cert)
+{
+	u32 flags = X509_get_extension_flags(cert);
+	EVP_PKEY *key = X509_get0_pubkey(cert);
+
+	if (flags & EXFLAG_INVALID)
+		return "has an invalid extension";
+	/* RFC 5280 4.2: one that isn't understood can't be critical */
+	if (flags & EXFLAG_CRITICAL)
+		return "has a critical extension that isn't understood";
+	if ((flags & EXFLAG_XKUSAGE) &&
+	    !(X509_get_extended_key_usage(cert) & (XKU_CODE_SIGN | XKU_ANYEKU)))
+		return "is not for code signing";
+	if ((flags & EXFLAG_KUSAGE) &&
+	    !(X509_get_key_usage(cert) & KU_DIGITAL_SIGNATURE))
+		return "doesn't allow digital signatures";
+	if (!key)
+		return "has a key that libcrypto can't read";
+	if (EVP_PKEY_security_bits(key) < 112)
+		return "has a key of less than 112 bits of security";
+	return NULL;
+}
+
+/* Takes the certificates in PEM from `file`, at least one. */
+static int erofs_uapi16_load_certs(struct erofs_uapi16_verifier *v,
+				   const char *file)
+{
+	const char *problem;
+	unsigned int len;
+	u8 (*fprs)[32];
+	X509 **certs;
+	X509 *cert;
+	BIO *in;
+	int ret = 0;
+
+	in = BIO_new_file(file, "r");
+	if (!in) {
+		ret = errno ? -errno : -EIO;
+		erofs_uapi16_ssl_errors(file);
+		erofs_err("failed to open certificates %s: %s", file,
+			  erofs_strerror(ret));
+		return ret;
+	}
+	ERR_clear_error();
+	while ((cert = PEM_read_bio_X509(in, NULL, NULL, NULL))) {
+		problem = erofs_uapi16_cert_problem(cert);
+		if (problem) {
+			erofs_err("certificate %u of %s %s", v->ncerts + 1,
+				  file, problem);
+			X509_free(cert);
+			ret = -EINVAL;
+			goto out;
+		}
+		certs = realloc(v->certs, (v->ncerts + 1) * sizeof(*certs));
+		if (certs)
+			v->certs = certs;
+		fprs = realloc(v->fprs, (v->ncerts + 1) * sizeof(*fprs));
+		if (fprs)
+			v->fprs = fprs;
+		if (!certs || !fprs ||
+		    !X509_digest(cert, EVP_sha256(), v->fprs[v->ncerts], &len)) {
+			X509_free(cert);
+			ret = -ENOMEM;
+			goto out;
+		}
+		v->certs[v->ncerts++] = cert;
+	}
+	/* the end of the file shows as a PEM block that isn't there */
+	if (!v->ncerts ||
+	    ERR_GET_REASON(ERR_peek_last_error()) != PEM_R_NO_START_LINE) {
+		erofs_uapi16_ssl_errors(file);
+		erofs_err("%s has no certificates in PEM, or a broken one", file);
+		ret = -EINVAL;
+	}
+out:
+	ERR_clear_error();
+	BIO_free(in);
+	return ret;
+}
+
+/* Adds a digest of `md` to those that the signed part runs through. */
+static int erofs_uapi16_add_digest(struct erofs_uapi16_verifier *v,
+				   const EVP_MD *md)
+{
+	BIO *b = BIO_new(BIO_f_md());
+
+	if (!b || BIO_set_md(b, md) <= 0) {
+		BIO_free(b);
+		return -ENOMEM;
+	}
+	v->digests = BIO_push(b, v->digests);
+	return 0;
+}
+
+/* The digests that a signature of the manifest can use. */
+static int erofs_uapi16_verifier_init(struct erofs_uapi16_verifier *v)
+{
+	int ret;
+
+	v->digests = BIO_new(BIO_s_null());
+	if (!v->digests)
+		return -ENOMEM;
+	ret = erofs_uapi16_add_digest(v, EVP_sha256());
+	if (!ret)
+		ret = erofs_uapi16_add_digest(v, EVP_sha384());
+	if (!ret)
+		ret = erofs_uapi16_add_digest(v, EVP_sha512());
+	return ret;
+}
+
+/* Feeds the signed part of the manifest to the digests of the verifier. */
+static int erofs_uapi16_feed_verifier(const void *data, size_t size, void *p)
+{
+	struct erofs_uapi16_verifier *v = p;
+
+	if (size > INT_MAX)
+		return -E2BIG;
+	if (size && BIO_write(v->digests, data, size) != (int)size)
+		return -EIO;
+	return 0;
+}
+
+/* The SHA-256 of the signed part, from the digest the verifier took of it. */
+static int erofs_uapi16_signed_sha256(struct erofs_uapi16_verifier *v,
+				      u8 *out)
+{
+	EVP_MD_CTX *mctx, *copy = NULL;
+	unsigned int len = 0;
+	EVP_MD *md;
+	BIO *b;
+	int ret = -EIO;
+
+	for (b = BIO_find_type(v->digests, BIO_TYPE_MD); b;
+	     b = BIO_find_type(BIO_next(b), BIO_TYPE_MD)) {
+		if (BIO_get_md(b, &md) <= 0 || EVP_MD_type(md) != NID_sha256)
+			continue;
+		copy = EVP_MD_CTX_new();
+		if (copy && BIO_get_md_ctx(b, &mctx) > 0 &&
+		    EVP_MD_CTX_copy_ex(copy, mctx) &&
+		    EVP_DigestFinal_ex(copy, out, &len) && len == 32)
+			ret = 0;
+		break;
+	}
+	EVP_MD_CTX_free(copy);
+	ERR_clear_error();
+	return ret;
+}
+
+/* The contentType of the signed attributes of `si`, or NULL. */
+static const ASN1_OBJECT *erofs_uapi16_content_type(CMS_SignerInfo *si)
+{
+	return CMS_signed_get0_data_by_OBJ(si,
+					   OBJ_nid2obj(NID_pkcs9_contentType),
+					   -3, V_ASN1_OBJECT);
+}
+
+/*
+ * Whether a signer that used the digest `md` can vouch with the key of `cert`.
+ * CMS doesn't sign which digest that is (RFC 6211), so it's pinned per key:
+ * to the one digest the RFC for the algorithm of the key in CMS requires or
+ * has every implementation support, and for EC and RSA to a SHA-2 at least as
+ * strong as the key, by NIST SP 800-57.
+ */
+static bool erofs_uapi16_digest_fits(X509 *cert, int md)
+{
+	static const struct {
+		const char *type;
+		int md;
+	} pinned[] = {
+		{ "ED25519", NID_sha512 },		/* RFC 8419 */
+		{ "ML-DSA-44", NID_sha512 },		/* RFC 9882 */
+		{ "ML-DSA-65", NID_sha512 },
+		{ "ML-DSA-87", NID_sha512 },
+		{ "SLH-DSA-SHA2-128s", NID_sha256 },	/* RFC 9814 */
+		{ "SLH-DSA-SHA2-128f", NID_sha256 },
+		{ "SLH-DSA-SHA2-192s", NID_sha512 },
+		{ "SLH-DSA-SHA2-192f", NID_sha512 },
+		{ "SLH-DSA-SHA2-256s", NID_sha512 },
+		{ "SLH-DSA-SHA2-256f", NID_sha512 },
+	};
+	EVP_PKEY *key = X509_get0_pubkey(cert);
+	unsigned int i;
+	int bits;
+
+	/* libcrypto takes RSA with a SHA-2 for that SHA-2 */
+	if (md == NID_sha256WithRSAEncryption)
+		md = NID_sha256;
+	else if (md == NID_sha384WithRSAEncryption)
+		md = NID_sha384;
+	else if (md == NID_sha512WithRSAEncryption)
+		md = NID_sha512;
+	for (i = 0; i < ARRAY_SIZE(pinned); ++i)
+		if (EVP_PKEY_is_a(key, pinned[i].type))
+			return md == pinned[i].md;
+	if (EVP_PKEY_is_a(key, "EC")) {
+		/* 128, 192 and 256 for P-256, P-384 and P-521 */
+		bits = EVP_PKEY_security_bits(key);
+	} else if (EVP_PKEY_is_a(key, "RSA")) {
+		/* OpenSSL has 152 bits for RSA-4096, SP 800-57 has 128 */
+		bits = EVP_PKEY_bits(key);
+		bits = bits >= 15360 ? 256 : bits >= 7680 ? 192 :
+		       bits >= 3072 ? 128 : 112;
+	} else {
+		return false;
+	}
+	switch (md) {
+	case NID_sha256:
+		return bits <= 128;
+	case NID_sha384:
+		return bits <= 192;
+	case NID_sha512:
+		return bits <= 256;
+	}
+	return false;
+}
+
+/*
+ * Whether `sig`, a pkcs7 signature, is a signature of the signed part by the
+ * key of one of the certificates.  Returns that certificate, or NULL.
+ */
+static X509 *erofs_uapi16_verify_signature(struct erofs_uapi16_verifier *v,
+					   const uapi16_signature_object *sig)
+{
+	const unsigned char *data, *der;
+	unsigned char *der2 = NULL;
+	CMS_ContentInfo *cms = NULL;
+	const ASN1_OBJECT *type, *digest;
+	const void *key, *p;
+	size_t keylen, len;
+	X509 *signer = NULL;
+	CMS_SignerInfo *si;
+	X509_ALGOR *alg;
+	const char *why;
+	unsigned int i;
+	int j, nsis, md;
+	bool attrs;
+
+	if (uapi16_signature_object_data(sig, &p, &len) < 0 || len > INT_MAX)
+		return NULL;
+	data = p;
+	/* an empty key names no key, as for systemd */
+	if (uapi16_signature_object_key(sig, &key, &keylen) < 0 || !keylen)
+		key = NULL;
+	der = data;
+	cms = d2i_CMS_ContentInfo(NULL, &der, len);
+	if (!cms)
+		goto out;
+	/*
+	 * Nothing behind it, nothing that OpenSSL doesn't write back byte for
+	 * byte, which keeps out BER wherever OpenSSL decodes it, and a
+	 * detached SignedData over data.
+	 */
+	if (der != data + len)
+		why = "has data behind it";
+	else if (i2d_CMS_ContentInfo(cms, &der2) != (int)len ||
+		 memcmp(der2, data, len))
+		why = "is not in DER";
+	else if (OBJ_obj2nid(CMS_get0_type(cms)) != NID_pkcs7_signed)
+		why = "is not SignedData";
+	else if (OBJ_obj2nid(CMS_get0_eContentType(cms)) != NID_pkcs7_data)
+		why = "is not over data";
+	else if (CMS_is_detached(cms) != 1)
+		why = "is not detached";
+	else
+		why = NULL;
+	if (why) {
+		erofs_dbg("a pkcs7 signature of %s %s", v->manifest, why);
+		goto out;
+	}
+	/* a manifest is signed by one signer per signature */
+	nsis = sk_CMS_SignerInfo_num(CMS_get0_SignerInfos(cms));
+	if (nsis > EROFS_UAPI16_MAX_SIGNERS) {
+		erofs_dbg("a pkcs7 signature of %s has %d signers, more than %d, and isn't tried",
+			  v->manifest, nsis, EROFS_UAPI16_MAX_SIGNERS);
+		goto out;
+	}
+	for (j = 0; j < nsis && !signer; ++j) {
+		si = sk_CMS_SignerInfo_value(CMS_get0_SignerInfos(cms), j);
+		CMS_SignerInfo_get0_algs(si, NULL, NULL, &alg, NULL);
+		X509_ALGOR_get0(&digest, NULL, NULL, alg);
+		md = OBJ_obj2nid(digest);
+		/*
+		 * With signed attributes the signature covers those, and they
+		 * carry the type and the digest of what was signed, as for
+		 * CMS_verify().
+		 */
+		attrs = CMS_signed_get_attr_count(si) >= 0;
+		if (attrs) {
+			type = erofs_uapi16_content_type(si);
+			if (!type || OBJ_obj2nid(type) != NID_pkcs7_data) {
+				erofs_dbg("signer %d of a pkcs7 signature of %s has no contentType attribute of data",
+					  j, v->manifest);
+				continue;
+			}
+		}
+		for (i = 0; i < v->ncerts && !signer; ++i) {
+			/* one that names its key is only tried with that */
+			if (key && (keylen != sizeof(v->fprs[i]) ||
+				    memcmp(key, v->fprs[i], keylen)))
+				continue;
+			if (!erofs_uapi16_digest_fits(v->certs[i], md)) {
+				erofs_dbg("signer %d of a pkcs7 signature of %s uses %s, which isn't taken with the key of certificate %u",
+					  j, v->manifest,
+					  OBJ_nid2sn(md), i + 1);
+				continue;
+			}
+			/* our certificate, whatever the signature carries */
+			CMS_SignerInfo_set1_signer_cert(si, v->certs[i]);
+			if ((!attrs || CMS_SignerInfo_verify(si) > 0) &&
+			    CMS_SignerInfo_verify_content(si, v->digests) > 0)
+				signer = v->certs[i];
+		}
+	}
+out:
+	OPENSSL_free(der2);
+	CMS_ContentInfo_free(cms);
+	if (!signer)
+		erofs_uapi16_ssl_errors("pkcs7 signature");
+	ERR_clear_error();
+	return signer;
+}
+
+/* Whether a mechanism can go into a message as it is. */
+static bool erofs_uapi16_printable(const char *s)
+{
+	size_t n;
+
+	for (n = 0; s[n]; ++n)
+		if (n >= 31 || (unsigned char)s[n] < 0x20 ||
+		    (unsigned char)s[n] > 0x7e)
+			return false;
+	return true;
+}
+
+/*
+ * Whether `sig` has a key field that isn't the SHA-256 of one of the
+ * certificates, so that it isn't tried: a key field only ever narrows the
+ * certificates a signature is tried with.
+ */
+static bool erofs_uapi16_other_key(struct erofs_uapi16_verifier *v,
+				   const uapi16_signature_object *sig)
+{
+	const void *key;
+	size_t keylen;
+	unsigned int i;
+
+	/* an empty key names no key, as for systemd */
+	if (uapi16_signature_object_key(sig, &key, &keylen) < 0 || !keylen)
+		return false;
+	if (keylen != sizeof(v->fprs[0])) {
+		erofs_dbg("a pkcs7 signature of %s has a key field of %zu bytes, not a SHA-256",
+			  v->manifest, keylen);
+		return true;
+	}
+	for (i = 0; i < v->ncerts; ++i)
+		if (!memcmp(key, v->fprs[i], keylen))
+			return false;
+	erofs_dbg("a pkcs7 signature of %s names a key that none of the certificates has",
+		  v->manifest);
+	return true;
+}
+
+/*
+ * Judges a pkcs7 signature of the manifest for libuapi16, which only takes
+ * the manifest once one verified.  One whose key field names none of the
+ * certificates is another key's, and decides nothing here.
+ */
+static int erofs_uapi16_judge_signature(const uapi16_signature_object *sig,
+					void *p, uapi16_verdict_t *verdict)
+{
+	struct erofs_uapi16_verifier *v = p;
+	X509 *signer;
+
+	if (erofs_uapi16_other_key(v, sig)) {
+		*verdict = UAPI16_VERDICT_DECLINED;
+		return 0;
+	}
+	/* *verdict is UAPI16_VERDICT_BAD unless it verifies */
+	signer = erofs_uapi16_verify_signature(v, sig);
+	if (signer) {
+		v->signer = signer;
+		*verdict = UAPI16_VERDICT_VERIFIED;
+	}
+	return 0;
+}
+
+/* The digests take the signed part, and the signatures are judged by it. */
+static const uapi16_verifier_ops_t erofs_uapi16_verifier_ops = {
+	.signed_part = erofs_uapi16_feed_verifier,
+	.verify = erofs_uapi16_judge_signature,
+};
+
+static const char *const erofs_uapi16_mechanisms[] = { "pkcs7" };
+
+/* Notes the first other mechanism for a manifest without a pkcs7 signature. */
+static void erofs_uapi16_note_mechanism(struct erofs_uapi16_verifier *v,
+					const uapi16_signature_object *sig)
+{
+	const char *mechanism;
+
+	if (v->other[0] ||
+	    uapi16_signature_object_mechanism(sig, &mechanism) < 0)
+		return;
+	if (strcmp(mechanism, "pkcs7") && erofs_uapi16_printable(mechanism))
+		memcpy(v->other, mechanism, strlen(mechanism) + 1);
+}
+
+/*
+ * Whether the regular file `o` has a source that the build takes, which for
+ * a verified manifest is one that a hash in the manifest covers, as that is
+ * what a signature vouches for.  Otherwise it's refused with the message of
+ * the build, but before the image is opened.
+ */
+static int erofs_uapi16_check_hashed(const uapi16_file_object *o,
+				     const char *name)
+{
+	static const uapi16_accept_flags_t kinds[] = {
+		UAPI16_ACCEPT_LITERAL, UAPI16_ACCEPT_FILE,
+	};
+	uapi16_refused_t refused = UAPI16_REFUSED_NONE;
+	uapi16_accept_flags_t accept;
+	uapi16_source_t s;
+	unsigned int i;
+	size_t cursor;
+	u64 size;
+	int ret;
+
+	if (uapi16_file_object_size(o, &size) >= 0 && !size)
+		return 0;
+	/* in the order the build goes through them */
+	for (i = 0; i < ARRAY_SIZE(kinds); ++i) {
+		accept = kinds[i] | EROFS_UAPI16_JUDGE;
+		cursor = 0;
+		while ((ret = uapi16_file_object_next_source(o, accept, &cursor,
+							     &s, sizeof(s))) > 0) {
+			if (s.refused == UAPI16_REFUSED_NONE)
+				return 0;
+			refused = s.refused;
+		}
+		if (ret < 0)
+			return ret;
+	}
+	return erofs_uapi16_no_source(name, refused);
+}
+
+static int erofs_uapi16_cmp_token(const void *a, const void *b)
+{
+	const uapi16_inode_token_t *x = a, *y = b;
+
+	return *x < *y ? -1 : *x > *y;
+}
+
+/*
+ * Whether the build takes the data of the file `o` from its own sources.  A
+ * later name of a file, one whose inode token an earlier name has, gets the
+ * data of the first name instead, unless --hard-dereference makes each name
+ * a file of its own.  Returns 1 or 0, or -errno.
+ */
+static int erofs_uapi16_own_data(struct erofs_uapi16_verifier *v,
+				 const uapi16_file_object *o)
+{
+	uapi16_inode_token_t *token, **found;
+
+	if (v->hard_dereference)
+		return 1;
+	token = malloc(sizeof(*token));
+	if (!token)
+		return -ENOMEM;
+	/* -ENODATA says that the file has no other name */
+	if (uapi16_file_object_inode_token(o, token) < 0) {
+		free(token);
+		return 1;
+	}
+	found = tsearch(token, &v->tokens, erofs_uapi16_cmp_token);
+	if (!found) {
+		free(token);
+		return -ENOMEM;
+	}
+	if (*found != token) {
+		free(token);
+		return 0;
+	}
+	return 1;
+}
+
+/*
+ * Reads what the reader has of the manifest until it needs more: judges the
+ * validity of each object, as the build does.  The verifier judges the pkcs7
+ * signatures as the reader reads them.
+ */
+static int erofs_uapi16_verify_read(struct erofs_uapi16_verifier *v,
+				    uapi16_reader *reader,
+				    uapi16_file_object **o,
+				    uapi16_signature_object **sig,
+				    uapi16_error **e)
+{
+	const uapi16_file_object *root;
+	const char *name;
+	u32 type;
+	int ret;
+
+	for (;;) {
+		if (v->in_signatures) {
+			ret = uapi16_reader_next_signature(reader, sig, e);
+			if (ret != UAPI16_READ_SIGNATURE)
+				return ret;
+			erofs_uapi16_note_mechanism(v, *sig);
+			continue;
+		}
+		ret = uapi16_reader_next(reader, o, e);
+		if (ret == UAPI16_READ_SIGNATURES_BEGIN) {
+			v->in_signatures = true;
+			continue;
+		}
+		if (ret == UAPI16_READ_ROOT) {
+			ret = uapi16_reader_root(reader, &root);
+			if (ret < 0)
+				return ret;
+			ret = uapi16_file_object_check_validity(root,
+								v->now_usec, e);
+			if (ret < 0)
+				return ret;
+			continue;
+		}
+		if (ret != UAPI16_READ_FILE)
+			return ret;
+		ret = uapi16_file_object_check_validity(*o, v->now_usec, e);
+		if (ret < 0)
+			return ret;
+		if (uapi16_file_object_type(*o, &type) < 0 || type == S_IFDIR)
+			continue;
+		ret = erofs_uapi16_own_data(v, *o);
+		if (ret <= 0) {
+			if (ret)
+				return ret;
+			continue;
+		}
+		if (type != S_IFREG)
+			continue;
+		ret = uapi16_file_object_name(*o, &name);
+		if (ret >= 0)
+			ret = erofs_uapi16_check_hashed(*o, name);
+		if (ret)
+			return ret;
+	}
+}
+
+/*
+ * A file without a name for the copy of the manifest, which only mkfs.erofs
+ * can reach.  A file system without O_TMPFILE gets one whose name is gone
+ * right away.
+ */
+static int erofs_uapi16_tmpfile(const char *dir)
+{
+	char path[PATH_MAX];
+	int fd, ret;
+
+	fd = open(dir, O_TMPFILE | O_RDWR | O_EXCL | O_CLOEXEC, 0600);
+	if (fd >= 0)
+		return fd;
+	if (snprintf(path, sizeof(path), "%s/erofs-uapi16.XXXXXX", dir) >=
+	    (int)sizeof(path))
+		return -ENAMETOOLONG;
+	fd = mkostemp(path, O_CLOEXEC);
+	if (fd < 0)
+		return -errno;
+	if (unlink(path)) {
+		ret = -errno;
+		close(fd);
+		return ret;
+	}
+	return fd;
+}
+
+static int erofs_uapi16_write(int fd, const char *buf, size_t len)
+{
+	ssize_t n;
+
+	while (len) {
+		n = write(fd, buf, len);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0)
+			return n < 0 ? -errno : -EIO;
+		buf += n;
+		len -= n;
+	}
+	return 0;
+}
+
+/*
+ * Says why the reader refused the manifest at its end for its signatures, and
+ * returns whether it did.  What libuapi16 counted of them goes to the debug
+ * output.
+ */
+static bool erofs_uapi16_signature_error(struct erofs_uapi16_verifier *v,
+					 const char *certs, uapi16_error *e)
+{
+	switch (uapi16_error_kind(e)) {
+	case UAPI16_ERROR_UNSIGNED:
+		if (!v->in_signatures)
+			erofs_err("UAPI.16 manifest %s is not signed",
+				  v->manifest);
+		else if (v->other[0])
+			erofs_err("UAPI.16 manifest %s has no pkcs7 signature, only signatures of other mechanisms, such as %s",
+				  v->manifest, v->other);
+		else
+			erofs_err("UAPI.16 manifest %s has no pkcs7 signature, only signatures of other mechanisms",
+				  v->manifest);
+		break;
+	case UAPI16_ERROR_NOT_VERIFIED:
+		erofs_err("no pkcs7 signature of UAPI.16 manifest %s verifies against the certificates of %s",
+			  v->manifest, certs);
+		break;
+	default:
+		return false;
+	}
+	erofs_dbg("%s", uapi16_error_message(e));
+	return true;
+}
+
+/*
+ * Verifies that a pkcs7 signature of the manifest was made with the key of
+ * one of the certificates in u->certs, before anything is built from it.
+ * The manifest is copied into a file of its own while it is read, as it is
+ * read once from its start and can come through a pipe.  The build reads
+ * that copy then, and refuses it where it doesn't hold what was verified.
+ */
+int erofs_uapi16_verify(struct erofs_uapi16 *u)
+{
+	const char *tmpdir = getenv("TMPDIR");
+	struct erofs_uapi16_verifier v = {
+		.manifest = u->manifest,
+		.hard_dereference = u->hard_dereference,
+	};
+	size_t pos = 0, avail = 0, taken;
+	uapi16_signature_object *sig = NULL;
+	struct erofs_uapi16_state *st;
+	uapi16_file_object *o = NULL;
+	uapi16_reader *reader = NULL;
+	int in = -1, fd = -1, ret;
+	uapi16_error *e = NULL;
+	bool eof = false;
+	ssize_t n;
+
+	if (!tmpdir || !*tmpdir)
+		tmpdir = "/tmp";
+	st = erofs_uapi16_get_state(u);
+	if (!st)
+		return -ENOMEM;
+	ret = erofs_uapi16_now(st, &v.now_usec);
+	if (!ret)
+		ret = erofs_uapi16_load_certs(&v, u->certs);
+	if (!ret)
+		ret = erofs_uapi16_verifier_init(&v);
+	if (ret)
+		goto out;
+
+	in = open(u->manifest, O_RDONLY | O_CLOEXEC);
+	if (in < 0) {
+		ret = -errno;
+		erofs_err("failed to open UAPI.16 manifest %s: %s",
+			  u->manifest, erofs_strerror(ret));
+		goto out;
+	}
+	fd = erofs_uapi16_tmpfile(tmpdir);
+	if (fd < 0) {
+		ret = fd;
+		erofs_err("failed to create a temporary file in %s: %s", tmpdir,
+			  erofs_strerror(ret));
+		goto out;
+	}
+	ret = uapi16_reader_new(&reader);
+	if (ret < 0)
+		goto out;
+	/* the end of the manifest takes a pkcs7 signature that verified */
+	ret = uapi16_reader_set_verifier(reader, erofs_uapi16_mechanisms,
+					 ARRAY_SIZE(erofs_uapi16_mechanisms),
+					 &erofs_uapi16_verifier_ops,
+					 sizeof(erofs_uapi16_verifier_ops), &v);
+	if (ret < 0)
+		goto out;
+
+	/* what isn't a manifest ends the copy right where the reader says so */
+	for (;;) {
+		ret = erofs_uapi16_verify_read(&v, reader, &o, &sig, &e);
+		if (ret != -EAGAIN)
+			break;
+		if (eof) {
+			erofs_err("UAPI.16 manifest %s ends too early", u->manifest);
+			ret = -EIO;
+			goto out;
+		}
+		if (!avail) {
+			n = read(in, st->buf, EROFS_UAPI16_BUFSIZE);
+			if (n < 0 && errno == EINTR)
+				continue;
+			if (n < 0) {
+				ret = -errno;
+				erofs_err("failed to read UAPI.16 manifest %s: %s",
+					  u->manifest, erofs_strerror(ret));
+				goto out;
+			}
+			if (!n) {
+				ret = uapi16_reader_feed_end(reader);
+				if (ret < 0)
+					goto out;
+				eof = true;
+				continue;
+			}
+			ret = erofs_uapi16_write(fd, st->buf, n);
+			if (ret) {
+				erofs_err("failed to copy UAPI.16 manifest %s: %s",
+					  u->manifest, erofs_strerror(ret));
+				goto out;
+			}
+			pos = 0;
+			avail = n;
+		}
+		ret = uapi16_reader_feed(reader, st->buf + pos, avail, &taken,
+					 &e);
+		if (ret < 0)
+			goto out;
+		if (!taken) {
+			erofs_err("uapi16_reader_feed() took nothing of %s",
+				  u->manifest);
+			ret = -EIO;
+			goto out;
+		}
+		pos += taken;
+		avail -= taken;
+	}
+	if (ret < 0) {
+		if (e && erofs_uapi16_signature_error(&v, u->certs, e)) {
+			uapi16_error_free(e);
+			e = NULL;
+		}
+		goto out;
+	}
+	if (ret != UAPI16_READ_END) {
+		erofs_err("unexpected %d from reading UAPI.16 manifest %s", ret,
+			  u->manifest);
+		ret = -EIO;
+		goto out;
+	}
+
+	if (erofs_uapi16_signed_sha256(&v, st->signed_sha256)) {
+		erofs_err("failed to take the SHA-256 of UAPI.16 manifest %s",
+			  u->manifest);
+		ret = -EIO;
+	} else {
+		char *name = X509_NAME_oneline(X509_get_subject_name(v.signer),
+					       NULL, 0);
+
+		erofs_info("UAPI.16 manifest %s is signed by %s", u->manifest,
+			   name ?: "?");
+		OPENSSL_free(name);
+		st->verified = true;
+		st->manifest = fd;
+		fd = -1;
+		ret = 0;
+	}
+out:
+	if (e)
+		erofs_uapi16_lib_error(e);
+	uapi16_signature_object_free(sig);
+	uapi16_file_object_free(o);
+	uapi16_reader_free(reader);
+	if (fd >= 0)
+		close(fd);
+	if (in >= 0)
+		close(in);
+	erofs_uapi16_verifier_free(&v);
+	return ret;
+}
+#endif
+
 int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
 {
 	struct erofs_uapi16_ctx ctx = { .im = im };
@@ -1517,19 +2424,17 @@ int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
 	uapi16_error *e = NULL;
 	bool derive_uuid = false;
 	uapi16_order_t order;
-	struct timespec ts;
 	int fd = -1, ret;
 
 	/* what the data of the files needs until erofs_uapi16_close() */
-	st = calloc(1, sizeof(*st));
+	st = erofs_uapi16_get_state(u);
 	if (!st)
 		return -ENOMEM;
-	st->datadir = -1;
-	u->state = st;
 	ctx.st = st;
-	st->buf = malloc(EROFS_UAPI16_BUFSIZE);
-	if (!st->buf)
-		return -ENOMEM;
+	if (u->certs && !st->verified) {
+		erofs_err("UAPI.16 manifest %s isn't verified", u->manifest);
+		return -EKEYREJECTED;
+	}
 	st->datadir = open(im->params->source,
 			   O_PATH | O_DIRECTORY | O_CLOEXEC);
 	if (st->datadir < 0) {
@@ -1539,13 +2444,9 @@ int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
 		return ret;
 	}
 	erofs_uapi16_probe_openat2(st);
-	/* the validity of the manifest and its files is judged at this time */
-	if (clock_gettime(CLOCK_REALTIME, &ts)) {
-		ret = -errno;
-		erofs_err("failed to get the time: %s", erofs_strerror(ret));
+	ret = erofs_uapi16_now(st, &ctx.now_usec);
+	if (ret)
 		return ret;
-	}
-	ctx.now_usec = (u64)ts.tv_sec * 1000000 + ts.tv_nsec / 1000;
 
 	/*
 	 * Without fsUUID the UUID comes from the signed part of the manifest,
@@ -1556,12 +2457,22 @@ int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
 	ret = uapi16_sha256_context_new(&sha256);
 	if (ret < 0)
 		goto out;
-	fd = open(u->manifest, O_RDONLY | O_CLOEXEC);
-	if (fd < 0) {
-		ret = -errno;
-		erofs_err("failed to open UAPI.16 manifest %s: %s",
-			  u->manifest, erofs_strerror(ret));
-		goto out;
+	if (st->verified) {
+		/* the copy whose signature erofs_uapi16_verify() verified */
+		fd = st->manifest;
+		st->manifest = -1;
+		if (lseek(fd, 0, SEEK_SET) < 0) {
+			ret = -errno;
+			goto out;
+		}
+	} else {
+		fd = open(u->manifest, O_RDONLY | O_CLOEXEC);
+		if (fd < 0) {
+			ret = -errno;
+			erofs_err("failed to open UAPI.16 manifest %s: %s",
+				  u->manifest, erofs_strerror(ret));
+			goto out;
+		}
 	}
 	ret = uapi16_reader_open(fd, &reader, &e);
 	if (ret < 0)
@@ -1602,7 +2513,7 @@ int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
 		if (ret)
 			break;
 	}
-	/* mkfs.erofs verifies no signature, so pass over them */
+	/* erofs_uapi16_verify() verifies them where asked to */
 	if (ret == UAPI16_READ_SIGNATURES_BEGIN)
 		ret = uapi16_reader_next(reader, &o, &e);
 	if (ret < 0)
@@ -1618,10 +2529,20 @@ int erofs_uapi16_build_tree(struct erofs_importer *im, struct erofs_uapi16 *u)
 		if (ret)
 			goto out;
 	}
-	if (derive_uuid) {
+	if (derive_uuid || st->verified) {
 		ret = uapi16_sha256_context_finish(sha256, &digest);
 		if (ret < 0)
 			goto out;
+	}
+	/* the copy has to hold what erofs_uapi16_verify() verified */
+	if (st->verified && memcmp(digest.bytes, st->signed_sha256,
+				   sizeof(digest.bytes))) {
+		erofs_err("the copy of UAPI.16 manifest %s changed after it was verified",
+			  u->manifest);
+		ret = -EKEYREJECTED;
+		goto out;
+	}
+	if (derive_uuid) {
 		memcpy(sbi->uuid, digest.bytes, sizeof(sbi->uuid));
 		/* an RFC 9562 UUID of version 8 */
 		sbi->uuid[6] = (sbi->uuid[6] & 0x0f) | 0x80;
@@ -1655,6 +2576,8 @@ void erofs_uapi16_close(struct erofs_uapi16 *u)
 		return;
 	if (st->datadir >= 0)
 		close(st->datadir);
+	if (st->manifest >= 0)
+		close(st->manifest);
 	tdestroy(st->packs, free);
 	free(st->buf);
 	free(st);

-- 
2.53.0


