Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EFA606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SeXuY0GZ;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lUuhRn7/;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lUuhRn7/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAA1440F8A;
	Thu, 17 Dec 2026 10:49:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oewc65fZthi0; Thu, 17 Dec 2026 10:49:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BF83240F84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797504574;
	b=EhFBAX3vIBil35mopTstLORUX24jn5Jq2EoZrmC54MOhj63uRWv0Z4x+MfPJmQyzqtoN
	 TjiHNh7scojbUZ+whLv1EKymNvHPfY4l73Q2XlNkgsB/5Rqn5JsXKLkwp+RsYCfsGS/e+
	 qfx2qyVqkWDrbPWB+MK/X5oF4OK2t51EZbXVlvu+ZXlk4g4ER6HpJDVJ27jTmCvBnVH60
	 gLA/ukW6aVlfLSKhkzU677wd1hY2btDsZQuMxh853BjoTeD7/bKSIYVZb1DWdWLB1QJW4
	 XdZKeYSl7DGC4m0tETvHP5WsYgtUglWLVA3wlI/hjqducSkwigbzI4s7pO8jawjKOnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZXiVLuJnoN+NaXyTEpTwmG9zG0m/MyulzPvjvPUorcQ=;
	b=LDfTIvxZXjIibYNpoizmWN+0drEvGXTJXJDdYfwuKJVXkPI2KPB4ND+Dy95kC0xZD0sE
	 dayyXAgPqIoJwC0OayIMsQOGzGWCF3/zwXwCL7pcGVdvDTYNum4M86PlkM8PUFsfqsEOV
	 8eYXs/QIvgmeABkulvghk3jWCJZ/R8riJnIqDrimbfei5UjSX0yuhiSpZl1iOdi1TPfsw
	 6WnjoTdGWJ6Qzb1Kb7+qI62mfjeJHVHeNJzOx5QXcVkM7X4mFgpijEeV+l3nQL+n+vpSy
	 2/+4h/gTHzV5fJyScpx3wuama9WmINuKxm68g2eNaCHsMvtUDGwd9YJEXLlYzOGPT4g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797504574;
	bh=ZXiVLuJnoN+NaXyTEpTwmG9zG0m/MyulzPvjvPUorcQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SeXuY0GZKv6HQ+E811t4FCxo2avr2bpeI/6FuFF7VJaFm3GbV6A9HR5uVh+IhRdOc
	 kJaORL4z+x2wTtaHozmvYpHYWsjp1wM46aqZgQj6vqpZqGNVIKxMUqOFoMjxfS5QKR
	 QlQKRJI6J7eqjWwk74tofOjwD0iF51GC76p/5te0AlPeqFQktjVHcxMVMd528OXAJL
	 x8mXeBXSR2ROhO7kn+gKDT3Eh7ufNhFXE8rV6wdz7zW5mO4ygtRkmOyyfukG58npPz
	 6MmnD43cvKGfnDvjoM/vlI3u5pRwIKxUVKqxYwtijEba/DueBhPstgE0PvV4biLYxu
	 4OMYzYVCIq1Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF83240F84;
	Thu, 17 Dec 2026 10:49:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FA06E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:49:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 65B498213F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:49:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-8jRCjZMr5R for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7157482140
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=lUuhRn7/; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=lUuhRn7/
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7157482140
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZXiVLuJnoN+NaXyTEpTwmG9zG0m/MyulzPvjvPUorcQ=;
 b=lUuhRn7/yUNx/idyJCuhhAYsOWZx2si7MWfteh0R9qWhyz7rjIQy0CECF/inwEJ0WJGh0CV1D7MlH4W2hzPlNt0gV/97RGDcoZCBSS/aoBJl4fo3O5HnOYzz9sM4JSauPg8bTjEU2udpBB7XbBSSfzKKtKP5XR5xYBJiCe6qxNE=
Received: from DB3PR06CA0021.eurprd06.prod.outlook.com (2603:10a6:8:1::43) by
 GVXPR08MB11609.eurprd08.prod.outlook.com (2603:10a6:150:323::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 10:49:20 +0000
Received: from DB1PEPF000509E8.eurprd03.prod.outlook.com
 (2603:10a6:8:1:cafe::61) by DB3PR06CA0021.outlook.office365.com
 (2603:10a6:8:1::43) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 10:49:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509E8.mail.protection.outlook.com (10.167.242.58) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 10:49:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZXiVLuJnoN+NaXyTEpTwmG9zG0m/MyulzPvjvPUorcQ=;
 b=lUuhRn7/yUNx/idyJCuhhAYsOWZx2si7MWfteh0R9qWhyz7rjIQy0CECF/inwEJ0WJGh0CV1D7MlH4W2hzPlNt0gV/97RGDcoZCBSS/aoBJl4fo3O5HnOYzz9sM4JSauPg8bTjEU2udpBB7XbBSSfzKKtKP5XR5xYBJiCe6qxNE=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS8PR08MB9455.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 10:48:44 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 10:48:44 +0000
Message-ID: <5793f848-aa2a-42f4-9bf4-c71796375b37@arm.com>
Date: Thu, 17 Dec 2026 11:48:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] net: phy: motorcomm: Only program the RGMII delays in
 RGMII mode
