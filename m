Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA31606A333
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RAIh5idH;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=OD6ywzqe;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=OD6ywzqe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 01E8A81110;
	Tue,  1 Dec 2026 15:25:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6illkfwNyA_W; Tue,  1 Dec 2026 15:25:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CCB88110B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138738;
	b=Fo95EXamAAh7iSZ7BweZ+Z/bWZWjyglzYlEUonRP4jvcaqwokk/7n57LypD6dj7neGNc
	 j+d7oeZtsKmyx+3jt8zqQb2UK5b/pbLYRxxXwjEin3TiMufCssYg0opQHbZVTTk3LCeiE
	 HkzO1Y2S4sby8HjDsj7sG1RjL098Rf5ApT2VWkhsrjHeLwY44W+46lRkjISADTHZptTUn
	 oQ3TP9xUsCtZ/TG4/IumzxJuvjVWQLQSDK9ZFD2t/nF1TcEL6jljsaBSWK8e3cC8ZBWgR
	 1NlcqJ4nB4Uh96m3NJEyKhRWirxvbDgD/CqLfTP8Vx3dU9UQ5WXsDXHoJcrb6eAz8pA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138738;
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
	bh=YO/4Q1fRdDpnTmF9vHvEsg5m9ZKRgUCeGTOlSl7tUNs=;
	b=Ag8xszhH/qeizZGpOfmFfk49H+CE3X5UDKUdD2bfKCdXzQ1MoSp7OI2tEf1fcAb700a/
	 kz8+zGepjb7jT1EFlfRKyZnO7neNQIzVMMYz27G+o/UjjHwOXg0rcZmmSMtdAy9Kgy5/z
	 xQdkpC6l54rTjC0kssVJOy2puBUCW4fy5WDV1CQaxttAZWKfgOWo0HvJnaLKftYBAlmjR
	 pT2iGdwJL+zr1r2YfzEJmvXAiky3PZ31YtfIPqjkyj00GSGyR61UDkPbeZUuoZA8T+XAW
	 ZqPPIVeU22PVZGj5Au9bmgxq/hPNR1/opZnMWdzb+zH6LiR5in5BVyQg85L7/906OaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796138738;
	bh=YO/4Q1fRdDpnTmF9vHvEsg5m9ZKRgUCeGTOlSl7tUNs=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RAIh5idHbhSNoReOvdqWY67KIyRFZMFNxUplq/PnYoL3FYGZvBOPzoWv/2yyalKB8
	 1kQ/nFohh8Gj7RUITsvYZ7wxsyE/gdnN6g1iWW6NfiwHEUFUi06EQaGNIV4iNCji60
	 n3g5tDSeUd6keyzCUgaU7AwlGiqZLMVKg6irf3AglS4Vgnl7+uZRnr4J5Dh+kjhb83
	 zbwyNgXrkakTRAenf0x3KC4cQktHEB0TyQ0+gteDorb1deibqS2mzGfp/0laZjhOnH
	 Rt3578dLtI7Ezm4D8YDUyfrNvHu27BSsREMoeltEfKmmZZKpPoP5x7IlTBMO1Ac/qi
	 kElaSpLxw3EVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CCB88110B;
	Tue,  1 Dec 2026 15:25:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 25484A0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0ADF2608EB
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xBVn-4wkj1_j for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:25:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B7576078E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=OD6ywzqe; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=OD6ywzqe
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B7576078E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YO/4Q1fRdDpnTmF9vHvEsg5m9ZKRgUCeGTOlSl7tUNs=;
 b=OD6ywzqejxi+iYsYmRJl8Fptfwbwpe7ZN5Oh1mEUi9L1wYUigisDtOit22yLFdA3F80rJR7J7nCImX7UN/opWqMPDk8oqjsNwmy6tYl+QE5tGCC4tsHwcXVmwtYmhPs24WZNRghsxY4Gv2XzwZvfjbyld+xRmtLGtWeIPzFEejI=
