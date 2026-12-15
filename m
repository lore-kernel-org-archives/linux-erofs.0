Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F9F606A31D
	for <linux-erofs@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OqfEZhEy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpphZ60Vnz3cCb;
	Wed, 16 Dec 2026 07:35:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c101::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797366926;
	cv=pass; b=DSZRv2IzkfoOIxA9gC84/1nh7R/cXf3nTD5w5FudM1wnF6hvbsRTNvTuHpHD6ZsoAapBnjmj+53QzN/PTGgenx3TgK7udvYWIgc2asYDiWkMTZgrMSB5q4rvKCks7V1V0wMJ4AIK46yt3YpX2HAYZizAmZTSqf4+sTF++v8M4ujh1AEC+1MtUqth3ZHvMK5ZgsVUsHou8PYs31a7W9Vxx9rktmLIKrffaNL6hncBJBxL4aKVyNA95CujPFZABVHLMFCQVmBRCsrOiHMCBBjz4KADYAfy53AdjElaHoyXTkaACucadf9Xb1xVjbZh4cMgCG/Uor2ZZn6ov5prL+02kQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797366926; c=relaxed/relaxed;
	bh=I2w8u/dpmHkQQugjmUTqLMTmdI0QIfdIMUWMmN/i7XE=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=FKapLy9hrkReFI2e9wxjt52hPiLuFV/Qnbw3uNtb/lC25YPoKgqvIQv5eilOErlQH+sLf93ehlcym0kgip6p15/FChTNeRK/vBkKmHWN0m2/usURaHSE+uppEsng+MD18YvBlgipxn6RuKnRx9wUydhKcejJmARJjA3XDt6L4wDxFWj3luJ8DVADCcrt2FghUGOfRKYRU3Dis7ynweR8+XV6jiKZ5MWKUSkojZ3O+SzJ9dGDNjI/1VHZQNUnwtXQ+ePvxUH3MG7m+AGFP+wL6LxZmuDs4I0rWwTDqUaj+EMmW38KK150rfargOt+nqbhTEF/zBsuwZZW9K7z5LJ/MQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OqfEZhEy; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OqfEZhEy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazlp170120007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c101::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpphZ1C3bz3c8D
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 07:35:26 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TMwEkTyGOMKN5opR7B9lu93LYwTn4E1NuXaASAJtPKzOP10VLAuz87xEOzGZvUUHrb0zff50Ij0basPT9sQVClFu+9K0ihqKBbVxCFwsKWkl+dPYvNpEp18cAkSKu8lMLZWX1OwV35YD1v0jcIu0M6H7nUK4kDMe1bIrlc/7rARKNH3s1ZJaOV5tAdXaMZTMU0p6IrTieqjqap4SYe5XFzwkpMUDCY3GmHzBsGu1ZhzkJlALp/2kSvGPshChyh7/sDL7YiXbSypOv4AaT6MLV74VNcI0msmFqg5Q7+NFByccfrmCeZGk7wOhfq1YaxNhOobY1y2sEE/RvnoonOCnJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I2w8u/dpmHkQQugjmUTqLMTmdI0QIfdIMUWMmN/i7XE=;
 b=A2OS4/qLb24z+F3DFweExy+bYP5CELeCP5p2PH6cIXsPw9wrQ+WcSpiWSVxzefQiHjuOrl/DdH4glOrzECoOh7uKYneThVsTwmCULOrG51Jc4y7AXjs0uY8IVo0iycwKLv5HZzRamy4CPRzpKSzgC20yXUTbE7KoGFCCgX7IZUNfHQQNrOZV5uzlm74F4uopnPJ7AYUK+9WSxb6uescQA5938LLNWg6AgNJ/3jpTjliBf3xdWlYWZzxMin/0ALzVCBmzozVWPLRQ8qmnm4QOVgpkJU6sPalJjdVKHBrt8Hn5JlYF2EBDU1WqLzvbkFdimXtR19a1IRnnUeORxHx1GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I2w8u/dpmHkQQugjmUTqLMTmdI0QIfdIMUWMmN/i7XE=;
 b=OqfEZhEymI/SCWh4vYgr1toHJcw3Q0GA4mR26d/ypqP3hCQ+AYaGZtmcaUNZzFpi45FsHKd9sxPCH3zwvoOIUJQjjg/wop2lA3rcMzApqVCxv4jeopkMCsG3gHLcuBXxbFKvzZrH/LpcEur32jka3WJnPK4V3HU/57UvwUUhKxjk1bRlNBP1TLZWO7m4BwADnQz7BeaJOLyEdvBXB059+VWrnp8HsngkW2hDdDnE/sflEscJvl9g2RyK/0GYIvSXnlnJl4VemtOfDTQOjubPwy8Kt+IxZpuFGY/SekbFX0FeufzMhPP+b6YkuAIbEw6RnqhbHyuXlIzK2/6HVR4U/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by CH2PR12MB4167.namprd12.prod.outlook.com
 (2603:10b6:610:7a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 20:34:59 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 20:34:59 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v3 0/3] erofs-utils: mkfs: support FULLDATA rebuilds for compressed inodes
