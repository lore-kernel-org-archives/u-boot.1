Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC7B606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 10:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h2A7x+El;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ZpSuaiMj;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ZpSuaiMj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98E88616FA;
	Thu,  3 Dec 2026 10:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Uu3Gm2DXt23i; Thu,  3 Dec 2026 10:10:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBCCF616E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796292645;
	b=YCWAF3EeIHOPiJL2umj+0wvx0f69rfWX3XO2ReHHEMjSgMBdaJIiPfZjE1vlESvPbxiK
	 qXfXzPDXx3hC00ahipHDO6w+nKiVit5OlS27LQa2kVcDvTuClefRRNeX9JsytuzdnPTok
	 DrgqoQuRv/TpVA/Jrh6zXPvHUQOmQSLAWcmol0f72DKnOS8lWpMp1gqLaTOCmjTPcJl4r
	 c3ghZwR90zUAOEG2j9BJ41vZyH7FZSLUbQ74km9I4okKGsCNLNWijDcMTlHMz7iCcSTD7
	 DhZIJsh0YRS1tukMm836E4sXTiPv5mCCjVL6Rsf2ZqBSfuGW8ov2fA1qeIYN3OqPHAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796292645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ar+X4o3xoir7ZA9+ostzQjFMns+CRcVyWZ8OOp8pueA=;
	b=XJ6OvLqxG14SZlLvEmHYObjeRbzKMRfYzQpQFUZtFgQCjmx8qThAs4vle6gO1OEWglCe
	 G8fBfllwHQ5r39LsFM3QQbOVrAInMQahoVH1N5+hBeM3K6f7TyUfB0Z++IrT1VYgN75Z5
	 Hnc56W4zgb0yX04k9Zrz818znfIunnHaGB5gWAu05fglJIk/MlsQt1eeVHCcn+YnRK612
	 w6/FhAzWsSRZSsksmgC8rpVF1FcxOwyBoYIEE6yHILo2JSASbv1ynejF0DRD9dNtKh3Dq
	 zQFMMnDNyNUsOodGTanylYKoewbDyt/DOYDNUbPzwcBbyhUx+XSVRh6iozZaLZTDPMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796292644;
	bh=Ar+X4o3xoir7ZA9+ostzQjFMns+CRcVyWZ8OOp8pueA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h2A7x+EllwYl6euw5/KUtR1lsZEx2QM0E7TvDf+Hc9qFiQdfT5ues+W69tuiAgMoU
	 tFha2TTD6EWIl/A2P297Kk7r2bWGc8kZi3mOMqy3ULpcEMPPPbNd9WFnZa2QgS/yUP
	 dlqIm+u7XiH4ChIHzXxyiiee9mQnvMm2LyjOrqy1ZsnrkoyBplU+JoGPCzw5//rcZ7
	 K0QWo5MnpqHc8tLoDIx8uy5hsLFuzm2nH6ggch6b9EiN+N1fbrZlRs1HbEn0zNMRP2
	 nMn5aeSzCYXMLnTosv+DwF5b/S4v72XgEe2CxLMR0NmbFvMIP/q8UQUkyQG667FMFL
	 GgNaeHn5ZLDQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBCCF616E5;
	Thu,  3 Dec 2026 10:10:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E265F109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:10:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D38568616E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id duZeSxNbZf1x for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 10:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 33C5786147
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
 header.a=rsa-sha256 header.s=selector1 header.b=ZpSuaiMj; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=ZpSuaiMj
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 33C5786147
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 10:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ar+X4o3xoir7ZA9+ostzQjFMns+CRcVyWZ8OOp8pueA=;
 b=ZpSuaiMjfK9WD7LfoDhZt/9exSUFMOsfMbX9NE1NKVni+qOf01RDN4mbJp4wStrWRYEBtdCRNvzjFPsA5RhNREaVVTRQH0C1xYxKFgCFQMYI0KQ6flBsbFkynctsjAZEuJqReLc6B57SJqt6UQjTIL48tvSO6vyb+ZaoEsyzH+o=
