Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60771606A31F
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 20:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVwYhjD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjH333kdcz2xGr;
	Mon, 07 Dec 2026 07:32:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796589135;
	cv=none; b=iZyOlUEVDtRIwWKiUAhsWvlRLkRu/NtzyCy14YITfeKgAbzZozw6omV60t/uxVm4p72nTcvxDwEaVoFaXwrQ69OatBpZRnc1oTHej4gYwUzcVMyIePtUCAfXHXjllWa0jew+iIwEl1CW7Ag+/dlvdRuUFLBNGAbgRwEUAm5F8JwrEP3RE8Xty9DmhsxlEIFLnKIS/qJ80AV7pjqLy4534UXxaLQl+a1O/67HrrUcQf3wEHGbE3dy5gmhdlsYMiqXc+ycOhc1x9yNJxGooHXRaHK0xt62g8ICSZL4CM2RWiU4a/BQXWrUzpk7jyrh3bdg7LsicXv5axMj3DvueflH9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796589135; c=relaxed/relaxed;
	bh=GBX+2LYBgZdgfLGEFxpZjqCJ0gsw64/+z9nqf2XzNEg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=LNzzC3CgXfaycVVfPpl6iVeWGGUu+suuy/UCfSvvzyvGy3gVfnv/XwZb6T0Eu642ehed5FEpwpTW3DJeISwu78TEYqe7/ubaP+vlq1E9vYxv/Qu9VpvwJCpk0BO7ICICqRQA+CBeJrWFfIbFkIAhhmqRUkD+1YFW+knPhAGcCHLNnuqACbQ6cEa5d1JXcSw36XIrUmRN76m6eWnBgb0MvXb+bBTAc5fH/ejQjRN5NwzJkRW7FWFi8AaARkZjRLVfIUgdkiIR3GJuKMXpO1ak7dq3hYl4HAxsr1bx3U5f8+TMCYW4GKSYpxLqcNetgA3+DoMtOxqxEONS3tthz3eNSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVwYhjD; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuVwYhjD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjH32432Cz2xDD
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 07:32:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A50A600EE;
	Sun,  6 Dec 2026 20:32:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5700E1F0092B;
	Sun,  6 Dec 2026 20:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589131;
	bh=GBX+2LYBgZdgfLGEFxpZjqCJ0gsw64/+z9nqf2XzNEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZuVwYhjDkJr1tr4qZ5/+sO0azJfsIOhxlH6ICCp6rSwAt0O3lVNFPUV+9jNjVgIeD
	 Mzdw6buwGB0kMsUx3XnB+nwuvI2nSbxXZObWZMuSMlE41RwKgqyiYz9EHQqBLAV785
	 ALevGZtfS2+04LyIrmaSRxdeaNdsMV6Rk84nq1nXs6QWr06WiPn5/wPeZA/rneqV/1
	 n/AUr/bojhGot3FBlfhv1oYaKwDbpq+oW6RZ3ANxPXCylBuoY7DeBUrhZUGdDrVPGC
	 URvOjRwB++xiq3+Qu26wQTj3sDKzlxePgXxi5tgqvJil9PaBqJV9eoJUCIMWhbOKh2
	 bcvSjSXZjuXmA==
Date: Sun, 6 Dec 2026 21:32:06 +0100
From: Gao Xiang <xiang@kernel.org>
To: Mikhail Malyshev <mike.malyshev@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
Subject: Re: [PATCH 3/5] erofs-utils: lib: tar: fix xz decoding of short reads
Message-ID: <axXGRsdAd3wJGYMg@XiangdeMacBook-Pro.local>
Mail-Followup-To: Mikhail Malyshev <mike.malyshev@gmail.com>,
	Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
References: <20261204083207.1068016-1-mike.malyshev@gmail.com>
 <20261204083207.1068016-4-mike.malyshev@gmail.com>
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
In-Reply-To: <20261204083207.1068016-4-mike.malyshev@gmail.com>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mikhail,

On Fri, Dec 04, 2026 at 08:32:05AM +0000, Mikhail Malyshev wrote:
> erofs_iostream_read() decodes xz input with one lzma_code() call per
> refill, and takes a short read() of the compressed input for its end:
> 
>  - It passes LZMA_FINISH for that call, and LZMA_RUN again on the next
>    one while input is left.  liblzma requires the action to stay
>    LZMA_FINISH once given and fails with LZMA_PROG_ERROR, reported as
>    -EIO.  A regular file hits this at its last read() whenever the data
>    decoded after it exceeds the free part of the 32 KiB buffer, which is
>    almost any real archive.  A pipe hits it at any short read.
> 
>  - One lzma_code() call may decode less than asked for, or nothing at
>    all, once the input it has is used up.  The tar parser takes a short
>    header read for a failure ("failed to read header block @ 0"), and a
>    data read of 0 bytes for an I/O error, so a pipe that delivers the
>    stream in small pieces fails as well.
> 
> Even the few hundred bytes of xz of a tar of one 1 MiB file of zeros
> fail with "Input/output error":
> 
>   mkdir dir && head -c 1M /dev/zero >dir/zeros
>   tar cf - dir | xz >dir.tar.xz
>   mkfs.erofs --tar=f --unxz dir.erofs dir.tar.xz
> 
> Treat only a read of 0 as the end of the input and keep passing
> LZMA_FINISH from then on, and decode until the buffer is full or the
> stream ends, as erofs_io_read() and gzread() do for the other input
> types.  A failed read() of the input is logged.
> 
> While here, free the decoder state when lzma_auto_decoder() fails in
> erofs_iostream_open(), and return -ENOMEM for a memory error.
> 
> Fixes: 0266f3a45cc5 ("erofs-utils: support xz/lzma/lzip streams for tarerofs")
> Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>

I'm somewhat busy these days, LLM gave me the following comment
and it sounds sensible:

<quote>
The short-read fix makes sense, but filling the entire output buffer can
block even after enough data has been decoded for the caller.
I tested a complete small .tar.xz sent through a pipe while keeping the
write end open. Before this patch, mkfs.erofs finishes successfully.
With this patch, it waits until the writer closes the pipe because the
decoded archive is smaller than the 32 KiB buffer.
Could the loop stop once the buffered output satisfies bytes, while
still retrying when lzma_code() produces too little output? I tried
that locally, and both the large xz archive and one-byte-at-a-time input
cases still passed.
</quote>

Thanks,
Gao Xiang

