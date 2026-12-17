Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579B4606A32C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zyy17Zp7;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pB2kS68f;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pB2kS68f
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2683F41137;
	Thu, 17 Dec 2026 15:15:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zArJO2vQj66Z; Thu, 17 Dec 2026 15:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 480C64110E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797520550;
	b=mmmDdYd0N+q/IMcn58Dce53uYIT/Dx48aVXotF1AjYu3aF9v7GmIKzCh3GpNDHC0FsS+
	 9eTvHNsSxjx5dx/ysx/jV8Qc0QeBzGcPmZP5yiRBWIqjDDPnv7/auFEzlXnXBiZLuQwa7
	 N/ZPsZpI1QIqvYf4LKecOwVv7YA//cy3AOPmRnE4ktTBlsmWmUc/UL9p4u38rSMsl3fk1
	 O8DVq6htr7Mtu27lMOxbfMnL9ZHQprX6hbKWnNkEzgUeSsiGYNj/mhocFDnHxuP8zPWsX
	 m1w1AqZEDHmZQV9q4q5rOV5OuWy0j3iqPrVY2TwMFX6bipBZk2N/UQRbaMZpZTSVcNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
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
	bh=Bpau1l4Je6vBNhD/W0dPSbYx96vlzMNi6Nq91UJc3dY=;
	b=KzWw4wX2Ei9Uk7hZWyjp2TFNmQx+CpC98zOWLof8ifqOOGK0WIHqB9gVfn4D95qSD+Ns
	 Enz6zl0FH36e31aTQAw1amRJ2rccHkIjfajgQQUCBuUl+jNgB5mWURIfU9J1QFe86962y
	 He6862Fb6qejgbSOwyQzLTSgIE/t+Z3Z9akI+CQMxk6tsDnwweQRODlyFXwO7u9xnwicI
	 AzRxxUoA2p67KfQzDmUpgB/t13ytEWT1b7qTGbYszG9nr4341jXrL4/GuAKEmlRzIYyZX
	 leEht06ZmY2Q8/+ETTvKpCM0KATgr0DntUP46pV6hgEp7SOiu00iLn46PNTVFIlYQUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pB2kS68f;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pB2kS68f;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797520550;
	bh=Bpau1l4Je6vBNhD/W0dPSbYx96vlzMNi6Nq91UJc3dY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zyy17Zp7LiMpP4Js0aB4ovtBAxmT1tJr4XhShdbCbTGbJALiWlppOWDL+hDOAuNC8
	 boPFp55XlMHAWxNsF3W5eR3JIaSAvc1KXLQgO0XXvBH1+SfMmfjR0lHImHAQPtfYq6
	 pYpCWuZKxXhQCNIhpnt9xrFfGw3Y0Rr/hUt0PUvzM7LD/16puadqXQjqu4N5zJnu7k
	 BEmIqKHsUlGGQQpnm2YGVlHek7qTzRcT2/4CXx6fxD5SHZwcCgXDWgzEwESnRDbkUq
	 TOcZmwa4SKz9ChvAQ40lOvNFhb/d44LgGL4IWuBmRue01xzjJT0DwEOOHTiehfCQ6U
	 tMBUmpqpPORrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 480C64110E;
	Thu, 17 Dec 2026 15:15:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 56A1B1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:15:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4888B4110E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:15:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sf71r9xTyhvf for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:15:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82FF84110B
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
 header.a=rsa-sha256 header.s=selector1 header.b=pB2kS68f; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=pB2kS68f
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82FF84110B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bpau1l4Je6vBNhD/W0dPSbYx96vlzMNi6Nq91UJc3dY=;
 b=pB2kS68fDglPvCniWlGymt8TL7Vlsg3ZYV+jB8qxAWUxwW9uRxx0/Fx1952KLZDpWCIFegGqS9eTcHAC+89gK+r8PGrXoD5JHGrND1tCstaJxi12BnFffhelZB8chiwC+1ruQXjsnlAoiPL4cCCHc50zLCSXw2ZEuVy3rFt2w5I=
