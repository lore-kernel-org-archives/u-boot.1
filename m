Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C19606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JmMX7uNU;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O0Oj0QS6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16C828222E;
	Fri, 18 Dec 2026 09:25:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qKXxcyuMdAoX; Fri, 18 Dec 2026 09:25:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56258821ED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797585922;
	b=IvqJRYk+96pdzutTWK6UOIQfbJHcQsFwXOks9AsuDTGxgwPJ1zgGJZ6IqCoYvBbDTXsU
	 VS+Dn4dg8g65DBac3YZTS+NgbBYubGsdsuBM+yrb3qshv7fCeSAiC/4jFvKanTcjziKQg
	 zGTFo8Xnn6wTyvwJtDjGX2a+rAMEhTNT+sO77bya8fFqI0PhFxl7dvHJH4TnRCzgUVXSR
	 4QENxQIwZGCMh+o2hLWh9k908JdTAAF9OlzMdHfZXs/PtQ6H/brNl7drG0YRlVRu8iAuD
	 BNTqsbaLpF8rqlg2DP2AiTFDJSmousW6UHpUg/dDg2gKGb9/parKwlQWrilTwjHD0xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585922;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=YU+kOK8KoWH7jNsO3N/bG2mCRVqk7xMtUa6jz2TYB8o=;
	b=RT3yPNNWGofHyPDdt6RQq6gb+CQWkDSgWlhaYHPjkQEYghRLjGlGzbDlNGXTpVPe4ylW
	 1+YmDFAttIonHo9QQ3ZPhj7Mc9aC9boGQK7t6dLNhGtM/Kl0IgjQM06tqiqIQIjcjwNRh
	 G4EK04ChzepG2goHvUbMOqLoGZh4B+S394QMTKP9GnKF4cR1oWt/WS6dxDGkfnvLHwuqA
	 zBQRrC6zjAe+Pjmi20Nr0kQxaihV6Sn/BJ8EyRCOwLyfN03F3UzxEP9IqumqIknyMkUn/
	 Srmc92+goZpOxR4Kf4z5lqODm4p9Ito37qNyaDK46yvwzEucm6AJAFCEyiYzT4wMIVQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797585922;
	bh=YU+kOK8KoWH7jNsO3N/bG2mCRVqk7xMtUa6jz2TYB8o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JmMX7uNUOjgmWeBfbdu7LFgc79RqjB/GfJ5GV1Ku0DTOkhLmvP6EPZZ3SK2xfUJjr
	 tacprorOrspCt6IWGsuyhdW7ey4zx99ibKtf0MV13YhzqGum9O+PaScAojvYUYLmu6
	 5O3hvWtNyqf/go9WYBHH+XSbNgZNWKQBJ6d30HSxYdxs+W7KR9PeHF0/1xJD9GuE0k
	 QXgSx4C4zYiMR0G3/JVun7KqOkEBZvUddH+/vvB1UoOmzIKHM+Uk3/x40aUK5O4fQ7
	 scRgNm8I3I+oC4PVd5aBF4tEW8pAel2zScK0GcBN7eZ4xaxWw3IJ2wM1Jsjri6Csz6
	 nrILXhPn3m92Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56258821ED;
	Fri, 18 Dec 2026 09:25:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 25AF91BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:25:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 17A6D40CD9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:25:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jMa6WmI-Bmys for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:25:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7EAFA41002
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::5;
 helo=ch5pr02cu005.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=O0Oj0QS6
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7EAFA41002
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YU+kOK8KoWH7jNsO3N/bG2mCRVqk7xMtUa6jz2TYB8o=;
 b=O0Oj0QS6M4ZK0qhNAuYEevAvzIUbpB1kLddTrbax5ngUyiNHScuWKfx8E8ZY0ErPZLXUTlaUEW0MMb5AEZzVftNoj9BxqNAjkeptdFDKSBBNiXWLDpZzatfxAJXW7rw6eibP0Y4gq/9X+Sm2l/k1cK/7YY+wJFdMAUkJGAzSZ5I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA1PR12MB6042.namprd12.prod.outlook.com (2603:10b6:208:3d6::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:25:11 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:25:11 +0000
Message-ID: <945d5ab3-91a6-4a47-bc2c-96ade556b518@amd.com>
Date: Fri, 18 Dec 2026 10:25:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] binman: xilinx-bootgen: add Zynq-7000 support
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 =?UTF-8?Q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>,
 =?UTF-8?Q?K=C3=B6ry_Maicent?= <kory.maincent@bootlin.com>,
 =?UTF-8?B?SsOpcsOpbWllIERhdXRoZXJpYmVz?= <jeremie.dautheribes@bootlin.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
