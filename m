Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBD6606A32C
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9YV0Bk1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9D5sxrz2yMk;
	Fri, 04 Dec 2026 19:32:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373136;
	cv=none; b=JrVCiFGiF27eFQsPPOoISGNp4b3+lbsa0KuuRDSNjRO4ZihtgFEPuaa233EwI6ukUBExWiNS6KfeOQT+VOcbLZOLtCs1lqw3mRAOePDuTi9YQn6/1r6zNcZbgPl9wZ33hs00cN57BdY20MFjtLhPw9iZXNSxMIQwnQOsY5OpO8gxIUuMgliR8kztO9h05D3NQ2V/4ALyOlq18TEzhifcOczIqZf72eTLaqU5LAJNkS48RkfI8lSa93ptEHX6qJQcLzw/f2crchQEB/k6rg2H3qmwj3MJDdLoWxlFhUi9ZWJem8oik9gyLYvcJ0v6qk58DxQtbn83rXTsAeRcxW4xXg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373136; c=relaxed/relaxed;
	bh=xX57Avv+0jT9n+fZ7cThZLU2Uw6K9JPhuE1B3NlEOEc=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YMWaN3fCeCQcmSXcWYnaHB7ZLeRL+QHc/LxXnCrLyr9HgKiRRpJqEOaqgLOiuKbGyBcSkbOuhq9ROr20Zapz7O6pzZ+283d+ORaCLB1vMUF4RukWRiV1gKUAUp09X4ARcDSirlLf0k/eRzwbtqYlzELZk1rbSKzn4RCgn6e0WBesZ3gN6vt6OWm1Fkd6P5pCPw6G8pMbvMXJ1djCkzTzF8TpsRExCtHf+bhc9aSa8bo6/V/QGFdjm4MJgYPSh74jXUVEjdl93GHSeFuW5QmUnOkA7yjCwV1fOWGzrNQUt17zsl7orBIh2xb5TrhJqG8FIG65Ct0agaEsDkf51Z4sUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9YV0Bk1; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9YV0Bk1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9B54sMz2yLH
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:14 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso5954815e9.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373131; x=1796977931; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xX57Avv+0jT9n+fZ7cThZLU2Uw6K9JPhuE1B3NlEOEc=;
        b=t9YV0Bk1Yad3LdQKQoPLHhFCJpBewNzkzmXH99dJgClA6clqHig8ToDCkBENyz3oGj
         Ld9TYz2yen2B0cpzkzLdvtnrKcBL1wd6vezh9BCH6UDlGfv05nLSoaefoFg5EezscHpL
         7Y0bDqrnXPRafk+KxlmMYSPsD8gmppBdJZOZZnZCY/Mbfg1P0BNX8U9t52LguR8evwJ9
         LTXvtiCyRJGFv8m6v48RN36JKmv7f/+jQStQGlKBSo1LP1J4HFlSEqh9MyPmIbpCPfw2
         YkGMyLpPEt9m1wpetUwTYT3P9B3mJlZ7irxZMctfTSvlrUusNUNTLKZV/F6Mz22eJ/gm
         80xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373131; x=1796977931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xX57Avv+0jT9n+fZ7cThZLU2Uw6K9JPhuE1B3NlEOEc=;
        b=b797UBGuMPMhD1jC2rZ8BPQdkp1wINmGWRFNdKXBstdYCqHRnVQeqJNcvfgQ/e2iVi
         oxyTrRueqBL1GfUyYIP/XZJR3b9CGXXlEconJebFaR3Y9BKUEUX3A/HSMgk2GM895QQf
         8eGqlGyHB18YXYPggMno1ILULEySnBDe0X1iidQo4nz7BLjSioJcgbm/x7BjNGfqICKc
         vEvn1J+eo/xXkISf+mbgJeUj+iv1ERzDnnzQ7vy9fImUChx8gdba6JlLXR90gvKRWovw
         +W878uLYmGao21yy6reggOvDoIhUmWlzKF4ZzbuFETTw+UpWQTdU+OEC9U4whY9Lh9/k
         MU1g==
