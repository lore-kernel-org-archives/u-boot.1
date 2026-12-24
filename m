Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E471606A339
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gePyPrXc;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WJk3ydkC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WJk3ydkC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B793D60D66;
	Thu, 24 Dec 2026 12:31:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G2L-t9xHBV3t; Thu, 24 Dec 2026 12:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DB4A960D4B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115503;
	b=cPUY2oITJysfhm0MWix+GU25IVNkgrbYMlI/Oo+uwTCXJbLDNB5t+FGkEx8wqRPBnpdY
	 U9iLrE+mcv8h1qnDjIHu3N+5jfERoDipbxhWbrR/Kpkl0r/JXhprf76B3AQldmt/3SFUa
	 jOT8hFSh7znANyaQd0ZdOSTY24V6qj4Ez9mAY8GKJRtTBvem8Q2KuETn596BH0eKBgN9b
	 xV6RgzllrO5FkRg7UVlVmsGqY+XCFJHYc94Bs8ENNhPThiyzvCCyOp8udo0ReKn4smTo9
	 gvKOxDa8hecXSwYqpiuVtf8Cz4THXwAIN1VSL78CqBZNSTsYxGqLoQtDmJymyDw3zqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115503;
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
	bh=Svf8r2ZsUeBCpXJBQIEY84avI5TivK9ftjAd61uw0Ao=;
	b=rWIfMyOGumYROaoO4QUFZyIZHxo7FTpysFaW6h090nmcUAuJVYAbVdP6RLZ/aXNAfdnf
	 FGlZCkLjIlksnDfJTtFvQpXrhv3DfbcomkANPgahCod2zcpDTyWkyyxRPEQxkObZ8z+Sz
	 kQIbj+oxoopvi5rLYFFnxynAZwZjKtvznXrPSPkgp/di4fown802OlgiNp+Vnrw/HX1lu
	 n52y7SmfspPcuohKQ+OPfIcaBf3x3AwaIzjwafoba6TF3R2BsoDqPn/O6jz45cDcaR2fd
	 ND1QGVHiPsZ2/zYUbzH3uunOOUJPW17vw9GY/tJnX6tZx/+ba/7oSjuoqGHJqvBGQ+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WJk3ydkC;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WJk3ydkC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115503;
	bh=Svf8r2ZsUeBCpXJBQIEY84avI5TivK9ftjAd61uw0Ao=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gePyPrXcyiI0QLAyCANQ84+3q+Zw2FSAXmblQxkP+y1dPzmfaZQo2BpnDsVJDpeOS
	 JKdqbl6CknZBVCpPcMzYyweFCSbLs2c7yWXc/cnxMfL3ZPstMzkNTO4OJny8guMbtD
	 52qMyD+h9/5AWC7SOlrWPPE9UGR6NBVKCbSjK1SnO752tvctDbYQ4hX/Dn9BgegQmV
	 +d+PedbgcBWipr4mqmultMxyoSGfQ/51/wnPOGOnbyyhP9Qnx3zUfefk+4Rni36epO
	 WiwDAPocugne+lTVFpAjS51dzJO0nF3zwJGGqdbratULAQUJqpe6IZblaQqO7AofO4
	 unjqTRrvfAykQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB4A960D4B;
	Thu, 24 Dec 2026 12:31:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F1991A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2AB4760C21
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id drrpKd_Zfp73 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:31:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C22E960B65
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WJk3ydkC; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=WJk3ydkC
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C22E960B65
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Svf8r2ZsUeBCpXJBQIEY84avI5TivK9ftjAd61uw0Ao=;
 b=WJk3ydkC1NYhIYqiwu0tziTq1um9cDMF4RrvBVQJN56f59T7QwLJwYRsD5B0lmn/A5l29OKfN5Y47HGnS5z+L7Q2pqlGz1EbttweYlKq+cghCWYC1J3RizlZCzQhXgypz59npUcauw0mhKYQRPuYR05KVRfnJqVgAGbW9yjyuKQ=
