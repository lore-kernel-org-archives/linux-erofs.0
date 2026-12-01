Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32942606A31A
	for <linux-erofs@archiver.kernel.org>; Tue,  1 Dec 2026 01:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=Qgj1dYJD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdkG719qNz2y1W;
	Tue, 01 Dec 2026 12:44:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=47.251.158.227
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796089471;
	cv=none; b=JjdSCj3KqN9xC1GqXU5nAna5a5BlH3dGRQj/CYJh+pjapN5qkCBX4jO0JdBAq3um3+KI/LW9RD8P+tNU268Jys0RYpTKpOjHFXWEO3cq2NOMvg2v93aLFws0C9JhGtIyd7ppUPE6AdiBP24RnMWhptfnRlEvGjxQtREmt61I1Aer2wlqugqZQ2Ek4la5iIY0ARoBBsByNygEShu/04wdV4n88hO3Qelgi/F2LosseWKtBiXUFhfZUb41WSNtUCMCpUS3S5zlSaSxSHGMWFsyzF+AfCQQtHtnua30IKavkiRzZomcswE/M68ELP/C+x2Vnom16tywoQqPNh8W/ICo4A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796089471; c=relaxed/relaxed;
	bh=I7TjtEFqvLrUNynLFwqOX5avvwukbcxmae9dOEPBtoA=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=bwVZ4+T45K0eE9tYCIK8eE0gLQwGCIIszpYMmXYV54VkIvX8wNIB4jEuNfQ1nxovZ2LCm55gOWWGqHuQXPyINSErMGki2OlHXcHjO+RC/vWQeEvT+oDBUUcuCYIvJL4KKjvkjdnH3+5Kju8vhbLUVhm1UC4AeMXnmRyfcl1I7cdMd3mizgPZgm+WGuKTtxP4/JPtyf02e5Y0slrts8ZGNeoneaG8hOvOrbNI4GQ6JeGNVg9ZpbAXRWgEFoaKwbQxFG2IMMEMn9CMgSxMbfK7c7REUFRuZ7nrnXxhtxCwa2xB08ZkJjl3BJNqqI1YXal70KNEiCVU75NZ+g1hf4eg/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=Qgj1dYJD; dkim-atps=neutral; spf=pass (client-ip=47.251.158.227; helo=mail-m158227.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=Qgj1dYJD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=47.251.158.227; helo=mail-m158227.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
Received: from mail-m158227.netease.com (mail-m158227.netease.com [47.251.158.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdkG15jxmz2xGg
	for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 12:44:22 +1100 (AEDT)
Received: from [192.168.18.44] (unknown [115.199.251.241])
	by smtp.qiye.163.com (Hmail) with ESMTP id 5696f1065;
	Tue, 1 Dec 2026 09:44:15 +0800 (GMT+08:00)
Message-ID: <919c0e4a-2cc4-4efb-9e7b-81a8c2246239@deepseek.com>
Date: Tue, 1 Dec 2026 09:44:14 +0800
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
Subject: Re: [PATCH v4 10/10] erofs-utils: mkfs: support file deltas in
 manifests
To: Gao Xiang <xiang.gao@docker.com>, linux-erofs@lists.ozlabs.org,
 Yifan Zhao <stopire@gmail.com>
References: <20261126120221.4384-1-xiang.gao@docker.com>
 <20261127040427.99710-1-xiang.gao@docker.com>
 <20261127040427.99710-4-xiang.gao@docker.com>
 <5539e991-43e1-4129-9334-096b97cf67da@deepseek.com>
 <aw3XbPF-yLlSOtKD@XiangdeMacBook-Pro.local>
From: "wy.xu" <sereno.xu@deepseek.com>
In-Reply-To: <aw3XbPF-yLlSOtKD@XiangdeMacBook-Pro.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22f46223903a3kunmfc36088bd21163
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTE4ZVkkaSB9JH0tOT0hMT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSk5VSkJCVUlOSlVJT0pZV1kWGg8SFR0UWUFZT0tIVU
	pLSUJNS0pVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=Qgj1dYJDzU9GHlaxpHZTx2t1xnqAEBsov926iG56DI5/lZaIfID4AraqI6IvaH9YTYwx+YQngPIEMTHPnIxb+JBIQ1E0/YVZvoNfnRfBtjqkn4ORZTYZNKBBqg0urLKwNew00psG0TPC7R+zgW3v309NFQxJSql12puBDr3SxuY=; c=relaxed/relaxed; s=default; d=deepseek.com; v=1;
	bh=I7TjtEFqvLrUNynLFwqOX5avvwukbcxmae9dOEPBtoA=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/12/1 04:07, Gao Xiang 写道:
> On Mon, Nov 30, 2026 at 03:54:46PM +0800, wy.xu wrote:
>> 在 2026/11/27 12:04, Gao Xiang 写道:
>>>    static int erofs_manifest_parse_record(struct erofs_importer *im,
>>> -				 struct erofs_inode *root, char *line)
>>> +		struct erofs_inode *root,
>>> +		char *line)
>>>    {
>>> -	char *fields[2], *token, *path;
>>> -	int i, ret;
>>> +	char *fields[3], *token, *imagepath, *srcpath;
>>> +	unsigned int nr = 0;
>>> +	bool dm_snap = false;
>>> +	int ret;
>>> -	for (i = 0; i < ARRAY_SIZE(fields); ++i) {
>>> -		do {
>>> -			token = strsep(&line, " ");
>>> -		} while (token && !*token);
>>> -		if (!token)
>>> +	while ((token = strsep(&line, " "))) {
>>> +		if (!*token)
>>> +			continue;
>>> +		if (nr == ARRAY_SIZE(fields))
>>>    			return -EINVAL;
>>> -		fields[i] = token;
>>> +		fields[nr++] = token;
>>>    	}
>>> -	while ((token = strsep(&line, " ")))
>>> -		if (*token)
>>> -			return -EINVAL;
>>> +	if (!nr)
>>> +		return -EINVAL;
>>> +	if (!strncmp(fields[0], "DIFF[", 5)) {
>>> +		size_t len = strlen(fields[0]);
>>> -	if (erofs_manifest_decode(fields[0]) || *fields[0] != '/' ||
>>> -	    erofs_manifest_decode(fields[1]))
>>> +		if (len <= 6 || fields[0][len - 1] != ']' || nr != 3)
>>> +			return -EINVAL;
>>> +		fields[0][len - 1] = '\0';
>>> +		if (strcmp(fields[0] + 5, "DM_SNAP"))
>>> +			return -EOPNOTSUPP;
>>> +		dm_snap = true;
>>> +	}
>>> +	if (nr != (dm_snap ? 3 : 2))
>>>    		return -EINVAL;
>>> -	if (asprintf(&path, "%s/%s", im->params->source, fields[1]) < 0)
>>> +	imagepath = fields[dm_snap ? 1 : 0];
>>> +	token = fields[dm_snap ? 2 : 1];
>> Can we get a more meaningful name here instead of "token"?
> Fixed.
>
>>
>>> +	if (erofs_manifest_decode(imagepath) || *imagepath != '/' ||
>>> +	    erofs_manifest_decode(token))
>>> +		return -EINVAL;
>>> +	if (asprintf(&srcpath, "%s/%s", im->params->source, token) < 0)
>>>    		return -ENOMEM;
>>> -	ret = erofs_manifest_load_local(im, root, fields[0], path);
>>> -	free(path);
>>> +	ret = erofs_manifest_load_local(im, root,
>>> +				       imagepath, srcpath, dm_snap);
>>> +	free(srcpath);
>>>    	return ret;
>>>    }
>>> -/* The importer has not taken ownership of the tree on a parse error. */
>>> +/* The importer has not taken ownership of a new tree on a load error. */
>>>    static void erofs_manifest_drop_children(struct erofs_inode *dir)
>>>    {
>>>    	struct erofs_dentry *d, *next;
>>> @@ -253,18 +308,26 @@ static void erofs_manifest_drop_children(struct erofs_inode *dir)
>>>    int erofs_manifest_load(struct erofs_importer *im, FILE *fp)
>>>    {
>>> -	struct erofs_inode *root;
>>> +	struct erofs_inode *root = im->root;
>>> +	bool newroot = !root;
>> It seems that im->root is always non-NULL.
> Fixed.
>
>>
>>> @@ -976,10 +977,14 @@ static int mkfs_parse_sources(int argc, char *argv[], int optind)
>>>    {
>>>    	erofs_os_stat_t st;
>>>    	int err, fd;
>>> -	char *s;
>>> +	char *s, *datadir = NULL;
>>> +	if (manifest_file) {
>>> +		datadir = argv[--argc];
>>> +		if (optind == argc)
>>> +			goto out_datadir;
>>> +	}
>>
>> Can we simplify the logic a bit here? somethig like:
> Could you just submit a follow-up patch to improve this?
> That would be helpful to me.
>

Okay I will do it later.


Thanks,

Wenyuan



