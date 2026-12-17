Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1467F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=layw4ty7;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jliohPAz;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BDAlgf/T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E6C008228F;
	Thu, 17 Dec 2026 16:39:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kwPjMOWiq0Vj; Thu, 17 Dec 2026 16:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2682682168
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797525585;
	b=tE+qJQ/IddbVKOJUWNlLANsazI9TQeU+0LsWtaMK9TrycoBLXAKg6igA/vSiG0ao0bRf
	 o6tApsGfMNkTzrXkuFKnxWrsrTE2MLgT09Fl9kYtjyDmUsEFRdO9qRU/i9IV2DBtpzukf
	 fwka2h2XsIQeYjvca65L3EQDh6ch6m/xkvwxtnNfht73kRNF7flVZwj52HVQbwKJI2ZR+
	 aI/mXcKprci+PTDBb9sD9VtzGGAY0dbsqACHdHZ7WAD34++xnYKxsxdB7a7Q2fXLNuDAy
	 spUzBgoSvTA7FQhQOJQfTASbvkUMoBIxq/EDSxrv5RuyjP47TnNG0j8Drb3x2D4biDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797525585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PlrGoruihAyvhHf1j1ADeOlk4EUSyKYHY6TVqPQ+5+g=;
	b=tVnCpAzaXUjxwu4vMq4E3XVKmTX/axQqOBO7S3KviCdLP3o81upjxPsYUfNUrFSfINc8
	 OZ+RrjFuXhMzor28RPfmCxfvKHDmXEWnpVnGx3dYPImWAKxMksq8vl/oztAxVm6Na+kJ2
	 pTpOnZf4PxePRUDVB3db1XZucQbYBKS7wNz7ji3eR+uZG8OEG9QdkGx9/8HA3V7Q7Pmht
	 qcPWdGPfOi4XfrWACi43A6Oh8LaAf1l+Xf8ojknOina5B0SdE6j/Nx0jqqapVghheptyY
	 Tk7u1CoWttMYoEXQD4AjqMx+fcfSV7fby1IV/k6yfykmxFiybXeqST5WlwhjpEpG6ew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jliohPAz;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="BDAlgf/T";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797525585;
	bh=PlrGoruihAyvhHf1j1ADeOlk4EUSyKYHY6TVqPQ+5+g=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=layw4ty7yMTutM0RwybDwVp1H67G+whWVECxaKPYxW5OlHqKR9wf76HwJJsFsY5O9
	 ZOSRUueyqqsHQCOSOXaJS3luOGHd8ixn9EGxJBp+O+PmFMhcz52qxTakHMTT6UjjgN
	 eukShaprpjnJYbadw17rir9+3v0r7bNWyBlrznpvrX+VyDEhLjEB+hux3VR8yUUEoS
	 qLOQu1N4gb7WOxOQ0B1IKuAsv/fvLpBnqcAhyOR1VpWjQzOLYAKGt6Zu14b1OtmjW1
	 JlIDjhVJ7U+Fl9SJWku4bdJLaHyQtM7T5hcjmgSBWAxxy//0s9IVFvIHRnN+/HxkDV
	 WuBOU0h3Vh2Lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2682682168;
	Thu, 17 Dec 2026 16:39:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8252BE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:39:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73E6782168
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:39:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iN095QaeeGfM for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:39:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC1C182140
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=bb@ti.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jliohPAz; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=BDAlgf/T
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EC1C182140
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:39:41 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHFAZia3249866; Thu, 17 Dec 2026 10:39:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=PlrGoruihAyvh
 Hf1j1ADeOlk4EUSyKYHY6TVqPQ+5+g=; b=jliohPAzQkWUG4lLtRwj77X4c/H6c
 lPCMDzds/Y9A9yHrfa8jlHAoib9Q4Z72iKaLdtWsVaaEqdGeM5smpIOG7hd+5QJz
 JFumx+dMLBPCEvLmqjbt+MxfGyxMeh8u1JwwykZ0uVuYcjYlHpnKsTNBBFJH80CL
 6SOtQGd02ls/aVV/jek6MX8wznBUy7wx0Si3xkIykfuK5L9jJFxQN26F1FwnKnXC
 ECtFc4TJTcenklJeL5vQFLJ8feRN62Z9gE0bl/AOAXrRjHQ139mC7ZSMmK0JGz5I
 V24G3c9Ak6U89sVvhA32GgtTW1cyxBxBYwBvUNNOOH/LMxDEpoDQk3eGQ==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012022.outbound.protection.outlook.com
 [40.107.200.22])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6htm8v0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 10:39:39 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PlrGoruihAyvhHf1j1ADeOlk4EUSyKYHY6TVqPQ+5+g=;
 b=BDAlgf/TQl3e29DLayWValn9CuHimOgTwihda0ASzpanWDKV4GH4nru6ZZknGoxsoV5b3we0vgxJjefc6EgHweYXgsEpbwMYBqwc2I6J1jNkG8zTqgNgK24oloHDeEqoWWaMmED34CtD+rSSgpN3VbQQjNYO5IdcLMbuU98cCf4=
