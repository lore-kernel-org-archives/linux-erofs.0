Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E4F606A31A
	for <linux-erofs@archiver.kernel.org>; Thu, 24 Dec 2026 21:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eko9s+LM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwMdk3Ndzz2yXm;
	Fri, 25 Dec 2026 08:37:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798148234;
	cv=none; b=EL7Kw6ixH91p+ogciWSEUPX3n/CvSv6Mx8Y3B1Ua+78tfn4Aa/PQFXLW9jdwbUO5tgaX5G+d+v0GHyTmEENw/t/oFzmi7EFD6K6u1S3+SDBB2NJ6h5rlJMP1IYBcJNG09X1i6f3Js+Ui5c9OiR4I7kxIh2t/x+PLWOGtxGpNGmiaNxYg4X/YhGGTOvSnlzbZSob2mWNvxkRf9qLrS9d6pdIKJLDKW+sed3qccDkPF5GMxUcq3e453A00yon4kwN/46SIwb2nEKmMxv6NrAK4DeJqcU87bYJMPgMLkBfhPJBloJa40gOMFfDYVRWWoNy6MZksYzswLLFAtROcW70ZpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798148234; c=relaxed/relaxed;
	bh=3JblgHOYDQQv4hNGjPGyf+YIaz3FcZNimYZeiD8tZo8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=PUvOl1IK1kZwvbzTTRkoLn2YfFh7EyeBPyJBjgZcbR+p3VWMWzQWr73xfpwgkL0D4mqwGJjPOEk5dGYjGpencOoxRaSn6LPPTf8Ae6CfFPExSA3LvhqG7t8EwUPak7Qf2rAOX4VX9py14C1LIibfBS1VG2qggP35Pr2B0NCF67oz7+BTPLe3P0LeTjJntp/WQjfvWuRh3voHiVDgliv5p319He7EHHLuupd4VxVJuG8MS5cK/z9ZkkrWjsw7a256mjbCcDsPNQZsDXeNPrJgyCJlh5KgZBOfUXfH+lqT2mOKFx/eblAudNZC0gWRoJIV97FeGlr8DcYTLN3WbIyYWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eko9s+LM; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eko9s+LM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwMdj3QLgz2yXj
	for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 08:37:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E9EC160D76;
	Thu, 24 Dec 2026 21:37:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2636C1F000DA;
	Thu, 24 Dec 2026 21:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798148229;
	bh=3JblgHOYDQQv4hNGjPGyf+YIaz3FcZNimYZeiD8tZo8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eko9s+LM1ygH7FS/QidXbZsB1r7GFu0K6IDTN2oXmm9Dq/hVp6I8seBmEKoKmIFBt
	 FhyaXJ7joOoK/jqkZMyRkAVYxt52R8Q12kxM4OKFUuWVj5ShPwBLJ2elvbP4EHc7e1
	 LBTDZzruGo1/CQ6WK4q2aHat6Jz6+WzgrP9iIcmA+4w4THQf3GMU2dvkLpA5/FFOe2
	 WdMPV+3m3rPiSYBhxOes7c/6SrxyEfkd9UCXFQ3/m7Wbgl0WqfJlzhjZ7g9MuMRR8d
	 Lm09Qq+ApeGa0ZgCw2EynAzrPRaraWzZ8+njEP0la3orHr3QwSngpVkdTO7UpKT80s
	 pi83C2t4gFOjw==
Date: Thu, 24 Dec 2026 22:36:59 +0100
From: Gao Xiang <xiang@kernel.org>
To: James Beddek <telans@posteo.de>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Sarthak Kukreti <sarthakkukreti@google.com>
Subject: Re: [PATCH] erofs: fix interlaced pclusters shared at different
 in-block offsets
Message-ID: <ay2QeziGi4z8H3EP@MacBookPro.fritz.box>
Mail-Followup-To: James Beddek <telans@posteo.de>,
	linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Sarthak Kukreti <sarthakkukreti@google.com>
References: <20261224122954.2736539-1-telans@posteo.de>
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
In-Reply-To: <20261224122954.2736539-1-telans@posteo.de>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 24, 2026 at 12:30:07PM +0000, James Beddek wrote:
> Interlaced pclusters are stored rotated by the in-block offset of their
> extent, so their decoded data depends on pcl->pageofs_out.  Extents
> reading one pcluster at the same time share a single decoding, so if
> two extents reference an interlaced pcluster at different in-block
> offsets, one of them silently gets its data rotated by the difference,
> which then stays in the page cache.
> 
> mkfs.erofs -Efragments (erofs-utils 1.8.6+) creates such sharing with
> its extent-based deduplication.  It was seen as two applications with
> near-identical libraries crashing at startup in a VM whose image was
> built with -zlz4hc -Eztailpacking -Efragments.

Yes, first I think it's not a kernel crash.

Also see below.

> 
> Don't attach a reader to an in-flight interlaced pcluster which is being
> filled for another in-block offset; let it use a pcluster of its own.
> Like inline pclusters, it isn't registered in managed_pslots, skips the
> managed cache and is freed after decompression, so split that out of
> from_meta as a new anon flag.

Sorry, while this may be supported on disk in principle, the runtime
(the kernel implementation) should never support it.

I think this should be addressed in erofs-utils instead first (denying
such sharing).

The kernel support needs to be planned later, but it shouldn't use
anon pclusters, it needs to be handled similar to compressed
deduplication (-Ededupe) at runtime.

Thanks,
Gao Xiang

