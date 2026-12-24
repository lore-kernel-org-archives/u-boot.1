Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4BA606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 10:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BRGcE7uS;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MyuxeI9J;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MyuxeI9J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E74D240C85;
	Thu, 24 Dec 2026 10:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qjBOV6v7TJQW; Thu, 24 Dec 2026 10:42:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DC80440CA5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798108958;
	b=o3l3dPtTm8i9rjVLCgNCPZ3xg0048+8rzu59xYUHuqd7drXjvhN6a72aqNa2SmsQFdEc
	 GzRXpzzW20uaB+Dyn1sSzlPl2Vx4jjsITtHV5PTndfu6TM54eiEKmKybkGljOIkHBrPoV
	 nhg29vzsALLjADddBmpg5vHRYHoJpqvxco6gedqOQppcwaygxeWUBZ03r1SGzZ0HIvV5T
	 7P0x73MqPMUvwGMEyP4R+vhKuxsUwgYqyiR90TX1Y2o6slGrHS89Kea5W1pncxPhJcd8O
	 1qk/Q2WXQUE9Ga9zye4A9AGAnQsFi0h4zB3RFtuDs+B58DN3vpj1lBYE/3CQXzz0Fkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798108958;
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
	bh=Q5bEnz9pFJRR/4apEQGSVY20xAYdnRk2NgM8iOgYKNE=;
	b=qz2qOo2ZbdCiV8rKRxW66TwNWypCJPO/IB0a+iNf9JCaVI5d4IXfD+y+i1Lcq8xdLS5n
	 MON/O13ZHmttoiJ2sr7OI0CilqCeaGIo5tE5N3JyTlTFOWZUqylNg9c/rTMGn4IjnXoJ/
	 45mDV1gq7Z1cvrzdb7mHeS8JggJJ8Mqb4FQO9X+X2xhCsbDGJrk6OOolbSgpHRQ/7nsDX
	 +lSXESfA+K85QNcWhwoq81tNUepbEVE4bTJJGAcXRz3KcgH1TbuZiUfciHMGbj7IGIpV5
	 v9GsFjQxj3Ma8xR7kyfj7C4Q2RFdNjrP4qL8QPwtDTBOwCVC2vXy7vPcrwCnprMLBtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798108958;
	bh=Q5bEnz9pFJRR/4apEQGSVY20xAYdnRk2NgM8iOgYKNE=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BRGcE7uSKHFzApf3CJc7vWuVbCiIUFs8UrVGiInisNTEc9j1xmzgXzlrvqzszFZXO
	 myyhxc/uT/1CeTmqRCym5TF+mvHIJFL//2fmuHFfHlmlYpJhb7N5rWvWQwNK4g12Ln
	 V68VqwsSGC79B/cCVpAfMF7dRYI77D8/9yq7iyhm41Yd77i6GaS7Dvj6yIZOvVe9/l
	 U9N8Iul3W4po3p0KHhkvaxDONdfMm58AIdKFag2hFI/A7c8a1e2FU4X23V9Z6jxNns
	 ZkQKKeKRC+Eqkq7BhT8pT2wWBXBEiu6sPVk8XyRtfXFVdEixnNITaJ6OzdjqNhabWf
	 3Ytg2Xko7Xw5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC80440CA5;
	Thu, 24 Dec 2026 10:42:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 28D17330
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:42:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0EDBD8111A
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:42:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7c2kdgyGNVZO for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 10:42:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A72781117
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=MyuxeI9J; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=MyuxeI9J
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A72781117
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q5bEnz9pFJRR/4apEQGSVY20xAYdnRk2NgM8iOgYKNE=;
 b=MyuxeI9J9rXWREb6SvPjKsGZ12vZm5ZtUYb7Ptr22oCe5PmZrTfVivPYHPDIc/TZDfMlbfiqzt9KpT+hBkkmcX7RG6+hpYPdeok+KvUYhFM+phDvZKgUx2N051raIH6zXUUc5MueYdsf69YP56kkshOoV9K25IWLWlXEQjDY5ks=
