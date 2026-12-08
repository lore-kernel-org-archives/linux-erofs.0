Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC39606A32D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 00:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEGvE3uT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk0mj5mHCz2ySJ;
	Tue, 08 Dec 2026 11:52:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796691141;
	cv=none; b=Mvp6/3lzy60G6gH+fOW73Keoh/A68uYY9Fo/E+XktHXDzhSpvvtcdTLcA6KSyWhwdq9c2DtiOeQ8D3Oo1i7ApNtk+7BkahrdZiADva01Xcvu5WkstPT7FlIUAnOSvXOIODbpMH11v1E7BEddfa32sb/8n/mfEvyM4JnCa61p/sDvaQxc4T469gTXKSyrYGC/8/q/MGX5lh8ZD/zM13qtqRyZLsDBYnqFjpHjsAGPaa/5UIVoCk0PD9jVsoOZqyL5pnMHFnXTS+gvX3P+QYU0VrT5KZkyUOCXNliPfdtlJiIRDP24rr9V2ASBK+wM45BlmyxNNxv4MiKvhwne0oUiSA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796691141; c=relaxed/relaxed;
	bh=KvuNvaOF8v34mdyPOamItKaiCGPjhnG3LDSLY7iU17Q=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=mghwNr+pznYvWGrysqy7yr76RNJkBVDyofb2GGLYb4qb9B/oUfWJFnflv4KAh1JIQ9PgQF5MO79vtvNlXpNEs2ChkTWqcdSGwQvH5wRQT9uQaKvAY5zgSVm4jbtariCfdH7tQOwvaNx4NFwfzypI8yg/uWQkHIOeLkR6ro/DMkRTyXFUFznvZa94rR/cRgc/qYy0oVPxWt0RCuJTAx+cUSaM5fPSglROxBFMUadHyRPw4pCSIxXxtYeNEUt47U4ubz7Vg9WR91bkml/EsXNPRJFRPGmkBLmiYL86uhL3+cvk8o1W+ttFLlr6l+LB4vLcF9B9isciaJ/kckqcS/aXqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org; dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEGvE3uT; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linuxfoundation.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEGvE3uT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linuxfoundation.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk0mh51d6z2xqL
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 11:52:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F0F042205;
	Tue,  8 Dec 2026 00:52:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9228E1F00936;
	Tue,  8 Dec 2026 00:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796691138;
	bh=KvuNvaOF8v34mdyPOamItKaiCGPjhnG3LDSLY7iU17Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=sEGvE3uT1Vtj/1iB1zcgc9rP5MZ/HP7IacZbsUSoWMBt/6CJAc6lN1d/SIcTH+FwV
	 VHkZadNk+vLtAovkHeU2q3ocwKsbpnAaPGKVdhy4AjjSjvgCGCcO/6bI00af8qBEx/
	 EKUvJkMzkMHRdDoxrvxCrO09ORm/yoNKfYrIXZ1c=
Date: Tue, 8 Dec 2026 09:52:15 +0900
From: Greg <gregkh@linuxfoundation.org>
To: Cody Wu <Cody.Wu@mbzuai.ac.ae>
Cc: Andrew Morton <akpm@linux-foundation.org>, Gao Xiang <xiang@kernel.org>,
	"linux-erofs@lists.ozlabs.org" <linux-erofs@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's
 faster loops
Message-ID: <2026120841-chaste-camper-a446@gregkh>
References: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
 <DX6P273MB2314FF6A0764F103F2953D86C9562@DX6P273MB2314.AREP273.PROD.OUTLOOK.COM>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DX6P273MB2314FF6A0764F103F2953D86C9562@DX6P273MB2314.AREP273.PROD.OUTLOOK.COM>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:05:22AM +0000, Cody Wu wrote:
> Adding Greg.
> 
> I missed his series of Dec 3 ("lib/zlib: start to bring
> the in-kernel version in sync with upstream"), which lists him for
> lib/zlib_inflate/, so this should have gone to him as well.
> 
> 
> 
> Greg, these patches touch only lib/zlib_inflate/, so they don't conflict
> with your deflate updates.  They take zlib's inflate_fast() changes from
> its development branch (since November, not yet in a zlib release), so
> they will conflict with a release-by-release update of inflate.  I can
> rebase them on top of your inflate updates when those land, or you can
> take them first, whichever is easier for you.
> 


I have a bunch of inflate changes to import as well, I'm still 160+
patches behind in getting this up to date.

For "speedups", let's hold off until we can get all of these changes
merged please, as there are lots of other fixes that need to get in
first before we worry about speed.  So after we catch up to the released
versions, we can then worry about the zlib development patches to show
up in newer releases, ok?

So can you hold off for now?

thanks,

greg k-h

