Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED211606A31F
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 08:36:00 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0Kz2740yz2ySp;
	Thu, 31 Dec 2026 19:35:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.57
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798706158;
	cv=none; b=OhKSlqEexdUeXodPAyVAej9X/LQQqKgNRmaSIBiHX3fucKsB5LLXjI/xDgLBjYys8XZKIWErE6GYXIEeGZQ8QbwL/vj2xDcGChLqBN8I1IV+vozyY8b0zKjPNhVWKt2PBzwj7Kt2mcw8afzJSbakMVerMkZG379DYUGi4HPzN+eTTXN+NPG6Vv/21oErUlDoSyHVHU6ox+15ge1RpjVslMcKmNrE5iKc0CsDmA+5ae5crD+r6NWfU1L6qderpmwJ8GjoJIIO6Ebq7AuYX6PwRVaAygEolklpyy+OQmHm+qlB90hG1yD/SOQPstKpgrhzuppRUrew6Ijuu0nsD48/9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798706158; c=relaxed/relaxed;
	bh=CdxWiF3IGEms8sW+M50yU9t4MvRjeLJlOyYE2OdHQNw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=SS4vKiMQtL6iL32nh58M0NN7+kb7NVbUObHIcvsPGli3/l/GSP37noUz1Ho9DaezaSL1LA7CxD6O9+pORoXoUWvlA+vWnQXQRaC/eSpSn+KgMq3UQcOn+4wD2vsTnycEO2Q3vizwHR0AaElGA9K7zq3zzVMyVBFoANwdojYE+C9d9curdE4eeelKT0DPveDezch3O2icDAfCMM1/CwxW7QoLIa+2QMtRVkjCB9RIyMlvai6EXfpJ8XMfU0Cwhuz8W6YEXtt/SfkzQcuWL4w26EKnVCqsJUxQhErLIiNQV6B4dQv1enenR5ZjLHlpD4Qfc9Tgs1ErrtUHHEvMZ4zA3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.57; helo=out28-57.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.57; helo=out28-57.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-57.mail.aliyun.com (out28-57.mail.aliyun.com [115.124.28.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Kz13s1dz2yRc
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 19:35:55 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2432005|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00120426-0.00038937-0.998406;FP=5291521026994193760|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kaHPrHT_1798706147;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kaHPrHT_1798706147 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 16:35:47 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 0/4] erofs-utils: fix Windows hardlinks and compressed TAR imports
Date: Thu, 31 Dec 2026 16:35:39 +0800
Message-ID: <20261231083543.28948-1-hudson@cyzhu.com>
X-Mailer: git-send-email 2.51.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

Preserve full NTFS file indexes in the hardlink cache and fix two
problems in the serial compression context.  On native Windows,
read diskbuf data at explicit offsets when compression falls back.

On Windows 11 with NTFS, unpatched experimental (4ebd830270ad)
timed out after 120 seconds with --workers=0 and produced incorrect
file contents in 5 of 13 parallel runs with the TAR from issue #65.

With the series applied to dev and experimental, all 87 regular
files matched the TAR by SHA-256 in each of 30 runs.  This includes
tests with inline data, 4 KiB chunks and a build without threading.
Each of two NTFS hardlink pairs shared a NID with a link count of two.

Link: https://github.com/erofs/erofs-utils/issues/65

Chengyu Zhu (4):
  erofs-utils: lib: keep full inode numbers in the hardlink cache
  erofs-utils: lib: initialize serial compression locks statically
  erofs-utils: lib: avoid racing on the serial segment count
  erofs-utils: lib: use positional reads for diskbuf fallback

 include/erofs/inode.h |  2 +-
 lib/blobchunk.c       |  7 ++++++-
 lib/compress.c        | 12 ++++++++----
 lib/inode.c           | 26 +++++++++++++++++++++++++-
 4 files changed, 40 insertions(+), 7 deletions(-)


base-commit: 3a167ffbf22b52f8bc8c6ddc0a03b9599efca8d6

