Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843FF606A331
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sAXUi+TB;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WRPDgRI4;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WRPDgRI4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57D4081E5B;
	Fri, 18 Dec 2026 09:59:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kac9M60KviRM; Fri, 18 Dec 2026 09:59:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6475D82247
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587951;
	b=TPA7otCkh3fw0FLLK6VbviHOzR0PV12XGumdsmI7CGVj5R81oWU+GEGoylnuOd8EMywf
	 VTBnMmdTX3dov4nLSYpJmQxJWaIDzbukaG/+fRdqpg0o/kZ/gnA1jWbkQmldxj07z8X2h
	 yr2jWkekvmUNaQbWb64142h/C7AMwVJG8CGpU+2+khABcza/n2XE/jKJRyl8jYs1pjfKg
	 W4kcU48OFcgLZWrNJwbA0b1IKlBUIJBWBsQEXjLXXjwV/6x0WkzF9Imj6XbPuvwQI+i4T
	 oU72pZpQiT3JveofpZXDkG+Py2oMszHlH8DUYbYDBN+87d3xk59/SU2AA7QVE855RdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=uFrem6IBXO/6m4vqqtwVEoV1g8/ixQgAZNPaR1J4Pf4=;
	b=qbnlE4NxYbLHx2utRr20pSYphX3JUOubDRryf/k12/hWydxxcV/oi6Dqit5jmXtSjloc
	 CqncBBLeiIlQbtHktITtMlsFPAzRdOvFGvN7fh8WuJjimO6Mm6pykiqW1jIzRz8wcRsum
	 o12q1cpElMl927xmsg2207TPhA4xTm5v1Hd+e1NzX1T8jWVanrb75kYiHOmSeqHnhwxdw
	 dDOLsDrburZGGZ49YNm/zNQR2OFAhrmbU3lCqNjfC/2ARm0j3NIr52MGiSGyzgWlXE3u2
	 La25m720Rh7df6Ho04M86g+wHXPTxMyEGieD2wsN82KeIQsWWwKW9IFMefiUwHRpmiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587951;
	bh=uFrem6IBXO/6m4vqqtwVEoV1g8/ixQgAZNPaR1J4Pf4=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sAXUi+TBce0QSAANaXsDiuP5u5ThqynqcgzgjeNtD30ezKF4psjeQt7iZa71lNt8z
	 Krl15z0m8PJPpvPwMEXdb7wEz4uXWgCKJfn8HX53ddB7wsACEnYhx8EVu1sJBGghuc
	 moztx3qWAnnDgSBn8gxYZhntJe8u0vzyGVSOyoxB+u0wso/4eugjWCOSfaarizyl6v
	 IXaaH8HwEOWFODdegknXuG/5AGzmmZeoEghCQZw35Kwj0sFdp0GW8kKafPjO+o1+Ah
	 YPsYyvq5laeB4qNvWK+kEY/4i5C2hemlqnIusibi8NMD6TzDPVYPQViATERT8ACl8T
	 dbPNkDAlE3BDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6475D82247;
	Fri, 18 Dec 2026 09:59:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6302C2B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:59:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 48A2140286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VIPhqQGJBw61 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7622140128
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WRPDgRI4; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WRPDgRI4
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7622140128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uFrem6IBXO/6m4vqqtwVEoV1g8/ixQgAZNPaR1J4Pf4=;
 b=WRPDgRI4YGnv6U7McQCNHgvzkFmYZHV2Su3Lgot4dwfAhKkkYlTu1fJYIJZxtnUyjg6bUXXAtIKkETqEPB7nvgNCCFN66DemkRvpeHsQkzMFuww7grglAG8Wcsfgag6ICuhOqdH9I/3B5jdo2PDb4aSQZjbk4/l5q39kofGTdog=
