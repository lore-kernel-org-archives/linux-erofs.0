Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA8D606A31D
	for <linux-erofs@archiver.kernel.org>; Sun, 13 Dec 2026 09:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAraa7MW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnJcZ3t6vz2ySg;
	Sun, 13 Dec 2026 20:56:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797155806;
	cv=none; b=JkAQX7GvK1dIzghCtmt817VY8oS56NlB5G+sB2TU14XTLWqx+rzj/eiweqolCP8KLFc1xVup+RrMAmXy98HMQJF2slboXOugcEWfO2Aho0gNLyWEV/iH4kiSR4FUA1pnVHAmKD8UxB7nMyCW/F4V4phbjYcO+1FctX7iLgMjycap2jv/0JsdNSCP0BUHWssNg5ji9Eks+zlU8p2YJvzdRYLxZ9JHOqe713YwsbbdCncTm57Snfg4JvmjatV2Q0vkms/OQw+F5He3yPfyaBHeCgzXxnyjxgUPcz2Xb5Urgd3+Lw4rkyIoGT5IaIkezOMxqhCEyDkcVDko2PzdYwrW8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797155806; c=relaxed/relaxed;
	bh=JCwIjnXQkSwUifnjKM3RgniaaGEG8KUX5YPGx9ytwaU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=fV3GD8OJwwp1OzYDcMbl05GF/3oAbifc7RIv9g/YG4si9T9kiQuOijJ6qRgSKYZDeM/bwfyG1twxhzpVn0b9udMXSmey8ysh7vwfPCuzdwvwBPRucU89Rw6iVmb/2mR2DTIMZfGS1SNyhoHhuJ6P91cNKOpLfn5Mx+YfGMjGHgCVh8JcbLpUycfkxwhQaTGeLSCGbcqEEo3aXr1QchbdVsxi/ggIHeqpqw+xvwQ6npG2S5zGBVhUi9tgKIzucQTsrVgaqJaKYQDCB8TE0jSUPO8B4zqkxDYaBnj0jaDfhTHZ41Rxppk+SmzSboeeSw9dMkCsMD/3iLmKGRhyNqHUtA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAraa7MW; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAraa7MW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnJcY3RpQz2xnv
	for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 20:56:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 531C1605D0;
	Sun, 13 Dec 2026 09:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A72E1F00936;
	Sun, 13 Dec 2026 09:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155802;
	bh=JCwIjnXQkSwUifnjKM3RgniaaGEG8KUX5YPGx9ytwaU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TAraa7MWiOLTYRxjz7FC4NCqbozphwXG9/mdhy6bBkC6MVSuypMcjDi0inHOX3RR8
	 FZ0VCZDsBHik7ab4fDMjp8CRlrSqg4c2Bt+6lVzKw9knhY7FKENLwPwyDlpjHxLeNP
	 3iiLb9VOXIfHW63tNdUQfstG4AG8kbv1WjHAqPrCICDl8xPeSfu/wnoizMapdvo5x2
	 LKvGYGSg8v96+yzHOT+V9XLTaUTSQ7Bs0hcR8hhfe6GETHeBn0kF/YAeAMoKTgADVn
	 OXSL2h7CEMS671SccJ6Twqn5xo9FmvDR03a0GaFIPIpKIwhxZcS7QIn2zz969A60O6
	 bLiwrexvb4r6g==
Date: Sun, 13 Dec 2026 10:56:32 +0100
From: Gao Xiang <xiang@kernel.org>
To: Lucas Karpinski <lkarpinski@nvidia.com>
Cc: linux-erofs@lists.ozlabs.org, jcalmels@nvidia.com
Subject: Re: [PATCH v2 1/2] erofs-utils: rebuild: extract compressed extent
 loading
Message-ID: <ax5r0G6pSVOMQSZx@XiangdeMacBook-Pro.local>
Mail-Followup-To: Lucas Karpinski <lkarpinski@nvidia.com>,
	linux-erofs@lists.ozlabs.org, jcalmels@nvidia.com
References: <20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com>
 <20261207-compressed_inodes-v2-1-3436e8591f3c@nvidia.com>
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
In-Reply-To: <20261207-compressed_inodes-v2-1-3436e8591f3c@nvidia.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lucas,

