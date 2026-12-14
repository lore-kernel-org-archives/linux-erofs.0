Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DD8606A321
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JzCMBvTl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpB4c54jKz30FB;
	Tue, 15 Dec 2026 07:05:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c107::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797278736;
	cv=pass; b=jHn6afEi8vuOXvxY1nhf+vgWdphndomqIUBbfUAnj4OE+sLC8e2eAAha6ijsFBPli1ALjQboMzSUVj/XjnOCj3Cc6kRPT7HSu16y8FFNZJPEXSrt2Pr+v2B9c1XjVIeed5969Z4MQg/HzyTNYy5gy0oHcS4O6ikhJnv8CTSY3NvJ+xrPAbEes3EhkTB0tzID6pBPoxEg4iyvCfkgDnhAHS/Rw+EZ1/TcjaJPeasTQoFyevQH1uc7tjLFn4wpeNwkN1MpbfySnKVtUtXa/jjUMlVgLR/cho45C2dYcSEUelff2AfE6Tn8txlDhWiFZpOGuRefe9ZT77L4j2Z8W/7ZrQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797278736; c=relaxed/relaxed;
	bh=YrymVVcIVkYbRXYS+IcpGSbG9Ua6fypgVZ5X0fi3958=;
	h=Message-ID:Date:Subject:To:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=DnzUMzxHYcwBV3Gk5NFhwruDACAwSofWpqOyay8IUCosHJuuYOqygpJokk8g5tbJrm4dOycDttrB+WeoX9y74G0q2CA/05UY2JMDrYf8dsM6NI7be/9ET6dQC+GeHGgTXsjzCYHx8dSVoQfA0KiNzU0ANu6C50QQmxhY8yWyl7m2w2jReALS8hP0TtY09y3IcpvlEgvKAeibsSFz0B/rhV1SEkKdMZW2fGeOaFMwcTpep+6ynqNjj0qqirI6XUQOItIatjUbjORbaw3ieLhowoK6pdmJPkUWy8J4qe3L6Y2A79TCchTBVQNKfr2iXeWgoxwhhUCrQ+xmkl+idE/Pzg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JzCMBvTl; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c107::3; helo=ph0pr06cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JzCMBvTl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c107::3; helo=ph0pr06cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c107::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpB4b62lpz30C9
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 07:05:35 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BeUPxaQdBAZb6vsKnXUQp1LVvARjRoarUpgiZBg640kATNa60HKgn40QPtWImNEInYS8LFfWs/U/169sw30lU5czxIsYBphyZ+Yp000ORyTnRN9Xy4aPLjjCg8q5qrp2WxyKjDxno5MxT9ebrRwWXd59NcZlFlERofgfrYY6Wg/KqiOJ3qwXUOwHbhLjrtJtYqrkJIw9/EJ1VElOTN992JH4FhQTlFcFf8QkkQeBNGgPOzLMF+HMnuuFNRkKej8jri9VfsrQWh/kl6e+PATzmUD+ONBvU2bZnAAinpP3l06Wi82alUjaKzIsyrpODDZ0i+4x6gx/Ak0OSB5wkIE/qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YrymVVcIVkYbRXYS+IcpGSbG9Ua6fypgVZ5X0fi3958=;
 b=bimyZgkp47Nc1++kB5XXrZ/F8nLUGUXNmwDyb3vlX6t5eb1qzW9x8EQEiX3Tty8lIXRr0h07ALWFUWrMDd5CTZXvTLyTpc8N1LZbX4OYfWGOhQqeaE4UfEr5a1qEmFdjReYVK9jcsW4rtIqrir0fnltGEnB0xg5IfSMxGvbZZetscmoQdRgrIFLi9tWQkGanGNiIFVqOmr8d6kAbfP1YMnTMqnvNNQTeuoqRmKh+1kCQwCgyZz1Suhg7l7GYXDsBISTspRUXfPJdp8H+J2ivB5QwNxO/LjBhFGWPYqK/QwlMB/gMf7YEEnnIoJGD/0dDJwr0eNkt8Di54g1E8xP7Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YrymVVcIVkYbRXYS+IcpGSbG9Ua6fypgVZ5X0fi3958=;
 b=JzCMBvTlYNFDwJVFI+1MOiAogvC988UiCHt2jP2/YHZbGYpNafZZiQQScqYNCanf+ZN+axO9EdS7AYMBUh+kl92WxY+Rx3eP+v7V08lpXm78ILN46mNIHvznTfKgL4L+hDvI99oFLHGXFzGYcuyVh9R5TMrvosbJFxDikjIeGTQaWPab/yjgL06oXAa4mA0BmqRFp3F6zUwpF84vcaSgDAdFniEXv/7Yo8Hmg81ZRgJL963xezQlBW9huxjoUa6T+c2CB/FGB8tc5U7oZMihAJKIhSuj4rR2x2SkbpefkovAJLUxzLt1NLHI8DlVBB3idY3ar0bvhM/t2jhv7Ifo6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by CH8PR12MB9742.namprd12.prod.outlook.com
 (2603:10b6:610:27a::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 20:05:17 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:05:17 +0000
Message-ID: <5f3bf9d4-4064-4e2f-8d5f-cfd59410a57d@nvidia.com>
Date: Mon, 14 Dec 2026 15:05:15 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] erofs-utils: rebuild: extract compressed extent
 loading
