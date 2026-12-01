Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F03606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 15:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wZrLe0O3;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=mNBzmlGr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=mNBzmlGr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8763C81128;
	Tue,  1 Dec 2026 15:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DFQoNEuNwH52; Tue,  1 Dec 2026 15:30:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DDD5810A3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796139059;
	b=nqPJItGZ1nhT7E4AqEKx1zXzA27O8fyhJcJNJeOaN3ebSiidt4KGIzwqd+CR3weJrXrW
	 +cLuciwJU6Sv9gLOea1jpvRL7rSTKgSiBYppQgFuKCQG0JEQfh8lmqAcUtqAlHL8UzqxV
	 3jpudrw7Eh4/1LVwSGspAUimlmuyDLJKsOBBGaphaVmhGRhhm+Xev4Y5kw60xEwK9gi2K
	 VbfzcQPWbkLz/XHD/J1ju7VU23kKuPi9BsHdpuemyIJqyqulfLSf/fdeQfgUh+5yJl/v/
	 4yY4mENFMMXIqlOarl94EHFemdhvVOK0+reCPnhoD9usQ/ZlcKbH//9COyIExODuOdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796139059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=C2YCCiRJOrTvTri7VDtWSIaseHEnBL+rfvJkkvGTFKU=;
	b=LGFXVe3c1TIHNj6s5XhcuZgRtHjgxT++ryCKZQEzXZ10MUhE2IBBGf17DDew77M+k6dq
	 8qNwrhal0uM142bpoIiq8Q3nGQ7xfhVq+7pAtciw3GzOjNdw14+DUFO3Q0snp++H4PTu0
	 SfKeSnyS5N//KhFpJ0Oa4PxV9+sJfvGCdH/VOzNYF7N3M6IaYmXzEMhWocSXwPzsmI1BY
	 k1imPOLwmb2qylOhjDUVpOl/WbVwoK8cjzjr/cXa+qtKidqQDJClF0eLu5uBIyeopWez7
	 Otg2uOa4y56K0KnxUzzKnMZbtEVpo+sCEuFdazsrY330FTerATbbqz4cRiYNVy+7zcQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796139059;
	bh=C2YCCiRJOrTvTri7VDtWSIaseHEnBL+rfvJkkvGTFKU=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wZrLe0O3IwsMn48hSd0bRayI/yKxw8l8DX2/s+uH20ES7ehO1HGCax8iH2f171ZO1
	 3uwx1Mwl62SwYx/yOllmOqQw7N0oxfL7Js1M6MxW+GPzHbBO/zjSAqGWw9/+ijaWaL
	 Ja16U58yMkTGmrPnMFTCx/Qxv3s+JQznPNpsGLNctwpSxU6yB2A6mP3Fllo1Aa1laU
	 OzFHk7tQFeezcmDLNcHJnsqJXpxcN8mDVqKm1I0mdH2M94GBg+nZUE17heKNl9ywgB
	 Df7Br7kYk9Wv5b6tRubgfi39KRUys8mG9HxqZGWGnqoODVVkaAyYT++NN/rvkc0v/M
	 OBdhQ2niN5HUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DDD5810A3;
	Tue,  1 Dec 2026 15:30:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 579FE373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:30:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34FDD40211
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nC8a8PL1cD76 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:30:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 316EE40079
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=mNBzmlGr; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=mNBzmlGr
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 316EE40079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C2YCCiRJOrTvTri7VDtWSIaseHEnBL+rfvJkkvGTFKU=;
 b=mNBzmlGrWwUhnPU48e6BdxV1qrWYxyYgaJhcj3oPWskbEBIhYfRwp3EAdHmFE2lwrLDgx0q+6DRe/aJmMgUeHdl/fkvo60c4S90NbsIMWwHn/E7Hd33PPgRqKfvvxwmacnUVHLbXXqBpzCaqdYn4EILpWtqTED2M/pJ9ojGWyCo=
