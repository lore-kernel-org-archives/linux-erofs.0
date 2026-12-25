Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55930606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 25 Dec 2026 02:05:54 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwTbh4SqWz2yS4;
	Fri, 25 Dec 2026 13:05:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.62
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798164352;
	cv=none; b=I4QlvNVf6+k8nJdTRwz0PMqXn4uc/D62l6VT6ZtaA7+qmROuC9Ix9VSj7az42UwJfPUGjJFjUjtDMbJuWHlBv3inMz3bALJ4eTHdsP/glJhFkk8dLD5EciQ7e3eHbGASqp4V5jafCmWd47xEnBkw/NPQ72SOkg6NQZtR/yO5z3cmTtwc+EDKLy8pwi967ZD2ro/uwtyPpAcaCoyTv5yROa4Bg5wJv94bwvOveHrKvO0vy3O195koHgLws4P7SOKF3UgNad20ccZu0oRpfZuRZXvT8/dlOUyH+d3kFkGR3iBw9ov6iZifRaI+FOlPDpr0tOhknH1r39tmUhdKYY0iRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798164352; c=relaxed/relaxed;
	bh=omjJ/E7UCA9kePy5MyW38vVOkc5iokyumozOWD2FxSc=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=Jd2jv/BpmGM9brbygESzlYJecOuZjGiKC24VaaQNXwhJiu1qn/V/W1YNqpwXBpMgu7lh3V0oQAyj1zdqCt9/5XSnH3Awdvr0nY8yvDPCNnWk0fTMeEuOg2TUXUEIuMtq1hUjXqCxL53jgN+FwNsnPKevLPW5VEJL+Olp1yPLgv4ymakrGTeZlW3/3HD2x5fnS6aK8BBpmVTAQIRQYaJ76TOqrIzNytU4awNu0vPiGb0vhXA58StGGCif4K1SGnTz6FKxTQRrCiMtgg0XjxFAvU8V4fq2/r7AIC9XdGf2fFAfwQ1tdeuo7u9AVAKvrhK/C2cJ1wgOCWqEoYe8tS15Bg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com; spf=pass (client-ip=115.124.28.62; helo=out28-62.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org) smtp.mailfrom=cyzhu.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=cyzhu.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cyzhu.com (client-ip=115.124.28.62; helo=out28-62.mail.aliyun.com; envelope-from=hudson@cyzhu.com; receiver=lists.ozlabs.org)
Received: from out28-62.mail.aliyun.com (out28-62.mail.aliyun.com [115.124.28.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwTbf4d3Jz2yRc
	for <linux-erofs@lists.ozlabs.org>; Fri, 25 Dec 2026 13:05:48 +1100 (AEDT)
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09468792|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00564986-0.000461369-0.993889;FP=1103956146030004210|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=hudson@cyzhu.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kVdR5de_1798164340;
Received: from smtpclient.apple(mailfrom:hudson@cyzhu.com fp:SMTPD_---.kVdR5de_1798164340 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 10:05:40 +0800
Content-Type: text/plain;
	charset=utf-8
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] erofs-utils: lib: allocate non-regular tail data on main
 device
From: hudsonZhu <hudson@cyzhu.com>
In-Reply-To: <tencent_76EC54364FC316A425F73E2AAD556DBED509@qq.com>
Date: Fri, 25 Dec 2026 10:05:30 +0800
Cc: linux-erofs@lists.ozlabs.org,
 Gao Xiang <xiang@kernel.org>,
 Fengze Liu <fengzeliu@tencent.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <233BE101-B430-4B7A-8C6C-7ED1314945C2@cyzhu.com>
References: <tencent_76EC54364FC316A425F73E2AAD556DBED509@qq.com>
To: Fengze Liu <1294581453@qq.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chengyu Zhu <hudsonzhu@tencent.com>

Thanks,
Chengyu

> 2026=E5=B9=B412=E6=9C=8823=E6=97=A5 17:10=EF=BC=8CFengze Liu =
<1294581453@qq.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> From: Fengze Liu <fengzeliu@tencent.com>
>=20
> In layered rebuilds with multiple blobdevs, =
importer_params.ddev_id_def
> is set to the current layer's external blobdev id (1, 2, 3, ...).  =
When
> an inode has only tail-end data, erofs_write_tail_end() allocates its
> tail block on ddev_id_def regardless of inode type.  For directories,
> whose dirents are metadata belonging to the main device, this encodes =
a
> non-zero device id in i_blkaddr; reading the dirents back then fails
> with "erofs_io: invalid device id 3" and an I/O error on 4+ layer
> images such as pytorch.
>=20
> Only regular file tail data should follow ddev_id_def; keep =
non-regular
> inode tail blocks on the main device (device 0), consistent with how
> directory data is allocated elsewhere in lib/inode.c.
>=20
> Fixes: 54dd7ebd10b5 ("erofs-utils: mkfs: enable `--blobdev` for flat =
inode layouts")
> Signed-off-by: Fengze Liu <fengzeliu@tencent.com>
> ---
> lib/inode.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/lib/inode.c b/lib/inode.c
> index b8824e2..a499aca 100644
> --- a/lib/inode.c
> +++ b/lib/inode.c
> @@ -1152,7 +1152,8 @@ static int erofs_write_tail_end(struct =
erofs_importer *im,
> 				params->dirdata_in_metazone;
>=20
> 			ret =3D erofs_allocate_inode_bh_data(inode, 1,
> -					in_metazone ? -1 : =
params->ddev_id_def);
> +					in_metazone ? -1 :
> +					(S_ISREG(inode->i_mode) ? =
params->ddev_id_def : 0));
> 			if (ret)
> 				return ret;
> 			bh =3D inode->bh_data;
> --=20
> 2.50.1 (Apple Git-155)
>=20


