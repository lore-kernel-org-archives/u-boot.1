Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE1C606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 08:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f/W/xcW6;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WVa76Hzr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WVa76Hzr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 288BE85827;
	Fri,  4 Dec 2026 08:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nOO424VZgZB7; Fri,  4 Dec 2026 08:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D0C7857D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796373283;
	b=FyPMkUxndQ06BRKwJbEC31gdsznhuLLWuFceqFd6Mb/xxVHtxOtsG6rYt6RX8UZuPJQw
	 o5zLLQGNfniv0Zeft7GlkxH1HXtKcSZuZUp0YdHHCT5OQnWoG6Ux4B7mch5xP+nXpC+5a
	 V0OUU3qbUFQdXOo+7VFwq5bGDF3mAZKbAUheyF1EncKM8A9dVYJU1dxp/MW0nxDjZmUyE
	 SZP6ooWRjMzMdeia1PgkR9rNlIxLF9GyiEOhPNQ4/sEKc9D449TiDP9MiINyhw62tEf2N
	 6hg8L8yQ1NStQMgv/da1UJA85Q2KGFLV10hFtnmJlO82tYyVSo9RMyn2b8PUECE5Skw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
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
	bh=iUVBKV0e8s9u3ZPSRXFpqSsfmU8uEam7fsOJ0UFrioo=;
	b=h3p/BWkuTrBKnsxagKHbUjgcJaRmBJDTyS65Z/7/BKCIcQsEzWnUZ5YkIiX9ed4ON0eu
	 iZUV4ys90slBqoM6c8NWUQTl17+DuR+buUT9PBu3nq4rUvMoRMdONFAyUgkCZULz7KDTr
	 DS2DiBSjJ56ICi+9Fz+LBg3D4gBbeZOc8sYdyOTG6R/zU/bCf0USo6nVi/T1yIn7MhDBx
	 LyzdTbQiR6mseHnvAFsQ9HVD00L4uIPXMKkBs1M9J9i/6P0tTHDyE4RHf7+jkmZqLKJTt
	 3H+RN8JTz2UpM3lEffjfjYxhQhAwigoIslJHgTUbEQOq5iacRzuAZnFzs3ce/9WYNpA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796373283;
	bh=iUVBKV0e8s9u3ZPSRXFpqSsfmU8uEam7fsOJ0UFrioo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f/W/xcW6prpmld2vEYxEbcewWNBlooo8DUJIvlielTOCHAChLm404EjOQaMPgAhrm
	 CoT68Al+SMifTiBEaSSXq3lzL6zHXBrqdTvmXLJcghhzlPxZrbi/3tzMQ2+unMirjM
	 T78mt8SxuHLmxVsomBRCOiUMZqoHCEVxcier103YfzIrFIoLiYBPO+FtllpW1ggkab
	 +HD9aFtSYJqn5WF8Z4OFJ/OwWJz+P2/bDBaeTT2QWi2F3+ot10G2OYEaVsOxhYDR3X
	 YBAGSsJ54RWjSeISQVVNYkb2lYM1HxY8JSxhgJ+diTFV/EycSlm3Zp3du06fvVe0cG
	 6e6WHaaZKu4Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D0C7857D2;
	Fri,  4 Dec 2026 08:34:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 722D676B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 642EB40BD9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dr-lurzWrU5G for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 08:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E776B40BD8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WVa76Hzr; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WVa76Hzr
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E776B40BD8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iUVBKV0e8s9u3ZPSRXFpqSsfmU8uEam7fsOJ0UFrioo=;
 b=WVa76HzrgUeru4VD/iCfk0/Ttwqx1jfNx9ph6s4Otch91a4T92sHmmdSj0w8/Ha5sFEuhgw6Zmz7d11xfhyuDpeWhnx0iNBFfIVDaa2uAd0l1fHsIF0EUE+SV6CoqyzkwC0UbuovFwUxNeilqjoFDr4bF5fmzeUNie+2x3tKg7I=
