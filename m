Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945E8606A691
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YS4B0gLp;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PCqNwjPp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64FD680CEE;
	Thu, 10 Dec 2026 10:03:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jqEsNgS4Zl5T; Thu, 10 Dec 2026 10:03:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 743A980D1D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896999;
	b=RvOfTxtQL9UjzzO35qiWf+cW8k5Wmo5sBP5TbPSxTlAy6Va2tXnd4HomxtUg+Hf07zzB
	 YTHqdVv7rjiHcZf04UVyiX+LdNOCJeJBRNOjO3+bv+0FqV6cCNoqtk8Es2ktfm8PXNUqo
	 IzwA0BWIIvfy05TaATqz4SE7HGbW4Du2AyMMnojXeeknV3EojlwkApVagrjKrwtnPU4mz
	 4WfctMAt1tiWGV7ZBls2BSPUK5x+7No1rI/gVmq+JcYrx1uOS9eHADYjIVCVA190Ou0FI
	 kSQJwaNNpVQ/tv+PvihCESy9ZYXc9cfCWEoVJD9e2J+DhW7ZUR41ZiGfjCCQfz/SYRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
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
	bh=TOGteNFf/+19bJzVbq6u6RgAp5ZKczM6mso5kOg+Vgg=;
	b=bkmsvBq51KIgBXZ3mxG4bmofKYjN+SDSuf95YNdXpDMvq2Ca+sEY10T+bEFoRTmF2+SX
	 lbXzgtgQmeHlyto5DrnpKVMPuT10tF91HplcRL7kH09AnmYMjatvs6AzNDIcqXmG5+t1C
	 MoTw9JdJdYepbw7A3UpcN+vBARZwDvhn0dI1TBpmLQqiJYZsZ8Uawu8qXsyxY1LBt4K3U
	 weMWk7vOgEd6RoyessX4JGfwY/NIKoyzgkhJwM1dZfo8uAQk94pMnA5f+QTj9Ui0LCMrn
	 kQohyXGa47YFCA3DdmAycMX5v3QjnvZ74O68Z+Uo3+qVQYvr8q3/+9C/uZefZh50zyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896999;
	bh=TOGteNFf/+19bJzVbq6u6RgAp5ZKczM6mso5kOg+Vgg=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YS4B0gLpsGA85OuBOyXhbRG57EZNHZyjCLmlA8w7PrvW+G8CHiBt+9VbLg655bH0G
	 C5NETI3DInWyEL69osiUOnMEX2loYbEVmGvmu0swlZjKxTgx9r8svLCJAKd2gMtGeo
	 vdasIiDenJrJKlFTGelNwA26Rqz8Tse643jFNaOVZZahcC5exEksAh8UpAZLM0OWFX
	 Er4V5KlYpAxM2U8ZeUYv+gDp9SRbreTPzINVPrJOo75LLkpCapJGpFwiwaM7+3gtWm
	 i6qA4kn9cSBeCajixKJfHkpjfEk37W1VATcqKNquSvW7NPICWEr/kURpHDvxER9esV
	 cz0/QyIcGcBkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 743A980D1D;
	Thu, 10 Dec 2026 10:03:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C777636A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C475A60787
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C1C9boDmXkQB for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3313A605D3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=PCqNwjPp
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3313A605D3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TOGteNFf/+19bJzVbq6u6RgAp5ZKczM6mso5kOg+Vgg=;
 b=PCqNwjPpgKtNFYfHnuuSjUHZotRbxG4eyxFEcxNrLkm9XNf83qKC2uTx4q2Mn0D0QM2Lr9tW1+C78dP71WujE03GZbhXhd2Ekgx+n+4GLrKCVHxnC0Uhcpk6Se2NkgZX0Q3i6T5jPXr9dhezHbS+STNxbn8euwDTjW+TqGp7q8I=
