Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDBA606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y4d8CzcA;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=ZNCOIlHK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C266640B36;
	Thu, 10 Dec 2026 21:08:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RHZMBqFof1xh; Thu, 10 Dec 2026 21:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28FC540B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796936936;
	b=ccjii86X0XZw7yeVk4qvsmBDUuNa1j/JEc+G3N5mQhyO/f/J5ChoYRG0R5s1tJed46P5
	 NCpksS2VrCeZRZLGnV/nmWR/PuhZ0RAilfauwYbMzCyAHJeUehBlclY/hnKrT6Sxw6i0z
	 v1tAHAEEYamOqXMucQuW0XdlVkvVswJzDC4R6Gd0kfdKMi1/lGwe+2fBngtP0DOUDc7T3
	 Z0kdQb0iiJ2M42S+O93ILxF3kMO+ZRuAezeswgevdFkKpjf13hQw2SrdHSED58v9CBF4+
	 rj8+lXiT3y9OGxq973XifMAQkkfMloRKIH4jKrM2iZ1u2MYFkGUs+1Xilb/M8Lcap9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936936;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vl/0zFVDktPtHOhSwmRIcUn6yT44jI4StSGqOlzsyEM=;
	b=fKe3JM0zRYB9DC5QN8KEtgUnSMb9ggwUbjUzF1h3oy6Ik3Z9fr2ARUxoD0EZq4h/peKf
	 Bqoe+xdrHzqeJUj0p7xxomBVnlaaRFx7XDka2sNONo4z+zDwcr3ZttlJ+A86zPoVzBMVQ
	 vTlwIIYv1iIBEOwY2FCfg9mNlvu7lUn3f6A3PWE2ESDbcehkVTHKdqdY+H/E+lVdfTSpj
	 O3/UgEpgE8ITyUmXaKOIf7t7EqHNNdcB/OruGDGg3Vs8pnlEZKSzwjYIQ/xLKb8/CYZDz
	 +ZMAJQYKugbbnreNVjL75hsMarHp7ENhUP3MDLML1Zr4ElkzNQRbdzIXRThaLPqatsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796936936;
	bh=vl/0zFVDktPtHOhSwmRIcUn6yT44jI4StSGqOlzsyEM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y4d8CzcApuwLoqyRzqFO6BDJGtlVdRVbQ4s8MYVgawgOsBBJbeGbj3DPH5PVF067I
	 J64hvIIHX21g5C62FhaFEmiqjJ5+76sqi92XLV7vrnfIuDs/p6qWHzVll5xbIAjrDz
	 07PYUldKRHqL2fm/e288nt5LREmXc5NkU7yLP822aHzLS42c4U9DhmU7wSlxl45Nby
	 UgA1ygguTitNTXc/rN8gkSW0Uwq05SdW6D20wIxJRjFc11PI6llibeBfZN45E5urkm
	 e64jXsMj560PC4NFy5AzQJRahnzd0hkn5Swslwzn114R8mAT8LMaBnBin2yDP/EwDf
	 DJZjopW1ndXKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28FC540B38;
	Thu, 10 Dec 2026 21:08:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE779317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:08:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4AA040602
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:08:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5T8Ruwz2JjtJ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A9122401FE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=ZNCOIlHK
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A9122401FE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vl/0zFVDktPtHOhSwmRIcUn6yT44jI4StSGqOlzsyEM=;
 b=ZNCOIlHKIc6zz/M6Fpgl9EHh8zjn7MJyJAZAaQEyOyK2sLL6jwyxCnxZfyQEWzW6AtGoTUDR+NPZk+DUZ1i980m1kwwR43UImNORHvroXRcFoVu88XaPYKUhG6D2No+a9xH8gWc/3MB0IxGFA9VND5ZiOj6vvHup4U8B+mZEmxo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by AMCPR04MB12672.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 21:08:47 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 21:08:47 +0000
