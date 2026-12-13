Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1F5606A31A
	for <linux-erofs@archiver.kernel.org>; Sun, 13 Dec 2026 00:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkpSxVyQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4PG3Pq3z2y06;
	Sun, 13 Dec 2026 11:46:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797122770;
	cv=none; b=ZCBA8b8DHD2izQ/e9DOGLMnOrfehd63OOWek3eRBfCQEYrKna/13vGReYTCQd/7IM22aF1bWBZufi0l6RpbOCx+tuCW40EPLEwJQUFnlUkKQ7SK++ACd1oschwQ7F0+oCvAhtwXxHsOXjgOVzqGMPcsTfk6WlZf2ZA24BlXs73YP0CVDKEdgmPPlneMWopaYHtvV0Q0/996SGbKX1qvReYZRPOg9G9AycQJ2uwe5WDvE9WAr76o/lQBJZFG0sZZM12H6rn0PKm5mbz6IsEQ6htr6oe4Ty+X7yklTYeFUH7KI02dKZoGugeSQ07aC2XUWrpPzTs3emoljsnVmzLwphA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797122770; c=relaxed/relaxed;
	bh=wiFNJ/zY6QFV9CJ3DQQiowtlpk5IA6ZfliiQyhbea10=;
	h=Message-ID:Date:MIME-Version:Cc:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=E8+kjZBXyunIKbFro8SJi1ZyxVqp864b/slqRJaentp5fWXE6L+rcS9wI4YBNCF0PI4swcx/iXx1EGQaiQvuA5/vzF45k5OW7DwwyAlYKvWExasSo+4FZ2juNstbXlZuQZ76wO1xxd82cKHjQhwejeMn6Y0wbiJ0HD5uHsphCZw0rRwfMwEBB8BnlEd5nWYIQDcBic/bxs0Pqmond9A+5q6DP8ett1o/lLq0ijamDRQTbOz535hD8cx6pymvpOpUIPVGiHB13JAOpYxNG+vdz4+UfUub6ZhSLmnKM/tLER53BKdPJvbEuIAhKXf3QuVI26XrTEOifkK9UIUxtoXCOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkpSxVyQ; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkpSxVyQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4PF3C3Wz2xxr
	for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 11:46:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6C4140E87;
	Sun, 13 Dec 2026 00:46:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123281F00936;
	Sun, 13 Dec 2026 00:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122766;
	bh=wiFNJ/zY6QFV9CJ3DQQiowtlpk5IA6ZfliiQyhbea10=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=RkpSxVyQYNiTgdBYfc7nny/UyR3U1+61fN+kX1gfxhUctfIZbD+4IDSslAFwTel7u
	 payOE/b7KckgjFXCzifRT5YzXeR2WdKA3et1D54ojRLB9XukGE0Iy9fqIOyZkvcgHN
	 G662U9YZ0zHfopimd7Oebw1RLvRcZip48BbHZ4Vl2DPJLURuECZs/3BGAD7qiK5qHv
	 sUuFY4H4PRcO+6qwS7nyxNyapuw8XNvbiT6omzwMHXQU+HOLVu/JvOY6pdeVvfnnlW
	 3P8LGaeLw99oPimflFDaEsYlcguVVATcvzO6VVR1oSTDz2PO0nBlpOBQSrMQOMVsbX
	 qRwaQoKCalUVw==
Message-ID: <1bdb2600-7c2d-46ef-a565-2075886c1cf5@kernel.org>
Date: Sun, 13 Dec 2026 08:46:04 +0800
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
Subject: Re: [PATCH] erofs: remove dead device tag fallback
To: Gao Xiang <xiang.gao@docker.com>, linux-erofs@lists.ozlabs.org
References: <20261209195715.23969-1-xiang.gao@docker.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261209195715.23969-1-xiang.gao@docker.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 03:57, Gao Xiang wrote:
> Since the fscache backend was removed, mounts without `device=` always
> use flat-device mode.  Mounts with device= already have a path for each
> extra device.  Neither case can reach the on-disk tag fallback.
> 
> Remove this misleading logic, which still suggests that EROFS can use
> on-disk tags as device paths.  Device tags should be interpreted
> exclusively in userspace.
> 
> Fixes: c37460cd9b2f ("erofs: remove fscache backend entirely")
> Signed-off-by: Gao Xiang <xiang.gao@docker.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,

