Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F434606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD3Ixpb+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9W22pnz2ySc;
	Fri, 04 Dec 2026 19:32:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373151;
	cv=none; b=AKV/rhW6rTY7wSnj23U+U4+zn67ZYgMkXIpFJX7RyLwAUObTLoipu8krz/SUiUndJ6T1Sm2AXeHITduIrZcRAC5CSRph0VW9F9EI9getAAeDl2yz69kaTx+ZWWVGg8YnZq2YGdLCZLm5Rk7dN77KI4j7Huhnl/MlKyWaXCvioFDraK3EB7TptxnFMM+I7ZA+h27Y6LbixOUiItHNOChJ3xxTvWncj4gYSni2ZvNSuv0Iy2u9rixp5WHxymVXQrYortL2CvTFPDEH7tHjgnqASqsJU4Y08y5DjCmx/VgZh+dn2iVY9tvIZ1635TkJG/f8Cf8Qd/Psm0txgLkF2ECC8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373151; c=relaxed/relaxed;
	bh=+n4na/Hk2F8XCGK/IXgUP+ZaFkUdX/Pe+kVsfqd00vc=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=l7DrXIIWReLWWMPU37MR3mX4Svrpm4ls90dRu43EloBp3o0RBVZICYJvHNtZv2JLFMbrF4LFJR7NV4UPXTKnubOL4XIjgRmT90kDyVUJadsziwsmUt1CcG55SWtF1OiCN3yVHZUvnqTG3Iv6xl7j4WMCe0FNVYQ8cd57jdf5rJY3XxL2Z+1GZPp0oZN8MDgGDRKWtveHkuGm5ImiIMjag5bmaIlk4HXzc7pT2pPR+7DdiEasz5mwcTM9vgAVVIpAy+2SQUSQrgQe8AOnd0/wVS+NkN64aVhbPHZfwj63xkeTNPPqo1ZKV+EjIBtL0qJHJPz3WOw9ZmWBO9UK1lHsrA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD3Ixpb+; dkim-atps=neutral; spf=pass (client-ip=209.85.221.41; helo=mail-wr1-f41.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD3Ixpb+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.41; helo=mail-wr1-f41.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9V2K5rz2ySY
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:30 +1100 (AEDT)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso512128f8f.3
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373146; x=1796977946; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+n4na/Hk2F8XCGK/IXgUP+ZaFkUdX/Pe+kVsfqd00vc=;
        b=aD3Ixpb+d95fpljO3VS5nEvo1c/o/f8cyv4kHZuPOVlRAHlfzzCRUrUCEPj4gSZDMJ
         HKTlv0y7WsB2NgOlx0XSI4BeLwxN/4EA9Sbrxs8gVrt1+m28LbRVWV0d33/4FcXcWEEM
         RHDgRwYtOi3lwQ+fN5Dn40Jj1xNerTNZGHapnAMbzzsUQ4wOsfywg82B4Jo5zzb3XZqb
         yfnOt/F8mG736KY8QzlYazOKJMGl58zIpHBA7Z7PjqFvHkF0wqJBg6pmgGu7G72//fdF
         jT1TnOgwik/DkApace0VGq/flYQRqR0A9BR9K5oCSgXI9myRAI48TZaarwT8juGimGTB
         QSig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373146; x=1796977946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+n4na/Hk2F8XCGK/IXgUP+ZaFkUdX/Pe+kVsfqd00vc=;
        b=1M5yHWGMH5TuW2R1fuPLnoNrf0h5oSekrMSjk98MFDVc7tBfu9Rbl4e2FM/Me3DOOw
         mbYLiCq1CZbZc5Zuq7VzSDgu9gtNlL3U4Ioef3abDH1A+m977/k0vumLWNuvur9n92YA
         UmlYxI3VHxjd0aKHj2RMbMPJpALWP8YdMQJCipUhE/OCxxcLTjJxkvZWfh07AOugQj8W
         oY0rfbHcxApOcJmDSY+2GkXY06YTHVRaYvPpZoSWi1CwYWyihBiOy0CxSB/ULquvBlVU
         PHGDQL76X5x8SAfsSuS5cCSgvcIIwPT1ramL8H1QvhYecpD+uZ8DOGipPMIKYx5KWdNx
         QJaA==
X-Forwarded-Encrypted: i=1; AL+hErESPDgSKld86oEsCH9xCIfajlrNZOouzzimgJmBhqkVD8IO3NWbXOLtEe3jurNzocGkwTesjH4uxE+jRA==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+4NpVxYXmppsYCbFcRrCGGLef0iNR55xYNF52uRNC3cJhKgs3S
	4gvgM26QnRLpUZjuvuA/YiWbsgdbwQwna4m+IBRj9jpnIKa9QQKNBJziEaSp9w==
X-Gm-Gg: AZFdTZfBge0Dak0GStWFU8zi6D/H0u7sk+9qbBu0E/lnzlzob9YW2J2zy3jByX+qdi8
	e7iRMl/krstB6rNA8blapYQ9pr8q+Dm/QUh3dasyxO8QQFGrM0YcvPzQkBj8/bNCEg7U4H5ZkkM
	5bn17O0Ew9RWa+Xl4rlDsZTck9mBN/0d13QAgEzVBWaZnckl4tKlQ+OTEfLZtNGVEinVklKAbot
	EQl0tUDxv3SfCLDwfPTB66UPyNaUG64XV4P99usPFZ/wtRx/grZDzpioNobKOJxYDIPn1MWubtB
	5tK1XpwqFH8VIKTBIp2jcmZwgvW9yc30d1NdIK6MgugaPUOanS5iTCI/uBt5LpANerr8uQ3CorX
	FBSuNL5D8bEh6+TIpNCrx5JqVdWLgTaI6IHvXD52diejmBgQMRFg3x3uAdUGiS8lMVOOLpeGtz0
	nVqdIKB5WmxJOlw06cP4yXfi9h3iNWuwXfvqG+zV6zKM2txaeNchMmTMp4sENbA8vWwqClnwS+a
	33RWDpsAEjitUd7SpJb2+5K79fmYfJBXsEpI1kiGMStuhcyqtPR0BoOrYYHWaVGMf3bxeQmLXWp
	UO8phXo5xgE+hQwIim4S9ur+jfU3ieDB2AvmNbnlTzs8g8cuRznLSJpSNXVe4qqneawUans=
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr2041151f8f.44.1796373146162;
        Fri, 04 Dec 2026 00:32:26 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:25 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 08/16] erofs-utils: lib: do not drop a data buffer that was never allocated
Date: Fri,  4 Dec 2026 08:32:10 +0000
Message-ID: <20261204083218.1068082-9-mike.malyshev@gmail.com>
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

When erofs_balloc() fails in erofs_write_compressed_file(), out of
memory for one, the error path calls erofs_bdrop() on the ERR_PTR() it
returned, which dereferences it.  mkfs then crashes instead of failing
on the shared compression context: without compression workers, with
-Eall-fragments, and for the packed and metabox inodes.

Only drop a buffer head that was allocated.

Fixes: af61e61a8935 ("erofs-utils: mkfs: prepare inter-file multi-threaded compression")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index 2685648..420d121 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2216,7 +2216,8 @@ int erofs_write_compressed_file(struct z_erofs_compress_ictx *ictx)
 	goto out;
 
 err_free_idata:
-	erofs_bdrop(bh, true);	/* revoke buffer */
+	if (!IS_ERR(bh))
+		erofs_bdrop(bh, true);	/* revoke buffer */
 	if (inode->idata) {
 		free(inode->idata);
 		inode->idata = NULL;
-- 
2.43.0


