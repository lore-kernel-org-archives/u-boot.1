Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929E0606A32E
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zO3H2kmX;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=i3eDhJUU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A33381FF7;
	Thu, 10 Dec 2026 14:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4M73XArYzTsW; Thu, 10 Dec 2026 14:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B143781EF8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912621;
	b=e8Jw0dMmrQ12/7miPeKKZjKjKLFH7nIQXCz2sF7vI2IfXBZ39T61rkdUY+iGanM+OskB
	 zezXqm71a7UHSSo4BVxl2iuzWOfMODtBWCLLTlm/wOsA3eeDOMWXWx/jqWAAzjiHvn0s7
	 ms8RZr4fAsloxK2gtCUZrbbqCY3vVrzdpa6m+2hNwbgTP6u1B+SzzSrHIMpU7DsYnwN3Y
	 19z1Vv9VK485P+5IwfECuNTsMO1Y8s/BSqOZ3Y3ebloqdHb0lCSyMeM3gh7wxCNAKc+Hk
	 Xe9AxInIoK2m5r68rY+3QFUOK6r6s1jqstMalwxyPmWDy6p6zYAm9Q28Yheujxs3PDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912621;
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
	bh=qkyGbNtjIE9Wh+by05KY7qEypx223NdyB7lB/FyQNek=;
	b=Hhde8WQSiJFaLVmJCdzItquYaK/Sb/N5cCR675/ZO2PUW06TbzBRVBFuDrLXmi4NgNn0
	 xqmuuHj3nFhu8RCYo/lzNowPDa4Vu2T1qhKsmB5Slkj0YWvughzHrrUmj1vJ34nkbstpv
	 Ti7d2k0sPCK6ZeVaIPS/KRHcpzHqaAqzeyC/Q/yIPbwSYOZGaZZJA9jjoz1kwgc125SKU
	 t12wtPjI9xQW2MM4yfi4G6MmD322fOgZ3TtzddLv9mEjkA7bTmFiZr4XGVqBWAMpTKyTF
	 0IFw9GLSCXG/9DDIzaciQxG0CDpm+dSlKfc6NbO4kdvu5ZAWYEZEMx74CC0lQ5LgGxQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=i3eDhJUU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912621;
	bh=qkyGbNtjIE9Wh+by05KY7qEypx223NdyB7lB/FyQNek=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zO3H2kmX4F7r5wUE08QYpBkp7U9sR3bkMgffVSvjV70898ysKMzJotcNoci/FjoWy
	 GnpECDI1ocFZSbZy04pRpjFw9o7AujfhBZgKR+96bmZ3X88Kqr/opDKCimTJs08S+V
	 oMeIACl3aLgrJjW4GA3Q4oRajYjRPqpSKKzUApCt6PIWhtoxK30Uc+rJSuAUF4FmJM
	 I3uniMMs7qYv5eT4Qa7MvPUb68owvK8jgShJmZhUiV353tMSNonJKzmm03A67yozhW
	 vET4xZabOxJ9tIQ2lXYMjtNJfVkc0itZJQJvwZUY3pr2CrMbRt5jq172Og/KMy51SP
	 L/qPcz2R/Cdvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B143781EF8;
	Thu, 10 Dec 2026 14:23:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A682C317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:26:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 981A581EF8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LdlkezazrB58 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD14681EF7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com
 header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-mysnt-onmicrosoft-com header.b=i3eDhJUU
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DD14681EF7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qkyGbNtjIE9Wh+by05KY7qEypx223NdyB7lB/FyQNek=;
 b=i3eDhJUUX6EO4OEm09jacJOlcPLdlZjO88U1MCT8ulcaMfJrv57trDFJHgOC3LAsS4vM91hoIZXV4UmRD3ARdMAhhw4KHb5fxloFWjoJBlhHd+shMccWe323QSQnDqOW0LqSlmW0kEpbn8q+p6SQS1jwakR2lT2op7ZXWwxfpKs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by AS4PR10MB5418.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 10 Dec 2026 08:26:19 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:26:19 +0000
