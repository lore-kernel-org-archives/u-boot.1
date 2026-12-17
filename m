Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA58B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YASIBqgx;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BfOpQcn2;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BfOpQcn2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B1698226E;
	Thu, 17 Dec 2026 15:26:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rmVXwJFbjvUm; Thu, 17 Dec 2026 15:26:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6041F8219C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797521180;
	b=pYSQk46uVfW8l+yBYg4n1rDc8WbyGXyM7WXm6G6/7j0GeMAP8TiwgTMXxbpMT8GFgyw5
	 Dhtn9UB09540RYB0azqxmAxdvW3OOsp+o3FjE5NuEri3jHaSHIOh45BL79eTqSX39aEWS
	 eZUG6aRbjGYRZRh6IW+R98BGqGsntmmRW3dyClgdWk2LjWj45aDj+yDbGo+224cu44RAh
	 pueubnIRqg8iKD3oFI9eCbH13xCf/p/ACYAqsBL7LCcHVCWaR6Sqa5n1M2PUv1ArDNnLu
	 TbkSVigQei9DAB27JsYhiwwCbGzpWNoXgucCS3pWNy8h+X3VEJMaqbOBkytfRumBoSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797521180;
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
	bh=+H159XP1gH8u4uDhP6R5CQ7f5+9yFH3N5AyBwCOuwEc=;
	b=ovpVRX2c4diC+rFfXGas3CvP+SItkhrhtoVXklRo0wG7h9D7SxtJi1Kx1euDHjox2hTf
	 ZWpTBrxGe3siNnxulykx+TTPbw7T3TsbD1a1RJej8tGkDq78S8lszUdnc4ha6JVwnuO9q
	 RlEeDO6ZhwFfS4kHp/IsLzownbo7uwkucPrINwelsbsFf5aciHFlWn3RmnpAjzTzXYRvA
	 J6aki17PqwN786u6GZ84ahgAr1m0FB0Sz6alJgqcC9jeqhSZjStVySBTr6WtM+ZmMZghD
	 WbOR+aAC7tP/m99qN2pgA0qAhTy7C5qNH3vDMDJD63w56QHdUlgnWbsclz9N17HSaQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797521180;
	bh=+H159XP1gH8u4uDhP6R5CQ7f5+9yFH3N5AyBwCOuwEc=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YASIBqgx1uwmfAJT9wHFjnZbxcayhZlRy3VRqQ3t7TEOo9BDrl1/9iuRix+87DLZj
	 qTG8dbSRx4Jj1l3fVc02YtpNEnBQ2GDhwXyld0iheAyZG36g8d6lrYnsXGOYDYcZ9w
	 zek7rg7+BkeLEbKRZjcVopu+sx3O/1VXKlJdYX8dMMi/pDBPwkEAtm8KMss6gzPD/g
	 xNOEMj7uiQvUGmMW2Ujqm6O2OVgctRha+Zq8vAgSJmZga2w+h1lPYSX/xUr/+LYaNx
	 xUePdWMFaXKnPvZprXHeoFnN5Gpi50UbAN/oXu4jzNSZx6KHxxdpT0M77zw6r/vGGs
	 u1I1nWS4fbkEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6041F8219C;
	Thu, 17 Dec 2026 15:26:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AA5675E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F21CA41125
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDZXy6PVV8I2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:26:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B77A141161
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=BfOpQcn2; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=BfOpQcn2
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B77A141161
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+H159XP1gH8u4uDhP6R5CQ7f5+9yFH3N5AyBwCOuwEc=;
 b=BfOpQcn2LQW/+X6byhkqKaC7gtipZNuUkVb/cl0FA0OOwouW7gpx8oGWirxFDsNfpW1pwLuvBUg7JjUQKxmG3eLoSJptr+/ihYJNRdzTiV/LMo5If6CSRKjuyNcXKIF58VSe/HiOFWXyfmVCekWjxOMzWPRC1JWPhmICB7TOYvQ=
