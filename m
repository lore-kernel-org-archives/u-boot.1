Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84DE606A32A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sprBXOE8;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=mut0mbFx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=mut0mbFx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C46E810ED;
	Tue,  1 Dec 2026 15:25:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lgDngVmdG3_b; Tue,  1 Dec 2026 15:25:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60A1C80DAF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138730;
	b=SIR5qQht3LZMpVOyg9cBqkV7pvJPRuwT+f8urvEfO/3pj1oY15Pba2iE8PyKWgvB1bwE
	 eSuInKbAtGZ6eFfzelh4z6ffjcUFGXo2//AHeQ/5MPX9tl9CMBa2PHo/iTJlAuOlfbHlw
	 zF69jTOOIu4HZBAUlrcpa3vHfy4vqHXXGYBnzAfySKAQPZxzfwG9KcQlCmzXFbyCkMHmp
	 8zu/gnCByMRJ2uGBDS46BUMlJ8Tmh+cj+Ot2YYELTgiEGxpY0xEd+hv1VKYnvq2TIMi7f
	 yG7I2WvAiMwV+1OZ2jxUzCUwFIH8kdsz966U821xmdZeGz0IBh2GYUy03q43OqFaKwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138730;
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
	bh=mX9GJBvHophOwz3C0HcSTJ5BrhvBKUgwGAA6syBxLEk=;
	b=hbInu8f+Gf7D3Yjh3WW/cRGw0x4sCUlyAzjc2NIULHAs1LfHudI7zrJSEklwDSZX7RXc
	 YcxGpTkDvrWuAsGA4kLHlIc2XOXDWyjghkGZiqHn9NvJYWKEYsv/s02aOtrgKjaurHeCQ
	 IYGCoqIJMQducstoirAu9OX87fNAmV5S+zrrfLrqto1IiUS85fCDHjXkR8LYKvB6Glo51
	 JCHyF22PGlh6uTS4cluUap1gSbOqMduHjYfPypqAQVnPX2fq7yXUoJkyoKuVfkamv/3Yw
	 Kl84cvdk1D6MRkzpk1Dmc0d1rvw62WSl5gSyXLe/rc4P3VcqiItsA6dk5/Qgmia7IFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=mut0mbFx;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=mut0mbFx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796138730;
	bh=mX9GJBvHophOwz3C0HcSTJ5BrhvBKUgwGAA6syBxLEk=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sprBXOE8I4AW5WgLfmGC5br5YSSndm7NEqmU2YxS5JsTvfwHAM/FlDZUHvqFkRB/x
	 fqcI2XJ8TuznqinDwhjnnNzaTCxcFSxSWDhpB8WokTcLNHKHiJtuXTLkJLGYbr4g+E
	 V4WDCDHyOrm3hjwyIKyj+WxvdGx6InHUe3KoFmj/Zob6tXPuZe8/hmVubwtq4JdIlI
	 4zmu79Mk62ggfLJQHg5+FO7GdPKpIKXVsFceLyTvPtcEbNXeQL/Sy5NQjTk+6ev07d
	 UfgG/h4YGxydvUF/ipB9g8+9bvY2S9lp+PTrSoK6inWNaDojEVEGwwLPovrBfGr7eM
	 x5DzbHyMpl2cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60A1C80DAF;
	Tue,  1 Dec 2026 15:25:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B77CA472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A852480DAF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oevOtrFeP6EU for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:25:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B405480D4F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=mut0mbFx; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=mut0mbFx
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B405480D4F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mX9GJBvHophOwz3C0HcSTJ5BrhvBKUgwGAA6syBxLEk=;
 b=mut0mbFxvR82DJpZUZ/k3Vg8iH05YiSRDdYIzaoF0+xoVg6PmhWdrXMtFskGiJ8VFmmx+L0nVZqfUDOoOd1JoyFUK6QyU8gR8GVPlAltHkAFZRiKVIJghbJ+Mlxld8QH0sZMRO8tCluMby8L9Fkay7nMjG+m6aH2adu+p4pj+pM=
