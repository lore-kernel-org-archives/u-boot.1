Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F10606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 13:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jd88q6FR;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=nvQJ59sY;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gHFw3NFJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6203B80DA7;
	Tue,  8 Dec 2026 13:14:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ByVxozqUsiFs; Tue,  8 Dec 2026 13:14:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A636780D7C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796735698;
	b=osRqsUnCaCIHuUu1P0DfUgVl8EEfE1lJ4CGCHY8fUn0QInRJ/b8doqLeDMgSQF3g38iz
	 tlRwhx+XJ3A7DwHXE5k63Gfhxc5+YfmlDv7YAcLztNkSbTWPHcZEFtm81MJUxOwQU7SLN
	 4Tjg413QnEyrFzKOQXDnRQITVOOWHR4CP2WThSjzdBAAmrV/zS9e3CwZy3WZMnnQNtTtQ
	 riFuk9Gx4XQND8nli/xzD5kKUoEp70mWGiYYOlpkGRynCO+beU8zdMXWXw4KqlgPYs9Dy
	 6HRJPonvvmBBMt2urhNaPsunoqEMsCrNedSeH96T5ptLUwYHyK/0AnYjrjWXDvkdwKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796735698;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=h1GySRRs7BDC6wAzVnxHmYMcKlH+zubY6bxBrcwrx1w=;
	b=CGhpRUZvpUtsokQ57jXyWaJDuSbtFocYnWT5tsC6dZfZwCvCZEkX4FBZbEN4aluDxr0O
	 rgngcgxaX+/rHYyfyPD+gtWuLflRa21e8VOdrqrfXd8WYc7HXXp4aZg/1l1Boq/rTJV4I
	 9VIt2bEYYjC47hDcCnMaGkclKXvzRjeH+b4ra7Ary0MNt9Er/70tChuQyXF6gBVxemEeA
	 L7JrsexcFgV9VUs9RCjcd0KUmsHcbTUeqhOwpoidO+nCczt+fBBo6IY4BW8JG7CRjGkVw
	 WIhCr1CzhUFEC+4WeEByOD7pvFWqvOX/klN0eO9CBUWhveMyKHakKYMJXhsrrXGELlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796735698;
	bh=h1GySRRs7BDC6wAzVnxHmYMcKlH+zubY6bxBrcwrx1w=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jd88q6FR5qnL5gCqT9MisVRlt+MkUhhjH098ka6StFMGDq2+02nAwD8G62iyTvar7
	 S+mqqVYl87/JkLXc6NlqSVq148tda4T0rzTzfZ/Voqr1GTqLvNYt1NjCPypVlaBmrm
	 oH2u5Ik29t/q/3xj+h4IkvKwkyN1FK3M/Y3AcL69O45V6QAvjoTIJBWUSpIxTctrCu
	 eiwvJmn+9TaK3vWGfjzM/uMHnAmiQIu4uSHLncjyk61QxDJVwkzBywZDzK6VcOEI3f
	 a1p7sJ+TBYDps2edXTgwdWGWO5wSQqZ7YSFXr8nQEqb9oNAuZAz50wb9enBwpwZjIv
	 h1EQMpk+Px54Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A636780D7C;
	Tue,  8 Dec 2026 13:14:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 72B011BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:14:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 70455400C7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:14:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0e3c2IlxOdu for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 13:14:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6059400AD
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=nvQJ59sY; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=gHFw3NFJ
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6059400AD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:14:55 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8CQpbV2364811; Tue, 8 Dec 2026 07:14:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=h1GySRRs7BDC6wAzVnxHmYMcKlH+zubY6bxBrcwrx
 1w=; b=nvQJ59sYf62KYHALgBUUj8HRF9GBE5My4CEpLFmlcpyMEbRt0w/gOZpV+
 +UDk/vHX5XEA2wKeEQaiNG9u6vO6Lg2bv8HsQAjdFU0NeVZ0LBKw4PBahn3tZluk
 e03faOg9veagFFooioU6ML38AR0XR4POULxHQfGEup8REZcnRLGqzMpUvXg2lpuI
 nDRszBrs9voGeFOfbuZoTNiIHprU1emJ0XgMOY878QC0ukoy7Lr1ScXNCo+TiBhX
 4rtw5ZEFccOr0YZ0V1j2QSANJW8bs75Cz4j+/CoWfsxQacufSKmZ9yhkxUJkwDby
 BBnYKCKp2iZat3EC81nZpbG+3F1Hg==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010050.outbound.protection.outlook.com [52.101.85.50])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gparby-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:14:53 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1GySRRs7BDC6wAzVnxHmYMcKlH+zubY6bxBrcwrx1w=;
 b=gHFw3NFJNtIXztPR2sWgENX0Wue39wodXUynS6AnhkilxTPnivLag79JqU/9QD6vcloCauR3PIEIK6ZYJFcBJ+R8qAf3CFT3U0WaCgNKnPkSml3ub4/EWWt9MPb/lvfJn9zrkNr0SRALvNLSvH09o0CBu9kRRjHZ/TXg/5H6IaA=
