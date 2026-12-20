Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3035606A31A
	for <linux-erofs@archiver.kernel.org>; Sun, 20 Dec 2026 09:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkHSvXXw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsc8p6csJz2ynW;
	Sun, 20 Dec 2026 20:51:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797760266;
	cv=none; b=Wpu+cv+370lh8MkRWP1bmXHQlez+Z/+QLmvUtZcZHh6JteMCiBk3tZoJerJt/s5j35RBqGsxeOIPXfTZY3bq5pKOtbxCVRsfNGMgpq22IpjuWMwe6R95Ja+fVASacn7ODpTKrutfSHCfK/17ZfUkoRzfRZ2a8yiFIw6jNiqvh98dvyY9xSWoEPq7e+7tqw8D52W9O8NriE+8pc/X7dvsnGB7fNpL9eqIHsV9XbPv4hWJYEQSF89ZAz7m4iHpYi9xRdlSVO2V1ICyNL/t0nnx8i8qzb5P8dENCPGnYYMU0rKZTl9UAhRAva18T4QqDZ5Bwu7NIyn67ooTKb+Grrm7Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797760266; c=relaxed/relaxed;
	bh=2aBGLInAHQZOnqW/weYi/OPZomg302Nno3ZNCCph5NA=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=b36oDVRlbjmDsJgAXmt6pbOsDNVUiC22bdDGhezmYXOLoXR4uJdQpEn4eA5+wkLnczDAOcEKrZnyS4mcNVYSsLMWPvyQcqcj3VL4zItjUhyyFVlYU6DhzyZdo0lkkESW7y+kDJz9Gtlj/WsuVq06VjLrLSl0ou+MK0vDxFsJlmjIIv8hUDNAOi2drfBJ/2kwoCrHSOTrdgit3CV1oyfh1AvAhB8LwmmY1unssKxK3q4fGIz8kLctXJRJ6CKPWsusbYKb0U6XRCXqGpmPs3d5i7fr6+iDcrVxvCXrCAcqvR2KliiLT+xhgeCLGMcuo9LlATL/DpW9idXMIjE4rerOJw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkHSvXXw; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkHSvXXw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsc8n6nYTz2ykn
	for <linux-erofs@lists.ozlabs.org>; Sun, 20 Dec 2026 20:51:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C668960141;
	Sun, 20 Dec 2026 09:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1D61F000D9;
	Sun, 20 Dec 2026 09:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760262;
	bh=2aBGLInAHQZOnqW/weYi/OPZomg302Nno3ZNCCph5NA=;
	h=Date:From:To:Cc:Subject;
	b=fkHSvXXwnD42T5B1at6CsLnvkswhT40WO+O5/QdWYPYmH4PmV02Wx0PvtKAqk2qvt
	 4m4P1B/X/En6MkX3abfwHsc5YxcnUjT9pGfobZ8PmyUdzHxRuqHvm+7h0D0GorKuXK
	 lCDINMLHvLySJAcU5okhT0dWOBplC1st5sTiU/65x060/lwwSGfBN2up07xdD2M7F2
	 OrgryBsJZ+COX+uzczlpPtKoHDI7SAozM2FLHbkp5uEj2vbsXGachEnDZHuj7TmYRT
	 QEXeSD8bIgrmuVve++B9TMx5xlrYr4K/v91y+pWJgA5hPVImy6tE0+UOgoSTwMmHXV
	 IwXazVoO5aHRg==
Date: Sun, 20 Dec 2026 10:50:55 +0100
From: Gao Xiang <xiang@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>,
	Wenjie Qi <qiwenjie@xiaomi.com>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Daejun Park <daejun7.park@samsung.com>, Chao Yu <chao@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Subject: [GIT PULL] erofs updates for 7.5-rc1
Message-ID: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
Mail-Followup-To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>,
	Wenjie Qi <qiwenjie@xiaomi.com>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Daejun Park <daejun7.park@samsung.com>, Chao Yu <chao@kernel.org>,
	Christian Brauner <brauner@kernel.org>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Could consider these commits for 7.5-rc1?

It includes RWF_DONTCACHE support for compressed inodes, buffered I/O
with drop-behind fallback for compressed O_DIRECT reads, and support
for passing extra device fds via fsconfig().

Also some fixes and cleanups.

All commits have been in -next with a conflict with tags/vfs-7.5-rc1.lookup
mentioned in:
 https://lore.kernel.org/all/20261218-vfs-7.5-rc1.lookup-c86d7bb453e7@brauner

Thanks,
Gao Xiang

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.5-rc1

for you to fetch changes up to 4df0770d65011cc5d96925561c8db5089f4d5b10:

  erofs: avoid size truncation in erofs_readdir() (2026-12-18 03:00:49 +0100)

----------------------------------------------------------------
Changes since last update:

 - Reduce page cache footprint for one-pass reads with RWF_DONTCACHE

 - Allow O_DIRECT to read compressed inodes via buffered I/O with
   drop-behind

 - Allow passing fds for extra devices via fsconfig()

 - Lift the 16-bvec limit on I/O requests for file-backed mounts
   using a bio_set

 - Random fixes, and cleanups

----------------------------------------------------------------
Chengyu Zhu (1):
      erofs: accept file descriptors for extra devices

Daejun Park (1):
      erofs: allocate file-backed mount requests from a bio_set

Gao Xiang (7):
      erofs: remove dead device tag fallback
      erofs: open extra devices when parsing mount options
      erofs: fall back to RWF_DONTCACHE for compressed O_DIRECT reads
      erofs: update module description and authorship
      docs: erofs: fix text style and formatting
      erofs: validate internal inode types
      erofs: avoid size truncation in erofs_readdir()

Wenjie Qi (1):
      erofs: enable buffered RWF_DONTCACHE reads

 Documentation/filesystems/erofs.rst | 299 ++++++++++++++++++------------------
 fs/erofs/data.c                     |  28 +++-
 fs/erofs/dir.c                      |   2 +-
 fs/erofs/fileio.c                   |  43 ++++--
 fs/erofs/internal.h                 |  10 +-
 fs/erofs/ishare.c                   |   1 +
 fs/erofs/super.c                    | 117 ++++++++------
 fs/erofs/zdata.c                    |  10 +-
 8 files changed, 287 insertions(+), 223 deletions(-)

