Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2563606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ecriSSYQ;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=czDLtf3q;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=czDLtf3q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9DBC460C1D;
	Thu, 24 Dec 2026 12:34:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edYMN9KKXgDA; Thu, 24 Dec 2026 12:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 58AE460B57
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115647;
	b=gQdmD4fkq5MyW3C0/YqzwSn7RnSfY863sQmI3hgPpRVcjOqY3s1/m/IWBk1WrBhyLvfo
	 rSG/UeA7K7mxNjmtzyxaHXilEyizO79G7VFaioDlDuXo7i2GKFOCu+pipvr4ZyPX7HShX
	 FwsSscP6RDQI5moztloe6UPhrZOcds3J0NOVM7dl+rtXOk3cypwX+87k5taVJdF7vcIGO
	 fXoU9HQaf+1cGlUjMGh8dPcf7IJWEQ6kUBhqg2poX8svAlUxWsV5pL2ZPwOsemECRTK4w
	 Oe+NOTJ3lbLDtVND95YD7/DExJROLc1l0Ds6oS86MoZTG84eT3CAkYfLBxMMpKxaOiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115647;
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
	bh=CPgyKe4IYI6ndPSUiA2xwPWw7zQ9+fSH12R/BFAxr3M=;
	b=hEqTLPJ95lV7C3nk96oM0oCn4wxTAU7+4mObSE2aszbQ/y+PE5se3xPq/iAi7xoHdS+p
	 aHeUVAxhmd2BwZrvETe2TPojCZ6cjsmZFmhPCspy/hnkpa/QyZk1QqckV/vDVMzUvUcm8
	 pl1QvS6rhtGdaDoDfl+8MitLmaTlvaQyEefAnI/CE932LATUdk0kjeUG4odttNOZ5WsmR
	 yZUeTi9StjkezKVj8jCNXtm4VIRLn/aelhDDn5QxxdGOWKj9kwfbuxPPDqjQ7W0/xv9wJ
	 liAk+BOrx7ICDkfAuGfGrI9XH5bOgWVFJ11VU1xLJ0oVLn/801bzflbEQZnDKPamtOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115647;
	bh=CPgyKe4IYI6ndPSUiA2xwPWw7zQ9+fSH12R/BFAxr3M=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ecriSSYQ8E4z/kVWctQ8/Mz793X+D4FaBdYfenNTKdQSbGMgDo/TME+TzFwpDLJc8
	 ghunH7zYMB3kuaGE+IQNAGXjJX0ZKk6xkTirLd/q7X3/cLovSfEfS+vS0gyNXf29tk
	 gsSnSFJU6G5+vh+P/4iFlyNdqSiMfHBjuU4bPnSD6uc5GB6EGfPelDt70nZTAlxGK3
	 sPwAoubRRwYMvsBsaGR09DB9QlNFSPssr+BR9rt8ijmG+sZrMiOtzxgzEmnYIJzjss
	 9SrihYemAtGdjiAPymLAiUhB9U2+A42hLB1TFvtQPSiBVTl7HizQwA3x7QrGbPyWLW
	 ltecv6SOiqUpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58AE460B57;
	Thu, 24 Dec 2026 12:34:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E62C3C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2004940D57
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5p2Bv0oOT8tJ for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8269C40D10
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=czDLtf3q; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=czDLtf3q
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8269C40D10
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CPgyKe4IYI6ndPSUiA2xwPWw7zQ9+fSH12R/BFAxr3M=;
 b=czDLtf3q/n9bnM+Q0ZjTdnpIHOym34BxEl8JxcRgyjyOiZ9TkiyR3+9yjH7Hv35xBgHslSdJp3/SA4MoPsgv73vMkW1FThicJ1oqHFCzM0Oh5E2LPI4nMGfX5SHd+YFOBTNrwu9LplXcD7A53wAFntWhEo8+OQ5cMnw8dHCzWJQ=
