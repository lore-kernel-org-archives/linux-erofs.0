Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2D6606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 00:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McKyzSEI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgXs5531sz2xlw;
	Fri, 04 Dec 2026 11:47:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::72c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796345257;
	cv=pass; b=czUkf4ldR+jNTEcef4YjOVKRvtlusK3vhwPHb30CFjwUdKMM/uirJJ5JNBUAy86s4+4teEMivNmsp3bt9ndRDDo/9aucNMVo2fdTCk9lSK1K6OOPKG7ko44d7EkdKM8RDQlI3bmjhKP/P3HBWBed40lUKXnmhWABky2zV9RQiD0B/G3PP4jSdZyPubdfwibsAw7TzdFSEpwYxxpWKZUwo+ghjAIyi+h8UyylAp2/d8UOG+nzYzUut06/28Rvqy3/5dk1wLLae6/8qM/g3fo5MSQ17NqupGocImrkoVGyvbqY482dz4MK4eH//uJt9WekRK3xDGj+iMQ1O4W6Un1n1Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796345257; c=relaxed/relaxed;
	bh=G4SqOw28W2I3mbxzPu1TAPyrlLcv8P3FdDjzD4SQu9A=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=mMqIXIBfSntr+odlmZ5OfjNsXSv0KS5GLDJuXkYpoD8y9FGB3OuRUsAH5UkFEJlBHeHTrZiQe2lzA0YLkd27TwTKL/82uCTExjxjRclLOjuPVhLhIy+c30BS4/uUGDVpMk3EwEl31D9lgO9z+imwaXN5sAf1wy6SK+m0QO1pHVVL3oHTA1opYmA9aWdemEYpD9zccNQSuBZ4RSxJF8YM/AZ1zPNAE0KUrRiiEwXGlVDUGLHwYhRTdlRT4EMEHEwkcp+xkzJgPhlMUudSQCt4A/vvjtOmMjhcLTw3F1kpbJypO+QS5lRy3RC0CqWNHaPOuYJ35vT/VjHLEXkO7/ISAQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McKyzSEI; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McKyzSEI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72c.google.com (mail-qk1-x72c.google.com [IPv6:2607:f8b0:4864:20::72c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgXs40mpbz2xjM
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 11:47:35 +1100 (AEDT)
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-94a08e4f95eso26905385a.1
        for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 16:47:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796345253; cv=none;
        d=google.com; s=arc-20260327;
        b=LPkos2da+Ew+EjGHxh/AXbA6pB1QGMm6RGKbPNr9lUXo9PEKI9juwbDK/uXWCkrZ0W
         fv/WhmLsghNOkUF+HN6T4bjZAbOSCvEiFych53AR025Tz10fgUxi3CX8QhgpK6bj2nV5
         xUe5EuuOg2oqh2D7USckqyhBi+M2cOLJZ7pmXY6jv+p8ll/bIb86jzH2EoRM7m04TTjB
         m5YvS9BjvFUAaw3ys52fYoxl8BcuC7OeFlMLFjHTadpYeR/E/3OZ+vunxrcS0CgGwkFD
         nvbFWgwO4aGh7YukyG/mZPqFGAcdZYUEfWeoZtaqE65RW7ULW/JvoHJ6tlAgCHDs7y80
         2lig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=G4SqOw28W2I3mbxzPu1TAPyrlLcv8P3FdDjzD4SQu9A=;
        fh=+D5kQTfvDalgMl+hO8FocDX7uRzPWkwpfJnGMoNpQmU=;
        b=IHlH/73ObNKUuulz8iVThY7uyrU36WWFGRZf1xHBOhc/7aU7R3ko/4k/SSijuD5Gqi
         y/HkkrRMdTyQDDeB/Pd4IQsuJ3ZBqpsdK/1PlQ0harLsqm65cPG2E0pI1nhE4yEyGuyN
         JGSE+D2sqYMKvlQufR5cXF06T+Ze5byxtQRQI7bDySI/24hRLPtdg4W8AjE5DoqYmeea
         ClsCBEgO4l+gSdp5kW0pwQiX/DDpAxrIcQRyaaA5ETZC0MyCa8nOx9byIPp0q8MLEdiC
         8pdnwEotfIFXQVXvnMPsVh2ZXkYFPyEMs3bmAJH/U+TWHrz1DwKQySWExlr2eVmU+IMr
         qrHA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345253; x=1796950053; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4SqOw28W2I3mbxzPu1TAPyrlLcv8P3FdDjzD4SQu9A=;
        b=McKyzSEIuU3QynQ7jvo6njo/dHspFl4B4HdjKrGbN24s6HLmjTaN2EVLOT1Yh5eJW7
         rASmd9HSv3DgoZO0rzEyPAuyg9TWInzV56fOrBhAaxXPKXaInJxiJSsW/ecwwnr1Mw+o
         UACQvLKrDl2+hX26PKjYvEnl3g1iWFBjmlY0kDostTOe3QTj57GtaauDpEbtP5JuI1tN
         sBjF1z1LiBz9bcyFKBF7EdxNaKrnF7BiNxPgAS3p2CgkzAz1c2ahWUuqVcocbxMgj2Hk
         6Pvs4BGisxEVWdKfZUjHdDaCDHol4vgR0zfFdIRpF6TwsxR4FvJjP/3AMnxUkhjt3mp6
         WW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345253; x=1796950053;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G4SqOw28W2I3mbxzPu1TAPyrlLcv8P3FdDjzD4SQu9A=;
        b=sd9qLqQ2DQ06O9K4kwFzxzAoCXeQFm5pWXmEMpArcK6eYYkwHgI5rPu/XxGr4+phSY
         S9gkqYOCMbcDRnWA/4jcvwHdLU0hi0RWmABK1CYrYsu+8zya5ZoaGGHXxHA0VaGvdCHq
         PtkOoIpNqJQePOYRNT+24N9d1VDn+jNivdsiCZZofIcW5IqproUKQ6ELfytkaXbRjEcz
         OaRmFFXJld0sEyqUkecLAiPsyMXrydZWi50gjsEIQ3uy8dx1fo2Zkh7T2jOBtBBbjX9v
         PCUdEnILMGHsNyAtvpDUgvNMeh1fsGwOJFPx3JZe0qFxxRf5n6YZe9VV2i2YhyeGCNCt
         QKXg==
X-Gm-Message-State: APuU4Z+fi+jRdif1DxA1WpbqyH+DUxLzpd4F5BVQPX0csphzUFPx5Yhs
	fcTWfYN7tcSZiYjsSv/aCSerXaBo0rCGEhwQba2PpSR6AlI91DJZCx9rrJRQJMRYguDCMk/BrCr
	ITeVFxEloG55hw7kVNSdbgCqGDgIG31cIKg==
X-Gm-Gg: AZFdTZfPbpdS1ExnzpJY5ciE1rbZ486GHhFBmvE9Z/H7DPIxhm92pl6a1oRg3MCkVez
	NEI21Y0/dMvuM1WRirBgA9svjPrcywJlZJVL+DgVduaB1dF6lfOYkplo+xeqDO6nKsFQlRg/7CN
	tT5bNiJ5SF4KKdAZB4r/m4Dua9TS3fAujK2t7UoKcD95Sxr1yWarOsbZM7HZ9RHSHbSsI9KZn66
	tO3rTVgG0mOiP3Q4pS/bDRtKRd7ajGXsF95jWFmL3JWw2YNgSGBRXFUJI6E4drAnIvp5+6M2U0g
	2h7VtJQBCiR+r/Z4oZtPRlVM7xAscXu8qpi/PAhfVjqNdoNb9SbyQqxiMJIgy+6c85V129Fir+O
	PBS9PaTua4VE9NqJkmOED64uUbtiN1GUpxP5w0oMpQkZc0Nplx00R2PZvRW1QQjp+PQtYgKXnTI
	MHwhAHVPhp4YCmu+SR1MjkS7PY0rnOy/CCcBT53cAC3A==
X-Received: by 2002:a05:620a:4628:b0:94a:7ada:a2f5 with SMTP id
 af79cd13be357-94a82f2fea8mr68744985a.62.1796345252793; Thu, 03 Dec 2026
 16:47:32 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 16:47:32 -0800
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
From: Kel Modderman <kelvmod@gmail.com>
Date: Thu, 3 Dec 2026 16:47:32 -0800
X-Gm-Features: Aa3M54rEOwLlNjsZ1A4ywCZgL5zjgZF_I20NXdjsU1asOZfjE0BOcMojAYnvWoc
Message-ID: <CAFcu4SZs_7DMHUj1_LxBwWv57TyQo-KVa6_Hy9-1cvRW1M0JEQ@mail.gmail.com>
Subject: erofs: file-backed mount logs "read error -5" when the reader is killed
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org, chao@kernel.org
Content-Type: multipart/alternative; boundary="000000000000afd2b30661c4385f"
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000afd2b30661c4385f
Content-Type: text/plain; charset="UTF-8"

Hi,

On file-backed erofs mounts I see occasional lines like

erofs (device 0:36): read error -5 @ 0 of nid 3909409

That's on the live images of a Debian derivative (aptosid) with a custom
kernel: 7.3.0 plus upstream stable updates, and no erofs patches of its
own:

https://www.google.com/url?q=https://github.com/fullstory/linux-aptosid/tree/master/debian/patches&source=gmail&ust=1796431652282000&sa=E

The root is mounted straight from the image file on an iso9660 cdrom.

In my nightly install tests the four I checked were all
/usr/bin/systemd-tty-ask-password-agent, while apt ran in the live
session, so it looked like a short-lived process being killed while it
paged in.

I can reproduce it with a second file-backed mount and a loop mount of
the same image (zstd, level 3): drop caches, start the agent with its
loader and libraries taken from the mount, SIGTERM it after 0 to 3.9 ms,
300 times each. The file-backed mount logged 80 read errors (one of them
the agent at index 0), the loop mount none. fsck.erofs is clean on the
images.

From the source, a fatal signal makes filemap_read() on the backing file
return a short count (or -EINTR), and erofs_fileio_ki_complete() turns
any short read into -EIO. z_erofs_read_folio() already skips logging
-EINTR, but by then it is -EIO, so it gets logged. The reader that logs
it is being killed anyway, but the message reads like a real I/O error.
The code looks the same in linux-next 20261030.

Is this worth quieting?

Reproducer (run as a user with sudo, IMG is the erofs image file):

#!/bin/bash
IMG=$1
sudo mkdir -p /mnt/fb /mnt/lp
sudo mount -t erofs -o ro "$IMG" /mnt/fb
sudo mount -t erofs -o ro,loop "$IMG" /mnt/lp
fb=$(mountpoint -d /mnt/fb)
lp=$(basename "$(findmnt -no SOURCE /mnt/lp)")
echo "file-backed: $fb, loop: $lp"
sudo dmesg -C
for i in $(seq 1 300); do
for m in fb lp; do
sync
echo 3 | sudo tee /proc/sys/vm/drop_caches >/dev/null
L=/mnt/$m/usr/lib/x86_64-linux-gnu
$L/ld-linux-x86-64.so.2 --library-path $L:$L/systemd \
/mnt/$m/usr/bin/systemd-tty-ask-password-agent \
--watch >/dev/null 2>&1 &
p=$!
sleep 0.00$((RANDOM % 4))$((RANDOM % 10))
kill -TERM $p; wait $p
done
done
echo "file-backed: $(sudo dmesg | grep -c "device $fb): read error")"
echo "loop: $(sudo dmesg | grep -c "device $lp): read error")"

