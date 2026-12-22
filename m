Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E69A606A31A
	for <linux-erofs@archiver.kernel.org>; Tue, 22 Dec 2026 02:18:55 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtf253rBdz30Wg;
	Tue, 22 Dec 2026 13:18:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.69
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797905933;
	cv=none; b=lHxflH39oorEDsipqS/vvk3G25gqn9sIVNs9Fnufyr4Uic1/Mzr5/z3Cq+CCeTnkDG/2wfmOtoSucI4tEsZQdW5JCiC2TfTT7r31IrfOn/CcGAJ2wMLeyxQJNG+SkgkBLdU6aVdTus0cVUCMkhvMReyIAHMgnrM72z59jZmP9FY892vXyGR5U6ugcrPFctYVQTChUMZEQBk73yC376/Dntx3Rcs+xZdSTiTfEYV1jS+EZEFdcAlZcTveIX65HBJRywklz9y5z4fOMyBIKV0EIZyCofo7EIEm6SC9ebwADkN8zST9QvIt5giP/mUpl4aA++HEub2poff8Hcgt2jxMWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797905933; c=relaxed/relaxed;
	bh=h28H+P/WW09U5VYYAWLydjLzAlXPS7SziZ8qkeIyncE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=BIeIf0emdW86/13QGmQGrHP1svQlz/0PJwF9qErnOsfUMmI7a7BM7H9AMU/I9ROdQW4M0To0TnhwGrONNnLxzi7fTOktam2M0/+sTXC7Ixq2hewg+Xf76Afqod4Ih6BGS78v6S+FaRCE4fpKGGU+QPNgZjQBlspRRGxJAVQmDJk6qcPGCAd9RzVLIBiN6vlYAtG62MSh9dTPW8CxWRxBtmpU0eSi8mRFqA/sez0aXMOPqCL/BKyFzY5uvkJQoixReK9nnREtZnBiU9ta5H63Yt6j5gtnpQXzpkV0DhCw9+J+G/EZ7BfK8aQoO3KMz6pYsqkwd9gfXJTNvTV4wt2+tw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.69; helo=out28-69.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.69; helo=out28-69.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-69.mail.aliyun.com (out28-69.mail.aliyun.com [115.124.28.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtf240WFwz30Wd
	for <linux-erofs@lists.ozlabs.org>; Tue, 22 Dec 2026 13:18:49 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3927704|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0206917-0.00186467-0.977444;FP=5755726113456981586|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kTJELY7_1797905922;
Received: from HUDSONZHU-MC1.tencent.com(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kTJELY7_1797905922 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:18:42 +0800
From: ChengyuZhu6 <hudson@cyzhu.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>
Subject: [PATCH 1/2] erofs-utils: tar: recognize NUL as a regular file type
Date: Tue, 22 Dec 2026 10:18:39 +0800
Message-ID: <20261222021840.94566-1-hudson@cyzhu.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

A minimal ustar archive containing a one-byte file with typeflag
NUL (Python tarfile.AREGTYPE) reproduces silent file loss:
mkfs.erofs --tar=f succeeds, but fsck.erofs --extract omits the file.

Handle NUL in the regular file case so the original byte is restored.

Assisted-by: Codex:gpt-6
Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
---
 lib/tar.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/tar.c b/lib/tar.c
index ddaa7f9..3d00942 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -936,6 +936,7 @@ out_eot:
 	tar->offset += st.st_size;
 	st.st_mode = 0;
 	switch(th->typeflag) {
+	case '\0':
 	case '0':
 	case '7':
 	case '1':
-- 
2.51.0