Received: from AS9PR06CA0300.eurprd06.prod.outlook.com (2603:10a6:20b:45a::7)
 by MI3PR08MB190905.eurprd08.prod.outlook.com (2603:10a6:290:203::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:59:02 +0000
Received: from AMS0EPF0000056D.eurprd02.prod.outlook.com
 (2603:10a6:20b:45a:cafe::8b) by AS9PR06CA0300.outlook.office365.com
 (2603:10a6:20b:45a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 09:59:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS0EPF0000056D.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 09:59:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uFrem6IBXO/6m4vqqtwVEoV1g8/ixQgAZNPaR1J4Pf4=;
 b=WRPDgRI4YGnv6U7McQCNHgvzkFmYZHV2Su3Lgot4dwfAhKkkYlTu1fJYIJZxtnUyjg6bUXXAtIKkETqEPB7nvgNCCFN66DemkRvpeHsQkzMFuww7grglAG8Wcsfgag6ICuhOqdH9I/3B5jdo2PDb4aSQZjbk4/l5q39kofGTdog=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AMDPR08MB999893.eurprd08.prod.outlook.com with
 HTTP via P2P; Fri, 18 Dec 2026 09:58:28 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 09:58:28 +0000
Message-ID: <3e05d0b0-2a68-48dd-888f-c886d4ba00b1@arm.com>
Date: Fri, 18 Dec 2026 10:58:26 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2 2/3] net: phy: motorcomm: Only program the RGMII delays
 in RGMII mode
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com,
 Frank.Sae@motor-comm.com, pro@denx.de, nd@arm.com
References: <20261217115145.398841-1-joshua.yeong@starfivetech.com>
 <20261217115145.398841-3-joshua.yeong@starfivetech.com>
Content-Language: en-US
In-Reply-To: <20261217115145.398841-3-joshua.yeong@starfivetech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0278.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:195::13) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AMDPR08MB999893:EE_|AMS0EPF0000056D:EE_|MI3PR08MB190905:EE_
client-request-id: 5c405258-6b7c-405c-8a67-48045c9c6fcb
request-id: b3e1a246-93d8-49a1-a495-08df5ced76bb
X-MS-Office365-Filtering-Correlation-Id: c073bbda-5e6c-4fe0-34f9-08df5ced8a31
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|10067099003|11063799006|4143699003|22082099003|18002099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original: rFrJj/7P4lUgZ2AqRh21+51LCXRnz5XsCdSQXTNpbElb9uwo3jhZFcugJ5rtttEPF1+JeY1v5fq5+AY4Pu0qH7cJ+aJ7+vj8d4vVrmg7jrXSR3Agm/qJZf0eSD/tfNI6Bify6/V1LCBjgnPNBsbCBLINtqfflC11zv3Vd6vFgyB+Sl/ZGv5M2UBE4SfyvknKvdAQE4Cdy/Joebw43WUE+BLS851ANvlRcLbjfIpMECUvUMaZ5oaJWGuZF49O3pcqPfylgPxWZOy+topLE+VLCNn/hGFTQsYvN5hZLGV0umbzx+YiNgBh/Di5ZVxEAKKj8a0JjxN7PnHyVZDF+RiDiVCmMvaDp7iqGiYyrjPMeZ2YjlpjVwvrcMaPv9Ym6jz8qinB7i2yZ5FSBFE6PF5izwZAgNIcr1sMQm+0kuUYgAgbe0Som4cr5M4yQn1YfTT64G5C1/1XtWW6iJuliCZu01IAGMwEOyq3pB81Ru6oA16sJ/geAd0vFBfRoYZjK7pVHNOeWdvH+8gT3G0qarVaPojqjfSliu1nQSWNBiWPmjIIKLGUarNFOZOIfJ7dvh4mQtkWhf26z+PY21WOesSql9w+Z3ojGH4jRHxBtFAb6NpEnhrckGuKgoi+YGgOjpRU
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: IB6/Zf51Ua7DVggg6uG+RoR5g44zMOLtgUhVMnGEVYtkZYCRYZ5YE/Ig8LqXP69Af0CU1j+GoqIQwqdad+x8Yl8lprH8BhGMKEICiMAjXviynte+24/rQCUqeicwu888WLoVdelk12yHDUjsk2Nx070rHGIWWJcINzRqc0y0gl7XISKPFERnNpgwauYFBDqXmFXqjCjv7QWlRmdbqj6geh9hTisspurOj5WSeyxs6nlqSMDK+a4qAHOd2pSC2Dy//0pLqZdyAN1dzLm/FfeffTcUNyydCkHzJph+FGVCBj/yySXNS85S8UHgRmCyq15xHX9QkoJVnCVMWB4X/r1vfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB999893
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS0EPF0000056D.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: b3e1a246-93d8-49a1-a495-08df5ced76bb
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|35042699022|82310400026|23010399003|1800799024|14060799003|36860700016|11063799006|4143699003|56012099006|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ut456XIL6AWKiWCeMJK1PxpU0/U7po4vMEVzFyJbRquhh0QrbvOeGW0RCzjoCKp4fdAiXFbPKezWKc+4h9NJDT2pCSHGGvjs689LTlP8vB6ROVUXDhkHv5Stwt2/f2jXJEcD/vklB4xlUqShFbV/CrDryqoRzxx6Wg6JMoQNjNY98C43YhSie2W7mZMUou2JwBOd7gDQ1R3zWhfHdJQj+Yj3r0rTjRTPPojF5GDRTo6yErCJN+JzH2WtDT88/NL1qO9mb4KYbVV3jUY9a4tQjaZL0Y/fY5bqcBL23tkM1BnHrrEP3lgvkLAhwcyddG0prkI0TRAcVLGUFddiKW9yxXM3wVLf5uCO/d+sPJOxZt+RySdxuKSNZdBxD9PATYcGfl+sTCfs9WaXhphTT7D2jNpRign35HDdrSsGetsHJBkuHxcEyLVJz1GxyCxVykeklV9ZvW0TORKsDAbJj2CAsBJb8VZcHCipdJvLqVvOjolSAxViRPWbudU4qRUoOU0hK0AQWH/zKC7OA9zOazJ69nRfL84GtHL/OSUQQbbn2mP06NKYUHxEge/fJdePqt/lPtKzUZa7L7lbK7HqYJIU/ZczfXfn/7JpAUQmOB+U49WerTio4Z9Dc+WG/jUsuSzl8eG4VSf0AG67dd7BfGM4a6JtTpu9jO44dYIiq+4eh98=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(35042699022)(82310400026)(23010399003)(1800799024)(14060799003)(36860700016)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gDJ+zO2v6UL/410jL+Rzb2EQ4rJOA6+gldzVx6dsBWI29uK3KcKjbYDbt+EX5QxjbVQaAkblzqquWGXNKvPEIUF9ACN5mHqMDt0OJKICSNaFsw43vZxGgP7F0JsX/PYA1o+dYbnD8n02kuHaPHrLlmB2Omu2JhEmlcknD/UuauDaVWFUcuUwYcXCXfOKjIUL/BZqfAxVzhN3/N34EsI1A7gL6XDJNQkHiom79TmHc0gMppJMi/wKwtDU9r/5tQkb5vmcOQzMXyeXYfWatAeHwBn6eGwdGmWdqZ7Dj21tlFAVeFODx2ZSF24UTePcpzQ3OZaJBwD/G/hiw9Ck1lOTQA4IJ7jgS41B2CgLOu4hc13BwR8XmyFDo0C4+94c75JR7EPJvjq3PRXDJK6djkZzITluQm+uIG/7+HFGiDhw6tBLUwAQEMwuBrXbMgtRJ2GO
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:59:00.4493 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c073bbda-5e6c-4fe0-34f9-08df5ced8a31
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR08MB190905
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> yt8521s_config() and yt8531s_config() set up the RGMII clock delays
> whatever the interface is. ytphy_rgmii_clk_delay_config() handles only
> the four RGMII modes and returns -EOPNOTSUPP for any other, before it
> writes anything. Both PHYs also run in SGMII mode, so with
> phy-mode = "sgmii" their config() always fails: phy_config() returns
> -EOPNOTSUPP and the MAC driver cannot bring the link up.
>
> Set up the delays only for an RGMII interface, accept SGMII without
> them, and keep returning -EOPNOTSUPP for any other mode. Linux does the
> same in yt8521_config_init(), which serves both PHYs.
>
> Fixes: 1b45d980f4bf ("net: phy: Add driver for Motorcomm YT8531S Gigabit ethernet phy")
> Fixes: da53e0329060 ("net: phy: Add driver for Motorcomm YT8521S Gigabit ethernet phy")
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
> Changes in v2:
> - Return -EOPNOTSUPP for modes other than RGMII and SGMII (Jerome)
>
>  drivers/net/phy/motorcomm.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[2/3] net: phy: motorcomm: Only program the RGMII delays in RGMII mode
      commit: df95e89788cda4bb9c85acb575b18ce8d1e08bee

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
