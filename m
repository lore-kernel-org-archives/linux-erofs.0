Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604BC606A682
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 06:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFMzAj0v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jghn90SJkz2xns;
	Fri, 04 Dec 2026 17:44:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::f2d" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796366685;
	cv=pass; b=ouuJ+fxQzAthZOjSEHDYbDHx9RNoRS1ZUnDXZadQh+inl31v40WYC8fTx7sbbA+XT80MxP9BqugHXAygDIGYid4Gyqk4YOaJ3nWxfaJ5yo4OwjKyv3M0pxgVT/KW275qoVW1hnxDc3iP99B2SMNwTbD+VC9G2JkQ08uoAKHopMy3ZpIrAU+0Eq5MWuRysaniNjL6HE7GygDfhBJL83dunM+0iQn46w91GRTFRDV2WNvUIbryv2f4Kk1N5b0f454brJvBIpGI0F8M5uCE8ugMa32TYGK45x7PHf+eTjBHgM+wjo+7W64IDbCSzMTysgAXjKryywD5l3OliNJU4i4lzQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796366685; c=relaxed/relaxed;
	bh=sj8SP5OJvPnycaSqOrQksmaFgTcC7blsRfTKPgxXjJM=;
	h=From:In-Reply-To:References:MIME-Version:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=F53BrkKNLR2GKgWT4a9h+kKA116FPxubRRKCX8Qem7JXcPMHxPiz3mfHt7thh6jS2zrcqLUp6OsoHm6AVLauj48BIiajM2ONxRFQTnuJwsHXqhbf6NcpENoanXN+WonDR56o2lHsVx7agJC0sdsYyTWBgPVM3WGvz24el4KwWCZ2dXTPLHHjOzMbaDSgi1b0Hww77VKcj5K5yYT8vbZcZ2xhTkDP5Yf3l/1FV3eg2p5bWW3ViukNwVrakoXmdg41SovdrF9p4uYBH5nvTz6yKBlQ5iA4Nxjo6tDyy2C7OoFOvLdqdcFDZLZi455nWzphV2JvHWDi1ruazWOEstXt0g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFMzAj0v; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f2d; helo=mail-qv1-xf2d.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFMzAj0v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::f2d; helo=mail-qv1-xf2d.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf2d.google.com (mail-qv1-xf2d.google.com [IPv6:2607:f8b0:4864:20::f2d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jghn74pcbz2xLq
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 17:44:43 +1100 (AEDT)
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-9217fbf97fbso6700456d6.2
        for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 22:44:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796366680; cv=none;
        d=google.com; s=arc-20260327;
        b=JzVKxcqXGCHqckL1Tduy17QXxHOuzpx4SGXaNy2qhrYy5qx04YKhp2jHUvechNY7AQ
         td037pMbzSX/35H/9Q1ia6NOLNfLeGaME8nsRmkjvll18M+6bJIQvptsZ1ApuGYZMYgG
         5A0In4tHmPr1FSer6TdMuSARlLJs4UH1p8EbsCGhoO/K70UDkYXWssuCdk1ufiBXxyNJ
         3fhpCUR11DTpRJ4CPgf3SDUSyxU7ABjkYG0E1lHAPG1E5yFadRqCaX2HRuF7KOcrqJ/r
         iFTuBQR4tW4UB7ljWfy6qcGV28hl7+XNbYHcAj/T7Cp619ohnd9fekTME8crQ4TQc99d
         Cr4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=sj8SP5OJvPnycaSqOrQksmaFgTcC7blsRfTKPgxXjJM=;
        fh=8DF4yHHveQ863R+lBwisTeH/TKO6hpVuh7/ncq/pVhk=;
        b=OZj9jClmfXJILGIW8kHiquJWgEmpgChqSM49mUc9mzaquDw/ShtbZOrY25XtUR2Nrk
         FJv6bZMOdVlJDvMMza/pqdsII0NtS7TS5cxf7mTnh40r/3bR/YTGJ7wM8ia+r4w4KTtq
         dqXNfBxkp7B0bkpJvyWVdMuhSKmhNUQidZy85En3ICEluhF03LhppC3uSkvjwOzkK+oc
         cIZ8ySBEHaZDlxIErrILvVWXkMY2wT1B2DkdGXKu7aApL9/z3xrIiH9FGCZaggXFVYHU
         U8k9pU3Rz6TRVWjbz9czibbJQWwapbjGWlIXue+j7zXJ0Bs8tdQkmSDTxTZKXk6xqdZ2
         tFGg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366680; x=1796971480; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sj8SP5OJvPnycaSqOrQksmaFgTcC7blsRfTKPgxXjJM=;
        b=aFMzAj0vazZnkQA36p160fVHCkGmnGyJjsGUDg46R6cI3V/CyG8G3PLHtIdQGZiDQ1
         nHtBBEq92E9w0wbwlBoWV/hIEF+obu2GNqMwS2cYpgzH0EkyyO8zmywKFClUntUVKmA8
         QUx3DIEPxXNsg5lgkh0OxtuJQWSD/HRp/8Ob/rqV2Yyrh40z+GHa2mInPacnlDb99wUl
         +J2ysrYhwFh6RXGdfTtj5Mv58aeO38ZAqWJ9Wa7EeBQw6pWTKkflRz5rOuy4O/8UzNNg
         6tzGIirB+yQyZYgDMyTCmUcl7kumVo7Xi4G59uRftS2Zp+jFPqW6yAUN2dpBnVsdTD0P
         tAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366680; x=1796971480;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sj8SP5OJvPnycaSqOrQksmaFgTcC7blsRfTKPgxXjJM=;
        b=K4OKijGPjBFx+xTTK7ZOW1H7QFax/TfJFHyHVBBKgK15Me0VOOrpsK+nFRDv+a4EvC
         pWDL/BduuYHz3bp2HWCplfpsM4o6L6BjKgmFPfTuqv30y0OijPFQQqmvMG7sFdhYTrc9
         ig1J7K3jpAz23exfDUeF5S6s+kz4VjtFaaFW/W1983iQ+TwrDX3Q8nYbZ+tR5r6uM/1r
         Q094CwSqyO2VYr/OQuWOnE/zGejJS5BAcT+wiBMWGN0Yk9OR4yjEepdY6xa5t7GzDpiW
         xwxw7BJ3LBeyWaT65ANdOS79yeOB64Vbp/UDPQB1knPiwPUjA47YCGXxVYmCZAWk4y5H
         DGiw==
X-Gm-Message-State: APuU4Z9SnEU6X+dOM0TkL706w4/miT0FZMxfKjkwsctppgxIgc00Ntps
	4/rvoHS8tSfNeBeSZOJPp17MGFgxLxXW/bnvmVujLqtroU3SIFfli05eIrZciQ1M5lV1x/JTqiq
	A8tmTRPZuOThrm/uXznYS8Edgy0c47b4=
X-Gm-Gg: AZFdTZdLeiYY9LGwgdSqNDmCslYMrsZgtNULVyCOeygqxVO5txkYujn5n/aw4WWarPK
	6a7o2IL/MpMYTQmEWJp96tQyAJ7APBtrDM6zimdInHflJinY1Q57n85CU7Trn4Tkuxk0jOKxKzX
	5TSGWHnDPS68HL8xh7C8UE+5xfcHuIGLSwPr+DP0iSdPLEifA3DAi3GQaT6/rABHqlQumDPWlN/
	h5bkovdrTY0mnxaz/3PdJ6x8B8cfIpp1JTycAmmQPmBfc6hhPkpoK+84H9Iznftl44wkmbOdv2/
	w4aolsn9IpiBLMKr68cfGq7gpZSBLP+fK5RQwb75UjDh5q8Pr8LJi0m8vCF/DSWaQZV7fY1b0++
	gStfvMkCij8QM6amowSrnKMiWRFWsfGr44BUzk/ai9VwYqtVHcFluePiTskgOH3Q+ro5CmcV71i
	O5ZOKmsr1ot1DyBD+ylURf
X-Received: by 2002:a05:6214:29c6:b0:921:db61:ffc4 with SMTP id
 6a1803df08f44-921e24643abmr17334446d6.22.1796366679738; Thu, 03 Dec 2026
 22:44:39 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:44:38 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 01:44:37 -0500
From: Kel Modderman <kelvmod@gmail.com>
In-Reply-To: <axJZg2D-9RBXMUbY@MacBookPro.fritz.box>
References: <axJZg2D-9RBXMUbY@MacBookPro.fritz.box>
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
Date: Thu, 3 Dec 2026 22:44:38 -0800
X-Gm-Features: Aa3M54rlFfOjNlWmMlLes8KN0n5GjUAKjkJ1nNOAiScS-XUIpGpHTpGb8rILcW0
Message-ID: <CAFcu4SYWHHgfy52ypLPaEQBk-Xszgg5vrKqO7bBPygxFpvFsOw@mail.gmail.com>
Subject: Re: erofs: file-backed mount logs "read error -5" when the reader is killed
To: xiang@kernel.org
Cc: linux-erofs@lists.ozlabs.org, chao@kernel.org
Content-Type: multipart/alternative; boundary="000000000000d50f620661c9350c"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d50f620661c9350c
Content-Type: text/plain; charset="UTF-8"

Hi Gao,

Thanks very much for looking into it. Yes, the message is useful when a
read really fails. Telling EINTR apart from EIO on file-backed mounts
would keep that, and stop the message for readers that are killed.
No hurry from my side.

Cheers,
Kel

On Fri, Dec 04, 2026 04:11 PM, Gao Xiang <xiang@kernel.org> wrote:

> Hi,
>
> On Thu, Dec 03, 2026 at 04:47:32PM -0800, Kel Modderman wrote:
> > Hi,
> >
> > On file-backed erofs mounts I see occasional lines like
> >
> > erofs (device 0:36): read error -5 @ 0 of nid 3909409
> >
> > That's on the live images of a Debian derivative (aptosid) with a custom
> > kernel: 7.3.0 plus upstream stable updates, and no erofs patches of its
> > own:
> >
> > https://www.google.com/url?q=https://github.com/fullstory/li
> nux-aptosid/tree/master/debian/patches&source=gmail&ust=
> 1796431652282000&sa=E
> >
> > The root is mounted straight from the image file on an iso9660 cdrom.
> >
> > In my nightly install tests the four I checked were all
> > /usr/bin/systemd-tty-ask-password-agent, while apt ran in the live
> > session, so it looked like a short-lived process being killed while it
> > paged in.
> >
> > I can reproduce it with a second file-backed mount and a loop mount of
> > the same image (zstd, level 3): drop caches, start the agent with its
> > loader and libraries taken from the mount, SIGTERM it after 0 to 3.9 ms,
> > 300 times each. The file-backed mount logged 80 read errors (one of them
> > the agent at index 0), the loop mount none. fsck.erofs is clean on the
> > images.
> >
> > >From the source, a fatal signal makes filemap_read() on the backing file
> > return a short count (or -EINTR), and erofs_fileio_ki_complete() turns
> > any short read into -EIO. z_erofs_read_folio() already skips logging
> > -EINTR, but by then it is -EIO, so it gets logged. The reader that logs
> > it is being killed anyway, but the message reads like a real I/O error.
> > The code looks the same in linux-next 20261030.
> >
> > Is this worth quieting?
>
> Maybe it's worth quieting, but on the other hand some other people
> also needs this to troubleshoot an issue (at least for bdev-backed
> mounts, I think it won't cause -EIOdue to SIGTERM.)
>
> I think it's worth to differentiate EINTR from EIO for file-back
> mounts, but I need to find other time to work on this later.
>
> Thanks,
> Gao Xiang
>

--000000000000d50f620661c9350c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gao,<br><br>Thanks very much for looking i=
nto it. Yes, the message is useful when a<br>read really fails. Telling EIN=
TR apart from EIO on file-backed mounts<br>would keep that, and stop the me=
ssage for readers that are killed.<br>No hurry from my side.<br><br>Cheers,=
<br>Kel<br></div></body></html><br><div class=3D"gmail_extra"><div>On Fri, =
Dec 04, 2026 04:11 PM, Gao Xiang &lt;<a href=3D"mailto:xiang@kernel.org">xi=
ang@kernel.org</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
On Thu, Dec 03, 2026 at 04:47:32PM -0800, Kel Modderman wrote:<br>
&gt; Hi,<br>
&gt; <br>
&gt; On file-backed erofs mounts I see occasional lines like<br>
&gt; <br>
&gt; erofs (device 0:36): read error -5 @ 0 of nid 3909409<br>
&gt; <br>
&gt; That&#39;s on the live images of a Debian derivative (aptosid) with a =
custom<br>
&gt; kernel: 7.3.0 plus upstream stable updates, and no erofs patches of it=
s<br>
&gt; own:<br>
&gt; <br>
&gt; <a href=3D"https://www.google.com/url?q=3Dhttps://github.com/fullstory=
/linux-aptosid/tree/master/debian/patches&amp;source=3Dgmail&amp;ust=3D1796=
431652282000&amp;sa=3DE" rel=3D"noreferrer" target=3D"_blank">https://www.g=
oogle.com/url?q=3Dh<wbr>ttps://github.com/fullstory/li<wbr>nux-aptosid/tree=
/master/debian<wbr>/patches&amp;source=3Dgmail&amp;ust=3D<wbr>1796431652282=
000&amp;sa=3DE</a><br>
&gt; <br>
&gt; The root is mounted straight from the image file on an iso9660 cdrom.<=
br>
&gt; <br>
&gt; In my nightly install tests the four I checked were all<br>
&gt; /usr/bin/systemd-tty-ask-passw<wbr>ord-agent, while apt ran in the liv=
e<br>
&gt; session, so it looked like a short-lived process being killed while it=
<br>
&gt; paged in.<br>
&gt; <br>
&gt; I can reproduce it with a second file-backed mount and a loop mount of=
<br>
&gt; the same image (zstd, level 3): drop caches, start the agent with its<=
br>
&gt; loader and libraries taken from the mount, SIGTERM it after 0 to 3.9 m=
s,<br>
&gt; 300 times each. The file-backed mount logged 80 read errors (one of th=
em<br>
&gt; the agent at index 0), the loop mount none. fsck.erofs is clean on the=
<br>
&gt; images.<br>
&gt; <br>
&gt; &gt;From the source, a fatal signal makes filemap_read() on the backin=
g file<br>
&gt; return a short count (or -EINTR), and erofs_fileio_ki_complete() turns=
<br>
&gt; any short read into -EIO. z_erofs_read_folio() already skips logging<b=
r>
&gt; -EINTR, but by then it is -EIO, so it gets logged. The reader that log=
s<br>
&gt; it is being killed anyway, but the message reads like a real I/O error=
.<br>
&gt; The code looks the same in linux-next 20261030.<br>
&gt; <br>
&gt; Is this worth quieting?<br>
<br>
Maybe it&#39;s worth quieting, but on the other hand some other people<br>
also needs this to troubleshoot an issue (at least for bdev-backed<br>
mounts, I think it won&#39;t cause -EIOdue to SIGTERM.)<br>
<br>
I think it&#39;s worth to differentiate EINTR from EIO for file-back<br>
mounts, but I need to find other time to work on this later.<br>
<br>
Thanks,<br>
Gao Xiang<br>
</blockquote></div></div>

--000000000000d50f620661c9350c--