Received: from PAZP264CA0191.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::12)
 by VE1PR08MB5789.eurprd08.prod.outlook.com (2603:10a6:800:1b3::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 15:26:06 +0000
Received: from ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
 (2603:10a6:102:236:cafe::5) by PAZP264CA0191.outlook.office365.com
 (2603:10a6:102:236::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:26:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B5.mail.protection.outlook.com (10.167.241.68) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 15:26:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+H159XP1gH8u4uDhP6R5CQ7f5+9yFH3N5AyBwCOuwEc=;
 b=BfOpQcn2LQW/+X6byhkqKaC7gtipZNuUkVb/cl0FA0OOwouW7gpx8oGWirxFDsNfpW1pwLuvBUg7JjUQKxmG3eLoSJptr+/ihYJNRdzTiV/LMo5If6CSRKjuyNcXKIF58VSe/HiOFWXyfmVCekWjxOMzWPRC1JWPhmICB7TOYvQ=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAXSPRMB0019.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 15:25:32 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 15:25:32 +0000
Message-ID: <60a787b2-5809-4190-808e-94da3f998044@arm.com>
Date: Thu, 17 Dec 2026 16:25:31 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2 0/3] net: tftp: fixes for tftpsrv and windowed transfers
To: Randolph Lin <randolph@andestech.com>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>,
 Victor Cheng-Yen Yang <cyyang772@andestech.com>, nd@arm.com
References: <20261203092328.1392773-1-randolph@andestech.com>
 <20261214074253.4115628-1-randolph@andestech.com>
Content-Language: en-US
In-Reply-To: <20261214074253.4115628-1-randolph@andestech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA1P190CA0009.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4d1::14) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAXSPRMB0019:EE_|ZR1PEPF0000E6B5:EE_|VE1PR08MB5789:EE_
client-request-id: 75d32c75-0cde-4e83-8fbe-747c6e0020db
request-id: 5038f762-fcd0-4bba-ba4f-08df5c51fd2c
X-MS-Office365-Filtering-Correlation-Id: 21552966-548f-42ea-7269-08df5c52115b
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261028144727099003|10067099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info-Original: 4upySi+cc0DRpn1htyAhvZUybktV5aZS2ao29ZBo1/rKZeomqorMNXT4WRxFS2IPjl4SNYbmQi7zLjI3Tx8dlKk0woZ0YTBCwt2KXwrGNCAy/Jg3QBYxYQNsCsNELyCHxVX5pbfRZaPn1sBu4CoyCyzGTAiDoihICPeDnLZrXlxYxfZFyVfwR6O6wBB5NRIujY2OH12N2aVWcLEcnaIutQfRfh/DIedAqq42zodK95VuKguWU5cuVfgT/E3r6GuCM3l+G8s9T9Y57brqQH2QTFblWXyrRBsATdl1z+GYogeKPyNrqfMz81EN+WBxbzEkXn+fgIwznRnhMgtTpDYBAbhHl2E8dmaE3abcUTrGoQFQdUVI1Ej6AaMtTApceg51gFCppJ9FNuCxoYzdjB4DlzysZza2EHENXTD4nyejPUQwp2XqFSsMlqAr6ZpvAelCKi+Qe6St+eF1k9a4NVn+XIf+2+WV1JeMQcIAfTKeCMT1cQ3Amjmz4Gatg9wER2jZ71irZShDSUMFMU6rnWjqp04CHM8PxlV4PxWMUOdu0VzLhxt/1IEdR1ffcD7RuizGsnqzR25kQFUbKlOnBuqRfi41rmElRP7EjhPBgqtWCXchtSl41onUAg3ivnGyIv7J
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: otaYlEEQgb0At0E2QzCNy91yAFw1aFIGt7/WJNCAZ+DAV6NpUWurHHKRtGdU1MFIVSH/LV8TGPS99f8Xo38/02G08J8jCeKTlGsONN1rgKv1WrogBxoZ5f5NMl4cFCiKmZKETwoqaJ5+eOB1qmmccrAfAeXjdHtdNSiwWJXXdN+XtqPd0feM7aSlqJJs4n4VyXX4loHycoCmZG0QQLJQ24o2cDXbGXDuVBtsLwo+pJS7TscUFOFBjIW8vaCMhC6ZvrkY/jyXVQY/L8VNCnQ1HxIx0AknhsNOcVnZFKsRNu12t1K52p/6KuirZuqKjlK6GVi7Ei7UU51rF35CmXZkjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXSPRMB0019
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 5038f762-fcd0-4bba-ba4f-08df5c51fd2c
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|1800799024|376014|82310400026|35042699022|36860700016|23010399003|11063799006|56012099006|4143699003|261009223027099003|13003099007|18002099003|22082099003|261021123027099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: Jn3j4NdbNYZgiuXH3ZPwBdp8BjdcRPF6yGcQGo/xgcFmTTMbrySez1mK0N/zTauNi3DGbuq66jy5jBRugqbe234gKBszcew15gqR0YfToccNuoe7po+kQ012TfsXo8Mb2TKpt+Lvnnk7fZ/F2TG/0X8XPi+drW869ftoeio1ZpIiHA3P0m5Em5a1+sXi+5TvTVXsoXBYtKbJYhkRn2eMAe3u/upeN5nG+Qkvoxgijz4MkM356w/6JK/WXENeHUMs5MJjpiVJuYgkjoCAFFiL/9DxbPZietkF73Z0PkJ4ivh7iyceyVW1T49tXSXTnrt94sDaPY5FQJZrqlXY4suihwpEiU0/nrU1a98iClrSKyr3jRZ5HMz1XMx0KQG05ERBpXQc56P5mnoEVg5qpl2xKZUxvcFiYoR5osOUL0jDI8QtYGaR3hvyYa5F8I7uoZOUfxFv6iRBW04oNAjjzV0fuV5ZZtjoC78LI3h2br4Rr1aVe59GALYGSFsXqsEuGAgnNGdsOp6tWoEGlH9150OjoKFfm2xtGG2OJJhqYlSih8/sZwFySQlQxOPHUIrztyCgmO0kThx9xjPVxJAaYqbRWn3z5kBMUhSsuaWig6vhl2eKYSjeCa65TBhKKx6MU3uOVjvHDttMuBjfLOEKaHv1LA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(1800799024)(376014)(82310400026)(35042699022)(36860700016)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zdrlLlmwczQwogSvamFb1/hTYm2+5HZtNUKt+A+qNMcVepR5a/i7W60ouAH7EtXv+uJRSEN5WtqDl04JQ4p5NNWVReNnyrDfNFyX7Ls7Qh59bbau3T1iboPN3pXq5m8wD0zEiMqz5umo7+mKQ7nQaXzcTTAoLpiYdziPUisYlak8oA6KydNDiddd8KIHlAN2cKAb7O75J8wnwBfMgFQgD2UdGcbrPIqjTv1MRJkJCbCz7LxY0eSOuEFY5hpHtlSvTpkoWls2pwr8OZRIM4VmJFuwIaT4+h2S3zc+TmirRTKyeS5azLApzudBEEMQF7gQ85iiCdXUhgj0YR+6RJFZd4NL8apN+PS/Jmg4J7IaeMP8EPzh9U09B4zPzsX8NtCWLlNBvtPF8oz03p+qGcysu1dymYa+4fo+mMpRqKujiFQhVyC3eZEFI7lUIKJvJDkV
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:26:05.6629 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21552966-548f-42ea-7269-08df5c52115b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5789
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> These are three fixes for the TFTP code of the legacy network stack.
>
> Patch 1 makes the transfer rate that tftpsrv prints correct. tftpsrv
> never set the start time of the transfer, so the rate came from a stale
> value.
>
> Patch 2 lets tftpsrv answer a repeated write request. tftpsrv took a
> new port when the first request arrived and then dropped the repeat that
> a client sends to port 69 when it did not get the first answer, so the
> transfer failed. Only a write request from the same client is accepted
> on port 69, so a request from another client still cannot take over the
> transfer, and no other packet type gets past the port check.
>
> Patch 3 fixes the check that tells an old block from a new one in a
> transfer with a window (RFC 7440). The check took every block number
> from 32768 to 65535 for an old one, so a block lost in that range was
> found only by a timeout. This affects tftpboot with tftpwindowsize.
> tftpsrv sends one ACK for each block, so it is not affected.
>
> Each patch has a Fixes: tag, so they can go into the current release.
> The lwIP network stack does not need these fixes: its tftpsrv keeps
> port 69 for the whole transfer, sets the start time when the request
> arrives, and its receive path has no such check of block numbers.
>
> v1 passed the existing TFTP unit tests on sandbox64 (ut dm
> tftp_download_only). v2 changes only patch 2, and the code builds with
> and without CONFIG_CMD_TFTPSRV and CONFIG_TFTP_TSIZE.
>
> Changes in v2:
> - Patch 2: accept only a write request on port 69 (Jerome)
>
> v1: https://patchwork.ozlabs.org/project/uboot/list/?series=537832
>
> Victor Cheng-Yen Yang (3):
>   net: tftp: start the transfer timer of tftpsrv
>   net: tftp: answer a repeated write request in tftpsrv
>   net: tftp: fix the gap check for block numbers above 32767
>
>  net/tftp.c | 21 +++++++++++++--------
>  1 file changed, 13 insertions(+), 8 deletions(-)
>
>
> base-commit: 55e5c6c34c519947641c3a02e449f09a6c5e8fad

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/3] net: tftp: start the transfer timer of tftpsrv
      commit: 25855b82195abc1b6fcc9a0e0ad8181ac826bf8e

[3/3] net: tftp: fix the gap check for block numbers above 32767
      commit: e00662556a21a359f2af779dbf6ddf56b5bf24cc

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
