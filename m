Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B603606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCJ2dvwz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9Y4M7Pz2yqN;
	Fri, 04 Dec 2026 19:32:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373153;
	cv=none; b=dn/E4zAsu+dnr2mNZaY5WUcb/XO4F1NogpFYZASPHkjh50MTeeMWLiMp3/PmZx6jtA1xWvcmXvt8GBgHBUqZJk2i2kSgmbMmd4DYOcwF33vB31BzsCuxJgS8xIoJFI81RApluZKP/B4ekaaKQq1G/7bv/Go6J77E/d9jArwJnwg39xw8oxI44Je84XTlRlnWfP5udaRlbzy/3rgZYW2CjRrs9C4r9WwgxYoZ/qGA04FR9QS15CqOufhWJ8kbY4+J7N/Nc+urpiVUk0/w2jFzxbdmGF2XO66DyjJjTbuoPgKkAzDzV3O//q2vXTIAl+2Fc4qPZss+C2ZzWLJAd8XnvA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373153; c=relaxed/relaxed;
	bh=oW4UaVnCDSYIv42bkRDrKnILBmW+OOZeG/WG+qYyXXg=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KuyneYbw1RmmArf/kC24NmcJ45pSqbm06hNsMTUH1hrrH61LyBjkk7KBAXDATtXkqHkNtQkVioVmQHjUl1Oi0ksOf2T41LC7T3QQev70Cd9PTolj2ra1P2TCdScg+L1KhOO6rzFjUPLOfEjBlxtnMLALYlep5PEARuaotwnahaaHARY285LG66mIc5ySlw3U/ryTXrECNRCTFw8E5rGdTTT0XkJN1qd4FUlklhtbJ3h5yWJVx8OVj2zf0rI5R3Y4sJCqEFKy3N9hS99ecs4Ii9P07t+ZkjtDRixTycMFnspaKOqTZ75BfeNp9HX3cxRZLC/dgOY3Bsmf5tK8RiLVoA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCJ2dvwz; dkim-atps=neutral; spf=pass (client-ip=209.85.221.43; helo=mail-wr1-f43.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCJ2dvwz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.43; helo=mail-wr1-f43.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9X5LVDz2yhV
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:32 +1100 (AEDT)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso631642f8f.2
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373148; x=1796977948; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oW4UaVnCDSYIv42bkRDrKnILBmW+OOZeG/WG+qYyXXg=;
        b=XCJ2dvwz2/fHRdmPhaLmjKMs6INsimpOMb3KnSDyiArD4N/LORjbVVLQDMVQAFfJxH
         qqbvjmUpGVGLh9HxsgTcW6/CFlJrGuN0AobulpGA2y2vDatD/o37P7/BQamJ10gqiSE9
         vKZU1KZ5bmT+zRLwpv7KWlfHeQ75Q+BBUwziU1gOhX601jFOQD07DbTL8Nnj2k5lPGCd
         6e/7QmdsXFrO/i1E2WbsVcM+DCU157qMSX7kzujigljyFsyGbfJ4gSK3hQfV0QiLBVYZ
         zeOeJqmsPIHp49JjofORnRrk4sRTM3FFbC46qmp9FrEBmBCPNP1opd6g0ymQgMYBse2m
         NXAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373148; x=1796977948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oW4UaVnCDSYIv42bkRDrKnILBmW+OOZeG/WG+qYyXXg=;
        b=NhBVbXxcT3m6idrAB2BnPiGkuTXKqA3vTx35ks2xA8VWyDo6RjFSr6gcJajfO9j4we
         JTmbCLPUxBlFryuQMeHIwFCnDq84yRk3DF5cePnm+igqJ3ZazgXy7KP1i7YP+8qfzAae
         hJ8xkhu0JBnHv6FSNc6lHXhXb93Z8S/phnQWzS1AVj1tXreix7lcGLsBQRFiRgZ8ZAvL
         NA7LKv/5Im1dtxRaiUKfLEC8EQSoBRNxdNjcXaw1SaerPc/yBpSpXbg/jhV/bX5zXWGa
         B+NCFTEsm6RCoggwBYgdW6P3a2V6sky04oi71X6BSq479FeShd3UFaTi4IZ0XnUSYlF3
         i9nQ==
X-Forwarded-Encrypted: i=1; AL+hErHSE2NXmcv4j0vs5jg2KS4PQhFTFckVrAbw0LGk8Q785QEdSX5vZQtD46o1B+Tuvq6v/fFwruyXy5aw9w==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9RhhmyuR4s0vq1vnhifqcK9mV9zGUbKiBXxYiKXqGFBBPQ+Y1q
	tkoXq/DAedZQe3TQaqrLpPOA22eg5uVSzbLvYMZYi++FyeTmUO2jjjLctcFjoQ==
X-Gm-Gg: AZFdTZc/t9jmiKVBWkRrdNBBcKnT0sbwKkMY8NoMA/QqgTekEnzTYlJvBB5iKAOcudf
	0PYi7tSE3KpzELuaGBzxm8cIxMHed5Oda+uMUgdnsBMcSwaGt8iJ/jlAXT6Sgu1b1eurm5Qim2k
	i66a1eSkFjERcBww4IR5q7SG4aPp8wL3upoWCoxlIPqf3fld9HxiIDPigjkvSEgCxn/epgpfz7R
	rVoWAqXuHpnP7yCjdoLEtsfDIrJ6A2MHjO6hzGe5Cp9AcVRPkR2a24siZK3Vtm6MkLtlidggtal
	NT3mZzx3prjeEJmK3EOwyhw7Fpa0zIi+QHhj3fnXzBhylViGPiFSd/f2nz5UOwYMhpLFkRkJPbO
	3vXO1aPfGJt3PwXVJPmT4tB7x8s3xWSY3Nys+lUH2GodyN90GGjoxbb507muQg//EUAbyO6dPxO
	MD07sR1NFIHmoOz41Ly6cwW2ZRvDzlHPkFpJHPNGMlH4Jc4Ea3jdGzN7CKjJdyEj6wqFDa2+xR8
	SAI2gN/E8nYVV8BqfDuI6dZLUxDLgL9USjDRPXHDGZXLTuQOubfxINf2bzTozAdq9quAXQpq6s/
	1D9PUoM9XBkWq56ypSJkv5tuSerNuor+TMhasD4y0qIgbAa7oLXbIyWBtW5BLg3BuXDqr75k5Kw
	iIizIIMAN2ejdAAw=
X-Received: by 2002:a5d:5f8a:0:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4d1e974df14mr2397511f8f.24.1796373148522;
        Fri, 04 Dec 2026 00:32:28 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:28 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 11/16] erofs-utils: lib: reap the queued segments when queueing more fails
