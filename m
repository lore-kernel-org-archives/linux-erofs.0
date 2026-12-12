Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60969606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 09:39:27 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhH13bNkz3bfY;
	Sat, 12 Dec 2026 20:39:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797068365;
	cv=none; b=bcKuZRDLTq3gf5S7TZTAnfBD+9krdGIrpO0rgaw4zlJdPJq9lpoTgYzGYPYBllYj72fn2iOoB7gLYoD44kkQlwP/JVqu0FUyBBxAceD0xLzM0Lgo22lmBA5jiF2fHDH/HLOBsGeS2k89EcjYiOYrGUO9HnDzcjOBYVsWqF/G45BnmxFBX5TAxd3yKLlI9yDeB88ElQ36f0zh6ZiwhJi8d6lOtWaWeSVzCx9iFdY03d5nSp+pqS48MmbhvdxyNE1jE9eCV6KZ828T2Yc2YKKpX3WPYeTQMN2UAhT99xoQhZN/RKjhUd1vRUwVNNhONn1kOMoWTKNq9y+B3kWRp/1rjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797068365; c=relaxed/relaxed;
	bh=018vlCHvPpRtNkUDSqFVGzIUkKIXK1TAXGPDUIyFSQk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=kD8VS9BvwgMpCqAG9fA3P55mRVt+P+UmQCkV4pXpLRbG0XVUejn2CleUBDszTQnT5ZL3BR2AmIXMdngnH7PDvuFGXsuMmsyRN+AgPfF1PP6mjgtzHE8vaq5DKc0xWSia748un7JbQtE/+Tp2xeQlHx5JfaIerOEXz3QLT4qDI/LjoT0gdZ9RQMc2p8aTnX3l6n3POopocbT/7olsYOAfBdMHCUk4gd9tSaDACxPhETb8PcBr/vYTVQQ27fP5PawTTtSrwmDovOMPJBCsXsMXP3fZHh7d/Q+VPE+d7CvfcbeL0dJvhxdLIhcrP76bOkE+3gAFAQ8Mb3X4oFC0+Gq/sw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn; spf=pass (client-ip=159.226.251.25; helo=cstnet.cn; envelope-from=yanmengdie24@mails.ucas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=mails.ucas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mails.ucas.ac.cn (client-ip=159.226.251.25; helo=cstnet.cn; envelope-from=yanmengdie24@mails.ucas.ac.cn; receiver=lists.ozlabs.org)
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhGy54Jjz30WF
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 20:39:20 +1100 (AEDT)
Received: from 1.0.0.127.in-addr.arpa (unknown [36.110.52.2])
	by APP-05 (Coremail) with SMTP id zQCowAAHobY+Fh1rTJIUAw--.45130S2;
	Sat, 12 Dec 2026 17:39:10 +0800 (CST)
From: Mengdie Yan <yanmengdie24@mails.ucas.ac.cn>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
 Chengyu Zhu <hudsonzhu@tencent.com>,
 Mengdie Yan <yanmengdie24@mails.ucas.ac.cn>
Subject: [PATCH v2] erofs-utils: tests: check hot file placement of --hot-file-list
Date: Sat, 12 Dec 2026 17:39:10 +0800
Message-ID: <179706835056.76943.4485759642055425562@mails.ucas.ac.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:zQCowAAHobY+Fh1rTJIUAw--.45130S2
X-Coremail-Antispam: 1UD129KBjvJXoW3JF13WFWUurWDXr43GFyrtFb_yoW7uF1xp3
	y5C3Z3XrWUA3ZFy39a9w13Kr15Gr4vqrW5A342g34UAF4DXr1kJ393Kr10yFyagr43Jw4k
	Za4IvFy5Cr1vvwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkm14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr1j6F
	4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lF7I21c0EjII2zVCS5cI20VAG
	YxC7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI
	0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y
	0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1l
	IxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjfUYfHUDUUUU
X-CM-SenderInfo: 51dqzv5qjgxvysu6ztxlovh3xfdvhtffof0/
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that hot regular files are placed in list order before cold
files, both uncompressed and with compressed fragments, and that their
contents survive a round trip through fsck.erofs.

Also cover stale list entries (missing paths, symlink loops and
symlinks climbing above the image root), which must not fail the
build, and check that an unlisted symlink to a hot file stays cold.

A compressible file with an incompressible tail is included since its
tail gets inlined as a raw pcluster when fragments are enabled.

Signed-off-by: Mengdie Yan <yanmengdie24@mails.ucas.ac.cn>
---
Changes since v1:
- Pass -b4096 to the mkfs.erofs invocations so /data/h1 is not fully
  inlined on 16 KiB block hosts (reported by Chengyu Zhu).

Based on experimental-tests (aaa2ee9).  It needs the series "[PATCH 0/4]
erofs-utils: mkfs: add --hot-file-list for cold-start locality" and is
skipped when mkfs.erofs lacks --hot-file-list.

033 and 034 are already used by other pending tests on the list, so
this one takes 035; please renumber as needed.
 tests/Makefile.am   |   3 ++
 tests/erofs/035     | 120 ++++++++++++++++++++++++++++++++++++++++++++
 tests/erofs/035.out |   2 +
 3 files changed, 125 insertions(+)
 create mode 100755 tests/erofs/035
 create mode 100644 tests/erofs/035.out

diff --git a/tests/Makefile.am b/tests/Makefile.am
index 363b93d..3c1096a 100644
--- a/tests/Makefile.am
+++ b/tests/Makefile.am
@@ -135,6 +135,9 @@ TESTS += erofs/031
 # 032 - check that the xattr layout does not depend on listxattr(2) order
 TESTS += erofs/032
 
+# 035 - check hot file placement of --hot-file-list
+TESTS += erofs/035
+
 # NEW TEST CASE HERE
 # TESTS += erofs/999
 
diff --git a/tests/erofs/035 b/tests/erofs/035
new file mode 100755
index 0000000..6139510
--- /dev/null
+++ b/tests/erofs/035
@@ -0,0 +1,120 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Check that --hot-file-list places hot regular files in list order before
+# cold ones, tolerates stale entries (missing paths, symlink loops, symlinks
+# climbing above the image root) and keeps file contents intact.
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
+$MKFS_EROFS_PROG --help 2>&1 | grep -q -- '--hot-file-list' ||
+	_notrun "--hot-file-list is not supported, skipped."
+[ -z "$DUMP_EROFS_PROG" ] && _notrun "dump.erofs is not available, skipped."
+_require_fssum
+
+# remove previous $seqres.full before test
+rm -f $seqres.full
+
+# real QA test starts here
+echo "QA output created by $seq"
+
+localdir=$tmp/$seq
+src=$localdir/src
+rm -rf $localdir
+mkdir -p $src/cold $src/usr/lib $src/lib $src/data/sub
+
+for i in 1 2 3 4; do
+	dd if=/dev/urandom of=$src/cold/c$i bs=1000 count=$((i * 7)) 2>/dev/null
+done
+dd if=/dev/urandom of=$src/data/sub/big bs=1000 count=50 2>/dev/null
+dd if=/dev/urandom of=$src/lib/libfoo.so.1 bs=1000 count=13 2>/dev/null
+dd if=/dev/urandom of=$src/data/h1 bs=1000 count=8 2>/dev/null
+dd if=/dev/urandom of=$src/data/small bs=300 count=1 2>/dev/null
+# compressible head with an incompressible inline tail
+awk 'BEGIN { for (i = 1; i <= 2000; i++) print i }' > $src/data/mixed
+dd if=/dev/urandom bs=1500 count=1 2>/dev/null >> $src/data/mixed
+ln $src/data/h1 $src/cold/h1-alias
+# ".." beyond the image root stays at the root
+ln -s ../../../../lib/libfoo.so.1 $src/usr/lib/libfoo.so
+ln -s loop $src/loop
+ln -s data/h1 $src/alias
+
+cat > $localdir/list <<EOL
+# hot files in list order
+data/sub/big
+usr/lib/libfoo.so
+data/small
+data/mixed
+/data/h1
+../escape
+loop/x
+missing/file
+EOL
+
+FSSUM_OPTS="-MAC"
+
+# print the first physical byte of a file, skip inline-only data
+pstart()
+{
+	$DUMP_EROFS_PROG -e --path="$2" $1 2>/dev/null |
+		awk '/^ *0:/ { gsub(/\.\./, " "); if ($7 % 4096 == 0) print $7; exit }'
+}
+
+check()
+{
+	img=$localdir/$1.erofs
+	shift
+	$MKFS_EROFS_PROG -b4096 "$@" --hot-file-list=$localdir/list $img $src \
+		>> $seqres.full 2>&1 || _fail "failed to mkfs with $*"
+
+	rm -rf $localdir/out
+	$FSCK_EROFS_PROG --extract=$localdir/out $img >> $seqres.full 2>&1 ||
+		_fail "fsck failed with $*"
+	[ "`$FSSUM_PROG $FSSUM_OPTS $src`" = \
+	  "`$FSSUM_PROG $FSSUM_OPTS $localdir/out`" ] ||
+		_fail "contents differ with $*"
+
+	prev=-1
+	for f in /data/sub/big /lib/libfoo.so.1 /data/h1; do
+		p=`pstart $img $f`
+		[ -n "$p" ] && [ $p -gt $prev ] ||
+			_fail "hot file $f is out of order with $*"
+		prev=$p
+	done
+	for f in /cold/c1 /cold/c2 /cold/c3 /cold/c4; do
+		p=`pstart $img $f`
+		[ -n "$p" ] && [ $p -gt $prev ] ||
+			_fail "cold file $f precedes hot files with $*"
+	done
+}
+
+check plain
+if [ -n "$lz4hc_on" ]; then
+	check frag -zlz4hc -Eztailpacking,fragments
+	$MKFS_EROFS_PROG --help 2>&1 | grep -q -- '--workers' &&
+		check mt -zlz4hc -Eztailpacking,fragments --workers=4
+fi
+
+# an unlisted symlink to a hot file stays cold
+$MKFS_EROFS_PROG -b4096 -d9 --hot-file-list=$localdir/list \
+	$localdir/alias.erofs $src > $localdir/alias.log 2>&1 ||
+	_fail "failed to mkfs"
+order=`awk '/ file .* dumped/ { printf "%s ", $4 }' $localdir/alias.log`
+case "$order" in
+*"data/h1 "*"alias "*) ;;
+*) _fail "unlisted symlink was scheduled as hot: $order" ;;
+esac
+
+echo Silence is golden
+status=0
+exit 0
diff --git a/tests/erofs/035.out b/tests/erofs/035.out
new file mode 100644
index 0000000..5c8f63c
--- /dev/null
+++ b/tests/erofs/035.out
@@ -0,0 +1,2 @@
+QA output created by 035
+Silence is golden

base-commit: aaa2ee970b59b1f95533f558037cc5b4be66d01c
-- 
2.54.0 (Apple Git-157)



