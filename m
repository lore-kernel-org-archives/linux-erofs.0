Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C20A606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX+rtSX7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9G61gVz2yQJ;
	Fri, 04 Dec 2026 19:32:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373138;
	cv=none; b=BiMxrWjBwmrKMqArqZQxb9Sn5hLwZ7scCMPu5W/+Nnjja3mdGOV3PIWJvtWq4IOyrrzJyU2UATV3urvvoPHgua2rje/xr/BeXN78Ijn2PpFxDkC9HPVIkzHuo7F/h6FH6mF0igd2eAGBkTELDIX94aYQrPQNJmI3C/2Kd43r+GDVjBmUr6XeIgBcw+CCOaJa12RApbaDNyvjnPx5SQc/AEXEZAy3WwG04UOcHN4GJs91xkKy9wq85Uc6GdaINXAEErNUqTUCTkcKwvteojjNleddTd9aC1JXMdssWZskOwAFndie2Q0xSuPTyg+DAnk8OhDczxbwPlx0VKUuOae9sA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373138; c=relaxed/relaxed;
	bh=il1vyzXaku1p9QboUEQki73JiGNWhUbooqufP+3zKZ8=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OY6RQtqONmZWzFb5C6zVNpErkFp9OP6tdBI4ooiu6jNaKu4BnHv8MfX7QI8eXY8QisVmoFIn8yD4bTiWE77yEx3AMvwtAOuxyyyg+txhY/0jYKsJyW4kToZ9O2kvYHmqJqucXl9Fw0XPV2RabVtFuW6oK6TfyoRbicLGREgiKdzZoHog+7fvyIsMqRns9DLCRYs8OocXJVWMRbZBuU2lcXJgvcjgi68USj2VJGzZESebUiiDxxQTw7rmSPjeVSNOF7m4HRi3UuapELKugF8E4e3C03sZ+TVqiqgdTSzyZxS0BArAgB0vRFIDFZTRp1cGi4+zO16TV3fiBvJ2pF7NLg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX+rtSX7; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX+rtSX7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9F2qkTz2yMn
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:16 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so603185f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373133; x=1796977933; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=il1vyzXaku1p9QboUEQki73JiGNWhUbooqufP+3zKZ8=;
        b=tX+rtSX7EW3IJaOMYds9CVeb+GFrzE8Ycj+js/jksqiAvhWFogJD8mKeWNUZL+bZQZ
         hlM+xYjuGApUuaFBvxxHCb04LS+uWZ1Bag1Pb/292HwHxFSpV10T9rbYzN3y6ZFm1xxI
         pFzWqYT30DdpMrQB3rczq2LQ6Qb2hpS1PCXPsOPJW2Xn7okPp44VFb5CUB6vFYJPlUZn
         LArzq9jq6Jw/6FMq7907XBdxNC6svMHz58yrmdY9/Kdwdmh/VU42oTDNL5HM6TzzGHji
         ToQjb0ZGH1EBL7j+NwUavVeADhqtb5s7SML8pfPfV3MVnVTMUrECJucP2u6/QBLM+RdB
         6Tmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373133; x=1796977933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=il1vyzXaku1p9QboUEQki73JiGNWhUbooqufP+3zKZ8=;
        b=kRKmpnMwf/V3W+HUtB+FBQqbQ2PldMJwN34dCd1TBt5HbucUVL3c0L1hDXs3rNf6Ez
         zAgXhHgm3Ng77POk+HoCu0TCLU7k9FxOE/cgARECkzUpvE8y8yod/YhnbqWcsyA8lSny
         lxBoQyp18tGU2pijILucBvhrNKMHBh8FWp7I7nuVmNwna+IowUKdNlbhvx8qC5cuOJi9
         4nqymKjXCZHrilu6zis0HQxEU86yUYHwis3U8334DkwYvvA/dUIxur42sHFZVTnJXRHu
         uG2L10dS9Pl17EFL0Xmxur+K7rE+G9nR2DFkMMNfLRl4vVIpW141AXzKLeXpCLAUQlwm
         d2VQ==