To: Joshua Yeong <joshua.yeong@starfivetech.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, Frank.Sae@motor-comm.com, pro@denx.de, nd <nd@arm.com>
References: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
 <20261217053238.3855619-3-joshua.yeong@starfivetech.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261217053238.3855619-3-joshua.yeong@starfivetech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO2P265CA0504.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13b::11) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS8PR08MB9455:EE_|DB1PEPF000509E8:EE_|GVXPR08MB11609:EE_
client-request-id: b11a41d9-e29f-491b-b2cd-1c1611f915e5
request-id: 119d9753-474e-4ea2-7fd1-08df5c2b5225
X-MS-Office365-Filtering-Correlation-Id: 7261588b-5152-4118-cf3d-08df5c2b6727
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|10067099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|261028144727099003|261022105027099003|261102123227099003|11063799006|4143699003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info-Original: T0jmFXThLNw9qO97Sx9gDa82EV3pRVZGcC6TJSVN7JPSneF34B3sxcSdXQIMNslo23jsG/AbFHmALBcXJ9ls0BgN4FaqwM64yHvgwlXEHxHIIvzNIyLHEjQm4muDBhlTJY08C0HVWvZaRFH4EKbjpJ8CD2/E3z9mnQZEWGTrDwzlIuiyoyz0Zilca8Mq2pjJg5AV7ShexeflRrt6E8HWhvMhmENbmo3qb0ZwxwkIzUmOWAFtMMhOUbsN9VXpNtSipg7mvW2fAD/ZQBEg4KbwnlslwKTPNI/jWvf9fSmiTKb3qYxftFvDmcOCfKMtogWhI+LpqMn6yisdjC9QTmjcG6E1a07GkED9UUo3jY3YBGQQC0rkI2I2IFsXCkelK9Pqs6Of99ZRXe0cvllhvmCVXAAUqdW9OrHGnPBle3IdG6LJLsk5TBiPsqa8KHWyw3zgfNndsoZt/2nHhjVnX9qQUwmalhgQKHfPbVtvlWWRPiVLZL5BAJn/9oIP65pUmjEUd//BcZJ/BkOd7WRkL5umOhFgj+Sd++cJJE5zkE7ontJGb7aRwL3h6DbGm+kSRYRA3gaMXJ9tmkNknlN/tvA3DaPpULl9KUtLH39XRQYRjzph9vo1582ol0xV7dVAleKgoq/8tNsB6cAb1/kToZPWYbFJ3P0DfRSAV0hoEQDGlJs=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261028144727099003)(261022105027099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: HsTR0nAIAat9zMSLmF8N0Bpv2/d1mbaTq3aLJbqx7RG+1wNGkpbT4btxpqzf4asT+LL3cvpo4S0EBoWouMtyAbzAZFdI9ATrpqpXhtLaAQ6iab8aK5i5jcrQfaA7E4BcuHIujOBRI3W2j/eL21o+ale+Tu9+BUKcwIG0UsODOyoiHUDZV2N/RX/rSuhMAd3Pf1pkrdvAUOQKnxk0/oToNBsNKIS5GBm5i7hcKj3L9g8Qw+k24/ZhTcYxjgZ13Avw6ybLME+HXult3cC3lCX1h5Ulcv3mHNitJRQ66ReKAZnUs1ev60QqSkcZG0yPad2/i0l6Z5ne6mlSXcc7pzsdeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9455
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509E8.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 119d9753-474e-4ea2-7fd1-08df5c2b5225
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|1800799024|376014|35042699022|14060799003|23010399003|22082099003|18002099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|4143699003|11063799006|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: cWxkcyp1IfRKZtbh6u05vmhlj/Hoo1NhxMXK29X5b4FwnD6JnOl8Yynu0KLdtqihfkmFrmRqLTpAeE9iRp88owMOdn/xkfoNPgl/TQ7AiwgqlS2IwEMCANZp9YOnZiDPVwPkwXIkHva2Krp5TuBj+SNo1UxBM704l/2T1S+h4k1HFJm4zDGu2Pa0wzKJwj3RYPuoplXV8Zdsu/nNYo8ne3QY3EKY/Jy1HnEPshdkqoU6PjcL90fwN2hD9XZNp0dfZHLDiPVEwv4j93iF24hK1+j5NRPBqA/pJIE4xpWTG5uHKUS6Qa9+MdGA/40qYGLcz9fiMVJ2gqs2AR5CtDFQyaszqaxtW2CjVpM7lgOYasZc3BBVWl+Yg2x7dHI1MsftOBhzbgQI16Ss9Z2mFgA6kTkMLLPQ419TGF1mPGZ7oKoZ1mi35Hf2vh/GnQGW2I89gXyY/+QiKH7eifybHPYpyMMNkzHFmDRWSGfSN0t28FZDrbaTpRv/TMVEtmQ9PH3e77Q6q25owjh9vVCfgS0Ulst0ZhrZ45hk1JUj59tTLxHOsW5X7K3a/ExLwRdhpWDi1MOjAK+49e3NoKLRCebGJJ49XDiadh8hoXY8L9shw1AaOyocFnkjDThGYgk53/oHZI7nsaWhDr3x9l0UGS/xB40q+bZxJBVSNfTzKw9LHLHBMC8gm0ucsBFghCf03rL3SAhqyjjQbU2h2apAW+EIlQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(35042699022)(14060799003)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: phw6S0+seDnJ+wyJ+AK/30fM60Pgau1iLe1cJQ7JgNlhPjXBkvpU/xGH7LlQWmLx2t2jFL/yztuIuyhalm1/u9wJrxVnwgpnucl5KVqKI2PbBbH3zGLPq4N+EmsAT/esBGTzOtlaMPjzgTOM0F+hdD9flpatHTqU6YZTwrrv3aLuxnEcmZbDMh02vhKsV411BWO+r+l3UavbZwAj3R12nrPL6I9sGsnNZPotfKwAu/244vdHNo4CBcCaa2gWGvVPVSL7M87zbUntWYkE7z8yKOj8bCmfTudnFuyiFEfZAp6Oq1/q7e5P89aUznrMaz9MrcOjSAF3I4qpGmo+qFhHVYNRkVjeRMphYGNkPRu4O1TXcvXE50jbzjiLbzRrAVbjpYlXqdTPxeKyGb7mMXkF5Aw9ncBX7vyeM/ZIQU1y2p+Hod4kqNxFAQ2yjPxkEKpc
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:49:19.2872 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7261588b-5152-4118-cf3d-08df5c2b6727
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E8.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11609
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua,

