Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5797606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dv54V33J;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=KMpScYg1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A355C60665;
	Thu, 10 Dec 2026 14:23:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0m8UoIsBECYU; Thu, 10 Dec 2026 14:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5314607D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912620;
	b=aWG2/GckfNSBUllmheI3QZBMEaLA1Kzs9JpmQRD7rIJxa0Cj8KGTHt1/RY3aMLpF11TT
	 5pLPXTVul4aTUg+t0DdGWM5CRPcfcTcz7nzxRDerslqcSt7n7ApKnfwUGkcyAZ6QX1Sf7
	 nEr66sEia6DoJltmMTeqM91KA2km4UwqSbVHVAL7eVmNg14P+JIMKxA6Jxr9UnlNILr2P
	 4tfD+cx6e3hT0euHQ7shvvrTNORvnbPnKnEbIdUm+LKAYtBEwJncZOCh+8xEEBzhI2Hel
	 0f7NSmiZQLCrQMOPDzP5wlzLSjMha0uws7Nq/JV2kA4VwEoI5kMSuMUv3gO8MAQJjJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912620;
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
	bh=Q2wXyTW4KojE4RtZli25WwaT3DlKtm3Cc6udWUnXe8c=;
	b=GOxP+D9UaQCIyFJ9gi4/pj4ji0hNxGH3His1stgPFUIG1eFqZf7jExDC02t4uYY9dapS
	 ZAOdXzzIIpMu+9EI1HKhMi2BpgLWEAyS0Z3JgxQslTuFiERNWosjRdWuXBpS81lqVZ9qo
	 NKAUb9tPY68pu4Sspaychldnwp+bOOwoJscgNZbOZdVhhUWh68lwZRhV9EIyKkM603b93
	 30ptrHPn7gUeygdcglfaCnPvE1IKJWeMsEHGw9KrpFudOwz0YxCM5a5Ld1NAaTWlnH4NH
	 YHBlMg4yxg5/PcmfjXTuQ51NOxhRZ65652goef0SAOKBcnRYykUdZ98Zp2SYGgnb39w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912620;
	bh=Q2wXyTW4KojE4RtZli25WwaT3DlKtm3Cc6udWUnXe8c=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dv54V33JcQ6qqKiMyAPjbPPUnrcWGdhAbA+GSxxH66qaqFTk+I3ycvt98WZzuCio6
	 YJCCMHluIav/UnhADtbDNKa8qZHGdB6aLrzxTPpi8nOZx16BTLVKo/MdAiZCg/Y+3A
	 fbM7RNd/mHyHBDPe4Tg612+VShmrATyqD+xACedFtpf942xbBXiM25viMXnpXSPmFt
	 CQeDS3rhVbE2/5hugrdHMFPPibMKysbtiZI/fv6rli4ZC8enrJJ0zaDKsZrBS8c9Zo
	 47mHjbVZ4BOSkLVkqkjF99KizR03bFK/wNzoR840hyUjObbxVZvyM4fYFl2zo6ZVmY
	 w6ACD72HYecag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5314607D4;
	Thu, 10 Dec 2026 14:23:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E077C372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:25:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D2813405C8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:25:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UU6qppBCcV4b for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:25:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 00CDA40588
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com
 header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-mysnt-onmicrosoft-com header.b=KMpScYg1
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 00CDA40588
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q2wXyTW4KojE4RtZli25WwaT3DlKtm3Cc6udWUnXe8c=;
 b=KMpScYg16Rkqc+V9cuT11ywdDSTjGRzhgEayyxCJtRjyWtHQhfzjfNChNBdbQcAs8D6B+Hsj7jsP/AjdyPvjSFHkWU7/YLvyTbeUg5L+NQwTjNWTT9ExWwZdfucjtBF15g0kiiEPsIpNNomKyoBpYq267eBruW334lVD6CRwBMU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by GV1PR10MB8705.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 10 Dec 2026 08:25:01 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:25:01 +0000
