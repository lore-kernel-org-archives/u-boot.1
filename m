Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521AD606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hRD4Wj+i;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hRoJk/6w;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PStNgRWp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25E6780BF5;
	Tue,  8 Dec 2026 09:39:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vcboTkUNyEFJ; Tue,  8 Dec 2026 09:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6512780D13
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796722780;
	b=KEPscH90HUsHaBaPQZ72YtSkPGxcUj21815dZNEycmoy27i/PRx7l9ffV8b8EzfG4LEx
	 hckyc+vwAyaqjQOLUdTWyxYLICXyfZyTMJ8HB+lP/1LV3fx6mbuZVwMwz/ks2MgaXnLHz
	 WEdp+PTwCW6PXQPoOPSgkV1ocSY41ChAE+Ws/ZuRqweJkN5h3+/ORYh9Qx0pXizOzBc7J
	 1QQb08o/w2gPBz3EFXuA1a+zFbRf0Cnu6lsX4HrZnKJg7TC0MAEjjq+Cv365oUSf8buF9
	 xD4isqS7Sziy8FwPzUgCcvuCIqKAxXfZuQrBgAIk8D+MgKkWkbnkcTiFTTjAeAaTS6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722780;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:CC:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=93kXizyHsKTD3qxa+c217pwBPYVuZ3Wd+rqqAQO5EwE=;
	b=MXOkFv3LORSJpKsAMT/4NfNibyW0A7gWaPLG4qNG+HHXfA/yf8zjcCP6N9niKq3qOAJk
	 dj8gaZwW1r0uMT/DVmi0k6K6ZdxFRxKDh+umQfLeH2cL3msntxdHk9GoRO77DRm2zgLhw
	 A7O2gD4DP7pYRUvs+brk/Vl+M3t9DgZi+Bw57M2jIohJ0fDh1lsjkjp+x64glJuYzHl4Q
	 JhjeRSyUGppGZSoAeZMBTwBi6w/W/XnPWDTqrbIqHUmKQtELvtauFX/JxuADvA0VamqdZ
	 8LinDr9E6ndQdSL93k67acUi1tpfh9Ws+eLvJVYSpBcGI66lQ7AcxFw9LyNntVgYTRw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796722780;
	bh=93kXizyHsKTD3qxa+c217pwBPYVuZ3Wd+rqqAQO5EwE=;
	h=Date:CC:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hRD4Wj+iE5YPerM+RzZSdT/rdM1YpJG91qKe0GPXm9vvClc809rZy2ymLRQIX4whs
	 Lw9Xx76QFIsfbE5v6Emj0GLf8Le36uOP3aKuuRSUaOQAb2XUkz75fbJLaLWQiRHaHU
	 414SP6s1Qt4E9J3I9+Grl6nM604FUryj/HTJdVT/Y10vUlqPIbV2Fen2T77C7k8Jvn
	 i+jnZwq/lgdtyvsEsdro2+dEO4OOZ6dH1oI3UBLmAz9Vb+WPB7KBY3BeGzJWzXXYF2
	 lB61Q7YZg0mb9642Xa40P0y8XSXz4NnfCxN2+HlNderhS+kt1VlmV319bpyQ/H44Te
	 djgd3WsLcs1gQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6512780D13;
	Tue,  8 Dec 2026 09:39:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1ABCA2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:39:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0C2C0400CB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:39:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-lbCotmLo97 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:39:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 42E75400B4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=hRoJk/6w; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=PStNgRWp
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 42E75400B4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:39:38 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8728tC604513;
 Tue, 8 Dec 2026 03:39:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=93kXizyHsKTD3qxa+c217pwBPYVuZ3Wd+rqqAQO5E
 wE=; b=hRoJk/6w/v/KTOguwL6eGsR7JL3qpU464zhMRbEE93OYZHgase9ywqOXW
 QtPcXiC25WOY0jaAVf2+YR7eVHqhAaSbMMvAZgOSMVbS1WX6b1dI5lj6KJ9CTlKm
 GrVtfWeGxmlja2XIwlwgJbYWDzuVeCWv86cDMOZHsyMEkh63iPqDBK6mU1VVpFwg
 9deixJII5IxeGprqoG5oTI6C3InwLEoOSGdiUB5cyE4xAkm5re2a7KpEIuTEFvos
 9fNNGKvhR0SJKytcSjjEixnhNECP4yNnIqZ9KjFwocBXkRnGOGoHB85+NgukaqO1
 ZSyav+FyNHIx2fztC5x2hZ9lDtcHQ==
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11012046.outbound.protection.outlook.com [52.101.43.46])
 by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw9x2j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 03:39:35 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=93kXizyHsKTD3qxa+c217pwBPYVuZ3Wd+rqqAQO5EwE=;
 b=PStNgRWp1C2q4xsLtUK2OtmIdBK6xGlClpNAQe8CBdD7buD/Ow4ZIXkG6cvhrMSvC+acmp+T0cTP+tjpIpCLo3O8YADAgThlm2kHHDiF3yS7V0jEVlZ/hw68YFEezhd+ZXzRbGPhhjdG4T7Rr7ZqJ5sMhMHRCs9KhsWA8wqduSI=
