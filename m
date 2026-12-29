Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB31606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 03:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dnj7tBG0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyzb90dtDz30VT;
	Tue, 29 Dec 2026 14:44:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798515845;
	cv=none; b=Ph1NKN2BouC1/6YCcH8peCRDDK6ysn4J7i/JlpSvxQ8jtg/REefEMAU0m7ve4meoNjefqQxqlEbr7KoGhKcYxuSFSfV2g3baDb+b9vKJpY9CnC9OFNvcBkcu+HsXjwr+kHmYe+0CoT4aj6zcRshKkWfaVJI4tsoLWgLG6lsSPbsb3Hv0Owyi/9PurwVZ7a6RZaV/G0SfdCxTiaGiPYTDzmIcozah+ADdS4YqsJBoyTfjeIkA5F2/iCNyTF7F9xsrdnFNLI0rHeSzVP6nk+1KRoRH6kpkICk9RYcpfLPKikFHHmJa4Gyx01IQOS9QA1aUmTD1yNFCB+m7E5zxozXsUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798515845; c=relaxed/relaxed;
	bh=wGotkJ+dgel85caV+gAYefE1LT5RFKjMgKsGpMRuymo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=J8omQf3hE4k6Szyt0jNtEqMKosxrcGNoGrEAC6RVWCY7jkRmtKd43j238AJj9mPQMX9EeqNw9xyUApPVeCb13l8obCbCPzlGjTa7kj4cXXk4TYkoeS3ldYtt8yhHS+5ce3znCw7E98FcnynnnhJGvtT29meuvtpIrYV4kIlrNUCvUgLS4u7QdF7KffXH9omcsVO7Q7+m41nYw757hX9qz8gX4JdAKkD2tbQeyXjEMJnk+xYveYcJrGGPEaxFA8DYrS2/KUVxLpy8xzKhLeAiBkyHQSC2d8M5wp0vj7GdesMIkARs1gML6hPtdLr9QM9fTWLZbpz1V98qYqefrS6yEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dnj7tBG0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dnj7tBG0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyzb64g11z2yPq
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 14:44:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 696DB601D7;
	Tue, 29 Dec 2026 03:43:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ECD61F000D9;
	Tue, 29 Dec 2026 03:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515839;
	bh=wGotkJ+dgel85caV+gAYefE1LT5RFKjMgKsGpMRuymo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dnj7tBG0pJ2bbXnxHOZFEjk1KA0nsh3ZblNn1LzHZYcja1C7p4j6Lw0NOT9VAISbZ
	 cBcZH4iHp2g9Q0ZPam/tgmpCqpzYUSvM0iOu6rnbp4Ve1uPvT6+nssphK/qVmt/lwA
	 SstrrgVBq/doUbZxx5UN+9dIEpURxT0mKo1qNPJyAem1V9dqJPyVNmztIWVdLPVSlG
	 eGEax9BDGV1KcojK2JpzJLTBzOUX5Dz9BXgxzQfzgHN7IdOr7FNEx67MUR3nuTFQy2
	 TzuSyDgPFgaOm2JIACBfv7VVRQzaVGWj8jvgCqXkYlxSudKGxXh+PDSjF5Xjgf/jnn
	 LzB4LDBTt3Z5w==
Date: Tue, 29 Dec 2026 04:43:54 +0100
From: Gao Xiang <xiang@kernel.org>
To: Mikhail Malyshev <mike.malyshev@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
Subject: Re: [PATCH 04/16] erofs-utils: lib: release a non-directory job on
 every error path
Message-ID: <azMsegRI2v6Jxu1J@MacBookPro.fritz.box>
Mail-Followup-To: Mikhail Malyshev <mike.malyshev@gmail.com>,
	Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
References: <20261204083218.1068082-1-mike.malyshev@gmail.com>
 <20261204083218.1068082-5-mike.malyshev@gmail.com>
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
In-Reply-To: <20261204083218.1068082-5-mike.malyshev@gmail.com>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mikhail,

On Fri, Dec 04, 2026 at 08:32:06AM +0000, Mikhail Malyshev wrote:
> A non-directory job holds the source file opened for it, the inode's
> spooled data, and, for a compressed file, its compression context,
> whose segments may still be compressing on the workers.  Only
> erofs_mkfs_job_write_file() released them, and not the context when
> its first lseek() fails.  The other ways a job can end leak them:
> 
>  - erofs_mkfs_handle_nondirectory() returns when
>    erofs_prepare_xattr_ibody() fails, before the data is written;
>  - erofs_mkfs_begin_nondirectory() returns without closing the source
>    when erofs_begin_compressed_file() fails;
>  - erofs_mkfs_go() returns -ECHILD and forgets the job when the job
>    worker has exited and the queue is full.
> 
> A context of its own then stays allocated, with its segments still
> compressing on the workers from a source that may be closed; the
> shared context (without compression workers, or with -Eall-fragments)
> stays held, as it does when erofs_begin_compressed_file() fails on it.
> erofs_mkfs_build_special_from_fd(), which builds the packed and
> metabox inodes, also leaks its inode on its errors.
> 
> Release what a job holds in one place, erofs_mkfs_ndir_release(), on
> every path, and let erofs_mkfs_go() own the job even when it cannot
> queue it.  A new helper, erofs_abort_compressed_file(), drops a
> compression context whose data will not be written: it waits for the
> segments of a context of its own, frees what they produced and the
> context, or releases the shared context, marked as failed, as
> erofs_write_compressed_file() does on errors.
> erofs_begin_compressed_file() uses it on its errors too, and
> erofs_mkfs_build_special_from_fd() puts its inode on its errors.
> 
> Fixes: 9fa9b017f773 ("erofs-utils: mkfs: support fragments")
> Fixes: dafce405358a ("erofs-utils: lib: introduce non-directory jobitem context")
> Fixes: 93badc027964 ("erofs-utils: mkfs: handle early exit of the dfops worker")
> Fixes: edd57fffa738 ("erofs-utils: lib: delay erofs_prepare_xattr_ibody()")
> Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>

Thanks for your patches and sorry for late reply..

I applied some of your patches with refinements.

But take this patch for example:
 - First the commit message is too long, it simply indicates it's
   LLM-assisted, and hard to catch the main points (For many details,
   it can just look into the code directly.)

   I guess it'd be better to have a prompt like "following erofs-utils
   commit message style";

 - "Assisted-by:" tag is missing, I hope some disclosure about this if
   possible.

> ---
>  lib/compress.c          |  61 +++++++++++++++++++---
>  lib/inode.c             | 112 +++++++++++++++++++++++++++-------------

Take it as an example, I think this patches should be split into two
patches at least: since it seems the one in lib/compress.c and the other
in lib/inode.c is different.

Anyway, the failure path is not currently prioritized on my side since
liberofs is not a public library for now; I will apply the patches I
picked first, and if you have more time, I hope the remaining ones
could be polished a bit if possible.

Thanks,
Gao Xiang

