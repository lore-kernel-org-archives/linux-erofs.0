Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF5F606A31C
	for <linux-erofs@archiver.kernel.org>; Mon, 30 Nov 2026 02:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0U3P/h5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd6n835rsz2y1Y;
	Mon, 30 Nov 2026 13:05:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::32c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796004348;
	cv=pass; b=CDV5jHLw1BM+1IpuyWkjFh3WC9lcqDPuHGHVV+BNm/lu+Gn4I11bBu8cjL6R3NXPNqtGkYwBbJEduLjLl5pxC4/8cEO2KHO+bzN7J+Ho80yH6DFjcaI3dx5eD18L/u8UnehKfDLHMVoy73upOOAiS+v3TTblXnqtIU3eEyQ6GslM7ckVZ6LMqMc2mbRwJ/xRjDDVV3gmzG4i3O0SiWGYmkfang2zOhLqJqItUXaOuSCOAFzis1G+vlsOPWAf3okpj4TXbIKUNfIfaftPfdnEgtMAE9Vs6O0jZVJmYHTsgKHgIdC6RGzPoFDkJXV/yVg31Fmwhlx8mjK7z2Dr3f740A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796004348; c=relaxed/relaxed;
	bh=uuqY00fdiwtSW3dAkuKQL2/j7p0l1ffRW7daPmbDDPc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Content-Type; b=RPHkPZi6rYqjS9nvm24RYBgk1rJypK1R8/Dfm2SCnixpiaqy/uwBL4ppQfpsVIFVzJOdmsaqYbadyhMh0xqnUvILmywbQTroER7HDXR5whwLZ//LSWb+JzOGrryYt7U80BlXSU3dGj4qvVQkAhwqvfcfwrowGP4Pf8O3D8V6dhtuBtZYVYhPLNsnWYpJn9QAFwaX28np5NJA/tiDj7KX/6EWYjwu/0GNdGnck2a1Y1UY63jidH0LhISDA1zUa6XqYgSkHmjZvVRuRCaxEiIF1Cwd92wUo+B+CAVENO0+ZWkuRZV2DnE8K95yo5Fw+LrvtLjkkwYRTyspvEv9Nmr+cg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0U3P/h5; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com; envelope-from=niuzhiguo84@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0U3P/h5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com; envelope-from=niuzhiguo84@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com [IPv6:2a00:1450:4864:20::32c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd6n62Fmvz2xRv
	for <linux-erofs@lists.ozlabs.org>; Mon, 30 Nov 2026 13:05:45 +1100 (AEDT)
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso23029625e9.1
        for <linux-erofs@lists.ozlabs.org>; Sun, 29 Nov 2026 18:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796004342; cv=none;
        d=google.com; s=arc-20260327;
        b=YDx7K+rv9cnztyQemafxpgJFN45WN3xB+134nNzdEW8vWYbOEEzjsiwCEDmLNy/3ZD
         BctYg7qKW0Z9BkbL6cGj3nVFkudWCLF1GDkwYawasHl16/tQ28YwH9FF5nU9Pt2lGWv3
         o5Ij8NJvq8n8vbaa6AEebjsgmGqQV9nBmZ1GYkxZ2mYEOIpt1N3Od86fnbqzg7bOgftp
         eFC74m4i0BEuRwZRXmAbtxQbqo4ytpPzEy0IU+DGIyG9M8FjWqg2jUXEK+wv+HINeJgQ
         PfmY9in4SQCawPeMXmbRuH1RLV30ejzyjmwGFJazbjBbbMWfSgN+bIfJUZhEDJJBc5v6
         siRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uuqY00fdiwtSW3dAkuKQL2/j7p0l1ffRW7daPmbDDPc=;
        fh=0gMz0CnQZoRikXqP64n8y4MLjFSK5Blm5uDtobDZGVg=;
        b=Y9sY6bh+xJ5KB6HrEY2pE6JXBgU/C8EP0NB16t72ghOBuVOcaKXzeiA9j6pPOPrrVi
         9TsOawvNYHhGj5W9UBeXxmKqOnRXpqp27KwfwxS49S+YWxdQfPAB8RxHgdkFj9U5P5y/
         /bHdYeiNcAkuLDbtpoVz8qgkZ+asX7cdQ7YWxQV5F3DVAJskLa5ftNhCCSsz5hbkQSwg
         pMV7p/GuUAkNfpBytJivAOXT2D/0JsCTISKEEjWegJxeBz6khQMGxoPFrzt4oGQHEwrM
         /dn2qlEuvDfuV7dxTlF+2ATZhRkUbd3lhSZScSpYpa3ffZ7RIFrgVNx+EObZIOtuevxe
         /9Iw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004342; x=1796609142; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuqY00fdiwtSW3dAkuKQL2/j7p0l1ffRW7daPmbDDPc=;
        b=g0U3P/h5u5MhjAajcFMs1LamRadO912bNYaBKmnhBOwi1ICF8K0a6sqA6kzsCor/PL
         8RVVQg0RhgkknXs6nev64xBTd8wgVlO2kEIPOUIHxgEQkfu/+IxWPRZHKI4sZ3d7U2e9
         eOTGobVX7c2b8HsBIfdlW4VdH0M9lGYtiCpCDfP3WcSRTfqbcRTMVt+o1UqLcXDwo8hW
         kAfC1FFPzxYuyMJw9mXitqzsJ1w/ttNT2AKRXY2oXR7IZnHRMhXYUUKh6N8Ilfysyiox
         23UUqpf0RfBIIPurxO93o56WRZbgrIr+5r1EiGgTcVWm9dlPEviVoK6ux8IRuiODWmgj
         Fi/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004342; x=1796609142;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuqY00fdiwtSW3dAkuKQL2/j7p0l1ffRW7daPmbDDPc=;
        b=KctweSPIiRkn5hXRWFtiDy+oa1wpUerbTIXdEHXcc7i2vR+wArsJfTGQcfKFUNYXpw
         rocAI+OtcRKO48VpR7y+ZJPQrEpHo5GKPym9EQubK5kWf22IYMWQvgmmFk3N5tmn7V/S
         6ppcQCMIJi4NScYlSYk8tFhz5PW3QMRCwnHLl+ZJyx6Mv/a7XHsx9zFaZXCtFQHxoCqs
         T1RZXMxbke7D76+e7xH3RBeEfTvQAjHb5HdVY6e5wEk8pmUGKZ7wLrWjQuh0SHDnqufM
         bcmSlgSkk5CzbG9TCkrP+bh0+cRtk2pG9Z+5bcz1jzkejGlsUo6G2CFpXb4dMjwsDPZP
         mLEg==
