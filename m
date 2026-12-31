Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC0F606A685
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PaBI57L/;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WZthGKcf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WZthGKcf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A526C40624;
	Thu, 31 Dec 2026 09:38:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JxNVKojJT1M9; Thu, 31 Dec 2026 09:38:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E59E240627
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798709904;
	b=XG8bvGIZPmNEppCSk1yG3UhbiK47ZLtOxCSQkCbsiprF891bDXe0K+r1Nlrm7TVJIoOG
	 8hHTKbu9aZ1cMenNo6rp3YK2BhpjH/Hd8+vdSxBhoE65JJeLxQGIPyCC1sA2lALQw/xyd
	 tVNEoEEAJ1WKgWsB0U+/T0G/PAdnTgB0hqzSlX0DNDwR3aT9Rwi+frAHy3JEzA3kHaPJX
	 GIJcFSNMlD893bZcQ0uzM53FG1LgBdU9oCLXFr+zkzhvzbSOn9j3Kj0GhMTiob43twcYW
	 f5zgHCQuVpuuHxhXDGEQn/HRV4v2L7SckOSaUIU0R78WB9tMUFXHh3bSibFOpXNE6Vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798709904;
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
	bh=cp7TjEp2QW7+iKKvU0fiqZD2HAFzb+aaiuPZWoxkxCs=;
	b=OGJN/R+rJpAEgfOmij1tAmnXaToogTxnzVA5aG+N2t+BpS7O066iIipC4+k924uPlAkW
	 OZJRARc9T+Cs6WT0zS/mxoRuBC3+lnoshT1cVsQf2WD+2E+uAt2G9nIhZGjU1Q/wLleCc
	 w91cu7utAP5ZPT0vpEL4DvIYyklgtGP0SB9W3i6LvXOndV9n+xwPh1v3cJwDi9qqh65S2
	 Q4y41E1s+B8o0Drtfycn9WeDs6a0lc96V3c/NcA0JT9PnSNi6uMJTngCxemsgkz6tq0Q3
	 8YT5MOv74TGd/DhXJTyydJ+zXUkfEH1LdjKO4mn642saA7YWiOfngrFVQ1CmuYNHtdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798709904;
	bh=cp7TjEp2QW7+iKKvU0fiqZD2HAFzb+aaiuPZWoxkxCs=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PaBI57L/M43aoRTmg947Cnrbxb0skga9+HwVtumC1IBxs17I6fkCQl5/yAZDJ4kG8
	 Nusb2JfWk3Al8Y8ak7Hhdr8IYFuAb03kMcd+8nUJIYS8H8Q2qY5BqGo4oKCI0WjbfF
	 YkntNHH6LiSjy86UYJ6Ud9NAvDJmjRFbWVZaYati2E+ozOED9w6aFo59NbhFX3d179
	 PryKmu4Lm5rFNAD1zwyN+0AaiFZK4418vYkytSU9MBbzP9ZlCtifxMfck75+Q3zwpP
	 n6TOG3yuTY8kgfrySg6ZpeWfJGJG4Lf9Oaxtk6enXidcb8EpWMpoxxilk/7Jle70j1
	 WjN3GWUXRmcEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E59E240627;
	Thu, 31 Dec 2026 09:38:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BA016448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:38:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB32C400B7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:38:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0pt9ZEmAXUbb for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 09:38:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EA06A400A7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WZthGKcf; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WZthGKcf
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EA06A400A7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cp7TjEp2QW7+iKKvU0fiqZD2HAFzb+aaiuPZWoxkxCs=;
 b=WZthGKcf9x0xbWX4CoxPn2m7trpiqWr75ZFv0EzJyURpauNFXejzNUVxGFvFROEburqtC3KJX8gss2lxISYturl4t4vXD+ormJAf9UsYhNRFXIv+L7mbOREevd381iK+jUjFA0ykvaPnHgH1jWA5SkcaxmpAnjb6C1m9i0UdQsY=
