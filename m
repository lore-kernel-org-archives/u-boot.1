Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CC5606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w4QPsMpf;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=TEd10O/4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A883886598;
	Thu,  3 Dec 2026 17:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qbAiYNBi4u0H; Thu,  3 Dec 2026 17:17:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F0A4864C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318276;
	b=RMUTBj0BsIbT+rRSFjj0gsjJJQeDFdiTeMMkJgHmszBKNou8CzJcbyk00OdbJJ1iAL72
	 NMuwu6d8z7KguOaBvgsQZZesEKoW/8pVhQcJ0pTpR9mGGs5nyBzn/qSfudJv2vNRzhYYh
	 s6JYKGp1VU55iWQVfON6/3lOFC5izS599WE2+QPLCCi5VldzQMIXw/1xzvCwA/n+zPAE8
	 WIxb3YpXPbsDOA96FYHyOK2rX3mC9J4WuSnymQ8TooEqvaIe9Sxgsau3sa+O60HaBlX51
	 C5u6btklaULR0iSg0lqNewR87fU93DAo2we7/+Zf0EQcH7jong3GUNGBvc21fHnK5Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=yK3i+mEeMlRr6p+fEI4wk+F7dcoRHyq5ql/5OOYJbyI=;
	b=JsBGXk2lKchORQmzWVE90Q1p2mvaLLwKk/zLGHDA/bZvhMFWxx548khvupNTkLh/eHbo
	 2a/NfQ8J3r5QdEBSkTQK6FA4x9HUBt4hmQBk+Fs5BFGAcnFHh7u7GdgXZD53Q9MBDz0SG
	 C0BYxBU/YeIX3/lovu8VGzSO9pdL5WzzD2iLIgkgoDLaIq+37KQzUW25YnSBNsbVBtqGl
	 UjJjuuwu2FtVsX6cPSE1G+aXlWIdfFyGu2gMrvq5k3XPEMYTeUto40g/SSxXjZJ+ND7W+
	 Q8pzaTlcLVOq6hyAbbXvAHUYDxHdaXWFVr2kJAss+HRRBxnE13iKp/dFuxgPi/Js2cw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318276;
	bh=yK3i+mEeMlRr6p+fEI4wk+F7dcoRHyq5ql/5OOYJbyI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w4QPsMpftZ6tK2lDoMS4SyqNtKHCAt+9St0sTYMka6+n4X6FjoLuTAg2Gygid47xT
	 spRrDdfle3nB181Qif6iWWB9togmhyfRUM2wDPnoqhYdDApiRyDHi+qQmtnwrdtVj0
	 ShpG247iuST3lEB2UFD1Qy8Zs/8vBVkL8GRgn6Z0VDYsjdl6Q9xGNEBVLShxlAcBi6
	 8SM/er//pyuPHM7ZMGViANa+JmwyiZBZIby8Frr6Ky5gNI2Nf2xEAlVGVKBDjHAqUJ
	 PiD+dHB27B7SnNiT4TBGknG6p2OwDcYYOUR9dyW6BWiEj0fBXhv2XN89woR5qLKVy8
	 5GJCVK2Mo7iDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F0A4864C4;
	Thu,  3 Dec 2026 17:17:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 58D2C2B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:17:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A5D640060
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ENlMYvB8s1-y for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 49ADF40344
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=TEd10O/4
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 49ADF40344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yK3i+mEeMlRr6p+fEI4wk+F7dcoRHyq5ql/5OOYJbyI=;
 b=TEd10O/45L+1gNuJvjh6hMyM+H9jj0izzjh169uBZpq3JJW1t1774GVVIVM/fJMZ5E/x+Kp4TVSetmIQBXTTFlp+EpSdEjXTGG8o0hmz+/0/gEpz1FD91WlTbXqdmWmbYu9knfdelpJGL7BCclCKnGx0EDYbkCH9LH4Mma5gYjc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PAWPR04MB11622.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 3 Dec 2026 17:17:46 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:17:46 +0000
