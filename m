Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA1606A32F
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 15:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5OthDez
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlcjb0wJyz30hC;
	Fri, 11 Dec 2026 02:55:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::329" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796918115;
	cv=pass; b=IuwG5h63vu7CxWYPVeiHM9sbV1EcLM+Rckie5XA9MmuXzgShBgRhN1SgnMrUEr1ZhB/Ylgs2BdT/QGCXKuwR6M7RdZMHC0tC9q2cYpY6d1TzJuWfWyZag47RI15tTdxJ5eJnvYOLAKx5G9yADS+aPUIzsIjPPufmiz1SN24owrj84qrcsKISBqIwVDlr3853RZfqzbWhIMM78WP2bT/6Q1ZYrebj6s/StyJkmAaE6OquQNL1YzQnCILJiQrfVzNIuurelcV0ebX88tSHS1We893lQK9KtCZf3ul0JvIkuKWjpEwzxlAgg7wyDizQAq7uFFhCW4SzOibMHPtiLp/FpQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796918115; c=relaxed/relaxed;
	bh=J0c/QD/XV+jQZ0lRP7DX+1EH1e0CZLUTl1Zhpu1vWs0=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=C/ryVHCfrgJ+e7VDMmsFCkja0oUa3l5YG36sZsDxl9uh/ax9DC1GgyxA+A88EMSJm33W7X/BMWiz2jqYOJN9vmH8cAR42+nVfCKQhj9RAR2heR4OlSBwT9x/472Qfv/DZcjZhVLtB7xkeZB/1lAPTVwosBhiuCNwEwFSjiiTKyAo0ds0KwIf9575ctYO7uUfcsCUEguAHdm80In9y+uscvVjzorhoxQx/YpvmRVd94fWRKYQNBiX14nzcx1RuIHUAJpL7EW2oyw3Dpcfej8G0Unj67kYCi2ETnyvWPN3nZic1e68OI9EaI5aqP1G5qVmchWM+U2CczZZvdYeN69CnQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5OthDez; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5OthDez;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com [IPv6:2607:f8b0:4864:20::329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlcjZ12Fpz30Yb
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 02:55:13 +1100 (AEDT)
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8629fc8ad64so9954a34.1
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 07:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918110; cv=none;
        d=google.com; s=arc-20260327;
        b=mNB6DzIWu2ZriVE8/zphr/8f8/8yGZens/dZLXhWaVhCOSWabn/5+uYjnLcWv2VUMO
         85+3264vpGP189iYUc18EqvB5hahEbSj/4eYAyDbjRAjIkEi6jCYEeNT9xGKcD72CtaB
         DUMAycA0f4k6Vengjn0zQUOqfk6IORbsV6G/hjD/3WvuSrijUWjVHnPVgVcstSEVvnMp
         vzBXpCJun+RCSGjn263lnlWTyBRd5MuXgfONnbzk6P4FWzRrWDMcz6hkJeRX3TicTYNj
         jbu0Mi+YRhH73GMT8FIiEkgMvkLvzFfniKyzJvfQrdSlJu5376XkbU+5VURrWlbmKA1j
         h+ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=J0c/QD/XV+jQZ0lRP7DX+1EH1e0CZLUTl1Zhpu1vWs0=;
        fh=wOhGMmq2KH+KOElLlPuS8ws9o9ArjDb4wH58JVHh4Vg=;
        b=qUCGshrS+GuzODT//z9U5turb4QLoDdByhxmErADQvG41COhfu53r+JuqaW0MGHijN
         iDssvP/gr4oeDjqFoVljR4daUCSDSGqWzTPra9uMJn6/IB1DZD6Gb3DNNh1LwD/PyDDk
         NWP/hO73o8xkLm/Ij2qT+YNjVKEY6hwtpvZseWLqIoiiddp+bPYbUFBwWm31uG8cXOTl
         4Op+leuv+NQy5Tv51OYa/FEA5cbUKq7sbXiveTkNEl9bSmCzYdkAshL/YdCqAOrX2egn
         IdH6dkQ6bisay5INlfeN/h9qMmLqDl2ibe/a6bnEiqR9G4UoASQ0htqkX3Ma6Jy0nOZu
         +oDw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918110; x=1797522910; darn=lists.ozlabs.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=J0c/QD/XV+jQZ0lRP7DX+1EH1e0CZLUTl1Zhpu1vWs0=;
        b=w5OthDezgZmLvJD2pOfzR6NQUELhTmFUZ6xzxclV5G7IAhGaXeBSzoSORKdCIj/VbZ
         aqKqgUjdeVm/S++kPRLafSFTqwHYiZTB5z7mFBrBdB/aGjOKiq0m6SbUgeVwrcgG8wMS
         xxlRiayDM1SoNwmKiCd28X8hxOR5dno5EBY4C1qnEfKRcEG1TyIyP4W4oGeW+vL1JiJt
         KNEyUGz5s9q/jF/BMTvZWcHyfWSqbdS78i0muqxY7VXiBEQb14kALcj/OXr7TnrgG8t/
         4Egfi+tHxoX6OSoYk22LLZ1JrKcAwJvMWBQpVisWWxsZ8la39Fv0d82aC6q/5S0ifqDZ
         Ojgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918110; x=1797522910;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0c/QD/XV+jQZ0lRP7DX+1EH1e0CZLUTl1Zhpu1vWs0=;
        b=O0vSSglRKc3xWumYNSr2+SHj8eFDijpVL7UeY6RSU1jz6ZIp6ht5kmSGSvEhOKj2GB
         xw6Zd3zsBONAfHDfvgsO5YQBoe1GiGhwnNen9zvizBZhET+3ReCCHTQV66e8RNEtXl/U
         US8E7EpGx+Oycyc5ZYmGANmwMDrvax72/BdAggAiC4LkEuChjk7O5fHJaIFxyluh8mcR
         kU+pMxit2NvRfnnAmhiSZpF9HAwY0nfi9nflOnmwZV+lr5U1OjhnaH+l7YrsM+Vv/MIw
         XDP1I02w42e38LBWV/eAt43bRUZwC/xF8FCRV/f4gjSZwRPOORw+4UZlB18mLg9X0vnd
         sQnQ==
X-Gm-Message-State: APuU4Z+TX9ypqi1LvI7PG7L9VNgkTPdjquYS6LCw49Vyrlt7u55HuqFM
	mparWQiOli9AamoLQW42INzPhroMX+pvb3+gdGkpi0B8mDCbD3cqnzpMMXdvsROS2CxNKlWZOm7
	YBMwg6KWWd52YXnYdoyPNb7hrgYeo82vhaQ==
X-Gm-Gg: AZFdTZdughEA0XBuzXhG3TkikR3L0K8HkXaAvcnyFIdtloBi3BLmnpHf3OBe0+YmH6K
	dqrlv3VRjucAMjBzXWDs02WKBvc40J6Vw87Sb3YgELFHxpIz6h2fyDmw7S7W+1ZnGSXeSFU0U5f
	2/hLA3r+FLHJyl1p8YQg3tzoT5V50hIPeCvAykEt/DhhGG7XZFvnhffIqxref4P4bWJwnBkKvun
	ukZ10Rvv3TMYzJHxXpoUP5pQtMLBd1JpgSrfIREk4BTeGmx8zTOu/Fo33SfTNSoV1NmaLmO+3ui
	+xmmBdY1C1qER/cQrp9q2DpFj90LzQPDlamvU03wYsz0EM3e88AEUf9Z2GT27jUW8LKviEpJaYz
	f2iPKK2XxgsM4Y2NPQ0Y/HKge5xUMSvWC+gg=
X-Received: by 2002:a05:6830:45a3:b0:864:4a26:34a with SMTP id
 46e09a7af769-8644a2605d9mr2767208a34.31.1796918110348; Thu, 10 Dec 2026
 07:55:10 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 09:55:09 -0600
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
Date: Thu, 10 Dec 2026 09:55:09 -0600
X-Gm-Features: Aa3M54rrBpExOU5xVRFHdOau5TJWHql1EKWGZP-LtwGP14xuc90pulasfIZTrkQ
Message-ID: <CAK_UmHSgR7sSm4P_9s7RMS+maKWbi7emfSsh4h4m3iefA3dAnw@mail.gmail.com>
Subject: Question about submitting erofs-utils Issue #38 patch
To: linux-erofs@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="000000000000a86d990662499943"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a86d990662499943
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello EROFS maintainers,

I=E2=80=99m working on Issue #38: =E2=80=9CDirectory Block Spare Space Is N=
ot Zeroed=E2=80=9D in
erofs-utils and have prepared a fix.

I=E2=80=99ve committed my changes and pushed them to my fork:

   - Branch: lib-zero-metadata-spare-space
   - Commit: 9f3dcdfa41de5fc98bfbe9991fb4e698fd8e3fbd

I tried to open a pull request on GitHub, but the repository says that the
owner has disabled pull-request creation.

I noticed that EROFS contributions are handled through the mailing list, so
I wanted to check the preferred process before submitting the patch. Should
I send the complete patch inline as a plain-text email to this list for
review?

I=E2=80=99d appreciate your guidance. Thank you for your time.

Best regards,
Seikh Imran

--000000000000a86d990662499943
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<p>Hello EROFS maintainers,</p>
<p>I=E2=80=99m working on Issue #38: =E2=80=9CDirectory Block Spare Space I=
s Not Zeroed=E2=80=9D in erofs-utils and have prepared a fix.</p>
<p>I=E2=80=99ve committed my changes and pushed them to my fork:</p>
<ul>
<li>Branch: lib-zero-metadata-spare-space</li>
<li>Commit: 9f3dcdfa41de5fc98bfbe9991fb4e698fd8e3fbd</li>
</ul>
<p>I tried to open a pull request on GitHub, but the repository says that t=
he owner has disabled pull-request creation.</p>
<p>I noticed that EROFS contributions are handled through the mailing list,=
 so I wanted to check the preferred process before submitting the patch. Sh=
ould I send the complete patch inline as a plain-text email to this list fo=
r review?</p>
<p>I=E2=80=99d appreciate your guidance. Thank you for your time.</p>
<p>Best regards,<br>
Seikh Imran</p>

--000000000000a86d990662499943--

