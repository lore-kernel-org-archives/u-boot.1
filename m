Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6978E606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SuwKLAD7;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NFG5Zmm9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD6B981EE7;
	Thu, 10 Dec 2026 07:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5N4gr3Q68wIQ; Thu, 10 Dec 2026 07:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 163FC8122D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796889504;
	b=sHy1pYRQqWpTj/bGwK0BvmzkHsGnUFWJbM2LshUhkgHZiP02g9Yqn3JANGRZET7KuYus
	 BKI2cI+DE7TKRQLCGyffwmTMfH7dUDu3ynLD2yxrEVBaPfHOLGSrsVuAiIfPN48C2577P
	 wcvO5z/RZ0USgV6BAYuLjeMHGaVjUq2KuAXv+30X2/wHbopdJR9YqIrTDk3okj3quY3TR
	 TwNSvZn2G1tO574XUuzqqua24L7X28hpiCiVU5Og6UlldWTQzt353fQwg35Mui9hSOItO
	 7SFTYfdok/+0Mv2EbqO2caUG0c1YB7jTn9s9j6B5yLxCdqJVH/s+GjPovtWT+pfo23A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889504;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:Content-Type:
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
	bh=BVuMOvyqjDF/DdO2sqivWJSebKfBU0k77jK7tP4tVAg=;
	b=TK86dyg6yycuXR+768/09vnhRAfQ2qz2C1RbCLgWVHLxECTlkceJW+2PWCd8QPT5rIDs
	 6aM1R1NlMr77ZlIvq3db/IgLVndl72mdme6rj+DQYYCJDh1OxRe4qZucDYHCJP8Vo4AYE
	 qh2CEdd60cziNEthkx5FSQDPE+rdHL9dYJwpkwAyQuVTtO07TfNp4B8HL17daRGfRgN7b
	 CXVDZTShK9oLqPSDO0aEdP3mDwfvFwu12k0qT7+gr544IJW4rNM9eFQkrdWsr3SZlAvns
	 jVzgW7oFsIVQP/qo2sCIsqzMCl1CHlRj2+VsdUKLAJfxQ9ZWG9rI1H5wv95wjNLTwJw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796889504;
	bh=BVuMOvyqjDF/DdO2sqivWJSebKfBU0k77jK7tP4tVAg=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SuwKLAD7/BtzfB9nOLQ62WZj3eZzuUasPnctmoWna38e6CsvjyeaEwh2FhWDizbyg
	 skzx5+0YnR/CJACwkr9jJstSsgT9lafhkCVGnwFJru6itVvfM0iqWFqJaWnkYaFiB/
	 x9LKlrc6jkYBho767+gUlf9I8nxTg9w8DLG1fxozr6iD4imnjWDLAwHpKAYLbgj3DX
	 ZBUu9tBpJQfA8sIjzfm+zN2pRtl8Al+avIwKct0snluEsH0ipLAe9+hR3uOX00JwCd
	 PqYGVVE51LnYBffEH1wwAxG8g5bOHZ4nMlIaXksT2efjuu5Eob1IhpcV5onZvLvqWo
	 /kYQb9clGtOoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 163FC8122D;
	Thu, 10 Dec 2026 07:58:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BD01F25E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A28CA40501
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U8_tvZBlNWHN for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:58:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CFDCD404F8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::7;
 helo=ch4pr04cu002.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=NFG5Zmm9
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CFDCD404F8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BVuMOvyqjDF/DdO2sqivWJSebKfBU0k77jK7tP4tVAg=;
 b=NFG5Zmm9rdmctkIeznF8Tpl+7KUrSv/vSUgJKsTZf6CqXotNEGgZzmgxhFu92XJW8tdYO+Jtg6aUidzpTOiKo1N1Riy1bS4nbwI3yYyuCBvXnwdJgAISiAbBIdOA01FXTmAsuMgeb6uaocZezP5w02znOEGBHzWMheJqNxHWC2U=
