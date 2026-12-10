Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB83606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u2fUy8m8;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=NP4Tnq6d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6DDD81F08;
	Thu, 10 Dec 2026 14:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CboKFRcM4mMw; Thu, 10 Dec 2026 14:23:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C174081FB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912618;
	b=Bes3yNAVBSxDd1V21ZR61HxOHOJdGr4PLI8RRf3ADzqSs4yx+PBzfUHaA2SfWRsMrH6o
	 1oMevn6jEQl+fqYvnHY3L45YTq0QXBNdKzNZVCEqB/g/kQnDibCvC8zU9+TKaTeODFO6I
	 HN1QwvI8+rqnmZKESdqEG52+90062HsXNrqNMZlChDBiCu2zrgbTEI/vJ+zgwwT6OK+m+
	 W/qaXWDDVyUmjVPQWPXeAC7tUdUhYpLrs2q32mJSDhrNK8z4omHq8MrcIl+B0fcPauUE4
	 qufemtDdq+j9oiPI3FDQfQm6ZJPnhPaW8NM/Yb2k1HtfXqPkfnpnziEg0jc2tSmdV0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912618;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:Content-Language:Cc:From:In-Reply-To:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xxP8rWYbqgXFBRV8m4Uc3hgCNmjmVDV8FfUEAmlEN68=;
	b=JZi3RSATTFix+pldea8U0PYP04GdCl9vU86M1DLizreCwyl+OkOjiDTXmvWzM9Ec5aq1
	 naVEaLYyH3dXmpQpaoL28WmCTaZULFTz35v4ElzXUM7aPW26cQN1XcEcUHr+5mNRXhrWF
	 minzr0q1CKQ8O18Txxgws2cpb4aUuBEcjpLTvOCO/byvI8d0+eK5MEtOSOX5HT8xam/0b
	 +CnzxfnqBb7ExKyg0Pdhv8Q4wf/eB56Yg6rJmBZAVCxIyFRuc6D9SJn++CZ3NWZDCnsQG
	 uZoltUQJmjUCz2Ha8Uhva2XEoHDmdtXCWBoPXtpSPI00LooA0M14I0H7un8DSpnn2Gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912618;
	bh=xxP8rWYbqgXFBRV8m4Uc3hgCNmjmVDV8FfUEAmlEN68=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u2fUy8m80hvRGD2deG90Yc+iM1wPeywQccqCZp0UR4nz+qWC/G3tqI++IV/3qbzWZ
	 IVFAMhmM9MK9Q7b1VHLFGFKEDs4xBB5m92/QFMcx6Dm9v7xA+j6UOshIWd8bCi1Nd9
	 gXQMn1NvbjL8Je6iTyyYRI0UGqW/DtibPdLCIFioeW5KXDv4dn+a0zYf4NhAJQQefO
	 lrOxAT/W5c76NgOJNwRIxzF0pCIFmi1OEDsaZFHKnWUTrLTSpZ+OfRSWtPJjUmJFbC
	 ahDArfv8GjF87eejz0TsoCLv8/F+vD/7Ubx20KOtXK7TCz8JS+9cvvfF+VtskdJeZ0
	 Kin73gUHneytg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C174081FB1;
	Thu, 10 Dec 2026 14:23:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BCAC25E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:24:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 894D340B8A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id esUNwen0NVsW for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9DB6B40B4A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=NP4Tnq6d
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9DB6B40B4A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xxP8rWYbqgXFBRV8m4Uc3hgCNmjmVDV8FfUEAmlEN68=;
 b=NP4Tnq6dDiQdubmjRaK3OMsNAJwzy94rddz6A1vnfzUnb1/rTU4AbqMMZ/U+ZPAxmhGoDVuqNsydYA0ctrkcpNzuz+nqmCRGGx4jJ9JEeD66nTmydCkJWhOqGlmHLg25d0ilDwb5d5w2l/BXfTcRwHoDVu7i20SInJG9WRD7srQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by AS8PR10MB7231.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 10 Dec 2026 08:23:58 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:23:58 +0000