On 17/12/2026 06:32, Joshua Yeong wrote:
> yt8521s_config() and yt8531s_config() set up the RGMII clock delays
> whatever the interface is. ytphy_rgmii_clk_delay_config() handles only
> the four RGMII modes and returns -EOPNOTSUPP for any other, before it
> writes anything. Both PHYs also run in SGMII mode, so with
> phy-mode = "sgmii" their config() always fails: phy_config() returns
> -EOPNOTSUPP and the MAC driver cannot bring the link up.
> 
> Set up the delays only for an RGMII interface. Linux skips them for
> SGMII in yt8521_config_init(), which serves both PHYs.
> 
> Fixes: 1b45d980f4bf ("net: phy: Add driver for Motorcomm YT8531S Gigabit ethernet phy")
> Fixes: da53e0329060 ("net: phy: Add driver for Motorcomm YT8521S Gigabit ethernet phy")
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>  drivers/net/phy/motorcomm.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
> index e1630e1c229..5ce4c1535bc 100644
> --- a/drivers/net/phy/motorcomm.c
> +++ b/drivers/net/phy/motorcomm.c
> @@ -1168,9 +1168,11 @@ static int yt8521s_config(struct phy_device *phydev)
>  	if (ret < 0)
>  		return ret;
>  
> -	ret = ytphy_rgmii_clk_delay_config(phydev);
> -	if (ret < 0)
> -		return ret;
> +	if (phy_interface_is_rgmii(phydev)) {
> +		ret = ytphy_rgmii_clk_delay_config(phydev);
> +		if (ret < 0)
> +			return ret;
> +	}

Unsupported mode need to return -EOPNOTSUPP I think:

 else if (phydev->interface != PHY_INTERFACE_MODE_SGMII) {
        return -EOPNOTSUPP;
 }

(and same below)

>  
>  	if (priv->flag & AUTO_SLEEP_DISABLED) {
>  		/* disable auto sleep */
> @@ -1233,9 +1235,11 @@ static int yt8531s_config(struct phy_device *phydev)
>  	if (ret < 0)
>  		return ret;
>  
> -	ret = ytphy_rgmii_clk_delay_config(phydev);
> -	if (ret < 0)
> -		return ret;
> +	if (phy_interface_is_rgmii(phydev)) {
> +		ret = ytphy_rgmii_clk_delay_config(phydev);
> +		if (ret < 0)
> +			return ret;
> +	}
>  
>  	if (priv->flag & AUTO_SLEEP_DISABLED) {
>  		/* disable auto sleep */

Thanks,
-- 
Jerome
