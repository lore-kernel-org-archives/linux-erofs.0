Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6E9606A687
	for <linux-erofs@archiver.kernel.org>; Mon, 28 Dec 2026 06:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=DAlvPc80
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyR1T2sZvz2yfp;
	Mon, 28 Dec 2026 17:16:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.209.128.176
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798438589;
	cv=none; b=oe4+Uvn/4TQeyebfm5+9xif3N0tHJ7WHGE3x74506AWbcLraMH+eoTbNnM9LYbOpuvc6A8ezWpE13vrb06yNppdVDmzvJi288MJg2eklHFLCK6JsyGSFRYYiqnpMRY3LoWPQirzw99NpTpGq5Q/ET8MvMg2k+M6F181TXenCMLygfdylzLTHdaApxnM7if/EQVrDAIaLHkCzgaBHrGnt7KkJnJLbLCDpQsx4OWYdVlfVuVkwgvlc476DPfwWuVl7RnFYHwSQAiEBWycLwe67+jYQH2PktnJ+YIlO0sOY3Ju+OTFob0pOqrA7yw9JAqQ8K7po95ZnDOuspFHIO+4zpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798438589; c=relaxed/relaxed;
	bh=Ff/xC2/TR0mLGZU2EJQbSBUvnTyJc73SEpCx3fA76W0=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=G9IBxPLNeDnQG577znvGP4qfSdlEI24LhYZexlzSLxI77QxoPs/DWyHcbGFPBx/sVUtpxsjA3N/K7diUSrI7HZRh9/Twy5tUahJ2q0Ud4lvPXk5qMEiFQFA9A9h1SZM8PxrXlAGFQGUZFS5hXLJ2Aw61qqdKNRwPZjJiLi6G0mYcZnKG4zH+6m/MOn7Ep7ItMc89HjHWA9qGpJK8Dk/+DBr+P3nH6zlts1HsHv22fjsOtRMKSahPyR7EA/bUCwHHFd39ybRWDV92ITQfLd2wFkJNgn1JYKOqhIjufno+aaJTCBUzPjyP56BI5ZZQLBOOaNkV49AtIh1zYt57DICICg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=DAlvPc80; dkim-atps=neutral; spf=pass (client-ip=103.209.128.176; helo=mail-m128176.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=DAlvPc80;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=103.209.128.176; helo=mail-m128176.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m128176.netease.com (mail-m128176.netease.com [103.209.128.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyR1Q1dwTz2y2T
	for <linux-erofs@lists.ozlabs.org>; Mon, 28 Dec 2026 17:16:23 +1100 (AEDT)
Received: from [198.18.0.1] (unknown [220.184.95.35])
	by smtp.qiye.163.com (Hmail) with ESMTP id 726e14943;
	Mon, 28 Dec 2026 14:16:18 +0800 (GMT+08:00)
Message-ID: <a67d56b9-dfff-47d7-88c3-3f3ab5e89aa4@deepseek.com>
Date: Mon, 28 Dec 2026 14:16:17 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] erofs-utils: rebuild: copy compressed file data in
 full-data mode
To: Lucas Karpinski <lkarpinski@nvidia.com>, linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com
References: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
 <20261215-compressed_inodes-v3-3-5c161302ad6f@nvidia.com>
From: "wy.xu" <sereno.xu@deepseek.com>
In-Reply-To: <20261215-compressed_inodes-v3-3-5c161302ad6f@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2bb4ae78d03a3kunmfc420cd32d050c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHRpIVkoaHkxMSEhOSxpDQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUtVSkNPVUJOVUhOWVdZFhoPEhUdFFlBWU9LSFVKS0
	lCTUtKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=DAlvPc80G6lLpxrSfCgeWOsGNT7iwAgZ2fdwpFMeP5f6SEdGtsw0A+SD368a59sRx6jTsvtWU+BXaYpiGG7I+Ib2jONj7lHU4DODKglW1kJba/JB9KeWZmweisnBMbYigLvtWSv8uHwqv8HIgf1lI+wLjiBMd0It+PSw2z7aORU=; s=default; c=relaxed/relaxed; d=deepseek.com; v=1;
	bh=Ff/xC2/TR0mLGZU2EJQbSBUvnTyJc73SEpCx3fA76W0=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 4:34 AM, Lucas Karpinski wrote:
> Reuse the compressed extent loader to determine how much space to
> allocate in the destination image. Copy the stored data as-is and
> build the destination indexes using the new block addresses.
> 
> Check that each LZ4 pcluster fits within the destination's advertised
> limit. Full-data rebuilds still reject fragment-backed files and the
> newer encoded extent layout, which can describe unaligned data.
> 
> Assisted-by: ChatGPT:gpt-6.1-sol
> Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
> ---
>  lib/compress.c   | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++-----
>  lib/rebuild.c    |  22 ++++--------
>  man/mkfs.erofs.1 |   5 +++
>  3 files changed, 105 insertions(+), 25 deletions(-)
> 
> diff --git a/lib/compress.c b/lib/compress.c
> index fa7d67a..3480a3a 100644
> --- a/lib/compress.c
> +++ b/lib/compress.c
> @@ -2272,7 +2272,7 @@ static int z_erofs_build_compr_cfgs(struct erofs_importer *im,
>  			.lz4 = {
>  				.max_distance =
>  					cpu_to_le16(sbi->lz4.max_distance),
> -				.max_pclusterblks = im->params->pclusterblks_max,
> +				.max_pclusterblks = cpu_to_le16(sbi->lz4.max_pclusterblks),
>  			}
>  		};
>  
> @@ -2434,6 +2434,7 @@ int z_erofs_compress_init(struct erofs_importer *im)
>  		}
>  	} else {
>  		sbi->available_compr_algs = available_compr_algs;
> +		sbi->lz4.max_pclusterblks = params->pclusterblks_max;
>  		sbi->lzma.dict_size = max_dict_size[Z_EROFS_COMPRESSION_LZMA];
>  		sbi->zstd.window_size = max_dict_size[Z_EROFS_COMPRESSION_ZSTD];
>  
> @@ -2509,9 +2510,55 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
>  	return 0;
>  }
>  
> +static int z_erofs_rebuild_copy_data(struct erofs_sb_info *dst,
> +		struct erofs_inode *inode, struct list_head *extents,
> +		erofs_off_t total)
> +{
> +	struct erofs_sb_info *src = inode->sbi;
> +	struct erofs_buffer_head *bh = NULL;
> +	struct z_erofs_extent_item *ei;
> +	erofs_off_t pos = 0;
> +	unsigned int bs = erofs_blksiz(dst);
> +	int err = 0;
> +
> +	if (total) {
> +		bh = erofs_balloc(dst->bmgr, DATA, total, 0);
> +		if (IS_ERR(bh))
> +			return PTR_ERR(bh);
> +		erofs_mapbh(NULL, bh->block);
> +		pos = erofs_btell(bh, false);
> +	}
> +
> +	list_for_each_entry(ei, extents, list) {
> +		unsigned int off, len = ei->e.inlined ? 0 : ei->e.plen;
> +
> +		for (off = 0; off < len; off += bs) {
> +			char buf[EROFS_MAX_BLOCK_SIZE];
> +
> +			err = erofs_dev_read(src, ei->e.device_id, buf,
> +					     ei->e.pstart + off, bs);
> +			if (err)
> +				goto out;
> +			err = erofs_dev_write(dst, 0, buf, pos + off, bs);
> +			if (err)
> +				goto out;
> +		}
> +		ei->e.pstart = pos;
> +		ei->e.device_id = 0;
> +		pos += len;
> +	}
> +	inode->u.i_blocks = erofs_blknr(dst, total);
> +	erofs_dbg("copied compressed data for %s (%llu bytes)",
> +		  inode->i_srcpath, total | 0ULL);
> +out:
> +	if (bh)
> +		erofs_bdrop(bh, !!err);
> +	return err;
> +}
> +
>  static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
>  		struct erofs_inode *inode, struct list_head *extents,
> -		bool *consecutive)
> +		bool *consecutive, erofs_off_t *total)
>  {
>  	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
>  	struct erofs_sb_info *sbi = inode->sbi;
> @@ -2521,6 +2568,7 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
>  	};
>  	struct z_erofs_extent_item *ei;
>  	erofs_off_t pend = EROFS_NULL_ADDR;
> +	bool full = params->datamode == EROFS_REBUILD_DATA_FULL;
>  	int err, device_id = -1;
>  
>  	if (sbi->blkszbits != dst_sbi->blkszbits) {
> @@ -2537,6 +2585,15 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
>  		if (err)
>  			goto out;
>  
> +		/* Encoded extents may start or end within a block. */
> +		if (full && inode->datalayout == EROFS_INODE_COMPRESSED_FULL &&
> +		    (inode->z_advise & Z_EROFS_ADVISE_EXTENTS)) {
> +			erofs_err("%s: encoded extents are unsupported in full-data rebuilds",
> +				  inode->i_srcpath);
> +			err = -EOPNOTSUPP;
> +			goto out;
> +		}
> +
>  		mdev = (struct erofs_map_dev) {
>  			.m_deviceid = map.m_deviceid,
>  			.m_pa = map.m_pa,
> @@ -2545,7 +2602,8 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
>  		if (err)
>  			goto out;
>  
> -		if (params->force_omit_fsmeta && (map.m_flags & EROFS_MAP_MAPPED) &&
> +		if (!full && params->force_omit_fsmeta &&
> +		    (map.m_flags & EROFS_MAP_MAPPED) &&
>  		    !(map.m_flags & (EROFS_MAP_META | __EROFS_MAP_FRAGMENT)) &&
>  		    !mdev.m_deviceid) {
>  			erofs_err("%s: file data refers to the source primary device",
> @@ -2607,12 +2665,20 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
>  				.raw = raw,
>  				.inlined = false,
>  			};
> -			ei->e.device_id += sbi->dev - params->force_omit_fsmeta;
> -			if (pend != EROFS_NULL_ADDR &&
> -			    (pend != ei->e.pstart || device_id != ei->e.device_id))
> +			if (full) {
> +				*total += ei->e.plen;
> +			} else {
> +				ei->e.device_id += sbi->dev - params->force_omit_fsmeta;
> +				if (pend != EROFS_NULL_ADDR &&
> +				    (pend != ei->e.pstart || device_id != ei->e.device_id))
> +					*consecutive = false;
> +				pend = ei->e.pstart + ei->e.plen;
> +				device_id = ei->e.device_id;
> +			}
> +			if (ei->e.partial) {
> +				erofs_sb_set_dedupe(dst_sbi);

We already have:

        if (erofs_sb_has_dedupe(sbi))
            erofs_sb_set_dedupe(dst_sbi);

in erofs_rebuild_load_tree(), and mkfs.erofs always sets DEDUPE feature
bit for partial reference when creating an image from start.

Maybe erofs_sb_set_dedupe(dst_sbi) here can be dropped as long as the
input source images are all created by mkfs.erofs.

>  				*consecutive = false;

Maybe "no_compact = false" is literally better for partial reference? then:

    z_erofs_prepare_layout(inode, &extents, consecutive, no_compact)

Although setting consecutive to false also works here.


The functionaliy works fine though I had not reviewed it thoroughly.
You are welcome to add:

Tested-by: Wenyuan Xu <sereno.xu@deepseek.com>


Thanks.


