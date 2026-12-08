Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1930606A32F
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 06:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmhDIurt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8Sy4FKNz2y2B;
	Tue, 08 Dec 2026 17:39:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711954;
	cv=none; b=WOwh6nX01ERtnSf6Xb9scSHm85oXdGyMpX9ppZP6qhLRXg35MMsQtz3+0fsgyD66R1awBhZ80H6MP/73ESf2R3LviuYnPtuD+MxKmMzwk8XVpwsWPvRgDx/Jl+1MnDAccAprP1JAUd+W7s+DYtDd5cIG2fCZYj+R2K1YjZmXsdBt1Uyxmnj7W/A1P/Nq7VFRVB+zNEIGtQ04mkBGEXJHrDz3v/Pwtfs4EVzgmFvPzQPqpkXrZtCb/+OR77aHIb95/JEthG7VNoEtowgn49qvApV/Vchj7yj+p9vHhAnvVlzAByaysZeYuWE0xYpc05jHMsH3RauNMGJgSXGb2osYOg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711954; c=relaxed/relaxed;
	bh=eSBt55Og8ooFbAyZRO9EuDv6tr0ilVB7rzeaQWAO42U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RzQYGhoUVP9cPZoW6tDxlLH2e0rOolihTzX/GJzqO2TXoPRZUK/6hCERfRXlrbl15YSmj5DxAhBTdpZUYvnQFink9ZpL2NnN1kZQ/ULv9sZeDYQs/HDQ9WmBsXxqJzHKbWgmynmScnsAk1km462+Qd9HcTw/93IukKTisHek3ggMOU/62Q3rk647m7p3qXrNLfvSQrmFMVrJ1NvFdIh+c8f4gQfh/GX9ZSpZVvod5+cVCuCAJ+YxQ/jg9yH3ty/1FJhmn6M+kSVuk2FefzLodwQrbJsnL8cupDGfSZ67isXv75dRav5aN3KOuQYGxCkGyWGxaslOzpFBIjGNvvYSRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmhDIurt; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmhDIurt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com [IPv6:2a00:1450:4864:20::32f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8Sx29qBz2xqv
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 17:39:12 +1100 (AEDT)
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so30088355e9.3
        for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 22:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711949; x=1797316749; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eSBt55Og8ooFbAyZRO9EuDv6tr0ilVB7rzeaQWAO42U=;
        b=jmhDIurt1y0JHgokVRGp8ZmqdMhGJVU1g/cyasoKwVSJeecBi8Gus8de+f0U8uVdaR
         HZdLWtd09uM1PHBFPbFbWUEz7AnW1Q7BymgN7MV0tc2IerwZDGcXg8NIQaS0lVh/Wkvf
         nvbR6uvRg4XmIFo0nNQcRt+rVqL+B8S5tMVjt6vIP7RuBee/D4ksOFGO2Ijsff1Vw3Vx
         5yReBNlXdduIf2t7ilCF881U8+Mjt+vbNNsUoS830mU8zBILhQShUWwPxPC99+wYYPtA
         T318EbJritXHBjs7lBPyNZXq5mwwGEqAOdKd29MjpkJVZd9vXDBwhSv7yAmMz0zUVcqf
         ldRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711949; x=1797316749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eSBt55Og8ooFbAyZRO9EuDv6tr0ilVB7rzeaQWAO42U=;
        b=wrNYDyillbfVuaUsngE3s6O8WR/eR4mhCtHS6NwNR7ZY3KU7Edoe62RjfDlxBMHIsz
         W1THaFjtGS64J5rnJ8Kjc9r4W9XJSlf3WPDAopDS7y2HZPg956gTun8wNRF4sAJ58XFB
         tmd9YBixLMxvsA2R0TD5Bo2r6FpT0K/SlnhtOixquo15g7RwoppAIr2qDsjBpGbRJw1F
         6/P8lkmoNzxRYowl80MSFtPL6Hs21dx8mduP7gpOLnDhI7711maUvj2IHxkf40QBGZ4W
         QIYcUidARGl4tAB4tKJjQ5j1ZDJJ7i8nprY4jdh12rlbItJ7Pr8OxlFISXj60cYuWlPy
         2UTA==
X-Gm-Message-State: APuU4Z8W0NaVnqExj4ZKqbo4UV8rwNor2q6tZh44Vz6zuQlIlCPx/MUD
	mT6DW8UqoOXWFZBO2YgCZl5MPamTbZlJ09NjQoxpnsHmrFjFAvu1YyPkrqUv+A==
X-Gm-Gg: AZFdTZd3VHIB2Md7CpA7OGzdJ0qHOR2yKOb6izLbbFJHllo8HWREMH6j5J5WhYW2Kvz
	Tzk41NrMro6uvpXhEEVMpM3hSIqV6mC2sRfOfhATzivZvt6BKJAh+EDvn9fxrLmby3ZDIxDACqp
	+Md02qz7/qe3cqsUVJ+r/mCJHBLclyDeVVPadm6DaHMQJSScK/nwqGH6xLHsi+HbRY9wkhSJ4fA
	WBTVZ5Ymv5razfnz4rdxHbiWkkuculUPk7AADi4w8Q0BDlbo+z2UiGyupQMn6pbDU3bD3IzKkro
	rj1qopxx6gOV5xmLjNCGh016wM1CjCYsFyP2FJHL9XB92y+BHrS+zOBMA6iO8DfSfMM9kLHhXDs
	NmQIDNjoSpPbmouGi5fq+6cm00dYlK4/bXXL0vQmbCK/VxZPpEZmKNNXUhr9iO4+J8P/En+brHW
	X4lgdxqyTOkYF/PLtp0gjMdUw9UcARYUBgi9Sq41O8lyC6fNSnH6hJbgkOFeFWFlz2qJP4GCt1V
	kQHRKbeDvWAIbXOytkpnxrtxZCoE6NuzTYSy2KKmm1g+ppPzZXakZXlKb09vhVgYhGCi9WifxRm
	alPe81pdmaG3FaSSszmVah1qQIhSUFwOF6xmrIJPoyL9Cil8b/u+A+MZOSCYCrmeukG34g==
X-Received: by 2002:a05:600c:1153:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bbeb8d50c8mr181321935e9.22.1796711949138;
        Mon, 07 Dec 2026 22:39:09 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm46993425e9.14.2026.12.07.22.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:39:08 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org
Subject: Re: [PATCH 3/5] erofs-utils: lib: tar: fix xz decoding of short reads
Date: Tue,  8 Dec 2026 06:39:07 +0000
Message-ID: <20261208063907.335153-1-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axXGRsdAd3wJGYMg@XiangdeMacBook-Pro.local>
References: <20261204083207.1068016-1-mike.malyshev@gmail.com> <20261204083207.1068016-4-mike.malyshev@gmail.com> <axXGRsdAd3wJGYMg@XiangdeMacBook-Pro.local>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gao,

On Sun, Dec 06, 2026 at 09:32:06PM +0100, Gao Xiang wrote:
> <quote>
> The short-read fix makes sense, but filling the entire output buffer can
> block even after enough data has been decoded for the caller.
> I tested a complete small .tar.xz sent through a pipe while keeping the
> write end open. Before this patch, mkfs.erofs finishes successfully.
> With this patch, it waits until the writer closes the pipe because the
> decoded archive is smaller than the 32 KiB buffer.
> Could the loop stop once the buffered output satisfies bytes, while
> still retrying when lzma_code() produces too little output? I tried
> that locally, and both the large xz archive and one-byte-at-a-time input
> cases still passed.
> </quote>

Thanks, that is right.  I reproduced it with a 3 KiB .tar.xz and a
writer that keeps the pipe open for a few seconds after it: dev
finishes at once, and with this patch mkfs.erofs waits until the writer
closes the pipe.

In v2 the loop stops once the buffer holds the bytes asked for, or at
the end of the stream, and decodes again while lzma_code() gives too
little, so short reads and one-byte-at-a-time input keep working.

A plain tar and --ungzip have the same problem on dev already, since
erofs_io_read() and gzread() also fill the whole buffer before
returning.  v2 fixes them the same way.

I'll wait for comments on the rest of the series and then send v2 of
the whole series.

Thanks,
Mikhail