Date: Tue, 15 Dec 2026 15:34:27 -0500
Message-ID: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261207-compressed_inodes-4d9809e90ce2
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB999112:EE_|CH2PR12MB4167:EE_
X-MS-Office365-Filtering-Correlation-Id: f73a89c6-382c-441b-7944-08df5aeae35d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|261022075727099003|261102123227099003|261021123027099003|261022115727099003|261021121427099003|261009223027099003|11063799006|5023799004|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	JfAprO4pPkI63e6WQnOnLF59sObYr2j45gJlgsH/vPcXorcUAEc6x/Hsl7W8WYh0ku7AEQ/p6jtkL35QA2mkEzCcCuxOIrlwfOE4ykZEfYqvShFODaCSQ+a/tXV6pR/4tDouGlY8zOYjJmqn91UhpnhcJsBgnBBPW6K/3Ob5FGzymwDwapGwkgwRyilWMiqoOf5rEqh7dUisnXripycMhErH51cM3KxInVLV3HyKt6qF3iRKGRK7VzKjqo+t2Um+tGFZ7V7OTqs+mTkM7IzFPMxcKwagjasjTWscnpm/lt7uxa0/TVD42gyzc1qO3RXLxZwmMZ/y/rkTuSTZCpXrsotZwfY4n4odcNqnKK+qRvL5YwWSZd/eKxzzQKO2Kv/o1x7wH8s735X7i+Lty35hDSknbsUidQPUVTre+z2T2uzzFfRyDjfQZyD6C63tqZmPBxk91hniR3tyGYkhUeaz1Rv9O+VaEcRwcTYOj5v+eHAHcuqZVkhe74aAq0iZ0lO+sVw/FlyJcOMTbCohzFNpfcEnBPjJj/i0cxZPerRTCw+KTKQxSPkvZ3QOtuF8/OOT/e88BLOnkfEoRbsk+FAZbLQvnO/NDNI2pZVeJ+lQ8fohR4pqOIva6min9C4pfXmmvcxEhe3EVBOpDEwcn+jA93dqxArRK4H+Q946560RUS4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261022115727099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?djlMcE1oUXg1NFgyMURDc2p1MEhTdE9LSVZnaUY1blZrelVEcGwvZjB4c21B?=
 =?utf-8?B?UEpmeGZmVk9palNmVTZYV0h5a0ZTVEs4bThZenlxQ09JeHJyTzFYV0ZKaStj?=
 =?utf-8?B?bjFKZGZ2NHV2ZGdRRWhSTGdxMXlnT2loNEdpNFRtbm81WklzWGVTRHNXTnNu?=
 =?utf-8?B?bUM2by82RGVkZzc5d0NBYVRvc0dYSVFyckQ1Nm0vSFRIQmVlWnl1anRGNk1y?=
 =?utf-8?B?aHREOHdEYlpPV3ZtMmdidFkzNWRKOWVSeVU3RjdQQU9wTWI1Q29nckQyd2xw?=
 =?utf-8?B?ZHFhV3NCWTAwNEVCWmhXYTJpRUs0WU1DRjJaVWEyeEp1RlEwaHN2YWwwRUxU?=
 =?utf-8?B?SjVFUDQ2MFRKRGxZNW9QM1NYNk5YM1NrTmp6b2dTb3p2ZDFwc3ZRVkIzenVK?=
 =?utf-8?B?SzN4cGYvQ3FwNk83VVhXbHRIOGlPNXNPenZiQnJKMHdwTmtySnZsdzhTZkdL?=
 =?utf-8?B?VmlDcUtHK29oQWFub2xRWThKQkdkdkZuNzhsUFYyVWZ4aWZqMHQrQ09XczQ1?=
 =?utf-8?B?VEJicFhsbDVmc3JlRVhpQXNqaVB6MUthTmZPclVCRDBiTTBHMnNLWjJWakFs?=
 =?utf-8?B?Ynl0bEcxWFR1eEFFQTd3RW5GRENRM05pai9SVy9yRzNZVkVzUkVCdTJ1ai8x?=
 =?utf-8?B?ZlBKSUY3N1lsN1AwRzN2WEJTTFo4OVNHeWhSMDI1VENmNmhYRkppS0o1eTVM?=
 =?utf-8?B?M2l5bVBYQjhjSGpQRjBueFk1RXJidjVUZVdMZUR0dmN3bEhrZVgxUSt3RDhP?=
 =?utf-8?B?aGJubEhibHJFL2JiUFRGZnRIYlhHTnA2Uzd2ZXpiOStxbGFVeDl4OGl6SjlD?=
 =?utf-8?B?ZlIxRFNOUnh2K2p2TEdVelZsYzhLaDV2QUY5UDNDbnM4YU1QL1UwSW1jRW1h?=
 =?utf-8?B?Y1F0RnJXd2k2Q0Z5eU9xcmh0RDFZSEN1aEZsNE5UV1hlVTVNeWo3eE1CTzAw?=
 =?utf-8?B?alJsZ0ZUZGk1dUljSWYxeXU1Slc2SWdSTjN1K3dqOWErZlp1R0VRbXcrNGJF?=
 =?utf-8?B?S2U3ZFV2QlZEYURGSDNpSHh5NG9wa0p4b2V4SUl3N3VudTBnMTFyalZWbXov?=
 =?utf-8?B?MnlpSGNWdzdlTFRXS1E3K0cyRUJicDJVaVk5NGp3a3pDWkh5MlBUOU5ZRTFn?=
 =?utf-8?B?b0Z1MjRjMUd2OXNHSmhFNkRYRjgzWW1lak8zRFpXc3RreW1wTVh3UFFxdXFE?=
 =?utf-8?B?L0hsZVgwWW1MQ2h3N0xNWVc1alJDbnRHZ1cyZEZzSS9ocHRNR05Bdko3NDVs?=
 =?utf-8?B?Zm5LV1Nua3I4OVlRd3pEVlFiRU92SmJVYlhvbUJ6NEEwY3JTYlVqWmJpZnhW?=
 =?utf-8?B?NlV2aExQckg2ZlJNZXRwaVBzQW5YUGtKMGVDK2dxYXFkLzhWVmtvZzgzZ1lL?=
 =?utf-8?B?bTJnS2pyMUtpVXpwTklIME52cHJsc3pFMkhFdEdldVRGSWNmaWNTTW1FZU5T?=
 =?utf-8?B?WnVpZEhmalN2cWF1S0RjcUU1eEVJOHVDK1YzU01qUHdONlpDQmsra2tVZDVx?=
 =?utf-8?B?NlBHRGRHQkN6a3VmYmowZU5UOEtMN1IrMFNRV1N2aU1RZnRvQUt2OWlldGtP?=
 =?utf-8?B?ZVZUTXdSVm1XWFZBTitBMzVxSWtQZ0FhOWVVcnozUVo0SzA3ZTdMdnhSM1FT?=
 =?utf-8?B?RGtJdGhMQXBkL0h4NHNHT2NSajlaM0lINXFHRjJNTTNmQ1BMN1VvbWxkSmVr?=
 =?utf-8?B?ZG9mdENmYjA0cmJudjcxY3NIcXNla2tHV3ZRVzFvNzh3bjkvL0gvU1JqRDI2?=
 =?utf-8?B?cS9PRVhqV0ZHNmgvVWJlUmFYQzlOaVBWZXl2Vko5ODV1YVFtbFVCUWZjK0JK?=
 =?utf-8?B?cDdsSEViS1RuRXVEQVBsZHlhaGhHT0hMM0toS0ZNeVp5ZzlidzZSUkM4a0U2?=
 =?utf-8?B?UUh3VitiRCs2T0VTdkhkR3V3MzhGSWd4S2FVaWxOMGRabk9GdHFGdFZjd05K?=
 =?utf-8?B?ZExETDROVjIrSENyVmVIa3JCa05HSVhNYTk5c01OMFJnQXdLenh5eWNxejJr?=
 =?utf-8?B?Wmx5ZTVNZldycFVraTVwRmNUb24zN0xIVHZXZlllN1lOZ3dwTXRxUm1oam1O?=
 =?utf-8?B?T1lWWUZPTUFQRXFtOS9wSUYrMlNzLzhFMUMwL0VKYVd6YS9MTTZsdVozeWk2?=
 =?utf-8?B?c1FlbGFqbVluTWJka3VNUXM1Qm9iVTlEM25jbTVaYjdXRGV5VjYydUlLTDFJ?=
 =?utf-8?B?OGQ0eWhCTVlwVkF3MXowamtTWHRpR2RNTDUveU85K0tCaFczelhhTXQvd1ZV?=
 =?utf-8?B?QWhmUUdzRUJjdmtDem5BV0E4NHBkYU9GN0lrZXoySlovVDR5M2ZJQzk4ZTZO?=
 =?utf-8?B?L0xmUzhnOHpMeHQ4UzNWTW94OUxnOVpHSUVWT1NMUTgrbUtXOTlpZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f73a89c6-382c-441b-7944-08df5aeae35d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:34:59.4835
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iLOsz+pkIrxU95cHyyopAt+Lw+e9+36GFC2Sxv/Ut/w/fTqXoiGBpNsKTwWrUDmpecfEB/hMfE4jld1cajIgdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4167
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build on the existing compressed inode changes added here:
https://lore.kernel.org/all/20260916074101.66357-4-xiang@kernel.org/

