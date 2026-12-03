Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAC3606A334
	for <linux-erofs@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgH435c8rz2xLF;
	Fri, 04 Dec 2026 01:26:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796307971;
	cv=none; b=m3rc1wkYAX4VUWwqDM5Bxd788LyRA3iIVloGUaZ/cmP7g1FGbjNmuO8VJzrg4vl+UcZmgxmS0GYmYDYas9g2FPm0NEL61rMJQUodaSuqXy9CSMLncpmWDt00L65s70VRtmWL0XJiSgxhchbWPm2nPW4PcVUMrizXjIDbO7NuKopsxxzmJssXlHBReXDGF0LUXAsQaHZnm2wrQlOJvhx1ohf1Np2dFnXRotuBd2r9aWC4rOSBrNwKMn4JkhNIznglZkYtE7UrAyv+v6XdKxGBAi/qrT4hJB5TOKp42VTM7KnUDErBCuS0Avow+BNG+mqlDlFr6AXBhDI2Bv4OTpBDDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796307971; c=relaxed/relaxed;
	bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:In-Reply-To:
	 Content-Type:References; b=oW0pciYCIstCjvQqcCDIrWzcZ+59QJCI09HOtY7r5bsnLA23Mze3D/hTSU9yU9e8d61EimJSbbAeSPW71sU8SY6QlbirR1y076GxzF6wLArUveH+8TJqbOPm0d7HOyUHbFx89H8MnCuoFxXgxvhaUJEA3wArEVBsAb5co02mx5XRxOvxqi97KRBsrZeI9PHAJfgImca/dEIOokKPsRL5ThhVRlqicNAoX8yXetJl9FgUyweIjqQQBSaxHWvJpSlshw7OQ+2p/zI9ZnyzjScAQTwHB6RtOaS/2jQ46ptiFtM7+QJncg5Idj0mZPTNfPH0QTKA1TkdwgSyRmweD7mmTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs; dkim-atps=neutral; spf=pass (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.11; helo=mailout1.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgH410CJZz2xL4
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 01:26:07 +1100 (AEDT)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j;
	Thu,  3 Dec 2026 14:25:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796307956;
	bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=o66O9JSs8/pvGChhQclnOqP/j0tEZenzrvb0iKRMFHX2yIcRBJFCERXR1cJjt98jd
	 pw1pNeTgP97e2DuEMULr/WvDlmHHoqkNCKINwQBhAzwBPmGtcyu4PQYrKG9pByeI0/
	 uF1y8XxRq2wgzNvABvHlX6YwO7dKkGrv7Nd13mog=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa~txJGD4BY12761327613eucas1p2E;
	Thu,  3 Dec 2026 14:25:55 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261203142553eusmtip29d5c347e7eb1409f08b4c9cce401b1f5~txJEIx-Wb3180631806eusmtip2h;
	Thu,  3 Dec 2026 14:25:53 +0000 (GMT)
Message-ID: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
Date: Thu, 3 Dec 2026 15:25:53 +0100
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
In-Reply-To: <axDTLreo7yRoRPrp@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
	<20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
	<axDTLreo7yRoRPrp@google.com>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 03:26, Sergey Senozhatsky wrote:
> On (26/12/02 18:32), Michal Wilczynski wrote:
> [..]
>> +++ b/drivers/block/zram/backend_lz4hc.c
>> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>>  		 */
>>  		pr_err("invalid compression level %d\n", params->level);
>>  		return -EINVAL;
>> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
>> +		/*
>> +		 * These levels select LZ4's optimal parser, which on a page
>> +		 * compresses 2-5 times slower than level 9 for well under
>> +		 * 1% smaller output.  It suits data compressed once and
>> +		 * read many times, not swap.
>> +		 */
>> +		pr_info("level %d compresses as level %d\n", params->level,
>> +			LZ4HC_OPT_MIN_CLEVEL - 1);
>> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>>  	}
> 
> My preference would be to just return an error.  We should not correct
> "bad" user input.
> 

Levels 10 - 12 aren't bad input today. Zram accepts them and they compress
within 0.05% of level 9. With the vendored lz4 they select the optimal
parser, which on 4K pages makes the output at most ~0.25% smaller
while compressing 2-4x slower.

The clamp is there to keep existing settings as fast as they are now.
-EINVAL would instead break them on a kernel update.

If you're fine with that, I'll return -EINVAL in v4.  Or I can drop the
patch and pass the levels through unchanged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

