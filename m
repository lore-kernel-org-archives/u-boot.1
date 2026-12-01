Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB68C606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lQRD9Xwa;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=sJhQRhos;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=sJhQRhos
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 859D5810A5;
	Wed,  2 Dec 2026 13:30:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jM9D3RoJ4IPt; Wed,  2 Dec 2026 13:30:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E40B7810F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218242;
	b=F1KZWhwLP0It15bWOSGGLgaObj1F72hw4EKT0mfXpExf5TuJnLzyMIZUpO19P/40Ovkc
	 LTv+LlCKXZeLCp28n4E7Kn+pMtyxf1hwnKMyf/0Vb3i2lTE7+tfjJhjPls3euIhjV8E3G
	 /PiWx3I/6R+zDTUW1eT+rn2+ewWJZy4MSXHVl5E2i578LJ5+nN3lY5GLY9+iJE8zz2lED
	 +ghEOVj8vMDIT99WWVfIYd6fAJfI0cHH+9ibd5P+zOafOqLjoC9Qi6yF7wXiUF93Cj/5X
	 o1YFBXXw1Wi24+MJVkiHD3zpD6Y7FIoWWdBbZLStRWsRJFnDLH2O/yOuAhZx2YnbCtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218242;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=69xrtf4KFVXHAdqN1bQ9jr3Y+6ucUx38/AF8Ce3Y8Ew=;
	b=AjcDG0w4y9H8GORl95RpUdhTIqiSlUTZT0QFRoVbTnSLBujLfoDRalz78CBONCLNQWzd
	 y2Hx+UYirP46A7UTB4l4RnePPaSpU/tWhQD1ko4FnEDGiNFU9j3O8U4La2edVU4Mzt4I4
	 478zQTK8jMDQaq7UYcrd9xpfjW8M5EMFdDATdFfyqQ8JqKmopq3l6rL/dJuYyStiTmWqm
	 lN7GhydcL0NJfmhWi0H4th4yDYEKpZVD0FEQeiL97aLoVV/BDU5wMwNUpmd4XtQ7gvSzU
	 0m8TqT/qZP14PkcDqplkT8hK6Gs2/YoFB6bn+mjV6tJSOa9Tu2JFTKIdQ5nRRl0Oqww==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218242;
	bh=69xrtf4KFVXHAdqN1bQ9jr3Y+6ucUx38/AF8Ce3Y8Ew=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lQRD9Xwa2mL9r7e1xWarq5YrVUrO3q4KfkkoOrS6c7ojRCS5VwJUrcMVC5Rm+UE+O
	 8e8hwKBsokHlZVydgVZ2pnDTXLPo6TTHhGY1pCmzPqrT0peouM7ORXc83HKH/v4HFU
	 EUiuLg3JpQbDuIMqkzXPEefHumPqEwEqBqQryRh8pZJGhEFcKg973PO5RL2M6nJs4l
	 6aN+rvUR4U4GU9XJ0p/vJXfLzXLdXzigJ9tw49xwD9wqYwsQSBtkxhJOlc6yona5zo
	 VIvpWmq8VsZavUf65Sh4s0pWher06OEY2XYqeFIJQJqv6e+FLY1ubuaE9XAttlYgcU
	 wMRrOOdtKMtyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E40B7810F0;
	Wed,  2 Dec 2026 13:30:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 393D5472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 36A7A40111
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sxDaKKyHOd4x for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:25:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 262E840079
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
 header.a=rsa-sha256 header.s=selector1 header.b=sJhQRhos; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=sJhQRhos
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 262E840079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=69xrtf4KFVXHAdqN1bQ9jr3Y+6ucUx38/AF8Ce3Y8Ew=;
 b=sJhQRhossJCUhv1Ah41CbK0r8rTgwoVlibT2qbcN6W01KPfBgHmL9RS/JugdDFTmSbcvtFgKokvAS2XKpNbN2A2276cmclhHbOfTa2IAF1M9CMJWSavIdvojM0ExbKbP+GXpUZ3EUbmy0JL8Q5iGzMXriu5OYkpfyCB1azPNVXU=
