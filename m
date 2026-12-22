Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4725606A333
	for <linux-erofs@archiver.kernel.org>; Tue, 22 Dec 2026 18:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4WhqzaS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv31q14R9z3bb6;
	Wed, 23 Dec 2026 05:05:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797962703;
	cv=none; b=gnOw1mttW3MkpysDcmuWOLuRdguwgPq46dZAXrXJDwBsBznU9FZW0q6hscv5hyYccXhog/sAUUK/eQy7CFcnHtsvbZ6ARzsxzOsiIkCvrICXdG1HjtHoosx26oFZMf6RrVwK801CHF0Wars84NA3cmJQPRH140wnO8bRsVS7Gk8FsrDAAuhi9ee3zEivE6iiV9gMYRhhn/kxgMfFI6cPU9dS3F/yivyeHvFoycmVW35UUAAz9k9uDev4g/xkX9+x3dVroswDH162o8MxU22F4ilO+vxUmrDAB3hBZcyiBO+7HGnyGFYhXpUYLuoChaPFtRxdhuzejPRbOCZlTwDi5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797962703; c=relaxed/relaxed;
	bh=tPbsqGMWLQxMXT9jaygUUYngkGnbto94nnjYUCij308=;
	h=Subject:From:In-Reply-To:References:Message-Id:Date:To:Cc; b=EBTrRJasVW7s7y5oadcb0nQvqbjId/EDRLWOR4r68LP+UdCuOc96hLLlS34D7aXDSdp9sbR8WFraOfCuyuOJL02otCGIy9F5ir+n4jJaj/g3jGc8kDHpsoyz1ZoXcgT8f/+/s41CBS4+C4M5spNNS1hQioy0gHJa208DZIsin4zjvxCTl+joUCL9Q3gSFHADhyBNr3LP/A7mMXFoLmLqal5A5fnk+gGSNooDXs/FjnY2nAt7uhPAKy1UZsizTXp67FBWITtU5MMcprS+ayMqiFxDwM/S08dDEUUbSOTvBiUlH0LbFaAWJQs/EVbXUeoVpTmE1wv94lT1UCgmgp+AAg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4WhqzaS; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4WhqzaS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv31p0Cg8z2ygn
	for <linux-erofs@lists.ozlabs.org>; Wed, 23 Dec 2026 05:05:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CA3262390;
	Tue, 22 Dec 2026 18:04:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CBC1F000D9;
	Tue, 22 Dec 2026 18:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962699;
	bh=tPbsqGMWLQxMXT9jaygUUYngkGnbto94nnjYUCij308=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=F4WhqzaSbeaUUZ49Czs19qW0FUE6IC9TyswtjCTBTvMcZZdWnMw1Bp9VfsJaexw7K
	 DeOpKtI2IGv6imJVX7f7a67ul4xyPJBVXcrIcLbumS6Ji5G6nV3KAltv6FwA1YRf1T
	 7A4iZOkFrjwEdXXJrL5f8KcJcZcwkQDpThVuisUuVLiE5Qzg+Vht/HvfTPfxkYOj/k
	 VbBmnI79lk1cbes+9w7ul0EYNETdt6cPnbgGyosuowD8W0K1SaTvc7P5kGDUdjszv1
	 2+5q9RmSabrQ6Fty3bvlVFJY84GpaV7nAKMQgRDBg3Z3cHuwYwTFCylu8D/Gmhyzna
	 sgZlYoZMig8HQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C1E3808236;
	Tue, 22 Dec 2026 18:04:58 +0000 (UTC)
Subject: Re: [GIT PULL] erofs updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
References: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.5-rc1
X-PR-Tracked-Commit-Id: 4df0770d65011cc5d96925561c8db5089f4d5b10
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: bdc537c51ce07275d4d05477bb5a05cd5d0128b8
Message-Id: <179796269768.1050280.676227140540921255.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:04:57 +0000
To: Gao Xiang <xiang@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>, Wenjie Qi <qiwenjie@xiaomi.com>, Chengyu Zhu <hudsonzhu@tencent.com>, Daejun Park <daejun7.park@samsung.com>, Chao Yu <chao@kernel.org>, Christian Brauner <brauner@kernel.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

The pull request you sent on Sun, 20 Dec 2026 10:50:55 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/bdc537c51ce07275d4d05477bb5a05cd5d0128b8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

