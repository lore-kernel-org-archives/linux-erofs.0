Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181D3606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 06:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WsvKew/v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz2dz5jMCz30V4;
	Tue, 29 Dec 2026 17:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::a3"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798524103;
	cv=none; b=K6W+tgB1TR8C/cI4suN0QK2txueIpG1OVzdvbreqhOdm4IORN7Q367n9NrZzjsJE0qlvlxaSjnNLl1qea6fEn581N7YF2O3fPQlbUtfP4H1ZGqbBvndKEmBf7WKYE0vCLkL/n78LED2lWixmEwHhqdZ7ZAnHeLz2WXkyzsz7W/mD/09WoPCFWoS1d8rEG52MSGVB4XPkpic+d96Ug7pjFeK/xQNQJ5iCgX8nUE4EH4dl1e4eh30DeqBKflAtAzOSiW956B2IL5WrX0LPTEVcrwHvv55SHgQpjaetezfq79xOYYznTd/7EAP+70s5D1CPCHlNdiLnWcCMCokamJz5WA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798524103; c=relaxed/relaxed;
	bh=Vd/GSeM3KnBHssRYKH4fXWr1/K4AY4WPy2TACOtyVjs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Nhi/6Lf/ve7xWOd7suAxBGxbqxDN5x89qHuUZptymmfpSPLWEbzOy1r324oU0Rlce3d9qk23qQE9wbzVEuNFOvRO70wa5gIIMlqL8t+Wo+8YEJnTvtvuBp4B2D3UIwMnXJuzmq1McKGNA/LlL8KcDLsdmjgi8U83E3U5S+5JOde4hn9HRWC3sXREiEfJrC7XGpwirsDmJgAsy1IpI2U7c59zSfZUBas3atWPibBDKYrDNZLI5tyR17WxT855o8YJNdSYgW/oR8YSmMOyJsKAi+3ZVuszsigfUJSOu1fTSeN6C79SNPfkSWjMiDHf4kqZFr4AkHSzYNVROJUq5AAZdg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WsvKew/v; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::a3; helo=out-163.mta1.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WsvKew/v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::a3; helo=out-163.mta1.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 80 seconds by postgrey-1.37 at boromir; Tue, 29 Dec 2026 17:01:42 AEDT
Received: from out-163.mta1.migadu.com (out-163.mta1.migadu.com [IPv6:2001:41d0:203:375::a3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz2dy3jTHz2xlq
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 17:01:42 +1100 (AEDT)
X-Envelope-To: linux-erofs@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=3DSMsAY8inv7REpr7meKfwVgsInlPHlktGZt74PUWKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524082; v=1; x=1799128882;
 b=WsvKew/voPAmC7oWw1jDQwiysqktyfH2kC1EdCfvDPyYoMcfTQ35gA5y5g7szDyMF9etpwTj
 8dusFTu2dSELtdFY0ANECP+pGRA7ZJxnxrUn1MQEXxjV8FTBIfCBwd9SLmYCLFPxrlpqLdMKmCD
 hfhv9HLUh+ymA+sV8g5Y5aNA=
X-Envelope-To: linux-erofs@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id ac33267c8d87da85;
	Tue, 29 Dec 2026 06:00:02 +0000
X-Mizu-Trace-ID: ac33267c8d87da85
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH 0/2] erofs: fix compressed mapping validation for corrupted images
Date: Tue, 29 Dec 2026 13:59:42 +0800
Message-ID: <20261229055945.677287-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Cui <cuitao@kylinos.cn>

Hi all,

This series fixes two missing checks when parsing compressed
mapping metadata in zmap.c.

Patch 1 rejects invalid physical addresses in 4-byte extent
records to prevent an out-of-bounds read and incorrect physical
mappings.

Patch 2 rejects fragment mappings on the packed inode to prevent
recursive folio locking when reading fragments.

Both issues were reproduced with corrupted EROFS images on
x86_64 QEMU running next-20261221.  Test results are included
in the individual patches.

The two fixes are independent and can be backported separately.

Thanks,
Tao

Tao Cui (2):
  erofs: reject invalid physical addresses in 4-byte extent records
  erofs: reject fragment mappings on the packed inode

 fs/erofs/zmap.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0


