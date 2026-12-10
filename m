Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7A0606A323
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iwXoWxrm;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rBg7/UxC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D369A40BE2;
	Thu, 10 Dec 2026 10:42:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rfEEtEA7eG5Q; Thu, 10 Dec 2026 10:42:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BB2840BDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899329;
	b=tUhbd5ZKr+AA10yakUzYIVLyvKtlumQES3cEKeC0nTP/3ktSFQ6Svtu+hw8fOAuFLojE
	 zleYE+iRgD9h6zboFHq6Oq1Gz2L4DyLiSj203HjaNNWhEDFb/ejvyZ9IE5e8EOvvm1peE
	 XLbgIxE8YDYkztQS4i5mfdZR4RgSOmfEe+AxP4Vks7LR+bIGdZu6N4TfwopjnACXZiFdX
	 7yxQIkdajsY/FfHE+tZduDB4lldYkaeCgeoSX5wRV/UohgC5kVfyvqipNJavJR9qtPjcg
	 7dtDck945bxy61LbDA/Ik9ToPvRTpbjq8SFpoE3WxQe50qvBfoH9HXX+BF7R1ViyOuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=NlU+2q/2oHj28fFaPED+cPNK4kzmEkiJciwOV7Z4LLk=;
	b=ng0y6/HF5j+pyPkDTUf88BFo9O33V1q8S5nxDW7B48y7RRhOita5ik+sSZ+DdE+Ur218
	 gLpwbvFu5qAzgoP49qrdTT/HFKPP/aVmwoutDqpsc1EDzc7GpOqvs1LXTNnh8ZExpISi2
	 b1JtqwVFZLIWvjRamJ2syZXnBqnNqzc8/4rqOm4GIcpu73XrUL5nYPE8LGgiqhQkfmO63
	 +oo3ToM4WRhdooTcAOh4CSS5Ft0wEf9HaR1l90B7zWRnHmTrnJjQMKmonwMiu6sxWWnRL
	 wF+9mxfCoqWae0+g5Pp2d16a3Cln8LcsRXjBx/KIqsX8eS9TroshT5j9MD6DkoXySow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796899329;
	bh=NlU+2q/2oHj28fFaPED+cPNK4kzmEkiJciwOV7Z4LLk=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iwXoWxrmcVrphW9rKErWhssS7heojoIjd0zyAUq313Nv5tcbR7LbvyQBzXRHsoEmk
	 35k7wx/dI0P649P2HMVnhJyBf0wmguGeHUYh+16s4eXNYOweg4AHATJ8NGaZhPw8q6
	 +stRAoAP/RGhAnf65uNZKfPxLuliTg7MlsjOhkay3IUm/YvA+8ufBleZwjlMcgj90I
	 ZB59GaJ0RgP4CZeS9H0WBI+jVwiTGEJVTMXAiXlx5Fte4FCwDq9uVwJcNIc3GFf/77
	 Uw0ce8I0h1C81ARX9bG/FeRMd+CYg8lpJkJEbDrtMazkqYlDmXoyhMZ3doApDJ3BX/
	 ZbZabx+6UrzeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BB2840BDF;
	Thu, 10 Dec 2026 10:42:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 52F9476E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C690281F1A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7UW6QGTNTmg0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D702781F18
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::5;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=rBg7/UxC
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D702781F18
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NlU+2q/2oHj28fFaPED+cPNK4kzmEkiJciwOV7Z4LLk=;
 b=rBg7/UxC4XnjVxBu9YmkfII4g0EAAMfWvWrA4+URiQrP21qf0d2EfODUrkMmVaJBrM166L8dUEyJfiNXPLNzKpVrJNmvqkv7HySkd4jh5+zgLOgosDAlN1DCq9pomm57iGaUPsJ3byml5n6fAOVAkJok0A3aD+iRR+n2075Mv/U=
Received: from BN9P223CA0004.NAMP223.PROD.OUTLOOK.COM (2603:10b6:408:10b::9)
 by CH1PPF7A6EE32B1.namprd12.prod.outlook.com (2603:10b6:61f:fc00::616) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 10 Dec
 2026 10:41:56 +0000
