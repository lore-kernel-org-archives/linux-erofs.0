Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D7E606A31D
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 15:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKfglPRk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlcBR2L9yz30W9;
	Fri, 11 Dec 2026 02:31:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2001:4860:4864:20::2b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796916703;
	cv=pass; b=TTtypee2Unkijv2hJrkmdRALNtt4EEeZRmBmRylkmMNKakurY4cbGQeMFJ6xylRykpoDQWG/oiBd1mWwfBER7uOxr+g3kSsxyZ7Ip9NG7JYZ4fAoHiThtnMsjOBwZDGgwWuYbT7X1uT57+JKrFXjSXW3YiSCA+1xNTWGvjAJizRIPB3mK7BUFUggW5B1HaSPxSuNzJyh24XCkibx8tO/YLY093eZAA1JHaaJ+DVohIzMeW6MHBo79JJ3BbUM4CBCcfHud6Sl9JC4wQwRGmOw7nPOrCU5tynTgvKdQnYNM9fkduzGCq/6qZxappu6Nbw3XqJvsVYnPM7cBL0gT1Vnrg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796916703; c=relaxed/relaxed;
	bh=6Pq1zUp0LUqt6+KAPvCZQfwox8UeXFZL2Fpynx8+rHQ=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=QCGr0qc6Cor2Mv+AYsGJIZyoTMq3vC0iEp/42K37GRsrL4rcenGJ+fTrpOKo9HXTUdexoSkGecrok8uNIObnuZcwcQnSBIzpBXfhyp1Dsg+M0Dwb8vYN5Lo8o/UvhrkljjUqKC4c/hz2qeKg16LtU12zpcjqtF+Elj4rFTOBqTLxO2iJNA+cZJWJJ6WWym63Sh2R09UY6Za5JG/5dACClAqMCw66Hqz85liRnXVcp1k2YrD8GbpvGeXpdVdoDzwSvqIpgRtJjixLLKIilLk7DXynF71C5wMMIfkOKN6om2ev2WVRjzaYsMZeyGm4fjIAlu6yix3YiSrnoO9LurvQZA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKfglPRk; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKfglPRk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com [IPv6:2001:4860:4864:20::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlcBP25Wqz30Vf
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 02:31:40 +1100 (AEDT)
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-4d37b7b345cso1369216fac.0
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 07:31:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796916692; cv=none;
        d=google.com; s=arc-20260327;
        b=jzs+f4/2MH0Qe8xSdraJNvm0fq4uBiBfUOWqYcAioNIaIerHC1ergi+hFfWuYKnCtw
         NhF6dtzksloD3kMmAKd1KSGAg94Zt4IKTFJ3DbcWOojS8G8kx2L+8g30wx4GaW80YxOD
         q3xZIBoTheCUHa/Y8NvAhV30q921djFUHRXOlUlEHpSJuNpWxpXXSceXlfEWqIQXRoLR
         wZIo+hJHk++CkNvruDyqt713k5yp0aOlgGf3N60C4lo4YfiNiY6cPNbpPZbXI7pQS+5V
         WLsmlVtBNtNXHxkIzgPESUQJ/CA9ludKKNJpGm9L4Kw/Fs1gvGvJfadyIYZktE8ZH4Cs
         ig9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6Pq1zUp0LUqt6+KAPvCZQfwox8UeXFZL2Fpynx8+rHQ=;
        fh=wOhGMmq2KH+KOElLlPuS8ws9o9ArjDb4wH58JVHh4Vg=;
        b=n5UCA64CAjxoX/02oT1epkC7Rki/hiJegVyJlI5TCVfQpdFFMVO+sQ4Zr2VzRoSlif
         KUpHM6E1WrvBr4P71ktwK2mfbd5iX3e41T2CpgeF9EcK7K9EHH6noVronKcHTwY4flHf
         g3Bh8Zd0+muYV/alWMCH+b7F8NxmFoJrBebMC/oJzoD2Yu8hRPvzZNIDZlVHLD8RorbS
         K664c1Gh8+ncDfuCHr8G/vcX/F/8/JmYlakt7cQJZHHVgBBsVTGGEPnkwo/oimm2FkDD
         i/ho9cbFX9Jo2+4Sj+vxH5LxCdRSTb+uhQFt3cb5t96Ze6p7jcjr1tMupDC6q5hM/2gC
         3SXw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916692; x=1797521492; darn=lists.ozlabs.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6Pq1zUp0LUqt6+KAPvCZQfwox8UeXFZL2Fpynx8+rHQ=;
        b=XKfglPRkziSSYsOlxBLvJTzKjueoohwsldFEHF/JdSuwRSTWVArW9xM2zgcz3z5Vf9
         B4DbZKmqrRp+eRYrConRpkQg2tl/uhRDtTZ1ZzIpLziWGIyUFwOtOv3Bm3U8fvD5U3l3
         y0ppMAydG4+Xmk8SxyupV3p5WhvvgbrW3KXd3qrx8H+nq1WnVqNswucZoMk/fOdc61W3
         PSQv+7xh7FzSpkN47Vb4QFwvuDj1DHiRhliyGzIGHczP8YItF4AV7FGYXTvMf4Opwc7E
         BEEH/Po76b/prUiZruP4rrNBnuksKHelmhnZ+MnzvoBo2saWQL81AcfRMmXQ7WyIGGh8
         n0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916692; x=1797521492;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Pq1zUp0LUqt6+KAPvCZQfwox8UeXFZL2Fpynx8+rHQ=;
        b=yzD49x9jCBSEF9FHTZ+GxCaxgFx5Czsc+dEgFg+t/Z/XjaMg/nw07fadSKXQklSiBC
         H27oXnTSdLS3jl07XMnFqG3MUem2e3LDP0RIhuwnbFgsKxL9r0c1occ3k4pDdt2YTtpl
         23moPbWu3XXWYknHmzusFU4I1HZIz2L/hQLJnl17m5TyC6kB7Gp1ls6A/ln8+fEJd/ys
         D7VgDPuHk1NHo7MlmZ122nj7YjaBK2q0UD1n5/VSar6ljoje93MENfaSQMoYdbvOucDt
         +sCLRYYkocJfPnl6RwsLZUAgWuLKVevkbPWY41S47EpMB4ZEhAWFr1PRRVoEkdDTHNIa
         CfvQ==
X-Gm-Message-State: AB4q+uEfClhZdl/aUQAFnC1+fIyL1FlJyrMVQCAQRJueMFpQsYym/k+c
	2u/i/l0E9vn8HSKZhfKByLHbnzec3kr5ToWKe8QSHjfQDX9IKsI7lZ8znttqmLzZwo/ckyReJ3W
	u0mJywi8OLphPxWphuAtKjH1162GZnYGN4A==
X-Gm-Gg: AZFdTZfaevC9gbHFoL0keBNtAEv6DGV1w8Ir0FuOg+cuxVfJ9nkitEYxDR42X+Yo5c2
	QF1B4kTIvlhwZF67BZgt+AOuBuDG2XQzUGD68ZWPC1WbQ4mq0pU8LYbly23M0Zk4nReIyw9Ya+s
	TZV3xKme8wK4I3odxncetlzYqoDBtS6WA17swPABzO/VjvqTnW57SgeR+slkzLNrgFyvhr7JuQ6
	zatH/8AJ9Gh2OcNNkBQH0QwsvqcXHqms+2yuXdv37fkoGYypYzjkrY64eKn9elw7CUL7ZjLgsOY
	RU3UweVGVV0mNBGWaBST0qRWssmGWzJ2dKpulR/0KCSvTbDMsxbx0ZDwWMoWMS8A7rGxMxArkrK
	RR/+6QXeE72gQc+y+qPmyvV+J4ePTCJHRDSQ=
X-Received: by 2002:a05:6870:b3ec:b0:493:186e:b51 with SMTP id
 586e51a60fabf-4f512cd45f2mr4858511fac.20.1796916691799; Thu, 10 Dec 2026
 07:31:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 09:31:30 -0600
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
From: Seikh Imran <seikhimran1010@gmail.com>
Date: Thu, 10 Dec 2026 09:31:30 -0600
X-Gm-Features: Aa3M54qTMI009glJNR6Rmrl26YJ76z_XAxAM2Ag2DNbtLTBul1aeDzDpTZ8ZD2g
Message-ID: <CAK_UmHQ-87x0TAByOptTooL=bmNjdVpbDxuoFW9V1yvuEZ-fcw@mail.gmail.com>
Subject: [PATCH] erofs-utils: lib: zero spare space in metadata blocks
To: linux-erofs@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="0000000000001b12f0066249455f"
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,HTTPS_HTTP_MISMATCH,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001b12f0066249455f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I=E2=80=99m submitting this patch to address Issue #38 (
https://github.com/erofs/erofs-utils/issues/38
<https://www.google.com/url?q=3Dhttps://github.com/erofs/erofs-utils/issues=
/38&source=3Dgmail&ust=3D1797003090505000&sa=3DE>),
where unused space in EROFS metadata blocks may retain stale data when
writing to a target that is not zero-initialized.

