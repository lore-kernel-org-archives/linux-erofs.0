Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E51606A683
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 16:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h261/v2h
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzwxJ6Hddz3bmC;
	Thu, 31 Dec 2026 03:48:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798649284;
	cv=none; b=M1rqdSYWQBaBj9qbEIDGUvNk1L0zNZoyrhVHPYHdItLlRFH7AmetJsg57qEB3Lwn9aAdaiXATQwdziezzAR7D7Xj9XHh9CsYhu77HBW+bOyqL7jjZe/32WKSA8bxuhanq/PX5895dTp4FLI8REZ+lEj9C5vLVSbKClgJ4YRLJL9eumamrijrHokdTJdeDy+i1FZoH1i21yuDY77TjnfFirw4V8L5Y0DuBIKszuSsog4idXbv0SkOUBbI7q52P2YuDkj7DjQ2GKALhiwHroSLbdiP3eHyk0tBM7hxVz8Qvc4Eu0j05JulClCEHoAI2ggvrEg9CTK07M4dmDnACpDiow==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798649284; c=relaxed/relaxed;
	bh=UTmzx4s+pN4cpcs+A8qGAPnxnSOCNTqZPBCTenOFsTM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=EDsHBBgL/kBhdjKuOqb+Nn0Fx29Q4SUF/QTaVSFPA1j1SXCqHjmafAD1mJfKSirtPMsiNL4Rtw+QDW6tMPVHTU4GWqNfQUgWMuQdwpgo9bbYMxkprb5swNm9861N3KKcEby9VeFra+oX8EaLQ+mYbBuI064zZDQPOfDsijY0eqZ2pcuiceidsknC/PowM5CEcWjVUCNT2kYitA21amzlcU+6eIfNUpFAv/vVIqd3pyYR1SHVZkZ5wWRr9VN62QdjtgmwhwkwHvMcbSdRhwPVfUUg13iJQsKmmBEjCeQYCgkCzAPChHK7acX5ya93OywLFGLZGzPtUCdTHTPXycmX/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h261/v2h; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h261/v2h;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzwxJ0j0tz3blk
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 03:48:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 09DD960CED;
	Wed, 30 Dec 2026 16:48:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1721F000C2;
	Wed, 30 Dec 2026 16:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649280;
	bh=UTmzx4s+pN4cpcs+A8qGAPnxnSOCNTqZPBCTenOFsTM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h261/v2hUaIBugaz5RhFXUXZ5Egg9xdjJEbmLxGli82YqB9jJ7RCSNMkcVwtrzc6d
	 VdGyzwPGq4IuNvYfOTcz0RMCKVfMXiNIls7+AC3PGr2u/GfBg6DhHty6Ph/cKXLzbU
	 z4N17axU86moROt/Yt0/k2/vBTD+AIAX0loyVzc/L4Vi5FxDgmspkaZFIEBAiEtX+5
	 MeyfIob6NGLOQ9gZPR1dkvL0gG97XrI41fcxq4Q1kb6yZi6ucMJmDhPxKGEv+gTOG+
	 ggBqe9rT6/GJA1TmVoRFl/nkw7luZwcQ6C2Toiy9ZLGpV3uRIuZKKg5uiWD2yaFn96
	 tsJjF8H7CkDxg==
Date: Wed, 30 Dec 2026 17:47:51 +0100
From: Gao Xiang <xiang@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH 2/2] erofs: reject fragment mappings on the packed inode
Message-ID: <azU1t3tbV9KIFWO-@MacBookPro.fritz.box>
Mail-Followup-To: Tao Cui <cui.tao@linux.dev>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261229055945.677287-1-cui.tao@linux.dev>
 <20261229055945.677287-3-cui.tao@linux.dev>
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
In-Reply-To: <20261229055945.677287-3-cui.tao@linux.dev>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 01:59:44PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> The packed inode stores fragments of other files and can itself
> be compressed.
> 
> If a corrupted image maps the packed inode's own data through
> fragments, z_erofs_read_fragment() can read from the packed inode's
> own page cache while filling a folio of that inode.  This can
> result in a recursive folio lock and leave the task blocked
> indefinitely.
> 
> Reject fragment mappings on the packed inode in z_erofs_fill_inode()
> before marking the inode as initialized.  Both whole-file fragments
> and tail fragments are represented by Z_EROFS_ADVISE_FRAGMENT_PCLUSTER
> at this point.
> 
> Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang

