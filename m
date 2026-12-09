Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6055606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGD+UIg+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7ZB3Y8hz2xmV;
	Thu, 10 Dec 2026 08:02:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850130;
	cv=none; b=hwPFEA7Z3/LedvEZblgXq1sW3QTL88JBWQVySISVLPyJbD2t0PDeWzd8eq66oB2KaioDz/VqYtlazy/dasIdTuqUjkvu3ZhqZMdivWRLHoBGa6lTrhID0LVg5shM+Lwc4pKN3TLUPxhGflORWCEow4nPcT7toXkwpqnA1fkDE/k9IlBPRCZ14Mooh+GltxuclHyXNWtj9ZyiupVP7uHkz/e6kpNl3Q3KJPOCyZhRSTxYAQjmxo4nQjEJqp4Z1LONAsEQDaNASN9EqPpnizvOM6RX7jlflyfNXXQTCLV8CRbj+79QkXRtKjwVREP8nWocaEXaiozaTE2FUiqpjeyxzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850130; c=relaxed/relaxed;
	bh=rIci+4BRo+V5Df2gNsJmFGnOqdNMl8IF0CYvNU4z3ls=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=mDdm9kSgKW/GxqiYjBjo7v6sE9aXKsWrFxTrF7Ytq7x12mKSepIwT6YmYsdgTLR7yClPoIgjPyu7GcZG4yCgtt9YI/nBJ0u2WN/t+g7dVUz8UAeG+9Jv5uJbh4zMCHopi2yDfMJP4CIZbrRvtBh7jgNUgfsvKZuwE4r6mkhX1jRfgpi0onam/AZggH2DYYzdTLvb3KQNJV3t5n8Aq5HYpCBndl3vzN/QqxDxB+wGMr2ChGGOP52UracI2W76it+eUDhszvACZLOu7acrch5ap3xcwplElyQEGiBjIUaH6Zv/roq8dxus1RHa779+k95v2FyGuYx2iuatxV/dxEhQnQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGD+UIg+; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGD+UIg+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Z93xbHz2yjq
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:02:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 053E743996;
	Wed,  9 Dec 2026 21:02:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9171F00936;
	Wed,  9 Dec 2026 21:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850126;
	bh=rIci+4BRo+V5Df2gNsJmFGnOqdNMl8IF0CYvNU4z3ls=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bGD+UIg+EWQcP48m68SlV2Yji8Dbeo1JJg0nfy4+ouA0gkxcwCkVav3n0QvMJT9VQ
	 e3LP4BQGxiOhv92VmtKQD0o29Hgx81I6U4uXMKQsSbqDGAJ+D0s+08udRroq4WPYEW
	 hxZI06A9S7XxvT+0A3v8WQaLXr5g5eUr1PkgyuPZr+5q6n58pwoYLS7U/gV76jnizw
	 HltBqYzdhPHf8YtpjIp0bGcR8LgrWzw5j6Sqzk8mdOmxaTnG+mjooTNQxyt94R7UoB
	 yXx9LtDhJoqiGS40dwnoREo6G7OrlkVFub51IMRRZkX/ucw6XcmD49Jxf/6qTuRQUD
	 lZ5s5EM7V9AGg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:19 +0100
Subject: [PATCH v2 10/10] erofs-utils: manpage: document --uapi16-manifest
 and --uapi16-verify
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
Message-Id: <20261209-uapi16-manifest-v2-10-1f83b72b0894@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6125; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lSHtmsooA2JafDIVZOANkIBAb2fCErG3ASkOEDdXYVw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGsK0NnHy7E3mcgIoOvONVQuHE7Xc8vrVtW6
 /WkTqx4vZyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBrAAKCRCOsFbVPuyx
 Lfp7D/kBa+lHl5DqTNZ8EL39gKhi6J9oyyO5PJkj3KuCLAMEB9dxpI3bRx4DW2JekYP/yeageVO
 J7VgHzEoEeuC2zs99jLLGh72kWlvs4Tt91RC0INhtlUcPYdwgksUjpBlK0pDc0YZRaId41dNm+j
 v29smOmPeRHkI7W5DfEGVNFMsa33BH663xDYp4W5EP2noQAHEG1y5cVleyBRf485aUgYRs5gKRh
 H1SDRJ2va3rgOJMlJDdhU7gFlszYNWdP3PcVNj6+80sgd91zT5ITKAH8W159lC5TZmVKtIK9Ahn
 6QMSW9WULSMjU8SiNU5bqpft4PvUevoR1IZzg8TCwX0vLQyX4/Mhk7NwZFfWdCRH74VQx4tqal/
 RNIn4MdhX4fOHcxDQci7MhHzikfBgoE+kLxcPe8FsSqroyBtr5Eitx7LDsVtYSb35pHOkXsdsLn
 IybxNOViCpatrN/CS8YU+Iv4V2swZ/wH59NjhSIJ5T+f/4RKV8yjPO6B/uLVx2v5CEdsFhfzvev
 JHVu83DMSeUYcWhd46PszwasCUNXZ9G1QgaaFq/9VwwC0xm0me2Zsfqbth+6OMJP/Jz1/yckYD2
 kApnVEi3/YkK6mpHfON38WiT9fAoCcI64wbwbCR+5QDfrwqcy2EHWgdXdU1ZQn/EFwVBvvb52Tl
 4QClnhEPuDwuBsg==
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
 man/mkfs.erofs.1 | 105 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index a66025c..44b77e9 100644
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
@@ -441,6 +444,108 @@ filesystem with other data-only layers.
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
+A manifest with more than 16 signatures fails the build.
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
+\fIFILE\fR holds them in PEM.
+Each certificate is trusted on its own, without a chain, so a CA
+certificate only trusts signatures made with its own key, not those of the
+certificates it issued.
+A certificate that says what it is for has to be for code signing and allow
+digital signatures.
+No certificate may have a critical extension that isn't understood, and
+every key needs at least 112 bits of security.
+A certificate in \fIFILE\fR that doesn't qualify fails the run.
+Certificates are not checked for their validity period or for revocation.
+A signature only verifies with the digest that fits its key: SHA-512 for
+Ed25519 and ML-DSA, SHA-256 for SLH-DSA-SHA2-128s and -128f and SHA-512 for
+the other SLH-DSA-SHA2 sets, and for EC and RSA one of SHA-256, SHA-384 and
+SHA-512 that is at least as strong as the key by NIST SP 800-57, so SHA-384
+or SHA-512 for P-384.
+Signatures by keys of other types, such as Ed448 or RSA-PSS, never verify,
+but their certificates are taken.
+A signature has to be a detached CMS signature over data in DER, such as
+\fBopenssl cms \-sign \-binary \-outform DER \-md\fR \fIDIGEST\fR makes.
+A signature whose key field isn't the SHA-256 of a certificate in
+\fIFILE\fR is passed over, and a signature with more than 8 signers isn't
+tried.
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
+manifest, and a manifest from a source that isn't trusted can make the copy,
+and the memory the verification takes, as large as it likes.
+The image is built from that copy, and a copy that changed after it was
+verified is refused.
+.TP
 .BI "\-\-uid-offset=" UIDOFFSET
 Add \fIUIDOFFSET\fR to all file UIDs.
 When this option is used together with

-- 
2.53.0


