Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8512606A33B
	for <linux-erofs@archiver.kernel.org>; Fri, 18 Dec 2026 01:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=bp/1B4kD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr9SY1wsGz2ylm;
	Fri, 18 Dec 2026 12:44:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797558285;
	cv=none; b=b/8BBiVXhpL6I2T+GT//1LNltlD491RvfC6zYUQ9YBJt4dNFZzJl0VXnoeTqdJUdCMKp83oPZAjNXxZ2VsVXJDSncheekPokE8jZ/Xoz97Q5tlDmY/1Gv004Pqzk2nNHRqWqowabGWMdY+hLRBBDGS7884II1hm5r9rTqA+vm29wxQWx+vA8PydQvU9G4wcku8/puAzDE6ZW4f+Zb//fuviYbNTaZ9md+43RdnqAl6npHtdN3ARCGhAea/KGZuvqB5+uT4BpTvViCfKu6jM4ebiYzpfEXQw0fdRrRKQnTBPhmNt0h16qYvcQDcAfi00iGPNJs7wi47LBsRdi0xvm3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797558285; c=relaxed/relaxed;
	bh=HvB3V0HZCOYH+PGKC5ESSxf7UwMbzBxCE1fPglt8LfY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=HM6jpBOJxwneIdd6CyWw0qcDXYxacRXYPpbBGP8/Q0c+R6QCU9V+TQPoWTWv61q1sftPyf6NPF8p6hTAX5MrUXFz1JR0S/V2usagZHqgfYa6pyTlFlVtnVjt7+WYZEdlh6Iwdn1HvYsGXt1KSJLxszgl/eHfyj4/72ur61GUhhsjicIKQKJMkuTqHSMmUAZE4dqf1puYqzE8UPgxm5KcPc2BfWOKQk5LyXJFIpr3y0EXaFJDsmMZ2jpQp+RXmFgvnH18ty7KkgJGONCRG5d5SiU1stzre5C7xa0dVTNatMesxB/x4+mU5f14BSC7VPZoT1nqwKexn+0hHZu1GaNEFQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=bp/1B4kD; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=bp/1B4kD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr9SW3wh7z2yk6
	for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 12:44:42 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so184702f8f.0
        for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 17:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797558279; x=1798163079; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvB3V0HZCOYH+PGKC5ESSxf7UwMbzBxCE1fPglt8LfY=;
        b=bp/1B4kD/iMPeKC0DZv3gKue8nsh0tXZBFhiPgrGSumdIA98vU5TTwTIlMcWWLuhRe
         e8oovYOiCkE4A/p1hMlyrvkz8jcuYHTGzRLqd2WYzO5oV6ojvpR0fm1o2v+KAvWRFbtL
         B0u446wT7CqULSKrzHFwbhmA/ikmHRx2QfqVMI3o6w8HHnTsXa7RcfhQcT3m43jxJhLi
         qz+14z9mtGHyrtCTzfJCozHo84gdbNVRpGkvvE1DAGbM/ZpIfpdNQ0sxx5BI8gB6KYFo
         LJUVhAeXKMHjoPVO0J0xtReAkeTLSdJ+liGgJbW1HKuhWNV1rs1gXA8tUCRMFBEdFA+i
         dsMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558279; x=1798163079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvB3V0HZCOYH+PGKC5ESSxf7UwMbzBxCE1fPglt8LfY=;
        b=RgV2r1UNR/0qL6Cm6u8WG3E4b0YnOQzjbloIRmKjmseZR6jiuBQxCeJjbBGbLp00HM
         IWiOjAWxEbhHIKDgF+z98aZiM+8Vggxfp9QG4XtY9bT8m1jsqPQxx6Ren25JRWO1GF62
         XSjewMLjr/xBKdgEWeBcwVXB1ly2IKcwHymsHP06PBTOSgjY6Ir6MmGPa/0hvChAsAmb
         XCz39O+64z7k5nwvXNMmp7lcwO1u1ikPPuHpeHgPN81HtDLwRdD3t6J03/KL2h/BIR7I
         qkZ0TCzbQbfTxAIdn+DW3PNK7U/XdC9qC2NwZy80M1CkK4TYsBIq79BOIYQojEA3MBzY
         FZdQ==
X-Gm-Message-State: AB4q+uF1DznyDaBQjsCxOshYiHpj7mNCZiSncpDYO63ERJGYGduyZPqj
	UGAiigNYzThrxfiqkIkC9pr+tG2JrAJcCMhbfPIpOujmJ4qzZEfYuRmG65Bm2wsQx05yB5pibwD
	egFMRpwg=
X-Gm-Gg: AZFdTZcDgAJWkIRUxtduzNQCUsMXYIgeMOoHP2leZE8I8Z5Uw7a1YK90fwF889nKQw4
	VcLsgRnpVGMagthvWenIBLx3wRZDIzizqUni0jpMAC8kJtGG7VsZSY+peq+3C1XYmqU3gyFm8zT
	fLotGrmWBo8ZDU5Q16eYDDElxCL5HKGEahWTKPB8k3i7FgtWx9C/yJCHvTPnaM5jhoVrqjQdFwW
	hF91gxhcu+emuf/QoE+GO8vD3tCZtp6WjAuuOzMz8WcwIvbhVyXCUhVW1guRgtE2zKI55Z+a7cg
	QxwimrliODlruL0QPsiKtHWjBY3vH6eDwaG9MW09arxgrDEIrK/7mcIIoZks11zcbRJ3y/bcTz6
	q9fttpnffTiQzLBN9eUL8yjIEwbTbGtOKOcc1XlvDS8fWccZsANHqcl9lLrTyisJ99wewCzTbIO
	7UCweQDhUUQW0/DzFo1yDuWo3V4QaBmVLb6zBn4A8gbXwVzWWjeQYaneuaddta2hFHBxAe+jb1O
	P2SiHRiezKTtesB6doKEvyGsYHnd+70k4nD9LqENuQL/n66Ycte4TeIf9KLJUcImkwjs+17N348
	0CzdBGub7Kh6pilYSTWrRnBZl+XG/Mq1oOrGJsBPu76SUnQGI6UId9ByOUhEedPqXHsWlNl0QAB
	4tjD9dsA/N0GHUnkiamkco4Niaid2COugLThn
X-Received: by 2002:a5d:5d88:0:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4ec1de58264mr5980324f8f.29.1797558279253;
        Thu, 17 Dec 2026 17:44:39 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:7df8:2c87:5eca:25ae])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm11622283f8f.3.2026.12.17.17.44.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 17:44:38 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs: avoid size truncation in erofs_readdir()
Date: Fri, 18 Dec 2026 02:44:34 +0100
Message-ID: <20261218014434.13003-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use erofs_off_t for the comparison so that erofs_readdir() advances
to the next block boundary.

Fixes: 5b5c96c63d5b ("erofs: simplify readdir operation")
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/dir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/erofs/dir.c b/fs/erofs/dir.c
index a39489fe7df2..df04c3796538 100644
--- a/fs/erofs/dir.c
+++ b/fs/erofs/dir.c
@@ -98,7 +98,7 @@ static int erofs_readdir(struct file *f, struct dir_context *ctx)
 			break;
 		}
 
-		maxsize = min_t(unsigned int, dir->i_size - dbstart, bsz);
+		maxsize = min_t(erofs_off_t, dir->i_size - dbstart, bsz);
 		/* search dirents at the arbitrary position */
 		if (initial) {
 			initial = false;
-- 
2.54.0 (Apple Git-157)


