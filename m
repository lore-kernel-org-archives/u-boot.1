Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A1E606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eVgPElk4;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IDHR/hTH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 82EE581004;
	Tue,  1 Dec 2026 13:57:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHSeFutpKLHj; Tue,  1 Dec 2026 13:57:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C367E80FF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796133479;
	b=eaQmni1RmWarypY+i3FtyNGdiemJFUDfW8h952qG23Q9dgK0Eu9U+M79ks7Y8gig+8CF
	 Qd3saum0kp2WxE/M6XzOe3dpJe8d5dSnOnU0TZm+NYpQFldZZZR4EiPCqsaJ0fNdV4M4q
	 eZoBYBiKNFmUt2NdPkyfgp5HJ+rqZnaV8QEJNhpz5n0HbgkHEvQXgLn3OBrKeqDv6g1JI
	 snsR90imhyqSOLQYqxbi5JrOMpA1WaMIzIpNJyZDHO8RQ7X/RsdX/fpcmCLpjQxZ328Yk
	 DXTqQvee9QaFuWMXb4EFXc8HjxYXwj0AurU8mMAbNiswiZVNJRWY56M+Zz2lCMAVVZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796133479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=EIRchlZdnrECWWMD4ps0V5GMDG31c4WqDS0lPaj+UYU=;
	b=bCo1hpQomTjxKPIwQkMQunBriUWkjNI81IySJYdTkwDYxWzPHZORGBlifT5S26C9dUBb
	 vmATm0QmX9jMUU5wSpQi/E+KiWX+Q0M1l99NkfyA8g1b1OX9SniEp0AtQe15H7SgdUK+l
	 q2su+c/9fXLSQ+yaIXYCplA7+ClvrmtcvT2nWHovcMRyLJU/SAPMKUm9YY/Zt0tr8DvEe
	 1i0KE6MTTQpJeZXN+p7X2HiGDNL87luf6t7aKOPHEJ11lL95yTjrcxYWkmCEM//t+7WOD
	 gF9nTedxMbXdoPN/SFhaEQ+a7nP33QrGqNUZa5iLVCQdBw8ngwX7UeOE4F9ZyO2E/HQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796133478;
	bh=EIRchlZdnrECWWMD4ps0V5GMDG31c4WqDS0lPaj+UYU=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eVgPElk4hgmUFqpXMQiXwyGnEcCzAGqgwJz5aNj1JbpqH4i2+A6whmEx5HC/1+oag
	 yWnDKYTircJpsIG60g3KNMBwvzGXDvRW64+AiRvUxCdhQ2wNUXy95WQEnlXgSuCNxE
	 r4uxm/8FYh/dpB0pr39jA0SBjrxpa+J1bipbrMH//67vTikryOhOhBK8iryQUMsECm
	 8eWRghPR801ArJwayjzvEFfK5nj4L7otYeRqiUcpzopHRV5+DqCLmHo6MkpEZbdDTO
	 emH2wqjaRrmr98HviyyLT0xTdiBbrOC3LCFFds30GeJr7G8CFC8KX7QT/QcZBo9/W5
	 /emb4Q8h4FOKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C367E80FF3;
	Tue,  1 Dec 2026 13:57:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 796972BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6B46E406D5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ksaJa2X9_pc6 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3AA8E405B6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=IDHR/hTH
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3AA8E405B6
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EIRchlZdnrECWWMD4ps0V5GMDG31c4WqDS0lPaj+UYU=;
 b=IDHR/hTHMtLE1SAORRILtQer6dBPVj3rn/gUeN2pYDdlaiGvrzOByn6A77f0LxF12eOF/V7N2do6quhK+DGsuZ04XoCbieX4U2MRTeYHvE1lDY71E/ghJL5qPMwPsJQ99621AeFBr75iiURPsgShFOiGYFaUty2+Coqm5kt7xeFIh1HcIqLThq3TfExbKmRqxGOK8OVPFmXlAOQ6SmtFpWAS6YnFJl7PCBIB4JfFvjmeEsw1HYG1n29JMbYbbGM2CvQyRrAV1VmMC1JrrEEejaAo3rBSwGsgtxFQjwR5hpVVY20ZydI6IbwcP9NCz9wIQ3zWv+yQZMRlBtNgIRCA6Q==
Received: from PR1P264CA0132.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ce::7)
 by VI0PR10MB9518.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:30a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:57:38 +0000
