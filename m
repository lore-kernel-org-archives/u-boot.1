Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71CF606A339
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E3H48H/d;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=itPwxNBv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 679EB40520;
	Wed,  2 Dec 2026 10:48:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G0tH7KKcQZ90; Wed,  2 Dec 2026 10:48:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D2D240903
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796208495;
	b=Pptxls8p90mcrxy9utbOrAOX7obCc1SLamRqEYhGbm6zw7LwgzFPnjJ2Zz7rd0FCgF7s
	 ZN4P2TiR7ogKUJMWMI/ZNi2XpsTr20Fea1RO3hcOZWr1kKdA2Rfgx20WuFPIXkBVsGZTK
	 SxoCaOC1EXIKB5dHOIHVfnq5j0ACGYMS9TVhwPUZdiFw4o13WYXj4O4vYeqkNLlrQWeWk
	 SzVN0oIvvqA3UpD3USIpRr8LfzaR6ikIGxy2/zImNicBoTys1aU3NPZlFlJp3lFOGnhKn
	 b1hoA5iE0JbJfrWwJvcflkQ2SlhanhCYfH6DvpBboIxIuZToVSl875UTwGFY5W/TILA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796208495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AsoWqsNgbzTvjG9WBlTX5v64dBr8+/pV5ZIvBWvwZ8w=;
	b=XT9ZSTqpa/0WCowT0A2asx5fLFt5JF8iPMyDCyp/GayoXFKzzzIhM1s0irirNqHvdJ/X
	 3fFF3F1BVJC2mU5m2nw3zIKFAP5FquAKvNLWqXxBEQnzBq0YmMurWE5Q2v0OzNlkMRMtF
	 QpXI9GdbQL9Tz6K8ZTtsL1RVFveive3jwuYeeBso1pit1Zp9yZGem5+gFnWEvqXpUG4Tf
	 d+KF0EFHMlh/leuAHafVrn/fC1gN8EgdlJZEY0yu4GRY8Il1tPsPUMG6r9u5g/dOeSYnw
	 biWsxvTQk3sAA61V1zsMgqaAa37yTfMfR/tEfUrfKx5ZnpiFnzHA5ty0y1KyZCw/sbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796208495;
	bh=AsoWqsNgbzTvjG9WBlTX5v64dBr8+/pV5ZIvBWvwZ8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E3H48H/d3c4zN6cqUGnZwbWN78ifMpXKkTos8ufYpjlcV/Gyv6LB/ZIAZR58H1GUV
	 ehAq7/rLFGGHBHyawkkepiriwU+HPoxGSRx7hC/7fR0C4E4vNQpZtZGbI4cPYh2Vtt
	 z5RCrOUMg2PDzOQvJHldQr5Zlj4KauQ5MMwkXdHHitEDoXr/HC68RgzUvi+UYTgwQ+
	 BGN6OxD3AVXPtP5Wue/odnmE6Z6W0WG+faQjTn/7W9DCSLaSawY9+V2h3lHMy/8PF3
	 OfOVKAUf1+zU4+32Ome0H6B597kNVoUvzx9rRA2+fJbJmCenyHPZpdFyHYAZd7yJDa
	 kH/9dIWnVpGKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D2D240903;
	Wed,  2 Dec 2026 10:48:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E5A3E4C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:48:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D792240479
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:48:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O9TfaBFD5hxW for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:48:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9E6440179
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=alice.guo@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=itPwxNBv
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9E6440179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AsoWqsNgbzTvjG9WBlTX5v64dBr8+/pV5ZIvBWvwZ8w=;
 b=itPwxNBvpkatpydV/53uhdzoL0clzJsAPK/nNqm1+0mkUrySFP2FtIdbNx5DwZlb7MrVrOG3EJhkXAPs3MHTsPloUuF1F4us7HVZwo07hI52/wulsHqeMApwTVLm0wYFkUy8mIiPelPi5yuHD25T6J3a326Ja0M+OB+SZeRmI2K1GJ4pB8qBVuFEL+NmfXl3erQNOTSqmHdC11hxn5cc54XHMkFqa1t0HFVe4cyzxw4uKcMQs3DME5Ehb23cuEv4y/yEl4kIIZiQak9g7lJa6lpz24TJg5u+0SRqHV+pJY4WH6WkwOQHY5cG9LpRXrxej/lbnCs1mX8teOXNXnNY8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM9PR04MB8114.eurprd04.prod.outlook.com (2603:10a6:20b:3b7::22)
 by DU6PR04MB11134.eurprd04.prod.outlook.com (2603:10a6:10:5c2::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 10:45:42 +0000
Received: from AM9PR04MB8114.eurprd04.prod.outlook.com
 ([fe80::cab0:e4b0:6be:b1d1]) by AM9PR04MB8114.eurprd04.prod.outlook.com
 ([fe80::cab0:e4b0:6be:b1d1%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:45:42 +0000
From: alice.guo@oss.nxp.com
Date: Wed, 02 Dec 2026 18:50:35 +0800
Subject: [PATCH v3 2/3] arm: dts: imx91-9x9-qsb: add U-Boot specific dtsi
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-91qsb-v1-2-6b43e4a1821c@nxp.com>
References: <20261202-91qsb-v1-0-6b43e4a1821c@nxp.com>
In-Reply-To: <20261202-91qsb-v1-0-6b43e4a1821c@nxp.com>
To: u-boot@lists.u-boot-project.org, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, 
 Joy Zou <joy.zou@nxp.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Joseph Guo <qijian.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>, 
 Vincent Jardin <vjardin@free.fr>, Alice Guo <alice.guo@nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0024.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::11)
 To AM9PR04MB8114.eurprd04.prod.outlook.com
 (2603:10a6:20b:3b7::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR04MB8114:EE_|DU6PR04MB11134:EE_
X-MS-Office365-Filtering-Correlation-Id: ae1f1b0d-550c-49f0-ef91-08df506169b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|19092799006|376014|56012099006|10067099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223327099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|18002099003|22082099003|11063799006|41080700001;
X-Microsoft-Antispam-Message-Info: 1hhO7bcfUOuEaysAPUwg6aEh9mNObccdvIuXFykQ3esXjP4LZhRSO3OcJkPQqQVSV0sAbVbwrN0geDNbvyQ+N9JgCFdMTkhlJJl4zOgGcmQjwMzmc4flJXF7u9vdR7feWVw8xlcYJdjqxqU0RDKCN0U/7sM6h+5V53Rv8FfxBp6iUMFGYzKe6I8DiZHhtbd85bYnd5pIp5Wnc6Rjy3FMfo93aVEf1UasfioJzvA13UmyL4W98YwEhpFW40eD/jEq3Vig0e+MgbkZk2UvhWdQJgEy3exY4tb5jYr0HHC4/y51FUUldsQtTj7zz6opJsp3p2N1KJJ7J3FupGjD2M4vyPfIK/dqaX2MZ4i9qBmGCZOTnq/aZJl4SlYaaJBV/n2bIxKd3zBxEfIiBS8SxS+BYlK4TypZtpq0pjQB6Y+8pJEVVMrkqeStbmk5Bp1G8uXFUovr7u3edpDcr9Pshqy4w3BU/CUbKx5Ng+TYRA8ZvyJgmP7qPIcsDv5P6N5lcxlOEP+TYn15cKu/13rwx4XqvgsIUvVQVeWvxBU1yQdFTdX8zzL42FBAIvriC3P4cvdnkFke3Pu3ia/6HAh4tSEoXLYRTqSnuI5QTojpmTSKZdWqa73I/N35i+dVZGfC/HB8OiX/7TFr6Kwx4gsmIu4IfQQMnNoXHCdjnRu3RZ99ok7mnl4CUmga8BIws1lbr2k5LbvEHh+ClF/pFbvo6b/9rcIaXBo5cIwUjXmNkn2kWg0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM9PR04MB8114.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(11063799006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVQ5MnFkejdOUzB5OCs0SlppY01RM01iSUxsZTFGN3VvUTNYdmpieVAxbmV1?=
 =?utf-8?B?bjVqR2ZqWVBuMVh1SUdUSlFJRDNIQm1VNmZKaVExc1dtL1Jka3BDUWF6Wk1v?=
 =?utf-8?B?eGVJOXNUQjJlNmlwM0hxK0Nyc1JrSENNVCtVWCtmV2ZNWWhrVlRMVXVWN3FT?=
 =?utf-8?B?YmowVXRRTFNpVHFTbGp0VWw5ck1hRHJUNnkxaXZSTlhKVU8rODBndWJScFRh?=
 =?utf-8?B?ZzVtU2hjSnB2aUgyWGZPc2dXb0VlV282SEFRc1FMVFB4Wmg3UDVWYmpjSGV3?=
 =?utf-8?B?cG5WbTBrR0dQR2o4clJ6QWc2c0RFMGUrdzIzVURWcXZWdE8rQlBSL2k1NXp4?=
 =?utf-8?B?MTNnRDNFcTFMSCtCWFZWQ2EzU2ZkNThqa0VXUGZnbzN2QXhKRVVOcEp2aUNm?=
 =?utf-8?B?S21WRnhFYndCY291K1ZMVE43MVBBV3pmdXIxakMvRnEzc3BYVUpQbUorYk01?=
 =?utf-8?B?RmphS3VyT3BudDFxYUVqR0dCdnpMVzRzUzhXVGtuZy9LZFpiSURLc0JNL2ZQ?=
 =?utf-8?B?RGxzWVJkNlc1ZENyWnNieTZrbitoZUhJTjU5WTJybkN3d3RGS2UvRFhPYlJZ?=
 =?utf-8?B?eVRFM3FEa1hCbmVucHRxK01JQ2l1T3RLRENHM1BhaHhpajFHaHVJZFRUalBJ?=
 =?utf-8?B?Zk9KN3ZyRkU5c0hvcUwvdFlESVJGMHFSTHlJRTNLR0Rad2pSK3MzUHIvRlRp?=
 =?utf-8?B?MFZPQVU1blNDckI3OFVuUVJnUEVySHUwUUpxa01NNVNTUmVjeUVBakR3dHIx?=
 =?utf-8?B?azlrN1RQNk02RSs5bzVINitUSStUcVRuRmF2K3R6TkpheVoxTGtUOXN2ek5X?=
 =?utf-8?B?RjlkUmdxYU1Ubjk5ZjJpWnZxNS9LNEs1ZWMzY1FlUjd0RTlsK2NnZWdDR0E3?=
 =?utf-8?B?RnFoSVNyVERYc3dmUmtlM3QyRzRVbjRmVWYxcDRXLzdJQmV6NUo4Z3VWWjNT?=
 =?utf-8?B?c3BBUlJLZFpOMHY0eVk5RVJBVElpMWdRV3JkaG1aNlE4TjhEVGZxeWhCR280?=
 =?utf-8?B?czN0Vm9NOXhPcWgvVUJGZDVrS2dGak93T3ZCVjkvZ1VRdkx2bDRSWXhSVUl1?=
 =?utf-8?B?Y0kvd2ZRTlFXK2ZXa3JXejFLbkJQUUNzMFE5SjZYR0R4ZGQ1SnB2Z1JibmE4?=
 =?utf-8?B?SEl4RUlTYWZXdVUzQjJDWmZDTWo1OCs0QmgrcnZhdkNySFFNM1BoN0JSTGxl?=
 =?utf-8?B?K1RmYlUxTnkzaWR4NGRxWFpLUDJqS1BIOGJ5UlFnOUxnVm9wWDM3TkttUUVD?=
 =?utf-8?B?eWd5ZTZ0QnNhbm5OU1BlUHpudTd3THl2a3Z0NHdEdDFlb3N4WEVTdkhsUUN2?=
 =?utf-8?B?a0RxYmhzWk0vNGxycEVtcm5TYjBkbVY4OE1YUVExMmFBTnRzVUZXY0JVMUxw?=
 =?utf-8?B?bzZTNVVObUdhMHBXcVA3WlZRTFVhcFdtcXZNWFVyd2xHa1pkWncyYVh1N3Jv?=
 =?utf-8?B?THdOQ3F2M1dJT05wbVYxUE1OM2tSOGZDUERBVnNEU2RHKzlRZXMvMjVBS2tP?=
 =?utf-8?B?WnJabFlDanlCMFFsUk5CYlhLSHdiNFNNd2pibGtCVVJIR0NKNEdEYnlrY2c1?=
 =?utf-8?B?UHB0b1NxOGFNRURjRk1KbVBlVnNQRzd1VE10R0MzSXQxZ1NOZENjaVVGT0tT?=
 =?utf-8?B?VVFoTUg2dW5CMDBJVkdtNWZDVDA4S0h0Um5sNzZMTzhGbWRUUmRvVkY4RTVO?=
 =?utf-8?B?anhNQlZjUThlVXFuNVZ6d0V1Qmc5RGZxQzROWUtaQmkvNzdsMFZjWDYwdEpK?=
 =?utf-8?B?TGJTZkorYVBhR3paUjBuNFdTbFRyMGwvaGhkSFk4eEtkVVowdkVocExYc0h1?=
 =?utf-8?B?cDFmREtjbERCUnJkeXNjNjFOdmVKTTNVV0tCejR5aC9DMW9DRWFMK0xrbUlk?=
 =?utf-8?B?NFNrVWxBWUYvSHlzVGlWcHpUL2JHY21FajdkL1lMRy8xcy9sanR3c0pDeDRR?=
 =?utf-8?B?eDY3SHZkWGphMko0MytrUXRKeExmMXhpRmdWOHZBdGhMU1gyK0hpT21Ec0VT?=
 =?utf-8?B?Ykk1am9wdXdCbklLK2JjSk9HZFB2YzM3NGJNUmYwaC91SXpMTjY5VVhEellU?=
 =?utf-8?B?STM4S2VlOCtlQUQwaVY2UmJYV2h0TzdNMHpPMFR2Z3hrZVB6dDAzYjZwZXR6?=
 =?utf-8?B?ZGI0UVk0cW1TUTF3enNpaCtNSGdCQytyWWNBT0doNEFHUUNkZXFZTFA1Q2c0?=
 =?utf-8?B?ZVVMaGdZTkE0MGlIU3pGTlBzcUh2aU1sNkpNOTMyQW1RcFlDSnN1b0J1UkJM?=
 =?utf-8?B?YVhtQ1FjY2J0SzBQdkJyVEhPTmZTODVJVmVOOCtlaFdzZzFzT0tCaE5WNllR?=
 =?utf-8?B?NExJUFovd2d5QzdEcnNWb1hxaTJ6MkJqWjhzUE5yK3NvVVVRUEJHd005WVY1?=
 =?utf-8?Q?EP81UzpNJwVEFp5fWTzFsMS7YymZqE0hkfcm5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae1f1b0d-550c-49f0-ef91-08df506169b0
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8114.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:45:42.6428 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MHZKlonxI+ocjYyu+rdThEw9TWinPEb9tWd3bjgJ1WBEON9AyPwHF8UKpVL1CV8neEOAlmh2ULko40fQImuj2jglyTTLwzaJudBzPfwIeGA4cI68ye/rZiDliQCYQO+v
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR04MB11134
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joy Zou <joy.zou@nxp.com>

Add the U-Boot specific device tree overlay for the i.MX91 9x9 Quick
Start Board.

Add GPIO hog definitions for EXT1_PWREN and SD3_nRST. This allows the
GPIOs to be configured from the device tree instead of board-specific
code.

Signed-off-by: Joy Zou <joy.zou@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
Signed-off-by: Alice Guo <alice.guo@nxp.com>
---
 arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi b/arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi
new file mode 100644
index 00000000000..f99a6cfa244
--- /dev/null
+++ b/arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2024, 2026 NXP
+ */
+
+#include "imx91-u-boot.dtsi"
+
+/ {
+	wdt-reboot {
+		compatible = "wdt-reboot";
+		wdt = <&wdog3>;
+		bootph-pre-ram;
+		bootph-some-ram;
+	};
+};
+
+&reg_usdhc2_vmmc {
+	off-on-delay-us = <20000>;
+};
+
+&usdhc2 {
+	fsl,signal-voltage-switch-extra-delay-ms = <8>;
+};
+
+&clk {
+	/delete-property/ assigned-clocks;
+	/delete-property/ assigned-clock-rates;
+	/delete-property/ assigned-clock-parents;
+};

-- 
2.34.1

