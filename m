Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BEF606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CywCIo2M
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJn5VTcz3c4d;
	Sat, 12 Dec 2026 22:11:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073865;
	cv=none; b=PzUQ/JqwQtJjOX5PFNZHfgJzXYprvVlihhwWKIoXGbcVOj6mZE0/ns0bHZVtL3ZHMso1kovPesWFDDt1IG4PulNz67oUf1QWv+Aeslb9oBHYghLs1WesWDxwb9zKWLWP5ozVTH04C26w4ru50PBVUuP/ogWFXIMbVVwFnbNIp4Xge8lSr3VBvO0EUMEJOaq+NLjEufEdpM7ijjYkIFc91Vk2xPObQSr+zzaBHQRl8do97juVu/XpxFN7/aiOW8MOelq5vCIEG6xJZ1USISBr3InWyqtDNwFt3fTAhIc55CunND9tlD8Gu2VHUYrHXHWRCWiikWVpgNE0/t6qFYHlfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073865; c=relaxed/relaxed;
	bh=xX57Avv+0jT9n+fZ7cThZLU2Uw6K9JPhuE1B3NlEOEc=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=G+ZIjLt3J2RQTSfrcRSfcoUR9sHlrLWaf5cpzmxdcpsmiGxxssAFAklh0a758dOBmTErLk2S88R9NBRoJouDxP1Pj/zb0WtwAsZWYvVfii2vakQ1jvrVZ4pwcfYmZ9Nn4nw994X6pDgyiZgEIl9KsDz7DhPVbFeAS/YF6VNK9RN4mD+DceiAg23/MhkRgRqKa3JsacGIxRTVCXvW+QzjFw5iYtWLDOLgInNwtcEdjFM7Wylu4ia3pJPGOd2+jiiCcqtJ9EUZxDgol5XdkmjmdUssrxCO3+n+kqv9iAXlOXDwb2Q2Hj3KMAvQNRIj5AWx9nc3oiQ7cjTNrugUOJpBNg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CywCIo2M; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CywCIo2M;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJl5rkBz3c3W
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:03 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15805835e9.3
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073860; x=1797678660; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xX57Avv+0jT9n+fZ7cThZLU2Uw6K9JPhuE1B3NlEOEc=;
        b=CywCIo2M/itBWFFkDvXS6oU2P3QxVgnKFPeEKi0IGhlA3mREk/gwmzbSCLLSDOILfd
         ReVzzu1CCCktP+0kAhNoGkAD26yeow8le+omnIFTFRQ0lx4fPUU/BMbFogJG6ZdHL1ig
         lXYB4I9nRkKm1x1Lg6MNuH5N9LL/QJEWoIivBEYc1wLAk09lOFxJplnXgJOz21c13jLq
         JKKlm7Lo1BiWDrPhGVubnDvvd68Eng8nPwIfyneropN4kMat4oAQ0H8j2ZqW4Z1fgyC0
         8ahYH/OxLS5+XKL4uZCM7r8HCmlymR3ISH/WNBNIfbFb+OYtHCsTY8bLD7t3V7o+rih5
         uV2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073860; x=1797678660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xX57Avv+0jT9n+fZ7cThZLU2Uw6K9JPhuE1B3NlEOEc=;
        b=2nsVJBMm38bCl5CUxoT2akqRc3xy9e/IC7E9BKa5tCwm4N4ynFqHcmXgyaaYCPoDXQ
         cSw4NnMy3oh8pzVS82BcujzhZr0qfpIFMl5kMRFNt1Mt4RYU9Kc+g+c0dOyUEiEAz45a
         xEuFanLFYoEWcBO0Rb67TjBd2NWo3xgnueVFqq/WslnVDoEN6QsYF0ARJjQTKbxFY7KT
         Ic1zUSCvzN2UXjUliUfY2mNrwFRHgtCKOfYtVyE+YhR7IoKYhtnq4mQIvKwgUEbrhCEl
         GOvWox6YkEdfj0hy8dmMJFmGcDn3+toKPRGX0xdDNM51KPpMjlQ7ffHMY4K4rPF0AoZS
         AzMA==
X-Forwarded-Encrypted: i=1; AL+hErHVeqgt8WOvqdABphZkqjhQg47Wv5qcQYY2T5ZZ4skp2lAIaXD3VcOsXtIktiXtbx7PdlvgrBhVT7pfgQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9+Sbh3OiowY2tgqZWzy1kyZUBRMqfn3DP15RGY7mUOPtxxmKIe
	PenHlSeOqacySwnhAHO+WxQaPVKdAxRR4W+IADQrLApht0BsY3hsLWzwc3eCEfng
X-Gm-Gg: AZFdTZdd1G3og8PXmUFFykoNBkBBrIK+tcHDU3Efz2pRKTRP2Nooo6Vjp2qn7e3xw9e
	+k8UOOtHPlEOOJp2lpGnKT1woad+8fCc8YDnUhHeIWdWQIBvAeDxJaqtvvvGjkVHZh9nvgzN5FA
	qJa2FFrRy7+6+k3ZQAkAtUDWKDLBKUypGROEeLe1VJWwJ13zjPsyIUlBZKItKvZliFh2EUW6QUk
	/HLJyNie84a7SS91QDe3Uks8GRwV2oqvxDRZIjdjWKrVSn+ikRnwsULTyKWgmE66hfXcUx/kRB6
	1SB7vv+tHZD3djWG/ylPsJURBoiypYSooPnat3dGlSCRBQjnK6JZqBYz6MAhbYGpmLy/w7SamIT
	K/l9/SWLUK/cvG9uZCPTzMAqNOnxBZNgU31Ksj9bNQQcYU29X2k8oOYiPYsxM6VYwlnyF01fLC7
	+9qxy7ulpGF2p01Cb6rbCjJLJBX2QTOdv8VNUnXMqbpqfdh27HE+B+xYCnWZ5KChfC80Z2G5ttO
	Lz2ovw0QLZYZPoN5fCc/vvptS6W6k9dvG0hhmtEtchy2NBn0abd7yw+KrJSeWkW/r1TMV8404lW
	FPHGSlHCSEpMsZAlnw2rkgYeEr5wDyqUwGP+P0/AOVqLobrvg5Cepv4pfC0Wmth0nKBBPXKuEzk
	x4OHLkGY1caNI7X0EPNHUiDGAwVABbblF
X-Received: by 2002:a05:600c:4e15:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc34d7c2a7mr20327665e9.22.1797073860080;
        Sat, 12 Dec 2026 03:11:00 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:10:59 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 02/10] erofs-utils: lib: tar: treat typeflags 1-6 as header-only
Date: Sat, 12 Dec 2026 11:10:48 +0000
Message-ID: <20261212111056.2192924-3-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212111056.2192924-1-mike.malyshev@gmail.com>
References: <20261212111056.2192924-1-mike.malyshev@gmail.com>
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


