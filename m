Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA18C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bmCWIw5/;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BOfW1PND;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BOfW1PND
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B5D0A41138;
	Thu, 17 Dec 2026 15:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DUKrmt66jgec; Thu, 17 Dec 2026 15:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D6984113A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797521201;
	b=FAgUNEJ6u7HEJUELQtmfNWfD7iWlWs8QsR1Lp4pHfiiBnUGZIFib4R1ngaMl98X8/C6h
	 OFm/28VqV7s10l6KsIX1gfsHGeXz8O2X/Dw+Xb6pjbxdNIEo1HFNU4INQn7Me0kkvvlyT
	 rvOCoqv1Od99cZ/1LHqcy5mA10nhAwe2D+Vwff12/ZWDeeXNBSgRJRMJzLxc7fWm8rGZx
	 ck//Gz0I0bFGoffSsUQm648XZrR1ggwi3XrN4eZhbHqVTC45ypaXY78f3lJHvlL8BWgXE
	 JvwNoCoYxwz2bRPcGe6PAI8yvEy5dwt9qQmUrBy1XLZb2UfOUJJ/OXUM8aQoNS/sddA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797521201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TvR4UuI2Z5O/7yCNmXc3Vpr6J/fhdag8hSXYCPkJ2cE=;
	b=se2WBtbgxPMKsJutORaXC+7kwk3LxCevjEBX6mFlSlfuN+KYdg0L1aJS5vmtwWlTJseg
	 0cBOTvSKpgZbCNNRCmh0aFlV97HJcIwEyYyyFyiOKpeKT1OLPgYozmpoDQ75uUMLIKv7a
	 a3EyO5+tgFRbUr73rsKqj997SoSlWCVbgbUg2Z0FEK53QN5FOjps5P/74d+BvtWP0X/RZ
	 Df++W1L4Twvum7AfowPouJHdnhVWEY0/wMWzfMnGrPgrmqT1CgdBipSQLQ/519W9QZHEJ
	 ff9dkSLssE5NI9wUVHr6i4jthFIFit0It7fJNx0mod+euWniqr5G7JeSx7VJCzCFgRA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797521201;
	bh=TvR4UuI2Z5O/7yCNmXc3Vpr6J/fhdag8hSXYCPkJ2cE=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bmCWIw5/AXsO80mwLH3sR0NMzKqFhl+opxO2nk8BMWoKbBdle+6EaS5KHOlK8zmAg
	 a0e2q2ktNPsrKKgUV4uk8R1yIZzeiW4miD43++F85eQKbubOmirlh1G+IHzb0E67u7
	 aLue0dKlsdMiLGXkofxIqHhf9+Z52FLuZuV6YKm1JfRxr2NMhYFjNXI7FQ/PXmuNcQ
	 uVYHFX6McYPKoQbrjnZsyiKdFhPMcelUy+AVmOPogqQelF+UPmH5d5b/9mLtbc0H9k
	 B8JMlzln74cQUDavFFTGbzMHb4xCrFoXMljVqzfyjXj4arvQixt4HYyM63/0Aln2qJ
	 GY+jpHPc9M1iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D6984113A;
	Thu, 17 Dec 2026 15:26:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 355A01BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 17DA340694
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NO3210y2SjNX for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6B9EC402DA
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=jerome.forissier@arm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=BOfW1PND; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=BOfW1PND
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B9EC402DA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:32 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id A26CC84119; Thu, 17 Dec 2026 16:26:29 +0100 (CET)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id E7FE38056B
 for <u-boot@lists.denx.de>; Thu, 17 Dec 2026 16:26:16 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=arm.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=Jerome.Forissier@arm.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TvR4UuI2Z5O/7yCNmXc3Vpr6J/fhdag8hSXYCPkJ2cE=;
 b=BOfW1PNDqStleUXHiCsblQ3ZMjPCcmLc7pURKrbwJRiqIB+NcIvLBzMgZ69ZCpANuUWoI/7CQTHRpUSSovvJYhr2U6aRSbUcfjmr+C5nnwuBDdjDjeyqfrCIrAbUOsbSYQNqLfIV52nXjJP+oYi+e+TUp6yYkfKB8JMc404P4Rc=
