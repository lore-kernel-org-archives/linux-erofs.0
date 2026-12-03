Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B91606A322
	for <linux-erofs@archiver.kernel.org>; Thu,  3 Dec 2026 02:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=huyMO8bJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfz6F70Dfz3cfq;
	Thu, 03 Dec 2026 13:27:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796264821;
	cv=none; b=kogECh8wOFl0RaqVZhBFRdEvd2tPxtaeila3yHOD+fkKBJR3hreOIoD9o1Dxp4Zb4/24WrkmOB4NNYRLgqkhbLG15ZOECAUuvrVx6apDLOMjjOu9RMUBBpiI5veoBL1FDw38+CXiBtUNE1HyVopx/OUKc+a3edByfecDbygf33zv6o/hgkGkEq7St1ZpPX3o2tpSY7T/bWbqk9hEWcOcmRQWtmy+KdPo75TzAupbqbkskfylcuil/Oh5TXBXlfPgmG8HyZnqUEpwZz0wbIFR/u+6S19vy6H98tzLXhpNGNmLJP9tYk6BE4PqaUtoC76ToVQAopNScoYexhrmc5P5xA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796264821; c=relaxed/relaxed;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=oPgVjrummpxSLGloiVtdHu/tQRAAuAZO8OMWa4zHyMmSh2T+RWSoaWmrAnigGQWDtaMLp2MDy5Q0GGhhYWxN+Pz5vIZNaM7mXfh3zmNbTlJgvx/Kt2VDtOdvIMNIgc4OTt0LJ72r+KgPIrawS0BwwbuQnwTksdYTqIK1UkVmvt9BffepQHEXqJxmDDxgtNnaxrw5yoqaM3Iv9b1SDukZsQPKh1kJMnd6IwwCKcS9qg58pRtAG86a9zX39af0ipSQAj0VxdTyejWlhanjxY1mpsQEtLNT6FUWrnYZNaZwohNrHlcPdOGacNwtulN7VtA5e3jdpG61uZ4k15l5Beq2qQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=huyMO8bJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=huyMO8bJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=senozhatsky@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com [IPv6:2607:f8b0:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfz6D4rc2z3cfR
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 13:26:59 +1100 (AEDT)
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6645335b3a.2
        for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 18:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=huyMO8bJCKzjGpU8NnXINLe3qH9ldZD1cjZLKajp3/u9YX7zThgW91M8ZU1gxQi2kO
         KCt0Qiis/KIe79kaD8iZ1N511E1/vofyy9b63qpLrVGkpahPQGfn7icn0MfXQXvRvpo9
         peV/fCb6/RSHpXi8aGv1iB2ny2Os9IkbnGdGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=DVcEfsGPcbaqPPRdKvM3ccWpsS/eFuVElAAY3dnp5p0h2XPUY5xebZ7K0cM+CW42fz
         jzlrf/edpqIpMC84aZ9RLpV8tzAImSMOoI7nq4UhNEznNF1IyN4iGhhdR+UL3Iya0GYu
         IyjP4oEs+e6LfLkB1nrq72fj9mcSMMi2PzIUGZZF9eEs+HFNhteDXKbvGgaID26iB+YB
         gCVUyAjWaC2KH6w8XntO+RQOLdYa+XFTNYs52TjAOpTTZjWF5V8wN+W/xAL/M2gCebl1
         oWNp0Xk/3cRIfkVKwGM3A88uCb9Cgdl6CRY48ljNKBR7qBlnk8UNcd4FsuF/4I+NXEg+
         3fqA==
X-Forwarded-Encrypted: i=1; AL+hErG1vXFQSi1A52YOBSgacrH0iJJ6dzc7r6dzDGPOSrXz2myXjui4+ulSPVW1fe45tEgDQm7pPdegI59nDw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/VqNdyF+Q455DAHMUapmCFPz32L2BfEFm+82NtdK7W51MR1Dqf
	b5gxIWk/p1KZO1af6QMt7XorG3Xf5vpEQH6+ZmxdY2l3MGcwQirEcZ26pfB36/lUVQ==
X-Gm-Gg: AZFdTZdqwlWDhoxNrxKjcvJAyj/YT8rHryHEIu+fx14QSk58/YePkIl1zbf/FwQ+QKd
	5igVcCKV/X1/Z+VsIEk2asOlWaGXxmNReFstGcfUOrTwhL3AgzSbZVLYP87oFoFXy9geYNljnIU
	7GTnfJcjTlnujvd/Ka6laH6JmWJzRQDIpOPP1PsvNMVg1Xk1rUHDQIB5aRY5QUHLi0lqE3jV3DD
	jz/2g8RvHtRo4LDUr/1CGdNc3IzJGCWP3PCcddLorcHTSea9ABKlJGBRGppUi5kNGJLxKSngZye
	UDbu+Xuicam/gptuoNjm5cPDnh4EWAhTuNhqAJeps6EQ4/6BjDNt68zJR76lroI7lDPs5KA75yb
	mLIdE5Febb2H/o8dO4D2wVgfau3ggfirNMav+M1ne5CERH72O5DEzPXB+Tz3/NUrDAYssd1hMmR
	MeI23r1Utnrgq8UygB8GLvnjsCqCAvSYg3jGNtZLgLRiJTpiYL1zlWQG8R4Ti8xa8T/opqcant0
	azzhEwSuiTYFfCgQA4uz8Zv+XYI1xPHDlfbN78LBWckLvp2dylqdFws0ZD0KnZrmtZ5FmG0I9kY
	+/SWFZxyrfp8nKFzw5twdNFmLCABCr4W7e23oOwCkDkAY5soiSzYW+jYfAygA4Y9IHHwyA==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.