Received: from AS4P195CA0014.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5e2::10)
 by AMDPR08MB11673.eurprd08.prod.outlook.com (2603:10a6:20b:73c::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 09:38:15 +0000
Received: from AMS1EPF0000008D.eurprd05.prod.outlook.com
 (2603:10a6:20b:5e2:cafe::75) by AS4P195CA0014.outlook.office365.com
 (2603:10a6:20b:5e2::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 09:38:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF0000008D.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Thu, 31 Dec 2026 09:38:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cp7TjEp2QW7+iKKvU0fiqZD2HAFzb+aaiuPZWoxkxCs=;
 b=WZthGKcf9x0xbWX4CoxPn2m7trpiqWr75ZFv0EzJyURpauNFXejzNUVxGFvFROEburqtC3KJX8gss2lxISYturl4t4vXD+ormJAf9UsYhNRFXIv+L7mbOREevd381iK+jUjFA0ykvaPnHgH1jWA5SkcaxmpAnjb6C1m9i0UdQsY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS2PR08MB9809.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 31 Dec 2026 09:37:39 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 09:37:38 +0000
Message-ID: <d4a02543-aaf9-4003-911a-a3bdf7ad0b22@arm.com>
Date: Thu, 31 Dec 2026 10:37:37 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 2/3] net: nfs: Remove nfs_send() calls from nfs_pkt_recv()
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-2-marek.vasut+renesas@mailbox.org>
Content-Language: en-US
In-Reply-To: <20261121170127.942522-2-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0431.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18b::22) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS2PR08MB9809:EE_|AMS1EPF0000008D:EE_|AMDPR08MB11673:EE_
client-request-id: 85b6f4a0-81d3-4450-8a6f-f4916d8dd49b
request-id: 79aed7fa-e3fc-4cef-450a-08df6721b554
X-MS-Office365-Filtering-Correlation-Id: cad61e1e-d8f6-42fe-2f18-08df6721cb57
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|18002099003|22082099003|10067099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: GQ9Atm8pYwYFgQ5lE4cmCm1gjYVYuE04oZa+ob7lZiKyrKFQmH7K6H40LOmACNrLc4ffqcMXWTLfagpDTo6rnlKLJypWNFUR7xx4TkvnYzRLmiAnURFXsuPL6W3N4u3iMOhoWODwrpGidD6Hgh1nIWW/Ttdwn5Jib8zQcgK5UQ3My5kJTGyMq/CDiUJOWliG7Cb0Oc2irHDNFN3fh+fXrs9SZDl9aozBaDz4mTDdLeiBdD+ksGWL7TmoFdrNuUE3DZ0uv5dzOBdvE9gMJITtEJ0OwCHwN6yLQTY0oIcLv4o+Y7FM5QQ6PSL5wloKAkxmyNAwUXlBZ9IEG+QX4HNkvHpPROXJOoOw+KNpLxWn5lkTqhv2AAMVn63JXG4YZx4GwN58C51b6/w9Kmc5WUH5VJzuSx7TFexgObKvAHXAnFkeKbocxp0Dfz1Opf2vVSZQ/1E4gUphLduOIDKbMmXWnuRNBfDi+8lBBJeURgvojynGdyE40r9zvdOzRMSX+rXOuc2QwQUpUnXJ5vz1qz2aEEu7EAy5KGuOtibdj+cWE369HDrrhCD0JJF6Umvn7PpNuTpvh/3r+Z+NniWf8cRgG+Uki33zK3oiGHnSOoVzwDiBAbavOAVTgZXVMlQxEbwtAp81015PBJWucVCTczapPVE9aRiTzUK4TaxTz4cOVvQ=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: PTqT2J1cg87PJt+3JK6R+kOdKCeMyGBMBnfJB/MMMCmVCA73izi6p8BIU/Bym58lUChptQYdc1yZUl/CBSNsdJvBcYfShVLIvm+RRdWrJxv11MqSS8Iz0e5vXXr/KfkKLlz916YFm/ifnfyMZrU02ltJYmIvQfszVgexUiIg09jJu8Zk1FKQprcbH0msVncY6oWx+DUmbah8dL/l+VX48YbP0SNFtIHn4ucvE6olmiHTDJFnr1cRyUfCzNABVASUfnLikCALeL5utui9jMdtFkFziHySrv0uCdTbq7DrMh82hN2k/2xFuz8RLvG0UqBjfSMidxF0t0DCCJnAlsroCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9809
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 79aed7fa-e3fc-4cef-450a-08df6721b554
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|35042699022|11063799006|4143699003|56012099006|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: ast//+Fk1/EmxwtklFrZSK8QL9jpIn56R8E3mTbpRkf7GgO31W0URF5apidEIjKvgO8t4fiZ5OBTAL9cHPfy3oaPGs+2kw/fTmOgN264V3qlXg3bkMehfPsNsucgR7hoZez9UIetOj4W2OLiGCWWct4qkbcheJ3CRNMuRuSwqSnkXaCablV1MfMOFRGNQJJVr0HmSZZiK++YSCubiQegNDC3vIVsZ28QENDtwIA1hWABG279SlqGBEu+vHtJixYratLOY8GmyYMm1E0Pa4sHNJZ5SjRPiBgWawkP6Y0c6/+sRpv6mW4OoX9r0TAYmzS/j/vt2yu8rXznTegoJdfCjXTixVBircaZQxzzIj0CRjjFgN43sZnkxht2NJuiPYbj5ChU+fYCKDF8p+VyuVgWjqeo+u9aynKOtjr+fqqQc5SXjb0ilj+wA/kkY0hL59DOBqKsR+WG6G/j+RLMXzaK5ycb1GfoZjdfd4ikb62FnA3jsf5v1mth76oEIF7YC+rqmDnGfRzRfGK8U/SM08cTq+ZA7xI2cW9jTDSapDvnTADxZ6Ky82s4TdPtJlg3HTazwsBilN7rj0w8T/j6pWLvL1TvgMmRIAIJC1qwu8oYi+wGhWH6A99MTWJaI8ZO9oQaff9ZTgdTTbjtUhPq/b+kZvY4sHB1l7Jr2BfAZnv0D81YKvk/EoPDSN4N4bqx8FtaNZqyDyORqR6zOIH6amDLRA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(35042699022)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ne3YClnO6QW6SwZTFQ3HClcLLncVMrkfMHNWOdW11TmgUDFBgk4+V/clP42zgMSVxfKBjDlGlOHvuWNzi2fCJWDhQpW3oOJpdZSJaIRN8zWJnhSf3seGTGgprH113xbeikEJehhbsUv6t1005ShdmzZCSvt00JDZXb7R0H2mcM6pXUUH+VpoBnYLc5//rlwB1OU0YDccfIJBPntkpFsOPN+f8mFR3MZ8zGZTfBdFRuneLfqotv/zjVROouLugeLbXXSXnbue9pxyRwar2ogH8OKxcAj9mFCnzFq/qangZnlX08foaAznu1kXuUAny/hyWAK15/Kw8X1QAdvKvXCSx4+VkEQJq3MnLI99pbAnByOMzYHkhFdMaUzAyhgGXyX9YW9l71pIHHZ4sODHEvuc6jahC3phbcJIl9ExpyOLr8MaEJrtszhRjBuGOMmmG/aP
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:38:15.1975 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cad61e1e-d8f6-42fe-2f18-08df6721cb57
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB11673
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Sat, 21 Nov 2026 at 18:01, Marek Vasut wrote:
> +int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
>  {
> +	int local_state = nfs_state;
>  	int rlen;
>  	int reply;
>  
> +	if (nfs_state == STATE_UMOUNT_RETRY_REQ)
> +		nfs_state = STATE_UMOUNT_REQ;

This loses the retry state before the packet is validated.

Thanks,
-- 
Jerome
