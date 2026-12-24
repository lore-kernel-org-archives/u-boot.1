Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A536C606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p0Zys49E;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hgv9257f;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hgv9257f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FF2D60689;
	Thu, 24 Dec 2026 12:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r2NXsXts0UsC; Thu, 24 Dec 2026 12:31:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7767E60B65
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115501;
	b=itf0oFQ//SMhEKeCMp1YM5XkoEzxWqta1irJt2vLapsKsfi4yJGO3ypIEcy9RTNhRgnI
	 Uz5IQZwH18FceeBYFv+WAkpIBLd31Mjw4oFos9/gDmfCUkFYbjXnkp/bC52yIkjOW3P63
	 1rwbf68HPpNk2ymRs8csCLx44Q/Gdn+Ytb/qcrqLKNxgzA3oe6X5LkaQW4nW00oRZz7gc
	 lF3GQGuPSUSP9ZazxlbZRTaz7tgd1eN991lksRUYSp52AYaJd9HoqV7frP2eu5I9F0XFf
	 FJkIPW1tOzmAtFg9uzgHffOqBQ1s6D7sGKUtjfrmVUCYg3WmjEPQbJjMi0NN/R20XzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115501;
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
	bh=XiKHWvXBSe497BvbxepyMyKD8uCGxHdZNaGvvk/Yq9I=;
	b=qzGUw0inNxyKPa9uOV9tJ8yNmL/COkEk5xnyFH4lbOFbOR10tSimRbAD9KJOiGfGegmL
	 I+wfB+JHT61pN2K4WKGMwIF5vEJBQndy1KQSxQu+hOcy9aKWL15Fkxa6nquWmKXujlJYI
	 RUZ8egDjy3az9wSIiY4hnHv8z8UYUmmYmSMrWTuvZypQjCdpsdYJiT+3QQLg4DjZ7Agit
	 Jjubrs0NCly/iLSRU9a9UbK4muHMpgdhuhsQS6unEFVy3sBmW60ZAKGWrWHwzEXiVYB9m
	 s1SjOLHR7Zhpi0YAca50t43SHrhyUcFTzsMpOgtHPfwB7XtMkGViheMlZQ5R7KhsoqA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115501;
	bh=XiKHWvXBSe497BvbxepyMyKD8uCGxHdZNaGvvk/Yq9I=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p0Zys49EY2n5QTAJN9kx5T7pW36vxHxmfDEVaePGqHNdkVmkWs2en4T5+Nb+5i8OQ
	 aGtBi2NMvo08m3cA1yyHBFKmmXGn+SLab14+8SYZCHe89uZzki8HMlS9wwUp8tW/i5
	 fK7NGHs8t36Bjt6ebixW5rmJQ0WB7fKrolnoC28T70+9QJ+QTZKjQCbz62Dc48qYbj
	 b7r9NCYO+DqoB6HnmOW5duDClKumOI3jFumKOWUO635xZgroVp3vfFczVi0WBvOMNW
	 u8CzPCA5MzG+OrQruNaZuGMyjXjBR7YqzrMDpAx4miIi1dSXuRT3s2SCApi78WFNYH
	 ZrArGK44gEdHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7767E60B65;
	Thu, 24 Dec 2026 12:31:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 448E31A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2A8AB80E86
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GHY4Eq-5xXyI for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:31:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8D5A2809E7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=hgv9257f; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=hgv9257f
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8D5A2809E7
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XiKHWvXBSe497BvbxepyMyKD8uCGxHdZNaGvvk/Yq9I=;
 b=hgv9257fI+KBG5ZvUj97MRQXd0L07VQi27PR7P7PYd+3T70RRX6hip1Mh7RmkSWr/xascv5OxHOh0JUgrLu/+bWTWIeElJ/8IC/PqmErdTu5bqkhVnfPIHjjludEf6fJ/iQ9peUBdx7hvW/3u8tm8veGgAfBHw1ZD/vDmFZZLYA=
