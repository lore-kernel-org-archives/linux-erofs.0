Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6A1606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 07:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI23y3oH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk9vy19Mkz2y2B;
	Tue, 08 Dec 2026 18:44:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796715854;
	cv=none; b=J1/sUNiGk3avFH1Uit39xMbmjmJMgWpJDmTgEGvb4/0/IFYzH21S/FE9goU89SLxSOiNPtqY8GuVlANfx47+iAMiudT1/3iULhrkfszYrKVTpnuEy8Fn3bs7CLD1pUWKYLVrOf9TXWFo6iMxSLtTA62QZ8poSZmrGqISkolmP11boCx6rqvXl2iyAryVgkh766B0Y7pZxHn0DP1vXXDX8AoJDJwEwXG8+RHNw9OWjIzTaQLZY5UZTwFhvtIlXVM0xt29ncIPREbbKBxxfsVWXdiaHeHQFQCZCrVBV3n42MxYxJSjXbp2yptmNlG2X98xNd4dhhSdD8cYkRlgeX18gg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796715854; c=relaxed/relaxed;
	bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RnXu/5EOEX4ho62paJLDx9iR+o0guKAQRYB9CXrtS5iBx1fxvw090S5fxnwkiqXmh59dBaJ13KerQAbmuGkujbAAip/MC+uAc+6N6iryU+6LGg/jJ94hy2XE/zxngDGhemwow281/TI2QqKm6vGcer4UdSKPiHtJ1rdFnuRAsyZY4q96+R+PFzvlSoHnpSYCATnT/LsksrrO9nq7vu+0Wk91CZZVgViL1T/ccqCQpxQSLT7rpqwQqN1dqS9sV0uDGWo90uAQwLuek4C0IMAaCX1/BMu5x03666LNSqCXfzwg5SpaR+WIK3IRDty/yaQMkzRUMC/KBUmZ6imipSG2lg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI23y3oH; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI23y3oH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk9vw6CZRz2xqv
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 18:44:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9797E41622;
	Tue,  8 Dec 2026 07:44:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE021F00A04;
	Tue,  8 Dec 2026 07:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715849;
	bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QI23y3oH65n4cgUfXE/Swu419Fi2nQTExYS/HGv5UJlx8s/qXxra4Zd4FnPu6biFD
	 anB9+OTIQ2jT2L+baGH1Rt0uvEVr3gA06Pnsja49ieUJdfdmHsxkZ4jWb1pDkt+qdC
	 DJ5UvwTaW2UTzxBTTQT4czvIiygRfY1zso+Az2PD7/K56Q7FIOs2RDhFDNWDwlnhcz
	 ko0kyRNpHOHSFJw2qL0RLpDsyFuI72jzt6PeTjfYxi0zfQGQwpnP9bAOrsJamwhAJX
	 eYoR07VAJbdcUwB5OkGg4KhlaOMtstwyfI/ti/rVp1pF7i8Tpr89oV+opUA7EeE6Ev
	 bgfRSwAHHbyNg==
Date: Tue, 8 Dec 2026 08:43:49 +0100
From: Gao Xiang <xiang@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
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
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
Message-ID: <axe1NAT1WHz_c6xT@XiangdeMacBook-Pro.local>
Mail-Followup-To: Michal Wilczynski <m.wilczynski@samsung.com>,
	Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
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
 <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
 <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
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
In-Reply-To: <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

On Mon, Dec 07, 2026 at 07:44:55PM +0100, Michal Wilczynski wrote:
> 
> 
> On 12/7/26 11:11, Gao Xiang wrote:
> > Hi Juhyung,
> > 
> > On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> >> FYI,
> >>
> >> 1. The 'current' macro rename is merged upstream:
> >> https://protect2.fireeye.com/v1/url?k=ba6d4c94-dbe659a2-ba6cc7db-74fe485cbff1-25b24f9b970be76c&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2112
> >>
> >> 2. Latest LZ4 tag causes EROFS decompression corruption.
> >> I've been personally running latest LZ4 and encountered this recently while
> >> working on Android.
> >>
> >> This was fixed upstream via https://protect2.fireeye.com/v1/url?k=412bb13f-20a0a409-412a3a70-74fe485cbff1-d3e4a4bb5a70934d&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2102
> >> but not released as a tag yet.
> >>
> >> Once other merge concerns are resolved, might wanna ask Yann to drop a
> >> stable release. I'm sure he'll cooperate if it's for kernel merge.
> > 
> > Yes, thanks for catching this.
> > 
> > LZ4 v1.11.1 codebase is now broken, it should be fixed before
> > this series lands into the kernel:
> >   either this patchset merges the inplace LZ4 fix or
> >   wait for another new LZ4 release tag.
> > 
> > Thanks,
> > Gao Xiang
> > 
> >>
> >> Thanks,
> > 
> 
> Hi Gao, Juhyung,                                                                                                                                                                                                               
> Thanks for looking. v3 already carries that fix as patch 11 sets
> LZ4_DECOMPRESS_INPLACE_MARGIN() to upstream's new + 65 lz4 PR #2104.
> 
> Agreed it is cleaner to take it from upstream though. #2104, #2112 and
> #2230 are all merged, so v4 will pick those upstream commits and drop
> the override. I've also asked Yann for a release with them in previously
> closed #2230 PR thread [1].

Thanks, but that is not a blocker for this series.

> 
> Gao, could you have a look at patch 11?
> 
> [1] - https://github.com/lz4/lz4/pull/2230#issuecomment-7492288313

Thanks for the explanation, yeah, I checked it,
that is fine.

It looks okay to me now.

Thanks,
Gao Xiang

> 
> Best regards,
> -- 
> Michal Wilczynski <m.wilczynski@samsung.com>
> 

