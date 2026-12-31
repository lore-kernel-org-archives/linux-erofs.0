Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF3B606A31F
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 09:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VK3vLATh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0MFK4Js5z2yY1;
	Thu, 31 Dec 2026 20:33:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::68"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798709605;
	cv=none; b=YnnsBrUdhBxUQc9ex/fAPkCpQ7KBgwgb8tu+05v7CAWASpFUr0rqADuuuUcgoGvRi1mcTQQ12y551WJJyDnuHRKUBs1UuYihj2FVq4zZCePYoQq0WzirbD95W9DpxxFEbYZ4P2yoy8IPg/CJzHWklLpUMAIEVVgXFSii6lqHYpmczlTaYTX0xuLP7B94n3Lvz93QsmMyXEA4xV+AvzMGbRfWprkMoOkbUIk5tqzXbN+Isu7jrWV2ORaMopSUvjde+K/uAzxg64Gb7JDW3wXS2axRm7YJ+tZM9YfzzDjrMCxyhYwTo35vIgsminbxCzubBahBmHRC2JHbwgAqgEU7PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798709605; c=relaxed/relaxed;
	bh=B28dZ+uU374hi0ynZaKyNbOiEOfc0ttoDHUM2Jf2R3c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZB8SU8JbtMeqQvmP2/L2kWt8DTalGYYoRWrsDsAbeWlqHw41Gb3uuVxCS5CJLA2XfPUEQJIRGGYCbIq0MJIPeUat+xWjv98E6OCLQUiAMMhqeoR549orLcptOmBF4kB+44xzZo+MZbckCP/hoc++ZQLg2R8Fj4DiGqeZ9ElFvoYnzWZkNl9MoK29O0DuMWTTl/ETlu4ypaKPzoHZq3y04UyR6s9n9liXB4muo0vjNpeTH7HyYs5tp3VYMkeyVP+qazC678WhIFPBwpSOeSHAhwb5BxTJPxRFsE9Yy6MmT8xKTBDWi4e8ztmjJtFrLjUccqv92TB+jdDHyX6U1O8hcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VK3vLATh; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::68; helo=out-104.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VK3vLATh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::68; helo=out-104.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org)
Received: from out-104.mta0.migadu.com (out-104.mta0.migadu.com [IPv6:2001:41d0:1004:224b::68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0MFF72Zsz2ySp
	for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 20:33:19 +1100 (AEDT)
X-Envelope-To: linux-erofs@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=B7CmvsJ4+ujW4tTC8GbbI8wnheQu/0Lmgceafl8hXN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798709576; v=1; x=1799314376;
 b=VK3vLAThDROjaP7dK19HGVppbwduQyVv7/v8ng4CwZK1j/pDocycLTkHY0u7fes4eMwqfq4m
 h0HRdl99LL9riVsm2+XDIWLKK6jdJXK/AHeEAuIEvFWuYK9sKjGBCfeMUGJNU+fzQ6NPvnw/J87
 05/pyUY9k51MC+iGo0dD4zBg=
X-Envelope-To: linux-erofs@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 1256188b96d0adcb;
	Thu, 31 Dec 2026 09:32:56 +0000
X-Mizu-Trace-ID: 1256188b96d0adcb
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: noiroao@gmail.com
Cc: chao@kernel.org,
	cui.tao@linux.dev,
	dhavale@google.com,
	guochunhai@vivo.com,
	hongbohbli@tencent.com,
	jefflexu@163.com,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	xiang@kernel.org,
	zbestahu@gmail.com,
	Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH v2] erofs: tell 4-byte extent records by their size
Date: Thu, 31 Dec 2026 17:32:44 +0800
Message-ID: <20261231093245.1488336-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231070400.1549757-1-noiroao@gmail.com>
References: <20261231070400.1549757-1-noiroao@gmail.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 31, 2026 at 03:04:00PM +0800, Chih-Chun Tsai wrote:
> z_erofs_map_blocks_ext() walks 4-byte and 8-byte extent records in the
> same loop and takes pa == EROFS_NULL_ADDR to mean 8-byte ones.  For
> 4-byte records, however, pa comes from the disk, so a corrupted image
> can hold that very value.  ext->pstart_lo is then read from its 4-byte
> records too, and for a record at the end of a metadata page that field
> lies in the page after it:
>
>   BUG: KASAN: use-after-free in z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
>   Read of size 4 by task dd/67
>   Call Trace:
>    z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
>    z_erofs_pcluster_readmore (fs/erofs/zdata.c:1822)
>    z_erofs_readahead (fs/erofs/zdata.c:1902)
>    read_pages (mm/readahead.c:174)
>    page_cache_ra_unbounded (mm/readahead.c:315)
>    filemap_read (mm/filemap.c:2874)
>    erofs_file_read_iter (fs/erofs/data.c:469)
>
> Go by the record size instead, as the code above the loop does, and drop
> the marker, which nothing reads any more.
>
> Found with a coverage-guided fuzzer that mounts generated images in a
> virtual machine.  An AI coding assistant (Claude) traced the cause and
> wrote the patch and this text.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao

