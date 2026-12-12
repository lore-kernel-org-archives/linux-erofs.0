Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2F6606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iG/T/l+u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJm3q61z3c3x;
	Sat, 12 Dec 2026 22:11:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073864;
	cv=none; b=BN/CMWv9x7socCFs/C4DwFP2Ay7jGHJYfbaA//VAgR7sY3LFcEcENOhGB+2h3/zRZKPlmkMBXcRB+eNbNvW8hngVTsVgI6xHPHC0ujvdcPXPXRoe66UCZuANx67NVEedTPPwbVTbOv53Fp3FHcrpmtW3Hfn8ydzXGINr8x/YDn6pV4x412bZm+KLQOuLR4AaZkFswex78kWjzh3WoQEPbmOxtKAMWbZzTU/GVyFjrm1TgTNchhDh+gycyf319HghYYYqJvDB95DDcs8e65KpGUKdad0SGoL27YKXT14SBlHKbC52wy7pPE9j5yObdgydG1k+eheovetv05N0cMUHVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073864; c=relaxed/relaxed;
	bh=bx2Pcd4NTPH8/P/Hc7XD2TM3kMMP0oChf3QedWYhCmk=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XjUezxsfH2PEFfCxLsyMNKU9J82rEokPINY8Pc2bZstz91J/LKLNewmvkMkyMHKsdmWEnGMV9QVgRnyvq6V9kDIjcWoLtPhkZiyw+BhQi1lqowruAzr0hDltQqlZW13DC+fGKe8Ekbh+dEU9gMrqEQOjyANscsPAek+y/wKabqZgZIS9TDUyTI8qcV+Y0iVwirxg3aGoMutPtUnNdgrVJ2PKw54ABV7n6ixf7syEaA1DBJ+DdncIV3ntjNDyB9x4fPEa+ZfMLNDEH989gBhhx95j/Jw3SuVZlxSgBkeKb2MXbHunKU1TlyXFIQ56z79ryyHAWydbWjluqQBjD06tgA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iG/T/l+u; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iG/T/l+u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJl0mdwz3c3K
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:02 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so971883f8f.3
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073859; x=1797678659; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bx2Pcd4NTPH8/P/Hc7XD2TM3kMMP0oChf3QedWYhCmk=;
        b=iG/T/l+uFrJeiziZNyqCT1rj/jjkzCdJnLyu5Cs2nRQAnqkWzbMBqE56PvfxRzw2L3
         zmA3xPXV080SytJd2T4VF4gEc7sQMX+iWQ9AFA4ruQpNNHI/fkiwYXionlfB00Svqkw4
         OA0deKuwLi8r8mn6Te+IzZ6UenZA4zmVYtrzIdRIaAhoRJGADS8nzE7fK6Pef/0xJPXk
         HMklbhNxAgpCCnjgO3GmgPxnhLVtThVw9+Ua2FM73loWj1PR7UUkg2qNVXP9ztt3OaZs
         8ktiG4VushT1bqH0qGGOVlEyiL9DYzXu42XbfPO6OK3XXahomWeE5dHLwEGut943Mdre
         ZL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073859; x=1797678659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bx2Pcd4NTPH8/P/Hc7XD2TM3kMMP0oChf3QedWYhCmk=;
        b=Wc3sDiFyuclIp14loQda9wS7Wly0b+AAGU+OzwM+N5okGjjExMwKkXi8bGId+BkkXW
         bm4zAHiOGphAGEpF6m9cd+3ENRFDPE+bLdNvK+SU4/qcVIy86Pf2vFn4IUCgjqmGmDu+
         gKoPT6w2vHAzVOnJG6Z0mGvYua1mMoSLbKU9HZzAyrXazf9B5M3TVUX7LQptgtaTINTI
         JyOCAEJdUSPvc7aDQxKpi/LdEA8d52yNwRxhiB6WdSeDyDL92SomjCXGa0GHRAIxPhco
         hvO8E85ys9o7a9tVpzRE0Uuu0WiHa3CokF30HobARdDk2DgzTfl1xAIBvldsAjElgQ19
         FMvA==