X-Forwarded-Encrypted: i=1; AL+hErFtalZQAekjt9hhe7t4wpvamdI65gshMxuCD6ISMIp18heOCQBwZLEODGyTl6ucCxqzMc3aje35WwLbDA==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8Q0c1z49QzAVd9XwtyNXF8/pZkA6il5BJf3ZHST+dNU88v2iGy
	9O1pyvJ+vWpIaPivsvL6NmkOojWk19DjuZepDPOkv1a/lXUqPORt579nz2xTAxW2UDwNMwsCnW0
	FbkpSSxpRdYN/QtqV4L1R3tV75ZIDDN8=
X-Gm-Gg: AZFdTZfZIP3ivxlYjrYxfi6qlks9fReK1PaDKVvWuMERZzkh97qb9BvJrY+JLPWfGdu
	3U8fR514KgF59jcRoBJHbOb+W9DPHMCF/qvPN0zNSzXcPFsY8xZ8ORVjcyk5W6szepyekOVsMf6
	1RYXFWVGRZrPYCLsDy4h6ZGCZVgDubOlTExlXsmJwT6frbSck5fv45k9f3fMBU4IaeZkHSO0vAF
	YtcKGxAszQE+rHusWfMZ6MyvahcdccxNGgWWEWZqcxfT/1UOe0xNKGooeQc3wd25PezK4kvSU4s
	DQ3ONBOhFYVn1rpHc5Gp0EfJCGACWrikIvk+M2LavQZxz2GMd71hUeEvW6TjD/NoxCTYMWiE9UQ
	XvOee7Sz5uJz1EoCFMUohqkufZGJYPlepMQAbFQ==
X-Received: by 2002:a05:600c:5605:b0:4bb:b20d:bc4f with SMTP id
 5b1f17b1804b1-4bbb20dbdaamr160970455e9.1.1796004342014; Sun, 29 Nov 2026
 18:05:42 -0800 (PST)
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
References: <20261127025636.1333457-1-zhiguo.niu@unisoc.com> <awkCSfgINQ3M3Cj-@MacBookPro.fritz.box>
In-Reply-To: <awkCSfgINQ3M3Cj-@MacBookPro.fritz.box>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Mon, 30 Nov 2026 10:05:05 +0800
X-Gm-Features: Aa3M54oLdczwTwKRbcIym9bdphtVY9aF2NgJKtRSFLgjE8qweRi55YGF4of5Gk8
Message-ID: <CAHJ8P3KSJDEhtMLjxv7fJYR83YrvJ7Vbq6UzqxyKemEeayKbKA@mail.gmail.com>
Subject: Re: [PATCH] erofs: print error code in erofs_err() of erofs_readdir
To: xiang@kernel.org, chao@kernel.org, niuzhiguo84@gmail.com, 
	ke.wang@unisoc.com, zbestahu@gmail.com, jefflexu@163.com, dhavale@google.com, 
	hongbohbli@tencent.com, guochunhai@vivo.com, linux-erofs@lists.ozlabs.org, 
	Zhiguo Niu <zhiguo.niu@unisoc.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang,
