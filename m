Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48AD606A32D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 18:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hLU/9Gt+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjrd52F6xz2y2T;
	Tue, 08 Dec 2026 05:45:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796669113;
	cv=none; b=S6mivkfMjNvOae4LATl97ViIx9KoIA/GN/8h3PZKlh+QaLuN1/uiJJhAufyDKs/w6iGV6sxS7eM5BbcQCcsb+0UBA+KgLt/cJ6IK+mJbD2icNPGWJ5+TQ4MtI9zh3c/0FJTfj94zBSkY6vuB8ZQpKdCXLceWjgOa/ABwL3ysYrtEuNkABqdqC/zMhckb7vvlnIavgSpqkytcjyBbD+CUv2zALg8W1otvaMHs3o/Ys1qB7xMues5zLRsPqOo8sMVQnmEaFydSAZUMA0w0a2Q8ISYVerQO/2OKqevMSTbdOg1uEIQQ+RISJtu7wP2Aao7IdJ66wrtkxx6lA0svlLQRag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796669113; c=relaxed/relaxed;
	bh=DdxgNbnu6MCTLQ7PMH6f4vs9iwGrqmAt2RlarjDbgDI=;
	h=Message-ID:Date:MIME-Version:Subject:To:From:In-Reply-To:
	 Content-Type:References; b=jyOSu8S8+LlGurcgT1azVPaQt7OdIkElsTGJe2LGG6/cMjbX2CYgBWKKXhPf7m7cO8Q46QgJlhI+oF64MDOtPofewjXuMqXTR1pYIPbUNR68uIO6lX5TU1nOYEz4huYERaJlJ0SLsmIoYLRZSU+s7hBPhjT+WQqmu7zQt84wOkYNUon8GOQm1qnw94FLN3KWpJzF/Hl1hauTg3gNYr2LxijGsVWkY3sO64xDcFa2lUg7Lbj3bteNbgfbPqhTHXGR0TGqJcwEjeF+VM/ghOhHMroNygcAPAhumGVT1C09bBARVJfWmG1+ORtvozklK4c0M3/FISsoUrRxazWUPFE/oQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hLU/9Gt+; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hLU/9Gt+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrd21RQqz2xlh
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 05:45:08 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261207184458euoutp01d243e8537625e1f389fdb15156e4c368~vDQarivxZ1201612016euoutp01M;
	Mon,  7 Dec 2026 18:44:58 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261207184458euoutp01d243e8537625e1f389fdb15156e4c368~vDQarivxZ1201612016euoutp01M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796669098;
	bh=DdxgNbnu6MCTLQ7PMH6f4vs9iwGrqmAt2RlarjDbgDI=;
	h=Date:Subject:To:From:In-Reply-To:References:From;
	b=hLU/9Gt+X96NX8QeCa4Z1K/Pc3cyhdGqgD/UN4ugaAyXcRFz1JtCxcNQZ+dyHpK42
	 qye7/AUaFGR1OmqewKwpDPDn5ot28nNx3V+w/B0s+RUQ5ZgawcbtbjvzthWQATTTQi
	 8unVf02Kz5JbeSeqYix1K/gmAjGbFnySJ+bF1bII=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261207184457eucas1p18eff92a6b7dc4d35f377cc41bb1c7051~vDQZurmxb0347303473eucas1p1k;
	Mon,  7 Dec 2026 18:44:57 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261207184455eusmtip294d12ec101bf5394be837ad1cbe736ed~vDQX5aHzA0619806198eusmtip2j;
	Mon,  7 Dec 2026 18:44:55 +0000 (GMT)
Message-ID: <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
Date: Mon, 7 Dec 2026 19:44:55 +0100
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
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
To: Juhyung Park <qkrwngud825@gmail.com>, Yann Collet
	<yann.collet.73@gmail.com>, Nathan Chancellor <nathan@kernel.org>, Nick
	Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Richard Henderson
	<richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, Magnus
	Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, Thomas
	Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Andrew
	Morton <akpm@linux-foundation.org>, linux-doc@vger.kernel.org,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>, Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-s390@vger.kernel.org, Herbert Xu
	<herbert@gondor.apana.org.au>, Jonathan Corbet <corbet@lwn.net>, David
	Laight <david.laight.linux@gmail.com>, Eric Biggers <ebiggers@kernel.org>,
	Gao Xiang <xiang@kernel.org>, "S. Biplab Raut" <Biplab.Raut@amd.com>,
	linux-block@vger.kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org, Nick Terrell <terrelln@meta.com>,
	linux-parisc@vger.kernel.org, linux-mips@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-alpha@vger.kernel.org, linux-erofs@lists.ozlabs.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207184457eucas1p18eff92a6b7dc4d35f377cc41bb1c7051
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65
X-EPHeader: CA
X-CMS-RootMailID: 20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
	<20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
	<axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 11:11, Gao Xiang wrote:
> Hi Juhyung,
> 
> On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
>> FYI,
>>
>> 1. The 'current' macro rename is merged upstream:
>> https://protect2.fireeye.com/v1/url?k=ba6d4c94-dbe659a2-ba6cc7db-74fe485cbff1-25b24f9b970be76c&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2112
>>
>> 2. Latest LZ4 tag causes EROFS decompression corruption.
>> I've been personally running latest LZ4 and encountered this recently while
>> working on Android.
>>
>> This was fixed upstream via https://protect2.fireeye.com/v1/url?k=412bb13f-20a0a409-412a3a70-74fe485cbff1-d3e4a4bb5a70934d&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2102
>> but not released as a tag yet.
>>
>> Once other merge concerns are resolved, might wanna ask Yann to drop a
>> stable release. I'm sure he'll cooperate if it's for kernel merge.
> 
> Yes, thanks for catching this.
> 
> LZ4 v1.11.1 codebase is now broken, it should be fixed before
> this series lands into the kernel:
>   either this patchset merges the inplace LZ4 fix or
>   wait for another new LZ4 release tag.
> 
> Thanks,
> Gao Xiang
> 
>>
>> Thanks,
> 

Hi Gao, Juhyung,                                                                                                                                                                                                               
Thanks for looking. v3 already carries that fix as patch 11 sets
LZ4_DECOMPRESS_INPLACE_MARGIN() to upstream's new + 65 lz4 PR #2104.

Agreed it is cleaner to take it from upstream though. #2104, #2112 and
#2230 are all merged, so v4 will pick those upstream commits and drop
the override. I've also asked Yann for a release with them in previously
closed #2230 PR thread [1].

Gao, could you have a look at patch 11?

[1] - https://github.com/lz4/lz4/pull/2230#issuecomment-7492288313

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

