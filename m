Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26139606A31D
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 20:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBgduuse
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpB5P5yCtz30FB;
	Tue, 15 Dec 2026 07:06:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797278777;
	cv=none; b=JseaZaJp+pwHt0907dBqwasVLbODdUe6YW1kmDGBYbIsEI/MYHYyI8QS9xwkiIdvF4+O038khIalCVx8voxkrShR0Ci5CcsyrmU5FD9b+osy5Uw7RThya7SKVIGlwioxcID0S1DTFVEe11wLBcRR0bH2HKJYo5/eJUc/rukccPfiR1LRvvDtavWnIQS569M/NtQxmbycs16XPSu2fTs6Yv9KFxFjuwu5fmMHfOq4/YJiaevk/prfB/2Qp1auW/L/vrxq/4PFGKYtZjbFs9doE58qIo4qp8UR3kFX52/w0NYdbf12fXxH51oi6AdzEnpF9ZNg/YI9fOveMqAuT+NxFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797278777; c=relaxed/relaxed;
	bh=LqTXitEG7Hw95A74YMe70ehBE20CQuJfNiMjEymAXyI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BkqdJSG9jCBS//SDc18fdaa+nKVyIXATlXXOHxu+SG/+rI1XoAJ3F2kw/HYNoA7W4911+b0EHu5wT9ZkishMN2oxxIVpspyn3gGdM3bKUu6K7jkSF3kcrCGUWoPKKnGOhrXw9S/bVsx2dKySGf6cEn4Q8Hvpgi/nU7WLH/6VSY4b5AsXYTq5gCXs741Xumd7C17xzuzMfthQ+J96r5JawgGVaubklRc4EC+AjC6hJ/lSUg+kR+eiLi5Pw8u7DGOvktEe6oHaY/rox/wOiJWuG8Etvj4NnWF84vVOaMMvb0FWKtiOiE7Q2BsGRMt8g7Yf3utvtgv5D0pe0WD9ng/y0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBgduuse; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBgduuse;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpB5P1Q0qz30C9
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 07:06:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9161A61F26;
	Mon, 14 Dec 2026 20:06:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB1D1F01564;
	Mon, 14 Dec 2026 20:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278774;
	bh=LqTXitEG7Hw95A74YMe70ehBE20CQuJfNiMjEymAXyI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TBgduuseLbCiuKzWTR3v60BpswS8t3A8eMetbC032Dsp4KIzH6IrPfbBkw94d02CU
	 acXu1zC6YwiK6NRf8shGnvAdKruMiYVmcn+JHt036KaxNcW9bvxLHqr0cg/Gwv3qGe
	 Sq0KNUKAYxSBxdt/aiyb41lmUJj4mvJjiv3uSR3HldSayPVgmGd3hXOPBMFarT6emc
	 w6eoucz2fyG+4iMV9HzvzxF/yHunOHh706uh2yb/U/etpkyq+X+hGI+74UxgQbyken
	 OPUYmLkKl4WxKfFkjYtu7Olc1D2wzPz/DLzyNHq9pgKX46nLT0VaV9JdZstl0x8RKL
	 sn9lTJtXk7jTw==
Date: Mon, 14 Dec 2026 21:06:08 +0100
From: Gao Xiang <xiang@kernel.org>
To: bingying lan <lanbingying.lby@linux.alibaba.com>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: Re: [PATCH] erofs-utils: mkfs: support -E nodiscard
Message-ID: <ayBMMEarvOABGCp2@MacBookPro.fritz.box>
Mail-Followup-To: bingying lan <lanbingying.lby@linux.alibaba.com>,
	linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
References: <20261214095437.1478642-1-lanbingying.lby@linux.alibaba.com>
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
In-Reply-To: <20261214095437.1478642-1-lanbingying.lby@linux.alibaba.com>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi bingying,

On Mon, Dec 14, 2026 at 05:54:37PM +0800, bingying lan wrote:
> When creating a filesystem on a block device, mkfs.erofs first issues
> BLKDISCARD for the entire device.  Some thin-provisioned storage
> backends translate discard into a zero-range operation that allocates
> space for holes.  This can exhaust the backing store even when the
> EROFS image is small.
> 
> Add -E nodiscard to skip the initial discard.  Keep the default

Could we just add --no-discard instead?

-E is related to EROFS features or configurations, no-discard is not
like this.

Thanks,
Gao Xiang


> behavior unchanged.  Regular files and incremental builds are
> unaffected.
> 
> Signed-off-by: bingying lan <lanbingying.lby@linux.alibaba.com>

