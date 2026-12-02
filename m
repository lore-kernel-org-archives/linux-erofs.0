Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087FD606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b48pEQz2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfYLN4MNcz2xPb;
	Wed, 02 Dec 2026 21:06:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796205964;
	cv=none; b=i5tHT3O3onbzE2jfRngmA3EdslxowreCxcJ3ronycChVkhGwYhn5hNAubGCOBUVMYXkKRxwuekbRYmqlR12lg1D0MEdDNLcD3UgJS8Cwds/yZPFVIk9a0OJLC5eVjwc/2JXi2beMaM0j8oyNJ+ZuJYUFqNOsNI+FwBNvGiSijJJo+GpGksDpRFFFTkPQrBJpbVYUQPG/SGFlfF07sPx0SFvRb4/H/ZnZlA20u0tLVm8sTB8M/CL4aiZ0HNj8kB9P+0tvsywJqnKrUl/SsBT/BBJ7Ya29LjQRhdMFfOcwWPM4c4fEG1DrX5xZd3zVZPT/Lqty/gd5vCr/TQwYjooALA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796205964; c=relaxed/relaxed;
	bh=6QO+qpBcy/do4QSvfj+4VsWebidcRLGC5SYYoaEsFfc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:In-Reply-To:
	 Content-Type:References; b=HV1I9XLQSk0+2DkhjhTHkGFzNtBp61VHzOa5D6GLjyyLTT/jmGXBSPrRkk2xbsuZ4eO092M4rbvt4iIY6QWsfvUNQUAlMyIDJvzWFXRieV6tgBJc1g14e8M5/XpREjdk4LNqaVd33Erqk/i6Tim2pVHC2+f3T3ZVQIU8GBGwZOmS1gafpp/Yt6TP31kcpcQR9+TN0jv4ARTx7fz3UrCV3Vp8gaux20QeRc3YP6F1592aKrkAVMDjl1p+VdqPeyApgFQeN/W7VfuNR03VSfQjdEAVPu6sbbl0rliegGTHKFsdWQ5z/8scF8e6I/rOK/k1TuQe2cX8/C0Srrjt8HYcpA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b48pEQz2; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b48pEQz2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfYLK3vTVz2xLf
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 21:05:59 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202100548euoutp0130b452a172d7aca27a1a6710e7d15f4b~tZ8s0AO_s0568205682euoutp01c
	for <linux-erofs@lists.ozlabs.org>; Wed,  2 Dec 2026 10:05:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202100548euoutp0130b452a172d7aca27a1a6710e7d15f4b~tZ8s0AO_s0568205682euoutp01c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796205948;
	bh=6QO+qpBcy/do4QSvfj+4VsWebidcRLGC5SYYoaEsFfc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=b48pEQz2PxgzBmPtC1QSPTJvP0EQA0Xz97vVnjP/Q10b5K2zO0AV7NRyCPYpH7cLg
	 rgRD2tBfTUiEJKDDmiZ2B8+mv5fNd9q0EM/VnTaFxe4Kc4wq303HFGiE9K2AvHrMGN
	 V5EbBFqBWaSrfpiuDGFxQIWJvK7xioag+C5fqrtw=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202100548eucas1p2ec08b5dfd6f9afb0934f38fb048d25d6~tZ8sbWGFL0320503205eucas1p2U;
	Wed,  2 Dec 2026 10:05:48 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202100547eusmtip14a3ad1543bf1165199b150fbdb7ff8c2~tZ8sBfRaT0533505335eusmtip1E;
	Wed,  2 Dec 2026 10:05:47 +0000 (GMT)
Message-ID: <cb2dac17-c0c4-4667-9b69-ce4c77e3229a@samsung.com>
Date: Wed, 2 Dec 2026 11:05:47 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/lz4: add KUnit tests for compression and
 decompression
To: "S. Biplab Raut" <Biplab.Raut@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org, Brendan Higgins
	<brendan.higgins@linux.dev>, David Gow <david@davidgow.net>,
	kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261202035930.3881569-1-Biplab.Raut@amd.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261202100548eucas1p2ec08b5dfd6f9afb0934f38fb048d25d6
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202035934eucas1p10c724b4489ed0abfed4f72d26d216dbe
X-EPHeader: CA
X-CMS-RootMailID: 20261202035934eucas1p10c724b4489ed0abfed4f72d26d216dbe
References: <20261120122356.2801415-1-Biplab.Raut@amd.com>
	<CGME20261202035934eucas1p10c724b4489ed0abfed4f72d26d216dbe@eucas1p1.samsung.com>
	<20261202035930.3881569-1-Biplab.Raut@amd.com>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 04:59, S. Biplab Raut wrote:
> Hi Michal,
> 
> Hope you're doing well. When you have a chance, could you please share
> an update on the overall status of the LZ4 vendor series, including
> whether v3 is still planned and any rough estimate for posting it?
> 
> I understand that review and merge timing depend on the maintainers and
> other factors. I'm happy to re-run the KUnit suite on v3 and provide
> updated Tested-by trailers when it is available.
> 
> Thanks,
> S. Biplab Raut
> 

Hi Biplab,

Thanks for checking in. Yes, v3 is still planned.

While testing I found that upstream lz4hc compresses 4 KB blocks
noticeably slower than the current in kernel fork which matters for
zram.

Correctness isn't affected, only lz4hc compression speed. I think the
fix belongs upstream rather than in the kernel copy, so I'm filing two
pull requests to lz4 first, and v3 will reference them.

I expect to post v3 this week hopefully, as I don't intend to wait for
the PR's to be merged but simply offer a way to solve the regression.

Thanks for offering to re-run the KUnit suite, that would be very
helpful. I'll Cc you on v3.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

