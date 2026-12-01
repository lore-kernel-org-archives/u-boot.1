Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F03B606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qMT56ZtU;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=F5FSCkAT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=F5FSCkAT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D3FA81112;
	Tue,  1 Dec 2026 15:25:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KoIsYhj7Ukzy; Tue,  1 Dec 2026 15:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3FC0B810FF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138756;
	b=Obse9sN4xHhtJ1WCmsCjjmABd5lVYcYmmXyvCJfXwx5jpcwmJGhMzFV8nLIBiO861BC+
	 2ETGF5K74DSH1tW2M6wR/bX+9NhErJXCDCi9zrNQbzAIALqbsXadBvMD2P7Mx77lCbaHp
	 /fiSzA3MiOzygWQHj+R0i87sY4TBaNVGqCORKkkpsV3PzHobyH2w0W2yA1C4St4i0IRdO
	 kV0xBbAZxAfw0kYtgdnEv8KJWW90hm4Xujjv2dL8mGtt+ziQQqOggiGImtDsRPvEYbcRj
	 YKLFJ0r3hZmR2FYVB1dBGUmRS9tLsqVImnLE7HbwhPGETLNextF8a48Ii50fmZntxTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138756;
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
	bh=NbG67vq3RueQP6/5F0XrcGxOItsnR+gLFBnkvBwM1gQ=;
	b=BF3ACWFmCBDiZyPFiU5Wft4il7WTUTqsFE0glj9mSw1/NjkP9zLuiEBg9fH50rNUk7zc
	 0BtdxcDKBvD/o7vs/bFqE0qN9xyBLt3PXcmwmctRHNHEzPBAszdsWmJraZVitznpJ7jmM
	 eMbgQsrm0dHPAZZpI5v9hFSYmE2P3EC3i3Cvp1bdI8/QRqDkq0GaDgi7yJpaQ4kTu28X3
	 rIOx0Ss4vZ0PS0f9VdfBP2rtvM1twBYEd1cITR2S26Dxf1g+0GMbAhtsfWCABrdMrcize
	 a+TxvxdAxQTAHsHN9QO9nUajIrLdxCg9VW7frPbsOD+wrcmO5q6HYLoEvzMhgJ+CCeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796138756;
	bh=NbG67vq3RueQP6/5F0XrcGxOItsnR+gLFBnkvBwM1gQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qMT56ZtULwjUooB7tBzskUuLR03u9EGJFSiow6OwWH38+VlO6zH61mJ8WvPEoHQAH
	 0vJjrSV4I5f3qRUbWlny2FsR6CzvtmrI6uhJX4hUFvtWGvPoGqSD5Lk2mEZlz4h+RO
	 5gFAtwYAYKUMZ8V09B6GqLrPprlxzeAVEFhqKQMUTeTemfblK00f1JTzQYHs2Y3Z7t
	 djz9B4haBsbuWL5hLp2gGBh3zwyk/6QPwpDXU+/nA8b+EdOUo35EwFY1D4Clg/iHSK
	 hEpilwlXYHz3x5KnITlGh2vLUAWYFRyWQUNI0eRDqeXsUkMIZCHQuTaFaOoO19zN1T
	 xj/TasN2rgL7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FC0B810FF;
	Tue,  1 Dec 2026 15:25:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 680A12BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 59CE740669
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3GIptMEoyKgX for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 15:25:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7EB6640621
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
 header.a=rsa-sha256 header.s=selector1 header.b=F5FSCkAT; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=F5FSCkAT
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7EB6640621
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 15:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NbG67vq3RueQP6/5F0XrcGxOItsnR+gLFBnkvBwM1gQ=;
 b=F5FSCkATXOm4zW2V5Wf5Toc1mz8ZRwBPEGBIPeAFwUx30uF0/s+JyH9/601/NjbjjcbddyBQs8/0RJAG/aUrk/hVT0sQfZhqEi1CNJ8eGoyM6xXN0MlFwR1iBnmEqm8Sp60pEnBlMvNY3GvinOZAlinhJ9Y5o9rSY1KU6g39OEM=
