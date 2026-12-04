Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BA5606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAq1MipG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9d6Fp4z2yMk;
	Fri, 04 Dec 2026 19:32:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373157;
	cv=none; b=huD17IuRPOy57hb/0fFJMvyw0PaF6juxNZxOaR+kdg/xdtbSnxzez9R2Uuzun6PW3FFBnD42EO9aF+MwyMcl0vmynpQfXjXHonGHGy0ayx53UIjmVAmM3XRMuLf4MoiwH8RgsqgpC8GMVhr1Bwgb9WetS9AASpfR06m8H1590jYqURSm08ZEPMSWMqAuu76/z0JXI1FrAFiCrEcbdOgdr4Rye+RsSp+5aWts/7Hq49HLVQR6Tf23ODfmCRgvUsinean4uc7/+pRCBWoTUWZn7HXpr73y5PL/mmkd9cGaqAOujvRMyFEp2TqKWk5xk0TGMYKZ8gZlnKF2z38XgkCOkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373157; c=relaxed/relaxed;
	bh=1P3vyS0ra3+RE4N/ZqRYD8rM1/O0VnGIuqjudbwVw1I=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=C9I7ztq7x50hPjlmzSVtlQJgq8vwk0pE1wuZdtYAufcT2DQdW5Mr1OSPAc1MlZg2nd9X7JV49XfMZ/A7/bx8RoISWRe0fK1N9HTEEKVtqBhhyOd5t3b97X7dteCPYZ7k8kHt4PEcEb896QbKzCVVKhDCXHNr+VYquvxdJiSdxb8Pg5+bpvtlOLmzbgxEY+L6qXGuoWv8KO040N5Ms+dMBBCS5Uxg/MmY9I+pU+ITQZWTyPQAiYMHN5a7kFmyUl+hxituforqIPCvA/UxRQAgANBBG7AU0MIUgsNyy0H3edlzeCcmHiZUUgEkE4u08WF1k+lXbbZ0nN+YtQY29VSpxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAq1MipG; dkim-atps=neutral; spf=pass (client-ip=209.85.221.49; helo=mail-wr1-f49.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAq1MipG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.49; helo=mail-wr1-f49.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9c6Spsz2yRM
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:36 +1100 (AEDT)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so559992f8f.1
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373153; x=1796977953; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1P3vyS0ra3+RE4N/ZqRYD8rM1/O0VnGIuqjudbwVw1I=;
        b=lAq1MipGVaEO3PqJnfiHk0TOvAC7pS5NxLXwjd4mLC4t5jFQmtTPI9qkwiZ7q9q+2D
         +9zRphVJoP3ML70WouByllkT1l/NmC+huC81UXgxVxN+++iNMv8cpEfWv9gTb3D+phZ3
         asoMO7OGAITBQ4t0j91c2ZqzZ/OQ5BrkeHbL7kOyYtHYqgmWH4t0JxyAgzq24jFEbZns
         YILNCuoVxT2Y6sJridjhUHtZGPZf1K5a9Pa94F9qp+Nlss4JLyHe5n2nA5kVxUNfjrOY
         85xEBQA7zavCyOr5EU2QM8xtSYpivzuVZovnduaX2I3QJ8/yrb4RfAHZb0EKP95MUq31
         zo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373153; x=1796977953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1P3vyS0ra3+RE4N/ZqRYD8rM1/O0VnGIuqjudbwVw1I=;
        b=S70mlNANqLC3nhZ7glhzJI8WqTCkBQini+ohlXdcLwS17VNmpA22VY5v/dKqgo4lpM
         r7Ca6QkgQz4A2t5CZWIKC6k/zrsG6IdhuUuJjFgK3P2VI1IhQkPEtmYiyfRhliKSvY3l
         COCf5sGI64zzVQ20yjmwJzp+oqZcDP6z51qdYBxdxB+uYkfqyjjsIVEfRGc0qolkpwZP
         kkpfo85L6ci2sMEt/2pvbycAQh/a6oLVOPEa9Nuh0O44/gsu5bjsYectOxZA8C2dSpSI
         Ae7dRViReTD+kxd2l0XFbah9pzVSE4NLmHxZKnvtaGwcqFadUSpe1TtsPkq6c2y/9hUI
         cKCA==
X-Forwarded-Encrypted: i=1; AL+hErFkdbR4G1CKRiBtk20YhuM29g+Q8tk6Yp3hi50NlK/Xqe+XTbawVpEMk8xPlqaulWbnIzZ7SPM7DJ6vpw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+JrlFsquw/fL1JDfHUaBKNFilpqKPkmZiOdK27Ax2+BMqeNQM7
	T4wohZbXr7S40/pdcig9P/XSE0p/FjuCY51qGtrKQDR1R/xCH4lO8uhbb1sAGQ==
X-Gm-Gg: AZFdTZf2HTgKzwomfIfUtC2Cn1FWnBpFeupCTSGypNSCti6bAfHzQRuS7l8lLvLTBQ1
	NJv2v/zoGo5A3dvoVHUeDREFUEJXuN9F6fYVy0fLZElsUm5673j+jyMGJxqGrDTweCGN3VYV0gz
	3aZstacVYGvzYOZVifRXf8C7ermIi6At8zJWY+uyjIqG5c+7iGrMTw1Z8/bjvauxxYqInULEnvN
	OgjL5Gt4Md05qKjVzZy4KiaY2o25OmaFWCuxGLOZQBftl/l5L9fHaPx6ZRj94J64cQU6pseLvsr
	mJ3RZRpPcBCxhUqMJt4g/l9y+4hfrHnlpqTkANvir6JO/bdGOscgk0+17/ljJqwknzoOG7YN7Fs
	MFTl8grcvFe/LWDBu4RKPwM93m28nWhv2n45dny0eWNqDMCAoAGLXf2PbrGqiW6664PbwokAmHB
	PDzX571KZKSWExrOmfjkSNbfTr7hg15yJaSxvJHdIoTaZZjwJZa4MCEOx/Cr+UwAbyptjDibJIy
	/Ue9nyBRpZFRbR8Ycvkgf0lJqNvkx86jyHgOOfHz9us+a9NsLzljIQHTuCnvhhHeVaG5KUXWU6q
	5+HbIawuwIqCBizSMFwzRMiFj2drFHaQUwKX3PRQz4O1IapC5j6QpmF/RJ3NTa5313IcCuBBGTE
	ndZ4UdP+qW+4XhIY=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2736981f8f.14.1796373152634;
        Fri, 04 Dec 2026 00:32:32 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:31 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 16/16] erofs-utils: lib: do not free the shared compression context
