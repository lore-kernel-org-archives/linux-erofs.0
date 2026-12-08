Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25DC606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 15:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag5m9DXY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkNBB39mJz2ySW;
	Wed, 09 Dec 2026 02:27:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796743634;
	cv=none; b=YFjmK28GXonwnth/lfxLA9EEMmoFgotbvJyUfFWtAAoX+klUzP1wuSc6iS47F4q7hKiaLOTqnNchYpA+CM/fulcuo1mT/SYM/630mprCJyzrJI0kMkxgVGoYbCCfTwqtJJZtzXmyZ6b6oFjsGMoSIIPNNCmfmlki/CKRVlkWi0n0PjGxYdbD3eT4eWsCZykDsPgSQnZ0TAyDhvZCU/p5aB5OcumlYF0MpfWPOu8orrInrGUFaZd/7N3cyh61+aHPK3VRrqvzjnXVDRhg45GUS7muk+nay4ZkZhu1x6z1RakG/OGisRCzmlzgsnl7WQ/NcDAp+0pCvFHejX0QdaUHyg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796743634; c=relaxed/relaxed;
	bh=iX5KYQzyScIK5zbQrCL4+0pPMGGr236VNAKgRqhV9HY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RsjvYW3dVGcx89amakkwmTtGo8094lz8XD1FSvFl+ruY+WU6NLNwghHRUvxWypRJPXtw/ADqCrDCQWURr9O+tjPPSc8RAmEznk6knn78T0rGktegUGD+q8pS6/th4WAAQNbN20s84acIFSSM71aZAx0qZZJzv+mIEHvyo8NZiMxd35iRRxMsCrzb6KY+Cvz+VWHooQKhavtAKzahzMhr7yNClE1bIQ4bCDfwqXWW/5GysXFRL6YjeH2AkE+eMsCEbxh6DSC3HcjYmOSYv1kmCo+w7+VOsIjqkLnY/XPhBTXsQSjYRP/u2/fYuq4AizAAOeDjin+j2u+/DyoeXurHWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag5m9DXY; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag5m9DXY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkNB96JvZz2ySH
	for <linux-erofs@lists.ozlabs.org>; Wed, 09 Dec 2026 02:27:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFEED61F88;
	Tue,  8 Dec 2026 15:27:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B5A1F0092B;
	Tue,  8 Dec 2026 15:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743631;
	bh=iX5KYQzyScIK5zbQrCL4+0pPMGGr236VNAKgRqhV9HY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ag5m9DXYC9iVdZhii7EfOu4UoRDHyKBpStBwuomSVoCe0blfqnRv5CorHnT4ekGKM
	 7cAsHD1/vSrsaRNnbO5LKBED+0fPB2HTk/1HfuPp3YqhknzPK2IlYnfCUUu0pJ5Htf
	 YQ/CQPn84gNA2Hx/mr7Mh2YWIfTicCaO79xmR1AhtS5NJhjoPRkwqT30Lq2b6Dl3mS
	 DAXtSEjHMkOpsBetP6559YLEKcFKak1qeQiMiKNF5FCqwHunY6MuXEH0C+wyS2qm0a
	 SO/nLORl7dnTTIcycMCkEzAVetem6MJb2fG969ZtNZp06IEOdCANQTv9vDgl4psm9/
	 9TaUSU2twJjuw==
Date: Tue, 8 Dec 2026 16:26:51 +0100
From: Gao Xiang <xiang@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>,
	Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>,
	Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>,
	Lennart Poettering <lennart@poettering.net>,
	Chengyu Zhu <hudson@cyzhu.com>
Subject: Re: [PATCH 02/10] erofs-utils: lib: refuse xattrs that
 i_xattr_icount can't describe
Message-ID: <axghu1MvClLiV6sz@XiangdeMacBook-Pro.local>
Mail-Followup-To: Christian Brauner <brauner@kernel.org>,
	linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>,
	Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>,
	Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>,
	Lennart Poettering <lennart@poettering.net>,
	Chengyu Zhu <hudson@cyzhu.com>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
 <20261207-uapi16-manifest-v1-2-736f6e802064@kernel.org>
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
In-Reply-To: <20261207-uapi16-manifest-v1-2-736f6e802064@kernel.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:20:40PM +0100, Christian Brauner wrote:
> i_xattr_icount has 16 bits, so the largest xattr ibody it can describe
> has 12 + 4 * 65534 = 262148 bytes. erofs_prepare_xattr_ibody() never
> checks for that, and past it the count gets truncated when
> erofs_iflush() stores it.
> 
> Five user xattrs of 60000 bytes do that. For a tarball that carries them
> mkfs.erofs --tar=f exits 0, but fsck.erofs reports "xattr entry beyond
> xattr_isize", getxattr() on a mount fails with EUCLEAN, and reading the
> file either fails with EUCLEAN as well or returns the bytes of the
> xattrs.
> 
> Refuse such an ibody instead of writing an image that can't be read
> back.

Larger xattrs or -ENOSPC (duo to out of space of inline xattrs)
can be kept as EROFS shared xattrs instead, yeah, we could make it
as a follow-up.

Thanks,
Gao Xiang

> 
> Fixes: 47d6895a5ff9 ("erofs-utils: introduce inline xattr support")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

