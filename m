Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBEF606A32D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wEZcq0iL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB50760BBE;
	Wed, 16 Dec 2026 21:43:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cgceFnXETSAV; Wed, 16 Dec 2026 21:43:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 00ABF60B53
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457393;
	b=rL66v/ATM0ROnq/5SLB2v8PBN21/U2YyG0JoKUYjcYhMErEypWp9aZ9JZd/aGBr74Hbb
	 eLZ2Pd6P1GL3IPkmGinYwZ7WDQv3WRKK8C6l8FYYOHUMtMw60sitXACTnZhA/dloVv3NY
	 WqMhQtD/UQeZStVkHf6m6dG+s4RG23N/ZeECXebtoDt4EJab1Uj+sF0xibDo7ICQ9Fy78
	 4sSoQ7losrYn3g1pvC9VSy06XOzAEVto9vjnYWFYhmk1d82+yUCITEQ7Jop4iAVPUMNba
	 proepM9UH16+qXTwzSV7Se6yzGv3iKWGaWlUMqcdaa1YBH+MSUNabx6tPrgqir7vmDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Date:Subject:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PX/FTweoX6BTTfdtA1DdalQyfJwuCK9L+uS3kDrF6EQ=;
	b=rgVsaXe0Lclh23YcZqjLq+zwwF6leNnBqSDN0Ad+do+3B+nWn+rLYIgM2UZlFmOBqHcq
	 Q6itQpR0HoB4ELBk13RQq4CCM765ktbeVDwQG8F5Tc8g06saVawBqjGfCVCmhC0nw8k+o
	 IleWGwi6xNWb0yRNkoqzmAEcoad4u5ST6F5XspIuH7ZsltdBFS0Fhgse71/ACR6ac1Bh6
	 CLihUj0QgdNDLURGxnD+7gyZ7l3MVZHHO9fYq1l982wibLBPVhjuV1PaUXgfx9iSCZsjB
	 q0XHAcser2SUF8LELBMKUzQeAKekjEY487F8Rigfn4zQ1Uj7oeo2vxLmPggkaVeG3YQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797457393;
	bh=PX/FTweoX6BTTfdtA1DdalQyfJwuCK9L+uS3kDrF6EQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wEZcq0iLU22zuZgs6mCqIZ0EcsD1Z9P0HqoWFC8XATMzp9U+RbbnK7/o+evcXAiLz
	 INo9mlsn1LRZTK1XCtaLduA2x6c1KdOs2L8RabYI3aNnPVTFy9xX3crN71hcWcCVog
	 3c1WI53F5wYBouK3jsEd3LrcqaCTSkDwMD/aTtYLKjRthWOeqAEcybdA3WY/OiJcqt
	 DhoLYAPzDPLAy2cgZxOm0cY/yIr5Jb/p/WePXmGpRQaaB8VUov8ZF6xnXT81YUfQfS
	 EUw6mbISA3K9sV8LIsPFOS4y3MTKGC2Z5TN/hSkoCrC6NocTill80r6J4GVHB1qpeZ
	 Ke+KYTkftk3Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00ABF60B53;
	Wed, 16 Dec 2026 21:43:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6F9A2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:43:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD48540BF5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:43:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id osdjl-aMDSq6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 21:43:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1780E40B34
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=194.104.111.119
X-Greylist: delayed 101613 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 16 Dec 2026 21:43:09 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.111.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.111.119])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1780E40B34
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:43:08 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11023085.outbound.protection.outlook.com
 [52.101.72.85]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-8-ehDyAaM3OeeU3ZvIZqkoHQ-2; Wed, 16 Dec 2026 21:43:05 +0000
X-MC-Unique: ehDyAaM3OeeU3ZvIZqkoHQ-2
X-Mimecast-MFC-AGG-ID: ehDyAaM3OeeU3ZvIZqkoHQ_1797457384
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by GV1PR01MB8642.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 21:43:00 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 21:43:00 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Wed, 16 Dec 2026 22:41:49 +0100
Subject: [PATCH 4/4] hash: select SPL_CRYPTO only where SPL hashing needs
 it
Message-Id: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-4-7e05b30f6bc4@data-modul.com>
References: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
In-Reply-To: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Gaurav Jain <gaurav.jain@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 =?utf-8?q?B=C3=B6rge_Str=C3=BCmpfel?= <boerge.struempfel@gmail.com>, 
 Boerge Struempfel <bstruempfel@data-modul.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR4P281CA0061.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::7) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|GV1PR01MB8642:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5e417731-a3d9-4112-94f8-f467ab3827b7