Date: Fri,  4 Dec 2026 08:32:18 +0000
Message-ID: <20261204083218.1068082-17-mike.malyshev@gmail.com>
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

erofs_prepare_compressed_file() checks the maximum compressed extent
size only after it has picked the file's compression context, and
frees that context when the size is invalid: when it is below the block
size, or negative (unaligned extents) without the 48-bit layout.
Without compression workers (--workers=0, or a build without
multi-threading) or with -Eall-fragments, that context is the static
g_ictx, and mkfs aborts in free() ("free(): invalid pointer") instead
of reporting the error:

  mkfs.erofs --workers=0 -zlz4hc --max-extent-bytes=1024 \
        --tar=f foo.erofs foo.tar
  mkfs.erofs --workers=0 -zlz4hc --max-extent-bytes=-4096 \
        --tar=f foo.erofs foo.tar

Drop the context with erofs_abort_compressed_file(), which frees a
context of its own and releases the shared one, marked as failed, as
erofs_begin_compressed_file() does on its errors.

Fixes: 45509948d26f ("erofs-utils: lib: migrate `c_max_decompressed_extent_bytes`")
Fixes: 25eb24dac1b2 ("erofs-utils: lib: fix `ictx` leak in the failure path")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index 76375cb..701911f 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2132,7 +2132,7 @@ void *erofs_prepare_compressed_file(struct erofs_importer *im,
 	ictx->dedupe = false;
 	return ictx;
 err_out:
-	free(ictx);
+	erofs_abort_compressed_file(ictx);
 	return ERR_PTR(-EINVAL);
 }
 
-- 
2.43.0


