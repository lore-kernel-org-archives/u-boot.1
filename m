Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F3A606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 20:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JACGYNhT;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=c0nqGJsw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A75A780BE5;
	Thu, 10 Dec 2026 20:32:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id caah6oBMlG7V; Thu, 10 Dec 2026 20:32:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0064820A1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796934740;
	b=lUS/yi0KylhKZn9sWwOHvClxhgcwslXgSaE1gql5enBjKaaFHwuKeZ0cLBRIF5puhK7U
	 iIVfzLhBwlbTj6YlKUp6KY/slTKkvKFmU4qA1HXjU74lFEcZNXQkPemdbsv/va4n9wyXN
	 qo6ZiXh/AR28V3T0BdqcwULK/9Y4ZcoN1WTSKXjFGaz6uPcz6fJPBO2lM79z4FdpJGjZh
	 pVa1NSziwFX+aR77FQuNvgbRmy3Hibs4NwBIqdJZ0Ubaugh9c5Urr+Y4QaBYkzLTn7ft2
	 JnC96wf1uF8wrGBHL90gCIiAaYJBsSxBSkPNbkCaijH9vLZtjs3icOd0YAKc76U6m5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934740;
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
	bh=W2BdmFDM/6YAfFCG7GN40EAU8aWNiRvZYIC7y9owJUE=;
	b=ovlgFPDjpWB+v5aDOUANngbD9YP/eveahdh7WVHubhMz4HjdFVAbxqonajZ0zW0ns5QI
	 Sv28BFMm+V4J8F9TCQ6jfaz3pzM2NFkAFQOe3HKj2zgNel+VUd//BW9VqUtiFHagv682o
	 cRf6HLYxhfkRNApQaeWkcGVzYSzIzzMIXwpV7R8r/G3fOkExWauJB/qWFect64r/QkByR
	 r4f1sICQg4RHfy44LKPHrSM76VFIN0dn8uaYPPTnsHwK7Q2/TqyVZFr7BuvxKSw/ECrU+
	 LitbLTFtBBcix9gicoinJ3hj5Z1cFy9crZR9ob1GzqCL+3C31oebJrBCG1RMD7kOWGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796934740;
	bh=W2BdmFDM/6YAfFCG7GN40EAU8aWNiRvZYIC7y9owJUE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JACGYNhT176kwsvg+4dZeh/oj3UlYMPTZDNaCJti0pvY3jiyB615wHSZCP2Ik6//G
	 EOe0aoNy37/h0U5Mxq3GRp9GQf03qCIh8sfJQNgLVrxrdQrFetcMhP18tesG/aa1Lv
	 abxsQceKN5Yedl/RYs+o0eg3XIvniK5lkVx3WECnSKRXQYdQqQb9iPzHe3qeZ7d5QC
	 wgl3enlrCU3fVobIsTi2EsM78wr2ETrYr6qVw7x11PiPXukRRmMq36vBTcyTIlJe8L
	 1nEk9pSDO2Jp+itqQZ4kkXQXhkZOG6GoDQeVltezHrN0r4jPLdt1rTeZDvfcaQqNfu
	 Egg4HFHaFLGmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0064820A1;
	Thu, 10 Dec 2026 20:32:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D3423372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:32:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C263440CCD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 67Ira7f0Ft2t for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:32:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C20C040CCC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=c0nqGJsw
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C20C040CCC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W2BdmFDM/6YAfFCG7GN40EAU8aWNiRvZYIC7y9owJUE=;
 b=c0nqGJswUpbmO4VZMxGdF7+D7TjKDSgsT78Rq59uRG7Tw4XA3uhP+q2gutowhHKZdoSkTVjufaSUKmrKWu2bRkG9n4frYH+Q8EXDk7EXSmcAyRuNkCoN1snyAx/l7eGLneA8iZH4mA5aNNBFOtmzg46OMWPAfRkh7EAo46w9Tfw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PAWPR04MB9805.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:32:11 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 20:32:11 +0000
Message-ID: <9f85df95-65d4-47c4-b765-f44b0594ddc8@cherry.de>
Date: Thu, 10 Dec 2026 21:32:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] buildman: drop unreachable code in determine_series()
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-1-d1be3b14b16d@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261210-remove-patman-v1-1-d1be3b14b16d@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR09CA0136.eurprd09.prod.outlook.com
 (2603:10a6:803:12c::20) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PAWPR04MB9805:EE_
