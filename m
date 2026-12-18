Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8EB606A336
	for <linux-erofs@archiver.kernel.org>; Fri, 18 Dec 2026 15:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1PhZVFh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWJd5Lb1z3c0H;
	Sat, 19 Dec 2026 02:09:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797606545;
	cv=none; b=jjK0OuxEVTKW3iRyY7MIVNrS/HINmxS1UPAO6O5Lh/Ik2NAzbu43LCg5RaTFryEsHyDQBhxNz0msESq3CBbSJPPZqjGFrDsilJ0Zxoaoeb2Sz+AY0gjbMR48Epxg9bMKT2ebhmuTIIp406Zcethwmm+s0vEgnWypc8W+ivwVHllbzd04BUkXd7a4CMNVBORHuVXQJ1IOriskIuhrLYBK0Oi79YrX/LsqXtL6gtKUjrcIiMRj13d9I47RKF8Q5aDvCMJMq+0Za2NEUShPcCslFMA2caWyDErBoaqwbtklSHm0Cyosnqhdtyj08RNTxfENhL6nFoSVTGPB2wKOsADBpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797606545; c=relaxed/relaxed;
	bh=wXEcN/kIg3TlTqCC9dY8OFNkMYVcGCevc0WAx8c4UZU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=nbpQsHfnhEgFRFlfLJAaY+IRhdWOQ11CFl9O5vkKIPhzLLHBtYyxS4BKnNH2Z8MO/RWkJbaXgzIv3k/xN7Zof0GGcQLlTC19L3FdgLHFp2ss7kcPY0VZz7aRZ8JREogb00ATVNyp2cOiPyO6hK9k4SHzyZ5A8Sm5NaW/pFA8p7QQT9uiicLEiaBnu3XLpGhKGV8NGuBnFHyRjb6q71EZu3o03Dvv8J927rg+s4xenvUaQtorL0J9Ve6AfqIdqOlplVQev8BIBrb8Zsbuf7qVupOGokCEDyh7GpPQAgm41Je4ZMvXZx/1Lt41XS+NrOzirYHRQvfNNXPjwRdIWRzF8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1PhZVFh; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1PhZVFh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWJd0nRVz30V6
	for <linux-erofs@lists.ozlabs.org>; Sat, 19 Dec 2026 02:09:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A9494229C;
	Fri, 18 Dec 2026 15:09:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43AD1F000DE;
	Fri, 18 Dec 2026 15:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606543;
	bh=wXEcN/kIg3TlTqCC9dY8OFNkMYVcGCevc0WAx8c4UZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K1PhZVFh6B5ZR2CVhs8EOEaN6R4C7NqIqPojknVPnGgFQlMXa+NgiBqmaO8X054u0
	 MoV+yU7YGLutCms3rvURfBfpoeMUn5uH9i7k0WHWmXyr1yH9Px3sdS7SvLNng7KRQB
	 LCSnvglTO/95ww9OdR1EVtHx1FsiqiQ3bOEzEhPRMel+gsXBgZcFTbsViW7HPBulHG
	 IuOd96RnA7B61W8I7SeYKFc7/2zKK0OZi/IiYz9DKGVv+nmxJHRKe54YXAuu2+T+V0
	 8qXZeKAU0mD3whIS3DcflO4rCK+NYQ2qcf1lijEiExXBb2Z15ZQHDgthO0Je3bVwGK
	 97HIjjMuhS2AA==
Date: Fri, 18 Dec 2026 16:08:55 +0100
From: Gao Xiang <xiang@kernel.org>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Junrui Luo <moonafterrain@outlook.com>,
	linux-erofs@lists.ozlabs.org
Subject: Re: [PATCH] erofs: restore outpages check in
 z_erofs_lz4_handle_overlap()
Message-ID: <ayVMWqKPEvzNyr1_@MacBookPro.fritz.box>
Mail-Followup-To: Jingbo Fan <fanjingbo1@gmail.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	Junrui Luo <moonafterrain@outlook.com>,
	linux-erofs@lists.ozlabs.org
References: <20261218125249.57977-1-fanjingbo1@gmail.com>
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
In-Reply-To: <20261218125249.57977-1-fanjingbo1@gmail.com>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jingbo,

On Fri, Dec 18, 2026 at 08:52:49PM +0800, Jingbo Fan wrote:
> Commit 21e161de2dc6 ("erofs: fix unsigned underflow in
> z_erofs_lz4_handle_overlap()") checked that rq->outpages >= rq->inpages
> before indexing rq->out[rq->outpages - rq->inpages + i] for LZ4
> in-place decompression.
> 
> Commit a5242d37c83a ("erofs: error out obviously illegal extents in
> advance") removed that check and rejected full-reference compressed
> extents with m_llen < m_plen in z_erofs_map_sanity_check().
> 
> Commit d3386e17393b ("erofs: relax sanity check for tail pclusters
> due to ztailpacking") subsequently exempted extents reaching EOF
> (map->m_la + map->m_llen >= inode->i_size) from that metadata check
> without restoring the outpages check in z_erofs_lz4_handle_overlap().
> 
> As a result, an EOF LZ4 big-pcluster with rq->outpages < rq->inpages

Ok, I got it, could you check if the following diff fixes this again?

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..5bf110ca98d2 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -741,7 +741,8 @@ static int z_erofs_map_sanity_check(struct inode *inode,
 			return -EFSCORRUPTED;
 		}
 		if (EROFS_MAP_FULL(map->m_flags) && map->m_llen < map->m_plen &&
-		    map->m_la + map->m_llen < inode->i_size) {
+		    (map->m_la + map->m_llen < inode->i_size ||
+		     map->m_plen > erofs_blksiz(sbi))) {
 			erofs_err(inode->i_sb, "too much compressed data @ la %llu of nid %llu",
 				  map->m_la, EROFS_I(inode)->nid);
 			return -EFSCORRUPTED;

I think this case (map->m_llen < map->m_plen) should be disallowed
from the beginning but we still need a ztailpacking fallback for
old mkfs.erofs but hopefully it's just a 1-block workaround.

I think it needs at least more than one-block to archive your
rq->outpages < rq->inpages, so could you check this?

Thanks,
Gao Xiang

