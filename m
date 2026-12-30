Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23322606A688
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 17:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLlXDmFQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzxFp5fgkz3bf4;
	Thu, 31 Dec 2026 04:02:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798650142;
	cv=none; b=H/uF1qSCt7J3kMLVX5hC9n5vTBxmzNAvTv9L6E1rdahwk4YVraRy7iplzXK3kkiNvxeCPRHn6IvhcxpMbrfQVvPK41YufLHVFyeae8Uf3SpZMviuMpcUbNj9+pVaFzQXa7cXOasTbb8QbQNnw1cjZi4pzMTe5brx1SfUtTfWL3p/xK1WE/kpSCQB0xmsLwnFu6r16z5QrnH+iwmwFCt9SeCMdcFuV5mK5Xjdgx7wKwmR5kJMgMAcFcy63l6SLTEJdJ0ZeR3z+cy5uWdznpkdBjAssr4qSorJHDmpCajHvPTUOQH+NnyhvDZehn2zJkOCBf8tltaTgPU3ujMzsV/JBw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798650142; c=relaxed/relaxed;
	bh=+iKC+IHnMYnx7dfJUMYILrym2IVK2J2Rj2JXZAl05qw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UUKhF1NMuQthCoUMkXjsEeg73dt0eNd3QOw8+YOokQg+7HhmJc0NKTBO8rwWnZwkKy+T2ilEvh0u/rMdYq2mOpvGwngiHxU52qObJ1woRsJcNMhF+V9WXAbloytfNAvYT5R7PzPppZRKYLyGCwaxL1ZqcHPACDsxcVDodhT/TmlBW6GcNzlIA7cC9jNiZzXr4qGrhHnTB+Crjnj6et8LmHr+TnWUA7OPBPQRwQEA7GkYNWHXhC+33gmclAwg3+wGS2cRrQ363uhu9jt/wWflNfOJgBq3vobZRcBFTnwLsWUMa4Ij7cGEBiqHC2Mfu0Zhx5KwpQaDGUxFpAYMf/8f8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLlXDmFQ; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLlXDmFQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzxFn6M7Wz2xr2
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 04:02:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4832611D6;
	Wed, 30 Dec 2026 17:02:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570A51F000C2;
	Wed, 30 Dec 2026 17:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650139;
	bh=+iKC+IHnMYnx7dfJUMYILrym2IVK2J2Rj2JXZAl05qw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XLlXDmFQYNNHWw13JqesIvHiDPcycjuRjR6vziikApf77myAtnZ4pMBgysWPyAOrr
	 KtezZ6heYqYdvO1usdiC++G/tfcFJk2ILJ52d9sRxszJ+EKQc7ydo0MZAeHAQJIEcp
	 qFu4t4m+mCedMxiZ1STKzOcLPSasiNs4lJx51TKvuAwlDn3L2IF5/PBMpNiT8Xrp4o
	 7XL9BBXzAB7vUqWTxEyQt91LRDN+7L903g6pI35/NVnxLz/2+1tweE8Jm1q+S5S5vo
	 hmWJEblG65OHKCc7Cltq8aH0YxIBlffix4TGrd+iUwdbcGBFX2FOZXDNalhHFy9Ap6
	 iOTrfoG+nuIFw==
Date: Wed, 30 Dec 2026 18:02:11 +0100
From: Gao Xiang <xiang@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	Binglei Wang <l3b2w1@gmail.com>, Sheng Yong <shengyong1@xiaomi.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH] erofs: account for fsoffset when decompressing
 tailpacked data
Message-ID: <azU5E-kqnlTqsV9s@MacBookPro.fritz.box>
Mail-Followup-To: Tao Cui <cui.tao@linux.dev>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Binglei Wang <l3b2w1@gmail.com>,
	Sheng Yong <shengyong1@xiaomi.com>, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261229053924.674324-1-cui.tao@linux.dev>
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
In-Reply-To: <20261229053924.674324-1-cui.tao@linux.dev>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 01:39:24PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> For a tailpacked pcluster, z_erofs_pcluster_begin() calls
> erofs_bread() to get the page containing the compressed data.
> While erofs_bread() takes buf->off into account when looking
> up the page, z_erofs_pcluster_begin() computes the in-page
> input offset from map->m_pa alone.
> 
> On block device mounts with a filesystem block size smaller
> than PAGE_SIZE and a non-page-aligned fsoffset, this causes
> the decompressor to read from the wrong offset within the
> page, which can lead to read failures or incorrect file
> contents.
> 
> Include map->buf.off when computing pageofs_in, as erofs_bread()
> already does for mapped metadata.
> 
> Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang

