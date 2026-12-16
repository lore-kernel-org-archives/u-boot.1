Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C10606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lCvrqo0l;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=Zsye3m1U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92C398215B;
	Wed, 16 Dec 2026 13:24:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vO9a9c6kRys4; Wed, 16 Dec 2026 13:24:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CF9D82170
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427475;
	b=BJYkcqZEBoEwfW1n2ueR60TQ4sW1k5PwO1XMZYMOCDJCy2BkzScoV7dxbBnFGeeZ0K23
	 UJ8T2qqFW6KZIitc0LDeBUnyi1zx3G34kFen4/yC9WQK8D3tq+VLxX79dVDNB0lizkZWk
	 xVVkgk9jZY29TwzvORbw6cFQQBemuwIwqEPB8tHB4BIU4MAaJss41rWiPhJ/AS9hnxwwK
	 bB1azNy+9QJ8V9pYnL68aleDSL/VyRSL3YBKXaR80R81nle3IkkDgQu4B/WWuIss1sYv+
	 A5xUktcRKgcYWuAqskNg09LvwegsE50GE5TS2qi8+pCbAS2HQ59yGJRyPEfIMnRcuZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427475;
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
	bh=9+zqDJRhzdQ0O6O/FlqFcTXO9M0cy7m67xIRQEM2L0g=;
	b=Yt1MrTKO7pMBSzTOWKmBkJr14SEslz8k6DUmRWHJubtFJPXJpPr9qicuZqYXdmDPgeKg
	 XudPqtapbOJmJ5hhOT9FTIEOd7E97ShR+tFJ5zLyM0gyjQH5Gm7nKXzYUbxS6s32sa6Ho
	 WJZGis6kpXsPS7b8Gx0ZJxpUyw3iIVReTtFElBkMm9bub0rUWLh/6okUHUAJFBnL1R1HN
	 GPlEGslnBEPDVpj5TTe6vt6N6uVhy5PjEELcVq0XRxorvYlLGC8c+S5K4VofZDDWrJXHW
	 XBNDWMneVEj3MACilVd+p19w9taDPOS6oyw6ky1XzPT3Q/R3AM7H3uff+ek9Pecmv2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797427475;
	bh=9+zqDJRhzdQ0O6O/FlqFcTXO9M0cy7m67xIRQEM2L0g=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lCvrqo0lVJKqCIwjT0EfDgoyZ40QJIZgP5u9/hUGV4hsu/FcHyHbN+JXj/CFVS9ET
	 Vm+c3/bKOuiEg9tKoly7trWfG/A0C4N+k0x1QVPlwKXE9ZVqsZpU5O1an8RQt8pSVe
	 GFVDhsysPdBcuNo9PiyGi9PWNXf6QVUECHkGOT7xmp/FmGk0cW5Bo8nzcIuHi+FvWv
	 W6bZTZsJKpY+YrPjE3zcIh6wjzb0SQndH/wV1ggvdHJJxIpHbVL6IqQNYBcWOKC04e
	 MtXxq2nuVnqgJbb8LnCcuWPcck9GpWGMhle2e4leoNiQUH3lB7zJ75ev3C7DsIDXF6
	 K8+UQH+FTzExA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CF9D82170;
	Wed, 16 Dec 2026 13:24:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20AC3364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:55:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0686C40FE3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:55:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dh6g7_w2c3g6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:55:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC30F40FE6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=Zsye3m1U
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC30F40FE6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+zqDJRhzdQ0O6O/FlqFcTXO9M0cy7m67xIRQEM2L0g=;
 b=Zsye3m1UkPW1+PssiPWeVAaaQOq50boLpvrSI+uVs5ca6QtdGXFoMzHoM3y6SEAptu9prZ9UbK0GkdZYFpwmMx1Tgge05ST42NONQVaeueQssOxO7t/33yenGXxUNbqYc0UXwBPJRMj98hQzI/fTGx7t8ku8we/qhaE6PvKBMIg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by AS2PR10MB6871.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Wed, 16 Dec 2026 11:55:03 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:55:02 +0000
Message-ID: <adfcc33d-badf-40f6-921d-27e996f5c8ce@kontron.com>
Date: Wed, 16 Dec 2026 12:55:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/8] mtd: spinand: sync with linux-7.4-rc6
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
References: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, de-DE
Cc: Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>, Vignesh R <vigneshr@ti.com>,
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
In-Reply-To: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0057.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:49::14) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|AS2PR10MB6871:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9b10eb79-6891-4029-a047-006b93ddb2ef
request-id: 6c368691-7714-4b47-d300-08df5b6b6b1c
X-MS-Office365-Filtering-Correlation-Id: 6c368691-7714-4b47-d300-08df5b6b6b1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: e/z+jQ1sK8dg7wbgKhQSRycjGDA8j77i4ntnVogODIvKZZCm2ExOTI7QtByZypbj45NzboP+V7DOslYsDmC868PyIlMz6TRzzCiWMJ8QSegogY8ZKqrXdl4pwHTNOeY4sBUKKtrtKLCqWUID88T0KGB3ZJie1MYm3A9dJnumTXEBqOiTdGegpZKOmmyyGSe5AXUK5zgDM/LWatGLk2EtVeeI/fKNWwzWcK5O7Fe3WZoQSMiV9T4yukxI7Hbt8Y6zzjVLaFXQOK8Pql3e1m18zl8UpOzbY2yb59LiVjnDOQNNx9FBcfR8Z2tLU6nEKWxi/ZJuzTIFTPCd63iXnB3ZDQb9kuVD89FaBIaLsHj0VzxsDxpQ0tULGKifl5eaNvOnQWdKjMtRSrQTZVLHDWbu5PrGHpySe9qXDvf0YuCY1M8wMeROIGkFb1h7Pnmyd7O77DislNSeXMqE1wXmtwnh9Q/MdRzk7p8S7HZoG8tuKsme/SMX87Mwm4ZK4y7DfIvlemJOrk9J7OQ/3luL3OSUx4uGsdZTly5nVYHu/UKFiaGo06HTkJ6VoPq508phguxX03smW1RROJrQ0hckciayndrYyX41xJmut0JDqPSQTtE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3NEWm42ZFEwZW0yYnRIaFhKU0RRZEkvUFoyckZVbGJORlFuYkFKVi9hYVRn?=
 =?utf-8?B?UnV1UHlQcy9sSUVZUzd4WTQvSzlJNTBNNUlTSjR1TlE0T0Qxb256cGJpOG90?=
 =?utf-8?B?MGo3K25tdUFaOG9nTzNCdnlicnd0TUlXVzhFNXZ3RDZUbUs4WjZqdVNDdGZB?=
 =?utf-8?B?Z2NvZUgvOGVBeFF6K2lteHZua0hSbXVCREl2MWRpNTh3ZnBJQkVFTUZPZGlw?=
 =?utf-8?B?N1BqZ0FzM2szM1NDU1FyMFhCN2xjQjNMOHk1Wk0zRXpaWms4U1l6RnVhdmhD?=
 =?utf-8?B?clREUndOMG1aZDNQbUptWUQxa2dxbTlENzRHNlVSeEMwb1JHWnhnVzg2c0xm?=
 =?utf-8?B?RzFlSzIxd1JocUNiZkRNMWdZdmNPM3BOcThBUTA4aUM0MVN2cHFRZTBHZFBO?=
 =?utf-8?B?WThCTnBremlsZnN6ZFJxWXVBbFdxWlVqTGMrVW9VVkZIN2pzdjhPTFdpTlQ0?=
 =?utf-8?B?aGZFUTRGdXdVaDd6VkIrOFpCTFNZakNJZmlQaUovU2pSNmF1MkxaSDRHWnBa?=
 =?utf-8?B?Sy9HNEdiZzhyOVNxVzhJa05tdWxZeFBwZVZHRkhHbHoxTkFOS3o1Z0ttbzh5?=
 =?utf-8?B?TmhKMVMwWUNxZTNid1pRdkNjS3EwVGVzeWRlNFNEK2FUL0ZFTzc4OHJCMUNz?=
 =?utf-8?B?SXVPdlQ5SDBZR2JpNVRnWG45eFdXMTF2ZHVBbVJuQU9xZk5hSjB6SUJWT2Z5?=
 =?utf-8?B?aEZGVTNpS0dUenlXSHN6VEZKVFVHbzY2bDNlaEtobkh3cXpzRDQ4NFozNkRI?=
 =?utf-8?B?SWY4cjVqbUl6RlFhQTlTQTJ0aWx0VENxSFAxVmFNdW5nSTZGMzZ6TzZPTkkr?=
 =?utf-8?B?RkMyVmEyMTdZRlpyZTJmL3JKWmozV1Rma1NOdUgrMUcrTHZ6RVpyWi8rdXd1?=
 =?utf-8?B?ME1CVTIvQTd2YkpTT2dpRUFjRURaSWp6RzZRMTIxMHE1SmVJSHF2a3BiQTgy?=
 =?utf-8?B?alhqdHd4QlFnN3pFZFlzY2xsUU9TMklBZU1mNWRzUjUxSEVBcmxoYkJmRGt6?=
 =?utf-8?B?THV2UnovOElLZ08yNGN0VmE3NFZWSWpaUVVadXhiNkYrYk5lOHFxWWR5M1pq?=
 =?utf-8?B?cERsOHVUZklFVENIR2N2ekNodEdpK01naFhnbTZKdzRMQXZlSVVrc0txNkFL?=
 =?utf-8?B?WHRnUmpuN2hYWVRqNEdqVW4xVzcvY0dDY1VJRlljazJVSkRlWCsvYkFubE9J?=
 =?utf-8?B?ZWMxeitFbWpsMHVnODNPc2pMbmtPL3RPYUNZVUVPbUpjYUlTR2U1RGNjMi9k?=
 =?utf-8?B?a2lLQnN1eFlEbEdSeCtOQ25vUGFhT21XcS9pd2NyQlVkMERsUWlTVEZVTEQx?=
 =?utf-8?B?UFF4TlRHNVd0a0N2NDNTQXVuRXpORTNXb3hMK1ZxTWFRTjhpRzRhWnE5Y1lW?=
 =?utf-8?B?OS8wYkYxRmxEUDFBMGUrNU5qSVlTUnVWdU5EazJlQTJNSnZqMXNwdEdEajNP?=
 =?utf-8?B?SFREVW0zcmdaeENzSGUrcjl3NXg2eGdnZnlLY0J2V2ZqdmViOVdGVU5YZFVG?=
 =?utf-8?B?SHI4YzVHaG5mdjFLanVBaXQ5QnNQdDlDbjA4RkNISHRBTjAxSmJic3JybVpT?=
 =?utf-8?B?VXF1clB4d3ZuVFZzcEFmTDRCSGpGd0E0OXZhZWd5ZlIyQmtVV2ZlQ25YSDZp?=
 =?utf-8?B?WVVwN29va2JmRC9taFZVa1NGU3dtTGF2ZnBNWG1jc09Ua0ZOVXlOVW1qZmVG?=
 =?utf-8?B?TE1XTlk3VE9BTFJJTS92ZTZsN1M1bkt6M1c5WkJVSTQwcHNXZEp1TG5kclJN?=
 =?utf-8?B?bkZRUnc1aytMaWQ0V0hEMVJ2M3N3Um1MWXU0WlRRKzBOZ0EyMVQxL1VvQkc0?=
 =?utf-8?B?TWZUN3IxcGMzdUVVZjZBY0NQeGdjaEJtRUpUODFRVDVucWdzTFAyVi82RENE?=
 =?utf-8?B?b1pmZXpRamNLZDQ0NkFYRUxjaVpkL2FXSk9vK3pHd3FwdUpCVnJQTjFFSVZt?=
 =?utf-8?B?N1hJcFIxNkhQZGl5bTA1NHA5OStzQVNhcFZjZUJpcTRHdTd0VjkrWWo2Q3dH?=
 =?utf-8?B?TlFXbVN4YWFxTVIrbTJmNGxiRTNERXlXZTFwdEpsOUdXb0luSGlhRE5rc1ZH?=
 =?utf-8?B?aUxzZU9FczJza2pvN1F5R3A2NFBwS3BaajRWQzRaQkQ3Y2Q5WVIwV01rOWZV?=
 =?utf-8?B?TCsrQkpqcWpZMTh0dGdsUXJPZmtHSVh6SCtlOU11TmVlTGFkRFVxMFdITVVH?=
 =?utf-8?B?TlZqTGd6NG1Oc2RyQmt6WTU3UGx3TE11eVB6ZjJRZzZEbENUb1o5MkNKd0xo?=
 =?utf-8?B?bU1qN1FJWHhrUXVLRDMyR2xsYVh3QzR0MmxUR2pma01vd1IrVXZ4OEdjeFFX?=
 =?utf-8?B?Rzgyc2NPQkxrWEJveDU0bWJwNGowOFpza2J1cCtXMFVRQmJmazFhcjFHRStQ?=
 =?utf-8?Q?m3FpF2q2W6t/Ky6s=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c368691-7714-4b47-d300-08df5b6b6b1c
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:55:02.8958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WKHT6iBpuIp4NBlQAh7u1H/15pzq+yz+TklbX038rX8N9SLE2sOUneaqq96c7iITIWMRmne8154zWrxzy7ChViU1fz+YBoXulwdm1MFARHw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6871
X-Mailman-Approved-At: Wed, 16 Dec 2026 13:24:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mikhail,

On 10.12.26 21:39, Mikhail Kshevetskiy wrote:
> This patch sync spinand & spi-mem code with linux-7.4-rc6. Here is a list of
> major changes:
>  * spi-mem: capabilities were added, so spi-mem or spinand drivers could check
>             spi-controller for support of specific features
>  * spinand: continuous mode improvements
>  * spinand: octal DTR support
>  * spinand: many flashes were supported
> 
> Changes v2:
>  * remove dtr caps from atmel-quadspi driver
>  * fix issues noticed by Frieder Schrempf
>  * update patch notes a bit
>  * split spinand driver update on 2 parts: core code and fash driver updates
> 
> Changes v3:
>  * fix behavior of spinand_randomizer_init() to match linux
> 
> Changes v4:
>  * sync spinand code & drivers with linux-7.4-rc6
>  * add 'no_cs_assertion' spi controller capability
>  * set no_cs_assertion caps for cadence-qspi controller, so continuous
>    reading will be disabled
>  * restore possibility of odd len dtr reading
> 
> Changes v5:
>  * join 1-st and 2-nd patches, change resulting patch description
Did you see my comment on the v3 thread [1]? I'm still worried that
there is a regression. Can you double check and provide the suggested fix?

Thanks
Frieder

[1]
https://lore.kernel.org/u-boot/25671ae9-9267-49e6-b64c-7a9f92cb6013@kontron.com/
