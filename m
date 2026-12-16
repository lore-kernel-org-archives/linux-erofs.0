Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABE2606A6BF
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DygJTRCP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq98g0v3jz3cdB;
	Wed, 16 Dec 2026 21:27:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797416851;
	cv=none; b=dk+vjWQjjII6LW2iOB1oNPx1DHpouViMJXbxsN4U5yrkx3uf4DamDqhwcvaFei/LGbl6Rh5pDCaK0cMf2UdNbWorczREmKO090tX8noHnU6Aom3mLLrIWqlTOuYJCHHJhHJEPnNCYV7bB3+WCkdffLLM6oZAQLjh41VUIE/YCxNWkXzDeQMMtRdPTm2ZCuGDbnYmcUIEkfyuMLidNn6kpp3MoRz3btnBnb1o6Tj7nUDXYjYLWMPqPgbPOH98fXd7jnV5cuOKbGQGpDhszrEtgN73x54S4HnVcs3rLjzs8Jbr+TgMMUFBKBV3WiyRZN+MCLDERZI/L9mwv0anFMYMtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797416851; c=relaxed/relaxed;
	bh=aW6VFn4FuUPfXA7gehdZENZTECYpE7qWsL4c/WcLyoA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=h6mwopF/EGQHbOcZQJZz7Qkt7TN7s70A7BMZq/BmjjdrsKCP4rFLLHRSw7ePW/+9VyahoXAqxCwhj5Iqd7i6DYRW1ylCGjVN7oAw2kPqiZIDv6dg4WmMFEaTdIhzdw8XBXHcKVFcl7AAsdSu3G2f+4XEybJ4UmAblo2wLpROldTVgJQvk4mTNN8vM/VI2Axhyl55hFz8+lTOkVQZv++u3rMwtiYyVIHkpqCtdXhRm8DTqLbeYI53OB1nO6l4fE3IphhCcMQOvxc0PhcyuG7DpwkXuUYutbA3fvQSNb6RxxueyO2dZRldDdAsO444fnbBp7gMgZryCotkZOQQteLIUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DygJTRCP; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DygJTRCP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq98f2x4kz3cdD
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 21:27:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CDB3435DE;
	Wed, 16 Dec 2026 10:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440661F00936;
	Wed, 16 Dec 2026 10:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416846;
	bh=aW6VFn4FuUPfXA7gehdZENZTECYpE7qWsL4c/WcLyoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DygJTRCPzb1A3WtPDgNNaraHymn59DVLF7Id21lyai7Fn3+XbaHgcJP0oX/on9DF0
	 P//mwZGQAQwKix12isP+y/kVgrgus7IX+PIASpg8nMBQ60RuKXZ/zMFuScaqTN6SjI
	 tQrdUz74QkUFfs4JkvgzcVGJrTSIxzJpwNv802rYZRjQvvSFluHoT5S9gx1X4+7Qoi
	 Lc677qenWot0tYH27+vs6sfB8DinzamtPN0VZjaM4WfcBuIHeLULoZrxqCJpYkmcdf
	 Oc+a/avFi5CeLCZigKRzu/yRIrIMdm6Dr4Ujba3Z1RW+eHcoZsm0YEjnVBUBNS7BuE
	 Fc93rySDIw9Gg==
Date: Wed, 16 Dec 2026 11:27:20 +0100
From: Gao Xiang <xiang@kernel.org>
To: daejun7.park@samsung.com
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] erofs: allocate file-backed mount requests from a
 bio_sety
Message-ID: <ayJnV3-Nr7TqhkCw@MacBookPro.fritz.box>
Mail-Followup-To: daejun7.park@samsung.com, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
References: <20261103-erofs-fileio-bioset-v2-0-5b91af423f72@samsung.com>
 <20261103-erofs-fileio-bioset-v2-3-5b91af423f72@samsung.com>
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
In-Reply-To: <20261103-erofs-fileio-bioset-v2-3-5b91af423f72@samsung.com>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 03, 2026 at 03:29:33PM +0900, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> Since commit 9f74ae8c9ac9 ("erofs: shorten bvecs[] for file-backed
> mounts"), a file-backed request holds at most 16 bvecs. A 1 MiB
> readahead window of order-0 folios then takes several backing reads.
> 
> Allocate requests from a bio_set, using the mempool that commit
> considered. Each path submits its request before it allocates the
> next one.
> 
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang

I also applied the following diff to simplify a bit:

diff --git a/fs/erofs/fileio.c b/fs/erofs/fileio.c
index a0f745f0c172..1aa6324b3ff8 100644
--- a/fs/erofs/fileio.c
+++ b/fs/erofs/fileio.c
@@ -10,10 +10,7 @@ struct erofs_fileio_rq {
 	struct kiocb iocb;
 	struct super_block *sb;
 	refcount_t ref;
-	/*
-	 * must be last: the fields above are the front_pad of
-	 * erofs_fileio_bioset, and inline bvecs follow the bio
-	 */
+	/* must be last: inline bvecs follow the bio */
 	struct bio bio;
 };
 
@@ -116,14 +113,13 @@ static int erofs_fileio_iomap_read_folio_range(const struct iomap_iter *iter,
 			   offset_in_folio(folio, iter->pos))) {
 		struct super_block *sb = iter_ctx->realinode->i_sb;
 		struct erofs_device_info *dif = iter->iomap.private;
-		unsigned short nr_vecs;
+		unsigned int nr_vecs = DIV_ROUND_UP(iomap_length(iter),
+						    PAGE_SIZE);
 
 		/* submit the existing range if there was one. */
 		if (ctx->read_ctx)
 			erofs_fileio_iomap_submit_read(iter, ctx);
-		nr_vecs = bio_max_segs(DIV_ROUND_UP(iomap_length(iter),
-						    PAGE_SIZE));
-		rq = erofs_fileio_rq_alloc(sb, dif->file, nr_vecs);
+		rq = erofs_fileio_rq_alloc(sb, dif->file, bio_max_segs(nr_vecs));
 		rq->bio.bi_iter.bi_sector = sector;
 		bio_add_folio_nofail(&rq->bio, folio, plen,
 				offset_in_folio(folio, iter->pos));


