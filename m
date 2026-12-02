Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D55606A333
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 11:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2ZjiqCN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfb4K3B6Rz2xPb;
	Wed, 02 Dec 2026 22:24:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796210641;
	cv=none; b=a3m8AziGNrIBPfxfOaEvg9Wl7ltw34NoQCaX/85OBWAxEI9cYi2J6gQ+KV7k+ak8vC11MCt5P/vg1P9AnIEPGU/a28w/rZPeVeHExSoALZNxN4CRJeqxsuGuehOh0CpZuC93kXGBoJ7o+b/pCFRxhCeStE2tMFbLU7qJRqqDcCZjkaJkqNwBRSHalra2ZntwH8AeANJHTvdDWbXubvalVoAqL/RIQS9dmnKBppi2JTKcieMzRoVMK8jGeH9U3OqwSFCaRVrl4Fo/xjhYBNNU8Bwe5cct8RLtJZzBzlPo8Ft0avURv3QCr1KbmHoIiQR9UxyozSRpRILvqaJn6GXFjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796210641; c=relaxed/relaxed;
	bh=NjVI2ke+bXvNtZFfYS2LyhKKwy0iTo12zvjzcWjo7iw=;
	h=Message-ID:Date:MIME-Version:Cc:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=K45YFsE/1TxBx/IrlDdG6O1635GPPHXyUu/bzDXn5KZE62dH9AsOLr9RVkURUlUuj3jgbe062Kc7gcOCvEaAP9HLNSfbtpyER1tbmlpTsZkEpPPiaXEMqsRI29I75XqU8sxtsNyFy+sUeTCkpb0eoZ3Ep3cZI1UblWmfADVoqiaT8liGv3BNQOaz7jswDiY+IGKLjCbW1kqLXQE1PmVbLwHY16H3ANMcg2NqdEs2yj4O7e6gwYncff4Em5LlsvAYLoD41TTPfehgTDnPqqJzIRipv22KUNZGpdsDK92cO6QpRzY00Km8CxUdM5lpz8RuAW66ZnPPri0bU8AmBhmWNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2ZjiqCN; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2ZjiqCN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chao@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfb4J4pccz2xNC
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 22:24:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0515A41089;
	Wed,  2 Dec 2026 11:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DA31F000C1;
	Wed,  2 Dec 2026 11:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210638;
	bh=NjVI2ke+bXvNtZFfYS2LyhKKwy0iTo12zvjzcWjo7iw=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=e2ZjiqCNH8KfJWRtXzzRsZxTmR1ba71lsjKJ1soSSiF/2+NKL2a/F/AZ2Y8QfEhv8
	 9Rzh/zpwIv0mE/m4NlzwNsxv46M8aicPtJPj6DdQCiMlgiSZV1SRqyXn7Tvzl0q1kx
	 K3J3J432o5CGcLGvqRvxrULK8YcGMtK/POFUsda7V5aWBLd/IVbg8FthistknG8oTK
	 CQvGkROniMWgXDpLm7ThbTWXt1ljY4OCKjtldPoEkBQaS3xUaW0De4Uf6qbePofAAg
	 vWyXvcNE2i2bX7jk49JLnXgihqst9I53flBRd1tYc0r+tMBUhoQbyKts/QDN+3gjz9
	 HXEs4JaLE6jhA==
Message-ID: <407b3c89-7dff-4a3a-b2a0-ea6f70c5be5c@kernel.org>
Date: Wed, 2 Dec 2026 19:23:56 +0800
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
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, linux-erofs@lists.ozlabs.org,
 linux-fsdevel@vger.kernel.org, shengyong1@xiaomi.com,
 yangyongpeng@xiaomi.com, qiwenjie@xiaomi.com
Subject: Re: [PATCH] erofs: enable buffered RWF_DONTCACHE reads
To: Wenjie Qi <qwjhust@gmail.com>, xiang@kernel.org
References: <b168501806b41e3f0be15efec4b54b371d8dd4e1.1795059802.git.qiwenjie@xiaomi.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <b168501806b41e3f0be15efec4b54b371d8dd4e1.1795059802.git.qiwenjie@xiaomi.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/19/26 11:52, Wenjie Qi wrote:
> From: Wenjie Qi <qiwenjie@xiaomi.com>
> 
> EROFS uses filemap_read() for buffered reads, including the inode-sharing
> path, which preserves request flags when cloning the kiocb.
> 
> Advertise FOP_DONTCACHE in both file operation tables so preadv2() callers
> can request that newly instantiated file-cache folios be dropped after
> consumption. This is useful for one-pass reads that need not retain data
> in the page cache.
> 
> For compressed reads, retain trailing readmore and propagate dropbehind
> to the single-folio neighbor lookup. Readahead expansion already marks
> new folios through readahead_control. Suppress prefix readmore so it
> cannot refill pages already consumed and evicted. Ordinary readmore is
> unchanged.
> 
> Tested sequential reads of 1-GiB files with 1-MiB requests on NVMe-backed
> LZ4 and Zstd EROFS images in x86-64 QEMU/KVM with two vCPUs and 2 GiB RAM.
> Each reader ran with memory.max=255852544 (244 MiB) and
> memory.swap.max=0. Normal and dontcache ran in ten paired rounds per
> layout, alternating their order and using a fresh guest for each run.
> 
> Results are arithmetic means of ten runs. Memory values average the
> run-level time-weighted memory.current means. Percentage changes are
> relative to normal reads:
> 
>                     MiB/s                  Mean memory, MiB
>  Layout   normal/dontcache  change    normal/dontcache  change
>  LZ4      2513.57/6350.61  +152.65%      169.53/17.39   -89.74%
>  Zstd     2535.57/4066.49   +60.38%      179.01/18.17   -89.85%
> 
> In this test, dontcache reduced average cgroup memory by about 90%,
> left no consumed file pages resident and recorded no memcg reclaim
> scans or steals. Both layouts were faster in all ten pairs. This
> offers a smaller cache footprint for one-pass reads on memory-constrained
> systems.
> 
> Signed-off-by: Wenjie Qi <qiwenjie@xiaomi.com>
> Signed-off-by: Sheng Yong <shengyong1@xiaomi.com>
> Reviewed-by: Yongpeng Yang <yangyongpeng@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,