Received: from LO4P265CA0305.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:391::9)
 by DB9PR08MB7470.eurprd08.prod.outlook.com (2603:10a6:10:36e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:25:40 +0000
Received: from ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
 (2603:10a6:600:391:cafe::85) by LO4P265CA0305.outlook.office365.com
 (2603:10a6:600:391::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:25:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6AD.mail.protection.outlook.com (10.167.241.84) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:25:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=69xrtf4KFVXHAdqN1bQ9jr3Y+6ucUx38/AF8Ce3Y8Ew=;
 b=sJhQRhossJCUhv1Ah41CbK0r8rTgwoVlibT2qbcN6W01KPfBgHmL9RS/JugdDFTmSbcvtFgKokvAS2XKpNbN2A2276cmclhHbOfTa2IAF1M9CMJWSavIdvojM0ExbKbP+GXpUZ3EUbmy0JL8Q5iGzMXriu5OYkpfyCB1azPNVXU=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DBBPR08MB6154.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 1 Dec 2026 15:25:05 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:25:05 +0000
Message-ID: <3c312039-9c79-4154-9bd8-0e86e1cacdc1@arm.com>
Date: Tue, 1 Dec 2026 16:25:03 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 00/19] net: lwip: bring up Ethernet links and load network
 boot images
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, u-boot@lists.u-boot-project.org,
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Casey Connolly <casey.connolly@linaro.org>,
 Piyush Paliwal <piyushthepal@gmail.com>,
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>, David Lechner <dlechner@baylibre.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Peng Fan <peng.fan@nxp.com>,
 Carlo Caione <ccaione@baylibre.com>, Daniel Golle <daniel@makrotopia.org>,
 Alexey Charkov <alchark@flipper.net>, Anton Ivanov <anton@binarly.io>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alessandro Rubini <rubini@gnudd.com>,
 Mingtian Li <limingtian@email.szu.edu.cn>,
 Romain Gantois <romain.gantois@bootlin.com>, kongchen <3305708832@qq.com>,
 Anshul Dalal <anshuld@ti.com>, Andre Przywara <andre.przywara@arm.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Aristo Chen <aristo.chen@canonical.com>, Heiko Schocher <hs@nabladev.com>,
 Francesco Valla <francesco@valla.it>, Neha Malcom Francis
 <n-francis@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, nd@arm.com
References: <20261125-submit-lwip-network-boot-v1-v1-0-63df291d9392@gmail.com>
Content-Language: en-US
In-Reply-To: <20261125-submit-lwip-network-boot-v1-v1-0-63df291d9392@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0016.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::10) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DBBPR08MB6154:EE_|ZR1PEPF0000E6AD:EE_|DB9PR08MB7470:EE_
client-request-id: 7c789378-ac57-400f-8099-1178db4a401b
request-id: 846e332e-de03-4747-1e06-08df4fbf46c1
X-MS-Office365-Filtering-Correlation-Id: c5c89a04-1742-4f86-2136-08df4fbf5af3
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|260925021311599003|260925021911599003|56012099006|10067099003|260925022911599003|261022075727099003|261022105027099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|5023799004|261102130727099003|261009223027099003|11063799006|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: OXTT6NapoZhoylIJAGkVV9mtNl84ud89t/8RCGWTx5gHT+cZxT/9F/DB7oMLvrLREHm2PZWUDhoD2buR2aCMiC+9CupkxSywrUDVa/of758nxOje7CS8rO6MdYgk0GzLqGhqbQEzZLYkFnTRh8csUXyBs0gntLueaO/xCgo/fAQCqgzj5LxanvZQeRN6rCT9bFsL6MNCdJdeuV0v4VXa19z+d3lOzexcVf8dq0f9i8SR4OF7XhjKdzxi1YMfwma0SMso/Mu26tjd1nTyKR39xAYHGpbGDMvhUKJYWKwv0H0h6ipj/cYwBw5WHtn3ig5b/Gly7eboKFxDoKJBxqwBxLGm6m0V1P8UtOQ1TfKmmIl/m0ED38bv6SquKBpX+Xrjov6dLllNuMY4qm+jA5q/bzrk2oDah9MaOzEpxZxH+D5Q+c4hvypy/hbDVUfOJd7s2e6n4qqs9h0rkAqox9H3mCEB2/aiMQx11OzGQieIkVx9TL3wFyO+6NGiRay/k0ESeEmC9Z+7hp7euNF/QmDYXU0acAjHBYA5Q5Cjc3l/OXp+wrzyrR69ixZ9BhHaQVyMDIti4eHHGV7kwjfOeKgkuFD2CjFyh3a2Ix0OEGtY4mWi+M3PBy1gIxProBF+Z/qJ
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(261022075727099003)(261022105027099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(5023799004)(261102130727099003)(261009223027099003)(11063799006)(18002099003)(22082099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: gpD3lSD2eC24d9VHaP63TNGPHwealrMIoMLs5ZKvdMSV13jx9hIPHsVu7xInAPTjwm+wWsHWlc+fTAjhrmJ0eJMf7UNoSfcaUp4MuLJpv9VNtR56B0Ha5OZAXPfFgbfZAMtAd+mGxmEFid4BuEQy1+g9bEiGiMbTUUZMkqNLz0n6rMRrmEm0nvc97wQjhtaPOP7wrts59H0sehTqeQBz2KK6vxwrpxFoDPCxdsgpv/lUOYceZpwJTx4gxnicUyr0XauEVcacY/EDwG2ljMnkvpTT/VnuP7hpkTMBSiR9aiMnWD95Kr1kgUCL9uoo9xUiNGCmwp1TVcCwQbtq9ZhEGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6154
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 846e332e-de03-4747-1e06-08df4fbf46c1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|23010399003|82310400026|1800799024|7416014|376014|35042699022|36860700016|11063799006|5023799004|18002099003|261009223027099003|3023799007|13003099007|22082099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102130727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022115727099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: vzYSfvJuOwREtV1CEKk1/bC5GrfGrGmHOTaezwzm4i5xDvL9/+Efu5+Tq+dOiNHqIPiCWNH2rNGGPTuwMtwb7dMc5p0hxwZBdqbfIx8iNgQG6VQiR6jYLrJx5YUFnGfLxRRNmjyj0ynK7Qr4ACqM7J9irqHtATybq5YaOuu+JeDd0FSMaBIbswlYUS6lzR0eyhpx86TeNGuKpcGHfAokSOclPKICJ/4+BG0Gdn0zdT4L7dfOYOeDWnQTesSYIy032D1rlUATJMv5Gcecj5lXBr17BYy6YmxJFiEkH2uMdynZWuqjjw06M+xsui/OzkVrUD4HQCuOoPjdcimbhpKOXpc9xscOADeULsPfM1pXXOHFX6XfaztG0WDO9mlWmPOz0ggOX/TXY0jAOrzsSIIcR2H4b5GvR09ydL+SZu9dlUk39+wYaW2EVGtGfzEi/KjXf6e8BS/YKSUfEqmx5B3fW1TCvB6QaDHqjFI3dSVO9cw/1CHccu+5ons1PMWAOfMOFvJ8ur4KEcxFOPpsvWn+V3V5LzVwmvknjq1Y4aQr51JzAVwJcx3OcVKzvUoFuyN/OngVYPFFEzEX4dA1KS2VIfqQKj4UQfVp6OeLeFuT0+QmM5v10CiGec4SWKTZPC9dCR9KenfvklN6sXE5nFOGslO8kok42WSUdtHQG5JoHBA=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(23010399003)(82310400026)(1800799024)(7416014)(376014)(35042699022)(36860700016)(11063799006)(5023799004)(18002099003)(261009223027099003)(3023799007)(13003099007)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KH4MosGl7T6gRLK7cS9iY/J3HFddDC5N/O7lHV2oMvSBPH71Ed7FL0BJjZzWfcjBrUO8dHqglZm8AARqebYaDzQ1a6vQVGw2saaRUCUAeIo/ZRqQ2g46IckoEHco54XbtK0OoDTjrjtJ4jNNhWUu0CgVfjmhJW1EZ339D4QB/Nr+nf2HLpBb22LQgnvaAgj3O47mFjSZYVtCdKMO5PnFsyNLIj/IFVmQq3pxnjxH8S1gIID40AtyDv3JLWuaNc48S8xI8oxOxFHK4VzxeG4qdPzEVyvcYn5xalV4Qxxxs0x5wNxtsz3Q9W+raAs7igosJsKK6FEBvXWiL3BbQkc1a8LZEW3Jv7SJR9tlNEUonotRvcUasHsUMv5IaeBSnfqdwbkpA/rqomaAWSFQ49hl+eEbuVJ9YHxBgg0q/IdUDaRVRm5nknw3FrGBfFA8EdbT
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:25:39.1754 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5c89a04-1742-4f86-2136-08df4fbf5af3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB7470
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:26 +0000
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Boards booting over Ethernet need a working link and an address before
> they can fetch an image. Add IPv4 link-local addressing and reverse ARP,
> honor the configured VLAN, and let boot scripts obtain the Ethernet
> address used to reach the boot server. CDP can supply the VLAN settings;
> on NC-SI ports, bring up the sideband channel before starting an IP
> client. Both management protocols receive their frames before ordinary
> VLAN filtering.
>
> For NFS boot, use a reserved source port, restart a timed-out download
> according to netretry, and honor autostart after a nonempty download.
> SPL uses BOOTP or DHCP followed by TFTP and loads the image using the
> received file length.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> James Hilliard (19):
>       env: invalidate caches after bulk imports
>       net: lwip: support the IPv4 linklocal command
>       net: lwip: apply the configured Ethernet VLAN
>       net: lwip: export the Ethernet address used to reach serverip
>       net: cdp: decode advertisements from the complete Ethernet frame
>       net: cdp: calculate checksums from network-order bytes
>       net: lwip: discover VLAN settings with CDP
>       net: lwip: bind NFS requests to a reserved UDP port
>       net: lwip: honor autostart after an NFS download
>       net: lwip: restart NFS after an RPC timeout
>       net: lwip: support network boot with reverse ARP
>       boot: pxe: allow boot without the DHCP command
>       spl: use the known file length for raw U-Boot images
>       spl: fit: read the exact size of an embedded FIT
>       spl: net: bound reads to the downloaded file
>       spl: net: load a boot image with lwIP
>       net: ncsi: check the selected interface before probing
>       net: ncsi: track the outstanding management command
>       net: lwip: configure NC-SI before starting network clients
>
>  board/sunxi/board.c          |   1 +
>  boot/bootmeth_pxe.c          |   8 +-
>  cmd/Kconfig                  |   8 +-
>  cmd/lwip/Makefile            |   2 +
>  cmd/lwip/linklocal.c         |  71 +++++++++
>  cmd/lwip/ncsi.c              |  23 +++
>  cmd/lwip/ping.c              |   2 +-
>  cmd/nvedit.c                 |   7 +-
>  common/spl/Kconfig           |  10 +-
>  common/spl/spl.c             |  49 +++---
>  common/spl/spl_fit.c         |   9 +-
>  common/spl/spl_nand.c        |   3 +-
>  common/spl/spl_net.c         |  23 ++-
>  drivers/net/phy/Kconfig      |   2 +-
>  drivers/net/phy/ncsi.c       | 302 +++++++++++++++++++++--------------
>  env/common.c                 |  25 ++-
>  include/net-lwip.h           |   2 +
>  include/net/ncsi.h           |   5 +-
>  include/spl.h                |  20 ++-
>  include/spl_load.h           |   2 +-
>  lib/Makefile                 |   2 +-
>  lib/lwip/u-boot/lwip-hooks.h |  10 ++
>  lib/lwip/u-boot/lwipopts.h   |  19 +--
>  net/Kconfig                  |   8 +-
>  net/Makefile                 |   4 +-
>  net/cdp.c                    | 311 ++++++++++++++----------------------
>  net/cdp.h                    |  17 +-
>  net/lwip/Makefile            |   7 +
>  net/lwip/cdp.c               |  98 ++++++++++++
>  net/lwip/dhcp.c              |  71 ++++-----
>  net/lwip/net-lwip.c          | 188 ++++++++++++++++++++--
>  net/lwip/nfs.c               |  77 ++++++---
>  net/lwip/rarp.c              | 181 +++++++++++++++++++++
>  net/lwip/wol.c               |   7 +
>  net/net.c                    |  79 ++++-----
>  net/nfs-common.c             |   5 +
>  net/nfs-common.h             |   1 +
>  test/dm/Makefile             |   9 ++
>  test/dm/eth.c                |  81 ++++++++++
>  test/dm/lwip.c               | 233 +++++++++++++++++++++++++++
>  test/dm/lwip_cdp.c           | 117 ++++++++++++++
>  test/dm/lwip_dhcp.c          |  23 ++-
>  test/dm/lwip_ipv6.c          | 116 +++++++++++++-
>  test/dm/lwip_rarp.c          | 139 ++++++++++++++++
>  test/dm/lwip_test.h          |  42 +++++
>  test/dm/ncsi.c               | 369 +++++++++++++++++++++++++++++++++++++++++++
>  test/image/spl_load.c        | 113 +++++++++++++
>  test/image/spl_load_net.c    |  43 ++++-
>  48 files changed, 2444 insertions(+), 500 deletions(-)
> ---
> base-commit: d778970a189b977c14f93961d7009f404d895b5b
> base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
> change-id: 20261123-submit-lwip-network-boot-v1-80f73f7fa642
>
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>

Applied to u-boot-net branch for-next [1] with local modifications, thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/19] env: invalidate caches after bulk imports
      commit: 28fdbaca10aea91f21384afdbf255a730eb95b49

[2/19] net: lwip: support the IPv4 linklocal command
      commit: a8fa1eafd30168a2bad0ed291ec78ef841fe242c
      Note: Applied with local modifications.
      [jf: add linklocal_tick() for 100x faster simulated time]

[3/19] net: lwip: apply the configured Ethernet VLAN
      commit: d56488eac9f57e776eb08df14d48bba4a460b95d

[4/19] net: lwip: export the Ethernet address used to reach serverip
      commit: 724ec9be6c38fd477a9d8ba557fb04eb366fb9e9

[5/19] net: cdp: decode advertisements from the complete Ethernet frame
      commit: 59cf892d054d06cfce65df893bae0008a3fed462

[6/19] net: cdp: calculate checksums from network-order bytes
      commit: c7d5fc75773dc0d1cc068c67381685bf58599be0

[7/19] net: lwip: discover VLAN settings with CDP
      commit: 036c8faec682e116bf3c24c2ebdd5c3e34bd0587
      Note: Applied with local modifications.
      [jf: make lwIP VLAN support optional and disable it on
      rcar3_salvator-x to keep its image below the size limit]

[8/19] net: lwip: bind NFS requests to a reserved UDP port
      commit: 3dac8d7499e22aa1b79e262c689622b845332469

[9/19] net: lwip: honor autostart after an NFS download
      commit: 05c4044398e862b39620f7c91d6b04c2243196ef

[10/19] net: lwip: restart NFS after an RPC timeout
      commit: 427cbd1487916ac8f4dc0b6e89d5d55d501f2f1f

[11/19] net: lwip: support network boot with reverse ARP
      commit: d31c3c497b0d318d0da32d200437ddec87269dd7

[12/19] boot: pxe: allow boot without the DHCP command
      commit: 9968294b38487b5a166e6c9fc2802a755b5a368c

[13/19] spl: use the known file length for raw U-Boot images
      commit: f0c3269d06bd536dcf9ba851f395893148fd0363
      Note: Applied with local modifications.
      [jf: fix two forgotten spl_set_header_raw_uboot() callers]

[14/19] spl: fit: read the exact size of an embedded FIT
      commit: 7b4a770337813f52b73c940b4c46a15886114bfe
      Note: Applied with local modifications.
      [jf: fix trivial conflict]

[15/19] spl: net: bound reads to the downloaded file
      commit: 3192c708c6f742297f995669b8ee4911ec72b4c6

[16/19] spl: net: load a boot image with lwIP
      commit: 86a9c0af38656dfdc0cf7a6bf9d8e95ea8e4938a

[17/19] net: ncsi: check the selected interface before probing
      commit: 2df0ec64c3bd5e1ff116aee3cd67f79053adfffe

[18/19] net: ncsi: track the outstanding management command
      commit: 28da3645b3aee11782416819bc1ac2d72ac1e7b8

[19/19] net: lwip: configure NC-SI before starting network clients
      commit: 2531adc12c3d549bed5ebbec17cc51bb0412aa73

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
