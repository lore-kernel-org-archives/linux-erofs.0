Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBB6606A322
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 14:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOBRj3dQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGn43wMPz3chy;
	Thu, 17 Dec 2026 01:40:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::529" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797432056;
	cv=pass; b=TCFYWusgnU0oyDjwBhK37flasN/BWW+1ZG6Q4YbWH/bP7CO7qmw6gD+onRzXyrt040zLhiUpQLDz843PVmPtBoKK1nk2K90azu5ObraR2CuB2aLsWXgY591P/N0+ITTIoSnXayZYqLWQKm/cIckQCREtUhWYHoB07FSWjsfDtbU1XFp/a5DUxOoW0DuxFYz2SNGscUHnTXREdDgvFpQq/lxHr72oG4r0PrcnogrVBOBmdzjG69BJa3nLOQcaEaByyV6DEGXgtDCcV8Jud27RFOaiB254zMwznboRd7VhrTD9SQTyJ/BZiD0VXcRxmBlXed/UIW4XBO/gTJkqemLJHA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797432056; c=relaxed/relaxed;
	bh=eCL09UckN1/zc5v1FL6vDrvtba3kyZbzv+2PKYY2Wes=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=VLfHHTYoRnAOTBWJhCjX75m/RzcAo7JCmbdKlaoPmK6RnegqbvhccOMA6hdRzaraToKrl1bV8nKTpibMZk2xy1G8Ib4RfnSdIs3n8/1VMuuCufv1GlNY8KcmQwV7BYiR12jA1QjpPK2VXZ+U46a8MsDSpRZynqCIiQMkO1iPaQspDiyG3zyC7Msfa3SYy5moSmV1rKVT+fTIriaU7VSvQbgRXEPWrMrtcErSOjmi9gLL5Pl+6F6uLJ2NWFJUbZKCwYd3oKJqv+7gVe48bdrWUAxf3sS6enCkrlsdxUuNCTEqu8gwxUuYB0yAQIoBr1UVuLhY6XTGwfeqoJ8Obm+WGA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOBRj3dQ; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com; envelope-from=kartikeyporwal1106@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOBRj3dQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com; envelope-from=kartikeyporwal1106@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com [IPv6:2a00:1450:4864:20::529])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGn30yw9z2yFC
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 01:40:54 +1100 (AEDT)
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2397174a12.1
        for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 06:40:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432051; cv=none;
        d=google.com; s=arc-20260327;
        b=Zl52u7wxgH5qLOyENW2F8Ouq9tSBTxw4bj8Wsr2q06tT9gdgd9fuoutWo6MyNz+5Qa
         /mU/KVhm7ImEDFyH7Psqn4DXT3xuwyHjKMbfCwE2SVA11JRpn/5KDTHifK/2ZDKOBjFo
         /Hyypy32/aGDdlyjP8KfO8klQQJD8H0SGjWQ5OcS1KU+ZyWqGDw/hwhdn7B6sH8eKETO
         UKkwXRbl7uE7O5ivxUjHmGeuVCqT/pZuaNrsXkDGrMDldh5oS2tvvFcTZbG52wr7M+4D
         oKNHOlj0xdbmjOXGcC4uywR6gMX3PUz2IVArai5KwxbT6m4MARuPn99Iqs8vxqjhLhFK
         MQKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from:sender
         :mime-version:dkim-signature;
        bh=eCL09UckN1/zc5v1FL6vDrvtba3kyZbzv+2PKYY2Wes=;
        fh=wOhGMmq2KH+KOElLlPuS8ws9o9ArjDb4wH58JVHh4Vg=;
        b=mYLMgpuBTZRjJTWRA1p+yYRVIsA++PVeP0/qDJL4n1MwBf/RAbjC/2eAzLgAU0z11Z
         MzehwdFeL8IilABPlWbtnD6eN+aZ0W2apubBLyuP6Aj2zOu4h9iDdRvHk6JwbUA5dewg
         aRLyU6THoD1tLLTvxXtCPdfZkJ3FVNNP+y8APP/gnJuY8eeTvU99ykp1n3+6Pt0Nt6oa
         hq0CDTMGhpXWXm4rcZUQpnB+fc2ApfwLPcRr4UWp2JvxbUC/CEX/RKx6mKn1MC4+oNvl
         aNND7WySAqX+KhX+GDbKXNEyRlsG2liSgfqLBbMQ07g83eNRI03mzag7qvRkBBET1AIu
         lfjA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432051; x=1798036851; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:sender:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eCL09UckN1/zc5v1FL6vDrvtba3kyZbzv+2PKYY2Wes=;
        b=rOBRj3dQM7HFtc1JFvvIs65Mib8TZOj6MFi01UYVksFiwITymKysxm9HspNGixgR+9
         2rYbLnnk/ZjFafF7Z+i2PpWx55E+BjXSYv6kg8NDHwrLCbescqVSpBrVRVV5FaKY2CdV
         j/nk1g9JbnZzckECEyOwb5wRFg/ByqIkDKiE5Tm5oOTVGoL4jYDt5mvfx1G1nB6erESK
         NtPM4e2F4pGDbSsVqilangRmhovrEeO1QSHrgoAn17XBLErm67R6YHBzclZajXKQadFM
         kY1759z0yidjy2xMvGa0WqxLeRFwzZ/uJY+XpMTEyuKaZ2CG0B2mTbhouHYK4VVN3+e9
         sxAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432051; x=1798036851;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:sender:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eCL09UckN1/zc5v1FL6vDrvtba3kyZbzv+2PKYY2Wes=;
        b=xSYOGSRXcpV/LaVk1owAqj4Zyf0IJUBcmQwyEIIzDPtstuwvmZWxKHcywivr8w2/7k
         /8DS4k9QuoWxnekDYu41oZvlYB3iG0mvAQwhMUR5jIA0KT5bDjdWr3dV3CNni3tCVfOJ
         wfMIXecwDYUuN+ok+8sE59cgZsoTqSOvXupKHIrxMFjxmIfqJ+D6hq6S5tiW11fsI9fD
         wXdQPyjjhvACorKCUyh/T+G4FinLTvROFyeHG63+DaZfefEANSTyA01KDhjizByIMFXX
         KOTSRUYOPQ0kndXfSZAjnf25qstGncsNHIz4ts+78xqLX0U2HUYnZJynQVb9I9Y6ZZgw
         Mzig==
X-Gm-Message-State: AB4q+uEvZ91A0Z7+XZx+oV25GaO5NQthH43yhO27Vp1SUcT7kxZ3K5uN
	ckI3lRKPjpHcipiKeElPJMTX+HYMDpU+4EVonuzY7KmGbxtfAmjd7LpDYU+fEfY2D6eghCDm6Kk
	QeRJMSMR+UKUEmkJU2fjMXXPx7J8F1i0pePN6
X-Gm-Gg: AZFdTZe2bjOHQ0NwEqUGVjGb2C+3kpe3nNnn/jrYFe1J+43/dboyocr8QPB+72enuxO
	k6sQiJz3yd0G+xUPyeGdcb8ox29LrD63PupXQfP3+IyaGw/hNbOrkWePqA63SeyCyJXLZbYGBVR
	g3LPdGD0h97QaXgrPR73dP1dID0w2cv+9xXRug2R5RXkIOFkQJt/bWGcMrr9bppz5z2MsP7ti+9
	YyePcDNDSaOCGgHwZw7XIpYqIJPOXNTjASYWKvKh5JGg9x3NJW8Adr8K1cNImmKckBtbZebP8iX
	tc4y0ABEUknNH6rG7RNmHNB0qfwy5Mor/6XZqE9avrLPta5EPDDraiKKXt77yb5bbgHGugc2IQt
	MeaQ1BAGxdRWHH6sdVGobeQ8LofPxyBl6IRs1ILatx0W4+s7I6kz9o7VMqbuY8bM8ENEAHmQsqU
	dJUvWBwWFwY39EwMMjbqEzpQt+Cj8fXTuppGAC9g7KIWsOYvWmJh1C6nzaCQ2WvW/Ouui6bKiqf
	pBu3Pt2NidyWzbybHjIvtwB9GE=
X-Received: by 2002:a05:6402:2712:b0:6ca:743e:f29b with SMTP id
 4fb4d7f45d1cf-6ca743ef463mr473502a12.36.1797432051047; Wed, 16 Dec 2026
 06:40:51 -0800 (PST)
Received: from 115674048728 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 06:40:49 -0800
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
Date: Wed, 16 Dec 2026 06:40:49 -0800
X-Google-Sender-Auth: EJW48kWNVhYlKCgRrFVSHNd7O9U
X-Gm-Features: Aa3M54o0evC-iOknv7qwtZ1adN6Hx9xZkafJ6o7u71zwt7EXY3hFMjusa0pg3hU
Message-ID: <CAGdiOZi2sLdpNhJ4WWjSP=gZ32kNnFL7EWNz2GgnQYpkLQxNzA@mail.gmail.com>
Subject: =?UTF-8?Q?Google_Summer_of_Code_2026_project_enquiry_=E2=80=93_EROFS?=
	=?UTF-8?Q?_filesystem?=
To: linux-erofs@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_20,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello EROFS filesystem team,
I am Kartikey Porwal, a student interested in contributing to EROFS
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
Kartikey Porwal
Integrated B.Tech=E2=80=93M.Tech, Computer Science and Engineering (Cyber S=
ecurity)
National Forensic Science University