Received: from BY3PR03CA0019.namprd03.prod.outlook.com (2603:10b6:a03:39a::24)
 by MW4PR10MB6485.namprd10.prod.outlook.com (2603:10b6:303:221::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 8 Dec
 2026 09:39:33 +0000
Received: from PH5PEPF0000002A.namprd04.prod.outlook.com
 (2603:10b6:a03:39a:cafe::7a) by BY3PR03CA0019.outlook.office365.com
 (2603:10b6:a03:39a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 8
 Dec 2026 09:39:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH5PEPF0000002A.mail.protection.outlook.com (10.167.243.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:39:32 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:38:44 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:38:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 03:38:43 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B89cdR64155107;
 Tue, 8 Dec 2026 03:38:40 -0600
Message-ID: <89bd34c6-9d17-4714-9bab-039212ba9978@ti.com>
Date: Tue, 8 Dec 2026 15:08:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH v3 3/4] configs: am64x_evm_a53_defconfig: Enable configs
 for PCIe boot
To: Aksh Garg <a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
 <20261208084954.1043485-4-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261208084954.1043485-4-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002A:EE_|MW4PR10MB6485:EE_
X-MS-Office365-Filtering-Correlation-Id: f74c24dc-f7bc-44fe-50d6-08df550f29cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|4143699003|18002099003|22082099003|261009223027099003|261022105027099003|261102123227099003|10067099003|261026121527099003|56012099006|261026140227099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: cLYhJ4HSjw3HtqX0/yOAO9kx7cVaKx6Ro8XsrWoeTIs/2tTZufbwN6ex32XmNT+FkeWJHWp8f2y/z4NB+OZ+GsydQhU9PUzkJfKZy7YjNGarRpdR2GpGN7B0SsPy92wBUmJ5sMfJfFCz793PZUqGWlbcSYPzomOAB9k+k80oDOyKuEe7WR9g3SpfejzL+9ESNeJWO/99jOtGUFBF+N+Pu9amOSUJ2G6QTbPdGyxWYFXHBeLzVvqgbpO1DnmAW6rues1cpURexlQHtOh2BL357qEtmLUVAt/kKGHbAOvrH3d8zlpCPHpgOQFYgQxALL3eHOceEwmGEctanrR6MTciXXLU/6ZfxVK9PbtfSUfl0cFxY4ZhRk5dfYgNI92t5sjqJipPjFEuBbCI8gBn/Og6e0dvwOztAmrLtHB4QHgNLJbZhPVGbFg3VIjqY20mrsXZcvL0cAPl+9m4J9to7WxMCbLkJO8oKG1vpe8/amvcb/wzXtmu6Rww00ef6Ehx0TS9R2rnYlO7MpjEIKeVdupFB7fIjkhhmQ0F2UR0ulmWlvkYOj6HY0MPDLssuUQkBKpr20UK0BnQ5Zlm8SDjcvcKPtc0ywqesPMteVze2p2jDBfkw9jC7dfiAYHVNkPu83UqTRXj5q8ho6BTY0IPMcGPi4qKKrGyYcJ2XFrNvLs/twk7eT1zmEHNnXdfrSmyjbNT
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1YCYKnuX2VbNKbTfjV56G/dIzTELbxIne0nysJb9c/87Ba0DH3dieKSnp4qatsHiVlEPE7xlZW7xdM4zW5TMbzAQQe7O/Td+lAFTaDteul3thi9iokZb7UdRGj1eHxKjfWeldugi9YVoGIBfy+d+BTcP7tU/6wYC8LjtwsyM1it/pNVjBru9XQPxzB8PNxH2rSFyMNWBCQR2SU/0AwFvtePwXWnTO0THpiZNJ0mOsd2QyqwCTBS147+JS35AE91Tpb8GyofBFhSAMLUac1jmnBKnQHDFR8uVUnjr5pLgAGes0HlI9qRyyDqmkkQ4KM0ClYhcNlri9CQDm9VnKLBif0PTT6nIp4q5Inwb++tEa7qeQj02frc/4Shq7UwA87OXv9SSsLeFD7bxk8T+TuvxiewPJRP1UepSxNCdLVNYcF5/z0HJC2ubkF7W9sw3gAvA
X-Exchange-RoutingPolicyChecked: HPYiY/fzc4I1OmXM3SewXMVqHIOTZa4OD3X3PwZkDQy0uJidHnfRORMpx80xUEUV+alVy5HuuM2vuZZjfeJHlI1Z5omIfN+De3WhVj5fskL59KuJjvXoq0sXcMAreNnqVD9IIJfQjE+YMDXO1vFdd20ZloghMMMZP/svjKBRP5COGR3quHTRBWAvecMGNxkiG/yye6WPCoXh9a5a3hMjO4aGTXQe8WDdGEwHhnmA3bR78kdrRhw/z/i3urn6D7I3/xfm1pxhT6v5LGcoF8aDYTicmb+HbNF449eirxEuqclJSqucJibloaVf8qPPcJ79/T7bRQLkv1hddTWF555HzQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:39:32.2815 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f74c24dc-f7bc-44fe-50d6-08df550f29cf
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6485
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX4X8rJGblIfBi
 li1TfVH/iIeKZsex++cmXmrd+PJBCm47yz6uaZDB4kCVnp9cAbQho0z9Kfcgh+uW0RyWHS4W+pC
 Us35NTUBOPfuVAzIxe+cxGNu7gexpYY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX2DcMtLYFJsuq
 B54VeJBjCdCteqGi9S0xEQ1NbZ4GZZvlqu+0VRckZOKgx7cgKqPfRMWJTlAInDrLVf8NIe54yC2
 hpBT8xR/2EZXjFl3t+xHUE5aC1ZDUr4iOJAeWg7BmTCSP4WN/6uSiXx4rihVh4p83yFCpdobAxs
 OjdtFJycexid/f4E0PjRznXsa+lDZegb1rlMjohQJE9EMyLvDrlOWyGYqKqTvQPA5VIvrshNZQ+
 15fSwiz42eXPExNW9NskTlL+Q+lm6Smpx8h8n7bPDg4KC4izRpV+B74pLL9AFvSW+1/09xNfixm
 IESMK1+7wX7K739qd3bN9n5BGvhe9270agV+y1mVaVYxgOdUCeshQBzISmFQpyCKKyDfEHDyGwr
 jtlsHjzOlf/g7BJSjtaM3lJmQw9Vu91WzL1h5gn7At9JyLn88d3B6WhIvb2DJFSvb37atF1QByP
 fJBBsT+7GID0+F13OHg==
X-Proofpoint-ORIG-GUID: gXy4PKojEbGQ-YXy4E9EL3G5OgrGb4q_
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b17d057 cx=c_pps
 a=2EcEh/UKxA6NVIT+L3iE4w==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=cUmCTkgYvRyi2aO5Y68A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: gXy4PKojEbGQ-YXy4E9EL3G5OgrGb4q_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080031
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 2:19 PM, Aksh Garg wrote:
> From: Hrushikesh Salunke <h-salunke@ti.com>
> 
> TI's AM64x SoC has a single instance of PCIe Controller namely PCIe0
> and it supports PCIe boot. Enable config options for PCIe boot.
> 
> Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   configs/am64x_evm_a53_defconfig | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
> index 05664fc595ab..1ae26ead54d2 100644
> --- a/configs/am64x_evm_a53_defconfig
> +++ b/configs/am64x_evm_a53_defconfig
> @@ -55,9 +55,16 @@ CONFIG_SPL_DM_MAILBOX=y
>   CONFIG_SPL_DM_SPI_FLASH=y
>   CONFIG_SPL_NET=y
>   CONFIG_SPL_NET_VCI_STRING="AM64X U-Boot A53 SPL"
> +CONFIG_SPL_PCI_ENDPOINT=y
>   CONFIG_SPL_POWER_DOMAIN=y
>   CONFIG_SPL_RAM_SUPPORT=y
>   CONFIG_SPL_RAM_DEVICE=y
> +CONFIG_SPL_PCI_DFU=y
> +CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x81000000
> +CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
> +CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
> +CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
> +CONFIG_SPL_PCI_DFU_BOOT_PHASE="tispl.bin"
>   # CONFIG_SPL_SPI_FLASH_TINY is not set
>   CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
>   CONFIG_SPL_SPI_LOAD=y

