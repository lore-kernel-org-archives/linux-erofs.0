Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61930606A321
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 10:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjdDh3Q7Jz2xNC;
	Mon, 07 Dec 2026 21:11:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796638308;
	cv=none; b=SDN8y+ZMGcSDVDnpfMPKl9J2xX9va1+1VfMtmvIZUSgaYk5vPuT3NBksVaN3LVxhJajlilocQqWQp2n6FbHlocrbKiYj7tlGxm2vgMkzn/zl0VqXarIiKb9aiEne70xQTMziVRbwTx2q3FjakeIxMbGr9JAL28EWLKXrAGU7/fqQNnKdhzx+l8nY4TIerOZadAKB1KQQlXPi2nqUaD0d+iXDyZHu6oRgid95sbk10Y1UgUkPeBsTtDYwQTHbIQJNPUjMpvDHhADwqeiAVZFyAO51cpOHcBwZXBv+lg5HHoBCM3l1IwrnYEeEkUeXeJumxIbJoChl5yRPvBQoOMPgwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796638308; c=relaxed/relaxed;
	bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=hk6OgsQ1YHrVz/EuPkAJytyMCN0Zsk9IoMK3q4/Iv/1dIl2s2TyQryAsTzlnlBLDTBZ81R+L/923F7Gp4DR/ss45YSYhO4fBfFQ4D5ThQb7XRd1Lab1xtly3w4YSJSyV/puL5I3+gURVTlwwFhtQiXTiEAR2X6+zUfHkPcLRLklEbKyNs8eyF1Dz+Jtdg4Tzq6B7icGXq1XJLKwgq+EDXwsXjYv9q9sIXVUKLCJH2Ok4h4N2IOhoAAIEHaQuzu10vhXkZHiR7t42AYWvGHRuC10XkkY/q2RAUtKA33rWWeIkUFeLaoyzvaS4t+wwHX8zTGlRuD1W6RED7nHPNAlmzQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjdDg1JL0z2xGr
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 21:11:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 935EB4397A;
	Mon,  7 Dec 2026 10:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787671F00936;
	Mon,  7 Dec 2026 10:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638304;
	bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+SWB4LcodFi53b0zkERZq2k3bqMGoeT/X8DkbZIIXBN1jDHYM58tB7xtI1O6IRVY
	 mayUWmdS5Ahagkr/Q0bdJVVxCABSxI8vgBY8FEfvojQ5qGb6TKLVMoT5TQWsz79CYu
	 9Hd5NwDbEhjpU7LCqocSoQChwBEZlNEDDrApI9SiAcUAXPfzi+u22IKV1r6GYZx13w
	 DCgb4lrga7iHcCd5lApNwyogKz0DQbmk6BpfapvYdNW3b4XDt9qWc0fM3ZUbL7nVYP
	 RO46ask1FjkITw8SACQX/aRl1bYKWNvbBa9D5x3QVxHT4kTOUeTuR4dQM7cpbFI90a
	 D4vH83WsBKvxw==
Date: Mon, 7 Dec 2026 11:11:25 +0100
From: Gao Xiang <xiang@kernel.org>
To: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-doc@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-s390@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Corbet <corbet@lwn.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Yann Collet <yann.collet.73@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	"S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
Message-ID: <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
Mail-Followup-To: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-doc@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-s390@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Corbet <corbet@lwn.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>, Gao Xiang <xiang@kernel.org>,
	"S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
	linux-erofs@lists.ozlabs.org
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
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
In-Reply-To: <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Juhyung,

On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> FYI,
> 
> 1. The 'current' macro rename is merged upstream:
> https://github.com/lz4/lz4/pull/2112
> 
> 2. Latest LZ4 tag causes EROFS decompression corruption.
> I've been personally running latest LZ4 and encountered this recently while
> working on Android.
> 
> This was fixed upstream via https://github.com/lz4/lz4/pull/2102
> but not released as a tag yet.
> 
> Once other merge concerns are resolved, might wanna ask Yann to drop a
> stable release. I'm sure he'll cooperate if it's for kernel merge.

Yes, thanks for catching this.

LZ4 v1.11.1 codebase is now broken, it should be fixed before
this series lands into the kernel:
  either this patchset merges the inplace LZ4 fix or
  wait for another new LZ4 release tag.

Thanks,
Gao Xiang

> 
> Thanks,

