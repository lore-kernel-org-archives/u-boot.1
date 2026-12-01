Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C845606A330
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XrHty81w;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=CAFGznMX;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=CAFGznMX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20CCF60A44;
	Tue,  1 Dec 2026 15:25:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w_zeoj88HwOb; Tue,  1 Dec 2026 15:25:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11A4C6078E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138736;
	b=tWvpVy99+a8KisF/Klu+feLebGz/7R7nUTVFbJoVyGvbqJcdFR3UBlnqYH2PNAFmXTVb
	 J9TyVluVuaQX+UZTXu731c/iYvoVJnsYUD3w9W8FH0cjHTZ4Lz7Ll/Idzv3+5jMBbr9Je
	 LyMN/zFbPyjbU/EuXqBkfUKG2fU0ra16YMJZt3weEeNN5hh6errSe+XoCI8v/gnquDz45
	 vEdqThDyZr9kG8GXk6/UcHr4l1nw6kUJwfOFNJ6iVjTtdx5MoLkNWm/idhbjses1e+8Ye
	 +m1WaEiU+wSsyaXZE5UxwuEO1X2kL7PflUnC6WMoDzwhh6uEOXrCE79MU5UGlFuQmbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138736;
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
	bh=n+xlzV9c/PmE6AWUxg7/dXkGYWk3DephptABnlTaPj4=;
	b=KuKXM6oDjC2afLXDXHpzP00yH0Xa2ug0ULbm71nRAqs0zdUktdQE2clJMpHXAnOoIyaX
	 NiDXBgh1CchYqA8BpzX5rn0dV4EkYWpB55IQhI+XS618z6LReGmhpNOcGc6c055gSKcZs
	 pRdd24dSRNNS842X/tCd2vMKjQZKBjWevI8mgYdbON8t7XMrARSTFB5TCsW0Z/y4G7bmy
	 NGSW6o9KaEArvjBCqw77Xn/BgwDzGct1qD7Rg84JVuclv1odKicES0hLPF8h6FoLUsHKr
	 BS9QnCcU5vG7WrCRJ4b87ogtN1lzyjPa5E0tJR4DD4uZCv6aNpZIjFO0IQ1XMZ7MWVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796138736;
	bh=n+xlzV9c/PmE6AWUxg7/dXkGYWk3DephptABnlTaPj4=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XrHty81wMO32wXjaXaelBItzQCl8dJdpX41XkLWMHUZF99f5ofu2LiX6sWVw1Vg1Z
	 sk8HIDL97+jk8H0M0ClL9wc4JEmt2rIggBhrDfWOQ/32XDS+HaHsWJsg0G7nLOALwv
	 WTF1X2Uy9dzacFAUwU/tX0PwR8IxooQ0azTjinBOasqp9TnMYVvCL8Z+qJ25lQ2bJa
	 TZ7f+lOB8QtQovrqGsv/90FM/YipIfgqX/jg9xQuQVzCoiquBreIQiqbnTwuk8UhOq
	 voj3Nx5yaYibGeBuPQERIIN+LE90HwTh77kBbFEuNbLVnvlxocqG8yc4hM197eNbB/
	 JLSOHIXs69T/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11A4C6078E;
	Tue,  1 Dec 2026 15:25:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 72E40D1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6515640111
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sgw_koA9DyNu for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:25:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E182740079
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
 header.a=rsa-sha256 header.s=selector1 header.b=CAFGznMX; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=CAFGznMX
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E182740079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n+xlzV9c/PmE6AWUxg7/dXkGYWk3DephptABnlTaPj4=;
 b=CAFGznMX9DXVeNlgw917GviaP2cqnUxGB6AbyIDVsGu5cHyKKxD8jQMvTtrj32VPF/LvRp1qlst9PMvpnDfzExXAbTbMvDkhs/5ac9uSvD3evXv8frRkioDPVLf+zzXDRayuqJTR7s3DmU5Fwi87mXGtjq+lRKM70IPF965vfcg=
Received: from DU7P190CA0026.EURP190.PROD.OUTLOOK.COM (2603:10a6:10:550::10)
 by WA4PR08MB702314.eurprd08.prod.outlook.com (2603:10a6:1d0:35::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:25:27 +0000
Received: from DU2PEPF00028CFD.eurprd03.prod.outlook.com
 (2603:10a6:10:550:cafe::f) by DU7P190CA0026.outlook.office365.com
 (2603:10a6:10:550::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:25:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028CFD.mail.protection.outlook.com (10.167.242.181) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:25:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n+xlzV9c/PmE6AWUxg7/dXkGYWk3DephptABnlTaPj4=;
 b=CAFGznMX9DXVeNlgw917GviaP2cqnUxGB6AbyIDVsGu5cHyKKxD8jQMvTtrj32VPF/LvRp1qlst9PMvpnDfzExXAbTbMvDkhs/5ac9uSvD3evXv8frRkioDPVLf+zzXDRayuqJTR7s3DmU5Fwi87mXGtjq+lRKM70IPF965vfcg=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AM8PR08MB5587.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 1 Dec 2026 15:24:52 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:24:52 +0000
Message-ID: <fda7d2b7-32de-48ff-a0ab-05801d2ece8f@arm.com>
Date: Tue, 1 Dec 2026 16:24:51 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2] net: fastboot_tcp: implement the download data phase
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Tom Rini <trini@konsulko.com>, Dmitrii Merkurev <dimorinny@google.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Carlo Caione <ccaione@baylibre.com>, u-boot@lists.u-boot-project.org,
 nd@arm.com
References: <20261124-upstream-fastboot_tcp_b4-v2-1-e32162bbab5f@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-upstream-fastboot_tcp_b4-v2-1-e32162bbab5f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0017.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::15) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AM8PR08MB5587:EE_|DU2PEPF00028CFD:EE_|WA4PR08MB702314:EE_
client-request-id: b37e07cd-849b-413d-b714-3c0f124299c1
request-id: c70b25cc-1770-445e-cb8f-08df4fbf3ec7
X-MS-Office365-Filtering-Correlation-Id: 47888963-5d3b-43f9-6047-08df4fbf5360
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|261026121527099003|261021121427099003|261102123227099003|261028144727099003|261022115727099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info-Original: gU2apv7pANeag9MuckHwPnhPzlcig8D4xkYR8wnC68QaMGG0AW8fhTCLWuhRgG4DFJkEWFYKk8nvQ2m4wHQEP3pWvthcrkYtd2JDCPIv9t6C1Hg+iZZjGe2DFCHpQ5AqwYt/KpcNIcEnsQH/6R9AWAQ79NGvvgnm3LzRo4BbI573g6RHzLX82Feo9fnEe/2BMXRujpQVE88YZOvpuCMp70/lGvhiCGWB8TomZKt2h9si2QkWTbWj9Lv320gGur5C+gZLFTej6u+TdfVxQqyxCuRFuYQ7W3Rita+x/bCmFfJh+jTIMuL5pKLN9E0Cmby2vGEURTXAiCTxEVBop4Bl8Wmh7ljAtppf6x0PkGI0gEdosrsXaWYXmgJvmb8PZBL8aHfVEmw/9RG5oQg6/LRjAmcuf8Y4GvQ62bmB/RosWtrMaZ4mn20nZOKYuLFwv6b0cNbgXPJgzhu+K40KqIJoZ9YJC586xBtUVmecYmwhQZ9QGBsZGvK+tMhYfp94PduJ5d1wTVmIW2st27DR2locqbeMb6mfnQalDfvutUzVHmXjz0JquCwxPu+CDvC4flcmOPOo5QR7aUMUpjm1pLijCgK1eWTJxCgtdgaGSVGtpJM=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022115727099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: ad8aFl5Gz/Cd0FCrdme6LIlFkkhpPfWDWvPS0lm9qYnRip1KNtK9vWYoMY+YPWQWTTEdUY7Bcdu4nwp1e5AuZjB+LcV7TcGoJtBeTfOmYUE8e2YyRDKSdjziSHalTgM/D5asWIw2es9MyYwPi3C9qz6VZaKLCoQdD3vhPMpQjpZwjmy9BHIgnN9rynuWw5sG2NI0+ue4RhXTZ+DAxxFP1Ko5h3Uo4l9IRS8kWDhHudBdH3tcbSzWqGRfIBTrYAX15H9FtZFNpeT6sxaRlL88fCwEttECLmqTQlHy6FDc22rC2+Cq1/EEMlZ2JR+FrNdOGiJvqhfYXWVOGuQBT8eHoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5587
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028CFD.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c70b25cc-1770-445e-cb8f-08df4fbf3ec7
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|35042699022|14060799003|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261021123027099003|261022115727099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Fy7wK5ibRMZGZlppnaHQSUD8V4xcsqwL8l4hzQb42NXDHiG29k7IRjYS81pQQV4NKWxGQCB5YamUZEtb0oKYj8FH4LyXJXJDmP/qeDMlUe8AskZ1a53ukFvo7pp9Un7mDsFFFFe721jFxcMUY2EaXtJGRYLODCPK8gqVkCUXhWWDrZa/VvJZJYsJ+pfDBOmucWOPTMidt/Muk5M2g4nwla7xqi/BH1P/dZlUTpHxIIE45Jo+ZTMc9XY8aY3jUylTpxv6UsFL/ltzAS/CEG+oMlUlnLo81zJTKaJ0Lc0AJUrujxnAKxTIsGEzPRLQ+4UD01cPxhmX1jQHnvY2oaM5fqFi3jRhpzTbJ7sZFfGisbH7t5ON0CMnCRwviAWshy64vDpVSMWrHL3DSEAjGTZYH6syj9SNS5jZc4uHv0376gVUYyE7+DNMrBmzzrDcal+T+nBckj2EjWub6kygb1k5M7dtZEb+d6QMNCkQXlFAzjUFCOBrzTBD0o+HWCU40KQ55p/TVnN/JkgQnBYqTB30D1bOgPKttCQPhLQyBymH3VgbZ2GVIROMuq67pGV9PdNv+MI6gq1C5GcYSicO+XSOhfapGUh9QPNpAwL3HqBfaSPhFnFUK11+fhLUsdIxtSKyyF+Aj7ZGIKOnId821pJlFA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(35042699022)(14060799003)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022115727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: p+7stCXdYWjkzMWnEE4xdZ5JGeC9MGEuVuUku6z3snXlL63RIw8NlayH5XbjMVvoFmorJW9yQva/iMIvBK59U4Nl0AKc0qJoqUZQBcCQ59NMqPmVa4Ap2b9+VMO0appd0Hjudf1nCLiQuBSlf8AE+kybk97aD/Cgp0RPzw7eGpOKeqGhuXBx/sKU2rQVtdkKt+CCqien8SqSxxBgNNg0owKuATM2L2L4QZ4UrMBxFO0ljCSrncCreslP5Ep7A/DwLRKG1UUS6jxBe5MRnV5VmbxCEdM/P+b74pTYnRX+8QOTnP/VE6zB7UWJTWqiKCB9gapfgidU8s/QkVpzImWHCD31yizwAuUqBUZqyIoG33jBWL4io762iiytw7APImuEMrKXaS+b/nIeb+IeUNMGmb/oKPEVCVDZRmCnm9aXlY14Wgk34n+w6XamK1fRVpE4
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:25:26.5082 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47888963-5d3b-43f9-6047-08df4fbf5360
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFD.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR08MB702314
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