X-Forwarded-Encrypted: i=1; AL+hErHdNZ1y4g2p+UwGVWqpqr5ew3lBbmhahHalL1o+TXFZXjk2qCo/6dhDhm73z3AUP1P0kJELV3JGjCuSkQ==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFNg1MJkiDdbIkE/1scjRVLIqTuXdPhbU3Ub0/8kL0g94g3yU3b
	9zXHfxa4blZUfI8TikXTVC+ARuIAtru7I5bq7jgZD/N1n0e8cU7vVT8byLDDKzZw
X-Gm-Gg: AZFdTZceXz6jPKxbp5fUswvlJBcCt1n82txR582Sf7f8kZ+dv56sk8MHskKvMFNsOsI
	2rhxKh8mJy13Zy+eu4OKk6AX4G3v9sitaUqQcY2Rfk31/JUl5GBgaDrTEWT/zvT8tz2QGQTXlcs
	GyLdRtbwSm1fOkSkrT4i4bcdB0cpwqLJZ8kiEW95TkTJKxgfazUGXsXqLeQ4eAv2/7NrD6Jl6QJ
	xAtFKrL9RPxb5yrzjAZYxQpYKzpt00u+PYTJAFA76WbDKRTNZWOyqdB1N25wTtAQuvgKQDA2ZP8
	kijVINVzY/L8AWdIsHzkmmeQxtf+P6yZSbKI865KYIHfLy4psueqg0+Vx02iFgv58XPx0TMSJZX
	YwkMuIeIuQpo0cIy1IaCGBsP5DrDke0IHkKd9Ofu3iOinFhFK2CvwG/L9xAtRkUDUBRdUHvb/q7
	3/gQLALHZ/Zr7GBVjvRBlFEP5ogul3MdO0x9C9DxGPZ5eymKdOAe5mp+sWhN8kwaP/9G3tOws+5
	NnhxKM7sF297uullNG21iBEnb9ttynA0AhvToyQWTeM/e0m3OVCOZoBv32qWXaM5Gw0vtAxBLx+
	Bq/g63ZUTq1I6GZiO4221M2v4do0h8gfCriORsAPUXQbRtIEwLHvhrW/7yTdoNin1NhtP2uJIvU
	Wl0VT5qIceR0=
X-Received: by 2002:a05:6000:18a9:b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4e55823f08amr1425519f8f.26.1797073859335;
        Sat, 12 Dec 2026 03:10:59 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:10:58 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 01/10] erofs-utils: lib: tar: return 0 or -errno from erofs_iostream_lskip()
Date: Sat, 12 Dec 2026 11:10:47 +0000
Message-ID: <20261212111056.2192924-2-mike.malyshev@gmail.com>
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

erofs_iostream_lskip() returns the number of bytes it could not skip,
as an int, or a negative errno when a read fails.  The shortfall is a
u64, so one that is a multiple of 2^32 reads as success, and when
lseek() fails on a seekable input, the -errno it returns is compared
with the input size as an unsigned number and turned into a shortfall.
Every caller takes a non-zero result for -EIO, except the skip of an
entry with an unrecognized typeflag, which ignores it: a tar cut in
the data of such an entry, when its size is a multiple of 512, is
then imported with only the warning that a tar without end-of-archive
blocks gets, as if it ended on an entry boundary.  For example, an
entry of typeflag 'Z' cut in the middle of its 4096 bytes of data:

  python3 -c 'if 1:
      import io, tarfile
      z = tarfile.TarInfo("z"); z.type = b"Z"; z.size = 4096
      b = io.BytesIO()
      with tarfile.open(fileobj=b, mode="w") as t:
          t.addfile(z, io.BytesIO(bytes(4096)))
      open("cut.tar", "wb").write(b.getvalue()[:512 + 2048])'
  mkfs.erofs --tar=f cut.erofs cut.tar