Received: from AM5PR03CA0006.eurprd03.prod.outlook.com (2603:10a6:206:15::18)
 by AM8PR08MB6594.eurprd08.prod.outlook.com (2603:10a6:20b:36a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 12:33:58 +0000
Received: from AMS1EPF00000097.eurprd02.prod.outlook.com
 (2603:10a6:206:15:cafe::48) by AM5PR03CA0006.outlook.office365.com
 (2603:10a6:206:15::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:33:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF00000097.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:33:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CPgyKe4IYI6ndPSUiA2xwPWw7zQ9+fSH12R/BFAxr3M=;
 b=czDLtf3q/n9bnM+Q0ZjTdnpIHOym34BxEl8JxcRgyjyOiZ9TkiyR3+9yjH7Hv35xBgHslSdJp3/SA4MoPsgv73vMkW1FThicJ1oqHFCzM0Oh5E2LPI4nMGfX5SHd+YFOBTNrwu9LplXcD7A53wAFntWhEo8+OQ5cMnw8dHCzWJQ=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DU0PR08MB8932.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:30:52 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:30:52 +0000
Message-ID: <ff3e56e9-9fe8-4355-88a4-d901bf9ce9b8@arm.com>
Date: Thu, 24 Dec 2026 13:30:51 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>,
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 Carlo Caione <ccaione@baylibre.com>, Petr Hodina
 <petr.hodina@protonmail.com>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mingtian Li <limingtian@email.szu.edu.cn>,
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>,
 Julien Masson <jmasson@baylibre.com>, nd@arm.com
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
Content-Language: en-US
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0078.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DU0PR08MB8932:EE_|AMS1EPF00000097:EE_|AM8PR08MB6594:EE_
client-request-id: e069e662-8de3-45a8-95e8-ab3372d0793f
request-id: 1a3f2c32-ec9f-4e76-14f3-08df61b9bfde
X-MS-Office365-Filtering-Correlation-Id: e60e851b-4275-49d2-f839-08df61ba2e49
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|7416014|376014|1800799024|261223233116899003|11063799006|56012099006|3023799007|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261021123027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: T0LdXAYFYhJQS2cauX0MDLHDYIDWBi2WEGTQbHGjJepq9BS8MD7tANB8LZtRS0HMR/jt1vy6UvUWgQjn9/z9Y5LawiEFWCB4a+KROTf+NMcWBhQYN40PE+bzsk/XwiWs9qElMdmDtnwlAj6p6rNA9C5pqUl5hXQ9Ltct+KC5hD97sw3ehwVeRtOJJZiIA2cNnqkZKHl0syxNPd93lBeApHsuN/CO2QIAbcOLNqbqdisUg3im4PzPqHi4XXL+IHiGBXSB2ziM9M3wupKXx8MewQ0TteJS4R/BOuYFVSEXU5Lq9XYcFXEjQS7ihUhnYkLCmtqv6fn3PRWZyAAW33Mn4YU3B073ICTatrqr//MAkyUBGsK/K4XX2zxMcnM6uyWbp+TJDkTTFp9Vn1mQ03kd68eVV7BmBkazNjFTY+PGaChxFuUn9/7JmNCPrGZ4l5suPOO2/FIS9Vsw8MNzQnoXVGBYNoRg6ou6vTkx3AY0Du/fkQy/OHOafm2JEvrMJY2/BBM+HxM/GWwEq4snkJHRt4pSQlhx6n9ikhGJwouM5qMZ6IJDlwW+EdYcBCQuz/ptTGgzxzXw9K9V1QeK/OzsMT8ze2G+bKB289Xcn7Pioaat6yq6l44scE6GA1vMXF/+
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(261223233116899003)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: AGSd2iv4OZPTmfHEyjMuyv9AKpRFSyFTEjkYpnlW6/qH8dfIYuuVcRuPf19GPictu3eg0ftU4kKoFh7NunMxTTHTJCoAcuUPeiUpuwma7kMozGAtC3yJJchZk6bT9pARMiOveaDb5MdROl+owzVCP6NTjulAcXIiKNzODQmnaSNR0JBNn5nqtKyxMRiIz7KqkFy8GnHczTbNf7xzXZnKdJmvEOYWQxoxSRz7Do2sd9x0+dTR0s3X7Fh7qFuSHoa31iwR6TvnG/CfetyppGyi4arhkfU8zQXUPlNZTJt4owEUQ12NAvh+SqpKJh4Pzr8VoeZa2+9hV3AmA9k/xXxxLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8932
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 1a3f2c32-ec9f-4e76-14f3-08df61b9bfde
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|35042699022|23010399003|376014|7416014|14060799003|261223233116899003|1800799024|36860700016|82310400026|18002099003|11063799006|260925022911599003|56012099006|260925021311599003|260925021911599003|22082099003|13003099007|3023799007|261026121527099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261022115727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: LhZ9o4ly6e3c1tuNd7MsOAHegv9abn68o3Z4aO7euJUZGEI1/mIWRtYld8qUyU+y9pPi39vCd8H/ARX6uVgblO059v6R6CXFvaMhlMNwMHpJGVwMWrxEID6T26gIkn/xXDfElN6ABb0Ofk0h6rjZpthOrHxaL+MdpplCRyRZIPa2JHg4QbN2uNccMwEi0k+r8a20DsyezuuUPq9ywU13YdDYcoULbX+dZnEjxbh63BGuC9RTahJdICG9zXRcVPk2Mf4g9Mr5eNr63D9R3qngw00Xi24kXGLh+VfPoB8ZsblZMU/vKxLspIlzeFZuzvI/iWzdbJcOSMqZvlyEfG1wtY3ws4lin4bHD/Wkwv6f507plc1Bjc3AyPV0Z0TMqFFu3LgpxuhtbMl+IZW9UPw15YdI96Jm0OSWA3zcT+P7U2x+snRYKABy5alUxCqBh7HDS5uU+RCzuCLbW17SLlsuoeyh40BQuG3VPj74Z0WpU/5dFFAkEXuz9Vsj2GII7LRBiJ1HZuA2vgJLpKREIi1xw+YvgkiDo7Jnw0jQMtBoMExXu8mmjgNqMhCYgoX+irPIUJADOHleDu2pDu05WK0KDzG+gBvHjTL99UzKWOgQTiklj2hQF70jV2Rf7e5qM8QTYkIf0jZvvTJYjKkaA18qYuFsDYQPxKrmTS9yIloWw0Q=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(35042699022)(23010399003)(376014)(7416014)(14060799003)(261223233116899003)(1800799024)(36860700016)(82310400026)(18002099003)(11063799006)(260925022911599003)(56012099006)(260925021311599003)(260925021911599003)(22082099003)(13003099007)(3023799007)(261026121527099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022115727099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eP1co5OBZVy2Aiewk5nbR7bdZrECf2ChAGZuvXlu0SF+IWjz4cIwN26sorz9I+E+QYgwBFnRshstU2Wrq2yNBYmK5TE4nEWZ7Omn1VfzGbt3+1baBw8EG5it6b+6lbka7lcd1VIz6rjw8zhPDV2XDcbMzZ3m0K87ordJA0EGxiBd9qV0ouXR7PhDw5EtiU0/xWJCn5F62J699HQBtkekDaUkcn6LkG2U/Fz+SqmPPJql9mAvNpzVKGBQhzy5xlwENIhu7KEkZvbu9qh84jPHi4c4IAOGgrgiIG/cuKJ1hrBBZbPz26Epofy1RCIkn6Yh0PlGyvQOsOaH8SuSeQjLvibD81q5WAgvslC3v7Rmb6q6Td9mLATXjFzIXIl7tjstI2GVGMLlYeVKsqrCEm/CzbePPGlPWgQEvMn1Mhx790t8IbLtL+fmIsPQ2163fVq9
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:33:57.7218 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e60e851b-4275-49d2-f839-08df61ba2e49
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB6594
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> lwIP. The UDP server shares the legacy protocol handler so both stacks
> negotiate a session and give the host one response per sequenced request.
> The TCP server handles length-prefixed frames across segment boundaries.
>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v4:
> - Use the same completed-download check for SPL boot, U-Boot proper
>   boot and flash, preserving the SPL failure response.
> - Drop the generic UDP framework dependency for legacy Fastboot;
>   retain the lwIP UDP dependency.
> - Link to v3: https://patch.msgid.link/20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com
>
> Changes in v3:
> - Rebase onto u-boot-net/for-next with the core download-reset and SPL
>   Fastboot changes.
> - Use the core reset API in UDP and TCP abort paths. Keep the U-Boot
>   proper boot/flash guards and update tests for replacement downloads.
> - Link to v2: https://patch.msgid.link/20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com
>
> Changes in v2:
> - Extract the UDP handler without changing legacy behavior, then fix Query
>   retries, Init negotiation and sequenced reads in separate patches.
> - Invalidate an interrupted download so a new session cannot boot or
>   flash a partial image. Preserve board boot commands that do not need
>   a download.
> - Keep the UDP sequence available for an Init retried after a running
>   command. Preserve Error replies to unknown packet IDs.
> - Wire each transport into the fastboot command in the patch that adds
>   it, document the transport interfaces and share the TCP port definition.
> - Start IPv6 when each lwIP listener opens, without delaying IPv4.
> - Add sandbox tests for UDP retransmission, TCP framing and listener
>   startup.
> - Link to v1: https://patch.msgid.link/20261123-submit-lwip-fastboot-v1-v1-0-34c1eff8b1f0@gmail.com
>
> ---
> James Hilliard (11):
>       net: fastboot: separate the UDP protocol from the network stack
>       net: fastboot: pass complete UDP packets to transport
>       net: fastboot: preserve UDP reply cache across Query
>       fastboot: refuse boot and flash without a complete image
>       net: fastboot: negotiate the UDP packet size on Init
>       net: fastboot: reply once per sequenced UDP request
>       test: dm: exercise Fastboot UDP sequencing and retries
>       net: lwip: let UDP senders avoid neighbor queues
>       net: lwip: add UDP Fastboot server
>       net: lwip: add TCP Fastboot server
>       test: dm: exercise Fastboot TCP framing and lwIP listener startup
>
>  MAINTAINERS                           |   6 +
>  cmd/fastboot.c                        |  16 +-
>  drivers/fastboot/Kconfig              |   7 +-
>  drivers/fastboot/fb_command.c         |  61 +++---
>  include/fastboot.h                    |  21 ++
>  include/net/fastboot_tcp.h            |  12 +-
>  include/net/fastboot_udp.h            |  49 ++++-
>  lib/lwip/lwip/src/core/ipv4/etharp.c  |   4 +
>  lib/lwip/lwip/src/core/ipv6/nd6.c     |   4 +
>  lib/lwip/lwip/src/core/udp.c          |   3 +
>  lib/lwip/lwip/src/include/lwip/pbuf.h |   2 +
>  net/Makefile                          |   1 +
>  net/fastboot-udp-common.c             | 330 +++++++++++++++++++++++++++++
>  net/fastboot_tcp.c                    |   2 -
>  net/fastboot_udp.c                    | 303 +++-----------------------
>  net/lwip/Makefile                     |   2 +
>  net/lwip/fastboot-lwip.h              |  21 ++
>  net/lwip/fastboot_tcp.c               | 371 ++++++++++++++++++++++++++++++++
>  net/lwip/fastboot_udp.c               | 120 +++++++++++
>  net/net.c                             |   3 +
>  test/dm/Makefile                      |   4 +
>  test/dm/fastboot.c                    |  68 ++++++
>  test/dm/fastboot_tcp.c                | 180 ++++++++++++++++
>  test/dm/fastboot_udp.c                | 388 ++++++++++++++++++++++++++++++++++
>  test/dm/lwip_ipv6.c                   | 128 +++++++++++
>  25 files changed, 1795 insertions(+), 311 deletions(-)
> ---
> base-commit: 8aae0c6383a79533b790c25b7a8b0901da6ebd4e
> base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
> change-id: 20261123-submit-lwip-fastboot-v1-17d16b7bb919
>
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>

Applied to u-boot-net branch for-next [1] with local modifications, thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/11] net: fastboot: separate the UDP protocol from the network stack
      commit: 81cc028cd38e13b467280c74bd0f75dbe5b713ff
      Note: Applied with local modifications.
      [jf: fix trivial conflict]

[2/11] net: fastboot: pass complete UDP packets to transport
      commit: 837264a24637fe2a4e5825bf8c4c676b7ddb01a3

[3/11] net: fastboot: preserve UDP reply cache across Query
      commit: 771a7808fea150542abcfddb3c675a32d5286216

[4/11] fastboot: refuse boot and flash without a complete image
      commit: 43d0b69c9751c29d8a8dc08761f718c0638f986c

[5/11] net: fastboot: negotiate the UDP packet size on Init
      commit: 677cdfb7afebfd9245ea1097112162a81efb8da4

[6/11] net: fastboot: reply once per sequenced UDP request
      commit: 20843a56d70cdbd142dd5371cf34540deac9ce83

[7/11] test: dm: exercise Fastboot UDP sequencing and retries
      commit: 1c6864e726f8f3ac45c80dd347c28a8dd5d3f1a4

[8/11] net: lwip: let UDP senders avoid neighbor queues
      commit: a1b5bd7e209b5987ab23b3f2163873326c018c22

[9/11] net: lwip: add UDP Fastboot server
      commit: d951593b750f5ce9dee23bd4855a78226f237b26

[10/11] net: lwip: add TCP Fastboot server
      commit: f8ec5a4355530383cbe695a3b540c9e1f0230547

[11/11] test: dm: exercise Fastboot TCP framing and lwIP listener startup
      commit: ef408939d780ade56d9f4e1556e35ca5b69dea1a

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
