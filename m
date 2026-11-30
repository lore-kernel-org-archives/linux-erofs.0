Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3771E606A327
	for <linux-erofs@archiver.kernel.org>; Mon, 30 Nov 2026 20:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erEgINrI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdb065n5mz2xyh;
	Tue, 01 Dec 2026 07:16:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796069814;
	cv=none; b=QI4MjDztXZ824xJMnnn0XDkf0Jy+We5mzgwEpgW/FMNd7eQPasvIPA33fNvFeYmntvLTV09mHDKwlegFrbLFJ4xChw9VSpdvnzHE58I7nJ0NyeTgeQx4X+5JOzmmzP/jl1pl5PBt5Ztcd7JMfqLLVkM6AWQJnlgO1G9hu+PeNfTly38zlBihMwR8infnuuUHHGgYoRCMjH6+kpK6qXliRiZmnJyiSP0DDYScnUnOJypGNnGoE5kO6uHBYdSrnufUPiksuWFrGdGCX5wgGu3oIzRfFgWXKIXvqDSbmtiU68q8T+S1AXYddxPmAjL8BeZdAcpySmZqmqzzXSLhpwnTjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796069814; c=relaxed/relaxed;
	bh=Z9b5NeXgRG439eVGRTyuZPj6r7a83vEiuZU2unnzGyY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=iTTtrCUdQySUIn9aKEq/khjJAAljJFkgsRWXbOrdifeX7f+8qI93FDTUZBbk2XdpkFuZ6rfsD80saIySFP7yOmMmTU0K0gr3emIUfyhaAMCtOl+S8nB0pi1mUOdM4mT/lIMXmnoTD+sZVPlQ91ZOqo5XZCKAqRSUio/7pCiI+8fVhunFIVjC81tPM+euUfRHGakPL6CPgJyvOlj+21JSEaHGtLWKaho97PFn3joXs4IiD3OgYC90M8M5wkcy3etPNSGCmNYtL+zPHoNAioggWmDDwVhom8kOhDy3LfY3GN9g8iQiUiIdduKW+9uUQDjCRgMHef4arbJdevugO4ZyeA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erEgINrI; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erEgINrI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdb0534J0z2xL5
	for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 07:16:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D0BD43A37;
	Mon, 30 Nov 2026 20:16:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E1A1F00898;
	Mon, 30 Nov 2026 20:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069810;
	bh=Z9b5NeXgRG439eVGRTyuZPj6r7a83vEiuZU2unnzGyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=erEgINrIn6pkBzjA4LHH/nEId+bR0HdEIQl5jBIIHtnmM6QHH/eUhZFBVVBgGY0c4
	 ta3dUwmKEmy/gToQcHvFcIGRzZcqMFNcI1cST+xVxCu0GsTEbZ3WSsmwD8O9Zi06h/
	 iotr455kk8a9KKoZFdGzDwLr6snF6I2cCDkQaALgJWv7xr3UStmXiBwT6MEwwCYCoN
	 21PcV0KiyvMXqHUfo6xsQ9faDv7bfKBcdeV+gYSpnbnqPDHB4VcFdjFdq6r/3VYHvl
	 4sYbjteRUQ/Xaq/Y0AMgivC7vySgy7JCSd9CkPtCW6+nkmE4mfk8jk090+xoaDujuI
	 QsFOIOENEjJWw==
Date: Mon, 30 Nov 2026 21:16:45 +0100
From: Gao Xiang <xiang@kernel.org>
To: Seula Lee <seula2.lee@lge.com>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: Re: [PATCH] erofs-utils: lib: keep existing packed data on
 incremental builds
Message-ID: <aw3ZrbA9QUJwY2a-@XiangdeMacBook-Pro.local>
Mail-Followup-To: Seula Lee <seula2.lee@lge.com>,
	linux-erofs@lists.ozlabs.org,
	Gao Xiang <hsiangkao@linux.alibaba.com>
References: <20261130015153.1063115-1-seula2.lee@lge.com>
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
In-Reply-To: <20261130015153.1063115-1-seula2.lee@lge.com>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Seula,

