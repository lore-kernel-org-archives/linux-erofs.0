Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAADA606A31F
	for <linux-erofs@archiver.kernel.org>; Fri,  1 Jan 2027 02:21:01 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0nbw0yQ0z2yR1;
	Fri, 01 Jan 2027 13:21:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798770060;
	cv=none; b=iU6qeS+KaY+SraolLfRxoZopXmLpFqtnEIfQnfcMYJefIDdopHxf1qSDrbdidLyZ7ftPMA5963ixIo3r3qj4hgVzOKP5isSFzabRTa9aWsUGEVLn6X+O/oaChSAiOB1XApLDPj6GEs5XFG03aW3iprX50tr6IoBxjjH482pPf/LXkdfhY5g48djhphU7rr4das9g7wudEQezPB35K2bRhfOFcTtE7jNyaC4sodnfdM3i3CzmFXWrX7gdSzpxJC6vocPge/nTBuzXMPUW4GGUCbmngVm0kUN8GN8hT/WAtQYnBDpnPgLoDQUinV1kdI5I7HNZoK7KNtbO7iGKZzk65Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798770060; c=relaxed/relaxed;
	bh=kEGz6ZID++xZSpcOz/TNjYMM0VkGHKc7XfkC+78VMqk=;
	h=MIME-Version:Date:Message-ID:Subject:From:To:Content-Type; b=C6lvQ02EpBUleMl1pCWODsIL3Amn5XOJGTbklA4jlEV+BVdTEhDcv/zYuULUul3zQ/UjoW24KOfeHLfagXH3a0w4OgmSc+Ue4Sr2/EM2R3tVrkVl8xQyqUfZe59UWJwLGIZ2+o/MeIIJYg4Aud4ynwxxl6Bkj9gZZDyrI85Y+QHCTJZqhPKY6ECl4bdGJ2J0qAzyZdSqvwFxUbGxL58qOAixYQl6OUvFriBuBGmFErWhEXQwmGJKSstHNc5lZ5p1fvyvOZ2KWk9K/RXhn6Xsi39vhkfnE0Km8h3wOXoP6PIGJKyK7Jyobj5+BdGQbQfj4fi4RijPpNBzyr7mhOsLvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com; spf=pass (client-ip=74.125.231.200; helo=mail-oi2-f8.google.com; envelope-from=3gg03awkbankntuf5gg9m5kkd8.bjjbg9pn9m7jio9io.7jh@m3kw2wvrgufz5godrsrytgd7.apphosting.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=m3kw2wvrgufz5godrsrytgd7.apphosting.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=m3kw2wvrgufz5godrsrytgd7.apphosting.bounces.google.com (client-ip=74.125.231.200; helo=mail-oi2-f8.google.com; envelope-from=3gg03awkbankntuf5gg9m5kkd8.bjjbg9pn9m7jio9io.7jh@m3kw2wvrgufz5godrsrytgd7.apphosting.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0nbt2hT1z2yQJ
	for <linux-erofs@lists.ozlabs.org>; Fri, 01 Jan 2027 13:20:57 +1100 (AEDT)
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-58602f55a18so3284464b6e.0
        for <linux-erofs@lists.ozlabs.org>; Thu, 31 Dec 2026 18:20:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770050; x=1799374850;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEGz6ZID++xZSpcOz/TNjYMM0VkGHKc7XfkC+78VMqk=;
        b=AeoROuTqHgrWY78EeeFgba+yOhtl90tJqpFRAWwPD9AhHH9Ce3ZcvFAeBPhBQH18e+
         Vb/z4b9qrmQv9XORJPGRySOYHG/s1h638cDOEzjtGJFVdwmSRDHIREJp6b5q+W5mWQqY
         LbaROltOR9T6Sj2YalMDxDRFzrG11EkMGe5ZbDSK5EfuHYtXZ45KLCO37rg26POG21Q1
         3pSrUa6pdPY0Xl4UMpM7c/U4ZHhJB3HZA4xFin1dnyh4V+R6Bc3Tgkkf0oAeHv+zmhxY
         UlYWScmuqasijgM3Y57+ENg92Ncp+2GgOP88l3Q1pi3tz3pUHOpjTXxH3xxSdlvCKIzC
         S2Tw==
X-Forwarded-Encrypted: i=1; AL+hErEH+OBaY8KmVwSypp3hWsbs8nYKkPw5Z65r6qUrqaCJ1C1CclmicKs6xM2CIYOIJaQMFcN/34vNxtOpEg==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEdfPaVC5R2vrx+YwqwNGVSp/Bad34xYA/KJbVxkhJCLdHjOWtT
	SWRQoW/hNqTGwy8ziYzZ6HYLrrJkXfZjlHg6Wywt0JtLWLL+JSGefD3lnCVH9h+b2Auut/emuqB
	ivOmi+33rHLAWURPxcXtU3Qtnyfu4cpRW2ooyBgtA1UOBz9xE2M4UZML/uqI=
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
X-Received: by 2002:a05:6808:1a25:b0:595:972d:4f3 with SMTP id
 5614622812f47-595972d0c92mr9696380b6e.1.1798770050470; Thu, 31 Dec 2026
 18:20:50 -0800 (PST)
Date: Thu, 31 Dec 2026 18:20:50 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b370d82.c414113d.21e78.1374.GAE@google.com>
Subject: [syzbot] [erofs?] memory leak in prepare_creds (8)
From: syzbot <syzbot+77e62b4a65499623a9e7@syzkaller.appspotmail.com>
To: brauner@kernel.org, chao@kernel.org, gscrivan@redhat.com, jack@suse.cz, 
	linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, paul@paul-moore.com, sergeh@kernel.org, 
	syzkaller-bugs@googlegroups.com, xiang@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15300383580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=4f1796844377b032
dashboard link: https://syzkaller.appspot.com/bug?extid=77e62b4a65499623a9e7
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=14dae5e9580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/a022563ec3e0/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/affe5d663df0/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/92b6b7fcc5d5/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 058884d234889bac5f71f77bc317adf7868a0f6d
Author: Giuseppe Scrivano <gscrivan@redhat.com>
Date:   Tue Aug 4 05:58:42 2026 +0000

    erofs: accept source file descriptor via fsconfig

reasoning:      https://syzkaller.appspot.com/ai_job?id=c824acfa-5c33-41ab-8205-a3d05a0a9913

AI-generated root cause summary:
In `fs/erofs/super.c`, `erofs_fc_parse_source()` accepts `FSCONFIG_SET_FD`
(`fs_value_is_file`) for the `"source"` mount parameter and unconditionally
steals the `struct file` reference into `sbi->dif0.file` without checking
`CONFIG_EROFS_FS_BACKED_BY_FILE` or validating the file (e.g., via
`file_check_backing()` or rejecting pseudo-filesystem / `[fscontext]` files),
deferring those checks until `erofs_fc_get_tree()`. When a caller sets an erofs
`fs_context`'s `"source"` fd to its own `[fscontext]` fd (or forms a cycle
between two `[fscontext]` fds), a permanent reference cycle is created:
`file->private_data` -> `fs_context->s_fs_info` -> `erofs_sb_info->dif0.file` ->
`file`. Because closing the fd never drops `file->f_count` to zero,
`fscontext_release()` / `put_fs_context()` / `erofs_fc_free()` never run,
permanently leaking the `struct file`, `fs_context`, `erofs_sb_info`,
`erofs_dev_context`, `fc_log`, `fc->source`, and referenced `cred` / LSM blob /
namespaces. The `"device"` parameter (`Opt_device`) in `erofs_fc_parse_param()`
has the same flaw, checking only `FMODE_READ` (which `[fscontext]` satisfies via
`O_RDWR`) before storing `param->file` in `dif->file`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=77e62b4a65499623a9e7

AI patch candidate, your feedback is welcome:
erofs: validate backing files before storing them
https://lore.kernel.org/all/0ba5f05b-0d78-4e92-b7b6-a31a244d5f84@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+77e62b4a65499623a9e7@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 058884d23488 ("erofs: accept source file descriptor via fsconfig")

2026/12/27 22:37:13 executed programs: 82
2026/12/27 22:37:19 executed programs: 96
2026/12/27 22:37:26 executed programs: 110
2026/12/27 22:37:32 executed programs: 124
BUG: memory leak
unreferenced object 0xffff88810354b3c0 (size 184):
  comm "syz-executor", pid 5799, jiffies 4294941766
  hex dump (first 32 bytes):
    02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 3ca50189):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    kmem_cache_alloc_noprof+0x2dd/0x3f0 mm/slub.c:5107
    prepare_creds+0x22/0x570 kernel/cred.c:186
    copy_creds+0x44/0x290 kernel/cred.c:287
    copy_process+0xe2a/0x3030 kernel/fork.c:2208
    kernel_clone+0x101/0x710 kernel/fork.c:2837
    __do_sys_clone+0x7f/0xb0 kernel/fork.c:2979
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888127218200 (size 32):
  comm "syz-executor", pid 5799, jiffies 4294941766
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    f8 b0 0a 00 81 88 ff ff 00 00 00 00 00 00 00 00  ................
  backtrace (crc 3ed76659):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __do_kmalloc_node mm/slub.c:5600 [inline]
    __kmalloc_noprof+0x352/0x520 mm/slub.c:5626
    _kmalloc_noprof include/linux/slab.h:988 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    lsm_blob_alloc+0x4d/0x80 security/security.c:219
    lsm_cred_alloc security/security.c:236 [inline]
    security_prepare_creds+0x2d/0x290 security/security.c:2921
    prepare_creds+0x317/0x570 kernel/cred.c:216
    copy_creds+0x44/0x290 kernel/cred.c:287
    copy_process+0xe2a/0x3030 kernel/fork.c:2208
    kernel_clone+0x101/0x710 kernel/fork.c:2837
    __do_sys_clone+0x7f/0xb0 kernel/fork.c:2979
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888128df3b40 (size 192):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    80 4a bf 85 ff ff ff ff 00 00 00 00 00 00 00 00  .J..............
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 141bad35):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    alloc_fs_context+0x38/0x4a0 fs/fs_context.c:267
    __do_sys_fsopen fs/fsopen.c:145 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0xe1/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888129fcdc00 (size 512):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    80 0a 28 13 81 88 ff ff 00 00 00 00 00 00 00 00  ..(.............
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc f161a594):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    erofs_init_fs_context+0x26/0x120 fs/erofs/super.c:1005
    alloc_fs_context+0x1c4/0x4a0 fs/fs_context.c:295
    __do_sys_fsopen fs/fsopen.c:145 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0xe1/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff88812a576980 (size 64):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    00 00 00 00 04 00 00 01 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 8506e4da):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    erofs_init_fs_context+0x4d/0x120 fs/erofs/super.c:1009
    alloc_fs_context+0x1c4/0x4a0 fs/fs_context.c:295
    __do_sys_fsopen fs/fsopen.c:145 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0xe1/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff88812a4918a0 (size 96):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc df068dc2):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    fscontext_alloc_log fs/fsopen.c:106 [inline]
    __do_sys_fsopen fs/fsopen.c:152 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0x12a/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888113280a80 (size 176):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    00 00 00 00 03 00 0a 02 e0 60 a8 85 ff ff ff ff  .........`......
    80 4c 4c 00 81 88 ff ff 40 3b df 28 81 88 ff ff  .LL.....@;.(....
  backtrace (crc 5ff20c1c):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    kmem_cache_alloc_noprof+0x2dd/0x3f0 mm/slub.c:5107
    alloc_empty_file+0x57/0x180 fs/file_table.c:262
    alloc_file fs/file_table.c:396 [inline]
    alloc_file_pseudo+0xd3/0x180 fs/file_table.c:427
    __anon_inode_getfile+0xce/0x190 fs/anon_inodes.c:164
    __anon_inode_getfd fs/anon_inodes.c:281 [inline]
    anon_inode_getfd+0x68/0xc0 fs/anon_inodes.c:305
    fscontext_create_fd fs/fsopen.c:97 [inline]
    __do_sys_fsopen fs/fsopen.c:156 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0x170/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

connection error: failed to recv *flatrpc.ExecutorMessageRawT: read tcp 127.0.0.1:45543->127.0.0.1:45556: read: connection reset by peer


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

