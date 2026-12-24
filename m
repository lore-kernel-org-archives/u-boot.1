Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74AE606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EXGjlWwH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=TDGSjtxA;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=Lm/NxyzZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C20D740BA5;
	Thu, 24 Dec 2026 15:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sq4U7ufZpF1v; Thu, 24 Dec 2026 15:02:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 18E3440BF4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124547;
	b=agl5cVQQuDkaOHLK//8SV0qzTsy1LRoN/Vzqev5tqENzv7x9Rk4AOPxmhI5d2ByfXEFZ
	 e0SA0Uq0UZFyGZUyajAitfg4Vp7qquTlLe5iuy1ljtwdJyMow5b8wMhDaIde8Y66vHOGT
	 i3XS11vcpw5yfYS7tfoGWWgBnq95iCWP4IK9sb7pG3payTrmNg8ydmynx86r+Fqm8P2xN
	 2uK+5CzgxSjfJhWwEXiKNNCa1SlOqTX/lzlbjo09TIE0Jm0A0+/MvCASQ4xAum2TusvAr
	 gOxakrMGZnzAQ79uAgdodzD6ojNFzzRBq1Wj/zwY2JBGuuKW08sLqLe+r0cN5wur92w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bU1nJ6D+vzAKSqVSu6sl8qSkGAtIIOnGKuI9ZCP+ujQ=;
	b=Fq/VVmlLm3Foym2CEjLV3UBQ1oKrdvfz09X3hqXeQG5Xx81Ro6X1k9IYtXf1F0dpNUpL
	 EcsR2FEVQSJ+M9N8udrQKr/mi5zE7lybZs8MFFb32uv8BOTqMRc0L9eu6mEYRNIs35HVt
	 QLHa92eKeRqk7djaKPd5s8oDC6iyTUHYd4qbdp9uxam8zPIdd8K81DrTjA3+MP9jF3+83
	 K084Kx6usvkKqfW4iWdmYfaricp6O7u0J6j+2b32xYxdAi/YeC8B1XZRLulvezB6o6AG1
	 zlcUpR/DOW2Z8/q1kMXSYNcp4pR6mky0cb4Xi228c2blY5SubPLdEaMv/P2pcXznhPA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124547;
	bh=bU1nJ6D+vzAKSqVSu6sl8qSkGAtIIOnGKuI9ZCP+ujQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EXGjlWwHNkL7V7iZfGcq6u17Au0/3BRrome54wQU0Gi58/nbHpz4Xe3L3ZePxFz9W
	 aqR4zkPpg7nNRuFnNzXAnkwB9VK+rNyWVShacjVe0zuwqwsy43J8VZEgzaEHH23zM0
	 jD8/5qYdXNS2tSb4eCNkyLA85yagCc7wvf2VCG2gajF0b0rz4FYNOjcqXuIcsAZf1W
	 IKCwNTxjkPKp9k6Ie085Nvwk4/dfHSsShBHCK3StvgbwDm9tlnm60Vkc6wL/a6fRfq
	 oZ3DHKA5qMt0K6gSLpDtLhote8E3anbBIwLzR2sui5GaBHK6w6ZR5GlEWFm7R9kgS1
	 jvt7n8Kp2Zkfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18E3440BF4;
	Thu, 24 Dec 2026 15:02:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23DBB3A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:55:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15E1A60BA6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:55:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9WHfnW0kMg65 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:55:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C99C760B8D
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::6;
 helo=smtp14.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=TDGSjtxA;
 dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=Lm/NxyzZ
