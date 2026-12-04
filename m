Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3E6606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PvLqf4yU;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=o4ygIVWK;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=o4ygIVWK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64654842F5;
	Fri,  4 Dec 2026 10:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WMiiU8XMDMiI; Fri,  4 Dec 2026 10:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FB39843DB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796379215;
	b=pxk7N07Cw0gMMXjG6eRfdvTp3zOLfQLHz2dIpfWzkzPcA9lV7tc0wMaV2uR4CTjkTq1C
	 CNe55IaLwVhOCsaMtN5OU+tnYN1qFzx/5cZ710P72zNEq4p6yi4bIjwN3qmOgtOlVMqXh
	 LWmaF4ZWMgxqko3hxDJYZlywPQDgmpf6UpWjsqwgP86M/wQsYC537HpoIKVj4J1Y7Wa1c
	 tpt4xZbCvxhF9QQOEdKXo2xda1OH8mHbkcmXH105KsoncEnNwspZegiklNtLygtLeGboq
	 WbkMpFMzZlmTwb6sdiLYIYjNfgj5KjjGEb27hbPzzE5az3hfT8wlJfHIQHS4ELQa/Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796379215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=iekGondPMgXP7cbhuFfYqccEO3DcSsPxoVEjrrFUGA4=;
	b=ExjPhhHrfAzfTYPiotGHzQyXLzKmPNAXsdYKQjdUe1LWKH21dDgtqyZSBrF5EPitvKhC
	 VONSg3Bg7ULR5qIWtBBnfaR8euFfmXOMfAqI7q1x3eKGh0+pZqWzU8zBmdHb5uKy+FKBF
	 ONlqAZy4MspvveKnnj78ziCHJiRbS2JL5btzDz1gw/+d6Vvb1AqkBRgJCCZ4lsI0Zw/TQ
	 +PiGSc7MlGYs93Vkfn/1ArjT/kX1numVhN4IFzFAvxHf2wBO74DbntPsRjS1FOxdDIPqq
	 AGq5GBw2gP0rxVHo7PxLFhvRQeYRQMolKU2qBs3iZtnKNdWEZxEysGTi8F/CI4J/cjg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796379215;
	bh=iekGondPMgXP7cbhuFfYqccEO3DcSsPxoVEjrrFUGA4=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PvLqf4yUO/9MznlnnPYyUQW8oYGIgGu1nfrZ551xsjLg5TAMN31UK6H5eYWTiL1Zc
	 zQjEOz2M/Zc8R3M3gLk6Z0jThNBscOVzhRFdxkGu3VRJWcRHalEIkeoL9iY81Dj0SC
	 OqHFjQqPHH3O/58l51rRIBMy5OLXGoanlR9VTDaygK4/C2r29ygvmTgoX2F5kP+mT/
	 SDzZ0SWI2foPwcHVSQB7KwNJr645SOGuD7Jh3VcwMpt7/bo8Hf860oCF+IqOOKl2dw
	 ORoy+HvGz5UKmd/trZ4Pj6AOtk3+1RynVe+doUToNAnzKSbqL4Ceofxm2Qu4qqZ1hu
	 R/hUoUBNai1Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FB39843DB;
	Fri,  4 Dec 2026 10:13:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E4B62FF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E84A040E09
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bi7Y8TZKO07S for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B53140E07
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=o4ygIVWK; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=o4ygIVWK
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4B53140E07
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iekGondPMgXP7cbhuFfYqccEO3DcSsPxoVEjrrFUGA4=;
 b=o4ygIVWKyK1TKhIrVgQ5roc1evUOBEAw7CAGZtL6wLJ00M/8Z7Sd3r7ovaM0Iv6bVP2b9ip8NcEAAVUrnYIhi46zvaGaX9EEAlKwT7GiZ2Z+0lxITWqhf4D3m/m5wi+5bf14uyU7k43MXhuq+wbBOGA9rXaij86dSw5sDml6LNs=
