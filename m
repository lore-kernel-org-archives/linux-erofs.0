Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6291F606A32D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 15:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUcJ9TNv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkMx60Jj9z2yPR;
	Wed, 09 Dec 2026 02:15:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796742953;
	cv=none; b=bte62nvTxzpFNmHTrlnoqE0Bmv7kttB1i+bsEIo69mief4nU70DOg9b6x8duxL44rC8wvi6OH0c76kQcdmqZOs9huJqDJ06b49RDZ1sisLV1SBHCXEt+kNisXlCq4vaKrJl1wY+3TQvgO0yOEWkt30E5zvP8huGnCt/PzCNdUW9KFwAz9x/vdLYsuzVtIeQp96Cg8eFONKSNb5YwPYsddtLyvu05eInDdWchll2qV2X11j2Cw1FP60p9/oNxNIJUmOSo/u9F5AC6M+24LukIUXY6xray4vv0ROuAFbZrbxzaW57RVCXmg8ywDlFbmoyMB5ncCw0uxHcwFUUK5NCAlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796742953; c=relaxed/relaxed;
	bh=v/gN9xs6HS1mzlzSAiOGI5Kzsw8L3VhdxX5O7YMoaS8=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=F4pHcR3AI48K6jxGbuQFybf53/4fJkpxWskWip69yTZI9fr4i80fXRzSGvISr27Vo6YzZbAQY8Smf4aqLjGnsiKdebpa6OhmfNLH4ANEyaosbPcjwSwbyJ5ASnTORdSmbij2c+g9Z0zQY6bProxeh2uYSo4a2r3qTLctB4Ij/qGHzxE2ejqNgW57P2b52GdjQbBffzZk01I9yeXioFjMuCU248HkN/Y0V9AN/f+2BNtygpRx5GWWV6OLzQ+zpnIkmlXGsMj2LjPon4TxfJEVSrjicWQbUObg+cXMewf02VJ+Z0vnQnO9M3O/YVBlGRlUiHiVIjIIr0Uu22eTvKsD/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUcJ9TNv; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUcJ9TNv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkMx50FRkz2y2R
	for <linux-erofs@lists.ozlabs.org>; Wed, 09 Dec 2026 02:15:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6866F62615;
	Tue,  8 Dec 2026 15:15:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99541F00A15;
	Tue,  8 Dec 2026 15:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742950;
	bh=v/gN9xs6HS1mzlzSAiOGI5Kzsw8L3VhdxX5O7YMoaS8=;
	h=Date:From:To:Cc:Subject;
	b=cUcJ9TNv29DkX1AJiXhfuwN1NexcYKcjl27359e/MX8wQnx5SL5/GraoTC8AlS3vP
	 o4BJAESPcoOTesAFJPkcZCvX5xcMFuef8I99Ti5fz38rKGUt3k20kdeeVpp1oRc+gr
	 VKB5T2IbobcxwvIXBUGSvbRzXJpGggLEMhpNNJohJsBJZ4HHvjZEFuqKtlqQzE8sYQ
	 NSo2Qq5I96EMcjY+8hHEr3Fkqx12kVILUpl7eYyNqqOeA03jphEJmC/eo0f6El5ERG
	 b15MhTKzEDZeGonKL5wSg8Y4bWEw3AMT6O+zKqAYvYqCjg4NBLuWRwhPibYS62fpB1
	 xQP5V1agfC14A==
Date: Tue, 8 Dec 2026 16:15:34 +0100
From: Gao Xiang <xiang@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] erofs fixes for 7.4-rc7
Message-ID: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
Mail-Followup-To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Could you consider these fixes for 7.4-rc7?

All of them are small random fixes. Details are shown below..

Thanks,
Gao Xiang

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.4-rc7-fixes

for you to fetch changes up to c9f1f6a547f699016bbe3425ea34828b042139c7:

  erofs: validate fsoffset alignment and fix metadata reads (2026-12-07 11:04:23 +0100)

----------------------------------------------------------------
Changes since last update:

 - Fix out-of-bounds metadata accesses with certain fsoffset=
   values on block-backed mounts

 - Preserve unspecified mount options on remount

 - Disallow enabling inode_share on remount to avoid a NULL pointer
   dereference

 - Minor cleanup

----------------------------------------------------------------
Gou Hao (1):
      erofs: reject turning inode_share on during remount

Nilay Vaish (1):
      erofs: use page_private() in z_erofs_is_shortlived_page()

YanXin Li (1):
      erofs: validate fsoffset alignment and fix metadata reads

Yifan Feng (1):
      erofs: keep the current mount options on remount

Zhiguo Niu (1):
      erofs: print error code in erofs_err() of erofs_readdir

 fs/erofs/compress.h |  2 +-
 fs/erofs/dir.c      |  5 +++--
 fs/erofs/super.c    | 41 ++++++++++++++++++++++++++---------------
 fs/erofs/zdata.c    |  8 ++++----
 4 files changed, 34 insertions(+), 22 deletions(-)

