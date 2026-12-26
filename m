Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E71606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 26 Dec 2026 01:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvsihFMh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx51H5WQkz2yfR;
	Sat, 26 Dec 2026 12:41:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249299;
	cv=none; b=AOhYymTga3Xnpfzev0BE6IGwyMH63pq3DZv7hToVqdqe+3cac9bOGSBvpHuQHG6MbvKHvIwp43QttN2IUSoMgd2MUdkL6eZkLkgttB8McTk1qwtUWb61JqBvs03JMcEzhKGRld5uSAJP2AZQul9d2MzJo+Yu3N50KIvhaHMxJUvD0sQzoJ8UBpuP5O3z2atchT4Sxtjp8uRKL1a6SehmOvGpjV672JLO3yQpD5ksvnmRskpI7UYd9CJ7WV+Cu0LgLJ9HA7tFZzuHQQs//39E60a0/stnI1LLpohOSAMwinOypYGa949ReKgDuVyCxsYr0sd4S9JUDX/XD9e5yBL0MA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249299; c=relaxed/relaxed;
	bh=3Bh2uAROxvO8VIXZ0x9hsnmGfm2EHiWkt30L9SZFpWQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=CNRNLiH66a2lL09xOv+T4u+7Yx1Sf/y8OsIdkK158UFLf1fsRexiypD+zNCt69IXvXOHhuAxtkZez29NJyXpfEUJHYJJ6Zx42pPiShYqTYMEQz2pb7UGIoAxLztETVXQirN8kFgMoHK7MXq5PMcwzxPcG4Zf5/EYv9pqwtteYOcYOpPirlp+r8oQF80mk1IfBDyC0RdLfndzkOQpRotpk7mqK5UMD8MILBdkVx3Maa9N7TIFTy06PiswnG5R5kIPrRJ5fFtrXk1Np4VM2HxbWjh6eUD7413l8PvuscecjU4rk4cmaZGzEA9tGPv+9Rw21P6Yr/rNtfMLuqyZLir4dQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvsihFMh; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvsihFMh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx51G1Zknz2yS4
	for <linux-erofs@lists.ozlabs.org>; Sat, 26 Dec 2026 12:41:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5165605CB;
	Sat, 26 Dec 2026 01:41:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6997C1F000D9;
	Sat, 26 Dec 2026 01:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249294;
	bh=3Bh2uAROxvO8VIXZ0x9hsnmGfm2EHiWkt30L9SZFpWQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZvsihFMhJ/HXrPIQ+CzEeMbKP/+4XysiscQcTg2FDqPNchoi9qsMBPAq4h920Bp1X
	 Z6f8Ma5pYSrd4WGccSazEvd31X3SCbsnogHImU+YLiSNXuwBujACX5v/ptvu/vtM10
	 hw2Gb/TdmiN5CvOPATwFrvEOMuBYuMyx9v7+bqbzf+C4Ou9aYbIw0FFD/f8awufSwd
	 IPlCWeg29TVj8Zo5YC6cDPLjH5lex2XiIBnaxDOycMdqcLxqwLolZQVp1YBquuucFw
	 FZuQWCee0Ac8hMDPElNHDYaCEPAC8Tlg6F51NF+9FLPhTHgFNNkV5skZ+xJYV3lo84
	 kEnQREjrYArcw==
Date: Sat, 26 Dec 2026 02:41:28 +0100
From: Gao Xiang <xiang@kernel.org>
To: Peng Hao <flyingpenghao@gmail.com>
Cc: xiang@kernel.org, chao@kernel.org, hongbohbli@tencent.com,
	linux-erofs@lists.ozlabs.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] erofs: support DAX for FLAT_INLINE inodes except the
 inline tail
Message-ID: <ay8bSJtXMj0sMXvS@MacBookPro.fritz.box>
Mail-Followup-To: Peng Hao <flyingpenghao@gmail.com>, xiang@kernel.org,
	chao@kernel.org, hongbohbli@tencent.com,
	linux-erofs@lists.ozlabs.org, linux-fsdevel@vger.kernel.org
References: <20261225024347.10973-1-flyingpeng@tencent.com>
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
In-Reply-To: <20261225024347.10973-1-flyingpeng@tencent.com>
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hao,

