Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0FF606A31F
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 16:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZTRksPm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzwZx4p4lz3bjD;
	Thu, 31 Dec 2026 03:32:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798648329;
	cv=none; b=TOLcEdhsAfTuBfEkFktyeQm7Oxv94pTPiAngAiVwGqs1XXZvzzT5T+XEQs89i6Tx2QcUikM9IYFj7EFjDZXvB4fIz5QUFnqBS/pJ0IKeqv5GHixQkQMHyA/HrRnJ50+XsdcKTOafgfUM6/3NHPDEbbiJnYHQX6wBvEKTGmPKWlMlbjVV1RaCfcSsQ6QU9iJufnwTswACVKIoOuubVWHga+2RXKZ+fd8HldBZpCIb6j3J9Km+QpmcU4aVnafHm2nzi+MIEtrPU8CCZyh0H/pbvv4Jx4wGJLgdaWqvvvVIQuqyzrMN+IowGwZ8nX1S7Uda+GulqioV3+pLGhRYaLR37Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798648329; c=relaxed/relaxed;
	bh=UHOBQcV/PMi/9gC9eZDcCk5wm5SzZC/bpky5zkim5J8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=U9Gjvt4o8cJ2SKVo9nGh79HgJyT4dcL0kRPlb1oqXGqxPOvka42IMjgEbGkNiogTUFlZ6SXZPdhqxNZRUTfRTA/M1h5/YzsaBRF18BGGwAq/7bQeWys+WTKsd1pDeVLPw2qa7L5f4nwABcK3cCNR8ELNpR7Eeb9pXV0/6zsUySMDW7ubEkiipNDfgpSat3Ho0PXuvyWvFjiyZRPhBu3PUYKPboT9atVpsE6W9X/3pzawlVMzsCOR/IONV5ZCz8GkC7E4FAS0dUtI+yYdgSIgoFbXbVlFOECH9WTFYtamv/qBrG+xBwaaZxUFOUxx4GijpGn5/rxRM0Pqu+G7DATf5w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZTRksPm; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZTRksPm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzwZw431qz2ygJ
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 03:32:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E670060F0A;
	Wed, 30 Dec 2026 16:32:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA8C1F000DA;
	Wed, 30 Dec 2026 16:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648324;
	bh=UHOBQcV/PMi/9gC9eZDcCk5wm5SzZC/bpky5zkim5J8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZZTRksPm/7+MFgq03fDckKWpDjemhUr6t+eti8U9GXwouKpv1vIizdQ4qAWHqyln9
	 mrem0BKdt6fiGURlveBA+Gd3ETLQC9adC7nWEUdJtscwDoHpWgvx4lSG2su1FST+5v
	 0ZIYdZJhdBPzNR5fdrTuMCNCY0Kz8VuSIef4rv8uITN4Dhx4mWUL2l9jK4AYebKGul
	 2ghZTlp52jXbztNY8oFCtFRvKeZphpMkElGWV8P+VIiICkOmACKqvxYjUXBp39D8K0
	 XXQmbR3X4hGM3h194JUVQoLsr12wwDmN1Rj4qtPqgOp3rB4FuKuia453OegsVRBaKW
	 ff6Oy8YpUfHwQ==
Date: Wed, 30 Dec 2026 17:31:57 +0100
From: Gao Xiang <xiang@kernel.org>
To: Chih-Chun Tsai <noiroao@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] erofs: tell 4-byte extent records by their size
Message-ID: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
Mail-Followup-To: Chih-Chun Tsai <noiroao@gmail.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
References: <20261230083850.696126-1-noiroao@gmail.com>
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
In-Reply-To: <20261230083850.696126-1-noiroao@gmail.com>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chih-Chun,

On Wed, Dec 30, 2026 at 04:38:50PM +0800, Chih-Chun Tsai wrote:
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
> Go by the record size instead, as the code above the loop does.
> 
> Found with a coverage-guided fuzzer that mounts generated images in a
> virtual machine.  An AI coding assistant (Claude) traced the cause and
> wrote the patch and this text.
> 
> Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
> Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>

As sashiko suggested, could you drop "pa = EROFS_NULL_ADDR;"?
https://sashiko.dev/#/patchset/20261230083850.696126-1-noiroao%40gmail.com

Thanks,
Gao Xiang

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..419752048037 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -538,7 +538,6 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 		} else {
 			lstart = round_down(map->m_la, 1 << vi->z_lclusterbits);
 			pos += (lstart >> vi->z_lclusterbits) * recsz;
-			pa = EROFS_NULL_ADDR;
 		}

 		for (; lstart <= map->m_la; lstart += 1 << vi->z_lclusterbits) {
@@ -546,7 +545,7 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			map->m_plen = le32_to_cpu(ext->plen);
-			if (pa != EROFS_NULL_ADDR) {
+			if (recsz <= offsetof(struct z_erofs_extent, pstart_lo)) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
 			} else {
--
2.50.1 (Apple Git-155)