Received: from DU6P191CA0045.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::26)
 by DB8PR08MB5419.eurprd08.prod.outlook.com (2603:10a6:10:118::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:10:36 +0000
Received: from DB3PEPF00008859.eurprd02.prod.outlook.com
 (2603:10a6:10:53f:cafe::3) by DU6P191CA0045.outlook.office365.com
 (2603:10a6:10:53f::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:10:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF00008859.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 10:10:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ar+X4o3xoir7ZA9+ostzQjFMns+CRcVyWZ8OOp8pueA=;
 b=ZpSuaiMjfK9WD7LfoDhZt/9exSUFMOsfMbX9NE1NKVni+qOf01RDN4mbJp4wStrWRYEBtdCRNvzjFPsA5RhNREaVVTRQH0C1xYxKFgCFQMYI0KQ6flBsbFkynctsjAZEuJqReLc6B57SJqt6UQjTIL48tvSO6vyb+ZaoEsyzH+o=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DB9PR08MB11426.eurprd08.prod.outlook.com
 (2603:10a6:10:60d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:10:00 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:10:00 +0000
Message-ID: <ab69a0ae-2b8d-4363-8733-c7832567ae28@arm.com>
Date: Thu, 3 Dec 2026 11:09:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] net: tftp: answer a repeated write request in tftpsrv
To: Randolph Lin <randolph@andestech.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Sean Edmond <seanedmond@linux.microsoft.com>,
 Randolph Lin <randolph.sklin@gmail.com>,
 Victor Cheng-Yen Yang <cyyang772@andestech.com>
References: <20261203092328.1392773-1-randolph@andestech.com>
 <20261203092328.1392773-3-randolph@andestech.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261203092328.1392773-3-randolph@andestech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: AS8P189CA0016.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:31f::7) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DB9PR08MB11426:EE_|DB3PEPF00008859:EE_|DB8PR08MB5419:EE_
X-MS-Office365-Filtering-Correlation-Id: 28844bbe-0ca1-4977-b61a-08df5125abe6
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info-Original: IC6JIgUU5TdLAcxsYe7XD1vg/ubbV49uzJ/KLuTEW95NxJFG5K93mDwHEOdBTTHEEh/RdM+AnwOAWrYtdwEQlu5Ju9ErgFyrWUz7e1OFrXRc9R9BVcslMSu5CR7FEbi1Ev/RSHW0NDDq0pWXqSx+u6MiSbGDLZ3tpbnL8jx1SW1hw5U87QBFKk7p9Q8bAKXYUad5q8C5Wdg7qBXbKTA2MOZFJz/qbjbNtaMXkPEaiSg7mBijkooomrvJdDl9x8Rcpljo6uoK0OImr79a1L7YLW1lRJi3ZdS/ZsuPDFe1btxMs2f07rbqpyRbhqVYZcR72YbA7Ut8HEc8R5XHxl+KiuhRNgerj//DpWYC3zy3P2p4Kp0hVq84wPpgOtaSdCbM5q95fd2LEtJj4ehJaF/rHQD1K0ZRyRYt3Pho7stRx0LeRzzUsB8i9Z67hGMOp1kshi72TboGEkBbWMgCgu0GBUMfc/AoLLx/U8cn7UOHOiZhjecr9K+svtyVZTwi6Xh7CsuhoSIyNsmY+ZdU8qD3Fwp1NZlHkBsjrwJGixP8QFa/lCkDU3qAp7OB30wMPJMufMVMm9qqhNBxsLU9bjE98nmpVL4ZUQVotLLAZ/lVMmdyzBW37EtGAkAjQhM0RAwR2egmTwnt6eFrVC0e943tPTNYCY6pKJszaDyOppMr8yc=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: ZTeDq+B9sI5eBcE+R+RIqS8om1TIYEnc/GoI4QhCbmP4+j5bHTZjAInSB8RZ0QnlNcnwnExplJcIcH2zT67RH9ylqu1fJDVguKSj0DywK5Bn3T5xNtCl50YDp211lTtSKVSge8UOF0UOmdxFbHj10/QqmKQITet74KD0nRu8hRo07wFqMbJ2QOxJw5PkvjtjQX8o+cjxriCdNEd1BuKF6g6DsPP+UZ5OlQ4IJ4qebKgfdlsmyB52d+l8748huhzX7gByPs+bT2DVq5ViaC5UFrmbmlXWiaD5qktOiJ4U+0UsI/ZeiAzRboxHXxT4zAZpaX9HiXT7TbUPc+93ePDJvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB11426
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 259c32de-fd42-49ba-ac7a-08df51259770
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|35042699022|14060799003|1800799024|82310400026|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: lCRbxEZtHvtgXGiZlWTVEyHJJqxN0eI6wTZ4afiFLpUQ6EVifnIb+wqWJXL+YMuVq9gHqX9NIsnq3Z3H7QbFICnZqb23IghJkhxFraVUqJZ72TycNmXbhEv0H//sG2UXN6Atacr4OAn9jb0ZObGKeuMStuWaQl4znMrBuQp4rlcGA4D0PVZLJpnGB+7gCKDEnOdy853VkgUQXcUioioy8ImIlNiE+aCQ7CTLc4PB24OyRo+a/dYJYX5AixpSa/O2TkrUqFzqyGJcUWjQ69DnWo1X9w9/g4XUCxX0sVdvjz99oklP4CleBV6CWvvyUKEdZfGN9Z7CR9cS6/57WxRpCj8fWqsuO0XBQ50dCU+XeooT69zDO6L9J9e3FLEus4bWCed+yhw/tXaHZBqQ7j12C6nNPXeDjjjwiicpbAqxZYL2Ost+UAYDocuYrLNjamN6Bv4E0aV10HM4D2Z1dLqoDAGrMFty20F9J0ekpgmPu3oek6L6YE6btAe8UWx5PYwysoZpnWBVMLrm3kAQ4QOq197QvcAVjwE3QMdz5i2HizyUdii5OeGe+MZRaZK8/hP2iaIk9J95q5MG2iMt3VI1LARZMVjI44R9gzhO+onrbMiMrvlHkLOPb5EIfAN/OcdIuJM/phwyUjAFKkLYARzeGnBagGzVr7aUHt9g7ABfFgf9UBmDjofoOA0HrQnFI28SkdQCASAm9YRUc1+BxRiVAA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(35042699022)(14060799003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8IXfszpwHoxCSTg3HjnkHx9/G+RejPKtrRCCSxSOlSEA88U++KHUU0/7kBEQk4dcCC7TuI74k9jTZVVj8FoFTGh9+6407oCLQTwAMj/fm8zYR+apzNZaWLXUAwEAnf+z3NTvQ4AGISqgqlHZnCDX839CAB8/fu55ST35FFwESksCu4njJ8vXZw1d77NOjDg7/y0OMDoer2jW3cg+CmnZ90FuXODrlgi/+cHrcrnjtOhltyJwryUaRS1OqHAQFMuDbwdwjUNhUuxnGu1Gg9zyetxdZovxbZZEmPQukHde6+XaG1iG1IpfzCcbuqBVttf4cipEtx3i4QcxNnBF3b5siV0qQfNhmXAAJIduAW+Ga6iz99E5vpMmz1R1hi+jD7CYaN75E7XlqNVocmyLzmljcXKFycgw6bT8HJ5JR+H2WJufoYFEilLZoFAqf1/Iidsg
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:10:34.8581 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28844bbe-0ca1-4977-b61a-08df5125abe6
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR08MB5419
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 03/12/2026 10:23, Randolph Lin wrote:
> From: Victor Cheng-Yen Yang <cyyang772@andestech.com>
>
> A client that did not get the answer to its write request sends the
> request again, to port 69. But tftpsrv takes a new port when the first
> request arrives and then drops every packet that is not sent to that
> port. So when the first answer was lost, the repeated request got no
> answer and the transfer failed.
>
> While no data has arrived yet, accept a request that the same client,
> from the same address and port, sends to port 69 again, and answer it
> from the port of the first answer, which the client can already be
> using. A request from another client to port 69 is still dropped, so
> that it cannot take over the transfer.
>
> Fixes: e59e35620af0 ("TFTP: net/tftp.c: add server mode receive")
> Signed-off-by: Victor Cheng-Yen Yang <cyyang772@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>
> ---
>  net/tftp.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/net/tftp.c b/net/tftp.c
> index db06d140215..58419ba403f 100644
> --- a/net/tftp.c
> +++ b/net/tftp.c
> @@ -453,9 +453,10 @@ static void tftp_handler(uchar *pkt, unsigned dest, =
struct in_addr sip,
>       int i;
>       u16 timeout_val_rcvd;
>
> -     if (dest !=3D tftp_our_port) {
> -                     return;
> -     }
> +     if (dest !=3D tftp_our_port &&
> +         !(tftp_state =3D=3D STATE_RECV_WRQ && dest =3D=3D WELL_KNOWN_PO=
RT &&
> +           sip.s_addr =3D=3D tftp_remote_ip.s_addr && src =3D=3D tftp_re=
mote_port))
> +             return;

I believe the !(...) part should also check that the packet is a TFTP_WRQ. =
Is
that correct?

>       if (tftp_state !=3D STATE_SEND_RRQ && src !=3D tftp_remote_port &&
>           tftp_state !=3D STATE_RECV_WRQ && tftp_state !=3D STATE_SEND_WR=
Q)
>               return;
> @@ -511,7 +512,8 @@ static void tftp_handler(uchar *pkt, unsigned dest, s=
truct in_addr sip,
>               debug("Got WRQ\n");
>               tftp_remote_ip =3D sip;
>               tftp_remote_port =3D src;
> -             tftp_our_port =3D 1024 + (get_timer(0) % 3072);
> +             if (tftp_our_port =3D=3D WELL_KNOWN_PORT)
> +                     tftp_our_port =3D 1024 + (get_timer(0) % 3072);
>               new_transfer();
>               time_start =3D get_timer(0);
>               tftp_send(); /* Send ACK(0) */

Thanks,
--
Jerome
IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.