exits 0 with "unexpected end of file @ 4608 (may be non-standard tar
without end of archive zeros)".

Return 0, -EIO when the input ends before the bytes are skipped, or
the -errno of a failed read or lseek(), and pass that error on in every
caller, including the skip of an unrecognized entry, which now fails
the import.

Fixes: e3dfe4b8db26 ("erofs-utils: mkfs: support tgz streams for tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..dd59646 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -268,6 +268,7 @@ int erofs_iostream_bread(struct erofs_iostream *ios, void *buf, u64 bytes)
 	return bytes - rem;
 }
 
+/* skip @sz bytes: 0, -EIO if the stream ends first, or another -errno */
 int erofs_iostream_lskip(struct erofs_iostream *ios, u64 sz)
 {
 	unsigned int rabytes = ios->tail - ios->head;
@@ -282,14 +283,14 @@ int erofs_iostream_lskip(struct erofs_iostream *ios, u64 sz)
 	sz -= rabytes;
 	ios->head = ios->tail = 0;
 	if (ios->feof)
-		return sz;
+		return -EIO;
 
 	if (ios->sz && __erofs_likely(ios->dumpfd < 0)) {
-		s64 cur = erofs_io_lseek(&ios->vf, sz, SEEK_CUR);
+		off_t cur = erofs_io_lseek(&ios->vf, sz, SEEK_CUR);
 
-		if (cur > ios->sz)
-			return cur - ios->sz;
-		return 0;
+		if (cur < 0)
+			return cur;
+		return (u64)cur > ios->sz ? -EIO : 0;
 	}
 
 	do {
@@ -299,7 +300,7 @@ int erofs_iostream_lskip(struct erofs_iostream *ios, u64 sz)
 		sz -= ret;
 	} while (!(ios->feof || !ret || !sz));
 
-	return sz;
+	return sz ? -EIO : 0;
 }
 
 static long long tarerofs_otoi(const char *ptr, int len)
@@ -811,10 +812,9 @@ int tarerofs_parse_tar(struct erofs_importer *im, struct erofs_tarfile *tar)
 restart:
 	rem = tar->offset & 511;
 	if (rem) {
-		if (erofs_iostream_lskip(&tar->ios, 512 - rem)) {
-			ret = -EIO;
+		ret = erofs_iostream_lskip(&tar->ios, 512 - rem);
+		if (ret)
 			goto out;
-		}
 		tar->offset += 512 - rem;
 	}
 
@@ -1001,8 +1001,10 @@ out_eot:
 	default:
 		erofs_info("unrecognized typeflag %xh @ %llu - ignoring",
 			   th->typeflag, tar_offset);
-		(void)erofs_iostream_lskip(&tar->ios, st.st_size);
-		ret = 0;
+		ret = erofs_iostream_lskip(&tar->ios, st.st_size);
+		if (ret)
+			erofs_err("failed to skip data @ %llu: %s",
+				  tar_offset, erofs_strerror(ret));
 		goto out;
 	}
 
@@ -1210,15 +1212,13 @@ new_inode:
 			} else if (tar->rvsp_mode) {
 				inode->datasource = EROFS_INODE_DATA_SOURCE_RESVSP;
 				inode->i_ino[1] = dataoff;
-				if (erofs_iostream_lskip(&tar->ios, inode->i_size))
-					ret = -EIO;
-				else
-					ret = 0;
+				ret = erofs_iostream_lskip(&tar->ios,
+							   inode->i_size);
 			} else if (tar->index_mode) {
 				ret = tarerofs_write_chunkes(inode, dataoff);
-				if (!ret && erofs_iostream_lskip(&tar->ios,
-								 inode->i_size))
-					ret = -EIO;
+				if (!ret)
+					ret = erofs_iostream_lskip(&tar->ios,
+							inode->i_size);
 			} else if (tar->try_no_reorder &&
 				   !sbi->available_compr_algs &&
 				   params->no_datainline) {
-- 
2.43.0


