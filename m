Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA28C606A31A
	for <linux-erofs@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=hCkRpE/k
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdkVT4Cxsz2xGg;
	Tue, 01 Dec 2026 12:55:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=222.66.158.135
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796090113;
	cv=none; b=CAYsOQx6laBs7J9+wGcPMuxpWHDnOcLv8tmsvnUwu7SC6SwnnZJUaY3h02RxMAqZz1hWBJ9cKW34bGw4BQUlbjhEJ9C+xOSeU4vg2ITS6axPAH8TkpxWZhLphcSvfQ66HCSB5BI4R+eJIAQ+kV6ob2C2W79AaFe7pAglOXqfjzItV6yJMldnpaNtndIHEPjjnKAaE9yYxXWhL8E5iQc4RL0mz1MaCv50qfscYzVW5yIZY1d90WPwbdFDSwrGqdiWKtPKjhxlQznDCxerT+p1GwpkXfFZaUIB4L/hlvzsGT5UuarrEUSSogB1ClfjI2bKboPaS3TdWTTucICm/CtTdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796090113; c=relaxed/relaxed;
	bh=UPTD6vFEoL23CCxlSDs4gfrxfXFA8rVSPTMuMfllg6I=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=U8lCSWY24NVfq9e5Wthr5LQe5QNCMWM7gvZm28cLcfcwopdNthrMtI/+GGee6XNZADQplR9woD2cWU2ncmpAadZt5XFMLv25ltXl4ci3Zcs5bP1oVJhJHOaPQybIiLmJAHKAmYUpzF1WCjrnxE8uk5jI77EOtTlAyVnOHnFyEeQUIz17mU/SKypeVqbJtuP7e8vxNUiEAF9zS7dkr5/UUljJhNBiRCvG6HO+YSTpT7TG3TBKlcWNzZNab4eBy8lW8D1dug30vtrUZi37JqJve+DLiVIqT3OYUbR7YOXPl8p6rhfJnET17jWSOb6x0mRVKRd0EuzkE35gXQJBOmj11Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com; dkim=pass (2048-bit key; unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=hCkRpE/k; dkim-atps=neutral; spf=pass (client-ip=222.66.158.135; helo=shsqr01.spreadtrum.com; envelope-from=zhiguo.niu@unisoc.com; receiver=lists.ozlabs.org) smtp.mailfrom=unisoc.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=unisoc.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=unisoc.com header.i=@unisoc.com header.a=rsa-sha256 header.s=default header.b=hCkRpE/k;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=unisoc.com (client-ip=222.66.158.135; helo=shsqr01.spreadtrum.com; envelope-from=zhiguo.niu@unisoc.com; receiver=lists.ozlabs.org)
Received: from SHSQR01.spreadtrum.com (unknown [222.66.158.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdkVQ1LmGz2x9N
	for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 12:55:05 +1100 (AEDT)
Received: from dlp.unisoc.com ([10.29.3.83])
	by SHSQR01.spreadtrum.com with ESMTPS id 6B11rQjg072975
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 1 Dec 2026 09:53:26 +0800 (+08)
	(envelope-from Zhiguo.Niu@unisoc.com)
Received: from SHDLP.spreadtrum.com (BJMBX02.spreadtrum.com [10.0.64.8])
	by dlp.unisoc.com (SkyGuard) with ESMTPS id 4jdkSH5VWhz1VVX;
	Tue,  1 Dec 2026 09:53:19 +0800 (CST)
Received: from bj08434pcu10.spreadtrum.com (10.0.70.50) by
 BJMBX02.spreadtrum.com (10.0.64.8) with Microsoft SMTP Server (TLS) id
 15.0.1497.48; Tue, 1 Dec 2026 09:53:24 +0800
From: Zhiguo Niu <zhiguo.niu@unisoc.com>
To: <xiang@kernel.org>, <chao@kernel.org>
CC: <niuzhiguo84@gmail.com>, <zhiguo.niu@unisoc.com>, <ke.wang@unisoc.com>,
        <zbestahu@gmail.com>, <jefflexu@163.com>, <dhavale@google.com>,
        <hongbohbli@tencent.com>, <guochunhai@vivo.com>,
        <linux-erofs@lists.ozlabs.org>
Subject: [PATCH v2] erofs: print error code in erofs_err() of erofs_readdir
Date: Tue, 1 Dec 2026 09:53:07 +0800
Message-ID: <20261201015307.1883761-1-zhiguo.niu@unisoc.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: SHCAS03.spreadtrum.com (10.0.1.207) To
 BJMBX02.spreadtrum.com (10.0.64.8)
X-MAIL:SHSQR01.spreadtrum.com 6B11rQjg072975
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unisoc.com;
	s=default; t=1796090026;
	bh=UPTD6vFEoL23CCxlSDs4gfrxfXFA8rVSPTMuMfllg6I=;
	h=From:To:CC:Subject:Date;
	b=hCkRpE/knoBFM5HrOfJn5DLYkVTwsuKcvUodMFKhKVhJ47cUNEWAsc8U0TFpTrIRa
	 rxmqcJdOZa7QK93hIXPpzMwe9zwStMN/HPwOjmb445bSvzFe57+m8/gslStjNOBEIy
	 wNMcUlaXuZ7eoBrLfhQPta8xHRxARez3KkNvoJyGkjY5V7eZGBtjES6nqd34gyJ592
	 1rI0OjggYZ6ek39prF4DXPIt8+8r7x+wjvdLuZfrIeEHEMv5Fj2ITadeA6AFI6Y3Yy
	 malFOuk6nS7spwk5XUqkZr1ZGVjFqxz9f4u6SMAiB2B/cIOZzFYiLBsoScEwp0X8Gm
	 or+4IMdmymGeg==
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under system stress tests, the following log frequently shows up:
erofs: (device dm-8): erofs_readdir: failed to readdir of logical
block 0 of nid 124

Without the err value, it is hard to tell whether the failure was
caused by an interrupted read (e.g. -EINTR) or a real I/O problem.
Print the error code so that we can get more clues to the problem.

Also fix the similar codes in other erofs_err() call sites where a
real error code is available but not printed:
- erofs_read_superblock: "cannot read erofs superblock"
- z_erofs_init_pcpu_workers: per-cpu workers allocation and CPU
  hotplug init
- z_erofs_readahead: "readahead error at folio ... @ nid ..."

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
---
v2: use %pe for print err pointer suggested by Xiang
---
 fs/erofs/dir.c   | 5 +++--
 fs/erofs/super.c | 2 +-
 fs/erofs/zdata.c | 8 ++++----
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/erofs/dir.c b/fs/erofs/dir.c
index 4aa52a5f204a..a39489fe7df2 100644
--- a/fs/erofs/dir.c
+++ b/fs/erofs/dir.c
@@ -83,8 +83,9 @@ static int erofs_readdir(struct file *f, struct dir_context *ctx)
 
 		de = erofs_bread(&buf, dbstart, true);
 		if (IS_ERR(de)) {
-			erofs_err(sb, "failed to readdir of logical block %llu of nid %llu",
-				  erofs_blknr(sb, dbstart), EROFS_I(dir)->nid);
+			if (de != ERR_PTR(-EINTR))
+				erofs_err(sb, "failed to readdir of logical block %llu of nid %llu: %pe",
+					  erofs_blknr(sb, dbstart), EROFS_I(dir)->nid, de);
 			err = PTR_ERR(de);
 			break;
 		}
diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e92a7fa90ae3..ce1191c83079 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -273,7 +273,7 @@ static int erofs_read_superblock(struct super_block *sb)
 
 	data = erofs_read_metabuf(&buf, sb, 0, false);
 	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock");
+		erofs_err(sb, "cannot read erofs superblock: %pe", data);
 		return PTR_ERR(data);
 	}
 
diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index e981e371d6c2..02a5342cec9d 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -416,13 +416,13 @@ static int z_erofs_init_pcpu_workers(struct super_block *sb)
 
 	err = erofs_init_percpu_workers();
 	if (err) {
-		erofs_err(sb, "per-cpu workers: failed to allocate.");
+		erofs_err(sb, "per-cpu workers: failed to allocate: %d", err);
 		goto err_init_percpu_workers;
 	}
 
 	err = erofs_cpu_hotplug_init();
 	if (err < 0) {
-		erofs_err(sb, "per-cpu workers: failed CPU hotplug init.");
+		erofs_err(sb, "per-cpu workers: failed CPU hotplug init: %d", err);
 		goto err_cpuhp_init;
 	}
 	erofs_info(sb, "initialized per-cpu workers successfully.");
@@ -1896,8 +1896,8 @@ static void z_erofs_readahead(struct readahead_control *rac)
 	while ((folio = readahead_folio_last(rac))) {
 		err = z_erofs_scan_folio(&f, folio, true);
 		if (err && err != -EINTR)
-			erofs_err(realinode->i_sb, "readahead error at folio %lu @ nid %llu",
-				  folio->index, EROFS_I(realinode)->nid);
+			erofs_err(realinode->i_sb, "readahead error at folio %lu @ nid %llu: %d",
+				  folio->index, EROFS_I(realinode)->nid, err);
 	}
 	z_erofs_pcluster_readmore(&f, rac, false);
 	z_erofs_pcluster_end(&f);
-- 
2.43.0


