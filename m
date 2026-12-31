Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A07606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OvxlJNas;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RUT0NDHw;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PTqe3fgG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D141460726;
	Thu, 31 Dec 2026 13:49:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4V3jG4x0hnh; Thu, 31 Dec 2026 13:49:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 19F6460743
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724995;
	b=gK81rC0CuT9HRuG6n6eMd2IkaFakCdw+0TrtBQ8oRlm7SihnJn3KaEy0jhm1g6+NDcqG
	 gT1l6AJIeljP6OY5dvx8DEFNkmkCiZCzaBgjI2EQ68EsFIciPqoXHzXrOINrfY+tV6aZc
	 b+8Sh6gDGaN4s5ndkCzQ5wux9rmipTmZQz8FrSQMMmBjYCJzQJ0NMvoHHzILEbxJorFWA
	 c/4pNOjUmFtsbnjHPu3bDbIL4RY1WSYAKeGqQ0AihbGSzzJqQKIC2yLB+GvUEdDJhPFbL
	 mHw6JPAIYJfjIKsLZq8NRX8CSGeUyPPglkczBzdW6Jg5N66t2k6ppBdzBcYLKi7CEdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yNNMRpoSddU+IYKfK94HXFStTD0LljIRj3Kb+df8cSI=;
	b=OsINoY5ID6BcNC5UDYFIVBreIunZ+9RqGiuDI4AF68tnFOiIEsPScFsl83Awc7vdHCQD
	 sHk5pHRdhw8nP8DAjrEWEikU3HBxPGnVQvFM7foSAXZt1F3I9tA6D5ReXE/MCWEuCbdS1
	 uTWCWV/YV+Xjx9U3SUIssB6AlMKq+e41inDSHr9TI0dz63HHhh/WsIaLeWBRSG5kVs8bI
	 swAtvhceQzpGYWRmbABZ7XCXuVPM5SGb6+DxKHE5h9QGqwyhxjcQIdhI7KX++Zr336QUL
	 E/2N8+eJjvNUAfeePCWVIvM9Lkp7d2M2mMeo+fypINJX7V2DJ6HHwFkywWJs0a8ooLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798724995;
	bh=yNNMRpoSddU+IYKfK94HXFStTD0LljIRj3Kb+df8cSI=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OvxlJNasvqf8p0hChRX+oZdq1DSgmM305AZsHGujyPpO5WMjbRifd4yU/+2QxpVFJ
	 kBvltjYNy9rdQh8dPTqADtxUaJD0Zw2WBm6JDIBx8d7xsVsSQ8FwqSvRdsFc3jXAj/
	 fyzZEbLyLW6mmaLLHzBjaZB0m638jtpu+YcRw/74C6XcdTDjvZtFuBZNLsH7qDLwNY
	 i01TiZefEDOG52u1h5VNuupxZqVCQP0ff92wS1iytu9fUp9zk6YisSahgmaW3Tec5m
	 sxpswvGPYXnpdhbMIdfhx7nG/nqBtlsT4CIeYVItLNOY5qwqSktIHRqRF03rLxUu9I
	 xwhXOidTo/54g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19F6460743;
	Thu, 31 Dec 2026 13:49:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C35DED7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:31:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9895808AE
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:31:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ioHIN-N67DIb for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 10:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 99356805F7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=danishanwar@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RUT0NDHw; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=PTqe3fgG
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 99356805F7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:31:00 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV78Gd31518911; Thu, 31 Dec 2026 04:30:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=yNNMRpoSddU+IYKfK94HXFStTD0LljIRj3Kb+df8c
 SI=; b=RUT0NDHwJm38bwz6xOzdSVBnklZ5zHVILJJOViFPNcQU7NhkeNMpZvQmE
 LmOTx90D2lv1Srm7naOfPySlEOzF//yTVlcFR2cfcahEj1pehhfzlkgk6kZY6IkK
 IUYkwGQk05YBEnOL/deVYuQl8BHs23NrHads10bOKzuG0NgO6GEVP1agz+jUdNrF
 JWfNgQrN79vSHZYFrB6aEVy1sXhvV2o1/ejspocZV9o6WZCV4SxvedO4TcBI32Ya
 diLlO+EDd/fOmA6emQLIkLhTB0vkdBE7CzNqIxnhwxG3iuZFP+QXvYIAw7skhHFS
 GmSJruldNZMHcXRMYkPImPRjtedVQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013037.outbound.protection.outlook.com
 [40.107.201.37])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jwhkc0sx3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 04:30:58 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yNNMRpoSddU+IYKfK94HXFStTD0LljIRj3Kb+df8cSI=;
 b=PTqe3fgGZHatKeR2I0tKAtGBBDjyHtWZa5v8fSJH+56MZoVfdWaeM+oqWe3hQyY2nbMWki8gZ8vP9Gi6ZqvSyTMKtqUwThjVnNQozOz6ynHDciz4Hb1zuY55DNn18zhX93KNvUOQnxNRTTOKL27qe2zxahWldWhqndR5Pe2L+SU=
