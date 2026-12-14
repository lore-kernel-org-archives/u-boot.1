Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF482606A324
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 18:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KvJI/8+I;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=MqkXdgCe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9334940689;
	Mon, 14 Dec 2026 18:52:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KUIVrB3p5_v; Mon, 14 Dec 2026 18:52:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD433405A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797274326;
	b=TX/fd5c/LxPt+GgNEF31vzSy6BxeOusJNHMhwIz824VmXqMowe+pCik5yyQH7LTyGy6G
	 Hv2LjV7lSDKHzQNMdj/sGmvq3y/LWup3yYtSSTAcdyTDnHP91aabgRdJibSJXtKcBJKXA
	 xji5F4CG0+QdX3MIRsLvJL4Im7TrR9firmqAsZ4tjyC1zYSXgjlMsNalZRkuc9Q7BhoLO
	 NJy0j6a/VOj4mcsdNPGqKj/n8pVLCrFWF1rGW2R9fPb9cBC0HZyoNhnwvE3ViZETpSur4
	 wiClVUwIPcXhTgfESJVbmHcMwFcAG6MQVm1sl5jwNr0pLyYF93TdLSYz3AuJBSYMuaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797274326;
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
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u4vXVOek3XjkzGDV1bMCssBv8xE/9+X7043uufN7gWM=;
	b=XSp94Y1JptsCfXDL6Ort+CKxbRBqSxWsUUqO/lBEvA4F5DK/Z0cAU5YweHSwXPMCKJZr
	 GQyIU8XsE/QxFEzfk4py/7/YoGTenMdMrhqBhGEfigTuvURzk0GZinJlvTMp2+oZRF1rD
	 NHvDcVPeFR8Z45HkG4eXTiqvdIFHd2cUYSDehGoalTb99JIrM8tYHbBBW5DkTkvL9X/Il
	 A6BabRhULElgGk2jBRYWcLE9OfUCqM4+I4e8SQ2A+BddDyNih0CJqoU46xcnbBsoCqdbi
	 enyAjexeUfuVsaNB7Nn2T4RsVzD8Dks+o4ir5hZ9eXIs1yJB8vIUILfF0TZXFkbMR6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=MqkXdgCe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797274326;
	bh=u4vXVOek3XjkzGDV1bMCssBv8xE/9+X7043uufN7gWM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KvJI/8+I8EkVP7vCSS9pXmDOt69cx3FychAreMAraLu+bJwTbJHaq81H9vqf1ezh4
	 B3Q6gm9qB4dWqNzoDZRj2Rx6QVPxTVRzQynUJHetNT7Fs5Ny1GuTYQDIl51YqSyGyI
	 0UZVaLNSkXlPl7gZI2y9fNtIE6d7Y9owGPuIqQui3w3fQzf5KibfJMLkcLtPaoS1yA
	 mp+DPLYX90o4WS98XJcLqfXpBpwb6IvJ9XAqQV0/CfDzi9BPhH7WEM0fRWHSq88BZy
	 eA1CwIXHGZ6NRpiuXsQ0aJEmmd76++Dc9IJw3+eYFDwEsYK3mS53eS7J/cnm3NdzOo
	 wd+pTkRHrc+pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD433405A5;
	Mon, 14 Dec 2026 18:52:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B75ED3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:52:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EF2B3405A5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:52:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nNnWsYM1vCIB for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:52:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BF8EB405A4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=MqkXdgCe
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BF8EB405A4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u4vXVOek3XjkzGDV1bMCssBv8xE/9+X7043uufN7gWM=;
 b=MqkXdgCeO054uoCFWzdAinSWZKfO0TrHZg4rrJZntA+2atOk6ebA8GjS3+ads+rsokG1ONBwV38dme3ywANwJ5o/dvKNr/FgdQzBW7mXB39YSIryx5O3esOIgRGhBtttrQRUQXqIaufTG2QnbZUKMZ/Q+oeiSpyg4TT+SIykvpU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DU2PR04MB8757.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 18:51:59 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 18:51:59 +0000