Sorry, the contents of previous mail were a bit messy.

Gao Xiang <xiang@kernel.org> =E4=BA=8E2026=E5=B9=B411=E6=9C=8827=E6=97=A5=
=E5=91=A8=E4=BA=94 12:08=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi Zhiguo,
>
> On Fri, Nov 27, 2026 at 10:56:36AM +0800, Zhiguo Niu wrote:
> > Under system stress tests, the following log frequently shows up:
> > erofs: (device dm-8): erofs_readdir: failed to readdir of logical
> > block 0 of nid 124
> >
> > Without the err value, it is hard to tell whether the failure was
> > caused by an interrupted read (e.g. -EINTR) or a real I/O problem.
> > Print the error code so that we can get more clues to the problem.
> >
> > Also fix the similar codes in other erofs_err() call sites where a
> > real error code is available but not printed:
> > - erofs_read_superblock: "cannot read erofs superblock"
> > - z_erofs_init_pcpu_workers: per-cpu workers allocation and CPU
> >   hotplug init
> > - z_erofs_readahead: "readahead error at folio ... @ nid ..."
> >
> > Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
> > ---
> >  fs/erofs/dir.c   | 4 ++--
> >  fs/erofs/super.c | 2 +-
> >  fs/erofs/zdata.c | 8 ++++----
> >  3 files changed, 7 insertions(+), 7 deletions(-)
> >
> > diff --git a/fs/erofs/dir.c b/fs/erofs/dir.c
> > index 4aa52a5f204a..69aea8a7c3dc 100644
> > --- a/fs/erofs/dir.c
> > +++ b/fs/erofs/dir.c
> > @@ -83,9 +83,9 @@ static int erofs_readdir(struct file *f, struct dir_c=
ontext *ctx)
> >
> >               de =3D erofs_bread(&buf, dbstart, true);
> >               if (IS_ERR(de)) {
>
> I guess the correct way is that we shouldn't error out -EINTR.
OK
>
> > -                     erofs_err(sb, "failed to readdir of logical block=
 %llu of nid %llu",
> > -                               erofs_blknr(sb, dbstart), EROFS_I(dir)-=
>nid);
> >                       err =3D PTR_ERR(de);
> > +                     erofs_err(sb, "failed to readdir of logical block=
 %llu of nid %llu: %d",
> > +                               erofs_blknr(sb, dbstart), EROFS_I(dir)-=
>nid, err);
>
> you should just use %pe here directly.

but for this point,  and also considering the earlier suggestion to "should=
 not
error out -EINTR" =EF=BC=8Cthis would be somewhat redundant; it might look
something like this:
if (IS_ERR(de)) {
    if (de !=3D ERR_PTR(-EINTR))
        erofs_err(sb, "failed to readdir of logical block %llu of nid
%llu: %pe" , erofs_blknr(sb, dbstart), EROFS_I(dir)->nid, de);
    err =3D PTR_ERR(de);
    break ;
}
//EINTR err also need break while loop=EF=BC=8C it cannot be placed side-by=
-side
within the first-level`if` statement.

I think this might be a bit better?
if (IS_ERR(de)) {
    err =3D PTR_ERR(de);
    if (err !=3D ERR_PTR(-EINTR))
        erofs_err(sb, "failed to readdir of logical block %llu of nid
%llu: %d" , erofs_blknr(sb, dbstart), EROFS_I(dir)->nid, err);
    break ;
}
We need get the err by PTR_ERR(de) to return it , so we can print err
by %d directly?

Any suggestions for these?
Thanks!

>
> >                       break;
> >               }
> >
> > diff --git a/fs/erofs/super.c b/fs/erofs/super.c
> > index e92a7fa90ae3..39f195e6d10b 100644
> > --- a/fs/erofs/super.c
> > +++ b/fs/erofs/super.c
> > @@ -273,7 +273,7 @@ static int erofs_read_superblock(struct super_block=
 *sb)
> >
> >       data =3D erofs_read_metabuf(&buf, sb, 0, false);
> >       if (IS_ERR(data)) {
> > -             erofs_err(sb, "cannot read erofs superblock");
> > +             erofs_err(sb, "cannot read erofs superblock: %ld", PTR_ER=
R(data));
>
> same here.
>
> Thanks,
> Gao Xiang

