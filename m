Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55933606A31F
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 22:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKuxe4mB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzS5Y2syPz30W5;
	Wed, 30 Dec 2026 09:08:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798582113;
	cv=none; b=WMMBJjWkv1scUAChKcHaA4TfsN1EopcdsJj5l0aUrGkeATDuI5vToNjtvjRlDMl5YXL+JJmU68tUyryAqq2My7inmnEAylU/UbOpVi9lstiINdmcEw1VVuQX9OFkYftP57itE60nkhSjqZYX3ik5xxOif5YNXfqbrizeB0Dnxhb4ZDXUaX3AzhtNQx4xeNcrZdq9aHhd8JPo2fTeMPxFsCzlSKH2r9WHw+RP9gDh4ffXi98YcHmYQMJO07+91wlZBSmaiRE0CyPuV3lf3Gp3wUSClmoDdiSgQ/3ykP9HjKeNWe+PMRCIG9Z4UyIzdstlqw/1VhBchCMtQNAHpU1l3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798582113; c=relaxed/relaxed;
	bh=TRiNlg5WBERKF38f1b7/971/4pbP232/WSOy1YHVsNA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=dYqddWqhFVRxJy1QNZGVtOOHKnfPi6vJw+lV7X3kw2OL7Ogj5diUaVYHbrtaAmlz35K6b1W4tMvz2mRE0FhPdIRjypZKZsSVQOCnd0P/NxkcRQqEsN5zxxNCdks9O7YvBNIR16tUl1WvOCOM9f4W9/rBazUqYMgkWYOLYlWZbcZsYDKiIiQb6O0r8p5QSUmkP7Rux1LcYmlnkYq2siwdOXD2YBemcjz4NKkwixlyaqTqCJkAAyxo1qqEdHMsfQKDQSv8Ur11X6brjfVzGB6KanA4tgG718mndRhAoRzTp1fUVICWQILBQ1nHxHJ+a5/1QOic720tc8SLnB1PAkIMSQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKuxe4mB; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKuxe4mB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzS5X39hbz2yrC
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 09:08:32 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64AE34185E;
	Tue, 29 Dec 2026 22:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FCBC1F000D9;
	Tue, 29 Dec 2026 22:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582110;
	bh=TRiNlg5WBERKF38f1b7/971/4pbP232/WSOy1YHVsNA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DKuxe4mB5+fWwNi4onM3yk4upBkR3Rz9HSR/RG4S/FCJFj+8Gdec4dJhpul71xMii
	 KkFL0Q2cEjFPAF9Vnz+Y7d+KpBTiUAGO2s97AZUJ0/P/L25ELh4L/iKbEJ8gj9r8P1
	 XF0AYaZzQbFSAnBAQncJutx6jYFSFvdA6HnQ90VREpCfb1m7Sua/ZBTJWIRAd3z5ii
	 0RKaCVy3ky4/MpuSkGFtsav31fTV0RWArmfLctXdd2TLuv7xRu2hrCaarrrp99TxqX
	 YMo3ghcWWkL3+ytSN9OGnjVG7skMZ4JFbQAQZXMJzKhS2GbeNvDlAKKy4zLrJBkCSw
	 LYwy28mYqLj2w==
Date: Tue, 29 Dec 2026 23:08:23 +0100
From: Gao Xiang <xiang@kernel.org>
To: Jeongik Cha <jeongik@google.com>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org,
	Sandeep Dhavale <dhavale@google.com>
Subject: Re: [PATCH] AOSP: erofs-utils: mkfs: support permitted-only file
 capabilities
Message-ID: <azQvV5zIagKA0kF4@MacBookPro.fritz.box>
Mail-Followup-To: Jeongik Cha <jeongik@google.com>,
	Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org,
	Sandeep Dhavale <dhavale@google.com>
References: <20261229131928.1355570-1-jeongik@google.com>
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
In-Reply-To: <20261229131928.1355570-1-jeongik@google.com>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 01:19:28PM +0000, Jeongik Cha wrote:
> A file capability without VFS_CAP_FLAGS_EFFECTIVE lets callers whose
> bounding set lacks the capability still execve the binary instead of
> failing with EPERM, while callers that have the capability in their
> bounding set receive it in their permitted set and can raise it
> explicitly when needed.
> 
> When building Android images with a canned fs_config file, read
> capabilities_permitted_only via the new get_canned_fs_config() helper
> in Android libcutils (<private/canned_fs_config.h>) when
> HAVE_GET_CANNED_FS_CONFIG is defined, and omit VFS_CAP_FLAGS_EFFECTIVE
> from the security.capability vfs_cap_data header when true:
> 
>     #define HAVE_GET_CANNED_FS_CONFIG 1
> 
>     struct canned_fs_config_entry {
>         unsigned uid;
>         unsigned gid;
>         unsigned mode;
>         uint64_t capabilities;
>         bool capabilities_permitted_only;
>     };
> 
>     bool get_canned_fs_config(const char* path,
>                               struct canned_fs_config_entry* entry);
> 
> Keep the HAVE_GET_CANNED_FS_CONFIG guard so erofs-utils remains
> buildable against older Android libcutils headers.
> 
> Behavior change: when HAVE_GET_CANNED_FS_CONFIG is defined and a path
> is missing from the canned fs_config, erofs_droid_inode_fsconfig() now
> logs an error via erofs_err() and returns -ENOENT instead of aborting
> inside libcutils's legacy canned_fs_config().
> 
> Assisted-by: Gemini
> Signed-off-by: Jeongik Cha <jeongik@google.com>
> ---
> Note: The companion Android libcutils change adding get_canned_fs_config()
> and HAVE_GET_CANNED_FS_CONFIG is currently under review. I will follow up
> once it lands (or resend a v2 if the header interface changes).
>

Thanks, I've just applied since I have no Android env anymore so I just
trust you guys (LLMs didn't find anything either).

Thanks,
Gao Xiang