Extract a shared extent loader and use it in FULLDATA mode to copy
compressed data directly into the destination image. Rebuild extent
mappings with the new block addresses.

v2: https://lore.kernel.org/all/20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com/

Changes since v2:
- use erofs_rebuild_params.
- add debug statements back in.
- avoid traversing over extents twice.
- read inline pclusters from metabox.
- reject pclusters with limits larger than destinations.
- enforce lzma/zstd limits.

Changes since v1:
- Rebased onto dev and addressed device mapping changes.

Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
Lucas Karpinski (3):
      erofs-utils: rebuild: check LZMA and Zstandard decoder limits
      erofs-utils: rebuild: extract compressed extent loading
      erofs-utils: rebuild: copy compressed file data in full-data mode

 include/erofs/internal.h |  10 +++
 lib/compress.c           | 214 +++++++++++++++++++++++++++++++++++++++--------
 lib/decompress.c         |  30 +++++++
 lib/liberofs_rebuild.h   |   3 +
 lib/rebuild.c            |  25 ++----
 man/mkfs.erofs.1         |  10 ++-
 6 files changed, 236 insertions(+), 56 deletions(-)
---
base-commit: 0538bc065ae05b2714dca9e9a13e26a04bfb48ad
change-id: 20261207-compressed_inodes-4d9809e90ce2

Best regards,
-- 
Lucas Karpinski <lkarpinski@nvidia.com>