Received: from BN9PR03CA0850.namprd03.prod.outlook.com (2603:10b6:408:13d::15)
 by SA1PR12MB999108.namprd12.prod.outlook.com (2603:10b6:806:4a2::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:03:11 +0000
Received: from BN1PEPF0001806E.namprd04.prod.outlook.com
 (2603:10b6:408:13d:cafe::a4) by BN9PR03CA0850.outlook.office365.com
 (2603:10b6:408:13d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 10:03:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001806E.mail.protection.outlook.com (10.167.245.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:03:10 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:10 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:09 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:03:07 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>
Subject: [PATCH v2 0/5] mtd: spi-nor: Micron, Macronix and n25q512ax3 updates
Date: Thu, 10 Dec 2026 15:32:26 +0530
Message-ID: <20261210100300.974419-1-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001806E:EE_|SA1PR12MB999108:EE_
X-MS-Office365-Filtering-Correlation-Id: d459f4dc-862a-4327-044c-08df56a4cbf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|13003099007|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3KoUM5FGnnroNWqTklOwYIWjbHheTRETMtwa0lGG7eHvNOlt5zQS64+kKfLwtiIZdWCC0xcxTYtAAFhi+urXzjauVQypKzUGmzP3l+a0ZrjfAZbvriLUq2O4agXdYyUsP2sl3utaGaOFHQMVCm2cTI+7HBGjOuYsv/Xgegs2TPtbOPtH8yomLWn8sCnxGywzScEloXLEuYCiNXtHf4or0IvEnL5d2bOVlhZHjseV2nrN0n+q+hfKF5pb0Dzg1V315nxaKLTVQyak7V2k+u1mS7RPFnFRqZMZiprntwZBjuTJ026rXpBTlvC/rDVb4H1ClQchLp3ITHsAKK6lBU3VpfOdzFQ8ELz6DrTVoHeEfRa4aaORvCtmgHGQuXjTVkmTf4t1h92mZsUH0xVRj1o6Ubv2t31Xrcgani+y1RWXMIiK3NIPt+KR8tXUCNjTyOKBCeq40VODYfiMLhSS2ibPAj/MPuxOAi7MHN6biKk4UUPixU/vKUMSXueCQQfqOAXdIRzxSNIaLTuylHdgiyn5fDSirPoSRLd7GedsEmc2l/eGGa62y64V8XKWR0vQq/AHwTcPfKx5P9iXiaJR/R5j17VGb87dtfPX6YaEVp1D6TNTKhroDfgGGK9kr0lzwlce9/iJ+x13BE1L76gT52fZvDNx195l9YEBPK8ViQxVOBU=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(13003099007)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1a6LWismZExu9iAZPDHa7sBxm1bTzun7B70QaAquFhFiJIxEJZ45pm4G3wL/H24CD/J+ZbmopXbV3A23eD3snFr8lVxWm7mPYLRiyl7gcCXRAWpDNc+D9SIOhop15maGPnzXMZnmIhGmEmL0w8AFEMUgXV3oWU4mnFWo5tcDdW0F3Q4FYZFEFbLcUmEESHu85n47zf7H3GwwN8q241OG6Ci62l8u5vm46VM1BK01MKVakXGTXdGE4jnFWG0lvoJGoutYGz4VnjdCfZpXYSkZPsFD+Yx1lYXqIiogN0m6YH0h75S6GeV52eRxei8BWyIFSpIuWbiNOU239vN+j2rEHHqYG+pA4xoX9TLffd+2rv9AMMXm37Oe16nTS0DJN3JZisQ1YjPKFiDvkJrCP4ovUoOx2EMr5Ftt1u02t+7zhJR9rD3ddreoxJNN+moIZcUj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:03:10.5775 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d459f4dc-862a-4327-044c-08df56a4cbf2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001806E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999108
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates some Micron, Macronix and n25q512ax3 SPI NOR
flashes.

Patches 1-3 enable octal DTR read for the Micron mt35xu01g and
mt35xu02g flashes, and apply mt35xu512aba_fixups to all mt35xx flashes
with octal DTR read. Patch 2 moves mt35xu01g before mt35xu01gaba, which
has the same 3-byte ID, as mt35xu01g is never detected otherwise.

Patch 4 adds the Macronix MX66UM2G45G flash.

Patch 5 disables chip erase for the n25q512ax3 flash, which does not
work, so that sector erase is used instead.

Changes in v2:
- Rebase on next, after "mtd: spi-nor: split SFDP, ID database, and
  fixups": the flash entries are now changed in micron-st.c and
  macronix.c, and the fixups in micron_set_fixups()
- Change the "mtd: spi-nor-ids:" prefix of patches 1 and 2 to
  "mtd: spi-nor:", as the entries are no longer in spi-nor-ids.c

Link to v1: https://lore.kernel.org/u-boot/20261111120713.1526940-1-padmarao.begari@amd.com/

Abbarapu Venkatesh Yadav (3):
  mtd: spi-nor: Enable octal DTR for mt35xu01g/mt35xu02g
  mtd: spi-nor: Use mt35xu512aba fixups for other mt35xx flashes
  mtd: spi-nor: Disable chip erase for n25q512ax3 flash

Padmarao Begari (1):
  mtd: spi-nor: Match mt35xu01g before mt35xu01gaba

Tejas Bhumkar (1):
  mtd: spi-nor: Add Macronix MX66UM2G45G flash

 drivers/mtd/spi/macronix.c  |  1 +
 drivers/mtd/spi/micron-st.c | 17 +++++++++++------
 2 files changed, 12 insertions(+), 6 deletions(-)


base-commit: d61c3cd83d7d2d9dc036f7a9554bfec8be62219a
-- 
2.34.1

