Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3F1606A31F
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 10:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccp0LtUt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0N4F3N3bz2yY1;
	Thu, 31 Dec 2026 21:10:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798711837;
	cv=none; b=kRqfk3zIcocZpDkDkxUOG+3mCldXscpJElVvOgVoxhIW7eHnsPYlZPiOrdoVO8g/aXvu/pMFnaLt6VMEioa2fEM4/bG3UuYKSz341ff5v62/wmKFzEt2jUIIhFO7yukbyUUrfZ5AcF0kdX+0M6oeoxjmDmvFPgvfRfghi4Q1tXYuR4XMuZo9KqyDJ1Kl1rHoVWnGz5WBbOYdR/slweM3gpjxkYFF5yPyTVdRf17WcG7J5bULR7IBGqCbZGl/SJBGkdg836RhrZY7wczyLQ5bSEk9P5YebaTh6IMk/e7RDqhsYJjhGUZr/vxmt10NR+TaR5ws7JSH8SAOMCazAytrIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798711837; c=relaxed/relaxed;
	bh=Yp1agSNCMWQs3BhhYuuNaCIGewfUcFwoXI7i25kzjEQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Mwsy+eiScGZQ+8M1QEs2beqe69LI6FMgzYDCguWoGJEFAyJPUPQsTezor6IB9v3SOZEiK6CPFkePIeYH1gNhdbDwORL0tO0REQSlBJU7CDRKiLqu6+706JGlH+HgaaP6VcwJn956aVRQOEkw0BjNt/wgcS2Cnh7WLWhHqmagJKExso0KDJvJ/wKYey+haHp3m9yQif5LgXDGifof3wEdk8du+wVl13UpI4jbF6ZZ84t+Ax66OIT6sgLa+rXIQ2P5/glCdp75lnZtaAIn/DipIBu0siNrBPqL0lppefcn91odCnEuE7WZk9WPF0ROvM3eqiDWaKnk5FJQlPLeHRTb/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccp0LtUt; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccp0LtUt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0N4641t2z2ySp
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 21:10:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC9E861897;
	Thu, 31 Dec 2026 10:10:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CF31F000DB;
	Thu, 31 Dec 2026 10:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711827;
	bh=Yp1agSNCMWQs3BhhYuuNaCIGewfUcFwoXI7i25kzjEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ccp0LtUtXPWwvQb/bb9KV67G3GFrDcryzPy/corb2W9brhoU3eOgc4rvBHe1oU2G7
	 APqrSYth2rzcxcuHu2RJdNS1PIuKqFHXvgvofq5OIJjo4nCFa8taYznDuf38bMl3O8
	 c/bYIEL+85nCg2rQITrcEfIYWvdhoelEVFHP3zQIP/qfIn516d6jmxClMHmnBVH0NS
	 hy4GY+1ryAp5lrICL/gWdrIlx0cgRbuvo+skNS6BG/NYPCqeNhkNQgVw0qEmwlZ7QL
	 p4hiO0Su1ck+wmNmguF9pWU4FndGiXfMAxknbmyYRCoKfbMEHd3UVBsfZQXofqF3lv
	 FVAEsAnic9MbQ==
Date: Thu, 31 Dec 2026 11:10:16 +0100
From: Gao Xiang <xiang@kernel.org>
To: Chih-Chun Tsai <noiroao@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Tao Cui <cui.tao@linux.dev>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] erofs: tell 4-byte extent records by their size
Message-ID: <azYqCNPMZ9LBD887@MacBookPro.fritz.box>
Mail-Followup-To: Chih-Chun Tsai <noiroao@gmail.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Tao Cui <cui.tao@linux.dev>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
References: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
 <20261231070400.1549757-1-noiroao@gmail.com>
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
In-Reply-To: <20261231070400.1549757-1-noiroao@gmail.com>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 03:04:00PM +0800, Chih-Chun Tsai wrote:
> z_erofs_map_blocks_ext() walks 4-byte and 8-byte extent records in the
> same loop and takes pa == EROFS_NULL_ADDR to mean 8-byte ones.  For
> 4-byte records, however, pa comes from the disk, so a corrupted image
> can hold that very value.  ext->pstart_lo is then read from its 4-byte
> records too, and for a record at the end of a metadata page that field
> lies in the page after it:
> 
>   BUG: KASAN: use-after-free in z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
>   Read of size 4 by task dd/67
>   Call Trace:
>    z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
>    z_erofs_pcluster_readmore (fs/erofs/zdata.c:1822)
>    z_erofs_readahead (fs/erofs/zdata.c:1902)
>    read_pages (mm/readahead.c:174)
>    page_cache_ra_unbounded (mm/readahead.c:315)
>    filemap_read (mm/filemap.c:2874)
>    erofs_file_read_iter (fs/erofs/data.c:469)
> 
> Go by the record size instead, as the code above the loop does, and drop
> the marker, which nothing reads any more.
> 
> Found with a coverage-guided fuzzer that mounts generated images in a
> virtual machine.  An AI coding assistant (Claude) traced the cause and
> wrote the patch and this text.
> 
> Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
> Reported-by: Tao Cui <cuitao@kylinos.cn>
> Closes: https://lore.kernel.org/r/20261229055945.677287-2-cui.tao@linux.dev
> Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang

