Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC7C606A32C
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqISi9s2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp62C1wngz2yDc;
	Tue, 15 Dec 2026 04:03:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::a36"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797267795;
	cv=none; b=MXKOmPnET3NdwG0uxEDwoihVpcLIiZmYRgHzxbVNclrM6MdmNRJxBJsEs1s5jElbCUMSQvfeeRjlnudKAwxluB6OYVDaw+xTot6nM2/DNZ9JUDmgVjh2nVyel4QRkFnZYZDA5G8oGMqdujIyla4BD6Y6wE3n5Z16uc9Up3shP6NHt/nRIpGZGKynlGRitl5CLvQvW79BZmOU3MooyCBVeqD3nuQj4DZ6t2xCo5ogauPMywRYSCuR6L2B6w8JW4iNJgazhcWLT4tglPtnE9wSLZwf0oqdmBh3dMoIMYdEUg+KtFE84cmo0fAXu/hEHfzWyZwvYIQho3Duev7dVnPnYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797267795; c=relaxed/relaxed;
	bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=hrk6OADSm71On6wQ7ccW/sAAsmLbDTT8nAP/SW0cYy6ofR+/nzh8gCpIwfae4Fs2xfFChCvpKlgY//KBv7p3d8oQvT6ZKw89p80bg6oodACG037ZGYmMGcJoBMWb69i4XSzJnQVtaKJLZ09A6Ufw7ZFNDbGZCsz5v2Soz2Fia2u+tH9ywgJAcO0nDF9EVE9H3qHOUhvkbemKP4wioCLzEy9DoK4Gj3IqyX03iN03EGdJob4Hc2CR8ZCC+VeYvDs8unjXCPMpzL3S2VeYvbHQFj9sbNfEm2cTphaeZRu3dmKBxRHHCySQ+vKagE4XfOlKPHbDjoGEheXrhDKqhJQYdQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqISi9s2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a36; helo=mail-vk1-xa36.google.com; envelope-from=petegeeg@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqISi9s2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a36; helo=mail-vk1-xa36.google.com; envelope-from=petegeeg@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa36.google.com (mail-vk1-xa36.google.com [IPv6:2607:f8b0:4864:20::a36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp6294Pfzz2xqt
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 04:03:13 +1100 (AEDT)
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso155944e0c.1
        for <linux-erofs@lists.ozlabs.org>; Mon, 14 Dec 2026 09:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267790; x=1797872590; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
        b=jqISi9s2IcmXZYGSzW636V1O3kpjHjB0bM7M4gPQxX3mwJfTQxOqSMM5Fju5LfD19G
         5MC4+mGBpEhvxfuyaWt2pPvaensybIUGDcfLFLjhkmhELJs1sFaAGmAdYeMyjch+nwBJ
         /boPNG4Depyvi/VKeBefg7lu2JEdrtPE01qmXp3JTuL6NNSaFEaDjgXkjlyJiHFXg0p2
         +/DqRLrJqZ866JLJtB0CBnBpoLrFCaIPJ3tfPwIj1kBUj6UZCmlfBeP2VhVPX9CepUZu
         HQXtNNOh1jje3IFHGSqp7bRocedqJIHc+KDaFSkgp0Esuv8J1nLswWtcm5M8GpW100LB
         hgNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267790; x=1797872590;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
        b=pBTnHEpZJhcGKIjdOLCMu3nPfZ6MPmPlor7yjKiSO8st4CrCDGs1sNXITmEvIoEJfW
         lsZzyyDNm1JVvTlhpA/wZYwV7lRJagscW4lKag3XIQv/U2vgSaZAKUgMwZQ+wlzEN04h
         vB72R9pEmjN2119UzsoYWQqJC7EqA0EOV51dVUa5eG2MNkwDCeSK66sLVMm+d6umU+ZZ
         KP62t3lxUKdRTD30X9TorQ4Lb0jPuMeS/wZpGwpxQFhz5XxaRpVs+bMkIw5LJBeqHcUD
         xmbewbthyNHMR52kwWa4OtxXncJrfCuMlbhwtZdP8k7Ax0uDvN9sMzQdSYz5aVdK3wt6
         VWXg==
X-Forwarded-Encrypted: i=1; AL+hErE8rZjO1ghYHPRcj7ToxqrLiFp6B6ZFTHVC8AvZ/ujs5I5WZaLUGWPtvgiCdtzWw8zb1cP8VdJwB4FC8A==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHyoxoTIcMuQDv3JmeFiJAWqsrmRC6+//i44qMxql3JSzd1rczF
	FNnegW+Ub6hdY+Cw/B+XBlKMym9m9W1+ZTwY0ZVQkvlmFDubyQ2+jIEI
X-Gm-Gg: AZFdTZczNbv2IR9cjyxp6J2wb3kmZDBOOj0ezqYQDcwcwNYqftVhK5KP0IkQn1Kv4Ax
	9IRWaQWlpWwL/AsLjtvGRnSkZe0IB4GFGDg9tB8V/GlYjqbVDup4XRaygvMVXiovK0DAmEpTamA
	FR/Hxj9qDoesYcax3921Xir/7wRxFHdyiM8JCQj7Peg2f3sFKtfmuHVh+ojz6uTrh7WjrvyRAY9
	sC+WpaUWz+KwZUfubBv7OU2hCls6Q8hEGrsj/Xu4nxmMnhlOJB234bI+r/w6sTCpz/jgRKYwL1b
	EaQMoE0/pX8yB3dduz25hEWb9xNBLF+daUaif/+ovecLEUaHhayZ5ZHyBBYmpG1zRfWCLFzaJXf
	RfSqzVLSbnpdY50APuz49q1g2HXUX1Hdo63l0wLM4tqDE7VCOlFSu/hognudZAS//0ki8kXzL+Z
	j4GkN0KwTScQA9FEOJiT8it1fkU4NZoOGXzOJ/gsc7HhdNmuhsIywPTyDlo3teym6UgyvkYHpQo
	a+w3DJDl1UO2pJb95NgdsmC/PZtmQ6sICRkUHWq1uig/2k5/2mcnxrnnKlcDRvC7O4YC7Q1/wuq
	pG5ase5N3TqBt1czMTq04A4zO86w4AVEpqQ=
X-Received: by 2002:a05:6122:630d:20b0:5f0:42dd:c464 with SMTP id 71dfb90a1353d-5f19ee60b7emr227753e0c.2.1797267789075;
        Mon, 14 Dec 2026 09:03:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id a1e0cc1a2514c-9a147993861sm2264120241.4.2026.12.14.09.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:03:08 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Gao Xiang" <xiang@kernel.org>, "Chao Yu" <chao@kernel.org>
Cc: "Yue Hu" <zbestahu@gmail.com>, "Jingbo Xu" <jefflexu@163.com>,
 "Sandeep Dhavale" <dhavale@google.com>, "Hongbo Li" <hongbohbli@tencent.com>,
 "Chunhai Guo" <guochunhai@vivo.com>, <linux-erofs@lists.ozlabs.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH] erofs: keep the current DAX mode on remount
Date: Mon, 14 Dec 2026 10:48:20 -0500
Message-ID: <20261214154820.44712be10df586d7@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remounting an EROFS filesystem with dax=always on a device without DAX
support makes reads of uncompressed, non-inline regular files that were
not yet cached fail with -EOPNOTSUPP, and their mmap faults raise SIGBUS.
mount(8) does this when it reapplies dax=always from /etc/fstab after the
initial mount turned DAX off. erofs_fc_reconfigure() copies new_sbi->opt
into sbi->opt without the mount-time DAX checks (a DAX-capable device, a
block size equal to PAGE_SIZE and no inode_share), so DAX_ALWAYS is set
even when sbi->dif0.dax_dev is NULL. Keep the mounted DAX mode on remount
and log an info message when a remount asks to change it, as is already
done for domain_id.

Fixes: 06252e9ce05b ("erofs: dax support for non-tailpacking regular file")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc7 in arm64 QEMU with an fstab dax=always remount
through mount(8), remount,dax=always, remount,dax=never, remount,ro,
nouser_xattr and a file-backed mount. Applies to erofs/dev and linux-next.
A minimal reproducer is available privately to maintainers on request.
 fs/erofs/super.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bc..178a608ba 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -917,6 +917,16 @@ static int erofs_fc_reconfigure(struct fs_context *fc)
 	if (new_sbi->domain_id)
 		erofs_info(sb, "ignoring reconfiguration for domain_id.");
 
+	/* The DAX mode is decided when the filesystem is mounted. */
+	if ((new_sbi->opt.mount_opt ^ sbi->opt.mount_opt) &
+	    (EROFS_MOUNT_DAX_ALWAYS | EROFS_MOUNT_DAX_NEVER)) {
+		erofs_info(sb, "ignoring reconfiguration for dax.");
+		new_sbi->opt.mount_opt &= ~(EROFS_MOUNT_DAX_ALWAYS |
+					    EROFS_MOUNT_DAX_NEVER);
+		new_sbi->opt.mount_opt |= sbi->opt.mount_opt &
+			(EROFS_MOUNT_DAX_ALWAYS | EROFS_MOUNT_DAX_NEVER);
+	}
+
 	if (test_opt(&new_sbi->opt, POSIX_ACL))
 		fc->sb_flags |= SB_POSIXACL;
 	else
-- 
2.53.0


