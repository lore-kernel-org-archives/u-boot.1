Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E317606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 16:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bDE71Jbx;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=WxdrRapf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68EE7810C2;
	Wed,  2 Dec 2026 16:52:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Asn0NOSnnNQp; Wed,  2 Dec 2026 16:52:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 782D0810BC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796230344;
	b=a+X/u8rMM6U0APfQ2/RBKbBhSeeujV5WR5F9nsnqQz7Qm/SIXcJuHeCcb/V+mzZI/Jbr
	 V2wWf3/QMyTfjJT1/BKsegg8cikIbhghhjlVHqgO72YoEhlBzRrrN59eTGlwvhvJYIGHH
	 IA3bgvDvnwTUgs/95BSisU2XycFyhEgQEN5EEsijO+1Cd3dKuQO5fsIvEzhkJUmVezur4
	 nrvD0dWMdjLMU9a3UEPui37LNsx9qPJldhzY/RstvJM/ECbaGUqh78G6bieZD/edlMdWQ
	 i/LP9Q12zsLQjx7cf8/1u2LRymIIZ1XUtXaAHrbpP+npJ/wPr00WlHP15Ugok5duRLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230344;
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
	bh=dBpGV2pf2EJaVlvSygjiacWcn2X+WoaL4jnnHw3MPB0=;
	b=YUiFr+z2cRGIOXBC/0OC5CSYzPHOYSssiS/bcoGL4tN5EU90rTU1e336pBoFHiLxCeOo
	 pkUGOclRNtb3VEu2F8MlzdvOA0kv6zU1Aol3qX+Xse0ZfQ1UjYa1ZvKEKeTlLnYVLgU8n
	 lwXi9/a2ntjpnZeSnhvb3qHE04nMbp3xYN59oBitSFKwUsTQVEQ90WOZSnwDXwSF2Ybhn
	 VZqs8ITUTOWNPz4HvfDNpEKI5CBtRFCtDDWEWNq2HbZBHs2FbvTP53g5sL9A5Elv3DUaP
	 /9QLTXARLz+bL/pfCaXFRU9mV/J4ti7FciFRUohUemOlG2wZ43xBx5Y2+c5WudF7R7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796230344;
	bh=dBpGV2pf2EJaVlvSygjiacWcn2X+WoaL4jnnHw3MPB0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bDE71JbxIdVqam7KwbIVb5uuRyJr31bZBeOAZfP96rVMoar10cXjjfUdJnwftBGo4
	 kxBshkA1UU+hXTmSbY+/7BDgBcvTtSUBWuRE1EJna4R/wklLxY2KxEVb5hfpx6LY2/
	 pprJgN+bdqQ7mvFZtyC6zoLVdF9pcHmZjwlVOV1QWxBNMJZIUwTlZ78f3fAG0CQd5a
	 7aUTfj3PrskVtzxR0c2+OyrOPt7E5caQAkd4PMSF+3b8aaAM6yOZunhRtelr5riEIg
	 XYy3+69Bo/hK20Zr/w6w65NDTBQzwv9iFYm41eh0/zf5wku10oaHyYxPsqkmRkLgCx
	 K6KhFoFxSvL8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 782D0810BC;
	Wed,  2 Dec 2026 16:52:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 599AC2E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:52:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F7DC400F5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:52:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hYD215ClADH6 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 16:52:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D046340012
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=WxdrRapf
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D046340012
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dBpGV2pf2EJaVlvSygjiacWcn2X+WoaL4jnnHw3MPB0=;
 b=WxdrRapf1vzjN4w6ulPPiMV6wIMus1513qXy160MWCjsJk+d1zZjG1Yb/c63T3j9Jvdna3eyn1c59pnymkQLABg2bYAYl1D1/WDnTn8j/3Cr04p0I3FOd9LyHQaDn0U+yczjQaRFSKiqQexZ82vivqx/9kPXoQ01o96sQV5xGd4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by AM9PR04MB8649.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 2 Dec 2026 16:52:16 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:52:16 +0000
Message-ID: <4a1794af-0c5c-4374-ae95-d0348875318f@cherry.de>
Date: Wed, 2 Dec 2026 17:52:14 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] binman: pre-load: Allow signing with an OpenSSL
 engine
