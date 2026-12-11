Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8B2606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 11 Dec 2026 02:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH1Pud7p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jltrL3d1tz2xf8;
	Fri, 11 Dec 2026 13:32:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796956322;
	cv=none; b=H/ptq6c9aWwy+fe8hilDyecyFUJJaJ5jKcnPalvW5b3GKV71roLpZY626R8S/244Fe5pEmNK9AM6ynRJFs1+6LAbISfxHsPlXFL+6oxt11xcwcmokWGctwrT2rxtOlBLanHWr1vSNI4wnyV6aU+LNR7Ac4t3D80zCKm79+oPGiQOObLMS6QIzC+jyUDGw8Elz6TB9EMJD+lFgmIlaQFlikaBs43/Dzww6BaVLvfQvE6uF9qI8ZoQRoNO6B/Vdbmf8nF6QTV893a2RRJiSEqQgqzhTOaVwXLTNcbhFhEFlhqKvrXYubFcY8sZzYTFxIgTMC1yPYOvaS0tEkiH31AbUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796956322; c=relaxed/relaxed;
	bh=ziCirWPU7TKZlimGRXF2BFiPzdaLAHHx3NaInWjbld0=;
	h=Content-Type:Message-ID:Date:MIME-Version:Subject:To:References:
	 From:In-Reply-To; b=oukpptn4hfXvSWj6scWbBTCgBE3K5IU1y6plFf95RNHT6Zzk9OZsQTq+sRH8/TTD63G+r60/1cK43Dywb+1VOr1QFZND4ryPPVTUBH/qm2WwIEvdTGyvBQOs2TRqXO8FKxz5E7XCMdjd6EsZv9rZFouHspuD96dTdJ8Y43Fv8CeUEHFq5KiEwkhYoNf547qHT2qFsbNCCIFUIV7LYB8MYoL/ZEJAZgOZaflIyusGvctQCPPpnJh35EblFKimODTwI2piVtqG4kOwfPVRhzaHSuTAt7CMDbOIViAqLPQM6EDTNg5uQOHbVyaqMO/Eg6vhPqnhSb5VdKQy2H77RZRrpg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH1Pud7p; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com; envelope-from=stopire@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH1Pud7p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com; envelope-from=stopire@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com [IPv6:2a00:1450:4864:20::52a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jltrJ0RBtz2xcB
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 13:31:59 +1100 (AEDT)
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so374218a12.2
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 18:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956315; x=1797561115; darn=lists.ozlabs.org;
        h=in-reply-to:from:content-language:references:to:subject:user-agent
         :mime-version:date:message-id:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziCirWPU7TKZlimGRXF2BFiPzdaLAHHx3NaInWjbld0=;
        b=FH1Pud7pvxQzDMhoCuSOE2NYUa7OGn+M9nCivKx5jiokH+hu9yRTD1UQkLv9O6/hh7
         poQ4sjUlc41d2IzYxlHMC+cYXa0Q+qKZcb7MQd34sfQ2bHlExEHAD9YmZvauKd3/znx1
         QpGE+8LdKe5Bk47xHY4glI1AyxGC82gZnKkrboHaC/5c3JnLcmzSRJk5h/nHFo9ppum0
         7R8HU+nY0AgIDq5bXj8Qv74Ju00CesEHRM8Iyef5pzuIUZXqCZyaLtxY6xlbedISz3Jy
         ETNedHGcKF1s59Bsl7sK72KIDA7W2i2Ia8enurBLhQYP33y4ydJaVpHq+Nm3JDqYgct1
         rp8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956315; x=1797561115;
        h=in-reply-to:from:content-language:references:to:subject:user-agent
         :mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziCirWPU7TKZlimGRXF2BFiPzdaLAHHx3NaInWjbld0=;
        b=UBt/2OXP7sQ4zkASQoLvPtYtufOfPDxRCvQMkH8SqEMGl5MAJ1TLiu7iAvQ+eQk9eI
         BRzb0i2ZChehzfA2eL3mY/TD1UjAc/3SKjFonubUf2ky/m/nmvjy0MyidrxluvJT+053
         QTwUqiKtGlyvPb7HEoeLGobzsiW9qxBDpGNc8K3gE0SYEs6zuaNYYeQSPWZU23te02H1
         FmGx8YixvcZmEGRio9+r25thibXkaCRPyPvHO2XpbkWPNaKdKCWS5JQWGoglAGfmHMQw
         3CQOMo5WFeS6cBdXiS4NyS6HonfoofMUsHPPUNjJpEhbJ8nOwn236KLQqgWoedK5APfT
         p31w==
X-Forwarded-Encrypted: i=1; AL+hErFqqNVNz5nkg4Grsb7M/Fe77nmb2Dxbyb+xX+fPvzuypHKD31wGBj3G8Hql3wJ7DamudFjN/DzZVq/znA==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGyQ5xDeE6LvYtKTxjy+yzU93ip1G3WqCi+ixw1Q4yzIasEELxO
	EHWlZOeggBxMTJzEe7u8eFiJ2DZ2qdgdJtoHvftYVcEG+QGKVQ4x193G
X-Gm-Gg: AZFdTZf9cMaSZPeUy+aSrAYxt7X5KjTOQey9PlCBIDHbSJcjiFSSefx8aq/ELXX/Qnu
	MhscRZsInOK1Ltwhd0bKbzuWisS8PU5XUOHcld/yGFObx3PFUyrkGWd1g70lVMZM/TzxWRkyMcj
	7nJibv5XzrnYTR899bN2gqUiXyeEv+/4tnJT0mA9f4PX8tbIH4eGXymq0tOh0Z8urSWqBPPjVPV
	9GpjRHE33TUrTf70sRevNWpuqD6M8fEpoHTU43B4o7uINfO4u6A3qdtJ/YwqIGWHnj/eD30d5Z3
	coDO43OI59UGpkEdiqtURNPZ2o5OGsF2TzRdqabKPCuuP8NXllLN0Fi8ad53KC40+7XFxQ2xmy1
	P/vg6AqW5eN1r9SqqMKPsPqy9SFZv2FTnlNH3mRiFlfZoEaXxvh3I/HL4PGz0mc+vXRH9vDhMTJ
	aagrmjiY9WTD34YHVJMF23+jX/YJkb+giaMqtK68MITQpMzfWN2rRcePeWFbHZcd8FF6pDr8sk0
	KKEZtIw8dL3h5BLb/XeCqbNFaWKyqFo+0LA80JZ297Fd8RQy6bdgQxS83WohUpurXIv5hOO7L2u
	IHd9NgT5PwSybQX4IFDAzz6yCxd1hfdy6m2kXNDPT3EyAg==
X-Received: by 2002:a05:6402:914:b0:6b8:818d:520c with SMTP id 4fb4d7f45d1cf-6c169142997mr725847a12.5.1796956314825;
        Thu, 10 Dec 2026 18:31:54 -0800 (PST)
Received: from [127.0.0.1] ([124.70.231.37])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a3c9f8sm330414a12.28.2026.12.10.18.31.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:31:53 -0800 (PST)
Content-Type: multipart/alternative;
 boundary="------------98bO2C0Lcn9nYbIwH9HC9idU"
Message-ID: <f00df80c-08d9-45e8-84d7-79876a40ad3d@gmail.com>
Date: Fri, 11 Dec 2026 10:31:48 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: Question about submitting erofs-utils Issue #38 patch
To: Seikh Imran <seikhimran1010@gmail.com>, linux-erofs@lists.ozlabs.org
References: <CAK_UmHSgR7sSm4P_9s7RMS+maKWbi7emfSsh4h4m3iefA3dAnw@mail.gmail.com>
Content-Language: en-US
From: Yifan Zhao <stopire@gmail.com>
In-Reply-To: <CAK_UmHSgR7sSm4P_9s7RMS+maKWbi7emfSsh4h4m3iefA3dAnw@mail.gmail.com>
X-Spam-Status: No, score=-1.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------98bO2C0Lcn9nYbIwH9HC9idU
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Yes, please send the patch inline as plain text to this mailing list 
using `git send-email`.

You can follow these guides for details:
- https://git-send-email.io/
- https://docs.kernel.org/process/submitting-patches.html

Thanks,
Yifan

On 10/12/26 23:55, Seikh Imran wrote:
>
> Hello EROFS maintainers,
>
> I’m working on Issue #38: “Directory Block Spare Space Is Not Zeroed” 
> in erofs-utils and have prepared a fix.
>
> I’ve committed my changes and pushed them to my fork:
>
>   * Branch: lib-zero-metadata-spare-space
>   * Commit: 9f3dcdfa41de5fc98bfbe9991fb4e698fd8e3fbd
>
> I tried to open a pull request on GitHub, but the repository says that 
> the owner has disabled pull-request creation.
>
> I noticed that EROFS contributions are handled through the mailing 
> list, so I wanted to check the preferred process before submitting the 
> patch. Should I send the complete patch inline as a plain-text email 
> to this list for review?
>
> I’d appreciate your guidance. Thank you for your time.
>
> Best regards,
> Seikh Imran
>
--------------98bO2C0Lcn9nYbIwH9HC9idU
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><span class="line"><span style="color:#0a0a0a">Yes, please send
          the patch inline as plain text to this mailing list using</span></span>
      <span class="line"><span style="color:#0a0a0a">`git send-email`.</span></span></p>
    <div class="moz-cite-prefix"><span class="line"><span
          style="color:#0a0a0a">You can follow these guides for details:</span></span></div>
    <div class="moz-cite-prefix"><span class="line"><span
          style="color:#0a0a0a">- <a class="moz-txt-link-freetext" href="https://git-send-email.io/">https://git-send-email.io/</a></span></span></div>
    <div class="moz-cite-prefix"><span class="line"><span
          style="color:#0a0a0a">-
          <a class="moz-txt-link-freetext" href="https://docs.kernel.org/process/submitting-patches.html">https://docs.kernel.org/process/submitting-patches.html</a></span></span></div>
    <div class="moz-cite-prefix"><span class="line"><span
          style="color:#0a0a0a"><br>
        </span></span></div>
    <div class="moz-cite-prefix">Thanks,</div>
    <div class="moz-cite-prefix">Yifan</div>
    <div class="moz-cite-prefix"><span class="line"><span
          style="color:#0a0a0a"><br>
        </span></span></div>
    <div class="moz-cite-prefix">On 10/12/26 23:55, Seikh Imran wrote:<br>
    </div>
    <blockquote type="cite"
cite="mid:CAK_UmHSgR7sSm4P_9s7RMS+maKWbi7emfSsh4h4m3iefA3dAnw@mail.gmail.com">
      <meta http-equiv="content-type" content="text/html; charset=UTF-8">
      <p>Hello EROFS maintainers,</p>
      <p>I’m working on Issue #38: “Directory Block Spare Space Is Not
        Zeroed” in erofs-utils and have prepared a fix.</p>
      <p>I’ve committed my changes and pushed them to my fork:</p>
      <ul>
        <li>Branch: lib-zero-metadata-spare-space</li>
        <li>Commit: 9f3dcdfa41de5fc98bfbe9991fb4e698fd8e3fbd</li>
      </ul>
      <p>I tried to open a pull request on GitHub, but the repository
        says that the owner has disabled pull-request creation.</p>
      <p>I noticed that EROFS contributions are handled through the
        mailing list, so I wanted to check the preferred process before
        submitting the patch. Should I send the complete patch inline as
        a plain-text email to this list for review?</p>
      <p>I’d appreciate your guidance. Thank you for your time.</p>
      <p>Best regards,<br>
        Seikh Imran</p>
    </blockquote>
  </body>
</html>

--------------98bO2C0Lcn9nYbIwH9HC9idU--

