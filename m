Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49755606A31D
	for <linux-erofs@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YrlQONxW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpphY08PRz3c01;
	Wed, 16 Dec 2026 07:35:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c110::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797366924;
	cv=pass; b=F5R+RftTkm+zBGM6P4f0o/uwDpbcTCzxl6cWPOAkSPIV9oSSK+/QRY4sx/GEhG0Jf2ALOzWtiEhDM/sRyrZYsDFDE0sq2fRoZHxos4ClwDhLWFB2Q5eWmNleLfP2OV1dFURDmi77wAYjUSwIpFoJfPXwO6N+nRZxL+Ihg6CUd2YfR6ocYwZ5tD+Z5Falu17p9kSsz3JO2hlcPGPFnBeNuUNSCMlE543OBTYqCTEekFhhNh/BWppE2QF4B3C9OKjTbTwpR/SfNHC36c/Y+VwmjEhh4K6CBCDjtJpPoa7h+kyC9hkjdL+gEsjNWkQ5bdKRkRdntNaJdvt79UDLnflrxg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797366924; c=relaxed/relaxed;
	bh=hOYyibkyVy8M8uX1Ts+Wc/N08EKT1DchdVeXdZDwdm0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=g4W+zDJsh+xQ0e+09glDpxT8U3xwNRX43MPU8LTgAQWs5RMIEEcxABUcaPwev17f6oL/1yDgVaie0sIdTA2uv0wXQpcG/Wsnc3P3V2QONu2oLJNXc3mm7VUxJ+pPjx4kikJ4HbI2Eg2EPc7J7qXU9W+fAVuDm9olOGyokkMfkW4ANGcP2AurG/QjU4gJStiJ5bby4JZ1wzjymWWSPooDqVkUb8w8v3ZQwUk7YuHU37/+WYL59VXHqo/H6g8ySslUYDQ6FvG8O51aHfobTH/4/6HsrAGceyo45XqoSiVSlnxth7Pdm6N76BRalWu3mg3p8DHKONspMQ5k3egc761AXw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YrlQONxW; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c110::1; helo=bn1pr04cu002.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YrlQONxW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c110::1; helo=bn1pr04cu002.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c110::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpphV3c5dz30VQ
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 07:35:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k2MUvDI3Hu1VhHBIj+2Zm6CBo3+56qYv7OCKJIkhAJbUDnqfRbD1GAatxOwjrkHnhBd6n6FxUZJUlvySr+ab/ygAPbEaxcezRsX7OzagYoUWNUJ2tRfgmHDzKn2GPFoYTytPrV4XKBI5htaZMJNju1ihwdIez6+CleMtSZLPJ0OysSCKl6ujemBswUla17KQXrJw40qD+LGGKArSPNrmROQe7kGGRWx0fR8+lcjxctDjzI/S8KuRtUQIJDucJHyH4+OhjCCrp2O3DiQEJVUH20YyCpl6cfXzvQh4bdzRZcCSby5tr3bz8bG9uDS+SLY0TdWrNTTjF7W3DuU1ckcSSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hOYyibkyVy8M8uX1Ts+Wc/N08EKT1DchdVeXdZDwdm0=;
 b=UELwA6K0ePC1YNkA0OalD6+gUYPWyT8kOpDVSejYveSKTuPZXcqCKKoE8QzNWddvSS1AmhrGZ01Kbh8zVY3jCD0+7fC2R0Qbl3f3bUkj6CiVFOdOJMRVbD2DFb3j7md4DN+w0fO2Cq9hN+PMxLA2bqFIAa1kFRBRwLAftcuq8MIEzbZPJSMBaJ6dcGoMnTUL2lvM0ogXA7JSsZugQBcauxY4Ma5tGamSwi7xOllfIKb/SKgQXuoCQtzlS5yCfXUQ7XbKroNeBN0r6tYAyPoAS2G6BRHcdS7aX8ufYWk4LKuvaoXGzc6LvF6VKjp1+FmFzPdhVmhqtb/4eSZ9PsUt5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hOYyibkyVy8M8uX1Ts+Wc/N08EKT1DchdVeXdZDwdm0=;
 b=YrlQONxW9rIJeUScA8Iv4eC889tJT9BcvU/3PRGBUNCfw6xRS6OkZ9iuAjSFpYsfnXlAhP9a8AqJ5TTRzQldk+XT6FZY3NXyPKBzNSwo+574zGS6WPnGtKMyeyoA7h/O3G6St9o9Najszy4Co7+Oztbougo2WTo0SvvGv6up5wkFVaoVWVuD3mPYfkbdowFdU24IbMWimIYZDOF2U+64cKfkRM9cSdUxW734CymPKZkW175j2ltIG5nGLk/lrPxcFD7yEIXwCsn2KowmqrsiSrnkDbvJt2XMi15WtLH7wF6XdbWEdhMMemR/iRpTX0B9a9QnJSDvkrbiVDGy5gv2yA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by CH0PR12MB8462.namprd12.prod.outlook.com
 (2603:10b6:610:190::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 20:35:01 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 20:35:01 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v3 3/3] erofs-utils: rebuild: copy compressed file data in full-data mode
