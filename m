Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD06A606A330
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qUChHP5d;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=hPtOQnwN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0376140BD9;
	Thu, 10 Dec 2026 21:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eU6HpmB89ErD; Thu, 10 Dec 2026 21:07:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CBF040BDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796936822;
	b=J/rz99q10F2UglTfaR6vcihUSpX5xnxDaQhfmuPvr5DZN27GDwKALxR1XmcHiS1iH5N4
	 lcf0a34wb4mc0JuHalKi/PNJ5fdNlI1XemkwoNCCsyIb9asGxc42pU93WpDLIs1HiobhL
	 /KTDjsTXG7IV5JLm+Z5tVJKguuFwODrcasjd1SY3VUpJG7S0Sgm0c6LRAv84bj4PfIToq
	 nU7tBttF6RuEVau6ypleES2VdBPyvjpAWHM2QglziIgdpcczSFP6RieY0qkyszad9ouTp
	 gAu/cXDZWIb4iMxYyp4F6WkvRvURayjy1S2hVKA5ycStMjWvZye2IJYVgxTceRnpxFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936822;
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
	bh=3FQSvg6wdGvUh1fxY6NN47xuEIDiiw7igLIpfQDvqYE=;
	b=RrVs+gQLuGqopIa2xjHLJLYLuL0e46R45YyXzikK00Py4Qq3DEbQGQWzb82OdkTeVlCN
	 +O7sJCG6mITQbVTDiByzEN3qeqpq1UVar7xzaNpT8Y9yNPP3/hks5QdKTbO4NEhq8I4O1
	 oR8eiITn8LES+8sF9Pm/ju69t1qRWKEylPaluo0+TqVv2y/rSvcIcn+XnF8Bzuw0cf6vo
	 BGvOV2Y0lPX/ilMANeqcscGycQPHQO15HqViaq8kDb6xAEZLz7SrN/AkoT42g2QuJiPza
	 UTGMpI3H7rcK22p7wReZydfgi+p5Owwy6KM1hNNCL76Vcx+/3AOf3+RybF13hU6mCrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=hPtOQnwN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796936822;
	bh=3FQSvg6wdGvUh1fxY6NN47xuEIDiiw7igLIpfQDvqYE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qUChHP5dZsKQ0bCSN4ZAont5fpCQw5m1OW42DSvD9NMDkwwy/Hg8+CzzW8lz/TUGq
	 higZ9i96I53zyjWDb2QIPSuH1geCb0AL2TDQA9idscD8pV9jpPt+QPI26QapEcoX2l
	 wPPqHkde4wbBo2Q/nQuQj2TxxsaEEMpUdg/j5lOgQxbL1mt8lWHcyvw09UXmGTIZkw
	 qze+lgErwY5pLa8PN8y9F66y1DI1j5arVI7bYjKcOW/wOk624EaD+tx+gWupMitY2J
	 zv4ljrvHwESG91SbOkuNGbLWksCpjZ73Z3vfY+TlpwXq4/wPk1aqTEZdy0g7jj+2JP
	 QxYyd4f78Knhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CBF040BDF;
	Thu, 10 Dec 2026 21:07:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DCDAB2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:07:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D61B40BDF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:05:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dK5UVAJW8B9f for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:05:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 10F1B40BD9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=hPtOQnwN
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 10F1B40BD9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3FQSvg6wdGvUh1fxY6NN47xuEIDiiw7igLIpfQDvqYE=;
 b=hPtOQnwN5Zwde34ZdBuf4v4bKZsvsVSRwxdKV22G2E7pF2GJHgIEgO9+U429cCvuYUcbnvHCx8UIgc39Y0oNudjQgm3aiOXKOkES7iEXvACvLw4klQKM9YayIqvEi+fhkA+BCr+vM3LgXi3vLtD+HQneAg9yeAXPGiOsub+AaKU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DB9PR04MB8479.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 21:05:19 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 21:05:18 +0000
Message-ID: <c20fd064-e2f2-4f5e-abaf-7e71ea22fbdc@cherry.de>
Date: Thu, 10 Dec 2026 22:05:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] tools: update stale references to patman
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-3-d1be3b14b16d@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261210-remove-patman-v1-3-d1be3b14b16d@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0375.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::10) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DB9PR04MB8479:EE_
X-MS-PublicTrafficType: Email
client-request-id: 78720818-3469-40d8-a546-7d2406609340
request-id: 51008cdf-a250-4cf1-4515-08df57014bbe
X-MS-Office365-Filtering-Correlation-Id: 51008cdf-a250-4cf1-4515-08df57014bbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|23010399003|7416014|1800799024|376014|11063799006|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|10067099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: UG9nKWC4QBZX7pYNDw+d+Ra5cB0gq+/b4b5xOJYfrqFYEOYUMu4Jk1fvMXKIMswTcmBO71BUYeABBVcfrJL/Mm51VwR9kWDzbsLdtv+un+hbmOU68zg7W2lS/SQg5AeLBocWEGi28tqaZQ73roiDABWjEXa51A7w5rqR8+zg3UO3nkPR8/78NsDteCNfQ5982r/ACx5HLlI9Tv9Dem2hmaZqXj9QuTFui9VpgdjBJvoHDJ1xk5vO1jSh+PlrwkxqIp5glghP3RibSsJIo0DYYm8Rmsa4ZM2IQil1vlMvaP9bucEM/LGCTe/ytZZ5aKekUTlcpd8+zLze4TPCiuCZGjTqMUSWaqec23tH48OpS/VwuqFXlysxMbclUHEAnMS7U4Kh5b27g6rd4K3er00yQZuRdg+2bSDUV4aCzfDsX883mhxGXYQTX6IowXQObHYhnZgNsHWJd0mE4JujAIOKONEXgeg/uE4ntmfu5FIg41Q7p2mx40QjpvtSaTbwQ/xcDgTMnNj1bKcjiHEfbrFmkKZ+yJss4vzCtPYi2xkODdTyK4TOwNxjCIEhK8ZNCEwyY9fTtw9LWFBXNdJQ5Iopmm050d4qdT5CG0FLOoXH3y8GnIXqkjEj3nj8pwE3oU9xBRQO984+74++jX9dr/87ANMZb/1MGYWVZD1CzvmP/rY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(23010399003)(7416014)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVdONkZEaGhnd2w2QkJQT2NxRHFJVXpiN01UYlFhRjVySTFVVmN6eFQ3RzNW?=
 =?utf-8?B?VkQwSDVFSVBrT3ZZUzdaREk2OTA1MmtxVk9YbnNXQXRSV0Z6YW5TeUg1STJr?=
 =?utf-8?B?WVdEZitLVFp4NzhLNGMvbnNtNk9WYjl4ZUU4MWFDMzh0bTNzV3ZkR0NRbGw4?=
 =?utf-8?B?ZVBqTEh6ak9TTFRXdDFBM0tLMDhsaURXclFoUGdlai92R0o0cllTL1J3azIz?=
 =?utf-8?B?NFhOZy9mays4OGVpSFh6blBsSzdHd3RGb1FmZ2FLdnhpNHJ5VGNzTktDYUFl?=
 =?utf-8?B?UVdnYzZMNFhMOUQvODBJVVpyWHFxTTRVQWNEby9yelN3eHZySzJmcitYREhZ?=
 =?utf-8?B?cDBQck1haHNwaVEyZWtVMVF2bERWL1VKOWhFeXB6aGpnRXY4Y0VJTHJOVVNk?=
 =?utf-8?B?b2NaMzc4R3hqVUpMQ2JsMzM5b0U2RlVoY29tRFptZlNEZGpaSUMyNE05cmh0?=
 =?utf-8?B?ZjV6bjQ3aDI0QXRkUzJoNzJveDA1S1RFdGhYTi8vdW03ay9acEFnc2tyVXRD?=
 =?utf-8?B?bElFRmZBWEQ5UkpnS3dYdWVVejBCa0pMOVBrcnM1WFViUStvWTlHcytmZHpr?=
 =?utf-8?B?cDY5d29VSGh2dTlnMndZVk1ydUtXVkF6K1E1dDkxejZtTFdpT0tZbmZkMkdF?=
 =?utf-8?B?S1hWTnk4L1ZkMXUyNU9SdkRLZTJyM1NzbWlZMjVaYmliT05zbVFiQ0FvTG9G?=
 =?utf-8?B?MFFubXUvRG1YdGdZZkdhR0RRWEFCaVpncTM4Lzd0ZGhWd0RrZDdUb1Q4R1ZZ?=
 =?utf-8?B?blV2amQ1UFoxSHcwQUdZclpSRVhtSVExUGFqTjc4SVZtUDFHYTNENkgwckNE?=
 =?utf-8?B?UnJ6UWdIZHJycnRaa2IzM2cvUGJHeWVvOWhFNzZIM1ZaeVdVM0lzYmVZL3BD?=
 =?utf-8?B?NE9QWm5sU2EvOXVzbUl5TFg0MWdESDBWblZQUnNILzhYWVFhMDNUdEQ0dUw0?=
 =?utf-8?B?eEFrTmF6dklrbzBKbHNDenIyMlFCeGJrS2Z2UW1nWk1KVENaYnYwbm5INU9V?=
 =?utf-8?B?NFdaYzVuSzBYNGllREpYSlN1a3pzR1BtbU1oOVNwcUdEcjNKWXRYT2FnaFF1?=
 =?utf-8?B?c0l1eXNscUcwNUkra3BTbmxwRkpiZDh3d1NqZlI1MWl5ZVFaMWU1ZWltMks2?=
 =?utf-8?B?and6YWpVZVVoTkVkYVpseVRQN1IvSHdYd3FHM281RjNRQWMvcGlsOTF5Q1Nn?=
 =?utf-8?B?WkIvdHpPUk12TTlVSmFiZlZPYm4wNm5IOWQxazVFQTZHR1R0dFdxK3lCZ09Z?=
 =?utf-8?B?dnRFR20vTDdmNnZCcytiNkFubFRvNW5BUFNsc3p6YUxLT0pITUJYOTBQQ0E0?=
 =?utf-8?B?STJkc2lGaGhZL200SHQ2T1JVMmdCdW1YS1V5TnZsUmI5dnUxQ3FSWkxIZXlj?=
 =?utf-8?B?bmwzRkRzbzNHSTRMTFpvMVRqTjUzcllRbUpScHE1UmdIU2pML1gwR0d1bms2?=
 =?utf-8?B?Qllyb0dxcEFobSs5ZWxqWXlqSzlzOVJGRDFETWJ5SDV4WWR5a3R1SVZ2UjZW?=
 =?utf-8?B?TE5mU2l1eTdROVZYVG5wblFDZld0SzlxajAvWnBFSkdQUFBNTDlDNVMzRXdU?=
 =?utf-8?B?OTNTZzc2SDd2UEdjZ0NlRWNzSlFPanJYNUhoRkcvMWdmalpmK3ZiSW96OHlo?=
 =?utf-8?B?eElIdEZXZVRRNVVVdUpySWlSZFpyQW1LR1VVeW1Xa2NyRUFVMUdFOE5mOXk0?=
 =?utf-8?B?dERDOGpNNnhKSEc3ZWRHS2p0bk0vcTI4QW12eitIRzZYcFdlYTd2SVl6SVha?=
 =?utf-8?B?RTJmZ2xFYzVtUUx4a1lQTzUxTEtlZnVIY0RhQzUwM0R5YWlGeEtjQzVsOUln?=
 =?utf-8?B?MmRFUlBOZERMZjZxRGg2cU4rSk1WUkZPcFdyb2xCK3J2ZHUvOXUwcy9uY2hM?=
 =?utf-8?B?Ukh5dzgyT1U4dHpSVDhyMmJRcm11bVdBUEkyQjBSZkQyNUxlNFMwd3VXcUto?=
 =?utf-8?B?eEtmU3RYRVdLNExZNWJ1eWVzbldHd3o0c0tMdnMyNlpXTHhJVEREcjZnemtP?=
 =?utf-8?B?cGtLRGc2MFdTSUMwNzlST0dLWmpILzBoS3JKV29oZjFidk00bUNRNTNmaGxG?=
 =?utf-8?B?RXFIcm1xb0daWUZJTWpaNXp3a254Y2kvMXNmbWRnM3dJOUdhc0JiTUhROHpw?=
 =?utf-8?B?RlZ0YzZtN0FMM2FCQktwMDNqYkVRWnJJVHZDa0laOTF0bmloSE9VTXE3SEQ5?=
 =?utf-8?B?eGN1ZjBRNFV6L2RGT0pkUHZ2OXJTc1BYWU8rQndsL0NEc0hFYVRYVklXdDVG?=
 =?utf-8?B?dDdJakJkMDZDeGo2LzZvbmFWUTFhZm4vZzVhWGZXSzFZZUZBcnowOEFjc1Nz?=
 =?utf-8?B?cVpna29TREJDbUd6YU5maDRMbVYxRG9sd0VPM3MvYkFETXpRSEtUdEpNWGNK?=
 =?utf-8?Q?JJqdNHEDehHPlU7SYlhxZk2sehVKbvFGeGHu4J+8tMVZa?=
X-MS-Exchange-AntiSpam-MessageData-1: U+yE+j7f47Ouo0f5OL3aNYSQYDjK6eoIVLo=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 51008cdf-a250-4cf1-4515-08df57014bbe
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:05:18.8331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dNaF7adKo3E5IJNWLLyQY5D9KOLRAMF1WIo6uFcYorORPC0GKc06B2+ONKOm0r3N4+eq5AZ6935kLPmK9CXnktnAS52boaZd47bZISYH/nI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8479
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
> Some comments, the binman install instructions and the style.py
> examples still point at tools/patman for code that lives elsewhere
> now. Fix them and drop patman from python_cq.rst.
> 

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