Message-ID: <7080d7ec-6f96-4571-9274-5aae46e2bc0d@kontron.com>
Date: Thu, 10 Dec 2026 09:24:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/9] spi: spi-mem: Add a no_cs_assertion capability
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
 <20261209211222.3871071-6-mikhail.kshevetskiy@iopsys.eu>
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
In-Reply-To: <20261209211222.3871071-6-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0016.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f1::14) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|GV1PR10MB8705:EE_
X-MS-PublicTrafficType: Email
client-request-id: 80525784-0afc-4f37-860c-1f319b93ec29
request-id: 99cb6a12-e411-4016-efcf-08df56971566
X-MS-Office365-Filtering-Correlation-Id: 99cb6a12-e411-4016-efcf-08df56971566
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: Ow5+9RHjIyPAUJevYfvNa0LNHUY8GrBOEwMxHGK1o+3odJMYWX817cVhTVwFEmgl0871jLvzPU6oR6sngL19j3Zk/Symn7KNSZVm9GaHEzyCZuwwRNObi1kh4R/F9IxE5EB6m4pTxYCVuGaNTsRetABl61HarSF4QQWwiJfLXs2ylb3oVvUVeDTorKqWRc/+ynhVh7BAs+dq9FHB+6T3Fo2k62pnXQ3JsuGJ3pKOgRU70diWKBGwjTZkyKqILlexk+93LQnTBy8Q56yjkQNXFWwXjKKxNZURaYVlRp5eoTKg8sL0Iu5lksMJj1vDjwgYmoOpx4fCyp8SH6pCA9H5vZdDzK8sAENOzfFcWdZ5Lc4Ouz16hhFUZzWyZs8rRWmkomZCY1D+8qTLS/gRSnlVljmVWOTnxHQv1jR20IiXFLD2yd80AN+LdB6K2oN4Gg80ITYj0pO6863mjHbxMham/Cf/iLDM79oWS+BkQFDMtgOtL8Hj7tp77IavF768Jb12MJm2bpBPojzE3mo9nxNjeChT93cvNs4vVgf+LCKwj1EnrcDgZyH3eKM3C4qWfDF8+2dCqwEcJpTgZsuwK6eKH8lmH19QbuubpWdrBFPzjb4e05XLYgHdpNgVypFEwy1UkdvTJoPCm8FyDAYAsHuJF5cwMH/euX+xRLDWVl7nYI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QlY2QnBHeUljWjhMa1Z2MVFmWDVhaU83azh6ZFNVU2VseHVYOHg0S25nVlZo?=
 =?utf-8?B?TWVMeXVsTFR5LzhIb21IbW9QUVFXSjdxU01MRjhiZWgvV2hodng3S0NBMTFY?=
 =?utf-8?B?Z2ZHMThxRVVValo5MWg0ME5IbkpxZXdqb3dKd3dTTmVQNUFqcmtncXBoYWZl?=
 =?utf-8?B?ZjM2REJhTDRGOTdMcWM2TmNBK0xwbS9MZnF0TjMvclRWNVZYY0VEamNEdHNJ?=
 =?utf-8?B?ZTEweENRQldidE80blYrazNBQVlvMnpZN0djTmROTzg1cGpWWnIwVWMvYkNY?=
 =?utf-8?B?Q2N2VWF3dTh2YlZNQ3h3THVGTEhxcGMwczJKRGMrVGVzKzMyRzRFNGl1ZTdH?=
 =?utf-8?B?ZlE1azBlc0dSa2FiL2FkZHBrTnBKQWZGZ0FSZzJ3TDZ1YXEzTTVpNFhyZFh1?=
 =?utf-8?B?bnJ5MmFONW9ma3B5ZldqZkpDM3FqUlo5RFNDNUJMWkNSVE5Vd3c5L3NoUFhp?=
 =?utf-8?B?Rlc3L213ZWJVTUFhSnJhVXZxTTcvQkMxS0ZOVXpnejBqaWpiWitGeVp0RUtp?=
 =?utf-8?B?dUt3MzlyVU9XZU12ZElwUWxvV1BQQVh2ZVZLMnZ4UU5Pa3N0V2hQR25janhm?=
 =?utf-8?B?V2RRTEg3Nkw1QVNJTkVIWHNmVTE0b2N3d0Y4ZHp1bC9paTQxdFZBeCsyMHdx?=
 =?utf-8?B?My9tMVpSV3NrY2N5RTlrdktuTzNtNTlMOEhFeFFhM2pLVDlMT3VQc3RnMXlF?=
 =?utf-8?B?c0dLU2lPUTByM2FvZXJHT1lwcUpSUFBlRVhiaHM5UmJDdDBNd0VxbUxYcUFs?=
 =?utf-8?B?WUVVWXc2NGFsUENXWlgybFR1ZVNZUmhzdGJkUFNVR3lpTGhUZW5sdlpnUFJW?=
 =?utf-8?B?VEMrZlB1SHFvTTJ3REpHU2V4c1dBQmVrbnZlYzBvV3VSQ3RxMkxiZDZyUGI5?=
 =?utf-8?B?SzdNK2tFeHY4Nkk1K0dKczdZa01tbGlnMVJSMzl4VzZ4R0YvbVEwd1MvSVhW?=
 =?utf-8?B?d2k1aUdYYkFaY29OeGU2Q2pJNmRJUm9YOWdUTG1XSVlwYmFLU2M3bmE0UUZk?=
 =?utf-8?B?emJ4bEg0V1BRb1ZHL2pFbmV0b21ORFV0dmhQc3dOYkxjMktEakkxY2FwS2pJ?=
 =?utf-8?B?RDV3TktQL3V6bm55ejZGdStvM0Rub0FQeVdUR0QwTG51ZFJoN3RvWGVqZHlo?=
 =?utf-8?B?UEp1UTVHanJvWmtxVzh4T0lIZDlIZjdCVDYrZVJiWXRJMjRRZmRuTjBELzFH?=
 =?utf-8?B?WHBvS1pSc01CTGRNcjh0UGoyWEZoQU1rYm5lR09SWGVIdk9KN0NNQVNlQlJ4?=
 =?utf-8?B?MFI2eVpVMnI4Q2F3ZWk2bEFlQld1dElXL2hCZW9lMFdIK1hmMnRVRW9HYUEx?=
 =?utf-8?B?L1BTN3pmczNEc05HNXE0UktZL3daM3J2Skk3bFYxRWtUYndZUU1lTU1zckxZ?=
 =?utf-8?B?R1czOWRGb0x2b25YdW1aWmJxb0k5ZStCT25GTHFTVGowMjFJRnhiVWZad2x4?=
 =?utf-8?B?UTRiVURpUkc5cU1LditYMEdwQ1d4eUs2QWdMWkRuYk5oT3djRndHSW5NTFls?=
 =?utf-8?B?TnVOemVRSzA5dTVqcUFzd1phdDNQdzlqNEdoaTNlSlQ1c09XNEIwcnZRTDRD?=
 =?utf-8?B?MDVKN2tpRWY3Z2Mvd1BZeUdzMTVvM2tUYm9COTNIcVBlWEx6R3ZGTzZRMlp4?=
 =?utf-8?B?MEZzZFdpSWtZMmNNTkJ0ZDUwdE5MU3JRZEphQjEvTVNqVVhEYlBBV3U4Rmlx?=
 =?utf-8?B?ZnZCTHNobnlnSEFhdSt2T2NZRjVoOTBVSVhlWTJiSm9LWkVZcFdWZFZENm5G?=
 =?utf-8?B?aFBNSDNZcXBnbk91OTYyUEpGV056SVlOeXl1NjdPQ3VEbzVRM1NZc1JlZ3Bj?=
 =?utf-8?B?RWRUZG9QVUZJY0RlLzl3VU5odll5dG1vR3VDWHV1TDhiOWt5Nkh0cmZUOGkz?=
 =?utf-8?B?L0huUkRBT2g2VVJrdGYyVDRxVjAxaTFiU0hpdDV6NDVqbDlXN0hiSnNhdzBO?=
 =?utf-8?B?ZTB6M2NTWk1reUw5T0pTZG5NcVpPZGJhWGtYc3pBNEgxMDdNakVVMTU2ZFdy?=
 =?utf-8?B?ODFWY3huOU1YTkpOUUNwYldzeHN5K2VveEdUOEduTDQreUd4THRlZzVyUU13?=
 =?utf-8?B?Rmt3dHRjcUJOaldDL0FHamxPWGRkNEhUSzduc1NLMlFxMTlwZEJhd01WVDdm?=
 =?utf-8?B?MlZWa3J4Q1k2MGNlSDRSbHZVTnc0cFNoQW5QV1hZSCtwTXV3TG10WFJvaHJj?=
 =?utf-8?B?eElNYWE5NlFSZG5yN1hPRGtMdS8zQVdHUU1FVDMwUVBUMUFkZkJPMExWUHZt?=
 =?utf-8?B?d0w0M2NNNG43SDFKczZ5WUxwRTFzbmVORmJCT3FZVmFPYVBtT1ZmNnpqbmR0?=
 =?utf-8?B?S1BTNG9sMzRuWC9tSXlkVXZpYmsyd3FSVTJrT3k2aEM4NUhwZmhXNGEyM3E5?=
 =?utf-8?Q?8WgYbMvoNEuVai8c=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99cb6a12-e411-4016-efcf-08df56971566
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:25:00.9850 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VIICdQuc0KKb7chQaHtOZnt7/TsRVN7Qt9npsccENaDbRgmJkxZZEAQ0XIPRwXUVwHNT7XPoQPpKO7YgWtT+HdhmV1KznOi2adRJx3LK4z0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8705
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
> From: Miquel Raynal <miquel.raynal@bootlin.com>
> 
> Some controllers are 'smart', and that's a problem.
> 
> For instance, the Cadence quadspi controller is capable of deasserting
> the CS automatically whenever a too long period of time without any data
> to transfer elapses.
> 
> This 'feature' combined with a loaded interconnect with arbitration, a
> "long" transfer may be split into smaller DMA transfers. In this case
> the controller may allow itself to deassert the CS between chunks.
> 
> Deasserting the CS stops any ongoing continuous read. Reasserting it
> later to continue the reading will only result in the host getting
> garbage.
> 
> In this case, the host controller driver has no control over the CS
> state, so we cannot reliably enable continuous reads. Flag this
> limitation through a spi-mem controller capability.
> 
> The inversion in the flag name (starting with 'no_') is voluntary, in
> order to avoid the need to set this flag in all controller drivers. Only
> the broken controllers shall set this bit, the default being that the
> controller masters its CS fully.
> 
> Reviewed-by: Mark Brown <broonie@kernel.org>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> [Linux commit: 38fbe4b3f66e5b8e2f2ab8e7ca3d912e1e935fe2]
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
