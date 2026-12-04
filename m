Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB781606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJKGb4Hq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9V58Vxz2yPR;
	Fri, 04 Dec 2026 19:32:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373150;
	cv=none; b=CRi60W5K1hWquy9utMEf5DS624QmwlvpTZ9FDTzOqYzufzm3NTbDJG3nhjBdR7RSL1FtZY2+XVleFicxtJN/1YrEpcFi+zTc/N/IeyOMCCHJ1LgfzJSkR12BSYkb0qXHPJpC774z4U7uEZdKjzZciRehmjBqaUTl2jcT20tlD2B2SgyVO4gTEl6PBvAnZwTl+9QfCwDHCYxPfeeLZWZ01IYBDDduWwLQV2F8wOCaRl9y+tiGMWROvt3krfpBo0sZPMuMzGXO6Skd7VuFamkEg7BbY3lRpdady9XLoc+5CczQuhquBc3rEp/5f9ctY8dgQYQhyvDtjK3cQPpijArlTA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373150; c=relaxed/relaxed;
	bh=AYjsSXyvM0sYTOmafv3oa+dHoDz83f51EDVYGkf55r0=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CGt2yV3r5jOeszKl61j9dFk/2zKXwVxOMQDuBQkLCYoOusYIRWFD9Ir9YhGnbWoSx7LL+oI3RMN7JfDKaAUVK4EXY9Gp7u870/3LBQgy5TOSzWylFx6UO27AucCzzlYsoGFaYwTavqxKhHPA1Iw0t02O+dNMz8sNDVy9gGqZzl8UXFzawxivjjzfi2tZb+UPVzienGKCB6ryAaeSVeeoHtl5y/f01MDYQRkE8SmxqPMCaD/rxB6oMa7eCW5OM+uH57nCff4WJ6Xs8ihUfC2vbZ1R++ksh+OAZRItkTHW7scIexWayy2dJTAm6zhU2yCnVYiGccu+EA2NQiAxtOIzzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJKGb4Hq; dkim-atps=neutral; spf=pass (client-ip=209.85.128.42; helo=mail-wm1-f42.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJKGb4Hq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.128.42; helo=mail-wm1-f42.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9T51mQz2yMK
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:29 +1100 (AEDT)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso14887365e9.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373145; x=1796977945; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AYjsSXyvM0sYTOmafv3oa+dHoDz83f51EDVYGkf55r0=;
        b=JJKGb4Hqc0iQaJTaJBZkmstj9kFiM2YNgha5T1gspX5yFCsXHeoe0dmnYWBwxeIxCd
         yhdsmjWdE+MZaKRvCIZ+qL5iqqK/wUhxTu2avi6lKjOt/WvWAqCcwKBT87hCh1MQiP7b
         62pFpME8T2QbUPJhJTiBtGKtwrfajwFQs5AcFghFsU7dOsp05zYX8pcQ0MkUE6fY6A6q
         BbX0NW39TjNO/82jqevqR7OQAH+AnDyBR0G1XZ6gOTPUZaoTl8yTkuc0viEaBJOFldTy
         DmqR+3b8uC4i2qs/M91n8Va81C1C5zwlm3hl14Xe0afNI25eekJnwyuaaNhUZQQNKfA/
         mYyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373145; x=1796977945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AYjsSXyvM0sYTOmafv3oa+dHoDz83f51EDVYGkf55r0=;
        b=wUwEkGfN6XhvBQt+wMzLTC+K3Ioe2DJ1znWGNorErQTLIDzW7QcZuRurJzpw5pNVUF
         oPXOtI9j6AviWQ+InGdMMp2y2MWLtzRQNzxkugsS6gtoeNiWce+sMjLhCutAPA21DHE7
         oCwIGf9oqv3uRO51aRhf7u3ewb6rC5iiShcoAEZvx9olvpmWMCfY1mEZT4JGaO06YZbo
         9U0DHAp6tHsYJDZ08j2WNNhFfaNgWX+tOonSoWb+qyzn5x7COnl3gyzY2VGkxPt7QENI
         G94AKNmTPQk7vPbbpOH1Fj0SBKbdDdG9fjUgyifStMOcOyp0QAgY8QjpfdfCSy30pPeP
         njYQ==
X-Forwarded-Encrypted: i=1; AL+hErEDpbtSgTgfv8swGGkKANbRAV0vlexeKCVpeBl/nEh21OwdysZ9fHgV79sZdkScNpXpKzwGGn8P2JUocw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+1Q1Qn8j/mhkxIdWvHq2SijnD3+FUGmlQ0bYPrdasgXGvPAwZj
	8VEtH62XltUiat65HvP6fgu5rmC5C1N8x8qkh9kOMM2uRpCLxGM4FQAK
X-Gm-Gg: AZFdTZdpmHZkAjQSD3egvdkQRIWV0/Q9/mUkgQM58vahxmBdu4NZYOQYyKxVHUzyqPw
	zMc8tV9HmbT1xwdsA9MGP0tDl5VfYaNAekP8EGuWkdFTsZ/aVcdzgz4/6zJyApx5kXY1OCTHzHr
	NaCwCClUJWxIZIeSSnBAmg/NE284cWXc4ScMR0nPCIRbFoSkhBNDA6F7oCFFV5cVZVy3s80NXm8
	Fj32WFXi9m9dOr/UH2/zkojdfLyIxHeWYpddlxMSW0LqPxbPDNfoOanI9TBncMmhCs+QlZ5CbiO
	nUy3QBCkIoUT9XOK1dQnNlEhpzANGIs57qEwLzBRNhzRK591+FPYnl6QkfbBqpraPtmCir/AKnS
	t+Ur7AINXZVdC2YZJVJ3yXcagklSqQW0mTY1ZohUb8NyA013HKgD7PrIi2Ku95CSe2RU+JLqYqo
	BWg7lpuewMR4RDevEiX4i2yQdV3EYd8o29+ZsERo91GalkQEfxbHS72A1PoM004lUKSN1Jw3QZj
	grQCLNeHH0rpZvapUAoai+toIDQzRH1g1enNL61C/YGtPoOINTuR6xHWbjQnDCuXAQPXVCDQuCv
	2COfY+pBODwU/U6/lfDgs6WtnUb5Jrp+Ha2iuXI5OZyXstV+lXQrDzn/wsO9AkGRD8HUwzQ=
X-Received: by 2002:a05:600c:3b19:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bbe1a07a7dmr109659815e9.17.1796373145403;
        Fri, 04 Dec 2026 00:32:25 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:24 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 07/16] erofs-utils: lib: drop the buffer of a failed MT compressed write