Date: Tue, 15 Dec 2026 15:34:30 -0500
Message-ID: <20261215-compressed_inodes-v3-3-5c161302ad6f@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
References: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0215.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::10) To PH0PR12MB999112.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB999112:EE_|CH0PR12MB8462:EE_
X-MS-Office365-Filtering-Correlation-Id: e4a71d26-69cf-461c-0f6c-08df5aeae4c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022115727099003|261022105027099003|261022113327099003|261022075727099003|261021121427099003|261021135927099003|261021133027099003|261021123027099003|261026121527099003|261026130827099003|261026135527099003|261026140227099003|261021130227099003|261009223027099003|261028144727099003|261102123227099003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	VRkVHGOBqqcfvNe0mjJBxTmu00tg6n7XgWLiHyi7Ez8QGwwe2W38U6TymIk30aC6olbSyfRXLujO1az5+fd4DuYG/vJNa4qw3lXIGgsgrT7a5zRXVlpaPdtZiWVhmEgF/k1Q0ra8Fd0X9KvkHKkbnfPLw4zVhL92Kq42K7domaYb+4oAUpTybE85pGnqDSFPcbUp/2evzyO+l4/DJTxeOCalLU4XRN0KZ+S3Gm+w3+irCIeRZ9rv03A16W8DvhELH68nz54NnwsS66XCSKdkFVST7K9njf61vJrsSGwQ9D3F/oI+bgk2Ej+VMeMEgIXU2ZuQ6cIECozzWdFRjp7oOwxvIWeIIQgL7ccwUVIsQMWEr1cyG19LmKiU7NFLs4dZ0Dk82rr2UxKM/yqQGU4S3RdWqnvCQbv4bqKhvoshkayZ1v4PJq7mbXytLKNEAK8PUG1ZJvxABBATrKWYNTWej+sl/PU6Vp2dkYao5vnRNZU16+0bqOgZDTrwDk+IMIqtpcTfBloPQ7KolS3e05heOi1ybXhodST0K+SX27q0iH5pBRdnv7g5V4cDQD1zaTqDzf+1uM9oSPl7nPg2evORfsmtrfhw0doGC4gek//sqsSaaJgJqZzNh1IYD5T+yE5A8CXg4JL4qnqDWEMgweSPEF9UD6/pw/b221nruwwHELI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021123027099003)(261026121527099003)(261026130827099003)(261026135527099003)(261026140227099003)(261021130227099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Sy96YzZ0aGUrWHd1R0xIMHlmV2JZMEZocFRaSUZvb2tBWjRLdjZtVWJnZFpz?=
 =?utf-8?B?cmVkcmpjOGV6Z0hMcm9tcmtYOEVFZVduVmtGRk5uY2ptTWhGRFlVKzk0SjZM?=
 =?utf-8?B?dGtKRUdtb05STGpEM2lMcVFzRzlIQlBJenRWRHZadyswQ2p0eUtlaFYyZXor?=
 =?utf-8?B?NFRrTHNoNXQxMEh3K2Q0bktVYUl5OEpGSzRPN291S003MjdDaXRQRkNzNzZT?=
 =?utf-8?B?Vk45dXo1bGFVNWJqbTU2T1drT1U2YXh1aWdBYlF3S1JCWnAzaGVreDFTaG9U?=
 =?utf-8?B?R3N1Ym90eXh1ZWhva1VVZmlXNkpUL3RmTUdvVkI2SzF0Rk84R0pERUpPTXVa?=
 =?utf-8?B?SzRBdFlYZDAzT3RxTVd0VmFFaTRpY2ZPZVBxc3JHemJBaGE2dnNZWVA3bkZT?=
 =?utf-8?B?UmF1d1V1MXM4ZmRFUWpSdXo0ZDNuRDI5eEZ0d2V2WEJvZjM0WnpCN1FMWG00?=
 =?utf-8?B?QVErRWhhaUV0ZDhXNC9jc2c1SWdTeFoxL3hzbW5GVGtkdW5VeE1nOEpWTHhP?=
 =?utf-8?B?QUN3eTZlYm9qcGhFMEJrK1VhS21NZFdIejB5cU1zQTFhT1F2bmc4VUIvYnNx?=
 =?utf-8?B?VDFMRVpZVmxYLy9QOTZFc1lMaFBFMDdzSElUV3l1UXdMNmJxdHp2eXNTRi9j?=
 =?utf-8?B?eUVTRkszMXYweGhLbzMyckJIb2ZuUTViU0hGUTJ2aUlNSlUvT2o0VkI0eXRY?=
 =?utf-8?B?VEp0a1p3c2VqdXhPWHU0dS9ySnlmQWNPVEgyUmEwTmxoelk5VzlnZW9yMGZB?=
 =?utf-8?B?cHdSK1hDS2FXZExXZ2o3YjhPV1U3VnlRcVB4c3dsZmtOUzdrdlFjMGwwYVND?=
 =?utf-8?B?L1puQmdFS2Jsa1E4S1d6c3YweS9EaEcvSXhxRnhiV1hkVDl1UWZSdlhRUnpH?=
 =?utf-8?B?MXc4RGR1dHNtTTMvZVNQajJmcEw5dlBQb3RFTnhMNjVTWWErNDVLVlhSV2Vw?=
 =?utf-8?B?blNtUkdlYjJDVHZIWFpIdGRnZElKOXJaM3ZVb21hZHNDMFEycUx1SnN1VnB3?=
 =?utf-8?B?eHpRczRwcGlVSzV5aVo1WXJqZ3JTYk9Gc0pMR09PdmJtbnJiMFVuTTJGeVNp?=
 =?utf-8?B?c3J2aXFCOXg4LzlrSjh3M1BsTWxEMTRsN3lCTXJVNGN2bjFLSlVBZGJ4YlNh?=
 =?utf-8?B?TWpsS2lRak5CMW15Unp5c3FPZ3FKdlM5SXdLTnB1cmI4cjJzUlBuRHY3TGNF?=
 =?utf-8?B?NXBncTVpdW1TOHYvZFZVdU5XWTIwQlRCY09mbG4vMHlsR2pnNktKMThGL1Bt?=
 =?utf-8?B?b2paZjFYd0xUYmMvakV0NEFXa0VWcXFRZHUwNjdvdkNzWml0endNYUlXSUIr?=
 =?utf-8?B?ME4vNFBkYndoQkJ1M1hmVWFFd3FpazRnNXRCcjhPZm1HK01NbVJSNlRIKzJz?=
 =?utf-8?B?c0E4bFVVM2YyNFpsbWw4V0hxM2lzQTUrU3FpZUowT0xCYndSd2FTdVNmWEFr?=
 =?utf-8?B?aDcxYitmQThHQ1ZzUlQ5N0ZZMk94NVd4TUFxa29zSVBMN3pOMkxZeGoxRUly?=
 =?utf-8?B?K3RiTHdMMHRkNFRmNkRVaEZ3d3hXZy80K0lCOURkRDdNZC9DRE9CREUxOGJa?=
 =?utf-8?B?WG5udzhsaWkwbVQ4cXZCVjFKbS92eUdWcERCVVNGWjQ0aUMrYUVadFlKZ1ZR?=
 =?utf-8?B?YzQvaEdnQi9FVkRUdnV3TU1HNzExb0NUcXhnVlloblhuMEg3VGZlTWx6Sk9B?=
 =?utf-8?B?TFlsWHdJMVlGZXkrZkFjcm9rRjNvTWg0SnRHM2YydVpDY21ZTGJrNktVcUx0?=
 =?utf-8?B?STdmVldOSmd3N2VoQ21KM1hzQllxY2xZTFVyNGF3dWhVYUVyVGJOWmVWYkl1?=
 =?utf-8?B?b1AzeG5uR2NSSi9PNTlqY0dNdjJSNWVrSzAyQTR4alpZVVhlOFpZZWdSQm1w?=
 =?utf-8?B?a3hkQ3kxN0MxQmpPUGg0bytJdzBwMkRXUWJxOG9leWNNT1hxSGsyckw0OE9R?=
 =?utf-8?B?czFheU5tTHE5cURNZGR3ejZ3dG9GN2IyRVNyL1R4TSswZ2hXN1VDM0dTbWlC?=
 =?utf-8?B?M3Y5aDZPN3gvdXVJejU2SmNrRjA3SEpMUWpuVGh3MEp3aHQ2VnpBeXZyY1Ex?=
 =?utf-8?B?V3lWakVlZ3dTVWM0QmFqTk5mNGFzK291NjdpRG9GdWg5eWxFM1VQcmFBZXNW?=
 =?utf-8?B?ZHMxOFFnZFE1cDBaVGhzN0dCekV3L0RjTytwRHhZRGxpdDMzd3RINWZCNEY1?=
 =?utf-8?B?MjNqL1dDRnlFczFLdkF2OTVlMk50TUhJKzVSTjZTZ2tGaXNUWTMydCtuMCth?=
 =?utf-8?B?ZVVpbC8zM1FRUUFNQkpjeWg4YWNnVkZDeHk5RVBlU0c2M2VMZU85clBwam5L?=
 =?utf-8?B?MndEYnhidisyVGJ1U2cwUDlWZzc1VzlTVGV5QVIzbVZKeGdDUEp1dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4a71d26-69cf-461c-0f6c-08df5aeae4c1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:35:01.8036
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 674s7wHH8cvAkBWj3h4GnL7TLCQC4/eImftyeoPWUWPWWJ9GLYWUVpQQtp7ppvYjmntTtxN75zd/syeoQCztrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8462
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reuse the compressed extent loader to determine how much space to
allocate in the destination image. Copy the stored data as-is and
build the destination indexes using the new block addresses.