Message-ID: <0db6b427-9b4a-4c7c-a6f4-fc19a317a02e@kontron.com>
Date: Thu, 10 Dec 2026 09:26:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 8/9] mtd: spinand: sync core code with linux-7.4-rc6
 release
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
 <20261209211222.3871071-9-mikhail.kshevetskiy@iopsys.eu>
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
In-Reply-To: <20261209211222.3871071-9-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0011.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f2::19) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|AS4PR10MB5418:EE_
X-MS-PublicTrafficType: Email
client-request-id: c1d52dbc-5320-4f67-85fd-f4ff59b571c8
request-id: 830c3f14-b944-4d97-ad3f-08df569743fc
X-MS-Office365-Filtering-Correlation-Id: 830c3f14-b944-4d97-ad3f-08df569743fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: yy7ysNRqnjtr+i0J+kRz2GKi+8JWiBTkoRmVo0hFwzEBtAumAtyCmi93i2AVi2lS5YR3ag4dXJrTlrtVojLtQ74SMaDFP7vbLw/03OagcRT+VJwHQ4JUiog6AgjqwpwerZtdQQGU89XlDi70tajCfkD0CJgrebM4CCtiBKwtxgKBowQagw7/dnFCaMc1i+oC3jo32gaKp2/69qD21uMfj171f1YfBi67bX+hGBeLvSqk29VrBWSiR8uBpZnux9znHTdNImtKIvlEDVpaq7zhkiQrMzFz83gYZtB6+pSQ5h64Sq9TmWOCKhR0zzpPH0NsI2jzpwO/SXWBnd/tXZeK9Tmbwy1abWfINuzMEPpLofnpxa+cDeVsezCUw2UnOAISLFl7Hj0foykbzmYYY8MlgejAu4qJlFESCBC3G4Cmgg0YhGQ0Nkd6xNmDLhO34/12qLpsfKsQxw+1VxALoz7X60lL30egDmjmJH2J+FLrMX4YnbGHV8sK+E9BEclxMienNlyuxZKyse8ZWo02zeJbRCr2ZPdSoKYDjPwSRLxgbm+J1bFs8Udj6c+zIyy1CsEi5FgXiOv3+D+RdmQAogfRL9viGS3zipXHCeIW5tdlsxFJb8i6SuRLFucOBZ6YogGc29V8Wocfd1MCtprVTt3q3XUDvbkCxrLdWaqW0Vd+caA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGtDWWptemdmeE5hdFRJKzIxSytGU2REMHFZaWdjWE9EbVNFa2lPTWhqSkI5?=
 =?utf-8?B?MnZoTUU4dGtKODlrYnc0dmttZG9MUnJDYVY0UGlWaDU5MFlVRFp3WTVma2pn?=
 =?utf-8?B?RDRnMHpwbndEQTVZSjhtaURPTnpHUDdiaEFXakE2NlVNWW5ucElOanZFMzNW?=
 =?utf-8?B?ZEtIaWtCV0Vwb3R0Ynp4TzBSSSszUHlxSmgwaDZGWk9pSmVvVWtCZ3Z5em1F?=
 =?utf-8?B?V2xONzZOcTl1M1FCdk5RWUtCdlFJYUx5SGI4cTNCSHVZVHBNOWM3aE9SZmZG?=
 =?utf-8?B?Uzg2d29POGRLRzUzNXlYV2VPanp1YlNoVW44UHpKdHhCWWcxcnV3OWExM1dN?=
 =?utf-8?B?UDNEbUw2bFU5b0lNdzJCQk5zSEZKbjEwR2VYN1htdUp5elYvVjFWVjBiZEZU?=
 =?utf-8?B?VHdPMTNnS21McjZNeXdBcWR5NnlXcmRwT3IxMktRWUh4bmxtNXptdGJNaVF6?=
 =?utf-8?B?Q1NxS0E3WFI3YmtKZHU1RlFPM0RBTWJEc2w1UnpIN3VKdlFkSDBRVTVTdzFv?=
 =?utf-8?B?WnRXUXJFdkdiVkdnY25KMSs4NXNaUWx1N1d1b2VWdDl3Wmc0ZFhRdVA1L053?=
 =?utf-8?B?V3VYM1B6MllTTzZwM1ZWaWNCTmt0Vit2WWR6d1RnK1VaOFhHRGlDMkZhdTlD?=
 =?utf-8?B?czBpUGw1U1NvbFR5ZzB1QkVLd2U3b0tvSDNZVHBjZ2gySWpqYzVGN3NGUVhN?=
 =?utf-8?B?SVdQUFBIYTg4OTNMb3crUVRWb2d5ZWdZVFdqdkJyWVdzaldZTHZzOTlOOENq?=
 =?utf-8?B?M1ErL2dDakt2Z00wdnJPZlhxYWE4cmFoTUJMeGFUYTFEblluRW1mZ0ZhUk91?=
 =?utf-8?B?YWYwWmZWZWVMQUN0Q0xsaUh2T01wOUNBa01BQkhZZW81a3VQcGl6Tzg1WnBm?=
 =?utf-8?B?VkRvc0JsUWtBdEhiNVRvdjdzczdIakVSZG8vOVBxS1NnTE5FMlFjSHFVRjVq?=
 =?utf-8?B?WFVHQ3JkRjNlaFVlajFkamxpYWt3a3EyRkJxa3REcktTR3BsUStqeWkxb083?=
 =?utf-8?B?THVHM3dmdStHV3BQWFNhSmE0OVl4S0RQWis1NGFjL1FRZWVJeVZabmZ2S0RD?=
 =?utf-8?B?MEpaZmxFS2p6NGY1Y0JnL2szQjdsUkVXc0xFai9BdmZwRnRpa3o4bFJxT0NL?=
 =?utf-8?B?UjdsYUJsS3YxT243blVDMkQ3RlI5ZmkrM3FIeDd3MStpb2tEMXZpZG5mK1lS?=
 =?utf-8?B?Z0VHMHo1aWVGdlRvSkdOTEd2NURxUkZoUnpUYngwV3pVVXcxa2lvTkNXcnpX?=
 =?utf-8?B?d2ViMXRnSm56d2VXdFUydXJkU1lBZklDTEp4QURDTnNVMzJLYzI4VC83U0Jj?=
 =?utf-8?B?c3BPSW1MMVEwYUIvN3RyallhOVovL0plZHp4bGhaTjJrSFZxV1pQYjVCMHNr?=
 =?utf-8?B?YVUxL3pkcnRWUWo2RGwvU1lrclpyR0R3bUoyVHd3cXFQQUV5QnUvdURtVDJn?=
 =?utf-8?B?WWpHN05mSVZmblhFMlYvT3hrUHJGaHdIV0JkY0l2S3hOMXpkVEVXR1ZwYXdv?=
 =?utf-8?B?SzBtc3oyNFJmT0pQeWExTUhPUDNxd1U2bkM0bFhxME9hbGFGRWdreEkvZWhw?=
 =?utf-8?B?dHVXWSt5UWN4aWRJaDdwc1pucGxqbzRJRjZTd0loM2NkWlowQk5LcXZrb0w5?=
 =?utf-8?B?RnQzbG8vUmhZMFNMQ0tGS2tQQWZaMXFSM3p0MXpTSmJzQnNwZ1VCYUl6aExr?=
 =?utf-8?B?L2JOQjRBYmE2SkJYUTU3b3ZrUjRnSkxNWU5McUoyb0RZYWpPcHhoWHBtaTVz?=
 =?utf-8?B?UTlhWVowUno5WEErM0thaG5JM0E2WkhPZmdXaHFwN25oVVRqeUx5U1JXTDIv?=
 =?utf-8?B?a3czUDB1WCt5bTF0eHdYTVVnVnNCSk4wMkVFTUJxaStZZ1VZMm5mYk1Qc01V?=
 =?utf-8?B?b1VNWkJscjhZY29xeGdnWFBPbjlTckdtZG85MXdSSGFRYzlsYWd3YkN2RTFx?=
 =?utf-8?B?VU1HVHNGODRXWjNJRERWL05WVVZyKzh5cXRFckRNb1lGYUpwK3FibVl2WFl3?=
 =?utf-8?B?ZG54alVpNEo5bzRnQkNDN2VQSkl6REtDMms0NVBvaU1KL21aMWVKbXhUVHhq?=
 =?utf-8?B?RHMvekhaTVZtQU9iT2d5SXNZSUs1Sm9rbkdKU1VDRElYTHMvaC80Z0VOeHhT?=
 =?utf-8?B?aTZaUUNWL1dZS2ZSczZVVHRGWkNGNktDM0prUEpJSzBKazNCcHJ1WjRjUk9n?=
 =?utf-8?B?Qk1tTFZKZE9KUlc0WERTdG85NjJUd0VnanV6MEg2VGRwRVdrelhIWHhhVnVI?=
 =?utf-8?B?V2JCU0Q5RXJNdzJEYTd3VjRzVjNRMW82SGhnYXdiSHlUQ2hIMXNWcmJKOG5q?=
 =?utf-8?B?aW5lMjdzYTBHdTdqd2tWLzh2czR1ZW9pVFNBa3VpYk5sdjFyRE41ZnZpRVF2?=
 =?utf-8?Q?GzPqi87AfM2WstvI=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 830c3f14-b944-4d97-ad3f-08df569743fc
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:26:19.1895 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 14X5vRPqz6AlebkslqFlW/xAVtlVvkPwuVsVa4fIEJJXxRmd0zBzaPuo8l65Wv+9nwV34cq5D1G7KiZNo2PdNcDMNhDS9ZS3KkaSWKeoQeY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5418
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.26 22:12, Mikhail Kshevetskiy wrote:
> Main changes:
>  * add support for spinand operations working in octal DTR mode
>  * randomizer support
>  * continuous mode improvements
> 
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