request-id: 423224ab-e49c-4a98-a0c6-08df5bbd8e43
X-MS-Office365-Filtering-Correlation-Id: 423224ab-e49c-4a98-a0c6-08df5bbd8e43
X-LD-Processed: d72fb47f-f4be-4915-91c7-ebd53299157b,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|366016|23010399003|7416014|376014|56012099006|6133799003|18002099003|22082099003|55112099003|261021123027099003|261102123227099003|261021121427099003|261009221727099003|261009221227099003|261009223027099003|261022075727099003|261026121527099003|261009220027099003|261009223327099003|10067099003
X-Microsoft-Antispam-Message-Info: xOwl5u0VzrSWhqJpg3bg50XuwkEsriI56I0bfHQk2AxwPCmsB5t+b7xJvtwzNlC97O+c01+VwpREfTrNxU/KoHBMxhdbWFIPM6lW8wxCdBjU7QCuqCXKgEBQr0g6cSkoTle0NpsQcnGbyb225BZcKs32VYM3X4ppCsortOyycXp5abYCBeD0fePZl3g2nHBvpK+qpHj8GHOsF0mZP0OShiElyaRvj1cruYMZODUvMTDjyNyuGTHKWN3HmzObAQUdKEFeCVjISdzIFxulLrtbwxvGWSgBWm1rjEGMkejoGD2Qvckp2eTx2kbthsUKtkRoPgi385RtEkyZiUS3+VGLa2aYJiVDOfSmYMt2M15gvECiy/VGrxCkX4Ih+IwUDYdHYhbL8BZMDlTr8+Dd5TYS+bJORZ/6s045+47W26lLa8hs1JIfsJKEUTs50PjpVp3uISDEsTa916cX+ZmUdFUh/9trgxjq7638loMxe5h4/C6EaDfa/2PO0CvUzJjratpOAj+zxkXV3cXputeOmH1k7IWTLxuG+3IR5qXfmDRVgC5QhIidYnjFzYTHdqqL1OtYE/ohjGHkMn+8Nl39dHZOfQhp3exvLE+wktaoYyrcZ0sa0ApfFo2scn41buEOyRCVf0rHZUG8HQLTf7l9xVUQi5jcAkiSzVpZz/9+sxPLLHI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(7416014)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(55112099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009221727099003)(261009221227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261009220027099003)(261009223327099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T1Zua2d4aktoY1hTWUw4TTlBcjUralNQSTQ3OXdITi9aYW5FODFxZENicXBG?=
 =?utf-8?B?TmdPYzd1NGR2Q05EUTNSQmoxYUlza2l5REVFb2tlZGs4eU5vd2xrdWtqRVdm?=
 =?utf-8?B?dHB2dDNiU2lMemlVSUtScER5SUxpQytyZUJDZWF1bHhTNnd1dzZudFg1L2Q0?=
 =?utf-8?B?dDRuY25HeVNlakcyT2JjaFJ5RExSRDBWVGZOYmw2OFZQVW5MckN0cFZTZFZo?=
 =?utf-8?B?QjhVNXJoSnhORmVpQnZmQ1JWUzFaamdGWUFxN3pMZGxMZHlSNjNncTc2SnBN?=
 =?utf-8?B?V0dmcHlCRGNPRzJVNFdab1V2aUZsOXBTeFNweUpZekFiakJZOUZrRFFLY2pW?=
 =?utf-8?B?UEs0OXpxQ1krZEQ5enpJMzhIVmJadElFRHFneWk0elFSaWJnc1graVJVUzdr?=
 =?utf-8?B?N2dlRW9iSnhJSDRzMXpHd04rZTVORW0zOGQ4L0QxTmw1UjJ3bUxPQlJNdFFR?=
 =?utf-8?B?d2w0MzFob2YvWXZzMWF0eW85SGl5UFRiTTkyVFVUSDdtY2tjYlV1WHRaSG9W?=
 =?utf-8?B?bit4WmFnZlhrNjQybHlGeGtEaGIxemF4QmJ1aVJnTXZFUmhYVzNkYzdueGh6?=
 =?utf-8?B?eW8vOThMb283dHpqam9UQ0dRbUY2M3NNUGhHODEwRkNqOGlBaStrUG5XdEJF?=
 =?utf-8?B?KzdIQ1dnaHZySE5Lb2czSnk4ZlVPdlR5cHFqSU5aZnhVZTZ6eEg0VFRKc3hD?=
 =?utf-8?B?OGkybDBNNEtIanNRaktnNkRzdEpYN3VwaFkrazJGelQ1ejZGVDVzbmtQaGEz?=
 =?utf-8?B?WTBVWC9iRUV2MWZZT3A1Qk1TRWxWRnljODQzOVJPVFptWjlIekxaS01yRkNO?=
 =?utf-8?B?QnN4Qi9GKzN5NkhnOWZDT1U1WXpVRVcvSzVkZThKbzhBQmU0b1dTTDA2NVFp?=
 =?utf-8?B?T1lldmhWZFdVTHAvQWU3RXdhckpwTWlhZ1NpeVAvYlZJZTNXQ1NpTmZhQ0pl?=
 =?utf-8?B?VFphVEx2OHh6dWhKYjR4RW1oT05qdlhUVVNDbHNDUkY4aE5HZXNBSC9VZC9m?=
 =?utf-8?B?WjE4eFRMRjdFa2lNdmdLWFhxTFFOMW5IS0UrTDBNRXlvZWlPZVkrZzFFSnRN?=
 =?utf-8?B?YU0zSEppSVVyN1piV1VKdXk4TGl1eUVmYkFaaUhDdmlvMi9aV2RKVU81amEr?=
 =?utf-8?B?NG5hSUorYTB4c2V6Sy85K0U2S1YrR2pxK3hPazV6dnA1ZGQ0UExxZ3ZMYUQ2?=
 =?utf-8?B?RUJ6SzRyNGtoTEtjOW1ZSkFodDJrUnhHdzVQNVNvaG9HSmprMS9DMXZCcStv?=
 =?utf-8?B?RjJEeWhVUTdLRE9mS1Nxb2Z5R3lDb1JIVjBLdHlzVU91OG5hZGpTeDZtbDBs?=
 =?utf-8?B?a3lLRUhIZWpxdHFWOCs0WWJSODhNUUI3NnYvTFNiQ2VZSUUrQit3YUJjM0U0?=
 =?utf-8?B?bVRzK04xTW5VS1BmcDNaYk5acUk3MUVxS0w0RFdHZmhTTjN2UTNzYjhTMEJs?=
 =?utf-8?B?bFlxc201RFFIeDRFU1RpVDZ0TUE0RlRQOFdRa2I5YkREVlFDY1p0aHpxUFNo?=
 =?utf-8?B?aVE1MlAwWkM2bnN4ZGxSa1JsQTZJNVNkTWN6RkEyWVQ5c0UvbVpRU20wU3E1?=
 =?utf-8?B?SzI4MVlST3k3K2c2VWt3Q0VUV1NYdmMzeExkRFhiaVM2SXdYYmg1elgvZExR?=
 =?utf-8?B?cHgyME1ZMk5HMlRlVUhNVjdrWFhjTUVkenlNS2VIMExSWWNOdWJIc2NPSUIz?=
 =?utf-8?B?QS9CbFNvNGFlOUhjTnZaMS83L3FpdlZFT0t4bDVkTU9XQitpSXR5RStjSnMx?=
 =?utf-8?B?UThSMnRoengrV3V4Qlhjd0wzNVV5RXBoVzhROVpUdEFGTG5DQjdwdWVCMW52?=
 =?utf-8?B?c0xSVC9lYngySHNjWUpZUE1SaURGODJhMElmQ0Uvc2NndGdUUk44eGFzSVVh?=
 =?utf-8?B?ak1BTzBBc2ZyN0d6VGJ4cm1QSFU1WUxTcldSUGlYOTZQWVo0NkdYbDh2UHZ5?=
 =?utf-8?B?V1JhVThrTFVWeTNZVlZFU1BQc09GUVlVR1JJVDE2T3lzRDJxRlBYc29WUmRn?=
 =?utf-8?B?NUhhT2ZsbTJua0hjNnR1MFM2UmUwN1BrTDhuTk9WTFRPZU85RXA3VXpZRFBz?=
 =?utf-8?B?MlM4YjQ1ZnU5blIweVp2MTZ4M0FQRGgrZG9lNlRWOGhEM3RRL2E4dmw0blBT?=
 =?utf-8?B?MGxNR2xCWGZUNlU4cHd2dWR0VElYaEQwSXh3a2dINHpzbkJIeXlWYjBRNW1t?=
 =?utf-8?B?aHRSejQ0a0VnSm56WjdjRTR6Y2J2NUh2NHNmdkgzQ3pDamIrdFcwVjJLZm12?=
 =?utf-8?B?aTZSRkZLelA4OGhXVXBBUTVlaTR5NEY2NnRjbys5TW8xUkdvWmxEZEZUemZB?=
 =?utf-8?B?U1U1dHhiNVpPcVlTTVZQKzBIQ0xvOVFGM1F4dzZKNytSaHMxakprMnpXKzRW?=
 =?utf-8?Q?ARQ8R0nvWR7nVnBi1A+JpP7zyMjzxNm+YjA8IxdTyFUAv?=
X-MS-Exchange-AntiSpam-MessageData-1: Wjvxj4xnr7G08r8lZQs/d2pUHwTLvyH5wf4=
X-Exchange-RoutingPolicyChecked: IU6ZsLfiKT9CEP5Jh2hs5NwQdPwNYM2hlWQySclLgpvJ9r2/30mN5jEyx4SRASlBfQNdyzQX+zooaXbWBRW+rZdaFpdlnJYgS/9nTnUZiJTtT80mk43yv+Kv/KHqBeS4YTlj99mu/8VguxzDPrjK+R1X09htk0FoQYgTOYw2jiEkpuQdADyIwe8c4Pl/NQxKcGtXyhfdb474mFpwH7bKn6OEFcmqac0sy9HbE//WHwNcQ03tkrtXy5yyAURXiXhXVOZMni6OGI5zF7fhvbjgqvnYyWYppJiUV7ZTt/ANvQM7vsA8xFzB87PIYfhjiGh1SfayRQFzAMkY0ksraA2H9w==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 423224ab-e49c-4a98-a0c6-08df5bbd8e43
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:43:00.4133 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HFac3neUN8o/ma7Hu8qpg92dxNS8RZCK3icHDrsOJ9lkti1I6/jJ3jG24pCWBxQfiKQzmLwqILat4mBsnXoWNvBtjQqtG81xv/mLdVTI0HQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR01MB8642
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gHnxTEqoNStNYf2rAo9x5v1xa2WbXhZJvrhkS94Urns_1797457384
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FSL_CAAM implies SPL_CRYPTO on every ARM board with an SPL, because SPL
hashing with hardware SHA needs drivers/crypto. Boards that do not hash
in SPL get the crypto drivers anyway. On imx6dl_mamoj, whose SPL is at
its size limit, this costs 4992 bytes.

Drop the imply and select SPL_CRYPTO from SPL_SHA_HW_ACCEL and
SPL_SHA_PROG_HW_ACCEL instead, as SPL hashing with hardware SHA does not
link without it. The other SPL users of drivers/crypto now select
SPL_CRYPTO themselves.

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/crypto/fsl/Kconfig | 2 --
 lib/Kconfig                | 4 ++++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/fsl/Kconfig b/drivers/crypto/fsl/Kconfig
index 80a67839159..c2dfceb7f92 100644
--- a/drivers/crypto/fsl/Kconfig
+++ b/drivers/crypto/fsl/Kconfig
@@ -4,9 +4,7 @@ config FSL_CAAM
 =09bool "Freescale Crypto Driver Support"
 =09select SHA_HW_ACCEL
 =09select ARCH_MISC_INIT
-=09# hw_sha1() under drivers/crypto, and needed with SHA_HW_ACCEL
 =09select MISC if DM
-=09imply SPL_CRYPTO if (ARM && SPL)
 =09imply CMD_HASH
 =09help
 =09  Enables the Freescale's Cryptographic Accelerator and Assurance
diff --git a/lib/Kconfig b/lib/Kconfig
index e86548985d8..aa9def84668 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -773,6 +773,8 @@ config SPL_SHA384
 config SPL_SHA_HW_ACCEL
 =09bool "Enable hardware acceleration for SHA hash functions"
 =09default y if SHA_HW_ACCEL
+=09# hw_sha1() and friends under drivers/crypto
+=09select SPL_CRYPTO if SPL_HASH
 =09help
 =09  This option enables hardware acceleration for the SHA1 and SHA256
 =09  hashing algorithms. This affects the 'hash' command and also the
@@ -782,6 +784,8 @@ config SPL_SHA_PROG_HW_ACCEL
 =09bool "Enable Progressive hashing support using hardware in SPL"
 =09depends on SHA_PROG_HW_ACCEL
 =09default y
+=09# hw_sha_init() and friends under drivers/crypto
+=09select SPL_CRYPTO if SPL_HASH
 =09help
 =09  This option enables hardware-acceleration for SHA progressive
 =09  hashing.

--=20
2.56.1


