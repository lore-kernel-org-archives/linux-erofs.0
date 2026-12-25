Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFC0606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 25 Dec 2026 07:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HbtlTsdm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwd8F6mMGz2yR1;
	Fri, 25 Dec 2026 18:46:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184765;
	cv=none; b=Y8sbYqf7B8bEeNQqZlrxUToRk8Kz/SNDFi5HbP3IUMpuvU6zpHezHNGQDbp3s+iGU9g0dfPDnt1oiOXFY7UYJvtfUk8TBywMm5JvExzT7aZuVeZ8c9RlEDTgb4XTle4brPurMC2BND65PW0OzWQm2zy73afGnODo4RlHZW1X9JCUOHLNtSE8xnM22BVQI2xnSOsJl9vzARDFNmJZoTD8SNqSgRRY4sJtK7va/uj6iNCrrTQqw8N6u93RIi9rwMUtsrN1ZLtWnVGRk/GFfCpxcUFWpMWVM9GbCEFZN6YQXKyd8FZF//Yp0Kr7lJzIaVuQYr+31+enkSI17uTF0G/gcg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184765; c=relaxed/relaxed;
	bh=VRYH1HqPJ9gqOzCk/q06qP5tHePCa8wTJX2G2pO+R2s=;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:Content-Type; b=M+qJI6BE6zWYT3xtOGaxIV4xh78RZJdRDEbZBUv36ioacFgT/Pla/7ft7P4PMINzw/L4MiJ1bIIJS2ZomDOv88lwDo1uYzSwWcy1KLPbF9fK2Q0uEa0wC1/VLNAiK7izI5i7dFn2INTkvjZp/L7vA3cZaqU6TBFJZcUqZvOkfA/JQty265h/3wiJe8XEiXy00pmvOZ8VfvtE8iz+JAH2DnbXp/aJJ8ZDLiF4CRa7N2aw2412mMeYUI2Vy+8CDjL1hPtlThcIAKHFzzxIu+KjV7+qyhrezkDqybl2JGyoqyN9wxxgzvFSN3JN3zdNMPZnQyE+jhPxAAcq6/BxPilb1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=posteo.de; dkim=pass (2048-bit key; secure) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HbtlTsdm; dkim-atps=neutral; spf=pass (client-ip=185.67.36.65; helo=mout01.posteo.de; envelope-from=telans@posteo.de; receiver=lists.ozlabs.org) smtp.mailfrom=posteo.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HbtlTsdm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=posteo.de (client-ip=185.67.36.65; helo=mout01.posteo.de; envelope-from=telans@posteo.de; receiver=lists.ozlabs.org)
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwd8B42pzz2yQn
	for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 18:46:00 +1100 (AEDT)
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 3E28E240028
	for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 08:45:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798184753;
	bh=VRYH1HqPJ9gqOzCk/q06qP5tHePCa8wTJX2G2pO+R2s=;
	h=MIME-Version:Date:From:To:Cc:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:From;
	b=HbtlTsdmKk9OVthNVp9EK3seLMnJMdPK0DVyr+jJUfcTc23cyOaBtVyGe9qLfiD2q
	 Az9troWSXeq7fn0Hym4TtTiTjtsLLGRVRgQQsba8c44QXzarUC2QBbTcZlq6rl/f62
	 sBeCFESkTXVLdQqqJYUXHSfNnv+o28KmUpU/mLV0aSJWlotCWmUNqwJv1rMvhMR6/8
	 E1oU62WtnvLD0lTi0UtgThq4A+pYXHMQUsfLy9GrhFSbBkq5VAgkT2QGmO7bJ6JMBq
	 C1NWZRmSu212NHrSAVbE6wlCfpQLVmwr6BLxffpb2XI1kouXAmfmjgytjYeUdgm8+P
	 rL9cxtNHzEHvg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jwd7z54QKz6v0b;
	Fri, 25 Dec 2026 08:45:51 +0100 (CET)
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
Date: Fri, 25 Dec 2026 07:45:52 +0000
From: telans@posteo.de
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org, Chao Yu <chao@kernel.org>, Yue Hu
 <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale
 <dhavale@google.com>, Hongbo Li <hongbohbli@tencent.com>, Chunhai Guo
 <guochunhai@vivo.com>, Sarthak Kukreti <sarthakkukreti@google.com>
Subject: Re: [PATCH] erofs: fix interlaced pclusters shared at different
 in-block offsets
In-Reply-To: <ay2QeziGi4z8H3EP@MacBookPro.fritz.box>
References: <20261224122954.2736539-1-telans@posteo.de>
 <ay2QeziGi4z8H3EP@MacBookPro.fritz.box>
Message-ID: <8bb798291ffcc1474618f4f637070948@posteo.net>
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 24.12.2026 22:36, Gao Xiang wrote:
> Sorry, while this may be supported on disk in principle, the runtime
> (the kernel implementation) should never support it.
> 
> I think this should be addressed in erofs-utils instead first (denying
> such sharing).
> 
> The kernel support needs to be planned later, but it shouldn't use
> anon pclusters, it needs to be handled similar to compressed
> deduplication (-Ededupe) at runtime.
> 
> Thanks,
> Gao Xiang

Makes sense, I'll write up a patch for erofs-utils so interlaced data 
isn't shared across offsets.

Thanks,
James Beddek