X-Forwarded-Encrypted: i=1; AL+hErGpqkSsozYEq09fIkRPVlVeNHa/hokiV/j93dOilQEVu2Aeu6ZmtutBps6DLgHgCjxvAtY5n6y8cPzyrg==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/arBLJ0U5EmsmU3/FsacWkyXsC3EswGlkwopDXCkfaN636l6/N
	X3UeFqeE+8xpsmWQuAECeRlnQ4aTYloqcjX5FB30p0gjvbH7NWoV1HMD
X-Gm-Gg: AZFdTZftiZwbjitjkNpeg2WGpQOtJGoF8QzyEoW1HC5kO6XkmHTOAcnRLOP6bq/cMbg
	OQ86TACtCd9zWvATo1GivnUc+I1tKBTDaVSY5yFsZgniDfkAOvOp/LpnyYHqRau4L8aeLhFbzso
	STskveuYMNkccQknJJhKn1+N1ZIDblP4/klr2T18MamVU44h2hC+XSatF1EHmZA52r+FJiLdRxB
	gsr3VHuhZAajZ2KtEffvgPP04xTLZINaZYK1X+He8X7rGhizK+qaO9HUkpNvsZaJTByqSH+KKrf
	C8G15E6iD++Bk9Snr3CW+2PNynnQEhKVNYwoVG2YQk+gs9hm+u25n8mPE/gi2aPbcixIDvpCSjs
	pBwJbn5BoqvDtmgFf82mpYfg0Qj21D8jgWGTq609rubAfmdQQGTDZ3GdVgd/WPUp7aF/Yv6zigW
	GyFHYTTm7s8Y7UxpzMWvTEChMjVRH0mMbJkv9W8BbGtA/aTGlxinCWp/Wjli8wd/iQ+9ibSLIOf
	W4T48bTW+Fbh9KKHMZ/5H7ANLaFFsT0mE3gl33IRA9esNnwh+la/GHXdocCxg//ZEbaFsjcDa+J
	UaD93WOe7xeJ/W5NIlDTCo3DiD8qYJWe+CxmBJ3lNgJNVx5gKIlbIXYlNWvLFon4RYkOm/CenMF
	34XLFvhVO8UFaWQg=
X-Received: by 2002:a05:6000:2507:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4d1ec355a2dmr2835571f8f.51.1796373133435;
        Fri, 04 Dec 2026 00:32:13 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm3815195f8f.43.2026.12.04.00.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:12 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 5/5] erofs-utils: lib: tar: skip the data of aufs whiteouts
Date: Fri,  4 Dec 2026 08:32:07 +0000
Message-ID: <20261204083207.1068016-6-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083207.1068016-1-mike.malyshev@gmail.com>
References: <20261204083207.1068016-1-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With --aufs, a file named .wh.<name> becomes a whiteout of <name>: a
character device 0:0.  Its size was kept, and its data read and stored
as the content of that character device, which nothing can read:

  python3 -c 'if 1:
      import io, tarfile
      t = tarfile.open("wh.tar", "w")
      w = tarfile.TarInfo("d/.wh.gone"); w.size = 100
      t.addfile(w, io.BytesIO(b"W" * 100)); t.close()'
  mkfs.erofs --tar=f --aufs wh.erofs wh.tar
  dump.erofs --path=/d/gone wh.erofs

shows "Size: 100  On-disk size: 100  char dev".  OCI whiteouts are
empty files, but nothing keeps a writer from giving one data.

Skip that data, as for an opaque marker, and give the whiteout a size
of 0.

Fixes: 95d315fd7958 ("erofs-utils: introduce tarerofs")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/tar.c b/lib/tar.c
index 9db4985..84cea94 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -1228,6 +1228,11 @@ new_inode:
 	}
 
 	if (whout) {
+		/* a whiteout is a 0:0 character device: skip any data it has */
+		ret = tarerofs_skip_data(tar, st.st_size, eh.path);
+		if (ret)
+			goto out;
+		st.st_size = 0;
 		inode->i_mode = (inode->i_mode & ~S_IFMT) | S_IFCHR;
 		inode->u.i_rdev = EROFS_WHITEOUT_DEV;
 		d->type = EROFS_FT_CHRDEV;
-- 
2.43.0