Received: from LO4P265CA0082.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2bd::15)
 by MA9PR08MB788410.eurprd08.prod.outlook.com (2603:10a6:250:114::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:25:44 +0000
Received: from ZR1PEPF0000E6AF.eurprd05.prod.outlook.com
 (2603:10a6:600:2bd:cafe::29) by LO4P265CA0082.outlook.office365.com
 (2603:10a6:600:2bd::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:25:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6AF.mail.protection.outlook.com (10.167.241.86) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:25:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NbG67vq3RueQP6/5F0XrcGxOItsnR+gLFBnkvBwM1gQ=;
 b=F5FSCkATXOm4zW2V5Wf5Toc1mz8ZRwBPEGBIPeAFwUx30uF0/s+JyH9/601/NjbjjcbddyBQs8/0RJAG/aUrk/hVT0sQfZhqEi1CNJ8eGoyM6xXN0MlFwR1iBnmEqm8Sp60pEnBlMvNY3GvinOZAlinhJ9Y5o9rSY1KU6g39OEM=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AM8PR08MB5682.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 1 Dec 2026 15:25:10 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:25:10 +0000
Message-ID: <852d0210-ed3d-4159-b9e5-16bf3d7337b6@arm.com>
Date: Tue, 1 Dec 2026 16:25:09 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH v2 0/8] cmd: lwip: wget: write the download to a block
 device
To: iav@iav.lv
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Adriano Cordova <adrianox@gmail.com>, u-boot@lists.u-boot-project.org,
 nd@arm.com
References: <20261123-b4-wget-blk-r4-v2-0-073d800a5aaa@iav.lv>
Content-Language: en-US
In-Reply-To: <20261123-b4-wget-blk-r4-v2-0-073d800a5aaa@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0016.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::10) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AM8PR08MB5682:EE_|ZR1PEPF0000E6AF:EE_|MA9PR08MB788410:EE_
client-request-id: bff2c080-b2ec-42a4-8a4f-fb2bd16f5200
request-id: fa2b84b3-9706-48a2-fa71-08df4fbf49b5
X-MS-Office365-Filtering-Correlation-Id: e65499f8-58d6-43d1-7033-08df4fbf5daf
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|18002099003|22082099003|261022105027099003|10067099003|260925021311599003|260925021911599003|260925022911599003|11063799006|5023799004|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261022115727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info-Original: SpfdJdxylLRj7cmPAox1L547IKfvwrPSmU7muWgmfKE0JbPQS9aeQRTqXDwvoPgBqIa9DuPEO95m/3DYXU9VtPCZrsQbbjO8z9FTm6OxFBD4THl8i2QNWQKoGXOU5OvJsv61EjRLWXTlKgdV0unslPO+jk/ue3M7EzhfKXyiBk76jDPHL7gYNPurb/n/cpBBXDV6TB7lnXAulaG7U6bl4DhK/+ZgJMJ+NkXTteo0kEHi1Xle4pDyQ5PHLDZlkj5pej6kzcn8M1kSvsVfuBSC5X5fUhTfbtL6AxPfjsUB+iGCHKiM7rWnQCSRMCtcTxV43gsm8PkX8p6JuiTwIvQ17BmUFG+KYh6mDx1Kf409y98rAk7f0H8PC4di3eJ6ptTqNgqWmHFWsxtAkaBQYHGkot36rpYunodLVwMkBeZ6vasiJqGHaTgLaUrlJrYO6A+pUU9/EEcrPFDl++53a7qJ1+x0eO63Mk0QqjxkGYtlHWNtx33ZmNBV4EroKx2jjLl5n7eo6pvaqVtLGqfw+KqTyUEml9hloxZZihN2WuMjM8McANMglco0CnsfNBmmw9eo/BJ3+0rOLe+5I1hM421zP4YYWS1efXsG2z84dfIQZWI=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(18002099003)(22082099003)(261022105027099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(11063799006)(5023799004)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022115727099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: BTr+ZGnlmhl9Pp9TdLIk/kIFz8BiZ3haHUYlOV1PPymPPUvilyHecuu0esaLD+6NzSFyP6m8vJCK8MSudhHh8Wm3KBD4R5ZH6JkqLyg5ceP2NsHRlsjqkVKVOg7M2FArNylptyxMSy5Gns26Xyqx3WkZITfqTzGkoXYRQlxYq7Mhuz1q+EM3dnk3p8XZ7taYWIDEymFGlm5YJuiI8taysHJwme3eBU3VLVGkz/8qrrcVQ/5ilaThXMN+OYHbfwdiQbF4A+/AlhJGRG16PB9Y+8fgjVDx0o1AGAD43R9yGxS4A/38oh8ZKv6wTNAw8pMnUVCrKES+dSCGhcpXP8+zQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5682
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6AF.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: fa2b84b3-9706-48a2-fa71-08df4fbf49b5
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|376014|35042699022|22082099003|18002099003|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003|261009221227099003|261009221727099003|261009223027099003|261009223327099003|261009220027099003|11063799006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info: PKe6dU0WRW4XtO37jDdHABMrG585LI5vUWFgyDIARy9flCBkaPSjswZJHxeBX+R8IbabfLn7S06yJ7rOW6e4dVgCdN2fpb0Y0o7uPn1ZYaEK43Kd5P20r5f9682iB/yXO1pbPT3Luvcr3Y0tcA+gzKocqHvMwC88K6dcIhYDT5JJW1FrQtrTmn7x3tUZzObQ13g5zr0REH4jNKOjssnz88XeZVGuPaQ2IbfaFz1FJbnM4ifpOEhj3g0/fFXXKk7dgVHXRsNjMzNsDuIpc5L515Hgk8+d4Rs121k8jqAuW8M4H5O432RpCSmu9Ud8UxBZveYFEx73Yb+SCNayihW94W/EH+/grPL8OAdLPokWRII2+2xqO1SOq3aVyqOYWw4we5n1ImNpR6s6Ls13xNjPGuxtqkUDKcRTs3xX+kThuYK6ksKEtOzs5oxWlCrUAawgs/dZd6zVtCNr6I31TLPwloAWVdBxyI7cjMcnsfC+f3HFa+OSEQ3EQ13VT6iRgv/NA/dXN+GSWbr2LeRriIsBYhpTC6xb+ibO4+Kh6EgyWNQrXjnAtkFKilWmtxrqf1pPQPwj3Q4wXBxybLAENpOg4T7ziEMN7NF3m6PTJufYQHusYjk4p7gg/kLdO8QatCDecLT+eH7DqsUaY7MRQcp8dw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(376014)(35042699022)(22082099003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009220027099003)(11063799006)(5023799004)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rjxdkwL9mWb3PizRdVHN50YKktIq0PAMEVfUBswIIjWaKLzPKnM/cotWyQHxaeL9cvLvBgUZf8rCaYureXGYXrQWDeKpaekQDDp831aTs0nDEY2HObXL5B3Q5PsLyR1iOsiWRXrNPoRj5swq5dBD1srzG8l70qHwgp/BZUR4T7K+4nS5vJlNsINPHu7S/XbkCMvlki59is30liVIo3nOAyGGRzz6a8CE/becK+xwRnuSV/OiqQkNAletNMWl7WlJPGn44kvhyZnnv8SI+PKZovvAal3Ak3gTRSrOrP90krAcoIf230t4cwf6PqqT2CwGveLcvkL9NJAzQTNwhcE9e6GLZSdLVpS1lA5clZCnGQbsxQGN+DiXRhqnYGWQb1W/koHCHKPb6dQlx8YU87A3EOgoiw9HTDUeta447sFI1v9hE54ACiVh1saPYXkLYHiC
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:25:43.7309 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e65499f8-58d6-43d1-7033-08df4fbf5daf
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AF.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR08MB788410
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> wget can write a disk image only after the whole file is in RAM. This
> series lets lwIP wget write the download to a block device while it
> arrives. The target takes the usual <dev>[.<hwpart>][:<part>|#<name>]
> form and an optional byte offset:
>
>   => wget -o mmc 0 http://192.168.1.65/disk.img          # whole device
>   => wget -o mmc 0 -s 8000 http://192.168.1.65/idbloader.img # 32 KiB in
>   => wget -o mmc 0:1 http://192.168.1.65/boot.img        # partition 1
>   => wget -o mmc 0#rootfs http://192.168.1.65/root.img   # "rootfs"
>   => wget -o mmc 0#rootfs -s 400000 http://192.168.1.65/part.img
>   => wget -o mmc 0.1 http://192.168.1.65/u-boot.bin      # boot0
>   => wget -o mmc 0.2 -s 40000 http://192.168.1.65/env.bin
>
> The write buffer is 1 MiB unless -b sets it.
>
> Patches 1-5 prepare the lwIP HTTP client and wget: the Content-Length
> sentinel moves to the header, the size check accepts a reply without
> a length, lengths and counts go to 64 bits as images pass 4 GiB, and
> Content-Length is found whatever its case. Patch 6 lets a wget client
> take the data through a callback, patch 7 adds the block device
> writer, and patch 8 adds the options.
>
> Jerome, v1 is in u-boot-net for-main (8498fbf8788..f0870bb385c);
> please drop it for this version.
>
> Tested:
> - QEMU arm64, eMMC with boot partitions and a GPT, and virtio-blk:
>   every form above, HTTPS into a partition and into boot0; the data
>   matches the files byte for byte and nothing outside the target
>   changed. Refused before any write: a 404, a chunked reply, a file
>   larger than the target, ':' and ':auto', a hardware partition that
>   the device lacks. A server that sends less or more than its
>   Content-Length fails the command, and nothing past the declared
>   length reaches the device.
> - ROCK Pi 4A: a 1862270976-byte image to NVMe at a 1 GiB offset in
>   68 s (26 MiB/s); the bytes at that offset have the sha256 of the
>   image, and the 8 MiB before and after it are still zero.
> - sandbox: ut lib lib_test_sink_blk; every patch builds on sandbox and
>   sandbox64_lwip. qemu_arm (32-bit) with lwIP builds without warnings.
>
> Notes:
> - checkpatch flags lwIP's own style in patches 4 and 5, and asks for
>   IS_ENABLED() at "#if defined(CONFIG_WGET_STREAM)"; that #if picks
>   lines of the help string, as the WGET_CACERT ones next to it do.
> - Patch 2 changes what EFI HTTP gets for a HEAD without
>   Content-Length; its message says how.
>
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Changes in v2:
> - New patch 1: HTTPC_CONTENT_LEN_INVALID in http_client.h (Heinrich)
> - Patch 2: no Fixes: tag; the message says what it changes for EFI
> - New patches 3 and 4: 64-bit content length and byte counts; a mark
>   every 10 blocks when the length is unknown
> - New patch 5: find Content-Length whatever its case
> - Patch 6: with a sink, refuse a Transfer-Encoding reply and data past
>   the Content-Length; set neither filesize, fileaddr nor the EFI boot
>   device
> - Patch 7: refuse targets that leave the choice of device or partition
>   to U-Boot (':', ':auto', an empty device or name, numbers that the
>   lookups truncate), a hardware partition that the device lacks, and
>   'ubi'; read the partition table again after the write
> - Patch 8: filesize is the number of bytes written and fileaddr is
>   deleted; each option once; wget.rst lists every target form
> - Link to v1: https://lore.kernel.org/r/20261101-b4-wget-blk-r4-v1-0-e27a009e4043@iav.lv
>
> ---
> Igor Velkov (8):
>       net: lwip: move HTTPC_CONTENT_LEN_INVALID to http_client.h
>       net: lwip: wget: accept a reply without Content-Length in the size check
>       net: lwip: wget: count the download in 64 bits
>       net: lwip: count the HTTP content length in 64 bits
>       net: lwip: find Content-Length whatever its case
>       net: lwip: wget: hand the payload to an optional sink
>       lib: add a stream sink for block devices
>       cmd: lwip: wget: write the download to a block device
>
>  cmd/Kconfig                                       |   9 +
>  cmd/lwip/wget.c                                   | 130 ++++++++++-
>  configs/sandbox64_lwip_defconfig                  |   1 +
>  configs/sandbox_defconfig                         |   1 +
>  doc/usage/cmd/wget.rst                            |  95 +++++++-
>  include/net-common.h                              |  14 +-
>  include/stream_sink.h                             |  84 +++++++
>  lib/Kconfig                                       |   8 +
>  lib/Makefile                                      |   1 +
>  lib/lwip/lwip/src/apps/http/http_client.c         |  68 ++++--
>  lib/lwip/lwip/src/include/lwip/apps/http_client.h |  14 +-
>  lib/stream_sink.c                                 | 268 ++++++++++++++++++++++
>  net/lwip/wget.c                                   | 177 +++++++++++---
>  test/dm/lwip.c                                    |   2 +-
>  test/lib/Makefile                                 |   3 +
>  test/lib/stream_sink.c                            | 204 ++++++++++++++++
>  16 files changed, 1028 insertions(+), 51 deletions(-)
> ---
> base-commit: e578056c766d653270b14557c2a9d8daec414c17
> change-id: 20261101-b4-wget-blk-r4-833f8a3d344e
>
> Best regards,

Applied to u-boot-net branch for-next [1] with local modifications, thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/8] net: lwip: move HTTPC_CONTENT_LEN_INVALID to http_client.h
      commit: 2e661ac79c8b4acb79ed3fcb6c488e4028c5385b

[2/8] net: lwip: wget: accept a reply without Content-Length in the size check
      commit: 32c309fc24c01beae8e41699c08626c7dd71dd2e

[3/8] net: lwip: wget: count the download in 64 bits
      commit: 10bf131f4329dbc7aa1d1c63439ea03aa55fb44e

[4/8] net: lwip: count the HTTP content length in 64 bits
      commit: 854529c64c0289fb5d06815ebdbf8e49675f2ec5

[5/8] net: lwip: find Content-Length whatever its case
      commit: 3dcfb6abf5c106852a0ee47afa348cc9b89cb468

[6/8] net: lwip: wget: hand the payload to an optional sink
      commit: 5b4a3df4119f7891444cd94841a80b5f02a3fdec

[7/8] lib: add a stream sink for block devices
      commit: c5340c6e3c28d57dfc079c6768028530707bbfa4

[8/8] cmd: lwip: wget: write the download to a block device
      commit: 8aae0c6383a79533b790c25b7a8b0901da6ebd4e
      Note: Applied with local modifications.
      [jf: fix trivial conflict]
      [jf: make WGET_STREAM default-enabled, guard streaming-only code and
      disable it on rcar3_salvator-x to meet the image size limit]

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
