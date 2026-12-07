Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B450B606A322
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PSDy7OvM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpYK2KJzz2y2T;
	Tue, 08 Dec 2026 04:11:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796663509;
	cv=none; b=kmyV7J8umjrkXfv0ZqK3l8+KJ4GxOPgOeX3YMMtsNv7RyEsHcmBVk60Z/9bm80gnKqP9u5siozkLt93UoZljRhSc0b6Yyb+ym3y9jndVYkcNmcjigpapojGgmxWvKK5X/9epFzhTAnDxDraHUeTB8b7jTOfoYC17sgsWRlOD5usUlkbwr8zK1z5mmMmNlmG2tLzZCsNVlGkOy5GskXliSLaDJKpAGsNtS0vij10ITwUw9aTHN7glOFA1YxssGCboZwMQgLo4RjUb6VihO/Q3Eh27rBq2PCY5k86OUGcmzz30JpSSpibAGII4k1zmnlVwEyvCYMvHkjnf+k/dqcwffg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796663509; c=relaxed/relaxed;
	bh=Xp+qYVKFuTKAIvUEJZSeuvqmGOh8x1ibwdqRhkRAEmw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:In-Reply-To:
	 Content-Type:References; b=gMhm6MOkdUNp8SOZ8S2zhpE8nh/WvpKA2p+MVNhK/JrLzxZiS0AtmfLP18KxAG3tqMb7xGw4hmNCxIfjIIDblnNeZDwcMnAXFjbgRHndLpFw7EkJZt8lglmVqrQCK2fvzsME9GPZsveOIjxl+6FE3oxCByhzunCLO3cetbo9aitsFHPN4hZWT3pXmBBOvpw/sGIOuo8EaH8v85BRM9dwt2UUGLlveF94NaRG9jrpuQMXm6hfAOPU81L+GwEdoEY+I4uItl7kxlGolbDektOpA/TTxTRlQleDptGAtuuUzwKp5JFgYinMEJ6mOPh1PLROEu7Z8msZI6yz88AgHCRpuQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PSDy7OvM; dkim-atps=neutral; spf=pass (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PSDy7OvM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpYF3FKMz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:11:43 +1100 (AEDT)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207171132euoutp029658dd8994a2d59799d5d54b30f2fb41~vB_1xoWM22966529665euoutp02D;
	Mon,  7 Dec 2026 17:11:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207171132euoutp029658dd8994a2d59799d5d54b30f2fb41~vB_1xoWM22966529665euoutp02D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796663492;
	bh=Xp+qYVKFuTKAIvUEJZSeuvqmGOh8x1ibwdqRhkRAEmw=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=PSDy7OvMKOpWU8Hntr+sHh+tN3P4jMUgeHU0DTBzza06y4QKnZwXmbQaenu7l6YXe
	 hLK/VB21LjOAU9E18iFwxiRlRY0OesA9TW8H+6QV8r0MjtsF33rMRCjHVpIqI7+64L
	 ssEeQRETEdWKcsie8i1vXLRSzsU6cvw4SBXfz9p0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261207171132eucas1p2540548ffe3ef7f71beca56bfd2781ed8~vB_1ekfBu3020630206eucas1p2Q;
	Mon,  7 Dec 2026 17:11:32 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261207171130eusmtip2d8ae82f6f6f97cbeaf2852f9edcc85ed~vB_zoa7jL1885318853eusmtip2j;
	Mon,  7 Dec 2026 17:11:30 +0000 (GMT)
Message-ID: <db05d3a3-1452-4dd7-9f49-1f5a144a2f80@samsung.com>
Date: Mon, 7 Dec 2026 18:11:30 +0100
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level
 9
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
	<ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
	<justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer
	<tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Jens
	Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>, Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>, Herbert Xu
	<herbert@gondor.apana.org.au>, David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axYIOrW13VTnj8D3@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207171132eucas1p2540548ffe3ef7f71beca56bfd2781ed8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
	<20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
	<axDTLreo7yRoRPrp@google.com>
	<2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
	<axYIOrW13VTnj8D3@google.com>
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 02:14, Sergey Senozhatsky wrote:
> Hello Michal,
> 
> On (26/12/03 15:25), Michal Wilczynski wrote:
> [..]
>> Or I can drop the patch and pass the levels through unchanged.
> 
> Let's do that?
> 

Sure, v4 will drop it

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