X-Forwarded-Encrypted: i=1; AL+hErGOgsWCfLfz7czuZuZh1PTIt29LLoSuUNYHnHcUUGmcUczOUkfJkQ8HLeNJAZ4JtC7Qxi5b4wPVutyDOw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9HAIbsE0fxdf78XxJszCLC7hVSscM/UEKyGN5tky67i4T4s1O2
	N1mUd70E8Tzi4oyILEAS6Mni2P++hWL12t4ZG1wxDJ8uNJTDaqhYWoqhXNQcaA==
X-Gm-Gg: AZFdTZeEZVZkcNRybr2yXoHXntm+18/l88spm888Sx1qSNAUBvDUNrkQNLeOeeqMVuo
	/ZPUVulMEUyKuI6uKnyXkA+sbvxqjib8mIyd8BZjbmKRop6OxS4jBP45YZAiBJMIcIFzeVlcpaZ
	No9qRf1K/NTgzy0MCxclZoTuAsGMBwI9cnE17nw49Cjd7XDQ+A/XKjNcUQCpuMzFkz+1/R2W0eQ
	5fEAOQbqYXvl5Wmur5m4pKyFVARMO8a7L6vdfIl2cH1or8hu0R/qSdkYoIBWfL1nHJIqsh9knhy
	DQ4q5rEJbsqHB1mHFlfaRESi6zdCeic3/jL7UgiMtd9qI64BvM+Zm8oZJDpU+4qhFagaem8Rwkm
	q0EZSCPOSeB7vjKdcQVj7k5tpEEU1Z65sMD79AnAeiNNYdebKHUscIvmvywfGM4Ic6tYJKxfvUC
	dVoKdSDsUmIZ+cnDSlh745BVgJ2k5W8heJm6WqERLjalKbLGztTHG1bp7t4sFjJTrYQ/Lqe3167
	BE0d47DUlXxPWSwdBqJZpqsADVGLbSfJyBe0yfSt2A/X0elYogZqbD//4/y7xJdSYI64E+Qb1j6
	wu5gveRIoQk8zFu2pthp6hD1TegWm9nmM7LtbM1A6naqfZvZLoUXRrx+ENGDabN4RD13sQ==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr22104455e9.5.1796373130844;
        Fri, 04 Dec 2026 00:32:10 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm3815195f8f.43.2026.12.04.00.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:10 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 2/5] erofs-utils: lib: tar: treat typeflags 1-6 as header-only
Date: Fri,  4 Dec 2026 08:32:04 +0000
Message-ID: <20261204083207.1068016-3-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083207.1068016-1-mike.malyshev@gmail.com>
References: <20261204083207.1068016-1-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

POSIX stores no data blocks for hard links, symlinks, character and
block devices, directories and FIFOs (typeflags '1' to '6'), whatever
their size field says: "No data logical records are stored for types
1, 2, or 5", and for 3, 4 and 6 none "shall be stored on the medium".
Older writers put 4096 in directory sizes, and some put a symlink's
target length or a hard link target's size there.  GNU tar, busybox,
Python's tarfile and Go's archive/tar (isHeaderOnlyType) read no data
for these entries; libarchive reads none either, except for a hard
link (see below).

tarerofs_parse_tar() added the size of every entry to tar->offset,
and then:

 - for hard links, symlinks and directories it read nothing, so the
   stream stayed at the next header while tar->offset ran ahead.  A
   size that is not a multiple of 512, such as a symlink's target
   length, made the block alignment skip into the next header: mkfs
   failed with "invalid chksum", or, when the misaligned blocks began
   with zeros, took them for the end of the archive and exited 0
   without the remaining entries.  In index mode (--tar=i), each
   file's data offset comes from tar->offset, so after a directory of
   size 4096 every later file pointed 4096 bytes past its data: the
   image passed fsck.erofs and read the wrong bytes;
 - for character and block devices and FIFOs it read the size as file
   data, taking that many bytes of the next header.