Message-ID: <f01b8091-a33f-4f9e-be3b-7ffcb0201487@cherry.de>
Date: Thu, 3 Dec 2026 18:17:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Marek Vasut
 <marex@nabladev.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
 <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
 <CAC928HZHkdsPU6CZLN5-+H4oXcHNZfEibFQsVKUn3isoSzbY=A@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CAC928HZHkdsPU6CZLN5-+H4oXcHNZfEibFQsVKUn3isoSzbY=A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: VI1PR01CA0048.eurprd01.prod.exchangelabs.com
 (2603:10a6:803::27) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PAWPR04MB11622:EE_
X-MS-PublicTrafficType: Email
client-request-id: d008e918-9c0d-4a83-b84e-4cc88908d91e
request-id: 9e5591e3-bc78-4813-dcde-08df51615945
X-MS-Office365-Filtering-Correlation-Id: 9e5591e3-bc78-4813-dcde-08df51615945
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|4133799003|10067099003|56012099006|261021123027099003|261102123227099003|261022115727099003|261022075727099003|261022113327099003|261022105027099003|261028144727099003|261021130227099003|261021135927099003|261021133027099003|261026135527099003|261021121427099003|261026140227099003|261026130827099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: YjMAkLliItZOMtT9YpvvG4rjJs+b66kinyYcZS5JfhxmMDH5pYbkn2ZY0+djIuWQxt5YZ6dwEAciZqX7DzBryoUpuIynRjnXWHm7eofyvhUWr+jfD9V5D90v76BzVfV3BfaMDKlt794esl2wwOUvffDaH3hs54eCrfBNHaSWtTQBh2lEg/7Cu7wzU4N8MWE8iLZJ5UR6Bk1SMbs4OFdjONP36wcKpYtbRXwru1yE55IO2ShZhioNLYmiHj2Mdz0WrKoc+rGDMElwAEKawF2Vk80Ly+VTniZSeP3BNqLHgv7pTiriytmxe46mNXIauqHWvqmZWpoAmnokD3tiFDlJJ+hytjCe+dko7L9EBDhYoMcRj9FYpTn1NGKSEEvZds55mBEzP/luW8bk8kBQ6LYnfPJCGAVPVvvHQpKIaYKl8O7X9hA+7xe+F+o6P4ZoDguMMNYadOnRxCg6C1w3BFFqOBmxzMKoTqtaokd8HRC8bYucnJWGeXEEttBKhb3FvlQog7Tp5+C5xyUZBsQG5m2q5BJ/fgOmL6al34LPy/U3NzGJfp0H9wBm//8fyFJogSBSeULRYzZpmCh7ePMcqKyvtaG4bxst+WOBMFeI32JhIu0mI8lYybFhlZHawPub6J9P
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(4133799003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261028144727099003)(261021130227099003)(261021135927099003)(261021133027099003)(261026135527099003)(261021121427099003)(261026140227099003)(261026130827099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N1U1S2kxRjEvbnlFTmlDVTZhVW5WMHBBNkVncmFueFZ5Vyt5Q0lDUjdCeEFm?=
 =?utf-8?B?Z3c2OUtCZlJUNjFIZ0pZVlBzd0tteC9tYXdCNk5zNWxiaytINHU2QkYvVktJ?=
 =?utf-8?B?M2s4WGhEaVlwalFEdUplTjNZMnF1TWw4cDV0d2x1K08zMkFXMkt3QUpOUjR6?=
 =?utf-8?B?cXRaTTBLSUxlQXdnZmdLamxPeWdtR3M4Wm9IMjdRZm5zSmRwZ0pZS0o3N0Js?=
 =?utf-8?B?bmF5azFBVmNsZXdmVHVOZVNFZFdPRDNWWTFrNjJwL2lTQzA1Q1hjNjhaaUpH?=
 =?utf-8?B?emJFSGxReTM1VUZZNDh5QmZkaXV1bEh0RFFwbTdzcEJrakM2YTg0V3Q1cnpM?=
 =?utf-8?B?Mzh1ODZiTXE1MFdDTVozQ2tWakJGRnBON3Y2VTF1ZXFDY0kyeG92TUd0MXN3?=
 =?utf-8?B?eHk4WVVtSXptL0t3cDh3UUlCNkdLbkN6QUQ3blo3RXBzVUVvQXZmWXNERE5q?=
 =?utf-8?B?T3M3S2JuVnFaRVdqNjNrTmh6OE1LYUk0eEZkYVBWRkI4dmlwV2V2NVlwK0tV?=
 =?utf-8?B?c2hHUExrYW1nWDdkanVCaC9zTHhVempBaStTMTU1TWNxckduVHR5dkhtNzBz?=
 =?utf-8?B?SE5XNTFYU1pNamx5TWJkMW9WT3A5ZHdKcmV3Z0NKU0JYVFpGL3h5YW1nRmQy?=
 =?utf-8?B?eStnVHFTUnJ4TGM1bThzZEZkbUMweGdLN2EzZ0h3SzNJTTJwVVhWVXZ2aEJq?=
 =?utf-8?B?c3dZV2JVR3FvcUFFNHZsVGhCV0lKUnp1cTdMUHlqdVJkTkp0NW1UTDhNYXRt?=
 =?utf-8?B?clRTbjBFdzR6WkFHUWMwZUt3bFc2YzhPL1h4QldJNTNzS0pBazRHb056cDIv?=
 =?utf-8?B?QUNHaVJ2M0tWTTdQeDBHeFgyV2ZCUzFTMWtkOHlmOU4xNDVCcjlMQ1NtMGlp?=
 =?utf-8?B?Z09ZZHRDRlVDWkp5QVRuSGdveXhCbSszaFZsbGQwaXF6WGZEU3F5VDVkSzVD?=
 =?utf-8?B?ZkN4ZmFsK1dsWFRiRE9qWDFvMGtESzg5aVp6c2dBMnIvS0RUYWJzQ09MVElJ?=
 =?utf-8?B?bnpzMnZXeEVoMnpob1R0NkE3TlhWcmdKbVFMME1pU1ZHbWQ1SGI5NW1jT3VR?=
 =?utf-8?B?TzMrRmU2emdFUWNPREJtWk9Ib24rcUlFVlYzbkd2YXhVaU5GNWVNMHg2Szg2?=
 =?utf-8?B?bGtoTTVqTk5xbGl1RDUwNXZpR3pYZlY0QnRXQ3FDKy9VL2MyQTdua3E1Y1lm?=
 =?utf-8?B?QmxkNUp6a3BBeXRKSjVNUnlqVHNrOWRHdURhWXBYaG5ueGd4clpzSzFmbTBR?=
 =?utf-8?B?WGNhQXMzWnV6Q1M2TzlTOElOOTM0TzR5THVRd3RlakQxalczQm5XdHVpbDBp?=
 =?utf-8?B?WlBNRW1RM2t3azdQMS9vSng0c3dNNXREUSsxNmVDb1FZN0s5aEsvYStIend6?=
 =?utf-8?B?QWxXMWVFcFFjbGVtdWRDc295SzM4SXJRb1g3bCtWR0NNdUl6d3ZJcVRDT0pU?=
 =?utf-8?B?ZHFOd2NjTUpqUUhOeFRvdzliZG5ZQnZMaTZzcFdqT2s3NHBtdzN6K1RBclhG?=
 =?utf-8?B?THJxc3hEb3JPMU5ZUzFIUlpoS3IxRlVGTG5nZUJpeVJKbjN4aHV4SkFFWjVH?=
 =?utf-8?B?NzdHS215d0VORG9sOXRVekt3bDQ3dlh0V0VYTExYMWcvWWNGbWhadzV0Ly96?=
 =?utf-8?B?dmR4VWgyWTdMYUdqZjdCOXpvb1pmajE5ZmYzVnFlNExlZ2ZpVzROYTEyZUpX?=
 =?utf-8?B?bUtrenRiYU8zQlRmdDJzQm51TzdCNUxOU2FJbnVBbnVEcVlkSGpaV05YMXdN?=
 =?utf-8?B?b2QvdnljblBjNEJRcWZ5SU42RHI2WGhhbTlQeHA3R3Z0SHFWQTF5aDNhRFZt?=
 =?utf-8?B?MFRna2V0UHdjQmRNZW92QmlMRG1xdUNhSExsL3EvQ0JOTnVBQUo1bjNNUDdF?=
 =?utf-8?B?SHdFSC85UmJQQ2VMUWNwZGpCMWFpdGJGMitLUWVMWmdlbkpKU001QW1kWGYv?=
 =?utf-8?B?MFhacWJLSTgwT3pCa2RBNlp0QU00cnhUeWxhd2JmQlYxREhObkdheWxvSUph?=
 =?utf-8?B?N0MwZHVMUkhSMFBZUjJNVk95Y0NXRStPK3dWdHdhL0UrcUtkVkc2L0xMTU9k?=
 =?utf-8?B?cStIbWphZlJXNmlROGNWSGZ2WDNBcmd0RFIvS3ZocStqYXJ0ZTN4bkZ4cm4z?=
 =?utf-8?B?dVlzQXhVZWpvV2ZDdmxpekI2Nk41QVdIQmZrK3RVdkQyaFJ5MjFrdzlMTTRj?=
 =?utf-8?B?UHYvanhhRXNmeUNuOUU3RytKTi9NYW4wdkFkTE1WM1Vuejh5d3hBOThiMlBL?=
 =?utf-8?B?dDdsSnZhWCtGeXlHWnVsVVhJMWxqRCtOUVBUNXNQRHFBeUxmbEE3d2JUVk1S?=
 =?utf-8?B?UXpnOFZXL3hUZG9jM3BWUXN1VElybkVHVEw1Y0txdVR0VmpWTVFGeFp0UGNJ?=
 =?utf-8?Q?z/qTt5xk412btrpsjaG+kKMgdsCNHpSxMKT3FzAHFz0OB?=
X-MS-Exchange-AntiSpam-MessageData-1: U4pbtItHxgIcGrJKiSfGePYYqnLeH0mCs48=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e5591e3-bc78-4813-dcde-08df51615945
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:46.3275 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a1UdlTe/7iIGq55ULBP2PWyV4AtdubfE64cq+SOCfVPjzGN1BGlXc4lEagwdpE/JRJUE22ikX6kehFwsvsWsa3SynBOo6RdEqY/Lx4MbYFc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB11622
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On 12/3/26 6:09 PM, Massimo Pegorer wrote:
> Hi Quentin,
> 
> Il giorno gio 3 dic 2026 alle ore 10:57 Quentin Schulz
> <foss+uboot@0leil.net> ha scritto:
>>
>> From: Quentin Schulz <quentin.schulz@cherry.de>
>>
>> OpenSSL 4.x has dropped support for OpenSSL engines in favour of
>> providers.
>>
>> Fedora 41 through 44, still on OpenSSL 3.x, have "broken" OpenSSL engine
>> support on purpose[1], by removing /usr/include/openssl/engine.h
>> entirely from the openssl-devel package and moving it into a separate
>> package openssl-devel-engine[2]. The trick though is that OpenSSL
>> libcrypto.so is still built with engine support. So the breakage is only
>> intended for users in the default configuration, when they want to
>> compile an application that uses an engine, or an engine itself. Such is
>> the case of U-Boot (an application (the host signing part) using
>> engines).
>> However, OpenSSL engine packages, such as openssl-pkcs11[3], can still
>> be built on the Fedora infra and made available in the package feed,
>> even when openssl-devel-engine is not installed on the user machine (it
>> is only a build dependency after all). This adds to the confusion when
>> we talk about "OpenSSL without engine support" in general.
>> When the openssl-devel package is installed (but not
>> openssl-devel-engine), /usr/include/openssl/configuration-<arch>.h
>> defines OPENSSL_NO_ENGINE[4] so checking for that constant should be
>> enough on Fedora 41 through 44 to cover the default case, removing
>> support for building anything related to OpenSSL engines. Once
>> openssl-devel-engine is installed, the condition[5] on the absence of
>> the openssl/engine.h header file is unmet, thus OPENSSL_NO_ENGINE is not
>> set by OpenSSL itself and thus it becomes possible to build code with
>> engines on Fedora again (unless you define the constant in your code of
>> course).
>>
>> Now, the user may still want to disable building against deprecated API,
>> which they can do by defining OPENSSL_NO_DEPRECATED_3_0 constant which
>> removes all ENGINE API from the header[6] so we need to handle that case
>> as well.
>>
>> OpenSSL 1.x-based and OpenSSL 3.x-based (without the trick from Fedora,
>> and without OPENSSL_NO_DEPRECATED_3_0/OPENSSL_NO_ENGINE set) distros
>> should not change in behavior (or at best, simply build again, without
>> engine support).
>>
>> When rsa-sign.c is compiled without engine support, requesting an engine
>> from its API will hard fail. This is to avoid silently signing with a
>> local key if one somehow matches the internal name used in the engine
>> (via -k). Using -N when no engine is supported is expected to fail in
>> all cases.
>>
>> [1] https://fedoraproject.org/wiki/Changes/OpensslDeprecateEngine
>> [2] https://src.fedoraproject.org/rpms/openssl/c/e67e9d9c40cd2cb9547e539c658e2b63f2736762
>> [3] https://src.fedoraproject.org/rpms/openssl-pkcs11/blob/f41/f/openssl-pkcs11.spec#_28
>> [4] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_456 lines 456 through 469
>> [5] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_458
>> [6] https://github.com/openssl/openssl/commit/d43788bd207dd7e9ff0feb9dc981496b217809bb
>> Reported-by: Eddie Kovsky <ekovsky@redhat.com>
>> Reported-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>>   lib/rsa/rsa-sign.c | 24 +++++++++++++++++++++++-
>>   1 file changed, 23 insertions(+), 1 deletion(-)
>>
>> diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
>> index 0e38c9e802fd..82dd161155ee 100644
>> --- a/lib/rsa/rsa-sign.c
>> +++ b/lib/rsa/rsa-sign.c
>> @@ -19,7 +19,10 @@
>>   #include <openssl/err.h>
>>   #include <openssl/ssl.h>
>>   #include <openssl/evp.h>
>> -#include <openssl/engine.h>
>> +#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
>> +# define OSSL_ENGINE_SUPPORTED
>> +# include <openssl/engine.h>
>> +#endif
>>
>>   static int rsa_err(const char *msg)
>>   {
>> @@ -101,6 +104,7 @@ err_cert:
>>   static int rsa_engine_get_pub_key(const char *keydir, const char *name,
>>                                    ENGINE *engine, EVP_PKEY **evpp)
>>   {
>> +#ifdef OSSL_ENGINE_SUPPORTED
>>          const char *engine_id;
>>          char key_id[1024];
>>          EVP_PKEY *key = NULL;
>> @@ -156,6 +160,10 @@ static int rsa_engine_get_pub_key(const char *keydir, const char *name,
>>          *evpp = key;
>>
>>          return 0;
>> +#else
>> +       fprintf(stderr, "rsa-sign compiled without engine support\n");
>> +       return -ENOTSUP;
>> +#endif
>>   }
>>
>>   /**
>> @@ -230,6 +238,7 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
>>                                     const char *keyfile,
>>                                     ENGINE *engine, EVP_PKEY **evpp)
>>   {
>> +#ifdef OSSL_ENGINE_SUPPORTED
>>          const char *engine_id;
>>          char key_id[1024];
>>          EVP_PKEY *key = NULL;
>> @@ -292,6 +301,10 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
>>          *evpp = key;
>>
>>          return 0;
>> +#else
>> +       fprintf(stderr, "rsa-sign compiled without engine support\n");
>> +       return -ENOTSUP;
>> +#endif
>>   }
>>
>>   /**
>> @@ -327,6 +340,7 @@ static int rsa_init(void)
>>
>>   static int rsa_engine_init(const char *engine_id, ENGINE **pe)
>>   {
>> +#ifdef OSSL_ENGINE_SUPPORTED
>>          const char *key_pass;
>>          ENGINE *e;
>>          int ret;
>> @@ -371,14 +385,22 @@ err_set_rsa:
>>   err_engine_init:
>>          ENGINE_free(e);
>>          return ret;
>> +#else
>> +       fprintf(stderr, "rsa-sign compiled without engine support\n");
> 
> This fprintf() in rsa_engine_init() is probably enough, as the other three
> functions are never called when rsa_engine_init() returns error. Therefore
> the fprintf() call can be dropped from the other functions.
> 

My thought process was: make sure none of the engine-specific function 
can be used, now or in the future, in any calling order. This avoids to 
rely on all code calling rsa_engine_init() first and handling the error 
path properly. This way here costs very little and is more future-proof 
(and also is a repeatable pattern throughout the file, so easier to 
maintain IMO).

Cheers,
Quentin