Received: from DU2P250CA0016.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:231::21)
 by AS2PR08MB8384.eurprd08.prod.outlook.com (2603:10a6:20b:55b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 10:42:23 +0000
Received: from DB3PEPF00008859.eurprd02.prod.outlook.com
 (2603:10a6:10:231:cafe::32) by DU2P250CA0016.outlook.office365.com
 (2603:10a6:10:231::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 10:42:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF00008859.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 10:42:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q5bEnz9pFJRR/4apEQGSVY20xAYdnRk2NgM8iOgYKNE=;
 b=MyuxeI9J9rXWREb6SvPjKsGZ12vZm5ZtUYb7Ptr22oCe5PmZrTfVivPYHPDIc/TZDfMlbfiqzt9KpT+hBkkmcX7RG6+hpYPdeok+KvUYhFM+phDvZKgUx2N051raIH6zXUUc5MueYdsf69YP56kkshOoV9K25IWLWlXEQjDY5ks=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DB3PR08MB8793.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 10:41:48 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 10:41:47 +0000
Message-ID: <8b7156bb-1a59-4645-9ef2-381e3fcef335@arm.com>
Date: Thu, 24 Dec 2026 11:41:47 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH] net: dwc_eth_xgmac: Fix 100 ms timeout units
To: James Clark <jjc@jclark.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 u-boot@lists.u-boot-project.org, nd@arm.com
References: <20261223112547.2638034-1-jjc@jclark.com>
Content-Language: en-US
In-Reply-To: <20261223112547.2638034-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0450.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::23) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DB3PR08MB8793:EE_|DB3PEPF00008859:EE_|AS2PR08MB8384:EE_
client-request-id: 2898aa9d-87ed-4ef5-82b8-860c732e20b3
request-id: f980cc5e-f969-4078-5251-08df61aa82e2
X-MS-Office365-Filtering-Correlation-Id: e34b4647-ced3-4c51-b894-08df61aa977e
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: ZrbRWJuZ6IjUTrOsgQbxi6j9JhUVHWhVxQE5SYB8qPp2shPRTlNrymLPbV2DJgTR5JXy0sJwrDFs4HaKZoYyH6rHq31qi5VShjy8SGxqNzCa0mC8hLRYz0ohA2eoHTcBzb26SLYadAvK29sA7qvSX1YU32FbDy0F5aPIn6Stqx/Ck5DbRtPgtIdNoi4+zkuov+B5Oog1D6Yj1xFOlk4ziDMGTXPA73a3BgkudU00aYpkfhETZlJAJ3n8a6FUxirpZcwD6tzTpC5YOy3BVRMxJCD4DZhlzwIsxzkh+aTJvXZMnTqLzh0gVJsPZ9H/1eEimVmxnwS0gVq9thGComul89605gPm/5DF03y/VW6DZU8M+awPczOOFUVKsGEIIBd4/2itj3DJ2Qnx4Z5Ft2aBiANpKjCwYjcMnULTsHSgnpJggPgvT9A1FFpox70oWXdcl3A+E09H84654P4fV7QQRdF5sZNY5kNXUeeA4RMhFFj0D4j/WfgoqE4BjdcGT1pt/zxXGV1BQtrFZ2xoyxoCGMVwbRkOirErUkECnnpc8BIdKITZTX91EkKwuJZEmYnjCo2RX+SqxoZ7gkLPzh0ZU9QOPyuhCp4ztYoIZCCxAwR5LxY1Y6FGXW/CVw0KTBeR
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: TaVmg99FZmph9r1GNFbKsAoUGDLDfrytXwrFoNcEpPs1LZ29sB5Yrxhd0I80Bh601R6BwtclddcaLi26fgzz7SJ+ft0bFj/DRHuLeQh+8HZgx3N50n4geOGsvLJtenLLTMAOcBhF/VVvm8GOaDROcQkDgd3mGSbG0Wq83TMvNP2sDqxwCwIEGGLQMIfEWeaW132VW8n4XA4H5wCRxi9LqBxCbkOeFuxg6Pg1cou4SunG3Ha5NATVa9AvFgGWO3FX9LHFjQlEb9o2cXisDZh1fnDO3Z3QP0cmXwqzgr5VZ1UYhVot5X7at9GeenOT9ZGePWv7ogdL46pf9f/SEvr6+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR08MB8793
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: f980cc5e-f969-4078-5251-08df61aa82e2
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|14060799003|36860700016|376014|23010399003|1800799024|35042699022|56012099006|11063799006|10067099003|18002099003|22082099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: DELGfqyG3QWkJ71TM0kRrqaDsA+0Q6TTQfhrOJj7o18XbMw0BvRlQV/OItD9UT1kH+yVuYMfSnA33aUgW0YnwAd7KKukVBDrJo9TZKyxPC76fLY4RhTkDGVjdN0AzaPnVW5d6WIDud7C8OYBzZloHzkSIhNUdjzR6W1ufU5RoKLEKDoTCVQ49DGig07dMall5vXu81jL/Qtaz9AhVglzXlPQGOZfYG9EwLu+0c3BNbxRKbYgyOfhMJRGNTHemt2hkgFOWzUUCgkDDEzwioZxmcLt7SQvwdPo2FkC4QpAEiuQpNljWtFPEpXpjTPK2zmuG/7ExxVNRm4vRzoHzD4IHEGmymg1herYN/t8D/Ybj6dkn876/n3spyo90Zx8Y1lMj6ydZLIeWc9/iDOU1ArRPWvW4i6u0oQSotbIi+Hcbq483rXOeZmYUIr7woQat5ExvAa+Mu3tV1p+j07F91wO2XnA2moVfrHdDzgk/eU+yIIoxCS6NXLq/Y7uHYyLyWt2ps/0B+3ibJMeqV8g2AYz6I1r/AMBmWXI7vEPxXNBx5p/LAEuIYyn2Ec3VFX27ixe90y5/hD0sCye8MmNGUWseISWQG4BOApeE0AdU6CAgvinghICxsQJIM/rjQpGHQagq4D7GebGQcjfF3jVOsnuXb8rD1RQnStw0rcxEkNeprk=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(14060799003)(36860700016)(376014)(23010399003)(1800799024)(35042699022)(56012099006)(11063799006)(10067099003)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 62H8upBfTccBGVSrFtIQUrFRjcEqD+wbkwOUflxq2vOSofku3MMiM+62QZVcTpKQvuXgEL3qhCYpkMgpobq0oalCTn0Wc2BDA1+A7q1icaqaS13b3yJWphOMSXefhv/qSKwkqXYy6FpxYumkcHDIkiWacSP2o3Xu46XSwBb5LOIJ6DiFV/Pp7+w0f9CKzEjj6Is4nL2FwhdKLbAb1BX6swB16Mxyzx5CuSeJtjNDPKbifN7dnRjC2dVvuhGNKuFTFDowF+KOX/bK4Autw2tQlSkM3BDipyTUGodrRJa+98nlAreAYS7EKJ1apQOdylpbU6bsYqBYSDda15Xr/C8rLOftH2IRA1KQN62N1+4mLNkXTx2vDhS55mBBzo0dJ99FYBqbg6k54vQ1CT2PLxTh8GnEqSHHJqmbIMs+2ckygq3S8TkUAwAAqwXOSAWK59O1
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:42:22.2872 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e34b4647-ced3-4c51-b894-08df61aa977e
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB8384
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

> On a DE25-Nano, booting Linux via EFI from SD appeared to hang after
> GRUB selected the kernel. Tracing xgmac_stop() during ExitBootServices()
> showed a 100-second wait for the RX queue to drain.
>
> XGMAC_TIMEOUT_100MS is set to 100000, but all four users take
> milliseconds. The MDIO busy check passes it to wait_for_bit_le32()
> and the TX and RX queue drain loops and TX completion loop compare
> it against get_timer().
>
> Set the timeout to 100 so these waits are bounded at the intended
> 100 ms.
>
> Fixes: 48022fb4a51a ("net: Add drivers for Sysnopsys Ethernet 10G device")
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
>  drivers/net/dwc_eth_xgmac.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/1] net: dwc_eth_xgmac: Fix 100 ms timeout units
      commit: 8a8ec4755e5c65660726b8b228b931b0f72f97b8

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