Received: from CPCP307CA0007.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::7) by
 DBAPR08MB5783.eurprd08.prod.outlook.com (2603:10a6:10:1a3::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 15:25:20 +0000
Received: from CPH1EPF00000529.eurprd05.prod.outlook.com
 (2603:10a6:380:0:cafe::19) by CPCP307CA0007.outlook.office365.com
 (2603:10a6:380::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:25:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000529.mail.protection.outlook.com (10.167.241.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:25:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mX9GJBvHophOwz3C0HcSTJ5BrhvBKUgwGAA6syBxLEk=;
 b=mut0mbFxvR82DJpZUZ/k3Vg8iH05YiSRDdYIzaoF0+xoVg6PmhWdrXMtFskGiJ8VFmmx+L0nVZqfUDOoOd1JoyFUK6QyU8gR8GVPlAltHkAFZRiKVIJghbJ+Mlxld8QH0sZMRO8tCluMby8L9Fkay7nMjG+m6aH2adu+p4pj+pM=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS4PR08MB8047.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 1 Dec 2026 15:24:47 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:24:47 +0000
Message-ID: <72334a34-a84e-41a3-8ba7-acc9403480a4@arm.com>
Date: Tue, 1 Dec 2026 16:24:46 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH] net: lwip: accept IPv6 literals with a dotted IPv4 tail
To: James Hilliard <james.hilliard1@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>, David Lechner <dlechner@baylibre.com>,
 nd@arm.com
References: <20261123-submit-lwip-ipv6-dotted-tail-v1-v1-1-1356075a38fb@gmail.com>
Content-Language: en-US
In-Reply-To: <20261123-submit-lwip-ipv6-dotted-tail-v1-v1-1-1356075a38fb@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0017.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::15) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS4PR08MB8047:EE_|CPH1EPF00000529:EE_|DBAPR08MB5783:EE_
client-request-id: 91b7852f-3919-4fb6-b609-696af7ee4e6a
request-id: b378d665-d22e-4a2a-f99c-08df4fbf3bcc
X-MS-Office365-Filtering-Correlation-Id: 2e1b8523-518d-42d5-e869-08df4fbf4f41
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original: 5aijrTLgEPg51u+BhVre+qcWVivZneJWIDM8P8XYD+LVjSiwNWuKI2Ak0sBJi3/EAlBX1bq2v5BEz2raSYsz6ySzHK5HOydKPPyzucMfs220jdjKhnNiHFXHI2v5hHKbRHfT2oHMYhcrjIStQjjr7U1Ns+6L6r/LffsJlPgKTvzsOqakDcOgstH1gZ/J5yIjrAYFE0mwgs9xpC53cpi0ZiLUgf5MVkoXX4BBL8W73FZeLJfhPk8eg8dJjc/lezZKqBZ4c/vuejHR376Hq+2CBK9tJxS5fCN9x6qGEPbbdVXtQRAkrnU44pa3AoX487LF63B/Eu8k8KzCv3DZroLo24oJBmfisDO+sest2rNpKBvYnoV0UvS6kUSnqndnFwuxeSSb9TubTktymc8Myi0UzsLSeF7IgwIOYaGEATZPfpn3QP6tC5To5Ff7Sb/ajUmMthYhDjs32PGZ9a1Xsww/ufWHLrHgfZyItH9E1RV3GOm5T3PwNvzqQ9ltJRm2+GCpD2j/XYzKw8XvBl9z1ghSb/GhQfZCQ/u4Pa1X1Cd2fUY2OmPS5PINVNrxxV/UET1R6AlLqsEjctUAdr/JrcjMD980weL5wSpaQ0zYtULPvAHJ3nY+No7M7RJ4Udo9wgG/
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: IgRa2FufaX3L95iuUWQOXu8SJMPQ5R9v8HJIlC4tJWACKailCDwvG4B2kZ4FQo+XsaXA606lDVMRqeqnAxXKbG6B5bw/XqUryTI66snyYaZPIMSq3UyVWSTuJAsPXCAW0MEQG8R9niklB9abQsCCehCXr8NvQ1yjuXyUW1pdeAq0KVKZrtlCDFel6GQnvqL9TAnETsSaUwFxkJiYi0W4NKsCHCWRUjPcypFkWiLG4qT5P4HJRpUH/sJxvy0OryIAuCfFY/HDhx5a5Q1ey5KP1bSZE5Mav7ZcTXPNXRVWlbhR/K/9pKsDrOVlVNBCc5mZ5YXSDApZc/rYyHo7blVg0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB8047
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000529.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: b378d665-d22e-4a2a-f99c-08df4fbf3bcc
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|23010399003|82310400026|36860700016|1800799024|376014|35042699022|11063799006|261009223027099003|13003099007|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: +E5kSV6AlrpptUKGXoUu4fja2y7R1taJ22ghZUeUBKyitYnOustWqF1ZdmaVKL9dauVs6nenwXnVub8jpSXNBMv5FOFsTS/x9sNA9PlBT4W88A+6GW9yrVCHPDR9GD0Tr1Eagsgas+fmNi+z4V5jE1oyU9f+zJb0lKDNx4eH+aVo4N7TpzlCUhVXyWsIXaayoQwIenzqaszqStyK0eUDFSXDIBMx/6cjf4WeQFoHKX+EX6YvxPtv0DTu+lQqVuT/vv/pHUtw35RNmf7/fVJCUxdll5F84PlzL4keBXltWMFBbjuWY8GXtJ5waBI2IY+rcO19D+grUmhK5RviF6Juf7lXXUNF0/tqlgKLCH/2PE6o6maqofoDNJUu4UA8tYULWyRn857YoVal6Zep2h97Qx68bjpk/XGMX3cmaTZ2SoXAqCeW48rv+ldLHXEHD7E4dCNoKeq5txRGO8s9joCV9eTDE4WQTcMZGxsHM5mCX161N0JPk5/pwRdtz1mgVOtf/G43P8YP/PXpoHqdIne7Z5qaB+hXY4Q7X1tVJP9/a0vOsa6Jjt50ChRMcPo2XovPcVWV902tEcwebUQ5PLyz+2HRP+F/myhAbO4pwrprYtYCbU4WWjcXaXADMNKVvfROaMVWFZGHaJRapagbgljMED2cRhvF28sRQLBEPttzr8Y=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(35042699022)(11063799006)(261009223027099003)(13003099007)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ioPhfk6+s5Rqt7NlSJrX8rJTNIIpULiOT1y/Yintibind8UyoWqjdjhDlAdC1oLJ+JCYMGYECnvaua7IQ7X0kvy92exbri5jrrL7dxe/WnGgX0wk8/XWRxAYnAQCc2NrdCeKbagbjLuTjY+GIAUHeZfeviIfEP1k/wKOmqex1g2CAemMtImtj/4+5i5FCumUlosbTTZzbZhA1nViAafhnax9hg9Ah/ZJaOXnUdrMZE0domHa9B9H9ATW4OLOdBllJv0VtNsNTkljEz20J3h4cbS7XeBIxxeb1oQyjroRjhDhSF2cOPqJXbwP2Pjt8x2cDAtMIIOrMVswvkcgKC5CB9Z67hpWaO41Y+JDEXmCxPEJFTpfP3z+QmkbTRYFJ4MjMTZHqt87OrgFnXH9GbYKM8DAKrK9VY1AAur56z4FtjE4dRWSv6NRYd1ER/LP4G4J
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:25:19.5535 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e1b8523-518d-42d5-e869-08df4fbf4f41
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000529.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR08MB5783
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Setting ip6addr to 2001:db8::192.0.2.1 fails even though it names
> the same address as 2001:db8::c000:201. The U-Boot validator only
> accepts hexadecimal groups, and lwIP's parser only recognizes a
> dotted tail with certain colon counts.
>
> Decode the final four decimal octets as the last two IPv6 groups and
> apply the existing address checks to the binary result. Use the same
> parsing for numeric destinations and DNS servers, and check the address
> length separately from any prefix on ip6addr.
>
> Reported-by: Jerome Forissier <jerome.forissier@arm.com>
> Closes: https://lore.kernel.org/r/e4e021c4-af32-48fd-9891-454f36ba0242@arm.com/
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Follow-up to the applied lwIP IPv6 networking series.
> ---
>  include/net-lwip.h  |  1 +
>  net/lwip/dns.c      |  7 +---
>  net/lwip/net-lwip.c | 97 +++++++++++++++++++++++++++++++++++++++++------------
>  test/dm/lwip_ipv6.c | 25 ++++++++++++--
>  4 files changed, 100 insertions(+), 30 deletions(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] net: lwip: accept IPv6 literals with a dotted IPv4 tail
      commit: 4fdcb7407bdb8441b55d61ef71c4b92989a91a6a

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
