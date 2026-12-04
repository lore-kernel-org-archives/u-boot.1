Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368A8606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 12:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SeQfj5nP;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ceIzhi2w;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ceIzhi2w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 017F585FFD;
	Fri,  4 Dec 2026 12:16:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0CQD8SNEg_Cq; Fri,  4 Dec 2026 12:16:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E982E85F73
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796386565;
	b=eS5hIRy52DJVTvjRjWHkSEAryMW3qTyGz5zClBolgCFfMyMYyZ8/0s3UWUNW0rSoAhjs
	 /7LTiDv0EnS/Gaz0FK8tyGJMbboOvKmCxnu9UEcuzDzTXlPBYnQJOBoz18pFbSg2X748M
	 CUbiPvvhWxq3XF6HT1VK2FnCjAMjueQstypGTzToHk/Rqj9ZzQ3i2bXe5yyR31C2PeKii
	 E45RrPe/tHIu5wBKAMFikPUotVh2pCyU753qVo1mZkRaIbXsUJPTCCyEdi1dCmbjy2EOA
	 SpEo53MyInNIqqyLAMxSBS8jmh+bxOmvSKWg1VUP82SJjlprouKMm3TZfXMdAnLINqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796386565;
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
	bh=6efogHr1adOGF9+aFw2ph4GcOT2YyiJSRK8NJGYn1gU=;
	b=VhVH7iwcUSacsfV6CIJ3bPQaLj3gq0zram0o+I7eLOJesZZdnkTOWiESnjXTy014vAml
	 ulesAvmWYXvi7k7rKn9R4bMmpbxEho6BEGbIIRZBgJsjvkeYFDDI1OV7cBW8/+wK44jrm
	 MHux7h5AJniXBvlEsziOLG2/yksmVGupvlPMstLxIKJf6x6CFRpc3Aei3gylxsnLDw6hq
	 qDxn+o7kFUBIzVHM+jRBMcVS9Xm9AcJTptAaujNELXrzxz/kPid2jOocd6Vmf92V+DlEI
	 NDrzw45mRT1s8WYlAvjuKP5uaVQeiuI9B+NcEmvE4qmktH4gyNqHZSeSnZPXsgJXBOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ceIzhi2w;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ceIzhi2w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796386565;
	bh=6efogHr1adOGF9+aFw2ph4GcOT2YyiJSRK8NJGYn1gU=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SeQfj5nPTEzn81Z3oUBh0dz7VIwJLIR75EEkyJjrvwIzFCFnbQ90aHh/euYixFvbb
	 uLBY5tXGZONNo2Pd3DKo0M6/7Oll+lR0Q89GX1Q/KoofkleIaEgA2jgGtq0Y1W+63a
	 PuT83metw96KL4EGk9iCCyhYjE+9L+ZxQBWuWFH8Q7sRQ8B88wLYYrIRqxEQgTGGA3
	 x+zPZa8fHQ5caTD40hzaFRm5LVgIT9nhc14Di44qyMknpvW1zY8mAKTluSvJCWxOlD
	 6bJqn976E1xuMEgzNonIC9XAIuU+i3FGv7Iy61wETYltHyJqnkyvTSHqy8k3amlCmj
	 grjugDFn/yqew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E982E85F73;
	Fri,  4 Dec 2026 12:16:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A48139BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:16:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A95285F73
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:16:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ExveXlrG95q4 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 12:16:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC15B84DC1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=ceIzhi2w; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=ceIzhi2w
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DC15B84DC1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6efogHr1adOGF9+aFw2ph4GcOT2YyiJSRK8NJGYn1gU=;
 b=ceIzhi2wRRPEBgBzY4/X9s0VdB74Jz6ei7Sr+UBZaIFx1PZNTpohuy9/V1ebRaT9fQjNXOkH3c/OgiF3y6rhobxdSj5JscXFaZgdf296BxHe6pHP1pFmFOHFedAAZmAZtNetxAyowHKhM5eBR86kid0iNf3lw1V37oGWjykzIs4=