Received: from smtp14.infineon.com (smtp14.infineon.com
 [IPv6:2a00:18f0:1e00:4::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C99C760B8D
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798095325; x=1829631325;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bU1nJ6D+vzAKSqVSu6sl8qSkGAtIIOnGKuI9ZCP+ujQ=;
 b=TDGSjtxAbkBwc49ZWKBZfNNI34c7Ko2W6RO1HkaT+vs6+av3vB8JJe5q
 c//teN9tkBomu9paqo8ST14WirjOyQ149f3JcBGDTe34zYGibxRIg7nNy
 hxH7vIC+OP3L6U1CrshCsxLgT+QvS4UoLxETdKzq0AFhSElQzKRHJj5K2 8=;
X-CSE-ConnectionGUID: zR/MMYNaRmmybkLPSuEsEg==
X-CSE-MsgGUID: EUyLOuf6RxukwMq/ZD/i1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="161938044"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="161938044"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE805.infineon.com) ([172.23.29.31])
 by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 07:55:22 +0100
Received: from MUCSE829.infineon.com (172.23.29.22) by MUCSE805.infineon.com
 (172.23.29.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:55:22 +0100
Received: from MUCSE806.infineon.com (172.23.29.32) by MUCSE829.infineon.com
 (172.23.29.22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:55:21 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE806.infineon.com
 (172.23.29.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 07:55:21 +0100
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.65) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 07:55:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bU1nJ6D+vzAKSqVSu6sl8qSkGAtIIOnGKuI9ZCP+ujQ=;
 b=Lm/NxyzZHZbFSP4UnnY+QoRDZQ/Xyc/X5vA+I8tN0ekI6dYa342Vva1TLOhL2Ygz5/WivIz+JNxfstQppDN4FsuymzFk+5O3N0HWZ6LtdCzKzI97DwgtD8bK8ttgigSLcpYvi8Wvr1h/laLYVlB89zQHbTLrrdrERlYK5GnjVY8=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by DB5PR03MB11292.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 06:55:20 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 06:55:20 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <joshua.yeong@starfivetech.com>, <u-boot@lists.u-boot-project.org>
CC: <trini@konsulko.com>, <vigneshr@ti.com>
Subject: RE: [PATCH 1/5] mtd: spi-nor: Set the 4-byte address mode on
 GigaDevice flash
Thread-Topic: [PATCH 1/5] mtd: spi-nor: Set the 4-byte address mode on
 GigaDevice flash
Thread-Index: AQHdiJo0/bTmtGORcUGapfvC+GG55Ldr1iSg
Date: Thu, 24 Dec 2026 06:55:20 +0000
Message-ID: <MA9PR03MB6724381C896C31F5345A1BA5E09326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
 <20261210113203.2109221-2-joshua.yeong@starfivetech.com>
In-Reply-To: <20261210113203.2109221-2-joshua.yeong@starfivetech.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|DB5PR03MB11292:EE_
x-ms-publictraffictype: Email
client-request-id: 9f34a96d-a63a-46c9-8e76-69b4b9f9a5ce
request-id: 1d496c4c-e720-425e-ab77-08df618ae017
x-ms-office365-filtering-correlation-id: 1d496c4c-e720-425e-ab77-08df618ae017
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|1800799024|23010399003|366016|38070700021|11063799006|56012099006|4143699003|22082099003|18002099003|10067099003;
x-microsoft-antispam-message-info: 5XQbr6JchkjIDEkzJuJNWC0kKYwZXITz8XwJNtP10geoWTCY5e8uUVX/8+C2/9kK+bOHp+CYS56Gtiy/aSACLVD7XHd26ewHz31lS3475WwxtpfmQkoyrVU7ViX/1nVWKXNZAQ9OyV/dzKyYwexzj7fGoMwfBHwNIPtKPXM3UPhstvR/QnwnLWewklab2qbZpHveFxlwdI3XZg9oMKjnUgicY8SY1yJy2bqEq0scs2iVdSo7KLjsLH+a4MFfPIpQc85/MaT/ugX7upk33bu4AAFBOmsL52ZosBYiByk17fn9ADi0ibS8b6pXz4apuRyOmGIo0zpATn41KkOOFWyWqoCXoBRpKkPHm9zHG2vqg8eByGEa12V62za0OMH/rBdyi0ltx2qp9rkTs7bzG/KIA2oIKL9jxdW/RMvkTJve6zpzuTq0Nxj36OqZcHq06x00O4hAUZqewRg8bCoOZecBDQu6G8MYamGchDzXT1Qe4XR1zAP+dGCmGcw/a+a6t43bZR+X6fEeRDEldM07YNdaUW/dvtbaj34AKSkhQI0X5VSz3opR1tw9CAtTIllKcdeMz+WRd0MHRgHfd5WFvUdxbPtuxEypqEUHn84JTqM2c/4WRJnAoN9YrJFKZeE5jbrQTvgJPEb//fh2fPboOTTWG1YgS6uGBpiMJZuQFJGbGrttGc9xVfd4kjSuXImvsDO4wc9/gUnUaGI2djK0tpQKb57FVH5uEDQOMm3Gunb/ISU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(1800799024)(23010399003)(366016)(38070700021)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?zRMkEa7UoNzU5lcUnLDQ+Y+5hPJrulvYQUK1zttDoC+h40J1R2cqGMcNfKsA?=
 =?us-ascii?Q?MWLTA4R/M4I+TC3rJkWII436i4wbxzGsxrkBumpSmZatFpvJD3iBNyDywFom?=
 =?us-ascii?Q?48AyCpykvdYDuzPgVNeTQ1C2ixWXGy2kdeadBrJSP4mKDqfB6t38rklTaYaG?=
 =?us-ascii?Q?JFi0kjKu4iB1KEtI+0q/987X8fZ0ZEoMm8PAzhENx+RduWbOg0t+9BXE1faL?=
 =?us-ascii?Q?wmIQx5K/l39pAJSNdFMAPFhYrir06ie42ck2Gqn1Yk1jVIlJBongBDZq9D74?=
 =?us-ascii?Q?DwTeRQ4aix3Z2EfqnNTvnQkfShouKRPOjP0nbBh+U9Znf3cFu9FioaPEpHC7?=
 =?us-ascii?Q?2vSHeWm0JO/waimcEIwyodlTHIwXlSBmCtKHBz3Eg7I+1pcb/H6EFueBCOrq?=
 =?us-ascii?Q?YEdVWZxiBGgd6u/WYwK4cwcRzCPnxY7aiW2foWkeJ5O88Nf5ICwubJ2MVor7?=
 =?us-ascii?Q?CmuODzn6uoJSKkaUdpGivdL8yCqRWUTqPsXqZf+cgxTf+VSNt9tS/676OR/M?=
 =?us-ascii?Q?x9WikluktQuWZk5+EvdKt1iT3UE7v+ibT7xFsfbkcs099O2uIZrQA1N+iiQE?=
 =?us-ascii?Q?xatL8vIpRJgvIJEwDoQx1U40vw08JJMcfMG2Pxfp21AF4jxTjYQc5s5Da1+O?=
 =?us-ascii?Q?Q5mxuOPXDJ8BPpvkgwky0050q9uWBnJ+/kzXA8jZMTCIe4EcAiZtCFciFvm9?=
 =?us-ascii?Q?8O2c0cc5+lFIl90m5wiC3x+G6eo1fzucwZ/rd4Cdctwl0lbHPfIZNP6oxpeB?=
 =?us-ascii?Q?z8DUxQPoiIA1e+t9rYc9Hd1r93S7oHr53rTce09KoY9ae2YiXLZQN0KSQWAq?=
 =?us-ascii?Q?mjKW5lJx0FYGwvaPZU35MQFIojXKj/yCH0p9LU9fvkBvcu+94Wn91v83DxTr?=
 =?us-ascii?Q?9u3nbXwJxhv7BjiZ9cbgeK4eqRRvXZl0CXO+4eKVTEdItbp9MePSYm760dl9?=
 =?us-ascii?Q?R9DGi4lw30fimPt5TKawGY7mv2tVKCUsoOYTIiB8Vex8OcuJrWUpd/URju2k?=
 =?us-ascii?Q?9YdnJiGc1pde2SK7bkYLk3b7INPjo+VUEndqDH2ygTVucuU/u38qjRWouFB7?=
 =?us-ascii?Q?IdTgABtSp6I9ZJXeh8MbU62EVbfJMCJE57ixmVXJ8Ug8wMEGEi4bu2AjHtqn?=
 =?us-ascii?Q?O+XhEuTSejii9F/3yYQiwjW7yM8V3mv9ZtCQQ1j7P05QQyCtZRTOfNRHTlUU?=
 =?us-ascii?Q?Mk+p0VFurdce7xs+BfTk5NeZvwB7ItRDCAWC9ijn4NSgDaq698VbEe8HwNBO?=
 =?us-ascii?Q?xUNC0Oy0dadGauaEKQ4j3DISEpUZcBFVFvOjRLAyr1fd9BqXTD/aAa1eqbQE?=
 =?us-ascii?Q?u79god7lKNBsD6c9BM9Y5zDr8u5gu/pXUyqrO/iVMLQFUX5Vr8fp6qzH9R/3?=
 =?us-ascii?Q?5g4of6WVSxCaGPRbu2cgAREwYgwDjvJLGEqYrhQV33eau8y89Pd9KeDgyeuZ?=
 =?us-ascii?Q?66HzM4raBlqpp1tEo9Bu2gdeqhqtOyXxNc7Jbj6t+tf97AUIN765VqHmiMjr?=
 =?us-ascii?Q?kI7dHdUsPyIES3eru5au4u1NUoHVmfI1dx4ThnREqRWPX5blrhptQLNjQQa0?=
 =?us-ascii?Q?bjw1mTT68vvcL23ErX5y/0QAFZ+rUIA1X8/FqRCw7aFKMGpDQDuUMsaXdAja?=
 =?us-ascii?Q?nQlhyFx2tjVkwk9HYWaRpFNhZ0wmqtix2Xo3nN9FQN/pcUXQjZIRjP2wKqrw?=
 =?us-ascii?Q?x1S4+A9cUBpaLdApoVkeDBkqUUPdsqgdq+8oP9IpyH/sX+za3WXXha3c/xNE?=
 =?us-ascii?Q?PkNFG9A+sz2cJYPJ9Xz2LOj4DYDVOzs=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SrvxzK2HtbA2pmAGvRiGXHa9bLYW/Am8MuRM2MHsmLL0w4F4YK1V4QlWMyvyQbIADcVs/+/t9oBgOxwP3RHzSYx3XMEhBFBNbtUEtqvE+tjT9gvgzQ0Eec+cZmejMrfzztq5Xz+OFGWhCI03uGl8m+cb91Ec1J+S+7d308qkwo0RjrMu91NR1jp86DEU2ZAHPTtBvAM0khdFwwEs9vp8Na5GNgF6Xa+eNjY4g93o/GgIXeQME+6/Z6zP91PrjbsqOA07xqbNttiD2hEnwyYHAq8wClS4+1U9wVV7uPwKC8Cd+tzjRQrfX18Low7+k0qZeKXs0cYL8deK53ArJQhgbg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d496c4c-e720-425e-ab77-08df618ae017
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:55:20.2033 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qyqbK2nn3r6hsFY94b3pNKI52i40AX6dDjGu2s1g2tGjeeMXmrUXbTx0Dtoo0gKpWnUb56vMPaBmtGIC2kcvQuHmd/svlkWQfBtzUuBSMPw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR03MB11292
X-OriginatorOrg: infineon.com
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> GigaDevice flash enters 4-byte address mode with the standard B7h
> command, but set_4byte() has no case for it and sends the Spansion
> bank register write (17h) instead. A GigaDevice part larger than 16MB
> without 4-byte opcodes is then left in 3-byte address mode while
> U-Boot sends it 4-byte addresses.
>=20
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>

Reviewed-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>

