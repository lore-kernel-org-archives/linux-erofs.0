Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD66606A32D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 19:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHz4k5Rq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqNlr1Pk0z30Vv;
	Thu, 17 Dec 2026 06:10:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797448216;
	cv=none; b=Q511OuzVa71GnBvKmBuW5utO2jrzGJuNfEWKVQNZHwkti00poh/kUxU3cOAzP+o51e7ZeLXIKPB1eUzGwP/YCH00oGZ5WrZpw03s3HJf+k0gQk7pFriyrUIRlLeygRQk28AYLaFbD8H0qqxyY5EcpwB/mUPJLdqfg41WLAabmLQIkJ78uAxUTJ9EqMESTGEAIx+M8PxQSu0kmSCjaXadTIlZ0T/pLDbDkKNho85o64X6BwH0o3Fcl2JHvQgtDGjNKddGKlByKjX2KZl9k9QSLKxyEF9UMOrzcxmbPR+RX9Z9N1jiblVA7NIMM5VJ9uw6RjbgSUOhJ4D69+QS/jzAMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797448216; c=relaxed/relaxed;
	bh=zplML1S7XFDPCTU44H8cQljm2ol7XWMJAI7dujQUqKk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ZmIivGqnSdDhoAlf3ysTjcXuAp0iWUH6TRlDjHUibkvIBjveD3SoqHux47LqSjo4fr+MiU22Sk3OVy+LuwnCGFr843jLQnbjFpgqmq14DgNNmBFZ1sQpl1gPik5iI6nR3DBD+vonRsPG1zcq3O2RBlZrsbpC6wPThnBjPv3QN3OZ+79TeB/Iv1zmkUZjL3V6Vdvb13BM8MwoS7Sk423c+gscCfjaid4xXKhPmW+5JDttxuBIcHYta/dZt9AFA9MGU20xdWyJYq/6IJ3SbPZnTBkBLsUpkYGkQwB3G+YvYAUMWt/z0q2/lGt3PgOa6B4BtOWn+4Mfm8r8Lguwo3QkRw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHz4k5Rq; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHz4k5Rq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqNlq2snFz30Vm
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 06:10:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E10641421;
	Wed, 16 Dec 2026 19:10:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0868B1F00936;
	Wed, 16 Dec 2026 19:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448210;
	bh=zplML1S7XFDPCTU44H8cQljm2ol7XWMJAI7dujQUqKk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JHz4k5RqAO91XgKPaP2/x/aY6ND7/vkejBWcgaynzwzfRIV1n9m473AwwNQCwoYbs
	 2MmZIUx4KGd7j9STGigVobeISE+xf9lzcyifjNjeJHLuBQiAxDPQGpsXBpMuhkO2gq
	 +U6cwTACAPUfcyRSiexSAdpo0nYzKysgyASqYntZqjzOvv8Abs4YpUXkeHKteGZYA8
	 ECTEAleshBvNdqY+hKsFiTa2+f5xpxDyB51/mZou2vpKsJqJsbJhQdET57S4FY8nf2
	 49/1K7Vyz5KRKBwiH0KKsiVLnStKy/fmnV+VH6OqssOfxUWnbaDX+k4S5YBVLgFJTU
	 KzT9mnyja5GtA==
Date: Wed, 16 Dec 2026 20:10:05 +0100
From: Gao Xiang <xiang@kernel.org>
To: Chengyu Zhu <hudson@cyzhu.com>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Subject: Re: [PATCH v2] erofs-utils: lib: recognize OCI whiteout entries
Message-ID: <ayLiDfj0PJvetjva@MacBookPro.fritz.box>
Mail-Followup-To: Chengyu Zhu <hudson@cyzhu.com>,
	linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
References: <20261212151847.2363-1-hudson@cyzhu.com>
 <50dc6ee480ac70fec50b4e7e2e043d9daddec607.1797434011.git.hudson@cyzhu.com>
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
In-Reply-To: <50dc6ee480ac70fec50b4e7e2e043d9daddec607.1797434011.git.hudson@cyzhu.com>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chengyu,

On Wed, Dec 16, 2026 at 11:20:32PM +0800, Chengyu Zhu wrote:
> From: Chengyu Zhu <hudsonzhu@tencent.com>
> 
> Enable TAR whiteout conversion for OCI imports. Track inherited entries
> at layer boundaries so opaque markers remove only lower-layer children.
> 
> Fixes: 1af0cc1b8395 ("erofs-utils: mkfs: add OCI registry support")
> Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>

First, -dev is already merged, so an incremental patch is needed to fix
this.

Also I'm not a fan of this. I think what we could do is just create
fsmeta.erofs for each layer. and use fsmerge directly, that would be
much cleaner.

Thanks,
Gao Xiang