Message-ID: <6d7a1e79-57bb-4652-a7c1-1989bbb71be5@cherry.de>
Date: Mon, 14 Dec 2026 19:51:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Sune Brian <briansune@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Alexey Charkov <alchark@flipper.net>
References: <20261206091627.3296-1-briansune@gmail.com>
 <52cfdb5a-dbd3-45bf-9710-a601dd980646@cherry.de>
 <CAN7C2SAe_yQD1J0L7788GzheZ=7jCPr-oy-RDkEjgssXHFhN9Q@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CAN7C2SAe_yQD1J0L7788GzheZ=7jCPr-oy-RDkEjgssXHFhN9Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR0P281CA0006.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::11) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DU2PR04MB8757:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d8287fa-5f97-41ee-bf60-f45dadd240b8
request-id: 11daba25-0c97-4243-c666-08df5a135560
X-MS-Office365-Filtering-Correlation-Id: 11daba25-0c97-4243-c666-08df5a135560
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261102123227099003|261021133027099003|10067099003|261026121527099003|261026130827099003|261021121427099003|261022113327099003|261026135527099003|261022075727099003|261022115727099003|261021130227099003|261021123027099003|261026140227099003|261021135927099003|261022105027099003|261028144727099003|261009223027099003|4143699003|56012099006|11063799006|4133799003;
X-Microsoft-Antispam-Message-Info: 59LZ00l5d+cxcLe6nHs7gLl/Ew5NnHeQxykyyBnb7Xg4GOEloCoBkyrnbRXk4yVEQytYC+dh28WniA9kGSMGHUyFYtAXrbYkIuMynC0khbGttjO5vxvi4XPh/nmgEqjafJRsdtQxtM1UaheYYrmw92adxiD0tsGGYhcLeScQyfIiRnmtyy6j9igFe8hsJprn+PQfEkuO9RhDfYW0QQgNVehQhCpr/HUycOcMzWc+pC6s3ACFg56uOp4ORDq+mNIH0ni9eN9hHeg2oTB99wxIAMZe8OsSJ8SeIgvw8jV4eZD8abzI6WQHqdSp39V11OlflZPhOq34JptvcxHpIbZgY68NOT4MAV9j1v7sNNPZvvmOIe+C8q4zLEZBCEQo2XL1Uo3cM5atZHQP/E1LpjRxi6WzZWLEoSRFFrNYHZtvk0NS9gHeerwCTsrOIOn+9l6e5OOhYRBxr85l7Ir6PTB/Ua3+2N/VslnhJryvR+CamJxAMJjucSzzbZkbHvByc3a1sjKJiJzNc+9mOadTxxyOW8g6/+h4VIFn7ONrRZ9UrTLjJfl70NmfF/baqKS9sj/wPLMVwvqCnlA+F4sURuBiFNsZFCCWFJ4xFwitDTscOSgIP7suvWQTEGuilbufb8Qr
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261102123227099003)(261021133027099003)(10067099003)(261026121527099003)(261026130827099003)(261021121427099003)(261022113327099003)(261026135527099003)(261022075727099003)(261022115727099003)(261021130227099003)(261021123027099003)(261026140227099003)(261021135927099003)(261022105027099003)(261028144727099003)(261009223027099003)(4143699003)(56012099006)(11063799006)(4133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RkpvYVhQeE11QlNMbUdXZCtuSUNuQkpnRkE2WFJjMUVXd3M0SnZrcE4zR0hv?=
 =?utf-8?B?cjlrTHVoOERkSFJKYWFYb2JHR0t6b3N4VmowYnE2cEZUVE1JVnYwUDFvRzlw?=
 =?utf-8?B?TzhVcStYZEhFenJKcXc5TGlXNTRpVU9zWEEvdjBZL2FYQ3MxNG54UnJ5Sk1n?=
 =?utf-8?B?S1AyTHlIc0F5WG82c0VjbWt2akp3Ung0NVM4UHR0WkU1K0RncVducnF5dGY4?=
 =?utf-8?B?M1psczkvTVd2WDVIYjNQRkI5VjlMeVRBZTM4VnZqbkdVTHZkTHgyWmNLWlVa?=
 =?utf-8?B?d3B4QjkvZktXcWp5SkxMRm4xcTFlUlE3U1h3Ulcyc2lkdHhoZGxoWTF1b1cw?=
 =?utf-8?B?OHNYS0NpeFFVbkk5N0wvUnZSV1UvTkdZMHhzVjYzNUpleXUzUFUvWlZxOW52?=
 =?utf-8?B?R0Z4S25YWjdGVnl2RVo4M1Z0Z2FlNHpUVjNja1ZuV3FTSjhHZlhDUjdpTFpq?=
 =?utf-8?B?RTZaUnFIMjdBZ0NadUVjVnNNY2xxRTluSjNVMUQvUlpaeVNGNEIvZ1ZmRC9L?=
 =?utf-8?B?aFZTSEpkWEZoeEo5ei81dVc3ajlPaDhTbDZPaUdER3lubm1FSVJ0MTE3OWZP?=
 =?utf-8?B?WTdVZnBpTEtoT214OENTekk5c1oyN3BmbW42WnV1YUxWTWZERUthZXhmZW1p?=
 =?utf-8?B?M2crbDNvTmFwT1Q3T1lXTC90NURJV1lQWDNRQUhNSm1WeVcyaDA3RFBCcUNN?=
 =?utf-8?B?eVdLbktvOVRpL1phT1hOWUFpeTBzTjNwaS94YzB1WENXREQvb2Q5elpNd2hC?=
 =?utf-8?B?SHNPcHZPMTFGSDU1Z3NrNEpoNHpQOU4vbXFHaVVnSkpva0tHRDlLbXNnTXNy?=
 =?utf-8?B?ZCtpSllzUEhQYWZlWUhHalFRWjRnWW51cFI3Ny9veUkrVlFMWUJKb2hGZExF?=
 =?utf-8?B?QkgyNVhPYmZaQW92dDlwbHI5YmtCR20zbW5pQVRBemhrTXNsbkdoU2lsQUV6?=
 =?utf-8?B?VHNmOFI0QXdJSURSbyt4MTVVclVjWFRsd0NrN25NRjMyWlRxUmtDVFRiUHhi?=
 =?utf-8?B?ZDZyZkEwNHpDaG82NHlPZU9WbkdCalJETFpWYXl5OUtiV0JjZ0F4VldPeStY?=
 =?utf-8?B?UFRYWlVnUHJXNU9iMVAwdUR6S2hxT2dYSWcvcFQ4NXRkTzRHYzJtRWpYTFcx?=
 =?utf-8?B?TDc0OVVxeXZIKy8rTzVvSEZ4MEw5S3lFcTNKbmh6dW5hTDBLdkNWeTNUaU5L?=
 =?utf-8?B?N0VqM3Z0UU01N21OSkRuK05OU0RzNW8zeE90eThWNFgxMWxLVXNHeW1HemtB?=
 =?utf-8?B?SXBqblZHT1FxaEVoTWgvNU5lL2JFNHZwQVZiaW9iNDVBbm41T1FYWmxQdlZ0?=
 =?utf-8?B?cjhXK0c4TnVuczJuNFVqa0h5eXFCdEtXSFpFS2xoV3ZoNURSUVV6YkhVeUNV?=
 =?utf-8?B?K0ZVd1NDNVVFcG5FNm8vcThWRE9tclp3blg0cSs2QUxjNC9LRC9hLzNuR1dE?=
 =?utf-8?B?bWtZUXVZRnFERjdqM0J2dE1xK3F5OU1QV21pOXBlQ2luSHk4b09XaVd4d2wy?=
 =?utf-8?B?aUt2aGY2ZktZeUZXY290QjRwd1oxQVBuN1NibDdVRzBRWlZTUVBsWUwrc051?=
 =?utf-8?B?bTFyZitPb2FORjU2RjE4dXoxUUxBcWxyTTh3SmdmWkhHRytTb2NhaE1tN0JD?=
 =?utf-8?B?RnV3c3BSTWNteXh3cFk0K2tYNitJNjVlK0ZKMTl3eEIxY1FWc2M1SUxhUWU5?=
 =?utf-8?B?Sk9WWWUrZE8vbUZ4SERUTGt1R0ZHUHcxRTBiTEd6RkUxTk5PWWxNdW5wcm0v?=
 =?utf-8?B?NytZM2llOGpJZEJWRVpUMlVCSnlWdEpzWnhyN1lxQUlnOWJiTzNia3FLMCtO?=
 =?utf-8?B?anFHMkdWU1gxTFJjY3hFYm1FV0FzNEltcnF5MmkzN2hzcXdJSUk4NkhUZTlr?=
 =?utf-8?B?UkgwZEpPQmxjQ3c5ZG9nTnlucHBMUzFsMWgraWZVaGsyUzk3UjVNZjFtNWdL?=
 =?utf-8?B?ekhzVmdFQi9MWGh5TEZOSXU2RWc1SmxEdmlrTUVTdVN1Q0xQRjRwS3VISkNT?=
 =?utf-8?B?Z3Blcmw2dUNmMVJWUEpUZmJkZWNNcUtJamJwYUFUaVhCbFkrelNFdlZqU1Fj?=
 =?utf-8?B?N2MvRnBaWjR6dmhhNlJlb3krT2NVQ25YSGl2dWZLdzk0OUFra1FiMUN6TUxD?=
 =?utf-8?B?QUt5VWpYQzJydEdjNmpzZFpDYmVTSi9EUEo2V1Via3NaUlUxbVVwQmFGbXhH?=
 =?utf-8?B?NVM4RnhlYTZ3SjRiaUV2bHBRZkV0d0RoTFd6R3ZRVnVQbTJkYWVyL1BuR3Ru?=
 =?utf-8?B?TTBxVUUvUVZCWU5KM2hnai9jY2UzdmVENkR3N3hVUlhJYmFLQVowUFp4OUsr?=
 =?utf-8?B?anpUU2FyQ3ByVG5wVFgxSmVGdFM0UFF2OTBiUVF2cmJNNHFnNHBrdz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 11daba25-0c97-4243-c666-08df5a135560
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:51:59.4141 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mpfKkCnRG+mwJkxHfPnVNfS3PMZuwI78mWfSO/o/+WVJg8+SFZw0SbAFOAzeRfGWyyt0KOJlGfoIPCG0TBffGmecOF2iwmalgNmP3HgSc7A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8757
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 6:46 PM, Sune Brian wrote:
> On Mon, Dec 14, 2026 at 11:58 PM Quentin Schulz
> <quentin.schulz@cherry.de> wrote:
>>
>> Hi Brian,
>>
>> On 12/6/26 10:16 AM, Brian Sune wrote:
>>> Add onboard hub supplies, reset for CH334 variants.
>>>
>>> Suppies naming follow datasheet WCH CH334 [1].
>>>
>>> PID_L in datasheet only defines as "follow mode" and default is 0x91.
>>>
>>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
>>>
>>> Signed-off-by: Brian Sune <briansune@gmail.com>
>>
>> For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
>> onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").
> 
> Hi Quentin,
> 
> Does this mean any new device requires Linux to patch first and YAML
> must be followed?

Custodians are free to decide what they require, so I cannot talk for 
Marek. In general, when anything is related to Device Tree, we've tried 
to limit (and reduce) the modifications that only exist or are only 
supported in U-Boot, as a Device Tree is supposed to be the description 
of the Hardware and thus shouldn't be software- or 
implementation-specific. Typically, devices supported in U-Boot are also 
supported in the Linux kernel, so they should be supported by the same 
Device Tree (on a theoretical level at least), so it makes sense to make 
sure the Linux kernel (which is usually pickier than us) agrees on the 
Device Tree binding before we accept a way to handle a specific problem 
or device. It also benefits the whole ecosystem if we contribute changes 
to both projects around the same time.

Cheers,
Quentin