To: linux-erofs@lists.ozlabs.org, jcalmels@nvidia.com
References: <20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com>
 <20261207-compressed_inodes-v2-1-3436e8591f3c@nvidia.com>
 <ax5r0G6pSVOMQSZx@XiangdeMacBook-Pro.local>
Content-Language: en-CA
From: Lucas Karpinski <lkarpinski@nvidia.com>
In-Reply-To: <ax5r0G6pSVOMQSZx@XiangdeMacBook-Pro.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0272.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::7) To PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR12MB999112:EE_|CH8PR12MB9742:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a8e2bb2-425a-4e4b-72cc-08df5a1d92c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026130827099003|261026135527099003|261022075727099003|261026140227099003|261022115727099003|261021133027099003|261022105027099003|261022113327099003|261021123027099003|261026121527099003|261021130227099003|261021121427099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TUWE96HmmlZN5H6Fp9GHnkfQxd1lr0TajgOdYsHzX8IfJp+AjhC1/niqLmB/6AgPJSXE44muZvuKwSivwciyJV7rfikmxfTobyn3PBImbtulkOKG6La1B053jrtYIHwIjZkQ7EES2nhiRSheeAWX+ubXtL8aiEe928OKjOLzkfk+ap1qQ7PnVNVCNTNwIVB5lRO5/17FqXgGVY3ptvP6WWwzR7W4ggWcFPIQd9OtfeR1hQdLqmGAtKNXEpI8TJ9zvcZUYcNSMXl1OnRU8rc8QIj2QFJJ7cMk+2zWE7D7RzWK7etnmKSIE2oT4Lc/x+Kn0wisavXhppcJBHL9Vb3ekaP4wa+T8H9nvsmwzEXA3GCZJMpaPfG301Xm3k1nuKEP6n3Bz+IrEqM+XL4cP5BH2kxewDXp3JCIWfWmKmt0+Vx7APyCIrEdqL5PxdGf7V54p81Qp2wKhfGQcqHx+kDyN2VCcGm/VpeEse2yBDsTj3iI7nZnJ98om6JVz3KJeZ04q0bQBfyqY93tZi3D/dPfaWPj6WMoigrKsLoOs+MWqCiHQR7dTZcTeY46s/KyS5QRlNidNNFKkR+ETfgXW3Zhl5rOs7JaqD9pTObfxGpyIAg9Mm1X92nykkUOyQfWJNOOw1g8AvyFKwf6CBgLDWhk7yHq5AWmv/Ha8oIgoO9XodA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026130827099003)(261026135527099003)(261022075727099003)(261026140227099003)(261022115727099003)(261021133027099003)(261022105027099003)(261022113327099003)(261021123027099003)(261026121527099003)(261021130227099003)(261021121427099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TGR5cE9TSkN2RW9sVTdhU2NYS1NNWVV0ZlRzNk1hdkR0ejJpenp2K0trVWRt?=
 =?utf-8?B?MEU1eEVTdVVUQ1JTM2hZRVFpN1gxK0RXQUNaTUpFd21obmJ2REJJd3FOczAr?=
 =?utf-8?B?VGJJTVp2NENMcU5JWW9FTTFWVDYxcVlpZ0xmaXFSOWxXZi9ENFhQY1BiRFVW?=
 =?utf-8?B?NXRZZ3I2NXNQMUxZTVlnMWtQVE5MU2hPbHYrTjdNdkNyOStMNkhKYzFrRjZx?=
 =?utf-8?B?cmZUT1hHMlM5aTUraGp1bkgzU1NaelZvWisydFZINmVKZ2w3d1QvVHFtZTk0?=
 =?utf-8?B?dzRrVnBVK2lIaUhLbE9kUXdHZTkvUlVCV3hDdDFHdmJ3Rk8vdmU5LzRrRjFz?=
 =?utf-8?B?S1BDNndxRUl6SWN1YWhwQUV0V05Vc1pmRUNXZ29jSStQUkFTNzVxUEdyaGpj?=
 =?utf-8?B?ZDFNTitUQU9IWVZ2T2JFcW0yZHBLZnBvYm04bmh2ckdSbTB0SkNHQnR3LzNm?=
 =?utf-8?B?Rmg1N3hxTnd5NUk0YXJnMDY2Vy9YZXVRRFhCa2ovOUVuc1N5RVBRT20zVTFj?=
 =?utf-8?B?bmV5ZjdHTjFySGs3NjBrMnErZzUxaTIxdzdFU2dJSmxvT0l1N0I1ZExEQ1NB?=
 =?utf-8?B?WGxLdmwyOU15NUJITThqUWtkZFQreTBveFI4YUxTUnpIOHZBRzlqRnd3cFI4?=
 =?utf-8?B?SWFmR3BBeDRuWUNOZHVtTUFTTjd2MC93MHh2Qm03ZjJvMnFrWlB1UXVYYjVh?=
 =?utf-8?B?Wm45UWVDQUt0RmxwS3VOdlFEVmczZnlnRFdtSmZTeGd2em5wcHZJeHMyRHc5?=
 =?utf-8?B?ZXZBbFFqRzBvZTIvck1BRERNWWlCU3l2VlZCUnlyWm83dFlUdmRWQk9Nb0tR?=
 =?utf-8?B?VThiZklHaXg1WkNJSzZVMzlHL1ZSaGJRZjhjRWNoR245QjRMNjhHNTUxTlpQ?=
 =?utf-8?B?L3c1MnZYRTNJMGZOQWNoTXNDeGduTGo0aEh4OExNWjArVFRySkFuaS94bnls?=
 =?utf-8?B?VFhkTW55cGhHdmxNRU1rdmNKY2h5Q0tVUjFTc3RIRWhNR0w0Z0hjMmliZVZm?=
 =?utf-8?B?MlQwQlBPejhBdmFCeVd1L2kyd3NwWWowbE5VeTVUcFJ3NVRhYW12QnFacEQ0?=
 =?utf-8?B?MmdxblRnUnpGNnJCWTRrQk8vblRaRzRSYVlZMDN3SThlVHlIa0s0czZHL2Za?=
 =?utf-8?B?NTlOcVhITVlUV3prQlFVRlNlZmxYOUY0SEY3NzhuQVBMWHF5YXk5Wmd2YjE3?=
 =?utf-8?B?d2tibmt5YThPa0QrTzlwVCtsaVQzZ3JoZkJacHdtZy9xMmNqNWdXbENaTzRm?=
 =?utf-8?B?Y0NMUDdHbnAwZkVGamJRYnk2cFl1ZkwwSG44ZW0zTXh5L0h6SHREQStnUmUx?=
 =?utf-8?B?V3RKbjM0WlczZWZacHdDZ1VOUmJRN1lwcW9XOTJFeWxrRVVvenI5VHJyWVh5?=
 =?utf-8?B?dDl3RjRqS2xZRjZodUFCQURDK0x1YVV6cGdjQmJZbzFoY3Z6V0wwbXBsNWZn?=
 =?utf-8?B?dGlHbGxaMGFVTEZLM2p1aFpnSkNyenpSNFlnWVM3ZWYrOG1ONTVlRjh0TmZN?=
 =?utf-8?B?NkMrU2FOZEU0Y1pQS0N2MUlXMTFmVGx4OWRjNzFtRGd3S2xjVjVTaS9ibkdK?=
 =?utf-8?B?WlpDOHdXZzcxMWUraHNmKzV1VjRCL0dWN0VkNFYzYUVYWjZrY0ZMWGRQbFZt?=
 =?utf-8?B?ODZ4eGpTSVE3Rjh1eHBFbkdac0lsSTVOQkY4akRjMnhZSXBwZU9EcVowUFJU?=
 =?utf-8?B?cXdwYiszSmJkekNVVzJ2czZIQmV3SEdXZ2JROUtRS0hGODcrV1pCdlM2TEg0?=
 =?utf-8?B?UVRiSVEwVXJLKzZHeTkxVEsvdnFWb2l0VEtSREpvWTVpZ2F6RnlRTVNDdUd4?=
 =?utf-8?B?YmFNVWN4YkxveWlqWFE5M1dwdzd0Nmc0S1ZQWWF6cmZPbFg1RHNabXJxeVN0?=
 =?utf-8?B?VGI3ZmxLVG9xTzV2aEU3d3NmclNEV2dTc0xFUUhFeVY5ZEpONTl1bWtwY3hl?=
 =?utf-8?B?OVBlclg0QVBYNEhZNlFzYjFIZ3o4ajRQV0RKeWxsakEwUXBaUlpDUEJHRkUw?=
 =?utf-8?B?K1FKQzhNUDlMVDArMkZyTWVDRXh2dEVFcWJ2Rlp5bkZsaEZWalB0bC9nVE8z?=
 =?utf-8?B?K05uWUdUaUhxQm1acGcySHpDdlIrNVVKR3h2akplUThRM2FIMVBDR1Q5cDRS?=
 =?utf-8?B?MDV2WEEwdnl4Q05ETnlocmJZTHVtNktPTGJjMWtadkYxZkEzWG1tOXlCZVpn?=
 =?utf-8?B?b3NxMDRpNEFETDBNVnRvVkxhUnExUkc3ODlWV0VuWFdkNVczcklPd3IyN2dl?=
 =?utf-8?B?NDEzeXRDdVE5YkFKaHdNY1Q2Vi9tTXdVdDFZdm9RZ3A5ZFcrLzUxMmdHdjlM?=
 =?utf-8?B?RU9DNW9vTTFyMXJ3UnF5TTdELzd0Q1Zkbm5DeTVZOS9reVBsRU9DZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a8e2bb2-425a-4e4b-72cc-08df5a1d92c8
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:05:17.5641
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VT/s9IcmVAg7VoIacLlZmy7Qg0VRmsiIvVq/pxZpwe3Ob/mwNCSeuvcDfBxl9+/IBSmBeXjGTIPzX7damlkrMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9742
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gao,

On 2026-12-13 4:56 a.m., Gao Xiang wrote:
> Hi Lucas,
> 
> On Mon, Dec 07, 2026 at 02:07:31PM -0500, Lucas Karpinski wrote:
>> Separate source extent discovery from external-device mapping and
>> metadata layout. As well as make extent-list ownership explicit for
>> callers.
>>
>> Assisted-by: ChatGPT:gpt-6.1-sol
>> Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
>> ---
>>  lib/compress.c | 103 +++++++++++++++++++++++++++++++++++++--------------------
>>  1 file changed, 68 insertions(+), 35 deletions(-)
>>
>> diff --git a/lib/compress.c b/lib/compress.c
>> index 49dd191..00362db 100644
>> --- a/lib/compress.c
>> +++ b/lib/compress.c
>> @@ -2502,20 +2502,17 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
>>  	return 0;
>>  }
>>  
>> -int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>> -				  struct erofs_inode *inode)
>> +static int z_erofs_rebuild_load_extents(struct erofs_sb_info *dst_sbi,
>> +		struct erofs_inode *inode, struct list_head *extents,
>> +		bool force_omit_fsmeta)
> 
> Sorry for late reply.
> 
> I'd rather to hope "struct erofs_rebuild_params *" is used for the
> future rebuild changes.
>
No worries at all and I will update it.
>>  {
>> -	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
> 
> ...
> 
>>  
>>  		if (map.m_flags & __EROFS_MAP_FRAGMENT) {
>> -			DBG_BUGON(!(inode->z_advise &
>> -					Z_EROFS_ADVISE_FRAGMENT_PCLUSTER));
> 
ACK.
> Could you not change this DBG_BUGON() if it doesn't impact any?
> 
>> +			erofs_err("fragment-backed files are not supported in rebuilds: %s",
>> +				  inode->i_srcpath);
>>  			err = -EOPNOTSUPP;
>>  			goto err_free_ei;
>> -//			inode->fragment_size = map.m_llen;
>> -//			DBG_BUGON(inode->fragmentoff != map.m_pa);
> 
> And here.
> 
Okay, I'll leave them there, but these are hidden behind the goto
statement. I could move them up if needed.

>>  		} else if (map.m_flags & EROFS_MAP_META) {
>>  			DBG_BUGON(inode->idata_size != map.m_plen);
>>  			inode->idata = malloc(inode->idata_size);
>> @@ -2577,8 +2572,8 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>>  			ei->e = (struct z_erofs_inmem_extent) {
>>  				.length = map.m_llen,
>>  				.plen = erofs_blksiz(sbi),
>> -				.pstart = (pend != EROFS_NULL_ADDR ? pend : 0),
>> -				.device_id = device_id < 0 ? 0 : device_id,
>> +				.pstart = 0,
>> +				.device_id = 0,
>>  				.raw = raw,
>>  				.inlined = true,
>>  			};
>> @@ -2591,16 +2586,11 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>>  				.length = map.m_llen,
>>  				.plen = map.m_plen,
>>  				.pstart = mdev.m_pa,
>> -				.device_id = sbi->dev + mdev.m_deviceid - params->force_omit_fsmeta,
>> +				.device_id = mdev.m_deviceid,
>>  				.partial = map.m_flags & EROFS_MAP_PARTIAL_REF,
>>  				.raw = raw,
>>  				.inlined = false,
>>  			};
>> -			if (pend != EROFS_NULL_ADDR && (pend != ei->e.pstart ||
>> -						device_id != ei->e.device_id))
>> -				consecutive = false;
>> -			pend = ei->e.pstart + ei->e.plen;
>> -			device_id = ei->e.device_id;
>>  		}
>>  
>>  		if (!raw) {
>> @@ -2611,23 +2601,66 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>>  			}
>>  		}
>>  		init_list_head(&ei->list);
>> -		list_add_tail(&ei->list, &extents);
>> +		list_add_tail(&ei->list, extents);
>>  		map.m_la += map.m_llen;
>>  	}
>> -	inode->z_lclusterbits = sbi->blkszbits;
>> -	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
>> -	if (err)
>> -		goto err_out;
>> -	return 0;
>> +	err = 0;
>> +	goto out;
>>  
>>  err_free_ei:
>>  	free(ei);
>> -err_out:
>> -	free(inode->idata);
>> -	inode->idata = NULL;
>> -	list_for_each_entry_safe(ei, n, &extents, list) {
>> +out:
>> +	erofs_put_metabuf(&map.buf);
>> +	return err;
>> +}
>> +
>> +static void z_erofs_rebuild_free_extents(struct list_head *extents)
>> +{
>> +	struct z_erofs_extent_item *ei, *n;
>> +
>> +	list_for_each_entry_safe(ei, n, extents, list) {
>>  		list_del(&ei->list);
>>  		free(ei);
>>  	}
>> +}
>> +
>> +int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
>> +				  struct erofs_inode *inode)
>> +{
>> +	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
>> +	struct z_erofs_extent_item *ei;
>> +	erofs_off_t pend = EROFS_NULL_ADDR;
>> +	bool consecutive = true;
>> +	LIST_HEAD(extents);
>> +	int err, device_id = -1;
>> +
>> +	err = z_erofs_rebuild_load_extents(dst_sbi, inode, &extents,
>> +					  params->force_omit_fsmeta);
>> +	if (err)
>> +		goto out;
>> +
>> +	/* Translate source mappings into references to the external image. */
>> +	list_for_each_entry(ei, &extents, list) {
> 
> 
> I hope there can be another way so &extent won't be traversed twice.
> 
ACK, can move it to z_erofs_rebuild_load_extents.
> Thanks,
> Gao Xiang

Thanks,
Lucas

