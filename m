Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C90606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=02ROzE9J;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=naobTYg4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9B2A81080;
	Tue, 15 Dec 2026 14:49:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ri_det4Wi-nE; Tue, 15 Dec 2026 14:49:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B82F68100D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797346167;
	b=ErIPZDClRHSsXc15WYsg6KMlHbFtujhs+oI3VFPmRio32GXIHH0P37S56O9hYCdaBRj5
	 SjgoMButnpabEnBQnTQ0mduVj/FEib+1DR6czdPeh1jTpEW5N2IDdAEu/tc+6a6mXvabf
	 8JqMaD+hffA6nVqAjoX1Q3v/tfTY2nInRui+YKaoJl2ZoTBe5W/ob8DwE/LpH9yCZAUYI
	 iDMCmTQFq94fvQHwfVh2cEP2vjAu3ex/SdeP0IW3vA9Vbz3HdlBVq69rx2+qtHRZY8pKG
	 qNUnWEDTAacVChkPMZXhjwC9DBjWHFnUaVHrnR52GTKRxKSKIwXp2vGpKtKE7F6Vp+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=9B2Vs9C9Vl/QJR+WtLC7+ckmCalaxYFxBVfINwgucog=;
	b=P4ELxwgfcYTh62V/q0jD2M4tfKVbFUmgO2YLAOU8xLQyXv+uHhVbIZnh1uL6K6+2xa9G
	 xXHKfQcJ+3mONf3JEDSsEuahOlBsN6u9paaNK6MDAOBy14jZox6bMIXni76pSiwxoAMKW
	 iZzE/c9WPFV3xxoTF6q0pV6J6OYasJc+IP6s3xJt7ZKu1HRy5y6RhUb1CF7V1EDcNAkw9
	 UG4zY9HYsGKodMqriMx1NShKIWNy/Jud1jVH5e3PGh3q1upweRn5okF7p5ATTWnjGpjG7
	 4g35jPwJ0DJ1YIiaQeXircD93Wj4S+2nvdbtE7ydf+3r1JwWD/SVVlz9K3IeEnjroOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797346167;
	bh=9B2Vs9C9Vl/QJR+WtLC7+ckmCalaxYFxBVfINwgucog=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=02ROzE9JF3FKSTrwHS+Y4EgtEmrmqLtsIaKiuzjDJFLBNlP7D+roBqRHOiZqpNe46
	 v95z04BYPYREMLkyKM2wZ3HoiL59lAvEg6+JTyQe80F3Iu7mmNkuT5WR8XXeRlh9H5
	 sYikGlDDjVqeBi19qnVCDtEWJ8Gw+DoDGrDkILdQ/EGdMJmv8KSCcaKAzfwYAw+Qdz
	 dST2i1bg5yflCpWWmM8TYYXaNNgykj9j/JjvRsFDOMjhwVGGPj7ZazWcdTwpnb6Huj
	 AkmjGtYg85ScGoX7m4ZqerJHQD7zBUKMO2BzUKn5OGQZZCQxsydrd1hwEcCkNSD6X+
	 pj1bHWHzSHNeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B82F68100D;
	Tue, 15 Dec 2026 14:49:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A613A372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:49:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 970A4405E2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:49:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HKNuAmlRfLe1 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 61BA6405D4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=naobTYg4
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 61BA6405D4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9B2Vs9C9Vl/QJR+WtLC7+ckmCalaxYFxBVfINwgucog=;
 b=naobTYg4lihnONOssJyEVE2hvmiX7HEAXh2OUL37ry9z3ElXjn15eqAcMk5laF+gbnyJ0SwnMfgTtrGyQYYEQHknWQEY7nAXt59tzac7UdrfcEXIXYuzv1eFDcG/W9ts5XfJdaSBkf+1rBCzRnK6l55rJOivjEpaOHV43X658Sr9nTVCO9m5XCkgUsgqlYxg1kZQqAUYJHIvvFuy2A9egCwAxnLXcx7X3F8c6paBvCZB9SiMsBGA8kZ8uyP7JTG32eBofQ0ibTDmdwsn2YPF+ORDlQlbHVqtu7R34RSQpVoWuLfOduvnUXUREmYuniWFGaqU4Tpg+j4Gxk2lHmq0Sw==
Received: from PAZP264CA0147.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::13)
 by DU4PR10MB8780.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:55f::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:49:16 +0000