Received: from BN6PEPF00000072.namprd03.prod.outlook.com
 (2603:10b6:408:10b:cafe::b) by BN9P223CA0004.outlook.office365.com
 (2603:10b6:408:10b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:41:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN6PEPF00000072.mail.protection.outlook.com (10.167.248.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:41:55 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:41:54 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:41:52 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>
Subject: [PATCH 0/3] configs: versal: Enable OSPI soft reset and S28HX-T
 support
Date: Thu, 10 Dec 2026 16:11:18 +0530
Message-ID: <20261210104145.1107906-1-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000072:EE_|CH1PPF7A6EE32B1:EE_
X-MS-Office365-Filtering-Correlation-Id: 70e29491-5dea-400d-6145-08df56aa3573
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|261102123227099003|56012099006|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: GZ0J2qIz7pzpljH3trjAW3DBgLg1TFlEo3JXHQ1ffei3Wc9IitcQuElJ/o6pP1yKQ7L1iZDBsyoz0bImdc/xzbAEWBhc4TdXVgVrthhzB9X1NwS/V6/CtRd/+IxfnTUV/8IhO+j20A8TkoPOloEl7ekEn/2uEq9aRO+7Hdr3M22jrwu4vadjA2IQzrQ4Fe/8AxKBv/vCWCCPJtgzqUwQpRRXaMpGq4HBCtIHSU4uuJG59wZ9Rt7W+8tqhi0/ALUvfUzSmVRpZYdrY07xD7W4JjUiMn0Wq4JJoZZRveyqGJiHgsECZ5IP4AeQqVbkvxymhe0EippxlE+gdAHt57pybQZ5SW1bPmLFnj2FUl6NsfzOISNr6TBLOt07TiGcnoxvUjLStCikfoTdhVfzQmBBPopPQ+xq5cLrC9BRQaOWoltIzOiVfoBo2ZM8J2SkyJnSVQN9qbK+0wwMiUIWweU/gGBZSjtz95/rXQR21JCUleDP8OlGO8aE35tW5s6zg3RFbS+dpcxtWsQ8Nzf56qafTMmpQTmvcvCluJTS9+SkxKJrNAPU5tsG4LU+cWmmfGXu84jXDYcrJaZCoCGKlpuKsBxv7rjhKcNQOs//16ObCIymrLtbWLQnQ57M9YBFSUGJUk36VkayAwtz39YmaKcTJBReMnKK38+hskYnM5SzcqXE64M0AAKKta/YNHHM68qi8QsFsGRBXWycBZt84Fy1rg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: byPAddKqbUk6hRk4iyZjtTOyWjt9fGe5qzPbasTLgLJ9jxRB1Qz//tQRYHFDnqfI93YdNH0IeTFfLnuZNPtMRC3mKphoTK777K3ghS+7CsHebZzQbpo+V7y95ma1lhCVybPs6Sf+wwCn47QcLKpixlGgRTLRUisW983mKp6r92fTNL3cgHqUFozuXsM2kOg22sKO7rBmS9oqhLaWB3Fv5LFfvlq5FC8erWlKMRVAz3QcAR664lxy9zzdMaFJ/fMA65SpkUKrJNH3L05sd+iDhjrEQ2c7eEZTMa64co0kNQiZrsWKyii2J/FRPk73byhsADolsRdL9nDSOJX3HzizLbT0XP4IOuomp5seAVpwkmL689NGhNjaP+mCcYjFOPsgynXsSgDwqooILbgmL1nsNfduJ5dAIYVNoRruC08jrlNaRwy/Tv+Kvz6OfTVqob5E
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:41:55.0645 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70e29491-5dea-400d-6145-08df56aa3573
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000072.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF7A6EE32B1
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates Versal family defconfigs for OSPI flashes.

Patches 1 and 2 enable the xSPI software reset in
amd_versal2_virt_defconfig and xilinx_versal_net_virt_defconfig, so a
flash left in octal DTR mode is returned to SPI 1-1-1 mode on remove and
before probe. The other Versal virt and mini OSPI defconfigs already
enable it.

Patch 3 enables Infineon SEMPER Octal (S28HX-T) support in
xilinx_versal_mini_ospi_defconfig.

Padmarao Begari (2):
  configs: versal2: Enable xSPI soft reset
  configs: versal: Enable S28HX-T flash support

Prasad Kummari (1):
  configs: versal_net: Enable xSPI soft reset

 configs/amd_versal2_virt_defconfig        | 2 ++
 configs/xilinx_versal_mini_ospi_defconfig | 2 ++
 configs/xilinx_versal_net_virt_defconfig  | 2 ++
 3 files changed, 6 insertions(+)


base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
-- 
2.34.1