Date: Fri,  4 Dec 2026 08:32:13 +0000
Message-ID: <20261204083218.1068082-12-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

z_erofs_mt_compress() queues the segments of a file one by one, and
returns -ENOMEM when it cannot allocate the work of a later one, before
it records the queued ones in ictx->mtworks.
erofs_begin_compressed_file() then frees the context while the
compression workers still compress those segments into it: a
use-after-free when memory runs out in the middle of a multi-segment
file.

Record the works queued so far before returning, so that the
erofs_abort_compressed_file() of the error path waits for them and
frees what they produced.

Fixes: af61e61a8935 ("erofs-utils: mkfs: prepare inter-file multi-threaded compression")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index 97fb1cc..67fb4dc 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -1832,8 +1832,11 @@ int z_erofs_mt_compress(struct z_erofs_compress_ictx *ictx)
 		pthread_mutex_unlock(&z_erofs_mt_ctrl.mutex);
 		if (!cur) {
 			cur = calloc(1, sizeof(*cur));
-			if (!cur)
+			if (!cur) {
+				/* erofs_abort_compressed_file() reaps them */
+				ictx->mtworks = head;
 				return -ENOMEM;
+			}
 			pthread_cond_init(&cur->cond, NULL);
 		}
 		*last = cur;
-- 
2.43.0


