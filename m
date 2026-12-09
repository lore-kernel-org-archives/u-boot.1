Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C86C606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YDGuvRVt;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QSvhO06K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3E2580E51;
	Wed,  9 Dec 2026 16:23:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0hEgysIw9L8K; Wed,  9 Dec 2026 16:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 09E3680E25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833381;
	b=iECld9wEoQ74aQN2D+pidQcG/ZXm8KYk+USz4BTUxbVMZgmp6aB0WpnY2ABhmCNqI82R
	 wqx9I47vb/pm3VJVvJd1LFUHxKxzkyzDZyD0pdaSeyTw96HBEVOBHokY/nlU3ODZ7VQ3Y
	 hbm/pJL85zT08pCiEwwPU0JI0Qw8fO+iz+ktnrXQmj60IvbMnerFvCNxxKyukni3zjpgH
	 Jdf3clwPQy3taNsA34gtKfMgnAxg3xi9OJSRQdscZ9WHfbZyhs1+K9JCPLXKC0UspBRqa
	 5mESCVSpBqXV/7Q0raUc6SEWL4Yt9S8e2XlWdUlz0rdKil1EKGX23T/qTCpbN5ytVlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833381;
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
	bh=Q92VClt8XmGrkg6cZtbO610D52gKyGGMiYnLCEz4uCo=;
	b=ROZPSL4Pm0lzPkvOXa+iig1XQ5rQgi6PAAzG2uTd/FUVbKRAWXfBsyWgvmenY7FgdvFz
	 oQdF2E0kR/TyxrNprIzzh7V/7SMSui4MJ+Ok4dsxd9PivCmpcjtL1++F93c9ttxl/LX/1
	 uoPORSI1xjeR/Xv4EtclnpEAUGGEL85KDLOnoYlj1lDnsOZwDchCwnWzqPu3YbGbwNr/O
	 vQ/cA6fpUowciL4sp/UGMuAkS2F/kigt8UJM5k08TrK6NoHgrQSOBjuup+8LtwHdW4PaY
	 zRnwYkQggpz6FWqn/J4PR5FJrRQrYxZgOVWZzIXBDkaqbg7UWlTVLkdzucWz6xRnihw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QSvhO06K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833381;
	bh=Q92VClt8XmGrkg6cZtbO610D52gKyGGMiYnLCEz4uCo=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YDGuvRVt6CfzI9fwXzXJYLzEczSdbkOSPMx+LTbF5Iq0/b97iUpE21hsM6X0niWXC
	 Ss3Al9G2Cw/l1alZwfrue6opLfELHiU3Z+61nWaNJGVnosHVXjBznizRGWhHlWElwi
	 qJjNKZA5WvwDeyKnei1DIgDLwQjUZOoOHcbg923gqwH7uXDUBjrvju79faWkD5eWEN
	 YF2IGfFAVm8Bv6uNKThDuE1muzDuJcOZCRVrObBeuapp3+PHVvUFwoK9lNuYE9ISdV
	 PNBSaAmNBIokmXNSbd05rJxSSC7m+qidmmfJYg1iSF3fC29WySRPZMYU8LHAlHdwcG
	 QFJanOmDEVd2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09E3680E25;
	Wed,  9 Dec 2026 16:23:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ED2002FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:22:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DE8E080E48
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:22:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0pGsu_5lX8gn for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 697BE80E25
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=QSvhO06K
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 697BE80E25
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q92VClt8XmGrkg6cZtbO610D52gKyGGMiYnLCEz4uCo=;
 b=QSvhO06KlGbPskEbuOKDeGumXdMyGbmZGpuq6e7uD14QqD5JwVCBZObeL5W00yDe25QgdmKt2442OOI9+cF4XH8euZQnHoRSxQjQhK24UFy5DLTxlQUcvm1ptQ9L/rmz/JLab3YXckVZNI4dz8TwPkeT0EocAm871O028Ymj58KGb4eQot3Hr0ZzQ2MOxoXCJVGQBUzle2m4aFJ3mUqltFm2EvBlyavYHrlC3Vsz8tKsGmf1BC28sui4S4168KYGsjdEX5BiFNQZwYWpsrk9pQV+WbiX0fE63LQYCRDHMWZwzAQL2LwVWdW+3FfbVpuq3FHUbT4kLuA7hulUhlDAwA==
Received: from FR4P281CA0279.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:e6::11)
 by AM0PR10MB3491.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:15e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:22:53 +0000
