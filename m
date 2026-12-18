Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F345606A32E
	for <linux-erofs@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8lmLPc+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrYMV5d2nz3bt2;
	Sat, 19 Dec 2026 03:41:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::12e" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797612102;
	cv=pass; b=oyzh8xG7xL5YAtwEN6OUXMRi9YHxp7si+MOWahn10DRlqHe7wtEjodoLGWnZC8Pn8N9qgbbQyQzbZtdR8d3Aq//EHOC4xVlM63b4+8YHPhGfn8D0Zmd4TsEZHdJ3kAHh/28LmpFrt45p20x/59rqLfsJX6vxmdhCvhXf7Y3rVj+GyIWA1xEgJWxPAQuYz9C7vqj6PVrqkXHPxbVjZe9nlvByPUTEzsp5E3SXQmvW5PJ+QYzrccj+mujQeFwxcSN5aT4L3DzaLa8cI/4DyKbZY38mJQJsdBG6WyP5TiO0x6tMSAUPpxBuGSmQRYW1VRTgD2t5XXR9UkH7IrOcJEC1Rw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797612102; c=relaxed/relaxed;
	bh=x3CSWZESID9CqOqlsmWdml1eGnzGsjnbqrK4NqEMR6k=;
	h=In-Reply-To:References:MIME-Version:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=CubPbX7QxiiMzWDyX6SLYbJvx1qp/h20OYccz5C/iaYvjn1RQSUN44A7vgvl0DH4Op0I+17VdAElsJdS49TBl8YWgKcrGnH6MQsjszgnnOfTGYIByckC7s63AOfJGrFCgrkp3i/bsAeCBZBCwsJrMqG6ppRCafK0bC3rrKhe9vGZ8hDvdeYv6ObgOVN879VolB3x4JDKv1Xf4La0NLWa+gYi/iyCq1g+cyJ53RcTvG//oycRPnVyuOQ6lJcIGQE4+/qFHUCGAnufxFty0awkiauyvp7sgokR2NCXYc4QxQ/YjKkJo2nKvHVBL4V8lrF2mR4def8Eik4VNTlPp3m0yA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8lmLPc+; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com; envelope-from=fanjingbo1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8lmLPc+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com; envelope-from=fanjingbo1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x12e.google.com (mail-lf1-x12e.google.com [IPv6:2a00:1450:4864:20::12e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrYMT1mxFz3bsR
	for <linux-erofs@lists.ozlabs.org>; Sat, 19 Dec 2026 03:41:40 +1100 (AEDT)
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c568849c81so1034322e87.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 08:41:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612096; cv=none;
        d=google.com; s=arc-20260327;
        b=SoHD5mrxbbYnx0fo1LNq9GJ0XJF8O5wv/JadW0ZsoSWyaCyo6NL8LnJZIUWxNJv647
         Gyj6l4JTp+yGzp3CFOt9tbPOaR2LbNwAeGEM4oxrWeb0NdcMttRQWQdQMHbqjtSzCKIA
         IGCjFdvZraVW2j3VuFcJn/Kx9/gHnCxRyy9BPBvLTBa831GdXY/ausJyZneDTlQERSCZ
         xxdCjwhae7L6V/tpLiSsRWxpiColyjo9md1/KYU/g9gfLt2jvWqYPCxtB8tdqz95PDUG
         Do7KmXnVwzgIQ4vG94vx7KlIWTN1Kfrr6rD+itsilHJc/FvwEYyCzDzklNntLtXR0IPn
         oxlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=x3CSWZESID9CqOqlsmWdml1eGnzGsjnbqrK4NqEMR6k=;
        fh=2PWV5N7z59aJlnK+QDTF4VJLV0j4Fh+sNob8XvO4b14=;
        b=O9/uhH8zhEuWAWFv8m0g5NMp7N5KCmHwqPwAeZXjsSZgKXxAv1iTDvNYpsJXtEY/Mv
         QxzrFb7IGz2+APPjXCJDOC+hW24ki5nTz27esNtfb0zu0KrG5dVvSedr56xMQjAon5aY
         ryaQs4bVuJplhsx5wiu+QeEmc3t/GsDzgelg5A1UdeS/OlmtcNkNr7q1lb7BJz/fmMP6
         5n1q4j78VmtDfybriKI0etkj9xVyIYAqstdgooqIZU9hxGgxqmY6J3a07oSSarORbOyV
         v+kHsVUDZytrQ5bxmhXzrjeZVxqJ0do23+8gUrRlTbLwGbcKx5srm1gE/X3bUPUM3ybg
         RgEA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612096; x=1798216896; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3CSWZESID9CqOqlsmWdml1eGnzGsjnbqrK4NqEMR6k=;
        b=Z8lmLPc+c/AgUBJvkiIVcJihGIE5b8/NJJlCWB/xnFpnfbdut0DZsZIdUVkacVi6Jd
         F8Y4GTDXOb+KWlFqCp+zjYChe6eXHPed3letgI//dYPg886ASGi0NAuA6AUKdG1lNKsb
         c1LQgPk+7SxVvUpc5O8Lq+Q/0qFMdlvhcF1JMGPixWMFF4DYs13h9e4Rz9d/bIm2x49X
         qSsuZSnsM5z3DF4bEkMu+TuMy+owfXia0+Z9QHtGlstg4xWulBzXLwcPXvKcd1CzyWFI
         WgLFiGyT1gQKe9eSW+M9sv23iLyLNHW/pOZ4UMX8WV7YyGYNo35nyIlWabFBE2/WqZJs
         jpmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612096; x=1798216896;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x3CSWZESID9CqOqlsmWdml1eGnzGsjnbqrK4NqEMR6k=;
        b=1IgjypsH2YR2ddisFMva3Hopgm1ZBWdE6bg0tMmljcqIES7yK6fWoxcnzMsfUY7OMa
         WcD/1ZLhRqon8jumBMHtfPlmusu2rtAd6ayHvR1R53aaPDO3dX+PvFDQ7bs4Cc+9Fq0e
         Cirl22Df5A7WTM286ejdW47MDv1jinyMiEfv1upopmI9WfuPqB9fg5Y1luW3xwsrwRR+
         9jvimIEbrZP4A+ry3kXPxhcHaNxkeMmOkTT3UWZ8QJueNjylvp8JDKofy4QpMYD7vjjq
         ZfkDh4DvEjtpyx0Ktmzm8HQ/RYmrLJ82xC/inCHG6Ok2EvSSQJh3KxoLx+yB4YtzdbMQ
         lLMw==