Received: from DU2PR04CA0062.eurprd04.prod.outlook.com (2603:10a6:10:232::7)
 by VI6PPF85283D279.eurprd08.prod.outlook.com (2603:10a6:808:1::58f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 24 Dec
 2026 12:31:33 +0000
Received: from DB1PEPF000509E4.eurprd03.prod.outlook.com
 (2603:10a6:10:232:cafe::54) by DU2PR04CA0062.outlook.office365.com
 (2603:10a6:10:232::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:31:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509E4.mail.protection.outlook.com (10.167.242.54) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Thu, 24 Dec 2026 12:31:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XiKHWvXBSe497BvbxepyMyKD8uCGxHdZNaGvvk/Yq9I=;
 b=hgv9257fI+KBG5ZvUj97MRQXd0L07VQi27PR7P7PYd+3T70RRX6hip1Mh7RmkSWr/xascv5OxHOh0JUgrLu/+bWTWIeElJ/8IC/PqmErdTu5bqkhVnfPIHjjludEf6fJ/iQ9peUBdx7hvW/3u8tm8veGgAfBHw1ZD/vDmFZZLYA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DBBPR08MB10463.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:30:59 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:30:59 +0000
Message-ID: <41afc6a0-ae45-40df-8845-d12af961a25a@arm.com>
Date: Thu, 24 Dec 2026 13:30:59 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2] cmd: wget: honor httpdstp for legacy arguments with
 lwIP
To: James Hilliard <james.hilliard1@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Igor Velkov <iav@iav.lv>,
 nd@arm.com
References: <20261201-submit-lwip-wget-httpdstp-v1-v2-1-cc7499d293f1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201-submit-lwip-wget-httpdstp-v1-v2-1-cc7499d293f1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0078.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DBBPR08MB10463:EE_|DB1PEPF000509E4:EE_|VI6PPF85283D279:EE_
client-request-id: c21ec971-3560-42c0-b51e-2642276fab46
request-id: 34fc7486-b983-468e-45e9-08df61b9c3f2
X-MS-Office365-Filtering-Correlation-Id: ebc9be4e-dc3d-4e2c-4717-08df61b9d7b9
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|261223233116899003|56012099006|11063799006|261009223027099003|18002099003|261021121427099003|261028144727099003|22082099003|261022113327099003|261021123027099003|261026140227099003|261021135927099003|261102123227099003|261021133027099003|261022115727099003|261022105027099003|261026135527099003|261022075727099003|261026121527099003|261026130827099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: +tLmgbyy86NkhU3UagHIRmB+hHHEYVWYz/kvv77wVtkur6xlw01pHtWIMkMoYtTqsAQFrsulFqh3BXSVxnAqM0mXy84Zd7PR4bBJanuoT7GiCkhGc07/gdrfVzAcE528scQqgI/BWk3yDyGkvDvTNo+BBcPr01q6eGuPo+oQ+R6HiVl1SEImb4Mswc9dLs7PGR+4rfmB5GVONB4CUFOHxaJmGp0eObfCMXBN0YKZWPexXmVL/+WtohpvtIhC73XRu7Md8i6pxhmcfseqWCJlJtC88RLct8A5F+JuUJYXU69k3+vB6WzbZ1+Zy4p16TC/EJYqIj5Lsi+v3YPI3gwuRgVTpoE+Op2rm2Y5pXYLUmC98Dmn9VMoFUipbmaXSYt1OPeHZpVBdW4RccYRpPrXa9uUPcKGIhC2vuuzlPmILIkiVrgzWLZGrGhgcR84fRFLlUw0ONzCVv59kTVD2X2Jx9lD6e98OJrzclhsWgOSx0Ms/Bs40lvlH3Vz0QGLCKHstzZ1mGy8yp+5iifhfhRM55Hz3QzoQvRA9yPVKXzSOh7mFn98ps+NbfI+jO/U/HCPLt0N/Lz6uNpGl/dkHjnx/CaKX3wZIH7fZ9iSVqcSehQY+1dopZp9XThGjEkCTgTl
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(261223233116899003)(56012099006)(11063799006)(261009223027099003)(18002099003)(261021121427099003)(261028144727099003)(22082099003)(261022113327099003)(261021123027099003)(261026140227099003)(261021135927099003)(261102123227099003)(261021133027099003)(261022115727099003)(261022105027099003)(261026135527099003)(261022075727099003)(261026121527099003)(261026130827099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: VXRt57ZoaHSdm8ZqR1AORiduE0JFW45CN+9ScjRb8v4rNb1oTQa7cT17mh0mcLl9RRlNsX6tEQAcfgFh+gusoWfa1ZH87gIepp4B4nzy1t5GEhjX52XNn6PyO2eac1CmPczRImMCJCHv4tZoSgveYnCKk8VWjiABjV25l3rNjP8WrkRdHuNpis5a1XieFvHwxadGkIcvKb1Y/Qz0X6ABmKvIL+WusfxtAgMyWTWwmUY23ZTHleNpbNGqIxTKWkRd/4ZEUgifhnFc+uW69/SCr31TUugOwvF0vqUpC0zAc7DZZs503KQgAi/X8xLKHvJ/u3a5E9t/39pUQF+WsF/BFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB10463
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509E4.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 34fc7486-b983-468e-45e9-08df61b9c3f2
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|261223233116899003|376014|36860700016|82310400026|35042699022|23010399003|1800799024|11063799006|56012099006|261009223027099003|13003099007|261021135927099003|22082099003|18002099003|261026121527099003|261026140227099003|261022105027099003|261021133027099003|261022115727099003|261022113327099003|261022075727099003|261028144727099003|261026135527099003|261026130827099003|261021121427099003|261021123027099003|261102123227099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: RpbU3Fe3YnnSobCzywiZEDCxNvGmIgcceYnY7RYF0giwJyuX0h2wgJvlob4sSSgbFHRZmqmW9rrieoO857EJO5RHZi9fKkGDV1+5BenOS8jypjfrML9Xcxz8PhYF46rizOdxVtyc45X4FKfePsTJjr9De+R5vBq7MChcKXPKTxFmB2YY2fzgU7NW+h7CrltNZuiBdy93v2OW6S2s66DFEa1oqD1zfFEzr2JqCLlf7w9Mjl67YfCVjvEkJbaO5unSNIkwxEOlyTtbiuESEyZ/p0PG5MyiqiH0JJ4qzpsiVhbHWkVXL27u1sBilH8EZjoyvoHqbekxkLwRh5SFgwlkadlBNbjJzthC63G3Iz6tShlFitGlxSwAK4Mevi6hCq1hbxJzRT9SR6aS+nIkShh2tIE4isPSGLTq+/Igw517ppXe07Kqg5KLzhxjbAMsGhZfjBgJRyXEtNFX0+UW9hKgRVax2+QZIX3ft1NCbzRFPwlgzK5DCivUVrpnqkIWWERnZcYi5VvyLWNoIAJerzc5OH116Y6bDod9XnUu6J9J0ZeHUH2FW37vFJXLOgSR9gPpdU9MwbSK5XTzAOJdpy/YuGtsI4+fQB690+Jr9M3+edbzPwejoIofGEa7m45hmKfiNDByz6X3syugbElBkNnZqzPv3cdI0qusGT27DThb1wo=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(261223233116899003)(376014)(36860700016)(82310400026)(35042699022)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(13003099007)(261021135927099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021133027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261028144727099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021123027099003)(261102123227099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: snTlYWf/4kFIz7ObsHk1yq67h64uOc/4vKhW8ob5ae70cDgtoxHhkpM9a4W/77rKNH1rDLRtZSYWUXjucFhBd8fQung3Z6hp3aNQOkVDH1939rJMzD7X+vYMY5ix1MeszDzLs+9+ngws8zLJIIxTeyLf22QLw9GX9cqEngrtazr+E3Z5msJX7mVnTIy7u5CC7ds+Uq6j5XWJNXEEIMxwx6n+oRZ3DPIp01p65bpydBOIDxXDQtog5FC6qigzoxgZmyjZNMQyfvlvitL/ma/iob5ECoH76avT3bJmelfQvY77W1nDCHWGkOmAy/Q/kB72DoXhT8Xbg51nvNlhzzaG6JNDb/RpytBBUk0e69xJ7ldZBXtdvRUMQk3Yt/zdWO/JM0m6JjzN0XeRK9wYbfpjH4AMpoH7AbIODLUIRIXkNmJDHQlR1oGZ3KlMztK433IM
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:31:32.4985 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ebc9be4e-dc3d-4e2c-4717-08df61b9d7b9
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E4.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF85283D279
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

> The ADI boot scripts set httpdstp to 8000 and use wget to fetch
> ${serverip}:/fitImage. With lwIP, wget still connects to port 80
> because it omits the configured port when building the URL.
>
> Use httpdstp as the default port for [host:]path. Preserve a port
> already present in the configured server address. Pass HTTP and HTTPS
> arguments unchanged to the URL parser so an unsupported spelling is not
> reinterpreted as an HTTP request to a different host.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v2:
> - Rebase onto u-boot-net/for-next, including the block-device wget path
>   and current lwIP IPv6 tests.
> - Link to v1: https://patch.msgid.link/20261123-submit-lwip-wget-httpdstp-v1-v1-1-e1759174ab9a@gmail.com
> ---
>  cmd/lwip/wget.c     | 85 +++++++++++++++++++++++------------------------------
>  test/dm/lwip_ipv6.c | 78 +++++++++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 114 insertions(+), 49 deletions(-)

Applied to u-boot-net branch for-next [1] with local modifications, thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] cmd: wget: honor httpdstp for legacy arguments with lwIP
      commit: c157c45d2e978c1f7d5fb6357a1e801a1e20cccb
      Note: Applied with local modifications.
      [jf: update wget.rst]

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