X-MS-PublicTrafficType: Email
client-request-id: c4ebf597-80fd-43c3-b78e-0f89f5b141fc
request-id: 9e1d1891-79b0-4b0d-5963-08df56fcaae6
X-MS-Office365-Filtering-Correlation-Id: 9e1d1891-79b0-4b0d-5963-08df56fcaae6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: M1fVLbloF7f2oAurQsZlOL0DUGjJNepS0LYLXXTuX14UmIk7tOtS41IHLOLEyM2SEDTEpXH6L5Wzmgz+FV7Q1U0XsbDP0Iw5P01bKWMZbf+ywdP6qE1E5zeXWGB/7Z/HVM1OyK1f6Ft4eo8FkB6htiHHeoKzDZvrMIgMVfBr7mgVZ/J0TvB124xDy9Vjee+Jijqxf2vmjjgpD/1Rbnemel6WxGHinoPV1gc2W1Tb7r6uDlHEBuaMHf1jaIx6uTIW2JAScLtOW6lVPkLxYxxUp40yFSiEZs/LhHmgZQ/XGFXbLriP4lAkK76wB5y1gd7jy3wB96iKStcYtH982jP1UgA/34nQKcK3LFr47kWl9LDVhisNV6luJN49JZzDtZYffXR60/0hf9PTw66kJzZvb2NmeQZoPbeC404qw+jZVhAJRkXkVjmKKUPIWEvaAhtB0y31ugrbApIN0YhqJZnA9Gok31O9AR7Oibl1G/hKk4IE868RpwbpVp01UtJCkGB6LzDLEk24L9lIsxRS45prprakFh3ai8FWXY4zl/RelojQJurTNEzRa3iVMOh3p/LULfSIbhXYZXA0TM5tO8qiiwch46Ji13yvB5w+um5suD3qJp3jUkEsRXyY6pxlIvOOSUcQfdBGmTNVaLKC/r8K/JbPTQwQrbavWLseLcN1dR8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VDJKZVVraVcrYXY3M0cwalFyNlY1bE1td0JRcVcrZ09LT1hZS0ZEcUpocGs5?=
 =?utf-8?B?MllqYytUOFJpSEhxcXpvczAyZW91NS9MeitZUjJuNFF6djM5L2RwbHI3OFky?=
 =?utf-8?B?cWRtTmpuekdzMStZeVRxYWswTnZZSXkvUDd2SVVjMDZ1UTFhWDZXc3BaZVI4?=
 =?utf-8?B?Z1BwUjRuRmNNZXhrVkFDc28wb2pYZ1ZGQzZTcVpEYjZBQ3hyWU1XTVVPQ2Ro?=
 =?utf-8?B?aWtwcWtrM2FWckFaWEU0WkoxTWFqSDNBVVJaYkhiQWxQaStndGhUejZrSE9s?=
 =?utf-8?B?YVRVWGZyODZUWmV2UUUrMnl4VmtISmhVbVpwNVUwQUgyaXI1ODBBYjNuUWpr?=
 =?utf-8?B?dG1LbHZBdVZVRmpnNzA3cUVtOHladGhlR1p5Y3Rxc2REQWF3OUUzdVNtV1Iy?=
 =?utf-8?B?TjBpc3dmRWtJdDhtUDJxNm1rbHhRWC9DTVFFYzJSNVZBamR0M0FweU96bVZk?=
 =?utf-8?B?QTVDc1lGSEFrdWNBaUxDcld5bHdyMXZGYUU5Z2N1a2gyUGc3OVV6R0l6Z25m?=
 =?utf-8?B?c1pTNy9XZDlZeGE5OGxqaktaTDhHcEVPbm9KQkFnWVNRQWt6RGNCS1UvdHFw?=
 =?utf-8?B?N2J6Mkl4YUI1WFFsZ0ptSm1iRDBsd29hQjF4azczeW9VUEhDbU9MWVJublNu?=
 =?utf-8?B?b2tuNDgyU2RtZStFOFovNmxVdVB2bmNpVXpIU1BudWVadVcrU3g4N3FqL0Q2?=
 =?utf-8?B?L2pKRUM2RzQvcFVMcEk5d09hWGc2bzBPZDBXb2JQd1psYUtnK1FzMXZaVUc5?=
 =?utf-8?B?eVF1SlZ5VXpVUTVwZncxaysxUU92T1JvZnQ0OUYzVmFzN2pKQ2RQeEwvTzBB?=
 =?utf-8?B?d0MyVTErTVJFZU9yR0x6OVR2NEFuNEpUYitJU1EzQ2U2NExKbjhhZWxqTFlT?=
 =?utf-8?B?TUsrS2dQOTF4REVpQ0owOU1NV3NLQlZyM1NHOUp1dDc5SXluRVVTRDJraElv?=
 =?utf-8?B?N2tmQXZmeHdzV3Z4alN2UURPclhvTy8xZHdjb2pZYnZPWXVKMnZSLzVFbGdM?=
 =?utf-8?B?YjJ1RVJNd0Qwc2kySm9ZS2RVeERPcDNjcE5wRVA3VXJFMG9KNGZuUUxXTzNO?=
 =?utf-8?B?QkFnaURGMWY5eUVWaHFSNVJUckRaa29BUUV6d3E2aWFjVDVxQWFFaTRtVm9j?=
 =?utf-8?B?NkZlM1FLRm9ISDZSZllXRG9YS3J0UGdvMVR6OFdEYVZlM2d1MSsrQThRRHhh?=
 =?utf-8?B?TU1WTGJjVWZDTFB4SkF5M0dCN3FNTDB0dW9IMjR4b2xTMnlHN3JVa3oyMEp2?=
 =?utf-8?B?UFVZYXEweW0zU2lEOWRwSUxtQU9ZUDlZMVI3QjhIckZFcUpzMFQzSTJ5NnBu?=
 =?utf-8?B?WHdlNDRZZ0premkxNWJZeTBpRktneGV4Qkw5WlRPMzMyK01pTlVzNG0rU3hm?=
 =?utf-8?B?SFk2Q3ZFZzVSSnU5VnRuQ1JEK2lod3BuQ21iRGZPc0ZTcVdmQVdVOXhJWDl5?=
 =?utf-8?B?YXBVT2ZUODRGSkFka1hkSHdEblVvTnlWSlEzNWlWZ21tYjg3UGhYVENXR0tn?=
 =?utf-8?B?ZnhYV2xMUzhWMUZmanpkM3FKM2RvQ25iN2hSMklsTGprUTBmV1ZYbWVyLzRr?=
 =?utf-8?B?cVhlMnVlalFuNDZud2JlQWNoV0dmVWVjQS9YRSs3V0J1aUZBN3BZWTRRZk5Y?=
 =?utf-8?B?VVErdlp4OHVkTDFwSUIzT2I0NkhBbHpHSlIxUklkei9BVWRKb2ZiTTNGb3pY?=
 =?utf-8?B?cCtyWTA4NkhGaGFmRHVzaHBPcmN5aWg2L3VRT1BwejY5Z2tMVy9aNWZFcjRJ?=
 =?utf-8?B?LzNGeEhXSGdBNEdZS080WTlTWDZiWmJVQms2elo4K1YvWW1obzlzaW5sWWhP?=
 =?utf-8?B?Mmk5Qy94M1lxOWF5WTR1dTdpdG5rUXh4VC9ZVHZTNUo4NUxkZkIrZnQvOFN1?=
 =?utf-8?B?RGRlM0lRSUx0NVlUcCs3MHUrR3lVMDRESjNpS0JKT0VwT2ppQU9oMi9WZW5n?=
 =?utf-8?B?RWpPNXhkcG9OZm5XaVBoWHZnWUFTZGlNeEc3RWRmNmVYN0NuVTFlcFhXVHNY?=
 =?utf-8?B?TW9qcVNvL3JnSlQzOVBLTjFucUhPaWRod0pEY05CY2NIclZIQlUrM21tb0Jz?=
 =?utf-8?B?QWZzdE9STjZseWFaQncxcHZHNmVRek91UWd2N3o1ZUE5ZHdrYTNqSkZuMDla?=
 =?utf-8?B?NCs4TkdQL1RONGtiRWJxMEdLS28xUWZDbnhxdFJ3bEt1R0Z4UHoyei8wQkVv?=
 =?utf-8?B?TEVjc3FScFBSRE52L1NXRkNBK21peDJ2U25YekVQQ21iU0ljNEZzRml3WXJQ?=
 =?utf-8?B?ZENFRXFaRENmUVBEaXNmUG9RZitYc05CMnpJVys3V3lDajJOb2FiVHZWczNw?=
 =?utf-8?B?SEd3RHNZV0tiQ3htRXpTSjY4TmVaQjZnbGZjNXJLOXJOTm84bUlyMGNJMkta?=
 =?utf-8?Q?4T4bY83uA8djJHqq6TnZzN/bo7FJD4d0/KiTy7pYLnCgB?=
X-MS-Exchange-AntiSpam-MessageData-1: 9pVUNjFtbnkz9sV/dQkodZKxMVBlxM2DKi8=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e1d1891-79b0-4b0d-5963-08df56fcaae6
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:32:11.0996 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pBQBdCjf0Rtml0xtEn1iXYSHXwd92JL236IdRowxf7rDuc1HjmFWxVN32eoP5jIaqaydcjJMDV5qoiu/L9hqMnesti2SztUHMTLQGzrrzcI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9805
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
> count_commits() never returns -1, so the 'count == -1' branch is dead.
> Remove it, along with the has_range value only it used.
> 

Separate commits would have made this easier to read I believe.

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