Received: from MI3PEPF00008556.eurprd05.prod.outlook.com
 (2603:10a6:d10:e6:cafe::a9) by FR4P281CA0279.outlook.office365.com
 (2603:10a6:d10:e6::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 16:22:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008556.mail.protection.outlook.com (10.167.240.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:52 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:03 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:52 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH 00/10] configs: stm32: Enable SYSCON flag for STM32 MCUs
Date: Wed, 9 Dec 2026 17:22:47 +0100
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFeAGWsC/yXNQQrCMBBG4auUWRtoBlTiVURCOv7ViE1LpilK6
 d2Nuvw2762kyBFKp2aljCVqHFOF3TUk95BuMPFaTdzywXLrTJl0zgiDRwrdE17fKmPy/Zj9IEW
 NA4vjoxXeg2plyujj63c4X/7W0j0g8zdL2/YBi73q7oMAAAA=
X-Change-ID: 20261209-upstream_enable_syscon_for_mcus-9e2c9271c25e
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008556:EE_|AM0PR10MB3491:EE_
X-MS-Office365-Filtering-Correlation-Id: 70375e76-fd48-46db-712e-08df5610accf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|10067099003|56012099006|261102123227099003|261021123027099003|261009223027099003|261021121427099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: uqsl9Lh0IDhVsdpHdOCyW04+GvY2zHZo0AAIYYnvyNmVEzmhHOb6JCZ1mvrU2AY7LRpy5vuSlUci7SbmqDELrzAOWTtE57YzsrzEQrU10rsUBhFAkxej1lXTsQHpW+ie/sS9qi/zxpzyiPVn7S1+t0/rh+cHZgduuadDQeQLOxOV0Gv8AFXk42YoJeOUa+j2/H7sfk67Bf4rc2oz1pXd2slPkzJJyCw2ntQsWdF0znFsOVirHnhhTx00kier9PUO9WHKU/MHmZDwgMi0P2MeEiYijM/mT4CJtPjMrILkwJ/MzwzIAS1NWlxEO5ZThmGPrUrbVLy80x6eYVaR7LOcXWg0+AVLLPYlOr0/Y2F77aEpn7rkx6NA4V3m028Lq4p4hlyGspGW/Tkn712maZDnaYQSSz+pRXOQ5dX75T5FQSR4y+bmECVd9I6TsYg3IQtVgLhrZpXA0FZxgy/fm+YeF1sEblX/KU0NegIFhKshPt9ApVIA1VMzTgmFdUdeshzkOoIJ3A9FA1VVj1oe7i6mCCzSEhqCnpxalrg81yQV14N9+mFKDCj3GYpU5CyInLpW8vCNxe3ZfLnQvTrmZYgKvNKhvWlP0c9qV+4NGGAOk0JDiUPkew8BJYtIXhjGocZtuUaY97/2YW77Q7Y7quaVWqmpKK8JHPUumdGgOeFmYwW0G68cwK1tXKaJcMDm50fFPVjkjnqX2LKapRlDMbW3Sw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TxTdTbMnl3YJsWViC2a3r2NwudRBzFAPadu2o5YaagnHwpi1twJZwE4T0fxrJhJMQjjODZFd3mVn+OiPcjdwjdC3MznPhVMimTPLs7nPLTgvxRrDBWnwJOEok9+5/H/vE47EhOcgQD0zsamJU1rfBptt5oQ9Z1q4xk+7bn3sqDQ+or7GwSx2mifVYz/wKrCznMiG66Rnscu3wlTf3r7velVLtxopLne1flgm9/M47AfHMMkp/IYUUFyjzhANBB0m9EoZy3/88TMBUaauBC9WRvDPItWTcZpuOZlY8+WHpWBsUFyizdgkadH0X9Bx3mGmQesNG8P+mDOTG9mPTCEOfmrzPdw/csyLKV3nxC2KVmZwkUZgVNgIKfvBVgVvIf+wZ27ObOTu3UIi/FcbkOHSsMD0tyckHQP5ND/03qO3nKHEOEt0MquRpUWmQsLA8me9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:52.8198 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70375e76-fd48-46db-712e-08df5610accf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008556.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3491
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To preserve STM32 MCUs board compilation after stm32_ltdc.c update
for pixel clock selection, enable SYSCON flag for all STM32 MCUs 
defconfig.

Run make savedefconfig on stm32746g-eval_spl_defconfig, 
stm32f746-disco_spl_defconfig and stm32f769-disco_spl_defconfig.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Patrice Chotard (10):
      configs: stm32: enable SYSCON for stm32f469-disco
      configs: stm32: enable SYSCON for stm32f769-disco
      configs: stm32: enable SYSCON for stm32f769-disco_spl
      configs: stm32: enable SYSCON for stm32f746-disco
      configs: stm32: enable SYSCON for stm32f746-disco_spl
      configs: stm32: enable SYSCON for stm32746g-eval
      configs: stm32: enable SYSCON for stm32746g-eval_spl
      configs: stm32: resync stm32746g-eval_spl_defconfig
      configs: stm32: resync stm32f746-disco_spl_defconfig
      configs: stm32: resync stm32f769-disco_spl_defconfig

 configs/stm32746g-eval_defconfig      | 1 +
 configs/stm32746g-eval_spl_defconfig  | 3 ++-
 configs/stm32f469-discovery_defconfig | 1 +
 configs/stm32f746-disco_defconfig     | 1 +
 configs/stm32f746-disco_spl_defconfig | 3 ++-
 configs/stm32f769-disco_defconfig     | 1 +
 configs/stm32f769-disco_spl_defconfig | 3 ++-
 7 files changed, 10 insertions(+), 3 deletions(-)
---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261209-upstream_enable_syscon_for_mcus-9e2c9271c25e

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