Date: Fri,  4 Dec 2026 08:32:09 +0000
Message-ID: <20261204083218.1068082-8-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083218.1068082-1-mike.malyshev@gmail.com>
References: <20261204083218.1068082-1-mike.malyshev@gmail.com>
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

erofs_mt_write_compressed_file() allocates the data buffer head before
merging the compressed segments.  When a segment or its write failed,
it returned without dropping that buffer head, whose ->op erofs_balloc()
never sets, so the final erofs_buffer_exit() flushed it through an
uninitialized pointer.  With compression workers, a write error while a
compressed file is written (a full disk, say) then ended in a crash
instead of an error exit: always under AddressSanitizer, and in some
runs without it.

Revoke the buffer and free the tail data on that path, as the
single-threaded erofs_write_compressed_file() does.

Fixes: 40f7c477fdd8 ("erofs-utils: lib: split up z_erofs_mt_compress()")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index c62540e..2685648 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1919,8 +1919,13 @@ int erofs_mt_write_compressed_file(struct z_erofs_compress_ictx *ictx)
 		pthread_mutex_unlock(&z_erofs_mt_ctrl.mutex);
 	} while (head);
 
-	if (ret)
+	if (ret) {
+		/* as erofs_write_compressed_file() does on errors */
+		erofs_bdrop(bh, true);	/* revoke buffer */
+		free(ictx->inode->idata);
+		ictx->inode->idata = NULL;
 		goto out;
+	}
 	ret = erofs_commit_compressed_file(ictx, bh, pstart - ptotal, ptotal);
 
 out:
-- 
2.43.0