Received: from PR3P189CA0003.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:52::8) by
 BR0PR08MB746466.eurprd08.prod.outlook.com (2603:10a6:2c8:66::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:25:28 +0000
Received: from ZR1PEPF0000E6B2.eurprd05.prod.outlook.com
 (2603:10a6:102:52:cafe::43) by PR3P189CA0003.outlook.office365.com
 (2603:10a6:102:52::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 15:25:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B2.mail.protection.outlook.com (10.167.241.89) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:25:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YO/4Q1fRdDpnTmF9vHvEsg5m9ZKRgUCeGTOlSl7tUNs=;
 b=OD6ywzqejxi+iYsYmRJl8Fptfwbwpe7ZN5Oh1mEUi9L1wYUigisDtOit22yLFdA3F80rJR7J7nCImX7UN/opWqMPDk8oqjsNwmy6tYl+QE5tGCC4tsHwcXVmwtYmhPs24WZNRghsxY4Gv2XzwZvfjbyld+xRmtLGtWeIPzFEejI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DBBPR08MB6012.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 1 Dec 2026 15:24:55 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:24:55 +0000
Message-ID: <bd3830cf-fa68-4281-b55f-d98e9addd33e@arm.com>
Date: Tue, 1 Dec 2026 16:24:55 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH] cmd: wget: honor autostart after a lwIP download
To: James Hilliard <james.hilliard1@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, nd@arm.com
References: <20261123-submit-lwip-wget-autostart-v1-v1-1-eb4959d4e4d7@gmail.com>
Content-Language: en-US
In-Reply-To: <20261123-submit-lwip-wget-autostart-v1-v1-1-eb4959d4e4d7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0017.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::15) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DBBPR08MB6012:EE_|ZR1PEPF0000E6B2:EE_|BR0PR08MB746466:EE_
client-request-id: c223d1c8-7129-4c0b-897d-53b4c41396bf
request-id: a9e406c8-929f-4da7-246d-08df4fbf40ed
X-MS-Office365-Filtering-Correlation-Id: 492bdc79-5aa1-4f68-278c-08df4fbf546b
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info-Original: i+ZHLJUsy9UTRytGRrlLtBt1WshDIQ8dAkdR3JAOoK3xE6pJ8WCZBMLb54YQwaSeZiBRPgs1Znyy4UGRsMeDBthqFsL/qNd6a+p1+/buC3mgFVkBTMPJN+4qe+yk2T7LifSeuid4c5+US2l6isZZr6Nw531AC3CDzn85ExN52oVrOGsk9NvOq+hY47RxsvXFQhO7qL5NHUuZ3u4SpQh8sj9vRRwRNJEtT/V0kMbYCNzFIWyU0H4v46yR/+PmNBNhywxqs3Gtyz/3WeSvAWK1EOweYckfzDtBnp20G9bBEkSVE1WO7BxxGcNwlEofkI4U87U7Elo/cRruqNm4vBflxuGxMwjOkxLGnLWmo25Y/qrwl0b35cwp1RTDSkHpDZbpC3M5yxO+sNDM4C99RlluooYhGpm2tg+MuaHh8B1z4aVnoc0Xqwqj4t5purGcm8kcVfT+U3MNgIVSGiORSIlsK2lqH2VXwPpUhRZYhZNdLliuG9Dyo/Q6QLIGODjGwuxT/XFzbXAjcowJzKvOD+bVJVxf7IPx+s+kXUVOLrctRRgG24kKKT7JKcXLfoqiIHLwEJFgQvoiz8Q+K7MgHj3xZizk5aC4mG+dhyI4MvOQyWVuuz7TufR61ejsqqlvFoEU
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: epto2I3UxuP0k2HXAMg9rbb6TkPc+kqu1hrA5FhvRz2lZxr7ZPpPh6D/GUIgVdTZbI9TsErKR3zO0BKq/UPdvSL3mAz5pwqzFUWzY3cSGTOYHkpxUayLF2FNLAV4ghYsZfQbEywumeljncplWHzVt6sZjs/DEPXBC6PrQtmGGUdw2PpoMiVy8jsluIfZlIL8J+iXWq5Vb0kBYnUUDGIDspnhvmjrrm9TaiRs3ZCCZLfTsBZ7Qp7IOJtgHYcPGuIalBxmP4s4ocO/xb5Yr3jhLzE6cj3EK8JsR4ivdzZobxIEAhQoQZ7DRnkDvz6K4mqvpZ548PPrDNos4sgAEhV5OQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6012
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6B2.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: a9e406c8-929f-4da7-246d-08df4fbf40ed
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|35042699022|36860700016|23010399003|14060799003|1800799024|261009223027099003|18002099003|22082099003|13003099007|56012099006|11063799006|10067099003|261028144727099003|261102123227099003|261022115727099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: NJWDOkjUe3N5rlepmXggRlcchUYSgya5922ZcLvELlcF61ci87VFYEJ1fGXOG2zZAKPkurL/PAsMqqxehUusGpWZscZFAniOuUB9YgAUazYdnCUN1t+HL3Y11qQBYgWZ2E4V7lw/LEZzZlbDeD7Bp3ZCu26rDkQVuc8kjaW9GBeNJig57ag5sar3k6aH9S/4cJ2NW6znNJonU+p5tJNKyDjnC5EVVfzw+Pptsqr0Zx2QXxZuRLjlPq/9JD92ReDXTnirnHMIXeSZb0qAJ9lLq/eCYmj30bc0kJQ94osrkCV9QG7JcxEovWHJSiPnAsPrSMIBLWDgZ8qLbkY5n1EOEyubDP8IsCvFdE1nox8iHz5xlun73H67QanCdvREHxkwyvCMnfehuIX9AIr0UFsbYJyuHk101k+G4TGHb/R18tRlxlZos+PFH+Gs2+LZ4G5oVPoERiNOGDO9z2BU8dQVqcib2uFhYuoliHj0k/hTAk/iOloDUNxgnwmiM7In3tiJ53nBaL88Av4c9kyiIOwvHBQRwnHehsk/tTEq1wCv3oHswtHrYhUD7vE3b+yUpjulJyV5jKYwXOzxmb96PuOPlKmEQv0g3CGIliy7BfiE6FKqaxOAe+LfsYV3WbqJAUXfJtuKtHU24bSNUrMcAbT0vmnqh24fJ/s6Q8Urrr8olxs=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(35042699022)(36860700016)(23010399003)(14060799003)(1800799024)(261009223027099003)(18002099003)(22082099003)(13003099007)(56012099006)(11063799006)(10067099003)(261028144727099003)(261102123227099003)(261022115727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: P0UktUcgL1ugrgHo40BlEvrw1oHKORGOklatOquXFx9v+MHqLULFWKI0IEqn+1zo360prmuWP5GIz0z4BLQcTd9CpSq36oHUj7fSCFhSq1gHuaNXYnQBHXWUIq6QpDgdF7d5f6xfuISwOq1WydygBdTd98X/xyT5iMzjyN5mwrZY67I3la5zWxvBi1xhQcMqtQOPQ3NNH69ElDcuFA7KRm7VPiE998ma2mOyK+KOnLoDIyagxRbSWJ5jL24fBandu2+VxYrf7LUeo5pecSvCzC5sbB3AOy5RExq4AsnRdIFJptAgIS1ShyKcWGQ6d0+5CExH8Iq5w0JxZywGNx8y7M12rlc/WtNgJ3L2K7ZzoCdOnJlWLrp1SzdiNQ2iCTulZVVSRhFivVvx6vvuMqvk9CpSsrbiZgGl7IxOj9n7UQDp0EOJcxjcE5Ub7oKuLW8Y
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:25:28.1998 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 492bdc79-5aa1-4f68-278c-08df4fbf546b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6B2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR08MB746466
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

> With autostart=yes, the lwIP wget command returns to the prompt after
> loading an image. The legacy command passes a successful nonempty
> download to bootm_maybe_autostart().
>
> Call the same helper from the lwIP command with image_load_addr set to
> the download destination. Propagate the boot result to the caller.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  cmd/lwip/wget.c           |  5 ++++-
>  doc/usage/environment.rst |  1 +
>  test/dm/lwip_ipv6.c       | 42 ++++++++++++++++++++++++++++++++++++++++--
>  3 files changed, 45 insertions(+), 3 deletions(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] cmd: wget: honor autostart after a lwIP download
      commit: 948139095bc135f8f211616374bc18fd4b98ba0c

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