Message-ID: <feadfca2-065d-434b-9927-d4a041ffb7e7@cherry.de>
Date: Thu, 10 Dec 2026 22:08:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] patman: remove the modules left for buildman
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-4-d1be3b14b16d@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261210-remove-patman-v1-4-d1be3b14b16d@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1P194CA0058.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:803:3c::47) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|AMCPR04MB12672:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3f44db78-c165-4c10-a9cf-45a9f83ddb1e
request-id: ee246cb6-d2d8-4720-0dbc-08df5701c7e2
X-MS-Office365-Filtering-Correlation-Id: ee246cb6-d2d8-4720-0dbc-08df5701c7e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|7416014|10070799003|23010399003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|18002099003|22082099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: OVK514chZO9wBktaZV5qQ6ahouYHKCA8P4fCghj8xU+HXpHoEgQpu395AjkTgybL8aIdXrHIKrklaCwvbxh/SrjO7jnk+KIcrhlOJfZKV++BaBOnUR435pBOXqS36Cj5rJl3pCMf4WDnfEXcfmNHcaaViwUkU5sMV55gETfNpEOHmwOdBaLtggg9Em0jR2V13RL8eDy1sqRZ/jgnp293BqK4OPRGNG/2+1bijhIJJg4s6OS9Y/YBseAfAn1Vd1iO9mabya+YjLFceSOc/qXkQPzEBejI2i/u/jgY/OLdUku7IhA4CJBrVKlyVLX3wMzAjlVsq1VaadVw0FHslfEw1ozj8w85DBAakdYRB85QP+QJqikbbULf/oytzMHELXoObhPj5FvB9SBr0EQv7VS9CPT0igdOsvobdln2udWLTyjTLppPobHtOHXCQ6hn7vHmnurePGCHoNG25wl47zLSF36GqS0HifMn3MYQ9xpRv1mx6pZQWRJp4vl3R9l7IRjtCZ31R5CDRCxJUtlYsI9eOvObIsAS0pn0F8m6OvrHbZQ9M7+pEbGQ7nh3toDWF2SKS/d5IVPKRfFSd+33A0wdGpKRfVYTsK67uf9+sa7+hQlAjjE71O685AGkG/hm6b5IjGiXkhsnOJik/2AsHilQYRb3AlSJ2kBTePdIf+fnl+0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7416014)(10070799003)(23010399003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDVuTDcxVnRSeTA2TTlXZ2lXWm9uamszWEJKSFhVSmtSY2dlNGxGQXhaMEZ6?=
 =?utf-8?B?cGNZR2ZVZy94TGxtMDdDRTZvc0RGemdVL1Qxc3VUVSt0NndsZ0tmb2FTcXBx?=
 =?utf-8?B?d3lwYlFTaXQ5TzRSS3NhZ1plbGMyYUZZUWdVTWdnSlJTTjVjeGJDc1hhUnNh?=
 =?utf-8?B?UnpoRytpdUw0VnJ2Q0I4eTZMbFFOQ0ZNRitaNXV4UHN0bGdBYVE2VWt2c1ow?=
 =?utf-8?B?bXJjNjVkRjZJc0I2c3ZBYjVMeFJJTkZyMFZuTnMrRHEwMC9FUnhuaSt1QVlB?=
 =?utf-8?B?c29XeStxOG9RenZOcm5aMXlPZ1p5OHdLTnY5ZFhKdG55ZktIMmFxcFQwNWE4?=
 =?utf-8?B?QW1JbkdncDdMTHliSjBzOU54YVM2bWFBc3lualMvOFdSWHV6Z05TZVdLRi9m?=
 =?utf-8?B?UStOUFV3T05DQkxMVHRsQWxQT1MwZGUxaHhBQThuVTJGTC9ZTjRId2lld01p?=
 =?utf-8?B?T3BTaWRVZHFIejlDQzlENUVoMTFxMTR6WGNTRDBydkx5c0IyMkNiYjJDaWJj?=
 =?utf-8?B?NkZVZVFZNm5icFR0NkpwT0lxek1SOEFXdmZYWGxLM1pqWFNBb0JaWFFmUmZN?=
 =?utf-8?B?Zmd4NTRoY2pDS3BrWk12OE1CVExYcWU3c2VYLzlkODEwTXV5UjVHMVhoTkFt?=
 =?utf-8?B?ZDUwZnN4RFJrNXppekV1WWJyZnZsU0ZOT2JnT3pNVUl6bjF2b2dBQTc4OEFN?=
 =?utf-8?B?NjNINzVRTldyS1FTQ0tiZ085ZzdLNGF5L2Y0N2R4Z0s1Sk5MVDdQY3lOOVYz?=
 =?utf-8?B?Si83a0NQNEl0NXVkUWJSVXpEQ2J0bE5vcjNuTGtKMCtVMEI3WTJuS2Q5cGlu?=
 =?utf-8?B?M283SDNxMkRCd1V2aHhWcGJtRmlhRFRKc0FNU09OTnUvcWRrVmkwZi9PbXFG?=
 =?utf-8?B?TWtlU1dYMU1mcTdFcTdJZnJaVHN4SndlU1JXMVJZR055THdhcDV2ZEtJSklD?=
 =?utf-8?B?Mi9nN1FJVEFBZlFxK0pLUmNlNFdSd2EySFN0b0VwZUZla24zZW9XZGlXUXow?=
 =?utf-8?B?cUhuTmxlWjFDU1dpVnp4Zm40RWwyY0twM2ZTNjhOUklUSExiamdsN3daNk9p?=
 =?utf-8?B?aUFrbC9TUXQ0THdJOWwwMXFCQmIzVGZlZ1ZVNHBXdjlzaDk3U1R4MytTSEVa?=
 =?utf-8?B?WU94VFhHdmxxQkpBRmpRczBMYVRaTDlVNTh4eEk5RjVHemx5YjFsajZzaUE1?=
 =?utf-8?B?N0NVUjBsZ295alRpQ1Q4NjNIdHFZVG9oWmNsamRZTUFIbTg1aXJXdzVjNklv?=
 =?utf-8?B?UUZXUDgwaUVHc1U5RDhlZ1ZNcmRYUG9pQ1RpYk5NUDQySzZFdkZtOXRVTXBB?=
 =?utf-8?B?M0lVNzVuOXFucDY0cEhQWjMzV1diSFdodk9BMEJHWDV5SzhiSU9ub3V3Tmpr?=
 =?utf-8?B?aCtXc1N4Sk43cEdUMzMzckRoSEdiMWZjd2xlcEdNWERrL3RtN2dyVk02ZldX?=
 =?utf-8?B?STJ1dEdnSzl5dVo1T3ZxK1k1bjdBWkovaXc2ckFvRm5kNkdIYTFYTzdTZ1Fn?=
 =?utf-8?B?Q1p1M1BPS3RJUFRTQnNDZE45Wkw4Q2lGZ1pMZVA1ZG1YZnlFK3VDU0drTDI5?=
 =?utf-8?B?U0lDZUtuVzJjaEcreE1nZEM2UG5peVIvQU5LM0ZhZ05YN2w0LytwMjAzR3hk?=
 =?utf-8?B?b2pWaVN3RmNSZGZqUUFjd1FuMDZqSVZCNTM4Qkl3K1FMMk1kcE1yRGFMTTFZ?=
 =?utf-8?B?MDAxa1owVlJoZGpnVzlHY0VqbXdxdHN5MDJWbWgyeHRVRUl4QURSNzJWVGRK?=
 =?utf-8?B?czA3OFVKc2Rpd01SWEpLSUdYdkRwWXk3TmpQYW55RHhGNDBkRzdwMnpmZWxo?=
 =?utf-8?B?OVBMbjlYbjRMTFE0QmkzZjJjWWFsRzQ5c0Fjam9lbWVqQjMxS2svZkdTVlh0?=
 =?utf-8?B?dXJIZytDTXZMUjJXMWY3OWMzeGFERVBMVlZ0dExsTUdpQkxUWDJLY2dMUW1m?=
 =?utf-8?B?eUpNc2svTFd1Y08yMVlZRkJodVRaclJhNU9wMzZpTExMNzJrTjF4WlNGejF0?=
 =?utf-8?B?ZFd4WDlSMXdFMW5iMmhRMXczQitNOEpSc21ndWI0T2o3dklqbTFCOUplSnNr?=
 =?utf-8?B?d0V0VmNkRjVSWTJCYW9nbDdQZWlzelpYWDE0dVZCVkZjYVZROFVxVFRpakJl?=
 =?utf-8?B?eXBscFdNOVlMbVdTRW85VGp0TituYWZ6cXhoUWdmRCtEMS9zMlVyUWdIbjJQ?=
 =?utf-8?B?Y1hPQjhmcjFUQ0NtYURqbmFuR05aVXFoaXBiRHI1VUpEemtZYkF4aDBIdlhV?=
 =?utf-8?B?djNCK0VLZ2F0Qzl5alVkeEIxaHlWeTlBc2VMV09QODM2dDBMUktIMElUSWZS?=
 =?utf-8?B?S0cveC92Sm1OSVVTK0V1QTVHS1hmcDQ5MTB0bGhCU1B0c2NsR215QTgzNUg0?=
 =?utf-8?Q?9JF0pdYGCODxQSoDwNVkALIe3+rGvzqA1A1vCRxu2bkfW?=
X-MS-Exchange-AntiSpam-MessageData-1: vBFAxOaHPaOEQfvj2jlxdEoc1FQsb7C1X6s=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: ee246cb6-d2d8-4720-0dbc-08df5701c7e2
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:08:47.0836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /o939IDxynacZ3maH0oqUszC65aZllN3lmYxE/cK5ssWwgxmWfhgl5Ulpin37r0PVZhfdBx6UzWF/LcnluBiwE2/iSGwIXGjmEl765tYZvo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR04MB12672
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On 12/10/26 2:40 PM, Guillaume La Roque wrote:
> Nothing uses them any more. Keep the stub that points users to
> patch-manager.
> 

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

The stubs have been in place since 2026.07, I'm assuming 2027.04 or 
2027.07 is enough time for people to figure out things have moved. I 
guess it also doesn't hurt to keep them.

Thanks!
Quentin
