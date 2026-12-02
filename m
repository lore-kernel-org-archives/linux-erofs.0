Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1D3606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 03:59:37 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfPCX4475z30gY;
	Wed, 02 Dec 2026 14:59:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=165.204.217.251
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796183976;
	cv=none; b=Q7Zi2TL8Ae3QCnapAYtLyO+5crRuiiCdoHb/IqJwsl/XBs0vznuOvtRGZYlUceFYmwWiq9AUeyjvgEhEBaakYGdvMOHH9sDJxu1UzEO0g8FVPdxA1wRaEYqRzDClPWUgap3Us1p7p4IfXg7iqZRs4D7EF4yw+98xA0kqUvBT7rmzT5OM4lqYquGtQPWtDO7jqHWS41OlDuqtEcbOO8o12ZZsDvs5ULVp14MNw3tyRze314fBqYz06g+FpnQMIT1gszJQhTYvUXzbboJJ58EMMwGLEWLGpBEBQ6XHOZ43xOSP/RQmX+55MAVXVgGnp3iv0gFDGoxIG9Q3xwhBvLOP0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796183976; c=relaxed/relaxed;
	bh=5/BdIy3UfunC8f3U9XGJX1nDmDONx/W5KPvAdSE4gqQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=L1xX/FZZYIspynrYRT41bSDzRzKIUzgBzxNaziu/v1965akVaARkkpSgYplQbApHOLdZ8G38+HDkw6oAjkOPf2WhTxCfxWDv6dDYajavYcs9NdggmG4U2wwHxRY2fSqYlQJV2ptfGtkrTrk3ECQY3sU9lHE4hO5dTBNMF951gsAuG36r0IUrpggBhFEmMBNTFo5bxo31qrYz/+946NPLspro3bQHKBkICH9iW/HHEWVZNvNamOIsxxNitWFAZqAziQRlrV0uZ6ycwV/YbwcdNY6OddtxxY07e6toRwfK4UNCJXdSH1WwTUfgl8c8+UcDuzsOPFG3ipG84BuNEN4gjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=quarantine dis=none) header.from=amd.com; spf=none (client-ip=165.204.217.251; helo=aocl-turin-03-9e62.amd.com; envelope-from=amd@aocl-turin-03-9e62.amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=aocl-turin-03-9e62.amd.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=aocl-turin-03-9e62.amd.com (client-ip=165.204.217.251; helo=aocl-turin-03-9e62.amd.com; envelope-from=amd@aocl-turin-03-9e62.amd.com; receiver=lists.ozlabs.org)
Received: from aocl-turin-03-9e62.amd.com (unknown [165.204.217.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfPCV3Xgjz30gC
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 14:59:34 +1100 (AEDT)
Received: by aocl-turin-03-9e62.amd.com (Postfix, from userid 1000)
	id 6B2BB172092B; Wed,  2 Dec 2026 03:59:30 +0000 (UTC)
From: "S. Biplab Raut" <Biplab.Raut@amd.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <david@davidgow.net>,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] lib/lz4: add KUnit tests for compression and decompression
Date: Wed,  2 Dec 2026 03:59:30 +0000
Message-ID: <20261202035930.3881569-1-Biplab.Raut@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120122356.2801415-1-Biplab.Raut@amd.com>
References: <20261120122356.2801415-1-Biplab.Raut@amd.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

Hope you're doing well. When you have a chance, could you please share
an update on the overall status of the LZ4 vendor series, including
whether v3 is still planned and any rough estimate for posting it?

I understand that review and merge timing depend on the maintainers and
other factors. I'm happy to re-run the KUnit suite on v3 and provide
updated Tested-by trailers when it is available.

Thanks,
S. Biplab Raut