Received: from FR2P281CA0078.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:9a::20)
 by DBAPR08MB5735.eurprd08.prod.outlook.com (2603:10a6:10:1a1::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 15:26:11 +0000
Received: from MI3PEPF00008558.eurprd05.prod.outlook.com
 (2603:10a6:d10:9a:cafe::92) by FR2P281CA0078.outlook.office365.com
 (2603:10a6:d10:9a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 15:26:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008558.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 15:26:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TvR4UuI2Z5O/7yCNmXc3Vpr6J/fhdag8hSXYCPkJ2cE=;
 b=BOfW1PNDqStleUXHiCsblQ3ZMjPCcmLc7pURKrbwJRiqIB+NcIvLBzMgZ69ZCpANuUWoI/7CQTHRpUSSovvJYhr2U6aRSbUcfjmr+C5nnwuBDdjDjeyqfrCIrAbUOsbSYQNqLfIV52nXjJP+oYi+e+TUp6yYkfKB8JMc404P4Rc=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by VE1PR08MB5728.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 15:25:35 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 15:25:35 +0000
Message-ID: <af176af2-9933-49ed-afbb-5bbbb13dff27@arm.com>
Date: Thu, 17 Dec 2026 16:25:35 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH] net: dwc_eth_qos: don't free a borrowed MDIO bus
To: Ze Huang <ze.huang@oss.qualcomm.com>
Cc: Peng Fan <peng.fan@nxp.com>, Ye Li <ye.li@nxp.com>, u-boot@lists.denx.de, 
 Tom Rini <trini@konsulko.com>, Jonas Karlman <jonas@kwiboo.se>,
 Kever Yang <kever.yang@rock-chips.com>, nd@arm.com
References: <20261215-zehuang-b4-dwc-eth-qos-mdio-v1-1-cd4cfe1fa8da@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215-zehuang-b4-dwc-eth-qos-mdio-v1-1-cd4cfe1fa8da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA1P190CA0009.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4d1::14) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|VE1PR08MB5728:EE_|MI3PEPF00008558:EE_|DBAPR08MB5735:EE_
client-request-id: 64c3b132-cfe8-4bb0-aaf2-b2f5812204df
request-id: 574e03bb-6722-45fd-66fe-08df5c51ff35
X-MS-Office365-Filtering-Correlation-Id: 28a31cd7-0c06-4495-176d-08df5c5213fd
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: qs2BYyBOcP7n+nxKWwv6Tzqkv5nvymA9pn/TVO/yU29VRrEXcGoLrd1qAMHO4HxuNChEwSltKTnlMTALRFQwKWLxYXnXbuvVl9xR/dnEMYzrL6c+kMa4T4s9fmFX++UTkgvMOkGM7XkrSp5kKj8uGeq3qGwZ2YcjYcSgo4SGru/Q8+eicmHGgih2p7Q4ykHovp18xRWIU0WlxNItmqyHBJkTSLMsbJuSHTel8U6IUOBv2UGmE0cUNcJLrx3712isGjsan5EhNzPAm9HT30I9W8C63N9AVQtcOaPvs83Gz8BTt0G24F5ifv7BHG3vjnNcWHITxwB7qe7mWHvC2Jjh9imQna/7VJiyVJmwlgusE5cCpbLwBSFFioy3sqJFGs7Iuwi2SsLyKxcD3cEM8R1QBw3onHJZ2H7F/hHz2hamOzxpzDV+ir9h9DiZOjlhYZ5vVbGyQNRwilST7Y0HcCDf0YNXWV+qXZwWD69FEQqpQfNRuxlOdDpbCkFOXqkmmdNsS5yvlko/zyg3mFCjw1uaHdUucPGDWJnCcjJT9STVK9lxidQelJKcsQY2XmVseWUMUsamXituCpJQeDWushyzlV78tvl6DUH1KcmflkTeXg+FAKs+g7IW/Wd/Ee1yEU25
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: OOGq5kcRmluGoKfuRWZFP0uMXl9FxKeNAJeRKnDD/+GXIrzKuG+ih8UT9aLNQ5MbpQcb0JrDLsG3EOHNnoc3dpGThNp0oOnNsXymAsQ5Ono7lYClNGLNZQaHCE8vEsDxxFO42QWu9hrnEkAlWO3EESJCQbc3bpO32CbIT2KExdkKEVNGz9WWiDM4orBMfVEVTaGzLr3V7qcvBDxeAiR5x/UgW5KWkQU0EgTvMu+Qq83mofpu6b3srXsHUn95zMbf4GY2w4mZacI0M6VB0h360OWSA7h/lj/8Ex7G16JThPueeG6x253WHcPU25aoDEqAURz5e/BTYMuhjoykWl7rDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5728
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008558.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 574e03bb-6722-45fd-66fe-08df5c51ff35
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|35042699022|14060799003|82310400026|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: MGE2zn2/9NOL714c91NCA0OLUX3uKMrlH/L/Q73Svf5CYoQ2Egj3+INbNNIzxHItGec+Xg87pIWZcULR+MvVbpS3vijchd22ji9Rutvz878gDIeYk2GMzYc3p5nf2BjJ7nvshdt7lrf2fl4EJa2B5k7QZ3INY77fcWL91xC9Fk0VMTMYlqzC72dnTHC8aj3wWNXCGUp6/JtMgFC3sB/GBUrbXEC6HYqtOxu74tcrArh0MXesv/ZofFkVnTwkqpkMm83sCvulfWsjZL18a4lixkNyX2FbLOBx7nLRbZ5+/mVtZP02o9eNsPQJyFBAPqFbw0VtP29L4TTp4jvrwqW6DmzP1ExrPdOi9evKDdwDAAt2U70nf8xRTtrrXkwDrOIRxvWRRjcp4mp/qTIDb+n+MEyQGjJhFZ1IEb00UtyTuKQ1Y414V2F5b6rwXHo9g7Or5QwfXonJ21h7araciHwpjl3//RUbPlWh3KR7o2JiTwydfYk+1LaE4eGL9B6iAk5MjJsC4BROdRlHLgahNScHtb0EmCkoR3vwnHeR/4IAA+fW0U1Xv+0Al01wfGMtaA1dyNfFzX055mBNmk3RJykbBmU3sQcL1+TPa48HrIJH6C5Za6gL1cDy8g8RbOwPukYERERjgWh7vVQEu2B/Ix8jzw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(35042699022)(14060799003)(82310400026)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HMGlcrjUKlQo1GJnmoiV1kiAbTVyCCHCX91HJ0TTkTV+9xQ19kL3xSgf0fi43jM0abt3aJopgfzNuD8gW9EwigVAvJmRXCw/2c2uNEwwYXNBOFbS64yy3XxL9Xw1O8SY+j8PlaKI/mfNw+TJCL6L3dfoF1icyAOmny+SC9tcbjUJezz39WDR++m4VXR2waDp8aFt+zK9uMRdXMKHLbox+fDttIEMbyn8RzOmkvl8KKENVtxhmSi1g+9HLeLxbDnUiyQFgLuPijwf9Ou9dx4JCDtG7YI5HOVH9qlMtRxGP/u7cb38y6efv+p11UJRaj8anf066ZE9Sui9K+2MFVBLjWZyFDe3F2ubS26myDdZ4CLRby+TIkVQ5NEimaT3Js/fW1JHsNfNxi8VLVQbmYzpG8rjCqjy0xveBCZvjyihFWX0pc3qeDyubRdZgDlYacmG
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:26:10.0671 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28a31cd7-0c06-4495-176d-08df5c5213fd
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008558.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR08MB5735
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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

> eqos controller can borrow other's MDIO bus with eth_phy_get_mdio_bus().
> eqos_remove() unconditionally unregisters and frees that bus, leaving
> the owner a dangling pointer and risk of double free.
>
> Only unregister and free the MDIO bus if eqos is the one allocating it.
> The same ownership issue was fixed for fec_mxc [1] and zynq_gem [2].
>
> Link: https://lore.kernel.org/u-boot/hs.ZqKw.1dv4GnBQOIK.1gxSwP@seznam.cz/ [1]
> Link: https://lore.kernel.org/u-boot/20261106-zynq-gem-remove-leak-v4-1-1995c70f540f@t0.technology/ [2]
> Fixes: 6a895d039ba7 ("net: Update eQos driver and FEC driver to use eth phy interfaces")
> Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
> ---
>  drivers/net/dwc_eth_qos.c | 7 +++++--
>  drivers/net/dwc_eth_qos.h | 1 +
>  2 files changed, 6 insertions(+), 2 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/1] net: dwc_eth_qos: don't free a borrowed MDIO bus
      commit: a2bfd32021bc45ab5ee290c5047b37d3f4b71a7b

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