On Mon, Nov 30, 2026 at 10:51:53AM +0900, Seula Lee wrote:
> On incremental builds, erofs_packedfile_init() reserves the range of
> the old packed inode in the temporary packed file, but only blocks
> read back for fragment deduplication are written to it, and the rest
> is left as a hole.  erofs_flush_packed_inode() then builds the new
> packed inode from the whole file, so existing fragments become zeroes:
> 
> $ mkfs.erofs -zlz4 -Efragments img.erofs dir1
> $ mkfs.erofs -zlz4 -Efragments --incremental=data img.erofs dir2
> $ fsck.erofs --extract=out img.erofs && cmp dir1/a1 out/a1
> dir1/a1 out/a1 differ: byte 1, line 1
> 
> Using `--xattr-prefix` or `--zD` without `-Efragments` also triggers
> the issue.
> 
> Write the whole old packed inode to the temporary file first.
> 
> Fixes: f511cfbbc0da ("erofs-utils: introduce fragment cache")
> Signed-off-by: Seula Lee <seula2.lee@lge.com>

I'm not sure if incremental builds work with fragments, so first could
we just return -EOPNOTSUPP; to refuse such setup as a quick fix?

In order to support this, I'm not sure it's great to rewrite the whole
packed inode: I think what we need to do is to reuse the previous
fragment compressed data to enable this formally, it's doable but
it needs some more work.

Thanks,
Gao Xiang

> ---
>  lib/fragments.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 52 insertions(+)
> 
> diff --git a/lib/fragments.c b/lib/fragments.c
> index 9f83afe..69a57c7 100644
> --- a/lib/fragments.c
> +++ b/lib/fragments.c
> @@ -382,11 +382,56 @@ int erofs_fragment_commit(struct erofs_inode *inode, u32 tofh)
>  	return 0;
>  }
>  
> +static int erofs_packedfile_preload_all(struct erofs_sb_info *sbi)
> +{
> +	struct erofs_packed_inode *epi = sbi->packedinode;
> +	struct erofs_inode pi = {
> +		.sbi = sbi,
> +		.nid = sbi->packed_nid,
> +	};
> +	unsigned int bsz = erofs_blksiz(sbi);
> +	struct erofs_vfile vf;
> +	erofs_off_t pos, len;
> +	char *buf;
> +	ssize_t ret;
> +
> +	ret = erofs_read_inode_from_disk(&pi);
> +	if (ret)
> +		return ret;
> +	ret = erofs_iopen(&vf, &pi);
> +	if (ret)
> +		return ret;
> +
> +	buf = malloc(EROFS_FRAGMENT_INMEM_SZ_MAX);
> +	if (!buf)
> +		return -ENOMEM;
> +	for (pos = 0; pos < pi.i_size; pos += len) {
> +		len = min_t(erofs_off_t, pi.i_size - pos,
> +			    EROFS_FRAGMENT_INMEM_SZ_MAX);
> +		ret = erofs_pread(&vf, buf, len, pos);
> +		if (ret)
> +			break;
> +		ret = __erofs_io_pwrite(epi->fd, buf, len, pos);
> +		if (ret != len) {
> +			ret = ret < 0 ? ret : -EIO;
> +			break;
> +		}
> +		ret = 0;
> +	}
> +	free(buf);
> +	if (ret)
> +		return ret;
> +	for (pos = 0; pos < pi.i_size; pos += bsz)
> +		__erofs_set_bit(erofs_blknr(sbi, pos), epi->uptodate);
> +	return 0;
> +}
> +
>  int erofs_flush_packed_inode(struct erofs_importer *im)
>  {
>  	struct erofs_sb_info *sbi = im->sbi;
>  	struct erofs_packed_inode *epi = sbi->packedinode;
>  	struct erofs_inode *inode;
> +	int err;
>  
>  	if (!epi || !erofs_sb_has_fragments(sbi))
>  		return 0;
> @@ -394,6 +439,13 @@ int erofs_flush_packed_inode(struct erofs_importer *im)
>  	if (!epi->pos)
>  		return 0;
>  
> +	/* the base image has a packed inode: keep its data in the new one */
> +	if (epi->uptodate) {
> +		err = erofs_packedfile_preload_all(sbi);
> +		if (err)
> +			return err;
> +	}
> +
>  	erofs_update_progressinfo("Processing packed data ...");
>  	inode = erofs_mkfs_build_special_from_fd(im, epi->fd,
>  						 EROFS_PACKED_INODE);
> 
> base-commit: 7e52cbffa83fbe9eb10bbf110cb12d503a048081
> -- 
> 2.53.0
> 
> 