On Fri, Dec 25, 2026 at 10:43:47AM +0800, Peng Hao wrote:
> mkfs.erofs without -E noinline_data packs the last partial block of every
> file (up to 4032 bytes) inline into the inode's metadata block, so over
> 98% of files in a typical image are EROFS_INODE_FLAT_INLINE.  Currently
> only FLAT_PLAIN/CHUNK_BASED inodes get S_DAX, so flipping an existing
> image to virtio-pmem + dax=always only accelerates the remaining ~2%.
> 
> All full data blocks of a FLAT_INLINE inode are stored in plain data
> blocks just like FLAT_PLAIN; only the tail block (< blocksize, at a page
> boundary since DAX requires blkszbits == PAGE_SHIFT) lives in metadata
> and cannot be mapped directly.

Thanks for the patch.

Yes, in principle, this is both possible and useful. Honestly, I've been
planning this feature for a while (see also my comment in this thread:)
https://github.com/gvisor/gvisor/pull/17772#issuecomment-6991215116

However, the issue is that the changes aren't simple enough to be
contained entirely within the EROFS codebase.

> 
> Enable S_DAX for FLAT_INLINE inodes that have at least one full data
> block, keep everything below the tail on the DAX path and handle the
> tail page separately:
> 
>  - erofs_iomap_begin(): never hand an EROFS_MAP_META (IOMAP_INLINE)
>    extent to the DAX path.
> 
>  - erofs_file_read_iter(): DAX-read up to the tail offset and copy the
>    inline tail straight from the metadata block (erofs_dax_read_inline()),
>    so read(), O_DIRECT and splice never instantiate page cache for it.
> 
>  - erofs_dax_huge_fault(): a PTE fault on the tail page maps a single
>    page cache folio via erofs_dax_tail_fault().  filemap_fault() must
>    not be used here: its mmap readahead (backward read-around, or 2 MiB
>    aligned under VM_HUGEPAGE) would insert folios at indices < tail and
>    collide with the DAX entries in i_pages, and page_cache_ra_unbounded()
>    does not skip DAX value entries.  PMD/PUD faults that overlap the tail
>    return VM_FAULT_FALLBACK; a PTE fault never does, as VM_FAULT_FALLBACK
>    is part of VM_FAULT_ERROR and would hit BUG() in mm_fault_error().
> 
>  - Inodes of other layouts keep the plain dax_iomap_rw()/dax_iomap_fault()
>    paths, and DAX inodes no longer get large folio support so that the
>    tail page is always a single order-0 folio.
> 
>  - erofs_evict_inode(): truncate the tail page before
>    dax_break_layout_final(), which only expects DAX entries in i_pages.
> 
> A file of at most one block stays entirely in the page cache (no S_DAX).

The main problem is that this approach is somewhat unclean and maybe
buggy to handle DAX page fault directly within EROFS itself.

I think what we should do are

 1) Improve fs/dax.c so that we could insert a non-DAX page/folio (and
    possibly not page cache) to the DAX mapping for tail inline mmap
    usage (but it may be necessary for buffer I/Os);

 2) adapt iomap and EROFS to use fs/dax.c new APIs.

> 
> Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> ---

...

> @@ -468,9 +530,58 @@ const struct address_space_operations erofs_aops = {
>  };
>  
>  #ifdef CONFIG_FS_DAX
> +/*
> + * Fault only the single inline tail page without invoking filemap_fault().
> + * filemap_fault() runs mmap readahead (including backward read-around and
> + * VM_HUGEPAGE 2 MiB alignment), which would insert page cache folios into
> + * indices < tail in i_mapping->i_pages, clobbering existing DAX entries or
> + * causing SIGBUS on subsequent DAX faults.
> + */
> +static vm_fault_t erofs_dax_tail_fault(struct vm_fault *vmf)
> +{
> +	struct file *file = vmf->vma->vm_file;
> +	struct address_space *mapping = file->f_mapping;
> +	struct inode *inode = mapping->host;
> +	pgoff_t index = vmf->pgoff;
> +	struct folio *folio;
> +
> +	if (unlikely(index >= DIV_ROUND_UP(i_size_read(inode), PAGE_SIZE)))
> +		return VM_FAULT_SIGBUS;
> +
> +retry:
> +	filemap_invalidate_lock_shared(mapping);
> +	folio = read_mapping_folio(mapping, index, file);

e.g. barely use this for DAX mapping is buggy if I remember correctly:
it's only for page cache; mixing them is not allowed.

Thanks,
Gao Xiang

