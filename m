Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3304606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 15:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrP0jprv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmqjc2xjfz2ygL;
	Sun, 13 Dec 2026 02:14:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2001:4860:4864:20::2d" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797088468;
	cv=pass; b=f0noXmcmoCcwyDpG254cww2EzNd4eOr/DupxXWSzT4HoaS6nVQA0fqmLKDYiYi2w7Gk8o8/M9iRWAV49LEszbRj+KzuBn4Z9afjg0UqAeQq5w8QlC+JbLskmGuF4V/vzS7kv0h33GsxTxq7eDipIsAyFKttktvO2IKfudYuw5MryCv/mhKYU7/vmrFCXhXkamqnj6JWW8DdZGOx8gDs7aJZcj17Hd1A98VUlPDb+KcT4pm5J9XngMwxhff1zRizsyUpF5cBxzhaRrDBycjkh6obaGlUEDcVCUwcfSrNwweKOsy24ywLhu/8xKHKuI1cZ7xXkwg1gMx14t2vi4Z1tZA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797088468; c=relaxed/relaxed;
	bh=jO73P8qY6IKB10RGgy/VtZoouBzcZgCQsgcMBDnXpCo=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=YHpLycKADWCGgrtYrAOXOZdoC+zSSWmAFIlmil6B7ll4R8BKvkzWsl/bnEnHHnrvf5hP6dSYaE0z9m/9HHoLuOFxcJvKs184UPtv/g9x2c5HPS7Q6pgnTMs7szXh6ODxW+C2uucdK6iOGnYQEH7xx8NQRCLoYxpKA+94ON3HA9BSH2Qdd/9XNXg56v4cAPXyivxphKJo/Xt2MgjxZdCOmicyn+xJ9f1OR/3hR1e++JSF9FljutqCjrZugDNxZM7QBauUYAFaXIABViK/ypIv2Lj+YiqEU1qt0Iq6ytl0T+K1B+tHN6HGq1Vj6jpXAHGf3fLBJ56ZV1JfuzI9rt5Q4g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrP0jprv; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrP0jprv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com [IPv6:2001:4860:4864:20::2d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmqjb1QZbz2xfX
	for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 02:14:27 +1100 (AEDT)
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso637302fac.2
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 07:14:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088459; cv=none;
        d=google.com; s=arc-20260327;
        b=UVA6TkIvf48erxeG3rA5bqY5Cg/hd1/xZkKH4gz8rV9kcpTbnrafBZBJgfEfVgw9HL
         i1bXNcWLIFZCeifb3PpEPOcMLzwMdMakbvSA1n8bP0BHA4l4cLhijxBxSHyOvSIfCDgI
         j52kTIeOyUTfQR9saTgeOBRgf4T1ra8Y99N5CpB/W7N32XfE/aW0kDQx1t5wPssErhEw
         wKegBIgDT695Qgm9GbkTdYbU/pSWYgf1FnsbT6dyWJNysMVpHBA5/McVGNOrI0HM8f0m
         JTnzWOyytUAvy5VXbhrCmQimHNgO3ktFgtxdiEvhg95kzRTBRcC/dOJmgBzX33uPnhon
         0BoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jO73P8qY6IKB10RGgy/VtZoouBzcZgCQsgcMBDnXpCo=;
        fh=q8g0SOuIbCSnIIlnuJDI2hZ924/KNrVaW65QDhDd3rE=;
        b=mIQXA7HW4QfFMGkLDsmBWh1DjmDZj19MnHZEctYb5LLxrpYgaz9/dlDs/s8sQ7UImL
         ZNl1CnqOD/1Kug2UYbMfRQe/pjEZFpOWlz8mJR0FiO4AxjnnTnXdwCS/U2uktHBv3ULT
         6I2Wg/MDGYNInXpTpYIbHHNVYy+Zx1vb4Yy+d/R7yD6EKUQlxjlDdvz2t/8M5Ihn1Izq
         xEC1IwT/rxPo6GC5o6pdMUoco65bEasFi8Uvk6ZWMUYpQXnDE2JlFo09PihJ33HpzMvX
         o304OiP9PszZtCKlM30/G3i0f3rdFQmKWsOg03pnl3PxYmHniTbjwtctVpqxjc8Dr23e
         nKgg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088459; x=1797693259; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jO73P8qY6IKB10RGgy/VtZoouBzcZgCQsgcMBDnXpCo=;
        b=GrP0jprvIFY1pVndogQLIlxAt0NAb7HEvu+Tt9IztZ4ftxcuV+e/BtGxNLwreObL6L
         jYnKDZCHqKop3J4qT4WSd+nWOyGcc36P1cCDf6Osi+aeeR+Ru0X1O5sMZPgTySDSp/DW
         47cp5tuXHov4T7cPpqh/6tB1D3ND+wuWG4s5Z3jKVLBV/Bvd+h5kW3zi+L5CSp//s/p0
         p3AGww054Xw2ZImOGBwdnC+TXq/2N3EitLxIWae9MJLIHYaiNr7ektu9tf6rWJCN2VaY
         nkKnTvGxwZaitFxdZBEZXJNUSSQt0wiX8X6dMdzamTt+ZlTE12fS3WsO9YtKFmo0jy9b
         8ygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088459; x=1797693259;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jO73P8qY6IKB10RGgy/VtZoouBzcZgCQsgcMBDnXpCo=;
        b=JrybN7GdAhngJrNgOhapzA2UQkKJC30qsjZky5238n3MMCDS2tvce2JWLcESt0idoI
         viEvtYVr4fjB7HAcGX3NZUEW7ITpdb123g1RScrQrc5ETt7xUor0iEOZDMSwFuMYa8vg
         cxktJZjSJELSzHcs2ohB13hPsRknIJyoz/5kmVXZovas0Lr3oYQmLGvmnkXxKoUSbIIO
         atGwqHoCTGtj6puy8cSZn9PomJlNCPhlJZpufDPM9R4hM8fGrFR7qoHmbZrFPdNyXHXZ
         mdT0D116vB8Led5dePoO9tdeHraYDTgnKlmfojpqNEz0H2WzsAxGHjPX1TcuVt1UKrhz
         1AWA==
X-Forwarded-Encrypted: i=1; AL+hErHdjKhBFVFcs0b/RXOfRPCVAP5ysmpyrdosHbmOeCBfhs7oe8iNBdEc6k1Ay5dqPVN/8ElaAqJtJB+f9Q==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHTCKN9OJAEKGuuTo58DYj5c2anES9/tp2Fx5W508rQkGwVvMje
	FVK1d1Cq8gYOFiRXR5aV+O6mN6x9D16OzPJ1fDePy3jEo3DaDS1cZAwWhDb8DSf4ghn39664DGB
	8aVoyl809eTON4FD8F9LeDBwCFtHUm2YwGA==
X-Gm-Gg: AZFdTZeAhN2VyP+0/lce1bnjlskezaZf9CK95zPA6HvQ6TgzhxtQ8zjyL9DN0D+YGJQ
	n2bx2NR8/GihQQHYgJrnYzq40WFAkHfwKiNCaWIw25qtGVHt0ICN5vr4sKtd6D0Fo59orUZKIIM
	hFxpfkJ1OYN7anqQfvUb1/ocOXa37n3ZIIBCPzX8M0pcnLel5rlWMWyZInwc1La/Dqv+Xnyho9i
	nJSHJVQ/tEiaA4eBsHWnXrDmwrr3jXnbE/FZhs81ma0YgfkgpdiSWCKxlFe3fGrKZRBGSY5IlaM
	v99bWORwj9+3mf4DvjTo+IpdloZot2xUKjySnW69IPbgMsjc7rGnhpmGFwJTWufpjaJXZsIcCxa
	hk8UzG7WVH2JW2FN90VE7EbAKfc4WHWPvrSuOB07f2QQrLw0RJRFl81cc0pxzEcnfgxy9BufkY/
	eAd/v7K1fUFPnv
X-Received: by 2002:a05:6870:c49:b0:49d:c3f6:4191 with SMTP id
 586e51a60fabf-4fef3355010mr1042835fac.18.1797088459451; Sat, 12 Dec 2026
 07:14:19 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 09:14:18 -0600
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
Date: Sat, 12 Dec 2026 09:14:18 -0600
X-Gm-Features: Aa3M54pI1B2L-NIfgk7d6IDhX8rJ8zXvtXylgh7s7dRmU_NMl3iLGffnQk5J0sY
Message-ID: <CAK_UmHREtNo1Ro5Q8v8u6xAAE9o4UQuvN75Cb28XTBWU12AbJw@mail.gmail.com>
Subject: Re: [PATCH v2 00/10] erofs-utils: lib: tar: parser and input reading fixes
To: mike.malyshev@gmail.com
Cc: xiang@kernel.org, linux-erofs@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="0000000000004172dc0662714370"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004172dc0662714370
Content-Type: text/plain; charset="UTF-8"

Tested the v2 series on the stated dev base (5f61b0f).

The series builds with zlib, `make check` passes, and the gzip test suites
pass (24/24 main tests and 15/15 extended tests). I also checked the
held-open pipe case and malformed/truncated gzip input: the importer
returns without waiting for the writer to close after the archive member,
and invalid gzip data is rejected.

Tested-by: Seikh Imran <seikhimran1010@gmail.com>

Thanks,
Seikh Imran

--0000000000004172dc0662714370
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Tested the v2 series on the stated dev base (=
5f61b0f).<br><br>The series builds with zlib, `make check` passes, and the =
gzip test suites pass (24/24 main tests and 15/15 extended tests). I also c=
hecked the held-open pipe case and malformed/truncated gzip input: the impo=
rter returns without waiting for the writer to close after the archive memb=
er, and invalid gzip data is rejected.<br><br>Tested-by: Seikh Imran &lt;<a=
 href=3D"mailto:seikhimran1010@gmail.com">seikhimran1010@gmail.com</a>&gt;<=
br><br>Thanks,<br>Seikh Imran</div></body></html>

--0000000000004172dc0662714370--

