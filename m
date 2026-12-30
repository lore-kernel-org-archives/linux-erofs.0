Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD8C606A683
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 16:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTG/apJa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzwn53y6sz3bld;
	Thu, 31 Dec 2026 03:40:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798648857;
	cv=none; b=lo36KxiuwZ1a4l6/iryuKPQ0b5zPI0i2IYPLu3/lpS9WBPoo5QbcQf7YGIhu9nkIigkcaCpLneIbvDnYHGukGE4xTVQ2gvGnCQ1Yeiwb+c3TdAlHdOiMV+jOXTG7/d8KmewwjPY1TSiYau5O9vycL1eDrtgO+N2+HLGJiVe8TievxrVquZwPxsaSgD6ezvjDOfkeSZlqq401TcUzKhANnpA0oH3cl88RucAJ9KPKquFx3S/O2GiP710OGcmogjoECmZfug29xMi3xkw6kGHLdozM+EWYeDbsrhBywZes91erxTb8H0p6K7xOHdGLRuI7BUs8jeb1VzyDe6ZJr8KOEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798648857; c=relaxed/relaxed;
	bh=tNtt+jQOqqjCwbF+xrH/89ZbTNy0dfOnT2qCKBxnAWo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BbomRrwg8+r7uqG17AINfqU4Q3Nq6e94hEkgxFBrfUmvjHE5GU0cbrhJaF/IwFE1VIMz53Of014lzgK/uVLV2HuiH6lBuseqLWjYGeHKXN00P6OW8P1SVv6rXAuS0iU+Zc8uwa2/XjzV8t28YVOfzPdNXm/hpnvmJwfYL5XSMl70e+OwBT2I2G4ssrtlMMcfCePBQXHPXBtPatWkj5YwJPgKH1zVuzdP1YEaun/l/0WbpdABBokrYHQFFQ9Jgt7udmnQ6yBqKuZmD/bNt3rC8+QXq5n1YKRwzvbKHhp9DMNsYpgPIDcIB+Ck16tCicOAjDkRqn0ufklKAJwL2srmnw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTG/apJa; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTG/apJa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzwn501yWz3bjW
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 03:40:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D5A76020D;
	Wed, 30 Dec 2026 16:40:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996F71F000D9;
	Wed, 30 Dec 2026 16:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648854;
	bh=tNtt+jQOqqjCwbF+xrH/89ZbTNy0dfOnT2qCKBxnAWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTG/apJaWyVP0r2p37dGtZkpGbe5vj4KgfbA/VOH+uRt2+eeXnCXDDTPkVNhJ473q
	 32MFj5wOJSQ6sowphwGtqT2qx8fKvCFzHQxdhAEltJ3zJUnePGFwHjOoXM7U4fw2E6
	 DzYcGiorOQM62YamobU+TvN+YQ1idJ8cHK5kmQqN7X8dMCia/AG3AZfnPH8o/Sar3Q
	 iK8rRUzAMw2uhe1rMnJhdlo2EBMjGklTlD/10hKewoy+p98FThfAUj8p/Xu3Wj08BS
	 dtX1ypwvg/Hi5/GSSLzt8jGnkhvv9o+2sNqOZ8ieTeg+2UzuGW42EN2vYfKfqmG+1U
	 gFLTIrSZAnUWA==
Date: Wed, 30 Dec 2026 17:40:48 +0100
From: Gao Xiang <xiang@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte
 extent records
Message-ID: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
Mail-Followup-To: Tao Cui <cui.tao@linux.dev>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261229055945.677287-1-cui.tao@linux.dev>
 <20261229055945.677287-2-cui.tao@linux.dev>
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
In-Reply-To: <20261229055945.677287-2-cui.tao@linux.dev>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On Tue, Dec 29, 2026 at 01:59:43PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> For 4-byte extent records, the physical address is derived from
> a shared 8-byte base address and the physical lengths of preceding
> extents.  Only the encoded length is stored in each record.
> 
> However, z_erofs_map_blocks_ext() uses EROFS_NULL_ADDR to distinguish
> these records from 8-byte records that store a physical address in
> pstart_lo.
> 
> If a corrupted image supplies a base address of EROFS_NULL_ADDR,
> z_erofs_map_blocks_ext() reads pstart_lo past the end of the
> 4-byte record.  When the record ends at a page boundary, this
> results in a four-byte out-of-bounds read.  The resulting physical
> address can be reported to userspace through FIEMAP.
> 
> Reject EROFS_NULL_ADDR when reading the shared base address.
> Also check that the record contains pstart_lo before accessing it,
> since accumulating physical lengths can also cause the running
> physical address to reach EROFS_NULL_ADDR.
> 
> Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
> Tested on x86_64 QEMU with next-20261221.
> 
> Before this patch, FIEMAP reports fe_physical=1 for a malformed
> image with 4-byte extent records and a shared base physical address
> of EROFS_NULL_ADDR.  Reading the file also returns data from an
> incorrect physical offset.
> 
> With this patch, z_erofs_map_blocks_ext() rejects the invalid
> base address with -EFSCORRUPTED and FIEMAP fails as expected.

It seems
https://lore.kernel.org/linux-erofs/20261230083850.696126-1-noiroao@gmail.com/

describes the same issue, and I think that fix looks better.

I will add you as Reported-by: instead, thank you for your report.

Thanks,
Gao Xiang


