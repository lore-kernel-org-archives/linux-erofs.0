Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116BC606A31D
	for <linux-erofs@archiver.kernel.org>; Sun, 13 Dec 2026 10:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsy754Dp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnJmp3rTMz30P3;
	Sun, 13 Dec 2026 21:03:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797156234;
	cv=none; b=DEkFiivRdPPSDHuD7BLMWWJ0U6W6TOPEkbLEPmb2DyDykGHi1oT0ZgX+nWOtaKH0X4swpHVqujAFCenHkQVmZFOl4GmIoFde2YZdBJtc6eKzPi2wt6YpV2JsrYD2ng9dnSHxf6axshc/RCFCkP1g7erVOnBfl7nbb6+h72aTvUUacUhzmbMIbxm/cW91zCm6oBWGeuSsMh6XILdHAOPozO9zCjT6LSnx4DbgWqFh5dX9sAMnikVmmhcUTqyooWjWrWqVwJpu4AdJGpED+R+agiWTXF1eDjIwbYnyCOnCnYO83FiQ+eogPpPGwcLEYD+wDf7PsqULcjMFQpVqY6W3ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797156234; c=relaxed/relaxed;
	bh=K7myix/4I7DDgHAkwNWJPjgd3V8GJnkf55RTkg5aGQU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=IaaO5JCEi5ztVRxf7Up7IdcxN2oUT16HUXdZjIqEOinPhsotXhoMLXWg6aGhmF7AHxp0RwES20monqIjJE+mANESJT0erlKFdxc501mYc3VAb4gZnzZGybF3IVMG5wDlZuQ9TDDcOOkh/ACZraa5kAezDrkqf0tHZ6Mol6MsdYW73FuZTjYWHH88VFOzczAfm70UyL1wakzGi/10YbBSLYxsrO+b7oFBkTNQIZUFfvqpykkzPOIVL138ztcB4r+AcpM1PzyMelWaG4NrdsZs5zPYe0Wy5qOl8oGJTl+X9ipNwRCXMcvzkkgcqXmTYsLJzkUw7hel7dgGX8IRHP6G2A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsy754Dp; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsy754Dp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnJmn4r0gz2yCr
	for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 21:03:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 76000601D6;
	Sun, 13 Dec 2026 10:03:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870791F00936;
	Sun, 13 Dec 2026 10:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156231;
	bh=K7myix/4I7DDgHAkwNWJPjgd3V8GJnkf55RTkg5aGQU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dsy754Dpm5PuwSaQvKhuiVfifYS1UNyAdtiIl6auD8WWzj3Zc5ZsfRwZRTAQD68Ze
	 FhYlP7re3d8Iv1c0Tds3jmmto6DIOhXDJ0R8C/ErVYWuydICc5laOjgXKUN1RGyHxR
	 TrgHPk1rF8RaOucK6qnUe03HgtBddvZgues+I9bgBUQPZeJh+mBSAu9DvxQ7DBOv1C
	 zPHenXcwdvIy7qa8oDXr1oHfWbenGjEP/p8evKQA4mxffMXFRTTF7Or9oyklQPDEyz
	 B0+RqBgcV8D0cIWHhDMXuvEXjUqrlACBLeHKbGAtgUByfIbcsCUdjIY0MBB4CZmAJG
	 7XIpO30YyJBcA==
Date: Sun, 13 Dec 2026 11:03:39 +0100
From: Gao Xiang <xiang@kernel.org>
To: Lucas Karpinski <lkarpinski@nvidia.com>
Cc: linux-erofs@lists.ozlabs.org, jcalmels@nvidia.com
Subject: Re: [PATCH v2 2/2] erofs-utils: rebuild: copy compressed file data
 in full-data mode
Message-ID: <ax5te0h1W6ONkJFK@XiangdeMacBook-Pro.local>
Mail-Followup-To: Lucas Karpinski <lkarpinski@nvidia.com>,
	linux-erofs@lists.ozlabs.org, jcalmels@nvidia.com
References: <20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com>
 <20261207-compressed_inodes-v2-2-3436e8591f3c@nvidia.com>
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
In-Reply-To: <20261207-compressed_inodes-v2-2-3436e8591f3c@nvidia.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:07:32PM -0500, Lucas Karpinski wrote:
> Add a dedicated full-data entry point that reuses compressed extent
> loading, copies encoded data into destination blocks, and prepares
> metadata using the relocated addresses.
> 
> Requires compatible destination compression settings and fragment-backed
> files remain unsupported.
> 
> Assisted-by: ChatGPT:gpt-6.1-sol
> Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
> ---
>  lib/compress.c         | 105 +++++++++++++++++++++++++++++++++++++++++++++++++
>  lib/liberofs_rebuild.h |   5 +++
>  lib/rebuild.c          |  14 +++----
>  man/mkfs.erofs.1       |   4 ++
>  4 files changed, 119 insertions(+), 9 deletions(-)
> 
> diff --git a/lib/compress.c b/lib/compress.c
> index 00362db..3a5f1dc 100644
> --- a/lib/compress.c
> +++ b/lib/compress.c
> @@ -27,6 +27,7 @@
>  #include "liberofs_rebuild.h"
>  #include "liberofs_fragments.h"
>  #include "liberofs_metabox.h"
> +#include "liberofs_rebuild.h"
>  #include "erofs/decompress.h"
>  
>  #define Z_EROFS_DESTBUF_SZ	(Z_EROFS_PCLUSTER_MAX_SIZE + EROFS_MAX_BLOCK_SIZE * 2)
> @@ -2502,6 +2503,58 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
>  	return 0;
>  }
>  
> +static int z_erofs_rebuild_copy_data(struct erofs_sb_info *dst,
> +		struct erofs_inode *inode, struct list_head *extents)
> +{
> +	struct erofs_sb_info *src = inode->sbi;
> +	struct erofs_buffer_head *bh = NULL;
> +	struct z_erofs_extent_item *ei;
> +	erofs_off_t total = 0, pos = 0;
> +	unsigned int bs = erofs_blksiz(dst);
> +	int err = 0;
> +
> +	list_for_each_entry(ei, extents, list)
> +		if (!ei->e.inlined)
> +			total += round_up(ei->e.plen, bs);

That is not true for new encoded extents (the compressed data can
be unaligned with the new encoded extents.)

So either we support  new encoded extent, or you need to exclude
new extents in advance as it can be a follow-up.


Also there seems two real issues found by GPT, please help
clear all outstanding issues (ask GPT to review the series again)
in the next version:

```
[P1] Read inline pclusters from the metabox

For a metabox inode, map.m_pa is an offset in the decoded metabox.
The shared loader reads it as a physical offset on the source
device. With a source built using -zlz4 -Eztailpacking -m4096,
--clean=data succeeded but copied the wrong tail bytes, and the
rebuilt image failed extraction. The existing blob-index issue now
affects full-data rebuilds. Read these bytes through erofs_read_metabuf().


[P1] Check the destination LZ4 pcluster limit

The big-pcluster feature check passes whenever both images enable
the feature. I rebuilt a -C65536 LZ4 image with -C8192. The command
succeeded and emitted 16-block pclusters under a superblock that
advertises a 2-block maximum. Linux uses that maximum to size its
LZ4 bounce buffer, so reads can fail. Reject pclusters that exceed
the destination limit before copying them.

```

Thanks,
Gao Xiang

