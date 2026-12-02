Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25D6606A333
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 03:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmxH0l9u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfNDx2JR5z3ckc;
	Wed, 02 Dec 2026 14:15:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796181345;
	cv=none; b=JPEyw7Qt3xBHvpiVLYAfbZy0LidRpl4i37xtpRwruaYh4ksj1E0Dw3RWtqNKpw5sOyJKJ099GjBx7nvNuHSZd2OpeFfwPW6XOSwxinXF4fRa6rbmktJ/ekBqm/03i1y7EBa7JkxEhoPUS5sDxVPa+gnBIUuv+DOFUTSCIig678uV7fGXzhbwVmVrf1IpRKA+uSMM5TYk+yFZaW9dxOKtLeLl9caC1FJiHI72X1dyK6SGQF7bW9E+WOCXlgWaE/sBBy4B1pA1e5l6889cE/cuhEEUJM64e7cndhGsdH5DWUtkcgClPsZcDxwgL88gmar4+fXgSqe2mauk6ItL4tGsXg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796181345; c=relaxed/relaxed;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=cwzGGZ9SdpkkHYxdQdqSfJS3rhVYEVdYSHssEdxUYRTCMgmvIxL6D011nRywk1fpbxigIfuncgjdhqEgE0EQnkixJ/I8PS2jLeT1wSqHMlPbFX9LSZqHW+DN50RXrvDf5haUYoDhAyywYkFi/6En6cDu57jRRzovZvIzoB8AIilBg28sljdl5D3hndkPMO1KYnkE17dayfwpdxQh+Oi6galZdR7weW1XTFFxfIDNS7UcgJ6ZuNPH7IjwDAKy+4B27bVNUQhw/mKEtoMUwI50dIVJgUjLBZwS0jxnpk9DR3d8CsZG6wDtYBXOKxuSodIX4MC63HE4vkiTyLX6cODTUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmxH0l9u; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=ericcurtin17@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmxH0l9u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=ericcurtin17@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com [IPv6:2a00:1450:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfNDt6jkkz3cjr
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 14:15:42 +1100 (AEDT)
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10974468f8f.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 19:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=AmxH0l9u/xafsgbkh5yglf3PakdpMapLCJ3qS8LYbZH0MrNOECbUlzgugMpExHIdwp
         KGGHXRTnIpcg6fH/r4lQLWm2wrZ5xa2bHvH5HuXid9HU54kX9JAuR5mzEXz5vSfj3IJ9
         hJeEBkHs57+ilKRipu/ovgxU1upAPt0KZXv+gIUoJL1T1v3a5XbzszXs/bjWZVC0jEVU
         PRU2b+xrOnBiY0viCjmQ9XE9508djT8dznVhRYGwc9BV7sp/iYnwEdpg2rh/Fn0UQ1Cu
         KjXsw/8KdjPabWMAg2Ve+XyOiKFgO0O9ej8do5nyGU5ZbuoH2as1G0tvvEwELQ8M4xRt
         U9eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=LuCb68BD71SU0zmFOWnPFNJo3O8k1S+VIciMJcnHTbaaxz9omC07voDCuMfhvwZovr
         pRYqvg6l4+TZdHfGTjr5/w4yQ0fP2kLJLqtcF8qWmx2B8ofOKhHRxcqw7bx4rR0A9qHw
         msDzdD3TWiNB1OqU59ALRIk7WPfK9qmsZ/AE3fmkR3xxOCL0KnEh5Tw5X8DG+zLKtp8Z
         g6gHdFa6Q1VrTTX7RN/9JUN0w3FazI+XMYK24NXSCmnp8dnIxKt82n66WU4inYBrSAqf
         Kt+T1I8qESDWgWTK+aVP8sPhZ3MftWin2W/GAXAuh8BofI4jieFgoHy0rGoN2jRbjv79
         c2dg==
X-Forwarded-Encrypted: i=1; AL+hErFe2/gpRtDFAjHMoP4GdXFlwZLmrIjfeVJayUsrH9qhxezp23DO2+/LMBMAuC2fzT7PrsLUXYUhZgswEQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9dUmthlLR6yrrxGzbI1UCA2Kiy3RghN9LdVjPUgQB0MKEErYFu
	qKe4oF2QAIRDTDFuojNr5O/3B2L1xgtpDWxeNddHO9llmq2euczp8KAi
X-Gm-Gg: AZFdTZea2Z6VRFGR9cZHUwRTkWnpdas7+XnNFU77SuofY5B0Xl05IK74RO8WWGqu+r7
	u379Ks411BuMnsaWUqyNhmJH6rLLYdNtCx5EbTGPgN+PfCfUOqKLCgT7Qnnm1qG5J8vlg+U81Cp
	l8uWnpR7VnECx2Gtwuov0gvj6g4e7y6iYjjOiEb33UkUHciwYnZp4ktc7qXWZK3IKaJ6wLXKlss
	s++ImiqyCa1XcN5kLoPZKrVycG8QopCESRlr7JOO79zuEbIJTTvq61KMCUtE4OxKfhxUH/7LMG9
	9muuHGukKHbKBMuLUkQqwlKLBZS3DFk18kgquKsNakzYbQGk7Yhy0KdpaXzSTABiWFYPyvRI7kp
	XEosA/RM4RE6Hw7flSTdYXeH5AphYTh8OqGKUINCOnebyZNQTfZZtz/STLDK0KhLzmIXh7DMEyL
	W+yDF5yFJ+TJoaYtFNOkoPqdwTp8+5OZf0wDdLSDaqE4yU0p+qMRyn0Kdy6iFvGFNPqv5T+KNOT
	mnBLJL80uyborSU1EG7GjUCgM3sHH6XrzJd0pUN/ebkL/vlubxMndv216pbInxjopaMV5ULuHu+
	DxDsovcZinfOc3M97rqF3oUgQreKWDnhRLzlXw==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays


