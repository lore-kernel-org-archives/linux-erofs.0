Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB99E606A683
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 09:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0MN63Qncz2yY1;
	Thu, 31 Dec 2026 20:39:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::2f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798709958;
	cv=none; b=bctOyBD0ZsEM35JvlclKbSqU0J0dxMo1jbTEdtNYFJSjtDTwfdkukwBY5Akkkb4dR4OTLf3XO2d3LWEFQCVcG+kVAzGXnNrZxnHx6aq4wN3TdR1vXcYO61DFnHtePtq7eCU/TIS7RS4sKx4xl2SWhXhOiKaQgpq996Wp+UqATDdLqHV1wCkb23MDx46LEw9tbOPdZrQuyUEjz2d9nVcD9ONI9EaTyrNgutd2Lmk2IYorVgWR8lNnvqIL0tEjKkAXpy3WO28TQ5gesxRaGkIJ48VzB1xLaExzxFxJ/PtmfJXn3tbCBdR+AqMKJ3f0AHSA9XQGfXcDz8TCGtP9Jp6Miw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798709958; c=relaxed/relaxed;
	bh=SSJUhd/vxXVYr3pq7hp6a/MAqtPh+bDYO8myh8R53WA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=o31bD4BOiQyLkRY65aEs8g9YecgW0qJEC/WdVU9biexJFCOBUmQ5Zlvao6OHzMaUbCVCcC6Z4gPj2L0MEGdKVyVZFHTIi4R3225OsiIwTaB3rCVdin3Fj+fOElurITkrE2WNy8E8R8UoYR6w1J29vjkH8QAwnfWSRVUO+LRamw4CxW9p5X/EVkOImZctsdkQLANYjPZmYlNbrBKQk6U5O9wYSi8GrdzfLjRdBccnTmKTkfDleoLU//ZS+QQqKYph7yinAbc3RKMKCsGwf9IQVmNPpEfSUCFhak6YxZGukx0iAZCnIndeOjVFYfRVM5UwzawkyXpRad2n6C0z0RUtfg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::2f; helo=out-47.mta1.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XfIuRyvJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::2f; helo=out-47.mta1.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org)
Received: from out-47.mta1.migadu.com (out-47.mta1.migadu.com [IPv6:2001:41d0:203:375::2f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0MN52KWgz2ySp
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 20:39:16 +1100 (AEDT)
X-Envelope-To: linux-erofs@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=SSJUhd/vxXVYr3pq7hp6a/MAqtPh+bDYO8myh8R53WA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798709938; v=1; x=1799314738;
 b=XfIuRyvJHn0uV86kAH5sa+PKEvuewvhPpBu6DP8mie4pmVKKw4NwQ3+Nmx/yubT7WUO817m+
 BceEJHKK9zq6ro6ajcAdbHkNJQlqI+l/cnA2PEtxul5ZqW/FjHLlyx/AWETM++KDxDGQGWsN6Dh
 HuFWFYYClBhTnWDcbqsBV0WM=
X-Envelope-To: linux-erofs@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 0d43a62ffe13d33b;
	Thu, 31 Dec 2026 09:38:58 +0000
X-Mizu-Trace-ID: 0d43a62ffe13d33b
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: xiang@kernel.org
Cc: chao@kernel.org,
	cui.tao@linux.dev,
	cuitao@kylinos.cn,
	dhavale@google.com,
	guochunhai@vivo.com,
	hongbohbli@tencent.com,
	jefflexu@163.com,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zbestahu@gmail.com
Subject: Re: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte extent records
Date: Thu, 31 Dec 2026 17:38:44 +0800
Message-ID: <20261231093844.1488792-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
References: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 12:40:48AM +0800, Gao Xiang wrote:
> It seems
> https://lore.kernel.org/linux-erofs/20261230083850.696126-1-noiroao@gmail.com/
>
> describes the same issue, and I think that fix looks better.
>
> I will add you as Reported-by: instead, thank you for your report.

Agreed, dispatching by the record size is cleaner than validating
the sentinel value.

Thanks,
Tao