Received: from MN2PR15CA0050.namprd15.prod.outlook.com (2603:10b6:208:237::19)
 by DS7PR10MB7129.namprd10.prod.outlook.com (2603:10b6:8:e6::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 10:30:54 +0000
Received: from BL6PEPF0006C3E1.namprd02.prod.outlook.com
 (2603:10b6:208:237:cafe::61) by MN2PR15CA0050.outlook.office365.com
 (2603:10b6:208:237::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 10:30:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BL6PEPF0006C3E1.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 10:30:52 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 04:30:13 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 04:30:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 31 Dec 2026 04:30:13 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BVAUDBs3329962;
 Thu, 31 Dec 2026 04:30:13 -0600
Received: from localhost (danish-tpc.dhcp.ti.com [10.24.73.69])
 by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BVAUBP5017738;
 Thu, 31 Dec 2026 04:30:12 -0600
From: MD Danish Anwar <danishanwar@ti.com>
To: Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Vaishnav Achath <vaishnav.a@ti.com>, "Jayesh
 Choudhary" <j-choudhary@ti.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 "MD Danish Anwar" <danishanwar@ti.com>, Bryan Brattlof <bb@ti.com>
CC: <u-boot@lists.u-boot-project.org>, <n-francis@ti.com>
Subject: [PATCH 2/2] arm: k3: j722s: Add J722S_EVM_USB_MSC to use USB0 as host
 in U-Boot
Date: Thu, 31 Dec 2026 16:00:04 +0530
Message-ID: <20261231103004.1001610-3-danishanwar@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231103004.1001610-1-danishanwar@ti.com>
References: <20261231103004.1001610-1-danishanwar@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E1:EE_|DS7PR10MB7129:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a8f17c0-5901-4a5c-82e8-08df6729254c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: nq4NQc35tITodtHPQ8urzhZnHlq3QnIdpTPRy0qmrsJX9mWqPdFgiRuvHM9et024YPhLYSwjW74L8qD/w7DKkMR69FX9J+n7xrPyciqREqKHzTNxVY5ERkAl1Hi1i9IT3V+g2HMkU5YAMtktXUvY4NSadKg2Ay0uHeOX+vM69gHn/DMDV5FMfXbheTZezoobuIMmSUzvpMWuzd4FOrFErHkywdq1QTSUsM8Z9WMj2bjSK4JOooWTIG97QCxToI4uot1fxfDzzdyuQ/NwOSpUosA3QF5todR41zSXd5SdHCajaeAqytwxbCdE48NuDNMtScLIGgpnbGhwUce9ca1ncQODa2cZEViMR3/yYCwQVhNOcDY0GET10GZpUm75GwE2swPPBuLJY0MuNaFhnffhn5QrPYS8bpDWD4F/uniMItrq1OTSKIUv4fgmU3ld3F6KjwtvLp2XC6DGFvvc7fiaDdkkviGiMr0JHkT7CDElPPYMBBoZ7MHbH2qt+CFPvIevBhNFg7qbcYja/3+fI4EHU5ZnUUZEF6KZkkqsCTUdBsHt6LMP8bi9R/cyVDeA5ODxeTWkXXwk8fplTylvD1jXn2SwXlGKuAqGcnKiUSN0yPx7fKvQrDtYwyGjltr0Uh/sWo4zkmKWik61DNl6n3z+Iqd+qq/IVLSqUnkFy2nMTBnN+7edtIuURgBy+I6pMOMvPVTGTnhjAOg5gNJmVV1jWg==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IY3xeN7hMJZGZTgrjFGlrpRR4NfDoZ4fhlc4GBypfwOWwzyi5Q70X3m3lIJMKVUb55RDedhmXIr+WDKbZEKNjz1e1UWsAuIKkZA8XjGYF9ZrcUZC6L4TfAgPIoU2smFaXM6G9jict7AHlruLrsZU8vpYOpEmtztpxkfmGY7MUyMb7F+Z/3pE9YsgBREUUU9H4/yWZOEpvohAypuIoF6Qr00sGJQIqpWEk1DchWszBubRamf0+slgP9C36O7INNFqEi7gI6QjuVepaD+LVL9coG4ExVgBpFKC6wn+kU2hhydGswVySUu+GkgqL2eZW3eeHJnoU3TuZvnZC3pOgIme55navZeDTRRtQna4/GxoIZvd4qw1QswlN5Q84+CwENkhswwBN5fZ6ifUbBoHdxp9I7V/0eeAkqAeNanoWdvoxZhIL/Cee2gJdLOeB6n40jC6
X-Exchange-RoutingPolicyChecked: ZQD0+qqcCcDLIZAH6VpyKIVDNYtM3Ad1W4I8vIOcRVS4cp4dJzN1c34JMpVl0UewWG4CZjpVp/iv82FFu7dSjIFoN9W+2qjZRF19wHvCB6YL/JsA452pUQGP7m36QBpOpbyX8YPc1cyuWSE2zeLyaDShLS9nYPaYfKWH5HQ05TsIEvz38+i0xmj0UkKz8swPvPGO93kTcyUUihV/fGvgK85nDYZZjKTrP+VasTps+R9Re1368QuZmakfgpGZKe0sQ9a/fcoeeal225Mi08YEMax8aKgZvBP9oWqu9Hu8B72usDJkX8P54rh0WRDtx0ADeN/d0ZvHGThUx4yzoTqBEA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 10:30:52.5828 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a8f17c0-5901-4a5c-82e8-08df6729254c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7129
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX5GrU+/QKTUlM
 1mwIZKr3vjrKWv4ERp9LazgDLkU9gOLctz1DiAg2sfr72K+Wt7w5+uL2gfHYUzGfrARUXVdHF0X
 W2OJczgLa5fTPeI0KU9Rz54exWLF7vc=
X-Proofpoint-GUID: UpVjl_VhYKOLQq-T7ij3coObsu_73Z8m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX/0elrpoazYum
 Bbktc+6oz5TnwjwpbeM3dAX6yiMEkL9w24cU22IgxtShB5WWuPBvx1lJQmq7jmGdT89KQVbfc5K
 gzUYGJevr0xSYiGugq/3Ul6unoMmaXsxgdfNYiD3idzDhkYhWuYf/dkS/dwmo1WQbehc+WuINno
 7cemEYZDhbdkr7jMPYsyXW+12kK2FNiQ1X/G/MxkXH5FuiGj9fMNgRLqFCTd/SGPxL3p+5dYiK2
 xIbe8+PcM6qhHhFauqCayW+Q9OkXDfeO5lP1uWgRFlgx/s5q3c81w/CLS3SeDxMKGUL30QBjJLK
 ZwDUwnlwvvwSvIr4dNupzsWJBfhFijZTmvcUu0RoGwiTA9vDbg+fxmwSQOyciOW5Fjn6c/10ttn
 xu2oMfuqCLMDwbOf1UKFoIzy/8PIHBhd+aFv3wfLz7ER0SWchkgTyvheVNIDEmbmzLY7IffiShb
 /iCLVaDQxcEwdTEE+6w==
X-Authority-Analysis: v=2.4 cv=B84sQ+tM c=1 sm=1 tr=0 ts=6b362ee2 cx=c_pps
 a=ypQUhvKNp2hcSTodc3zn+Q==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=3WJSs05KMBLHQb1VRZEA:9
X-Proofpoint-ORIG-GUID: UpVjl_VhYKOLQq-T7ij3coObsu_73Z8m
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 priorityscore=1501 spamscore=0 clxscore=1011
 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041
X-Mailman-Approved-At: Thu, 31 Dec 2026 13:49:48 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a Kconfig option that switches the J722S EVM U-Boot device tree
usb0 (usb@31000000) to dr_mode = "host", so a USB mass storage device
(e.g. a pen drive) can be read from U-Boot. The option also configures
the USB0_DRVVBUS pin and selects the required USB host, storage and FAT
support. Default builds keep the base DT mode.

Add j722s_evm_a53_usbmsc_defconfig, which includes the base J722S EVM
A53 defconfig and enables the option.

Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
---
 arch/arm/dts/k3-j722s-evm-u-boot.dtsi  | 19 +++++++++++++++++++
 arch/arm/mach-k3/j722s/Kconfig         | 15 +++++++++++++++
 configs/j722s_evm_a53_usbmsc_defconfig |  3 +++
 3 files changed, 37 insertions(+)
 create mode 100644 configs/j722s_evm_a53_usbmsc_defconfig

diff --git a/arch/arm/dts/k3-j722s-evm-u-boot.dtsi b/arch/arm/dts/k3-j722s-evm-u-boot.dtsi
index 6ae76beea3e..df8e44e8dd2 100644
--- a/arch/arm/dts/k3-j722s-evm-u-boot.dtsi
+++ b/arch/arm/dts/k3-j722s-evm-u-boot.dtsi
@@ -20,3 +20,22 @@
 &main_bcdma {
 	bootph-pre-ram;
 };
+
+#if defined(CONFIG_J722S_EVM_USB_MSC)
+&main_pmx0 {
+	main_usb0_pins_default: main-usb0-default-pins {
+		pinctrl-single,pins = <
+			J722S_IOPAD(0x0254, PIN_INPUT, 0) /* (E25) USB0_DRVVBUS */
+		>;
+	};
+};
+
+&usbss0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&main_usb0_pins_default>;
+};
+
+&usb0 {
+	dr_mode = "host";
+};
+#endif
diff --git a/arch/arm/mach-k3/j722s/Kconfig b/arch/arm/mach-k3/j722s/Kconfig
index fe76d77e58a..69ea3d57eb5 100644
--- a/arch/arm/mach-k3/j722s/Kconfig
+++ b/arch/arm/mach-k3/j722s/Kconfig
@@ -48,4 +48,19 @@ endchoice
 source "board/ti/j722s/Kconfig"
 source "board/beagle/beagley-ai/Kconfig"
 
+config J722S_EVM_USB_MSC
+	bool "Use USB0 as host for mass storage in U-Boot"
+	depends on TARGET_J722S_A53_EVM
+	select USB
+	select USB_HOST
+	select CMD_USB
+	select USB_STORAGE
+	select CMD_FAT
+	select FS_FAT
+	help
+	  Switch the J722S EVM USB0 controller to host mode in U-Boot so
+	  that a USB mass storage device (e.g. a pen drive) can be read,
+	  for example to load boot images from it. The default DT keeps
+	  USB0 in the base DT mode.
+
 endif
diff --git a/configs/j722s_evm_a53_usbmsc_defconfig b/configs/j722s_evm_a53_usbmsc_defconfig
new file mode 100644
index 00000000000..fbe8f2022df
--- /dev/null
+++ b/configs/j722s_evm_a53_usbmsc_defconfig
@@ -0,0 +1,3 @@
+#include <configs/j722s_evm_a53_defconfig>
+
+CONFIG_J722S_EVM_USB_MSC=y
-- 
2.34.1