Received: from CH2PR04CA0030.namprd04.prod.outlook.com (2603:10b6:610:52::40)
 by DS4PR10MB997621.namprd10.prod.outlook.com (2603:10b6:8:31c::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:14:50 +0000
Received: from CH2PEPF000166C8.namprd04.prod.outlook.com
 (2603:10b6:610:52:cafe::9e) by CH2PR04CA0030.outlook.office365.com
 (2603:10b6:610:52::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:14:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C8.mail.protection.outlook.com (10.167.244.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:14:49 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:28 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:28 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 07:14:28 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8DEBmp1181648;
 Tue, 8 Dec 2026 07:14:24 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v4 3/4] configs: am64x_evm_a53_defconfig: Enable configs for
 PCIe boot
Date: Tue, 8 Dec 2026 18:44:09 +0530
Message-ID: <20261208131410.1155086-4-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208131410.1155086-1-a-garg7@ti.com>
References: <20261208131410.1155086-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C8:EE_|DS4PR10MB997621:EE_
X-MS-Office365-Filtering-Correlation-Id: 092f9395-9f4a-4533-24be-08df552d3d2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|261009223027099003|261021121427099003|261102123227099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: FuXllDcdexbnRbY7gFtw7DNROC9RtuziCP6/YeuU8BG+4eOQW+qIrQELvChNtcv1kTbLYqpa4PIXDRVS3r94iMF5EgUngjSemOCgJ+pDNg8cYBXH/cM2qxGlGfVfWpuXjPovAMdMOKYF3v6VeZLBIAqB2+fzicsHAPFVz2JLUg/cGhjABkjqaw44NNL+8KxnkWsdUJzmMXBUNKdqGdqK3+moehkMoreqf2Ks6usIa7Cr0oNxdgYicEvzNa/GvE7bd4CC44b4GU4wSiZE24rk61BPCXq3ULWFYVnn3K3wnKI6ErWd+A31AaxabqQxKdFLuYaCGG1Zm1TBb4rbze92/UbURNUKZjNwPdhSrNVbJphnTmcSVELJ+oeGF6GKBJaTqCo1pRj7O2nHPSajylQ49SYASxzOZNl/ntDTTMki/SQcwrE8Qe4vN82rWxBTx+fbB+QonA8VI/LyJjsUgwzXlhzs7ASnpKxfQZGttS7lI7lv6nkrSGuLA/1ds0fyNpP/FOmOdPZwCzX+/VoOChnkUYx3pZBaYAJtUod7CgyZ6BnreIV9WyYPiexK9eh2aaf0jtVPW+XMUamSiIfZ+P9amRooZuUGX/WwDV1UMRq+PVRcq5zFdmjlWcP20qUE/HKLWbYpVIG/rTsN4kTMPCEUXfORHA1YyX/C0md2LowuWkvSGYY9aAq6Wdv9PL2Arxn+
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(261009223027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: d6u2E4Eh2pj9Lk1hTtGYIK/2Iig0gKscrkYc0Gt3TyjOz5RWzEoCM2+tOF9EbyNGkhQz2mUJapmTzhJX8V1/EaC3yPkZE9cqWcMmQnCivpFov9yN22EoLas3PFSMSrx2G3MwETVPxlHqZYwT+g/BrsuT5GMSRotFW2oBg2eCV7qPH5dgTYr6HsyHmL+tUHhxAU0DB1Hqf10LkKBffZhsqyOkJjQby3bAPeeCIhRe3KVxFMuVdFOzZhVWtNOMoC+3Y38aIh+qUJVTwfvE2f5Yw77s9OBrq7+GuxDbdDn1DY3btXF6Fozt50PtxQkXT1JOGwOPKgTE+yM6GXZu+qVha1aJegXhLfedVXF1meXfYo2vdIl5Xeg2svLXX9GuXVjQIfKGR0jqmmkebpjogTRWPnZCkceTcLSyHcRpvLmmBTESx0onV+b/RDiTi6YfgD3o
X-Exchange-RoutingPolicyChecked: WZOac/+XTT6x2MLe6sL9nJH0GWNwgkiw+ARvbhzkwb9nBDTxZrBFhGmbcyq2VNlPCeaJ6vE/1GVkTZSpXYCfpk6KEHpclo+qZ4HvQEJ4uh7lRlJgjHPtvQqMeag2YHTYOF9J7v4aHIeDLKGlkNGZJ/40sEzFzTTMLyy7Xl4sr0cZrz2StaZdDNlRr/dk9IV76n6IhZ2zQkVtzjdRXd4TrV0bkCwH2+4M1OCupunBJgstj2L+UXCq3X5/6ntu24iKRIljKGSV2n5TvmIGCDsQWaX28TqrPQabhKI46vPC7WZt+u6gRKmz8X5mVXhRsSQAHN+XC8zq7K05gJJg9QcPww==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:14:49.7247 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 092f9395-9f4a-4533-24be-08df552d3d2e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR10MB997621
X-Proofpoint-ORIG-GUID: nRBdmjkicKXG1rdLRvzqqxaZsuFU5LXX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX812G9Ip7sWYx
 5GcMm4DQQ7Jjt+qG7eyY8I6CK0/gX0QqKBqAkBerktAyBA7nca3kOhCIZOJ+eys4DIN4X19Nx6s
 4xOf9JVilDJ6W0Ffmqih9ZOxARJw5MxBkH+WDaAhBpoPet37KUw/ljw8hIyqFetXKpsCU67fRyY
 SqNU+ssewtSlU92BvSuhM28ULkTcELJKRzHcdDFQ5hgrlQNIjM3wA9SYT52GJO/rrHI5ox2LZ8p
 XJf/RMJ8zkmvcYVDEqeT+dEzlPlsLwkDsMv7Nj3A/HfySCMUAKLAbChAP2qTJsMmv8ssO1c3qdC
 b+P1fNQIGyMSEkF4z7ZuM/yrXx2SoDKgtJOG02fgq82TEc4LIykGHN8RXZFg21O4ZKyW1kCHThZ
 lMZNlGdU4Sj9o+lHhJKZIvpAZBIyR5dZE2+cut0izCtak+RNTCO9+hqhLD0cJOlTpZBuXMMKhZJ
 Gx8a1LTqcEsp6gt5wWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX/se4qEOcjx8C
 ONJuI/iFO0VCIZQGMWWM3rddJ7MWdQq5nJ/EBiFA0WxVr10GVkTSq0GgE2hT51F15hE7qpmF/ud
 tIBiDOgECb4Mowp0mXxpV8WwJ6lqxRU=
X-Proofpoint-GUID: nRBdmjkicKXG1rdLRvzqqxaZsuFU5LXX
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b1802cd cx=c_pps
 a=vP1tzVmpfESUBmWdx33jDA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=4zYYgfkGMnrZr2AhOSwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hrushikesh Salunke <h-salunke@ti.com>

TI's AM64x SoC has a single instance of PCIe Controller namely PCIe0
and it supports PCIe boot. Enable config options for PCIe boot.

Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
Signed-off-by: Aksh Garg <a-garg7@ti.com>
Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>
---
 configs/am64x_evm_a53_defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
index 05664fc595ab..1ae26ead54d2 100644
--- a/configs/am64x_evm_a53_defconfig
+++ b/configs/am64x_evm_a53_defconfig
@@ -55,9 +55,16 @@ CONFIG_SPL_DM_MAILBOX=y
 CONFIG_SPL_DM_SPI_FLASH=y
 CONFIG_SPL_NET=y
 CONFIG_SPL_NET_VCI_STRING="AM64X U-Boot A53 SPL"
+CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_SUPPORT=y
 CONFIG_SPL_RAM_DEVICE=y
+CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x81000000
+CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
+CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
+CONFIG_SPL_PCI_DFU_BOOT_PHASE="tispl.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
-- 
2.34.1