> After "download:<size>" the TCP transport parsed the image as a command
> and overflowed the 64-byte command buffer, so "flash" and "boot" did not
> work over TCP.
>
> As described in the TCP section of AOSP's fastboot README [1], data
> packets carry the same 8-byte big-endian length prefix as commands. Feed
> them in order to fastboot_data_download() from the receive callback, and
> reply with fastboot_data_complete() after the last byte. Segments that
> arrive ahead of a gap are left for the peer to retransmit, and command
> bytes after the data are kept for the next command. A new connection
> calls fastboot_download_reset(), so a download dropped mid transfer
> doesn't swallow the next session's handshake.
>
> Also check the command length against the buffer, and count the
> available bytes from the consumed offset, not the absolute stream
> offset.
>
> Tested on QEMU virt: "fastboot stage" of 1 KiB, "fastboot flash" of a
> 64 MiB image read back with a matching CRC32, and a new session after a
> client dropped a download.
>
> [1] https://android.googlesource.com/platform/system/core/+/refs/heads/main/fastboot/README.md
>
> Fixes: 443d319180a6 ("net: add fastboot TCP support")
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> ---
> Based on next, which has Carlo Caione's "fastboot: invalidate stale and
> incomplete downloads" (c99169ecd5a).
> ---
> Changes in v2:
> - call fastboot_download_reset() from Carlo's patch on every new
>   connection, so a dropped download doesn't break the next session
>   (reported by Guillaume La Roque)
> - shorter commit message
> - rebase on next
> - Link to v1: https://lore.kernel.org/r/20261022-upstream-fastboot_tcp_b4-v1-1-466a9f181ac1@oss.qualcomm.com
> ---
>  net/fastboot_tcp.c | 167 +++++++++++++++++++++++++++++++++++++++++++++++------
>  1 file changed, 148 insertions(+), 19 deletions(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] net: fastboot_tcp: implement the download data phase
      commit: 75fbb1458fc35221aeffbcd9a615f76ae1055786

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
