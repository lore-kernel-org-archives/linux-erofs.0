Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7857606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APISehg0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmr2xVNz2yQJ;
	Tue, 08 Dec 2026 04:21:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664108;
	cv=none; b=hqZEs4DCOXWAvF401UPDsKK1ju9/QNTkNvaDvrbc9Jq/d77/uoWgY8Y+brM2mxopJ9z/N0psLhd3DLp7dBBed9uRmYC3UyqkrXmyKrM8+ycXefyl4QmlFKpmNA69dPpJxLYm3794nK8AbXiBZHyldqVAeLiym6CSKOwhyZJENICCCQVSDWmrbJgwV7U6JmXJL3uwIyynH1b6fGfAcwjJpalmrpRiqHR57/Qf6MiTezPViZbAyNr4Ygouo0JcXaaEKImjUgnOPRITcElsEavqz82tarYWFUJJ1VL+LJm0rV+ER4GMRtT8mRaA6MniHT16EX9iqjd6VJa3gBVi8UnwrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664108; c=relaxed/relaxed;
	bh=t2aetAC5Rjh4laNZ8elYkINyyN5OezHHNrhpZ6FyTGY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=JjfMAuVMJRzZIxPTP28rAHLCfHkOASWdE5lA972VeSec8rwCkVnd5Ma04FvToFvyK4Vr34BG9V1FMQwBpvDuomNlUnsmMarLFen+VhWKkatxGt92K+OW2d4Mq9HQOHyM9o5n9O5ZakFusTqGvq/reRW4tKyp491p3LymejbeRtlnpMecrA9hbggQBvtaFJP7if2OB+PeFtQjrfmccH7rX1rQMXcWdhOm0bO91pO/UiafQZJiHbPAWz0Mk+gcH65q3siXJPLCkC+gQMIr6v7stCxeflPi75GFl6Jdpv0S13jLuRLNuE6hzrKRrGrQFdCGmmxzjLlk2/PIXgZN3NTCUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APISehg0; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APISehg0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmq4fxcz2yQl
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29E71408CF;
	Mon,  7 Dec 2026 17:21:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1051F00936;
	Mon,  7 Dec 2026 17:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664106;
	bh=t2aetAC5Rjh4laNZ8elYkINyyN5OezHHNrhpZ6FyTGY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=APISehg0Ai48+SIXQn0vId6qOxtQE3Wj/HNa5cBMxPfG1lubRBj1S4dmw3TmNFgBC
	 t7kPHHF+mpRb1yfTzLIVhgnPKQKkBYVDs22SQ5loz2YuMoCHv/Rmb8Bro3iR76Qpns
	 /yolmsXuPoNiTHjxjxGiGw01SYdFYXuYh8oiB0rS8Z+c/GvY3+WnCo9iZ0FoT6lD5S
	 YG3rImJY3/7noUvZCN8blTO6hCV3kM/9IQbwufpDOny2eSaMqH2eGiKyHfWYxwaHZB
	 o+fL3mgERkVqkwzLuvc+nF31kq/dMYuqIIcHrR1hKsFYxL75FzYKNiuPU6HXxoFtZ/
	 zMNEARKUIIDBg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:48 +0100
Subject: [PATCH 10/10] erofs-utils: manpage: document --uapi16-manifest and
 --uapi16-verify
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
Message-Id: <20261207-uapi16-manifest-v1-10-736f6e802064@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5898; i=brauner@kernel.org;
 h=from:subject:message-id; bh=HE23z9798XIHCQD9aBwlQC6nAtcUqDSDRuQSDFIAh1A=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFusFVsiC+/To+BP1DI5UfGcMQiiO/dKxod7js
 aqQj28EUcWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbrBQAKCRCOsFbVPuyx
 LaRgD/9lgM50cVQpdPS3vFu2wzOrw79QMzYrIwUDaYWQloNnKW3ExpjRHLsOVnwPS8HDNj+BKEc
 dy6z18Q0cIDlnALQSTOQs3naW3eSXXnDJb8ejf3a7ikUYHX2AdVU1XPuAM7yW46+g58cgGM+Yc/
 xHsrMidOfBrjbluW0CVClE7phz75BZ7z9r9HydW2YaSTT1SBAQCyFzMxu73fYZobczxbRJhXdJr
 dkhv/KOzAHa3FChmwfR7gYCvgZWlglxNJOcy7bMosfIeSWacNBMig29K9lXhROZthlmIVF3dPMH
 UUeryF4yx7ZD3iSiHaFUT+41dXnL49szrwR1TERgZzHsosQhOn0pqR2NWkipG9evjDiz5YQRpUe
 I+w9olASugoW5KvSeicVQEz7ecufGl8//+J1XZIbLatKG2E48LzvBg6hzRRXnnpbxDqDRcLj2dD
 JU6A04WOLKKrvN6VhWIg8zy5o0zOObegA6HOrCv0XzEwTXWA5aj+MPoRiQIdC1M0iZ4kZSDelFV
 cn99QLKSRFHUZ8j6gQImijUyLYXphy+bXqtlfhJMEHRyHJY4n0XI168qizmYQxvpvKOplDZcESv
 6kWKlek+FixyZQmPDY7eYTlcY7XaYp+U4tx0tICf249htz1cUooLYNq00taq2hl7ZKJFZgcwQjG
 +s5Gue7yWYHiAsQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document --uapi16-manifest and --uapi16-verify for mkfs.erofs, and list