Received: from MI1PEPF00000AE0.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::4b9)
 by PAXPR08MB7528.eurprd08.prod.outlook.com (2603:10a6:102:24e::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:15:52 +0000
Received: from MI3PEPF00008550.eurprd05.prod.outlook.com (2603:10a6:298:1::84)
 by MI1PEPF00000AE0.outlook.office365.com (2603:10a6:298:1::4b9) with
 Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.13 via Frontend Transport; Fri, 4 Dec 2026 12:15:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008550.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 12:15:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6efogHr1adOGF9+aFw2ph4GcOT2YyiJSRK8NJGYn1gU=;
 b=ceIzhi2wRRPEBgBzY4/X9s0VdB74Jz6ei7Sr+UBZaIFx1PZNTpohuy9/V1ebRaT9fQjNXOkH3c/OgiF3y6rhobxdSj5JscXFaZgdf296BxHe6pHP1pFmFOHFedAAZmAZtNetxAyowHKhM5eBR86kid0iNf3lw1V37oGWjykzIs4=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DB9PR08MB7584.eurprd08.prod.outlook.com
 (2603:10a6:10:308::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Fri, 4 Dec
 2026 12:15:17 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:15:17 +0000
Message-ID: <568628b3-f75a-4c89-9899-4b491d5c65a3@arm.com>
Date: Fri, 4 Dec 2026 13:15:15 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Please pull net-20261204
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0131.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36e::20) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DB9PR08MB7584:EE_|MI3PEPF00008550:EE_|PAXPR08MB7528:EE_
X-MS-Office365-Filtering-Correlation-Id: 035f05a5-47ec-49f4-4cb3-08df520056ea
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|18002099003|261009223027099003|56012099006|261021121427099003|10067099003|261021123027099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info-Original: luTqnEQDG/2Zf3F+y4WssiyhvE0yDoczwtFaGseokpc/zY3oedt+US5WROD1xrI+nFaNgAvyDX4y6GT3asa/VktxB1ejDIwJpUsCaCGsHRNu+HMDN89ZJABnHL+Zne2oERPDnGDdKZ7SCm7BWkGpXTxg3CdFJa1oxp8iWof0CNR8XPXQ0PyvtFRacLM1bEKmFsoC2dzscaTCJU/xGl89Y5YoJtqx6rxhpeKrUUnRk20TxamHV4T/qR6saVZ3+FoIWHI1mc6SiFsncMtegCXx/bX+eUj1vGCc2FqyD8xeKWjguVpvmMqI/zcbjCfHcO+k2FUNzbN4JhDWFbU+r4vcRyg8Xowdr/NIif7NUXB9TJHCVaG8k/qp3ZmuwdMSAFFFcxHW4codNCcNgIXL5qGobnmnbmaif6TB/yUjHUIHvcVCfeC7uhvAtaqTc/nJik/ocLiwYHvilhpzcOLe6AhIIT1Tz053+0YF98szNjNFJG1WANzIpV7WFXjRAxgCUr2KovZ1zb5IelBbTGdLJ3V3KrakFp6Y14M6yDYTf9DhDYIx6+JfS/tlgYPSjjY/pHpc9BkJwIBjvDOXQPSOynwJtJo7TQIItoTQOoUC7ihJXkRlOsOQ6mq9iN+L6R5hnY31
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(18002099003)(261009223027099003)(56012099006)(261021121427099003)(10067099003)(261021123027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Ir1+bdawALXeKsC4E1jGyGtm2sMwZfmXbg6Sd5BZ4fc8O8lOlJVyqf7Q5FAOq07andYh34EfBwGXxcYDc+2k0S6Ee2ldiBKxDIKKACOEXY7aqBlpQCMa8rXys06q3PCjmCZ9GSy1sTtzXylhdvs8CaIrsuSJXGEexu0eyU9WrpjIuT3GXpHXYPWw6qeFwYZLW/Ro4gsWOzTzo4F42Jvz06X6rziQ8jDuKPD0SqtE+pqw9CxhodrLqT16onMDq0zFlOj7/FZnfZ9h2ObRksgHFewsC/Mk5o13UL/QdX4YOuMRl1CHDltzQxExknvZIELVGtefSgoXlrofypou7Vgvsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB7584
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 1bea5719-17ed-412a-c92f-08df520041ef
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|35042699022|14060799003|23010399003|82310400026|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: uIswb5DbD3lchyMPZqT8TW5pSx6QAoeFEB2UW9km3pzF9vONQkwA+4/tz4V6Vzsf7PSDDfub7Q67EOB2m6EDX6DxRAT/LWPBWjN4wZdxYZdP25+lWRUqhiSnnl+3tdNGEhUC+idG/w107kfc1Nl+YIjGXrXzNGW0/AmcimkxGDiP1bttkWY4j35uTv6B/ugi3mdcZhOclbQ1ISO67BOFNXx/jqTcyb2V1AXDU0e8idQNb5pPtM0erH4nVIQ8a134jYoDB7owYg5/ihzS7iGX5Xy3JJuvEq5TyilYcDUU51xR3jCmaUB4A65jc3mE81S35UmUErlKwKWBa1WadqsuPtJVq722932ex5cs95sQni6hoy2wW80CLc/gGlb0s3o/GEbmQKFMX7/vWwAaaK6CWUcN+QxY56EnBE25PJh36M5T22ZxRf0aU4CKDc6lF4n955HavtFWEiJn0tWGkGM1Hp7qR8jXBuuhm+HkBjMqpRZxjlapBET0JwAEt1NpE8B2VLQggSPPMjYwR3xo38YLdnA9DA0XuSmUxzfpbPsNL4ABrTrJWNzsX8Vxb4fKHwTsMkYLRiCqCntS9DrJp22MkwKcpqApqcaA4T/JRSQU++fP/pW3wStoss+B10hewmDUKcWxkXcrtN6s2UPc9H5GPA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(35042699022)(14060799003)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8iKuvCdQ6MfTWMlrndAubGLXj9KulQL+li54KAwoHw5mAAOBdwQKMmXMFzcUaDWd3hSbeNNf8yogq8l6mikgFiL/SS1OKkld03c9AU3O+qYpYl/GqQM8BcBuV+aZX6AaNV9g4tldDRvGC4PtZkJB3y8Lb5WS23BihHAxGXE32N12x5PyK9CbTR2h8N18w6+M/HCf7eyrNkB7uKe5p69upob5dK1OMO3Z1tXKO8iJ8bcbOngx6WXisJfn72BKUGOaoZU6EJuNX2TVndk5mZy1S/SijdDJpBntezMkJnOBnOMg/hIR6bAPstffyyPU83ZqDyyHMpGFTJxbvzLx3luMjgv1OJC2rD1K7yscoTBsA9Mbve2QoKAgwICQLWnFMVMGkwFY1zMPP97aL845ZeGpVDXkliYm05SpIHa8ud551VB5DjkmFCF6FBujWSLrVFXf
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:15:52.0498 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 035f05a5-47ec-49f4-4cb3-08df520056ea
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB7528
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit ee1b3477e3af6af1ae9b8f98bc84d2cc6f32a3a6:

  Prepare v2027.01-rc3 (2026-11-23 16:10:46 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-20261204

for you to fetch changes up to 862d59f2e0bdd4bc9b46a8e89ac7cfc61bd6146c:

  net: ldpaa_eth: track the open state in the driver (2026-12-04 09:42:06 +0100)

----------------------------------------------------------------
Pull request net-20261204.

net:
- net: ftgmac100: recycle receive descriptors after frame errors
- net: ldpaa_eth: track the open state in the driver

net-legacy:
- net: wget: Fix typo
- net: dns: check the A record length before copying the address

net-lwip:
- net: lwip: Fix net_lwip_tx typo in net_lwip_rx() function debug print
- net: make default address settings available with lwIP (2 patches)

----------------------------------------------------------------
James Hilliard (3):
      net: ftgmac100: recycle receive descriptors after frame errors
      net: correct the default address Kconfig descriptions
      net: make default address settings available with lwIP

Marek Vasut (2):
      net: lwip: Fix net_lwip_tx typo in net_lwip_rx() function debug print
      net: wget: Fix typo

Maxime Leroy (1):
      net: ldpaa_eth: track the open state in the driver

Prasanth R (1):
      net: dns: check the A record length before copying the address

 drivers/net/ftgmac100.c           |  1 +
 drivers/net/ldpaa_eth/ldpaa_eth.c |  8 ++++++--
 net/Kconfig                       | 10 +++++-----
 net/dns.c                         |  5 ++---
 net/lwip/net-lwip.c               |  8 ++++----
 net/wget.c                        |  2 +-
 6 files changed, 19 insertions(+), 15 deletions(-)

CI link: https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/pipelines/2256

Thanks,
-- 
Jerome