For example, a symlink whose size field holds its target's length:

  python3 -c 'if 1:
      import io, tarfile
      t = tarfile.open("sl.tar", "w", format=tarfile.USTAR_FORMAT)
      s = tarfile.TarInfo("sl"); s.type = tarfile.SYMTYPE
      s.linkname = "target"; s.size = len(s.linkname); t.addfile(s)
      f = tarfile.TarInfo("f"); f.size = 6
      t.addfile(f, io.BytesIO(b"hello\n")); t.close()'
  mkfs.erofs --tar=f sl.erofs sl.tar

exits 0 with an image that has no "f" ("Filesystem total inodes: 2").

Zero the size of these entries, so that nothing reads or counts it.

The pax format allows data blocks for hard links ("pax -o linkdata").
As GNU tar does, take a pax size record on a hard link as the size of
that data, and skip it: the link shares its target's content.  Never
trust the ustar size field of a hard link, which old writers set to
the target's size; a pax archive without extended headers cannot be
told apart from ustar.  (libarchive obeys the ustar size of a hard
link once it has seen a pax header; Go, Python and busybox never read
hard link data.)

A regular file named .wh..wh..opq may carry data as well, which
nothing reads (with --aufs it only marks its directory opaque), and
which was not read either: skip it.

Fixes: 95d315fd7958 ("erofs-utils: introduce tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/lib/tar.c b/lib/tar.c
index dd59646..cabdf01 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -784,6 +784,22 @@ static int tarerofs_write_file_data(struct erofs_inode *inode,
 	return nread < 0 ? nread : 0;
 }
 
+/* skip the data of an entry that nothing reads */
+static int tarerofs_skip_data(struct erofs_tarfile *tar, u64 size,
+			      const char *path)
+{
+	int ret;
+
+	/* header-only and ddtaridx streams contain no data blocks to skip */
+	if (!size || tar->headeronly_mode || tar->ddtaridx_mode)
+		return 0;
+	ret = erofs_iostream_lskip(&tar->ios, size);
+	if (ret)
+		erofs_err("failed to skip %llu bytes of data of %s: %s",
+			  (unsigned long long)size, path, erofs_strerror(ret));
+	return ret;
+}
+
 int tarerofs_parse_tar(struct erofs_importer *im, struct erofs_tarfile *tar)
 {
 	struct erofs_pax_header eh = tar->global;
@@ -905,6 +921,15 @@ out_eot:
 		goto out;
 	}
 
+	/*
+	 * POSIX stores no data blocks for typeflags '1'-'6', whatever the
+	 * size field says.  Only pax lets a hard link carry data: trust a pax
+	 * size record there (as GNU tar does), never the ustar size field.
+	 */
+	if (th->typeflag >= '1' && th->typeflag <= '6' &&
+	    (th->typeflag != '1' || !eh.use_size))
+		st.st_size = 0;
+
 	if (th->typeflag <= '7' && !eh.path) {
 		eh.path = path;
 		j = 0;
@@ -1092,6 +1117,10 @@ out_eot:
 	} else if (opq) {
 		DBG_BUGON(d->type == EROFS_FT_UNKNOWN);
 		DBG_BUGON(!d->inode);
+		/* an opaque marker only sets an xattr: skip any data it has */
+		ret = tarerofs_skip_data(tar, st.st_size, eh.path);
+		if (ret)
+			goto out;
 		/*
 		 * needed if the tar tree is used soon, thus we have no chance
 		 * to generate it from xattrs.  No impact to mergefs.
@@ -1102,6 +1131,10 @@ out_eot:
 		struct erofs_dentry *d2;
 		bool dumb;
 
+		/* the link shares its target's data: skip any data it has */
+		ret = tarerofs_skip_data(tar, st.st_size, eh.path);
+		if (ret)
+			goto out;
 		if (S_ISDIR(st.st_mode)) {
 			ret = -EISDIR;
 			goto out;
-- 
2.43.0


