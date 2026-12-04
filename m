Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34516606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ruodv+c5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9F3Hrhz2yLH;
	Fri, 04 Dec 2026 19:32:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373137;
	cv=none; b=fIaTlBzQw7wjv+K/tODKYmPp7nWp7qSF1J8JtF5gdtyltTf5FByz5AhnuYMNqLvQ6K7iT0UnizM1qfo3GD/bAsaIJpDU7z/cII7TquoYrUdDzHSAP9UBgcpRcl6Yrv+2Y86c5Zc3obPTt6ZwspKkEACODRI+iV8ePRNF+wtRDP+NS71/Rb5tH5J0VS8yp72ogByWTdTMnVOOuPURM0Hk/Fn4KHNLaeEhV+k/FVnWBGIxOS9FMq6GJIbeG+SRUVx6T7qtpfiNpDC5qlZotGbGmrlxlB/jS3MCQqHfpaoRBRWGN/I5NMDJBockfLWMDyRZlYPCIZhKPHobn1yUe1QF6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373137; c=relaxed/relaxed;
	bh=WZoCRUXDVD570BMpjGxPnhPf1ogJddu8NNSeRTpgkAc=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=U/5Af3LJjg5yZQMIiXv8kWDxP3IbJQWOXXIoKmCZEVUlnKwE6ro5WbguaitFUIFebEMCIOPYEZWR6CARxHDLaksacfTDuWmGbpV9njcHh9B4ROzL7D0BVtYy12harpMN06IU2t8gtE0ZpCO0v8zL0RVcVg3Yf03xcY5AZhcbPKvo8MglCFM9iGLW3s0H+5p2y7gv+yK0AszFD3SXTUP488h8gpLoDqndzQLg0L0fkP86tO8J6jCJBe6YidOptFhteIO4WGQYnm1mWu4saF89NjHzQUFFYjlvgXjCfAvAWjO2bmcsEHCv162QSksGiKrPDR5n3hQWUjSi/Evt0y8sIA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ruodv+c5; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ruodv+c5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com [IPv6:2a00:1450:4864:20::42d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9B4STlz2y2J
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:14 +1100 (AEDT)
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so505090f8f.1
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373130; x=1796977930; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WZoCRUXDVD570BMpjGxPnhPf1ogJddu8NNSeRTpgkAc=;
        b=Ruodv+c5qqzQNjltYch8gCx6y+u4EURkGEuTafs+p0LwbvjYb1a97wXYu0nWoBMsZz
         p2p9F0xcmRmUNn/Ot3pYZSGjWzGaQPkmE4uFRW0owiBQDCq//MV/KG7ZOkgmJKywWix0
         MiYW/fpko892f69Gcjq3cs5hOU1zrIP4tkn7p/x+rp3yQPzt976SDOx6eJ+UE1gQUTVj
         8Y0myNml+xFm4usQG5iWE9W0j8PSZpUTuTyflIgR5xYrOfaFhgQGwfD+njriJ+/fQfn/
         z6iAHKJzM7wU9yF3lku9RVBlIsicggzPphHNXyjOMhUQ1w7ylKzFepac7i/cy7xSZASB
         yDmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373130; x=1796977930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WZoCRUXDVD570BMpjGxPnhPf1ogJddu8NNSeRTpgkAc=;
        b=2gIxYswdVJgUpvxVyG0IMedRVCynXQymhMfvwwFzZDBpd7jaF7k4u477L+/r4CyPmt
         atXLsVZp3dXHLqnsku07sxNfQPBq1Ex7CDJHGymvD0SvHHewGFESOSHMw0hN0XoxJheL
         PK4c+KcsWRjXTVNgftCLuB/n9fWOa0DEfvPEsxn3vp5YaOMNVUDIjK1dE5F7r75vtY+6
         /zmuHJSrJktpHrYPxOivdlEf02vJZMtGmhBSZ6Vj9KdX8PXgQiZ3+zzp2sQeEbMtRcFV
         1McZgw3ocmjneP2LPI6UkRIlUq2a/7DD47tACOyFMjQvyJDTN05PZCXEUuUyPu1bNDbo
         0cMw==
X-Forwarded-Encrypted: i=1; AL+hErFDuy0aa6em0YpKYpoKivbZ+ksUcODctw+exuo1H2LK8ehY7Z3Q99a/ANzJmiKC4VUpwkbVUtaJoRyJCg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z88A+q0FZ/m2I9gqb7EkoElF61TKcxBA3enZQXd1rC71tC2w8MN
	OBPbVkiZh5Aj/vlrYq1h4QMoD3yZbzoZ98aHtRpgplNxYaX/HosI0E2Dalvvig==
X-Gm-Gg: AZFdTZe0Ov3FOANx4X73OA7Oyk6FJEemWNvL2Bj8kFRyyUKUrcpl5BhNluhQnV02Bos
	5LxzqB47JMSBkSCOLz9vN+TGsWjid/66xpD3e2z7qBYar/1oTDg3l8DT42NhFZuKZVmozqMev3T
	ebaStSAHE228lm84TrSV+I2yob4HCuVvT0TWI1ue7ZbZjR3R8oKdbCDbpbvR89HzTqp7x6DX5D2
	suYmSxqvueN4VqIRlFZ9t+R6JcYKix6lnz2dqWIejlF7oOOCBoR4rF7ZkVtinyPEUY8wzXE4TC0
	fqZ35AIat1AO5XIop8lYeaJv3gn/TtfYoIVc+Qac218IUIGaBn6iZ3XpBDdXToKLtwFT9sdo2kX
	W5ymIVHJlQSWwrYsGoUmqle0DCxHJ7/E/qIXQ32iXuCvNbUQ/+TvVm7PCT+sWkJfZw2nv/qAdIK
	mbtjdhE2ZLfBLEzEcalqbm8jNlPj6g0w0dZzB3t9cK+jEnqDcNleZQKgLuy1VRzQ+5VI3x+Foqj
	Lk03l7r4ohatbgqPQAEvpMhPksGWmLckqpmd3oPF4i1i11qBiCmSrPcS/H5KaNN+UqUgHgliaXw
	uhydv4X6k4XRCO6hZfFQ17lh+pq6ON581Iv0mlrDO6Bz0tTTw51imzrms5cKEh+rTOC7Dw==
X-Received: by 2002:a5d:5888:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4d1ec91ac4cmr2278165f8f.51.1796373130127;
        Fri, 04 Dec 2026 00:32:10 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm3815195f8f.43.2026.12.04.00.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:09 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 1/5] erofs-utils: lib: tar: return 0 or -errno from erofs_iostream_lskip()
Date: Fri,  4 Dec 2026 08:32:03 +0000
Message-ID: <20261204083207.1068016-2-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
blocks gets, as if it ended on an entry boundary.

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


