Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC939606A685
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 07:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFjR6IJc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0Hx76VfJz2ySD;
	Thu, 31 Dec 2026 18:04:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::432"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798700651;
	cv=none; b=KswEF7o+j7oI+CEMNndt7K3Al8aLgOV4BdE0UnCTihYVprY+cv0wWUpV6Q6DTMWw5gGCB2BxlwfrfO3ANnAHn0XBC89yI+Tu7UsvQYLAysPZ2V5VTqKyVtI9eZZzY48s6/A33wmZvALULXCrpU0SrT4j6ZXmloHAnUmeCA8hDFFwGR7db2AeNHx+ahDi9DXJzSgyW/mF1v9uFYatNXymrnZW98UMj7MTI+o4kvucQGFgyR9ih2q+65Kf9VcK1dIZbskYFki66TPT9m80PMz1TCumZnwwaSm9ILiSBkhThwJU2y64XFNB18CrAby8xXRoHO12mOVTUWl4IE+0jpgCHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798700651; c=relaxed/relaxed;
	bh=FSbOVAkPLAsYFZX3DwDE5ejQ0ngc4cHmqrIH07H8PW4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kyuWwRwHm/tbKhQbOIYo3Sj5FJeK+Hxd/TkwWg5LLhP0is6sgcIBl6i08sFJNuD3ulohTpzSp2qgsDI8nCFFC9oWYukgfzJmFuE7e4rfac4QfnhKNKXrLYxNDXicQN+jTDrSDEJqeHFq2JGl6GFRnFJhgtuUla1CEt4n9jSxzgYMhdJQiWDwZVa7tPTOHxEOglVrmsScu/Wl/t+KGAcsZ8dygUmX1Q91zjuAQob0BPWkGhYkcyYZm47/UgcJxg8032WYx+4Qduxu5F5CHtU2gY5g4AwYvcRRBf12S97NvfTNslZ1E07oKADoZ7r0HIgAFqY7HvrZ0JqwyG1MWED3eQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFjR6IJc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=noiroao@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFjR6IJc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=noiroao@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com [IPv6:2607:f8b0:4864:20::432])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Hx60lqDz2yRc
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 18:04:09 +1100 (AEDT)
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8f2e8c8eadaso1360102b3a.1
        for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 23:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700647; x=1799305447; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FSbOVAkPLAsYFZX3DwDE5ejQ0ngc4cHmqrIH07H8PW4=;
        b=fFjR6IJcvgrHDTIRl9YukkIzLPnT6sviOQI2iepzKV2f6qkIh4U87xiHPsSvhtcz8M
         +hJjLFNmRCZ1c6kJRamO8CgelA76mZQ3/AlNk+J24fe/G8TKAxWcMvqi/QCk40MQ+rFt
         C5eBenDMr4qVaivk1RP9pTbWBrUOjLNoIR0NC0k9pLnmCbIjqLEvhMaZLqGUAas5UYp7
         x8r2gOBh5EBQemFwQ8tDjbNHOJ73I89aWoHg/ASDGkTxTHjg2wKPJZqU6Q5S+jUzjqfA
         Ulyoqmks/N2nIqv6HFj0ZO2XyG2SWsCkM518ZQRAjddf+gRrLNeiz3Jxu+dQ+/TsUMED
         qgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700647; x=1799305447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FSbOVAkPLAsYFZX3DwDE5ejQ0ngc4cHmqrIH07H8PW4=;
        b=YJgVocE13VWG7+IRAhlecrFp/Uib1dxyDbUd/7wq9jlSU5rjSE8mb4fUHIxfd03SaT
         mp0bwbwNhGV4EUSGhe7IEtzzCXUBFh52xrEfF/kepAExjQPL6C9gEbJektCr87CVqCR4
         l5IlAhBYwgBTJcubR4q2cyDAW5Mp/DqcGrR4lkD/Gof6DZIke0O3lstCL/5BYSEAl/S+
         1tolyHNeIi6wn55klx3aOjkLi48XiLIDbY13jT4b7KqwSZQvQMcvdtSKc0a5oIlRYRvL
         73tZPCYboTox6o3Tc86T4EmmwBKLJB/lqL4lu1hIVXY5F69+DmOI6jEth9E3n4nS1tsw
         /gCQ==
X-Forwarded-Encrypted: i=1; AL+hErHEO8etcAx9R85TJK0eZU+UD8MxmW5mUN77RpYidGH0zQFU/lGUnVngACW8K56ed4TYMgxqxWvxAdRYEw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFRb4iggVe9FomoXiG7eZAVRg8g/z4WV4GVII6JF8u5jgeUeO5W
	XWkHysyrk2qJuxPX9vBkW2l+1x/tMh5a3gYNJwq8o9UTdb0y5Yq9kmQP
