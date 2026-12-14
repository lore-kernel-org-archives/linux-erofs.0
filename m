Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2084E606A31D
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 11:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mckr1opk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnz1T5CYqz2xqL;
	Mon, 14 Dec 2026 22:47:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797248829;
	cv=none; b=YkUFn1jFPEr6SeX8dAbuJ3AWeWOqb8qP8PaV9nJrcopmUWnxADXQh9WN08+XBk0T9cUHJCvf6ntdwfc2wQYrRFgu2z3Lob0EbFQ8JmZE0egrxh1lfoheiRJCrGHcg5yECJeMnYfq+XMdIRiDuUqY+ODRICtpCaxnazLeLUBNAzUTXZAmrUQEhIIBEKocn6UfKXdFx/hmHfnZBknCVu1QYMFtCTFmK/S8uhOKZgerxSr5CE99VphU3KBXQQ04Im8SNbz38s4F03ZG6ufsxmtM2mfwik5R7VaeksIz5SNfpXI0ua8FX9og0ydV27NIorEX6TD8YoOLElKpvPoIp92P0g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797248829; c=relaxed/relaxed;
	bh=tPCKh1f1BB2fovxJYBF1RgaphgDkrZz5HsEjIXhkOOg=;
	h=Message-ID:Date:MIME-Version:Cc:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=nRIKSo3essOj4lXjcdBRvHoKhvA9oWllKG0zoPfmripMeNwjT5SJZIfE7m/ChHRkzZ11jy+x0WMyeffAkxqU/6IMXztyLjCMl1D96h2NrrwXqTwP0aRf0wi+wkp+W+aKFp1ZIOx7t1slDuDg7ZyJGuD1n/XMTJRE7E5iyFQJWasn5rajZro1t1+rNL3vII1vqrencafNseRMo3IM4FSTze+kIFeQHLDuCIlMhTdW8YqmpLMTqfDU5gAXHoHz2GjgWxsrjzBmBv1vO1JXp51BJxvJ3S4aF48aj/a2Aft6MolsK9yNpHTbetHw2AdFlfZC3oS2G6gJ5/5vtjgIeBLfVQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mckr1opk; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mckr1opk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnz1T0q2xz2xpt
	for <linux-erofs@lists.ozlabs.org>; Mon, 14 Dec 2026 22:47:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C1ED43C41;
	Mon, 14 Dec 2026 11:47:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2701F00936;
	Mon, 14 Dec 2026 11:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248826;
	bh=tPCKh1f1BB2fovxJYBF1RgaphgDkrZz5HsEjIXhkOOg=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Mckr1opkgDVxuYykjxVDYdyOARzRDfSXFVe65lGvi9MeSy+tt3zx0NTHFfpdoePHs
	 qruwBghA/juXGvPlKyvucG8q50WH3JBe5o+9WSTDn4vFW8QlEUVD2F58Ls8FyJT4L9
	 pMJjBdcXb2QUZcfTbEqGQOMH15qVIh/SsGaLilT+WETloj+Nghz0nLmuodXQG64yCJ
	 MthEpvIaykS3TB75UjrKDyHt4p1T4Fo3njDHJxsB9PfcMPWeKQRSHdGZ15L+AiqbPN
	 GxAx/IFUUgWOislNVAlNCe3ResZYR6stdjCA+f82f2LbHkVMmiM/KOzVnqVmSgioNs
	 j4WtkaxbT2WtQ==
Message-ID: <d873d66f-702d-4f3a-bc46-db3cacb6bfe5@kernel.org>
Date: Mon, 14 Dec 2026 19:47:03 +0800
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
Cc: chao@kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] erofs: update module description and authorship
To: Gao Xiang <xiang.gao@docker.com>, linux-erofs@lists.ozlabs.org
References: <20261213152030.11475-1-xiang.gao@docker.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261213152030.11475-1-xiang.gao@docker.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 23:20, Gao Xiang wrote:
> Use the formal filesystem name in the module description. Credit
> the EROFS Development Team to reflect that the global open source
> community now leads EROFS development.
> 
> Cc: Chao Yu <chao@kernel.org>
> Signed-off-by: Gao Xiang <xiang.gao@docker.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,

