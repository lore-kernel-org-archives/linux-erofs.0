Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363DE606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 11:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUiY0BFR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfb386RgHz2xQK;
	Wed, 02 Dec 2026 22:23:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796210580;
	cv=none; b=fgyqDni5yOpQK+o+UygVnkju2pH+dW3fmMvLCoRzLG8u+StbrTUX+x4hruRoyf9JYhA/Hz0eyxSwsuKVBVqaWf+OiybExmbD2djrqOoWbZIrSY+7UBxDei0tP6pA7l3nmK/Dx3ZXXZEMu8/CZpnLEvw69S8m+DYatvB5hG6H1nN2XXjnrIdqyOKSPfoO6XM+YfDO74FTrjHPMwC5jOyAkiw/FRLolB6dENP7GZIonBHXABUEtrPk2oRjvbC213Txfx+R92kTy8/QeWf1E47twR5X4VN4Z81r27YimGDOtps+onBM+D4mEAXEqvFn7cak5f41JIvvn+dFEZKifTasEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796210580; c=relaxed/relaxed;
	bh=63zMgd9OraqP8lzc4nZzncNo1IZkZvHZlNoxC1Wgh94=;
	h=Message-ID:Date:MIME-Version:Cc:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=hHgjb4VMBJk5C6qNxSdFEYjtZfGzFlw8wVqmrxSr2Xzi+g3mx/bCPT8bG4iKfGpdmPFwsMOVGXVUBu8DKCQsKZUcoU5f1km1CEbMhxaadLY+9S3XqM+1iDOsGnhQEnrdo0xkNqz7+9holmS0V6GgUfchmCtVzixf1Ix23EhEMdZUWa26I1bci8ujuZzK6sRKs0uDr34CShBzV5m2g7KDmDf3x19nf+x5mYYoNMs0vWr2QgMxJJTakGcCae+Ohp28QNn+dhAiqkXM7kCoe+3FRSPISr+c6nBRl5er/PMnG8kB2g0fhX98z5T19iUh4QxlcuEp1DI1dXRenKhaTN+rrw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUiY0BFR; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUiY0BFR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfb382Zqkz2xNC
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 22:23:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D55B143D0A;
	Wed,  2 Dec 2026 11:22:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2031F000C1;
	Wed,  2 Dec 2026 11:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210578;
	bh=63zMgd9OraqP8lzc4nZzncNo1IZkZvHZlNoxC1Wgh94=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=PUiY0BFRBvziXH1F62qfhUnUy60YPXEzcmRNAUSf2B1B33vmULx4u08qnK28ruJk6
	 d+wm9YsOvATEfqbyktd8Pupi2lUxHLoBBXZQClwbIknXt0mUbU822bx0nGoXG5JgMI
	 HYkZMjhd0X1KVBYe4DKUUAc3YS1NCLVa3qZeCFCf8NjlIpJ6w/W5exlClvomnlgb40
	 NG/5Xa1i3a2CNwMqeg3DesRFlqjMMtx/5c72yD/08vWMnr7FqfMv0B9P2A4IRDdFKs
	 Uazmw9F6t9oEAw24oJCgKmM+NkDTFMgoS6b52rhKvS9AVkDbGZ32yuzRq0BLYUdlmW
	 2n+QHZICdWqrg==
Message-ID: <1c83f2c3-5cc8-42c7-abdf-7e8b3d79ec05@kernel.org>
Date: Wed, 2 Dec 2026 19:22:55 +0800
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
Cc: chao@kernel.org, niuzhiguo84@gmail.com, ke.wang@unisoc.com,
 zbestahu@gmail.com, jefflexu@163.com, dhavale@google.com,
 hongbohbli@tencent.com, guochunhai@vivo.com, linux-erofs@lists.ozlabs.org
Subject: Re: [PATCH v2] erofs: print error code in erofs_err() of
 erofs_readdir
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, xiang@kernel.org
References: <20261201015307.1883761-1-zhiguo.niu@unisoc.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261201015307.1883761-1-zhiguo.niu@unisoc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 09:53, Zhiguo Niu wrote:
> Under system stress tests, the following log frequently shows up:
> erofs: (device dm-8): erofs_readdir: failed to readdir of logical
> block 0 of nid 124
> 
> Without the err value, it is hard to tell whether the failure was
> caused by an interrupted read (e.g. -EINTR) or a real I/O problem.
> Print the error code so that we can get more clues to the problem.
> 
> Also fix the similar codes in other erofs_err() call sites where a
> real error code is available but not printed:
> - erofs_read_superblock: "cannot read erofs superblock"
> - z_erofs_init_pcpu_workers: per-cpu workers allocation and CPU
>   hotplug init
> - z_erofs_readahead: "readahead error at folio ... @ nid ..."
> 
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,

