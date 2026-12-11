Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E02606A32F
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 22:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bu4Bgff+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5910740C35;
	Fri, 11 Dec 2026 22:46:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sXgIAIKrh4R9; Fri, 11 Dec 2026 22:46:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83B3140C8D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797029183;
	b=Apep7DDCeGaRwJCbNrXs8IKpStx1DUCaBdDc0dQeQr5cm38ff/nTLa1nGyZ3o3XOCL7t
	 9aaLcwetI8NrI8ZNxHHwgEvlU4LJoixmp+6I4XKT0D7H3KdYobGEYKmZiWnWTGcF8HO25
	 DFetDGSXyhF/ShFEm1fHPLjHHCg9rGBKe7weM5COyLP7grNyfYUWvtDOWB/v3cR4i8cRh
	 kIALwBtSNmgHLtTpvpHHlOOQVOEJ0bCTvISxxpc4g1wbj6b7rD4dqQ5z464Ju+FsXhkMm
	 AZyR4GMUJKpvZszcU9U7pDkF3Gy9mn2hgS+U6onV1O+h4uaCPJOhtJfsmxJbvc0Sbrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797029183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Date:Subject:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=tfXZ2McbvY5C6MweHakuV+HQf8JOHTxcfwY3N5rAH+c=;
	b=BJeYEkcGHnPPImer4iZOyEzw6c1DysAO6ozcixfr3xQ9y1/W9usLJYrS55fJGJDpSEKV
	 ZXhbVMcuXJYwnVI9jGZNgQlleXLOnobomvLxsMQ0c5/PapeYJPmwdSSd913PunvSJUx7m
	 6wKpbOSsgLvOT9pF3Az/FibXuF5H22IGIqwTuToWB2VrRkTcq6fLmUMJpfQfENjx2XppR
	 7BBUEWyvEF6dHFsJ2fjz1SaW3JFIwR3/y3TocJZ6R3nv2V2lkIfJcsgq0e4/v8GCv3kYG
	 bvGqn+Q+qo5VEWeJd5Mn0b6ab69SqB/na7XrZtR2gtfzzLXVS/R4TsoEEzToUi8rIOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797029183;
	bh=tfXZ2McbvY5C6MweHakuV+HQf8JOHTxcfwY3N5rAH+c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bu4Bgff+NZWU33RW5TX3lTtmWxq7MmpF3e7hHSU+kPDUr+XpfS2NoGFw689cyL7xJ
	 7/DW+rxp09EHjEoYHTeeaHSqXo9LtecQjAzt7IDyxRPYqsgN2XWLRBbKKjMbmrV5KP
	 un5h6wyyfwOcwFN+baNouUwzvx0GUWb6I7zjJzR61rFblp8YaJ99uEP1LMq39YO9sj
	 2WeNBBce+cdTm+SnMdO+d5w9p3AQI+XkgCTAnNS1TLgmmJrEVqEvZMwd3MGgEGZcQ+
	 iHg9tCrAJ0ysgDwcNNBArxakJ9pYVct3HL5sP+l6yvwPTsU4z80PmV6nAHSuizqHX3
	 ySYUd8geOO8lA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83B3140C8D;
	Fri, 11 Dec 2026 22:46:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A12A372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8802160B34
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2LROUvwH4Ft for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 22:46:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCA3A60833
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BCA3A60833
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:20 +0000 (UTC)
X-MC-Rep: binary re single
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11020127.outbound.protection.outlook.com
 [52.101.84.127]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-89-3bqERwZLMOKRKhk5-EQz2Q-1; Fri, 11 Dec 2026 22:46:16 +0000
X-MC-Unique: 3bqERwZLMOKRKhk5-EQz2Q-1
X-Mimecast-MFC-AGG-ID: 3bqERwZLMOKRKhk5-EQz2Q_1797029175
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by GVXPR01MB10599.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Fri, 11 Dec 2026 22:46:12 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Fri, 11 Dec 2026 22:46:12 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Fri, 11 Dec 2026 23:45:50 +0100
Subject: [PATCH v2 2/3] usb: ci_udc: factor the endpoint flush out of
 ep_disable()