Received: from BN9PR03CA0779.namprd03.prod.outlook.com (2603:10b6:408:13a::34)
 by PH0PR10MB5777.namprd10.prod.outlook.com (2603:10b6:510:128::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 16:39:24 +0000
Received: from BN7PEPF00000093.namprd03.prod.outlook.com
 (2603:10b6:408:13a:cafe::24) by BN9PR03CA0779.outlook.office365.com
 (2603:10b6:408:13a::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 16:39:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF00000093.mail.protection.outlook.com (10.167.245.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 16:39:11 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 10:38:12 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 10:38:12 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 10:38:12 -0600
Received: from localhost (bb.dhcp.ti.com [128.247.75.137])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHGcCKX2765659;
 Thu, 17 Dec 2026 10:38:12 -0600
From: Bryan Brattlof <bb@ti.com>
Date: Thu, 17 Dec 2026 10:38:10 -0600
Subject: [PATCH -next] firmware: scmi: guard dev_read_u32() with
 dev_has_ofnode()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-scmi-base-procotol-fix-v1-1-359df588b220@ti.com>
X-B4-Tracking: v=1; b=H4sIAPEPJGsC/yWMwQrCMBAFf6W8swtJDC36K+IhjauuaFKyqRRK/
 92oxxmYWaFchBXHbkXht6jk1MDuOsR7SDcmuTSGM663zg6k8SU0BmWaSo655iddZSF2wfcH473
 ZD2jxVLjp3/gESrxUnP9a5/HBsX6n2LYPnxp9kIEAAAA=
X-Change-ID: 20261217-scmi-base-procotol-fix-e2a469044037
To: <u-boot@lists.u-boot-project.org>
CC: Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>, Bryan Brattlof
 <bb@ti.com>
X-Mailer: b4 0.15.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000093:EE_|PH0PR10MB5777:EE_
X-MS-Office365-Filtering-Correlation-Id: eb387179-8d1d-4282-fc52-08df5c5c47b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|3023799007|18002099003|260925021911599003|260925022911599003|260925021311599003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: LE0p4Y3JqLH8tda9sp2aX7TXgV+7G0Y56lltdGU7hE0P2z5zzTOVC+XPKRXezSvo1VhxBFbWOQorwaPKpQHaDJhLQGiN3OdziTkintPUcZVHUOIvMxnYyI65LzgfuZ5ZUhKrPZS/VvqgnjOB6PxqSlqH96Ig0hVOi/ZtMqQ+nSDMQGgbh8soaA6Z193HcTSpCg/B4EyoKvcsng+lcICN6mSbEp67OSszMmPmqnTL4bXS1PcqrfStC/myBnm3uJvNJaVCBEWPkWBOP10dzEBk9c6ix14FYsNDHCtkctlvbfvwAh0KROOEcqnO37GJ+3Pc6OF8vwUUYnTuUpn1TkUR4CUySJ+WS9wrqzqybLR47+YY08t7NAzCih2RFug02Kg+Qnw+BydPYvRudN/C0oIQMpYOAspMKCk914eUH7idD/rSMMYvjNPQK3LQR+EFPNE1lfzUqcOIKvXU+YrW52hdVLr1h4bTIy4a04HvrqO3q5ZC6oCn6ysUaI1mTKr4lK98X59GT7+zuZmODQRX/PfM+oGY+clOO5dV8WzqDK2wxUIy71wfStfBpBfWoXMZoATZ2pFUWRZ4sL4YtHwu7Re6DyqFXYozXl3TRF7P64QlDKwrvz5/aN0CfI5/XJ1F8lmf5EvN7fi9Ke2wjPrmiwTZSCuw1vITR6c4s+VtTK5EekKtGLtfA2Nk4y7JQk++t9Qz7y01LC9PSSoXYjfQGpoLWA==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(3023799007)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IRfuHrphhAAr+wDSgUPbeb4l8dNog25SpRG8bLpcCwrcmmCtoDAa94TUigpijyShOsIt+TIx8B7AKn0iKVJq/+CQPARVwWBWEVEfMrjJvTeWMLleQ6JsnAjb0sG1NeCHXowAOfWyqbuGxWYonzXMmBQFBPaPAYzvRSrBJKw6xQovXiHKy35ZP7CoCBwzcUSA3TXnQgpQzRaeVP4R+DoNboUW4/EJ6B/BgdGJTHqkAoWDpNZ+IQa8fiUpT3w6qUmB5Pd7XzfMYjsf+0azYrVhWJQD0L0Idvv8rIQNejUOX05H4NQSY8zeDTP1VNH3b6Q1SEM6IXirfWKHCBnKmx52+Z3EelL5tiIdspPbCLt3EMaY2x2pWj1d0FJ2Qs86a65XRttraQqqPauSVTeYmhVfpTSFlm7gZ2aAY4Q4mpNlM2Zo49uKTLijvP5JT3/Eiaey
X-Exchange-RoutingPolicyChecked: DXuuBYim5NH26BbuYOAWDI0Mb5aFzLA/G7wCh3lFU9KZvD9qmzPSNvzDT4tzekQI6YUEx+XVrdaNVjXZMNfug92Dmco722DObyyqZBbfiQsHkfqPxA9ZB6izWH0bs3kP/JOpozT7t1dGtZcinQxz/TVZ5Y4a7MEPCTmhynDBZ6a9UumLaFHI8TsJiyhqmvZpuXg7HUKauN6t/sYM9BZyzziF6zM5yIiPzNkXtPM0XiDrtuK9c3LvwZ592snTMfWOalT8nSQ3Yn6LKRfxRKJPGXxfqUSsnUeVdpz8Wp4T0wVkTANtWjWeQnszskpx8jzAGgY7TfcCWrHXw96KQOlmyA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:39:11.8411 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb387179-8d1d-4282-fc52-08df5c5c47b3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000093.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5777
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX/sFN3jGiDl9L
 P+rXzGWZ3a3MKDS1uSks59lJEkCDmodF1eq31T+XgQDZXD1RClZ9hSYJiaR1TTku0bq4Ukfx2mh
 pTwpvr6GDgCmt0XiinmkM6IQO23Jrxk=
X-Proofpoint-ORIG-GUID: 0nXVM25iX8wJ9DHorxnLeNhBmAm2MgZI
X-Proofpoint-GUID: 0nXVM25iX8wJ9DHorxnLeNhBmAm2MgZI
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b24104b cx=c_pps
 a=cqrExuG+o96ZXwTaJI9uFg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=AQ_s4jnzIIYjyUHsidoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX/R9USTXQgo41
 xC/x9XxmrlDYWNu3yt0mklFwP7BBTZQm8+Ja4YdSmDv4iq2JXJG/TdpFtSy5FY8Cv3B6U9oGwmU
 Oi/DznjksLMvqZTFOSn+nKJFrqKKY5HJpgLttNxfXaSZBr4qjgg1STDTTCjXAA97+njb5+fupCd
 DVOBcxHfmdfUMdSXNtaaFjrgdt5yuKuJzHscQirJ+04fk0IGUBDPeykkh9Oy+4DcQD9YVFGWBON
 cg0uf0WXcBQqhus+jweG+LhuWP2eOwFNJ1iq6royoD4HOBKPEXVAwjK0YmJxRD587lV2lI9/T/G
 zXL8mkGFFvqtveKl2zqYbPBr5Pe2vzM0Jz8vch087QoOB4LZzYyDJLNzZyuM9Zg0305SwUNezYw
 tz70qIomD/jXe+v1VyToeUJzbzJVu9EB5gyDI0u/JzbpYVePTmX1CDVE4o+RORcGQWE/D2ep96C
 J48nkBUiwbn0uPlK0jw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170066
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 'arm,smc-id' property is a mandatory property for the top level
'arm,scmi-smc' node though it can optionally be overridden on the
lower 'protocol@*' nodes to give each protocol its own dedicated channel
if we want. Because of this, the scmi_smccc_get_channel() will first
inspect the protocol node before falling back to the agent's base
channel during bootup.

However, because the base protocol (Protocol 0x10) is mandatory in the
SCMI specification but not described as a node in DT the driver is
bound in a unique way.

U-Boot binds it as 'scmi-base.0' in scmi_bind_protocols() with an
invalid ofnode (of_offset = -1). So when scmi_base_probe() runs,
scmi_smccc_get_channel() attempts to read the 'arm,smc-id' using the
invalid ofnode to check if it has a dedicated channel and crashes.

Let's fix this by first checking if the protocol's ofnode is valid so
any protocol with an invalid ofnode uses the parent channel which is
most likely what everyone wants.

Signed-off-by: Bryan Brattlof <bb@ti.com>
---
With things being so close to the release tag and this seems to be only 
fixing a board which hasn't been upstreamed yet we can probably keep 
this in next to avoid breaking things last minute.

Happy Hacking
~Bryan
---
 drivers/firmware/scmi/smccc_agent.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/scmi/smccc_agent.c b/drivers/firmware/scmi/smccc_agent.c
index ac35d07ebaff..8604361439f8 100644
--- a/drivers/firmware/scmi/smccc_agent.c
+++ b/drivers/firmware/scmi/smccc_agent.c
@@ -88,7 +88,8 @@ static int scmi_smccc_get_channel(struct udevice *dev,
 	u32 func_id;
 	int ret;
 
-	if (dev_read_u32(protocol, "arm,smc-id", &func_id)) {
+	if (!dev_has_ofnode(protocol) ||
+	    dev_read_u32(protocol, "arm,smc-id", &func_id)) {
 		/* Uses agent base channel */
 		*channel = container_of(base_chan, struct scmi_channel, ref);
 

---
base-commit: b931b651a1f0af844c8045fb6eb35c8e34c04630
change-id: 20261217-scmi-base-procotol-fix-e2a469044037

Best regards,
--  
Bryan Brattlof <bb@ti.com>

