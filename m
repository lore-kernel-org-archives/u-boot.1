Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE834606A69B
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zEHs8Lxk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CF0860B59;
	Wed, 16 Dec 2026 21:42:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id twgdZSC9TGjx; Wed, 16 Dec 2026 21:42:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E61A360B42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457365;
	b=fCiJW3KpSkN0o5MbKNsrfLh6ooWJB2zPsebUwSSWPSKCZLzPjfwM5ihIbXEKyquT4J24
	 ydU0gmr/4MkPaLjKHQVDS+yuTJttKcH9S4H+LlO+O1yaqF3kXebl8ayUA/kxUnhkwMlwe
	 56SH3Zukcw98tKespPtMisv6W52JJNWf4eg8kbT4VFVQemPveNWDKTVg3z71GvHG/xQAM
	 OU9DYsxiDGq4UkXCGOxMJD6TKTTtfpIg++QIfJe9KT8apdUQJ/3lMrAMqpAPLXSVI0tL+
	 +qfnJ7pNptZ7ro2gcOyKs93BJsnAB2yBCQ9JG/GXSnagMiRm3rURdLgEodw+mFR24DQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:Subject:Date:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-AtpMessageProperties:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=bwIe0VGTsEbiN/1FA1J2cI+pef2jB0xBfUjm/dxBkZQ=;
	b=SPleNVXkQKjyU/lU9AK+Xb+Fi2uYsRlNzsH8426nUwUhn9f8LlWB/lXlzBtONUnMp4OR
	 MVZoSWp3616Xt1lVmoqK88dwkfdKIPf5Fk6Jynt+rPXXqDhZS9I7jAS6dsKiZbcW7mgHi
	 DIcnfMA8Gj3ovt2URqA+FdvIr16avpR2H4QOEgCn/+8xUTOaPWG3ROfEZn/zPo86tXMv0
	 udjEfHGwd4/kIcM2ZdUkB1f0fR+UYPr2zQDkTdrH8So0mDv+ibbzOkArlUhcjW7rhCsi3
	 cAqX/g+4xUaOr+T9DIEey4mkAhs5ESxagcyUbpwczQHt6nU7Uc11kUgNtriG9wcR/sA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=data-modul.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797457365;
	bh=bwIe0VGTsEbiN/1FA1J2cI+pef2jB0xBfUjm/dxBkZQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zEHs8LxkUicar652g7u0b12HysBgAxXWQb1Y0lK5yH2yJxJSPSzfKBKQ4He1N1AFd
	 1wvNsK1d+W2zrtvgVy1fnuq/sdmhFpUoirwlQg6QI6UoWJJYX7VEiRVXAj7USVUuJG
	 aETOV/6OFwV7kE92DWHEgdfZ7IDpHX0bjIFhqLDoGyFxVOl2/8naHPN6o7RWIpka1G
	 0eBxORoTRpX4k+CkpSjfaa3NXFI1zANPzO+vG7Sc5jUz6zVg7pspGqylKWDuXbtGwv
	 HR8n02RX5bWYEbylQI5gG+JDholhQSbFgS+i0pkOn1hipF8SBE9UFjmU0//nF/+0VL
	 G4NSdOEmWj3SA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E61A360B42;
	Wed, 16 Dec 2026 21:42:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34335F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1AFD760B4A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id euWJNKb3BqjG for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 21:42:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55A9660884
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55A9660884
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:38 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11020088.outbound.protection.outlook.com
 [52.101.69.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-17-fy-quIyINhWPf1e7pmtoAw-2; Wed, 16 Dec 2026 21:42:34 +0000
X-MC-Unique: fy-quIyINhWPf1e7pmtoAw-2
X-Mimecast-MFC-AGG-ID: fy-quIyINhWPf1e7pmtoAw_1797457354
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by PA6PR01MB11975.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 21:42:31 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 21:42:31 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Subject: [PATCH 0/4] Select SPL_CRYPTO only where SPL code needs it
Date: Wed, 16 Dec 2026 22:41:45 +0100
Message-Id: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXNTQ7CIBBA4auQWXcSILYmXMW4oOMgmAqEof6k6
 d2Nunyb720g3BILOLVB40eSVDI4ZQYFFH2+MqYLOAVW28lYM+EsHe8+ZZS6ILV37QVDaSjRY3y
 iJ+IFD6THMWg6Wm9hUFAbh/T6bU7nf8s635j614Z9/wBu2KsgiAAAAA==
X-Change-ID: 20261216-bst-main-spl-crypto-for-sha-hw-accel-4c055f0c72a2
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Gaurav Jain <gaurav.jain@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 =?utf-8?q?B=C3=B6rge_Str=C3=BCmpfel?= <boerge.struempfel@gmail.com>, 
 Boerge Struempfel <bstruempfel@data-modul.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ZR1PEPF000077B0.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::425) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|PA6PR01MB11975:EE_