The buffer manager writes the actual contents of metadata buffers and the
tail of the last block in each buffer block. However, alignment gaps
between buffers may remain unwritten, and tail zeroing can be skipped when
deferred buffers are still present. On regular files, this issue may be
hidden by ftruncate(), but block devices do not necessarily provide
zero-filled space after discard.

This patch addresses these gaps by:

   - Zero-filling alignment gaps through dedicated buffers handled by the
   normal flush path.
   - Ensuring block-tail padding is zeroed even when deferred buffers
   remain.
   - Explicitly zeroing alignment padding before compressed extent metadata
   is written.

These changes aim to ensure that unused metadata space is consistently
zeroed without overwriting valid metadata.

I have built and tested the changes locally, including reproductions using
pre-filled output targets. I would appreciate your review and feedback on
whether this approach is suitable, particularly regarding buffer handling
and error paths.

Thank you for your time.

Link: https://github.com/erofs/erofs-utils/issues/38
<https://www.google.com/url?q=3Dhttps://github.com/erofs/erofs-utils/issues=
/38&source=3Dgmail&ust=3D1797003090505000&sa=3DE>

Signed-off-by: Seikh Imran seikhimran1010@gmail.com

--0000000000001b12f0066249455f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<p>Hi,</p>
<p>I=E2=80=99m submitting this patch to address Issue #38 (<a href=3D"https=
://www.google.com/url?q=3Dhttps://github.com/erofs/erofs-utils/issues/38&am=
p;source=3Dgmail&amp;ust=3D1797003090505000&amp;sa=3DE">https://github.com/=
erofs/erofs-utils/issues/38</a>), where unused space in EROFS metadata bloc=
ks may retain stale data when writing to a target that is not zero-initiali=
zed.</p>
<p>The buffer manager writes the actual contents of metadata buffers and th=
e tail of the last block in each buffer block. However, alignment gaps betw=
een buffers may remain unwritten, and tail zeroing can be skipped when defe=
rred buffers are still present. On regular files, this issue may be hidden =
by ftruncate(), but block devices do not necessarily provide zero-filled sp=
ace after discard.</p>
<p>This patch addresses these gaps by:</p>
<ul>
<li>Zero-filling alignment gaps through dedicated buffers handled by the no=
rmal flush path.</li>
<li>Ensuring block-tail padding is zeroed even when deferred buffers remain=
.</li>
<li>Explicitly zeroing alignment padding before compressed extent metadata =
is written.</li>
</ul>
<p>These changes aim to ensure that unused metadata space is consistently z=
eroed without overwriting valid metadata.</p>
<p>I have built and tested the changes locally, including reproductions usi=
ng pre-filled output targets. I would appreciate your review and feedback o=
n whether this approach is suitable, particularly regarding buffer handling=
 and error paths.</p>
<p>Thank you for your time.</p>
<p>Link: <a href=3D"https://www.google.com/url?q=3Dhttps://github.com/erofs=
/erofs-utils/issues/38&amp;source=3Dgmail&amp;ust=3D1797003090505000&amp;sa=
=3DE">https://github.com/erofs/erofs-utils/issues/38</a></p>
<p>Signed-off-by: Seikh Imran <a href=3D"mailto:seikhimran1010@gmail.com">s=
eikhimran1010@gmail.com</a></p>

--0000000000001b12f0066249455f--