Received: from AM8P191CA0022.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:21a::27)
 by AS8PR08MB6533.eurprd08.prod.outlook.com (2603:10a6:20b:33e::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:30:48 +0000
Received: from AMS0EPF0000056D.eurprd02.prod.outlook.com
 (2603:10a6:20b:21a:cafe::a4) by AM8P191CA0022.outlook.office365.com
 (2603:10a6:20b:21a::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:30:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS0EPF0000056D.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:30:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C2YCCiRJOrTvTri7VDtWSIaseHEnBL+rfvJkkvGTFKU=;
 b=mNBzmlGrWwUhnPU48e6BdxV1qrWYxyYgaJhcj3oPWskbEBIhYfRwp3EAdHmFE2lwrLDgx0q+6DRe/aJmMgUeHdl/fkvo60c4S90NbsIMWwHn/E7Hd33PPgRqKfvvxwmacnUVHLbXXqBpzCaqdYn4EILpWtqTED2M/pJ9ojGWyCo=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by VI1PR08MB10029.eurprd08.prod.outlook.com
 (2603:10a6:800:1c6::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 15:30:11 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:30:11 +0000
Message-ID: <85939ff4-15f1-42c1-9ecf-b7f861c99d3d@arm.com>
Date: Tue, 1 Dec 2026 16:30:10 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Please pull net-next-20261201
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0002.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::22) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|VI1PR08MB10029:EE_|AMS0EPF0000056D:EE_|AS8PR08MB6533:EE_
X-MS-Office365-Filtering-Correlation-Id: 456108bc-89c1-4282-bdbb-08df4fc01312
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|261022115727099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|10067099003|261102130727099003|261102123227099003|261009223027099003|18002099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info-Original: ykmya/CZ8Tfd/qq6FYoqhrfI2PkCgxzYbYBAehZaGLvfEqe50qDgd56FRls1LvVeQMl7mhLBiFAGWdjICcd2FH3Z85rEERyyP+QDa1ZGF8WRLFmhyH/G+RPcMKRCgKt5a2q0gwIvCF4sF+COzD6jhKlSRq8sOHtDmIoQJd3Zsnr13pBeOJz1Bb1JBXLFcKnGGqWmj8J6fnHYQVoTOs5Njmqv9CEJjJkqBEfZCqmpkixfjk2vBcdZOzP5mZONcOHmgdZUuBdmeNEod+u+TRkpanacEieG27CDIejy7o82os0tWzjmo0duy9ovi4MFyJc8SZk8B/LUrzy0rTkcRJhCiNjXXEJeR1//2qVxFctGVAOlYUxm++zIbTaBDwzw3dwTcNENuTj4Hi0By8MS24nXW8vF3/O0OO2u3zCg/zBOJ4T9ZL82of8NYD4rO9zD4MiOG2cFu4qnfFLMfs7EXX3YW6RAQpDT7y9VpjN5nwcPurbnq9lYUkdU0NPFjPziUh+Vh/l8nblskPzPTU7yKPeglWRVjkeNIqteU85scQ5R52VR232y2eGIa69UZpDNefJS/eRwec6xKoloUiSw+9u17vi3Xmu03KId7ahYjndedohN9UvyD2NMR+E+9px5q74w
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(261022115727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003)(261102130727099003)(261102123227099003)(261009223027099003)(18002099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: A/s7IqdpUXvAbUVBtE+GOwg5RxHm1pCioq4PrQ5+JPMnK8sZJSvYjzJGGsst5SjvDlP5Rn3x0pCb/BhGk1EXP32DI9/1y1J5sAcvMy9b/ylsWL3smlxCnGnk2q5QYTgPwrX/vK1EP3EuEJax+/ua92erVgnvr9Q+wfpA6ezkk++ccLynCrEcNE13wPAwF529gyeboVKetNXzmPvk2PIODJHJesj+6Zlc96A2TR3qbY+kQW5PLPeWOhJWl0eo9WrXKJ5E60Z4h7TAk1moAZYGaAtmTJUdM93Vcdu2tkQOUbIedHOKnDq1v8v2sqkmY25tWcGVHUEfQJN+BzvneJbjUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB10029
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS0EPF0000056D.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 841830db-4dc2-40b3-dce9-08df4fbffd01
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|82310400026|1800799024|36860700016|23010399003|35042699022|376014|11063799006|5023799004|261009223027099003|18002099003|13003099007|10067099003|56012099006|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: POPWpTx2oyH3zKtEiwDDRto1GljWf194GVn2FE22JPh9TFKjwLxrFrwIV0Wkam2RiRQ2kGHw2HDnPGwWWgOIn3uOL+bVZMJ7d4Oi3Uld/lJgrunPEcsdUH1EjVzoCk+b5YMnlGl4XxHgd4idImfEWd9a8TQJLEmAudRik33vaucw5tdQtFTXPMwtjUsFcehe1SOza/RbAadeKAY47i4B1jEN1qnaoqhjNJHEwH9SyWDYPJunRZAE2s27xrb7rp388e9OTElgZCyjVsS5hw98U5rMzFtqcbMIVSzCV59Oa8DbfSSP8DtQ3/n+Rf72al9qfET2tRCZ3POk1DE/8MGnt44YOe3fIPM4k6X6gzbHkTGEZWDJqK8M13/cAZ7pQjgrpIHO4NN85v9dqcWhq12cSk1NBPKqrEnww+GAHKtlPSPR3AgVM13x2+/ShLak1Kvw2TAmEAQEOxINZlE9nB2UITURrhQ/z6JpNvKHisSPeysPER/nPkZ6Q42EmhOxBuVZg+3X/LEcBvu5x4Z8iL1iAyObT1lubaTwdevv1//GduzepBZEH/yRLOjpzSy8bsfJOX/Q96ihNm/xZHQSrwl9l5T7fp7uTpTSZsf6SGSkmYA6zGADKBVHCcTclZNOhTje6YkpVjl/WQw98BWt4hOG7w==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(82310400026)(1800799024)(36860700016)(23010399003)(35042699022)(376014)(11063799006)(5023799004)(261009223027099003)(18002099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VHG4IpIV6yKSr61eWdN+u+R/XjPH3+y4Rji9NcEMZsqGOqvas09RhOHU+IVKaYCBbku8m+lAJHDYjc7rcKsH2Uvy8Xq1UfV70VqoMW3BiwJ88npC6nSOfJ2jHO+8epW6RR4gfdHbdiGxqeZ9+scG3HrJyPai3RQ9np5GwxmMz5MRUptP5Xwz3MnkVT4Q2t7uLHiRQsy/LQiPP5DhvpbGsK7lewik697GWn0BdxaTgYhPZVQBfiIQP3IMR7vb8HuKz4fMgdWp8hxcm/EH3axUaY3L4P8eMV9PouyvFbrF9udE+nziJglYyT6C2W1OjphFYEkPUOgcukwG41XoE0y+sMwefL9daL1V1cIy57dtgjXacqCAE3ipZwIa7ITIoIiPX0UtxmX0D5GktLbe/MsBnCHnjmLSzhqsfbQcAhLMYqG68tknjNMaiQ6PJ+/c+XXR
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:30:48.1683 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 456108bc-89c1-4282-bdbb-08df4fc01312
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6533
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit 8e939402ab242b02e50cea8b98c51cb4c51546fc:

  Merge tag 'u-boot-imx-next-20261125' of https://git.u-boot-project.org/u-boot/custodians/u-boot-imx into next (2026-11-25 14:52:00 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-next-20261201

for you to fetch changes up to 8aae0c6383a79533b790c25b7a8b0901da6ebd4e:

  cmd: lwip: wget: write the download to a block device (2026-12-01 11:36:07 +0100)

----------------------------------------------------------------
Pull request net-next-20261201.

net-legacy:
- net: fastboot_tcp: implement the download data phase

net-lwip:
- net: lwip: accept IPv6 literals with a dotted IPv4 tail
- cmd: wget: honor autostart after a lwIP download
- cmd: lwip: wget: write the download to a block device (8 patches)
- net: lwip: bring up Ethernet links and load network boot images (19
  patches)

----------------------------------------------------------------
Igor Opaniuk (1):
      net: fastboot_tcp: implement the download data phase

Igor Velkov (8):
      net: lwip: move HTTPC_CONTENT_LEN_INVALID to http_client.h
      net: lwip: wget: accept a reply without Content-Length in the size check
      net: lwip: wget: count the download in 64 bits
      net: lwip: count the HTTP content length in 64 bits
      net: lwip: find Content-Length whatever its case
      net: lwip: wget: hand the payload to an optional sink
      lib: add a stream sink for block devices
      cmd: lwip: wget: write the download to a block device

James Hilliard (21):
      net: lwip: accept IPv6 literals with a dotted IPv4 tail
      cmd: wget: honor autostart after a lwIP download
      env: invalidate caches after bulk imports
      net: lwip: support the IPv4 linklocal command
      net: lwip: apply the configured Ethernet VLAN
      net: lwip: export the Ethernet address used to reach serverip
      net: cdp: decode advertisements from the complete Ethernet frame
      net: cdp: calculate checksums from network-order bytes
      net: lwip: discover VLAN settings with CDP
      net: lwip: bind NFS requests to a reserved UDP port
      net: lwip: honor autostart after an NFS download
      net: lwip: restart NFS after an RPC timeout
      net: lwip: support network boot with reverse ARP
      boot: pxe: allow boot without the DHCP command
      spl: use the known file length for raw U-Boot images
      spl: fit: read the exact size of an embedded FIT
      spl: net: bound reads to the downloaded file
      spl: net: load a boot image with lwIP
      net: ncsi: check the selected interface before probing
      net: ncsi: track the outstanding management command
      net: lwip: configure NC-SI before starting network clients

 board/sunxi/board.c                               |   1 +
 boot/bootmeth_pxe.c                               |   8 +-
 cmd/Kconfig                                       |  18 +-
 cmd/lwip/Makefile                                 |   2 +
 cmd/lwip/linklocal.c                              |  71 +++++
 cmd/lwip/ncsi.c                                   |  23 ++
 cmd/lwip/ping.c                                   |   2 +-
 cmd/lwip/wget.c                                   | 146 ++++++++-
 cmd/nvedit.c                                      |   7 +-
 common/spl/Kconfig                                |  10 +-
 common/spl/spl.c                                  |  49 +--
 common/spl/spl_fit.c                              |   9 +-
 common/spl/spl_nand.c                             |   3 +-
 common/spl/spl_net.c                              |  23 +-
 common/spl/spl_ram.c                              |   6 +-
 configs/rcar3_salvator-x_defconfig                |   2 +
 configs/sandbox_defconfig                         |   1 +
 doc/usage/cmd/wget.rst                            |  95 +++++-
 doc/usage/environment.rst                         |   1 +
 drivers/net/phy/Kconfig                           |   2 +-
 drivers/net/phy/ncsi.c                            | 302 +++++++++++-------
 env/common.c                                      |  25 +-
 include/net-common.h                              |  14 +-
 include/net-lwip.h                                |   3 +
 include/net/ncsi.h                                |   5 +-
 include/spl.h                                     |  20 +-
 include/spl_load.h                                |   2 +-
 include/stream_sink.h                             |  84 +++++
 lib/Kconfig                                       |   8 +
 lib/Makefile                                      |   3 +-
 lib/lwip/lwip/src/apps/http/http_client.c         |  75 ++++-
 lib/lwip/lwip/src/include/lwip/apps/http_client.h |  14 +-
 lib/lwip/u-boot/lwip-hooks.h                      |  12 +
 lib/lwip/u-boot/lwipopts.h                        |  21 +-
 lib/stream_sink.c                                 | 268 ++++++++++++++++
 net/Kconfig                                       |  16 +-
 net/Makefile                                      |   4 +-
 net/cdp.c                                         | 309 +++++++-----------
 net/cdp.h                                         |  17 +-
 net/fastboot_tcp.c                                | 167 ++++++++--
 net/lwip/Makefile                                 |   7 +
 net/lwip/cdp.c                                    |  98 ++++++
 net/lwip/dhcp.c                                   |  71 ++---
 net/lwip/dns.c                                    |   7 +-
 net/lwip/net-lwip.c                               | 307 ++++++++++++++++--
 net/lwip/nfs.c                                    |  77 +++--
 net/lwip/rarp.c                                   | 181 +++++++++++
 net/lwip/wget.c                                   | 198 ++++++++++--
 net/lwip/wol.c                                    |   9 +
 net/net.c                                         |  79 ++---
 net/nfs-common.c                                  |   5 +
 net/nfs-common.h                                  |   1 +
 test/dm/Makefile                                  |   9 +
 test/dm/eth.c                                     |  81 +++++
 test/dm/lwip.c                                    | 247 ++++++++++++++-
 test/dm/lwip_cdp.c                                | 117 +++++++
 test/dm/lwip_dhcp.c                               |  23 +-
 test/dm/lwip_ipv6.c                               | 183 ++++++++++-
 test/dm/lwip_rarp.c                               | 139 ++++++++
 test/dm/lwip_test.h                               |  42 +++
 test/dm/ncsi.c                                    | 369 ++++++++++++++++++++++
 test/image/spl_fastboot.c                         |   2 +-
 test/image/spl_load.c                             | 113 +++++++
 test/image/spl_load_net.c                         |  43 ++-
 test/lib/Makefile                                 |   3 +
 test/lib/stream_sink.c                            | 204 ++++++++++++
 66 files changed, 3861 insertions(+), 602 deletions(-)
 create mode 100644 cmd/lwip/linklocal.c
 create mode 100644 cmd/lwip/ncsi.c
 create mode 100644 include/stream_sink.h
 create mode 100644 lib/stream_sink.c
 create mode 100644 net/lwip/cdp.c
 create mode 100644 net/lwip/rarp.c
 create mode 100644 test/dm/lwip_cdp.c
 create mode 100644 test/dm/lwip_rarp.c
 create mode 100644 test/dm/lwip_test.h
 create mode 100644 test/dm/ncsi.c
 create mode 100644 test/lib/stream_sink.c

CI link: https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/pipelines/2223

Thanks,
-- 
Jerome