Check that each LZ4 pcluster fits within the destination's advertised
limit. Full-data rebuilds still reject fragment-backed files and the
newer encoded extent layout, which can describe unaligned data.

Assisted-by: ChatGPT:gpt-6.1-sol
Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
 lib/compress.c   | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++-----
 lib/rebuild.c    |  22 ++++--------
 man/mkfs.erofs.1 |   5 +++
 3 files changed, 105 insertions(+), 25 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index fa7d67a..3480a3a 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2272,7 +2272,7 @@ static int z_erofs_build_compr_cfgs(struct erofs_importer *im,
 			.lz4 = {
 				.max_distance =
 					cpu_to_le16(sbi->lz4.max_distance),
-				.max_pclusterblks = im->params->pclusterblks_max,
+				.max_pclusterblks = cpu_to_le16(sbi->lz4.max_pclusterblks),
 			}
 		};
 
@@ -2434,6 +2434,7 @@ int z_erofs_compress_init(struct erofs_importer *im)
 		}
 	} else {
 		sbi->available_compr_algs = available_compr_algs;
+		sbi->lz4.max_pclusterblks = params->pclusterblks_max;
 		sbi->lzma.dict_size = max_dict_size[Z_EROFS_COMPRESSION_LZMA];
 		sbi->zstd.window_size = max_dict_size[Z_EROFS_COMPRESSION_ZSTD];
 
@@ -2509,9 +2510,55 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
 	return 0;
 }
 
