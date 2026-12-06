Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5D7606A31F
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeTYj9K9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjHHm0Drkz2xGr;
	Mon, 07 Dec 2026 07:43:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796589795;
	cv=none; b=aPk++xDbcOsD5oVa8cW4KlspnL0nH2o8lPULyHLm9Lgs5ym7tXB3CpaPz9yXMEzE95ZxbkwWc1vwsqAPNVV9Z5we9/AjJgL0pCP9ti7jAgOC92y+xvX9WNW3kZU5m815i5m0PMfYhi6Z51FDTHLs4mQOfvSwfwGTRg5JAKyxS6LpVr1oukNNhNJNtSrgS95G5U6bHcOumLkX5iupWtOmfd4k2z21U+2wGM0TmL4nkiFooGlY0bJX5UzsD2uAKbMT/auO4MXNxGw/t0Xf9aKgFpFmERaYq+01FUHMqwchhsJQNrJTLDvim9i33PEChI+QF/SRn7p59As3vQrBaAeccQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796589795; c=relaxed/relaxed;
	bh=KAlJAG7BCvxpjV/JW7D7nJDB05twwmg+5cziv39JM74=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=dQm/qZpFxT72HyxwsqJjyp6fx+i8wm/HX5N1t7eay0mmSYWe8ecutVMfJSjCnmzG5weP0O4JMiEJdfZ0LTetdg2+4aN9q52iWW6LqkmogHvcqSNGGzuA3kiJ5DnqhjVb/hrGmZCtoiXgp1B+fEaABmHiiogh9/rhuFFj81ivaKYH48oxzEFVPXGZfyiHIJnHPi4jk1Sk6rZnyxoQAzHf3kfQ6G4HYhtqfj0Xcdvdcs6aNMBTxs8+wlFwQVTMe0W1qbj+syyiRMPD7mzXj8W1Z0Xkag/duIF2xNVIexQ+P94wAc1pIcXh17HfppYWHC3EYPIQzNS2i4smYmQmJxlXzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeTYj9K9; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeTYj9K9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjHHl00bjz2xDD
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 07:43:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 474A7609E1
	for <linux-erofs@lists.ozlabs.org>; Sun,  6 Dec 2026 20:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E711F0092B;
	Sun,  6 Dec 2026 20:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589792;
	bh=KAlJAG7BCvxpjV/JW7D7nJDB05twwmg+5cziv39JM74=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PeTYj9K9xqd7D7tvoIEjQzOUGMhxquXgATuxrSvXndMpoJ5oCFuJHwSKSu2vZwVZN
	 hmRvU2lHxNGcp/I5piDCXPgblnhumnYejm6jgP93JAiYt4lM4jEuBCpU2TkuGWc9oc
	 JwETuRpVz0k5W9cGUxQ/1pY9287G8tgQQXGd103DIVCjp1S9Xzsi/NcYEvVT65Ud+w
	 hOUm/Guk0FYxty8L96Mu4EBikEL3MTN6RRvELqE6QGqXAebun9t7jslwV8iG3GrucV
	 yQCZ+KxUpiTwQOVvF5AsQ9IZkIPC4DiNe6cI3dw8uLbYsKdZu2vHyfzmoh7D8i6JhN
	 1mw2KcrlKu9EQ==
Date: Sun, 6 Dec 2026 21:43:07 +0100
From: Gao Xiang <xiang@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Subject: Re: [PATCH 0/2] erofs-utils: lib: fix uncompressed tails of
 interlaced inodes
Message-ID: <axXI2zhTfPuQqLgj@XiangdeMacBook-Pro.local>
Mail-Followup-To: Christian Brauner <brauner@kernel.org>,
	linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
References: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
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
In-Reply-To: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

On Sun, Dec 06, 2026 at 07:55:31PM +0100, Christian Brauner wrote:
> With -Efragments, and without -Ededupe, compressed inodes get
> Z_EROFS_ADVISE_INTERLACED_PCLUSTER, the packed inode included. The
> packed inode can't put its own tail into a fragment though. So with
> -Eztailpacking a tail of less than a block that doesn't compress is
> inlined as is. That's a plain pcluster and it isn't interlaced. It's
> been like that since fragments were added in v1.6.
> 
> Kernel commit 862427ebb81d ("erofs: fix interlaced ztailpacking
> pclusters") says that mkfs.erofs never generates such pclusters. It
> does, and there are two bugs around them:
> 
> (1) Our reader treats the inline tail as interlaced and rotates it. The
>     files whose fragments sit in the tail come back wrong and we can
>     read past the end of the input buffer. That hits fsck.erofs
>     --extract, dump.erofs --cat and erofsfuse. Kernels without
>     862427ebb81d misread such images the same way. The first patch
>     ports the kernel fix and refuses interlaced input that isn't
>     exactly one block.
> 
> (2) If the tail doesn't fit into the rest of the block where the
>     inode's metadata ends, mkfs.erofs drops the inline pcluster and
>     writes the tail as is into a block of its own. That's no longer
>     inline, so every reader, the fixed ones included, treats it as
>     interlaced and rotates it. The second patch stops inlining
>     uncompressed tails of inodes with interlaced pclusters.
> 
> I could've kept inlining the tail where it fits, since 862427ebb81d
> reads it correctly and it went to stable down to 6.1, which is where
> interlaced pclusters came in. But a kernel that hasn't been updated
> still misreads it. So I'd rather spend a block on the packed inode and
> build images that read back correctly everywhere. Images only change
> with -Efragments,ztailpacking, and only where a tail doesn't compress.
> 
> Images that already have the second layout can't be fixed on the read
> side. Nothing tells such a tail apart from a properly interlaced
> pcluster, so they have to be rebuilt.
> 
> The reproducers are in the commit messages. I also built images of a
> few trees with mkfs.erofs before the series, after the first patch and
> after the second, and extracted every image with each of the three
> fsck.erofs builds: lz4hc, zstd, lzma, -C65536, dedupe, 48bit, -b1024
> and --workers=1. Every image the new mkfs.erofs builds reads back
> correctly with all three. Of 24 images with a big packed inode, the old
> reader gets 20 of the old mkfs.erofs's images wrong. With the first
> patch it's 11, and those are the second layout. valgrind shows
> invalid reads in z_erofs_decompress() with the old reader and none with
> the new one.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Thanks for catching it, yeah, that is unfortunately, I thought
interlaced uncompressed data shouldn't be applied to inline data since
it's nonsense but that is lack of such edge case tests (LLM can
help this more.)

I'm fine with your policy proposed here (but maybe many years later
we could revisit 2) again), thanks again.

I wish I spend more time at Christmas to arrange the pending tests
to monitor these.

Thanks,
Gao Xiang