Message-Id: <20261211-bst-main-ci-udc-dequeue-flush-v2-2-c75ce51f8abc@data-modul.com>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
In-Reply-To: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR2P281CA0106.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9c::18) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|GVXPR01MB10599:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1b61812c-7ac3-4488-a05c-ed2c0da7c68f
request-id: bc3480e9-321a-48e9-4e94-08df57d88e64
X-MS-Office365-Filtering-Correlation-Id: bc3480e9-321a-48e9-4e94-08df57d88e64
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|376014|1800799024|10070799003|56012099006|55112099003|18002099003|22082099003|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|10067099003
X-Microsoft-Antispam-Message-Info: 6HgShlWhRz6z1rfdl10mKU0adQQF/wIuDyDyVCjKEkd4Io1mKxZuSqjPkuXX/QdmFPVCfWzg7Wrm70nnokjkeFNIhmP9XcRN+Gv7XS7V+WDSwghClgcbIqizLRzwKBfC3Ivzz4Na1hWQl/qPTVEpm85cMKYYrvKfigY1XrndN5YvctoNNksxj4Kmvei+kL0lYFBd4OTAgOre3sg2/SSGHf0DBbU47A/L9QLNrxNFwOb1JX14R5iNcP3iCo4pRIBMWAQWod34ONdEgW2bOIC6GnMzpHweagDtBaDuoiA0FishEwLmCWbmRTxjTvE/N7jFw8OTB4r3NZRYB6hiXKNNwLzmj/4v7UErzMVkldLsBo5C++6nyA7cq5aIzTN7c3CDYax2SiyqHDKkIb/qlLvldnWnmiPQpOpqdDl6V94gnCFWphapr/VUQpW8pRAQJMFylB8r7p7xOMfLeFd4HljiCqb0ls4uxQMcSLZkQCEuRM/0tkde1HNFwYenQ/4xS7N7AF68b9RDV7f8eftwK081zdynxT+gUn3pHDD7SQGHRWio2yB7khMtZXtqHm594B9iwICJ9KWuKfLsFwME865gnp7/yGzW3Sbz6dUdWEkxBYh+IVzri4/jBt05DYLgsv1zpM6awQKjkWjUGBfzJvpjpRf6NfJ1VpgMFc088hmiD4M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(10070799003)(56012099006)(55112099003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M0hza0JpMDdlNzB6NnVDSE05emdZSWp2dXFLWWIwL0NiS2xLbWxhSVM2YW5D?=
 =?utf-8?B?aUxXckVyTzBmSFhoZTdGcGdkS2k1eDQwSkhraytJaitBb2RxRVBoZklkd1hM?=
 =?utf-8?B?cTRNTmVzdlBpNGhBRHN4NE1Bc09lUDRxRyswQ1FNcSsxenNnQVNDcitGN1hD?=
 =?utf-8?B?RTRIeDNTNWk3ZCs1clpjQnFBanllell3NUZSRzEvbVNFck5jWk9XaXo5Rnh6?=
 =?utf-8?B?QUdmWStoUnlFcXZEZXp1VTdpanY5dXZ0R3UwUGhHdnFWS1dhdXREMEpCR3Y5?=
 =?utf-8?B?UlhqY3d1emZQRlNWeWVQUDhmMUdSbFM2QWRoUVFoQWNJUVJIQ3U0QTdIbDBM?=
 =?utf-8?B?dit6dmdkdWpHQnRqV21acVFXSmwyazVHSUM1KzRjODFDc2szM01iSzZhLyts?=
 =?utf-8?B?VUNXWTZ6ZW85N0tDZGUwSk5RWUYzMEY0dncwenVXOThreHczRFo1QlpFUXFa?=
 =?utf-8?B?WEJGMVJON0VUeVNaU0ZZeDdTYlc4MVl1QUplejFNN0l6K2ozc3A3OHdzeFN1?=
 =?utf-8?B?UGZURjZIcE5sSkloMEdNc3pjc01zY2xqTml0SmJieG9KVzg3b0dFSnpOOTgr?=
 =?utf-8?B?d1kxK3JiSExBZzFCdkNCVEpBM2ExSUJ2Sk1zNWpWUkJkVzB5R0oyeWEyMm1I?=
 =?utf-8?B?Nm9mUFB3NnRvaU5ZRm9UVUxnZzJxcnNyNHBFdi8xaWN4VWtxaHhxaWxKZ2xU?=
 =?utf-8?B?OUw2a1BvZFBEZTVFaVRaWUYvb2FwU2FSNDBKSExZZUNNM2ErWjhscWllUlNr?=
 =?utf-8?B?YnJWVmYvMTV2LzdMdTErb01jWUh1WEY1NllBelRSTVo0QzdVaHZiMUJoWWRM?=
 =?utf-8?B?K2dONjZuNEJSZ1JEcGRWUEpiNnM4SkV1NnFDcVk3bUl1eHhhZkxBSVNidFQ5?=
 =?utf-8?B?blZwUjViTkYrajlmOFByYy9MNWNCanNyZjBFK1hRT3JoVmp0d2Y3eHRPaWs5?=
 =?utf-8?B?bDRNT0VVODBiZ0tSUW5DdFUzaHJjWVNoU1c2Njk2Y0I5cnpkU0N2d1B3Qmcx?=
 =?utf-8?B?N1JVc0ZrZ1ZWVHNXVTV3ZjlNR1R5VWtMOGxlZEJOTDJtdGJkMTcrbHJoMnhm?=
 =?utf-8?B?Z1MzOG1wU1RKY01CNFZ1YWdmNlRYOGdlUkpIWGp5VVF4OHNxcjgrcXpNR3ph?=
 =?utf-8?B?UlFldUhsK3hGZ2ZYSnZQbmh1UFdNendMZnUrZWNFa2JxOTF6NUFwR3lrcE1P?=
 =?utf-8?B?NTNjQmJsdEVSSkYvQXVoRno4bmtDb1pHRzYzc3F5TU5wZXJ5NnUzZUd2TjdB?=
 =?utf-8?B?azVoWktKVkpXdzNvNzhXQ2xnZHJucGlkTHdnbjV1d2p1aFJRaDk5MjY4VnVN?=
 =?utf-8?B?c29IVktKOW1hYjh5VUV4L0ZjR0VkNVlsekJuZlZzMk9pM3R3WTF3OEh0Tkpz?=
 =?utf-8?B?S1RqbmRsa0ZHQ2VqajcxRExBYWVMYXZpTkFJR0xXTGRsQU0vZXIydkF4VTR0?=
 =?utf-8?B?SkZ3S0tRaDVXTDVjREhvdllPK21Kbkx0cHVsTmJiVWxlNVFxSmdTc21JUE02?=
 =?utf-8?B?RnQ1M1BIUVVwdGJaeVZ2OG1OUVV0bW51UFlnL2k2dXlwYWtrdE1OK1dpZVdo?=
 =?utf-8?B?cUVpZ084NHpIaXdGeG50b2Z2Sm5kY2xHZ3htM3lBYWFzWGZqUnB3T2lta3dB?=
 =?utf-8?B?RnZoY3I0eFJKa1hwd1QwaEZsQVFvNjBSK0llQ0lDbWt2bXZjRzhjUmhOZ1k4?=
 =?utf-8?B?dnlkYkFtMnVQNG1Ebkc2YU9HcUlUUTBXOERCM3lrTHBuMmlNZUQ4cnlxcE5C?=
 =?utf-8?B?Z1picC80TVVxc0sva1FHVHc4Z1B5RjRSU0o4YXJrUEV0elpJdldXUWphY0ZV?=
 =?utf-8?B?SXdvNHA5c3VuVUswYkRPTlFuSGZ4UlVzTU80Q3g2UDgzdWpBejZSTUM0bWF5?=
 =?utf-8?B?cXlQaDhyUE5yTFlud3RYRkt5b3V4VWJ4Kzh5dUpHUVY1amZPd2lhZkh4UW5R?=
 =?utf-8?B?SlpDeTZHdXZ0Z3RLSFI0TlhSbWQ3ZHVNMnZBa2FKaE9Naityd0l2djRMMVVv?=
 =?utf-8?B?V3FmNUp2S09zMzhGZVhrUlJSODdiY0Z6UVY3b2g4WGRGS3dTUURvUitpNWJu?=
 =?utf-8?B?ZnhJalZiYjhDbnJBT1pOdmJ6NXkzWjJ6aTlzSC9UQXVwY0gyaDMwTFBhcUJD?=
 =?utf-8?B?Z0hwTGVtZVpoQ2FvUXRIV05ub2NlWWVia2g1TlIreUJmejdGbW5HcFNEaDM3?=
 =?utf-8?B?QmMzY3VyZ2MrZkt3RVN1QzIvVXBYdEUvNk9ZVDZIZ2lzdW9ZOU1HUkFHRHd0?=
 =?utf-8?B?aEltbW5hZThxN3EwOS9jQ25lU2ZTcmhyOVZCcFBYVHhucjBOeFF1SEc1YVlF?=
 =?utf-8?B?eUI4NlhoYll4UFBSY2ZURGl5dElobUFad1kxWXM4eXVRNExKVXFLenlNeFY3?=
 =?utf-8?Q?qdZS5N6pJ9/HKqtOhnbkQkklzsrD1o3eiRn491fnPEP4s?=
X-MS-Exchange-AntiSpam-MessageData-1: OKNN9W1ENYFmW68nlj+WtJRnnpt/2spxW9U=
X-Exchange-RoutingPolicyChecked: G0Di3t3gB8tz+dsNDyQ2hVkjcKv+j3rjomi/XXX4bL5wYZ7u1H3rqle+cmV0sQPJsIGvpXOsLwDWNlvwW5tT9d82zD6aCa0p571AdYnYALi19gj4G6oi2t3WQaFVFzP6qYcPmlwzM76vyZgrKhhIZddk7AGqokFlZK2BN5kcV+DMLBrJX9SaAD3gh5WyHuRcbhqa1oVVCuZWk7FlyAgW+tCiapJUsO3xzSqtZxqiyRgm7/ihP1fiXuqAMWrfq+Y8Xl/RCESe9aUT8NqXtiDb7vjL8LKFne4fRrzaRB95oGQdU6ugInijWKEewb1jYyRy3ZZEZ9lign0EF3o8QlMY2g==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc3480e9-321a-48e9-4e94-08df57d88e64
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:46:12.3880 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cGjc+TOuxi2rl0CY3EW5DR0ZgE8jWj20rDymysPhyziAC25s0X3yUcqhJX7w6ANoVB1WoaUsOjKZzZtp2gN7kgUToyLYs3P+rr0prptG4d0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR01MB10599
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Bjcg3fnV7imnWHjZ3gRbUiytWDumV7tKjeME-kMYKvI_1797029175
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

The next patch needs to flush an endpoint without disabling it.
No functional change.

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/usb/gadget/ci_udc.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 276e742f486..fc3e789b758 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -386,21 +386,12 @@ static int ci_ep_enable(struct usb_ep *ep,
 =09return 0;
 }
=20
-static int ep_disable(int num, int in)
+static int ep_flush(int num, int in)
 {
 =09struct ci_udc *udc =3D (struct ci_udc *)controller.ctrl->hcor;
-=09unsigned int ep_bit, enable_bit;
+=09unsigned int ep_bit =3D in ? EPT_TX(num) : EPT_RX(num);
 =09int err;
=20
-=09if (in) {
-=09=09ep_bit =3D EPT_TX(num);
-=09=09enable_bit =3D CTRL_TXE;
-=09} else {
-=09=09ep_bit =3D EPT_RX(num);
-=09=09enable_bit =3D CTRL_RXE;
-=09}
-
-=09/* clear primed buffers */
 =09do {
 =09=09writel(ep_bit, &udc->epflush);
 =09=09err =3D wait_for_bit_le32(&udc->epflush, ep_bit, false, 1000, false)=
;
@@ -408,6 +399,19 @@ static int ep_disable(int num, int in)
 =09=09=09return err;
 =09} while (readl(&udc->epstat) & ep_bit);
=20
+=09return 0;
+}
+
+static int ep_disable(int num, int in)
+{
+=09struct ci_udc *udc =3D (struct ci_udc *)controller.ctrl->hcor;
+=09unsigned int enable_bit =3D in ? CTRL_TXE : CTRL_RXE;
+=09int err;
+
+=09err =3D ep_flush(num, in);
+=09if (err)
+=09=09return err;
+
 =09/* clear enable bit */
 =09clrbits_le32(&udc->epctrl[num], enable_bit);
=20

--=20
2.56.1