Received: from AM8P189CA0003.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:218::8)
 by AS2PR08MB9920.eurprd08.prod.outlook.com (2603:10a6:20b:55a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 15:15:35 +0000
Received: from DB1PEPF000509F5.eurprd02.prod.outlook.com
 (2603:10a6:20b:218:cafe::4) by AM8P189CA0003.outlook.office365.com
 (2603:10a6:20b:218::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:15:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F5.mail.protection.outlook.com (10.167.242.151) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 15:15:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bpau1l4Je6vBNhD/W0dPSbYx96vlzMNi6Nq91UJc3dY=;
 b=pB2kS68fDglPvCniWlGymt8TL7Vlsg3ZYV+jB8qxAWUxwW9uRxx0/Fx1952KLZDpWCIFegGqS9eTcHAC+89gK+r8PGrXoD5JHGrND1tCstaJxi12BnFffhelZB8chiwC+1ruQXjsnlAoiPL4cCCHc50zLCSXw2ZEuVy3rFt2w5I=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by PAXPR08MB6382.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 14:47:29 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 14:47:29 +0000
Message-ID: <93d19a90-0302-40c6-a9b8-a31987a5ee11@arm.com>
Date: Thu, 17 Dec 2026 15:47:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] boot: pxe_utils: fail when the append line is truncated
To: petr.hodina@protonmail.com, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Petr Pavlata <petr@acrux.cz>,
 David Heidelberg <david@ixit.cz>, Alexey Charkov <alchark@flipper.net>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>, nd <nd@arm.com>
References: <20261215-b4-pxe-append-size-v1-1-82a2df1fa5ac@protonmail.com>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261215-b4-pxe-append-size-v1-1-82a2df1fa5ac@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0111.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:192::8) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|PAXPR08MB6382:EE_|DB1PEPF000509F5:EE_|AS2PR08MB9920:EE_
client-request-id: 3e45181b-2e74-4195-aa82-8b936245de66
request-id: 3ed9e28f-36a8-4861-86d8-08df5c4cacd4
X-MS-Office365-Filtering-Correlation-Id: 9aec02ad-36c9-4013-1f43-08df5c509958
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 04HhntOHiici1VOYlyW0qw5FJg+37ttmo7AX/BG7KVMEUsaWC0ZgtIhHKDTgpe838nN/2FTVqsHIMjBIy+wQxHSEUr7qXn9zOJyqgXP4t630kAi/kpSVacByAWv+FvdoBSxDc++pqlbHaphFkN3FhJSeooU7pNerWbaQ1aNsQiBz16R3sWnWtaJNfV8sJWEeVdlV4Sh8GDd16YoWCyXDI+95AGRk8IhrEwcBxIutudrhOPvwEyuO53nPpOG2vkfAkhSUltHIO9aLDHWCn1VJw4HRPj6ZvpkpgGH2iCGadfLHGt/aBiZyFmEr+KfDYTy40fmr/4Annl3f1OFXJOd6ukZMTBiibKpck3CbB5crYRD0xr2kM3F3twiY21ZgOeMUJjeRgToktPRNeRNw8MvbDAH++im969mXaSXoGBpuygnej+quFm3Soq7CHhlBLLeXQa3sA8zDWmWI4gcisx5x2hWxPdtTxTf4EdGIysfrdKkSwvOT/54zLXQFynFYMv2d4EYUegudBVK1v6qk2YxYWK+KWHAJE16HX16z2Kl5Bzd1fwlNum06K4uPiS5pTqoSekzteqt+CgKUIHj+U1ac5XELLvlcvnjacNCKWIoev0sFzR+bAiCHWqSQx//BDPFtbEkHRQ1GjxzAY2MTf8SNmuoPtncSLICuL3tsSdDN+dQ=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: TY3Y/Qos1wEQB0rSXKiWv7EEFjWgnJW3P9HgFXOhToJsTkGaLTJqn7b+HnS/oiS9L/cMOlgJbGf1aWbOqBgH0NFOEwYHGJr8Na57fbcWbvDVnLaRom9iAoPRqRz7vMpjTSlEQJg7TENGR1tUEc72LdoW5T7255cS2Uwj/MFBQzoc7rSW5yTRpMezxeAugy6+9rA0jiF0PO0KzJkqaeQbe9KAHSUHG+9DMnUnc5ZDrkLAKY/kwiGT6hNzYUH5ZuXayW5KdivZCZqbdiVixfaYic5jn05+/m8aj2KbLfaa+x7Wuer17ecr1/ofXCxKYlWj0s8+RLiZ5uqXui/JklOtSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6382
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509F5.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 3ed9e28f-36a8-4861-86d8-08df5c4cacd4
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|35042699022|1800799024|36860700016|82310400026|23010399003|14060799003|376014|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: mRa+F8vkRMxJj5gew1mOIt/iiqx/Tqzdx7XWsSmpQ3CbtjAux+husEkd27F/6FhrOqcszzNbM/ZmVhevR3HAwopTPn2gQwZQoOvTXnQ7gIdjFD6M190DN53iHKnY4GjE5xJtRbEoxMnlrm/oGLTvSKrC5fsyu5CT9XI3wtu/G6gq66De/qnaezJrgjvzLe6ms64KyXNiIYOr7GbB6V42YADZi6CaXQi2Q7TvAKKsh7r25hOWuOIKsPXGr3eo7QLZdCtQSQ7YI3J4yrsgg1FEpJq/ZSjhBiLFJMCnIcsdMXrKC0xROPqH9K/B76SP1PFOc3SbYnfTCGAHNafH4f3mVVKZLP23pCa4TucWXbMkZdx08VeVYMbf6NyLPVrcCa7XiaRLDQdatXAnnoowUYuWtyCchrwTJzDi4hUiHywsIrGFQxV4BHJNQpc07iVBfBR6Nmxi95Q5mdmQglYd5KholQ6TN1guj+Jlj3vpZk8F6zGosw81pOavzY4nY1cU10WFfDtqK7oJKZWAutdDmrvMPPPS5IZ0Hm0qjqpkyHXTSknp1oyIf5ZpOo7ySqNUHVSLeQ4eWnhlwHnyWeyXE+zGbmN2cJInuioIe1Jif+NtgvlkQLU+VyTYJ2CKm67VZ0niIuIU4b0zulUtleJ5nQcEPWVKue+aWu3it6tN+LpK3vTGtyZHs9LzD15EoNZ8TeYPss5Dt3XQbFATc2kIZswVEg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(35042699022)(1800799024)(36860700016)(82310400026)(23010399003)(14060799003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ULFW/E/dPFm8+TfyBe/B3JhO6h19KP+84J/ZJ8e+naE2Uu606n7wfSkUlbx31i5aiduy7swsUFOPga/QAa/xdvRBEIAKIYyszA1w6kwqiwBSjhxcDYPv+stzuFw398bV4npuhbjgJoZMye8dXVO2Ioz88ledGvTucVS8X+zLCuHT4sCSFbMsE/1dsdSptAku4V+uMRnycjiCQ+JTBh1tlG/TNmxYopZeGRtfBcnOfP3Eypk6F+mIZr2JwDUj07BfQv9uGclwLG62iCFbsy49oJPDDRE0zOy6Pm2S6ktwm7cxuEkcBDPdvQEEflddqnm+g/cNOO7N6AJIGXqaykM5kqNM/BaYy2QUoUAN6X1NJTl8ULeOiLQ3jJA0rRoVhtPLUKuNWgE9xRZo7pksBllJH5HSbQrcYs50htlSjq7gHgcO48/NDNRa6LggULov2a/j
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:15:34.8729 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9aec02ad-36c9-4013-1f43-08df5c509958
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9920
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Petr,

On 15/12/2026 01:03, Petr Hodina via B4 Relay wrote:
> From: Petr Hodina <petr.hodina@protonmail.com>
> 
> cli_simple_process_macros() reports -ENOSPC when the expansion does not fit
> the buffer.
> 
> Check the result and refuse to boot the label instead.
> 
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
> ---
> label_boot() and label_localboot() ignore the -ENOSPC from
> cli_simple_process_macros(). Therefore an append line which is too long
> once its variables are expanded is booted truncated.
> 
> Check the result and refuse to boot the label instead.
> ---
>  boot/pxe_utils.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/boot/pxe_utils.c b/boot/pxe_utils.c
> index 8ec48a43bfa..10c1f273f55 100644
> --- a/boot/pxe_utils.c
> +++ b/boot/pxe_utils.c
> @@ -283,8 +283,12 @@ static int label_localboot(struct pxe_label *label)
>  	if (label->append) {
>  		char bootargs[CONFIG_SYS_CBSIZE];
>  
> -		cli_simple_process_macros(label->append, bootargs,
> -					  sizeof(bootargs));
> +		if (cli_simple_process_macros(label->append, bootargs,
> +					      sizeof(bootargs))) {
> +			printf("append overflow, expanded to more than %zd\n",
> +			       sizeof(bootargs));
> +			return -ENOSPC;
> +		}
>  		env_set("bootargs", bootargs);
>  	}

Looks good, but shouldn't the caller sitebe updated to handle -ENOSPC?

if (label->localboot) {
	if (label->localboot_val >= 0 &&
	    label_localboot(label) == -ENOSPC)
		return 1;
	return 0;
}

Thanks,
-- 
Jerome

> @@ -632,8 +636,12 @@ int label_boot(struct pxe_context *ctx, struct pxe_label *label)
>  		strcat(bootargs, ip_str);
>  		strcat(bootargs, mac_str);
>  
> -		cli_simple_process_macros(bootargs, finalbootargs,
> -					  sizeof(finalbootargs));
> +		if (cli_simple_process_macros(bootargs, finalbootargs,
> +					      sizeof(finalbootargs))) {
> +			printf("bootarg overflow, expanded to more than %zd\n",
> +			       sizeof(finalbootargs));
> +			goto cleanup;
> +		}
>  		env_set("bootargs", finalbootargs);
>  		printf("append: %s\n", finalbootargs);
>  	}
> 
> ---
> base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
> change-id: 20261214-b4-pxe-append-size-98f63c84cd43
> 
> Best regards,
> --  
> Petr Hodina <petr.hodina@protonmail.com>