To: David Lechner <dlechner@baylibre.com>
Cc: Lorenz Kofler <lorenz@sigma-star.at>, u-boot@lists.u-boot-project.org,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 upstream+uboot@sigma-star.at
References: <20260917065545.1989088-1-lorenz@sigma-star.at>
 <20261012101054.2104707-1-lorenz@sigma-star.at>
 <20261012101054.2104707-3-lorenz@sigma-star.at>
 <179622587133.3054856.10577356328358379699.b4-review@b4>
 <bc7cbb3f-f115-4b04-9afb-0f2d82d4a60c@cherry.de>
 <179622960627.3587699.8277014760153138700.b4-reply@b4>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <179622960627.3587699.8277014760153138700.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR0902CA0044.eurprd09.prod.outlook.com
 (2603:10a6:802:1::33) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|AM9PR04MB8649:EE_
X-MS-PublicTrafficType: Email
client-request-id: f8fe5f4d-cbfc-467c-b4f0-155da8bb89df
request-id: 7b74ef82-c4f1-4c03-9412-08df50949eb5
X-MS-Office365-Filtering-Correlation-Id: 7b74ef82-c4f1-4c03-9412-08df50949eb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|4143699003|18002099003|22082099003|11063799006|10067099003|56012099006|261028144727099003|261022115727099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 9p0Khm5jplFjsBDxYvVoEwlZKwD02yZRxIaDc8NDMRIiSw0+aGULrCWrnrivn9PkcpYCTewE50BfDvO8CKNhtJ5z3qQ9oycsKVPnsq5H2dPqvuHER1xxbq3MNoDzVVGS+W5K6f4QsgosHteIU+Ilh5TPPZUS5XdVtaZqmYFuRaETW5bAHuF5clxBsyuX/GvNPCoxRSrbetR47hpGbrfD3inXYp7VaorpTcPIN/5L7QDgBLMf2Wn92J0OjZCmqswUuFGfpLUEVj9gQfOUCdCi8LSttxzBQAML7THiK7j9bonbDJTdX5A242h0Ge0YcENVmfZE6vdmDGIMDi9LhNcxlRW49GFDTzU6eu73FY8HU9lHBgE03Pugg9vkrAjtCsSAg7dq+CjZ4pPak2PkWyj4YfIqLWLluWc8FyNE5ljPCuWEkBgIBEjAuOF8C6ps9rC1/SIAxxW+LEUsah7yPGxrfNhqlZfXa63iDFMzuQ296hwGA4F/CtiNf94louiCUpe0hn9kt1EIO72QbvZ4dazTTtAjfFrDPllis6E/MLr7SWWaZF8YOLMQpuWpKjERZBLBMow+MnfspdUIAKcTH44vwg5szY5mHu0J3itxGa3nNlbMquqyJYHDDdPWAhdWo2NP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(4143699003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261028144727099003)(261022115727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDZ4U0hod0g0WndSbWRYUCtobHkrc2xaZ1UxWnluL2V5UEoxUml2TmVtSmxV?=
 =?utf-8?B?TVFTdFhJaG5VbHFqdEZ2U3hRd0hPbFBPcU9vWlNwbFlGREdiMHpRdmpRUEVz?=
 =?utf-8?B?YmdTQkVJbUtnQTNtbnZHSXR4ZXVpZ2JTaC8zNlBoUzJWWkZZYjFRSnZ6emJG?=
 =?utf-8?B?WWpWVndYVVlJMU13M3FrNkFvRVlYZnRROUxQSXVoakhLT2YzODZiTGJLOVVL?=
 =?utf-8?B?SUc3ZVAzMzcrTG5HNHMwOXFPRng4V29SSnVHRFI3SlU3RER4QjdnSC9ublh4?=
 =?utf-8?B?bEZ0V0QxVUszRXZKZjYzeWRZbzN4OHBYd1ROVStLZkJaMWhOVkplWk5OYXRF?=
 =?utf-8?B?eDM2bisrTk12ejFsOEVNWklpeVlxdmozcXVJWElTTVV0b3hlMFk3TURZZ3FO?=
 =?utf-8?B?Q2xSMHd0ZmJwRHNLU0ZnSDZ0ZTdQb1RHbG80ajRxU3FTbVh5QkkySkYrUzdz?=
 =?utf-8?B?Sm9XdDR2WFdWVS9OS21KUHZKSFd0Q1ZKQU5yZ1JSYmdGcjNEelkwam1FaFI4?=
 =?utf-8?B?SFRPUlk4eHN4RzV3RlJzN01TSC94ektFc3AzUXZGOExhV3dwQ0tmWnlqeDZG?=
 =?utf-8?B?cHhyUzBsK2xDL1FHNUN0bWdKenBVVThVZW11WlFtWGs0Z2dqcHVzdThzRU1w?=
 =?utf-8?B?TElxdEZ4T0JMVEVRUGU0VWdWV0NqN1JyZjZvWXpESnQzaEJHVzRLaFpHUW5o?=
 =?utf-8?B?aEI0Ly96bUFDL0xaUS9UTzhxcm9FR0JETTFUTTdGLzdOY3JzaVJhM1hTWFl4?=
 =?utf-8?B?b2xNcmRQd1ZjL0xYOE50ZmV2c1R2K2ZhRVNKNTNDeG44TkFzOFZIOUY4L1lP?=
 =?utf-8?B?d3ZJaWxPMUQxOGhXUTBOdENsbUJFV1l3aDE4OUdVWTlKdW5lVjNUd2RnYlNC?=
 =?utf-8?B?OUFqVmw3clowMXViNk5heVhFK3o3VGRaQVA4VUtDUHFtRldVMWhZbWFTTkJP?=
 =?utf-8?B?K3dFRCtrOHA0OXFmN0ZOWERKczV4REFQSDFmOVZ6OXo5NTlhcXZWUWNZZ0NM?=
 =?utf-8?B?dzZzNlVzWlUzY1RaL1NpUWUwQ2tZeEJua0xKNURhNGJwYWNyQm85NTUxc2dz?=
 =?utf-8?B?a0NtK3FkbUxET0FYUFhMUEtDTEpqaVZ4SUNiUXlTa3loOGk2WmwxaGREY1JT?=
 =?utf-8?B?YTVNd1ozYnYrcXNHSkdrTzRZRVRId1d6RmlnN2FORy93TGd0bGc3c3M5cjQ1?=
 =?utf-8?B?NWovS3NwQnVCYlYyMEQ3em94aW8yc2lpbmRZbzRNTTBWcnFld1pxSXhiUlRF?=
 =?utf-8?B?TzVvT2NsaU10Uk9lY05TSTl1ZnVRRWRaaUFsbUFwRlhGU3M5cDYzalh1S2RX?=
 =?utf-8?B?QVNhM1VvM0htYmp4T0FuTi9kUS9SN2o2cEVMaUI4Tld2NmtsUjhhQkNOS2ZY?=
 =?utf-8?B?NDlnY1M0Z0ZqMnpOZCtyNDFQaitkVXFWMWYrSi9pNHZOOTRFZnBSSWZFaWpX?=
 =?utf-8?B?T2lDL1lQUlViMFk1SytZNldIY2toRVpZRXU2aDl1d1RnNmtzMVZBdDZaNmFW?=
 =?utf-8?B?a3VYSEFtaTdyU2ZrbmxTMU1wT3c0M0ltRzdTVFVuMVFhMGRWcVNXM2VaVEQr?=
 =?utf-8?B?UkVwZGIzRHNkbTNtWTE4bDNlSW15MVFFaXlkNzhSQTgyMTIrUFJJZVJMWCtQ?=
 =?utf-8?B?OU5OS1dYVEFxQ0d6d0FJcGM1ajg2K2Rtckx6Mld3cDBzbkU3QW9MTnBGY294?=
 =?utf-8?B?bjBoL05VWUdTMzdQOWtmenhwdzU3TkNzQ205SHE4SXVIRmF6ZzdGbWJqTFlz?=
 =?utf-8?B?MGpOZU9XMG1mNUYvUTJYc2pGVFZxcmpDemMvdTlnQ2ZsNkVRcEFQMXZTNUxY?=
 =?utf-8?B?ZlJHSXZ5NXRhZzQxS0g2dGNkYXB6Q2JJZzlicDFveSt0VkxmMm9UUGRBKzZp?=
 =?utf-8?B?K3pSVkVOOFlmeVhBUmg3Ukt0THlHQVVTNGhheHVyZEczaExrRnVGSGlJYXZa?=
 =?utf-8?B?TGpJb21xTTBHdWFhbU9jWVVtbGRkc2J1U2lwNjVnKzF3bVZ4c2RtOXhTR3Bx?=
 =?utf-8?B?UW9XNlg2MkJvWldxZEdFN1ZqN3Z0Uk5uTXU0TkVwUndGb3BxejV3RjB0NnhF?=
 =?utf-8?B?cjN3QkZKQTdpS0E5UnhMbUNHb1hSbHJPMU1yZlJNc3N1NGR3NmNxMnRvQW00?=
 =?utf-8?B?aW91WnUxK1JULzFENFNKaVplbDg0dHFTWmhuVzgwL2lPUHVhRXUxYWduZ3F4?=
 =?utf-8?B?TzlXMEQ3RUhweDRKQVJCMjZOYXduSVY1ZXIzZjViRjVrTWNrN0ZoQTQzSXdK?=
 =?utf-8?B?YnVXUkJtWXRqWkF6RVJXemxQU0lZVEtJUXh0d1dINGJXQ2UwNDdHZDFIdSty?=
 =?utf-8?B?WWJlTTdvSStHaUc4TjFQb3BBNUFlT3huN0N6Nk5TOWRIUlRpdkUzT0ptbjZl?=
 =?utf-8?Q?XoqBVuzUpTXe6CWx1kqy6zyaYQ6SCUwh5KaPL1bhbSNi7?=
X-MS-Exchange-AntiSpam-MessageData-1: RNLYbEt9H1d+lS2z4HTxuKomv5SD3Wna0dU=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b74ef82-c4f1-4c03-9412-08df50949eb5
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:52:15.9820 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AfQ1fOVP//MaYeEU9JExNFATS2LMHVJ10hxjEKRtWPq8F1BAh/DnfvRMShlscSQ2z+rCrRxeolxIedVHFEkgxzs3IkiX3NORTosfdIVsS40=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8649
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 5:40 PM, David Lechner wrote:
> On 2026-12-02 17:12 +0100, Quentin Schulz wrote:
>> Hi David, Lorenz,
>>
>> Do we really want to add support for signing with engines? OpenSSL 4.x
>> has already removed support for them. There are providers available, so
>> I'm assuming if we want to add support for signing with HSM, hopefully a
>> provider is available for it and we should support that now? I'm trying
>> to prevent the same situation we have with mkimage FIT signing with HSM
>> where we need to support engines for backward compatibility (OpenSSL 1.x
>> and 3.x) but providers (not there yet but I have patches) for OpenSSL
>> 3.x+ (and necessary on OpenSSL 4.x).
> 
> I know sometimes people are "stuck" with older OpenSSL versions, so if that is
> the case, it could justify adding engine support. If not, we could just jump
> straight to using providers instead so we don't have to support both.
> 

It depends how old they need to go. If they only need to support OpenSSL 
3.x+ but cannot go with an actual provider (yet), then they can still 
use an engine via the provider path and we avoid having to support the 
old syntax forever. The prefix is org.openssl.engine:. Sergio has done 
this for x509 certificates for example, c.f. 
https://lore.kernel.org/u-boot/20260728113535.128601-1-sergio.prado@e-labworks.com/

Cheers,
Quentin

>>
>> As far as I remember, on OpenSSL with provider support, passing the
>> appropriate URI scheme in the filepath should be enough for OpenSSL to
>> use it. e.g. pkcs11: prefix is enough for OpenSSL to know it needs to
>> use a pkcs11 provider. Which one and how to use it is better stored in
>> openssl.conf outside of the build system. So maybe the answer is to
>> support that in the key_name argument?
> 
> Sounds reasonable. I don't have any strong intuition here on which way to go
> about it would be best.
> 