+static int z_erofs_rebuild_copy_data(struct erofs_sb_info *dst,
+		struct erofs_inode *inode, struct list_head *extents,
+		erofs_off_t total)
+{
+	struct erofs_sb_info *src = inode->sbi;
+	struct erofs_buffer_head *bh = NULL;
+	struct z_erofs_extent_item *ei;
+	erofs_off_t pos = 0;
+	unsigned int bs = erofs_blksiz(dst);
+	int err = 0;
+
+	if (total) {
+		bh = erofs_balloc(dst->bmgr, DATA, total, 0);
+		if (IS_ERR(bh))
+			return PTR_ERR(bh);
+		erofs_mapbh(NULL, bh->block);
+		pos = erofs_btell(bh, false);
+	}
+
+	list_for_each_entry(ei, extents, list) {
+		unsigned int off, len = ei->e.inlined ? 0 : ei->e.plen;
+
+		for (off = 0; off < len; off += bs) {
+			char buf[EROFS_MAX_BLOCK_SIZE];
+
+			err = erofs_dev_read(src, ei->e.device_id, buf,
+					     ei->e.pstart + off, bs);
+			if (err)
+				goto out;
+			err = erofs_dev_write(dst, 0, buf, pos + off, bs);
+			if (err)
+				goto out;
+		}
+		ei->e.pstart = pos;
+		ei->e.device_id = 0;
+		pos += len;
+	}
+	inode->u.i_blocks = erofs_blknr(dst, total);
+	erofs_dbg("copied compressed data for %s (%llu bytes)",
+		  inode->i_srcpath, total | 0ULL);
+out:
+	if (bh)
+		erofs_bdrop(bh, !!err);
+	return err;
+}
+
 static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
 		struct erofs_inode *inode, struct list_head *extents,