Message-ID: <e66681a9-ce31-46f2-8a9b-fe02f77bbb75@kontron.com>
Date: Thu, 10 Dec 2026 09:23:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 9/9] mtd: spinand: update flash drivers to match
 linux-7.4-rc6 release
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
 <20261209211222.3871071-10-mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, de-DE
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Stefano Babic
 <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goat?=
 =?UTF-8?Q?er?= <clg@kaod.org>, Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Yuho Choi
 <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>, Mark Brown <broonie@kernel.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, Cole Munz <Munzzyy1@proton.me>,
 Boon Khai Ng <boon.khai.ng@altera.com>, u-boot@lists.u-boot-project.org
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <20261209211222.3871071-10-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0164.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::6) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|AS8PR10MB7231:EE_
X-MS-PublicTrafficType: Email
client-request-id: c5d54429-93c4-437f-8e2a-02febb9bd544
request-id: e4205b32-34eb-4bdd-f537-08df5696f04a
X-MS-Office365-Filtering-Correlation-Id: e4205b32-34eb-4bdd-f537-08df5696f04a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: VkoduO7NEsKsooRffAsYH2hAj6ucI6TkSJEStKD2ZnklxoO4DVLry5nCc4aIprEjzRWHpjZS9VWhTb9qKpGIsyzlArxWZNHDrBzsWzhJtF17nEnrfMjbcm4h3KoDfFg4LrzBOQ/zDuaFhpj8mjz8GHJuxQ2fLbX9nTGHPpyOEiCFU2LWFC8UKlaJzLp6C4jOtEkOBQ58kO0JWFj/SpvdXmSm31OPdppjU8IBNBr8QFMUnlfLUgS0LrXsBh8XRdBrViueSmm2A2eBvAgXODBJN2rG3NCqa7dzmosnQCTEEnEVnGmr8Y//BeghVylyCHjxEgvyhS8nygmsOhapQRNbmxIzRM2JjzGpWA0UGawjRls1iWqXYkz/DF49zeo4PqXuhZP2jdRO7DIAgTKjJTI1pZ111h5ZbEB7CiAfnzePK221GRlam9zTvaLCcQ2975sAPgMfP9UAwyv524kJzFWr9aGVYL8aIICRjHlZU1/dZ5LOcKypPUsV8m0uIdP2rZW6klRLU1oiNLk+g+Np5P7749FTy6U+6Dz3KOtnlMd1bjjnNZ88nJWrAEvPE9WIsy+UO7Su9H+kWpaeDS6+JJNzYv89NeXF3ZY/8hrEV3y2IuRHr/JpUirwTl5xvch/zR0Vd8FTvH1c5eWYGYOyblf3xlLx6DSMk4fxCgTpNstBdG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZEpMbTBweDk4Z1V0aEZ2U0FDYjNwMFRDbTZLWWpLeEtXa2o0YmxPeS9jZWdJ?=
 =?utf-8?B?OXoyOThIekNUdDNaeVVFNnRyamI2dHE4K1JpcHFmZCtZbEFvWms5ZjBWNmpj?=
 =?utf-8?B?Y1ZYNHJNTys4ZVUwcm5teXpZZm9DOFFGV1NDZ3Bxcm5odVAzd0xGYWsrY09u?=
 =?utf-8?B?eTBXUlVack9uOGw3K3p6eUZSWkx2WS91UFMydFlhb2hsZTdtMHVLOUZMcGdn?=
 =?utf-8?B?ejVqaVc1OFlmVFRWdzd3c0k0TDB6QkEwN0x0N041QlQ0c1JmYmlQS3V1aWNJ?=
 =?utf-8?B?dEZyRVhOZ2tvWnJnMzViRWsvaTdLbnRCQU1KRVB4aUhGekFoaXk1T2tKL1hn?=
 =?utf-8?B?aC9OVkhDTWFlWnd0S09NR0lRemxPK3VlaERBeXRkcUZ2MmQwSmJVLzJVSExk?=
 =?utf-8?B?TnpCSVR1TnhsdW8xR0hjNXNPY1VSUEs2ekUwWlBIMllQcnMrRHlnQWFGTURu?=
 =?utf-8?B?RjlNc2l0NEM2eTQ1SG5BNWxRS2I4aWY0bzhiNXd0RXVFYlE2Z0s0YlNKK1p3?=
 =?utf-8?B?bmtSNTUzR3RXZUlCMzlLaUxPeW5wYzVqKzZhVXFIYkswUm1ZWm94N0dobVNV?=
 =?utf-8?B?OWQzc0x6TVV4YzlUOFBVVHJ5MWhhUkROYXpiVTVlN295NEc2T2FwRjBnY0gz?=
 =?utf-8?B?TDB0dW5NRE1SMitSbHhkM1ZyM3lWQ3lpSGZ6ODRZQ2hwUmNxdmhKZGxiY2Va?=
 =?utf-8?B?eXQ0QWFWbndSZnRYdmJCbHlhRDBJMXZTczdhTGNZRHFITW1COE1wZFZHQVBJ?=
 =?utf-8?B?aHN1cWFFYXpiN0gyZ0VpMUlPdlc3SkpKYlpuQWxzN0NmMjk3dmpnaXgxM3Zx?=
 =?utf-8?B?eUR4cWgvdW9ISlBnTVRDNVBlT3hQZnhOSTJ5aW1weDRhM2hnOEpIenhxY0VG?=
 =?utf-8?B?bS9XZExPclpkMjU0NkNNOUpvTldBWmFSS3ZYRFQwREpqbEpvSUFjL1o0U2Ny?=
 =?utf-8?B?a2NpR2d2RDMyVU9DNjRDRkJRTzRDZWxyUFRVTkVZVi9HalM4NDMwRlZRY0FD?=
 =?utf-8?B?VHZMSmV6dmpSUlcySVNBN0VqME42NlNiYzdadElMRzBTY2pwa1lnbWdIT1RT?=
 =?utf-8?B?cnNJUkU0LzNtbGppOHk5Q2NCOXVjc1RUb2Y4d1R3RHZ1VkN3V0s0bi9nSXhj?=
 =?utf-8?B?bFR6VVZma0ZpSWNyVVdOTVlCakdqYVZ3NEJrSDdzTlFNYmFDamdnTW90V084?=
 =?utf-8?B?bkUwNjFSeHFWSGxsbjJsZDZxNWErVUZFNThwWEUvVkg2Z000V2RUdGlsQVYz?=
 =?utf-8?B?bG5YRWJFUVFzeDJpK0MvT1hBaWgzQXpZalBCaW9CUGFGS0h5VWc1ZkdGaWp3?=
 =?utf-8?B?a2t6Z3A2ejk2QUNyc1pwckdOcTB0bUJlTkJDcnF3NDhpY0dnR00rTnF4eWdN?=
 =?utf-8?B?UG5IbzI2RHZDSC90Q2hYSE1tb3djR3BOKzhVUy8yK2prYyt3b0F0aEdudnh6?=
 =?utf-8?B?VlEyQ05ZUjZ4eC9zME5rQkxQZ1dxallCNnpVcVFPeEhhZzE0dWRYYWtOcWNU?=
 =?utf-8?B?MkxVNGY1aDhROXE4Qmo1THZPYjBpWFVBWElSNUp3M1ZSdm1DbHUvZ0NJU1pR?=
 =?utf-8?B?aG8zTHREU3RnT0IyUlI5WE1EQXVySHAyTldGYnlkTEpwZkNrMmg3K1VHdGJW?=
 =?utf-8?B?RXFhL0o3S2lJMk4rcHdBTjBRS05zekZCODA2cndYY0RYMGdSODhQWElKWTBP?=
 =?utf-8?B?QkZEUGZ4SVJZZGdDOEY4TFpMOG1BNWNSS1ZFbkRTa0h4emZpT1RyZ0p2QzA2?=
 =?utf-8?B?dG5IV1JoMWp4MXRrSW1wZDRpb0cvQzlrSG9hODZZQXF3UzRBWm1MY0lKdDM3?=
 =?utf-8?B?Qmo1T1R3blFTa3lvb0xqUlYvZVUyUXBKMkV5NCt1eUYwZlNXdmJBUTR2bWdj?=
 =?utf-8?B?YjdrYkhhTkYyajB0d0d3dTArYjZVWWVTQXF5cmNJclVpSlM0MkhxUHdTK2hN?=
 =?utf-8?B?RitzbEF0RkxjWW45SThQRTkwMzFHaEcvSDFobUN2a2ZnRW1VQ3I2NU1GMWtk?=
 =?utf-8?B?KzJjbEsxdEFNTDJMc2ZCVVU1cWtNOUEwU3M1d3VhMWhocnhWYm9XME1tMnNn?=
 =?utf-8?B?WEpDak1YSTNaenRrQjNtQndacm8reGl6blR6STAyZXl3b2NIMXpqZ2kyZUJm?=
 =?utf-8?B?empIaWZpK3o5bGt3b1ZOYXcyaldGRFA5b0hsTkRQRkswV29HNFgyQ21GdnRo?=
 =?utf-8?B?VnhoYzhPeGk4R0FvdnMxVCtRSnRPOFhUdXpNUUZvRmlzWnFpNFp0eWh6cURj?=
 =?utf-8?B?V3E4QXVZNXRxUExjb005T0liQVZtdEU4NmIxZUdFMU9SVG81TlV1ZUc0bmVw?=
 =?utf-8?B?M05YN0pLVjJ6Qm0vdzJKZWlqTSs2RmNMaUFNWHpEcDJjS1d2VDdBVzBsZlkz?=
 =?utf-8?Q?1Odvko5Dsm+3vcLU=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4205b32-34eb-4bdd-f537-08df5696f04a
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:23:58.7463 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h09ZRq0eolbOHz3i6LseXFr2JdDIiJpGvXvC/7wda4lZ5sKlAWpwh3DpdYaj/6ewPY5tDbwVYoUemIz/8LhbzOpVTjG+t9Hr0T9jNoBQc7g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7231
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.26 22:12, Mikhail Kshevetskiy wrote:
> changes:
>  * fixes
>  * octal DTR support
>  * randomizer support
>  * continuous mode improvements
>  * more flashes supported
> 
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>

Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>

