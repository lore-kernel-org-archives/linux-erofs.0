Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE0C606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 15:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adH03tpt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkNvJ4mxTz2ySH;
	Wed, 09 Dec 2026 02:59:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796745564;
	cv=none; b=P/71SQAY2tGqlaaSmaHG4B0GasxWSyP8LW1uVzel0C7bBOoNXMUISOyMEyxKbVDE+aws7VECLAAa5kR8pS5BuLNd5gknHgbXOFL4kb26nOlPK4sZTjMmqof9yYxLn0PoELPtj9+BPfCiawTBQRLs6eyTR/gGmG7RIWHDGXuU/VYOgDen3Fvm/wieuEtMQW4V7AcdGFwK/24LkzM+FVcfpDPHr52HnqndVRFoqrawV8pI2+4tSXq3LB4GI4p/b+4SOKF1NeLQXaLmIbbmK0jWzFuHHR77+lRhPv7cI2iz4QCdxtGW6qcRrYTXDIj3NCFSPV2ZlQytAKuhf4V7T3zK6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796745564; c=relaxed/relaxed;
	bh=A5Q0rVGQxHV0jhkwxkGG4LC0Sr9j+HMfjePkoFUeya8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RzDUu8Exx1alz26c8EoHq6ulSKyv078Q4293dQ45cuC9YVj9GufBkR8RrdGJKghXBKszA0lqEIYS1b1lzeILTf+bQtTytetW8rByUTG97MsWg1zgpn7Tsm8Sv9fSogwuW/nBjmkYl0U+//3LhQFbqHmWAyUiumqRftIY0uYX+V07jdN+EsM1RBrEEv6ITk1P1C4AdTnIuS3VevCIa7X4k7Zf1lelup9WAdlcI35fceNvB4imbZx7XIOZxC8rCs5sFPKFK52yL1YijuLyoDiLdRY9TyCVr929tbI2PEBPaPjH4F+EL4ol+1DJyl1EaADOxxpQpFW2nU7QO4eMa+Vqbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adH03tpt; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adH03tpt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkNvJ0HS6z2yRP
	for <linux-erofs@lists.ozlabs.org>; Wed, 09 Dec 2026 02:59:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9AD6461B2A;
	Tue,  8 Dec 2026 15:59:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B4C1F0092B;
	Tue,  8 Dec 2026 15:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745561;
	bh=A5Q0rVGQxHV0jhkwxkGG4LC0Sr9j+HMfjePkoFUeya8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=adH03tptXKiAqo4IZsi7AQPMSQ5TDDZV9t7lINZmgM8kVqt7WjTWZbAUurFSwcLbA
	 gG5fKNRkC0miFBla9o5O0DKL1MD6POrdvIX3CO7PUinlY3y6kvalfHft0UYZBV7Kgd
	 u0obvxjz0azTp20k23mh+lQMcLgbicqb1FSI8nmv0qGdoCICgtuKPE2Awt9K7y6LY6
	 hposxB7vGRBtgGhRszyufDVvS3iXzXjHc6N2ttTAKLOY5KFgD1YXoGdvbY4CzfvyXA
	 DU9m4C9/2xinjOCZfk/jhvaytF2b0tthfGk9Z/CFS86/bNa7iW62sbFvnM0ixyJJIo
	 sQpYCA0jqt9EA==
Date: Tue, 8 Dec 2026 16:59:16 +0100
From: Christian Brauner <brauner@kernel.org>
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org, Li Guifu <bluce.lee@aliyun.com>, 
	Huang Jianan <jnhuang95@gmail.com>, Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
	Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
	Lennart Poettering <lennart@poettering.net>, Chengyu Zhu <hudson@cyzhu.com>
Subject: Re: [PATCH 00/10] erofs-utils: build images from UAPI.16 file
 manifests
Message-ID: <20261208-gehege-ortseinfahrt-getrickst-8a8da96f3e30@brauner>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
 <axgg8FBnLgMLwbG0@XiangdeMacBook-Pro.local>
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
In-Reply-To: <axgg8FBnLgMLwbG0@XiangdeMacBook-Pro.local>
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:23:28PM +0100, Gao Xiang wrote:
> Hi Christian,
> 
> On Mon, Dec 07, 2026 at 06:20:38PM +0100, Christian Brauner wrote:
> > UAPI.16 file manifests describe a tree of files (cf. [1]). A manifest is
> > a JSON text sequence that lists every file with its name, type, owner,
> > mode, timestamps, extended attributes and hard links, and for a regular
> > file its size, its SHA-256 hash and where its data can be taken from: a
> > file next to the manifest, a part of one, a URL or the bytes the
> > manifest carries itself. It's the same idea as SHA256SUMS and mtree(5),
> > and a manifest can be signed. The format was written with mkosi and
> > systemd-sysupdate in mind.
> > 
> > I'd like mkfs.erofs to build images from them. With a manifest the image
> > doesn't have to come from a directory that already looks exactly like
> > the final tree. Owners, modes, device nodes and whiteouts come from the
> > manifest, so nobody has to be root, or pretend to be, to put that tree
> > together first. The data can come from files below a data directory,
> > from parts of larger files or from the manifest itself. And the data is
> > checked against the hashes in the manifest while the image is built.
> > Data that the manifest has no hash for goes in with a warning.
> > 
> > erofs-utils doesn't parse any JSON for this. libuapi16 (cf. [2]) reads
> > and checks the manifest, and hands out for every file where its data can
> > be taken from, with a plan of what to read and what to check. mkfs.erofs
> > opens and hashes the data itself, below the data directory only and
> > without following symbolic links.
> > 
> 
> Thanks for spending time on this (I planned to spend time myself for
> uapi16, but thanks again!)
> 
> I'm on a business trip to US this week, I will seek time to make it
> landed upstream.

Excellent, I will send you a v2 today. I will also release 0.2.0 today
which has the complete api.

