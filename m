Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B3D606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 10:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SUIN/3D/;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eIePSh1p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 663CA402AD;
	Tue,  1 Dec 2026 10:52:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sWPKHEbPx9K3; Tue,  1 Dec 2026 10:52:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 581C340345
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122362;
	b=EfBMFnbuuoWlJxjvQ8A5dgD0ArpBXWIsfLREJh+1iqSxn0nzL3IBlkAQGaqYR3M7LTZM
	 LwlLNwNSfiSCIyqyJ7vB6AB+HsTLF+/EHBlc+t+cS/ZASJOqtgsGqeyDMfm33OJe5Uu9o
	 cY9OzsaxhyN94VvjIFxAq/IICw06XNxfLC4P+h3zrGXUmXjuzjmSBp6mR0+yAfNHBKBjD
	 Weqx2c06OizS//mmTBuDx1zSO9CE/7Da7eTQFLOmZ3ZwPQiReoDHJDriu7mEsxBwd3lp+
	 WoIuZanna1ZEoHZtDSjOj3yqKhj40vKgiZjUYa5StsB3H+v7OZvNmHI3Ov5k1TFS7/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:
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
	bh=hZYu6O2E0vImIAnjyEd2vR/q2gX7j2P/bnL05NIdF5I=;
	b=NfRN6ykSnafDXJ5lOtfc5MFRcL0s6YPmI2sEal9dQRyonocbBD294eyR4wkyvnYp6AiT
	 D3EE/JCmoYdJZsLcXehGA06zyoriu+QkFPm0eSJD1/suWK6AENtEY1l8TEUVr9e2eHlzD
	 un0y8dPiqySeWoc+zVVII/f/Yiw9BrEbH/jHm2fEicPH+UOsEJ7IFXdEZlAXCNatWUOI/
	 3KsMc37MjzBymYUg9xWVXE6ZquRqyYQS2oMrx1LjWOsaNIdKZfKhSunxW1+CvnUJvPMiq
	 Kuo9Cyn0vgN4kyyD7Zaxz8KJlDJ5x+Rq1J01nAFUvL3p+CkkIX7QcPn79WsDOWh3Ggg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796122362;
	bh=hZYu6O2E0vImIAnjyEd2vR/q2gX7j2P/bnL05NIdF5I=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SUIN/3D/Ae5eGxe9ZLoVp5E3W73qBjZ9UAZMEWOs+j020wno9DDovg4KcmOoRVgQt
	 haVt9qeJcnB3YC+1c7BAhTWCWymO9ZieOAktsRj/5hiwyN1lAfH6jvzAa1JdodGFal
	 LR/JBiNE6z0jP9S0xFHgz5lUD3hTua2tkryvKSn3ZQ0bxO0YBZZcbl/rOBgXMwsyHt
	 et3sSTw2tEY0ey0LpKf8oIZI73XuuliGrsCq8Yf3QE99aWRHSC7F0ZLlF1HJrumBHi
	 Ma0cAr5rSwxWfTlt+HwWrVFgNXJiagudigbJ3e08h6Qd06OauVpdVXspE1zclMJK1q
	 G8kTCt9dYistw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 581C340345;
	Tue,  1 Dec 2026 10:52:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FAE9D1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2393D6082D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nv9xIHahIOFH for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:52:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AB4B360634
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=antonio.borneo@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=eIePSh1p
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AB4B360634
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hZYu6O2E0vImIAnjyEd2vR/q2gX7j2P/bnL05NIdF5I=;
 b=eIePSh1p/sUTf84RT6PmHZyTZ0wwEaMLDncCi6ccOxd/naA9YJWNVHmemNIZfKZxeMRLFT8dYtEkBO4MYW/XuItGPybDOVc1IFreotIa4shUkp7LZZJe+cme6HtgF2z9ATmG3piP/oQRZYGZFk6rsAxLt4QyAVPvLQ7H58M8V95QKY3EWoxnS7w/8RAK8L7oIKx8znV/DAtQwONEbH946CS5j35sey1pUUXkeiYeR/sFYb9XYIYQvZJ9ISgsHYkXeIGU+hD3Wp0FSZdtX1Tc1pCyLvVXxHVANWuD81OlPJrn1dMr8LnLc2mYlWefdkUD5q8GZPl4KEfILGBMivwRAQ==