X-Forwarded-Encrypted: i=1; AL+hErG6t5BJEC6kIfOe/0wyaekP4r2Gv5ARAVx3MMkGammDtAhblqMgSUsffOL3JZPQHKzBeNnPbxLAiSFmFw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE4mLAx4jB/yisN2MP4hvwVoBgxd1XIB+JJ1ay2ez8RZt3w6g9X
	CnIiiENvC6xlLIqlgs9zLOB9UxMDxd3Clg0napl8G8WH19lgxB2fTtOoocn8vZhcXtpb6DkqBmj
	ImxLrihmsZGd3bh97c458rdhygJJXASA=
X-Gm-Gg: AZFdTZcho8jCGfU/1HUKf2lbcdQFrpMngLE2sjSQbVFWlZOyOAPKAaxa77VjP7AdATB
	ioSPHgFwfgFlqtk0dy2rTOTZZasVLkWn/WvfxRVEgayqnHuRxU47nq5u2OUTCedfwsdwk7Tt2CV
	xIWuIqKE1o5o72EMjbf3NoyGISy8pcDu0jB7Pe0KZhfNeVQcgTovnRezgozG8ZbvqvUt+fJWEAS
	VDfcm+i0yLtkRdiCshtW+9oKN3prU3X/y4rzjjRzyVOiqF0PRkWA61C1NyxX/OiF8rW0OH+uYhw
	go7AsNPO2KoTozTmBUqB3Gf9mhzZ3SDwFvJFr97qs5600YLIeWAcsf/4z6J9sRHeZrbD2SIIqv8
	bYx0rEzKrSW1sYXc2RBGQhdmc1lxLv3dnB4GIDKRGUg8tih6stsVymmmo2Q==
X-Received: by 2002:a05:6512:234b:b0:5c1:513b:5729 with SMTP id
 2adb3069b0e04-5c55af18c48mr1624415e87.51.1797612096161; Fri, 18 Dec 2026
 08:41:36 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:41:35 -0500
In-Reply-To: <ayVMWqKPEvzNyr1_@MacBookPro.fritz.box>
References: <20261218125249.57977-1-fanjingbo1@gmail.com> <ayVMWqKPEvzNyr1_@MacBookPro.fritz.box>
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
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Fri, 18 Dec 2026 11:41:35 -0500
X-Gm-Features: Aa3M54pUg28cvbBM0nQ0Mim_tn6ptzAa4etfk9HsBw6AJptQwwJPJlsznOzXVv4
Message-ID: <CAEfkMD8y1MNyvWyk9AFVg+k0MAJxQCZv-CZ-UEfH_8LWqxubjw@mail.gmail.com>
Subject: Re: [PATCH] erofs: restore outpages check in z_erofs_lz4_handle_overlap()
To: Gao Xiang <xiang@kernel.org>
Cc: Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>, 
	Sandeep Dhavale <dhavale@google.com>, Hongbo Li <hongbohbli@tencent.com>, 
	Chunhai Guo <guochunhai@vivo.com>, Junrui Luo <moonafterrain@outlook.com>, 
	linux-erofs@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gao Xiang,

On Fri, Dec 18, 2026 at 04:08:55PM +0100, Gao Xiang wrote:
> I think this case (map->m_llen < map->m_plen) should be disallowed
> from the beginning but we still need a ztailpacking fallback for
> old mkfs.erofs but hopefully it's just a 1-block workaround.
>
> I think it needs at least more than one-block to archive your
> rq->outpages < rq->inpages, so could you check this?

I tested your diff (using i_blocksize(inode) instead of
erofs_blksiz(sbi)) and it fixes both v1 EOF big-pcluster cases cleanly,
while 1-block EOF fallback still works.

However, rq->outpages < rq->inpages can still be hit via managed_pslots
reuse, because z_erofs_pcluster_begin() looks up pclusters by map->m_pa
alone without checking pcl->pclustersize or pcl->algorithmformat.  For
example, with two extents sharing the same m_pa in a crafted legacy
image:

  Ext 0: la 0..8000     (llen=8000), pa 16384, plen=4096  (FULL)
  Ext 1: la 8000..12388 (llen=4388), pa 16384, plen=12288 (PARTIAL_REF)

Both pass z_erofs_map_sanity_check() with your diff applied.  During
backward readahead, Ext 1 registers pcl with pclustersize=12288
(inpages=3), then Ext 0 reuses it, sets pcl->length=8000 (outpages=2)
and clears pcl->partial, hitting the same page fault in
z_erofs_lz4_handle_overlap().

I verified in QEMU that this still panics with your zmap.c diff alone,
and avoids the panic (failing with -EFSCORRUPTED) with the
outpages >= inpages check.

Would you prefer fixing this by tightening zmap.c + checking
pcl->pclustersize / pcl->algorithmformat in z_erofs_pcluster_begin(),
keeping the outpages >= inpages guard in z_erofs_lz4_handle_overlap(),
or both?

Thanks,
Jingbo

