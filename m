Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A033F606A325
	for <linux-erofs@archiver.kernel.org>; Fri, 11 Dec 2026 16:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTE36cZP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmF3w2NsKz2yVF;
	Sat, 12 Dec 2026 03:13:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797005596;
	cv=none; b=a2XT8qVon11uuqkFfpJ5sbZooNXIf0AOsLiLXUMkWsdkfThIpOIxjsrMrz2tf3LVzFW1ED0CJx7RhMnqKLZBpRKWL65LcqKQdABmWj4rZKNM9dUS3sFS/D3LhNz0+iKrN/YfsqiFCQfnZbNfJcXjJcqroXYjYZ/SfBtRwA0r5cb8Z2z4N6L27J+B4KFq+zSfLe0OBLngxjAE2KIcphgEPuKvtM4DShER2+HobX5rINQP4jUdD12xPmRwz1m8CrwKaN1TFsKlBa7cEGvVBzh6ZKxsRbvPAnV41TAUgDRFwWmZG9AOx+p5Kctwzk/ndzvvM7NX2oqpcSpTSz8nwZIxtg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797005596; c=relaxed/relaxed;
	bh=NSH3VbVjNNXIqvI5XWOqD83nDJg9dHQsG2mDfO+iRHM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=KntljWjlgnoyQnNjCXsGs1kC+Bp7kB4wboKDbID41UZzgkgZb0s0Scc+kTl+EflCgH6cF3oPktYIeUCQMDzZV3HcLa4ZLS7by1r9kyZqUy4Eo4p6Ao8+KhmZBH/0W+upHKcpNPxxaAtfkhdEC3KZmroAbIy+9yU7BCLD/tekFXHj+BXv4Cw6VJjIE32vZJrGLcLiF4M6O1SUS3XDx2ZM7vL7W8f9aSWPPORK4btor+9C8+hiLeJtM4WyHKWCEG+4ULaO0JuAmGz2ju610Mi8zYLG3GQdF4wiUciW27XGzubRw/1KEUTqNPX+sZNquzSIw9xSLJszs4YfOzuX7+xWFA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTE36cZP; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTE36cZP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmF3v5BrZz2xGw
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:13:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A79D7411F9;
	Fri, 11 Dec 2026 16:13:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCE61F01565;
	Fri, 11 Dec 2026 16:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005593;
	bh=NSH3VbVjNNXIqvI5XWOqD83nDJg9dHQsG2mDfO+iRHM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RTE36cZPr6PdfyIk3cbGr3PpZ5KeJ1IuDIqf1c81JbhbcLLzDfak2qKcYbOUo/P0W
	 8vcMySI3vlGXfaZQSJKLhSIXKZ6doV5FIf+ykWJne9TBiR0l8Q4IYOGsvHrHJ7LLJD
	 RB+if+LWlh2QLxbmr/E+o1FMagKWuzCfNmh4nKQ7ZvHJOBKQ3qWgBd+VN5Ehq1ICM/
	 uusJwPWCqWNtNAJR1d76CDyn3x19ONI2KrB256qkYnejd1RbLnE58XfgzLO/JYdgPZ
	 DZnlCrp9dYnXfNbOgMGF0ISppMJLtMqX8gePAgx6CvrqvLDLVbLGa/STQZTAtLczwh
	 GnthalIzzuSeQ==
Date: Fri, 11 Dec 2026 08:13:04 -0800
From: Gao Xiang <xiang@kernel.org>
To: Seikh Imran <seikhimran1010@gmail.com>
Cc: linux-erofs@lists.ozlabs.org
Subject: Re: [PATCH] erofs-utils: lib: zero spare space in metadata blocks
Message-ID: <axwhEPj0hWIq2nt3@XiangdeMacBook-Pro.local>
Mail-Followup-To: Seikh Imran <seikhimran1010@gmail.com>,
	linux-erofs@lists.ozlabs.org
References: <20261211035800.82780-1-seikhimran1010@gmail.com>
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
In-Reply-To: <20261211035800.82780-1-seikhimran1010@gmail.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Seikh,

On Fri, Dec 11, 2026 at 09:28:00AM +0530, Seikh Imran wrote:
> The buffer manager writes only actual buffer contents plus the tail of
> the last block of each buffer block.  Tail zeroing was skipped whenever
> a block still contained deferred buffers, and alignment gaps between
> buffers were never written at all, so spare bytes could retain whatever
> was already on the target.  This is masked by ftruncate() on regular
> files, but block devices don't guarantee zeroes after discard.
> 
> Write alignment gaps through dedicated zero-fill buffers so they are
> covered by the normal flush path, zero the block tail even when the
> block contains deferred buffers, and explicitly zero the padding before
> compressed extent metadata.
> 
> Link: https://github.com/erofs/erofs-utils/issues/38
> Signed-off-by: Seikh Imran <seikhimran1010@gmail.com>

Can you just implement
https://github.com/erofs/erofs-utils/issues/38#issuecomment-6533677973
if you have time?

I don't want to simply fix this behavior like this, but it needs more
code changes then.

Thanks,
Gao Xiang