Cheers,
Kel

--000000000000afd2b30661c4385f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>On file-backed erofs mounts I see =
occasional lines like<br><br>  erofs (device 0:36): read error -5 @ 0 of ni=
d 3909409<br><br>That&#39;s on the live images of a Debian derivative (apto=
sid) with a custom<br>kernel: 7.3.0 plus upstream stable updates, and no er=
ofs patches of its<br>own:<br><br>  <a href=3D"https://www.google.com/url?q=
=3Dhttps://github.com/fullstory/linux-aptosid/tree/master/debian/patches&am=
p;source=3Dgmail&amp;ust=3D1796431652282000&amp;sa=3DE">https://www.google.=
com/url?q=3Dhttps://github.com/fullstory/linux-aptosid/tree/master/debian/p=
atches&amp;source=3Dgmail&amp;ust=3D1796431652282000&amp;sa=3DE</a><br><br>=
The root is mounted straight from the image file on an iso9660 cdrom.<br><b=
r>In my nightly install tests the four I checked were all<br>/usr/bin/syste=
md-tty-ask-password-agent, while apt ran in the live<br>session, so it look=
ed like a short-lived process being killed while it<br>paged in.<br><br>I c=
an reproduce it with a second file-backed mount and a loop mount of<br>the =
same image (zstd, level 3): drop caches, start the agent with its<br>loader=
 and libraries taken from the mount, SIGTERM it after 0 to 3.9 ms,<br>300 t=
