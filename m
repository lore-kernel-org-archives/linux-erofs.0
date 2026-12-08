Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCED606A32F
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYcrSEeY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkN6J45jZz2ySN;
	Wed, 09 Dec 2026 02:23:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796743432;
	cv=none; b=ZRxrGehe4QA22oEQo6t3zRyqQ0/ga6DlJU8XYV+S0nxniMEF5adurIAQN2a5gGbYhufN5IaKMPoM8dVAC13/rUx7v2B7R/c+8v7LLOQTltG0668C9b956A6wnriOVDwDrMTfREYnPlq/eWPNQmNAWZtkAnPwPNVG62f+j1UzFW22b8mtRMFN7cczYszc0SkmYUcGp5UESOLxMMtJWDskdN4tiTldDZl18PFkDY7BIG8stm2JUXLJWkrSD5j99vO8n4lne0CF24qrakU893wy3FbT8LoMRhdhllP1x7Qxpc8BA4rDQIJonxOpnwbLdeUWa6w1UoHpri51mEVjYQ/yRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796743432; c=relaxed/relaxed;
	bh=iwxL+DEpQWktWS8DFYpBJOEXtxRdh5zpfl/Ipk0sEX8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OOxXBAYE3QqbetVyw/UdKc5DgE5C3ecfCei5cjHSUjHvlWZDywFD9IOYz8FfTMxhP4diKZLv1DSBcI/+noGmWaGUt8AL5Juqk9xdBIs5boMgEgkC6WaDvjIevKKfixTBvexVoZx2xntaa6huw0PI6T3yr4FfI/nsIboXjJaN9l1/MylZqUf6hAVEQgQBC+FAkF78Pz/1gaCPwcJLp7cbT0BZZipSGv7+7/DfsM6WxgqOKpPLLSO9v13dLyCVFkQeMoBCU2Z+fE05PxzCCoXmK9PyKCxYnLPe1SGUB4cFyxg+NwSrFOqS4ME9aVj84uinRt+vnTmTKr1nEqKDRr+qkg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYcrSEeY; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYcrSEeY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkN6H6DRLz2ySJ
	for <linux-erofs@lists.ozlabs.org>; Wed, 09 Dec 2026 02:23:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBDA96264C;
	Tue,  8 Dec 2026 15:23:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA46F1F0092B;
	Tue,  8 Dec 2026 15:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743428;
	bh=iwxL+DEpQWktWS8DFYpBJOEXtxRdh5zpfl/Ipk0sEX8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MYcrSEeYItNEj8OhTWb8o+Cbgt7r1KbX3loyrOKe/Dv4gnjkCO2k6s9kMVsb/0D5y
	 2aQYk/W/eKnFMBWFzo3M0/+6y7eSYOFMh0upsnrRwIeq+G6QgIe/FhAtjk0KeznQBY
	 JYh1rFJwYVcGKmWrPl4dw6NYQjkZe/kDEGam6cjewJE8m+T0HNABG2aJk/+SuaQtp8
	 J5+VzQCtxjy8qSf6Jofruz6TQ8c/kO6hkNzS2XjfyY1E/qrND7TbW+XZqzhTFvNwqF
	 FDE0pC6QfADTFSydIAqk6wOn07yRSoJbkG1lgciLZ+ImerxID5dPNgO2C2FJ2BGLuz
	 B7QbxU/TSaunA==
Date: Tue, 8 Dec 2026 16:23:28 +0100
From: Gao Xiang <xiang@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>,
	Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>,
	Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>,
	Lennart Poettering <lennart@poettering.net>,
	Chengyu Zhu <hudson@cyzhu.com>
Subject: Re: [PATCH 00/10] erofs-utils: build images from UAPI.16 file
 manifests
Message-ID: <axgg8FBnLgMLwbG0@XiangdeMacBook-Pro.local>
Mail-Followup-To: Christian Brauner <brauner@kernel.org>,
	linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>,
	Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>,
	Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>,
	Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>,
	Lennart Poettering <lennart@poettering.net>,
	Chengyu Zhu <hudson@cyzhu.com>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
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
In-Reply-To: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

On Mon, Dec 07, 2026 at 06:20:38PM +0100, Christian Brauner wrote:
> UAPI.16 file manifests describe a tree of files (cf. [1]). A manifest is
> a JSON text sequence that lists every file with its name, type, owner,
> mode, timestamps, extended attributes and hard links, and for a regular
> file its size, its SHA-256 hash and where its data can be taken from: a
> file next to the manifest, a part of one, a URL or the bytes the
> manifest carries itself. It's the same idea as SHA256SUMS and mtree(5),
> and a manifest can be signed. The format was written with mkosi and
> systemd-sysupdate in mind.
> 
> I'd like mkfs.erofs to build images from them. With a manifest the image
> doesn't have to come from a directory that already looks exactly like
> the final tree. Owners, modes, device nodes and whiteouts come from the
> manifest, so nobody has to be root, or pretend to be, to put that tree
> together first. The data can come from files below a data directory,
> from parts of larger files or from the manifest itself. And the data is
> checked against the hashes in the manifest while the image is built.
> Data that the manifest has no hash for goes in with a warning.
> 
> erofs-utils doesn't parse any JSON for this. libuapi16 (cf. [2]) reads
> and checks the manifest, and hands out for every file where its data can
> be taken from, with a plan of what to read and what to check. mkfs.erofs
> opens and hashes the data itself, below the data directory only and
> without following symbolic links.
> 

Thanks for spending time on this (I planned to spend time myself for
uapi16, but thanks again!)

I'm on a business trip to US this week, I will seek time to make it
landed upstream.

Thanks,
Gao Xiang