On Mon, Dec 07, 2026 at 02:07:31PM -0500, Lucas Karpinski wrote:
> Separate source extent discovery from external-device mapping and
> metadata layout. As well as make extent-list ownership explicit for
> callers.
> 
> Assisted-by: ChatGPT:gpt-6.1-sol
> Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
> ---
>  lib/compress.c | 103 +++++++++++++++++++++++++++++++++++++--------------------
>  1 file changed, 68 insertions(+), 35 deletions(-)
> 
> diff --git a/lib/compress.c b/lib/compress.c
> index 49dd191..00362db 100644
> --- a/lib/compress.c
> +++ b/lib/compress.c
> @@ -2502,20 +2502,17 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
>  	return 0;
>  }
>  
> -int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
> -				  struct erofs_inode *inode)
> +static int z_erofs_rebuild_load_extents(struct erofs_sb_info *dst_sbi,
> +		struct erofs_inode *inode, struct list_head *extents,
> +		bool force_omit_fsmeta)

Sorry for late reply.

I'd rather to hope "struct erofs_rebuild_params *" is used for the
future rebuild changes.

>  {
> -	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;

...

>  
>  		if (map.m_flags & __EROFS_MAP_FRAGMENT) {
> -			DBG_BUGON(!(inode->z_advise &
> -					Z_EROFS_ADVISE_FRAGMENT_PCLUSTER));

Could you not change this DBG_BUGON() if it doesn't impact any?

> +			erofs_err("fragment-backed files are not supported in rebuilds: %s",
> +				  inode->i_srcpath);
>  			err = -EOPNOTSUPP;
>  			goto err_free_ei;
> -//			inode->fragment_size = map.m_llen;
> -//			DBG_BUGON(inode->fragmentoff != map.m_pa);

And here.

>  		} else if (map.m_flags & EROFS_MAP_META) {
>  			DBG_BUGON(inode->idata_size != map.m_plen);
>  			inode->idata = malloc(inode->idata_size);
> @@ -2577,8 +2572,8 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>  			ei->e = (struct z_erofs_inmem_extent) {
>  				.length = map.m_llen,
>  				.plen = erofs_blksiz(sbi),
> -				.pstart = (pend != EROFS_NULL_ADDR ? pend : 0),
> -				.device_id = device_id < 0 ? 0 : device_id,
> +				.pstart = 0,
> +				.device_id = 0,
>  				.raw = raw,
>  				.inlined = true,
>  			};
> @@ -2591,16 +2586,11 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>  				.length = map.m_llen,
>  				.plen = map.m_plen,
>  				.pstart = mdev.m_pa,
> -				.device_id = sbi->dev + mdev.m_deviceid - params->force_omit_fsmeta,
> +				.device_id = mdev.m_deviceid,
>  				.partial = map.m_flags & EROFS_MAP_PARTIAL_REF,
>  				.raw = raw,
>  				.inlined = false,
>  			};
> -			if (pend != EROFS_NULL_ADDR && (pend != ei->e.pstart ||
> -						device_id != ei->e.device_id))
> -				consecutive = false;
> -			pend = ei->e.pstart + ei->e.plen;
> -			device_id = ei->e.device_id;
>  		}
>  
>  		if (!raw) {
> @@ -2611,23 +2601,66 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>  			}
>  		}
>  		init_list_head(&ei->list);
> -		list_add_tail(&ei->list, &extents);
> +		list_add_tail(&ei->list, extents);
>  		map.m_la += map.m_llen;
>  	}
> -	inode->z_lclusterbits = sbi->blkszbits;
> -	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
> -	if (err)
> -		goto err_out;
> -	return 0;
> +	err = 0;
> +	goto out;
>  
>  err_free_ei:
>  	free(ei);
> -err_out:
> -	free(inode->idata);
> -	inode->idata = NULL;
> -	list_for_each_entry_safe(ei, n, &extents, list) {
> +out:
> +	erofs_put_metabuf(&map.buf);
> +	return err;
> +}
> +
> +static void z_erofs_rebuild_free_extents(struct list_head *extents)
> +{
> +	struct z_erofs_extent_item *ei, *n;
> +
> +	list_for_each_entry_safe(ei, n, extents, list) {
>  		list_del(&ei->list);
>  		free(ei);
>  	}
> +}
> +
> +int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
> +				  struct erofs_inode *inode)
> +{
> +	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
> +	struct z_erofs_extent_item *ei;
> +	erofs_off_t pend = EROFS_NULL_ADDR;
> +	bool consecutive = true;
> +	LIST_HEAD(extents);
> +	int err, device_id = -1;
> +
> +	err = z_erofs_rebuild_load_extents(dst_sbi, inode, &extents,
> +					  params->force_omit_fsmeta);
> +	if (err)
> +		goto out;
> +
> +	/* Translate source mappings into references to the external image. */
> +	list_for_each_entry(ei, &extents, list) {


I hope there can be another way so &extent won't be traversed twice.

Thanks,
Gao Xiang