References: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0168.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::23) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA1PR12MB6042:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c504048-b1ba-4ae5-871d-08df5ce8d0f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022115727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: DtTbkZKpl9dowktkXmooVbT99Cj4Uch9KxI/Vu73wJgRCtweN8LW0XMmEOor72kZAgcj8Db1sAESP1J8jJG03qIPBHMsshT4uuQGsHk/flnjm1k/qW0qF/mUqNUxhIKyIENAQtWAiLJ9mFmS2PXntiUo1jjHZhKZxEk017wYeeFesHGJhmg479huMy1e43NEJ26HZIqBnewoYuxJk6hEipauTf3vE/EUUt41yPiVDwETBtbChemBQa71LkzzJy876vw/uxeKK9lTX/B9mwu6iCuctTDoqnSzHslaX3BcBkxKOQU687kpVSez1YNYDiZ0kFFw0e4nzqeJj3sQc0eaKnSc1uKa35bFNV+98LmSF2wcRuDqsiQ1skCBfbTAv+5Cuvr9AUCRfq/gMb1zy3nUo2jDWILip+gHrfdqvIQw0mqqSZEmmrD6jJblFxIxmKYs+HJvA8+pu5kI37f3MxciRg58r4jCnf+h0cIEMbbmqA1tywoAd1k9d4nB8LzVNWkM8V6w64JjPOuWZyMHmSgwtGQ5BsC+0CQ5DEY3ldI0bR+YX8NiiBY09NL5dkWY8JtWn4wnBzUoH6tIAPhYC+uXfRWaxYhViyEziZiuyJ0lxZJfsNW/ncwnYtytK7h8KlavMcVakUdDXVcDILLwv2eF2vDtJGgPYTBEw5GMc5QbV/w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022115727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Nml2enR4bzJHczFvYjRNT1Q1N2l2L2ZHWWtvaWUzSHc0YUVXbTB6eHRyL1hs?=
 =?utf-8?B?aXZUZWRHYzR5cGxLRUY2RDc1SUxFaC8zbkM3Vm9kRHdpVXVHZnFvamhIc0ZT?=
 =?utf-8?B?NTBYZTZpWFNwdWVaRldETjZvYWVUcytCNVlPam5rMHhaWTJGQkxUT3luSmoy?=
 =?utf-8?B?Ym02elVDMFVrOU9yYTJtMFpBK3FDcE9sM2NLMHZ0S2xyaTZPWWtQN21ycjhy?=
 =?utf-8?B?dFNpejZ5cW4yaWhYMURwc1pNallnd3UyTFVxOFBXOEF3dEovcHA4Y1FwaS9x?=
 =?utf-8?B?YTYyMkU4MFpPdS9IQmVHSmtENVllT0NmaGtaUkg5VHZjYVdaZ2Iyd2tLTlA2?=
 =?utf-8?B?aG9OUjRmSG5vRlovcXZraTFNcWN0SEdZNlJHU3lDQWVnREIvV1FMVVU5L3gr?=
 =?utf-8?B?eTNveVhaUE5QWUpFeW9aeGFzTDBzZ2RrQVEwTit0QjZjQ0hkQ1N3bndXK3hX?=
 =?utf-8?B?Nit3N0FSdGtJdmVyeDloVG5sQXYwbXZNUEw3SHdtT2p0KzVFMmFpdnduM2Rl?=
 =?utf-8?B?VXdJbFE0cmlOaVh2ZG9Vc0c4ZkdaQnZOQ2IzTmR6YWdJSmNkVG56c3lBTTNa?=
 =?utf-8?B?czBFQm0zNFZBUW1LVUZXTFZGQWxQU0ZxSUVqZFYyWm9PR0pQYWE1NjY0bjBW?=
 =?utf-8?B?d3BVRDRQSm1yTEw0emU0engzMW1EVVU1eVhrTFhSRFJ6dVlVenc5NWJrZ2tY?=
 =?utf-8?B?emU3MnVQQ29ZQW1xVE9MU3lrODl0NkNSSWJoV25tVmNMU21mOEtpR2FyYWdI?=
 =?utf-8?B?M2QwVWVjTzlKcVFhRFJ5dTRlbUNyakIrOUpBcXJpU20vMUIxN0xBbFRwMFhV?=
 =?utf-8?B?MnZsWW94V3JTWUxhbDVydTRDeDJJRUM3dnEzdlZsOHcyS3RWNW9xejJtWjFm?=
 =?utf-8?B?NzFxSWhuQU1BeXBvK2dXazdoK3dMZ0dkSGd6UGQxN0NHZ0pIeFljSktHckU0?=
 =?utf-8?B?R29pK3BZNm1HMTdzemNLWnJuRCtnVS90WUVQd3ZOYnVUZEUzanZNUnRYbXZO?=
 =?utf-8?B?T3ZEVDlSNWFQVlJRN25vS3FhUGkwcDEwamZMR2x6NDhHOXlERlVJMENVRUZi?=
 =?utf-8?B?akhkdys5aTZVWTVaZXNUWEphZFI2L25jQko5Z2tKandiQmRpWkhMVlQzRGEx?=
 =?utf-8?B?eE0yVVBEM05JdmN4N3A0ODc5RzFNQmhRcGduaDlZVDhMbUlCc0JpU3VEVXVT?=
 =?utf-8?B?aDVMUGVxdmgwQlFxSHpHQ1htZUYzcDFSK1crT2c4WTRJUm1hRjBZRUUyZmpk?=
 =?utf-8?B?Tm00OUl6b3FQbGxtMlRBQjJJR0txY2NlbWVsaFVxTGxneUs5QjhQRXZGRmNj?=
 =?utf-8?B?MUE2MXl3aWcwTkhENERkYjF5Yk96V0tCeng3bTVUSDlrNVlpYmEzM0hzUjU2?=
 =?utf-8?B?VzZqeUxwSGdEWnBWTjdGMnBJKzNFZCtTYTRlME9KbHNPT2wxWGRqVGs2UUN2?=
 =?utf-8?B?Vjcxd0s1M0JsT1VSRFhLbUM5UDNsdHFLdkExWlB4anFxTHJUOXhtYVBpQmdk?=
 =?utf-8?B?K25za0pvYlIvWHczVjNwdk9qQ1NvTk1CRVpvenR1QUVZN0hGQmpZWVVIRW41?=
 =?utf-8?B?YVBhaDhvdlMzeUVnNjI4czFsbjd2OW13ajlwNVM2T1RwRmVIck85ZFdRWWNB?=
 =?utf-8?B?S0t6d2RPd0NCNGxubHUwZkpXeXlCNG4velBZUTRDQmxoalMrN0tTeFYwdkpz?=
 =?utf-8?B?R2FmUnpmZGo2N08yV05OdnZwVWN2VVpHc0NRRGl4MjZla1d0ZTRtc0JMZU1a?=
 =?utf-8?B?T25zaW1zY2FoWDhCV1ZxVmpidkRpWFdwcERROUhXOWM2TURsb01OTCtSWWZ2?=
 =?utf-8?B?WExoVlBXWjNzNThkQWJmc2NVOTVGNFd6Z2pNZmhYOEJHZ0NLL293SFkybWFC?=
 =?utf-8?B?NCtreVVCYzJPV2FBOGJsQllnNEZZUHY1VXA2eGRncWlWMTdQYTg5dTZJVjJu?=
 =?utf-8?B?YVkzMzMyY1NVcEhkYy9iUXMxRVlJSGt0dHBWaEtiVE9xQmxXazVROWJWT01Q?=
 =?utf-8?B?VENGMEpKd3VTMjNkcFd6UjZmTVBYSlJVVXJGOEN1OFFYeWh3L1AwWnlmelFQ?=
 =?utf-8?B?NC9lZHlESktFQnM0Q3g1K1cwMlhiL3VzVjc1R0JUWnZoTGNEQm8zU29TV05C?=
 =?utf-8?B?Nms1RWhEanZBck5lQWQrUCszb0FJczgrblNubFBGOFZOenZZN2UwTlcveXZR?=
 =?utf-8?B?d2p2U1lSeTVXTjNlaE1UWlA4K2pJTW02Y3V5VlZXK2NSSG5hUEFZU1JiSjg5?=
 =?utf-8?B?Ti9lYTNVZHd0NXZxY0VOVmxoLzh0d0hGUXZOMmN1L1VKMDVwVTQ2UlJKM1py?=
 =?utf-8?B?Y2FTdzM2S0lVdUpDSktWRUZEbGhoS0hQOVFTVzUzbWtNMDNLbmwvQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c504048-b1ba-4ae5-871d-08df5ce8d0f1
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:25:11.8315 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Awilmef2DMSJUdadyuCiNNmcMkGlQImdGbUAxX2ILkGSYs+lQex0q1ewFC0kmKY9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6042
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 14:15, Thomas Bonnefille wrote:
> The binman 'xilinx-bootgen' etype and 'bootgen' bintool only support
> ZynqMP: the BIF hardcodes destination_cpu=a53-0 and always adds a
> [pmufw_image] partition. Zynq-7000 (Cortex-A9) has neither, so bootgen
> cannot build a usable image for it.
> 
> Make the architecture selectable and add Zynq-7000 support, without
> changing behaviour for existing ZynqMP boards.
> 
> This series also fixes an issue I encountered in Yocto when using the
> arm-oe-linux-gnueabi-* toolchain.
> 
> Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>

I am not using this binman/bootgen feature that's why I don't have any 
issue for getting this in.

If that helps feel free to add
Acked-by: Michal Simek <michal.simek@amd.com>

Thanks,
Michal