Received: from LO4P265CA0199.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:318::16)
 by GVXPR08MB11787.eurprd08.prod.outlook.com (2603:10a6:150:316::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:34:31 +0000
Received: from ZR1PEPF0000E45F.eurprd04.prod.outlook.com
 (2603:10a6:600:318:cafe::a1) by LO4P265CA0199.outlook.office365.com
 (2603:10a6:600:318::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:34:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E45F.mail.protection.outlook.com (10.167.241.55) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 08:34:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iUVBKV0e8s9u3ZPSRXFpqSsfmU8uEam7fsOJ0UFrioo=;
 b=WVa76HzrgUeru4VD/iCfk0/Ttwqx1jfNx9ph6s4Otch91a4T92sHmmdSj0w8/Ha5sFEuhgw6Zmz7d11xfhyuDpeWhnx0iNBFfIVDaa2uAd0l1fHsIF0EUE+SV6CoqyzkwC0UbuovFwUxNeilqjoFDr4bF5fmzeUNie+2x3tKg7I=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PR3PR08MB5641.eurprd08.prod.outlook.com
 (2603:10a6:102:91::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:33:57 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 08:33:56 +0000
Message-ID: <b63d05e3-40cb-4c17-bd84-6c72fe98d66a@arm.com>
Date: Fri, 4 Dec 2026 09:33:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] net: make default address settings available with
 lwIP
To: James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, nd <nd@arm.com>
References: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P189CA0013.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::16) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PR3PR08MB5641:EE_|ZR1PEPF0000E45F:EE_|GVXPR08MB11787:EE_
X-MS-Office365-Filtering-Correlation-Id: 08cbf9b9-f788-4533-ce3a-08df51e16aad
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original: vhj6fA1DmUajJWqOmjgyViFP6FgA78HkMkeLf/QiFg6iZz7Lpe4mbU8dX5713frbOzmbn4K80h5SDzkd9NzC8q0vcDIM8nK14slbkIK4q3rIULopj8KiAPX7qKjDLQJGB3UoaQ1FkNf4kNNDwxcp0F9oarZnDxM9n+3galOl3nTzW1DCoGG7XxuW5YuB5Z9Xx3jy2FtT0lh1bQJg5D1TaU0aqag/I/o5ydJfaj3PpD5Zd97MESjshHlsxqZW60wMTUO7meOtaalBxv2qsThm3Vk6rfTPusZjwvEmenPRsyY+jtiewhHduIf6QnRQTZX7kpCQgU/H5uTbKbgQ31h5Kc0XnW9nMUEcs7XZpdqvFYYkq6Gsk55/Hy03DizpDGEYacy3nXl8DerW2A9h0hMa07UejbU8K0VIUU0HtUFKwpKugowFL3v3nB4Md45QeG5OgYrtX9dlDFwkn9Edss0XJ2jH67jsU+HDoKoRuRiz9kryDM0IPYS68hc+CyJLR1vULTw/u2FhaHsmgF/+rJfhzbFY7P6sB8ts+VwTcZ26Zl02D+h1yJFYMXOypvBMSE9peBj+/8kOyweUuhlevz2/ppQrVAaBeq51NMBbJcnykYE=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: dtrvmTWlbRit2enUbhqE9QyevDjYDC1DM7b03mpQ8li2OwtpkUxHZ+DoOmaV2RueMdQeR3Y8i+JQP5dZdVMy5u5BylqqewfDcztrBgOEQ1VBScBiMPG+CtnfWnz474eXhMtyVtmGqUcKREQ+fQgBKKXgGvogU/4ihXUeCJnjWQ2EDpz5Cwma3JND7Hdhv5l/SmjAmvlB+QnOPe4b6Bh4WyIQXnYNAKNQH139a8VObK/qTKJJ6wIAfzPPbsS5pen+ANSLgMPeD9UerouVcCJJFKJHsc2guzCOTHfwwd5/XBBZJ+WHO3p7mweuT/JsvVwlRV3KGZ12FFEJLWlwx/SyDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5641
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 83703baa-4886-4f6e-a52b-08df51e1565f
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|35042699022|14060799003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|18002099003|22082099003|11063799006|6133799003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: 1lfqlGE2T+RRHwoQuPBB+0mJ3YhoOz6tCxji3lefDJUlpDN8MH+1V4dRcHucocUp071nfAXnPJ/bdqidGRaKNzb4/Ri2Ex76Lnb4jV5YU+rAdL7U3S0nq8bbe7NO8ulFeyL5UqK/ERgqwrW7RuAUAyEqDafnQjW09ALRvxfvblHMCtRf3ccXCDjS7BkoAGXpew380lbb3oBU8j8gcaroy+KW7aacnIR28zWRmTSK8L+l08sLs770X7mbHUarkISLN9CongHMwH2JWrxsWJKHw52F+166uUku+KAkh20DkJydRxB3hqpv28eLofE11dg53gRXP+lUUnjzlYrgOoicXA9KTykFPPEx2g8gcQ8CFuQK+iwomC6ywytJSXmHfFtAz/AHAPwWTA/EbINCbkY04RrLRfvQZUNAzyR565tq8UU9+hmtW6/ki1C+Ik+9tfRz/oTFwS+cczcyFYZwuFD7OLKjG8QFSBhG6BO7UzA32i/OJ4MccFuIF9CNi/uY0MCRWVV44UpAfK66rZZRQZzYptgCuUZdngkWCDeLP1On0BP8vt1MX1t+4H6nTkHMRClRa4Ispl/f+OENgaOdcHQ2btmsYcveF2ALgaTVL6rCBxRCq2Qw1vt2Un/a1FrRJ04vH0oWjVf8x8wAO0GnlG320A==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(35042699022)(14060799003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(6133799003)(261009223027099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TVdjFi5PQMLfczP+eDROxGMvZpMJnnSj7vQWzgYFMJfDh5yJhD7ZK1i1BwfyMA7kGtzW92PAtkEBoPZgjPatJG7bWkHkK1jvzZNbaBeolP32Pte11AezoYp46SLNZ502aAnlTkKzHHfNU98OCN3AytuzEvOkYyft80jIbZiYbVjlk5g0Rc3bhLAtHKNFtZz5jh82NCJOpPHrYxmgQ4towqc49WwhnGkpKciwbRKdeytRCNP6HCuhi+uhsL0psWmerbxKWd1haaoFN8nyOCHNvPR985dCpGo8jNCBTz0/s2jotLd/ZITNxeEyVLgihy7RrwmPKEOUkaXwvT7lGcVgFGNBVOlLvFxdlftNQcY/XGK5GfMLz9+zh1JTMOqXTtUnvv5fmthLIC6kXNnIWPZgWRYZcmVbnbROASQiljdViN1NzJNJHTR5T7DENuBSJBHn
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:34:30.7494 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08cbf9b9-f788-4533-ce3a-08df51e16aad
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11787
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

On 29/11/2026 04:45, James Hilliard wrote:
> Expose the existing default address and root path settings to both
> network stacks. Correct the Kconfig descriptions separately.
> 
> ---
> Changes in v2:
> - Separate the Kconfig description corrections from the dependency change.
> - Link to v1: https://patch.msgid.link/20261123-submit-lwip-net-env-defaults-v1-v1-1-db2e3436c5c3@gmail.com
> 
> ---
> James Hilliard (2):
>       net: correct the default address Kconfig descriptions
>       net: make default address settings available with lwIP
> 
>  net/Kconfig | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> ---
> base-commit: d778970a189b977c14f93961d7009f404d895b5b
> base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
> change-id: 20261123-submit-lwip-net-env-defaults-v1-330a6588a9ea
> 
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>

Reviewed-by: Jerome Forissier <jerome.forissier@arm.com>

Thanks,
-- 
Jerome