Received: from AS4P251CA0016.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:5d3::8)
 by AS4PR08MB7654.eurprd08.prod.outlook.com (2603:10a6:20b:4f0::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 10:13:26 +0000
Received: from CPH1EPF00000523.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d3:cafe::8b) by AS4P251CA0016.outlook.office365.com
 (2603:10a6:20b:5d3::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:13:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000523.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 10:13:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iekGondPMgXP7cbhuFfYqccEO3DcSsPxoVEjrrFUGA4=;
 b=o4ygIVWKyK1TKhIrVgQ5roc1evUOBEAw7CAGZtL6wLJ00M/8Z7Sd3r7ovaM0Iv6bVP2b9ip8NcEAAVUrnYIhi46zvaGaX9EEAlKwT7GiZ2Z+0lxITWqhf4D3m/m5wi+5bf14uyU7k43MXhuq+wbBOGA9rXaij86dSw5sDml6LNs=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAXPR08MB6653.eurprd08.prod.outlook.com
 (2603:10a6:102:15f::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:12:51 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 10:12:51 +0000
Message-ID: <f18f7ab0-e795-4423-ab5a-cf49d5e62983@arm.com>
Date: Fri, 4 Dec 2026 11:12:50 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH] net: dns: check the A record length before copying the
 address
To: Prasanth R <ragaprasanth@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, nd@arm.com
References: <20261202070046.3548590-1-ragaprasanth@gmail.com>
Content-Language: en-US
In-Reply-To: <20261202070046.3548590-1-ragaprasanth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM8P191CA0024.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:21a::29) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAXPR08MB6653:EE_|CPH1EPF00000523:EE_|AS4PR08MB7654:EE_
X-MS-Office365-Filtering-Correlation-Id: c98c14e3-b8eb-4cd0-c617-08df51ef3bbc
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info-Original: gwjbll7SXF8Sszt0kdwXR/B9JOl/BePP8MDqKyWLAelfIvF2vIEC2BztJcZ0DmLIaIgpR2tlqfHuFTbj/BQgjXj0P08uNn/DNaa1g1v7ShcubFBFQfbj7DboelKmShUjrS86NzwGTkjGm+6lDvGjVa3huVnT/SexoeR5OP79UYf3MwuvukdYTSl+dxOGsL6m7mZrp9fk+nQx3m1BSH0R1siczy5tnzZl+9GKoYngkyKvRehFzxEfV9Qu++vlQ6VEyY6I564//AO7v+5DbFS/uiXk4pdmZx49uYso/z4gJJ3U4ky47mLz+5nVdAgt9KkIypLjbm/mNV+SdvIfmViooHBhcwICFgGjK5jPyb3dM+503ZUIcDG8SUhYoBacFhbb7ZPYU2yzdlnnvb3aWcga/VCWt8NEaoBtmjWbavVOEMDibSScl8izAXt69E4mD9wLkjka0xXGpAiePR7w7JTFnlBjlEPXDLmhRNzif3Udd573qKKPS4A2j6qt4t1Z3W+GelvW0TqZT/1ZjSdOP/x2CjfI7NMKuQ5lAxgRwbvoQAg5dzEgQ92rdt8ypPbbK3zSRlJqN/Yhvmjx0vgSnjHN3kOkOqtjRLLuCkMcD/44S+IPUmivHCc104Esa/iTbUDk
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: BBhVzlEMxafZ++zproiImNlg5auqlX20CwW/Ac/yLVpCVPpchaq0g08uNlYJAIgUQCmFXrslnR+JV6T2CCam3gkK7ZDdCgDBnNJaSTczVIdcAEYYZk3j7HI2HclFBjALGiA2dZ6Zk057pbopVg2W4+UT4cTJI+5c+itgm1LkoVFef0khG+VLjanIe0Abvh+kGZIczxl91T3GkKvhVlhUlQ1wqx3jXOGnwLMesYa2dGF7+6yNUGVEuAQWBO4+vqAdZQeVe8YhsbcbjuoQ5Bbk4DjTU0DTJGmMQw7jcM5r78XY2Mbtjo0O1lQIF9dBY3UlTI7Y9AM05Ojh9tHFlSxNPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6653
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 56692e5a-e386-4e9c-1a18-08df51ef2759
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|35042699022|14060799003|1800799024|23010399003|5023799004|11063799006|18002099003|22082099003|261009223027099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: BooY1z9byrjRcz7+cNTee0oaBcWfsL+ynpxqZhgyyG4VaAFuBBKyLgrf15MuLy6CHISIgODwpZzu9v8LuscZ1T9YkDK6X9dO7dJJQnNYg9eCTpTSDRpqAZLG1QD+OT0Y4B+qxZ6oFe0a0WBPn5x5lXERlfrGmmWf17tpmjPQ1rdwpdsTyK0JRj7ZidFYbHx/7HG+Nr5PFH3Th3e06qsUVFFCKb6Qn/Xfo6a4SQPDhQNoN40kT4f5wXU/sYIh+PT4lK2zF+2PD9L7b807ybr3JomLokZHwIA9+AnwG81tPK5zvrKKbfPo3q4bePeTcpS2LenX6nYQ4Pl31TVJPHC59Ht/cUdl5QUyCoPqcEzzPeqnbkfs4GpSpQFV/lvNsFu3z0mtE5caGCC0bFvso9KnwIHejUWkDoegBkc1TCJ2dwxurPLuLWBrKlqFoGMitZM22o8H/JPsm25wJ0wRb5YIz/CIT7zSqsBPP2Mqpmy37j/sBPpu+/LxwxrLQWcCp/bYf0SnR1qz5lC1qwifh5QmgwC1tmNcUN/XGNOPmm+GNmfGMicG/XX+daAHKYBYKrHYK7Qpn1Qyym+lsHpxEYQdXrDc6+CCI3ufuci7KSbGGeQLxhq0d9kL0hsm3VvnlTz8ZLOYe+AGR038r8ZrF0BkZw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(35042699022)(14060799003)(1800799024)(23010399003)(5023799004)(11063799006)(18002099003)(22082099003)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zr3AJ8K7SpIu6fxm7qhR/tqEAnvRAOV0MB3J1Hz4lW6tWC+uKPNnG4c6eRuwFkgNm/rtGb9Yd0tD1rJd4ub7Tp1BWeXmgbwlIxEhyauHuyKtW/k9/WDRBdWPiSZg59v2vvRmwGShZ/9sHIdqExjfn8VvNUbPVqFKbwwJ+kdGCdz100Cb+rHTV9ZneSNGpJ6R74zjjqjp0GQaajEWqKbTaCNjUed2fXulC6c8fo5EYWeKhOcAG+DEUYuqIjJlx+15mjFvGPMQGG1hN3G5JV+6nQSllsrFvRE95VtV10AFjmiapgEJxTlVht+mR7BtvstIQYoswhnzXhCVSPJMAw0fCTo2b9S5ngRu2TELYyfMMk651APGHsS16w89Bol8k6TlB4caYiBFMHsUEtBoxGve1YIBR6mcEhJerS7LEB8G5UUoopqyDCXC4ufCA4Ktomve
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:13:24.9717 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c98c14e3-b8eb-4cd0-c617-08df51ef3bbc
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7654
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

> dns_handler() copies 4 bytes of the address before it checks the
> record length, and the check uses the length from the packet. An A
> record with length 0 at the end of the reply makes it read 3 bytes
> past the packet and print, and store in the env, a wrong address.
>
> Copy the address only if the record length is 4 and the 4 bytes are
> in the packet.
>
> Fixes: 1a32bf41881b ("Add DNS support")
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
> ---
> I used an AI assistant (Claude) to find this and to write the test.
>
>  net/dns.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!
Note: I fixed your Signed-off-by: to match your From: address as per
[2].

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main
[2] https://lore.kernel.org/u-boot/CAG7eodEfAWAbZj0rW4-DTxV+W96JUFqJf+8vJF+VpMnUYCA5KQ@mail.gmail.com/

[1/1] net: dns: check the A record length before copying the address
      commit: af3f39681befa5291ffd7c830622a9bc22d6e15e

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
