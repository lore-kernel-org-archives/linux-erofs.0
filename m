Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E3C606A31F
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 01:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IOnKOOPR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjPJk3sncz2xlh;
	Mon, 07 Dec 2026 12:14:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796606070;
	cv=none; b=WxfBBbSiK3q2u1UqHTUBNTQZQfDAsAtWS+RuuzK+V8/N+/3hueG0raPFtNPsRN8Faeqew1yE8sswGT8mbGZQf0wpNrqZ51UFguyiDfanOD0TT+nA0E4hS0dccnf2Nv2c65flyDLkTIdEsLWWoKtgItVOa575iRzd4n+DZ1ZRTxVFfILXJK4wFzN4V7XgHVZNLXdmgI6XtJQciJwTE6PZpVFW2zwpL+YmEbWeXbvduZ7yLQu/YsSUjKAd+5CbUr7B3hs7hxw0bkbkwzPNcaVybQzO1cxfKFK3G1QnKSZBNr4GF2T9v8KV7TxrjQsoSUXiMpQv/I+z6ihCxlct5c6KwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796606070; c=relaxed/relaxed;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=fQ2yy5uxrX06Awh+RuAajoXNnJTqiqxap9A5aGhiBCYS3bfjawFuSF2heVaXk1wOfzjeMXipgQRFcIfpvQ/gkgmxWJVkqUGCCT9WioOPsdQffblwcsxIXMHmOBQAYKRqLd9sfEFx5x0joWyCVOQ3fmNu2M7HYWsF3CJXnj2kQsPifZzyWO/WBQIajJb+23Jv+Pf04Mh3rI3AM1eP79r5mFtwBcnCHCpHFydLq00woE180+3tz6SL2Y4vge/tJ5FEXeuTUEIM25FdRBN+JO/SsuLzP3sqh93X6t9Cm6gL+qzhgjdWNOmO9coVYVWsvsDi6ilh3eEazpHbxQd9XVYKeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IOnKOOPR; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IOnKOOPR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com [IPv6:2607:f8b0:4864:20::1331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjPJj1zZYz2xSN
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 12:14:28 +1100 (AEDT)
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-386ab9ab619so4551830eec.1
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 17:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=IOnKOOPR+FTGoymGICgUdTiLXj7mKje906ig2YsC61bOO5zmrndnIezvs0O8eUSp2Z
         pqSvH480cIHj+lM1P2dy//SY7dEvGMn/uLHTKX7R+SQUU8pLD4mVYqxwNoBLjKyo6P0v
         nniz9TjDHGStc4rJSa4Cahgwk4lOkPuaaA6q4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=qd3L/9moQHbYHQM5duT89jgD0yRtf7SgLgjI7UFdHCoGf3bzgRGb4uT3NKjzFJwUYI
         oVZq+Jin/pA3TfZ/eiaK1W4CFH8ZaagdG6HIPT8VK8jmtLbOzDoDPb0nI5vCOUwOshnE
         OThQpFdPOLobwYzulQI9puaZc1qfyYmWl3zmbksoiG0IEKx145FPcp6Ku/8+R3GxS5vN
         X5iwwKSUf9PFqBhcO53vD8mgjFlNFtdguQU5Wsgo8q3gzUXXX57BiEC0ymIfc9u1GTgp
         Nmzn6jVgAEveXIrZ0unraxcGxbNyw7nmGR3vEDLwxTKGyYmWEGXRUoSQCKzz8su8v480
         ieDQ==
X-Forwarded-Encrypted: i=1; AL+hErFcpkEJVe5BKU83XXPQaIvIXF0ToIj+KBK+bydXDlKMl4LNDMNIkOJFNLS/SFGWgEL7XdXej9xTKxu9Wg==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGoKENbBnkVyRZ70lhP/2tYuhQo5G871OVdRTFj8TMnihSHCgwP
	PQxumSwV0aZoOtPxlA5ZizABDPQhx1zUcTfwnlC7j0HeWGyTxOu8USkuYgxYocAelQ==
X-Gm-Gg: AZFdTZd0X/TJot2/RtH+Ry09cu9/RKhwHEeb9gVXXAUdrOUnmNVyuAIUheYGlXmiOhc
	K57GpkQpC+DRzDSmyuA59hu01pjd4odxEvTxpIaEKqtCpc2ZpyepIh2g2B0cQLiYmlS/ip2QpCK
	cDwMQBNIrL4r3qjbfQeIWBcNGKKeMrzKccugtXxuqnj0aChNCp6j09ge3R7QFcPh5jAw1iAJd4C
	eAO3iJxWime5w8oJXB1gJIXzZvrEOynX4w0V5i3nDQHEZkEdiP4ekVvuBJnuGNXJRx6oV1Pt4UW
	keXL7BDAT6/lx5xyMOUJuAueWYuQuokubaQ7KCagjX+NaymGwW1osaXxbY6HvVq26gkXXWFddaJ
	R6OxZcUz3bVpjT0MaQZv/UuQmM6nbkEd/K+LzjtWqRlEDr2EwaXMaGB5EJXdrXIhxMS3noAJHrg
	o6I/yL4dOX1eDEkmp6WP4j4fzxrQy5sjAaImk53O1/CpRt/R+cDG0pDl8LyqhBI0vUPBK71hmCm
	1GfjgjDHtbHbEvfgKSTCKpSR4h4gmbCX5C9U/ESpUpli2JcEEw6S4xde+HsHrsHFXdgnzb1lV1j
	ZKaak7iCiXtEt+NwNc0UWI5Cvlf3TQYZ7Lg7JMsP4IbOtPDQVVYvPV/jxZYnUKCV7GfKkPx+/nT
	pCWzCYmwtJB3HHw==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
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
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?

