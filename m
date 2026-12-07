Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BD3606A31F
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DuNL+YXJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjRhH0D9Wz2xlh;
	Mon, 07 Dec 2026 14:01:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796612495;
	cv=none; b=PPyQHa1tbeDP1RuaHmWL5ghgx+4N8W7kgEzo0w80C0tW/dzcr5OK7JafleJ6paTdi4J8RNJ3i6ru6Y1u7WhAYWyjnrVEH0UyjQ6heGXKvgmHGuOL1NV2PXWTFRPccs85lkuZVU9iIfxryd4VDre3Z6B0xrj/EB2aBEEJo4z22uN8wdCpj3uIoiY+LgxPLRfUaDIDkF3e+ktv8LAkHfMHcjGGj7GtylCtM2UEfOozuNVpVWCDmIVSx56o2Tq/klV978zHWcRl+dXoLUP+ZvDg0uMK0aZv+XN/MMXriR2AV6Z4Q9X9VSwckPHpMD1/OglmzXB+fQWfC5BB/+UWRta0og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796612495; c=relaxed/relaxed;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=VbdUVOdWo5NrR5Ek1Y08Bji8FXeAnI6BpohtID/N3EhnJm1/a6REYGAu6bAKkNwt2QNtKnxRvPagEvBoUH/VSndIv+1IpwhJVVl9aChsjZBaxfjSsDFzafb3N2G+E3vfgpCeiJb8kw53oNQzRSId26PVAXgJacjipAj4NuSNVSMG5D69lokbuWaDubNH3+7JlLI5m4GPWCAyURPfl30J2pL/WwzZEstCJXrlw9ASH/a3doivyQybPgrdZoHm0f0HHin+GvGh3/K3jlCExDhLnPREiz+qUwwZsGbz0ebRkrBtGdM2GdAHjGQNE4y9tMPbiYb83aW2Ez+pfUVLzLRoZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DuNL+YXJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DuNL+YXJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjRhG05h0z2xSN
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 14:01:33 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3874cf36e63so4357137eec.0
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 19:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=DuNL+YXJ/XHgN2meIY0TuW5bFw8lXtCTLISb/FeMwMLr5BSCgxKLcPGqlmn3thwCG1
         O9aFO1qJXzygh37+WAeJFW4uwJicsi+Z5eMmHUAM6rz1XBYIwZulwesM2PQRYdZzbuEQ
         3FjF7GONshC3V73fSh8lLkCJ6pM73nzxU6bIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=WOGjmyc3gYffvoj3PKeJ1tMv8d6xj6t5eYFbtPVnLP3QBiP0kP79OmCyW3GwB4GUfy
         I5ZJJuQWQO5kMgc09aSUXvjQdwvRicsidAwDP5cFukZ/jXtWEDyRvclqAE5JGTXOcf/y
         5P5hnzofOw2qdwjXWsCQK8ncqmUJBe3z1eIyEuhdRNGmMbw50SWPL7ngMxKfYgGp7iuP
         o85/Po3ztw7qz6+Tj50Q3HdbHjlAE6KqTOqw0cuBycR38yVru1JXz9rSKGlX0Va+qlnW
         Ih5D1LK8aGkhP1THp7hJvF8ir5TCU84HNM+yhKixUidjjJCuvUWdPooGmWtfXqaHjknb
         eRIA==
X-Forwarded-Encrypted: i=1; AL+hErHyQiZbCy8TUArt7PboMInk4ZV4IarGB9VAnOW5qET9Qh19pTFxMScEvkqsA6XUZ6mj86wD3zj0ioLLrQ==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFW8Jr2XlFD5vQSnqxGpFy9X4KTtreeQGImnzarHo3/vSPmNxfa
	5v4maQ+2PdDSaluJQ8LIA4HLjvdXAR/h7HJzW/DNDifxwp0B6tmaO0T0tB99GZIcZw==
X-Gm-Gg: AZFdTZeOjAm3HfXPoklU1Xl/4MIurnhw4YGK7QQokOWseb2xPnuG0RzorT9aPBs7ivH
	GNdVMi9g7E/cnyyCREZ05faAi0DGUX5zRvIvOgKBRGQEUKNiyhlMVy0zhIw+FZMNPRrysUWF0ef
	14wsPopGA6BBh5ywHJqlzZ5wsSgkIxNUu0NJkHdE+uyMNLPHmbAyGYE/5airw+1qIGmpQ24tntF
	o3d+WNnVj5GXx2G8yWqvueUcObcIR5qbEApsEsRnT32zr+PI2rqDsAIC0BfdDKKfEuDBL6mB+a/
	HroAMUhnkFXtCn9owiGm79EeOhdKbWEfrXbtd6/M2o1wwUK/ohJojmpardTYHVQXAlTy8shbEEk
	A2BeMaz4Xw6iX9AAI5Rl8ap+fbfbA2gKyiUBy8U3L9hY+HaJV0IfN4+N7L43ZdYc/FJ53p6jihE
	JkDSjvaWaKknLl6uolpYrEBJfk1KLgd7Vr7MEIJNd38v6loxx5YlAEi2EgnuyDT0RD3/qjFyIYY
	QLPJUiQdoZAt1+Qe2K7u925ynW7N8Q8wAGz98WOm6n2pXqGZmTJiIum6aTt+oBK2Qpkx8djJQrB
	msOUxY/8gGizwKslIoIFw+I6pCxZ6E+9J5voUzthl+JmyVuhtz9jlKh8R+6ca7L5aSp+8HZu05y
	mBN1ejUVi67doDw==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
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
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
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
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).

