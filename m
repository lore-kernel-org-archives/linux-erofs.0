Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F287606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 18:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6eAgLAf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkRlx1w6wz2yjR;
	Wed, 09 Dec 2026 05:08:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796753293;
	cv=none; b=El99MQVb5juhd2vduTHnl4k5WEhMDzzN1isbOa6YjtUl8msmpC2RkKb6eYmUHdBLdg32mdSF2y0nmzIlQnf6/A8+3KpeIJX5wRc2vZ2bmwnhzhLrXoKRKXg9eyk1YQTfhkeIkzhlj/vjQS4k3Qvm9rgtZx0aDzmSq7uKEXC0hq9W6auqgF2PMZeEMGkk9k1KvP+5WvXAHxSNancwpAO3OppKHPq5l6S4pRFjpYDgrBge7bNQnJ/dTRWmqluvMAL1hkvK0FpOre+2mp9qNkNPQxFKKNwlO78lo9eM9ZSWCiC0g8A0zTOHmpF9H23+GT6wVrtdDNyFDNMfmad92m4Apw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796753293; c=relaxed/relaxed;
	bh=0I+hNkG+Y/6tk1NLZTgVeqOoz/JH8uT/y2Hz/Ic2KzI=;
	h=Subject:From:In-Reply-To:References:Message-Id:Date:To:Cc; b=NBFfDbKFgEcXbfT2UhbMkelZsufvuXolnB8TSQNSJZTque+mZ5kdvcwASNwCDAH9cKMEUS7dUZc+T+KM/3EgaVJi68/H1z71RmcNMw1pOxNpukza4bG5bNrah2GzQen3SyOloc4qupxz08knl3xvS/B5P7I28IqzAQ2xO9rFbOVAEImjPznBt9HrA/GdYfJW2wiqV8E4X5OAdDOa43LJO/k7QppPOnoZkwzPs/V1kiRvIeyv/6k6U5iDnRUfFFmDXMUxRLbcpgNCXi/DtQhaSzZJ9mLZEAUpBK+SaWxfmPLAIFhBhz0s8TdwYrJpgb7oFFlFEIm9vn18P3yMn4YA5g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6eAgLAf; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6eAgLAf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkRlw4gclz2yhb
	for <linux-erofs@lists.ozlabs.org>; Wed, 09 Dec 2026 05:08:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C39F64171E;
	Tue,  8 Dec 2026 18:08:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C2F1F00936;
	Tue,  8 Dec 2026 18:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753289;
	bh=0I+hNkG+Y/6tk1NLZTgVeqOoz/JH8uT/y2Hz/Ic2KzI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=X6eAgLAfpZMQ32xgxew4u92N2/DrSX45qjOHW7xkQNWlF4MOiziqLuuPipzWm0upd
	 3oh006qnd4iCVs2Xavgknbyyq8w4G9trxlV5Y2kKkNqWSMXu/CkfKO/2CUTLsWGmN0
	 LoIZLZcSfkKEU9BQjCGqu3cdz9yc2e5OnPxIGxzwxXqmUCX7O8oA4NnbEIsRpXCbte
	 BjayWF/04eOkZgW7aPYSdkUUTwReq33QElBqvKoLA706RRfDbN2PRTuSZjJMGFqyVB
	 rjMvh+bUjax0x85/t+jZqNR1zcAUFunD/LzatOmNc0O/gbGuaIE+EGblVPI2VCkH5q
	 WvI0EfJTckOHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 981C43808236;
	Tue,  8 Dec 2026 18:08:09 +0000 (UTC)
Subject: Re: [GIT PULL] erofs fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
References: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
X-PR-Tracked-List-Id: <linux-erofs.lists.ozlabs.org>
X-PR-Tracked-Message-Id: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.4-rc7-fixes
X-PR-Tracked-Commit-Id: c9f1f6a547f699016bbe3425ea34828b042139c7
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a881f0a88e12fc971c84ea699875540ecc3681e0
Message-Id: <179675328811.1362879.3733396142258122166.pr-tracker-bot@kernel.org>
Date: Tue, 08 Dec 2026 18:08:08 +0000
To: Gao Xiang <xiang@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

The pull request you sent on Tue, 8 Dec 2026 16:15:34 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.4-rc7-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a881f0a88e12fc971c84ea699875540ecc3681e0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