UAPI.16 file manifests among the sources it builds images from.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 man/mkfs.erofs.1 | 102 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index a66025c..a2fa907 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -28,6 +28,9 @@ an S3 bucket or a prefix within it
 .IP \(bu 2
 an OCI image reference
 .IP \(bu 2
+the directory of the files that a UAPI.16 file manifest references, see
+\fB\-\-uapi16-manifest\fR below
+.IP \(bu 2
 other EROFS image(s), see \fIREBUILD MODE\fR below
 .RE
 .SH OPTIONS
@@ -441,6 +444,105 @@ filesystem with other data-only layers.
 \fBheaderball\fR: Generate a meta-only EROFS image from a stream identical
 to a tarball except that file data is not present after each file header.
 .TP
+.BI "\-\-uapi16-manifest=" FILE
+Generate the image from the UAPI.16 file manifest \fIFILE\fR, see
+https://uapi-group.org/specifications/specs/file_manifest/.
+\fISOURCE\fR is the directory that the files the manifest references are
+in.
+\fIFILE\fR is read once from its start, so it can be a pipe.
+
+The data of a regular file is taken from a literal in the manifest first,
+and otherwise from the files below \fISOURCE\fR in the order the manifest
+lists them.
+A file that is missing, can't be read or is too short falls back to the
+next one.
+Such a file is opened without following symbolic links.
+URLs, encoded sources and sub-manifests are not supported.
+The data is checked against the hashes in the manifest before it is
+written, and the build fails if it doesn't match.
+Data from a file below \fISOURCE\fR is read once to check it and again
+to write it, so \fISOURCE\fR must not change while \fBmkfs.erofs\fR runs.
+Data that no hash in the manifest covers is taken as it is, with a
+warning, but not with \fB\-\-uapi16-verify\fR.
+Names that share an inodeToken have to carry the same fields for the
+file, or the build fails.
+
+Without \fB\-\-uapi16-verify\fR, \fBmkfs.erofs\fR doesn't verify the
+signatures of the manifest, so verify it before building from it.
+A manifest, or a file in it, that is revoked or outside its validity
+window at the current time, whatever \fB\-T\fR or \fBSOURCE_DATE_EPOCH\fR say,
+fails the build.
+So a manifest past its window can't be built again.
+
+Fields that the manifest doesn't record default to 0755 for directories,
+0777 for symbolic links and 0644 for any other file, to UID and GID 0 and
+to the build time.
+A regular file that the manifest says is read-only and that has no mode
+gets no write permission.
+
+The UUID of the filesystem is fsUUID of the manifest.
+Without one, it is derived from the SHA-256 hash of the signed part of
+the manifest, so that signing the manifest keeps it.
+The label of the filesystem is fsLabel of the manifest.
+A new filesystem takes both from the manifest, so
+.B \-U
+and
+.B \-L
+can't override them and have to agree with them where the manifest has
+them.
+.B "\-U random"
+gives a random UUID to a manifest without fsUUID.
+
+This option cannot be used with another source, with
+.B \-\-incremental
+or with a
+.B \-\-clean
+mode other than \fBdata\fR.
+.TP
+.BI "\-\-uapi16-verify=" FILE
+Take the manifest of \fB\-\-uapi16-manifest\fR only if a pkcs7 signature of
+it was made with the key of one of the X.509 certificates in \fIFILE\fR.
+\fIFILE\fR holds them as CERTIFICATE blocks in PEM, and TRUSTED CERTIFICATE
+blocks are not read.
+Each certificate is trusted on its own, without a chain, so a CA
+certificate only trusts signatures made with its own key, not those of the
+certificates it issued.
+A certificate that says what it is for has to be for code signing and allow
+digital signatures.
+No certificate may have a critical extension that isn't understood, and
+every key needs at least 112 bits of security.
+A certificate in \fIFILE\fR that doesn't qualify fails the run.
+Certificates are not checked for their validity period or for revocation.
+Only signatures with SHA-256, SHA-384 or SHA-512 verify.
+A signature has to be a detached CMS signature over data in DER, such as
+\fBopenssl cms \-sign \-binary \-outform DER\fR makes.
+A signature whose key field isn't the SHA-256 of a certificate in
+\fIFILE\fR is passed over.
+Of the others only the first 16 pkcs7 signatures of a manifest are tried,
+and a signature with more than 8 signers isn't tried.
+A manifest without signatures, one with signatures of other mechanisms
+only, such as openpgp, and one whose pkcs7 signatures don't verify are
+refused.
+
+The validity windows and revocations of the manifest and its files are
+judged when it is verified as well.
+The signature covers the manifest, including the hashes of the data in
+it, but not the data itself, which is checked against those hashes as
+without this option.
+So a regular file whose data no hash in the manifest covers fails the
+build.
+
+The manifest is verified while it is copied into a temporary file in
+\fBTMPDIR\fR, or \fI/tmp\fR, before the image is opened, so a manifest
+that doesn't verify leaves no image behind.
+\fBTMPDIR\fR has to be a trusted directory with room for the whole
+manifest, and a manifest from a source that isn't trusted can make the copy
+as large as it likes.
+Before the signatures are checked, the verification also keeps a few dozen
+bytes in memory for each inodeToken of the manifest.
+The image is built from that copy, and a copy that changed after it was
+verified is refused.
+.TP
 .BI "\-\-uid-offset=" UIDOFFSET
 Add \fIUIDOFFSET\fR to all file UIDs.
 When this option is used together with

-- 
2.53.0