X-MS-PublicTrafficType: Email
client-request-id: 402aeccb-472e-48a1-9285-8f70204fce48
request-id: bc419c49-f83c-4df5-8e27-08df5bbd7ce9
X-MS-Office365-Filtering-Correlation-Id: bc419c49-f83c-4df5-8e27-08df5bbd7ce9
X-LD-Processed: d72fb47f-f4be-4915-91c7-ebd53299157b,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|10070799003|1800799024|7416014|55112099003|10067099003|261026140227099003|56012099006|261028144727099003|261026121527099003|261102123227099003|18002099003|261022105027099003|261009220027099003|261009223327099003|261022115727099003|261021121427099003|261009223027099003|261009221727099003|261009221227099003|261021123027099003|261022075727099003
X-Microsoft-Antispam-Message-Info: 81bkbNOU/o8P+n801qFu4rl+a2odPRJilCKRVCUTy3AW4nAiu7HZKIJbe2cDCQk6eVBKN/pTdTfZIyc/03TIZLlpPinbte2Uc8yB3KYZwCs6Uk/6ITE5tJTbw/Jw95DLsKNVMHDVThbrjTlPfX1u3RtQuPSUrkn9HiM4j3UGlZ5IERFyYdqxlBfbujlNHRQAQvvY2UmHuKzkNZyuE5jn5TWBm+ysf/Q95uJl7QP4Jkwe4UcqkC8KYYU7fZ8ikOklcrZlFTnrT91A+8MkGsq1IhY/+3l4c8t3H3h9+aHM/p1Hs9A2z56864kD1lvAP3YI52T/S3HLMEgQ1NNrBZjnbQ/qFzYkvX1S9awyuM9vTIDa8IY6o/KCxLlO1Pis2w+/S9EXNYUQRS1GYP71KoawiXOy+bHTiA5+sShlN6EdYU1Eok98bv6hbQdm1RHGuH/FsRtsXc65qGYnAV+iVPjzw7y0he7l28t2v1BDWUgRiwN0rw92Tivel3WfUO+vhzShuuhP/dPfQey4AkGsojesq4oz/+/FlDAdCo/vy156Udkbgr1uingo5rc2YBcPBt53rozo0Z7v9u+fUIjzY6Q2HHKnElmPWcgKRjK11+7wL50JufUtYYl+cwBuj8cbZhp1
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(7416014)(55112099003)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(18002099003)(261022105027099003)(261009220027099003)(261009223327099003)(261022115727099003)(261021121427099003)(261009223027099003)(261009221727099003)(261009221227099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3pTdTJTaWlYVGZHOW83cnR5MDhWa0FWanVpeDBPbkluT1VpekNGVzh6Yk1I?=
 =?utf-8?B?OFQzdFgzNjE4OXBjeVJSYlN3c0YwaGFjcEhrZTdYZ3BFWkhWYkJoOFNIcGxu?=
 =?utf-8?B?RjZ6bGNCaGRrWnRrSzNrREt5aHVzOFh1eVVzbG5CclJlVUlZVnNRMjBMRFlC?=
 =?utf-8?B?TkEwbDNvRVQxbTNrYjVURWFDT1ZsTTdLb3l0THp1eXBFSFhZYzJRTEdGSkRu?=
 =?utf-8?B?VmNkOEtNbTlzWkVXZWZ1WTNMbHI1NHFlM3VWT3VQNFFUWWhJYmxhaWNhU2h2?=
 =?utf-8?B?ODcxWFk1N2d5d3pqZDl2NldVQ3JRUnk4bWpnZ1dDM1djTGRRWTJXSFVVTlF0?=
 =?utf-8?B?Q1FqQkozUlRqSkNXb3NHbWRLdzB2WjJSYThKUlUxRHdkV0s2MkpYc1BndjYr?=
 =?utf-8?B?WE8zd3hmNEpoSm9jdHQza1RFTnVKU2E0MHY1N3VqTHpmYnROYnZ5K1ltUVJG?=
 =?utf-8?B?bkY3WGthSEpUZEFWcFFMNDJMY2lkcWRyNG1EU2hnaUY0Y2d5bHJRTVN0Q3JV?=
 =?utf-8?B?SWtaM2U1WGN3K3dMc1U2Vk51Yk9lN3hXL0ZZZXNrNUtwbHk4ZE96VER1RGhZ?=
 =?utf-8?B?aG1scUtoN1grR2J2V09VSHZQUWUwQUpnaHlobmtNQnhRWCtyeDdUWktMUFNz?=
 =?utf-8?B?YkloVUdMb1hnZjBuQWNReVdwUXJkWWhJem1vUmNXTldLbzhaWlZGczJjelhL?=
 =?utf-8?B?TzZ5d21aWVNsaTBrZnVPMkUwRDladVYvZm96MElCNG1pMDVvYmJsU2NzaW8v?=
 =?utf-8?B?SE50L3UvRlNXb3gzTWEyMERLajVaK2dxZDF4Q0JTdnZRKzMyM293aEx5RDk0?=
 =?utf-8?B?WFNmUURqcUVpS3o4TWJTc2N4ckdoSzFGeHFHYkxpSmdwR0lwYk9EcFkxWkRp?=
 =?utf-8?B?WHFJYXByNE9wWStrY05Gajd6a1piSEx1dEFsbHVmSHdyaER4dXFhMTkwdUtO?=
 =?utf-8?B?aVZHOG9WTXB3MHdHRzB1Qy9nSUlSWmdPUWM4Vk1xRlNtM3ZvVTRJaDEzLzVD?=
 =?utf-8?B?SlRqTTlTV3pSVmR3KzRpQXpQLzVCV2l3Ui80VytoK2NmRWVKZW8rN1VKancy?=
 =?utf-8?B?VWxxYXJNdnlQdld3amI1aVVqUU53VlhxZWNPeUhkZmVZcXE1eWJuQkxQSVBX?=
 =?utf-8?B?RGwrelZ4dTR4K3RwanozTFNSNGdXMGNnNVA0eTI3QUZFcElnZUU3Ry9ndG4y?=
 =?utf-8?B?Y3d5NUphM29NRm8velc5dzkzYlhkcGlFL3RzdndpaUc5Uy9PY2M1ZHpnK1hy?=
 =?utf-8?B?bFZHdVlsWitPZTBKdnhLQlpjei9CbExCOHlzN1BsenIyMnlrWEhBUGd2UHg0?=
 =?utf-8?B?TVJLTm56WGl1RXl2djlRRjVhQ01UVWtrWTRqaDNVbE5SNmdDem1aeFZnenFz?=
 =?utf-8?B?ZVFpbWc4ajBiaWxJcFF1eHNHa0dlM0hiT1NsclJoUDlqSjk3cGRnZmlIaFgz?=
 =?utf-8?B?UitpaDhFM01HeXRwUGphZEdpU1JKTVBGVHJFYzgvc3VHWE9scXljYnV5Rm9L?=
 =?utf-8?B?V1kxY0FWdXQ3cUFuM2NKRVhKRnVHeWw3UjZhWTN0anNLMC9VR2ZENFNxOXFK?=
 =?utf-8?B?eVA1TWhMc1ZEOVJ2MDRQMHU5NitKSjNobE9mVTVXUjB2ZENDZUVWWW11bGtQ?=
 =?utf-8?B?Z3FaUEZUVHFEQjZ5OHcwSkM5TnBmc2s1SEV5bCttVnJSMEk0SnJoeit4WmxY?=
 =?utf-8?B?NVdmZy95QzZrd2MyZ0JDL1M2d1JEcVFOQ0FoaFRMWlpidFYzZkFFUGdrQVFU?=
 =?utf-8?B?U3N6cytMbVBxWGttTFRiOTdGMUplTzVoVTZKMTRLTFFPaVQva3ExYTZJZVEr?=
 =?utf-8?B?ZGpGSmV4bFowRVlIbGV4Z3NoektNSGpKUWpiLzM2N1VrVVZpQmZobUJoRmlD?=
 =?utf-8?B?SEozb0IvU2p1VVRUWWpPNFMvSHBTdmxyWThzd2Y0NnNWSjZzY01rTk5RV3FW?=
 =?utf-8?B?WjZsenRVT2huZVlhWVJ5MEdCZERIcUYzdnkyV1ZtQ21NZjlDSkVuV3oyUkpi?=
 =?utf-8?B?S2dWVW0zanN2M1l3WnlnL3U0VEpIZjlPMVF4emFRWHVJV3pXWk94SFZLd0Vm?=
 =?utf-8?B?d3lza2JtY05mSmpIN095Y25MNldGVG5jY290c2ZtZUlPeE8zQzRZZzFvS1Z0?=
 =?utf-8?B?MTF5UWFKMkJBck5HL3pDLzU0VzVwMU1vK3RJcmMxSm55TEFGb2QyN0ZjOS9y?=
 =?utf-8?B?cmJCSkNQbjd2cGlud2JWNVZ3Q0MvQ0ZvbGFNZWJMSEVCTzZNb0Z4alFqYWpO?=
 =?utf-8?B?MDg5TzRQV3Fmd1lpbW1kcDFGNEhKdlppanNLZ2szUVh3T2hMbml2MVA2MHpK?=
 =?utf-8?B?YlBCR1RXaXVnV0JNQjNDa1phdVo5clZ1RTRNSm9xKzNteU1abEZMc2lrakJ4?=
 =?utf-8?Q?/LYs225eQ/xCHrZYiodJiABoUuLrqaWxLq+xEljntVbMX?=
X-MS-Exchange-AntiSpam-MessageData-1: 6ay5IHlADvvXbCflQFWBVvCZlLqRWKdmcWc=
X-Exchange-RoutingPolicyChecked: n5EvVkNbMbhe89QK+eTbhdMwSz/x4YvPlV77FOfOsclGhEprEloWAyFfJpCOIbGI3990pXOxSBUKEhTheYGO5X8ZocK4FhJWSClezKxtcSohld8J7P6AVTUxQThd/HSsnYGDd/1gaeTC6180pVBzvWg0IS6eTVtawgP9jHWft0rA1drHSYtptH78XFz2vg426GC1nGozdY2RXAHN4VA64NZm8ma2AcAbo0738yiLc3iXH5ur4mW1QSiW+KbMDHvJwxssAUdEpIJs9jkbYpmLIGCHTKbM5IOZOVJzf+VoiNJWIM2iTJm51SFPOmqBuPuhJEnzh0PogdHOOsrKx7P0ug==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc419c49-f83c-4df5-8e27-08df5bbd7ce9
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:42:31.3406 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d0Sc+HZ3XJTDvAEgZyIGfIyc1h0SApP2JpgdXlhW7Gwt+pEdq4zMErxmOIFKLSs12WTcTunWoikQDNr5jgrSH/GdYNH6PLZ2Gm7v20KifLs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR01MB11975
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QXhu0lcuPM1Xr98OPwB5X_t1o3MbZNO_sgRCzJ9YFbc_1797457354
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 92055e138f28 ("image: Drop if/elseif hash selection in
calculate_hash()"), FSL_CAAM implies SPL_CRYPTO on every ARM board with
an SPL. SPL hashing with hardware SHA needs that, but it also puts the
crypto drivers into the SPL of boards that never use them. On
imx6dl_mamoj, whose SPL is within 200 bytes of its size limit, this
costs 4992 bytes.

My first patch disabled SPL_CRYPTO in the imx6dl_mamoj defconfig [1].
Tom asked in that thread for a broader fix, so this series moves the
dependency to the code that actually uses drivers/crypto in SPL. Besides
SPL hashing, I found three such users: several i.MX8M boards probe the
CAAM job ring in SPL, CHAIN_OF_TRUST uses the RSA driver there, and
SPL_FSL_CAAM_RNG builds the CAAM RNG driver into the SPL, though no
board enables it yet. The first three patches let them select SPL_CRYPTO
themselves, so they keep it when the last patch removes the dependency
from FSL_CAAM and adds it to the hardware SHA options instead. With this
series, [1] is no longer needed.

All of these are selects rather than implies, because none of the users
works without SPL_CRYPTO. With an imply, a board could turn it off and
would find out from a link error at best.

The resulting .config changes for only 12 boards, all by losing
SPL_CRYPTO: imx6dl_mamoj, seven ls1021a, two ls2080a NAND and two mx6ul
EVK configs. Of these, only imx6dl_mamoj builds a different binary: its
SPL shrinks by 4992 bytes, U-Boot proper stays the same. The other 11
have no SPL driver model, so the linker already discarded the crypto
code there. I resolved every defconfig at each patch and built the
affected boards and the i.MX8M boards whose SPL probes the CAAM with GCC
14.2, before and after the series.

The downside: without the imply, every SPL user of drivers/crypto has to
select SPL_CRYPTO itself. A missed user in code fails to link, so it
cannot go unnoticed, but a driver that is only bound through the device
tree would silently be left out, and build tests cannot catch that.
SPL_FSL_CAAM_RNG shows how easily this happens: with SPL_CRYPTO off, a
board that enables it still builds, but its SPL has no RNG driver. The
third patch closes that one. If you prefer to keep the imply, the
one-line defconfig change in [1] solves the immediate problem.

[1] https://lore.kernel.org/r/20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8=
823dc76@data-modul.com

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
Boerge Struempfel (4):
      imx: imx8m: select SPL_CRYPTO for the SPL CAAM probe
      nxp: select SPL_CRYPTO for CHAIN_OF_TRUST in SPL
      crypto: fsl: select SPL_CRYPTO for the CAAM RNG in SPL
      hash: select SPL_CRYPTO only where SPL hashing needs it

 arch/Kconfig.nxp                | 1 +
 arch/arm/mach-imx/imx8m/Kconfig | 2 ++
 drivers/crypto/fsl/Kconfig      | 3 +--
 lib/Kconfig                     | 4 ++++
 4 files changed, 8 insertions(+), 2 deletions(-)
---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261216-bst-main-spl-crypto-for-sha-hw-accel-4c055f0c72a2

Best regards,
-- =20
Boerge Struempfel <bstruempfel@data-modul.com>