Received: from MI3PEPF0000849A.eurprd03.prod.outlook.com
 (2603:10a6:102:2ce:cafe::80) by PR1P264CA0132.outlook.office365.com
 (2603:10a6:102:2ce::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 13:57:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000849A.mail.protection.outlook.com (10.167.240.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 13:57:32 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:58:50 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:57:31 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH 0/4] rtc: stm32: Add stm32mp2x SoC family support
Date: Tue, 1 Dec 2026 14:57:29 +0100
Message-ID: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEnSDmsC/yXMQQqDMBBA0avIrBvIRDDFq5QiMY7tCLVhJikF8
 e6mdvkW/2+gJEwKfbOB0IeV32sFXhqIz7A+yPBUDc66Dp1FU5JmofAaJMehpClkMv6KfvTtbDF
 EqGUSmvl7Xm/3v7WMC8X8W8G+HzLRHbl3AAAA
X-Change-ID: 20261201-upstream_rtc_update-7817b73f01ac
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>, "Patrice
 Chotard" <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849A:EE_|VI0PR10MB9518:EE_
X-MS-Office365-Filtering-Correlation-Id: c2001350-eed8-4d74-4195-08df4fb30c05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|261009223027099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: xibFMgy5JGt7auPtG6AYug2gFKRYCZtq+mWMV0Zzr9X3DPDCcVAbGnOb9Vmb6E3qibEYKwwN7OWhH8sbfV/U/SbSlydophz2MQ9oqccXfiV/OlV0YR8WZrE5xieKZKxjEj9ioikY+aD8I4jkk+dI0/bDblcxqR0xMjCY2LVUTUR6wIUMlYYWM/I2CvhcoB1KszcsbiJIgYCuj7BwwNTpW5LolmjNWLw8WQsVxfwZWu+AjgWq1NONdBQsiXsVLiBBfk9P3KqxzRme5I+kLxT39SpbK2QU9XNf239zkwsORXK5hd5/55liplKgEm+9tt0qfMAe45KX3eWCD+D8hINOgKd+SvttwYVE3mLA93Ys/tx3MUqAzu793wJ84pdpr6GEE19as0FP54PD2HHDB2mR2nhsUxFC7SkTSx9oREvywoyooQOoWnJYtvq0E/4RN4jy56VoQNPlMAdnfnOows7Yhd35m287IZZcqjb3rMkxjrJGrhI0MFeEaXGzXkrirtfsHKKtsgIKs4Ntk9q4CyUqAimBDVTw8uk3NMbvjpjBws2TjgRga7HKsOcap7bEzLkGxE5T8NLw4Ja7hxrDapBtorDf+RzXPRDP0pyJmkMxmSxDzYMbpEtwN7IG5W/5NhbQXtiJ9OOvdXNZYz7hWugE5LitBZ3JfK04kN+Pr0QXgSieFKhKpY7OEURUUbYGD+jT
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jClap276mMCl7EjC7hFJCI74Iv6BmkPFpwf4yeQIloGC88lg5LtI5a4hnBDLRF/CDMnczf+LS+Qa65Of1gOTAwXPsut1/u380P6nbAul17choZJhB8zImOEt2UKh3gmwkfdn+6VauUemt2HLnAROSrPiiZzCi/yH31EMaz+LFgaXuy8NTYfrl923tDjcNqfQ1Ua5lnjZFY4oomerTBS+6Z/Gq3sVG+6JQTu8hPYy8tZAxigIXqRs+xhPOOjGuMlCqSKPMwGmFEqLYyuR0h+EyCj6RIqe93c+WNI/gp36/2ceB9zVVO4OLPn57iYbYr5bi7VSIZt6mTz3gwqxoyqY/A0Vs8r2LbCb/Iw5NTUCikGIcm2ZToBiFPBycw0C/Fu/kWIU166p/tD3Wxeysk9uZUqo2/FOfBjGhJ7WGvvh7ydM/Yc3F4Z8RdJsUDkpAYci
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:57:32.8859 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2001350-eed8-4d74-4195-08df4fb30c05
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000849A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9518
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add STM32MP25 support and enable RTC related flags to :
  - stm32mp21_defconfig
  - stm32mp23_defconfig
  - stm32mp25_defconfig

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Patrice Chotard (3):
      configs: stm32mp21: enable RTC related flags
      configs: stm32mp23: enable RTC related flags
      configs: stm32mp25: enable RTC related flags

Valentin Caron (1):
      rtc: stm32: add STM32MP25 support

 configs/stm32mp21_defconfig |  3 +++
 configs/stm32mp23_defconfig |  3 +++
 configs/stm32mp25_defconfig |  3 +++
 drivers/rtc/stm32_rtc.c     | 56 ++++++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 64 insertions(+), 1 deletion(-)
---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261201-upstream_rtc_update-7817b73f01ac

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

