Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14610606A322
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 02:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DEuCMOBa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjRcS2yRPz2xlh;
	Mon, 07 Dec 2026 13:58:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796612296;
	cv=none; b=ZBQ//R32AQG5v05FV921KmoyqoPM4ks0IPjBJX1Wne9RXOowjENfDOez+DgbUwdxjdTph+8RU2lWqhNacRXSPmeLxRyA85YmljkE1kTfTOx34zELCwv4UkzrfJGEYlVxsDd5iiaqWUvLyLPwqC6Ew6y4vKgWKMtPO87rt15npjZ70dYnKaJC2C2iIIkUt9yJ1XO4WyNst9rYGFtnLJzGadsNDVyxresc1Qe0+17OYdhVO/iBp35ccYF+4zpB74ykea7skZhxxmhkR6YkhLhfEQExFS7KABfImdswrWvgn/ZGPNjUjHxXSkd0ohSU4CR6rG88eRYnNsjdpRDLemrGwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796612296; c=relaxed/relaxed;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=nP+rHhpNugo+Gg2qJiobo+dAsK80PwnmhCWzTO8x3XrSi/uHTFiItED4Cw7XNVU2StEAz27wRhkhefvIiWoH6Wb/s6l2d0H2Py07Cg4kFJzesQnwRpdPLdKY2uGJkhd2wAqzy37nY/Qm+NlxlwH8Ts9zTFqgbpW0wGxpZHDB431gYSdLORrQVtuVXQ2LLUH1x5L5GTDw1dK0fGBCRwzfwRn/Ezn7//ys3DsZ7++Dc57hAbyD0LZkTpKJXqgJnFtomc2WOQnc3SfIupCEN4DzGYeaPsFwJ7rrIiT6Z7Z8z3ounPL1fwHWtwG1peq7Dt0voUtrvLv8PH0y3bCH6Vfv3w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DEuCMOBa; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122d; helo=mail-dl1-x122d.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DEuCMOBa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::122d; helo=mail-dl1-x122d.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com [IPv6:2607:f8b0:4864:20::122d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjRcQ6V8Lz2xSN
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 13:58:13 +1100 (AEDT)
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-170135e43c7so7100043c88.0
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 18:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=DEuCMOBayAQAom3Rl+AxZ3yxb4Kzy4nMx1/y3iOB+MztgTh7ARQRQoeIqVevUFnMMk
         HW+C7jautRRqmptWuWIKbQYuDACeL3gDERk1oB3fmXDNbPPJhT+ciode1vhqGuNQtj+e
         1XLY/uKlyl+ykF/qAkH7gS9wojjwk6YgQk01o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=z143dSYErMhB8xaJzMZ647DG9CpezjT21QfDipuhPhvVpNFOOcv0wpkfcBi7Dm/Adw
         8UUbXZdPVSsKJtK+/RmcMg/xKNGZrayJ4Zl45Vfit5nJzAZk3q+BOCQFFTMbmGFDAeiZ
         QaKf8jYTkiq5vHha2FUy996s6pHedGNv3/PWfifRymj13BXKoRGTrvKgHPnVS+XAoctC
         Vdiq8B+rHMuerqBrr+VxY5L6kpgYgTDDumrfThT/eNr85SCtRHl11uy0EvmvygIXSMdE
         98Yy2I6xrsyUQSWGMp3lXT3uJkWZEFqk898dz7o/zgVN4fOcYH0C9dFvQv8Xb9f+bhgf
         RDEg==
X-Forwarded-Encrypted: i=1; AL+hErGlib+HuSrSR331lsS9uveL6UrF1jfzmpuJfwcsganIFmENkfEtfc7YQXxt6DBLxGrW5Obh0zyGysDBTA==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8ruY6NS3W4/Y8+pjzoDf+2HKegaFgcfxQOEE0ib3mUgFUFBTpJ
	Rj1cvNYMpPtrFKQjqcjGfsYDoKK9gyqHvFD366lZx52BO3TX4Siy95Q7B83bHdAY0Q==
X-Gm-Gg: AZFdTZcD4uaigAUDbusdLI2i9nvUq6u8kZUN+1DGhhd4Jot0E2ZPm2pUewnWK+kml0j
	QmtKRYsss3hTi4Y/SPDKaEaCD+jcHsLw3RCzkDmZWgmLV00LUiHvAkpKscYpEdA99L3YZkeGiOF
	71NdRmW5K6f04oQEW4PKe0+P6xx1LQ6+irp5w0iUzNRev9jyBdfWcl+o2RT5jTZC/6rHCUL7Dv/
	BX7SBkG9tHMelCVeiqRWRt+30KDDW+Srazrin2Bm3AaR8kPk9V8KC30Cj+jo2lni5WzZPXaih0S
	8ojXTSh7QKgihUKaFbMKmH89LGCftZ3OCGSNPCAtXg26Ps97uaztePG1x7ipuuKtQ9lLIKLqjTR
	VgJ31DzpQau0e417HoTe4raAQ5uN84Y2Zu5nDzgMKwwvrmpQVYwY1jHAIeO9lK4VkAc+LjNR1Ya
	CAlSdI4TU4/eyI7UfsMKWyageMso1QZiuNN70mynZG+fx2CDxRoQXrwYaOwao9B3oYZnWrHt+w6
	PlNaIVTsXTjYgQAlQjswvsZ8DKBQhuqfpHe7YAbXUhfonVcOtswsWgegcs2BNyMW6oMcreTgEP8
	8xDo9KmtYzA5p4yATeVso0ZppCDTnstiGGfE2WCRR+BzVwSwz1IC/1DLcMKE4b0F1Hcl
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?