imes each. The file-backed mount logged 80 read errors (one of them<br>the =
agent at index 0), the loop mount none. fsck.erofs is clean on the<br>image=
s.<br><br>From the source, a fatal signal makes filemap_read() on the backi=
ng file<br>return a short count (or -EINTR), and erofs_fileio_ki_complete()=
 turns<br>any short read into -EIO. z_erofs_read_folio() already skips logg=
ing<br>-EINTR, but by then it is -EIO, so it gets logged. The reader that l=
ogs<br>it is being killed anyway, but the message reads like a real I/O err=
or.<br>The code looks the same in linux-next 20261030.<br><br>Is this worth=
 quieting?<br><br>Reproducer (run as a user with sudo, IMG is the erofs ima=
ge file):<br><br>  #!/bin/bash<br>  IMG=3D$1<br>  sudo mkdir -p /mnt/fb /mn=
t/lp<br>  sudo mount -t erofs -o ro &quot;$IMG&quot; /mnt/fb<br>  sudo moun=
t -t erofs -o ro,loop &quot;$IMG&quot; /mnt/lp<br>  fb=3D$(mountpoint -d /m=
nt/fb)<br>  lp=3D$(basename &quot;$(findmnt -no SOURCE /mnt/lp)&quot;)<br> =
 echo &quot;file-backed: $fb, loop: $lp&quot;<br>  sudo dmesg -C<br>  for i=
 in $(seq 1 300); do<br>      for m in fb lp; do<br>          sync<br>     =
     echo 3 | sudo tee /proc/sys/vm/drop_caches &gt;/dev/null<br>          =
L=3D/mnt/$m/usr/lib/x86_64-linux-gnu<br>          $L/ld-linux-x86-64.so.2 -=
-library-path $L:$L/systemd \<br>              /mnt/$m/usr/bin/systemd-tty-=
ask-password-agent \<br>              --watch &gt;/dev/null 2&gt;&amp;1 &am=
p;<br>          p=3D$!<br>          sleep 0.00$((RANDOM % 4))$((RANDOM % 10=
))<br>          kill -TERM $p; wait $p<br>      done<br>  done<br>  echo &q=
uot;file-backed: $(sudo dmesg | grep -c &quot;device $fb): read error&quot;=
)&quot;<br>  echo &quot;loop: $(sudo dmesg | grep -c &quot;device $lp): rea=
d error&quot;)&quot;<br><br>Cheers,<br>Kel<br></div></body></html>

--000000000000afd2b30661c4385f--

