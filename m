Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43646606A322
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 02:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NxcCjwTr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfLZg4wFqz3fD7;
	Wed, 02 Dec 2026 13:00:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796176859;
	cv=none; b=kkJeVrYUQwahA5/YD2p2S8S8GXa8kIrdjqr5Zo8LM4/DnJFV+2s9HsgJgQZa2KIYC/kslsAuy2MrMhLWzOiFGZgL1HKUHb9vLZ5Bup/NjhmVnTs/p/g4jLV+cs2gcvTOnnUR/Von41IPM4xBdpkHcIfFrnpo36hZjZYYbRO8z7BorqE6MROBZHzPqugcdQmwy0u7aZhCTugypXWK6I2aD71emySe0rDteJbRO3ktOW8TrtnWkC+50SfGl+qsBv8TjZHygiRYg03NKajKDuAFcIPVcztor34jaKEBETqFwQGPztHUL3iKCieh645KeOACydKw0SeCf8dT5JTGiqgtxg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796176859; c=relaxed/relaxed;
	bh=bahOwHeRGVvz6bfyHbNfKYXgKvb8wAIxrGirf0ROF/I=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=dAKVDOpPcro66vCyJLvvMRiQQfEX7RHEX4Zp2xrxT2s1zPjfPXA/donC3dd/e4Iq0Nl2ozGUFnoG8APRL6GnK4sALR8M3w8i5YZbFFs8GlpmBoCD8b9tlMYWdOkEw66vYSpSq9MStPNrfEgr+NxUKyrc8odIChynej9pNltBodqzMx27MGDJOjKqapfVl7ZRlk06sxSRRN6zKYMH1gGRJX0JZ/VlQQJdaqebhMuhkbgQpN+j7T/8CSI9gNd+LuIS4OzDEMPPOsbq9lNUmXkGH0Kjvm+RY6WWzuHYjmDrJiC2xx3Vl1wBtAzPxlMKDphcUf6VCK7eu52e0fVpwXmQwQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NxcCjwTr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com; envelope-from=uekawa@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NxcCjwTr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com; envelope-from=uekawa@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com [IPv6:2607:f8b0:4864:20::c31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfLZd1MBsz3fCh
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 13:00:55 +1100 (AEDT)
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-71bb0f27587so2094035eaf.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 18:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796176853; x=1796781653; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bahOwHeRGVvz6bfyHbNfKYXgKvb8wAIxrGirf0ROF/I=;
        b=NxcCjwTrtlutGKJVl+DD1qtOuMgcHWKGdGUv1ouhoepU6TiE4v3IOwqOs28zeqLsj7
         jB9gSJbzVnunExOCafib7YeB2rEtvYELYknKmhAswFtDGjECW+fKuQ4FnJJki9/K02l1
         cWJAhy6ylCst8fwpFUoiQCKKeo6HguvO8EZMc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176853; x=1796781653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bahOwHeRGVvz6bfyHbNfKYXgKvb8wAIxrGirf0ROF/I=;
        b=Sw8VvBErb20nfa/jQmfq92g3+nhLp3w5ft/ZFEjdU8XH5dLkeGkApswRFo9CrCV3yJ
         CwhvkshJ8zD6g8ScUGcO/0oogpEjXfEp4eNaaEI/SXGyFk7VUiSUYVdpGU/Mhigr2bzX
         aPMBz5rsbBCj3V01VMmv0ubi9dFpN0z8+oDEKyY2qj45OnPk/NFwfzqEYGAeFDZOHu6w
         v3RIdXtlCzGnJMXuedwU2H5Op0LCBms2LtAM8F/jlXqpIjzyu18fREwbg73qRvD39CYl
         b/pdI57MRrXV0BOo5QGb9UCh3mleh35C6BKAWieip4u7P2rxl+ZPKa0ZBzI+hjUum8C+
         f/ig==
X-Gm-Message-State: APuU4Z90Fyinh05LLWCB2bIyp4UNuMtTlBAHTupzjvX5d6sUcqtEdvm8
	q8PP62FiIgJKjzy2AMGn4v/7S36/NgTPrb5fvc1VrQt3MzVuGOp/AsXvmgE0YeMfsnPJCN6YXuA
	ldLc8Rw==
X-Gm-Gg: AZFdTZc0bHKMokifT6LzXXFwm9C1T92zA2rkOqhKOj7tuqGBMyVUZmKSrZOdZcMZCA9
	81PlKtgDuiDNsrUirruYi/ikNYoP9hlvTP7+bxOjk+EoEuIKjFNWyu6346wDAyMkDFzbbZy/lHw
	ADX8ECrMnsvb506LG/2yAlEgcvrSimkSTUS9rtpEMq9fD8bd9iBZeVTXrXKS5yR3spNChcbGqZs
	EN/zsvJm/ZbjIPmrnwpiud5tnSCuwuy86FmH4vMDSL/cEOIa8CSOaeAwblp29l54drd57jE4+ZJ
	fzVLQpa04xQrUseWfeT83eF+3GDxKA9oYPtJfwXqZEvz8x5IEh8f2L4nT2NgRV9NxrBiIgkNv9k
	C01oQ/SNxfYv0Tb9vSdV40rsZMBzGKEePuLfpDUByfHVl3opQv4l1kAcg2XkLHyAbbOxVPA8Sle
	gbkGOJ5Mp6wyD893jEf9VDE7L+fNDusnPKodqbCoXulqKX9S4yb0ZoWdprZZhBWnona6mkciP+Y
	eeOLvdrkREZVsougbKgnqHKs4SpVjB1vYz/39BWFS7v+JFOhrClYak7XMjVRTSf0XlxMZhCVyGp
	jMC3PWcXyxhxunhpB0E7+FCImppsPEhkLyZ0ExwoszX1M+ch7jwylGOXSHZ4dq1qcTvvbA==
X-Received: by 2002:a05:6820:16a1:b0:71b:c1a8:c924 with SMTP id 006d021491bc7-71bc1a9287bmr7593393eaf.19.1796176852917;
        Tue, 01 Dec 2026 18:00:52 -0800 (PST)
Received: from localhost (139.118.171.34.bc.googleusercontent.com. [34.171.118.139])
        by smtp.gmail.com with UTF8SMTPSA id 006d021491bc7-71b38015c46sm26998620eaf.4.2026.12.01.18.00.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 18:00:52 -0800 (PST)
From: Junichi Uekawa <uekawa@chromium.org>
To: linux-erofs@lists.ozlabs.org
Cc: hsiangkao@linux.alibaba.com,
	Junichi Uekawa <uekawa@chromium.org>
Subject: [PATCH] erofs-utils: tests: add test for 3-column compress-hints rules
Date: Wed,  2 Dec 2026 11:00:51 +0900
Message-ID: <20261202020051.1331508-1-uekawa@chromium.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`tests/erofs/017` only exercises 2-column `<pclustersize> <regex>` rules
in `--compress-hints`, leaving the 3-column `<pclustersize> <alg_index>
<regex>` code path untested. That allowed a NULL pointer dereference in
`erofs_load_compress_hints()` (fixed by commit 8e6d02ab628d ("erofs-utils:
mkfs: fix segfault with `--compress-hints`")) to slip into v1.9.4.

Add a rootless POSIX shell test `erofs/033` covering:
- 3-column rules with explicit algorithm index `0` and `big_pcluster`;
- 3-column rules selecting multiple algorithms (`-zlz4:lz4hc,9`) and
  uncompressed (`0`) hints, verified via `fsck.erofs --extract`;
- invalid/out-of-range algorithm indices failing cleanly without crashing.

Signed-off-by: Junichi Uekawa <uekawa@chromium.org>
---
 tests/Makefile.am   |  3 ++
 tests/erofs/033     | 96 +++++++++++++++++++++++++++++++++++++++++++++
 tests/erofs/033.out |  2 ++
 3 files changed, 101 insertions(+)
 create mode 100755 tests/erofs/033
 create mode 100644 tests/erofs/033.out

diff --git a/tests/Makefile.am b/tests/Makefile.am
index 8f2cea5..b8a2f79 100644
--- a/tests/Makefile.am
+++ b/tests/Makefile.am
@@ -135,6 +135,9 @@ TESTS += erofs/031
 # 032 - check that the xattr layout does not depend on listxattr(2) order
 TESTS += erofs/032
 
+# 033 - check 3-column compress-hints rules and error handling
+TESTS += erofs/033
+
 # NEW TEST CASE HERE
 # TESTS += erofs/999
 
diff --git a/tests/erofs/033 b/tests/erofs/033
new file mode 100755
index 0000000..1111111
--- /dev/null
+++ b/tests/erofs/033
@@ -0,0 +1,96 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0+
+#
+# check 3-column compress-hints rules (with algorithm index) and error handling
+#
+seq=`basename $0`
+seqres=$RESULT_DIR/$(echo $0 | awk '{print $((NF-1))"/"$NF}' FS="/")
+
+# get standard environment, filters and checks
+. "${srcdir}/common/rc"
+
+cleanup()
+{
+	cd /
+	rm -rf $tmp.*
+}
+
+# remove previous $seqres.full before test
+rm -f $seqres.full
+
+# real QA test starts here
+echo "QA output created by $seq"
+
+[ -z "$lz4_on" ] && \
+	_notrun "lz4 compression is disabled, skipped."
+
+localdir="$tmp/$seq"
+rm -rf "$localdir"
+mkdir -p "$localdir/sub"
+
+# Create deterministic compressible files using POSIX tools
+i=0
+while [ $i -lt 500 ]; do
+	printf 'erofs compress hints regression payload 0123456789abcdef\n'
+	i=$((i + 1))
+done > "$localdir/sub/first.bin"
+cp "$localdir/sub/first.bin" "$localdir/second.bin"
+cp "$localdir/sub/first.bin" "$localdir/raw.bin"
+
+compress_hints="$tmp/compress_hints"
+img="$tmp/erofs_$seq.img"
+extdir="$tmp/extract_$seq"
+
+# 1) 3-column rule with explicit algorithm index 0 (regression test for
+#    NULL importer_params.z_paramsets dereference)
+cat > "$compress_hints" << 'EOF'
+# comment line
+
+65536 0 ^sub/first\.bin$
+EOF
+$MKFS_EROFS_PROG -d1 -zlz4 -b 4096 --compress-hints="$compress_hints" \
+	"$img" "$localdir" >> "$seqres.full" 2>&1 || \
+	_fail "failed to mkfs with 3-column compress_hints (alg index 0)"
+
+rm -rf "$extdir"
+$FSCK_EROFS_PROG --extract="$extdir" "$img" >> "$seqres.full" 2>&1 || \
+	_fail "fsck failed for 3-column compress_hints (alg index 0)"
+cmp -s "$localdir/sub/first.bin" "$extdir/sub/first.bin" || \
+	_fail "extracted sub/first.bin differs"
+$DUMP_EROFS_PROG -s "$img" | grep -q "big_pcluster" || \
+	_fail "expected big_pcluster feature in superblock"
+
+# 2) 3-column rules selecting multiple algorithms
+alg_spec="-zlz4:lz4"
+[ -n "$lz4hc_on" ] && alg_spec="-zlz4:lz4hc,9"
+cat > "$compress_hints" << 'EOF'
+8192  0 ^sub/first\.bin$
+16384 1 ^second\.bin$
+0     0 ^raw\.bin$
+EOF
+$MKFS_EROFS_PROG -d1 $alg_spec -b 4096 \
+	--compress-hints="$compress_hints" \
+	"$img" "$localdir" >> "$seqres.full" 2>&1 || \
+	_fail "failed to mkfs with multi-algorithm compress_hints"
+
+rm -rf "$extdir"
+$FSCK_EROFS_PROG --extract="$extdir" "$img" >> "$seqres.full" 2>&1 || \
+	_fail "fsck failed for multi-algorithm compress_hints"
+for f in sub/first.bin second.bin raw.bin; do
+	cmp -s "$localdir/$f" "$extdir/$f" || _fail "extracted $f differs"
+done
+
+# 3) Invalid algorithm indices must fail cleanly (not succeed, not crash)
+for bad in "4096 1 ^second\\.bin$" "4096 99 ^second\\.bin$"; do
+	printf '%s\n' "$bad" > "$compress_hints"
+	$MKFS_EROFS_PROG -d1 -zlz4 -b 4096 \
+		--compress-hints="$compress_hints" \
+		"$img" "$localdir" >> "$seqres.full" 2>&1
+	rc=$?
+	[ "$rc" -eq 0 ] && _fail "unexpectedly succeeded with invalid hint: $bad"
+	[ "$rc" -ge 128 ] && _fail "mkfs.erofs crashed (rc=$rc) on hint: $bad"
+done
+
+echo Silence is golden
+status=0
+exit 0
diff --git a/tests/erofs/033.out b/tests/erofs/033.out
new file mode 100644
index 0000000..2222222
--- /dev/null
+++ b/tests/erofs/033.out
@@ -0,0 +1,2 @@
+QA output created by 033
+Silence is golden
-- 
2.47.0

