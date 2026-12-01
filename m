Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1648C606A31A
	for <linux-erofs@archiver.kernel.org>; Tue,  1 Dec 2026 01:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0EGn/n6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdjkj5Kjkz2y1W;
	Tue, 01 Dec 2026 12:20:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::32b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796088045;
	cv=pass; b=QekRcF00ifGXzh0ApCafUpm7K12Keyi6v2mPZiA4K1taV6BdpR5ZfWbR3ZICvM3Uc/VpBuXq5IFyVt/wf/eXYAyTaTUv87UPrRIeucbPrWwi0WOrZ6OroisG2Gt9StbShYFMl8CroTLd3GYiTUxYmB9UjGnW5ERL8CEjz47iSmGnpQ77XCt33lj7KHy+rETuI/Z9axz8hzqnzOww1JzZLkHcfeMC7x3nDGgS1vDsnQuwrIssk3FpyzBn3aE6AsDq2F3ODUFsJjQX00kNmeLO1JPg5Er8rOL6LYzTDaK+qaAAUyrCKBMBaKsJRJU5S5Kyk+wf77lo1Ko4JRktrJU+Lg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796088045; c=relaxed/relaxed;
	bh=9agFAOtKN8jRXH5A2OI287moy8WnZKGjNmszIrQnlEY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Content-Type; b=Bkb1YsdkjdCltxagUyr0yYCpkNa7JLyneo4Oj+RUoJhCSKXkrxq7ICGJmOo96MsqcQIamuSDdxng/GmI/TKrw7l3D5W38oK+4wlnMM7xsk4hiShYLJy/GWCBm9wvbK5stGBDIqHeipY62PqGozhRSV7g3mfzrhSQuGHp0Pkc10ZkJSdfCVFU6VDOm/w7qqC5Qv/Q+5yG5AeK8YWDz/EC4QDUC/7yZ41K0k5gtQShpzpwOBSVcEQcuNYDbQM6owmC8fbfmN5hieBjdFeAfqGXE/unG2HkN2F83/dknxCbAWXkySlFzAbaE9tHTXboahWqkDV/2l2CHfGJMTKnCV6F3w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0EGn/n6; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=niuzhiguo84@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0EGn/n6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=niuzhiguo84@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com [IPv6:2a00:1450:4864:20::32b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdjkh0trfz2xGg
	for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 12:20:43 +1100 (AEDT)
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so9324215e9.2
        for <linux-erofs@lists.ozlabs.org>; Mon, 30 Nov 2026 17:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796088035; cv=none;
        d=google.com; s=arc-20260327;
        b=hqY2x27U5ejssdC7UUqrfwdfb1PhbNxqMehogaSoJ5ywjlIK45X921LBOKWYw5OdIp
         Z4wjV3G9BkvsdC/nLnqjQY7ersk9QsIUKT/WSQvYazAejznCEGmNwBbaTJoHEHeEzeMf
         YMzdCm24rJub7HNDMojdpAfqS4N6hK7+wa1Bc+9dze/R6DEEuPSLQtDrRRIdCj6KvooF
         f3qgTwWrGLhb94PgYmhf/Y+xOcAbdzft+g0TOG+cuj8JSgGXVetycbV2qP9Fl3dRr1Ew
         NZ/FL3qYhzaGVrBsfLl1jqu0TPND3Y/uYaNi6f0s+XgNRGWJRfGgyAFB2Ig7awv0Y0tv
         aDKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9agFAOtKN8jRXH5A2OI287moy8WnZKGjNmszIrQnlEY=;
        fh=8HY8/a+TSqWw+beBzCv3JX/1SxvJnOR+KMQ5RI+kGN0=;
        b=ftvdEWUA8n373wGve3yFzIZDOa9zA7TqBKZoiuXUNZiEf93buCnCinOqxC6ZGt2Qwd
         2wafYRohOmpuT7AndFNpKrB18b+K0EOK38yOx3CzJ8bsik3JaLlF11ISq/ojAbHcUVYX
         IwxKGCPK6g43N2lFrlDy9VUBo21EOg/Tey0teN8xHWh6IN0TPuQ3z4hFlgGb/C/tQLQO
         B+BF3FvADehE7SwlPg8Vbc+EGm2A+DWY1hmutUkbK0ujodzQq8qSnnuHyJupeOHVFHeS
         q6TSWknWxmLaKrncWXwoOzK6dz5rsu6vuULtyWb3y0OM1yUGZmg8Zghg0OKlob8Yn8VE
         Ds7Q==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796088035; x=1796692835; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9agFAOtKN8jRXH5A2OI287moy8WnZKGjNmszIrQnlEY=;
        b=Q0EGn/n6hz9K9vJlRi+3hCLFALyQ7iK2JiN7NadJtvT8GBEfk4vcrqVRKyGMmR4mpo
         LPDFH/PFbZ5TJnvYNdYbs2esk+L8eyXRw3GXe5I+nDNRh3lx21v1Mz0EPSJIAubFigh8
         AN0s5BQxZ96J8Ay7xL9wXG0Q5rID3ZSx1vocirStrq7MvrBazUFyh+brN4+PX3WRLaBv
         ODXu3wqLShIDkgFwMtpyX8p59v4OposjuJc1WFJGtiRvZCRd+Jl/vJcf+PO3Czk6S4ys
         wtl+Nht/VbD5trRKBrLiYccauwE8UNZDGY4KBpyZ0G9BtJS72KC2Nc/SstvptukDLzl5
         78Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088035; x=1796692835;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9agFAOtKN8jRXH5A2OI287moy8WnZKGjNmszIrQnlEY=;
        b=f7NaRGz8bK5KZ0y98awN/OybMqO4PtRNquEJPw1ZHV9QSve4w+5qXE2+yT0j2EMIir
         fQPqzqiVw12QoZ2ApO9h43OUiek1ltoM27H9P1K8P7ZfJAS4oWay9WBoFPyD1+EM20XG
         1EHX2VDH6HPuiAMYOatG1gLtG6RJXSvnuZu6dpodjfHUMKBRHIiPasvx5sWBqixDFOzC
         XbJ9kbWE6ISHpjWUVKmJWgZ5bZQjgU9lTEZ31fYSnuHsXlI7TvE1guV+4W2UxT7s0UAj
         HzirjS/iuIygmR5psmyKZhxXg00pFadEWmO6oFZ0fen2hcDqtEnrIm0r8NTIi+G2fyzI
         RKdw==
X-Forwarded-Encrypted: i=1; AL+hErHsWiIaVY9H8lONPwXb/se3DgmC66xgYqmpt5RN0Q+a8hIVwMyI91zWqP5XJdoAF5tGvhfxxGrTd0jPBQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9DVWE0tH636734aWfQElpY0pVY3z4X4O4MrbopwxkcpUZyaLQ3
	9mHAQJnzWJAc/UbGM2Dmx/vuF9+is1soBOZKo4tYedFlmoPVkuADLkDhTtbn30ODqOyOe4IMlzb
	6KZIPDpWxPWF0w87T7VU8redRG6leiqo=
X-Gm-Gg: AZFdTZcBGJP6DwdcrQN38ymjBY0LYOe86eKZY4S89hXTI5HtNJj416MR8M7nLr3pPEo
	X37Ld/jwVwtJ9yxqR1TZHgdIiSt4LwX0a/AerOEbfvXyCTtaJWIRBX/ZTe9I09ogP6eVV590GYm
	u7eFiwIagK3jL+J0OFQspd1/ly/MzquPne+bvW8N9HHIc+g4tHV2pYBUxQpl1c+0+PgSTjw84Iv
	cZwdiPe+1sU90mbmkvw0iHg1Gth8giH1aFRXIfi6X9TZaqDd7ZofNOygKQWLHYCeEa02u1c5c68
	4pF6CV8fouK0Y/53FeLjG0j8NeGUv2Z4BGX+K2doSn8v9t8rNvtRINNOPMcRAN8/RwJ2M0s5nfp
	DMlA0Zcr6J3mG+rM0HJLVNK+Dld4Cyvb7+TxG3vB+waumaDNMBYBQSnlD+Z0=
X-Received: by 2002:a05:6000:2f89:b0:490:540:f95f with SMTP id
 ffacd0b85a97d-4abb7b5cffemr70949237f8f.5.1796088034666; Mon, 30 Nov 2026
 17:20:34 -0800 (PST)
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
References: <20261127025636.1333457-1-zhiguo.niu@unisoc.com>
 <awkCSfgINQ3M3Cj-@MacBookPro.fritz.box> <CAHJ8P3KSJDEhtMLjxv7fJYR83YrvJ7Vbq6UzqxyKemEeayKbKA@mail.gmail.com>
 <aw3YlvheWdv4aZhO@XiangdeMacBook-Pro.local>
In-Reply-To: <aw3YlvheWdv4aZhO@XiangdeMacBook-Pro.local>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 1 Dec 2026 09:19:57 +0800
X-Gm-Features: Aa3M54pZOboVTnrlVLBHUr1T9hIyvXQYLYDiarkkLjTuzZadNhw0MCGUK3QG1ak
Message-ID: <CAHJ8P3Jm=sRVbQRkyh-o-vqaggbFiF2nJ_Rx2eiv-xYDZvWSHQ@mail.gmail.com>
Subject: Re: [PATCH] erofs: print error code in erofs_err() of erofs_readdir
To: Zhiguo Niu <niuzhiguo84@gmail.com>, xiang@kernel.org, chao@kernel.org, 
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

Gao Xiang <xiang@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=E6=97=A5=E5=
=91=A8=E4=BA=8C 04:12=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, Nov 30, 2026 at 10:05:05AM +0800, Zhiguo Niu wrote:
> > Hi Xiang,
> > Sorry, the contents of previous mail were a bit messy.
> >
> > Gao Xiang <xiang@kernel.org> =E4=BA=8E2026=E5=B9=B411=E6=9C=8827=E6=97=
=A5=E5=91=A8=E4=BA=94 12:08=E5=86=99=E9=81=93=EF=BC=9A
> > >
> > > Hi Zhiguo,
> > >
> > > On Fri, Nov 27, 2026 at 10:56:36AM +0800, Zhiguo Niu wrote:
> > > > Under system stress tests, the following log frequently shows up:
> > > > erofs: (device dm-8): erofs_readdir: failed to readdir of logical
> > > > block 0 of nid 124
> > > >
> > > > Without the err value, it is hard to tell whether the failure was
> > > > caused by an interrupted read (e.g. -EINTR) or a real I/O problem.
> > > > Print the error code so that we can get more clues to the problem.
> > > >
> > > > Also fix the similar codes in other erofs_err() call sites where a
> > > > real error code is available but not printed:
> > > > - erofs_read_superblock: "cannot read erofs superblock"
> > > > - z_erofs_init_pcpu_workers: per-cpu workers allocation and CPU
> > > >   hotplug init
> > > > - z_erofs_readahead: "readahead error at folio ... @ nid ..."
> > > >
> > > > Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
> > > > ---
> > > >  fs/erofs/dir.c   | 4 ++--
> > > >  fs/erofs/super.c | 2 +-
> > > >  fs/erofs/zdata.c | 8 ++++----
> > > >  3 files changed, 7 insertions(+), 7 deletions(-)
> > > >
> > > > diff --git a/fs/erofs/dir.c b/fs/erofs/dir.c
> > > > index 4aa52a5f204a..69aea8a7c3dc 100644
> > > > --- a/fs/erofs/dir.c
> > > > +++ b/fs/erofs/dir.c
> > > > @@ -83,9 +83,9 @@ static int erofs_readdir(struct file *f, struct d=
ir_context *ctx)
> > > >
> > > >               de =3D erofs_bread(&buf, dbstart, true);
> > > >               if (IS_ERR(de)) {
> > >
> > > I guess the correct way is that we shouldn't error out -EINTR.
> > OK
> > >
> > > > -                     erofs_err(sb, "failed to readdir of logical b=
lock %llu of nid %llu",
> > > > -                               erofs_blknr(sb, dbstart), EROFS_I(d=
ir)->nid);
> > > >                       err =3D PTR_ERR(de);
> > > > +                     erofs_err(sb, "failed to readdir of logical b=
lock %llu of nid %llu: %d",
> > > > +                               erofs_blknr(sb, dbstart), EROFS_I(d=
ir)->nid, err);
> > >
> > > you should just use %pe here directly.
> >
> > but for this point,  and also considering the earlier suggestion to "sh=
ould not
> > error out -EINTR" =EF=BC=8Cthis would be somewhat redundant; it might l=
ook
> > something like this:
> > if (IS_ERR(de)) {
> >     if (de !=3D ERR_PTR(-EINTR))
> >         erofs_err(sb, "failed to readdir of logical block %llu of nid
> > %llu: %pe" , erofs_blknr(sb, dbstart), EROFS_I(dir)->nid, de);
> >     err =3D PTR_ERR(de);
> >     break ;
> > }
>
> This one is actually better since it could print error codes
> in the pretty form.
Hi Xiang,
Thanks for the confirmation.
>
> Could you send another version so I can apply soon?
OK.
>
> Thanks,
> Gao Xiang

