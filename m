Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29477606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 18:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjr745jY9z2yNj;
	Tue, 08 Dec 2026 05:22:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796667760;
	cv=none; b=QEkR0yj7oWe+u+IrwLokFtpEg1WlMpTjxOdVg8oPwLmeOpsMdPTyHA5s+mGbrVsXiynLESnhu+v9QrkPS/PlyAspiY427Y+V6e9MfZvSV71OG8mGlWJahvZHNFmFRJVzb0Ahl/kzEVoUI1rXB/mjY8OHgEbCoINBj28XiFGGLEhP60pAC46iIOHwS7vc1for2vqnDxSoW7mgZr4tOiU2gbOkdjCeNXPtEKUIUUesPDNUN5x0bikfqb0Faq/4fjyrbbC0EDQhx6nGklmHEqcg/EZIBy98F1F5BIKzNGCAKbEilGKNfDqpI8VnW+rQ4ITtA7LvLajIM7ToVKQpZOPczw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796667760; c=relaxed/relaxed;
	bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:In-Reply-To:
	 Content-Type:References; b=amjO5GeLZClNUhf5a10KC8Zc8JPmn7ESI24PMtuktyKnFfGsNCf8GnnoLm8gQzhmBbNHOimY9WVLpvAAzKu4NJJVvZfE3zBGOnYtPt3RSK2R7XVz03l2vDkjgeuuTFIXZW6pznjH+zl34+QxXBSqsu1mpAhblj35OnudA2uDGMFSmY0PIJlRZo1yvkiPRPZEuHMShvu3+HEb9qFFncNsWRjLehxewt5rHSzNtBJl9yxGx3l9sRvtuBHejhSbE8tkedU+kOD4TsN01dXALEQt9E1VF14eRXP15/wIuHlNWszFwNDwyOAuqzHqRvHo2wWsBL4LHZOxIYJTCQUVJNLrbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com; dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1; dkim-atps=neutral; spf=pass (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org) smtp.mailfrom=samsung.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=samsung.com (client-ip=210.118.77.12; helo=mailout2.w1.samsung.com; envelope-from=m.wilczynski@samsung.com; receiver=lists.ozlabs.org)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjr7239LFz2y2T
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 05:22:35 +1100 (AEDT)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027;
	Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796667744;
	bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=h0Rk6ln19s80kwcezpd3wl6zDMTTNYa7eb4kfnzNfkb5qWadcZuKHKWangcMcksbH
	 VH39eXJuwp68O/lt7OZR2D6d1On56TjsoLv+oyJBTvInAHdjkp83vI1JKCxa1mAfZ3
	 mj9ln/9YlfKpK+OZkoOwAbhuw69o3AO+A03ANLWs=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c~vC8tKtd_z1164611646eucas1p1G;
	Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261207182222eusmtip15a8acf0127ba68b74a827892d5bd1447~vC8rOi5Mm2962829628eusmtip1a;
	Mon,  7 Dec 2026 18:22:21 +0000 (GMT)
Message-ID: <b4d2a4cb-50c0-45ec-9228-5cda23e21fae@samsung.com>
Date: Mon, 7 Dec 2026 19:22:21 +0100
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
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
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
In-Reply-To: <axYg7RGyOhgTTheN@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-EPHeader: CA
X-CMS-RootMailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
	<20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
	<axYgcgKnVdGxkv2M@google.com> <axYg7RGyOhgTTheN@google.com>
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 04:01, Sergey Senozhatsky wrote:
> On (26/12/07 11:58), Sergey Senozhatsky wrote:
>> On (26/12/02 18:33), Michal Wilczynski wrote:
>>> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
>>> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
>>> than x86_64 has general-purpose registers, and tests for an external
>>> dictionary on every candidate, even when none is loaded. On the 4K
>>> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
>>> replaces.
>>>
>>> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
>>> up the hash chain search without a dictionary": input without a
>>> dictionary gets its own copy of the search, without the external
>>> dictionary branch, which checks the maximum match length on pointers
>>> it already holds. Output is unchanged.
>>>
>>> The pull request is not merged yet. If upstream changes it, this patch
>>> follows; once a release has it, the next re-sync replaces this patch.
>>> Note the change in lz4_deps.h's description of upstream/.
>>>
>>> Link: https://protect2.fireeye.com/v1/url?k=5b5d5526-3ad64061-5b5cde69-000babff99aa-cc3caba8e94f1042&q=1&e=6caaac6b-409b-47c1-97e5-17a95b024f96&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2216
>>
>> Worth noting that this and next PRs are not merged upstream yet,
>> as far as I can tell.  Do we want to wait until they are merged?
> 
> Ah, #2217 was closed in favor of #2230.  It probably makes sense
> to not take any un-merged PRs (now and in the future).
> 

Agreed, the intention is to carry only merged changes, ideally released
ones (#2230 is merged already, just not released yet).

I carried those patches in v3 so as not to regress zram, as explained in
the cover letter. v4 will drop 16-18 and take only what upstream has
merged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