Received: from BL0PR05CA0001.namprd05.prod.outlook.com (2603:10b6:208:91::11)
 by MN0PR12MB6056.namprd12.prod.outlook.com (2603:10b6:208:3cc::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:58:14 +0000
Received: from MN7PEPF00000151.namprd04.prod.outlook.com
 (2603:10b6:208:91:cafe::82) by BL0PR05CA0001.outlook.office365.com
 (2603:10b6:208:91::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Thu, 10
 Dec 2026 07:58:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN7PEPF00000151.mail.protection.outlook.com (10.167.254.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:58:14 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:58:13 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:58:12 -0600
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 01:58:11 -0600
From: Michal Simek <michal.simek@amd.com>
To: <u-boot@lists.u-boot-project.org>, <git@amd.com>
CC: Ilias Apalodimas <ilias.apalodimas@linaro.org>, Shaikh Mohammed Suhan
 <suhan.sm@amd.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 0/3] arm64: zynqmp: Sync low level SOM configuration and DT
Date: Thu, 10 Dec 2026 08:57:48 +0100
Message-ID: <cover.1796889466.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=michal.simek@amd.com;
 h=from:subject:message-id; bh=ZBe9MPWEbgCT1sGXLZM8XdoNOZFY3jFo/U72HqfRMZM=;
 b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRLRbeH/xbne1768GPnRdc1BndE/jGf3bw/70xF7v4ru
 o2zd7vqdZSyMIhxMMiKKbJMZ9JxWPPt2lKx5ZH5MHNYmUCGMHBxCsBEzu9g+O+dEr5Tg6E9SOTr
 gYsXH2hPOV9RvXO+iNfV+amTD93lPfeakWHHIgHR3te2waoic1sdGHV9vOULA4r2h8gcCzx6cOe
 VOGYA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp;
 fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000151:EE_|MN0PR12MB6056:EE_
X-MS-Office365-Filtering-Correlation-Id: a16de6ee-d313-40f7-4f8b-08df569357bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rzDRJZsA6RMIATJSmXu0pfL2LxSbCSBUbzmhu+Elo63bEZxqLn7OQWZKIdJTeL4sC1Uhm+ZsuL7jdaK78Tpy8RzlhjjkgLEfRuVM3rYa+VBn3VgXOvkMemQa5t9iBbA25FI3SQyP0Rz7dIBWr4ThEF1l8k2MBjtPy82aAt10L4fSIWsNiAWpaHkpYXtDgAa93IteuwJeM4sQ+V2b/1XwAupo2mNI3Go6vF31B4Afr8DiydUcslK50Lk05hc232Zhus8SAIJo5vCVuGaidDRkSLjDqllA3m9TZKtfNWIVknYhkmfEguBEvboKXP7i4b6iTPj5GMoyaQEWKWJdKwJYqvsrHMd8nHbYjK/PRCAkkiBbyk/X5kvF//MoI4myqsj5lb8kJwozvg2BFkAhYJfozQGLfFb2H0TVi/SoUwHmAGSG/B8Kgl/pb3hCmUuP20SM5pl7m097N9j9ACK8JxIcUuHriUY+JvIBz++Ci8P6Ol/XUUeahA+bLZWSFzf0r6g6hSj2SNOlbzVrI4yQ62K+EA5jlDtwhG+yzGswnHoF6gZSmL8Kajc2t7Y+ks3SBgUJm8Mc/tqmuQN+QzEOisOqKCf8kp1/+oikMHNH/DaPs+rWbxZ0UbWl9KUYvdsZ2gj7IHZeVBmAPPHFROeo4OrWJhPes8HDRpxxFfAxlNOCPpO4c+OMKc98Rd0n5gy+Ft9z7R8/MY5ieYUqW7iAzwp8pA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oBoZT4P/l+REriFqgf33ghtKN0t9jmYA0p9Qm5kFx/yE+lngKcksIOdOUKDGVSc5I4iyZLdqOVNuDPjtLW3STkyyYMh66TQBG+jzxPPSIjqFXY1ZI5VMXPW2ZX9LzPLtkQYNOKuDAFwCvG0UodCbIV0MypHIVYX5SOmx3RoekuNkOSTGSBKFMubSbr5hdUK8iq7ir+QVoZXnWvV/CaaujXuNFVl4cEPQrSV2AbPoxH9BIJ4kueZsVia16TwRwy1HgnBTJGkhP0N5aAP20FA5Qme7nvNzn4q9M4ozAGNwqBMQ8bnmFjdl2xiTP4ud7aAtKpv65SUNKg4aO7L9ioytIe6IIyW2SFgxOfqRUSUMiYmRExYv8HXOywQmVJCa9OEHoiu9aAGLpXiTkaiP1pbg0hLHVn1rstzPWcrNhObejPL6M7VCr95ZYYy7XQDOsTpM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:58:14.1523 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a16de6ee-d313-40f7-4f8b-08df569357bb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000151.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6056
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

there are two configs on k26 which are flying around. One has IOPLL at 1GHz
and second on 1.5GHz. This series is updating low level configuration and
especially DT to cover both configurations. Please look at the last patch
in the series to get more details.

Thanks,
Michal


Michal Simek (3):
  arm64: zynqmp: zynqmp-sm-k26-revA: Remove clock dividers for IPs not
    on SOM
  arm64: zynqmp: zynqmp-sm-k26-revA: Update SOM clock setup for 1.5 GHz
    IOPLL
  arm64: zynqmp: zynqmp-sm-k26-revA: Request 200 MHz for SD and eMMC
    clocks

 arch/arm/dts/zynqmp-sck-kv-g-revA.dtso        |   2 +-
 arch/arm/dts/zynqmp-sck-kv-g-revB.dtso        |   4 +-
 arch/arm/dts/zynqmp-sm-k26-revA.dts           |   2 +-
 .../zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c  | 134 +++++++++++-------
 4 files changed, 89 insertions(+), 53 deletions(-)

---

-- 
2.43.0