X-Gm-Gg: AZFdTZfYpqWjkR+q/Nv2AoWFEcA4v94gnMf08Fl21gdc0T+8mB9bHK/jlhO45YvYOlg
	TcGyR8BYlgOCE/xVYn4XQ3j/MShNZCXm4XXTGx6btD68Cco4hxXZeiymDTz31eHFcm6wuXnKngQ
	pima46QEg7hJ/lOg3FSLD97AWslOFbbZNj4KjyQllQ24+C5QiryUNNBwsiArmFNNVLO1BTeTFh8
	ArXvXxkFWr3FOn621huFbrHSUdRiwyPT4ru9JnPPznzWYAjKux+1CL4kMowCGlJj9jBcBvKxNJj
	qwQVX6PK2H8Bj7Ncmk/4xP6mIA2pgAMmbplFkKV+h29qQuFUNt94ixocxQQKPTN7maI5olk6ElU
	eXxtqwWggS6OU5J7tJtptlapo92xzQpJeWgq6MYRczo5W4rjJL+Oy8VFGKDTIh7K73GzFt1mxqH
	KrqYUW/dhalijA0nteJtCZS3mSgmO3uyWsCbcQDKyzf5ntne3jV13svfDKVb8H5Zh36oDrgaEqt
	pvfvBuGaEuVvZ1bTDOZbpadDYYfFO0m7hv4dWGz5VPw+atKqhNv154k484MLIu/IaagGwQF+Voj
	OTcCP9uZEZ3mEO8XFAxPtLPSb9NwayIv0coUvolVmdnZk3r9UjPjXWkYTUhneIl/vYdW2rHE/FF
	8ufepFkpEpWoM2A9FM+Q8LbI/bMM4fHfcsWyaymgfDfQeKDD3BHJpnrRzo7gNyLEewsO3iwU9mG
	L8
X-Received: by 2002:a05:6a00:813:b0:8e0:d2ac:6ed0 with SMTP id d2e1a72fcca58-8f274dd2ef1mr25249703b3a.13.1798700647197;
        Wed, 30 Dec 2026 23:04:07 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm26234692b3a.31.2026.12.30.23.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:04:06 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Tao Cui <cui.tao@linux.dev>,
	Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] erofs: tell 4-byte extent records by their size
Date: Thu, 31 Dec 2026 15:04:00 +0800
Message-ID: <20261231070400.1549757-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
References: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

z_erofs_map_blocks_ext() walks 4-byte and 8-byte extent records in the
same loop and takes pa == EROFS_NULL_ADDR to mean 8-byte ones.  For
4-byte records, however, pa comes from the disk, so a corrupted image
can hold that very value.  ext->pstart_lo is then read from its 4-byte
records too, and for a record at the end of a metadata page that field
lies in the page after it:

  BUG: KASAN: use-after-free in z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
  Read of size 4 by task dd/67
  Call Trace:
   z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
   z_erofs_pcluster_readmore (fs/erofs/zdata.c:1822)
   z_erofs_readahead (fs/erofs/zdata.c:1902)
   read_pages (mm/readahead.c:174)
   page_cache_ra_unbounded (mm/readahead.c:315)
   filemap_read (mm/filemap.c:2874)
   erofs_file_read_iter (fs/erofs/data.c:469)

Go by the record size instead, as the code above the loop does, and drop
the marker, which nothing reads any more.

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
Reported-by: Tao Cui <cuitao@kylinos.cn>
Closes: https://lore.kernel.org/r/20261229055945.677287-2-cui.tao@linux.dev
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---
Changes since v1 [1]:
 - drop "pa = EROFS_NULL_ADDR;", which nothing reads any more (Gao Xiang,
   sashiko)
 - add Reported-by for Tao Cui

Tested again on mainline ec4bfec84a86 with KASAN: no report in 1500
rounds of mounting and reading the image; without the patch it came in
the second round.  The 19 good images of v1 read back the same as their
source, and fs/erofs builds without a warning at W=1.

[1] https://lore.kernel.org/r/20261230083850.696126-1-noiroao@gmail.com

 fs/erofs/zmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..419752048037 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -538,7 +538,6 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 		} else {
 			lstart = round_down(map->m_la, 1 << vi->z_lclusterbits);
 			pos += (lstart >> vi->z_lclusterbits) * recsz;
-			pa = EROFS_NULL_ADDR;
 		}
 
 		for (; lstart <= map->m_la; lstart += 1 << vi->z_lclusterbits) {
@@ -546,7 +545,7 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			map->m_plen = le32_to_cpu(ext->plen);
-			if (pa != EROFS_NULL_ADDR) {
+			if (recsz <= offsetof(struct z_erofs_extent, pstart_lo)) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
 			} else {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1.windows.2