Received: from AM5PR03CA0006.eurprd03.prod.outlook.com (2603:10a6:206:15::18)
 by AS8PR08MB9453.eurprd08.prod.outlook.com (2603:10a6:20b:5ef::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 12:31:29 +0000
Received: from AMS1EPF00000097.eurprd02.prod.outlook.com
 (2603:10a6:206:15:cafe::8) by AM5PR03CA0006.outlook.office365.com
 (2603:10a6:206:15::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:31:29 +0000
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
 via Frontend Transport; Thu, 24 Dec 2026 12:31:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Svf8r2ZsUeBCpXJBQIEY84avI5TivK9ftjAd61uw0Ao=;
 b=WJk3ydkC1NYhIYqiwu0tziTq1um9cDMF4RrvBVQJN56f59T7QwLJwYRsD5B0lmn/A5l29OKfN5Y47HGnS5z+L7Q2pqlGz1EbttweYlKq+cghCWYC1J3RizlZCzQhXgypz59npUcauw0mhKYQRPuYR05KVRfnJqVgAGbW9yjyuKQ=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS8PR08MB8420.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:30:56 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:30:56 +0000
Message-ID: <22430758-81a6-46a0-9994-63ba3cdcc44c@arm.com>
Date: Thu, 24 Dec 2026 13:30:56 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2] net: pcap: make capture available with lwIP
To: James Hilliard <james.hilliard1@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Ramon Fried <rfried.dev@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Simon Glass <sjg@chromium.org>, Kuan-Wei Chiu <visitorckw@gmail.com>,
 nd@arm.com
References: <20261201-submit-lwip-pcap-next-v2-1-7c0c79b0bde6@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201-submit-lwip-pcap-next-v2-1-7c0c79b0bde6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0078.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS8PR08MB8420:EE_|AMS1EPF00000097:EE_|AS8PR08MB9453:EE_
client-request-id: bd1524d0-cd84-4225-978e-ba48ae18e3b7
request-id: a45345a8-50f7-4fee-514b-08df61b9c22c
X-MS-Office365-Filtering-Correlation-Id: 42cdca63-3718-4df2-a049-08df61b9d577
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info-Original: K5qQ2yYxGKUVr+ikU9+tUKjt3ciX/APleaX7jBVO4m2u2MlKu3G90zlb4jXs1Y4jIPZNGAjRCzRS/3hvLhI3zaqvJVQw0fYyUEUmkn5paSCzNQ/5FUlsJ5vOUCD7EpGAlg/29FltpfEAQZqGL9Sdyfyv1Lka9Q30o3sHS3pxO9MK1uMgUVyEcz9F5idXiUJhVVB0F1DF+5jTf/plCzF2Ns+1VKNdBxV3CgVlH/d+8237iqF8Y4rMVZ7LvqAXggZYQKxTgT4AokMc0X39TwCAn2sqSpv4Av8G6dIVdNl+0zjzjsSSj1DLwQSshFKVV3yffHw4LKr5TQv4gRcy6fIjWSPG6MC8TlI/egb5a5+8ayDvwDCJ/EgwfnEAa7tDILOjtF+gIA3bnuI5xWWHtYVxumNq/lsqiFMwavvjxmasPwTM8/iRcYIHsKKR1zK/j7Ne6AA+6VlaAFRNKDEpe75cWORNBD1huqJbANn4CRtS2fLijXdgG0jLlaQSxwUMLqtO3LoRvIAY/5fr0Es7yb6I2jiX5vT9aZZctAY9FtdHTChfc7CaHrAjv/J2WbStee+XV/GGozcnXkKNxWyBCnC57d9CK/hlEQxZSblbEpBtVPM=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: odXbNEWPUMOKPhmX1L0hEtq/IPU46WnnlMVZR93GFvWyqhOkLPQEvpL2bpWJ0PWwkd05cHM79bUm6fDmvuf0SPCYNkV8vBmGfhzs7qU0iGyITqxhgKpS6NY62fMBQ+oEkiCHzEkJE0QYY2v7o6+ISoUwjVTbB+IS1n0AtyFacTrZoMna2hahdqEZKNQk3ZN9hSRxPO8ZtZG6n2AO5eCY41FvWwGwiL1SflyAOEeh+LHyn6eBVssytLCL82lf0zfJ2vbkMCLRiwb+E6Q4bVA/jgdLr+vXhOrsn2qwNfbjutMnui+e2olF7F9CLyUvkhl4nPat4nAuADeyyB0BV2DGkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB8420
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: a45345a8-50f7-4fee-514b-08df61b9c22c
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|23010399003|36860700016|1800799024|82310400026|35042699022|261223233116899003|376014|18002099003|22082099003|261022105027099003|10067099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: yo9hZ5bR2glYjmtQ2N8WthO2jbtxL4rJW4pm3p1aFz99ezdX3BJH8TFJkAdXYed7Cg7m2/CoIyFgxSVanu1qg25Ib8tn76CGPwyBUrKyF47qNIrQwYPAOKf4vp+okSh4NR7WihPyQISmQ6wVp1+G/R7RIY7XRwcSpLwf+tTnsbt41Owem5gM1YH6rZXbzJ8uJkvQ3c41xaEx/6XxnPS8ducoSz4kvz6X8kOD87DCcxOnKHVlOrVSOGBZw3DR0E1AJuKS4q345rwoeuAaG3wq4v4m1UxyLheQCfLjK3O85XK/EVI/vsxVfnFyyvqD0fb3mwGS6Q1xaqEWGHzrTFvYgHarvYQuK+jVkAAWQzcQd65c5GMuMLRNUM2792TzRj1U7jrPRCw7SDZfkw2Dm6ZO9KhamZxapUNwQ6k9Z0ljmsJQsomRUG2VtfGY+jHOKx2gadtA+pWeomcYaQ06OFXtoCN+b9Rt7/o0WFxRcTn8FfvuZdOoJ67Ff8gzcmtbmB1a4Fdy8AW+toMWMlVkG5NFYmG+6a14iaBH7fVkc06SE90tuOa4ytPoF97UjwGXlPQqdo+GkeDVoMA1X9we1JYPlZGUGH4YHCxhpw0Ef474WYF5EtjjIREWqSAfSQKkHLbPdeWZ47Airy22kUhD3G97Ew==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(23010399003)(36860700016)(1800799024)(82310400026)(35042699022)(261223233116899003)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: trFDPdrWTpAj9JhFqEg5Pe3oamvdk9k40K2RL82dU/XCYcvwFdY+5HOvCMvBVUKBcTXhSbtOLtMHLcQRWYGIob//d/aceqWj93wMYSyx8dXhhCdrPudDHukzY5bRKJS+CLVpkj+ZMk1u2lig2CWEEQjZ/iin2OU7aR+2K/8JM04KfAuWiQp5mgTOpU9ORNRhh+zZ+PshW3rtBA3Vk0ViZx74vwdUNk2onu7fgyP+5IZ0dSFWhozff4eG8u9mflorNVsz9iLYKioIzDlRFdjlKYLbqKjaZRnbuhrqVP655rLy+xroJIGc3UB0YUZAb2FMTZ68ANLdfh7jY2K7Xii54zvcTSbfntterxu59Kp0W+xHb2puY6/Zm4fB2h1J5KZqSYRmg0h3WuClNqlJhuCKOztAdBD/sZqoKZTf9jTD5nj1oOe333/R1LeGxTf7nmPs
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:31:28.7229 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 42cdca63-3718-4df2-a049-08df61b9d577
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9453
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

> The lwIP adapter has packet capture hooks, but CMD_PCAP still depends on
> NET_LEGACY and the recorder is built only for the legacy stack.
>
> Allow the command with either network stack and build the recorder from
> the common network section.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v2:
> - Rebase onto u-boot-net/for-next and place the recorder in the current
>   shared network build section.
> - Link to v1: https://patch.msgid.link/20261109-submit-lwip-pcap-next-v1-1-eb4c7657a3ca@gmail.com
> ---
>  cmd/Kconfig  | 1 -
>  net/Makefile | 2 +-
>  2 files changed, 1 insertion(+), 2 deletions(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] net: pcap: make capture available with lwIP
      commit: ac2c532a91c466a540c2449947df2278eb441c0e

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
