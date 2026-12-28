Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A0C606A31F
	for <linux-erofs@archiver.kernel.org>; Mon, 28 Dec 2026 05:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=M+eKHQZT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyQVk1yKRz2xnS;
	Mon, 28 Dec 2026 16:53:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.224.83.150
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798437198;
	cv=none; b=HekX3ubgEvdxQOPhGSiLF1fsby/2wtNlD111gMrHAlqOSpTMjXLbvo1frc/JT+HLOiewaceeFR8y2IQ0QY7YzdOBJCIsk4cLlkQj3AOKgFSFYgkO1rEWoVKVPBR0rWi5rPXFimjPYDtIRcEcccIrNEUMmV4SO+l2V0njBfiVbByz4yQbWltjMz9UK3ELn6jk7+qUyjU5nYBmq5fAmiKZQDPriJPGsJuRbvoVqucf3QW+55jHL3NJPK65pouimJXxHW9Cgjl+7zjyn3xa9caRsewqyxwu5OX3h/USx3ibFWCpnDtpwFfJFvKSOF5XFO9hAtHwcVy19n6Z3wF7ucDidA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798437198; c=relaxed/relaxed;
	bh=vcyOKOUa1pqEPvftXbW7Aig+HQcco2cPq0A8S6G+Vhw=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type; b=eQMeM0SYvzWJbUzHC47eSGJFN3jTiqRyNYM4S8szy11jPw7k9YnMzH6bDc+F4UNlN9YDZWWgTweCnr3bCR5v3CyDSRn4UVp0pQ3kCNB+qW67iHaQ/AUOAup1fuGszWBwDHTeI549vJwhOm+v0dfiq3FUSB/tkDFMXYWY/6/Igw9ATbOB3TCMJpZPbhcu3KMo2C6yCpN6QShDQKW/HMukvxXzS9k9RzC7A0orR/fPn22rS/XSSePRtTwHJXG7n18iuqFeYCxYn9M+Bg/PuxgrrPIthA5GXfTOYi1yx7hJ9xRN9bCMyNu4v6I6FSPBiarNWI/DHSCItEdwQMq/NroTzw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=M+eKHQZT; dkim-atps=neutral; spf=pass (client-ip=156.224.83.150; helo=mail-m83150.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=M+eKHQZT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=156.224.83.150; helo=mail-m83150.xmail.ntesmail.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 303 seconds by postgrey-1.37 at boromir; Mon, 28 Dec 2026 16:53:15 AEDT
Received: from mail-m83150.xmail.ntesmail.com (mail-m83150.xmail.ntesmail.com [156.224.83.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyQVg2xQwz2xjP
	for <linux-erofs@lists.ozlabs.org>; Mon, 28 Dec 2026 16:53:15 +1100 (AEDT)
Received: from [198.18.0.1] (unknown [220.184.95.35])
	by smtp.qiye.163.com (Hmail) with ESMTP id 726cfdec1;
	Mon, 28 Dec 2026 13:48:06 +0800 (GMT+08:00)
Message-ID: <3e4175b1-6199-4edb-8be2-f179d6c49c36@deepseek.com>
Date: Mon, 28 Dec 2026 13:48:06 +0800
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
From: "wy.xu" <sereno.xu@deepseek.com>
Subject: Re: [PATCH v3 1/3] erofs-utils: rebuild: check LZMA and Zstandard
 decoder limits
To: Lucas Karpinski <lkarpinski@nvidia.com>, linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com
References: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
 <20261215-compressed_inodes-v3-1-5c161302ad6f@nvidia.com>
In-Reply-To: <20261215-compressed_inodes-v3-1-5c161302ad6f@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2bb31194303a3kunm1afe7e0e2cb98e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE8dVh0dT0NDGksaQklDSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUtVSkNPVUJOVUhOWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKTkxJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=M+eKHQZTnE2fikBcsMJfzY2GXgVdHbJ9TWb4qUgfdOuUd8S8+6u6JqTUNSjnzDs3fGf86bmjOA5ijjOGNb/kAYSft767QEe+7o54NY6ZNeNRvWghUD27shEKT+DcFSigIr6LJgIBWPn7fGr3/P3TMS7HCrR9AQzYJ+rylns3PX8=; s=default; c=relaxed/relaxed; d=deepseek.com; v=1;
	bh=vcyOKOUa1pqEPvftXbW7Aig+HQcco2cPq0A8S6G+Vhw=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, 

On 12/16/26 4:34 AM, Lucas Karpinski wrote:
> Keep each image's advertised LZMA dictionary size and Zstandard window
> size in its compression configuration. Reject blob-index references
> when the destination advertises a smaller limit than the source.
>
> On incremental builds, retain the existing limits and reject encoder
> settings that would exceed them.
>
> Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>


AI agent reports this issue seems sensible when reviewing:

1. DEFLATE window size compatibility
Should we also check the DEFLATE window size? Rebuilding an image
created with-zdeflate,dictsize=32768 using -zdeflate,dictsize=4096
succeeds, but the copied compressed data may require a larger window
than advertised by the destination image. 


Thanks