Received: from MAD0EPF000008BE.eurprd04.prod.outlook.com
 (2603:10a6:102:1f9:cafe::21) by PAZP264CA0147.outlook.office365.com
 (2603:10a6:102:1f9::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:49:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008BE.mail.protection.outlook.com (10.167.241.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:49:15 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:50:48 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:49:14 +0100
Message-ID: <f7946982-c1e9-432f-9e32-0b908e168128@foss.st.com>
Date: Tue, 15 Dec 2026 15:49:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] clk: stm32: fixes
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Gatien
 Chevallier" <gatien.chevallier@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BE:EE_|DU4PR10MB8780:EE_
X-MS-Office365-Filtering-Correlation-Id: 3477b69b-d7e7-47c2-329a-08df5aba9733
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: YmaJ0wIhS+7CrtgCqykSl1UbECA8HttLOxXZ614yJ/PNOSvMLyTxYgb6urRCEh0OnXb12xDTzNbq9Q0l5Fbr8t6jw863reziiads3noW4ThXHujHPvhCuiFWMPcFVxAD9kh9ZvkPgcX+wXB9rK2APUsFiDmMVGElsVzIgQhOGIb+T6fY1FrQu4SGVDC6VMUNmcWxFyH50HfJXL0yg15xFlh1eCQbb6Wbosx4biyR8eF8mF0gNTVPffNeF2hclunnBQYfC7JVY5iXzPmMoXLmlvDRaY0n+w9Zv0dO9eH0IVmkRhEPsBBcXmpeT4qrboG91I4TUIen111zLQT56g3pmnBuip/gLQsSa7p7RovaH6A/9tw4W+7k7dWlwHxobE3iF5is0pdfR0cjOCVKHfpMaCTXUxkuA5TdFrkzIodhOXVUUoicgaYT0CH5OaPovn5f2jma1MWKnVxqb6UhlWP5UoSDDuKoDKWCcnZVz1BoQFvb3A7ZWsuzf9cEWcl6f94v8inX6T+rWlkBOtXEFQB2qXh1bJoT8sELnvLi18w+trsV61Fkgf1lbwzCWPGkbwvsx80aQSjr/rGTat4bbJz2MUFSDt6IO173JCjrv6BafIGTvM4Esdsug9+zQipBwTPnuJBI/0e4guOQ6R+7CBkGEgvIUyIOD2su2IlPA1kvUi8SrekOxkJsI5hHtgimQOz7wd8zj30wrvKSsLgp4LUQHQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EcU3nBaLUdNpqKAiIztsycyed0e7oy2MbNKSJe9rMgNJs0nqJM1DgaCEu7JscG354cNmfVwL8q0aZBExffl8R2os5HFv+Ya4+zoLS+PkNhI6P198Bz62IeHskGLR1mXD4m6U8ClGLpU/oVTXsOEAPYTSqsVY7DzA7D8lNaa9ECC8mYTQv9Y+aHpt1yPHNmdoS5IFM9YtmS+imBhZ2g6MbxvxKDwLiNii46LJzekm29ef49VwPfpKDy6Pfzr2nFd83Notj4DRtwfjspYWiJ2+FDjLoFMFXRrP5vswNG1ZNr4VoRmZHkfYv4qZuUwvv5YzAd2sZt1Ym1/dGUluMJyMcu7XtxQ1M8DDCYiqCebHjHdQOP0BuyMB8lFAq7ROF7AJvtZ1NSc0tsd6xyBULvfSrpP0PG178LIX84pk+ElePt+gIePTQSkg/nlVB8C9Yxao
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:49:15.5918 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3477b69b-d7e7-47c2-329a-08df5aba9733
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BE.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8780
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

On 12/1/26 15:49, Patrice Chotard wrote:
> - Remove PCIe bus clock which managed by SCMI for STM32MP25
> - Replace dev_err() message in clk_stm32_resolve_clk_name() to avoid 
>   useless error message during clock registration
> - Remove FLEXGEN_28 which is reserved for STM32MP21
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Gatien Chevallier (1):
>       clk: stm32mp25: remove PCIE bus clock from the clock configuration
> 
> Patrice Chotard (2):
>       clk: stm32: Replace dev_err() message in clk_stm32_resolve_clk_name()
>       clk: stm32mp21: Remove FLEXGEN_28 which is reserved
> 
>  drivers/clk/stm32/clk-stm32-core.c | 4 ++--
>  drivers/clk/stm32/clk-stm32mp21.c  | 1 -
>  drivers/clk/stm32/clk-stm32mp25.c  | 3 ---
>  3 files changed, 2 insertions(+), 6 deletions(-)
> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261201-upstream_clock_update-168b3906cbc2
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

For the whole series

Applied to u-boot-stm32/next

Thanks
Patrice
