Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFC7606A31A
	for <linux-erofs@archiver.kernel.org>; Wed, 23 Dec 2026 09:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SCrjS7kx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvRBf65ZPz2yks;
	Wed, 23 Dec 2026 20:14:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798017242;
	cv=none; b=GM0H6GX7tGebY9V3tQbSoGNy1N4BsKaFSkCH7TsDkzIFmq4xBH7PpTEBC6t703VWpAx0GC/uUjKIcrfpMWsKc2n2IGeqyjE582BYuv9uhBRuJwztfq51/c461djf6gt0VLTW0CIcm28/phs+mu+d90SKqQZuor/yooJT4Wd+egBG3RSnEYOpB3k+5LBodG4v3kU2qZDwTNNi27dDiiIlxP3aoCUrVPvvwELOlxVMQQUAGeFm7No8l2ZdK00AJcYQ5VE7GYnXIuHohSKkkLTB6Wg4yXc6AiYbDQKNBAKKCboq+Ng5qxAlLXMDfy8TJT2ZQ7GC0NuD0/CYjxwUjKMY4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798017242; c=relaxed/relaxed;
	bh=BwolboQecCgIRzpH3mHHxRubZ6EafR80GBg76fstiEg=;
	h=Message-ID:From:To:Cc:Subject:Date:MIME-Version; b=mkWG/bgUaGpxVh/bdQuNVDvi+iVViQ9xBXh+NImOHzhAK2pz8hGwsPb2qZjzaHJTmIzC7+Bm71MZiWJWRlIn57zqdCh1obfw1Do69y3kssH7YqUwa5jSrHUS9NiKBSLAM72VDx2JIbWLWTdRATLeGJYgZ5ZsyDOmtYWhpp8noNzjpYgNghpkDvD+3Zglu2OyPJJAgCBhiNkYRNSl1yBNAcHgxIGmEscCWJfa+6ch/Z3U/ptX2+P6m16jKoVIfSogqCYLhvxx+J/Y1IBRh+7nWYyYBLn+7GSUpLdPhj3p7AkENw7KwkhYwLGlyIl63twzSiq+JrzkKEddBZNqQ9NbAg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com; dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SCrjS7kx; dkim-atps=neutral; spf=pass (client-ip=203.205.221.245; helo=out203-205-221-245.mail.qq.com; envelope-from=1294581453@qq.com; receiver=lists.ozlabs.org) smtp.mailfrom=qq.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SCrjS7kx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=qq.com (client-ip=203.205.221.245; helo=out203-205-221-245.mail.qq.com; envelope-from=1294581453@qq.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 144 seconds by postgrey-1.37 at boromir; Wed, 23 Dec 2026 20:13:59 AEDT
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvRBb486wz2yST
	for <linux-erofs@lists.ozlabs.org>; Wed, 23 Dec 2026 20:13:59 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798017216; bh=BwolboQecCgIRzpH3mHHxRubZ6EafR80GBg76fstiEg=;
	h=From:To:Cc:Subject:Date;
	b=SCrjS7kxzjI08BE1CDGtOn5xXl0dWFwN62JsiOBnJJ+LyYyF2Cxe9T1LYmlJ/Hbfs
	 jMDXGoRaP8GxN3oZWXJMU1Pdi7NO7EM5L4eT86kutO4FvkA5HeY14quaI2L3wgAq9M
	 8FmgIal+XbZNsqlnNBr27ZVj3gVHZhpYQYWr8ZwA=
Received: from FENGZELIU-MC2.tencent.com ([61.151.228.151])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 295168CD; Wed, 23 Dec 2026 17:10:21 +0800
X-QQ-mid: xmsmtpt1798017021tfvkvljhm
Message-ID: <tencent_76EC54364FC316A425F73E2AAD556DBED509@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuglNBq6ajLJA/FlWTdwkk1v3kTPl4mxeIek4g9mzKgjE5NN+hQr
	 y1nGjWlJLX7iY00KdQfHz9aT9Av9fJ6hTYln4Gxagpv6ITVbJkV4vJCqMNp0A6hyAk0FNtuQspe7
	 nznMA1ZeOJBRqXO9bYuS0krVV8+xbMccbfdQVS6LQ7zBZmkfAkvbZJKjhSqmWlNK3ydyF0LJ7Z10
	 05e7xr7u+4M2X5qwTD/GcHle2bs/2IQ37aKL9y71ghJCVn/RmJQuIpw4ElW/3Shvzd4Jx2i+TGE8
	 6yvR/ON+SB8yTpRhIi6u3vkJRJd/WrA8S3UZ0Mk5DiiD0eYWSF+J41xrdfy8MYexAdZyah/MjDem
	 H0DreIw5+rx2R1m9wyzFS5gOzgyGuuBlQsNi8de5RrOvuavRFgJIttYTDVEj6UujW8ARp3bI/G9J
	 so7PNmvFeyD6gegYqq4P5RetV8MyPG1fF0mxb3P2j6C9v3Nmzl5cv+vKGbpOWUFfPjZgNF+qkhEX
	 Vwty9rYlKLgpLXNLDd2Hce70niHc/Qe+R/WgYE/+MrUH7IKM+JzcpSvlB1RlSxXfFI8NdkopAGTL
	 nfzXtPU5ZQ0xALGAJXVsn12kKg34E0pQsk/pkYyByKpvPHyWhhuv6u208EoJ3pxF+uceqPscVBdH
	 R082GCFuojeex0eosYHyuoqU52MnVkA1a+qujp0Jy3/DNoQ0upya38D1E73S6gyiB3Jfnu1qvTQB
	 JPIHijdWC+FSefJtqfgGC8trSs9xgcbYEU3QJle4+/r7iLbkB0Q0gy+57KyajoI9SPO9x1oi+gQk
	 OEf8gEqlzmj8XRUBUa3Ucnu71hPqdpB0wA3kOraO3yH4N7o7bw9KJJx4tkjBJKcimUomhoB+gZuL
	 ZCXbQFkTKOXrGm9tK+sBmY/6/heiZeWYvTbnsE6gLfHXEb5CPACg3xi4o6+s8ySgPDT+sy5Hg74n
	 R4QRGd0+xXFm0WIhBcN8iyWMD5ndQYINLEwfK7mwI+H7R0I+vfxnST5Mz4lp9Z1HPoAaExcPs=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Fengze Liu <1294581453@qq.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Fengze Liu <fengzeliu@tencent.com>
Subject: [PATCH] erofs-utils: lib: allocate non-regular tail data on main device
Date: Wed, 23 Dec 2026 17:10:20 +0800
X-OQ-MSGID: <20261223091020.71645-1-1294581453@qq.com>
X-Mailer: git-send-email 2.50.1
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

From: Fengze Liu <fengzeliu@tencent.com>

In layered rebuilds with multiple blobdevs, importer_params.ddev_id_def
is set to the current layer's external blobdev id (1, 2, 3, ...).  When
an inode has only tail-end data, erofs_write_tail_end() allocates its
tail block on ddev_id_def regardless of inode type.  For directories,
whose dirents are metadata belonging to the main device, this encodes a
non-zero device id in i_blkaddr; reading the dirents back then fails
with "erofs_io: invalid device id 3" and an I/O error on 4+ layer
images such as pytorch.

Only regular file tail data should follow ddev_id_def; keep non-regular
inode tail blocks on the main device (device 0), consistent with how
directory data is allocated elsewhere in lib/inode.c.

Fixes: 54dd7ebd10b5 ("erofs-utils: mkfs: enable `--blobdev` for flat inode layouts")
Signed-off-by: Fengze Liu <fengzeliu@tencent.com>
---
 lib/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/inode.c b/lib/inode.c
index b8824e2..a499aca 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1152,7 +1152,8 @@ static int erofs_write_tail_end(struct erofs_importer *im,
 				params->dirdata_in_metazone;
 
 			ret = erofs_allocate_inode_bh_data(inode, 1,
-					in_metazone ? -1 : params->ddev_id_def);
+					in_metazone ? -1 :
+					(S_ISREG(inode->i_mode) ? params->ddev_id_def : 0));
 			if (ret)
 				return ret;
 			bh = inode->bh_data;
-- 
2.50.1 (Apple Git-155)