-		bool *consecutive)
+		bool *consecutive, erofs_off_t *total)
 {
 	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
 	struct erofs_sb_info *sbi = inode->sbi;
@@ -2521,6 +2568,7 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
 	};
 	struct z_erofs_extent_item *ei;
 	erofs_off_t pend = EROFS_NULL_ADDR;
+	bool full = params->datamode == EROFS_REBUILD_DATA_FULL;
 	int err, device_id = -1;
 
 	if (sbi->blkszbits != dst_sbi->blkszbits) {
@@ -2537,6 +2585,15 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
 		if (err)
 			goto out;
 
+		/* Encoded extents may start or end within a block. */
+		if (full && inode->datalayout == EROFS_INODE_COMPRESSED_FULL &&
+		    (inode->z_advise & Z_EROFS_ADVISE_EXTENTS)) {
+			erofs_err("%s: encoded extents are unsupported in full-data rebuilds",
+				  inode->i_srcpath);
+			err = -EOPNOTSUPP;
+			goto out;
+		}
+
 		mdev = (struct erofs_map_dev) {
 			.m_deviceid = map.m_deviceid,
 			.m_pa = map.m_pa,
@@ -2545,7 +2602,8 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
 		if (err)
 			goto out;
 
-		if (params->force_omit_fsmeta && (map.m_flags & EROFS_MAP_MAPPED) &&
+		if (!full && params->force_omit_fsmeta &&
+		    (map.m_flags & EROFS_MAP_MAPPED) &&
 		    !(map.m_flags & (EROFS_MAP_META | __EROFS_MAP_FRAGMENT)) &&
 		    !mdev.m_deviceid) {
 			erofs_err("%s: file data refers to the source primary device",
@@ -2607,12 +2665,20 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
 				.raw = raw,
 				.inlined = false,
 			};
-			ei->e.device_id += sbi->dev - params->force_omit_fsmeta;
-			if (pend != EROFS_NULL_ADDR &&
-			    (pend != ei->e.pstart || device_id != ei->e.device_id))
+			if (full) {
+				*total += ei->e.plen;
+			} else {
+				ei->e.device_id += sbi->dev - params->force_omit_fsmeta;
+				if (pend != EROFS_NULL_ADDR &&
+				    (pend != ei->e.pstart || device_id != ei->e.device_id))
+					*consecutive = false;
+				pend = ei->e.pstart + ei->e.plen;
+				device_id = ei->e.device_id;
+			}
+			if (ei->e.partial) {
+				erofs_sb_set_dedupe(dst_sbi);
 				*consecutive = false;
-			pend = ei->e.pstart + ei->e.plen;
-			device_id = ei->e.device_id;
+			}
 		}
 
 		if (!raw) {
@@ -2621,6 +2687,13 @@ static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
 				err = -EOPNOTSUPP;
 				goto err_free_ei;
 			}
+			if (ei->e.algofmt == Z_EROFS_COMPRESSION_LZ4 &&
+			    map.m_plen > erofs_pos(dst_sbi, dst_sbi->lz4.max_pclusterblks)) {
+				erofs_err("%s: LZ4 pcluster exceeds destination limit of %u blocks",
+					  inode->i_srcpath, dst_sbi->lz4.max_pclusterblks);
+				err = -EOPNOTSUPP;
+				goto err_free_ei;
+			}
 			/* The encoded data retains the source decoder requirements. */
 			if (ei->e.algofmt == Z_EROFS_COMPRESSION_LZMA &&
 			    sbi->lzma.dict_size > dst_sbi->lzma.dict_size) {
@@ -2666,20 +2739,32 @@ static void z_erofs_rebuild_free_extents(struct list_head *extents)
 int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 				  struct erofs_inode *inode)
 {
+	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
 	struct erofs_sb_info *sbi = inode->sbi;
+	bool full = params->datamode == EROFS_REBUILD_DATA_FULL;
 	bool consecutive = true;
+	erofs_off_t total = 0;
 	LIST_HEAD(extents);
 	int err;
 
 	err = z_erofs_rebuild_load_extents(params, inode, &extents,
-					  &consecutive);
+					  &consecutive, &total);
 	if (err)
 		goto out;
+	if (full) {
+		err = z_erofs_rebuild_copy_data(dst_sbi, inode, &extents, total);
+		if (err)
+			goto out;
+		inode->z_advise &= Z_EROFS_ADVISE_INTERLACED_PCLUSTER |
+				   Z_EROFS_ADVISE_INLINE_PCLUSTER;
+		inode->sbi = dst_sbi;
+	}
 	/* z_tailextent_headlcn shares storage with fragment_size. */
 	inode->fragment_size = 0;
 	inode->fragmentoff = 0;
 	inode->z_lclusterbits = sbi->blkszbits;
 	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
+	inode->sbi = sbi;
 out:
 	if (err) {
 		free(inode->idata);
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 6e90cfd..5a9f17a 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -344,14 +344,6 @@ err:
 	return ret;
 }
 
-static int erofs_rebuild_write_blob_index(struct erofs_rebuild_params *params,
-					  struct erofs_inode *inode)
-{
-	if (is_inode_layout_compression(inode))
-		return z_erofs_rebuild_load_metadata(params, inode);
-	return erofs_rebuild_load_chunk_index(params, inode);
-}
-
 static int erofs_rebuild_write_full_data(struct erofs_inode *inode)
 {
 	struct erofs_sb_info *src_sbi = inode->sbi;
@@ -409,10 +401,6 @@ static int erofs_rebuild_write_full_data(struct erofs_inode *inode)
 		erofs_err("chunk-based files not yet supported: %s",
 			  inode->i_srcpath);
 		err = -EOPNOTSUPP;
-	} else if (is_inode_layout_compression(inode)) {
-		erofs_err("compressed files not yet supported: %s",
-			  inode->i_srcpath);
-		err = -EOPNOTSUPP;
 	}
 	return err;
 }
@@ -458,10 +446,12 @@ static int erofs_rebuild_update_inode(struct erofs_rebuild_params *params,
 			inode->u.i_blkaddr = EROFS_NULL_ADDR;
 			break;
 		}
-		if (datamode == EROFS_REBUILD_DATA_BLOB_INDEX)
-			err = erofs_rebuild_write_blob_index(params, inode);
-		else if (datamode == EROFS_REBUILD_DATA_RESVSP)
+		if (datamode == EROFS_REBUILD_DATA_RESVSP)
 			inode->datasource = EROFS_INODE_DATA_SOURCE_RESVSP;
+		else if (is_inode_layout_compression(inode))
+			err = z_erofs_rebuild_load_metadata(params, inode);
+		else if (datamode == EROFS_REBUILD_DATA_BLOB_INDEX)
+			err = erofs_rebuild_load_chunk_index(params, inode);
 		else if (datamode == EROFS_REBUILD_DATA_FULL)
 			err = erofs_rebuild_write_full_data(inode);
 		else
@@ -661,7 +651,7 @@ int erofs_rebuild_load_tree(struct erofs_rebuild_params *params)
 		return ret;
 	}
 
-	if (params->datamode == EROFS_REBUILD_DATA_BLOB_INDEX) {
+	if (params->datamode != EROFS_REBUILD_DATA_RESVSP) {
 		if (erofs_sb_has_ztailpacking(sbi))
 			erofs_sb_set_ztailpacking(dst_sbi);
 		if (erofs_sb_has_dedupe(sbi))
diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index a764bc4..2c650de 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -533,6 +533,11 @@ image layers.
 \fB\-\-clean=data\fR: Import complete file data from all source images into
 the destination image, producing a fully self-contained EROFS image that does
 not depend on external blob devices.
+Compressed file data is copied without decompression or recompression.
+As with blob-index rebuilds, specify destination compression settings
+compatible with the source images, such as the same \fB\-z\fR and \fB\-C\fR
+options used to create them. Fragment-backed files and files using the new
+encoded extent layout are not supported.
 .TP
 .I rvsp mode
 \fB\-\-clean=rvsp\fR or \fB\-\-incremental=rvsp\fR: Reserve space for file

-- 
Git-157)

