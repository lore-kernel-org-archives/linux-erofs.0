Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C0D606A31A
	for <linux-erofs@archiver.kernel.org>; Wed, 23 Dec 2026 05:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=NoO1a4yM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvL6N4JSxz2y8F;
	Wed, 23 Dec 2026 16:25:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.209.128.146
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798003500;
	cv=none; b=NfXi247lTYY4is7dzn8+NG4SevII+m68Regsww58yCgUR8rB7Ax+hu8rtS3HhErG/CyFmv0ncUCNcq4MgjYlkVyaa7OVi3AOmQ0b6sBVAmtuBIyMkvUA8vjB8i6/JpwWdmrekTzZ6bkS4koeDuJIEyffY6TTexXFO5KVdrz4GM5JKKO9JucKUK8lYD1GCry8DnImwkkRHsUolCPN5Oeg2xnMJHFCO3V/0vHO8BcsrqXrF8tBUzT8jg3DnEUsjaXKmvcxaWKcxPTArrpYy6PAfajx80kBBSMIdUgZ4X1hLdbIGSb5xDqbnMHSk5QEm/RsBuELcz2odTPCe18u5M3laA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798003500; c=relaxed/relaxed;
	bh=noddXRofBs+KMYRHJNeWY7+S1MSpjEqkDGJ9djqUTF0=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fCewf56JJ+U/cEl/Ht/q7VlKmpo2rhPnFcYTkSPqicvKtkLBM7wj5ssNXOgRu3iIQ1p31UKf6ZW9KKG0Ikc+q9iFF2BxLRPNvQM14NiftBf7BDXeGwhz7GEBV/+9Rn5g2INTAF7ZoxBMSUK1tFnIg/1tKDakaJJWZcADMIkIRvAQv2NEU+maur57OydQjKMTOT4D3msn1TbQBD58fmpUWcB+Qr26mJ3uQ2upTEW1hqfENN45lLoxy8E/UrunR1bSZkgVtLskhCGUZBGIuUoGRg3J322GTBqoKSbZKXXbbZqbTiQn5/T3T3KES6KlQIWryoSETDegxvYN8gsHdVmvcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=NoO1a4yM; dkim-atps=neutral; spf=pass (client-ip=103.209.128.146; helo=mail-m128146.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=NoO1a4yM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=103.209.128.146; helo=mail-m128146.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m128146.netease.com (mail-m128146.netease.com [103.209.128.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvL6J71Z3z30VL
	for <linux-erofs@lists.ozlabs.org>; Wed, 23 Dec 2026 16:24:52 +1100 (AEDT)
Received: from [192.168.18.91] (unknown [125.120.124.183])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ef10746;
	Wed, 23 Dec 2026 13:24:46 +0800 (GMT+08:00)
Message-ID: <36c9a78a-2a56-4b1f-a666-9e718ec78961@deepseek.com>
Date: Wed, 23 Dec 2026 13:24:45 +0800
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
Subject: Re: [PATCH] erofs-utils: lib: hide older layers below non-directory
 entries
To: Todd Neal <tnealt@amazon.com>, linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>, Yifan Zhao <zhaoyifan28@huawei.com>
References: <20261220153445.193965-1-tnealt@amazon.com>
From: "wy.xu" <sereno.xu@deepseek.com>
In-Reply-To: <20261220153445.193965-1-tnealt@amazon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2a15bee0703a3kunm4315cdb981026
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGR5IVkwZGB5JQkpJGkxCGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU5VSklLVUpJT1VKQ0hZV1kWGg8SFR0UWUFZT0tIVU
	pLSEtNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=NoO1a4yM2ynbY4VERyjQomSLSwIw+/7UFsd3tT8040yz2STM7saXxbtDcyb/riImiJL2uQCBvsx/zXkA596GZQMV6L4vXSqPasWSihyud4ioV5bcCRZzHv+6EJY/wQxTnHV2LIXUWiwlV7Ft/syuWM2/iTpGqyhujp4eo6o/Jwk=; c=relaxed/relaxed; s=default; d=deepseek.com; v=1;
	bh=noddXRofBs+KMYRHJNeWY7+S1MSpjEqkDGJ9djqUTF0=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/20/26 11:34 PM, Todd Neal wrote:
> overlayfs stops looking up older layers at the first entry that is not
> a directory.  A directory recreated above a regular file or symlink
> should therefore hide the directory contents of layers below that file.
>
> Rebuild and incremental modes only treat a lower whiteout this way.  Any
> other lower non-directory (regular file, symlink, device, fifo or
> socket) is skipped instead, so contents of a directory further down are
> merged back in.
>
> Mark the merged directory opaque for any lower non-directory, as is
> already done for whiteouts.
>
> Fixes: 39147b48b76d ("erofs-utils: lib: add erofs_rebuild_load_tree() helper")
> Fixes: f64d9d02576b ("erofs-utils: introduce incremental builds")
> Assisted-by: kiro-cli:claude-opus-5.5
> Signed-off-by: Todd Neal <tnealt@amazon.com>
> ---
> This shows up when merging container image layers with --ovlfs-strip=1.
>
> Reproducer (no root needed; old must not be listed):
>
>    mkdir -p l1/x l2 l3/x
>    echo old > l1/x/old; echo f > l2/x; echo new > l3/x/new
>    for l in l1 l2 l3; do mkfs.erofs --quiet -Enoinline_data $l.erofs $l; done
>    mkfs.erofs --quiet --ovlfs-strip=1 merged.erofs l1.erofs l2.erofs l3.erofs
>    dump.erofs --ls --path=/x merged.erofs
>
> Before: new, old.  After: new.
>
> Stacking the same three images with overlayfs (as root) lists only new:
>
>    for l in l1 l2 l3; do mkdir -p m$l; mount -t erofs -o ro $l.erofs m$l; done
>    mkdir -p ovl
>    mount -t overlay overlay -o lowerdir=$PWD/ml3:$PWD/ml2:$PWD/ml1 ovl
>    ls ovl/x
>
> Tested by comparing merged images (read back with fsck.erofs --extract)
> against kernel overlayfs over the same per-layer images: every 3-layer
> stack of {absent, file, symlink, whiteout, dir, opaque dir, dir with a
> nested whiteout, whiteout plus dir in one layer} and every 4-layer stack
> of {file, whiteout, dir, opaque dir}, 768 stacks.  36 stacks differed on
> dev, all of this kind; none differ with this patch.  Incremental mode
> (--incremental=data adding x/new over a base image with a file or
> symlink x, stacked on an older x/old) leaked x/old before and does not
> after.
>
> A further 784 3-layer stacks mixing in char/block devices, fifos and
> sockets, including partial merges kept as overlayfs lowers, differed in
> 8 stacks on dev and none with this patch.  Incremental mode with a base
> x of each of those types behaved the same way.
>
>   lib/rebuild.c | 28 ++++++++++++++--------------
>   1 file changed, 14 insertions(+), 14 deletions(-)
>
> diff --git a/lib/rebuild.c b/lib/rebuild.c
> index 36699d5..c112dc9 100644
> --- a/lib/rebuild.c
> +++ b/lib/rebuild.c
> @@ -537,20 +537,19 @@ static int erofs_rebuild_dirent_iter(struct erofs_dir_context *ctx)
>   		if (ret)
>   			goto out;
>   		mergedir = d->inode;
> -		if (erofs_inode_is_whiteout(&src)) {
> +		if (!S_ISDIR(src.i_mode)) {
>   			/*
> -			 * The upper directory hides this whiteout, but older
> -			 * layers must stay hidden as well.  Mark the merged
> -			 * directory opaque to stop both the current tree merge
> -			 * and a later overlayfs merge.
> +			 * The upper directory hides this whiteout or other
> +			 * non-directory, but older layers must stay hidden as
> +			 * well, as overlayfs stops its lookup here.  Mark the
> +			 * merged directory opaque to stop both the current
> +			 * tree merge and a later overlayfs merge.
>   			 */
>   			ret = erofs_set_ovl_xattr(mergedir,
>   						  EROFS_OVL_XATTR_OPAQUE,
>   						  "y", 1);
>   			goto out;
>   		}
> -		if (!S_ISDIR(src.i_mode))
> -			goto out;
>   		/*
>   		 * The lower directory is opaque, so layers below it must stay
>   		 * hidden.  Preserve that property on the merged directory.
> @@ -746,15 +745,16 @@ static int erofs_rebuild_basedir_dirent_iter(struct erofs_dir_context *ctx)
>   	} else if (S_ISDIR(d->inode->i_mode)) {
>   		struct erofs_inode *inode = d->inode;
>   
> -		/* the upper directory hides this whiteout */
> -		if (ctx->de_ftype == EROFS_FT_CHRDEV &&
> -		    erofs_nid_is_whiteout(dir->sbi, ctx->de_nid))
> +		if (ctx->de_ftype != EROFS_FT_DIR &&
> +		    ctx->de_ftype != EROFS_FT_UNKNOWN) {
> +			/*
> +			 * the upper directory hides this whiteout or other
> +			 * non-directory, so older layers stay hidden too
> +			 */
>   			ret = erofs_set_ovl_xattr(inode,
>   					EROFS_OVL_XATTR_OPAQUE, "y", 1);
> -
> -		/* update sub-directories only for recursively loading */
> -		if (ctx->de_ftype == EROFS_FT_DIR ||
> -		    ctx->de_ftype == EROFS_FT_UNKNOWN) {
> +		} else {
> +			/* update sub-directories only for recursively loading */
>   			erofs_remove_ihash(inode);
>   			inode->dev = dir->sbi->dev;
>   			inode->i_ino[1] = ctx->de_nid;


LGTM.

Reviewed-by: Wenyuan Xu <sereno.xu@deepseek.com>


Thanks.



