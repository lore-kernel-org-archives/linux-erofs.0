Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711A9606A32F
	for <linux-erofs@archiver.kernel.org>; Thu,  3 Dec 2026 02:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y02CkCrW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfzQp0SYmz3cfv;
	Thu, 03 Dec 2026 13:41:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796265681;
	cv=none; b=Mca+XaWnJ8QiINkqhXSJeeRPRrs+juWG3Ro8KfwNKVLYAUwaOuc8qhAmMDYufgyk1q+oROiw99XZm8yJ6osoG2xOdPX5f1WBjVotXfslopsRlX3iUGOsypCIUJLXdZ79PyLR23OXj/IyEFfzj4Igr6yts5s7OVxbsGuHyZwpr8G2+PzNEffZhTbj73a5DUtUhmA4va61S3XnBq0vb8WKtyrsPF5nVMmzhiH5s3+I//38I3G/XGGw+GBD1OOxDhhdOSqOi/dsIbIl8JSX8d/u0gMnLZj0SFcFPQx9zAW+2j47K5HiJqF2qBmdZb4xn/DIEk/K/uwvFjY/pfDmarahzw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796265681; c=relaxed/relaxed;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Y4UQNoRfyUIajpGvN/JSjx+TQvmrAlkzn9AUDlNNtl3dNd4AcntZEhfuokl/LuaKG8XOM2X+HcT2DRAANGSv3zjLB8xSZc3sZTutyfRCAODSaEfNJMndRlYq6e5WtC6AfUEOZp9exyTKnJ2OUyov1Y5xhT2dFp8fZq65/uPjmPDJhoevHF5dbuf9woGn6EZyrPC5v3IKJoJ3VEjjETGme+GWoIWN1bO+4sn9/7cb3zgg2rqyJI4QmBSpGTRf+AMcrxQnBCBRU0TC5dvgQcxDogquDB7uFRr4yoP8H1FDV/f0rnyD+546IRz+t5uMFfJ7KFz3Db00OWIQPDZRE4VmUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y02CkCrW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y02CkCrW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfzQm3lHPz3cfq
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 13:41:20 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38431138772so18783528eec.1
        for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 18:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=Y02CkCrWrKmwTKFguDFZGpni6BAHu9fpJ5ri6adeEr2VeM9dpxmaH4ShCohzZtvcC2
         4+Dzz9icS8AlQ+K5QBqjge2NSw0NhHC9OuBNohL0zUQiLcDqYp/6SjxU3Y8w3aM65ccr
         hA3FOAj4Z5zg1JvRkk6iSJho/P31zEuwWJ//o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=gFl3UxFoFhhch6AiTbfC2daA6wH8i4TogCvhm3/99L8ItxpQseO9Bkoc+5jT/5Dw0h
         IX5FiTFc0asDzzRVgpxEcvcedjn4i6QDKtsIwpE9nEY/bGY4PpgffKnN2RhJXN5yuMRU
         412wmXYmRP/5Px7pmlsRGyoHS8LWlTDsz9PGU14Xxpl8ZbNd0CVPftnW8ubti3JdKsX3
         Z4zD7NSFs3FIyJK9sL94MMOmHuk8p0x4BASefKtcSdg2siDuYemI18Jx2QuWYzWjE7/6
         URUqH3NQC9cPwN7HW9NDop9s6Rwn/rOXn9joQyJq+sLDsBwIU1CcbUkkfxAVAUV8AM30
         dvbA==
X-Forwarded-Encrypted: i=1; AL+hErE0KEWCTvQ99BAyOak1w+c4B3W2hIQAmX609tTV+nFLarboplsfEyjI9NVPOSXx/IBsmK9pslLgvZBhxg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+urdaZeiYq04RDo+2LFOUgnbpJyf476do1135eBraGKDf0t+LB
	HZGONzYg1HbHVaC7Bn38ChFbQLHoTrJ6w0XI9sC7DhWOzQdYIX7CxGdqfsZSXWDFEQ==
X-Gm-Gg: AZFdTZc7II5XqCpdcQaIDplOyiVlNdN4sn5V3/GUwHY982JOTIosMp7fUgxDXW7QoIg
	sQntVJv/Gn+vsJUHPFzPvKxG/Ps/z62TJUhxFsvW7EjpnXm5SJn4Afg48xDn4U7iqKVFlnGO91q
	TjdsulxTWcpifPdR3kJzDhZ+7aCfA23RAe9hUjb8e6129+3/iVY+sm2rmAsGcQ2n6vBH6ijEXcP
	U81ELbFtMY4u/SS6uduQKkM/boZzg2kfhJyoCZ6CarZN7PKKi48kAjhUYHKI6PONH4WEM7DZaQ3
	3GkZb2Rl5eHXdUFYSKLPw04HPYKD0kDcr3+Ktprm4R2cbALRoIGRBFxbMBiAY1LjeFNvjHxs7hc
	uYiNazGuHVb1XSjUHxIWAbFuadOpfTmWlXRJOP0RErTJ7YFeI977c9vG8zpvv5nVauSe6L9Zg3E
	47s4/4tYbWJocuPPomtnYCwFQ0EifW3bKKq8tIasRhLqO220L7JKzGqSlR5Rvxz+FUUPX4EC23Z
	upASM8oxpEH+cIObhSvJmSQlUknzyzM5O3wvW6Sc7MGn0bHJA+0nIlu4cPvYhLgyZwcs3xK+oPn
	XclgBL1vVKQwYi12DlxgEfsc4J2eQRKMbdC/do5OnCbW7zYfTKcl3eZ+loA+9+1Auzlp81kx/WJ
	6aa0BcHf4lPFEog==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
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
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>

