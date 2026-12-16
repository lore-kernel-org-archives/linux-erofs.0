Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E52C606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 14:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvVojOir
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGn44t89z3ckQ;
	Thu, 17 Dec 2026 01:40:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::535" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797432056;
	cv=pass; b=JETUBPXZIvzQ+beIjz0kpCGdx5HkZ6uvZduG+zDTWpeUE7C1d/ELA8pe48dKQ7a7/QYPqtkyp9vIsLsIPswaY/blt4WRv05N0l9wFuXb3PnBw6VTxenJcWA8/bEDxNdSK2EMLdeKAvL7OvTIhKh0765oTC3TnYK+T7L1CUfUqi9vAaLVpBUPm2c7aSvSy30bNKtgva8/QYowspf1NwhBpHCbkLa1CCBiqBOFM1udE9TbuinB/Zh9OGxQBfzvDDu7Lyo6sZPJCZEErDf9nNeb60hNc0fzlzKCcMcuY+ep6dOpFTim7cTM4xFUyYh2hXF6T6z5xP8IG87FEvA0Fwpwsw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797432056; c=relaxed/relaxed;
	bh=1Rb5PROjYIsRaZcntstGCxPjCV9jV6/DuHk7np4Mi1o=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=FKrTJDwiRQyzPTuzkTk72EJR8ycoYF3lwz3b8ESOmd8+fqb7B8P7m6oK9E2NIg4x3Si0F/zXe6EFQAI8ItBefyONQ1F/xqNVS9jLApmHD62reKR25smrle1PKShjt4Qh1gPw5xdTRs4EcEcC6dHgwwnrfBPhCF5TYjFwmPbMLwN1iWfrkKMEWtp4KlHrgfsP9EtYq8aaphw0f32kKGHTN9ngM+p/g4jm/Z7n7yDHVePPgQiJSIjhGD1Of4t6UzTGKBS9bEV+FxRedJU5JB/5ltYYOd9ZZWdO93f/5YeXns5WYfXKTQlKf6EtEnuO9wGJczkTR4v8hJB0b34iRqP76Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvVojOir; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=kartikeyporwal1106@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvVojOir;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=kartikeyporwal1106@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com [IPv6:2a00:1450:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGn3495nz3cfn
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 01:40:55 +1100 (AEDT)
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso145092a12.0
        for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 06:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432051; cv=none;
        d=google.com; s=arc-20260327;
        b=PfzUgHtC3G5To+qpOvKSP9+cBBlFDxgmlBpzXkkPR5FLH1Hrd5nYfLZzbfU0/P0DgD
         uOZewXSTwfjS8ZGUKiDhoFa2RTDUAvzQrCeomBY999/XObP01Sxrb28szIzFzMQrwdD9
         8ln/xoRAcGByOWjMFfqLFl6rojTpFWpE5Zj5300qbVW/mUd9iBaszogmjI8k6Kx2oHuq
         U424SEFLbUDVL6c81z5QPOrnzxwbnGxwTNEReXDCWSmNF+d31XdSYKeFC3XDAOvA23pP
         wdlClbMoKD14tMHlYnvl06b5OqXbLIL3Xgs1EtGAX1T7wn4crkPiZMXnxj7VzFLXne/j
         T4oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:sender:mime-version:dkim-signature;
        bh=1Rb5PROjYIsRaZcntstGCxPjCV9jV6/DuHk7np4Mi1o=;
        fh=wOhGMmq2KH+KOElLlPuS8ws9o9ArjDb4wH58JVHh4Vg=;
        b=C8DPeboOkxdv/6bLQhxeLonGJ3l9NvdJoq8D/yDml+oP8z8vwUfwDVG6t9l4a+a7ig
         K0TE3ISntL3c2GeAcCKX931AT3gZd6zPK0lXF+M7c6szCDmUuFEyI583eLo790mIYJLu
         KQ8iVYzoAvOQqNPnbUF9ZnyTFNtK5v4DSGI1sp7DkLNt7HYmApTmdIt30zZOfyVnDJJS
         YkgRZnIOF2WarsTThUiLO15FKTk5Rdz+7Rwea/ipfUoRW14nQ3aehX2Qeq851NLzzzwD
         s9l38GewaSLA62aQ4pKduB5X142zjEVP9NkiMcpT6z/lBl3JP72ypW9Gfli95JocOwUM
         myIw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432051; x=1798036851; darn=lists.ozlabs.org;
        h=content-type:to:subject:message-id:date:from:sender:mime-version
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Rb5PROjYIsRaZcntstGCxPjCV9jV6/DuHk7np4Mi1o=;
        b=DvVojOirLRXV41gJahsh4JI1RSvzu8AoT5mCSJTlkYUznp+YFfsR31tyCAxoX9Klyk
         b0asw3ZUJYlYm6kyPu2yjUrAOy8sRBBiR/6MOeY23A3cMxGczNFe7zqZBtAIuR4OMm8O
         Cm/mUj8AANScHbEoGtYm8KEd5k+yEo10qsxdUBgrHAcxjDk1IVceTk2+juevd5AdzO8r
         9AN4IG5TA36D/wZaL8GmKRHMEgMETDAXH2fdwwQ/q6NNTAEB1YLaM73BDPcHR7CSEhnT
         q7jPagbSXPvaEqkkNdk+9ph/1JHg8JKVfdC1TL8zZkmIZFtOH/+RHSYDsVYIVprUtlIr
         FWuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432051; x=1798036851;
        h=content-type:to:subject:message-id:date:from:sender:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Rb5PROjYIsRaZcntstGCxPjCV9jV6/DuHk7np4Mi1o=;
        b=WQSDEncUD3csim2uBuYLwxrE/MfILEv+Lci1LY5ut7c7vxx0Uiyqwfuws8MsSQh1NU
         l6SZxQ6qhmHpgB2mVgvYEsV92J2qgqkBWjA7H4USNHb+4w7w4E+27tF+FJ1lN3PEGYn6
         iqrCa56BWKOEd3iSGl1mdWaFragaPg3e7IuSoZnD/GYuSq7qvnM79NSzXS83Os4i3YUd
         OowyL7RkKzNRjvNqn7uyQokQdN8rqBaDmPi2KaB4zGiDr/8YOCCj4MqXqumgq6Qh/UYe
         VbxdKNtHPKnyEwzr1OOa2IjUUmNsRzwKYRSaR6TLX04Sk5AAPEhKxNmDmvbPun6mUFeA
         QsyQ==
X-Gm-Message-State: AB4q+uFy6TCJLZmjpgUTx2AWivsxPpnn74DHJa/a0EM8hCsncPeNvVkM
	gmIv0RJrCNt/84zpmKKRf6GQDHboudZk+txJ7wfBZJ2WG1VjTcyA1TeQsZV6e0HuvIQYGOeeE/+
	Dd1brnTvpM6SRVYiZLz6D8everGEOiEfpwHTZ
X-Gm-Gg: AZFdTZe8vEa601tGY7TQz0OAsijFZQBFrQMpZtNuXbFNV/pgtypkgcA0qdKhpfCMO54
	IsOski0kx3SV7lh/AHxoXvE2YeLWDZsVyJKXqrhaY5RFo1XS6XHhH9HbtreJ84BjFUEmD9g0fD1
	1SkeviMpVLYz9axQ6g0khBnS5snI8YRAK8oAbJ1g9NDCd7Y3oRwoMYfiN17GH0xvkIH3ZcyyTkb
	pQdAAUHDiUTfhGmJx/QQLvBOXqOJEKfoxrFmtOOgF4AFiy7BASshtpDjf5Opjo3XEoK2J9ErJUr
	iaXdYe09iCGKebnMF3gvjaOOzGpymtJKBkz4w6PVv1wgoHLGMe/2jBQ/adg4/wz0o6xesBvZbrx
	t2/Yipae22kBXxGnNo3xQW47hZs0acaSVPG7kWPNmvvpMvUZnFSLWIU5Ea+VlWVXYBpToXWiEoQ
	0qZ/mz7fc8c1MJxH8sXGXFCM+5XoIaiHc/472YqCkpfxEJyNGS8OtnB2esFB6+AGEAxmlKCURM/
	T6ZE/T48pAvhKN2wLa4SPVINzo=
X-Received: by 2002:a05:6402:501d:b0:6ba:1355:1b3c with SMTP id
 4fb4d7f45d1cf-6ca92c6b6bfmr159123a12.16.1797432051091; Wed, 16 Dec 2026
 06:40:51 -0800 (PST)
Received: from 115674048728 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:40:49 +0100
Received: from 682589531870 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 08:40:46 -0600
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
Sender: kartikeyporwal1106@gmail.com
From: kartikeyporwal1106@gmail.com
Date: Wed, 16 Dec 2026 15:40:49 +0100
X-Google-Sender-Auth: cemPliUzTobN5_bpkumIQJpHAhs
X-Gm-Features: Aa3M54rzvYdF0zKtbziyTvWkWidbRi9awcKMp6pb5jS34zH36qSB7DAWBwYzZQ0
Message-ID: <CAGdiOZjNyyqMtWj1HdqUKva7BJAV9HRSRN4GVjP4h7wkiiQLyw@mail.gmail.com>
Subject: =?UTF-8?Q?Google_Summer_of_Code_2026_project_enquiry_=E2=80=93_EROFS?=
	=?UTF-8?Q?_filesystem?=
To: linux-erofs@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=0.5 required=3.0 tests=BAYES_40,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello EROFS filesystem team,
I am Priya Verma, a student interested in contributing to EROFS
filesystem through Google Summer of Code 2026.
I am particularly interested in operating system, containers, android,
filesystems, agent sandbox, and I have been reviewing the technologies
listed for your projects, including c, android, linux kernel,
Containerd, gVisor.
I saw that your project ideas are available at Ideas.
Could you point me to the current contributor guide and the best way
to get started with a suitable project?
I noted that project discussions take place via Mailing list. I will
use that channel for project-specific questions.
If you have a project that would be a good fit for a new contributor,
I would appreciate any advice on an initial issue or preparation task.
I understand that participation and selection follow the official GSoC
process.
Thank you for your time.
Best regards,
Priya Verma
B.Tech Information Technology
JSS University, Noida