Received: from LO3P123CA0001.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:ba::6) by
 AM7PR10MB3779.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:178::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:52:30 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:600:ba:cafe::83) by LO3P123CA0001.outlook.office365.com
 (2603:10a6:600:ba::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 10:52:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 10:52:30 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:53:48 +0100
Received: from localhost (10.48.87.124) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:52:29 +0100
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Antonio Borneo <antonio.borneo@foss.st.com>, Thomas Bourgoin
 <thomas.bourgoin@foss.st.com>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
Subject: [PATCH v2 0/3] update watchdog on stm32mp1
Date: Tue, 1 Dec 2026 11:52:23 +0100
Message-ID: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C2:EE_|AM7PR10MB3779:EE_
X-MS-Office365-Filtering-Correlation-Id: c8c76ac9-ee3d-4bc3-ab64-08df4f993253
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: Lw474urOi88RGdfIEGFJIk5hxxDwjyTYYEwS9MDHNaDr7F+bsYc4Ixee030ac+ogThkzgrn4bBeGMtrJGhV2N5GEv7+S/p18oKU7cSguYuS5O6xRUA5BioaqjVXvM8JnjVnAzVYybbPYKryjSSggfoqTPMAuOyGxeYBSXhSCrLsbPKYYLCy0A5XvT9fjvSRmV7Mh1NiSwtrk9OWWDGBx6lpw/ACqc+sawWs/IalXfMq25qv53j8vuMIPJz3R4xiyxFXhVdO59wkJPPlKf6YhspFIdLQ44CqUV4uMNRx+Xie/jaDLsirDRWLj6EJ+xX+lp5oTs4TJCkFiGunJ7RyHUnHgshVXgdOhgtekcZnLWsUkkDTZHrb7ZJ9/zIlBUfy3hPxlT/Cm1kI8ZV8YRWLEkEqgPkAKJ7EU78vClKnR17hlztUmIIfX9oPz6Vf/TDfibjn4EI++aVTbw5nk2qX2REsS3bPoH2lxB3mqPjd4T20ed6gOZz0l8zhqQb3sZIAtHiMhealYzX9nbuWPixP8dVaG4DffcC5ccLssy9tBJ4t/uQCvymRLJLYzlR1Nb60BK2V8p0T0pGMCFD2I/tQgDI0scyOKtKdLBwbQKU40VOLtt9HatmPtjOwl0W599UieNJU/9HFUY9qaW+iDbyYl9w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wIS19d3n7z3IshKWbuNIBRfnOImaqHTf7DXI1ANZsxCsaTMXtoUxL6BnQ5/SLHjP/bl3isvGtQY5e1C5clxADh0QzaI8DCNGmMM+RS1gudxaim+hF0rWgWdQtieAqJfHgvKlVHn8sh8cySCISS8/qonFQBhPvlj7bwZSfwn66ie5H1LcluZuFHZb6UOA8ZRfyFhyHx85Juv0ZEWsjmNkna1QjLUnTdBBu9W2KqaiOMv5/g6GkXAW3MhbveBbit+iWkmIKbFsnVCfDIS6aHK8sWcicyg7lblK8aDh1LR8gTO+915TmRsyKBP3xYLjkTNZ1yQrIMOZJNu9TIdJqo3a6kudj008P0mQ8SGU500G0zuDkdPIEWidHf2F1ZyDL9+6HfduKdXISz0HnGq4my8t/4rE76+hLRI5VgcPyYAoHKC4tHk2UEX5UeeF89gVYoEk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:52:30.1692 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8c76ac9-ee3d-4bc3-ab64-08df4f993253
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3779
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates the support for watchdog on STM32MP1.
It add a missing clock and prevents autostart of IWDG2.

Changes in v2:
- use noautostart on IWDG2 instead of disabling its DT node
- Link to v1: https://lore.kernel.org/u-boot/20261105165253.587809-1-antonio.borneo@foss.st.com/

Antonio Borneo (2):
  ARM: dts: stm32: set noautostart to iwdg2 in stm32mp157a-dk1-u-boot
  ARM: dts: stm32: set noautostart to iwdg2 in stm32mp157c-ed1-u-boot

Thomas Bourgoin (1):
  clk: stm32mp1: add support for IWDG1

 arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi | 4 ++++
 arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi | 4 ++++
 drivers/clk/stm32/clk-stm32mp1.c         | 1 +
 3 files changed, 9 insertions(+)


base-commit: dfcfc4c9f78d1743f490a497082a4ec8e058aae8
-- 
2.34.1

